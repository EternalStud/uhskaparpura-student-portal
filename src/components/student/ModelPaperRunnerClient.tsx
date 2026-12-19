"use client";

import React, { useCallback, useEffect, useMemo, useRef, useState } from "react";
import Link from "next/link";
import {
  AlertTriangle,
  ArrowLeft,
  ArrowRight,
  Award,
  BookOpen,
  CheckCircle2,
  ClipboardCheck,
  Clock,
  Eye,
  EyeOff,
  FileText,
  Flag,
  Pause,
  PenTool,
  Play,
  Printer,
  RefreshCw,
  RotateCcw,
  ShieldCheck,
  Sparkles,
  Target,
  TrendingUp,
  XCircle,
} from "lucide-react";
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
import { cn } from "@/components/ui/cn";
import {
  buildSafePdfTitle,
  formatClassLabel,
  printWithDynamicTitle,
} from "@/lib/print/pdf-filename";
import type {
  AssembledModelPaper,
  AssembledSubjectiveQuestion,
  ModelPaperSubmitResponse,
} from "@/lib/exams/bseb-model-paper";

type RunnerPhase = "OMR" | "SUBJECTIVE" | "RESULTS";
type SubjectiveFilter = "ALL" | "SHORT_2M" | "LONG_5M";
type OmrReviewFilter = "ALL" | "WRONG" | "CORRECT";

interface ModelPaperRunnerClientProps {
  paper: AssembledModelPaper;
  studentName: string;
  studentClassNum: number;
  isGuestPreview: boolean;
  onExit: () => void;
  onRetake: () => void;
  onCompleted?: (result: ModelPaperSubmitResponse) => void;
}

function formatDurationClock(totalSeconds: number): string {
  const safe = Math.max(0, Math.floor(totalSeconds));
  const hrs = Math.floor(safe / 3600);
  const mins = Math.floor((safe % 3600) / 60);
  const secs = safe % 60;
  const pad = (v: number) => String(v).padStart(2, "0");
  if (hrs > 0) {
    return `${hrs}:${pad(mins)}:${pad(secs)}`;
  }
  return `${pad(mins)}:${pad(secs)}`;
}

function formatReadableMinutes(totalSeconds: number, lang: "HI" | "EN" | "BOTH"): string {
  const mins = Math.floor(totalSeconds / 60);
  const secs = totalSeconds % 60;
  if (lang === "EN") {
    return mins > 0 ? `${mins}m ${secs}s` : `${secs}s`;
  }
  return mins > 0 ? `${mins} मिनट ${secs} सेकंड` : `${secs} सेकंड`;
}

