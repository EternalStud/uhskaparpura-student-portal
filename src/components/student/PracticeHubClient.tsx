"use client";

import React, { useCallback, useEffect, useMemo, useRef, useState } from "react";
import Link from "next/link";
import { useRouter } from "next/navigation";
import {
  ArrowLeft,
  ArrowRight,
  Award,
  BookOpen,
  CheckCircle2,
  ClipboardList,
  Flame,
  HelpCircle,
  History,
  Keyboard,
  Layers,
  Lightbulb,
  Lock,
  PenTool,
  RefreshCw,
  RotateCcw,
  ShieldCheck,
  Sparkles,
  Table2,
  Target,
  Volume2,
  XCircle,
} from "lucide-react";
import type {
  ChapterRow,
  DifficultyTier,
  PracticeMode,
  QuestionRow,
  SubjectRow,
} from "@/types/database";
import type { FourStageProgressResult } from "@/lib/progress/four-stage";
import { buildSafePdfTitle, formatClassLabel } from "@/lib/print/pdf-filename";
import { BiText, useLanguage } from "@/components/providers/LanguageProvider";
import {
  Badge,
  BiMathText,
  Button,
  Card,
  MathMarkdown,
  ReadAloudButton,
  startNavigationProgress,
  useToast,
} from "@/components/ui";
import { hasUrduScript } from "@/lib/i18n/script";
import {
  BilingualDiagramRenderer,
  type InteractiveDiagramHotspot,
} from "@/components/visual";
import { FourStageProgressBar } from "./FourStageProgressBar";
import {
  ExcelSandboxLab,
  ScenarioLab,
  SentenceBuilderLab,
  ShortcutStudioLab,
} from "./labs";
import { cn } from "@/components/ui/cn";

type EnrichedQuestion = QuestionRow & {
  mastery?: {
    attempts_count: number;
    correct_count: number;
    streak_correct: number;
  } | null;
  inRevisionQueue?: boolean;
};

interface PracticeApiResponse {
  locked?: boolean;
  examId?: string;
  examTitle?: string;
  error?: string;
  errorEn?: string;
  chapter?: ChapterRow;
  subject?: SubjectRow | null;
  nextChapter?: {
    id: string;
    chapter_no: number;
    title_hi: string;
    title_en: string;
  } | null;
  fourStage?: FourStageProgressResult;
  buckets?: {
    sentenceBuilders?: EnrichedQuestion[];
    shortcutStudios?: EnrichedQuestion[];
    excelSandboxes?: EnrichedQuestion[];
    scenarioLabs?: EnrichedQuestion[];
    flashcards: EnrichedQuestion[];
    matchPairs: EnrichedQuestion[];
    diagramLabels: EnrichedQuestion[];
    mcqs: EnrichedQuestion[];
    shortAnswers: EnrichedQuestion[];
    longAnswers: EnrichedQuestion[];
    pyqQuestions: EnrichedQuestion[];
    revisionQuestions: EnrichedQuestion[];
  };
  counts?: {
    total: number;
    visualPlay: number;
    sentenceBuilders?: number;
    shortcutStudios?: number;
    excelSandboxes?: number;
    scenarioLabs?: number;
    flashcards?: number;
    matchPairs?: number;
    diagramLabels?: number;
    mcqs: number;
    subjective: number;
    pyq: number;
    revision: number;
  };
}

type PlaySubMode =
  | "ALL"
  | "SENTENCE_BUILDER"
  | "SHORTCUT_STUDIO"
  | "EXCEL_SANDBOX"
  | "SCENARIO_LAB"
  | "FLASHCARD"
  | "MATCH_PAIRS"
  | "DIAGRAM_LABEL";

interface OmrApiResponse {
  locked?: boolean;
  examId?: string;
  omr?: {
    totalQuestions: number;
    attemptLimit: number;
    questions: EnrichedQuestion[];
  };
}

type PracticeTab = "visual" | "mcq" | "subjective" | "pyq" | "omr" | "revision";

function newAttemptUuid(): string {
  if (typeof crypto !== "undefined" && typeof crypto.randomUUID === "function") {
    return crypto.randomUUID();
  }
  return "xxxxxxxx-xxxx-4xxx-yxxx-xxxxxxxxxxxx".replace(/[xy]/g, (ch) => {
    const r = (Math.random() * 16) | 0;
    const v = ch === "x" ? r : (r & 0x3) | 0x8;
    return v.toString(16);
  });
}

