import { z } from "zod";
import { requireRole, jsonNoStore, type SessionContext } from "@/lib/auth/session";
import { validateCsrf } from "@/lib/auth/csrf";
import { getSupabaseAdmin } from "@/lib/supabase/server";
import {
  awardStudentStudyProgress,
  checkActiveLivePinExamLock,
} from "@/app/api/student/_helpers";
import {
  computePredictedBsebBand,
  getModelPaperBlueprint,
  gradeOmrWithAttemptCap,
  type ModelPaperSubmitResponse,
  type WeakChapterItem,
} from "@/lib/exams/bseb-model-paper";

const submitModelPaperSchema = z.object({
  paperKey: z.string().min(1).max(80),
  mode: z.enum(["FULL_BOARD", "MINI_MOCK"]),
  durationSeconds: z.number().int().min(0).max(18000).default(0),
  omrAttemptLimit: z.number().int().min(0).max(100).default(50),
  omrQuestionIds: z.array(z.string().uuid()).max(100).default([]),
  omrAnswers: z
    .record(z.string(), z.enum(["A", "B", "C", "D"]))
    .default({}),
  subjectiveQuestionIds: z.array(z.string().uuid()).max(40).default([]),
  subjectiveEvals: z
    .array(
      z.object({
        questionId: z.string().uuid(),
        awardedMarks: z.number().min(0).max(5),
        checkedStepNos: z.array(z.number().int().min(1).max(20)).max(20).default([]),
      })
    )
    .max(40)
    .default([]),
});

function isGuestSession(session: SessionContext): boolean {
  return Boolean((session as SessionContext & { isGuest?: boolean }).isGuest);
}

function round2(n: number): number {
  return Math.round(n * 100) / 100;
}

function normalizeCorrectOption(
  raw: string | null | undefined
): "A" | "B" | "C" | "D" | null {
  if (!raw) return null;
  const upper = raw.trim().toUpperCase();
  if (upper === "A" || upper === "B" || upper === "C" || upper === "D") {
    return upper;
  }
  return null;
}

