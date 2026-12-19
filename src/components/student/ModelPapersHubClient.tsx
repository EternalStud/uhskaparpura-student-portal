"use client";

import React, { useCallback, useEffect, useMemo, useState } from "react";
import Link from "next/link";
import {
  ArrowLeft,
  Award,
  BookOpen,
  Calendar,
  CheckCircle2,
  ChevronDown,
  ClipboardCheck,
  Clock,
  FileCheck2,
  History,
  Layers,
  Lock,
  PlayCircle,
  RefreshCw,
  ShieldCheck,
  Sparkles,
  Target,
  Zap,
} from "lucide-react";
import { BiText, useLanguage } from "@/components/providers/LanguageProvider";
import {
  Badge,
  Button,
  Card,
  startNavigationProgress,
  useToast,
} from "@/components/ui";
import { cn } from "@/components/ui/cn";
import {
  BSEB_OFFICIAL_MODEL_PATTERNS,
  getModelPaperBlueprint,
  type AssembledModelPaper,
  type ModelPaperCatalogItem,
  type ModelPaperKey,
  type ModelPaperMode,
  type ModelPapersCatalogResponse,
} from "@/lib/exams/bseb-model-paper";
import { ModelPaperRunnerClient } from "./ModelPaperRunnerClient";

interface ModelPapersHubClientProps {
  studentName: string;
  studentClassNum: number;
  initialIsGuest?: boolean;
}

interface CatalogErrorState {
  locked?: boolean;
  examTitle?: string;
  messageHi: string;
  messageEn: string;
}

function formatAttemptDate(iso: string, lang: "HI" | "EN" | "BOTH"): string {
  try {
    const dt = new Date(iso);
    return dt.toLocaleDateString(lang === "EN" ? "en-IN" : "hi-IN", {
      day: "numeric",
      month: "short",
      year: "numeric",
    });
  } catch {
    return "";
  }
}