export function ModelPaperRunnerClient({
  paper,
  studentName,
  studentClassNum,
  isGuestPreview,
  onExit,
  onRetake,
  onCompleted,
}: ModelPaperRunnerClientProps) {
  const { lang, t } = useLanguage();
  const toast = useToast();

  const initialPhase: RunnerPhase =
    paper.omrQuestions.length > 0 ? "OMR" : "SUBJECTIVE";
  const [phase, setPhase] = useState<RunnerPhase>(initialPhase);

  // Countdown timer state
  const totalDurationSeconds = paper.durationMinutes * 60;
  const [remainingSeconds, setRemainingSeconds] = useState<number>(totalDurationSeconds);
  const [elapsedSeconds, setElapsedSeconds] = useState<number>(0);
  const [timerPaused, setTimerPaused] = useState<boolean>(false);

  // Section A OMR state
  const [omrAnswers, setOmrAnswers] = useState<Record<string, "A" | "B" | "C" | "D">>({});
  const [flaggedOmr, setFlaggedOmr] = useState<Record<string, boolean>>({});
  const [paletteOpen, setPaletteOpen] = useState<boolean>(false);

  // Section B Subjective state
  const [subjFilter, setSubjFilter] = useState<SubjectiveFilter>("ALL");
  const [roughNotes, setRoughNotes] = useState<Record<string, string>>({});
  const [revealedSubj, setRevealedSubj] = useState<Record<string, boolean>>({});
  const [checkedSteps, setCheckedSteps] = useState<Record<string, number[]>>({});
  const [manualSubjMarks, setManualSubjMarks] = useState<Record<string, number>>({});

  // Submission & Result state
  const [submitting, setSubmitting] = useState<boolean>(false);
  const [result, setResult] = useState<ModelPaperSubmitResponse | null>(null);
  const [reviewFilter, setReviewFilter] = useState<OmrReviewFilter>("ALL");

  const questionRefs = useRef<Record<string, HTMLDivElement | null>>({});

  // Countdown ticker (pauses cleanly when timerPaused or on RESULTS screen)
  useEffect(() => {
    if (phase === "RESULTS" || timerPaused) return;
    const id = window.setInterval(() => {
      setRemainingSeconds((prev) => (prev > 0 ? prev - 1 : 0));
      setElapsedSeconds((prev) => prev + 1);
    }, 1000);
    return () => window.clearInterval(id);
  }, [phase, timerPaused]);

  const omrAttemptedCount = useMemo(
    () => Object.keys(omrAnswers).length,
    [omrAnswers]
  );

  const omrRemainingQuota = Math.max(0, paper.omrAttemptLimit - omrAttemptedCount);

  // 0ms optimistic OMR bubble selection enforcing official BSEB attempt limit cleanly
  const handleSelectOmrOption = useCallback(
    (questionId: string, optionKey: "A" | "B" | "C" | "D") => {
      setOmrAnswers((prev) => {
        const current = prev[questionId];
        // Clicking the already-filled bubble clears it so the student can reallocate their BSEB 50% choice
        if (current === optionKey) {
          const next = { ...prev };
          delete next[questionId];
          return next;
        }
        // Changing option on an already-attempted question is always allowed
        if (current !== undefined) {
          return { ...prev, [questionId]: optionKey };
        }
        // Selecting a new question: enforce official BSEB OMR cap
        const currentCount = Object.keys(prev).length;
        if (currentCount >= paper.omrAttemptLimit) {
          toast.warning(
            t(
              `BSEB नियम: अधिकतम ${paper.omrAttemptLimit} प्रश्नों के उत्तर ही मान्य हैं। नया प्रश्न चुनने के लिए किसी पुराने उत्तर पर दोबारा क्लिक कर उसे हटाएँ।`,
              `BSEB Rule: Maximum ${paper.omrAttemptLimit} OMR answers allowed. Tap an already-selected bubble to unselect it before choosing another.`
            )
          );
          return prev;
        }
        return { ...prev, [questionId]: optionKey };
      });
    },
    [paper.omrAttemptLimit, t, toast]
  );

  const toggleFlagOmr = useCallback((questionId: string) => {
    setFlaggedOmr((prev) => ({ ...prev, [questionId]: !prev[questionId] }));
  }, []);

  const scrollToOmrQuestion = useCallback((questionId: string) => {
    const el = questionRefs.current[questionId];
    if (el) {
      el.scrollIntoView({ behavior: "smooth", block: "center" });
    }
  }, []);

  // Compute awarded marks per subjective question from checked rubric steps or quick preset
  const getSubjectiveAwardedMarks = useCallback(
    (q: AssembledSubjectiveQuestion): number => {
      if (manualSubjMarks[q.id] !== undefined) {
        return Math.max(0, Math.min(q.marks, manualSubjMarks[q.id]));
      }
      const checked = checkedSteps[q.id] ?? [];
      if (checked.length === 0) return 0;
      const checkedSet = new Set(checked);
      const sum = q.markingScheme.reduce(
        (acc, step) => (checkedSet.has(step.step_no) ? acc + step.marks : acc),
        0
      );
      return Math.max(0, Math.min(q.marks, Math.round(sum * 100) / 100));
    },
    [checkedSteps, manualSubjMarks]
  );

  const toggleRubricStep = useCallback(
    (q: AssembledSubjectiveQuestion, stepNo: number) => {
      setManualSubjMarks((prev) => {
        if (prev[q.id] === undefined) return prev;
        const next = { ...prev };
        delete next[q.id];
        return next;
      });
      setCheckedSteps((prev) => {
        const list = prev[q.id] ?? [];
        const exists = list.includes(stepNo);
        const nextList = exists
          ? list.filter((s) => s !== stepNo)
          : [...list, stepNo];
        return { ...prev, [q.id]: nextList };
      });
    },
    []
  );

  const setQuickSubjectiveScore = useCallback(
    (q: AssembledSubjectiveQuestion, targetMarks: number) => {
      const clamped = Math.max(0, Math.min(q.marks, targetMarks));
      setManualSubjMarks((prev) => ({ ...prev, [q.id]: clamped }));
      if (clamped >= q.marks) {
        setCheckedSteps((prev) => ({
          ...prev,
          [q.id]: q.markingScheme.map((s) => s.step_no),
        }));
      } else if (clamped === 0) {
        setCheckedSteps((prev) => ({ ...prev, [q.id]: [] }));
      }
    },
    []
  );

  const liveSubjectiveScore = useMemo(() => {
    return paper.subjectiveQuestions.reduce(
      (acc, q) => acc + getSubjectiveAwardedMarks(q),
      0
    );
  }, [paper.subjectiveQuestions, getSubjectiveAwardedMarks]);

  const revealedSubjCount = useMemo(
    () => Object.values(revealedSubj).filter(Boolean).length,
    [revealedSubj]
  );

  const filteredSubjectives = useMemo(() => {
    if (subjFilter === "ALL") return paper.subjectiveQuestions;
    return paper.subjectiveQuestions.filter((q) => q.questionType === subjFilter);
  }, [paper.subjectiveQuestions, subjFilter]);

  const short2mCount = useMemo(
    () => paper.subjectiveQuestions.filter((q) => q.questionType === "SHORT_2M").length,
    [paper.subjectiveQuestions]
  );
  const long5mCount = useMemo(
    () => paper.subjectiveQuestions.filter((q) => q.questionType === "LONG_5M").length,
    [paper.subjectiveQuestions]
  );

  const handleSubmitPaper = useCallback(async () => {
    if (submitting) return;
    setSubmitting(true);
    try {
      const subjectiveEvals = paper.subjectiveQuestions.map((q) => ({
        questionId: q.id,
        awardedMarks: getSubjectiveAwardedMarks(q),
        checkedStepNos: checkedSteps[q.id] ?? [],
      }));

      const res = await fetch("/api/student/model-papers/submit", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({
          paperKey: paper.paperKey,
          mode: paper.mode,
          durationSeconds: elapsedSeconds,
          omrAttemptLimit: paper.omrAttemptLimit,
          omrQuestionIds: paper.omrQuestions.map((q) => q.id),
          omrAnswers,
          subjectiveQuestionIds: paper.subjectiveQuestions.map((q) => q.id),
          subjectiveEvals,
        }),
      });

      const data = (await res.json()) as ModelPaperSubmitResponse & {
        error?: string;
        errorEn?: string;
      };

      if (!res.ok) {
        toast.error(
          t(
            data.error ?? "मॉडल पेपर जमा करने में समस्या आई।",
            data.errorEn ?? "Could not submit model paper."
          )
        );
        return;
      }

      setResult(data);
      setPhase("RESULTS");
      onCompleted?.(data);
      window.scrollTo({ top: 0, behavior: "smooth" });
    } catch {
      toast.error(
        t(
          "नेटवर्क त्रुटि — कृपया दोबारा प्रयास करें।",
          "Network error — please try submitting again."
        )
      );
    } finally {
      setSubmitting(false);
    }
  }, [
    submitting,
    paper,
    elapsedSeconds,
    omrAnswers,
    checkedSteps,
    getSubjectiveAwardedMarks,
    onCompleted,
    t,
    toast,
  ]);

  const handlePrintScorecard = useCallback(() => {
    const classLabel = formatClassLabel(studentClassNum || 10, lang);
    const title =
      lang === "EN"
        ? buildSafePdfTitle([
            classLabel,
            paper.shortTitleEn,
            "Model Paper Report",
          ])
        : buildSafePdfTitle([
            classLabel,
            paper.shortTitleHi,
            "मॉडल पेपर रिपोर्ट",
          ]);
    printWithDynamicTitle(title);
  }, [lang, paper.shortTitleEn, paper.shortTitleHi, studentClassNum]);

  const timerUrgency =
    remainingSeconds <= 120
      ? "crimson"
      : remainingSeconds <= 600
      ? "amber"
      : "indigo";

  const omrQuestionLookup = useMemo(
    () => new Map(paper.omrQuestions.map((q) => [q.id, q])),
    [paper.omrQuestions]
  );

  const filteredOmrReview = useMemo(() => {
    if (!result) return [];
    if (reviewFilter === "CORRECT") {
      return result.omrReview.filter((r) => r.counted && r.isCorrect);
    }
    if (reviewFilter === "WRONG") {
      return result.omrReview.filter(
        (r) => !r.isCorrect || r.selectedOption === null || r.ignoredByCap
      );
    }
    return result.omrReview;
  }, [result, reviewFilter]);

  // ===========================================================================
  // PHASE 3: INSTANT BOARD SCORECARD & WEAK CHAPTER RECOVERY PLAN
  // ===========================================================================
  if (phase === "RESULTS" && result) {
    const band = result.predictedBand;
    return (
      <div className="space-y-6 pb-12 print-sheet">
        {/* Print-Only Formal Header */}
        <div className="hidden print-only border-b-2 border-slate-800 pb-4 mb-4">
          <div className="text-xs font-bold uppercase tracking-wider text-slate-600">
            {t(
              "बिहार विद्यालय परीक्षा समिति (BSEB) कक्षा 10 · मॉडल पेपर स्कोरकार्ड",
              "Bihar School Examination Board (BSEB) Class 10 · Model Paper Scorecard"
            )}
          </div>
          <h1 className="text-xl font-bold text-slate-900 mt-1">
            {t(paper.titleHi, paper.titleEn)}
          </h1>
          <div className="flex flex-wrap gap-4 text-xs text-slate-700 mt-2">
            <span>
              <strong>{t("विद्यार्थी:", "Student:")}</strong> {studentName}
            </span>
            <span>
              <strong>{t("विषय कोड:", "Subject Code:")}</strong> {paper.bsebCode}
            </span>
            <span>
              <strong>{t("मोड:", "Mode:")}</strong>{" "}
              {paper.mode === "FULL_BOARD"
                ? t("पूर्ण बोर्ड पैटर्न", "Full Board Pattern")
                : t("त्वरित 45-मिनट मॉक", "Express 45-Min Mock")}
            </span>
          </div>
        </div>

        {/* Top Navigation & Export Actions */}
        <div className="flex flex-wrap items-center justify-between gap-3 no-print">
          <Button
            variant="secondary"
            size="sm"
            onClick={onExit}
            leftIcon={<ArrowLeft className="h-4 w-4" />}
          >
            {t("सभी मॉडल पेपर", "All Model Papers")}
          </Button>
          <div className="flex flex-wrap items-center gap-2">
            <Button
              variant="secondary"
              size="sm"
              onClick={handlePrintScorecard}
              leftIcon={<Printer className="h-4 w-4" />}
            >
              {t("PDF रिपोर्ट प्रिंट करें", "Export PDF Report")}
            </Button>
            <Button
              variant="primary"
              size="sm"
              onClick={onRetake}
              leftIcon={<RotateCcw className="h-4 w-4" />}
            >
              {t("नया सेट हल करें", "Attempt Fresh Paper")}
            </Button>
          </div>
        </div>

        {/* Guest Preview Notice */}
        {(result.isGuestPreview || isGuestPreview) && (
          <Card variant="warm" padding="sm" className="flex items-start gap-2.5">
            <ShieldCheck className="h-5 w-5 text-amber-ink shrink-0 mt-0.5" />
            <div className="text-xs sm:text-sm text-ink">
              <strong>
                {t("अतिथि समीक्षा परिणाम:", "Guest Preview Result:")}
              </strong>{" "}
              {t(
                "आपका संपूर्ण बोर्ड स्कोरकार्ड और कमज़ोर अध्यायों का विश्लेषण तुरंत तैयार है। अतिथि खाते के अभ्यास विद्यालय के रिकॉर्ड में सहेजे नहीं जाते।",
                "Your full board scorecard and weak-chapter diagnosis are computed live. Guest preview attempts are not stored in school records."
              )}
            </div>
          </Card>
        )}

        {/* Hero Predicted BSEB Score Card */}
        <Card
          variant={
            band.variant === "emerald"
              ? "default"
              : band.variant === "indigo"
              ? "indigo"
              : "warm"
          }
          padding="lg"
          className="space-y-5 border-2 border-indigo-academic/25"
        >
          <div className="flex flex-col md:flex-row md:items-center justify-between gap-4">
            <div className="space-y-2">
              <div className="flex flex-wrap items-center gap-2">
                <Badge variant="indigo">
                  {t(`कोड ${paper.bsebCode}`, `Code ${paper.bsebCode}`)}
                </Badge>
                <Badge variant={band.variant}>
                  {paper.mode === "FULL_BOARD"
                    ? t("पूर्ण बोर्ड मॉडल पेपर", "Full Board Model Paper")
                    : t("त्वरित बोर्ड मॉक", "Express Board Mock")}
                </Badge>
                {result.saved && (
                  <Badge variant="emerald">
                    {t("प्रगति में सहेजा गया", "Saved to Progress")}
                  </Badge>
                )}
              </div>
              <h1 className="text-xl sm:text-2xl font-bold text-ink">
                <BiText hi={paper.titleHi} en={paper.titleEn} inline />
              </h1>
              <p className="text-xs sm:text-sm text-ink-secondary max-w-2xl">
                {t(band.guidanceHi, band.guidanceEn)}
              </p>
            </div>

            <div className="flex flex-col items-start md:items-end shrink-0 rounded-paper bg-surface-subtle border border-hairline px-5 py-4 min-w-[190px]">
              <span className="text-[11px] font-bold uppercase tracking-wider text-ink-muted">
                {t("कुल प्राप्तांक", "Total Score")}
              </span>
              <div className="text-3xl sm:text-4xl font-extrabold text-indigo-ink tabular-nums">
                {result.totalScore}
                <span className="text-lg font-semibold text-ink-muted">
                  {" "}
                  / {result.totalMarks}
                </span>
              </div>
              <div className="text-sm font-bold text-ink mt-0.5 tabular-nums">
                {result.percentage.toFixed(1)}%
              </div>
            </div>
          </div>

          {/* Predicted BSEB Annual Exam Band Strip */}
          <div
            className={cn(
              "rounded-paper border p-4 flex flex-col sm:flex-row sm:items-center justify-between gap-3",
              band.variant === "emerald"
                ? "bg-emerald-soft border-emerald-mastery/30"
                : band.variant === "indigo"
                ? "bg-indigo-soft border-indigo-academic/30"
                : band.variant === "crimson"
                ? "bg-crimson-soft border-crimson-alert/30"
                : "bg-amber-soft border-amber-warm/30"
            )}
          >
            <div className="flex items-start gap-3">
              <Award
                className={cn(
                  "h-6 w-6 shrink-0 mt-0.5",
                  band.variant === "emerald"
                    ? "text-emerald-ink"
                    : band.variant === "indigo"
                    ? "text-indigo-ink"
                    : band.variant === "crimson"
                    ? "text-crimson-ink"
                    : "text-amber-ink"
                )}
              />
              <div>
                <div className="text-xs font-bold uppercase tracking-wider text-ink-secondary">
                  {t(
                    "अनुमानित बिहार बोर्ड वार्षिक परीक्षा स्कोर (80 यहाँ = 85+ बोर्ड में)",
                    "Predicted BSEB Annual Exam Score Band (80 Here = 85+ in Board)"
                  )}
                </div>
                <div className="text-base sm:text-lg font-extrabold text-ink mt-0.5">
                  {t(band.labelHi, band.labelEn)}
                </div>
              </div>
            </div>
            <Badge variant={band.variant} className="self-start sm:self-center text-xs px-3 py-1">
              {t(band.predictedRangeHi, band.predictedRangeEn)}
            </Badge>
          </div>

          {/* 3 Section Breakdown KPIs */}
          <div className="grid grid-cols-1 sm:grid-cols-3 gap-3">
            <div className="rounded-paper border border-hairline bg-surface p-3.5 space-y-1">
              <div className="text-xs font-semibold text-ink-muted flex items-center gap-1.5">
                <ClipboardCheck className="h-4 w-4 text-indigo-ink" />
                {t("खण्ड-अ (OMR वस्तुनिष्ठ)", "Section A (OMR Objective)")}
              </div>
              <div className="text-xl font-extrabold text-ink tabular-nums">
                {result.omrScore} / {result.omrMax}
              </div>
              <div className="text-xs text-ink-secondary">
                {t(
                  `${result.omrCorrect} सही · ${result.omrWrong} गलत · ${result.omrCounted}/${result.omrMax} गिना गया`,
                  `${result.omrCorrect} Correct · ${result.omrWrong} Wrong · ${result.omrCounted}/${result.omrMax} Counted`
                )}
              </div>
              {result.omrIgnoredByCap > 0 && (
                <div className="text-[11px] font-semibold text-amber-ink">
                  {t(
                    `${result.omrIgnoredByCap} अतिरिक्त उत्तर BSEB सीमा के कारण अमान्य`,
                    `${result.omrIgnoredByCap} extra answers ignored per BSEB cap`
                  )}
                </div>
              )}
            </div>

            <div className="rounded-paper border border-hairline bg-surface p-3.5 space-y-1">
              <div className="text-xs font-semibold text-ink-muted flex items-center gap-1.5">
                <PenTool className="h-4 w-4 text-amber-ink" />
                {t("खण्ड-ब (विषयनिष्ठ स्व-मूल्यांकन)", "Section B (Subjective Rubric)")}
              </div>
              <div className="text-xl font-extrabold text-ink tabular-nums">
                {result.subjectiveScore} / {result.subjectiveMax}
              </div>
              <div className="text-xs text-ink-secondary">
                {result.subjectiveMax > 0
                  ? t(
                      `${Math.round((result.subjectiveScore / result.subjectiveMax) * 100)}% विषयनिष्ठ अंक`,
                      `${Math.round((result.subjectiveScore / result.subjectiveMax) * 100)}% subjective marks`
                    )
                  : t("कोई विषयनिष्ठ प्रश्न नहीं", "No subjective items")}
              </div>
            </div>

            <div className="rounded-paper border border-hairline bg-surface p-3.5 space-y-1">
              <div className="text-xs font-semibold text-ink-muted flex items-center gap-1.5">
                <Clock className="h-4 w-4 text-emerald-ink" />
                {t("लिया गया समय", "Time Taken")}
              </div>
              <div className="text-xl font-extrabold text-ink tabular-nums">
                {formatReadableMinutes(elapsedSeconds, lang)}
              </div>
              <div className="text-xs text-ink-secondary">
                {t(
                  `निर्धारित समय: ${paper.durationMinutes} मिनट`,
                  `Allotted: ${paper.durationMinutes} mins`
                )}
              </div>
            </div>
          </div>
        </Card>

        {/* Weak Chapters Recovery Plan */}
        <Card padding="lg" className="space-y-4">
          <div className="flex flex-wrap items-center justify-between gap-2">
            <div>
              <h2 className="text-base sm:text-lg font-bold text-ink flex items-center gap-2">
                <Target className="h-5 w-5 text-crimson-ink" />
                {t(
                  "दोहराव के लिए कमज़ोर अध्याय (Weak Chapters Recovery Plan)",
                  "Weak Chapters to Revise (Recovery Plan)"
                )}
              </h2>
              <p className="text-xs sm:text-sm text-ink-secondary mt-0.5">
                {t(
                  "इन अध्यायों में 75% से कम अंक मिले हैं — सीधे नोट्स और अभ्यास खोलकर अपने अंक तेज़ी से बढ़ाएँ।",
                  "You scored below 75% in these chapters — jump straight to Visual Notes or Practice to close the gap."
                )}
              </p>
            </div>
            <Badge variant={result.weakChapters.length > 0 ? "amber" : "emerald"}>
              {result.weakChapters.length > 0
                ? t(`${result.weakChapters.length} अध्याय सुधार हेतु`, `${result.weakChapters.length} to Revise`)
                : t("सभी अध्याय मजबूत!", "All Chapters Strong!")}
            </Badge>
          </div>

          {result.weakChapters.length === 0 ? (
            <div className="rounded-paper bg-emerald-soft border border-emerald-mastery/30 p-4 flex items-center gap-3 text-sm text-ink">
              <CheckCircle2 className="h-5 w-5 text-emerald-ink shrink-0" />
              <span>
                {t(
                  "बधाई हो! इस मॉडल पेपर के हर अध्याय में आपकी सटीकता 75% या उससे अधिक रही।",
                  "Great job! You scored 75% or above in every chapter tested on this model paper."
                )}
              </span>
            </div>
          ) : (
            <div className="grid grid-cols-1 md:grid-cols-2 gap-3">
              {result.weakChapters.map((ch) => (
                <div
                  key={ch.chapterId}
                  className="rounded-paper border border-hairline bg-surface-subtle p-4 flex flex-col justify-between gap-3"
                >
                  <div className="space-y-1">
                    <div className="flex items-center justify-between gap-2">
                      <span className="text-xs font-bold text-indigo-ink">
                        {paper.isMega
                          ? `${t(ch.subjectNameHi, ch.subjectNameEn)} · `
                          : ""}
                        {t(`अध्याय ${ch.chapterNo}`, `Ch ${ch.chapterNo}`)}
                      </span>
                      <Badge
                        variant={ch.accuracyPct < 50 ? "crimson" : "amber"}
                      >
                        {ch.accuracyPct}% ({ch.earned}/{ch.possible})
                      </Badge>
                    </div>
                    <div className="text-sm font-bold text-ink">
                      <BiText hi={ch.titleHi} en={ch.titleEn} inline />
                    </div>
                  </div>
                  <div className="flex flex-wrap items-center gap-2 no-print">
                    <Link
                      href={`/student/chapter/${encodeURIComponent(ch.chapterId)}/notes`}
                      onClick={() => startNavigationProgress()}
                      className="inline-flex items-center gap-1.5 rounded-lg border border-hairline-strong bg-surface px-3 py-1.5 text-xs font-semibold text-ink hover:border-indigo-academic transition-colors active:scale-[0.98]"
                    >
                      <BookOpen className="h-3.5 w-3.5 text-indigo-ink" />
                      {t("विज़ुअल नोट्स", "Visual Notes")}
                    </Link>
                    <Link
                      href={`/student/chapter/${encodeURIComponent(ch.chapterId)}/practice`}
                      onClick={() => startNavigationProgress()}
                      className="inline-flex items-center gap-1.5 rounded-lg bg-indigo-academic px-3 py-1.5 text-xs font-semibold text-white hover:bg-indigo-academic-hover transition-colors active:scale-[0.98]"
                    >
                      <TrendingUp className="h-3.5 w-3.5" />
                      {t("अभ्यास करें", "Practice Now")}
                    </Link>
                  </div>
                </div>
              ))}
            </div>
          )}

          {/* Complete Chapter Accuracy Bars */}
          {result.chapterBreakdown.length > 0 && (
            <div className="pt-3 border-t border-hairline space-y-2.5">
              <div className="text-xs font-bold uppercase tracking-wider text-ink-muted">
                {t("अध्याय-वार सटीकता विवरण", "Per-Chapter Accuracy Breakdown")}
              </div>
              <div className="grid grid-cols-1 sm:grid-cols-2 gap-x-6 gap-y-2.5">
                {result.chapterBreakdown.map((ch) => (
                  <div key={ch.chapterId} className="space-y-1">
                    <div className="flex items-center justify-between gap-2 text-xs">
                      <span className="font-semibold text-ink truncate">
                        {t(`अ.${ch.chapterNo}`, `Ch ${ch.chapterNo}`)}:{" "}
                        {t(ch.titleHi, ch.titleEn)}
                      </span>
                      <span className="font-bold tabular-nums text-ink-secondary shrink-0">
                        {ch.accuracyPct}% ({ch.earned}/{ch.possible})
                      </span>
                    </div>
                    <div className="h-2 w-full rounded-full bg-surface-subtle overflow-hidden">
                      <div
                        className={cn(
                          "h-full rounded-full transition-all duration-300",
                          ch.accuracyPct >= 75
                            ? "bg-emerald-mastery"
                            : ch.accuracyPct >= 50
                            ? "bg-amber-warm"
                            : "bg-crimson-alert"
                        )}
                        style={{ width: `${Math.min(100, Math.max(4, ch.accuracyPct))}%` }}
                      />
                    </div>
                  </div>
                ))}
              </div>
            </div>
          )}
        </Card>

        {/* Detailed Section A OMR Answer Key & Explanations */}
        {result.omrReview.length > 0 && (
          <Card padding="lg" className="space-y-4">
            <div className="flex flex-wrap items-center justify-between gap-3">
              <div>
                <h2 className="text-base sm:text-lg font-bold text-ink">
                  {t("खण्ड-अ OMR उत्तर कुंजी व व्याख्या", "Section A OMR Answer Key & Explanations")}
                </h2>
                <p className="text-xs text-ink-secondary">
                  {t(
                    "अपने प्रत्येक उत्तर की जाँच करें और गलत प्रश्नों की व्याख्या समझें।",
                    "Inspect every OMR item and review explanations for missed questions."
                  )}
                </p>
              </div>
              <div className="flex flex-wrap items-center gap-1.5 no-print">
                {(
                  [
                    { id: "ALL" as const, hi: "सभी", en: "All" },
                    { id: "WRONG" as const, hi: "गलत / छूटे", en: "Missed" },
                    { id: "CORRECT" as const, hi: "सही", en: "Correct" },
                  ] as const
                ).map((f) => (
                  <Button
                    key={f.id}
                    size="sm"
                    variant={reviewFilter === f.id ? "primary" : "secondary"}
                    onClick={() => setReviewFilter(f.id)}
                  >
                    {t(f.hi, f.en)}
                  </Button>
                ))}
              </div>
            </div>

            <div className="space-y-3">
              {filteredOmrReview.map((item) => {
                const q = omrQuestionLookup.get(item.questionId);
                if (!q) return null;
                return (
                  <div
                    key={item.questionId}
                    className={cn(
                      "rounded-paper border p-3.5 space-y-2.5 print-avoid-break",
                      item.counted && item.isCorrect
                        ? "border-emerald-mastery/30 bg-emerald-soft"
                        : item.counted && !item.isCorrect
                        ? "border-crimson-alert/30 bg-crimson-soft"
                        : "border-hairline bg-surface"
                    )}
                  >
                    <div className="flex flex-wrap items-center justify-between gap-2">
                      <div className="flex flex-wrap items-center gap-1.5">
                        <Badge variant="indigo">Q{item.orderNo}</Badge>
                        <span className="text-xs font-semibold text-ink-secondary">
                          {t(`अध्याय ${q.chapterNo}`, `Ch ${q.chapterNo}`)}
                        </span>
                        {q.examYearTag && <Badge variant="amber">{q.examYearTag}</Badge>}
                      </div>
                      <div className="flex items-center gap-1.5">
                        {item.ignoredByCap ? (
                          <Badge variant="amber">
                            {t("BSEB सीमा के बाहर", "Beyond BSEB Cap")}
                          </Badge>
                        ) : item.selectedOption === null ? (
                          <Badge variant="neutral">
                            {t("छोड़ा गया", "Skipped")}
                          </Badge>
                        ) : item.isCorrect ? (
                          <Badge variant="emerald">
                            <CheckCircle2 className="h-3.5 w-3.5 mr-1 inline" />
                            {t("+1 अंक (सही)", "+1 Mark (Correct)")}
                          </Badge>
                        ) : (
                          <Badge variant="crimson">
                            <XCircle className="h-3.5 w-3.5 mr-1 inline" />
                            {t("गलत", "Incorrect")}
                          </Badge>
                        )}
                      </div>
                    </div>

                    <div className="text-sm font-bold text-ink">
                      <MathMarkdown
                        inline
                        content={lang === "EN" ? q.qEn : q.qHi}
                      />
                    </div>

                    <div className="flex flex-wrap gap-x-4 gap-y-1 text-xs">
                      <span className="text-ink-secondary">
                        <strong>{t("आपका उत्तर:", "Your Answer:")}</strong>{" "}
                        {item.selectedOption ?? t("नहीं भरा", "Unanswered")}
                      </span>
                      <span className="text-emerald-ink font-bold">
                        <strong>{t("सही उत्तर:", "Correct Key:")}</strong>{" "}
                        {item.correctOption ?? "—"}
                      </span>
                    </div>

                    {(item.explanationHi || item.explanationEn) && (
                      <div className="rounded-lg bg-surface border border-hairline px-3 py-2 text-xs text-ink-secondary">
                        <MathMarkdown
                          inline
                          content={
                            lang === "EN"
                              ? item.explanationEn ?? item.explanationHi ?? ""
                              : item.explanationHi ?? item.explanationEn ?? ""
                          }
                        />
                      </div>
                    )}
                  </div>
                );
              })}
            </div>
          </Card>
        )}
      </div>
    );
  }

  // ===========================================================================
  // PHASES 1 & 2: ACTIVE EXAM RUNNER (SECTION A OMR + SECTION B SUBJECTIVE)
  // ===========================================================================
  return (
    <div className="space-y-5 pb-20">
      {/* Sticky Exam Header Bar */}
      <div className="sticky top-0 z-20 -mx-3 sm:-mx-4 px-3 sm:px-4 py-3 bg-surface/95 backdrop-blur border-b border-hairline shadow-paper">
        <div className="flex flex-wrap items-center justify-between gap-2.5">
          <div className="flex items-center gap-2.5 min-w-0">
            <Button
              size="sm"
              variant="secondary"
              onClick={onExit}
              leftIcon={<ArrowLeft className="h-4 w-4" />}
            >
              {t("वापस", "Back")}
            </Button>
            <div className="min-w-0">
              <div className="flex items-center gap-1.5 flex-wrap">
                <span className="text-sm sm:text-base font-bold text-ink truncate">
                  {t(paper.shortTitleHi, paper.shortTitleEn)}
                </span>
                <Badge variant="indigo">
                  {paper.actualTotalMarks} {t("अंक", "Marks")}
                </Badge>
                {isGuestPreview && (
                  <Badge variant="amber">
                    {t("अतिथि समीक्षा", "Guest Preview")}
                  </Badge>
                )}
              </div>
              <div className="text-[11px] text-ink-muted">
                {paper.mode === "FULL_BOARD"
                  ? t("पूर्ण बोर्ड पैटर्न सिम्युलेटर", "Full Board Pattern Simulator")
                  : t("त्वरित 45-मिनट बोर्ड मॉक", "Express 45-Min Board Mock")}
              </div>
            </div>
          </div>

          <div className="flex items-center gap-2 flex-wrap">
            {/* Live Countdown Timer */}
            <div
              className={cn(
                "inline-flex items-center gap-1.5 rounded-lg border px-2.5 py-1.5 text-xs sm:text-sm font-extrabold tabular-nums",
                timerUrgency === "crimson"
                  ? "bg-crimson-soft border-crimson-alert/35 text-crimson-ink"
                  : timerUrgency === "amber"
                  ? "bg-amber-soft border-amber-warm/35 text-amber-ink"
                  : "bg-indigo-soft border-indigo-academic/25 text-indigo-ink"
              )}
            >
              <Clock className="h-4 w-4 shrink-0" />
              <span>{formatDurationClock(remainingSeconds)}</span>
              <button
                type="button"
                onClick={() => setTimerPaused((p) => !p)}
                aria-label={timerPaused ? "Resume timer" : "Pause timer"}
                className="ml-1 rounded p-0.5 hover:bg-surface/60 transition-colors active:scale-95"
              >
                {timerPaused ? (
                  <Play className="h-3.5 w-3.5" />
                ) : (
                  <Pause className="h-3.5 w-3.5" />
                )}
              </button>
            </div>

            {/* OMR Counter Pill */}
            {paper.omrQuestions.length > 0 && (
              <Badge
                variant={
                  omrAttemptedCount >= paper.omrAttemptLimit ? "emerald" : "amber"
                }
              >
                OMR: {omrAttemptedCount}/{paper.omrAttemptLimit}
              </Badge>
            )}
          </div>
        </div>

        {/* Section Switch Tabs */}
        <div className="mt-2.5 flex flex-wrap items-center justify-between gap-2">
          <div className="flex items-center gap-2">
            {paper.omrQuestions.length > 0 && (
              <Button
                size="sm"
                variant={phase === "OMR" ? "primary" : "secondary"}
                onClick={() => {
                  setPhase("OMR");
                  window.scrollTo({ top: 0, behavior: "smooth" });
                }}
                leftIcon={<ClipboardCheck className="h-3.5 w-3.5" />}
              >
                {t(
                  `खण्ड-अ: OMR (${paper.omrMaxMarks}M)`,
                  `Section A: OMR (${paper.omrMaxMarks}M)`
                )}
              </Button>
            )}
            {paper.subjectiveQuestions.length > 0 && (
              <Button
                size="sm"
                variant={phase === "SUBJECTIVE" ? "primary" : "secondary"}
                onClick={() => {
                  setPhase("SUBJECTIVE");
                  window.scrollTo({ top: 0, behavior: "smooth" });
                }}
                leftIcon={<PenTool className="h-3.5 w-3.5" />}
              >
                {t(
                  `खण्ड-ब: विषयनिष्ठ (${paper.subjectiveMaxMarks}M)`,
                  `Section B: Subjective (${paper.subjectiveMaxMarks}M)`
                )}
              </Button>
            )}
          </div>

          {phase === "OMR" && paper.omrQuestions.length > 0 && (
            <Button
              size="sm"
              variant="secondary"
              onClick={() => setPaletteOpen((v) => !v)}
            >
              {paletteOpen
                ? t("OMR पैलेट छिपाएँ", "Hide OMR Palette")
                : t("OMR प्रश्न पैलेट", "OMR Question Palette")}
            </Button>
          )}
        </div>

        {/* Collapsible OMR Question Palette */}
        {phase === "OMR" && paletteOpen && (
          <div className="mt-3 pt-3 border-t border-hairline space-y-2">
            <div className="flex flex-wrap items-center justify-between gap-2 text-[11px] text-ink-secondary">
              <span>
                {t(
                  `कुल ${paper.omrOfferedCount} प्रश्न उपलब्ध · अधिकतम ${paper.omrAttemptLimit} उत्तर चुनें (${omrRemainingQuota} शेष)`,
                  `${paper.omrOfferedCount} choices offered · Select best ${paper.omrAttemptLimit} (${omrRemainingQuota} left)`
                )}
              </span>
              <div className="flex items-center gap-3">
                <span className="inline-flex items-center gap-1">
                  <span className="h-2.5 w-2.5 rounded-full bg-indigo-academic inline-block" />
                  {t("भरा गया", "Answered")}
                </span>
                <span className="inline-flex items-center gap-1">
                  <span className="h-2.5 w-2.5 rounded-full border-2 border-amber-warm inline-block" />
                  {t("समीक्षा हेतु", "Flagged")}
                </span>
              </div>
            </div>
            <div className="flex flex-wrap gap-1.5 max-h-40 overflow-y-auto py-0.5">
              {paper.omrQuestions.map((q) => {
                const answered = Boolean(omrAnswers[q.id]);
                const flagged = Boolean(flaggedOmr[q.id]);
                return (
                  <button
                    key={q.id}
                    type="button"
                    onClick={() => {
                      scrollToOmrQuestion(q.id);
                      setPaletteOpen(false);
                    }}
                    className={cn(
                      "h-10 w-10 sm:h-9 sm:w-9 rounded-lg text-xs font-bold tabular-nums flex items-center justify-center border",
                      "transition-[transform,background-color,border-color,color] duration-150 [transition-timing-function:var(--ease-out-ui)] active:scale-95",
                      answered
                        ? "bg-indigo-academic text-white border-indigo-academic"
                        : "bg-surface text-ink-secondary border-hairline-strong hover:border-indigo-academic",
                      flagged && "ring-2 ring-amber-warm ring-offset-1"
                    )}
                  >
                    {q.orderNo}
                  </button>
                );
              })}
            </div>
          </div>
        )}
      </div>

      {/* Scaled Notice (for partially seeded subjects) */}
      {paper.scaledNoticeHi && (
        <Card variant="warm" padding="sm" className="flex items-start gap-2.5">
          <AlertTriangle className="h-4 w-4 text-amber-ink shrink-0 mt-0.5" />
          <p className="text-xs text-ink-secondary leading-relaxed">
            {t(paper.scaledNoticeHi, paper.scaledNoticeEn ?? paper.scaledNoticeHi)}
          </p>
        </Card>
      )}

      {/* ==================== SECTION A: OMR OBJECTIVE ==================== */}
      {phase === "OMR" && (
        <div className="space-y-4">
          <Card variant="indigo" padding="md" className="space-y-1.5">
            <div className="flex flex-wrap items-center justify-between gap-2">
              <h2 className="text-base font-bold text-ink flex items-center gap-2">
                <Sparkles className="h-4 w-4 text-indigo-ink" />
                {t(
                  `खण्ड-अ: वस्तुनिष्ठ प्रश्न (OMR शीट — अधिकतम ${paper.omrAttemptLimit} प्रश्न हल करें)`,
                  `Section A: Objective Questions (OMR Sheet — Attempt up to ${paper.omrAttemptLimit})`
                )}
              </h2>
              <Badge variant="indigo">
                {t(
                  `${paper.omrOfferedCount} में से कोई ${paper.omrAttemptLimit}`,
                  `Any ${paper.omrAttemptLimit} of ${paper.omrOfferedCount}`
                )}
              </Badge>
            </div>
            <p className="text-xs sm:text-sm text-ink-secondary leading-relaxed">
              {t(
                `आधिकारिक BSEB पैटर्न (${paper.omrOfferedCount}→${paper.omrAttemptLimit}): केवल अपने सबसे पक्के ${paper.omrAttemptLimit} प्रश्नों का गोला भरें — कोई नेगेटिव मार्किंग नहीं है। किसी चुने गए विकल्प पर दोबारा टैप करके उसे हटाया या बदला जा सकता है।`,
                `Official BSEB choice rule (${paper.omrOfferedCount}→${paper.omrAttemptLimit}): darken only your most confident ${paper.omrAttemptLimit} answers — zero negative marking. Tap a selected bubble again to unselect or swap.`
              )}
            </p>
          </Card>

          <div className="space-y-4">
            {paper.omrQuestions.map((q) => {
              const chosen = omrAnswers[q.id];
              const isFlagged = Boolean(flaggedOmr[q.id]);
              return (
                <div
                  key={q.id}
                  ref={(el) => {
                    questionRefs.current[q.id] = el;
                  }}
                >
                  <Card
                    padding="md"
                    className={cn(
                      "space-y-3.5 transition-colors",
                      chosen && "border-indigo-academic/40"
                    )}
                  >
                    <div className="flex flex-wrap items-center justify-between gap-2">
                      <div className="flex flex-wrap items-center gap-1.5">
                        <Badge variant={chosen ? "indigo" : "neutral"}>
                          Q{q.orderNo}
                        </Badge>
                        {paper.isMega && (
                          <Badge variant="emerald">
                            {t(q.subjectNameHi, q.subjectNameEn)}
                          </Badge>
                        )}
                        <span className="text-xs font-semibold text-ink-muted">
                          {t(`अध्याय ${q.chapterNo}`, `Ch ${q.chapterNo}`)}
                        </span>
                        {q.difficultyTier === "TOPPER" && (
                          <Badge variant="amber">
                            {t("टॉपर स्तर", "Topper")}
                          </Badge>
                        )}
                        {q.examYearTag && (
                          <Badge variant="emerald">{q.examYearTag}</Badge>
                        )}
                      </div>
                      <button
                        type="button"
                        onClick={() => toggleFlagOmr(q.id)}
                        className={cn(
                          "inline-flex items-center gap-1 rounded-lg border px-2.5 py-1.5 min-h-[38px] text-xs font-semibold",
                          "transition-[transform,background-color,border-color,color] duration-150 [transition-timing-function:var(--ease-out-ui)] active:scale-[0.96]",
                          isFlagged
                            ? "bg-amber-soft border-amber-warm/40 text-amber-ink"
                            : "bg-surface border-hairline text-ink-muted hover:text-ink"
                        )}
                      >
                        <Flag className="h-3.5 w-3.5" />
                        {isFlagged
                          ? t("चिह्नित", "Flagged")
                          : t("बाद में देखें", "Flag")}
                      </button>
                    </div>

                    <div className="text-sm sm:text-base font-bold text-ink leading-relaxed">
                      <BiMathText hi={q.qHi} en={q.qEn} inline />
                    </div>

                    <div className="grid grid-cols-1 sm:grid-cols-2 gap-2.5">
                      {q.options.map((opt) => {
                        const selected = chosen === opt.key;
                        return (
                          <button
                            key={opt.key}
                            type="button"
                            onClick={() => handleSelectOmrOption(q.id, opt.key)}
                            aria-pressed={selected}
                            className={cn(
                              "w-full text-left rounded-paper border-2 px-3.5 py-3 min-h-[54px] flex items-start gap-3",
                              "transition-[transform,background-color,border-color,color] duration-150 [transition-timing-function:var(--ease-out-ui)] active:scale-[0.97]",
                              selected
                                ? "bg-indigo-soft border-indigo-academic text-ink"
                                : "bg-surface border-hairline hover:border-indigo-academic/50 text-ink"
                            )}
                          >
                            <span
                              className={cn(
                                "h-8 w-8 rounded-full border-2 text-xs font-extrabold flex items-center justify-center shrink-0 mt-0.5 transition-colors",
                                selected
                                  ? "bg-indigo-academic border-indigo-academic text-white"
                                  : "bg-surface border-hairline-strong text-ink-secondary"
                              )}
                            >
                              {opt.key}
                            </span>
                            <span className="text-sm leading-relaxed flex-1 min-w-0">
                              <BiMathText
                                hi={opt.text_hi}
                                en={opt.text_en}
                                inline
                              />
                            </span>
                          </button>
                        );
                      })}
                    </div>
                  </Card>
                </div>
              );
            })}
          </div>

          <Card variant="indigo" padding="md" className="flex flex-wrap items-center justify-between gap-3">
            <div>
              <div className="text-sm font-bold text-ink">
                {t(
                  `खण्ड-अ पूरा हुआ? (${omrAttemptedCount}/${paper.omrAttemptLimit} चयनित)`,
                  `Done with Section A? (${omrAttemptedCount}/${paper.omrAttemptLimit} selected)`
                )}
              </div>
              <div className="text-xs text-ink-secondary">
                {paper.subjectiveQuestions.length > 0
                  ? t(
                      "अब खण्ड-ब के लघु (2M) और दीर्घ (5M) प्रश्नों का अभ्यास एवं स्व-मूल्यांकन करें।",
                      "Move to Section B to attempt and self-evaluate 2M Short & 5M Long questions."
                    )
                  : t(
                      "अपना मॉडल पेपर जमा कर तुरंत बिहार बोर्ड अनुमानित रिपोर्ट देखें।",
                      "Submit your paper to view your instant BSEB predicted scorecard."
                    )}
              </div>
            </div>
            {paper.subjectiveQuestions.length > 0 ? (
              <Button
                variant="primary"
                onClick={() => {
                  setPhase("SUBJECTIVE");
                  window.scrollTo({ top: 0, behavior: "smooth" });
                }}
                rightIcon={<ArrowRight className="h-4 w-4" />}
              >
                {t("खण्ड-ब (विषयनिष्ठ) खोलें", "Proceed to Section B (Subjective)")}
              </Button>
            ) : (
              <Button
                variant="emerald"
                loading={submitting}
                onClick={handleSubmitPaper}
                leftIcon={<CheckCircle2 className="h-4 w-4" />}
              >
                {t("मॉडल पेपर जमा करें", "Submit Model Paper")}
              </Button>
            )}
          </Card>
        </div>
      )}

      {/* ==================== SECTION B: SUBJECTIVE & STEP-RUBRIC ==================== */}
      {phase === "SUBJECTIVE" && (
        <div className="space-y-4">
          <Card variant="warm" padding="md" className="space-y-2">
            <div className="flex flex-wrap items-center justify-between gap-2">
              <h2 className="text-base font-bold text-ink flex items-center gap-2">
                <FileText className="h-4 w-4 text-amber-ink" />
                {t(
                  `खण्ड-ब: विषयनिष्ठ प्रश्न एवं बोर्ड अंक-विभाजन स्व-मूल्यांकन (${paper.subjectiveMaxMarks} अंक)`,
                  `Section B: Subjective Questions & BSEB Step-Rubric Evaluation (${paper.subjectiveMaxMarks} Marks)`
                )}
              </h2>
              <Badge variant="amber">
                {t(
                  `स्व-मूल्यांकित: ${liveSubjectiveScore} / ${paper.subjectiveMaxMarks}`,
                  `Self-Scored: ${liveSubjectiveScore} / ${paper.subjectiveMaxMarks}`
                )}
              </Badge>
            </div>
            <p className="text-xs sm:text-sm text-ink-secondary leading-relaxed">
              {t(
                "पहले अपनी कॉपी में (या नीचे दिए रफ़ बॉक्स में) उत्तर लिखें। फिर 'आदर्श उत्तर व अंक विभाजन देखें' पर क्लिक कर प्रत्येक सही चरण (Step) पर टिक लगाएँ — बिल्कुल बिहार बोर्ड परीक्षक की तरह!",
                "Write your answer in your notebook (or the rough pad below) first. Then reveal the BSEB Model Answer and check each rubric step you covered accurately — just like a Bihar Board examiner!"
              )}
            </p>
          </Card>

          {/* Subjective Type Filter */}
          <div className="flex flex-wrap items-center justify-between gap-2">
            <div className="flex flex-wrap items-center gap-2">
              {(
                [
                  {
                    id: "ALL" as const,
                    hi: `सभी (${paper.subjectiveQuestions.length})`,
                    en: `All (${paper.subjectiveQuestions.length})`,
                  },
                  {
                    id: "SHORT_2M" as const,
                    hi: `2-अंक लघु (${short2mCount})`,
                    en: `2M Short (${short2mCount})`,
                  },
                  {
                    id: "LONG_5M" as const,
                    hi: `5-अंक दीर्घ (${long5mCount})`,
                    en: `5M Long (${long5mCount})`,
                  },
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
            <span className="text-xs font-semibold text-ink-muted">
              {t(
                `${revealedSubjCount}/${paper.subjectiveQuestions.length} उत्तर जाँचे गए`,
                `${revealedSubjCount}/${paper.subjectiveQuestions.length} answers checked`
              )}
            </span>
          </div>

          <div className="space-y-4">
            {filteredSubjectives.map((q) => {
              const isLong = q.questionType === "LONG_5M";
              const isRevealed = Boolean(revealedSubj[q.id]);
              const stepChecks = checkedSteps[q.id] ?? [];
              const awarded = getSubjectiveAwardedMarks(q);

              return (
                <Card key={q.id} padding="lg" className="space-y-4">
                  <div className="flex flex-wrap items-center justify-between gap-2">
                    <div className="flex flex-wrap items-center gap-1.5">
                      <Badge variant={isLong ? "amber" : "indigo"}>
                        {isLong
                          ? t(`प्रश्न ${q.orderNo} · 5 अंक दीर्घ`, `Q${q.orderNo} · 5M Long`)
                          : t(`प्रश्न ${q.orderNo} · 2 अंक लघु`, `Q${q.orderNo} · 2M Short`)}
                      </Badge>
                      {paper.isMega && (
                        <Badge variant="emerald">
                          {t(q.subjectNameHi, q.subjectNameEn)}
                        </Badge>
                      )}
                      <span className="text-xs font-semibold text-ink-muted">
                        {t(`अध्याय ${q.chapterNo}`, `Ch ${q.chapterNo}`)}
                      </span>
                      {q.examYearTag && <Badge variant="emerald">{q.examYearTag}</Badge>}
                    </div>
                    <div className="flex items-center gap-2">
                      <Badge variant={awarded > 0 ? "emerald" : "neutral"}>
                        {awarded} / {q.marks} {t("अंक", "M")}
                      </Badge>
                      <ReadAloudButton
                        textHi={q.qHi}
                        textEn={q.qEn}
                        size="sm"
                      />
                    </div>
                  </div>

                  <div className="text-base font-bold text-ink leading-relaxed">
                    <MathMarkdown
                      inline
                      content={lang === "EN" ? q.qEn : q.qHi}
                    />
                  </div>

                  {/* Optional Rough Scratchpad */}
                  <div className="space-y-1">
                    <label
                      htmlFor={`rough-${q.id}`}
                      className="text-[11px] font-semibold text-ink-muted block"
                    >
                      {t(
                        "वैकल्पिक रफ़ बिंदु (अपनी कॉपी में लिखें या मुख्य बिंदु यहाँ नोट करें)",
                        "Optional rough points (write in your notebook or jot key points here)"
                      )}
                    </label>
                    <textarea
                      id={`rough-${q.id}`}
                      rows={isLong ? 3 : 2}
                      value={roughNotes[q.id] ?? ""}
                      onChange={(e) =>
                        setRoughNotes((prev) => ({ ...prev, [q.id]: e.target.value }))
                      }
                      placeholder={t(
                        "यहाँ अपने उत्तर के मुख्य बिंदु लिख सकते हैं...",
                        "Jot your key points before checking the model answer..."
                      )}
                      className="w-full rounded-paper border border-hairline bg-canvas px-3 py-2 text-sm text-ink placeholder:text-ink-muted focus:border-indigo-academic focus:outline-none"
                    />
                  </div>

                  <Button
                    size="sm"
                    variant={isRevealed ? "secondary" : "primary"}
                    onClick={() =>
                      setRevealedSubj((prev) => ({ ...prev, [q.id]: !prev[q.id] }))
                    }
                    leftIcon={
                      isRevealed ? (
                        <EyeOff className="h-4 w-4" />
                      ) : (
                        <Eye className="h-4 w-4" />
                      )
                    }
                  >
                    {isRevealed
                      ? t("आदर्श उत्तर छिपाएँ", "Hide Model Answer & Rubric")
                      : t(
                          "आदर्श उत्तर व अंक विभाजन देखें (स्व-जाँच)",
                          "Reveal Model Answer & Step Rubric"
                        )}
                  </Button>

                  {isRevealed && (
                    <div className="space-y-4 pt-3 border-t border-hairline">
                      {/* Memory Cues */}
                      {q.memoryCues.length > 0 && (
                        <div className="space-y-1.5">
                          <div className="text-xs font-bold uppercase tracking-wider text-amber-ink">
                            {t("मुख्य बिंदु (Memory Cues)", "Key Memory Cues")}
                          </div>
                          <div className="flex flex-wrap gap-1.5">
                            {q.memoryCues.map((cue, idx) => (
                              <span
                                key={idx}
                                className="rounded-full border border-amber-warm/30 bg-surface-warm px-3 py-1 text-xs font-semibold text-amber-ink"
                              >
                                <BiText hi={cue.cue_hi} en={cue.cue_en} inline />
                              </span>
                            ))}
                          </div>
                        </div>
                      )}

                      {/* Official Model Answer */}
                      <div className="rounded-paper border border-hairline bg-canvas/70 p-4 space-y-2">
                        <div className="text-xs font-bold uppercase tracking-wider text-indigo-ink">
                          {t("बिहार बोर्ड आदर्श उत्तर (Model Answer)", "BSEB Model Answer")}
                        </div>
                        {lang === "BOTH" ? (
                          <div className="space-y-3">
                            <MathMarkdown content={q.modelAnswerHi} />
                            {q.modelAnswerEn && (
                              <div className="pt-3 border-t border-hairline text-ink-secondary">
                                <MathMarkdown content={q.modelAnswerEn} />
                              </div>
                            )}
                          </div>
                        ) : (
                          <MathMarkdown
                            content={
                              lang === "EN"
                                ? q.modelAnswerEn || q.modelAnswerHi
                                : q.modelAnswerHi || q.modelAnswerEn
                            }
                          />
                        )}
                      </div>

                      {/* Interactive Step-by-Step BSEB Rubric Checklist */}
                      <div className="rounded-paper border border-indigo-academic/25 bg-indigo-soft p-4 space-y-3">
                        <div className="flex flex-wrap items-center justify-between gap-2">
                          <div className="text-xs font-bold uppercase tracking-wider text-indigo-ink flex items-center gap-1.5">
                            <Award className="h-4 w-4" />
                            {t(
                              "ईमानदार स्व-मूल्यांकन: सही लिखे चरणों पर टिक लगाएँ",
                              "Honest Self-Evaluation: Tick Every Step You Wrote Correctly"
                            )}
                          </div>
                          <div className="flex items-center gap-1.5">
                            <button
                              type="button"
                              onClick={() => setQuickSubjectiveScore(q, 0)}
                              className={cn(
                                "rounded-md border px-2 py-0.5 text-[11px] font-bold transition-colors active:scale-95",
                                awarded === 0
                                  ? "bg-crimson-alert text-white border-crimson-alert"
                                  : "bg-surface text-ink-secondary border-hairline"
                              )}
                            >
                              0M
                            </button>
                            <button
                              type="button"
                              onClick={() =>
                                setQuickSubjectiveScore(q, Math.round((q.marks / 2) * 2) / 2)
                              }
                              className={cn(
                                "rounded-md border px-2 py-0.5 text-[11px] font-bold transition-colors active:scale-95",
                                awarded > 0 && awarded < q.marks
                                  ? "bg-amber-warm text-white border-amber-warm"
                                  : "bg-surface text-ink-secondary border-hairline"
                              )}
                            >
                              {t("आधा", "Half")} ({q.marks / 2}M)
                            </button>
                            <button
                              type="button"
                              onClick={() => setQuickSubjectiveScore(q, q.marks)}
                              className={cn(
                                "rounded-md border px-2 py-0.5 text-[11px] font-bold transition-colors active:scale-95",
                                awarded === q.marks
                                  ? "bg-emerald-mastery text-white border-emerald-mastery"
                                  : "bg-surface text-ink-secondary border-hairline"
                              )}
                            >
                              {t("पूरा", "Full")} ({q.marks}M)
                            </button>
                          </div>
                        </div>

                        <div className="space-y-2">
                          {q.markingScheme.map((step) => {
                            const checked = stepChecks.includes(step.step_no);
                            return (
                              <button
                                key={step.step_no}
                                type="button"
                                onClick={() => toggleRubricStep(q, step.step_no)}
                                aria-pressed={checked}
                                className={cn(
                                  "w-full text-left rounded-lg border px-3 py-2.5 flex items-start justify-between gap-3 transition-all active:scale-[0.99]",
                                  checked
                                    ? "bg-surface border-emerald-mastery text-ink"
                                    : "bg-surface/80 border-hairline text-ink-secondary hover:border-indigo-academic/50"
                                )}
                              >
                                <span className="flex items-start gap-2.5 text-xs sm:text-sm">
                                  <span
                                    className={cn(
                                      "h-5 w-5 rounded border-2 flex items-center justify-center shrink-0 mt-0.5",
                                      checked
                                        ? "bg-emerald-mastery border-emerald-mastery text-white"
                                        : "border-hairline-strong bg-surface"
                                    )}
                                  >
                                    {checked && <CheckCircle2 className="h-3.5 w-3.5" />}
                                  </span>
                                  <span>
                                    <strong>{step.step_no}.</strong>{" "}
                                    <BiText
                                      hi={step.criterion_hi}
                                      en={step.criterion_en}
                                      inline
                                    />
                                  </span>
                                </span>
                                <Badge variant={checked ? "emerald" : "indigo"}>
                                  +{step.marks} {t("अंक", "M")}
                                </Badge>
                              </button>
                            );
                          })}
                        </div>
                      </div>
                    </div>
                  )}
                </Card>
              );
            })}
          </div>
        </div>
      )}

      {/* Sticky Bottom Submission Bar */}
      <div className="fixed bottom-0 left-0 right-0 z-20 bg-surface/95 backdrop-blur border-t border-hairline px-4 py-3 no-print">
        <div className="max-w-5xl mx-auto flex flex-wrap items-center justify-between gap-3">
          <div className="flex flex-wrap items-center gap-3 text-xs sm:text-sm">
            {paper.omrQuestions.length > 0 && (
              <span className="font-semibold text-ink">
                {t("OMR:", "OMR:")}{" "}
                <strong className="text-indigo-ink tabular-nums">
                  {omrAttemptedCount}/{paper.omrAttemptLimit}
                </strong>
              </span>
            )}
            {paper.subjectiveQuestions.length > 0 && (
              <span className="font-semibold text-ink">
                {t("विषयनिष्ठ:", "Subjective:")}{" "}
                <strong className="text-amber-ink tabular-nums">
                  {liveSubjectiveScore}/{paper.subjectiveMaxMarks}
                </strong>
              </span>
            )}
          </div>

          <div className="flex items-center gap-2">
            {phase === "SUBJECTIVE" && paper.omrQuestions.length > 0 && (
              <Button
                size="sm"
                variant="secondary"
                onClick={() => {
                  setPhase("OMR");
                  window.scrollTo({ top: 0, behavior: "smooth" });
                }}
                leftIcon={<ArrowLeft className="h-3.5 w-3.5" />}
              >
                {t("खण्ड-अ OMR", "Section A OMR")}
              </Button>
            )}
            <Button
              size="md"
              variant="emerald"
              loading={submitting}
              onClick={handleSubmitPaper}
              leftIcon={
                submitting ? (
                  <RefreshCw className="h-4 w-4 animate-spin" />
                ) : (
                  <CheckCircle2 className="h-4 w-4" />
                )
              }
            >
              {t("जमा करें और बोर्ड रिपोर्ट देखें", "Submit & View Board Report")}
            </Button>
          </div>
        </div>
      </div>
    </div>
  );
}
