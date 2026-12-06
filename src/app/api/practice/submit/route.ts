import { z } from "zod";
import { requireRole, jsonNoStore } from "@/lib/auth/session";
import { validateCsrf } from "@/lib/auth/csrf";
import { getSupabaseAdmin } from "@/lib/supabase/server";
import { upsertChapterProgressCompat } from "@/lib/supabase/schema-compat";
import { getTodayIst } from "@/lib/time/ist";
import {
  awardStudentStudyProgress,
  checkActiveLivePinExamLock,
  computeChapterMedal,
  computeFourStageProgress,
  getStudentAccessibleSubjectIds,
  PLAY_LAB_QUESTION_TYPES,
} from "@/app/api/student/_helpers";
import { validateExcelSubmission } from "@/lib/labs/excel-evaluator";
import type { PracticeMode, QuestionRow } from "@/types/database";

const submitPracticeSchema = z.object({
  attemptId: z.string().uuid(),
  chapterId: z.string().min(1).max(100),
  mode: z.enum([
    "FLASHCARD",
    "MATCH_PAIRS",
    "DIAGRAM_LABEL",
    "SENTENCE_BUILDER",
    "SHORTCUT_STUDIO",
    "EXCEL_SANDBOX",
    "SCENARIO_LAB",
    "MCQ_PRACTICE",
    "SUBJECTIVE_SELF_CHECK",
    "REVISION_DRILL",
    "DAILY_CHALLENGE",
  ]),
  timeSpentSeconds: z.number().int().min(0).max(10800).optional().default(0),
  responses: z
    .array(
      z.object({
        questionId: z.string().uuid(),
        selectedOption: z.enum(["A", "B", "C", "D"]).optional(),
        isCorrect: z.boolean().optional(),
        submittedSentence: z.string().max(400).optional(),
        submittedKeys: z.array(z.string().max(32)).max(6).optional(),
        submittedFormula: z.string().max(200).optional(),
        selectedChoiceId: z.string().max(80).optional(),
      })
    )
    .max(100)
    .optional()
    .default([]),
  selfChecks: z
    .array(
      z.object({
        questionId: z.string().uuid(),
        status: z.enum(["CONFIDENT", "NEEDS_REVIEW"]),
      })
    )
    .max(50)
    .optional()
    .default([]),
});

function addDaysIst(isoDate: string, days: number): string {
  const [y, m, d] = isoDate.split("-").map(Number);
  const dt = new Date(Date.UTC(y, m - 1, d));
  dt.setUTCDate(dt.getUTCDate() + days);
  const yy = dt.getUTCFullYear();
  const mm = String(dt.getUTCMonth() + 1).padStart(2, "0");
  const dd = String(dt.getUTCDate()).padStart(2, "0");
  return `${yy}-${mm}-${dd}`;
}

function normalizeSentence(raw: string): string {
  return raw
    .trim()
    .replace(/\s+/g, " ")
    .replace(/\s+([.,!?;:।۔؟،])/g, "$1")
    .replace(/[.!?।۔؟]+$/g, "")
    .toLowerCase();
}

function normalizeShortcutKey(raw: string): string {
  const clean = raw.trim().toLowerCase();
  if (clean === "control" || clean === "ctrl" || clean === "meta" || clean === "cmd") {
    return "ctrl";
  }
  if (clean === "alt" || clean === "option") return "alt";
  if (clean === "shift") return "shift";
  if (clean === "escape" || clean === "esc") return "esc";
  if (clean === "delete" || clean === "del") return "del";
  if (clean === "enter" || clean === "return") return "enter";
  if (clean === " " || clean === "space" || clean === "spacebar") return "space";
  if (clean === "win" || clean === "windows") return "win";
  return clean;
}

