import { z } from "zod";
import { requireRole, jsonNoStore, type SessionContext } from "@/lib/auth/session";
import { validateCsrf } from "@/lib/auth/csrf";
import { getSupabaseAdmin } from "@/lib/supabase/server";
import {
  checkActiveLivePinExamLock,
  getStudentAccessibleSubjectIds,
} from "@/app/api/student/_helpers";
import {
  BSEB_CLASS10_MODEL_PAPERS,
  CORE_CLASS10_SUBJECT_IDS,
  computePaperTargets,
  computePredictedBsebBand,
  getModelPaperBlueprint,
  selectCalibratedMcqs,
  selectCalibratedSubjectives,
  type AssembledModelPaper,
  type AssembledOmrQuestion,
  type AssembledSubjectiveQuestion,
  type ModelPaperCatalogItem,
  type ModelPaperMode,
  type SavedModelPaperAttempt,
  type WeakChapterItem,
} from "@/lib/exams/bseb-model-paper";
import type { QuestionRow } from "@/types/database";

const assemblePaperSchema = z.object({
  paperKey: z.string().min(1).max(80),
  mode: z.enum(["FULL_BOARD", "MINI_MOCK"]).default("FULL_BOARD"),
});

function isGuestSession(session: SessionContext): boolean {
  return Boolean((session as SessionContext & { isGuest?: boolean }).isGuest);
}

function isMissingTableOrRelationError(
  err: { code?: string | null; message?: string | null; details?: string | null } | null | undefined
): boolean {
  if (!err) return false;
  if (err.code === "42P01" || err.code === "PGRST205" || err.code === "PGRST204") {
    return true;
  }
  const msg = `${err.message ?? ""} ${err.details ?? ""}`;
  return (
    /relation .* does not exist/i.test(msg) ||
    /Could not find the table/i.test(msg) ||
    /schema cache/i.test(msg)
  );
}

interface RawAttemptRow {
  id: string;
  paper_key: string;
  subject_id: string | null;
  mode: string;
  total_marks: number;
  omr_score: number | string;
  omr_max: number;
  subjective_score: number | string;
  subjective_max: number;
  total_score: number | string;
  percentage: number | string;
  predicted_bseb_band: string;
  weak_chapters_json: unknown;
  duration_seconds: number;
  completed_at: string;
}

function normalizeAttemptRow(row: RawAttemptRow): SavedModelPaperAttempt {
  return {
    id: row.id,
    paper_key: row.paper_key,
    subject_id: row.subject_id,
    mode: row.mode === "MINI_MOCK" ? "MINI_MOCK" : "FULL_BOARD",
    total_marks: Number(row.total_marks) || 0,
    omr_score: Number(row.omr_score) || 0,
    omr_max: Number(row.omr_max) || 0,
    subjective_score: Number(row.subjective_score) || 0,
    subjective_max: Number(row.subjective_max) || 0,
    total_score: Number(row.total_score) || 0,
    percentage: Number(row.percentage) || 0,
    predicted_bseb_band: row.predicted_bseb_band ?? "",
    weak_chapters_json: Array.isArray(row.weak_chapters_json)
      ? (row.weak_chapters_json as WeakChapterItem[])
      : [],
    duration_seconds: Number(row.duration_seconds) || 0,
    completed_at: row.completed_at,
  };
}

/**
 * Fetches all published PRACTICE questions (MCQ, SHORT_2M, LONG_5M) for the given subject IDs,
 * safely paginating past PostgREST's 1000-row ceiling only if needed.
 */
async function fetchPublishedModelQuestions(
  subjectIds: readonly string[],
  selectColumns: string
): Promise<Array<Record<string, unknown>>> {
  const supabase = getSupabaseAdmin();
  const pageSize = 1000;
  const allRows: Array<Record<string, unknown>> = [];

  for (let offset = 0; offset < 5000; offset += pageSize) {
    const { data, error } = await supabase
      .from("questions")
      .select(selectColumns)
      .in("subject_id", [...subjectIds])
      .eq("bank_pool", "PRACTICE")
      .in("question_type", ["MCQ", "SHORT_2M", "LONG_5M"])
      .eq("is_published", true)
      .range(offset, offset + pageSize - 1);

    if (error || !data) break;
    const chunk = data as unknown as Array<Record<string, unknown>>;
    allRows.push(...chunk);
    if (chunk.length < pageSize) break;
  }

  return allRows;
}

