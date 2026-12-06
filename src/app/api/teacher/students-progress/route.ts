import { getSupabaseAdmin } from "@/lib/supabase/server";
import { isMissingColumnError } from "@/lib/supabase/schema-compat";
import { jsonNoStore, requireRole } from "@/lib/auth";
import type { ClassNum, ModelPaperWeakChapter, StudentStream } from "@/types/database";

export type StudentGuidanceStatus =
  | "EXCELLING"
  | "ON_TRACK"
  | "NEEDS_GUIDANCE"
  | "INACTIVE";

interface ChapterProgressSlim {
  student_id: string;
  chapter_id: string;
  notes_completed: boolean;
  notes_progress_pct: number;
  practice_attempted: number;
  practice_correct: number;
  mastery_pct: number;
  last_studied_at: string;
}

interface QuestionMasterySlim {
  student_id: string;
  attempts_count: number;
  correct_count: number;
  last_answered_at: string;
}

interface ModelPaperAttemptSlim {
  id: string;
  student_id: string;
  paper_key: string;
  subject_id: string | null;
  mode: "FULL_BOARD" | "MINI_MOCK";
  total_marks: number;
  omr_score: number;
  omr_max: number;
  subjective_score: number;
  subjective_max: number;
  total_score: number;
  percentage: number;
  predicted_bseb_band: string;
  weak_chapters_json: ModelPaperWeakChapter[] | null;
  completed_at: string;
}

const CHUNK_SIZE = 180;

function chunkArray<T>(items: T[], size: number): T[][] {
  const chunks: T[][] = [];
  for (let i = 0; i < items.length; i += size) {
    chunks.push(items.slice(i, i + size));
  }
  return chunks;
}

function isMissingRelationError(
  err: { code?: string | null; message?: string | null; details?: string | null } | null | undefined
): boolean {
  if (!err) return false;
  if (err.code === "42P01" || err.code === "PGRST205") return true;
  const msg = `${err.message ?? ""} ${err.details ?? ""}`;
  return /relation .* does not exist/i.test(msg) || /Could not find the table/i.test(msg);
}

/**
 * GET /api/teacher/students-progress
 * School-scoped student performance & individualized coaching dashboard API.
 * Strictly excludes guest accounts (`is_guest = false`) and protects real student PII
 * from Guest Teacher preview sessions (`isGuestPreview: true`, empty student list).
 */