export function PracticeHubClient({
  chapterId,
  initialTab,
}: {
  chapterId: string;
  initialTab?: string;
}) {
  const router = useRouter();
  const { lang, t } = useLanguage();
  const toast = useToast();

  const resolvedInitialTab: PracticeTab =
    initialTab === "visual" ||
    initialTab === "mcq" ||
    initialTab === "subjective" ||
    initialTab === "pyq" ||
    initialTab === "omr" ||
    initialTab === "revision"
      ? initialTab
      : "visual";

  const [tab, setTab] = useState<PracticeTab>(resolvedInitialTab);
  const [playSubMode, setPlaySubMode] = useState<PlaySubMode>("ALL");
  const [loading, setLoading] = useState(true);
  const [data, setData] = useState<PracticeApiResponse | null>(null);
  const tierDefaultedRef = useRef(false);
  const celebratedBoardUnlockRef = useRef(false);
  const pendingMcqRef = useRef<Set<string>>(new Set());
  const pendingSelfCheckRef = useRef<Set<string>>(new Set());
  const tRef = useRef(t);
  tRef.current = t;

  const practiceTitle = useMemo(() => {
    if (!data?.chapter) return null;
    const ch = data.chapter;
    const subj = data.subject;
    return lang === "HI"
      ? buildSafePdfTitle([
          formatClassLabel(subj?.class_num, "HI"),
          subj?.name_hi,
          `अध्याय ${ch.chapter_no} ${ch.title_hi}`,
          "अभ्यास",
        ])
      : buildSafePdfTitle([
          formatClassLabel(subj?.class_num, "EN"),
          subj?.name_en,
          `Ch ${ch.chapter_no} ${ch.title_en}`,
          "Practice",
        ]);
  }, [data?.chapter, data?.subject, lang]);

  useEffect(() => {
    if (!practiceTitle || typeof document === "undefined") return;
    const prev = document.title;
    document.title = practiceTitle;
    return () => {
      document.title = prev;
    };
  }, [practiceTitle]);

  // Visual Play state
  const [flippedCards, setFlippedCards] = useState<Record<string, boolean>>({});
  const [masteredFlashcards, setMasteredFlashcards] = useState<Record<string, boolean>>({});
  const [matchSelectedLeft, setMatchSelectedLeft] = useState<Record<string, string | null>>({});
  const [matchAssignments, setMatchAssignments] = useState<Record<string, Record<string, string>>>({});
  const [matchChecked, setMatchChecked] = useState<Record<string, boolean>>({});
  const [activeHotspot, setActiveHotspot] = useState<Record<string, string | null>>({});
  const [diagramAnswers, setDiagramAnswers] = useState<Record<string, Record<string, string>>>({});
  const [diagramChecked, setDiagramChecked] = useState<Record<string, boolean>>({});

  // 3-Tier Objective Ladder state
  const [tierFilter, setTierFilter] = useState<"ALL" | DifficultyTier>("ALL");
  const [mcqSelected, setMcqSelected] = useState<Record<string, "A" | "B" | "C" | "D">>({});
  const [mcqGraded, setMcqGraded] = useState<
    Record<string, { isCorrect: boolean; correctOption: string | null }>
  >({});
  const [clueOpen, setClueOpen] = useState<Record<string, boolean>>({});
  const [narrowedOptions, setNarrowedOptions] = useState<Record<string, string[]>>({});
  const [focusStreak, setFocusStreak] = useState(0);

  // Subjective Coach state
  const [subjFilter, setSubjFilter] = useState<"ALL" | "SHORT_2M" | "LONG_5M">("ALL");
  const [openAnswers, setOpenAnswers] = useState<Record<string, boolean>>({});
  const [selfCheckState, setSelfCheckState] = useState<
    Record<string, "CONFIDENT" | "NEEDS_REVIEW">
  >({});

  // OMR 50% Simulator state
  const [omrLoading, setOmrLoading] = useState(false);
  const [omrError, setOmrError] = useState<string | null>(null);
  const [omrData, setOmrData] = useState<OmrApiResponse["omr"] | null>(null);
  const omrFetchedForChapterRef = React.useRef<string | null>(null);
  const [omrAnswers, setOmrAnswers] = useState<Record<string, "A" | "B" | "C" | "D">>({});
  const [omrSubmitted, setOmrSubmitted] = useState<{
    correct: number;
    attempted: number;
    attemptLimit: number;
    pointsAwarded: number;
    byQuestion: Record<string, { isCorrect: boolean; correctOption: string | null }>;
  } | null>(null);
  const [omrSubmitting, setOmrSubmitting] = useState(false);

  const loadPractice = useCallback(async () => {
    setLoading(true);
    try {
      const res = await fetch(`/api/practice/${encodeURIComponent(chapterId)}`, {
        cache: "no-store",
      });
      const json = (await res.json()) as PracticeApiResponse;
      setData(json);
      if (!tierDefaultedRef.current && json.buckets?.mcqs) {
        tierDefaultedRef.current = true;
        const hasFoundation = json.buckets.mcqs.some(
          (q) => q.difficulty_tier === "FOUNDATION"
        );
        if (hasFoundation) {
          setTierFilter("FOUNDATION");
        }
      }
    } catch {
      setData({
        error: "अभ्यास प्रश्न लोड नहीं हो सके।",
        errorEn: "Unable to load practice questions.",
      });
    } finally {
      setLoading(false);
    }
  }, [chapterId]);

  useEffect(() => {
    loadPractice();
  }, [loadPractice]);

  // Lazy-load OMR 50% sheet when user switches to OMR tab (without t or omrLoading in deps!)
  const loadOmrSheet = useCallback(async () => {
    setOmrLoading(true);
    setOmrError(null);
    try {
      const r = await fetch(`/api/practice/${encodeURIComponent(chapterId)}?mode=omr`, {
        cache: "no-store",
      });
      const json = (await r.json()) as OmrApiResponse & { error?: string; errorEn?: string };
      if (!r.ok) {
        setOmrError(tRef.current(json.error ?? "OMR लोड नहीं हो सका।", json.errorEn ?? "Could not load OMR."));
        return;
      }
      if (json.omr) {
        setOmrData(json.omr);
      } else {
        setOmrData({ totalQuestions: 0, attemptLimit: 0, questions: [] });
      }
    } catch {
      setOmrError(tRef.current("नेटवर्क त्रुटि: OMR लोड नहीं हो सका।", "Network error loading OMR sheet."));
    } finally {
      setOmrLoading(false);
    }
  }, [chapterId]);

  useEffect(() => {
    if (tab !== "omr") return;
    if (omrFetchedForChapterRef.current === chapterId && omrData) return;
    omrFetchedForChapterRef.current = chapterId;
    loadOmrSheet();
  }, [tab, chapterId, omrData, loadOmrSheet]);

  const applyLocalSolvedQuestions = useCallback((solvedIds: Set<string>) => {
    if (solvedIds.size === 0) return;
    setData((prev) => {
      if (!prev?.buckets) return prev;
      const markSolved = (arr: EnrichedQuestion[]) =>
        arr.map((q) =>
          solvedIds.has(q.id)
            ? {
                ...q,
                mastery: {
                  attempts_count: (q.mastery?.attempts_count ?? 0) + 1,
                  correct_count: (q.mastery?.correct_count ?? 0) + 1,
                  streak_correct: (q.mastery?.streak_correct ?? 0) + 1,
                },
              }
            : q
        );
      return {
        ...prev,
        buckets: {
          ...prev.buckets,
          sentenceBuilders: markSolved(prev.buckets.sentenceBuilders ?? []),
          shortcutStudios: markSolved(prev.buckets.shortcutStudios ?? []),
          excelSandboxes: markSolved(prev.buckets.excelSandboxes ?? []),
          scenarioLabs: markSolved(prev.buckets.scenarioLabs ?? []),
          flashcards: markSolved(prev.buckets.flashcards ?? []),
          matchPairs: markSolved(prev.buckets.matchPairs ?? []),
          diagramLabels: markSolved(prev.buckets.diagramLabels ?? []),
          mcqs: markSolved(prev.buckets.mcqs ?? []),
          shortAnswers: markSolved(prev.buckets.shortAnswers ?? []),
          longAnswers: markSolved(prev.buckets.longAnswers ?? []),
          pyqQuestions: markSolved(prev.buckets.pyqQuestions ?? []),
          revisionQuestions: markSolved(prev.buckets.revisionQuestions ?? []),
        },
      };
    });
  }, []);

  const submitSinglePractice = async (
    payload: {
      mode: PracticeMode;
      responses?: Array<{
        questionId: string;
        selectedOption?: "A" | "B" | "C" | "D";
        isCorrect?: boolean;
        submittedSentence?: string;
        submittedKeys?: string[];
        submittedFormula?: string;
        selectedChoiceId?: string;
      }>;
      selfChecks?: Array<{ questionId: string; status: "CONFIDENT" | "NEEDS_REVIEW" }>;
    },
    options?: { skipLocalMasteryBump?: boolean }
  ) => {
    try {
      const res = await fetch("/api/practice/submit", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({
          attemptId: newAttemptUuid(),
          chapterId,
          mode: payload.mode,
          responses: payload.responses ?? [],
          selfChecks: payload.selfChecks ?? [],
        }),
      });
      const json = (await res.json().catch(() => ({}))) as {
        ok?: boolean;
        locked?: boolean;
        pointsAwarded?: number;
        correctCount?: number;
        fourStage?: FourStageProgressResult;
        results?: Array<{
          questionId: string;
          isCorrect: boolean;
          correctOption: string | null;
          resolvedFromRevision: boolean;
        }>;
        error?: string;
        errorEn?: string;
      };
      if (!res.ok || !json.ok) {
        return {
          ok: false,
          locked: json.locked,
          error: json.error ?? "अभ्यास सहेजा नहीं जा सका।",
          errorEn: json.errorEn ?? "Could not save practice answer.",
        };
      }

      const solvedIds = options?.skipLocalMasteryBump
        ? new Set<string>()
        : new Set(
            (json.results ?? []).filter((r) => r.isCorrect).map((r) => r.questionId)
          );

      setData((prev) => {
        if (!prev) return prev;
        let nextBuckets = prev.buckets;
        if (nextBuckets && solvedIds.size > 0) {
          const markSolved = (arr: EnrichedQuestion[]) =>
            arr.map((q) =>
              solvedIds.has(q.id)
                ? {
                    ...q,
                    mastery: {
                      attempts_count: (q.mastery?.attempts_count ?? 0) + 1,
                      correct_count: (q.mastery?.correct_count ?? 0) + 1,
                      streak_correct: (q.mastery?.streak_correct ?? 0) + 1,
                    },
                  }
                : q
            );
          nextBuckets = {
            ...nextBuckets,
            sentenceBuilders: markSolved(nextBuckets.sentenceBuilders ?? []),
            shortcutStudios: markSolved(nextBuckets.shortcutStudios ?? []),
            excelSandboxes: markSolved(nextBuckets.excelSandboxes ?? []),
            scenarioLabs: markSolved(nextBuckets.scenarioLabs ?? []),
            flashcards: markSolved(nextBuckets.flashcards ?? []),
            matchPairs: markSolved(nextBuckets.matchPairs ?? []),
            diagramLabels: markSolved(nextBuckets.diagramLabels ?? []),
            mcqs: markSolved(nextBuckets.mcqs ?? []),
            shortAnswers: markSolved(nextBuckets.shortAnswers ?? []),
            longAnswers: markSolved(nextBuckets.longAnswers ?? []),
            pyqQuestions: markSolved(nextBuckets.pyqQuestions ?? []),
            revisionQuestions: markSolved(nextBuckets.revisionQuestions ?? []),
          };
        }
        return {
          ...prev,
          fourStage: json.fourStage ?? prev.fourStage,
          buckets: nextBuckets,
        };
      });
      return json;
    } catch {
      return {
        ok: false,
        error: "नेटवर्क त्रुटि — उत्तर सहेजा नहीं जा सका।",
        errorEn: "Network issue — could not save your answer. Please tap again.",
      };
    }
  };

  const handleMcqChoose = (
    q: EnrichedQuestion,
    optKey: "A" | "B" | "C" | "D",
    isRevision = false
  ) => {
    if (mcqGraded[q.id] || pendingMcqRef.current.has(q.id)) return;
    pendingMcqRef.current.add(q.id);

    const prevStreak = focusStreak;
    const prevMastery = q.mastery ? { ...q.mastery } : null;
    const hasLocalKey = Boolean(q.correct_option);
    const optimisticCorrect = hasLocalKey ? q.correct_option === optKey : false;

    // 0ms INSTANT optimistic visual selection, grading, streak & explanation reveal
    setMcqSelected((prev) => ({ ...prev, [q.id]: optKey }));
    if (hasLocalKey) {
      setMcqGraded((prev) => ({
        ...prev,
        [q.id]: {
          isCorrect: optimisticCorrect,
          correctOption: q.correct_option,
        },
      }));
      setFocusStreak(optimisticCorrect ? prevStreak + 1 : 0);
      if (optimisticCorrect) {
        applyLocalSolvedQuestions(new Set([q.id]));
      }
    }

    // Background authoritative sync with safe rollback on failure
    void (async () => {
      try {
        const result = await submitSinglePractice(
          {
            mode: isRevision ? "REVISION_DRILL" : "MCQ_PRACTICE",
            responses: [{ questionId: q.id, selectedOption: optKey }],
          },
          { skipLocalMasteryBump: hasLocalKey && optimisticCorrect }
        );

        if (!result.ok) {
          // Graceful rollback on network failure or active live-exam lock
          setMcqSelected((prev) => {
            const copy = { ...prev };
            delete copy[q.id];
            return copy;
          });
          setMcqGraded((prev) => {
            const copy = { ...prev };
            delete copy[q.id];
            return copy;
          });
          setFocusStreak(prevStreak);
          if (hasLocalKey && optimisticCorrect) {
            setData((prev) => {
              if (!prev?.buckets) return prev;
              const restore = (arr: EnrichedQuestion[]) =>
                arr.map((item) => (item.id === q.id ? { ...item, mastery: prevMastery } : item));
              return {
                ...prev,
                buckets: {
                  ...prev.buckets,
                  mcqs: restore(prev.buckets.mcqs ?? []),
                  pyqQuestions: restore(prev.buckets.pyqQuestions ?? []),
                  revisionQuestions: restore(prev.buckets.revisionQuestions ?? []),
                },
              };
            });
          }
          toast.error(
            t("उत्तर सहेजा नहीं जा सका", "Could not save answer"),
            t(result.error ?? "कृपया पुनः प्रयास करें।", result.errorEn ?? "Please try again.")
          );
          return;
        }

        const graded = result.results?.[0];
        const serverCorrect = graded ? graded.isCorrect : optimisticCorrect;
        const serverOption = graded ? graded.correctOption : q.correct_option;

        if (!hasLocalKey || serverCorrect !== optimisticCorrect || serverOption !== q.correct_option) {
          setMcqGraded((prev) => ({
            ...prev,
            [q.id]: { isCorrect: serverCorrect, correctOption: serverOption },
          }));
          setFocusStreak(serverCorrect ? prevStreak + 1 : 0);
        }

        if (serverCorrect && graded?.resolvedFromRevision) {
          toast.success(
            t("दोहराव पूरा हुआ!", "Mastered from Revision Queue!"),
            t(
              "लगातार 2 सही उत्तर — यह प्रश्न अब आपकी दोहराव सूची से हल हो गया।",
              "2 consecutive correct answers — cleared from your revision queue."
            )
          );
        }
      } finally {
        pendingMcqRef.current.delete(q.id);
      }
    })();
  };

  const handleNarrowChoices = (q: EnrichedQuestion) => {
    if (!q.options_json || !q.correct_option || narrowedOptions[q.id]) return;
    const wrongKeys = q.options_json
      .map((o) => o.key)
      .filter((k) => k !== q.correct_option);
    // Eliminate 2 distractors gently to help struggling students reason clearly
    setNarrowedOptions((prev) => ({
      ...prev,
      [q.id]: wrongKeys.slice(0, 2),
    }));
  };

  const handleSelfCheck = (q: EnrichedQuestion, status: "CONFIDENT" | "NEEDS_REVIEW") => {
    if (pendingSelfCheckRef.current.has(q.id)) return;
    pendingSelfCheckRef.current.add(q.id);

    const prevStatus = selfCheckState[q.id];
    // 0ms optimistic update
    setSelfCheckState((prev) => ({ ...prev, [q.id]: status }));

    void (async () => {
      try {
        const res = await submitSinglePractice({
          mode: "SUBJECTIVE_SELF_CHECK",
          selfChecks: [{ questionId: q.id, status }],
        });
        if (!res.ok) {
          setSelfCheckState((prev) => {
            const copy = { ...prev };
            if (prevStatus) copy[q.id] = prevStatus;
            else delete copy[q.id];
            return copy;
          });
          toast.error(
            t("सहेजा नहीं जा सका", "Could not save self-check"),
            t(res.error ?? "कृपया पुनः प्रयास करें।", res.errorEn ?? "Please try again.")
          );
          return;
        }
        toast.info(
          status === "CONFIDENT"
            ? t("बहुत बढ़िया! तैयार चिह्नित किया गया", "Great! Marked as Confident")
            : t("दोहराव सूची में जोड़ा गया", "Added to Your Revision Queue"),
          status === "CONFIDENT"
            ? t(`+${res.pointsAwarded ?? 10} अध्ययन अंक`, `+${res.pointsAwarded ?? 10} mastery points`)
            : t("हम आपको कल इसे फिर से दोहराने की याद दिलाएँगे।", "We will remind you to revise this tomorrow.")
        );
      } finally {
        pendingSelfCheckRef.current.delete(q.id);
      }
    })();
  };

  const handleOmrBubble = (qId: string, key: "A" | "B" | "C" | "D") => {
    if (omrSubmitted || !omrData) return;
    setOmrAnswers((prev) => {
      // Allow toggling off if tapping same bubble
      if (prev[qId] === key) {
        const copy = { ...prev };
        delete copy[qId];
        return copy;
      }
      // Enforce strict BSEB 50% attempt cap!
      const alreadyAnswered = qId in prev;
      const count = Object.keys(prev).length;
      if (!alreadyAnswered && count >= omrData.attemptLimit) {
        toast.warning(
          t(
            `बिहार बोर्ड 50% नियम: अधिकतम ${omrData.attemptLimit} प्रश्न चुनें`,
            `BSEB 50% Rule: Maximum ${omrData.attemptLimit} questions allowed`
          ),
          t(
            "कोई अन्य प्रश्न चुनने के लिए पहले किसी भरे हुए गोले पर दुबारा टैप कर हटाएँ।",
            "Tap an already filled bubble to unselect it before choosing another question."
          )
        );
        return prev;
      }
      return { ...prev, [qId]: key };
    });
  };

  const handleOmrSubmit = async () => {
    if (!omrData || omrSubmitting) return;
    const entries = Object.entries(omrAnswers);
    if (entries.length === 0) {
      toast.warning(t("कम से कम 1 गोला भरें", "Fill at least 1 OMR bubble first"));
      return;
    }

    // 0ms INSTANT optimistic OMR evaluation using practice question answer keys
    const qById = new Map(omrData.questions.map((q) => [q.id, q]));
    const optimisticByQuestion: Record<string, { isCorrect: boolean; correctOption: string | null }> = {};
    let optimisticCorrect = 0;
    for (const [questionId, selectedOption] of entries) {
      const q = qById.get(questionId);
      const correctOption = q?.correct_option ?? null;
      const isCorrect = Boolean(correctOption && correctOption === selectedOption);
      if (isCorrect) optimisticCorrect += 1;
      optimisticByQuestion[questionId] = { isCorrect, correctOption };
    }
    const optimisticPts = Math.min(
      120,
      Math.max(2, optimisticCorrect * 10 + (entries.length - optimisticCorrect) * 2)
    );

    setOmrSubmitted({
      correct: optimisticCorrect,
      attempted: entries.length,
      attemptLimit: omrData.attemptLimit,
      pointsAwarded: optimisticPts,
      byQuestion: optimisticByQuestion,
    });
    setOmrSubmitting(true);

    try {
      const res = await submitSinglePractice({
        mode: "MCQ_PRACTICE",
        responses: entries.map(([questionId, selectedOption]) => ({
          questionId,
          selectedOption,
        })),
      });
      if (!res.ok) {
        // Safe rollback so student can retry
        setOmrSubmitted(null);
        toast.error(
          t("OMR शीट सहेजी नहीं जा सकी", "Could not save OMR sheet"),
          t(res.error ?? "कृपया पुनः प्रयास करें।", res.errorEn ?? "Please try again.")
        );
        return;
      }
      const byQuestion: Record<string, { isCorrect: boolean; correctOption: string | null }> = {};
      for (const r of res.results ?? []) {
        byQuestion[r.questionId] = { isCorrect: r.isCorrect, correctOption: r.correctOption };
      }
      setOmrSubmitted({
        correct: res.correctCount ?? optimisticCorrect,
        attempted: entries.length,
        attemptLimit: omrData.attemptLimit,
        pointsAwarded: res.pointsAwarded ?? optimisticPts,
        byQuestion: Object.keys(byQuestion).length > 0 ? byQuestion : optimisticByQuestion,
      });
      toast.success(
        t("OMR शीट जाँची गई!", "OMR Sheet Evaluated!"),
        t(
          `आपने ${entries.length} में से ${res.correctCount ?? optimisticCorrect} सही उत्तर दिए (+${res.pointsAwarded ?? optimisticPts} अंक)।`,
          `You scored ${res.correctCount ?? optimisticCorrect} out of ${entries.length} attempted (+${res.pointsAwarded ?? optimisticPts} pts).`
        )
      );
    } finally {
      setOmrSubmitting(false);
    }
  };

  const filteredMcqs = useMemo(() => {
    const list = data?.buckets?.mcqs ?? [];
    if (tierFilter === "ALL") return list;
    return list.filter((q) => q.difficulty_tier === tierFilter);
  }, [data, tierFilter]);

  const foundationStats = useMemo(() => {
    const allMcqs = data?.buckets?.mcqs ?? [];
    const foundList = allMcqs.filter((q) => q.difficulty_tier === "FOUNDATION");
    const total = foundList.length;
    if (total === 0) {
      return { total: 0, attempted: 0, correct: 0, pct: 100, boardUnlocked: true };
    }
    let attempted = 0;
    let correct = 0;
    for (const q of foundList) {
      const local = mcqGraded[q.id];
      if (local) {
        attempted += 1;
        if (local.isCorrect) correct += 1;
      } else if (q.mastery && q.mastery.attempts_count > 0) {
        attempted += 1;
        if (q.mastery.correct_count > 0) correct += 1;
      }
    }
    const pct = attempted > 0 ? Math.round((correct / attempted) * 100) : 0;
    const minNeeded = Math.min(2, total);
    const boardUnlocked = attempted >= minNeeded && pct >= 60;
    return { total, attempted, correct, pct, boardUnlocked };
  }, [data, mcqGraded]);

  useEffect(() => {
    if (
      foundationStats.total > 0 &&
      foundationStats.boardUnlocked &&
      Object.keys(mcqGraded).length > 0 &&
      !celebratedBoardUnlockRef.current
    ) {
      celebratedBoardUnlockRef.current = true;
      toast.success(
        t("बधाई हो! बोर्ड एवं टॉपर स्तर अनलॉक हुआ!", "Unlocked! Board & Topper Tiers Ready!"),
        t(
          "आपने बुनियादी स्तर पर 60%+ सटीकता हासिल कर ली — अब बोर्ड परीक्षा के प्रश्न आज़माएँ!",
          "You scored 60%+ on Foundation — you're ready to conquer Board & Topper questions!"
        )
      );
    }
  }, [foundationStats, mcqGraded, t, toast]);

  const filteredSubjectives = useMemo(() => {
    if (!data?.buckets) return [];
    const shortList = data.buckets.shortAnswers ?? [];
    const longList = data.buckets.longAnswers ?? [];
    if (subjFilter === "SHORT_2M") return shortList;
    if (subjFilter === "LONG_5M") return longList;
    return [...shortList, ...longList];
  }, [data, subjFilter]);

  if (loading) {
    return (
      <div className="space-y-4 animate-pulse">
        <div className="h-10 w-1/2 rounded-lg bg-surface-subtle" />
        <div className="h-14 rounded-paper bg-surface-subtle" />
        <div className="h-72 rounded-paper bg-surface-subtle" />
      </div>
    );
  }

  if (data?.locked) {
    return (
      <Card variant="warm" className="max-w-xl mx-auto text-center py-8 space-y-4">
        <div className="mx-auto inline-flex h-14 w-14 items-center justify-center rounded-full bg-amber-soft text-amber-ink">
          <Lock className="h-7 w-7" />
        </div>
        <h1 className="text-xl font-bold text-ink">
          {t("लाइव परीक्षा चल रही है", "Live Classroom Exam Active")}
        </h1>
        <p className="text-sm text-ink-secondary">
          {t(
            data.error ?? "लाइव परीक्षा पूरी होने तक अभ्यास लॉक है।",
            data.errorEn ?? "Practice is temporarily locked until your live exam finishes."
          )}
        </p>
        {data.examId && (
          <Link href={`/student/exams/${data.examId}`}>
            <Button variant="primary" size="lg">
              {t("लाइव परीक्षा पर वापस जाएँ", "Return to Live Exam")}
            </Button>
          </Link>
        )}
      </Card>
    );
  }

  if (!data?.chapter || !data.buckets) {
    return (
      <Card className="max-w-xl mx-auto text-center py-8 space-y-3">
        <p className="text-sm font-semibold text-crimson-ink">
          {t(data?.error ?? "अभ्यास लोड नहीं हो सका।", data?.errorEn ?? "Unable to load practice hub.")}
        </p>
        <Link href="/student">
          <Button variant="secondary" leftIcon={<ArrowLeft className="h-4 w-4" />}>
            {t("पढ़ाई होम पर जाएँ", "Back to Study Home")}
          </Button>
        </Link>
      </Card>
    );
  }

  const { chapter, subject, buckets, counts } = data;
  const sentenceBuilders = buckets.sentenceBuilders ?? [];
  const shortcutStudios = buckets.shortcutStudios ?? [];
  const excelSandboxes = buckets.excelSandboxes ?? [];
  const scenarioLabs = buckets.scenarioLabs ?? [];

  const playSubOptions: Array<{
    id: PlaySubMode;
    hi: string;
    en: string;
    count: number;
    icon: React.ReactNode;
  }> = [
    ...(sentenceBuilders.length > 0
      ? [
          {
            id: "SENTENCE_BUILDER" as const,
            hi: "वाक्य निर्माण",
            en: "Sentence Builder",
            count: sentenceBuilders.length,
            icon: <Sparkles className="h-3.5 w-3.5" />,
          },
        ]
      : []),
    ...(shortcutStudios.length > 0
      ? [
          {
            id: "SHORTCUT_STUDIO" as const,
            hi: "शॉर्टकट स्टूडियो",
            en: "Shortcut Studio",
            count: shortcutStudios.length,
            icon: <Keyboard className="h-3.5 w-3.5" />,
          },
        ]
      : []),
    ...(excelSandboxes.length > 0
      ? [
          {
            id: "EXCEL_SANDBOX" as const,
            hi: "एक्सेल सैंडबॉक्स",
            en: "Excel Sandbox",
            count: excelSandboxes.length,
            icon: <Table2 className="h-3.5 w-3.5" />,
          },
        ]
      : []),
    ...(scenarioLabs.length > 0
      ? [
          {
            id: "SCENARIO_LAB" as const,
            hi: "परिस्थिति लैब",
            en: "Scenario Lab",
            count: scenarioLabs.length,
            icon: <ShieldCheck className="h-3.5 w-3.5" />,
          },
        ]
      : []),
    ...(buckets.flashcards.length > 0
      ? [
          {
            id: "FLASHCARD" as const,
            hi: "फ्लैशकार्ड",
            en: "Flashcards",
            count: buckets.flashcards.length,
            icon: <Layers className="h-3.5 w-3.5" />,
          },
        ]
      : []),
    ...(buckets.matchPairs.length > 0
      ? [
          {
            id: "MATCH_PAIRS" as const,
            hi: "जोड़ी मिलाएँ",
            en: "Match Pairs",
            count: buckets.matchPairs.length,
            icon: <Target className="h-3.5 w-3.5" />,
          },
        ]
      : []),
    ...(buckets.diagramLabels.length > 0
      ? [
          {
            id: "DIAGRAM_LABEL" as const,
            hi: "चित्र नामांकन",
            en: "Diagram Label",
            count: buckets.diagramLabels.length,
            icon: <BookOpen className="h-3.5 w-3.5" />,
          },
        ]
      : []),
  ];

  const tabs: Array<{
    id: PracticeTab;
    hi: string;
    en: string;
    icon: React.ReactNode;
    count?: number;
  }> = [
    { id: "visual", hi: "खेल-खेल में सीखें", en: "Play & Learn", icon: <Layers className="h-4 w-4" />, count: counts?.visualPlay },
    { id: "mcq", hi: "ऑब्जेक्टिव सीढ़ी", en: "3-Tier MCQ", icon: <Target className="h-4 w-4" />, count: counts?.mcqs },
    { id: "subjective", hi: "2M / 5M उत्तर कोच", en: "2M & 5M Coach", icon: <PenTool className="h-4 w-4" />, count: counts?.subjective },
    { id: "pyq", hi: "विगत वर्ष (PYQ)", en: "BSEB PYQs", icon: <History className="h-4 w-4" />, count: counts?.pyq },
    { id: "omr", hi: "OMR 50% बोर्ड", en: "OMR Simulator", icon: <ClipboardList className="h-4 w-4" /> },
    { id: "revision", hi: "दोहराव सूची", en: "Revision Queue", icon: <RefreshCw className="h-4 w-4" />, count: counts?.revision },
  ];

  const renderMcqCard = (q: EnrichedQuestion, index: number, isRevision = false) => {
    const selected = mcqSelected[q.id];
    const graded = mcqGraded[q.id];
    const eliminated = narrowedOptions[q.id] ?? [];

    const isDone = (q.mastery?.correct_count ?? 0) > 0;

    return (
      <Card
        key={q.id}
        data-incomplete={isDone ? "false" : "true"}
        className={cn("space-y-4", isDone && "border-emerald-mastery/30")}
      >
        <div className="flex flex-wrap items-center justify-between gap-2">
          <div className="flex flex-wrap items-center gap-1.5">
            <Badge variant="neutral">Q{index + 1}</Badge>
            {isDone && (
              <Badge variant="emerald" icon={<CheckCircle2 className="h-3 w-3" />}>
                {t("पूर्ण", "Done")}
              </Badge>
            )}
            <Badge
              variant={
                q.difficulty_tier === "FOUNDATION"
                  ? "emerald"
                  : q.difficulty_tier === "BOARD"
                  ? "indigo"
                  : "amber"
              }
            >
              {q.difficulty_tier === "FOUNDATION"
                ? t("बुनियादी समझ", "Foundation")
                : q.difficulty_tier === "BOARD"
                ? t("बोर्ड स्तर", "Board")
                : t("टॉपर", "Topper")}
            </Badge>
            {q.exam_year_tag && <Badge variant="amber">{q.exam_year_tag}</Badge>}
          </div>

          <div className="flex items-center gap-1.5">
            {!graded && (q.clue_hi || q.clue_en) && (
              <Button
                size="sm"
                variant="ghost"
                onClick={() => setClueOpen((p) => ({ ...p, [q.id]: !p[q.id] }))}
                leftIcon={<Lightbulb className="h-3.5 w-3.5 text-amber-ink" />}
              >
                {t("संकेत", "Clue")}
              </Button>
            )}
            {!graded && q.options_json && q.options_json.length === 4 && !narrowedOptions[q.id] && (
              <Button
                size="sm"
                variant="ghost"
                onClick={() => handleNarrowChoices(q)}
                leftIcon={<HelpCircle className="h-3.5 w-3.5 text-indigo-ink" />}
              >
                50-50
              </Button>
            )}
            <ReadAloudButton textHi={q.q_hi} textEn={q.q_en} size="sm" />
          </div>
        </div>

        <div className="text-base font-semibold text-ink leading-relaxed">
          {lang === "BOTH" ? (
            <div className="space-y-1.5">
              <MathMarkdown content={q.q_hi} />
              <div className="text-sm text-ink-secondary font-normal">
                <MathMarkdown content={q.q_en} />
              </div>
            </div>
          ) : (
            <MathMarkdown content={lang === "EN" ? q.q_en : q.q_hi} />
          )}
        </div>

        {clueOpen[q.id] && (q.clue_hi || q.clue_en) && (
          <div className="rounded-lg border border-amber-warm/30 bg-surface-warm px-3.5 py-2.5 text-xs sm:text-sm text-amber-ink">
            <strong className="mr-1.5">{t("संकेत:", "Concept Clue:")}</strong>
            <MathMarkdown
              inline
              content={lang === "EN" ? q.clue_en ?? q.clue_hi ?? "" : q.clue_hi ?? q.clue_en ?? ""}
            />
          </div>
        )}

        <div className="grid grid-cols-1 sm:grid-cols-2 gap-2.5">
          {(q.options_json ?? []).map((opt) => {
            const isEliminated = eliminated.includes(opt.key) && !graded;
            const isPicked = selected === opt.key;
            const isRight = graded?.correctOption === opt.key;
            const isWrongPick = graded && isPicked && !graded.isCorrect;
            const optHasUrdu = hasUrduScript(opt.text_hi) || hasUrduScript(opt.text_en);

            return (
              <button
                key={opt.key}
                type="button"
                disabled={Boolean(graded) || isEliminated}
                onClick={() => handleMcqChoose(q, opt.key, isRevision)}
                className={cn(
                  "flex items-start gap-3 rounded-lg border px-3.5 py-3 text-left min-h-[52px]",
                  "transition-[transform,background-color,border-color,color,box-shadow] duration-150 [transition-timing-function:var(--ease-out-ui)] active:scale-[0.97] disabled:active:scale-100",
                  isEliminated && "opacity-30 line-through cursor-not-allowed bg-surface-subtle",
                  !graded && !isEliminated && !isPicked && "border-hairline bg-surface hover:bg-indigo-soft hover:border-indigo-academic/40",
                  !graded && isPicked && "border-indigo-academic bg-indigo-soft ring-2 ring-indigo-academic/25 text-indigo-ink",
                  isRight && "border-emerald-mastery bg-emerald-soft text-emerald-ink ring-2 ring-emerald-mastery/20",
                  isWrongPick && "border-crimson-alert bg-crimson-soft text-crimson-ink"
                )}
              >
                <span
                  className={cn(
                    "inline-flex h-7 w-7 items-center justify-center rounded-full border text-xs font-bold shrink-0 mt-0.5",
                    isRight
                      ? "bg-emerald-mastery border-emerald-mastery text-white"
                      : isWrongPick
                      ? "bg-crimson-alert border-crimson-alert text-white"
                      : !graded && isPicked
                      ? "bg-indigo-academic border-indigo-academic text-white"
                      : "bg-surface-subtle border-hairline-strong text-ink"
                  )}
                >
                  {opt.key}
                </span>
                <span
                  dir="auto"
                  className={cn(
                    "text-sm font-medium leading-snug flex-1 min-w-0",
                    optHasUrdu && "urdu-text"
                  )}
                >
                  <BiMathText hi={opt.text_hi} en={opt.text_en} inline />
                </span>
              </button>
            );
          })}
        </div>

        {/* Encouraging Explanation Feedback */}
        {graded && (
          <div
            className={cn(
              "rounded-paper border p-4 space-y-2",
              graded.isCorrect
                ? "border-emerald-mastery/30 bg-emerald-soft"
                : "border-amber-warm/35 bg-surface-warm"
            )}
          >
            <div className="flex items-center gap-2 font-bold text-sm">
              {graded.isCorrect ? (
                <>
                  <CheckCircle2 className="h-4 w-4 text-emerald-ink shrink-0" />
                  <span className="text-emerald-ink">
                    {t("शाबाश! बिल्कुल सही उत्तर (+10 अंक)", "Well done! Correct answer (+10 pts)")}
                  </span>
                </>
              ) : (
                <>
                  <Lightbulb className="h-4 w-4 text-amber-ink shrink-0" />
                  <span className="text-amber-ink">
                    {t(
                      "कोई बात नहीं, आइए इसे सरल तरीके से समझें (दोहराव सूची में जोड़ा गया)",
                      "No worries — let's understand why (added to your revision queue)"
                    )}
                  </span>
                </>
              )}
            </div>
            {(q.explanation_hi || q.explanation_en) && (
              <div className="text-sm text-ink leading-relaxed">
                <MathMarkdown
                  content={
                    lang === "EN"
                      ? q.explanation_en ?? q.explanation_hi ?? ""
                      : lang === "HI"
                      ? q.explanation_hi ?? q.explanation_en ?? ""
                      : `${q.explanation_hi ?? ""}\n\n${q.explanation_en ?? ""}`
                  }
                />
              </div>
            )}
          </div>
        )}
      </Card>
    );
  };

  return (
    <div className="space-y-6 pb-12">
      {/* Header & Navigation */}
      <div className="flex flex-wrap items-center justify-between gap-3">
        <div className="flex items-center gap-3">
          <Link
            href={subject ? `/student/subject/${subject.id}` : "/student"}
            className="inline-flex items-center gap-1.5 text-sm font-semibold text-indigo-ink hover:underline"
          >
            <ArrowLeft className="h-4 w-4" />
            <span>
              {subject ? (
                <BiText hi={subject.name_hi} en={subject.name_en} inline />
              ) : (
                t("विषय", "Subject")
              )}
            </span>
          </Link>
        </div>

        <div className="flex items-center gap-2">
          {focusStreak >= 2 && (
            <Badge variant="amber" icon={<Flame className="h-3.5 w-3.5" />}>
              {t(`${focusStreak} लगातार सही!`, `${focusStreak} in a row!`)}
            </Badge>
          )}
          <Link href={`/student/chapter/${chapter.id}/notes`}>
            <Button size="sm" variant="secondary" leftIcon={<BookOpen className="h-4 w-4" />}>
              {t("विज़ुअल नोट्स देखें", "Read Visual Notes")}
            </Button>
          </Link>
        </div>
      </div>

      {/* Chapter Title */}
      <div className="space-y-1">
        <Badge variant="indigo">
          {t(`अध्याय ${chapter.chapter_no} · खेल-खेल लैब एवं 6-मोड अभ्यास`, `Ch ${chapter.chapter_no} · Interactive Labs & 6-Mode Practice`)}
        </Badge>
        <h1 className="text-2xl sm:text-3xl font-bold text-ink leading-tight">
          <BiText hi={chapter.title_hi} en={chapter.title_en} />
        </h1>
      </div>

      {/* 4-Stage Genuine Chapter Progress Bar + Guided "What's Next?" Bar */}
      {data.fourStage && (() => {
        const playItems = [
          ...sentenceBuilders,
          ...shortcutStudios,
          ...excelSandboxes,
          ...scenarioLabs,
          ...buckets.flashcards,
          ...buckets.matchPairs,
          ...buckets.diagramLabels,
        ];
        const playLeft = playItems.filter((q) => (q.mastery?.correct_count ?? 0) === 0).length;
        const mcqLeft = buckets.mcqs.filter((q) => (q.mastery?.correct_count ?? 0) === 0).length;
        const subjItems = [...(buckets.shortAnswers ?? []), ...(buckets.longAnswers ?? [])];
        const subjLeft = subjItems.filter((q) => (q.mastery?.correct_count ?? 0) === 0).length;

        const understandDone = Boolean(data.fourStage.stages.find((s) => s.key === "understand")?.completed);
        const playStageDone = Boolean(data.fourStage.stages.find((s) => s.key === "play")?.completed);
        const quizStagePct = data.fourStage.stages.find((s) => s.key === "quiz")?.stagePct ?? 0;
        const masteryStageDone = Boolean(data.fourStage.stages.find((s) => s.key === "mastery")?.completed);

        const jumpToNextIncomplete = () => {
          if (!understandDone) {
            startNavigationProgress();
            router.push(`/student/chapter/${chapter.id}/notes`);
            return;
          }
          if ((!playStageDone || playLeft > 0) && playItems.length > 0) {
            setTab("visual");
            setPlaySubMode("ALL");
          } else if ((quizStagePct < 80 || mcqLeft > 0) && buckets.mcqs.length > 0) {
            setTab("mcq");
            setTierFilter("ALL");
          } else if ((!masteryStageDone || subjLeft > 0) && subjItems.length > 0) {
            setTab("subjective");
          } else {
            setTab("omr");
          }
          window.setTimeout(() => {
            const target = document.querySelector('[data-incomplete="true"]');
            if (target) {
              target.scrollIntoView({ behavior: "smooth", block: "center" });
            }
          }, 120);
        };

        return (
          <div className="space-y-3">
            <FourStageProgressBar
              fourStage={data.fourStage}
              chapterId={chapter.id}
              activeStage={
                tab === "visual"
                  ? "play"
                  : tab === "subjective"
                  ? "mastery"
                  : "quiz"
              }
              onStageClick={(stageKey) => {
                if (stageKey === "understand") {
                  startNavigationProgress();
                  router.push(`/student/chapter/${chapter.id}/notes`);
                } else if (stageKey === "play") {
                  setTab("visual");
                } else if (stageKey === "quiz") {
                  setTab("mcq");
                } else if (stageKey === "mastery") {
                  setTab("subjective");
                }
              }}
            />

            <Card variant="subtle" padding="sm" className="flex flex-wrap items-center justify-between gap-3">
              <div className="flex flex-wrap items-center gap-2 text-xs">
                <span className="font-bold text-ink">
                  {t("बाकी अभ्यास:", "What's Left:")}
                </span>
                {playItems.length > 0 && (
                  <Badge variant={playLeft === 0 ? "emerald" : "indigo"}>
                    {playLeft === 0
                      ? t("खेल लैब ✓ पूर्ण", "Play Lab ✓ Done")
                      : t(`खेल लैब: ${playLeft} बाकी`, `Play Lab: ${playLeft} left`)}
                  </Badge>
                )}
                {buckets.mcqs.length > 0 && (
                  <Badge variant={mcqLeft === 0 ? "emerald" : "indigo"}>
                    {mcqLeft === 0
                      ? t("क्विज़ ✓ पूर्ण", "Quiz ✓ Done")
                      : t(`क्विज़: ${mcqLeft} बाकी`, `Quiz: ${mcqLeft} left`)}
                  </Badge>
                )}
                {subjItems.length > 0 && (
                  <Badge variant={subjLeft === 0 ? "emerald" : "amber"}>
                    {subjLeft === 0
                      ? t("उत्तर लेखन ✓ पूर्ण", "Answer Coach ✓ Done")
                      : t(`उत्तर लेखन: ${subjLeft} बाकी`, `Answer Coach: ${subjLeft} left`)}
                  </Badge>
                )}
              </div>

              <div className="flex flex-wrap items-center gap-2">
                {data.fourStage.totalPct >= 100 && data.nextChapter ? (
                  <Link href={`/student/chapter/${data.nextChapter.id}/notes`}>
                    <Button size="sm" variant="emerald" rightIcon={<ArrowLeft className="h-3.5 w-3.5 rotate-180" />}>
                      {t(
                        `अगला अध्याय: अ. ${data.nextChapter.chapter_no}`,
                        `Next Chapter: Ch ${data.nextChapter.chapter_no}`
                      )}
                    </Button>
                  </Link>
                ) : (
                  <Button
                    size="sm"
                    variant="primary"
                    onClick={jumpToNextIncomplete}
                    rightIcon={<ArrowLeft className="h-3.5 w-3.5 rotate-180" />}
                  >
                    {!understandDone
                      ? t("पहले विज़ुअल नोट्स पढ़ें", "Read Visual Notes First")
                      : (!playStageDone || playLeft > 0) && playItems.length > 0
                      ? t("अगला अधूरा खेल-अभ्यास खोलें", "Open Next Incomplete Play")
                      : (quizStagePct < 80 || mcqLeft > 0) && buckets.mcqs.length > 0
                      ? t("अगला अधूरा क्विज़ खोलें", "Open Next Incomplete Quiz")
                      : (!masteryStageDone || subjLeft > 0) && subjItems.length > 0
                      ? t("उत्तर लेखन पूरा करें", "Finish Model Answers")
                      : t("OMR बोर्ड टेस्ट आज़माएँ", "Try OMR Simulator")}
                  </Button>
                )}
              </div>
            </Card>
          </div>
        );
      })()}

      {/* 6-Mode Navigation Pills */}
      <div
        role="tablist"
        aria-label="Practice modes"
        className="flex gap-2 overflow-x-auto pb-1 no-scrollbar"
      >
        {tabs.map((item) => {
          const active = tab === item.id;
          return (
            <button
              key={item.id}
              type="button"
              role="tab"
              aria-selected={active}
              onClick={() => setTab(item.id)}
              className={cn(
                "inline-flex items-center gap-2 rounded-paper border px-3.5 py-2.5 text-sm font-semibold whitespace-nowrap transition-all duration-150 min-h-[44px] active:scale-[0.98]",
                active
                  ? "bg-indigo-academic text-white border-indigo-academic shadow-paper"
                  : "bg-surface text-ink-secondary border-hairline hover:bg-surface-subtle hover:text-ink"
              )}
            >
              {item.icon}
              <span>{t(item.hi, item.en)}</span>
              {typeof item.count === "number" && (
                <span
                  className={cn(
                    "rounded-full px-1.5 py-0.5 text-[11px] font-bold",
                    active ? "bg-white/20 text-white" : "bg-surface-subtle text-ink-secondary"
                  )}
                >
                  {item.count}
                </span>
              )}
            </button>
          );
        })}
      </div>

      {/* ==================== TAB 1: PLAY & LEARN INTERACTIVE LABS ==================== */}
      {tab === "visual" && (
        <div className="space-y-6">
          {/* Sub-mode filter pills when multiple lab types exist */}
          {playSubOptions.length >= 2 && (
            <div className="flex flex-wrap items-center gap-2">
              <button
                type="button"
                onClick={() => setPlaySubMode("ALL")}
                className={cn(
                  "inline-flex items-center gap-1.5 rounded-full border px-3.5 py-2 text-xs font-bold transition-all min-h-[38px]",
                  playSubMode === "ALL"
                    ? "bg-indigo-academic text-white border-indigo-academic"
                    : "bg-surface text-ink-secondary border-hairline hover:bg-surface-subtle hover:text-ink"
                )}
              >
                <span>{t("सभी खेल लैब", "All Play Labs")}</span>
                <span className="opacity-80">({counts?.visualPlay ?? 0})</span>
              </button>
              {playSubOptions.map((opt) => {
                const active = playSubMode === opt.id;
                return (
                  <button
                    key={opt.id}
                    type="button"
                    onClick={() => setPlaySubMode(opt.id)}
                    className={cn(
                      "inline-flex items-center gap-1.5 rounded-full border px-3.5 py-2 text-xs font-bold transition-all min-h-[38px]",
                      active
                        ? "bg-indigo-academic text-white border-indigo-academic"
                        : "bg-surface text-ink-secondary border-hairline hover:bg-surface-subtle hover:text-ink"
                    )}
                  >
                    {opt.icon}
                    <span>{t(opt.hi, opt.en)}</span>
                    <span className="opacity-80">({opt.count})</span>
                  </button>
                );
              })}
            </div>
          )}

          {/* Lab 1: Sentence Builder Lab */}
          {(playSubMode === "ALL" || playSubMode === "SENTENCE_BUILDER") &&
            sentenceBuilders.length > 0 && (
              <section className="space-y-4">
                <h2 className="text-lg font-bold text-ink flex items-center gap-2">
                  <Sparkles className="h-5 w-5 text-indigo-ink" />
                  {t("वाक्य निर्माण लैब (खेल-खेल में वाक्य बनाएँ)", "Sentence Builder Lab (Tap Tiles to Build Sentences)")}
                </h2>
                {sentenceBuilders.map((q, idx) => {
                  const asset = q.visual_asset_json;
                  if (!asset || asset.kind !== "SENTENCE_BUILDER") return null;
                  const isDone = Boolean(q.mastery && q.mastery.correct_count > 0);
                  return (
                    <div key={q.id} data-incomplete={isDone ? "false" : "true"}>
                      <SentenceBuilderLab
                        question={q}
                        asset={asset}
                        index={idx}
                        initiallyMastered={isDone}
                        onComplete={async (resPayload) => {
                          const res = await submitSinglePractice({
                            mode: "SENTENCE_BUILDER",
                            responses: [
                              {
                                questionId: resPayload.questionId,
                                submittedSentence: resPayload.submittedSentence,
                                isCorrect: resPayload.isCorrect,
                              },
                            ],
                          });
                          if (!res.ok) {
                            toast.error(
                              t("सहेजा नहीं जा सका", "Could not save progress"),
                              t(res.error ?? "कृपया पुनः प्रयास करें।", res.errorEn ?? "Please try again.")
                            );
                            throw new Error(res.errorEn ?? "Submit failed");
                          }
                          toast.success(
                            t("वाक्य बिल्कुल सही बना!", "Sentence Built Perfectly!"),
                            t(`+${res.pointsAwarded ?? 10} अध्ययन अंक`, `+${res.pointsAwarded ?? 10} mastery pts`)
                          );
                        }}
                      />
                    </div>
                  );
                })}
              </section>
            )}

          {/* Lab 2: Shortcut Studio Lab */}
          {(playSubMode === "ALL" || playSubMode === "SHORTCUT_STUDIO") &&
            shortcutStudios.length > 0 && (
              <section className="space-y-4">
                <h2 className="text-lg font-bold text-ink flex items-center gap-2">
                  <Keyboard className="h-5 w-5 text-indigo-ink" />
                  {t("शॉर्टकट स्टूडियो (PC कीबोर्ड या टच से शॉर्टकट आज़माएँ)", "Shortcut Studio (Practice Real Keyboard Shortcuts)")}
                </h2>
                {shortcutStudios.map((q, idx) => {
                  const asset = q.visual_asset_json;
                  if (!asset || asset.kind !== "SHORTCUT_STUDIO") return null;
                  return (
                    <ShortcutStudioLab
                      key={q.id}
                      question={q}
                      asset={asset}
                      index={idx}
                      initiallyMastered={Boolean(q.mastery && q.mastery.correct_count > 0)}
                      onComplete={async (resPayload) => {
                        const res = await submitSinglePractice({
                          mode: "SHORTCUT_STUDIO",
                          responses: [
                            {
                              questionId: resPayload.questionId,
                              submittedKeys: resPayload.submittedKeys,
                              isCorrect: resPayload.isCorrect,
                            },
                          ],
                        });
                        if (!res.ok) {
                          toast.error(
                            t("सहेजा नहीं जा सका", "Could not save progress"),
                            t(res.error ?? "कृपया पुनः प्रयास करें।", res.errorEn ?? "Please try again.")
                          );
                          throw new Error(res.errorEn ?? "Submit failed");
                        }
                        toast.success(
                          t("शॉर्टकट सफल रहा!", "Shortcut Mastered!"),
                          t(`+${res.pointsAwarded ?? 10} अध्ययन अंक`, `+${res.pointsAwarded ?? 10} mastery pts`)
                        );
                      }}
                    />
                  );
                })}
              </section>
            )}

          {/* Lab 3: Excel Sandbox Lab */}
          {(playSubMode === "ALL" || playSubMode === "EXCEL_SANDBOX") &&
            excelSandboxes.length > 0 && (
              <section className="space-y-4">
                <h2 className="text-lg font-bold text-ink flex items-center gap-2">
                  <Table2 className="h-5 w-5 text-emerald-ink" />
                  {t("एक्सेल सैंडबॉक्स (लाइव फॉर्मूला लिखकर उत्तर देखें)", "Excel Formula Sandbox (Run Real Formulas Live)")}
                </h2>
                {excelSandboxes.map((q, idx) => {
                  const asset = q.visual_asset_json;
                  if (!asset || asset.kind !== "EXCEL_SANDBOX") return null;
                  return (
                    <ExcelSandboxLab
                      key={q.id}
                      question={q}
                      asset={asset}
                      index={idx}
                      initiallyMastered={Boolean(q.mastery && q.mastery.correct_count > 0)}
                      onComplete={async (resPayload) => {
                        const res = await submitSinglePractice({
                          mode: "EXCEL_SANDBOX",
                          responses: [
                            {
                              questionId: resPayload.questionId,
                              submittedFormula: resPayload.submittedFormula,
                              isCorrect: resPayload.isCorrect,
                            },
                          ],
                        });
                        if (!res.ok) {
                          toast.error(
                            t("सहेजा नहीं जा सका", "Could not save progress"),
                            t(res.error ?? "कृपया पुनः प्रयास करें।", res.errorEn ?? "Please try again.")
                          );
                          throw new Error(res.errorEn ?? "Submit failed");
                        }
                        toast.success(
                          t("एक्सेल फॉर्मूला सटीक चला!", "Excel Formula Solved!"),
                          t(`+${res.pointsAwarded ?? 10} अध्ययन अंक`, `+${res.pointsAwarded ?? 10} mastery pts`)
                        );
                      }}
                    />
                  );
                })}
              </section>
            )}

          {/* Lab 4: Scenario Decision Lab */}
          {(playSubMode === "ALL" || playSubMode === "SCENARIO_LAB") &&
            scenarioLabs.length > 0 && (
              <section className="space-y-4">
                <h2 className="text-lg font-bold text-ink flex items-center gap-2">
                  <ShieldCheck className="h-5 w-5 text-indigo-ink" />
                  {t("व्यावहारिक परिस्थिति लैब (सही विकल्प चुनें)", "Interactive Scenario Lab")}
                </h2>
                {scenarioLabs.map((q, idx) => {
                  const asset = q.visual_asset_json;
                  if (!asset || asset.kind !== "SCENARIO_LAB") return null;
                  return (
                    <ScenarioLab
                      key={q.id}
                      question={q}
                      asset={asset}
                      index={idx}
                      initiallyMastered={Boolean(q.mastery && q.mastery.correct_count > 0)}
                      onComplete={async (resPayload) => {
                        const res = await submitSinglePractice({
                          mode: "SCENARIO_LAB",
                          responses: [
                            {
                              questionId: resPayload.questionId,
                              selectedChoiceId: resPayload.selectedChoiceId,
                              isCorrect: resPayload.isCorrect,
                            },
                          ],
                        });
                        if (!res.ok) {
                          toast.error(
                            t("सहेजा नहीं जा सका", "Could not save progress"),
                            t(res.error ?? "कृपया पुनः प्रयास करें।", res.errorEn ?? "Please try again.")
                          );
                          throw new Error(res.errorEn ?? "Submit failed");
                        }
                        toast.success(
                          t("सही निर्णय लिया!", "Scenario Completed!"),
                          t(`+${res.pointsAwarded ?? 10} अध्ययन अंक`, `+${res.pointsAwarded ?? 10} mastery pts`)
                        );
                      }}
                    />
                  );
                })}
              </section>
            )}

          {/* 1A. 3D Flip Flashcards with Pronunciation & Audio */}
          {(playSubMode === "ALL" || playSubMode === "FLASHCARD") &&
            buckets.flashcards.length > 0 && (
            <section className="space-y-3">
              <h2 className="text-lg font-bold text-ink flex items-center gap-2">
                <Sparkles className="h-5 w-5 text-amber-ink" />
                {t("फ्लैशकार्ड (उत्तर देखने के लिए कार्ड पर टैप करें)", "Flip Flashcards (Tap Card to Reveal Answer)")}
              </h2>
              <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
                {buckets.flashcards.map((q) => {
                  const asset = q.visual_asset_json;
                  if (!asset || asset.kind !== "FLASHCARD") return null;
                  const flipped = Boolean(flippedCards[q.id]);
                  const mastered =
                    Boolean(masteredFlashcards[q.id]) ||
                    Boolean(q.mastery && q.mastery.correct_count > 0);

                  return (
                    <Card
                      key={q.id}
                      variant={flipped ? "indigo" : "interactive"}
                      className="flex flex-col justify-between gap-4 min-h-[210px]"
                    >
                      <button
                        type="button"
                        onClick={() =>
                          setFlippedCards((p) => ({ ...p, [q.id]: !p[q.id] }))
                        }
                        className="text-left space-y-3 flex-1"
                      >
                        <div className="flex items-center justify-between gap-2">
                          <Badge variant={flipped ? "emerald" : "indigo"}>
                            {flipped ? t("उत्तर / अर्थ", "Answer") : t("प्रश्न (टैप करें)", "Question (Tap to Flip)")}
                          </Badge>
                          {q.exam_year_tag && <Badge variant="amber">{q.exam_year_tag}</Badge>}
                        </div>

                        {!flipped ? (
                          <div className="space-y-2 pt-1">
                            <div className="text-base font-bold text-ink leading-relaxed">
                              <BiMathText hi={asset.front_hi} en={asset.front_en} inline />
                            </div>
                            {asset.pronunciation_hi && (
                              <span className="inline-flex items-center gap-1.5 rounded-full border border-indigo-academic/25 bg-indigo-soft px-2.5 py-0.5 text-xs font-semibold text-indigo-ink">
                                <Volume2 className="h-3 w-3 shrink-0" />
                                {t("उच्चारण:", "Say:")} {asset.pronunciation_hi}
                              </span>
                            )}
                          </div>
                        ) : (
                          <div className="space-y-2.5 pt-1">
                            <div className="text-sm sm:text-[15px] text-ink leading-relaxed font-medium">
                              <BiMathText hi={asset.back_hi} en={asset.back_en} inline />
                            </div>
                            {asset.pronunciation_hi && (
                              <div className="inline-flex items-center gap-1.5 rounded-md bg-surface border border-hairline px-2.5 py-1 text-xs font-semibold text-indigo-ink">
                                <Volume2 className="h-3 w-3 shrink-0" />
                                {t("उच्चारण:", "Pronunciation:")} {asset.pronunciation_hi}
                              </div>
                            )}
                            {asset.formula_latex && (
                              <div className="rounded-lg bg-surface border border-hairline px-3 py-2 text-center overflow-x-auto">
                                <MathMarkdown content={`$$${asset.formula_latex}$$`} />
                              </div>
                            )}
                            {(asset.mnemonic_hi || asset.mnemonic_en) && (
                              <div className="rounded-lg bg-surface-warm border border-amber-warm/30 px-3 py-2 text-xs text-amber-ink font-semibold">
                                <BiText hi={asset.mnemonic_hi ?? ""} en={asset.mnemonic_en ?? ""} />
                              </div>
                            )}
                          </div>
                        )}
                      </button>

                      <div className="flex flex-wrap items-center justify-between gap-2 pt-2 border-t border-hairline">
                        <div className="flex items-center gap-1.5">
                          <Button
                            size="sm"
                            variant="ghost"
                            onClick={() =>
                              setFlippedCards((p) => ({ ...p, [q.id]: !p[q.id] }))
                            }
                            leftIcon={<RotateCcw className="h-3.5 w-3.5" />}
                          >
                            {flipped ? t("प्रश्न देखें", "Show Front") : t("कार्ड पलटें", "Flip")}
                          </Button>
                          <ReadAloudButton
                            text={asset.pronunciation_hi ? asset.front_en : undefined}
                            textHi={asset.front_hi}
                            textEn={asset.front_en}
                            locale={asset.pronunciation_hi ? "en-IN" : undefined}
                            rate={0.86}
                            size="sm"
                            label={t("सुनें", "Listen")}
                          />
                        </div>
                        <Button
                          size="sm"
                          variant={mastered ? "emerald" : "secondary"}
                          disabled={mastered}
                          onClick={() => {
                            // 0ms optimistic mastery + safe rollback on error
                            setMasteredFlashcards((p) => ({ ...p, [q.id]: true }));
                            void (async () => {
                              const res = await submitSinglePractice({
                                mode: "FLASHCARD",
                                responses: [{ questionId: q.id, isCorrect: true }],
                              });
                              if (!res.ok) {
                                setMasteredFlashcards((p) => {
                                  const copy = { ...p };
                                  delete copy[q.id];
                                  return copy;
                                });
                                toast.error(
                                  t("सहेजा नहीं जा सका", "Could not save progress"),
                                  t(res.error ?? "कृपया पुनः प्रयास करें।", res.errorEn ?? "Please try again.")
                                );
                                return;
                              }
                              toast.success(
                                t("याद हो गया!", "Flashcard Mastered!"),
                                t(`+${res.pointsAwarded ?? 10} अध्ययन अंक`, `+${res.pointsAwarded ?? 10} pts`)
                              );
                            })();
                          }}
                          leftIcon={<CheckCircle2 className="h-3.5 w-3.5" />}
                        >
                          {mastered ? t("याद हो गया", "Mastered") : t("याद हो गया", "Got It!")}
                        </Button>
                      </div>
                    </Card>
                  );
                })}
              </div>
            </section>
          )}

          {/* 1B. Interactive Tap-to-Match Pairs */}
          {(playSubMode === "ALL" || playSubMode === "MATCH_PAIRS") &&
            buckets.matchPairs.map((q) => {
            const asset = q.visual_asset_json;
            if (!asset || asset.kind !== "MATCH_PAIRS") return null;

            const currentLeft = matchSelectedLeft[q.id] ?? null;
            const pairsMap = matchAssignments[q.id] ?? {};
            const isChecked = Boolean(matchChecked[q.id]);

            // Stable deterministic shuffle for right column
            const rightItems = [...asset.pairs].reverse();

            const allMatched = Object.keys(pairsMap).length === asset.pairs.length;
            const correctMatches = asset.pairs.filter((p) => pairsMap[p.id] === p.id).length;

            return (
              <Card key={q.id} padding="lg" className="space-y-4">
                <div className="flex flex-wrap items-center justify-between gap-2">
                  <div>
                    <Badge variant="amber" className="mb-1">
                      {t("जोड़ी मिलाएँ (Tap to Match)", "Tap-to-Match Pairs")}
                    </Badge>
                    <h3 className="text-base font-bold text-ink">
                      <BiText hi={q.q_hi} en={q.q_en} />
                    </h3>
                  </div>
                  <Button
                    size="sm"
                    variant="ghost"
                    onClick={() => {
                      setMatchAssignments((p) => ({ ...p, [q.id]: {} }));
                      setMatchChecked((p) => ({ ...p, [q.id]: false }));
                      setMatchSelectedLeft((p) => ({ ...p, [q.id]: null }));
                    }}
                    leftIcon={<RotateCcw className="h-3.5 w-3.5" />}
                  >
                    {t("रीसेट", "Reset")}
                  </Button>
                </div>

                <p className="text-xs text-ink-secondary">
                  {t(
                    "पहले बाएँ स्तंभ से एक विकल्प टैप करें, फिर दाएँ स्तंभ से उसका सही मिलान चुनें।",
                    "Tap an item on the left column, then tap its matching partner on the right column."
                  )}
                </p>

                <div className="grid grid-cols-1 md:grid-cols-2 gap-3">
                  <div className="space-y-2">
                    {asset.pairs.map((pair, idx) => {
                      const assignedRightId = pairsMap[pair.id];
                      const active = currentLeft === pair.id;
                      const correct = isChecked && assignedRightId === pair.id;
                      const wrong = isChecked && assignedRightId !== pair.id;
                      return (
                        <button
                          key={pair.id}
                          type="button"
                          disabled={isChecked}
                          onClick={() =>
                            setMatchSelectedLeft((p) => ({ ...p, [q.id]: pair.id }))
                          }
                          className={cn(
                            "w-full flex items-center justify-between gap-2 rounded-lg border px-3.5 py-3 text-left text-sm font-semibold transition-all duration-150 active:scale-[0.98] disabled:active:scale-100",
                            active && "border-indigo-academic bg-indigo-soft ring-2 ring-indigo-academic/25",
                            !active && assignedRightId && !isChecked && "border-amber-warm/50 bg-surface-warm",
                            !active && !assignedRightId && "border-hairline bg-surface hover:bg-surface-subtle",
                            correct && "border-emerald-mastery bg-emerald-soft text-emerald-ink",
                            wrong && "border-crimson-alert bg-crimson-soft text-crimson-ink"
                          )}
                        >
                          <span className="flex items-center gap-2">
                            <span className="inline-flex h-6 w-6 items-center justify-center rounded-full bg-surface-subtle text-xs font-bold text-indigo-ink border border-hairline shrink-0">
                              {idx + 1}
                            </span>
                            <span className="min-w-0 flex-1">
                              <BiMathText hi={pair.left_hi} en={pair.left_en} inline />
                            </span>
                          </span>
                          {assignedRightId && (
                            <Badge variant={correct ? "emerald" : wrong ? "crimson" : "amber"}>
                              → {rightItems.findIndex((r) => r.id === assignedRightId) + 1}
                            </Badge>
                          )}
                        </button>
                      );
                    })}
                  </div>

                  <div className="space-y-2">
                    {rightItems.map((pair, rIdx) => {
                      const linkedLeftId = Object.entries(pairsMap).find(
                        ([, rId]) => rId === pair.id
                      )?.[0];
                      return (
                        <button
                          key={pair.id}
                          type="button"
                          disabled={isChecked || !currentLeft}
                          onClick={() => {
                            if (!currentLeft) return;
                            setMatchAssignments((p) => ({
                              ...p,
                              [q.id]: { ...(p[q.id] ?? {}), [currentLeft]: pair.id },
                            }));
                            setMatchSelectedLeft((p) => ({ ...p, [q.id]: null }));
                          }}
                          className={cn(
                            "w-full flex items-center justify-between gap-2 rounded-lg border px-3.5 py-3 text-left text-sm transition-all duration-150 active:scale-[0.98] disabled:active:scale-100",
                            linkedLeftId
                              ? "border-indigo-academic/40 bg-indigo-soft font-semibold text-ink"
                              : currentLeft
                              ? "border-indigo-academic/30 bg-surface hover:bg-indigo-soft cursor-pointer"
                              : "border-hairline bg-surface-subtle/60 text-ink-secondary"
                          )}
                        >
                          <span className="flex items-center gap-2">
                            <span className="inline-flex h-6 w-6 items-center justify-center rounded-md bg-surface text-xs font-bold text-ink-secondary border border-hairline shrink-0">
                              {rIdx + 1}
                            </span>
                            <span className="min-w-0 flex-1">
                              <BiMathText hi={pair.right_hi} en={pair.right_en} inline />
                            </span>
                          </span>
                        </button>
                      );
                    })}
                  </div>
                </div>

                <div className="flex flex-wrap items-center justify-between gap-3 pt-2 border-t border-hairline">
                  {isChecked ? (
                    <div className="text-sm font-bold text-indigo-ink">
                      {t(
                        `${asset.pairs.length} में से ${correctMatches} जोड़े सही मिले!`,
                        `${correctMatches} of ${asset.pairs.length} pairs matched accurately!`
                      )}
                    </div>
                  ) : (
                    <span className="text-xs text-ink-muted">
                      {Object.keys(pairsMap).length} / {asset.pairs.length} {t("मिलाए गए", "paired")}
                    </span>
                  )}

                  {!isChecked && (
                    <Button
                      variant="primary"
                      disabled={!allMatched}
                      onClick={() => {
                        setMatchChecked((p) => ({ ...p, [q.id]: true }));
                        const allRight = correctMatches === asset.pairs.length;
                        void (async () => {
                          const res = await submitSinglePractice({
                            mode: "MATCH_PAIRS",
                            responses: [{ questionId: q.id, isCorrect: allRight }],
                          });
                          if (!res.ok) {
                            setMatchChecked((p) => ({ ...p, [q.id]: false }));
                            toast.error(
                              t("सहेजा नहीं जा सका", "Could not save matches"),
                              t(res.error ?? "कृपया पुनः प्रयास करें।", res.errorEn ?? "Please try again.")
                            );
                            return;
                          }
                          toast.success(
                            allRight
                              ? t("सभी जोड़े बिल्कुल सही!", "All pairs matched perfectly!")
                              : t("मिलान जाँचा गया!", "Matches checked!"),
                            t(`+${res.pointsAwarded ?? 0} अंक`, `+${res.pointsAwarded ?? 0} pts`)
                          );
                        })();
                      }}
                    >
                      {t("मिलान जाँचें", "Check Matches")}
                    </Button>
                  )}
                </div>
              </Card>
            );
          })}

          {/* 1C. Interactive Tap-to-Label SVG Diagrams */}
          {(playSubMode === "ALL" || playSubMode === "DIAGRAM_LABEL") &&
            buckets.diagramLabels.map((q) => {
            const asset = q.visual_asset_json;
            if (!asset || asset.kind !== "DIAGRAM_LABEL") return null;

            const selectedSpotId = activeHotspot[q.id] ?? asset.hotspots[0]?.id ?? null;
            const picks = diagramAnswers[q.id] ?? {};
            const checked = Boolean(diagramChecked[q.id]);

            const hotspotsForSvg: InteractiveDiagramHotspot[] = asset.hotspots.map((h) => {
              const chosen = picks[h.id];
              const isCorrect =
                chosen === h.answer_hi || chosen === h.answer_en;
              return {
                id: h.id,
                x: h.x,
                y: h.y,
                label_code: h.label_code,
                assignedLabel: chosen,
                state: checked
                  ? isCorrect
                    ? "correct"
                    : "wrong"
                  : selectedSpotId === h.id
                  ? "active"
                  : "idle",
              };
            });

            const activeSpotObj = asset.hotspots.find((h) => h.id === selectedSpotId);
            const allPicked = asset.hotspots.every((h) => Boolean(picks[h.id]));

            return (
              <Card key={q.id} padding="lg" className="space-y-4">
                <div className="flex flex-wrap items-center justify-between gap-2">
                  <div>
                    <Badge variant="indigo" className="mb-1">
                      {t("चित्र नामांकन अभ्यास", "Interactive Diagram Labeling")}
                    </Badge>
                    <h3 className="text-base font-bold text-ink">
                      <MathMarkdown
                        inline
                        content={lang === "EN" ? q.q_en : q.q_hi}
                      />
                    </h3>
                  </div>
                  <Button
                    size="sm"
                    variant="ghost"
                    onClick={() => {
                      setDiagramAnswers((p) => ({ ...p, [q.id]: {} }));
                      setDiagramChecked((p) => ({ ...p, [q.id]: false }));
                    }}
                    leftIcon={<RotateCcw className="h-3.5 w-3.5" />}
                  >
                    {t("रीसेट", "Reset")}
                  </Button>
                </div>

                <BilingualDiagramRenderer
                  spec={asset.diagram}
                  hotspots={hotspotsForSvg}
                  onHotspotClick={(spotId) =>
                    setActiveHotspot((p) => ({ ...p, [q.id]: spotId }))
                  }
                  compact
                />

                {/* Numbered Pin Selector & Choices */}
                <div className="space-y-3">
                  <div className="flex flex-wrap gap-2">
                    {asset.hotspots.map((h) => (
                      <button
                        key={h.id}
                        type="button"
                        onClick={() =>
                          setActiveHotspot((p) => ({ ...p, [q.id]: h.id }))
                        }
                        className={cn(
                          "inline-flex items-center gap-1.5 rounded-lg border px-3 py-2 text-xs sm:text-sm font-semibold",
                          selectedSpotId === h.id
                            ? "border-amber-warm bg-amber-soft text-amber-ink"
                            : "border-hairline bg-surface text-ink-secondary"
                        )}
                      >
                        <span>({h.label_code})</span>
                        <span>{picks[h.id] ?? t("चुनें...", "Pick...")}</span>
                      </button>
                    ))}
                  </div>

                  {activeSpotObj && !checked && (
                    <div className="rounded-lg border border-hairline bg-surface-subtle p-3.5 space-y-2">
                      <div className="text-xs font-bold text-ink-secondary">
                        {t(
                          `बिंदु (${activeSpotObj.label_code}) के लिए सही नाम चुनें:`,
                          `Choose the correct label for point (${activeSpotObj.label_code}):`
                        )}
                      </div>
                      <div className="flex flex-wrap gap-2">
                        {activeSpotObj.options_hi.map((optHi, idx) => {
                          const optEn = activeSpotObj.options_en[idx] ?? optHi;
                          const display = lang === "EN" ? optEn : optHi;
                          const isChosen =
                            picks[activeSpotObj.id] === optHi ||
                            picks[activeSpotObj.id] === optEn;
                          return (
                            <button
                              key={idx}
                              type="button"
                              onClick={() =>
                                setDiagramAnswers((p) => ({
                                  ...p,
                                  [q.id]: { ...(p[q.id] ?? {}), [activeSpotObj.id]: optHi },
                                }))
                              }
                              className={cn(
                                "rounded-lg border px-3.5 py-2 text-sm font-semibold transition-all",
                                isChosen
                                  ? "border-indigo-academic bg-indigo-academic text-white"
                                  : "border-hairline bg-surface text-ink hover:bg-indigo-soft"
                              )}
                            >
                              {display}
                            </button>
                          );
                        })}
                      </div>
                    </div>
                  )}

                  {!checked ? (
                    <Button
                      variant="primary"
                      disabled={!allPicked}
                      onClick={() => {
                        setDiagramChecked((p) => ({ ...p, [q.id]: true }));
                        const allCorrect = asset.hotspots.every(
                          (h) => picks[h.id] === h.answer_hi || picks[h.id] === h.answer_en
                        );
                        void (async () => {
                          const res = await submitSinglePractice({
                            mode: "DIAGRAM_LABEL",
                            responses: [{ questionId: q.id, isCorrect: allCorrect }],
                          });
                          if (!res.ok) {
                            setDiagramChecked((p) => ({ ...p, [q.id]: false }));
                            toast.error(
                              t("सहेजा नहीं जा सका", "Could not save labels"),
                              t(res.error ?? "कृपया पुनः प्रयास करें।", res.errorEn ?? "Please try again.")
                            );
                            return;
                          }
                          toast.success(
                            allCorrect
                              ? t("संपूर्ण चित्र नामांकन बिल्कुल सही!", "Every diagram point labeled accurately!")
                              : t("उत्तर जाँचे गए — नीचे सही नाम देखें", "Checked — review the correct labels below"),
                            t(`+${res.pointsAwarded ?? 0} अंक`, `+${res.pointsAwarded ?? 0} pts`)
                          );
                        })();
                      }}
                    >
                      {t("नामांकन जाँचें", "Verify Labels")}
                    </Button>
                  ) : (
                    <div className="rounded-lg border border-emerald-mastery/30 bg-emerald-soft p-3.5 text-sm space-y-1">
                      <div className="font-bold text-emerald-ink">
                        {t("सही उत्तर:", "Correct Labels:")}
                      </div>
                      {asset.hotspots.map((h) => (
                        <div key={h.id} className="text-ink-secondary">
                          <strong>({h.label_code}):</strong>{" "}
                          <BiText hi={h.answer_hi} en={h.answer_en} inline />
                        </div>
                      ))}
                    </div>
                  )}
                </div>
              </Card>
            );
          })}

          {sentenceBuilders.length === 0 &&
            shortcutStudios.length === 0 &&
            excelSandboxes.length === 0 &&
            scenarioLabs.length === 0 &&
            buckets.flashcards.length === 0 &&
            buckets.matchPairs.length === 0 &&
            buckets.diagramLabels.length === 0 && (
              <Card className="text-center py-8 text-sm text-ink-secondary">
                {t(
                  "इस अध्याय के खेल-अभ्यास जल्द जोड़े जा रहे हैं। कृपया ऑब्जेक्टिव या उत्तर लेखन टैब देखें।",
                  "Interactive play labs for this chapter are coming soon. Explore the MCQ or Subjective tabs!"
                )}
              </Card>
            )}

          {buckets.mcqs.length > 0 && (
            <Card variant="indigo" className="flex flex-wrap items-center justify-between gap-3">
              <div>
                <div className="font-bold text-ink text-sm">
                  {t("खेल-खेल में सीख लिया? अब चरण 3 शुरू करें!", "Done with Play Labs? Continue to Stage 3!")}
                </div>
                <div className="text-xs text-ink-secondary">
                  {t(
                    "ऑब्जेक्टिव सीढ़ी से अपनी पकड़ जाँचें और बोर्ड स्तर अनलॉक करें।",
                    "Test yourself on the 3-Tier Guided Quiz and unlock Board level."
                  )}
                </div>
              </div>
              <Button
                variant="primary"
                onClick={() => {
                  setTab("mcq");
                  window.scrollTo({ top: 0, behavior: "smooth" });
                }}
                rightIcon={<ArrowLeft className="h-4 w-4 rotate-180" />}
              >
                {t("अगला चरण: ऑब्जेक्टिव सीढ़ी", "Next: 3-Tier MCQ Quiz")}
              </Button>
            </Card>
          )}
        </div>
      )}

      {/* ==================== TAB 2: 3-TIER OBJECTIVE LADDER (GUIDED PROGRESSION) ==================== */}
      {tab === "mcq" && (
        <div className="space-y-4">
          {/* Guided Difficulty Progression Banner */}
          {foundationStats.total > 0 && (
            <Card
              variant={foundationStats.boardUnlocked ? "subtle" : "warm"}
              padding="sm"
              className="flex flex-wrap items-center justify-between gap-3"
            >
              <div className="space-y-1 min-w-0 flex-1">
                <div className="flex flex-wrap items-center gap-2">
                  <Badge variant={foundationStats.boardUnlocked ? "emerald" : "amber"}>
                    {foundationStats.boardUnlocked
                      ? t("बोर्ड एवं टॉपर स्तर अनलॉक!", "Board & Topper Tiers Unlocked!")
                      : t("कदम 1: आसान जीत से शुरू करें", "Step 1: Start With Easy Wins")}
                  </Badge>
                  <span className="text-xs font-bold text-ink-secondary">
                    {t(
                      `बुनियादी समझ: ${foundationStats.correct}/${foundationStats.total} सही (${foundationStats.pct}%)`,
                      `Foundation: ${foundationStats.correct}/${foundationStats.total} solved (${foundationStats.pct}%)`
                    )}
                  </span>
                </div>
                <p className="text-xs text-ink-secondary">
                  {foundationStats.boardUnlocked
                    ? t(
                        "शाबाश! आपकी नींव पक्की है — अब बोर्ड परीक्षा और टॉपर स्तर के प्रश्न हल करें।",
                        "Awesome confidence! Your foundation is strong — challenge yourself with Board & Topper tiers."
                      )
                    : t(
                        "पहले बुनियादी (Foundation) प्रश्नों में 60%+ स्कोर करें ताकि आत्मविश्वास बने। आप चाहें तो कोई भी स्तर अभी देख सकते हैं।",
                        "Score 60%+ in Foundation first to build confidence — or jump to any tier whenever you feel curious."
                      )}
                </p>
              </div>
              {foundationStats.boardUnlocked && tierFilter === "FOUNDATION" && (
                <Button
                  size="sm"
                  variant="emerald"
                  onClick={() => setTierFilter("BOARD")}
                  rightIcon={<ArrowRight className="h-3.5 w-3.5" />}
                >
                  {t("बोर्ड स्तर खोलें", "Try Board Tier")}
                </Button>
              )}
            </Card>
          )}

          <div className="flex flex-wrap items-center gap-2">
            {(
              [
                { id: "FOUNDATION" as const, hi: "1. बुनियादी समझ (आसान)", en: "1. Foundation (Easy)" },
                { id: "BOARD" as const, hi: "2. बोर्ड स्तर", en: "2. Board" },
                { id: "TOPPER" as const, hi: "3. टॉपर स्तर", en: "3. Topper" },
                { id: "ALL" as const, hi: "सभी स्तर", en: "All Tiers" },
              ] as const
            ).map((f) => {
              const tierCount =
                f.id === "ALL"
                  ? buckets.mcqs.length
                  : buckets.mcqs.filter((q) => q.difficulty_tier === f.id).length;
              return (
                <Button
                  key={f.id}
                  size="sm"
                  variant={tierFilter === f.id ? "primary" : "secondary"}
                  onClick={() => setTierFilter(f.id)}
                >
                  {t(f.hi, f.en)} ({tierCount})
                </Button>
              );
            })}
          </div>

          {filteredMcqs.length === 0 ? (
            <Card className="text-center py-8 text-sm text-ink-secondary">
              {t("इस स्तर में अभी कोई प्रश्न नहीं है।", "No MCQs in this difficulty tier yet.")}
            </Card>
          ) : (
            <div className="space-y-4">
              {filteredMcqs.map((q, idx) => renderMcqCard(q, idx))}
            </div>
          )}

          <Card variant="indigo" className="flex flex-wrap items-center justify-between gap-3">
            <div>
              <div className="font-bold text-ink text-sm">
                {t("ऑब्जेक्टिव अभ्यास पूरा? अब बोर्ड उत्तर या OMR आज़माएँ!", "Finished MCQs? Move to Answer Writing or OMR!")}
              </div>
              <div className="text-xs text-ink-secondary">
                {t(
                  "2-अंक व 5-अंक के मॉडल उत्तर देखें या 50% OMR बोर्ड शीट भरें।",
                  "Review 2M/5M Model Answers or practice on the BSEB 50% OMR sheet."
                )}
              </div>
            </div>
            <div className="flex flex-wrap items-center gap-2">
              {(counts?.subjective ?? 0) > 0 && (
                <Button
                  variant="primary"
                  onClick={() => {
                    setTab("subjective");
                    window.scrollTo({ top: 0, behavior: "smooth" });
                  }}
                  rightIcon={<ArrowLeft className="h-4 w-4 rotate-180" />}
                >
                  {t("अगला चरण: 2M / 5M उत्तर कोच", "Next: 2M & 5M Answer Coach")}
                </Button>
              )}
              <Button
                variant="secondary"
                onClick={() => {
                  setTab("omr");
                  window.scrollTo({ top: 0, behavior: "smooth" });
                }}
              >
                {t("OMR 50% सिम्युलेटर", "Try OMR Simulator")}
              </Button>
            </div>
          </Card>
        </div>
      )}

      {/* ==================== TAB 3: 2-MARK & 5-MARK SUBJECTIVE COACH ==================== */}
      {tab === "subjective" && (
        <div className="space-y-4">
          <div className="flex flex-wrap items-center gap-2">
            {(
              [
                { id: "ALL" as const, hi: "सभी (2M + 5M)", en: "All (2M + 5M)" },
                { id: "SHORT_2M" as const, hi: "2-अंक लघु उत्तरीय", en: "2-Mark Short" },
                { id: "LONG_5M" as const, hi: "5-अंक दीर्घ उत्तरीय", en: "5-Mark Long" },
              ] as const
            ).map((f) => (
              <Button
                key={f.id}
                size="sm"
                variant={subjFilter === f.id ? "primary" : "secondary"}
                onClick={() => setSubjFilter(f.id)}
              >
                {t(f.hi, f.en)}
              </Button>
            ))}
          </div>

          {filteredSubjectives.length === 0 ? (
            <Card className="text-center py-8 text-sm text-ink-secondary">
              {t("इस अध्याय में लघु/दीर्घ उत्तर प्रश्न जल्द जुड़ेंगे।", "Subjective questions for this chapter are coming soon.")}
            </Card>
          ) : (
            <div className="space-y-4">
              {filteredSubjectives.map((q, idx) => {
                const isOpen = Boolean(openAnswers[q.id]);
                const checkedStatus = selfCheckState[q.id];
                const isFiveMark = q.question_type === "LONG_5M";

                return (
                  <Card key={q.id} padding="lg" className="space-y-4">
                    <div className="flex flex-wrap items-center justify-between gap-2">
                      <div className="flex flex-wrap items-center gap-2">
                        <Badge variant={isFiveMark ? "amber" : "indigo"}>
                          {isFiveMark
                            ? t("5 अंक · दीर्घ उत्तरीय", "5 Marks · Long Answer")
                            : t("2 अंक · लघु उत्तरीय", "2 Marks · Short Answer")}
                        </Badge>
                        {q.exam_year_tag && <Badge variant="emerald">{q.exam_year_tag}</Badge>}
                      </div>
                      <ReadAloudButton
                        textHi={`${q.q_hi}. ${q.model_answer_hi ?? ""}`}
                        textEn={`${q.q_en}. ${q.model_answer_en ?? ""}`}
                        size="sm"
                      />
                    </div>

                    <div className="text-base sm:text-lg font-bold text-ink leading-relaxed">
                      <span className="text-indigo-ink mr-1.5">Q{idx + 1}.</span>
                      <MathMarkdown
                        inline
                        content={lang === "EN" ? q.q_en : q.q_hi}
                      />
                    </div>

                    {/* Memory Cues */}
                    {q.memory_cues_json && q.memory_cues_json.length > 0 && (
                      <div className="space-y-1.5">
                        <div className="text-xs font-bold uppercase tracking-wider text-amber-ink">
                          {t("याद रखने के मुख्य बिंदु (Memory Cues)", "Key Memory Cues")}
                        </div>
                        <div className="flex flex-wrap gap-2">
                          {q.memory_cues_json.map((cue, cIdx) => (
                            <span
                              key={cIdx}
                              className="rounded-full border border-amber-warm/30 bg-surface-warm px-3 py-1 text-xs font-semibold text-amber-ink"
                            >
                              <BiText hi={cue.cue_hi} en={cue.cue_en} inline />
                            </span>
                          ))}
                        </div>
                      </div>
                    )}

                    <Button
                      variant={isOpen ? "secondary" : "primary"}
                      onClick={() =>
                        setOpenAnswers((p) => ({ ...p, [q.id]: !p[q.id] }))
                      }
                    >
                      {isOpen
                        ? t("आदर्श उत्तर छिपाएँ", "Hide Model Answer")
                        : t("आदर्श उत्तर और अंक विभाजन देखें", "Show Model Answer & BSEB Marks Breakdown")}
                    </Button>

                    {isOpen && (
                      <div className="space-y-4 pt-3 border-t border-hairline">
                        <div className="rounded-paper border border-hairline bg-canvas/70 p-4 space-y-2">
                          <div className="text-xs font-bold uppercase tracking-wider text-indigo-ink">
                            {t("बिहार बोर्ड आदर्श उत्तर (Model Answer)", "BSEB Model Answer")}
                          </div>
                          {lang === "BOTH" ? (
                            <div className="space-y-3">
                              <MathMarkdown content={q.model_answer_hi ?? ""} />
                              <div className="pt-3 border-t border-hairline text-ink-secondary">
                                <MathMarkdown content={q.model_answer_en ?? ""} />
                              </div>
                            </div>
                          ) : (
                            <MathMarkdown
                              content={
                                lang === "EN"
                                  ? q.model_answer_en ?? q.model_answer_hi ?? ""
                                  : q.model_answer_hi ?? q.model_answer_en ?? ""
                              }
                            />
                          )}
                        </div>

                        {/* Exact BSEB Marking Scheme */}
                        {q.marking_scheme_json && q.marking_scheme_json.length > 0 && (
                          <div className="rounded-lg border border-indigo-academic/25 bg-indigo-soft p-4 space-y-2">
                            <div className="text-xs font-bold uppercase tracking-wider text-indigo-ink flex items-center gap-1.5">
                              <Award className="h-4 w-4" />
                              {t("बोर्ड अंक विभाजन (Marking Scheme)", "Exact BSEB Step Marking Scheme")}
                            </div>
                            <ul className="space-y-1.5 text-xs sm:text-sm text-ink">
                              {q.marking_scheme_json.map((step) => (
                                <li
                                  key={step.step_no}
                                  className="flex items-start justify-between gap-3"
                                >
                                  <span>
                                    <strong>{step.step_no}.</strong>{" "}
                                    <BiText hi={step.criterion_hi} en={step.criterion_en} inline />
                                  </span>
                                  <Badge variant="indigo">
                                    +{step.marks} {t("अंक", "M")}
                                  </Badge>
                                </li>
                              ))}
                            </ul>
                          </div>
                        )}

                        {/* Self-Check Confidence Toggle */}
                        <div className="flex flex-wrap items-center justify-between gap-3 pt-2">
                          <span className="text-xs font-semibold text-ink-secondary">
                            {t("क्या आप यह उत्तर बिना देखे लिख सकते हैं?", "Can you write this answer confidently?")}
                          </span>
                          <div className="flex items-center gap-2">
                            <Button
                              size="sm"
                              variant={checkedStatus === "NEEDS_REVIEW" ? "amber" : "secondary"}
                              onClick={() => handleSelfCheck(q, "NEEDS_REVIEW")}
                              leftIcon={<RefreshCw className="h-3.5 w-3.5" />}
                            >
                              {t("दोहराना है", "Needs Review")}
                            </Button>
                            <Button
                              size="sm"
                              variant={checkedStatus === "CONFIDENT" ? "emerald" : "secondary"}
                              onClick={() => handleSelfCheck(q, "CONFIDENT")}
                              leftIcon={<CheckCircle2 className="h-3.5 w-3.5" />}
                            >
                              {t("पक्का तैयार है", "Confident")}
                            </Button>
                          </div>
                        </div>
                      </div>
                    )}
                  </Card>
                );
              })}
            </div>
          )}
        </div>
      )}

      {/* ==================== TAB 4: BSEB PYQ VAULT ==================== */}
      {tab === "pyq" && (
        <div className="space-y-4">
          {buckets.pyqQuestions.length === 0 ? (
            <Card className="text-center py-8 text-sm text-ink-secondary">
              {t("इस अध्याय में विगत वर्षों के प्रश्न जल्द जुड़ेंगे।", "Previous-year BSEB questions for this chapter will be added soon.")}
            </Card>
          ) : (
            buckets.pyqQuestions.map((q, idx) =>
              q.question_type === "MCQ" ? (
                renderMcqCard(q, idx)
              ) : (
                <Card key={q.id} className="space-y-2.5">
                  <div className="flex items-center gap-2">
                    <Badge variant="amber">{q.exam_year_tag}</Badge>
                    <Badge variant="indigo">
                      {q.question_type === "LONG_5M"
                        ? t("5 अंक · दीर्घ उत्तरीय", "5 Marks · Long Answer")
                        : q.question_type === "SHORT_2M"
                        ? t("2 अंक · लघु उत्तरीय", "2 Marks · Short Answer")
                        : q.question_type === "FLASHCARD"
                        ? t("फ्लैशकार्ड", "Flashcard")
                        : q.question_type === "SENTENCE_BUILDER"
                        ? t("वाक्य निर्माण", "Sentence Builder")
                        : t("अभ्यास प्रश्न", "Practice Item")}
                    </Badge>
                  </div>
                  <div className="font-bold text-ink">
                    <MathMarkdown inline content={lang === "EN" ? q.q_en : q.q_hi} />
                  </div>
                  {(q.model_answer_hi || q.model_answer_en) && (
                    <div className="pt-2 border-t border-hairline text-sm text-ink-secondary">
                      <MathMarkdown
                        content={
                          lang === "EN"
                            ? q.model_answer_en ?? q.model_answer_hi ?? ""
                            : q.model_answer_hi ?? q.model_answer_en ?? ""
                        }
                      />
                    </div>
                  )}
                </Card>
              )
            )
          )}
        </div>
      )}

      {/* ==================== TAB 5: AUTHENTIC BSEB 50% OMR BOARD SIMULATOR ==================== */}
      {tab === "omr" && (
        <div className="space-y-5">
          <Card variant="indigo" className="space-y-2">
            <div className="flex flex-wrap items-center justify-between gap-2">
              <h2 className="text-lg font-bold text-ink flex items-center gap-2">
                <ClipboardList className="h-5 w-5 text-indigo-ink" />
                {t("बिहार बोर्ड 50% ऑब्जेक्टिव OMR सिम्युलेटर", "Authentic BSEB 50% Objective OMR Simulator")}
              </h2>
              {omrData && (
                <Badge variant="amber">
                  {Object.keys(omrAnswers).length} / {omrData.attemptLimit}{" "}
                  {t(`चयनित (कुल ${omrData.totalQuestions} में से)`, `Selected (out of ${omrData.totalQuestions})`)}
                </Badge>
              )}
            </div>
            <p className="text-xs sm:text-sm text-ink-secondary leading-relaxed">
              {t(
                "बिहार बोर्ड के असली पैटर्न की तरह आपको दोगुने विकल्प मिलते हैं — आपको सबसे आसान आधे (50%) प्रश्नों के गोले भरने हैं! कठिन प्रश्न छोड़ना भी टॉपर रणनीति है।",
                "Just like the official Bihar Board exam, you receive double options and attempt strictly the best 50%! Choosing smartly is a topper skill."
              )}
            </p>
          </Card>

          {omrLoading ? (
            <Card className="animate-pulse h-48" />
          ) : omrError ? (
            <Card className="text-center py-8 space-y-3">
              <p className="text-sm font-semibold text-crimson-ink">{omrError}</p>
              <Button size="sm" variant="secondary" onClick={loadOmrSheet} leftIcon={<RefreshCw className="h-3.5 w-3.5" />}>
                {t("पुनः प्रयास करें", "Retry OMR Sheet")}
              </Button>
            </Card>
          ) : !omrData || omrData.questions.length === 0 ? (
            <Card className="text-center py-8 text-sm text-ink-secondary">
              {t("इस अध्याय के लिए OMR सेट तैयार किया जा रहा है।", "OMR practice set is being prepared for this chapter.")}
            </Card>
          ) : (
            <>
              {omrSubmitted && (
                <Card variant="warm" padding="lg" className="space-y-2">
                  <div className="flex flex-wrap items-center justify-between gap-2">
                    <h3 className="text-lg font-bold text-ink">
                      {t(
                        `OMR परिणाम: ${omrSubmitted.correct} / ${omrSubmitted.attemptLimit} सही`,
                        `OMR Score: ${omrSubmitted.correct} / ${omrSubmitted.attemptLimit} Correct`
                      )}
                    </h3>
                    <Badge variant="emerald">+{omrSubmitted.pointsAwarded} pts</Badge>
                  </div>
                  <p className="text-sm text-ink-secondary">
                    {t(
                      `आपने ${omrSubmitted.attempted} प्रश्न चुने और ${Math.round((omrSubmitted.correct / Math.max(1, omrSubmitted.attempted)) * 100)}% सटीकता हासिल की।`,
                      `You attempted ${omrSubmitted.attempted} questions with ${Math.round((omrSubmitted.correct / Math.max(1, omrSubmitted.attempted)) * 100)}% smart-selection accuracy.`
                    )}
                  </p>
                  <Button
                    size="sm"
                    variant="secondary"
                    onClick={() => {
                      setOmrAnswers({});
                      setOmrSubmitted(null);
                    }}
                    leftIcon={<RotateCcw className="h-3.5 w-3.5" />}
                  >
                    {t("नया OMR अभ्यास करें", "Retry OMR Sheet")}
                  </Button>
                </Card>
              )}

              <div className="space-y-3">
                {omrData.questions.map((q, idx) => {
                  const chosen = omrAnswers[q.id];
                  const evalRow = omrSubmitted?.byQuestion[q.id];

                  return (
                    <Card key={q.id} padding="sm" className="space-y-3">
                      <div className="flex flex-col sm:flex-row sm:items-start justify-between gap-3">
                        <div className="space-y-1 flex-1 min-w-0">
                          <div className="text-sm font-bold text-ink leading-snug">
                            <span className="text-indigo-ink mr-1.5">Q{idx + 1}.</span>
                            <MathMarkdown
                              inline
                              content={lang === "EN" ? q.q_en : q.q_hi}
                            />
                          </div>
                          <div className="grid grid-cols-1 sm:grid-cols-2 gap-1.5 text-xs sm:text-sm text-ink-secondary pt-1">
                            {(q.options_json ?? []).map((o) => (
                              <div key={o.key} className="min-w-0 break-words">
                                <strong>({o.key})</strong>{" "}
                                <BiMathText hi={o.text_hi} en={o.text_en} inline />
                              </div>
                            ))}
                          </div>
                        </div>

                        {/* Tactile OMR Bubbles */}
                        <div className="flex items-center gap-2 shrink-0 self-end sm:self-center">
                          {(["A", "B", "C", "D"] as const).map((bubble) => {
                            const filled = chosen === bubble;
                            const isCorrectAns = evalRow?.correctOption === bubble;
                            const isWrongChosen = evalRow && filled && !evalRow.isCorrect;

                            return (
                              <button
                                key={bubble}
                                type="button"
                                disabled={Boolean(omrSubmitted)}
                                onClick={() => handleOmrBubble(q.id, bubble)}
                                aria-label={`Q${idx + 1} Option ${bubble}`}
                                aria-pressed={filled}
                                className={cn(
                                  "h-11 w-11 rounded-full border-2 text-xs font-bold flex items-center justify-center",
                                  "transition-[transform,background-color,border-color,color] duration-150 [transition-timing-function:var(--ease-out-ui)] active:scale-95 disabled:active:scale-100",
                                  isCorrectAns && omrSubmitted
                                    ? "bg-emerald-mastery border-emerald-mastery text-white"
                                    : isWrongChosen
                                    ? "bg-crimson-alert border-crimson-alert text-white"
                                    : filled
                                    ? "bg-slate-900 dark:bg-indigo-academic border-slate-900 dark:border-indigo-academic text-white scale-105"
                                    : "bg-surface border-hairline-strong text-ink-secondary hover:border-indigo-academic"
                                )}
                              >
                                {bubble}
                              </button>
                            );
                          })}
                        </div>
                      </div>

                      {evalRow && !evalRow.isCorrect && (q.explanation_hi || q.explanation_en) && (
                        <div className="rounded-lg bg-surface-warm border border-amber-warm/30 px-3 py-2 text-xs text-ink flex items-start gap-2">
                          <XCircle className="h-4 w-4 text-crimson-ink shrink-0 mt-0.5" />
                          <MathMarkdown
                            inline
                            content={lang === "EN" ? q.explanation_en ?? "" : q.explanation_hi ?? ""}
                          />
                        </div>
                      )}
                    </Card>
                  );
                })}
              </div>

              {!omrSubmitted && (
                <div className="flex justify-end">
                  <Button
                    size="lg"
                    variant="primary"
                    loading={omrSubmitting}
                    onClick={handleOmrSubmit}
                    leftIcon={<CheckCircle2 className="h-4 w-4" />}
                  >
                    {t(
                      `OMR शीट जमा करें (${Object.keys(omrAnswers).length}/${omrData.attemptLimit})`,
                      `Submit OMR Sheet (${Object.keys(omrAnswers).length}/${omrData.attemptLimit})`
                    )}
                  </Button>
                </div>
              )}
            </>
          )}
        </div>
      )}

      {/* ==================== TAB 6: PERSONAL REVISION QUEUE ==================== */}
      {tab === "revision" && (
        <div className="space-y-4">
          {buckets.revisionQuestions.length === 0 ? (
            <Card variant="subtle" className="text-center py-10 space-y-2">
              <CheckCircle2 className="h-9 w-9 text-emerald-ink mx-auto" />
              <h3 className="text-base font-bold text-ink">
                {t("आपकी दोहराव सूची बिल्कुल साफ है!", "Your Revision Queue Is All Clear!")}
              </h3>
              <p className="text-xs sm:text-sm text-ink-secondary max-w-md mx-auto">
                {t(
                  "अभ्यास में जो प्रश्न गलत होंगे या जिन्हें आप 'दोहराना है' चिह्नित करेंगे, वे अपने आप यहाँ जुड़ जाएँगे। लगातार 2 सही उत्तर देने पर वे हल हो जाते हैं।",
                  "Any missed MCQs or subjective answers marked 'Needs Review' automatically appear here. Answer correctly twice in a row to master them!"
                )}
              </p>
            </Card>
          ) : (
            <div className="space-y-4">
              {buckets.revisionQuestions.map((q, idx) =>
                q.question_type === "MCQ" ? (
                  renderMcqCard(q, idx, true)
                ) : (
                  <Card key={q.id} className="space-y-3">
                    <Badge variant="amber">{t("दोहराव आवश्यक", "Needs Revision")}</Badge>
                    <div className="font-bold text-ink">
                      <MathMarkdown inline content={lang === "EN" ? q.q_en : q.q_hi} />
                    </div>
                    {(q.model_answer_hi || q.model_answer_en) && (
                      <MathMarkdown
                        content={lang === "EN" ? q.model_answer_en ?? "" : q.model_answer_hi ?? ""}
                      />
                    )}
                    <Button
                      size="sm"
                      variant="emerald"
                      onClick={() => handleSelfCheck(q, "CONFIDENT")}
                      leftIcon={<CheckCircle2 className="h-4 w-4" />}
                    >
                      {t("अब पक्का याद हो गया", "Mark Mastered Now")}
                    </Button>
                  </Card>
                )
              )}
            </div>
          )}
        </div>
      )}
    </div>
  );
}