export async function GET(request: Request) {
  const auth = await requireRole(["student"], request);
  if (!auth.ok) return auth.response;

  const { session } = auth;
  const studentInfo = session.student!;
  const isGuest = isGuestSession(session);
  const supabase = getSupabaseAdmin();

  const [lock, accessibleIds, questionSummaryRows, attemptsResult] = await Promise.all([
    checkActiveLivePinExamLock(session.principalId),
    getStudentAccessibleSubjectIds(session.principalId, studentInfo.academicYear),
    fetchPublishedModelQuestions(CORE_CLASS10_SUBJECT_IDS, "subject_id, question_type"),
    isGuest
      ? Promise.resolve({ data: [] as RawAttemptRow[], error: null })
      : (async () => {
          // Use dynamic table handle so route works cleanly before & after migration 019
          const dynamicClient = supabase as unknown as {
            from: (table: string) => {
              select: (cols: string) => {
                eq: (col: string, val: string) => {
                  order: (col: string, opts: { ascending: boolean }) => {
                    limit: (n: number) => Promise<{ data: RawAttemptRow[] | null; error: { code?: string; message?: string; details?: string } | null }>;
                  };
                };
              };
            };
          };
          const res = await dynamicClient
            .from("model_paper_attempts")
            .select(
              "id, paper_key, subject_id, mode, total_marks, omr_score, omr_max, subjective_score, subjective_max, total_score, percentage, predicted_bseb_band, weak_chapters_json, duration_seconds, completed_at"
            )
            .eq("student_id", session.principalId)
            .order("completed_at", { ascending: false })
            .limit(30);

          if (res.error && isMissingTableOrRelationError(res.error)) {
            return { data: [] as RawAttemptRow[], error: null };
          }
          return { data: res.data ?? [], error: res.error };
        })(),
  ]);

  if (lock.locked) {
    return jsonNoStore(
      {
        locked: true,
        examId: lock.examId,
        examTitle: lock.examTitle,
        error: "लाइव परीक्षा चल रही है — परीक्षा पूरी होने तक मॉडल पेपर अस्थायी रूप से लॉक हैं।",
        errorEn:
          "A live classroom exam is active — Model Papers are temporarily locked until you submit.",
      },
      { status: 423 }
    );
  }

  // Aggregate live counts per subject
  const countsBySubject = new Map<
    string,
    { mcq: number; short2m: number; long5m: number }
  >();
  for (const subjectId of CORE_CLASS10_SUBJECT_IDS) {
    countsBySubject.set(subjectId, { mcq: 0, short2m: 0, long5m: 0 });
  }

  for (const row of questionSummaryRows) {
    const sid = typeof row.subject_id === "string" ? row.subject_id : "";
    const qType = typeof row.question_type === "string" ? row.question_type : "";
    const bucket = countsBySubject.get(sid);
    if (!bucket) continue;
    if (qType === "MCQ") bucket.mcq += 1;
    else if (qType === "SHORT_2M") bucket.short2m += 1;
    else if (qType === "LONG_5M") bucket.long5m += 1;
  }

  const accessibleSet = new Set(accessibleIds);
  const enrolledCoreSubjects = CORE_CLASS10_SUBJECT_IDS.filter((id) =>
    accessibleSet.has(id)
  );
  const megaSourceSubjects: readonly string[] =
    enrolledCoreSubjects.length > 0 ? enrolledCoreSubjects : CORE_CLASS10_SUBJECT_IDS;

  const recentAttempts: SavedModelPaperAttempt[] = (attemptsResult.data ?? []).map(
    normalizeAttemptRow
  );

  // Per-paper stats from saved attempts
  const attemptsByPaper = new Map<string, SavedModelPaperAttempt[]>();
  for (const att of recentAttempts) {
    const list = attemptsByPaper.get(att.paper_key) ?? [];
    list.push(att);
    attemptsByPaper.set(att.paper_key, list);
  }

  const papers: ModelPaperCatalogItem[] = BSEB_CLASS10_MODEL_PAPERS.map((blueprint) => {
    let availableMcqCount = 0;
    let availableShort2mCount = 0;
    let availableLong5mCount = 0;
    let enrolled = true;

    if (blueprint.isMega) {
      for (const sid of megaSourceSubjects) {
        const b = countsBySubject.get(sid);
        if (b) {
          availableMcqCount += b.mcq;
          availableShort2mCount += b.short2m;
          availableLong5mCount += b.long5m;
        }
      }
      enrolled = true;
    } else if (blueprint.subjectId) {
      const b = countsBySubject.get(blueprint.subjectId);
      availableMcqCount = b?.mcq ?? 0;
      availableShort2mCount = b?.short2m ?? 0;
      availableLong5mCount = b?.long5m ?? 0;
      enrolled =
        enrolledCoreSubjects.length === 0 || accessibleSet.has(blueprint.subjectId);
    }

    const availableTotalQuestions =
      availableMcqCount + availableShort2mCount + availableLong5mCount;
    const paperAttempts = attemptsByPaper.get(blueprint.paperKey) ?? [];
    const bestPercentage =
      paperAttempts.length > 0
        ? Math.max(...paperAttempts.map((a) => a.percentage))
        : null;

    return {
      blueprint,
      enrolled,
      availableMcqCount,
      availableShort2mCount,
      availableLong5mCount,
      availableTotalQuestions,
      readyForFullBoard: availableTotalQuestions >= 4,
      readyForMiniMock: availableTotalQuestions >= 4,
      attemptsCount: paperAttempts.length,
      bestPercentage,
      bestPredictedBand:
        bestPercentage !== null ? computePredictedBsebBand(bestPercentage) : null,
      lastAttemptAt: paperAttempts[0]?.completed_at ?? null,
    };
  });

  const overallBestPct =
    recentAttempts.length > 0
      ? Math.max(...recentAttempts.map((a) => a.percentage))
      : null;

  return jsonNoStore({
    papers,
    recentAttempts: recentAttempts.slice(0, 12),
    isGuestPreview: isGuest,
    studentClassNum: studentInfo.classNum,
    overallBestPct,
  });
}