export function ModelPapersHubClient({
  studentName,
  studentClassNum,
  initialIsGuest = false,
}: ModelPapersHubClientProps) {
  const { lang, t } = useLanguage();
  const toast = useToast();

  const [loading, setLoading] = useState<boolean>(true);
  const [catalog, setCatalog] = useState<ModelPapersCatalogResponse | null>(null);
  const [errorState, setErrorState] = useState<CatalogErrorState | null>(null);
  const [startingKey, setStartingKey] = useState<string | null>(null);
  const [activePaper, setActivePaper] = useState<AssembledModelPaper | null>(null);
  const [activeRunnerKey, setActiveRunnerKey] = useState<number>(1);
  const [isGuestPreview, setIsGuestPreview] = useState<boolean>(initialIsGuest);
  const [patternGuideOpen, setPatternGuideOpen] = useState<boolean>(false);

  const loadCatalog = useCallback(async () => {
    setLoading(true);
    setErrorState(null);
    try {
      const res = await fetch("/api/student/model-papers", {
        cache: "no-store",
      });
      const json = (await res.json()) as Partial<ModelPapersCatalogResponse> & {
        locked?: boolean;
        examTitle?: string;
        error?: string;
        errorEn?: string;
      };

      if (res.status === 423 || json.locked) {
        setErrorState({
          locked: true,
          examTitle: json.examTitle,
          messageHi:
            json.error ??
            "लाइव कक्षा परीक्षा चल रही है — परीक्षा पूरी होने तक मॉडल पेपर लॉक हैं।",
          messageEn:
            json.errorEn ??
            "A live classroom exam is active — Model Papers are locked until you submit.",
        });
        return;
      }

      if (!res.ok || !Array.isArray(json.papers)) {
        setErrorState({
          messageHi: json.error ?? "मॉडल पेपर सूची लोड नहीं हो सकी।",
          messageEn: json.errorEn ?? "Could not load model papers catalog.",
        });
        return;
      }

      setCatalog(json as ModelPapersCatalogResponse);
      setIsGuestPreview(Boolean(json.isGuestPreview));
    } catch {
      setErrorState({
        messageHi: "नेटवर्क त्रुटि: मॉडल पेपर लोड नहीं हो सके।",
        messageEn: "Network error: unable to load model papers.",
      });
    } finally {
      setLoading(false);
    }
  }, []);

  useEffect(() => {
    loadCatalog();
  }, [loadCatalog]);

  const handleStartPaper = useCallback(
    async (paperKey: ModelPaperKey, mode: ModelPaperMode) => {
      const btnKey = `${paperKey}:${mode}`;
      if (startingKey) return;
      setStartingKey(btnKey);
      try {
        const res = await fetch("/api/student/model-papers", {
          method: "POST",
          headers: { "Content-Type": "application/json" },
          body: JSON.stringify({ paperKey, mode }),
        });
        const json = (await res.json()) as {
          paper?: AssembledModelPaper;
          isGuestPreview?: boolean;
          locked?: boolean;
          error?: string;
          errorEn?: string;
        };

        if (res.status === 423 || json.locked) {
          toast.warning(
            t(
              json.error ?? "लाइव परीक्षा के दौरान मॉडल पेपर लॉक हैं।",
              json.errorEn ?? "Model Papers are locked during an active live exam."
            )
          );
          return;
        }

        if (!res.ok || !json.paper) {
          toast.error(
            t(
              json.error ?? "मॉडल पेपर तैयार नहीं हो सका।",
              json.errorEn ?? "Could not assemble model paper."
            )
          );
          return;
        }

        setIsGuestPreview(Boolean(json.isGuestPreview));
        setActivePaper(json.paper);
        setActiveRunnerKey((k) => k + 1);
        window.scrollTo({ top: 0, behavior: "smooth" });
      } catch {
        toast.error(
          t(
            "नेटवर्क त्रुटि — कृपया पुनः प्रयास करें।",
            "Network error — please try again."
          )
        );
      } finally {
        setStartingKey(null);
      }
    },
    [startingKey, t, toast]
  );

  const megaItem = useMemo(
    () => catalog?.papers.find((p) => p.blueprint.isMega) ?? null,
    [catalog]
  );

  const subjectItems = useMemo(
    () => catalog?.papers.filter((p) => !p.blueprint.isMega) ?? [],
    [catalog]
  );

  // Active Simulator View
  if (activePaper) {
    return (
      <ModelPaperRunnerClient
        key={activeRunnerKey}
        paper={activePaper}
        studentName={studentName}
        studentClassNum={studentClassNum}
        isGuestPreview={isGuestPreview}
        onExit={() => {
          setActivePaper(null);
          loadCatalog();
          window.scrollTo({ top: 0, behavior: "smooth" });
        }}
        onRetake={() => {
          const targetKey = activePaper.paperKey;
          const targetMode = activePaper.mode;
          setActivePaper(null);
          handleStartPaper(targetKey, targetMode);
        }}
      />
    );
  }

  return (
    <div className="space-y-6 pb-10">
      {/* Top Breadcrumb */}
      <div className="flex flex-wrap items-center justify-between gap-2">
        <Link
          href="/student"
          onClick={() => startNavigationProgress()}
          className="inline-flex items-center gap-1.5 text-xs sm:text-sm font-semibold text-indigo-ink hover:underline"
        >
          <ArrowLeft className="h-4 w-4" />
          {t("स्टडी डैशबोर्ड पर वापस जाएँ", "Back to Study Dashboard")}
        </Link>
        <Badge variant="indigo">
          {t("बिहार बोर्ड कक्षा 10 पैटर्न", "BSEB Class 10 Blueprint")}
        </Badge>
      </div>

      {/* Hero Header Card */}
      <Card variant="indigo" padding="lg" className="space-y-4">
        <div className="flex flex-col lg:flex-row lg:items-center justify-between gap-4">
          <div className="space-y-2">
            <div className="inline-flex items-center gap-1.5 rounded-full bg-surface border border-indigo-academic/25 px-3 py-1 text-xs font-bold text-indigo-ink">
              <Award className="h-3.5 w-3.5" />
              {t(
                "80 अंक यहाँ = 85+ अंक बिहार बोर्ड वार्षिक परीक्षा में",
                "80 Marks Here = 85+ Marks in BSEB Annual Exam"
              )}
            </div>
            <h1 className="text-2xl sm:text-3xl font-extrabold text-ink tracking-tight">
              {t(
                "कक्षा 10 बिहार बोर्ड मॉडल पेपर सिम्युलेटर",
                "Class 10 BSEB Board Model Paper Simulator"
              )}
            </h1>
            <p className="text-xs sm:text-sm text-ink-secondary max-w-2xl leading-relaxed">
              {t(
                "असली बिहार विद्यालय परीक्षा समिति (BSEB) पैटर्न पर आधारित पूर्ण 3 घंटे 15 मिनट के बोर्ड पेपर और त्वरित 45-मिनट मॉक हल करें — 50% OMR विकल्प नियम, चरण-वार विषयनिष्ठ अंक विभाजन और कमज़ोर अध्यायों के सुधार प्लान के साथ।",
                "Practice full 3h 15m Bihar Board model papers and express 45-minute mocks calibrated slightly tougher than the actual board exam — complete with official 50% OMR choice cap, step-by-step subjective rubrics, and weak-chapter recovery plans."
              )}
            </p>
          </div>

          <div className="grid grid-cols-2 gap-2.5 shrink-0 min-w-[220px]">
            <div className="rounded-paper bg-surface border border-hairline px-3.5 py-2.5">
              <div className="text-[11px] font-semibold text-ink-muted">
                {t("उपलब्ध पेपर", "Available Papers")}
              </div>
              <div className="text-xl font-extrabold text-indigo-ink tabular-nums">
                {catalog ? catalog.papers.length : 9}
              </div>
            </div>
            <div className="rounded-paper bg-surface border border-hairline px-3.5 py-2.5">
              <div className="text-[11px] font-semibold text-ink-muted">
                {t("सर्वश्रेष्ठ स्कोर", "Best Score")}
              </div>
              <div className="text-xl font-extrabold text-emerald-ink tabular-nums">
                {catalog && catalog.overallBestPct !== null
                  ? `${catalog.overallBestPct.toFixed(0)}%`
                  : "—"}
              </div>
            </div>
          </div>
        </div>

        {/* Two Mode Legend */}
        <div className="grid grid-cols-1 sm:grid-cols-2 gap-3 pt-2 border-t border-indigo-academic/15">
          <div className="flex items-start gap-2.5 text-xs text-ink-secondary">
            <Clock className="h-4 w-4 text-indigo-ink shrink-0 mt-0.5" />
            <span>
              <strong className="text-ink">
                {t("पूर्ण बोर्ड पैटर्न (3h 15m):", "Full Board Mode (3h 15m):")}
              </strong>{" "}
              {t(
                "100/80 अंक का पूरा प्रश्नपत्र — उच्च-स्तरीय बोर्ड व टॉपर OMR + लघु व दीर्घ उत्तर।",
                "Complete 100/80-mark paper weighted toward Board, Topper & PYQ questions."
              )}
            </span>
          </div>
          <div className="flex items-start gap-2.5 text-xs text-ink-secondary">
            <Zap className="h-4 w-4 text-amber-ink shrink-0 mt-0.5" />
            <span>
              <strong className="text-ink">
                {t("त्वरित 45-मिनट मॉक:", "Express 45-Min Mock:")}
              </strong>{" "}
              {t(
                "दैनिक मोबाइल अभ्यास हेतु 25–30 OMR + 4 प्रमुख विषयनिष्ठ प्रश्न।",
                "25–30 calibrated OMR choices + 4 key subjective questions for daily mobile practice."
              )}
            </span>
          </div>
        </div>
      </Card>

      {/* Official BSEB Matric (10th) & Inter (12th) Model Paper Pattern Guide */}
      <Card padding="none" className="overflow-hidden">
        <button
          type="button"
          aria-expanded={patternGuideOpen}
          onClick={() => setPatternGuideOpen((v) => !v)}
          className="w-full flex items-center justify-between gap-3 px-4 py-3.5 sm:px-5 text-left hover:bg-surface-subtle/60 transition-[background-color] duration-150 min-h-[52px]"
        >
          <div className="flex items-center gap-2.5 min-w-0">
            <span className="inline-flex h-8 w-8 shrink-0 items-center justify-center rounded-lg bg-indigo-soft text-indigo-ink">
              <FileCheck2 className="h-4 w-4" aria-hidden="true" />
            </span>
            <div className="min-w-0">
              <div className="text-sm font-bold text-ink leading-snug">
                {t(
                  "आधिकारिक बिहार बोर्ड (BSEB) मॉडल पेपर पैटर्न — मैट्रिक व इंटर",
                  "Official Bihar Board (BSEB) Model Paper Pattern — Matric & Inter"
                )}
              </div>
              <div className="text-xs text-ink-secondary">
                {t(
                  "100→50, 80→40 और इंटर 70→35 OMR विकल्प नियम, 15 मिनट पठन समय व विषयनिष्ठ अंक विभाजन",
                  "100→50, 80→40 & Inter 70→35 OMR choice rules, 15-min cool-off time & subjective blueprint"
                )}
              </div>
            </div>
          </div>
          <ChevronDown
            className={cn(
              "h-4 w-4 shrink-0 text-ink-muted transition-transform duration-200",
              patternGuideOpen && "rotate-180 text-indigo-ink"
            )}
            aria-hidden="true"
          />
        </button>

        {patternGuideOpen && (
          <div className="border-t border-hairline px-4 py-4 sm:px-5 space-y-3 bg-canvas/50">
            <div className="grid grid-cols-1 md:grid-cols-2 gap-3">
              {BSEB_OFFICIAL_MODEL_PATTERNS.map((pat) => (
                <div
                  key={pat.id}
                  className="rounded-paper border border-hairline bg-surface p-3.5 space-y-2"
                >
                  <div className="flex flex-wrap items-center justify-between gap-1.5">
                    <Badge variant={pat.level === "MATRIC_10" ? "indigo" : "emerald"}>
                      {pat.level === "MATRIC_10"
                        ? t("मैट्रिक · कक्षा 10", "Matric · Class 10")
                        : t("इंटर · कक्षा 12", "Inter · Class 12")}
                    </Badge>
                    <span className="text-[11px] font-semibold text-ink-muted inline-flex items-center gap-1">
                      <Clock className="h-3 w-3" />
                      {t(pat.durationLabelHi, pat.durationLabelEn)}
                    </span>
                  </div>
                  <div className="text-sm font-bold text-ink leading-snug">
                    {t(pat.labelHi, pat.labelEn)}
                  </div>
                  <p className="text-[11px] text-ink-muted leading-relaxed">
                    {t(pat.subjectsHi, pat.subjectsEn)}
                  </p>
                  <div className="space-y-1 pt-1 border-t border-hairline text-xs text-ink-secondary leading-relaxed">
                    <div>
                      <strong className="text-indigo-ink">
                        {t("खण्ड-अ:", "Section A:")}
                      </strong>{" "}
                      {t(pat.sectionAHi, pat.sectionAEn)}
                    </div>
                    <div>
                      <strong className="text-amber-ink">
                        {t("खण्ड-ब:", "Section B:")}
                      </strong>{" "}
                      {t(pat.sectionBHi, pat.sectionBEn)}
                    </div>
                  </div>
                </div>
              ))}
            </div>
            <p className="text-xs text-ink-secondary rounded-lg border border-amber-warm/30 bg-surface-warm px-3 py-2 leading-relaxed">
              <strong className="text-amber-ink">
                {t("महत्वपूर्ण BSEB OMR नियम:", "Important BSEB OMR Rule:")}
              </strong>{" "}
              {t(
                "यदि कोई विद्यार्थी निर्धारित सीमा (50 / 40 / 35) से अधिक वस्तुनिष्ठ प्रश्नों के गोले भरता है, तो बोर्ड मूल्यांकन में केवल पहले 50 / 40 / 35 उत्तर ही जाँचे जाते हैं। कोई नेगेटिव मार्किंग नहीं होती।",
                "If a candidate darkens more than the allowed limit (50 / 40 / 35) on the OMR sheet, only the first 50 / 40 / 35 attempted responses are evaluated. There is no negative marking."
              )}
            </p>
          </div>
        )}
      </Card>

      {/* Guest Preview Notice */}
      {isGuestPreview && (
        <Card variant="warm" padding="sm" className="flex items-start gap-2.5">
          <ShieldCheck className="h-5 w-5 text-amber-ink shrink-0 mt-0.5" />
          <p className="text-xs sm:text-sm text-ink">
            <strong>{t("अतिथि समीक्षा मोड:", "Guest Preview Mode:")}</strong>{" "}
            {t(
              "आप किसी भी विषय का पूरा मॉडल पेपर हल कर सकते हैं और तुरंत अनुमानित बोर्ड रिपोर्ट देख सकते हैं (परिणाम स्कूल रिकॉर्ड में सहेजे नहीं जाएँगे)।",
              "You can launch any full board paper or express mock and view instant predicted scorecards (attempts are not saved to school records)."
            )}
          </p>
        </Card>
      )}

      {/* Loading / Locked / Error States */}
      {loading ? (
        <div className="space-y-4">
          <Card className="h-44 animate-pulse" />
          <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
            {[1, 2, 3, 4].map((i) => (
              <Card key={i} className="h-48 animate-pulse" />
            ))}
          </div>
        </div>
      ) : errorState ? (
        <Card padding="lg" className="text-center py-10 space-y-3">
          {errorState.locked ? (
            <Lock className="h-10 w-10 text-amber-ink mx-auto" />
          ) : (
            <RefreshCw className="h-9 w-9 text-crimson-ink mx-auto" />
          )}
          <h2 className="text-lg font-bold text-ink">
            {errorState.locked
              ? t("लाइव परीक्षा के दौरान मॉडल पेपर लॉक हैं", "Model Papers Temporarily Locked")
              : t("मॉडल पेपर लोड नहीं हो सके", "Unable to Load Model Papers")}
          </h2>
          <p className="text-sm text-ink-secondary max-w-md mx-auto">
            {t(errorState.messageHi, errorState.messageEn)}
          </p>
          {errorState.examTitle && (
            <Badge variant="amber">{errorState.examTitle}</Badge>
          )}
          <div className="pt-2">
            <Button
              size="sm"
              variant="secondary"
              onClick={loadCatalog}
              leftIcon={<RefreshCw className="h-4 w-4" />}
            >
              {t("पुनः जांचें", "Retry")}
            </Button>
          </div>
        </Card>
      ) : (
        <>
          {/* Featured Overall Class 10 Grand Board Simulator */}
          {megaItem && (
            <Card
              padding="lg"
              className="border-2 border-indigo-academic/35 bg-surface space-y-4 shadow-paper-hover"
            >
              <div className="flex flex-col lg:flex-row lg:items-center justify-between gap-4">
                <div className="space-y-2">
                  <div className="flex flex-wrap items-center gap-2">
                    <Badge variant="indigo">
                      <Sparkles className="h-3.5 w-3.5 mr-1 inline" />
                      {t("सभी विषयों का महा-सिम्युलेटर", "All-Subject Grand Simulator")}
                    </Badge>
                    <Badge variant="emerald">
                      {t(
                        `${megaItem.availableMcqCount} OMR · ${megaItem.availableShort2mCount + megaItem.availableLong5mCount} विषयनिष्ठ उपलब्ध`,
                        `${megaItem.availableMcqCount} OMR · ${megaItem.availableShort2mCount + megaItem.availableLong5mCount} Subjective Ready`
                      )}
                    </Badge>
                    {megaItem.bestPercentage !== null && (
                      <Badge variant="amber">
                        {t(
                          `सर्वश्रेष्ठ: ${megaItem.bestPercentage.toFixed(0)}%`,
                          `Best: ${megaItem.bestPercentage.toFixed(0)}%`
                        )}
                      </Badge>
                    )}
                  </div>
                  <h2 className="text-lg sm:text-xl font-extrabold text-ink">
                    <BiText
                      hi={megaItem.blueprint.titleHi}
                      en={megaItem.blueprint.titleEn}
                      inline
                    />
                  </h2>
                  <p className="text-xs sm:text-sm text-ink-secondary max-w-2xl">
                    {t(
                      megaItem.blueprint.subtitleHi,
                      megaItem.blueprint.subtitleEn
                    )}
                  </p>
                </div>

                <div className="flex flex-col sm:flex-row lg:flex-col gap-2 shrink-0 min-w-[220px]">
                  <Button
                    variant="primary"
                    disabled={!megaItem.readyForFullBoard || Boolean(startingKey)}
                    loading={startingKey === `${megaItem.blueprint.paperKey}:FULL_BOARD`}
                    onClick={() =>
                      handleStartPaper(megaItem.blueprint.paperKey, "FULL_BOARD")
                    }
                    leftIcon={<PlayCircle className="h-4 w-4" />}
                  >
                    {t("पूर्ण महा-बोर्ड पेपर (3h 15m)", "Full Grand Board (3h 15m)")}
                  </Button>
                  <Button
                    variant="secondary"
                    disabled={!megaItem.readyForMiniMock || Boolean(startingKey)}
                    loading={startingKey === `${megaItem.blueprint.paperKey}:MINI_MOCK`}
                    onClick={() =>
                      handleStartPaper(megaItem.blueprint.paperKey, "MINI_MOCK")
                    }
                    leftIcon={<Zap className="h-4 w-4" />}
                  >
                    {t("त्वरित 45-मिनट महा-मॉक", "Express 45-Min Grand Mock")}
                  </Button>
                </div>
              </div>
            </Card>
          )}

          {/* Subject-Wise Official BSEB Class 10 Model Papers */}
          <div className="space-y-3">
            <div className="flex flex-wrap items-center justify-between gap-2">
              <h2 className="text-base sm:text-lg font-bold text-ink flex items-center gap-2">
                <Layers className="h-5 w-5 text-indigo-ink" />
                {t(
                  "विषय-वार बिहार बोर्ड कक्षा 10 मॉडल पेपर",
                  "Subject-Wise BSEB Class 10 Model Papers"
                )}
              </h2>
              <span className="text-xs text-ink-muted">
                {t(
                  "हर प्रयास में नए कैलिब्रेटेड प्रश्न चुने जाते हैं",
                  "Fresh calibrated paper assembled on every attempt"
                )}
              </span>
            </div>

            <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
              {subjectItems.map((item: ModelPaperCatalogItem) => {
                const bp = item.blueprint;
                const subjCount =
                  item.availableShort2mCount + item.availableLong5mCount;
                const fullKey = `${bp.paperKey}:FULL_BOARD`;
                const miniKey = `${bp.paperKey}:MINI_MOCK`;

                return (
                  <Card
                    key={bp.paperKey}
                    padding="lg"
                    className="flex flex-col justify-between gap-4 hover:shadow-paper-hover transition-shadow"
                  >
                    <div className="space-y-2.5">
                      <div className="flex flex-wrap items-center justify-between gap-2">
                        <div className="flex flex-wrap items-center gap-1.5">
                          <Badge variant={bp.accent}>
                            {t(`कोड ${bp.bsebCode}`, `Code ${bp.bsebCode}`)}
                          </Badge>
                          <Badge variant="neutral">
                            {bp.fullBoard.internalMarks > 0
                              ? t(
                                  `${bp.fullBoard.officialTotalMarks}M लिखित + ${bp.fullBoard.internalMarks}M आंतरिक`,
                                  `${bp.fullBoard.officialTotalMarks}M Written + ${bp.fullBoard.internalMarks}M Int.`
                                )
                              : t(
                                  `${bp.fullBoard.officialTotalMarks} अंक`,
                                  `${bp.fullBoard.officialTotalMarks} Marks`
                                )}
                          </Badge>
                        </div>
                        {item.enrolled && (
                          <span className="inline-flex items-center gap-1 text-[11px] font-bold text-emerald-ink">
                            <CheckCircle2 className="h-3.5 w-3.5" />
                            {t("चयनित विषय", "Enrolled")}
                          </span>
                        )}
                      </div>

                      <div>
                        <h3 className="text-base sm:text-lg font-bold text-ink leading-snug">
                          <BiText hi={bp.titleHi} en={bp.titleEn} inline />
                        </h3>
                        <p className="text-xs text-ink-secondary mt-1">
                          {t(bp.subtitleHi, bp.subtitleEn)}
                        </p>
                      </div>

                      {/* Live Question Bank Pool Strip */}
                      <div className="flex flex-wrap items-center gap-2 text-xs text-ink-secondary">
                        <span className="inline-flex items-center gap-1 rounded-md bg-indigo-soft border border-indigo-academic/20 px-2 py-0.5 font-semibold text-indigo-ink">
                          {t(
                            `OMR नियम: ${bp.fullBoard.omrOfferTarget}→${bp.fullBoard.omrMaxMarks}`,
                            `OMR Rule: ${bp.fullBoard.omrOfferTarget}→${bp.fullBoard.omrMaxMarks}`
                          )}
                        </span>
                        <span className="inline-flex items-center gap-1 rounded-md bg-surface-subtle border border-hairline px-2 py-0.5 font-semibold">
                          <ClipboardCheck className="h-3.5 w-3.5 text-indigo-ink" />
                          {item.availableMcqCount} OMR
                        </span>
                        <span className="inline-flex items-center gap-1 rounded-md bg-surface-subtle border border-hairline px-2 py-0.5 font-semibold">
                          <BookOpen className="h-3.5 w-3.5 text-amber-ink" />
                          {subjCount} {t("विषयनिष्ठ", "Subjective")}
                        </span>
                        {item.bestPercentage !== null && item.bestPredictedBand && (
                          <Badge variant={item.bestPredictedBand.variant}>
                            {t(
                              `सर्वश्रेष्ठ ${item.bestPercentage.toFixed(0)}% · ${item.bestPredictedBand.predictedRangeHi}`,
                              `Best ${item.bestPercentage.toFixed(0)}% · ${item.bestPredictedBand.predictedRangeEn}`
                            )}
                          </Badge>
                        )}
                      </div>
                    </div>

                    {item.availableTotalQuestions < 4 ? (
                      <div className="rounded-lg bg-surface-subtle border border-hairline px-3 py-2 text-xs text-ink-muted">
                        {t(
                          "इस विषय का मॉडल पेपर प्रश्न बैंक तैयार किया जा रहा है।",
                          "Model paper question bank for this subject is being prepared."
                        )}
                      </div>
                    ) : (
                      <div className="grid grid-cols-1 sm:grid-cols-2 gap-2 pt-1">
                        <Button
                          size="sm"
                          variant="primary"
                          disabled={!item.readyForFullBoard || Boolean(startingKey)}
                          loading={startingKey === fullKey}
                          onClick={() => handleStartPaper(bp.paperKey, "FULL_BOARD")}
                          leftIcon={<FileCheck2 className="h-4 w-4" />}
                        >
                          {t("पूर्ण बोर्ड पेपर", "Full Board")}
                        </Button>
                        <Button
                          size="sm"
                          variant="secondary"
                          disabled={!item.readyForMiniMock || Boolean(startingKey)}
                          loading={startingKey === miniKey}
                          onClick={() => handleStartPaper(bp.paperKey, "MINI_MOCK")}
                          leftIcon={<Zap className="h-4 w-4" />}
                        >
                          {t("45-मिनट मॉक", "45-Min Mock")}
                        </Button>
                      </div>
                    )}
                  </Card>
                );
              })}
            </div>
          </div>

          {/* Recent Saved Attempts (Real Students Only) */}
          {!isGuestPreview && catalog && catalog.recentAttempts.length > 0 && (
            <Card padding="lg" className="space-y-4">
              <div className="flex flex-wrap items-center justify-between gap-2">
                <h2 className="text-base sm:text-lg font-bold text-ink flex items-center gap-2">
                  <History className="h-5 w-5 text-indigo-ink" />
                  {t("आपके हालिया मॉडल पेपर प्रयास", "Your Recent Model Paper Attempts")}
                </h2>
                <Badge variant="neutral">
                  {catalog.recentAttempts.length} {t("प्रयास", "Attempts")}
                </Badge>
              </div>

              <div className="divide-y divide-hairline">
                {catalog.recentAttempts.map((att) => {
                  const bp = getModelPaperBlueprint(att.paper_key);
                  const pct = Number(att.percentage) || 0;
                  const bandVariant =
                    pct >= 80
                      ? "emerald"
                      : pct >= 65
                      ? "indigo"
                      : pct >= 33
                      ? "amber"
                      : "crimson";

                  return (
                    <div
                      key={att.id}
                      className="py-3 flex flex-col sm:flex-row sm:items-center justify-between gap-2.5"
                    >
                      <div className="space-y-1 min-w-0">
                        <div className="flex flex-wrap items-center gap-2">
                          <span className="text-sm font-bold text-ink">
                            {bp
                              ? t(bp.shortTitleHi, bp.shortTitleEn)
                              : att.paper_key}
                          </span>
                          <Badge variant="neutral">
                            {att.mode === "FULL_BOARD"
                              ? t("पूर्ण बोर्ड", "Full Board")
                              : t("45-मिनट मॉक", "Express Mock")}
                          </Badge>
                          <span className="text-xs text-ink-muted inline-flex items-center gap-1">
                            <Calendar className="h-3 w-3" />
                            {formatAttemptDate(att.completed_at, lang)}
                          </span>
                        </div>
                        <div className="text-xs text-ink-secondary flex flex-wrap gap-x-3 gap-y-0.5">
                          <span>
                            OMR: <strong>{att.omr_score}/{att.omr_max}</strong>
                          </span>
                          <span>
                            {t("विषयनिष्ठ:", "Subjective:")}{" "}
                            <strong>
                              {att.subjective_score}/{att.subjective_max}
                            </strong>
                          </span>
                          {att.weak_chapters_json.length > 0 && (
                            <span className="text-amber-ink inline-flex items-center gap-1">
                              <Target className="h-3 w-3" />
                              {t(
                                `${att.weak_chapters_json.length} कमज़ोर अध्याय`,
                                `${att.weak_chapters_json.length} weak chapters`
                              )}
                            </span>
                          )}
                        </div>
                      </div>

                      <div className="flex items-center gap-2.5 shrink-0">
                        <div className="text-right">
                          <div className="text-sm font-extrabold text-ink tabular-nums">
                            {att.total_score}/{att.total_marks} ({pct.toFixed(0)}%)
                          </div>
                          <div className="text-[11px] text-ink-muted truncate max-w-[200px]">
                            {att.predicted_bseb_band}
                          </div>
                        </div>
                        <Badge variant={bandVariant} className={cn("tabular-nums")}>
                          {pct.toFixed(0)}%
                        </Badge>
                      </div>
                    </div>
                  );
                })}
              </div>
            </Card>
          )}
        </>
      )}
    </div>
  );
}
