"use client";

import React, { useEffect, useMemo, useState } from "react";
import Link from "next/link";
import {
  AlertTriangle,
  ArrowDown,
  ArrowUp,
  ArrowUpDown,
  Award,
  BookMarked,
  BookOpenCheck,
  CheckCircle2,
  ClipboardCheck,
  FileCheck2,
  Flame,
  Loader2,
  Printer,
  Search,
  ShieldCheck,
  Target,
  TrendingUp,
  UserMinus,
  Users,
} from "lucide-react";
import { useLanguage } from "@/components/providers/LanguageProvider";
import { Badge } from "@/components/ui/Badge";
import { Button } from "@/components/ui/Button";
import { Card } from "@/components/ui/Card";
import { Input } from "@/components/ui/Input";
import { Modal } from "@/components/ui/Modal";
import { cn } from "@/components/ui/cn";
import {
  buildSafePdfTitle,
  formatClassLabel,
  printWithDynamicTitle,
} from "@/lib/print/pdf-filename";
import type { StudentGuidanceStatus } from "@/app/api/teacher/students-progress/route";

interface SubjectBreakdownItem {
  subjectId: string;
  nameHi: string;
  nameEn: string;
  accentColor: string;
  chaptersStarted: number;
  chaptersMastered: number;
  totalChapters: number;
  avgMasteryPct: number;
  practiceAttempted: number;
  practiceCorrect: number;
  accuracyPct: number;
}

interface WeakChapterItem {
  chapterId: string;
  chapterNo: number;
  titleHi: string;
  titleEn: string;
  subjectNameHi: string;
  subjectNameEn: string;
  masteryPct: number;
  accuracyPct: number;
  coachingHintHi: string;
  coachingHintEn: string;
}

interface RecentExamItem {
  examId: string;
  title: string;
  subjectNameHi: string;
  subjectNameEn: string;
  score: number;
  totalQuestions: number;
  accuracy: number;
  submittedAt: string | null;
}

interface RecentModelPaperItem {
  id: string;
  paperKey: string;
  subjectNameHi: string;
  subjectNameEn: string;
  mode: "FULL_BOARD" | "MINI_MOCK";
  totalScore: number;
  totalMarks: number;
  percentage: number;
  predictedBand: string;
  completedAt: string;
}

interface StudentProgressItem {
  id: string;
  studentCode: string | null;
  studentName: string;
  classNum: 9 | 10 | 11 | 12;
  stream: string;
  section: string;
  rollNo: number;
  masteryPoints: number;
  notesCompletedCount: number;
  chaptersMasteredCount: number;
  avgMasteryPct: number;
  totalPracticed: number;
  practiceAccuracyPct: number;
  examsTaken: number;
  avgExamPct: number;
  modelPapersTaken: number;
  avgModelPaperPct: number;
  streakDays: number;
  lastActiveIst: string | null;
  status: StudentGuidanceStatus;
  subjectBreakdown: SubjectBreakdownItem[];
  weakChapters: WeakChapterItem[];
  recentExams: RecentExamItem[];
  recentModelPapers: RecentModelPaperItem[];
}

interface StudentsProgressResponse {
  ok: boolean;
  isGuestPreview?: boolean;
  schoolName?: string | null;
  students: StudentProgressItem[];
  summary: {
    totalStudents: number;
    excellingCount: number;
    onTrackCount: number;
    needsGuidanceCount: number;
    inactiveCount: number;
    avgMasteryPct: number;
    avgAccuracyPct: number;
  };
  classCounts: Record<number, number>;
  error?: string;
}

type ClassFilter = "ALL" | 9 | 10 | 11 | 12;
type StatusFilter = "ALL" | StudentGuidanceStatus;
type SortKey = "rollNo" | "studentName" | "avgMasteryPct" | "practiceAccuracyPct" | "lastActiveIst";

function formatShortDate(iso: string | null, lang: "HI" | "EN" | "BOTH"): string {
  if (!iso) return lang === "EN" ? "No activity yet" : "अभी गतिविधि नहीं";
  const d = new Date(iso.length === 10 ? `${iso}T00:00:00+05:30` : iso);
  if (Number.isNaN(d.getTime())) return iso;
  return new Intl.DateTimeFormat(lang === "EN" ? "en-IN" : "hi-IN", {
    timeZone: "Asia/Kolkata",
    day: "2-digit",
    month: "short",
    year: "numeric",
  }).format(d);
}

export interface TeacherStudentsDashboardClientProps {
  initialIsGuest?: boolean;
  schoolName?: string | null;
}