export async function POST(request: Request) {
  const csrf = validateCsrf(request);
  if (!csrf.ok) return csrf.response;

  const auth = await requireRole(["student"], request);
  if (!auth.ok) return auth.response;

  const { session } = auth;
  const isGuest = isGuestSession(session);

  let rawBody: unknown;
  try {
    rawBody = await request.json();
  } catch {
    return jsonNoStore(
      { error: "अमान्य अनुरोध।", errorEn: "Invalid request payload." },
      { status: 400 }
    );
  }

  const parsed = submitModelPaperSchema.safeParse(rawBody);
  if (!parsed.success) {
    return jsonNoStore(
      {
        error: "मॉडल पेपर सबमिशन डेटा अमान्य है।",
        errorEn: "Invalid model paper submission data.",
      },
      { status: 400 }
    );
  }

  const payload = parsed.data;
  const blueprint = getModelPaperBlueprint(payload.paperKey);
  if (!blueprint) {
    return jsonNoStore(
      { error: "यह मॉडल पेपर मान्य नहीं है।", errorEn: "Unknown model paper." },
      { status: 404 }
    );
  }

  // Anti-cheat lock check during active live classroom exam
  const lock = await checkActiveLivePinExamLock(session.principalId);
  if (lock.locked) {
    return jsonNoStore(
      {
        locked: true,
        examId: lock.examId,
        examTitle: lock.examTitle,
        error: "लाइव परीक्षा चल रही है — परीक्षा पूरी होने तक मॉडल पेपर लॉक हैं।",
        errorEn:
          "A live classroom exam is active — Model Papers are temporarily locked until you submit.",
      },
      { status: 423 }
    );
  }

  const uniqueOmrIds = Array.from(new Set(payload.omrQuestionIds));
  const uniqueSubjIds = Array.from(new Set(payload.subjectiveQuestionIds));
  const allQuestionIds = Array.from(new Set([...uniqueOmrIds, ...uniqueSubjIds]));

  if (allQuestionIds.length === 0) {
    return jsonNoStore(
      {
        error: "मूल्यांकन के लिए कोई प्रश्न प्राप्त नहीं हुआ।",
        errorEn: "No questions were included in this submission.",
      },
      { status: 400 }
    );
  }

  const supabase = getSupabaseAdmin();
  const { data: dbQuestions, error: qErr } = await supabase
    .from("questions")
    .select(
      "id, subject_id, chapter_id, question_type, correct_option, explanation_hi, explanation_en"
    )
    .in("id", allQuestionIds)
    .eq("bank_pool", "PRACTICE")
    .eq("is_published", true);

  if (qErr || !dbQuestions || dbQuestions.length === 0) {
    return jsonNoStore(
      {
        error: "प्रश्न सत्यापित नहीं हो सके। कृपया पुनः प्रयास करें।",
        errorEn: "Could not verify submitted questions. Please try again.",
      },
      { status: 400 }
    );
  }

  const dbQuestionMap = new Map(dbQuestions.map((q) => [q.id, q]));

  // Keep only verified DB question IDs in original paper order
  const verifiedOmrIds = uniqueOmrIds.filter(
    (id) => dbQuestionMap.get(id)?.question_type === "MCQ"
  );
  const verifiedSubjIds = uniqueSubjIds.filter((id) => {
    const t = dbQuestionMap.get(id)?.question_type;
    return t === "SHORT_2M" || t === "LONG_5M";
  });

  // Enforce strict server-side BSEB OMR attempt cap
  const modeCfg =
    payload.mode === "FULL_BOARD" ? blueprint.fullBoard : blueprint.miniMock;
  const authoritativeOmrLimit = Math.min(
    verifiedOmrIds.length,
    modeCfg.omrMaxMarks,
    payload.omrAttemptLimit > 0 ? payload.omrAttemptLimit : modeCfg.omrMaxMarks
  );

  const omrMetaMap = new Map<
    string,
    {
      correctOption: "A" | "B" | "C" | "D" | null;
      explanationHi: string | null;
      explanationEn: string | null;
    }
  >();

  for (const qid of verifiedOmrIds) {
    const row = dbQuestionMap.get(qid);
    omrMetaMap.set(qid, {
      correctOption: normalizeCorrectOption(row?.correct_option),
      explanationHi: row?.explanation_hi ?? null,
      explanationEn: row?.explanation_en ?? null,
    });
  }

  const omrResult = gradeOmrWithAttemptCap({
    orderedQuestionIds: verifiedOmrIds,
    answers: payload.omrAnswers,
    questionMeta: omrMetaMap,
    attemptLimit: authoritativeOmrLimit,
  });

  // Grade Section B Subjective strictly clamped to verified question max marks (2M or 5M)
  const evalMap = new Map(
    payload.subjectiveEvals.map((e) => [e.questionId, e])
  );

  let subjectiveScore = 0;
  let subjectiveMax = 0;

  // Per-chapter accumulator for weak-chapter diagnosis
  const chapterStats = new Map<
    string,
    { subjectId: string; earned: number; possible: number }
  >();

  const recordChapterScore = (
    chapterId: string,
    subjectId: string,
    earned: number,
    possible: number
  ) => {
    if (!chapterId || possible <= 0) return;
    const prev = chapterStats.get(chapterId) ?? {
      subjectId,
      earned: 0,
      possible: 0,
    };
    prev.earned = round2(prev.earned + earned);
    prev.possible = round2(prev.possible + possible);
    chapterStats.set(chapterId, prev);
  };

  // Track OMR chapter performance (counted attempts + missed questions when attempted < limit)
  for (const item of omrResult.review) {
    const row = dbQuestionMap.get(item.questionId);
    if (!row) continue;
    if (item.counted) {
      recordChapterScore(row.chapter_id, row.subject_id, item.isCorrect ? 1 : 0, 1);
    } else if (
      item.selectedOption === null &&
      omrResult.omrCounted < authoritativeOmrLimit
    ) {
      // Unanswered when student didn't even fill their OMR quota counts softly toward chapter gap
      recordChapterScore(row.chapter_id, row.subject_id, 0, 1);
    }
  }

  for (const qid of verifiedSubjIds) {
    const row = dbQuestionMap.get(qid);
    if (!row) continue;
    const maxMarks = row.question_type === "LONG_5M" ? 5 : 2;
    subjectiveMax += maxMarks;
    const evalItem = evalMap.get(qid);
    const rawAwarded = evalItem ? evalItem.awardedMarks : 0;
    const clamped = round2(Math.max(0, Math.min(maxMarks, rawAwarded)));
    subjectiveScore = round2(subjectiveScore + clamped);
    recordChapterScore(row.chapter_id, row.subject_id, clamped, maxMarks);
  }

  const omrMax = authoritativeOmrLimit;
  const totalMarks = omrMax + subjectiveMax;
  const totalScore = round2(omrResult.omrScore + subjectiveScore);
  const percentage =
    totalMarks > 0 ? round2((totalScore / totalMarks) * 100) : 0;
  const predictedBand = computePredictedBsebBand(percentage);

  // Fetch chapter & subject metadata for rich Weak Chapters Recovery Plan
  const chapterIds = Array.from(chapterStats.keys());
  const subjectIds = Array.from(
    new Set(Array.from(chapterStats.values()).map((c) => c.subjectId))
  );

  const [chaptersRes, subjectsRes] = await Promise.all([
    chapterIds.length > 0
      ? supabase
          .from("chapters")
          .select("id, subject_id, chapter_no, title_hi, title_en")
          .in("id", chapterIds)
      : Promise.resolve({ data: [] }),
    subjectIds.length > 0
      ? supabase
          .from("subjects")
          .select("id, name_hi, name_en")
          .in("id", subjectIds)
      : Promise.resolve({ data: [] }),
  ]);

  const chapterMetaMap = new Map(
    (chaptersRes.data ?? []).map((c) => [c.id, c])
  );
  const subjectMetaMap = new Map(
    (subjectsRes.data ?? []).map((s) => [s.id, s])
  );

  const chapterBreakdown: WeakChapterItem[] = Array.from(chapterStats.entries())
    .map(([chapterId, stat]) => {
      const ch = chapterMetaMap.get(chapterId);
      const subj = subjectMetaMap.get(stat.subjectId);
      const accuracyPct =
        stat.possible > 0 ? Math.round((stat.earned / stat.possible) * 100) : 0;
      return {
        chapterId,
        subjectId: stat.subjectId,
        subjectNameHi: subj?.name_hi ?? blueprint.shortTitleHi,
        subjectNameEn: subj?.name_en ?? blueprint.shortTitleEn,
        chapterNo: ch?.chapter_no ?? 1,
        titleHi: ch?.title_hi ?? "अध्याय",
        titleEn: ch?.title_en ?? "Chapter",
        accuracyPct,
        earned: stat.earned,
        possible: stat.possible,
      };
    })
    .sort((a, b) => a.accuracyPct - b.accuracyPct || b.possible - a.possible);

  const weakChapters = chapterBreakdown
    .filter((ch) => ch.accuracyPct < 75)
    .slice(0, 6);

  const completedAt = new Date().toISOString();
  let saved = false;
  let attemptId: string | null = null;

  // Persist to `public.model_paper_attempts` ONLY for non-guest real students
  if (!isGuest && session.schoolUdise) {
    try {
      const dynamicClient = supabase as unknown as {
        from: (table: string) => {
          insert: (row: Record<string, unknown>) => {
            select: (cols: string) => {
              single: () => Promise<{
                data: { id?: string } | null;
                error: { code?: string; message?: string } | null;
              }>;
            };
          };
        };
      };

      const insertRes = await dynamicClient
        .from("model_paper_attempts")
        .insert({
          student_id: session.principalId,
          school_udise: session.schoolUdise,
          paper_key: blueprint.paperKey,
          subject_id: blueprint.subjectId,
          mode: payload.mode,
          total_marks: totalMarks,
          omr_score: omrResult.omrScore,
          omr_max: omrMax,
          subjective_score: subjectiveScore,
          subjective_max: subjectiveMax,
          total_score: totalScore,
          percentage,
          predicted_bseb_band: predictedBand.labelHi,
          weak_chapters_json: weakChapters,
          duration_seconds: payload.durationSeconds,
          completed_at: completedAt,
        })
        .select("id")
        .single();

      if (!insertRes.error && insertRes.data?.id) {
        saved = true;
        attemptId = insertRes.data.id;
      }
    } catch {
      // Safe graceful fallback if migration 019 is pending
      saved = false;
    }

    // Keep real student's daily study streak & mastery points updated without blocking response
    try {
      const pointsDelta = Math.min(
        40,
        Math.max(5, Math.round((percentage / 100) * (payload.mode === "FULL_BOARD" ? 40 : 20)))
      );
      await awardStudentStudyProgress({
        studentId: session.principalId,
        pointsDelta,
      });
    } catch {
      // Non-critical reward update
    }
  }

  const responsePayload: ModelPaperSubmitResponse = {
    paperKey: blueprint.paperKey,
    mode: payload.mode,
    omrScore: omrResult.omrScore,
    omrMax,
    omrAttempted: omrResult.omrAttempted,
    omrCounted: omrResult.omrCounted,
    omrIgnoredByCap: omrResult.omrIgnoredByCap,
    omrCorrect: omrResult.omrCorrect,
    omrWrong: omrResult.omrWrong,
    subjectiveScore,
    subjectiveMax,
    totalScore,
    totalMarks,
    percentage,
    predictedBand,
    omrReview: omrResult.review,
    chapterBreakdown,
    weakChapters,
    saved,
    isGuestPreview: isGuest,
    attemptId,
    completedAt,
  };

  return jsonNoStore(responsePayload);
}