export async function POST(request: Request) {
  const csrf = validateCsrf(request);
  if (!csrf.ok) return csrf.response;

  const auth = await requireRole(["student"], request);
  if (!auth.ok) return auth.response;

  const { session } = auth;
  const studentInfo = session.student!;
  const isGuest = isGuestSession(session);

  let rawBody: unknown;
  try {
    rawBody = await request.json();
  } catch {
    return jsonNoStore(
      { error: "अमान्य अनुरोध।", errorEn: "Invalid request body." },
      { status: 400 }
    );
  }

  const parsed = assemblePaperSchema.safeParse(rawBody);
  if (!parsed.success) {
    return jsonNoStore(
      { error: "कृपया सही मॉडल पेपर और मोड चुनें।", errorEn: "Invalid model paper selection." },
      { status: 400 }
    );
  }

  const blueprint = getModelPaperBlueprint(parsed.data.paperKey);
  if (!blueprint) {
    return jsonNoStore(
      { error: "यह मॉडल पेपर उपलब्ध नहीं है।", errorEn: "Model paper not found." },
      { status: 404 }
    );
  }

  const mode: ModelPaperMode = parsed.data.mode;
  const supabase = getSupabaseAdmin();

  const [lock, accessibleIds] = await Promise.all([
    checkActiveLivePinExamLock(session.principalId),
    getStudentAccessibleSubjectIds(session.principalId, studentInfo.academicYear),
  ]);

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

  let targetSubjectIds: string[];
  if (blueprint.isMega) {
    const accessibleSet = new Set(accessibleIds);
    const enrolledCore = CORE_CLASS10_SUBJECT_IDS.filter((id) =>
      accessibleSet.has(id)
    );
    targetSubjectIds =
      enrolledCore.length > 0 ? [...enrolledCore] : [...CORE_CLASS10_SUBJECT_IDS];
  } else if (blueprint.subjectId) {
    targetSubjectIds = [blueprint.subjectId];
  } else {
    targetSubjectIds = [...CORE_CLASS10_SUBJECT_IDS];
  }

  // Fetch published PRACTICE questions, chapters, and subjects in parallel
  const [rawQuestions, chaptersRes, subjectsRes] = await Promise.all([
    fetchPublishedModelQuestions(
      targetSubjectIds,
      "id, subject_id, chapter_id, question_type, difficulty_tier, exam_year_tag, q_hi, q_en, options_json, model_answer_hi, model_answer_en, memory_cues_json, marking_scheme_json"
    ),
    supabase
      .from("chapters")
      .select("id, subject_id, chapter_no, title_hi, title_en")
      .in("subject_id", targetSubjectIds)
      .eq("is_published", true),
    supabase
      .from("subjects")
      .select("id, name_hi, name_en")
      .in("id", targetSubjectIds),
  ]);

  const questions = rawQuestions as unknown as QuestionRow[];
  const mcqsPool = questions.filter(
    (q) =>
      q.question_type === "MCQ" &&
      Array.isArray(q.options_json) &&
      q.options_json.length >= 2
  );
  const short2mPool = questions.filter((q) => q.question_type === "SHORT_2M");
  const long5mPool = questions.filter((q) => q.question_type === "LONG_5M");

  if (mcqsPool.length === 0 && short2mPool.length === 0 && long5mPool.length === 0) {
    return jsonNoStore(
      {
        error: "इस विषय के लिए अभी पर्याप्त अभ्यास प्रश्न उपलब्ध नहीं हैं।",
        errorEn: "Not enough practice questions are published for this subject yet.",
      },
      { status: 404 }
    );
  }

  const targets = computePaperTargets({
    blueprint,
    mode,
    availableMcqs: mcqsPool.length,
    availableShort2m: short2mPool.length,
    availableLong5m: long5mPool.length,
  });

  const seed = Date.now() ^ Math.floor(Math.random() * 0x7fffffff);
  const selectedMcqs = selectCalibratedMcqs(mcqsPool, targets.omrOfferCount, seed);
  const selectedSubjectives = selectCalibratedSubjectives({
    short2mPool,
    long5mPool,
    short2mTarget: targets.short2mTarget,
    long5mTarget: targets.long5mTarget,
    subjectiveMaxCap: targets.subjectiveMaxCap,
    seed: seed + 97,
  });

  const chapterMap = new Map(
    (chaptersRes.data ?? []).map((ch) => [ch.id, ch])
  );
  const subjectMap = new Map(
    (subjectsRes.data ?? []).map((s) => [s.id, s])
  );

  // SECURITY: Never send `correct_option` or `explanation_*` for Section A OMR questions!
  const omrQuestions: AssembledOmrQuestion[] = selectedMcqs.map((q, idx) => {
    const ch = chapterMap.get(q.chapter_id);
    const subj = subjectMap.get(q.subject_id);
    return {
      id: q.id,
      orderNo: idx + 1,
      subjectId: q.subject_id,
      subjectNameHi: subj?.name_hi ?? blueprint.shortTitleHi,
      subjectNameEn: subj?.name_en ?? blueprint.shortTitleEn,
      chapterId: q.chapter_id,
      chapterNo: ch?.chapter_no ?? 1,
      chapterTitleHi: ch?.title_hi ?? "अध्याय",
      chapterTitleEn: ch?.title_en ?? "Chapter",
      difficultyTier: q.difficulty_tier,
      examYearTag: q.exam_year_tag ?? null,
      qHi: q.q_hi,
      qEn: q.q_en,
      options: q.options_json ?? [],
    };
  });

  const subjectiveQuestions: AssembledSubjectiveQuestion[] = selectedSubjectives.map(
    (q, idx) => {
      const ch = chapterMap.get(q.chapter_id);
      const subj = subjectMap.get(q.subject_id);
      const isLong = q.question_type === "LONG_5M";
      const marks = isLong ? 5 : 2;
      const defaultScheme = isLong
        ? [
            {
              step_no: 1,
              marks: 1,
              criterion_hi: "स्पष्ट परिचय एवं मुख्य विषयवस्तु की पहचान",
              criterion_en: "Clear introduction and identification of core theme",
            },
            {
              step_no: 2,
              marks: 2,
              criterion_hi: "मुख्य तर्क, तथ्य अथवा उदाहरणों का सटीक प्रस्तुतीकरण",
              criterion_en: "Accurate explanation of main points, facts, or examples",
            },
            {
              step_no: 3,
              marks: 1,
              criterion_hi: "शुद्ध भाषा, सूत्र/तारीख अथवा पाठ्यपुस्तक संदर्भ",
              criterion_en: "Accurate terminology, textbook reference, or key dates",
            },
            {
              step_no: 4,
              marks: 1,
              criterion_hi: "प्रभावी निष्कर्ष और स्पष्ट प्रस्तुति",
              criterion_en: "Clear conclusion and neat board-style presentation",
            },
          ]
        : [
            {
              step_no: 1,
              marks: 1,
              criterion_hi: "सटीक मुख्य तथ्य या परिभाषा",
              criterion_en: "Accurate key fact or definition",
            },
            {
              step_no: 2,
              marks: 1,
              criterion_hi: "उचित उदाहरण या संक्षिप्त स्पष्टीकरण",
              criterion_en: "Appropriate example or concise explanation",
            },
          ];

      const scheme =
        Array.isArray(q.marking_scheme_json) && q.marking_scheme_json.length > 0
          ? q.marking_scheme_json
          : defaultScheme;

      return {
        id: q.id,
        orderNo: idx + 1,
        questionType: isLong ? "LONG_5M" : "SHORT_2M",
        marks,
        subjectId: q.subject_id,
        subjectNameHi: subj?.name_hi ?? blueprint.shortTitleHi,
        subjectNameEn: subj?.name_en ?? blueprint.shortTitleEn,
        chapterId: q.chapter_id,
        chapterNo: ch?.chapter_no ?? 1,
        chapterTitleHi: ch?.title_hi ?? "अध्याय",
        chapterTitleEn: ch?.title_en ?? "Chapter",
        difficultyTier: q.difficulty_tier,
        examYearTag: q.exam_year_tag ?? null,
        qHi: q.q_hi,
        qEn: q.q_en,
        modelAnswerHi: q.model_answer_hi ?? "",
        modelAnswerEn: q.model_answer_en ?? "",
        memoryCues: Array.isArray(q.memory_cues_json) ? q.memory_cues_json : [],
        markingScheme: scheme,
      };
    }
  );

  const omrAttemptLimit = Math.min(omrQuestions.length, targets.omrAttemptLimit);
  const omrMaxMarks = omrAttemptLimit;
  const subjectiveMaxMarks = subjectiveQuestions.reduce((acc, q) => acc + q.marks, 0);
  const actualTotalMarks = omrMaxMarks + subjectiveMaxMarks;

  let scaledNoticeHi: string | null = null;
  let scaledNoticeEn: string | null = null;
  if (targets.isScaled && mode === "FULL_BOARD") {
    scaledNoticeHi = `इस विषय के वर्तमान प्रकाशित प्रश्न बैंक के अनुसार यह पेपर ${actualTotalMarks} अंक (${omrMaxMarks}M OMR + ${subjectiveMaxMarks}M विषयनिष्ठ) पर सटीक रूप से संतुलित किया गया है। प्रतिशत और BSEB अनुमानित अंक पूरी सटीकता से गणना होंगे।`;
    scaledNoticeEn = `Balanced accurately to ${actualTotalMarks} marks (${omrMaxMarks}M OMR + ${subjectiveMaxMarks}M Subjective) based on this subject's currently published question bank. Percentage and predicted BSEB band scale accurately.`;
  }

  const paper: AssembledModelPaper = {
    paperKey: blueprint.paperKey,
    mode,
    bsebCode: blueprint.bsebCode,
    titleHi: blueprint.titleHi,
    titleEn: blueprint.titleEn,
    shortTitleHi: blueprint.shortTitleHi,
    shortTitleEn: blueprint.shortTitleEn,
    isUrduScript: Boolean(blueprint.isUrduScript),
    isMega: Boolean(blueprint.isMega),
    durationMinutes: targets.durationMinutes,
    officialTotalMarks: blueprint.fullBoard.officialTotalMarks,
    internalMarks: blueprint.fullBoard.internalMarks,
    actualTotalMarks,
    omrOfferedCount: omrQuestions.length,
    omrAttemptLimit,
    omrMaxMarks,
    subjectiveMaxMarks,
    scaledNoticeHi,
    scaledNoticeEn,
    omrQuestions,
    subjectiveQuestions,
    generatedAt: new Date().toISOString(),
  };

  return jsonNoStore({
    paper,
    isGuestPreview: isGuest,
  });
}