export function TeacherStudentsDashboardClient({
  initialIsGuest = false,
  schoolName,
}: TeacherStudentsDashboardClientProps) {
  const { t, lang } = useLanguage();

  const [data, setData] = useState<StudentsProgressResponse | null>(null);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState<string | null>(null);

  const [classFilter, setClassFilter] = useState<ClassFilter>("ALL");
  const [statusFilter, setStatusFilter] = useState<StatusFilter>("ALL");
  const [searchQuery, setSearchQuery] = useState("");
  const [sortKey, setSortKey] = useState<SortKey>("avgMasteryPct");
  const [sortDir, setSortDir] = useState<"asc" | "desc">("desc");
  const [selectedStudent, setSelectedStudent] = useState<StudentProgressItem | null>(null);

  useEffect(() => {
    let active = true;
    (async () => {
      try {
        const res = await fetch("/api/teacher/students-progress", { cache: "no-store" });
        const json = (await res.json()) as StudentsProgressResponse;
        if (!res.ok || !json.ok) {
          throw new Error(json.error || "Unable to load student progress data.");
        }
        if (active) setData(json);
      } catch (err) {
        if (active) {
          setError(
            err instanceof Error
              ? err.message
              : t("छात्र प्रगति डेटा लोड नहीं हो सका।", "Could not load student progress.")
          );
        }
      } finally {
        if (active) setLoading(false);
      }
    })();
    return () => {
      active = false;
    };
  }, [t]);

  const toggleSort = (key: SortKey) => {
    if (sortKey === key) {
      setSortDir((prev) => (prev === "asc" ? "desc" : "asc"));
    } else {
      setSortKey(key);
      setSortDir(key === "studentName" || key === "rollNo" ? "asc" : "desc");
    }
  };

  const filteredStudents = useMemo(() => {
    const list = data?.students ?? [];
    const q = searchQuery.trim().toLowerCase();

    return list
      .filter((s) => {
        if (classFilter !== "ALL" && s.classNum !== classFilter) return false;
        if (statusFilter !== "ALL" && s.status !== statusFilter) return false;
        if (q) {
          const matchesName = s.studentName.toLowerCase().includes(q);
          const matchesRoll = String(s.rollNo).includes(q);
          const matchesCode = (s.studentCode ?? "").toLowerCase().includes(q);
          if (!matchesName && !matchesRoll && !matchesCode) return false;
        }
        return true;
      })
      .sort((a, b) => {
        let cmp = 0;
        if (sortKey === "studentName") {
          cmp = a.studentName.localeCompare(b.studentName);
        } else if (sortKey === "rollNo") {
          cmp = a.classNum - b.classNum || a.rollNo - b.rollNo;
        } else if (sortKey === "avgMasteryPct") {
          cmp = a.avgMasteryPct - b.avgMasteryPct || a.practiceAccuracyPct - b.practiceAccuracyPct;
        } else if (sortKey === "practiceAccuracyPct") {
          cmp = a.practiceAccuracyPct - b.practiceAccuracyPct || a.totalPracticed - b.totalPracticed;
        } else if (sortKey === "lastActiveIst") {
          const da = a.lastActiveIst ?? "";
          const db = b.lastActiveIst ?? "";
          cmp = da.localeCompare(db);
        }
        return sortDir === "asc" ? cmp : -cmp;
      });
  }, [data?.students, classFilter, statusFilter, searchQuery, sortKey, sortDir]);

  const statusMeta = (status: StudentGuidanceStatus) => {
    switch (status) {
      case "EXCELLING":
        return {
          variant: "emerald" as const,
          label: t("उत्कृष्ट", "Excelling"),
        };
      case "ON_TRACK":
        return {
          variant: "indigo" as const,
          label: t("सही दिशा में", "On Track"),
        };
      case "NEEDS_GUIDANCE":
        return {
          variant: "amber" as const,
          label: t("मार्गदर्शन आवश्यक", "Needs Guidance"),
        };
      case "INACTIVE":
        return {
          variant: "neutral" as const,
          label: t("निष्क्रिय", "Inactive"),
        };
    }
  };

  const handlePrintStudentReport = (stu: StudentProgressItem) => {
    const clsLabel = formatClassLabel(stu.classNum, lang);
    const pdfTitle = buildSafePdfTitle([
      clsLabel,
      stu.studentName,
      lang === "EN" ? `Roll ${stu.rollNo} - Guidance Report` : `रोल ${stu.rollNo} - मार्गदर्शन रिपोर्ट`,
    ]);
    printWithDynamicTitle(pdfTitle);
  };

  const renderSortIcon = (key: SortKey) => {
    if (sortKey !== key) {
      return <ArrowUpDown className="h-3.5 w-3.5 text-ink-muted" aria-hidden="true" />;
    }
    return sortDir === "asc" ? (
      <ArrowUp className="h-3.5 w-3.5 text-indigo-ink" aria-hidden="true" />
    ) : (
      <ArrowDown className="h-3.5 w-3.5 text-indigo-ink" aria-hidden="true" />
    );
  };

  if (loading) {
    return (
      <div className="flex min-h-[45vh] items-center justify-center">
        <div className="flex items-center gap-2.5 text-sm font-medium text-ink-secondary">
          <Loader2 className="h-5 w-5 animate-spin text-indigo-ink" aria-hidden="true" />
          <span>{t("छात्र प्रगति विश्लेषण तैयार हो रहा है...", "Loading student performance analytics...")}</span>
        </div>
      </div>
    );
  }

  if (error || !data) {
    return (
      <Card variant="warm" padding="lg">
        <p className="text-sm font-semibold text-amber-ink">
          {error ?? t("डेटा लोड नहीं हो सका।", "Unable to load student progress data.")}
        </p>
      </Card>
    );
  }

  // Dignified Privacy Notice for Guest Teacher Preview
  if (initialIsGuest || data.isGuestPreview) {
    return (
      <div className="space-y-6">
        <div className="border-b border-hairline pb-5">
          <p className="text-xs font-semibold uppercase tracking-wider text-indigo-ink">
            {t("छात्र प्रगति एवं मार्गदर्शन केंद्र", "Student Performance & Guidance Hub")}
          </p>
          <h1 className="mt-1 text-2xl sm:text-3xl font-bold text-ink">
            {t("छात्र प्रगति डैशबोर्ड", "Student Progress Dashboard")}
          </h1>
        </div>

        <Card variant="warm" padding="lg" className="max-w-2xl space-y-4">
          <div className="flex items-start gap-3.5">
            <span className="inline-flex h-11 w-11 shrink-0 items-center justify-center rounded-paper bg-amber-soft text-amber-ink border border-amber-warm/30">
              <ShieldCheck className="h-6 w-6" aria-hidden="true" />
            </span>
            <div className="space-y-1.5">
              <h2 className="text-lg font-bold text-ink">
                {t(
                  "अतिथि समीक्षा मोड में वास्तविक छात्र विवरण सुरक्षित रखे गए हैं",
                  "Real Student Records Are Protected in Guest Preview Mode"
                )}
              </h2>
              <p className="text-sm text-ink-secondary leading-relaxed">
                {t(
                  "विद्यार्थियों की गोपनीयता की रक्षा हेतु अतिथि खाते से किसी भी विद्यालय के वास्तविक छात्र नाम, रोल नंबर या अंक प्रदर्शित नहीं किए जाते। वास्तविक शिक्षक लॉगिन पर यहाँ कक्षा-वार प्रदर्शन, कमज़ोर अध्याय, बोर्ड मॉडल पेपर विश्लेषण और प्रिंट करने योग्य मार्गदर्शन रिपोर्ट उपलब्ध रहती है।",
                  "To protect student privacy, real school student names, roll numbers, and assessment scores are hidden in Guest Preview mode. Authenticated school teachers see full class-wise mastery, weak chapters, exam & model paper analytics, and printable PDF guidance reports here."
                )}
              </p>
              <p className="text-xs font-medium text-amber-ink pt-1">
                {t(
                  "सभी BSEB पाठ योजनाएँ, पंक्ति-दर-पंक्ति अनुवाद और पाठ्यपुस्तक प्रश्नोत्तर समीक्षा के लिए पूरी तरह खुले हैं।",
                  "All BSEB Lesson Plans, Line-by-Line Translations, and Textbook Q&As remain completely open for your review."
                )}
              </p>
            </div>
          </div>

          <div className="flex flex-wrap items-center gap-2.5 pt-2">
            <Link href="/teacher/lesson-plans">
              <Button variant="primary" leftIcon={<BookMarked className="h-4 w-4" />}>
                {t("पाठ योजनाएँ देखें", "Explore Lesson Plans")}
              </Button>
            </Link>
            <Link href="/teacher">
              <Button variant="secondary">
                {t("शिक्षक डैशबोर्ड पर वापस जाएँ", "Back to Teacher Overview")}
              </Button>
            </Link>
          </div>
        </Card>
      </div>
    );
  }

  const { summary, classCounts } = data;
  const effectiveSchoolName = data.schoolName || schoolName;

  return (
    <>
      <div className={cn("space-y-6", selectedStudent ? "no-print" : "")}>
        {/* Editorial Header */}
        <div className="flex flex-col gap-3 sm:flex-row sm:items-end sm:justify-between border-b border-hairline pb-5">
          <div>
            <p className="text-xs font-semibold uppercase tracking-wider text-indigo-ink">
              {t("छात्र प्रदर्शन एवं व्यक्तिगत मार्गदर्शन", "Student Performance & Individual Guidance")}
              {effectiveSchoolName ? ` · ${effectiveSchoolName}` : ""}
            </p>
            <h1 className="mt-1 text-2xl sm:text-3xl font-bold tracking-tight text-ink">
              {t("छात्र प्रगति डैशबोर्ड", "Student Progress Dashboard")}
            </h1>
            <p className="mt-1 text-sm text-ink-secondary">
              {t(
                "प्रत्येक विद्यार्थी की अध्याय दक्षता, अभ्यास सटीकता, परीक्षा व मॉडल पेपर स्कोर और कमज़ोर अध्याय देखें।",
                "Inspect chapter mastery, practice accuracy, exam & model paper scores, and weak chapters needing coaching."
              )}
            </p>
          </div>
          <div className="flex items-center gap-2 text-xs font-semibold text-ink-secondary">
            <Badge variant="indigo">
              {t(`औसत दक्षता: ${summary.avgMasteryPct}%`, `Avg Mastery: ${summary.avgMasteryPct}%`)}
            </Badge>
            <Badge variant="emerald">
              {t(`औसत सटीकता: ${summary.avgAccuracyPct}%`, `Avg Accuracy: ${summary.avgAccuracyPct}%`)}
            </Badge>
          </div>
        </div>

        {/* Top 4 KPI Summary Cards */}
        <div className="grid grid-cols-2 lg:grid-cols-4 gap-4">
          <Card padding="sm">
            <div className="flex items-center justify-between gap-2">
              <span className="text-xs font-semibold text-ink-muted">
                {t("कुल सक्रिय छात्र", "Total Students")}
              </span>
              <span className="inline-flex h-8 w-8 items-center justify-center rounded-lg bg-indigo-soft text-indigo-ink">
                <Users className="h-4 w-4" aria-hidden="true" />
              </span>
            </div>
            <div className="mt-2 text-3xl font-extrabold text-ink">
              {summary.totalStudents}
            </div>
            <p className="mt-1 text-xs text-ink-secondary">
              {t(
                `सही दिशा में: ${summary.onTrackCount}`,
                `On Track: ${summary.onTrackCount}`
              )}
            </p>
          </Card>

          <Card padding="sm">
            <div className="flex items-center justify-between gap-2">
              <span className="text-xs font-semibold text-ink-muted">
                {t("उत्कृष्ट प्रदर्शन (75%+)", "Excelling (75%+)")}
              </span>
              <span className="inline-flex h-8 w-8 items-center justify-center rounded-lg bg-emerald-soft text-emerald-ink">
                <Award className="h-4 w-4" aria-hidden="true" />
              </span>
            </div>
            <div className="mt-2 text-3xl font-extrabold text-emerald-ink">
              {summary.excellingCount}
            </div>
            <p className="mt-1 text-xs text-ink-secondary">
              {t("बोर्ड परीक्षा हेतु मजबूत तैयारी", "Strong board readiness")}
            </p>
          </Card>

          <Card padding="sm">
            <div className="flex items-center justify-between gap-2">
              <span className="text-xs font-semibold text-ink-muted">
                {t("मार्गदर्शन आवश्यक (<45%)", "Needs Guidance (<45%)")}
              </span>
              <span className="inline-flex h-8 w-8 items-center justify-center rounded-lg bg-amber-soft text-amber-ink">
                <AlertTriangle className="h-4 w-4" aria-hidden="true" />
              </span>
            </div>
            <div className="mt-2 text-3xl font-extrabold text-amber-ink">
              {summary.needsGuidanceCount}
            </div>
            <p className="mt-1 text-xs text-ink-secondary">
              {t("कमज़ोर अध्यायों में विशेष सहायता", "Targeted chapter coaching needed")}
            </p>
          </Card>

          <Card padding="sm">
            <div className="flex items-center justify-between gap-2">
              <span className="text-xs font-semibold text-ink-muted">
                {t("निष्क्रिय छात्र", "Inactive")}
              </span>
              <span className="inline-flex h-8 w-8 items-center justify-center rounded-lg bg-surface-subtle text-ink-muted">
                <UserMinus className="h-4 w-4" aria-hidden="true" />
              </span>
            </div>
            <div className="mt-2 text-3xl font-extrabold text-ink-secondary">
              {summary.inactiveCount}
            </div>
            <p className="mt-1 text-xs text-ink-secondary">
              {t("अभी अध्ययन शुरू नहीं किया", "No recorded study activity yet")}
            </p>
          </Card>
        </div>

        {/* Filters & Search Toolbar */}
        <Card padding="sm" className="space-y-4">
          <div className="flex flex-col lg:flex-row lg:items-center justify-between gap-3">
            {/* Class Filter Pills */}
            <div className="flex flex-wrap items-center gap-1.5" role="group" aria-label={t("कक्षा फ़िल्टर", "Class filter")}>
              {(["ALL", 9, 10, 11, 12] as ClassFilter[]).map((cls) => {
                const active = classFilter === cls;
                const count = cls === "ALL" ? summary.totalStudents : classCounts[cls] ?? 0;
                return (
                  <button
                    key={String(cls)}
                    type="button"
                    onClick={() => setClassFilter(cls)}
                    className={cn(
                      "inline-flex items-center gap-1.5 rounded-full px-3.5 py-1.5 text-xs font-semibold transition-all active:scale-[0.98]",
                      active
                        ? "bg-indigo-academic text-white"
                        : "bg-surface-subtle text-ink-secondary hover:bg-indigo-soft hover:text-indigo-ink"
                    )}
                  >
                    <span>
                      {cls === "ALL"
                        ? t("सभी कक्षाएँ", "All Classes")
                        : t(`कक्षा ${cls}`, `Class ${cls}`)}
                    </span>
                    <span
                      className={cn(
                        "rounded-full px-1.5 py-0.5 text-[10px] font-bold",
                        active ? "bg-white/20 text-white" : "bg-surface text-ink-muted"
                      )}
                    >
                      {count}
                    </span>
                  </button>
                );
              })}
            </div>

            {/* Search Input */}
            <div className="w-full lg:w-72">
              <Input
                value={searchQuery}
                onChange={(e) => setSearchQuery(e.target.value)}
                placeholder={t("नाम, रोल नंबर या कोड खोजें...", "Search name, roll no, or code...")}
                leftIcon={<Search className="h-4 w-4" />}
                aria-label={t("छात्र खोजें", "Search students")}
              />
            </div>
          </div>

          {/* Status Filter Pills */}
          <div className="flex flex-wrap items-center gap-1.5 pt-2 border-t border-hairline" role="group" aria-label={t("स्थिति फ़िल्टर", "Status filter")}>
            {(
              [
                { id: "ALL", hi: "सभी स्थितियाँ", en: "All Statuses" },
                { id: "NEEDS_GUIDANCE", hi: "मार्गदर्शन आवश्यक", en: "Needs Guidance" },
                { id: "EXCELLING", hi: "उत्कृष्ट", en: "Excelling" },
                { id: "ON_TRACK", hi: "सही दिशा में", en: "On Track" },
                { id: "INACTIVE", hi: "निष्क्रिय", en: "Inactive" },
              ] as Array<{ id: StatusFilter; hi: string; en: string }>
            ).map((st) => {
              const active = statusFilter === st.id;
              return (
                <button
                  key={st.id}
                  type="button"
                  onClick={() => setStatusFilter(st.id)}
                  className={cn(
                    "rounded-full px-3 py-1 text-xs font-semibold border transition-all active:scale-[0.98]",
                    active
                      ? "bg-indigo-soft text-indigo-ink border-indigo-academic/30"
                      : "bg-surface text-ink-secondary border-hairline hover:bg-surface-subtle hover:text-ink"
                  )}
                >
                  {t(st.hi, st.en)}
                </button>
              );
            })}
            <span className="ml-auto text-xs text-ink-muted font-medium">
              {t(
                `${filteredStudents.length} विद्यार्थी दिख रहे हैं`,
                `Showing ${filteredStudents.length} student(s)`
              )}
            </span>
          </div>
        </Card>

        {/* Sortable Performance Table */}
        {filteredStudents.length === 0 ? (
          <Card padding="lg" className="text-center space-y-2">
            <Users className="mx-auto h-8 w-8 text-ink-muted" aria-hidden="true" />
            <p className="text-sm font-bold text-ink">
              {t("चयनित फ़िल्टर के लिए कोई विद्यार्थी नहीं मिला", "No students matched the selected filters")}
            </p>
            <p className="text-xs text-ink-secondary">
              {t("कृपया कक्षा या स्थिति फ़िल्टर बदलकर पुनः देखें।", "Try adjusting your class, status, or search filters.")}
            </p>
          </Card>
        ) : (
          <>
            {/* Mobile Ergonomic Student Cards (< md) — zero cramped horizontal table scrolling */}
            <div className="space-y-2.5 md:hidden">
              {filteredStudents.map((stu) => {
                const meta = statusMeta(stu.status);
                return (
                  <button
                    key={stu.id}
                    type="button"
                    onClick={() => setSelectedStudent(stu)}
                    className="w-full text-left rounded-paper border border-hairline bg-surface p-3.5 shadow-paper space-y-2.5 transition-[transform,border-color,background-color] duration-150 [transition-timing-function:var(--ease-out-ui)] active:scale-[0.985] hover:border-indigo-academic/40"
                  >
                    <div className="flex items-start justify-between gap-2">
                      <div className="min-w-0 flex-1">
                        <div className="font-bold text-sm text-ink leading-snug truncate">
                          {stu.studentName}
                        </div>
                        <div className="mt-0.5 text-xs text-ink-secondary">
                          {t(`कक्षा ${stu.classNum}`, `Class ${stu.classNum}`)} ·{" "}
                          {t(`रोल ${stu.rollNo}`, `Roll ${stu.rollNo}`)}
                          {stu.streakDays > 0 && (
                            <span className="ml-2 inline-flex items-center gap-0.5 text-amber-ink font-semibold">
                              <Flame className="h-3 w-3" aria-hidden="true" />
                              {stu.streakDays}d
                            </span>
                          )}
                        </div>
                      </div>
                      <Badge variant={meta.variant} className="shrink-0">
                        {meta.label}
                      </Badge>
                    </div>

                    <div className="flex items-center gap-2">
                      <div className="h-2 flex-1 rounded-full bg-surface-subtle overflow-hidden">
                        <div
                          className={cn(
                            "h-full rounded-full",
                            stu.avgMasteryPct >= 75
                              ? "bg-emerald-mastery"
                              : stu.avgMasteryPct >= 45
                              ? "bg-indigo-academic"
                              : "bg-amber-warm"
                          )}
                          style={{ width: `${stu.avgMasteryPct}%` }}
                        />
                      </div>
                      <span className="text-xs font-bold text-ink tabular-nums w-9 text-right">
                        {stu.avgMasteryPct}%
                      </span>
                    </div>

                    <div className="flex flex-wrap items-center justify-between gap-2 pt-1 border-t border-hairline text-[11px] text-ink-secondary">
                      <span>
                        {t(
                          `सटीकता: ${stu.totalPracticed > 0 ? `${stu.practiceAccuracyPct}%` : "—"}`,
                          `Acc: ${stu.totalPracticed > 0 ? `${stu.practiceAccuracyPct}%` : "—"}`
                        )}
                      </span>
                      <span>
                        {stu.modelPapersTaken > 0
                          ? t(`मॉडल: ${stu.avgModelPaperPct}% (${stu.modelPapersTaken})`, `Model: ${stu.avgModelPaperPct}% (${stu.modelPapersTaken})`)
                          : stu.examsTaken > 0
                          ? t(`परीक्षा: ${stu.avgExamPct}% (${stu.examsTaken})`, `Exam: ${stu.avgExamPct}% (${stu.examsTaken})`)
                          : t(`${stu.notesCompletedCount} नोट्स · ${stu.chaptersMasteredCount} तैयार`, `${stu.notesCompletedCount} notes · ${stu.chaptersMasteredCount} done`)}
                      </span>
                      <span className="font-semibold text-indigo-ink">
                        {t("विवरण →", "Inspect →")}
                      </span>
                    </div>
                  </button>
                );
              })}
            </div>

            {/* Desktop Sortable Performance Table (md+) */}
            <Card padding="none" className="hidden md:block overflow-hidden">
              <div className="overflow-x-auto">
                <table className="w-full text-left border-collapse">
                <thead>
                  <tr className="border-b border-hairline bg-surface-subtle text-xs font-bold text-ink-secondary">
                    <th className="py-3 px-4">
                      <button
                        type="button"
                        onClick={() => toggleSort("studentName")}
                        className="inline-flex items-center gap-1 hover:text-ink"
                      >
                        <span>{t("विद्यार्थी", "Student")}</span>
                        {renderSortIcon("studentName")}
                      </button>
                    </th>
                    <th className="py-3 px-3">
                      <button
                        type="button"
                        onClick={() => toggleSort("rollNo")}
                        className="inline-flex items-center gap-1 hover:text-ink"
                      >
                        <span>{t("कक्षा / रोल", "Class / Roll")}</span>
                        {renderSortIcon("rollNo")}
                      </button>
                    </th>
                    <th className="py-3 px-3">
                      <button
                        type="button"
                        onClick={() => toggleSort("avgMasteryPct")}
                        className="inline-flex items-center gap-1 hover:text-ink"
                      >
                        <span>{t("अध्याय दक्षता", "Mastery")}</span>
                        {renderSortIcon("avgMasteryPct")}
                      </button>
                    </th>
                    <th className="py-3 px-3">
                      <button
                        type="button"
                        onClick={() => toggleSort("practiceAccuracyPct")}
                        className="inline-flex items-center gap-1 hover:text-ink"
                      >
                        <span>{t("अभ्यास सटीकता", "Practice Acc")}</span>
                        {renderSortIcon("practiceAccuracyPct")}
                      </button>
                    </th>
                    <th className="py-3 px-3">{t("परीक्षा व मॉडल पेपर", "Exams & Model")}</th>
                    <th className="py-3 px-3">
                      <button
                        type="button"
                        onClick={() => toggleSort("lastActiveIst")}
                        className="inline-flex items-center gap-1 hover:text-ink"
                      >
                        <span>{t("अंतिम सक्रियता", "Last Active")}</span>
                        {renderSortIcon("lastActiveIst")}
                      </button>
                    </th>
                    <th className="py-3 px-3">{t("स्थिति", "Status")}</th>
                    <th className="py-3 px-4 text-right">{t("विवरण", "Report")}</th>
                  </tr>
                </thead>
                <tbody className="divide-y divide-hairline text-sm">
                  {filteredStudents.map((stu) => {
                    const meta = statusMeta(stu.status);
                    return (
                      <tr
                        key={stu.id}
                        onClick={() => setSelectedStudent(stu)}
                        className="cursor-pointer bg-surface hover:bg-indigo-soft transition-colors"
                      >
                        <td className="py-3 px-4">
                          <div className="font-bold text-ink leading-snug">
                            {stu.studentName}
                          </div>
                          <div className="mt-0.5 flex flex-wrap items-center gap-2 text-xs text-ink-muted">
                            <span>
                              {t(
                                `${stu.notesCompletedCount} नोट्स · ${stu.chaptersMasteredCount} तैयार`,
                                `${stu.notesCompletedCount} notes · ${stu.chaptersMasteredCount} mastered`
                              )}
                            </span>
                            {stu.streakDays > 0 && (
                              <span className="inline-flex items-center gap-0.5 text-amber-ink font-semibold">
                                <Flame className="h-3 w-3" aria-hidden="true" />
                                {stu.streakDays}d
                              </span>
                            )}
                          </div>
                        </td>
                        <td className="py-3 px-3 whitespace-nowrap text-xs font-semibold text-ink-secondary">
                          {t(`कक्षा ${stu.classNum}`, `Class ${stu.classNum}`)} ·{" "}
                          {t(`रोल ${stu.rollNo}`, `Roll ${stu.rollNo}`)}
                          {stu.stream !== "NA" && stu.stream !== "UNSET" && (
                            <span className="block text-[11px] font-normal text-ink-muted">
                              {stu.stream} ({stu.section})
                            </span>
                          )}
                        </td>
                        <td className="py-3 px-3 min-w-[120px]">
                          <div className="flex items-center gap-2">
                            <div className="h-2 flex-1 rounded-full bg-surface-subtle overflow-hidden">
                              <div
                                className={cn(
                                  "h-full rounded-full",
                                  stu.avgMasteryPct >= 75
                                    ? "bg-emerald-mastery"
                                    : stu.avgMasteryPct >= 45
                                    ? "bg-indigo-academic"
                                    : "bg-amber-warm"
                                )}
                                style={{ width: `${stu.avgMasteryPct}%` }}
                              />
                            </div>
                            <span className="text-xs font-bold text-ink w-9 text-right">
                              {stu.avgMasteryPct}%
                            </span>
                          </div>
                        </td>
                        <td className="py-3 px-3 whitespace-nowrap">
                          <span className="font-bold text-ink text-xs">
                            {stu.totalPracticed > 0 ? `${stu.practiceAccuracyPct}%` : "—"}
                          </span>
                          <span className="block text-[11px] text-ink-muted">
                            {t(`${stu.totalPracticed} प्रश्न`, `${stu.totalPracticed} Qs`)}
                          </span>
                        </td>
                        <td className="py-3 px-3 whitespace-nowrap text-xs">
                          <div className="text-ink font-semibold">
                            {stu.examsTaken > 0
                              ? t(`परीक्षा: ${stu.avgExamPct}% (${stu.examsTaken})`, `Exams: ${stu.avgExamPct}% (${stu.examsTaken})`)
                              : t("परीक्षा: —", "Exams: —")}
                          </div>
                          <div className="text-[11px] text-ink-muted">
                            {stu.modelPapersTaken > 0
                              ? t(`मॉडल: ${stu.avgModelPaperPct}% (${stu.modelPapersTaken})`, `Model: ${stu.avgModelPaperPct}% (${stu.modelPapersTaken})`)
                              : t("मॉडल: —", "Model: —")}
                          </div>
                        </td>
                        <td className="py-3 px-3 whitespace-nowrap text-xs text-ink-secondary">
                          {formatShortDate(stu.lastActiveIst, lang)}
                        </td>
                        <td className="py-3 px-3 whitespace-nowrap">
                          <Badge variant={meta.variant}>{meta.label}</Badge>
                        </td>
                        <td className="py-3 px-4 text-right whitespace-nowrap">
                          <Button
                            type="button"
                            size="sm"
                            variant="secondary"
                            onClick={(e) => {
                              e.stopPropagation();
                              setSelectedStudent(stu);
                            }}
                          >
                            {t("मार्गदर्शन", "Inspect")}
                          </Button>
                        </td>
                      </tr>
                    );
                  })}
                </tbody>
              </table>
            </div>
          </Card>
          </>
        )}
      </div>

      {/* Student Guidance Detail Modal */}
      <Modal
        open={Boolean(selectedStudent)}
        onClose={() => setSelectedStudent(null)}
        size="xl"
        className="no-print"
        title={
          selectedStudent ? (
            <div className="flex flex-wrap items-center gap-2.5">
              <span>{selectedStudent.studentName}</span>
              <Badge variant={statusMeta(selectedStudent.status).variant}>
                {statusMeta(selectedStudent.status).label}
              </Badge>
            </div>
          ) : undefined
        }
        description={
          selectedStudent
            ? t(
                `कक्षा ${selectedStudent.classNum} · रोल ${selectedStudent.rollNo}${selectedStudent.stream !== "NA" && selectedStudent.stream !== "UNSET" ? ` · ${selectedStudent.stream}` : ""} · अंतिम सक्रियता: ${formatShortDate(selectedStudent.lastActiveIst, lang)}`,
                `Class ${selectedStudent.classNum} · Roll ${selectedStudent.rollNo}${selectedStudent.stream !== "NA" && selectedStudent.stream !== "UNSET" ? ` · ${selectedStudent.stream}` : ""} · Last active: ${formatShortDate(selectedStudent.lastActiveIst, lang)}`
              )
            : undefined
        }
        footer={
          selectedStudent ? (
            <>
              <Button
                type="button"
                variant="secondary"
                size="sm"
                onClick={() => setSelectedStudent(null)}
              >
                {t("बंद करें", "Close")}
              </Button>
              <Button
                type="button"
                variant="primary"
                size="sm"
                onClick={() => handlePrintStudentReport(selectedStudent)}
                leftIcon={<Printer className="h-4 w-4" />}
              >
                {t("मार्गदर्शन रिपोर्ट प्रिंट करें (PDF)", "Print Guidance Report (PDF)")}
              </Button>
            </>
          ) : undefined
        }
      >
        {selectedStudent && (
          <div className="space-y-6">
            {/* 4 Mini KPI Metrics */}
            <div className="grid grid-cols-2 sm:grid-cols-4 gap-3">
              <div className="rounded-lg border border-hairline bg-canvas p-3">
                <div className="flex items-center gap-1.5 text-xs font-semibold text-ink-muted">
                  <BookOpenCheck className="h-3.5 w-3.5 text-indigo-ink" aria-hidden="true" />
                  <span>{t("अध्याय दक्षता", "Avg Mastery")}</span>
                </div>
                <div className="mt-1 text-xl font-extrabold text-ink">
                  {selectedStudent.avgMasteryPct}%
                </div>
                <div className="text-[11px] text-ink-secondary">
                  {t(
                    `${selectedStudent.notesCompletedCount} नोट्स · ${selectedStudent.chaptersMasteredCount} तैयार`,
                    `${selectedStudent.notesCompletedCount} notes · ${selectedStudent.chaptersMasteredCount} mastered`
                  )}
                </div>
              </div>

              <div className="rounded-lg border border-hairline bg-canvas p-3">
                <div className="flex items-center gap-1.5 text-xs font-semibold text-ink-muted">
                  <Target className="h-3.5 w-3.5 text-emerald-ink" aria-hidden="true" />
                  <span>{t("अभ्यास सटीकता", "Practice Accuracy")}</span>
                </div>
                <div className="mt-1 text-xl font-extrabold text-ink">
                  {selectedStudent.totalPracticed > 0
                    ? `${selectedStudent.practiceAccuracyPct}%`
                    : "—"}
                </div>
                <div className="text-[11px] text-ink-secondary">
                  {t(
                    `कुल ${selectedStudent.totalPracticed} प्रश्न हल`,
                    `${selectedStudent.totalPracticed} questions practiced`
                  )}
                </div>
              </div>

              <div className="rounded-lg border border-hairline bg-canvas p-3">
                <div className="flex items-center gap-1.5 text-xs font-semibold text-ink-muted">
                  <ClipboardCheck className="h-3.5 w-3.5 text-indigo-ink" aria-hidden="true" />
                  <span>{t("कक्षा परीक्षा औसत", "Classroom Exams")}</span>
                </div>
                <div className="mt-1 text-xl font-extrabold text-ink">
                  {selectedStudent.examsTaken > 0 ? `${selectedStudent.avgExamPct}%` : "—"}
                </div>
                <div className="text-[11px] text-ink-secondary">
                  {t(
                    `${selectedStudent.examsTaken} परीक्षा पूर्ण`,
                    `${selectedStudent.examsTaken} exam(s) taken`
                  )}
                </div>
              </div>

              <div className="rounded-lg border border-hairline bg-canvas p-3">
                <div className="flex items-center gap-1.5 text-xs font-semibold text-ink-muted">
                  <FileCheck2 className="h-3.5 w-3.5 text-amber-ink" aria-hidden="true" />
                  <span>{t("मॉडल पेपर औसत", "Model Papers")}</span>
                </div>
                <div className="mt-1 text-xl font-extrabold text-ink">
                  {selectedStudent.modelPapersTaken > 0
                    ? `${selectedStudent.avgModelPaperPct}%`
                    : "—"}
                </div>
                <div className="text-[11px] text-ink-secondary">
                  {t(
                    `${selectedStudent.modelPapersTaken} मॉडल पेपर पूर्ण`,
                    `${selectedStudent.modelPapersTaken} mock(s) completed`
                  )}
                </div>
              </div>
            </div>

            {/* Weak Chapters & Exact Teacher Coaching Hints */}
            <section className="space-y-2.5">
              <h3 className="text-sm font-bold text-ink flex items-center gap-2">
                <AlertTriangle className="h-4 w-4 text-amber-ink" aria-hidden="true" />
                <span>
                  {t(
                    "शिक्षक मार्गदर्शन हेतु कमज़ोर अध्याय (शीर्ष 3)",
                    "Weak Chapters Needing Teacher Coaching (Top 3)"
                  )}
                </span>
              </h3>
              {selectedStudent.weakChapters.length === 0 ? (
                <div className="rounded-lg border border-hairline bg-emerald-soft px-4 py-3 text-xs font-medium text-emerald-ink flex items-center gap-2">
                  <CheckCircle2 className="h-4 w-4 shrink-0" aria-hidden="true" />
                  <span>
                    {selectedStudent.status === "INACTIVE"
                      ? t(
                          "विद्यार्थी ने अभी अभ्यास शुरू नहीं किया है — पहले अध्याय के विज़ुअल नोट्स से शुरुआत करने के लिए प्रेरित करें।",
                          "Student has not started studying yet — encourage them to open Chapter 1 Visual Notes."
                        )
                      : t(
                          "अभी कोई गंभीर कमज़ोर अध्याय चिह्नित नहीं है — नियमित मॉडल पेपर अभ्यास जारी रखवाएँ।",
                          "No critical weak chapters flagged — encourage regular BSEB model paper drills."
                        )}
                  </span>
                </div>
              ) : (
                <div className="space-y-2.5">
                  {selectedStudent.weakChapters.map((wc) => (
                    <div
                      key={wc.chapterId}
                      className="rounded-lg border border-amber-warm/30 bg-surface-warm p-3.5 space-y-1.5"
                    >
                      <div className="flex flex-wrap items-center justify-between gap-2">
                        <div className="text-sm font-bold text-ink">
                          {wc.chapterNo > 0
                            ? t(`अध्याय ${wc.chapterNo}: `, `Ch ${wc.chapterNo}: `)
                            : ""}
                          {t(wc.titleHi, wc.titleEn)}
                        </div>
                        <div className="flex items-center gap-1.5">
                          {(wc.subjectNameHi || wc.subjectNameEn) && (
                            <Badge variant="neutral">
                              {t(wc.subjectNameHi, wc.subjectNameEn)}
                            </Badge>
                          )}
                          <Badge variant="amber">
                            {t(`दक्षता ${wc.masteryPct}%`, `Mastery ${wc.masteryPct}%`)}
                          </Badge>
                        </div>
                      </div>
                      <p className="text-xs text-ink-secondary leading-relaxed">
                        <strong className="text-amber-ink">
                          {t("सुझाव: ", "Coaching Hint: ")}
                        </strong>
                        {t(wc.coachingHintHi, wc.coachingHintEn)}
                      </p>
                    </div>
                  ))}
                </div>
              )}
            </section>

            {/* Subject-Wise Mastery Breakdown */}
            <section className="space-y-2.5">
              <h3 className="text-sm font-bold text-ink flex items-center gap-2">
                <TrendingUp className="h-4 w-4 text-indigo-ink" aria-hidden="true" />
                <span>{t("विषय-वार दक्षता प्रगति", "Subject-Wise Mastery Breakdown")}</span>
              </h3>
              {selectedStudent.subjectBreakdown.length === 0 ? (
                <p className="text-xs text-ink-muted rounded-lg border border-hairline bg-canvas p-3">
                  {t("अभी कोई विषय प्रगति दर्ज नहीं हुई है।", "No subject-level chapter activity recorded yet.")}
                </p>
              ) : (
                <div className="grid grid-cols-1 sm:grid-cols-2 gap-3">
                  {selectedStudent.subjectBreakdown.map((sub) => (
                    <div
                      key={sub.subjectId}
                      className="rounded-lg border border-hairline bg-canvas p-3 space-y-2"
                    >
                      <div className="flex items-center justify-between gap-2">
                        <span className="text-xs font-bold text-ink truncate">
                          {t(sub.nameHi, sub.nameEn)}
                        </span>
                        <span className="text-xs font-extrabold text-indigo-ink shrink-0">
                          {sub.avgMasteryPct}%
                        </span>
                      </div>
                      <div className="h-2 w-full rounded-full bg-surface-subtle overflow-hidden">
                        <div
                          className="h-full rounded-full transition-all"
                          style={{
                            width: `${sub.avgMasteryPct}%`,
                            backgroundColor: sub.accentColor,
                          }}
                        />
                      </div>
                      <div className="flex items-center justify-between text-[11px] text-ink-muted">
                        <span>
                          {t(
                            `${sub.chaptersMastered}/${sub.totalChapters} अध्याय तैयार`,
                            `${sub.chaptersMastered}/${sub.totalChapters} chapters mastered`
                          )}
                        </span>
                        <span>
                          {sub.practiceAttempted > 0
                            ? t(`सटीकता ${sub.accuracyPct}%`, `Acc ${sub.accuracyPct}%`)
                            : t("अभ्यास शेष", "No quiz yet")}
                        </span>
                      </div>
                    </div>
                  ))}
                </div>
              )}
            </section>

            {/* Recent Classroom Exams & Board Model Papers */}
            <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
              <section className="space-y-2">
                <h3 className="text-sm font-bold text-ink">
                  {t("हाल की कक्षा परीक्षाएँ", "Recent Classroom Exams")}
                </h3>
                {selectedStudent.recentExams.length === 0 ? (
                  <p className="text-xs text-ink-muted rounded-lg border border-hairline bg-canvas p-3">
                    {t("अभी कोई कक्षा परीक्षा जमा नहीं हुई है।", "No submitted classroom exams yet.")}
                  </p>
                ) : (
                  <div className="space-y-2">
                    {selectedStudent.recentExams.map((ex) => (
                      <div
                        key={ex.examId}
                        className="rounded-lg border border-hairline bg-canvas p-3 flex items-center justify-between gap-2"
                      >
                        <div className="min-w-0">
                          <div className="text-xs font-bold text-ink truncate">{ex.title}</div>
                          <div className="text-[11px] text-ink-muted">
                            {t(ex.subjectNameHi, ex.subjectNameEn)} ·{" "}
                            {formatShortDate(ex.submittedAt, lang)}
                          </div>
                        </div>
                        <Badge variant={ex.accuracy >= 75 ? "emerald" : ex.accuracy >= 45 ? "indigo" : "amber"}>
                          {ex.score}/{ex.totalQuestions} ({ex.accuracy}%)
                        </Badge>
                      </div>
                    ))}
                  </div>
                )}
              </section>

              <section className="space-y-2">
                <h3 className="text-sm font-bold text-ink">
                  {t("हाल के बोर्ड मॉडल पेपर", "Recent BSEB Model Papers")}
                </h3>
                {selectedStudent.recentModelPapers.length === 0 ? (
                  <p className="text-xs text-ink-muted rounded-lg border border-hairline bg-canvas p-3">
                    {t("अभी कोई मॉडल पेपर हल नहीं किया गया है।", "No BSEB model papers completed yet.")}
                  </p>
                ) : (
                  <div className="space-y-2">
                    {selectedStudent.recentModelPapers.map((mp) => (
                      <div
                        key={mp.id}
                        className="rounded-lg border border-hairline bg-canvas p-3 flex items-center justify-between gap-2"
                      >
                        <div className="min-w-0">
                          <div className="text-xs font-bold text-ink truncate">
                            {t(mp.subjectNameHi, mp.subjectNameEn)}
                          </div>
                          <div className="text-[11px] text-ink-muted truncate">
                            {mp.mode === "FULL_BOARD"
                              ? t("पूर्ण बोर्ड", "Full Board")
                              : t("त्वरित मॉक", "Express Mock")}{" "}
                            · {mp.predictedBand}
                          </div>
                        </div>
                        <Badge variant={mp.percentage >= 75 ? "emerald" : mp.percentage >= 45 ? "indigo" : "amber"}>
                          {mp.totalScore}/{mp.totalMarks} ({mp.percentage}%)
                        </Badge>
                      </div>
                    ))}
                  </div>
                )}
              </section>
            </div>
          </div>
        )}
      </Modal>

      {/* Clean Dedicated Print-Only Student Guidance Report (PDF) */}
      {selectedStudent && (
        <div className="hidden print:block space-y-5 text-ink">
          <div className="border-b-2 border-ink pb-3">
            <p className="text-xs font-bold uppercase tracking-wider text-ink-secondary">
              {effectiveSchoolName || t("बिहार विद्यालय अध्ययन पोर्टल", "Students of Bihar Study Portal")}
            </p>
            <h1 className="text-xl font-bold mt-1">
              {t("व्यक्तिगत छात्र प्रगति एवं मार्गदर्शन रिपोर्ट", "Individual Student Progress & Guidance Report")}
            </h1>
            <p className="text-sm mt-1">
              <strong>{selectedStudent.studentName}</strong> ·{" "}
              {t(`कक्षा ${selectedStudent.classNum}`, `Class ${selectedStudent.classNum}`)} ·{" "}
              {t(`रोल ${selectedStudent.rollNo}`, `Roll ${selectedStudent.rollNo}`)}
              {selectedStudent.stream !== "NA" && selectedStudent.stream !== "UNSET"
                ? ` · ${selectedStudent.stream}`
                : ""}{" "}
              · {statusMeta(selectedStudent.status).label}
            </p>
          </div>

          <div className="grid grid-cols-4 gap-3 text-center">
            <div className="border border-hairline rounded-lg p-2.5">
              <div className="text-xs text-ink-muted">{t("अध्याय दक्षता", "Avg Mastery")}</div>
              <div className="text-lg font-bold">{selectedStudent.avgMasteryPct}%</div>
            </div>
            <div className="border border-hairline rounded-lg p-2.5">
              <div className="text-xs text-ink-muted">{t("अभ्यास सटीकता", "Accuracy")}</div>
              <div className="text-lg font-bold">
                {selectedStudent.totalPracticed > 0 ? `${selectedStudent.practiceAccuracyPct}%` : "—"}
              </div>
            </div>
            <div className="border border-hairline rounded-lg p-2.5">
              <div className="text-xs text-ink-muted">{t("कक्षा परीक्षा", "Exams Avg")}</div>
              <div className="text-lg font-bold">
                {selectedStudent.examsTaken > 0 ? `${selectedStudent.avgExamPct}%` : "—"}
              </div>
            </div>
            <div className="border border-hairline rounded-lg p-2.5">
              <div className="text-xs text-ink-muted">{t("मॉडल पेपर", "Model Avg")}</div>
              <div className="text-lg font-bold">
                {selectedStudent.modelPapersTaken > 0 ? `${selectedStudent.avgModelPaperPct}%` : "—"}
              </div>
            </div>
          </div>

          {selectedStudent.weakChapters.length > 0 && (
            <div className="space-y-2">
              <h2 className="text-base font-bold border-b border-hairline pb-1">
                {t("सुधार हेतु प्राथमिकता वाले अध्याय", "Priority Chapters for Teacher Coaching")}
              </h2>
              {selectedStudent.weakChapters.map((wc) => (
                <div key={wc.chapterId} className="border border-hairline rounded-lg p-3">
                  <div className="font-bold text-sm">
                    {wc.chapterNo > 0 ? `${t("अध्याय", "Ch")} ${wc.chapterNo}: ` : ""}
                    {t(wc.titleHi, wc.titleEn)} ({wc.masteryPct}%)
                  </div>
                  <p className="text-xs mt-1">{t(wc.coachingHintHi, wc.coachingHintEn)}</p>
                </div>
              ))}
            </div>
          )}

          {selectedStudent.subjectBreakdown.length > 0 && (
            <div className="space-y-2">
              <h2 className="text-base font-bold border-b border-hairline pb-1">
                {t("विषय-वार प्रगति", "Subject-Wise Mastery")}
              </h2>
              <table className="w-full text-xs border-collapse border border-hairline">
                <thead>
                  <tr className="bg-surface-subtle">
                    <th className="border border-hairline p-2 text-left">{t("विषय", "Subject")}</th>
                    <th className="border border-hairline p-2 text-right">{t("तैयार अध्याय", "Chapters Mastered")}</th>
                    <th className="border border-hairline p-2 text-right">{t("दक्षता %", "Mastery %")}</th>
                    <th className="border border-hairline p-2 text-right">{t("सटीकता %", "Accuracy %")}</th>
                  </tr>
                </thead>
                <tbody>
                  {selectedStudent.subjectBreakdown.map((sub) => (
                    <tr key={sub.subjectId}>
                      <td className="border border-hairline p-2 font-semibold">{t(sub.nameHi, sub.nameEn)}</td>
                      <td className="border border-hairline p-2 text-right">{sub.chaptersMastered}/{sub.totalChapters}</td>
                      <td className="border border-hairline p-2 text-right">{sub.avgMasteryPct}%</td>
                      <td className="border border-hairline p-2 text-right">{sub.practiceAttempted > 0 ? `${sub.accuracyPct}%` : "—"}</td>
                    </tr>
                  ))}
                </tbody>
              </table>
            </div>
          )}
        </div>
      )}
    </>
  );
}
