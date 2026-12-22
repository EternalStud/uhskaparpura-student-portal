"use client";

import React, { useEffect, useMemo, useRef, useState } from "react";
import Link from "next/link";
import {
  AlertTriangle,
  ArrowLeft,
  ArrowRight,
  BookOpen,
  CheckCircle2,
  ClipboardCheck,
  ClipboardList,
  Clock,
  Languages,
  Lightbulb,
  Loader2,
  PenTool,
  Printer,
  RefreshCw,
  Target,
} from "lucide-react";
import { BiText, useLanguage } from "@/components/providers/LanguageProvider";
import { Badge } from "@/components/ui/Badge";
import { Button } from "@/components/ui/Button";
import { Card, CardContent, CardHeader, CardTitle } from "@/components/ui/Card";
import { MathMarkdown } from "@/components/ui";
import { cn } from "@/components/ui/cn";
import {
  BilingualDiagramRenderer,
  InteractiveConceptSim,
} from "@/components/visual";
import type {
  ChapterNoteRow,
  ChapterRow,
  LessonPlanRow,
  NoteSection,
  SubjectRow,
} from "@/types/database";
import {
  buildSafePdfTitle,
  formatClassLabel,
  printWithDynamicTitle,
} from "@/lib/print/pdf-filename";

type TeacherChapterNote = Pick<
  ChapterNoteRow,
  | "id"
  | "chapter_id"
  | "sections_json"
  | "board_capsule_json"
  | "status"
  | "version"
  | "updated_at"
>;

interface LessonPlanDetailResponse {
  ok: boolean;
  chapter: ChapterRow;
  subject: SubjectRow | null;
  lessonPlan: LessonPlanRow | null;
  chapterNote: TeacherChapterNote | null;
  siblingChapters: Array<{
    id: string;
    chapter_no: number;
    title_hi: string;
    title_en: string;
  }>;
}

