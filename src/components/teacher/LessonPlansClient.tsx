"use client";

import React, { useEffect, useMemo, useRef, useState } from "react";
import Link from "next/link";
import {
  AlertTriangle,
  ArrowRight,
  BookMarked,
  ChevronDown,
  ChevronsDownUp,
  ChevronsUpDown,
  Clock,
  FileCheck2,
  Loader2,
  RefreshCw,
  Search,
  Sparkles,
  X,
} from "lucide-react";
import { useLanguage } from "@/components/providers/LanguageProvider";
import { SubjectIcon } from "@/components/student/SubjectIcon";
import { Badge } from "@/components/ui/Badge";
import { Button } from "@/components/ui/Button";
import { Card } from "@/components/ui/Card";
import { Input } from "@/components/ui/Input";
import { Tabs } from "@/components/ui/Tabs";
import { cn } from "@/components/ui/cn";

interface LessonPlanChapterItem {
  id: string;
  chapter_no: number;
  title_hi: string;
  title_en: string;
  summary_hi: string | null;
  summary_en: string | null;
  bseb_weightage_marks: number;
  hasLessonPlan: boolean;
  lessonPlanSummary: {
    id: string;
    durationPeriods: number;
    objectivesHi: string;
    objectivesEn: string;
  } | null;
}

interface LessonPlanSubject {
  id: string;
  bseb_code: string;
  class_num: number;
  stream: string;
  name_hi: string;
  name_en: string;
  icon_name?: string;
  accent_color?: string;
  isAssigned: boolean;
  isUniversal?: boolean;
  lessonPlansCount: number;
  chapters: LessonPlanChapterItem[];
}

const CLASS_ORDER = [0, 9, 10, 11, 12] as const;