export async function GET(request: Request) {
  const auth = await requireRole(["teacher", "school_admin", "super_admin"], request);
  if (!auth.ok) return auth.response;
  const { session } = auth;

  const emptySummary = {
    totalStudents: 0,
    excellingCount: 0,
    onTrackCount: 0,
    needsGuidanceCount: 0,
    inactiveCount: 0,
    avgMasteryPct: 0,
    avgAccuracyPct: 0,
  };
  const emptyClassCounts: Record<number, number> = { 9: 0, 10: 0, 11: 0, 12: 0 };

  // Guest Teacher Preview: ZERO real student PII exposed
  if (session.isGuest) {
    return jsonNoStore({
      ok: true,
      isGuestPreview: true,
      schoolName: session.schoolName,
      students: [],
      summary: emptySummary,
      classCounts: emptyClassCounts,
    });
  }

  const url = new URL(request.url);
  const requestedUdise = url.searchParams.get("schoolUdise")?.trim() ?? "";
  const schoolUdise =
    session.role === "super_admin"
      ? /^\d{11}$/.test(requestedUdise)
        ? requestedUdise
        : session.schoolUdise
      : session.schoolUdise;

  if (!schoolUdise) {
    return jsonNoStore({ error: "School context required." }, { status: 403 });
  }

  const supabase = getSupabaseAdmin();

  // 1. Fetch all active non-guest students in this school
  const firstStudentsRes = await supabase
    .from("students")
    .select(
      "id, student_code, student_name, class_num, stream, section, roll_no, mastery_points, streak_days, last_active_ist"
    )
    .eq("school_udise", schoolUdise)
    .eq("is_active", true)
    .eq("is_guest", false)
    .order("class_num", { ascending: true })
    .order("roll_no", { ascending: true });

  let studentRows = firstStudentsRes.data ?? [];
  if (firstStudentsRes.error) {
    if (isMissingColumnError(firstStudentsRes.error)) {
      const fallbackRes = await supabase
        .from("students")
        .select(
          "id, student_code, student_name, class_num, stream, section, roll_no, mastery_points, streak_days, last_active_ist"
        )
        .eq("school_udise", schoolUdise)
        .eq("is_active", true)
        .order("class_num", { ascending: true })
        .order("roll_no", { ascending: true });
      if (fallbackRes.error) {
        return jsonNoStore({ error: "Failed to load student records." }, { status: 500 });
      }
      studentRows = (fallbackRes.data ?? []).filter(
        (s) => s.student_code !== "GUEST-STUDENT-10"
      );
    } else {
      return jsonNoStore({ error: "Failed to load student records." }, { status: 500 });
    }
  }

  if (studentRows.length === 0) {
    return jsonNoStore({
      ok: true,
      isGuestPreview: false,
      schoolName: session.schoolName,
      students: [],
      summary: emptySummary,
      classCounts: emptyClassCounts,
    });
  }

  const studentIds = studentRows.map((s) => s.id);
  const idChunks = chunkArray(studentIds, CHUNK_SIZE);

  // 2. Parallel batch fetches across progress, question mastery, exams, model papers, chapters & subjects
  const [
    chapterProgressChunks,
    questionMasteryChunks,
    examAttemptsRes,
    schoolExamsRes,
    modelPaperAttemptsRes,
    chaptersRes,
    subjectsRes,
  ] = await Promise.all([
    Promise.all(
      idChunks.map((chunk) =>
        supabase
          .from("student_chapter_progress")
          .select(
            "student_id, chapter_id, notes_completed, notes_progress_pct, practice_attempted, practice_correct, mastery_pct, last_studied_at"
          )
          .in("student_id", chunk)
      )
    ),
    Promise.all(
      idChunks.map((chunk) =>
        supabase
          .from("student_question_mastery")
          .select("student_id, attempts_count, correct_count, last_answered_at")
          .in("student_id", chunk)
      )
    ),
    supabase
      .from("exam_attempts")
      .select("id, exam_id, student_id, score, total_questions, accuracy, submitted_at")
      .eq("school_udise", schoolUdise)
      .eq("status", "SUBMITTED")
      .order("submitted_at", { ascending: false }),
    supabase
      .from("exams")
      .select("id, title, subject_id, class_num")
      .eq("school_udise", schoolUdise),
    supabase
      .from("model_paper_attempts")
      .select(
        "id, student_id, paper_key, subject_id, mode, total_marks, omr_score, omr_max, subjective_score, subjective_max, total_score, percentage, predicted_bseb_band, weak_chapters_json, completed_at"
      )
      .eq("school_udise", schoolUdise)
      .order("completed_at", { ascending: false }),
    supabase
      .from("chapters")
      .select("id, subject_id, chapter_no, title_hi, title_en")
      .eq("is_published", true),
    supabase
      .from("subjects")
      .select("id, class_num, name_hi, name_en, accent_color")
      .order("class_num", { ascending: true })
      .order("sort_order", { ascending: true }),
  ]);

  const progressRows: ChapterProgressSlim[] = chapterProgressChunks.flatMap(
    (r) => (r.data ?? []) as ChapterProgressSlim[]
  );
  const masteryRows: QuestionMasterySlim[] = questionMasteryChunks.flatMap(
    (r) => (r.data ?? []) as QuestionMasterySlim[]
  );
  const examAttemptRows = examAttemptsRes.data ?? [];
  const schoolExamsMap = new Map((schoolExamsRes.data ?? []).map((e) => [e.id, e]));
  const modelPaperRows: ModelPaperAttemptSlim[] =
    modelPaperAttemptsRes.error && isMissingRelationError(modelPaperAttemptsRes.error)
      ? []
      : ((modelPaperAttemptsRes.data ?? []) as ModelPaperAttemptSlim[]);

  const chaptersList = chaptersRes.data ?? [];
  const chapterById = new Map(chaptersList.map((c) => [c.id, c]));
  const subjectById = new Map((subjectsRes.data ?? []).map((s) => [s.id, s]));

  const totalChaptersBySubject = new Map<string, number>();
  for (const ch of chaptersList) {
    totalChaptersBySubject.set(
      ch.subject_id,
      (totalChaptersBySubject.get(ch.subject_id) ?? 0) + 1
    );
  }

  // Group records by student_id for O(1) assembly
  const progressByStudent = new Map<string, ChapterProgressSlim[]>();
  for (const row of progressRows) {
    const arr = progressByStudent.get(row.student_id) ?? [];
    arr.push(row);
    progressByStudent.set(row.student_id, arr);
  }

  const masteryByStudent = new Map<
    string,
    { attempts: number; correct: number; lastAnsweredAt: string | null }
  >();
  for (const row of masteryRows) {
    const cur = masteryByStudent.get(row.student_id) ?? {
      attempts: 0,
      correct: 0,
      lastAnsweredAt: null,
    };
    cur.attempts += row.attempts_count ?? 0;
    cur.correct += row.correct_count ?? 0;
    if (
      row.last_answered_at &&
      (!cur.lastAnsweredAt || row.last_answered_at > cur.lastAnsweredAt)
    ) {
      cur.lastAnsweredAt = row.last_answered_at;
    }
    masteryByStudent.set(row.student_id, cur);
  }

  const examsByStudent = new Map<string, typeof examAttemptRows>();
  for (const att of examAttemptRows) {
    const arr = examsByStudent.get(att.student_id) ?? [];
    arr.push(att);
    examsByStudent.set(att.student_id, arr);
  }

  const modelPapersByStudent = new Map<string, ModelPaperAttemptSlim[]>();
  for (const mp of modelPaperRows) {
    const arr = modelPapersByStudent.get(mp.student_id) ?? [];
    arr.push(mp);
    modelPapersByStudent.set(mp.student_id, arr);
  }

  // 3. Build rich per-student performance & coaching records
  const classCounts: Record<number, number> = { 9: 0, 10: 0, 11: 0, 12: 0 };
  let excellingCount = 0;
  let onTrackCount = 0;
  let needsGuidanceCount = 0;
  let inactiveCount = 0;
  let activeMasterySum = 0;
  let activeMasteryDenom = 0;
  let activeAccSum = 0;
  let activeAccDenom = 0;

  const computedStudents = studentRows.map((stu) => {
    classCounts[stu.class_num] = (classCounts[stu.class_num] ?? 0) + 1;

    const stuProgress = progressByStudent.get(stu.id) ?? [];
    const stuMastery = masteryByStudent.get(stu.id);
    const stuExams = examsByStudent.get(stu.id) ?? [];
    const stuModelPapers = modelPapersByStudent.get(stu.id) ?? [];

    let notesCompletedCount = 0;
    let chaptersMasteredCount = 0;
    let masterySum = 0;
    let chapPracticeAttempted = 0;
    let chapPracticeCorrect = 0;
    let latestStudiedAt: string | null = null;

    // Subject breakdown accumulator
    const subjectAcc = new Map<
      string,
      {
        subjectId: string;
        nameHi: string;
        nameEn: string;
        accentColor: string;
        chaptersStarted: number;
        chaptersMastered: number;
        totalChapters: number;
        masterySum: number;
        practiceAttempted: number;
        practiceCorrect: number;
      }
    >();

    // Weak chapter candidates
    const weakMap = new Map<
      string,
      {
        chapterId: string;
        chapterNo: number;
        titleHi: string;
        titleEn: string;
        subjectNameHi: string;
        subjectNameEn: string;
        masteryPct: number;
        accuracyPct: number;
        notesCompleted: boolean;
        fromModelPaper: boolean;
        severityScore: number;
      }
    >();

    for (const prog of stuProgress) {
      if (prog.notes_completed) notesCompletedCount += 1;
      if (prog.mastery_pct >= 75) chaptersMasteredCount += 1;
      masterySum += prog.mastery_pct;
      chapPracticeAttempted += prog.practice_attempted ?? 0;
      chapPracticeCorrect += prog.practice_correct ?? 0;

      if (
        prog.last_studied_at &&
        (!latestStudiedAt || prog.last_studied_at > latestStudiedAt)
      ) {
        latestStudiedAt = prog.last_studied_at;
      }

      const ch = chapterById.get(prog.chapter_id);
      if (!ch) continue;
      const subj = subjectById.get(ch.subject_id);
      const subjNameHi = subj?.name_hi ?? ch.subject_id;
      const subjNameEn = subj?.name_en ?? ch.subject_id;

      const curSubj = subjectAcc.get(ch.subject_id) ?? {
        subjectId: ch.subject_id,
        nameHi: subjNameHi,
        nameEn: subjNameEn,
        accentColor: subj?.accent_color ?? "#1E3A8A",
        chaptersStarted: 0,
        chaptersMastered: 0,
        totalChapters: totalChaptersBySubject.get(ch.subject_id) ?? 1,
        masterySum: 0,
        practiceAttempted: 0,
        practiceCorrect: 0,
      };
      curSubj.chaptersStarted += 1;
      if (prog.mastery_pct >= 75) curSubj.chaptersMastered += 1;
      curSubj.masterySum += prog.mastery_pct;
      curSubj.practiceAttempted += prog.practice_attempted ?? 0;
      curSubj.practiceCorrect += prog.practice_correct ?? 0;
      subjectAcc.set(ch.subject_id, curSubj);

      const chAccPct =
        prog.practice_attempted > 0
          ? Math.round((prog.practice_correct / prog.practice_attempted) * 100)
          : prog.mastery_pct;

      if (prog.mastery_pct < 65 || (prog.practice_attempted >= 2 && chAccPct < 60)) {
        const severity = Math.min(prog.mastery_pct, chAccPct);
        weakMap.set(ch.id, {
          chapterId: ch.id,
          chapterNo: ch.chapter_no,
          titleHi: ch.title_hi,
          titleEn: ch.title_en,
          subjectNameHi: subjNameHi,
          subjectNameEn: subjNameEn,
          masteryPct: prog.mastery_pct,
          accuracyPct: chAccPct,
          notesCompleted: prog.notes_completed,
          fromModelPaper: false,
          severityScore: severity,
        });
      }
    }

    // Merge weak chapters detected by Model Paper Simulator attempts
    for (const mp of stuModelPapers.slice(0, 5)) {
      const weakArr = Array.isArray(mp.weak_chapters_json) ? mp.weak_chapters_json : [];
      for (const wc of weakArr) {
        if (!wc || typeof wc.chapterId !== "string") continue;
        const ch = chapterById.get(wc.chapterId);
        const subj = ch ? subjectById.get(ch.subject_id) : mp.subject_id ? subjectById.get(mp.subject_id) : null;
        const acc = typeof wc.accuracyPct === "number" ? Math.round(wc.accuracyPct) : 40;
        const existing = weakMap.get(wc.chapterId);
        if (existing) {
          existing.fromModelPaper = true;
          existing.severityScore = Math.min(existing.severityScore, acc);
        } else {
          weakMap.set(wc.chapterId, {
            chapterId: wc.chapterId,
            chapterNo: ch?.chapter_no ?? wc.chapterNo ?? 0,
            titleHi: ch?.title_hi ?? wc.titleHi ?? wc.chapterId,
            titleEn: ch?.title_en ?? wc.titleEn ?? wc.chapterId,
            subjectNameHi: subj?.name_hi ?? "",
            subjectNameEn: subj?.name_en ?? "",
            masteryPct: acc,
            accuracyPct: acc,
            notesCompleted: false,
            fromModelPaper: true,
            severityScore: acc,
          });
        }
      }
    }

    const avgMasteryPct =
      stuProgress.length > 0 ? Math.round(masterySum / stuProgress.length) : 0;

    const totalPracticed =
      stuMastery && stuMastery.attempts > 0 ? stuMastery.attempts : chapPracticeAttempted;
    const totalCorrect =
      stuMastery && stuMastery.attempts > 0 ? stuMastery.correct : chapPracticeCorrect;
    const practiceAccuracyPct =
      totalPracticed > 0 ? Math.round((totalCorrect / totalPracticed) * 100) : 0;

    const examsTaken = stuExams.length;
    const avgExamPct =
      examsTaken > 0
        ? Math.round(
            stuExams.reduce((sum, e) => sum + (Number(e.accuracy) || 0), 0) / examsTaken
          )
        : 0;

    const modelPapersTaken = stuModelPapers.length;
    const avgModelPaperPct =
      modelPapersTaken > 0
        ? Math.round(
            stuModelPapers.reduce((sum, mp) => sum + (Number(mp.percentage) || 0), 0) /
              modelPapersTaken
          )
        : 0;

    const activeMetrics: number[] = [];
    if (stuProgress.length > 0) activeMetrics.push(avgMasteryPct);
    if (totalPracticed > 0) activeMetrics.push(practiceAccuracyPct);
    if (examsTaken > 0) activeMetrics.push(avgExamPct);
    if (modelPapersTaken > 0) activeMetrics.push(avgModelPaperPct);

    let status: StudentGuidanceStatus = "INACTIVE";
    if (activeMetrics.length > 0) {
      const compositePct = Math.round(
        activeMetrics.reduce((s, v) => s + v, 0) / activeMetrics.length
      );
      if (compositePct >= 75) status = "EXCELLING";
      else if (compositePct >= 45) status = "ON_TRACK";
      else status = "NEEDS_GUIDANCE";
    }

    if (status === "EXCELLING") excellingCount += 1;
    else if (status === "ON_TRACK") onTrackCount += 1;
    else if (status === "NEEDS_GUIDANCE") needsGuidanceCount += 1;
    else inactiveCount += 1;

    if (stuProgress.length > 0) {
      activeMasterySum += avgMasteryPct;
      activeMasteryDenom += 1;
    }
    if (totalPracticed > 0) {
      activeAccSum += practiceAccuracyPct;
      activeAccDenom += 1;
    }

    const subjectBreakdown = Array.from(subjectAcc.values())
      .map((s) => ({
        subjectId: s.subjectId,
        nameHi: s.nameHi,
        nameEn: s.nameEn,
        accentColor: s.accentColor,
        chaptersStarted: s.chaptersStarted,
        chaptersMastered: s.chaptersMastered,
        totalChapters: s.totalChapters,
        avgMasteryPct:
          s.chaptersStarted > 0 ? Math.round(s.masterySum / s.chaptersStarted) : 0,
        practiceAttempted: s.practiceAttempted,
        practiceCorrect: s.practiceCorrect,
        accuracyPct:
          s.practiceAttempted > 0
            ? Math.round((s.practiceCorrect / s.practiceAttempted) * 100)
            : 0,
      }))
      .sort((a, b) => a.avgMasteryPct - b.avgMasteryPct);

    const weakChapters = Array.from(weakMap.values())
      .sort((a, b) => a.severityScore - b.severityScore)
      .slice(0, 3)
      .map((wc) => {
        let coachingHintHi: string;
        let coachingHintEn: string;
        if (wc.fromModelPaper) {
          coachingHintHi =
            "बोर्ड मॉडल पेपर में इस अध्याय के प्रश्न गलत हुए हैं — कक्षा में मुख्य अवधारणा और विगत वर्ष के प्रश्नों का पुनः अभ्यास कराएँ।";
          coachingHintEn =
            "Missed questions from this chapter in BSEB Model Paper — review key concepts and PYQs in class.";
        } else if (!wc.notesCompleted) {
          coachingHintHi =
            "विद्यार्थी ने इस अध्याय के विज़ुअल नोट्स पूरे नहीं पढ़े हैं — पहले अध्याय नोट्स व माइंडमैप पढ़ने के लिए प्रेरित करें।";
          coachingHintEn =
            "Visual chapter notes are incomplete — guide the student to read the chapter mindmap and summary first.";
        } else if (wc.accuracyPct < 50) {
          coachingHintHi =
            "नोट्स पढ़ने के बाद भी अभ्यास सटीकता कम है — छोटे-छोटे उदाहरणों के साथ 5 लक्षित MCQ व लघु उत्तरीय प्रश्न हल कराएँ।";
          coachingHintEn =
            "Low practice accuracy despite reading notes — walk through worked examples and assign 5 targeted MCQs plus 1 short answer.";
        } else {
          coachingHintHi =
            "मध्यम समझ बनी है — दोहराव सूची (Revision Queue) और 2-अंक/5-अंक उत्तर लेखन अभ्यास से दक्षता बढ़ाएँ।";
          coachingHintEn =
            "Partial mastery achieved — reinforce with Revision Queue drills and structured 2-mark/5-mark answer writing.";
        }

        return {
          chapterId: wc.chapterId,
          chapterNo: wc.chapterNo,
          titleHi: wc.titleHi,
          titleEn: wc.titleEn,
          subjectNameHi: wc.subjectNameHi,
          subjectNameEn: wc.subjectNameEn,
          masteryPct: wc.masteryPct,
          accuracyPct: wc.accuracyPct,
          coachingHintHi,
          coachingHintEn,
        };
      });

    const recentExams = stuExams.slice(0, 5).map((att) => {
      const ex = schoolExamsMap.get(att.exam_id);
      const subj = ex ? subjectById.get(ex.subject_id) : null;
      return {
        examId: att.exam_id,
        title: ex?.title ?? "Classroom Exam",
        subjectNameHi: subj?.name_hi ?? "",
        subjectNameEn: subj?.name_en ?? "",
        score: att.score,
        totalQuestions: att.total_questions,
        accuracy: Math.round(Number(att.accuracy) || 0),
        submittedAt: att.submitted_at,
      };
    });

    const recentModelPapers = stuModelPapers.slice(0, 5).map((mp) => {
      const subj = mp.subject_id ? subjectById.get(mp.subject_id) : null;
      return {
        id: mp.id,
        paperKey: mp.paper_key,
        subjectNameHi: subj?.name_hi ?? "संपूर्ण कक्षा 10 मॉडल पेपर",
        subjectNameEn: subj?.name_en ?? "Overall Class 10 Model Paper",
        mode: mp.mode,
        totalScore: Number(mp.total_score),
        totalMarks: mp.total_marks,
        percentage: Math.round(Number(mp.percentage) || 0),
        predictedBand: mp.predicted_bseb_band,
        completedAt: mp.completed_at,
      };
    });

    const fallbackActiveDate =
      stu.last_active_ist ??
      (latestStudiedAt ? latestStudiedAt.slice(0, 10) : null) ??
      (stuMastery?.lastAnsweredAt ? stuMastery.lastAnsweredAt.slice(0, 10) : null) ??
      (stuExams[0]?.submitted_at ? stuExams[0].submitted_at.slice(0, 10) : null) ??
      (stuModelPapers[0]?.completed_at ? stuModelPapers[0].completed_at.slice(0, 10) : null);

    return {
      id: stu.id,
      studentCode: stu.student_code,
      studentName: stu.student_name,
      classNum: stu.class_num as ClassNum,
      stream: stu.stream as StudentStream,
      section: stu.section,
      rollNo: stu.roll_no,
      masteryPoints: stu.mastery_points,
      notesCompletedCount,
      chaptersMasteredCount,
      avgMasteryPct,
      totalPracticed,
      practiceAccuracyPct,
      examsTaken,
      avgExamPct,
      modelPapersTaken,
      avgModelPaperPct,
      streakDays: stu.streak_days,
      lastActiveIst: fallbackActiveDate,
      status,
      subjectBreakdown,
      weakChapters,
      recentExams,
      recentModelPapers,
    };
  });

  return jsonNoStore({
    ok: true,
    isGuestPreview: false,
    schoolName: session.schoolName,
    students: computedStudents,
    summary: {
      totalStudents: computedStudents.length,
      excellingCount,
      onTrackCount,
      needsGuidanceCount,
      inactiveCount,
      avgMasteryPct:
        activeMasteryDenom > 0 ? Math.round(activeMasterySum / activeMasteryDenom) : 0,
      avgAccuracyPct:
        activeAccDenom > 0 ? Math.round(activeAccSum / activeAccDenom) : 0,
    },
    classCounts,
  });
}