export async function POST(request: Request) {
  const csrf = validateCsrf(request);
  if (!csrf.ok) return csrf.response;

  const auth = await requireRole(["student"], request);
  if (!auth.ok) return auth.response;

  const { session } = auth;
  const studentInfo = session.student!;

  // Parse & validate request body upfront before any DB reads so we can batch all reads in ONE Promise.all
  let body: unknown;
  try {
    body = await request.json();
  } catch {
    return jsonNoStore({ error: "अमान्य अनुरोध।", errorEn: "Invalid JSON body." }, { status: 400 });
  }

  const parsed = submitPracticeSchema.safeParse(body);
  if (!parsed.success) {
    return jsonNoStore(
      { error: "अभ्यास डेटा अमान्य है।", errorEn: "Invalid practice submission payload." },
      { status: 400 }
    );
  }

  const { attemptId, chapterId, mode, responses, selfChecks, timeSpentSeconds } = parsed.data;
  if (responses.length === 0 && selfChecks.length === 0) {
    return jsonNoStore(
      { error: "कृपया कम से कम एक प्रश्न हल करें।", errorEn: "Please answer at least one question." },
      { status: 400 }
    );
  }

  const supabase = getSupabaseAdmin();
  const allQuestionIds = Array.from(
    new Set([...responses.map((r) => r.questionId), ...selfChecks.map((s) => s.questionId)])
  );

  // Batch 1: Execute lock check, idempotency check, chapter/access check, question fetch,
  // mastery/revision/progress reads, chapter question metadata, and student reward profile in ONE parallel roundtrip!
  const [
    lock,
    existingSessionRes,
    chapterRes,
    accessibleIds,
    questionRowsRes,
    existingMasteryRes,
    existingRevisionRes,
    existingChapterProgRes,
    chapterQuestionsMetaRes,
    studentProfileRes,
  ] = await Promise.all([
    checkActiveLivePinExamLock(session.principalId),
    supabase
      .from("practice_sessions")
      .select("student_id, total_questions, correct_count, points_awarded")
      .eq("attempt_id", attemptId)
      .maybeSingle(),
    supabase
      .from("chapters")
      .select("id, subject_id")
      .eq("id", chapterId)
      .eq("is_published", true)
      .maybeSingle(),
    getStudentAccessibleSubjectIds(session.principalId, studentInfo.academicYear),
    supabase
      .from("questions")
      .select("*")
      .in("id", allQuestionIds)
      .eq("bank_pool", "PRACTICE")
      .eq("is_published", true),
    supabase
      .from("student_question_mastery")
      .select("*")
      .eq("student_id", session.principalId)
      .in("question_id", allQuestionIds),
    supabase
      .from("student_revision_queue")
      .select("*")
      .eq("student_id", session.principalId)
      .in("question_id", allQuestionIds),
    supabase
      .from("student_chapter_progress")
      .select("*")
      .eq("student_id", session.principalId)
      .eq("chapter_id", chapterId)
      .maybeSingle(),
    supabase
      .from("questions")
      .select("id, question_type")
      .eq("chapter_id", chapterId)
      .eq("bank_pool", "PRACTICE")
      .eq("is_published", true),
    supabase
      .from("students")
      .select("mastery_points, weekly_points, streak_days, last_active_ist, week_start_ist, badges")
      .eq("id", session.principalId)
      .maybeSingle(),
  ]);

  // Anti-cheat lock during active LIVE_PIN exam
  if (lock.locked) {
    return jsonNoStore(
      {
        locked: true,
        examId: lock.examId,
        error: "लाइव परीक्षा चल रही है — अभ्यास अभी लॉक है।",
        errorEn: "Live exam in progress — practice submission locked.",
      },
      { status: 423 }
    );
  }

  // 1. Idempotency check (prevents double-submit XP farming on flaky mobile networks)
  const existingSession = existingSessionRes.data;
  if (existingSession) {
    if (existingSession.student_id !== session.principalId) {
      return jsonNoStore({ error: "अमान्य प्रयास आईडी।", errorEn: "Invalid attempt ID." }, { status: 409 });
    }
    return jsonNoStore({
      ok: true,
      duplicate: true,
      attemptId,
      totalQuestions: existingSession.total_questions,
      correctCount: existingSession.correct_count,
      pointsAwarded: existingSession.points_awarded,
      results: [],
    });
  }

  // 2. Verify chapter & accessible subjects (enrolled + aliases + universal skill labs)
  if (!chapterRes.data) {
    return jsonNoStore({ error: "अध्याय नहीं मिला।", errorEn: "Chapter not found." }, { status: 404 });
  }
  const chapter = chapterRes.data;
  if (accessibleIds.length > 0 && !accessibleIds.includes(chapter.subject_id)) {
    return jsonNoStore({ error: "अनुमति नहीं है।", errorEn: "Not enrolled in this subject." }, { status: 403 });
  }

  // 3. Map ONLY published PRACTICE questions referenced in submission
  const questionRows = questionRowsRes.data;
  const accessibleSet = new Set(accessibleIds);
  const questionById = new Map<string, QuestionRow>(
    ((questionRows ?? []) as QuestionRow[])
      .filter((q) => {
        if (accessibleSet.size > 0 && !accessibleSet.has(q.subject_id)) {
          return false;
        }
        if (mode === "REVISION_DRILL") {
          return true;
        }
        // Allow same-subject MCQ padding used by the BSEB 50% OMR Simulator;
        // enforce strict chapter match for all non-MCQ items
        if (q.question_type === "MCQ") {
          return q.chapter_id === chapter.id || q.subject_id === chapter.subject_id;
        }
        return q.chapter_id === chapter.id;
      })
      .map((q) => [q.id, q])
  );

  const masteryMap = new Map((existingMasteryRes.data ?? []).map((m) => [m.question_id, m]));
  const revisionMap = new Map((existingRevisionRes.data ?? []).map((r) => [r.question_id, r]));
  const chapterQuestionsMeta = chapterQuestionsMetaRes.data ?? [];
  const chapterMcqIds = chapterQuestionsMeta
    .filter((q) => q.question_type === "MCQ")
    .map((q) => q.id);
  const hasSubjective = chapterQuestionsMeta.some(
    (q) => q.question_type === "SHORT_2M" || q.question_type === "LONG_5M"
  );

  const todayIst = getTodayIst();
  const nowIso = new Date().toISOString();

  let totalEvaluated = 0;
  let correctCount = 0;
  let mcqAttemptedDelta = 0;
  let mcqCorrectDelta = 0;
  let flashcardsMasteredDelta = 0;
  let solvedAnyPlayLab = false;
  let solvedAnySubjective = false;

  const gradedResults: Array<{
    questionId: string;
    questionType: string;
    isCorrect: boolean;
    correctOption: string | null;
    explanationHi: string | null;
    explanationEn: string | null;
    resolvedFromRevision: boolean;
  }> = [];

  const masteryUpserts: Array<{
    student_id: string;
    question_id: string;
    attempts_count: number;
    correct_count: number;
    streak_correct: number;
    is_bookmarked: boolean;
    last_answered_at: string;
  }> = [];

  const revisionUpserts: Array<{
    student_id: string;
    question_id: string;
    chapter_id: string;
    wrong_count: number;
    ease_factor: number;
    interval_days: number;
    next_review_ist: string;
    resolved: boolean;
  }> = [];

  // 4. Server-side grading for objective & all 7 interactive Play-Lab responses
  for (const resp of responses) {
    const q = questionById.get(resp.questionId);
    if (!q) continue;

    let isCorrect = false;
    const asset = q.visual_asset_json;

    if (q.question_type === "MCQ") {
      isCorrect = Boolean(resp.selectedOption && q.correct_option === resp.selectedOption);
      mcqAttemptedDelta += 1;
      if (isCorrect) mcqCorrectDelta += 1;
    } else if (q.question_type === "SENTENCE_BUILDER") {
      isCorrect =
        typeof resp.submittedSentence === "string" &&
        asset !== null &&
        asset.kind === "SENTENCE_BUILDER" &&
        normalizeSentence(resp.submittedSentence) ===
          normalizeSentence(asset.correct_sentence);
    } else if (q.question_type === "SHORTCUT_STUDIO") {
      if (
        Array.isArray(resp.submittedKeys) &&
        asset !== null &&
        asset.kind === "SHORTCUT_STUDIO"
      ) {
        const expectedSet = new Set(asset.expected_keys.map(normalizeShortcutKey));
        const submittedSet = new Set(resp.submittedKeys.map(normalizeShortcutKey));
        isCorrect =
          expectedSet.size > 0 &&
          expectedSet.size === submittedSet.size &&
          Array.from(expectedSet).every((k) => submittedSet.has(k));
      } else {
        isCorrect = false;
      }
    } else if (q.question_type === "EXCEL_SANDBOX") {
      if (
        typeof resp.submittedFormula === "string" &&
        asset !== null &&
        asset.kind === "EXCEL_SANDBOX"
      ) {
        const checked = validateExcelSubmission({
          submittedFormula: resp.submittedFormula,
          acceptedFormulas: asset.accepted_formulas,
          expectedValue: asset.expected_value,
          spec: {
            columns: asset.columns,
            rows: asset.rows,
            target_cell: asset.target_cell,
          },
        });
        isCorrect = checked.isCorrect;
      } else {
        isCorrect = false;
      }
    } else if (q.question_type === "SCENARIO_LAB") {
      isCorrect =
        typeof resp.selectedChoiceId === "string" &&
        asset !== null &&
        asset.kind === "SCENARIO_LAB" &&
        resp.selectedChoiceId === asset.correct_choice_id;
    } else if (
      q.question_type === "FLASHCARD" ||
      q.question_type === "MATCH_PAIRS" ||
      q.question_type === "DIAGRAM_LABEL"
    ) {
      isCorrect = Boolean(resp.isCorrect);
      if (q.question_type === "FLASHCARD" && isCorrect) {
        flashcardsMasteredDelta += 1;
      }
    } else {
      continue;
    }

    if (PLAY_LAB_QUESTION_TYPES.has(q.question_type) && isCorrect) {
      solvedAnyPlayLab = true;
    }

    totalEvaluated += 1;
    if (isCorrect) correctCount += 1;

    const prevM = masteryMap.get(q.id);
    const nextStreak = isCorrect ? (prevM?.streak_correct ?? 0) + 1 : 0;

    masteryUpserts.push({
      student_id: session.principalId,
      question_id: q.id,
      attempts_count: (prevM?.attempts_count ?? 0) + 1,
      correct_count: (prevM?.correct_count ?? 0) + (isCorrect ? 1 : 0),
      streak_correct: nextStreak,
      is_bookmarked: prevM?.is_bookmarked ?? false,
      last_answered_at: nowIso,
    });

    const prevR = revisionMap.get(q.id);
    let resolvedFromRevision = false;

    if (!isCorrect && q.question_type === "MCQ") {
      // Queue or reset missed MCQs in spaced-repetition Mistake Vault
      revisionUpserts.push({
        student_id: session.principalId,
        question_id: q.id,
        chapter_id: q.chapter_id,
        wrong_count: (prevR?.wrong_count ?? 0) + 1,
        ease_factor: Math.max(1.3, Number(((prevR?.ease_factor ?? 2.5) - 0.2).toFixed(2))),
        interval_days: 1,
        next_review_ist: addDaysIst(todayIst, 1),
        resolved: false,
      });
    } else if (isCorrect && prevR && !prevR.resolved) {
      // 2 consecutive correct answers resolves item out of Revision Queue!
      const shouldResolve = nextStreak >= 2;
      resolvedFromRevision = shouldResolve;
      const nextInterval = shouldResolve ? Math.max(4, prevR.interval_days * 2) : 2;
      revisionUpserts.push({
        student_id: session.principalId,
        question_id: q.id,
        chapter_id: q.chapter_id,
        wrong_count: prevR.wrong_count,
        ease_factor: Math.min(3.0, Number(((prevR.ease_factor ?? 2.5) + 0.1).toFixed(2))),
        interval_days: nextInterval,
        next_review_ist: addDaysIst(todayIst, nextInterval),
        resolved: shouldResolve,
      });
    }

    gradedResults.push({
      questionId: q.id,
      questionType: q.question_type,
      isCorrect,
      correctOption: q.correct_option,
      explanationHi: q.explanation_hi,
      explanationEn: q.explanation_en,
      resolvedFromRevision,
    });
  }

  // 5. Subjective 2M / 5M Self-Check Coach ("Needs Review" vs "Confident")
  for (const check of selfChecks) {
    const q = questionById.get(check.questionId);
    if (!q || (q.question_type !== "SHORT_2M" && q.question_type !== "LONG_5M")) continue;

    const confident = check.status === "CONFIDENT";
    if (confident) solvedAnySubjective = true;

    totalEvaluated += 1;
    if (confident) correctCount += 1;

    const prevM = masteryMap.get(q.id);
    masteryUpserts.push({
      student_id: session.principalId,
      question_id: q.id,
      attempts_count: (prevM?.attempts_count ?? 0) + 1,
      correct_count: (prevM?.correct_count ?? 0) + (confident ? 1 : 0),
      streak_correct: confident ? (prevM?.streak_correct ?? 0) + 1 : 0,
      is_bookmarked: prevM?.is_bookmarked ?? false,
      last_answered_at: nowIso,
    });

    const prevR = revisionMap.get(q.id);
    if (!confident) {
      revisionUpserts.push({
        student_id: session.principalId,
        question_id: q.id,
        chapter_id: q.chapter_id,
        wrong_count: (prevR?.wrong_count ?? 0) + 1,
        ease_factor: 2.3,
        interval_days: 1,
        next_review_ist: addDaysIst(todayIst, 1),
        resolved: false,
      });
    } else if (prevR && !prevR.resolved) {
      revisionUpserts.push({
        student_id: session.principalId,
        question_id: q.id,
        chapter_id: q.chapter_id,
        wrong_count: prevR.wrong_count,
        ease_factor: 2.6,
        interval_days: 4,
        next_review_ist: addDaysIst(todayIst, 4),
        resolved: true,
      });
    }

    gradedResults.push({
      questionId: q.id,
      questionType: q.question_type,
      isCorrect: confident,
      correctOption: null,
      explanationHi: q.model_answer_hi,
      explanationEn: q.model_answer_en,
      resolvedFromRevision: Boolean(confident && prevR && !prevR.resolved),
    });
  }

  if (totalEvaluated === 0) {
    return jsonNoStore(
      { error: "कोई मान्य अभ्यास प्रश्न नहीं मिला।", errorEn: "No valid practice questions matched." },
      { status: 400 }
    );
  }

  // Cap per-session points cleanly so practice rewards honest effort without farming
  const rawPoints = correctCount * 10 + (totalEvaluated - correctCount) * 2;
  const pointsAwarded = Math.min(120, Math.max(2, rawPoints));

  // Guest Student Preview: return exact grading & instant feedback with ZERO database writes
  if (session.isGuest) {
    const prevProg = existingChapterProgRes.data;
    const nextAttempted = (prevProg?.practice_attempted ?? 0) + mcqAttemptedDelta;
    const nextCorrect = (prevProg?.practice_correct ?? 0) + mcqCorrectDelta;
    const nextPlayCompleted = Boolean(prevProg?.play_completed) || solvedAnyPlayLab;
    const nextSubjectiveCompleted =
      Boolean(prevProg?.subjective_completed) || solvedAnySubjective;
    const notesPct = prevProg?.notes_completed ? 100 : prevProg?.notes_progress_pct ?? 0;
    const quizMasteryPct =
      nextAttempted > 0 ? Math.round((nextCorrect / nextAttempted) * 100) : 0;

    const fourStage = computeFourStageProgress({
      notesCompleted: Boolean(prevProg?.notes_completed),
      notesProgressPct: notesPct,
      playCompleted: nextPlayCompleted,
      quizMasteryPct,
      subjectiveCompleted: nextSubjectiveCompleted,
      hasSubjective,
    });
    const finalMasteryPct = Math.max(prevProg?.mastery_pct ?? 0, fourStage.totalPct);

    return jsonNoStore({
      ok: true,
      duplicate: false,
      isGuestPreview: true,
      attemptId,
      totalQuestions: totalEvaluated,
      correctCount,
      accuracyPct: Math.round((correctCount / totalEvaluated) * 100),
      pointsAwarded: 0,
      playCompleted: nextPlayCompleted,
      subjectiveCompleted: nextSubjectiveCompleted,
      chapterMasteryPct: finalMasteryPct,
      fourStage,
      chapterMedal: computeChapterMedal(finalMasteryPct),
      reward: null,
      results: gradedResults,
    });
  }

  // 6. Batch 2: Insert idempotent practice_sessions row AND fetch chapter MCQ mastery in parallel!
  const [sessionInsertRes, allMcqMasteryRes] = await Promise.all([
    supabase.from("practice_sessions").insert({
      attempt_id: attemptId,
      student_id: session.principalId,
      school_udise: session.schoolUdise!,
      subject_id: chapter.subject_id,
      chapter_id: chapter.id,
      mode: mode as PracticeMode,
      total_questions: totalEvaluated,
      correct_count: correctCount,
      points_awarded: pointsAwarded,
      time_spent_seconds: timeSpentSeconds,
    }),
    chapterMcqIds.length > 0
      ? supabase
          .from("student_question_mastery")
          .select("question_id, correct_count")
          .eq("student_id", session.principalId)
          .in("question_id", chapterMcqIds)
      : Promise.resolve({ data: [] as Array<{ question_id: string; correct_count: number }> }),
  ]);

  const sessionInsertErr = sessionInsertRes.error;
  if (sessionInsertErr) {
    if (sessionInsertErr.code === "23505") {
      return jsonNoStore({
        ok: true,
        duplicate: true,
        attemptId,
        totalQuestions: totalEvaluated,
        correctCount,
        pointsAwarded: 0,
        results: gradedResults,
      });
    }
    return jsonNoStore(
      { error: "अभ्यास सहेजने में त्रुटि हुई।", errorEn: "Could not record practice session." },
      { status: 500 }
    );
  }

  // 7. Batch 3: Persist mastery, revision queue, 4-stage chapter progress, AND student points/streak in ONE parallel roundtrip
  const writes: Array<PromiseLike<unknown>> = [];
  if (masteryUpserts.length > 0) {
    writes.push(
      supabase
        .from("student_question_mastery")
        .upsert(masteryUpserts, { onConflict: "student_id,question_id" })
    );
  }
  if (revisionUpserts.length > 0) {
    writes.push(
      supabase
        .from("student_revision_queue")
        .upsert(revisionUpserts, { onConflict: "student_id,question_id" })
    );
  }

  const prevProg = existingChapterProgRes.data;
  // Strictly track Guided Quiz (MCQ) attempts/correctness for Stage 3 mastery
  // so completing a Flashcard, Play Lab, or Subjective self-check never falsely completes Stage 3
  const nextAttempted = (prevProg?.practice_attempted ?? 0) + mcqAttemptedDelta;
  const nextCorrect = (prevProg?.practice_correct ?? 0) + mcqCorrectDelta;
  const nextFlashcards = (prevProg?.flashcards_mastered ?? 0) + flashcardsMasteredDelta;
  const nextPlayCompleted = Boolean(prevProg?.play_completed) || solvedAnyPlayLab;
  const nextSubjectiveCompleted =
    Boolean(prevProg?.subjective_completed) || solvedAnySubjective;
  const notesPct = prevProg?.notes_completed ? 100 : prevProg?.notes_progress_pct ?? 0;
  const lifetimeQuizPct =
    nextAttempted > 0 ? Math.round((nextCorrect / nextAttempted) * 100) : 0;

  // Compute unique chapter MCQs mastered (including newly answered ones) so retrying
  // missed questions lets the student reach 100% cleanly.
  const chapterMcqIdSet = new Set(chapterMcqIds);
  let masteredMcqCount = 0;
  if (chapterMcqIds.length > 0) {
    const masteredSet = new Set<string>(
      (allMcqMasteryRes.data ?? [])
        .filter((m) => m.correct_count > 0)
        .map((m) => m.question_id)
    );
    for (const u of masteryUpserts) {
      if (u.correct_count > 0 && chapterMcqIdSet.has(u.question_id)) {
        masteredSet.add(u.question_id);
      }
    }
    masteredMcqCount = masteredSet.size;
  }

  const uniqueMcqMasteryPct =
    chapterMcqIds.length > 0
      ? Math.round((masteredMcqCount / chapterMcqIds.length) * 100)
      : 0;
  const quizMasteryPct =
    chapterMcqIds.length > 0
      ? Math.max(
          uniqueMcqMasteryPct,
          masteredMcqCount >= Math.min(3, chapterMcqIds.length) ? lifetimeQuizPct : 0
        )
      : lifetimeQuizPct;

  const fourStage = computeFourStageProgress({
    notesCompleted: Boolean(prevProg?.notes_completed),
    notesProgressPct: notesPct,
    playCompleted: nextPlayCompleted,
    quizMasteryPct,
    subjectiveCompleted: nextSubjectiveCompleted,
    hasSubjective,
  });

  const finalMasteryPct = Math.max(prevProg?.mastery_pct ?? 0, fourStage.totalPct);

  writes.push(
    upsertChapterProgressCompat(supabase, {
      student_id: session.principalId,
      chapter_id: chapter.id,
      notes_completed: prevProg?.notes_completed ?? false,
      notes_progress_pct: notesPct,
      play_completed: nextPlayCompleted,
      subjective_completed: nextSubjectiveCompleted,
      flashcards_mastered: nextFlashcards,
      practice_attempted: nextAttempted,
      practice_correct: nextCorrect,
      mastery_pct: finalMasteryPct,
      last_studied_at: nowIso,
    })
  );

  const rewardPromise = awardStudentStudyProgress({
    studentId: session.principalId,
    pointsDelta: pointsAwarded,
    preloadedStudent: studentProfileRes.data,
  });

  const [reward] = await Promise.all([rewardPromise, Promise.all(writes)]);

  return jsonNoStore({
    ok: true,
    duplicate: false,
    attemptId,
    totalQuestions: totalEvaluated,
    correctCount,
    accuracyPct: Math.round((correctCount / totalEvaluated) * 100),
    pointsAwarded,
    playCompleted: nextPlayCompleted,
    subjectiveCompleted: nextSubjectiveCompleted,
    chapterMasteryPct: finalMasteryPct,
    fourStage,
    chapterMedal: computeChapterMedal(finalMasteryPct),
    reward,
    results: gradedResults,
  });
}