export function LessonPlansClient() {
  const { t } = useLanguage();

  const [scope, setScope] = useState<"my" | "all">("my");
  const [classNum, setClassNum] = useState<string>("");
  const [search, setSearch] = useState("");
  const [onlyReady, setOnlyReady] = useState(false);
  const [subjects, setSubjects] = useState<LessonPlanSubject[]>([]);
  const [totalPlansAvailable, setTotalPlansAvailable] = useState<number>(0);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState<string | null>(null);
  const [reloadTick, setReloadTick] = useState(0);
  const [expandedIds, setExpandedIds] = useState<Set<string>>(new Set());
  const scopeCacheRef = useRef<
    Partial<Record<"my" | "all", { subjects: LessonPlanSubject[]; totalPlansAvailable: number }>>
  >({});
  const lastReloadTickRef = useRef(0);

  useEffect(() => {
    let active = true;
    const isManualReload = reloadTick !== lastReloadTickRef.current;
    lastReloadTickRef.current = reloadTick;

    const applyLoaded = (loaded: LessonPlanSubject[], totalPlans: number) => {
      setSubjects(loaded);
      setTotalPlansAvailable(totalPlans);

      // Smart default collapse:
      // - In "All BSEB Subjects", collapse every subject so teachers never scroll past walls of chapters.
      // - In "My Subjects", expand only the primary ready subject (or single subject) cleanly.
      if (scope === "all") {
        setExpandedIds(new Set());
      } else {
        const withChapters = loaded.filter((s) => Array.isArray(s.chapters) && s.chapters.length > 0);
        const firstReady = withChapters.find((s) => s.lessonPlansCount > 0);
        const defaultOpen = firstReady?.id ?? (withChapters.length === 1 ? withChapters[0].id : null);
        setExpandedIds(defaultOpen ? new Set([defaultOpen]) : new Set());
      }
    };

    // 0ms instant switch when switching back to a scope already fetched in this session
    const cached = !isManualReload ? scopeCacheRef.current[scope] : undefined;
    if (cached) {
      setError(null);
      setLoading(false);
      applyLoaded(cached.subjects, cached.totalPlansAvailable);
      return;
    }

    setLoading(true);
    setError(null);
    const params = new URLSearchParams({ scope });

    (async () => {
      try {
        const res = await fetch(`/api/teacher/lesson-plans?${params.toString()}`, {
          cache: "no-store",
        });
        const json = (await res.json().catch(() => ({}))) as {
          ok?: boolean;
          subjects?: LessonPlanSubject[];
          totalPlansAvailable?: number;
          error?: string;
        };
        if (!res.ok || !json.ok) {
          throw new Error(
            json.error || `Unable to load lesson plans (HTTP ${res.status}).`
          );
        }
        if (active) {
          const loaded = Array.isArray(json.subjects) ? json.subjects : [];
          const totalPlans =
            typeof json.totalPlansAvailable === "number" ? json.totalPlansAvailable : 0;
          scopeCacheRef.current[scope] = { subjects: loaded, totalPlansAvailable: totalPlans };
          applyLoaded(loaded, totalPlans);
        }
      } catch (err) {
        if (active) {
          setSubjects([]);
          setTotalPlansAvailable(0);
          setExpandedIds(new Set());
          setError(
            err instanceof Error
              ? err.message
              : "Unable to load lesson plans right now."
          );
        }
      } finally {
        if (active) setLoading(false);
      }
    })();

    return () => {
      active = false;
    };
  }, [scope, reloadTick]);

  const q = search.trim().toLowerCase();
  const isSearching = q.length > 0;

  // Step 1: Apply search & ready filter before class filtering so class pill counts stay live
  const searchAndReadySubjects = useMemo(() => {
    return subjects
      .map((subj) => {
        const chapters = (Array.isArray(subj.chapters) ? subj.chapters : []).filter((ch) => {
          if (onlyReady && !ch.hasLessonPlan) return false;
          if (!q) return true;
          return (
            ch.title_hi.toLowerCase().includes(q) ||
            ch.title_en.toLowerCase().includes(q) ||
            subj.name_hi.toLowerCase().includes(q) ||
            subj.name_en.toLowerCase().includes(q) ||
            subj.bseb_code.toLowerCase().includes(q)
          );
        });
        return { ...subj, chapters };
      })
      .filter((subj) => subj.chapters.length > 0)
      .sort((a, b) => {
        if (a.class_num !== b.class_num) return a.class_num - b.class_num;
        // Surface subjects with ready lesson plans first inside every class
        if (b.lessonPlansCount !== a.lessonPlansCount) {
          return b.lessonPlansCount - a.lessonPlansCount;
        }
        return a.name_en.localeCompare(b.name_en);
      });
  }, [subjects, onlyReady, q]);

  const classStats = useMemo(() => {
    const map = new Map<number, { subjectsCount: number; readyCount: number }>();
    for (const c of CLASS_ORDER) {
      map.set(c, { subjectsCount: 0, readyCount: 0 });
    }
    for (const s of searchAndReadySubjects) {
      const current = map.get(s.class_num) ?? { subjectsCount: 0, readyCount: 0 };
      current.subjectsCount += 1;
      current.readyCount += s.chapters.filter((ch) => ch.hasLessonPlan).length;
      map.set(s.class_num, current);
    }
    return map;
  }, [searchAndReadySubjects]);

  // Step 2: Apply active class filter pill
  const filteredSubjects = useMemo(() => {
    if (!classNum) return searchAndReadySubjects;
    const targetClass = Number(classNum);
    return searchAndReadySubjects.filter((s) => s.class_num === targetClass);
  }, [searchAndReadySubjects, classNum]);

  // Step 3: Group by class when showing "All Classes" so teachers scan by class cleanly
  const groupedSections = useMemo(() => {
    const groups: Array<{
      classNum: number;
      labelHi: string;
      labelEn: string;
      readyTotal: number;
      subjects: LessonPlanSubject[];
    }> = [];

    const byClass = new Map<number, LessonPlanSubject[]>();
    for (const s of filteredSubjects) {
      const arr = byClass.get(s.class_num) ?? [];
      arr.push(s);
      byClass.set(s.class_num, arr);
    }

    for (const c of CLASS_ORDER) {
      const list = byClass.get(c);
      if (!list || list.length === 0) continue;
      const readyTotal = list.reduce(
        (acc, s) => acc + s.chapters.filter((ch) => ch.hasLessonPlan).length,
        0
      );
      groups.push({
        classNum: c,
        labelHi: c === 0 ? "कौशल एवं नींव लैब (कक्षा 9–12)" : `कक्षा ${c}`,
        labelEn: c === 0 ? "Skill & Foundation Labs (Classes 9–12)" : `Class ${c}`,
        readyTotal,
        subjects: list,
      });
    }
    return groups;
  }, [filteredSubjects]);

  const nonUniversalSubjects = subjects.filter((s) => !s.isUniversal && s.class_num !== 0);
  const nonUniversalReadyCount = nonUniversalSubjects.reduce(
    (sum, s) => sum + s.lessonPlansCount,
    0
  );
  const universalReadyCount = subjects
    .filter((s) => s.isUniversal || s.class_num === 0)
    .reduce((sum, s) => sum + s.lessonPlansCount, 0);
  const showNarrowMySubjectHint =
    !loading &&
    !error &&
    scope === "my" &&
    !classNum &&
    !q &&
    nonUniversalReadyCount === 0 &&
    universalReadyCount > 0;

  const hasActiveFilters = Boolean(q || classNum || onlyReady);

  const visibleReadyTotal = filteredSubjects.reduce(
    (acc, s) => acc + s.chapters.filter((ch) => ch.hasLessonPlan).length,
    0
  );

  const toggleSubject = (subjectId: string) => {
    setExpandedIds((prev) => {
      const next = new Set(prev);
      if (next.has(subjectId)) {
        next.delete(subjectId);
      } else {
        next.add(subjectId);
      }
      return next;
    });
  };

  const expandAllVisible = () => {
    setExpandedIds(new Set(filteredSubjects.map((s) => s.id)));
  };

  const collapseAllVisible = () => {
    setExpandedIds(new Set());
  };

  const allVisibleExpanded =
    filteredSubjects.length > 0 &&
    filteredSubjects.every((s) => isSearching || expandedIds.has(s.id));

  return (
    <div className="space-y-5">
      {/* Header */}
      <div className="flex flex-col sm:flex-row sm:items-end justify-between gap-4 border-b border-hairline pb-5">
        <div className="space-y-1.5">
          <div className="flex flex-wrap items-center gap-2">
            <Badge variant="indigo" icon={<BookMarked className="h-3.5 w-3.5" />}>
              {t("केवल शिक्षकों के लिए · आधिकारिक BSEB", "Educator Exclusive · Official BSEB")}
            </Badge>
            {!loading && !error && (
              <Badge variant="emerald" icon={<FileCheck2 className="h-3.5 w-3.5" />}>
                {totalPlansAvailable}{" "}
                {t("तैयार पाठ योजनाएँ", "Ready Lesson Plans")}
              </Badge>
            )}
          </div>
          <h1 className="text-2xl sm:text-3xl font-bold text-ink tracking-tight">
            {t("विषय एवं अध्याय पाठ योजनाएँ", "BSEB Subject & Chapter Lesson Plans")}
          </h1>
          <p className="text-sm text-ink-secondary max-w-2xl">
            {t(
              "पीरियड-वार शिक्षण प्रवाह, ब्लैकबोर्ड मुख्य बिंदु, विद्यार्थियों की सामान्य भ्रांतियाँ, कक्षा गतिविधियाँ और प्रिंट-रेडी गृहकार्य।",
              "Period-by-period teaching flow, blackboard summaries, common student misconceptions, classroom activities, and printable homework."
            )}
          </p>
        </div>
      </div>

      {/* Scope, Search & Ready Filter Row */}
      <div className="flex flex-col lg:flex-row lg:items-center justify-between gap-3">
        <Tabs
          variant="pills"
          value={scope}
          onChange={(nextScope) => {
            setScope(nextScope);
            setClassNum("");
          }}
          items={[
            { id: "my", label: t("मेरे विषय", "My Subjects") },
            { id: "all", label: t("सभी BSEB विषय", "All BSEB Subjects") },
          ]}
        />

        <div className="flex flex-col sm:flex-row items-stretch sm:items-center gap-2.5 w-full lg:w-auto">
          <Input
            placeholder={t("अध्याय, विषय या कोड खोजें...", "Search chapter, subject or code...")}
            value={search}
            onChange={(e) => setSearch(e.target.value)}
            leftIcon={<Search className="h-4 w-4" />}
            containerClassName="sm:w-72"
            rightElement={
              search ? (
                <button
                  type="button"
                  onClick={() => setSearch("")}
                  aria-label={t("खोज साफ़ करें", "Clear search")}
                  className="inline-flex h-6 w-6 items-center justify-center rounded-md text-ink-muted hover:text-ink hover:bg-surface-subtle transition-colors"
                >
                  <X className="h-3.5 w-3.5" />
                </button>
              ) : undefined
            }
          />
          <button
            type="button"
            onClick={() => setOnlyReady((v) => !v)}
            className={cn(
              "min-h-[44px] rounded-lg border px-3.5 text-sm font-semibold whitespace-nowrap transition-all duration-150 active:scale-[0.98]",
              onlyReady
                ? "border-emerald-mastery bg-emerald-soft text-emerald-ink"
                : "border-hairline-strong bg-surface text-ink-secondary hover:text-ink"
            )}
          >
            {onlyReady
              ? t("तैयार योजनाएँ: चालू", "Ready Plans Only: On")
              : t("केवल तैयार योजनाएँ", "Ready Plans Only")}
          </button>
        </div>
      </div>

      {/* Instant Class Filter Pills */}
      {!loading && !error && searchAndReadySubjects.length > 0 && (
        <div
          className="flex flex-wrap items-center gap-2"
          role="group"
          aria-label={t("कक्षा चुनें", "Filter by class")}
        >
          <button
            type="button"
            onClick={() => setClassNum("")}
            className={cn(
              "inline-flex items-center gap-1.5 rounded-full border px-3.5 py-1.5 text-xs font-semibold transition-all duration-150 active:scale-[0.98]",
              classNum === ""
                ? "border-indigo-academic bg-indigo-academic text-white shadow-paper"
                : "border-hairline-strong bg-surface text-ink-secondary hover:text-ink hover:bg-surface-subtle"
            )}
          >
            <span>{t("सभी कक्षाएँ", "All Classes")}</span>
            <span
              className={cn(
                "rounded-full px-1.5 py-0.5 text-[11px] font-bold",
                classNum === ""
                  ? "bg-white/20 text-white"
                  : "bg-surface-subtle text-ink-muted"
              )}
            >
              {searchAndReadySubjects.length}
            </span>
          </button>

          {CLASS_ORDER.map((c) => {
            const stat = classStats.get(c);
            if (!stat || stat.subjectsCount === 0) return null;
            const active = classNum === String(c);
            const label =
              c === 0
                ? t("कौशल लैब (9–12)", "Skill Labs (9–12)")
                : t(`कक्षा ${c}`, `Class ${c}`);

            return (
              <button
                key={c}
                type="button"
                onClick={() => setClassNum(active ? "" : String(c))}
                className={cn(
                  "inline-flex items-center gap-1.5 rounded-full border px-3.5 py-1.5 text-xs font-semibold transition-all duration-150 active:scale-[0.98]",
                  active
                    ? "border-indigo-academic bg-indigo-academic text-white shadow-paper"
                    : "border-hairline-strong bg-surface text-ink-secondary hover:text-ink hover:bg-surface-subtle"
                )}
              >
                <span>{label}</span>
                <span
                  className={cn(
                    "rounded-full px-1.5 py-0.5 text-[11px] font-bold",
                    active
                      ? "bg-white/20 text-white"
                      : stat.readyCount > 0
                      ? "bg-emerald-soft text-emerald-ink"
                      : "bg-surface-subtle text-ink-muted"
                  )}
                >
                  {stat.subjectsCount}
                </span>
              </button>
            );
          })}
        </div>
      )}

      {showNarrowMySubjectHint && (
        <Card variant="subtle" padding="sm">
          <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-3">
            <div className="flex items-start gap-2.5">
              <Sparkles className="h-4 w-4 text-indigo-ink shrink-0 mt-0.5" />
              <p className="text-xs sm:text-sm text-ink-secondary leading-relaxed">
                {t(
                  `सभी शिक्षकों के लिए ${universalReadyCount} ICT और English Foundation पाठ योजनाएँ नीचे तैयार हैं। अन्य BSEB विषयों की सभी पाठ योजनाएँ देखने के लिए 'सभी BSEB विषय' खोलें।`,
                  `${universalReadyCount} universal ICT & English Foundation lesson plans are ready below for all teachers. Switch to All BSEB Subjects to browse every subject's ready plans.`
                )}
              </p>
            </div>
            <Button
              size="sm"
              variant="secondary"
              onClick={() => setScope("all")}
              className="shrink-0"
            >
              {t("सभी BSEB विषय देखें", "Browse All BSEB Subjects")}
            </Button>
          </div>
        </Card>
      )}

      {loading ? (
        <div className="flex min-h-[35vh] items-center justify-center">
          <div className="flex items-center gap-2 text-sm text-ink-secondary">
            <Loader2 className="h-5 w-5 animate-spin text-indigo-ink" />
            <span>{t("पाठ योजनाएँ लोड हो रही हैं...", "Loading lesson plans...")}</span>
          </div>
        </div>
      ) : error ? (
        <Card variant="warm" className="py-8 px-6 text-center space-y-3">
          <AlertTriangle className="mx-auto h-8 w-8 text-amber-ink" />
          <p className="text-base font-bold text-ink">
            {t("पाठ योजनाएँ लोड नहीं हो सकीं", "Could not load lesson plans")}
          </p>
          <p className="text-sm text-amber-ink max-w-md mx-auto">
            {t(
              "सर्वर से पाठ योजनाएँ प्राप्त करते समय अस्थायी समस्या आई। कृपया पुनः प्रयास करें।",
              error
            )}
          </p>
          <div className="pt-1 flex justify-center">
            <Button
              variant="primary"
              size="sm"
              leftIcon={<RefreshCw className="h-4 w-4" />}
              onClick={() => {
                delete scopeCacheRef.current[scope];
                setReloadTick((n) => n + 1);
              }}
            >
              {t("पुनः प्रयास करें", "Retry")}
            </Button>
          </div>
        </Card>
      ) : filteredSubjects.length === 0 ? (
        <Card variant="subtle" className="text-center py-10 px-6 space-y-3">
          <BookMarked className="mx-auto h-8 w-8 text-ink-muted" />
          <p className="text-base font-bold text-ink">
            {t("इस फ़िल्टर में कोई पाठ योजना नहीं मिली", "No matching chapters found")}
          </p>
          <p className="text-sm text-ink-secondary max-w-md mx-auto">
            {scope === "my"
              ? t(
                  "आपके चुने गए विषयों में अभी विस्तृत पाठ योजनाएँ जोड़ी जा रही हैं। सभी तैयार BSEB पाठ योजनाएँ तुरंत देखने के लिए नीचे बटन दबाएँ।",
                  "Detailed lesson plans for your assigned subject are being expanded. Switch to All BSEB Subjects to browse all ready lesson plans right away."
                )
              : t(
                  "कृपया खोज शब्द या कक्षा फ़िल्टर बदलकर पुनः देखें।",
                  "Try clearing your search or adjusting the class filter."
                )}
          </p>
          <div className="flex flex-wrap items-center justify-center gap-2.5 pt-1">
            {scope === "my" && (
              <Button
                size="sm"
                variant="primary"
                onClick={() => {
                  setScope("all");
                  setClassNum("");
                  setSearch("");
                  setOnlyReady(false);
                }}
              >
                {t("सभी BSEB विषय देखें", "View All BSEB Subjects")}
              </Button>
            )}
            {hasActiveFilters && (
              <Button
                size="sm"
                variant="secondary"
                onClick={() => {
                  setClassNum("");
                  setSearch("");
                  setOnlyReady(false);
                }}
              >
                {t("फ़िल्टर साफ़ करें", "Clear Filters")}
              </Button>
            )}
          </div>
        </Card>
      ) : (
        <div className="space-y-6">
          {/* Compact Summary & Bulk Expand/Collapse Bar */}
          <div className="flex flex-wrap items-center justify-between gap-2 rounded-lg border border-hairline bg-surface-subtle/60 px-3.5 py-2.5">
            <p className="text-xs sm:text-sm text-ink-secondary font-medium">
              <span className="font-bold text-ink">{filteredSubjects.length}</span>{" "}
              {t("विषय", filteredSubjects.length === 1 ? "subject" : "subjects")} ·{" "}
              <span className="font-bold text-emerald-ink">{visibleReadyTotal}</span>{" "}
              {t("तैयार पाठ योजनाएँ", "ready lesson plans")}
              {scope === "all" && !isSearching && expandedIds.size === 0 && (
                <span className="hidden sm:inline text-ink-muted">
                  {" "}
                  — {t("अध्याय देखने के लिए किसी भी विषय पर क्लिक करें", "Click any subject to view its chapters")}
                </span>
              )}
            </p>

            {!isSearching && filteredSubjects.length > 1 && (
              <div className="flex items-center gap-1.5">
                {!allVisibleExpanded ? (
                  <Button
                    size="sm"
                    variant="ghost"
                    onClick={expandAllVisible}
                    leftIcon={<ChevronsUpDown className="h-3.5 w-3.5" />}
                  >
                    {t("सभी खोलें", "Expand All")}
                  </Button>
                ) : (
                  <Button
                    size="sm"
                    variant="ghost"
                    onClick={collapseAllVisible}
                    leftIcon={<ChevronsDownUp className="h-3.5 w-3.5" />}
                  >
                    {t("सभी समेटें", "Collapse All")}
                  </Button>
                )}
              </div>
            )}
          </div>

          {/* Class Sections with Accordion Subject Cards */}
          {groupedSections.map((group) => (
            <section key={group.classNum} className="space-y-3">
              {groupedSections.length > 1 && (
                <div className="flex items-center justify-between gap-2 pt-1">
                  <div className="flex items-center gap-2">
                    <h2 className="text-sm font-bold uppercase tracking-wider text-ink-secondary">
                      {t(group.labelHi, group.labelEn)}
                    </h2>
                    <span className="rounded-full bg-surface-subtle border border-hairline px-2 py-0.5 text-[11px] font-semibold text-ink-muted">
                      {group.subjects.length} {t("विषय", "subjects")}
                    </span>
                  </div>
                  {group.readyTotal > 0 && (
                    <span className="text-xs font-semibold text-emerald-ink">
                      {group.readyTotal} {t("तैयार", "ready")}
                    </span>
                  )}
                </div>
              )}

              <div className="space-y-3">
                {group.subjects.map((subj) => {
                  const isOpen = isSearching || expandedIds.has(subj.id);
                  const totalCh = subj.chapters.length;
                  const readyCh = subj.chapters.filter((c) => c.hasLessonPlan).length;
                  const readyPct = totalCh > 0 ? Math.round((readyCh / totalCh) * 100) : 0;
                  const panelId = `lesson-subject-panel-${subj.id}`;

                  return (
                    <Card
                      key={subj.id}
                      padding="none"
                      className={cn(
                        "overflow-hidden transition-colors",
                        isOpen && "border-indigo-academic/40"
                      )}
                    >
                      <button
                        type="button"
                        aria-expanded={isOpen}
                        aria-controls={panelId}
                        onClick={() => {
                          if (!isSearching) toggleSubject(subj.id);
                        }}
                        className="w-full text-left px-4 py-3.5 sm:px-5 sm:py-4 flex items-center justify-between gap-3 hover:bg-surface-subtle/60 focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-indigo-academic focus-visible:ring-inset transition-colors"
                      >
                        <div className="flex items-center gap-3.5 min-w-0 flex-1">
                          <span
                            className="inline-flex h-10 w-10 items-center justify-center rounded-paper text-white shrink-0 shadow-paper"
                            style={{ backgroundColor: subj.accent_color || "#1E3A8A" }}
                          >
                            <SubjectIcon
                              name={subj.icon_name || "BookOpen"}
                              className="h-5 w-5"
                            />
                          </span>

                          <div className="min-w-0 flex-1 space-y-1">
                            <div className="flex flex-wrap items-center gap-1.5">
                              <Badge variant={subj.class_num === 0 ? "emerald" : "indigo"}>
                                {subj.class_num === 0
                                  ? t("कक्षा 9–12 · कौशल लैब", "Classes 9–12 · Skill Lab")
                                  : t(`कक्षा ${subj.class_num}`, `Class ${subj.class_num}`)}
                              </Badge>
                              {subj.stream !== "NA" && subj.stream !== "ALL" && (
                                <Badge variant="neutral">{subj.stream}</Badge>
                              )}
                              <span className="text-[11px] font-medium text-ink-muted">
                                {t("कोड", "Code")} {subj.bseb_code} · {totalCh}{" "}
                                {t("अध्याय", totalCh === 1 ? "chapter" : "chapters")}
                              </span>
                            </div>

                            <h3 className="text-sm sm:text-base font-bold text-ink leading-snug line-clamp-2">
                              {t(subj.name_hi, subj.name_en)}
                            </h3>

                            <div className="flex items-center gap-2 max-w-xs">
                              <div className="h-1.5 flex-1 overflow-hidden rounded-full bg-surface-subtle">
                                <div
                                  className="h-full rounded-full bg-emerald-mastery transition-all"
                                  style={{ width: `${readyPct}%` }}
                                />
                              </div>
                              <span className="text-[11px] font-semibold text-ink-muted tabular-nums">
                                {readyPct}%
                              </span>
                            </div>
                          </div>
                        </div>

                        <div className="flex items-center gap-2.5 shrink-0">
                          <Badge variant={readyCh > 0 ? "emerald" : "neutral"}>
                            {readyCh}/{totalCh} {t("तैयार", "ready")}
                          </Badge>
                          <span
                            className={cn(
                              "inline-flex h-8 w-8 items-center justify-center rounded-lg border border-hairline bg-surface text-ink-secondary transition-transform duration-200",
                              isOpen && "rotate-180 bg-indigo-soft text-indigo-ink border-indigo-academic/30"
                            )}
                            aria-hidden="true"
                          >
                            <ChevronDown className="h-4 w-4" />
                          </span>
                        </div>
                      </button>

                      {isOpen && (
                        <div
                          id={panelId}
                          className="border-t border-hairline bg-surface-subtle/30 p-4 sm:p-5 space-y-3"
                        >
                          <div className="grid grid-cols-1 md:grid-cols-2 gap-3">
                            {subj.chapters.map((ch) => (
                              <Link
                                key={ch.id}
                                href={`/teacher/lesson-plans/${ch.id}`}
                                className="group flex flex-col justify-between rounded-lg border border-hairline bg-surface p-4 hover:border-indigo-academic/45 hover:bg-indigo-soft transition-all duration-150 shadow-paper active:scale-[0.98]"
                              >
                                <div className="space-y-2">
                                  <div className="flex items-center justify-between gap-2">
                                    <span className="text-xs font-bold text-indigo-ink">
                                      {t(`अध्याय ${ch.chapter_no}`, `Chapter ${ch.chapter_no}`)}
                                    </span>
                                    {ch.hasLessonPlan ? (
                                      <Badge
                                        variant="emerald"
                                        icon={<FileCheck2 className="h-3 w-3" />}
                                      >
                                        {ch.lessonPlanSummary?.durationPeriods}{" "}
                                        {t("पीरियड", "Periods")}
                                      </Badge>
                                    ) : (
                                      <Badge variant="outline">
                                        {t("शीघ्र उपलब्ध", "Coming Soon")}
                                      </Badge>
                                    )}
                                  </div>
                                  <h4 className="text-sm font-bold text-ink group-hover:text-indigo-ink transition-colors">
                                    {t(ch.title_hi, ch.title_en)}
                                  </h4>
                                  {ch.lessonPlanSummary && (
                                    <p className="text-xs text-ink-secondary line-clamp-2 leading-relaxed">
                                      {t(
                                        ch.lessonPlanSummary.objectivesHi,
                                        ch.lessonPlanSummary.objectivesEn
                                      )}
                                    </p>
                                  )}
                                </div>

                                <div className="mt-3 pt-2.5 border-t border-hairline flex items-center justify-between text-xs text-ink-muted">
                                  <span className="inline-flex items-center gap-1">
                                    <Clock className="h-3.5 w-3.5" />
                                    {t(
                                      `बोर्ड भारांक: ${ch.bseb_weightage_marks} अंक`,
                                      `BSEB Weightage: ${ch.bseb_weightage_marks} marks`
                                    )}
                                  </span>
                                  <span className="inline-flex items-center gap-1 font-semibold text-indigo-ink">
                                    {t("खोलें", "Open")}
                                    <ArrowRight className="h-3.5 w-3.5" />
                                  </span>
                                </div>
                              </Link>
                            ))}
                          </div>

                          {!isSearching && totalCh >= 8 && (
                            <div className="flex justify-end pt-1">
                              <Button
                                size="sm"
                                variant="ghost"
                                onClick={() => toggleSubject(subj.id)}
                                leftIcon={<ChevronsDownUp className="h-3.5 w-3.5" />}
                              >
                                {t("विषय समेटें", "Collapse Subject")}
                              </Button>
                            </div>
                          )}
                        </div>
                      )}
                    </Card>
                  );
                })}
              </div>
            </section>
          ))}
        </div>
      )}
    </div>
  );
}