export function LessonPlanDetailClient({ chapterId }: { chapterId: string }) {
  const { lang, t } = useLanguage();
  const tRef = useRef(t);
  tRef.current = t;
  const [data, setData] = useState<LessonPlanDetailResponse | null>(null);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState<string | null>(null);
  const [reloadTick, setReloadTick] = useState(0);
  const [activeTab, setActiveTab] = useState<"lesson-plan" | "chapter-reference">(
    "lesson-plan"
  );

  const pdfTitle = useMemo(() => {
    if (!data?.chapter) return null;
    const ch = data.chapter;
    const subj = data.subject;
    const hasTrans = Array.isArray(data.chapterNote?.sections_json)
      ? data.chapterNote.sections_json.some((s) => s.id.includes("translation"))
      : false;
    const suffixHi =
      activeTab === "chapter-reference"
        ? hasTrans
          ? "अनुवाद व पुस्तक प्रश्नोत्तर"
          : "अध्याय नोट्स व प्रश्नोत्तर"
        : "पाठ योजना";
    const suffixEn =
      activeTab === "chapter-reference"
        ? hasTrans
          ? "Translation & Book Q&A"
          : "Chapter Notes & Q&A"
        : "Lesson Plan";
    return lang === "HI"
      ? buildSafePdfTitle([
          formatClassLabel(subj?.class_num, "HI"),
          subj?.name_hi,
          `अध्याय ${ch.chapter_no} ${ch.title_hi}`,
          suffixHi,
        ])
      : buildSafePdfTitle([
          formatClassLabel(subj?.class_num, "EN"),
          subj?.name_en,
          `Ch ${ch.chapter_no} ${ch.title_en}`,
          suffixEn,
        ]);
  }, [activeTab, data?.chapter, data?.chapterNote?.sections_json, data?.subject, lang]);

  useEffect(() => {
    if (!pdfTitle || typeof document === "undefined") return;
    const prev = document.title;
    document.title = pdfTitle;
    return () => {
      document.title = prev;
    };
  }, [pdfTitle]);

  useEffect(() => {
    let active = true;
    setLoading(true);
    setError(null);
    (async () => {
      try {
        const res = await fetch(`/api/teacher/lesson-plans/${chapterId}`, {
          cache: "no-store",
        });
        const json = (await res.json().catch(() => ({}))) as LessonPlanDetailResponse & {
          error?: string;
        };
        if (!res.ok || !json.ok) {
          throw new Error(json.error || "Unable to load lesson plan.");
        }
        if (active) setData(json);
      } catch (err) {
        if (active) {
          setError(
            err instanceof Error
              ? err.message
              : tRef.current("पाठ योजना लोड नहीं हो सकी।", "Could not load lesson plan.")
          );
        }
      } finally {
        if (active) setLoading(false);
      }
    })();
    return () => {
      active = false;
    };
  }, [chapterId, reloadTick]);

  if (loading) {
    return (
      <div className="flex min-h-[45vh] items-center justify-center">
        <div className="flex items-center gap-2 text-sm text-ink-secondary">
          <Loader2 className="h-5 w-5 animate-spin text-indigo-ink" />
          <span>{t("पाठ योजना खुल रही है...", "Loading Lesson Plan...")}</span>
        </div>
      </div>
    );
  }

  if (error || !data) {
    return (
      <div className="space-y-4">
        <Link href="/teacher/lesson-plans">
          <Button variant="ghost" size="sm" leftIcon={<ArrowLeft className="h-4 w-4" />}>
            {t("सभी पाठ योजनाएँ", "All Lesson Plans")}
          </Button>
        </Link>
        <Card variant="warm" className="space-y-3">
          <p className="text-sm font-medium text-amber-ink">
            {error ?? t("अध्याय नहीं मिला।", "Chapter not found.")}
          </p>
          <Button
            variant="secondary"
            size="sm"
            leftIcon={<RefreshCw className="h-3.5 w-3.5" />}
            onClick={() => setReloadTick((n) => n + 1)}
          >
            {t("पुनः प्रयास करें", "Retry")}
          </Button>
        </Card>
      </div>
    );
  }

  const { chapter, subject, lessonPlan, chapterNote } = data;
  const noteSections: NoteSection[] = Array.isArray(chapterNote?.sections_json)
    ? chapterNote.sections_json
    : [];
  const translationSection = noteSections.find((s) => s.id.includes("translation"));
  const exercisesSection = noteSections.find((s) => s.id.includes("exercises"));
  const hasTranslation = Boolean(translationSection);
  const hasExercises = Boolean(exercisesSection);
  const isSanskritSubject = Boolean(
    subject &&
      (subject.id.includes("san") ||
        subject.bseb_code === "105" ||
        /sanskrit|संस्कृत/i.test(`${subject.name_en} ${subject.name_hi}`))
  );
  const hasTranslationOrExercises = hasTranslation || hasExercises;
  const canPrint =
    activeTab === "chapter-reference" ? noteSections.length > 0 : Boolean(lessonPlan);

  const teachingSteps = Array.isArray(lessonPlan?.teaching_steps_json)
    ? lessonPlan.teaching_steps_json
    : [];
  const blackboardPoints = Array.isArray(lessonPlan?.blackboard_points_json)
    ? lessonPlan.blackboard_points_json
    : [];
  const misconceptions = Array.isArray(lessonPlan?.common_student_misconceptions_json)
    ? lessonPlan.common_student_misconceptions_json
    : [];
  const classroomActivities = Array.isArray(lessonPlan?.classroom_activities_json)
    ? lessonPlan.classroom_activities_json
    : [];
  const homeworkItems = Array.isArray(lessonPlan?.homework_json)
    ? lessonPlan.homework_json
    : [];

  return (
    <article className="max-w-4xl mx-auto space-y-6 print-sheet">
      {/* Top Controls (hidden when printing) */}
      <div className="flex flex-wrap items-center justify-between gap-3 no-print">
        <Link href="/teacher/lesson-plans">
          <Button variant="ghost" size="sm" leftIcon={<ArrowLeft className="h-4 w-4" />}>
            {t("पाठ योजना सूची", "All Lesson Plans")}
          </Button>
        </Link>
        {canPrint && (
          <Button
            variant="primary"
            size="sm"
            onClick={() => printWithDynamicTitle(pdfTitle ?? chapter.title_en)}
            leftIcon={<Printer className="h-4 w-4" />}
          >
            {activeTab === "chapter-reference"
              ? hasTranslation
                ? t("अनुवाद व प्रश्नोत्तर PDF करें", "Print / Save Translation & Q&A PDF")
                : t("अध्याय नोट्स व प्रश्नोत्तर PDF करें", "Print / Save Chapter Notes & Q&A PDF")
              : t("पाठ योजना प्रिंट / PDF करें", "Print / Save Lesson Plan PDF")}
          </Button>
        )}
      </div>

      {/* Editorial Header */}
      <Card variant="indigo" className="print-avoid-break">
        <div className="space-y-2.5">
          <div className="flex flex-wrap items-center gap-2">
            {subject && (
              <Badge variant={subject.class_num === 0 ? "emerald" : "indigo"}>
                {subject.class_num === 0
                  ? t("कक्षा 9–12 · कौशल लैब", "Classes 9–12 · Skill Lab")
                  : t(`कक्षा ${subject.class_num}`, `Class ${subject.class_num}`)}{" "}
                · {t(subject.name_hi, subject.name_en)}
              </Badge>
            )}
            <Badge variant="neutral">
              {t(`अध्याय ${chapter.chapter_no}`, `Chapter ${chapter.chapter_no}`)}
            </Badge>
            <Badge variant="amber">
              {t(
                `बोर्ड भारांक: ${chapter.bseb_weightage_marks} अंक`,
                `BSEB Weightage: ${chapter.bseb_weightage_marks} marks`
              )}
            </Badge>
            {lessonPlan && (
              <Badge variant="emerald" icon={<Clock className="h-3 w-3" />}>
                {lessonPlan.duration_periods} {t("पीरियड (40 मिनट)", "Periods (40 mins)")}
              </Badge>
            )}
          </div>

          <h1 className="text-2xl sm:text-3xl font-bold text-ink tracking-tight">
            {t(chapter.title_hi, chapter.title_en)}
          </h1>

          {(chapter.summary_hi || chapter.summary_en) && (
            <p className="text-sm text-ink-secondary leading-relaxed">
              {t(chapter.summary_hi ?? "", chapter.summary_en ?? "")}
            </p>
          )}
        </div>
      </Card>

      {/* 2-Tab Segmented Switch when Published Chapter Notes Exist */}
      {chapterNote && noteSections.length > 0 && (
        <div className="no-print flex flex-wrap items-center gap-2 rounded-paper border border-hairline bg-surface p-2 shadow-subtle">
          <button
            type="button"
            onClick={() => setActiveTab("lesson-plan")}
            className={cn(
              "inline-flex items-center gap-2 rounded-lg px-4 py-2 text-sm font-semibold transition-all duration-150 active:scale-[0.98]",
              activeTab === "lesson-plan"
                ? "bg-indigo-academic text-white"
                : "text-ink-secondary hover:bg-surface-subtle hover:text-ink"
            )}
          >
            <ClipboardList className="h-4 w-4 shrink-0" />
            <span>{t("शिक्षण पाठ योजना", "Teaching Lesson Plan")}</span>
          </button>

          <button
            type="button"
            onClick={() => setActiveTab("chapter-reference")}
            className={cn(
              "inline-flex items-center gap-2 rounded-lg px-3.5 sm:px-4 py-2 min-h-[44px] text-sm font-semibold",
              "transition-[transform,background-color,color] duration-150 [transition-timing-function:var(--ease-out-ui)] active:scale-[0.97]",
              activeTab === "chapter-reference"
                ? "bg-indigo-academic text-white"
                : "text-ink-secondary hover:bg-surface-subtle hover:text-ink"
            )}
          >
            {hasTranslation ? (
              <Languages className="h-4 w-4 shrink-0" />
            ) : (
              <BookOpen className="h-4 w-4 shrink-0" />
            )}
            <span>
              {hasTranslation
                ? t(
                    "पंक्ति-दर-पंक्ति अनुवाद एवं पुस्तक प्रश्नोत्तर",
                    "Line-by-Line Translation & Book Q&A"
                  )
                : hasExercises
                ? t(
                    "अध्याय नोट्स एवं पाठ्यपुस्तक प्रश्नोत्तर",
                    "Chapter Notes & Textbook Q&A"
                  )
                : t("अध्याय नोट्स संदर्भ", "Chapter Study Notes")}
            </span>
            {hasTranslationOrExercises && (
              <Badge variant="emerald">
                {t("संपूर्ण हल", "Complete")}
              </Badge>
            )}
          </button>
        </div>
      )}

      {/* One-Click Callout inside Tab 1 when Translation or Textbook Q&A are Ready */}
      {activeTab === "lesson-plan" && hasTranslationOrExercises && (
        <div className="no-print rounded-paper border border-emerald-mastery/30 bg-emerald-soft p-4 flex flex-wrap items-center justify-between gap-3">
          <div className="space-y-0.5 min-w-0 flex-1">
            <div className="text-sm font-bold text-emerald-ink flex items-center gap-1.5">
              <CheckCircle2 className="h-4 w-4 shrink-0" />
              <span>
                {hasTranslation
                  ? t(
                      "संपूर्ण पाठ का पंक्ति-दर-पंक्ति हिंदी अनुवाद एवं पाठ्यपुस्तक प्रश्नोत्तर उपलब्ध हैं",
                      "Complete Line-by-Line Hindi Translation & All Textbook Book Q&A Ready"
                    )
                  : t(
                      "अध्याय के विस्तृत विज़ुअल नोट्स एवं पाठ्यपुस्तक प्रश्नोत्तर उपलब्ध हैं",
                      "Complete Visual Chapter Notes & Textbook Q&A Solutions Ready"
                    )}
              </span>
            </div>
            <p className="text-xs text-ink-secondary leading-relaxed">
              {hasTranslation
                ? isSanskritSubject
                  ? t(
                      "कक्षा में श्लोक-दर-श्लोक भावार्थ और पीयूषम् पुस्तक के मौखिक-लिखित उत्तर यहीं से पढ़ाएँ या PDF प्रिंट करें।",
                      "Teach verse-by-verse meanings and verify every Piyusham textbook oral & written answer right from this view."
                    )
                  : t(
                      "कक्षा में पंक्ति-दर-पंक्ति भावार्थ और पाठ्यपुस्तक के सभी मौखिक-लिखित उत्तर यहीं से पढ़ाएँ या PDF प्रिंट करें।",
                      "Teach line-by-line meanings and verify every textbook oral & written answer right from this view."
                    )
                : t(
                    "कक्षा में मुख्य अवधारणाएँ, तुलनात्मक सारणी, सूत्र और पाठ्यपुस्तक के सभी अभ्यास प्रश्नोत्तर यहीं से पढ़ाएँ या PDF प्रिंट करें।",
                    "Use detailed concepts, comparison tables, formulas, and solved textbook exercise Q&A directly in class or print as PDF."
                  )}
            </p>
          </div>
          <Button
            size="sm"
            variant="primary"
            rightIcon={<ArrowRight className="h-4 w-4" />}
            onClick={() => {
              setActiveTab("chapter-reference");
              const jumpTarget = translationSection ?? exercisesSection;
              if (jumpTarget) {
                setTimeout(() => {
                  document
                    .getElementById(`teacher-${jumpTarget.id}`)
                    ?.scrollIntoView({ behavior: "smooth", block: "start" });
                }, 60);
              }
            }}
          >
            {hasTranslation
              ? t("अभी खोलें", "Open Translation & Q&A")
              : t("नोट्स व प्रश्नोत्तर खोलें", "Open Notes & Q&A")}
          </Button>
        </div>
      )}

      {activeTab === "lesson-plan" ? (
        !lessonPlan ? (
        <Card variant="subtle" className="py-10 text-center space-y-2">
          <BookOpen className="mx-auto h-8 w-8 text-ink-muted" />
          <h2 className="text-base font-bold text-ink">
            {t(
              "इस अध्याय की विस्तृत पाठ योजना अभी संपादकीय तैयारी में है",
              "Detailed lesson plan for this chapter is being prepared"
            )}
          </h2>
          <p className="text-sm text-ink-secondary max-w-md mx-auto">
            {t(
              "इस बीच आप विद्यार्थियों के लिए अपने कक्षा नोट्स और अध्ययन सामग्री 'अध्ययन सामग्री' अनुभाग से साझा कर सकते हैं।",
              "Meanwhile, you can publish your own classroom notes and PDFs via the Materials section."
            )}
          </p>
        </Card>
      ) : (
        <>
          {/* Learning Objectives */}
          <Card className="print-avoid-break">
            <CardHeader>
              <CardTitle className="text-base flex items-center gap-2">
                <Target className="h-4 w-4 text-indigo-ink" />
                {t("शिक्षण उद्देश्य (Learning Objectives)", "Learning Objectives")}
              </CardTitle>
            </CardHeader>
            <CardContent>
              <p className="text-sm sm:text-[15px] text-ink leading-[1.85]">
                {t(lessonPlan.objectives_hi ?? "", lessonPlan.objectives_en ?? "")}
              </p>
            </CardContent>
          </Card>

          {/* Period-by-Period Teaching Flow */}
          {teachingSteps.length > 0 && (
            <Card>
              <CardHeader>
                <CardTitle className="text-base flex items-center gap-2">
                  <ClipboardList className="h-4 w-4 text-indigo-ink" />
                  {t(
                    "पीरियड-वार कक्षा शिक्षण प्रवाह",
                    "Period-by-Period Classroom Teaching Flow"
                  )}
                </CardTitle>
              </CardHeader>
              <CardContent className="space-y-4">
                {teachingSteps.map((step, idx) => (
                  <div
                    key={step.period_no ?? idx}
                    className="rounded-lg border border-hairline bg-surface-subtle/40 p-4 space-y-2.5 print-avoid-break"
                  >
                    <div className="flex flex-wrap items-center justify-between gap-2">
                      <div className="flex items-center gap-2">
                        <Badge variant="indigo">
                          {t(`पीरियड ${step.period_no ?? idx + 1}`, `Period ${step.period_no ?? idx + 1}`)}
                        </Badge>
                        <h3 className="text-sm font-bold text-ink">
                          {t(step.phase_hi ?? "", step.phase_en ?? "")}
                        </h3>
                      </div>
                      <span className="text-xs font-semibold text-ink-muted">
                        {step.duration_mins ?? 40} {t("मिनट", "mins")}
                      </span>
                    </div>

                    <div className="text-sm text-ink leading-relaxed">
                      <span className="font-semibold text-ink-secondary">
                        {t("शिक्षक गतिविधि: ", "Teaching Flow: ")}
                      </span>
                      {t(step.teacher_action_hi ?? "", step.teacher_action_en ?? "")}
                    </div>

                    <div className="rounded-md border border-emerald-mastery/25 bg-emerald-soft px-3 py-2 text-xs sm:text-sm text-emerald-ink">
                      <span className="font-bold">
                        {t("कक्षा जाँच प्रश्न: ", "Quick Student Check: ")}
                      </span>
                      {t(step.student_check_hi ?? "", step.student_check_en ?? "")}
                    </div>
                  </div>
                ))}
              </CardContent>
            </Card>
          )}

          {/* Blackboard Key Points */}
          {blackboardPoints.length > 0 && (
            <Card className="print-avoid-break">
              <CardHeader>
                <CardTitle className="text-base flex items-center gap-2">
                  <PenTool className="h-4 w-4 text-indigo-ink" />
                  {t("ब्लैकबोर्ड मुख्य बिंदु व सूत्र", "Blackboard Key Points & Formulas")}
                </CardTitle>
              </CardHeader>
              <CardContent className="space-y-4">
                {blackboardPoints.map((box, idx) => {
                  const ptsHi = Array.isArray(box?.points_hi) ? box.points_hi : [];
                  const ptsEn = Array.isArray(box?.points_en) ? box.points_en : [];
                  return (
                    <div
                      key={idx}
                      className="rounded-paper border border-slate-700/40 bg-slate-900 text-slate-50 p-4 sm:p-5 space-y-2.5"
                    >
                      <h3 className="text-sm font-bold text-amber-300">
                        {t(box?.heading_hi ?? "", box?.heading_en ?? "")}
                      </h3>
                      {ptsHi.length > 0 && (
                        <ul className="space-y-1.5 text-sm leading-relaxed list-disc pl-5">
                          {ptsHi.map((ptHi, ptIdx) => (
                            <li key={ptIdx}>
                              {t(ptHi, ptsEn[ptIdx] ?? ptHi)}
                            </li>
                          ))}
                        </ul>
                      )}
                    </div>
                  );
                })}
              </CardContent>
            </Card>
          )}

          {/* Common Student Misconceptions */}
          {misconceptions.length > 0 && (
            <Card variant="warm" className="print-avoid-break">
              <CardHeader>
                <CardTitle className="text-base flex items-center gap-2">
                  <AlertTriangle className="h-4 w-4 text-amber-ink" />
                  {t(
                    "विद्यार्थियों की सामान्य भ्रांतियाँ और सुधार",
                    "Common Student Misconceptions & How to Fix"
                  )}
                </CardTitle>
              </CardHeader>
              <CardContent className="space-y-3">
                {misconceptions.map((item, idx) => (
                  <div
                    key={idx}
                    className="rounded-lg border border-amber-warm/25 bg-surface p-3.5 space-y-2"
                  >
                    <p className="text-sm font-semibold text-crimson-ink">
                      {t("सामान्य त्रुटि: ", "Misconception: ")}
                      {t(item?.misconception_hi ?? "", item?.misconception_en ?? "")}
                    </p>
                    <p className="text-sm text-emerald-ink flex items-start gap-1.5">
                      <CheckCircle2 className="h-4 w-4 shrink-0 mt-0.5" />
                      <span>
                        <strong>{t("सही समझ: ", "Correction: ")}</strong>
                        {t(item?.correction_hi ?? "", item?.correction_en ?? "")}
                      </span>
                    </p>
                  </div>
                ))}
              </CardContent>
            </Card>
          )}

          {/* Hands-on Classroom Activities */}
          {classroomActivities.length > 0 && (
            <Card className="print-avoid-break">
              <CardHeader>
                <CardTitle className="text-base flex items-center gap-2">
                  <Lightbulb className="h-4 w-4 text-amber-ink" />
                  {t("कक्षा गतिविधि / प्रयोग", "Classroom Activities & Demonstrations")}
                </CardTitle>
              </CardHeader>
              <CardContent className="space-y-3">
                {classroomActivities.map((act, idx) => (
                  <div
                    key={idx}
                    className="rounded-lg border border-hairline bg-surface-subtle/50 p-4 space-y-2"
                  >
                    <h3 className="text-sm font-bold text-ink">
                      {t(act?.title_hi ?? "", act?.title_en ?? "")}
                    </h3>
                    <p className="text-xs text-ink-secondary">
                      <strong>{t("आवश्यक सामग्री: ", "Materials: ")}</strong>
                      {t(act?.materials_hi ?? "", act?.materials_en ?? "")}
                    </p>
                    <p className="text-sm text-ink leading-relaxed">
                      {t(act?.steps_hi ?? "", act?.steps_en ?? "")}
                    </p>
                  </div>
                ))}
              </CardContent>
            </Card>
          )}

          {/* Differentiated Homework */}
          {homeworkItems.length > 0 && (
            <Card className="print-avoid-break">
              <CardHeader>
                <CardTitle className="text-base flex items-center gap-2">
                  <BookOpen className="h-4 w-4 text-indigo-ink" />
                  {t("स्तरीय गृहकार्य (Homework)", "Tiered Homework Assignments")}
                </CardTitle>
              </CardHeader>
              <CardContent className="space-y-2.5">
                {homeworkItems.map((hw, idx) => (
                  <div
                    key={idx}
                    className="flex flex-col sm:flex-row sm:items-start gap-2.5 rounded-lg border border-hairline p-3.5"
                  >
                    <Badge
                      variant={
                        hw?.level === "FOUNDATION"
                          ? "emerald"
                          : hw?.level === "BOARD"
                          ? "indigo"
                          : "amber"
                      }
                    >
                      {hw?.level === "FOUNDATION"
                        ? t("बुनियादी", "Foundation")
                        : hw?.level === "BOARD"
                        ? t("बोर्ड स्तर", "Board Level")
                        : t("चुनौती", "Challenge")}
                    </Badge>
                    <p className="text-sm text-ink leading-relaxed">
                      {t(hw?.task_hi ?? "", hw?.task_en ?? "")}
                    </p>
                  </div>
                ))}
              </CardContent>
            </Card>
          )}
        </>
        )
      ) : (
        <div className="space-y-6">
          {noteSections.length >= 2 && (
            <div className="no-print rounded-paper border border-hairline bg-surface p-3.5 shadow-subtle space-y-2">
              <div className="text-xs font-bold uppercase tracking-wider text-ink-muted">
                {t("सीधे अनुभाग पर जाएँ (Quick Jump)", "Jump to Section")}
              </div>
              <div className="flex flex-wrap gap-2">
                {noteSections.map((sec) => {
                  const isTranslation = sec.id.includes("translation");
                  const isExercises = sec.id.includes("exercises");
                  const label = lang === "EN" ? sec.heading_en : sec.heading_hi;
                  return (
                    <button
                      key={sec.id}
                      type="button"
                      onClick={() =>
                        document
                          .getElementById(`teacher-${sec.id}`)
                          ?.scrollIntoView({ behavior: "smooth", block: "start" })
                      }
                      className={cn(
                        "inline-flex items-center gap-1.5 rounded-full border px-3 py-1.5 text-xs font-semibold transition-colors",
                        isTranslation
                          ? "border-emerald-mastery/35 bg-emerald-soft text-emerald-ink hover:border-emerald-mastery"
                          : isExercises
                          ? "border-indigo-academic/35 bg-indigo-soft text-indigo-ink hover:border-indigo-academic"
                          : "border-hairline bg-surface-subtle text-ink-secondary hover:border-indigo-academic hover:text-indigo-ink"
                      )}
                    >
                      {isTranslation ? (
                        <Languages className="h-3.5 w-3.5 shrink-0" />
                      ) : isExercises ? (
                        <ClipboardCheck className="h-3.5 w-3.5 shrink-0" />
                      ) : (
                        <BookOpen className="h-3.5 w-3.5 shrink-0 opacity-75" />
                      )}
                      <span className="max-w-[230px] truncate">{label}</span>
                    </button>
                  );
                })}
              </div>
            </div>
          )}

          {/* Interactive Animated Concept Lab for Classroom Projector / Mobile Demo */}
          <InteractiveConceptSim chapterId={chapter.id} />

          {noteSections.map((sec) => (
            <Card
              key={sec.id}
              id={`teacher-${sec.id}`}
              padding="lg"
              className="space-y-5 scroll-mt-24 min-w-0 overflow-x-clip"
            >
              <div className="border-b border-hairline pb-3.5">
                <h2 className="text-lg sm:text-xl font-bold text-ink leading-snug">
                  <BiText hi={sec.heading_hi} en={sec.heading_en} />
                </h2>
              </div>

              {(sec.analogy_hi || sec.analogy_en) && (
                <div className="rounded-paper border border-amber-warm/30 bg-surface-warm p-4 space-y-1.5">
                  <div className="flex items-center gap-2 text-xs font-bold uppercase tracking-wider text-amber-ink">
                    <Lightbulb className="h-4 w-4 shrink-0" />
                    <span>{t("सरल कक्षा उदाहरण", "Classroom Context & Analogy")}</span>
                  </div>
                  <MathMarkdown
                    content={lang === "EN" ? sec.analogy_en : sec.analogy_hi}
                    className="text-sm sm:text-[15px]"
                  />
                </div>
              )}

              {sec.visual_diagram && (
                <BilingualDiagramRenderer spec={sec.visual_diagram} />
              )}

              <div className="space-y-3 min-w-0 max-w-full overflow-x-clip">
                {lang === "BOTH" ? (
                  <>
                    <MathMarkdown content={sec.concept_md_hi} />
                    <div className="pt-3 border-t border-hairline text-ink-secondary">
                      <MathMarkdown content={sec.concept_md_en} />
                    </div>
                  </>
                ) : (
                  <MathMarkdown
                    content={lang === "EN" ? sec.concept_md_en : sec.concept_md_hi}
                  />
                )}
              </div>

              {sec.glossary_terms && sec.glossary_terms.length > 0 && (
                <div className="rounded-lg border border-hairline bg-surface-subtle p-3.5 space-y-2">
                  <div className="text-xs font-bold uppercase tracking-wider text-ink-muted">
                    {t("प्रमुख शब्दावली (Glossary)", "Key Glossary Terms")}
                  </div>
                  <div className="grid grid-cols-1 sm:grid-cols-2 gap-2.5">
                    {sec.glossary_terms.map((term, idx) => (
                      <div
                        key={idx}
                        className="rounded-md border border-hairline bg-surface p-2.5 text-xs space-y-1"
                      >
                        <div className="font-bold text-indigo-ink">
                          <BiText hi={term.term_hi} en={term.term_en} inline />
                          {term.pronunciation_hi ? ` (${term.pronunciation_hi})` : ""}
                        </div>
                        <div className="text-ink-secondary leading-relaxed">
                          {lang === "EN" ? term.definition_en : term.definition_hi}
                        </div>
                      </div>
                    ))}
                  </div>
                </div>
              )}

              {(sec.exam_tip_hi || sec.exam_tip_en) && (
                <div className="rounded-lg border border-indigo-academic/25 bg-indigo-soft px-4 py-3 flex items-start gap-2.5">
                  <Target className="h-4 w-4 text-indigo-ink shrink-0 mt-1" />
                  <div className="text-sm text-ink leading-relaxed">
                    <span className="font-bold text-indigo-ink mr-1.5">
                      {t("बोर्ड परीक्षा टिप:", "BSEB Exam Tip:")}
                    </span>
                    <MathMarkdown
                      inline
                      content={
                        lang === "EN"
                          ? sec.exam_tip_en
                          : lang === "HI"
                          ? sec.exam_tip_hi
                          : `${sec.exam_tip_hi} — ${sec.exam_tip_en}`
                      }
                    />
                  </div>
                </div>
              )}
            </Card>
          ))}
        </div>
      )}
    </article>
  );
}
