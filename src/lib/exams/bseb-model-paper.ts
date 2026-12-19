import type {
  DifficultyTier,
  MarkingSchemeItem,
  MemoryCueItem,
  QuestionOption,
  QuestionRow,
} from "@/types/database";

// =============================================================================
// BSEB Class 10 Board Model Paper Catalog, Calibration & Grading Engine
// Calibrated so "80 Marks Here = 85+ Marks in BSEB Annual Exam"
// =============================================================================

export type ModelPaperMode = "FULL_BOARD" | "MINI_MOCK";

export type ModelPaperKey =
  | "class10-overall-mega"
  | "bseb-10-mil-hi"
  | "bseb-10-eng"
  | "bseb-10-sil-san"
  | "bseb-10-sil-nhi"
  | "bseb-10-mil-ur"
  | "bseb-10-sst"
  | "bseb-10-sci"
  | "bseb-10-math";

export type ModelPaperAccent = "indigo" | "amber" | "emerald" | "crimson";

export interface BsebOfficialPatternRow {
  id: string;
  level: "MATRIC_10" | "INTER_12";
  labelHi: string;
  labelEn: string;
  subjectsHi: string;
  subjectsEn: string;
  theoryMarks: number;
  practicalMarks: number;
  durationLabelHi: string;
  durationLabelEn: string;
  sectionAHi: string;
  sectionAEn: string;
  sectionBHi: string;
  sectionBEn: string;
}

/**
 * Official Bihar School Examination Board (BSEB) Model Paper Blueprints
 * for both Matric (Class 10) and Intermediate (Class 12) annual exams.
 * Includes the 2x internal choice policy (100->50, 80->40, 70->35) and
 * 15-minute cool-off question reading period.
 */
export const BSEB_OFFICIAL_MODEL_PATTERNS: readonly BsebOfficialPatternRow[] = [
  {
    id: "matric-100m",
    level: "MATRIC_10",
    labelHi: "मैट्रिक (कक्षा 10) — 100 अंक के पेपर",
    labelEn: "Matric (Class 10) — 100-Mark Theory Papers",
    subjectsHi: "गणित (110), हिन्दी (101), उर्दू (103), संस्कृत (105), अहिन्दी (106), अंग्रेज़ी (113)",
    subjectsEn: "Math (110), Hindi (101), Urdu (103), Sanskrit (105), Non-Hindi (106), English (113)",
    theoryMarks: 100,
    practicalMarks: 0,
    durationLabelHi: "3 घंटे 15 मिनट",
    durationLabelEn: "3h 15m (incl. 15m cool-off)",
    sectionAHi: "100 वस्तुनिष्ठ प्रश्न → कोई 50 हल करें (50 × 1 = 50 अंक, OMR)",
    sectionAEn: "100 MCQs offered → attempt any 50 (50 × 1 = 50M, OMR)",
    sectionBHi: "गणित: 30→15 लघु (2M) + 8→4 दीर्घ (5M) = 50M · भाषाएँ: गद्यांश, पाठ्यपुस्तक प्रश्न, निबंध/पत्र = 50M",
    sectionBEn: "Math: 30→15 Short (2M) + 8→4 Long (5M) = 50M · Languages: Passages, Q&A, Essay/Letter = 50M",
  },
  {
    id: "matric-80m",
    level: "MATRIC_10",
    labelHi: "मैट्रिक (कक्षा 10) — 80 अंक लिखित + 20 अंक प्रायोगिक/आंतरिक",
    labelEn: "Matric (Class 10) — 80M Theory + 20M Practical/Internal",
    subjectsHi: "विज्ञान (112), सामाजिक विज्ञान (111)",
    subjectsEn: "Science (112), Social Science (111)",
    theoryMarks: 80,
    practicalMarks: 20,
    durationLabelHi: "2 घंटे 45 मिनट",
    durationLabelEn: "2h 45m (incl. 15m cool-off)",
    sectionAHi: "80 वस्तुनिष्ठ प्रश्न → कोई 40 हल करें (40 × 1 = 40 अंक, OMR)",
    sectionAEn: "80 MCQs offered → attempt any 40 (40 × 1 = 40M, OMR)",
    sectionBHi: "24→12 लघु (2M) व विषय-वार दीर्घ उत्तरीय (2× विकल्प) = 40M + 20M विद्यालय प्रायोगिक/आंतरिक",
    sectionBEn: "Subject-wise 2M Short & 4M/5M Long (2× choice) = 40M + 20M School Practical/Internal",
  },
  {
    id: "inter-100m",
    level: "INTER_12",
    labelHi: "इंटर (कक्षा 12) — 100 अंक के पेपर",
    labelEn: "Inter (Class 12) — 100-Mark Theory Papers",
    subjectsHi: "गणित, हिन्दी, अंग्रेज़ी, उर्दू, इतिहास, राजनीति विज्ञान, अर्थशास्त्र, लेखाशास्त्र, व्यवसाय अध्ययन",
    subjectsEn: "Math, Hindi, English, Urdu, History, Pol. Science, Economics, Accountancy, Business Studies",
    theoryMarks: 100,
    practicalMarks: 0,
    durationLabelHi: "3 घंटे 15 मिनट",
    durationLabelEn: "3h 15m (incl. 15m cool-off)",
    sectionAHi: "100 वस्तुनिष्ठ प्रश्न → कोई 50 हल करें (50 × 1 = 50 अंक, OMR)",
    sectionAEn: "100 MCQs offered → attempt any 50 (50 × 1 = 50M, OMR)",
    sectionBHi: "30→15 लघु उत्तरीय (2M = 30M) + 8→4 दीर्घ उत्तरीय (5M = 20M) = 50 अंक",
    sectionBEn: "30→15 Short Answer (2M = 30M) + 8→4 Long Answer (5M = 20M) = 50M",
  },
  {
    id: "inter-70m",
    level: "INTER_12",
    labelHi: "इंटर (कक्षा 12) — 70 अंक लिखित + 30 अंक प्रायोगिक",
    labelEn: "Inter (Class 12) — 70M Theory + 30M Practical Papers",
    subjectsHi: "भौतिकी (Physics), रसायन विज्ञान (Chemistry), जीव विज्ञान (Biology), भूगोल, मनोविज्ञान, गृह विज्ञान",
    subjectsEn: "Physics, Chemistry, Biology, Geography, Psychology, Home Science",
    theoryMarks: 70,
    practicalMarks: 30,
    durationLabelHi: "3 घंटे 15 मिनट",
    durationLabelEn: "3h 15m (incl. 15m cool-off)",
    sectionAHi: "70 वस्तुनिष्ठ प्रश्न → कोई 35 हल करें (35 × 1 = 35 अंक, OMR)",
    sectionAEn: "70 MCQs offered → attempt any 35 (35 × 1 = 35M, OMR)",
    sectionBHi: "20→10 लघु उत्तरीय (2M = 20M) + 6→3 दीर्घ उत्तरीय (5M = 15M) = 35M + 30M प्रायोगिक",
    sectionBEn: "20→10 Short Answer (2M = 20M) + 6→3 Long Answer (5M = 15M) = 35M + 30M Practical",
  },
] as const;

export interface ModelPaperBlueprint {
  paperKey: ModelPaperKey;
  subjectId: string | null; // null for Overall Class 10 Grand Board Simulator
  bsebCode: string;
  titleHi: string;
  titleEn: string;
  shortTitleHi: string;
  shortTitleEn: string;
  subtitleHi: string;
  subtitleEn: string;
  accent: ModelPaperAccent;
  isMega?: boolean;
  isUrduScript?: boolean;
  fullBoard: {
    officialTotalMarks: number;
    internalMarks: number;
    omrMaxMarks: number;
    omrOfferTarget: number;
    subjectiveMaxMarks: number;
    short2mTarget: number;
    long5mTarget: number;
    durationMinutes: number;
  };
  miniMock: {
    omrMaxMarks: number;
    omrOfferTarget: number;
    subjectiveMaxMarks: number;
    short2mTarget: number;
    long5mTarget: number;
    durationMinutes: number;
  };
}

export const CORE_CLASS10_SUBJECT_IDS = [
  "bseb-10-mil-hi",
  "bseb-10-eng",
  "bseb-10-sil-san",
  "bseb-10-sil-nhi",
  "bseb-10-mil-ur",
  "bseb-10-sst",
  "bseb-10-sci",
  "bseb-10-math",
] as const;

export const BSEB_CLASS10_MODEL_PAPERS: readonly ModelPaperBlueprint[] = [
  {
    paperKey: "class10-overall-mega",
    subjectId: null,
    bsebCode: "ALL-10",
    titleHi: "कक्षा 10 संपूर्ण बिहार बोर्ड महा-मॉडल पेपर",
    titleEn: "Class 10 Overall BSEB Grand Board Simulator",
    shortTitleHi: "संपूर्ण बोर्ड महा-मॉक",
    shortTitleEn: "Overall Grand Board Mock",
    subtitleHi:
      "आपके सभी विषयों के उच्च-स्तरीय बोर्ड व टॉपर प्रश्नों का एकीकृत वार्षिक परीक्षा अभ्यास",
    subtitleEn:
      "Unified Bihar Board readiness test combining high-yield Board & Topper questions across all your Class 10 subjects",
    accent: "indigo",
    isMega: true,
    fullBoard: {
      officialTotalMarks: 100,
      internalMarks: 0,
      omrMaxMarks: 50,
      omrOfferTarget: 100,
      subjectiveMaxMarks: 50,
      short2mTarget: 15,
      long5mTarget: 4,
      durationMinutes: 195,
    },
    miniMock: {
      omrMaxMarks: 25,
      omrOfferTarget: 30,
      subjectiveMaxMarks: 14,
      short2mTarget: 2,
      long5mTarget: 2,
      durationMinutes: 45,
    },
  },
  {
    paperKey: "bseb-10-mil-hi",
    subjectId: "bseb-10-mil-hi",
    bsebCode: "101",
    titleHi: "हिन्दी (मातृभाषा — गोधूलि एवं वर्णिका)",
    titleEn: "Hindi (MIL — Godhuli & Varnika)",
    shortTitleHi: "हिन्दी (कोड 101)",
    shortTitleEn: "Hindi (Code 101)",
    subtitleHi: "100 अंक · 50M OMR वस्तुनिष्ठ + 50M विषयनिष्ठ (3 घंटे 15 मिनट)",
    subtitleEn: "100 Marks · 50M OMR Objective + 50M Subjective (3h 15m)",
    accent: "amber",
    fullBoard: {
      officialTotalMarks: 100,
      internalMarks: 0,
      omrMaxMarks: 50,
      omrOfferTarget: 100,
      subjectiveMaxMarks: 50,
      short2mTarget: 15,
      long5mTarget: 4,
      durationMinutes: 195,
    },
    miniMock: {
      omrMaxMarks: 25,
      omrOfferTarget: 30,
      subjectiveMaxMarks: 14,
      short2mTarget: 2,
      long5mTarget: 2,
      durationMinutes: 45,
    },
  },
  {
    paperKey: "bseb-10-eng",
    subjectId: "bseb-10-eng",
    bsebCode: "113",
    titleHi: "अंग्रेज़ी (अनिवार्य — Panorama Part II)",
    titleEn: "English (Compulsory — Panorama Part II)",
    shortTitleHi: "अंग्रेज़ी (कोड 113)",
    shortTitleEn: "English (Code 113)",
    subtitleHi: "100 अंक · 50M OMR वस्तुनिष्ठ + 50M विषयनिष्ठ (3 घंटे 15 मिनट)",
    subtitleEn: "100 Marks · 50M OMR Objective + 50M Subjective (3h 15m)",
    accent: "indigo",
    fullBoard: {
      officialTotalMarks: 100,
      internalMarks: 0,
      omrMaxMarks: 50,
      omrOfferTarget: 100,
      subjectiveMaxMarks: 50,
      short2mTarget: 15,
      long5mTarget: 4,
      durationMinutes: 195,
    },
    miniMock: {
      omrMaxMarks: 25,
      omrOfferTarget: 30,
      subjectiveMaxMarks: 14,
      short2mTarget: 2,
      long5mTarget: 2,
      durationMinutes: 45,
    },
  },
  {
    paperKey: "bseb-10-sil-san",
    subjectId: "bseb-10-sil-san",
    bsebCode: "105",
    titleHi: "संस्कृत (द्वितीय भाषा — पीयूषम् भाग-2)",
    titleEn: "Sanskrit (SIL — Piyusham Part II)",
    shortTitleHi: "संस्कृत (कोड 105)",
    shortTitleEn: "Sanskrit (Code 105)",
    subtitleHi: "100 अंक · 50M OMR (100→50) + 50M विषयनिष्ठ (3 घंटे 15 मिनट)",
    subtitleEn: "100 Marks · 50M OMR (100→50) + 50M Subjective (3h 15m)",
    accent: "amber",
    fullBoard: {
      officialTotalMarks: 100,
      internalMarks: 0,
      omrMaxMarks: 50,
      omrOfferTarget: 100,
      subjectiveMaxMarks: 50,
      short2mTarget: 15,
      long5mTarget: 4,
      durationMinutes: 195,
    },
    miniMock: {
      omrMaxMarks: 25,
      omrOfferTarget: 30,
      subjectiveMaxMarks: 14,
      short2mTarget: 2,
      long5mTarget: 2,
      durationMinutes: 45,
    },
  },
  {
    paperKey: "bseb-10-sil-nhi",
    subjectId: "bseb-10-sil-nhi",
    bsebCode: "106",
    titleHi: "अहिन्दी / राष्ट्रभाषा हिन्दी (द्वितीय भाषा — किसलय भाग-3)",
    titleEn: "Non-Hindi / Rashtrabhasha Hindi (SIL — Kislay Part III)",
    shortTitleHi: "अहिन्दी (कोड 106)",
    shortTitleEn: "Non-Hindi (Code 106)",
    subtitleHi: "100 अंक · 50M OMR (100→50) + 50M विषयनिष्ठ (3 घंटे 15 मिनट)",
    subtitleEn: "100 Marks · 50M OMR (100→50) + 50M Subjective (3h 15m)",
    accent: "amber",
    fullBoard: {
      officialTotalMarks: 100,
      internalMarks: 0,
      omrMaxMarks: 50,
      omrOfferTarget: 100,
      subjectiveMaxMarks: 50,
      short2mTarget: 15,
      long5mTarget: 4,
      durationMinutes: 195,
    },
    miniMock: {
      omrMaxMarks: 25,
      omrOfferTarget: 30,
      subjectiveMaxMarks: 14,
      short2mTarget: 2,
      long5mTarget: 2,
      durationMinutes: 45,
    },
  },
  {
    paperKey: "bseb-10-mil-ur",
    subjectId: "bseb-10-mil-ur",
    bsebCode: "103",
    titleHi: "उर्दू (मातृभाषा — दरख्शाँ हिस्सा-2)",
    titleEn: "Urdu (MIL — Darakhshan Part II)",
    shortTitleHi: "उर्दू (कोड 103)",
    shortTitleEn: "Urdu (Code 103)",
    subtitleHi: "100 अंक · 50M OMR वस्तुनिष्ठ + 50M विषयनिष्ठ (3 घंटे 15 मिनट)",
    subtitleEn: "100 Marks · 50M OMR Objective + 50M Subjective (3h 15m)",
    accent: "emerald",
    isUrduScript: true,
    fullBoard: {
      officialTotalMarks: 100,
      internalMarks: 0,
      omrMaxMarks: 50,
      omrOfferTarget: 100,
      subjectiveMaxMarks: 50,
      short2mTarget: 15,
      long5mTarget: 4,
      durationMinutes: 195,
    },
    miniMock: {
      omrMaxMarks: 25,
      omrOfferTarget: 30,
      subjectiveMaxMarks: 14,
      short2mTarget: 2,
      long5mTarget: 2,
      durationMinutes: 45,
    },
  },
  {
    paperKey: "bseb-10-sst",
    subjectId: "bseb-10-sst",
    bsebCode: "111",
    titleHi: "सामाजिक विज्ञान (इतिहास, भूगोल, नागरिक, अर्थशास्त्र व आपदा)",
    titleEn: "Social Science (History, Geography, Civics, Economics & DM)",
    shortTitleHi: "सामाजिक विज्ञान (कोड 111)",
    shortTitleEn: "Social Science (Code 111)",
    subtitleHi: "80 अंक लिखित · 40M OMR + 40M विषयनिष्ठ (+ 20M आंतरिक मूल्यांकन)",
    subtitleEn: "80 Marks Written · 40M OMR + 40M Subjective (+ 20M Internal)",
    accent: "amber",
    fullBoard: {
      officialTotalMarks: 80,
      internalMarks: 20,
      omrMaxMarks: 40,
      omrOfferTarget: 80,
      subjectiveMaxMarks: 40,
      short2mTarget: 10,
      long5mTarget: 4,
      durationMinutes: 165,
    },
    miniMock: {
      omrMaxMarks: 25,
      omrOfferTarget: 30,
      subjectiveMaxMarks: 14,
      short2mTarget: 2,
      long5mTarget: 2,
      durationMinutes: 45,
    },
  },
  {
    paperKey: "bseb-10-sci",
    subjectId: "bseb-10-sci",
    bsebCode: "112",
    titleHi: "विज्ञान (भौतिकी, रसायन एवं जीव विज्ञान)",
    titleEn: "Science (Physics, Chemistry & Biology)",
    shortTitleHi: "विज्ञान (कोड 112)",
    shortTitleEn: "Science (Code 112)",
    subtitleHi: "80 अंक लिखित · 40M OMR + 40M विषयनिष्ठ (+ 20M प्रायोगिक)",
    subtitleEn: "80 Marks Written · 40M OMR + 40M Subjective (+ 20M Practical)",
    accent: "emerald",
    fullBoard: {
      officialTotalMarks: 80,
      internalMarks: 20,
      omrMaxMarks: 40,
      omrOfferTarget: 80,
      subjectiveMaxMarks: 40,
      short2mTarget: 10,
      long5mTarget: 4,
      durationMinutes: 165,
    },
    miniMock: {
      omrMaxMarks: 25,
      omrOfferTarget: 30,
      subjectiveMaxMarks: 14,
      short2mTarget: 2,
      long5mTarget: 2,
      durationMinutes: 45,
    },
  },
  {
    paperKey: "bseb-10-math",
    subjectId: "bseb-10-math",
    bsebCode: "110",
    titleHi: "गणित (BSEB कक्षा 10)",
    titleEn: "Mathematics (BSEB Class 10)",
    shortTitleHi: "गणित (कोड 110)",
    shortTitleEn: "Mathematics (Code 110)",
    subtitleHi: "100 अंक · 50M OMR वस्तुनिष्ठ + 50M विषयनिष्ठ (3 घंटे 15 मिनट)",
    subtitleEn: "100 Marks · 50M OMR Objective + 50M Subjective (3h 15m)",
    accent: "indigo",
    fullBoard: {
      officialTotalMarks: 100,
      internalMarks: 0,
      omrMaxMarks: 50,
      omrOfferTarget: 100,
      subjectiveMaxMarks: 50,
      short2mTarget: 15,
      long5mTarget: 4,
      durationMinutes: 195,
    },
    miniMock: {
      omrMaxMarks: 25,
      omrOfferTarget: 30,
      subjectiveMaxMarks: 14,
      short2mTarget: 2,
      long5mTarget: 2,
      durationMinutes: 45,
    },
  },
];

const BLUEPRINT_MAP = new Map<string, ModelPaperBlueprint>(
  BSEB_CLASS10_MODEL_PAPERS.map((bp) => [bp.paperKey, bp])
);

export function isValidModelPaperKey(key: string): key is ModelPaperKey {
  return BLUEPRINT_MAP.has(key);
}

export function getModelPaperBlueprint(key: string): ModelPaperBlueprint | null {
  return BLUEPRINT_MAP.get(key) ?? null;
}

// =============================================================================
// API CONTRACT TYPES (SHARED BETWEEN SERVER ROUTES & CLIENT COMPONENTS)
// =============================================================================

export interface WeakChapterItem {
  chapterId: string;
  subjectId: string;
  subjectNameHi: string;
  subjectNameEn: string;
  chapterNo: number;
  titleHi: string;
  titleEn: string;
  accuracyPct: number;
  earned: number;
  possible: number;
}

export interface SavedModelPaperAttempt {
  id: string;
  paper_key: string;
  subject_id: string | null;
  mode: ModelPaperMode;
  total_marks: number;
  omr_score: number;
  omr_max: number;
  subjective_score: number;
  subjective_max: number;
  total_score: number;
  percentage: number;
  predicted_bseb_band: string;
  weak_chapters_json: WeakChapterItem[];
  duration_seconds: number;
  completed_at: string;
}

export interface ModelPaperCatalogItem {
  blueprint: ModelPaperBlueprint;
  enrolled: boolean;
  availableMcqCount: number;
  availableShort2mCount: number;
  availableLong5mCount: number;
  availableTotalQuestions: number;
  readyForFullBoard: boolean;
  readyForMiniMock: boolean;
  attemptsCount: number;
  bestPercentage: number | null;
  bestPredictedBand: PredictedBsebBand | null;
  lastAttemptAt: string | null;
}

export interface ModelPapersCatalogResponse {
  papers: ModelPaperCatalogItem[];
  recentAttempts: SavedModelPaperAttempt[];
  isGuestPreview: boolean;
  studentClassNum: number;
  overallBestPct: number | null;
}

export interface AssembledOmrQuestion {
  id: string;
  orderNo: number;
  subjectId: string;
  subjectNameHi: string;
  subjectNameEn: string;
  chapterId: string;
  chapterNo: number;
  chapterTitleHi: string;
  chapterTitleEn: string;
  difficultyTier: DifficultyTier;
  examYearTag: string | null;
  qHi: string;
  qEn: string;
  options: QuestionOption[];
}

export interface AssembledSubjectiveQuestion {
  id: string;
  orderNo: number;
  questionType: "SHORT_2M" | "LONG_5M";
  marks: number;
  subjectId: string;
  subjectNameHi: string;
  subjectNameEn: string;
  chapterId: string;
  chapterNo: number;
  chapterTitleHi: string;
  chapterTitleEn: string;
  difficultyTier: DifficultyTier;
  examYearTag: string | null;
  qHi: string;
  qEn: string;
  modelAnswerHi: string;
  modelAnswerEn: string;
  memoryCues: MemoryCueItem[];
  markingScheme: MarkingSchemeItem[];
}

export interface AssembledModelPaper {
  paperKey: ModelPaperKey;
  mode: ModelPaperMode;
  bsebCode: string;
  titleHi: string;
  titleEn: string;
  shortTitleHi: string;
  shortTitleEn: string;
  isUrduScript: boolean;
  isMega: boolean;
  durationMinutes: number;
  officialTotalMarks: number;
  internalMarks: number;
  actualTotalMarks: number;
  omrOfferedCount: number;
  omrAttemptLimit: number;
  omrMaxMarks: number;
  subjectiveMaxMarks: number;
  scaledNoticeHi: string | null;
  scaledNoticeEn: string | null;
  omrQuestions: AssembledOmrQuestion[];
  subjectiveQuestions: AssembledSubjectiveQuestion[];
  generatedAt: string;
}

export interface OmrGradedItem {
  questionId: string;
  orderNo: number;
  selectedOption: "A" | "B" | "C" | "D" | null;
  correctOption: "A" | "B" | "C" | "D" | null;
  isCorrect: boolean;
  counted: boolean;
  ignoredByCap: boolean;
  explanationHi: string | null;
  explanationEn: string | null;
}

export interface SubjectiveEvalInput {
  questionId: string;
  awardedMarks: number;
  checkedStepNos: number[];
}

export interface ModelPaperSubmitPayload {
  paperKey: ModelPaperKey;
  mode: ModelPaperMode;
  durationSeconds: number;
  omrAttemptLimit: number;
  omrQuestionIds: string[];
  omrAnswers: Record<string, "A" | "B" | "C" | "D">;
  subjectiveQuestionIds: string[];
  subjectiveEvals: SubjectiveEvalInput[];
}

export interface PredictedBsebBand {
  code: "STATE_TOPPER" | "BOARD_TOPPER" | "FIRST_DIV" | "BORDERLINE_FIRST" | "PASS_ZONE" | "NEEDS_REVISION";
  labelHi: string;
  labelEn: string;
  predictedRangeHi: string;
  predictedRangeEn: string;
  guidanceHi: string;
  guidanceEn: string;
  variant: "emerald" | "indigo" | "amber" | "crimson";
}

export interface ModelPaperSubmitResponse {
  paperKey: ModelPaperKey;
  mode: ModelPaperMode;
  omrScore: number;
  omrMax: number;
  omrAttempted: number;
  omrCounted: number;
  omrIgnoredByCap: number;
  omrCorrect: number;
  omrWrong: number;
  subjectiveScore: number;
  subjectiveMax: number;
  totalScore: number;
  totalMarks: number;
  percentage: number;
  predictedBand: PredictedBsebBand;
  omrReview: OmrGradedItem[];
  chapterBreakdown: WeakChapterItem[];
  weakChapters: WeakChapterItem[];
  saved: boolean;
  isGuestPreview: boolean;
  attemptId: string | null;
  completedAt: string;
}

// =============================================================================
// PREDICTED BSEB ANNUAL EXAM SCORE BAND ENGINE
// ("80 Marks Here = 85+ Marks in BSEB Annual Exam")
// =============================================================================

export function computePredictedBsebBand(percentage: number): PredictedBsebBand {
  const pct = Number.isFinite(percentage) ? Math.max(0, Math.min(100, percentage)) : 0;

  if (pct >= 85) {
    return {
      code: "STATE_TOPPER",
      labelHi: "90–96+ अंक (स्टेट टॉपर / विशेष योग्यता ज़ोन)",
      labelEn: "90–96+ Marks (State Topper / Distinction Zone)",
      predictedRangeHi: "90–96+ अंक",
      predictedRangeEn: "90–96+ Marks",
      guidanceHi:
        "असाधारण तैयारी! हमारे कठिन बोर्ड-स्तरीय पेपर में 85%+ स्कोर बिहार बोर्ड वार्षिक परीक्षा में 90+ अंकों की मजबूत गारंटी देता है।",
      guidanceEn:
        "Exceptional readiness! Scoring 85%+ on this higher-rigor simulator puts you firmly in the 90+ Distinction zone for the BSEB Annual Exam.",
      variant: "emerald",
    };
  }

  if (pct >= 80) {
    return {
      code: "BOARD_TOPPER",
      labelHi: "85–92+ अंक (प्रथम श्रेणी / बोर्ड टॉपर ज़ोन)",
      labelEn: "85–92+ Marks (First Division / Board Topper Zone)",
      predictedRangeHi: "85–92+ अंक",
      predictedRangeEn: "85–92+ Marks",
      guidanceHi:
        "शानदार प्रदर्शन! यहाँ 80%+ का अर्थ है कि आप बिहार बोर्ड की वार्षिक परीक्षा में आसानी से 85+ अंक अर्जित कर सकते हैं।",
      guidanceEn:
        "Outstanding work! Scoring 80%+ here is calibrated to translate to 85+ marks in the actual Bihar Board Annual Exam.",
      variant: "emerald",
    };
  }

  if (pct >= 65) {
    return {
      code: "FIRST_DIV",
      labelHi: "72–84 अंक (प्रथम श्रेणी — मजबूत तैयारी)",
      labelEn: "72–84 Marks (First Division — Strong Readiness)",
      predictedRangeHi: "72–84 अंक",
      predictedRangeEn: "72–84 Marks",
      guidanceHi:
        "आप प्रथम श्रेणी की ओर मजबूती से बढ़ रहे हैं। नीचे दिए गए कमज़ोर अध्यायों का दोहराव आपको 85+ ज़ोन में पहुँचा देगा।",
      guidanceEn:
        "Solid First Division trajectory. Revising the highlighted weak chapters below will push you straight into the 85+ topper zone.",
      variant: "indigo",
    };
  }

  if (pct >= 50) {
    return {
      code: "BORDERLINE_FIRST",
      labelHi: "58–71 अंक (द्वितीय / प्रथम श्रेणी सीमा)",
      labelEn: "58–71 Marks (Borderline First Division)",
      predictedRangeHi: "58–71 अंक",
      predictedRangeEn: "58–71 Marks",
      guidanceHi:
        "अच्छी शुरुआत है! OMR सटीकता बढ़ाने और 5-अंक के दीर्घ उत्तरों के मुख्य बिंदु याद करने से 15+ अंक आसानी से बढ़ेंगे।",
      guidanceEn:
        "Good foundation! Sharpening OMR accuracy and memorizing key 5-mark rubric points will quickly add 15+ marks.",
      variant: "amber",
    };
  }

  if (pct >= 33) {
    return {
      code: "PASS_ZONE",
      labelHi: "40–57 अंक (उत्तीर्ण ज़ोन — नियमित दोहराव आवश्यक)",
      labelEn: "40–57 Marks (Pass Zone — Focused Revision Needed)",
      predictedRangeHi: "40–57 अंक",
      predictedRangeEn: "40–57 Marks",
      guidanceHi:
        "आप उत्तीर्ण सीमा के भीतर हैं, लेकिन प्रथम श्रेणी के लिए कमज़ोर अध्यायों के नोट्स पढ़कर त्वरित मॉक दोबारा हल करें।",
      guidanceEn:
        "You are in the passing zone, but revising the chapter notes for weak chapters and retaking Express Mocks is essential for First Division.",
      variant: "amber",
    };
  }

  return {
    code: "NEEDS_REVISION",
    labelHi: "33 से कम (कमज़ोर अध्यायों का तुरंत अभ्यास करें)",
    labelEn: "Below 33 (Immediate Chapter Revision Needed)",
    predictedRangeHi: "33 से कम",
    predictedRangeEn: "Below 33",
    guidanceHi:
      "चिंता न करें — नीचे सूचीबद्ध अध्यायों के विज़ुअल नोट्स और बुनियादी अभ्यास से शुरू करें, फिर 45-मिनट मॉक आज़माएँ।",
    guidanceEn:
      "Do not worry — start by reading the visual notes and Foundation practice for the chapters listed below, then retake an Express Mock.",
    variant: "crimson",
  };
}

// =============================================================================
// CALIBRATED QUESTION SELECTION & GRACEFUL SCALING ENGINE
// =============================================================================

function createSeededRandom(seed: number): () => number {
  let state = seed >>> 0;
  return () => {
    state = (state + 0x6d2b79f5) | 0;
    let t = Math.imul(state ^ (state >>> 15), 1 | state);
    t = (t + Math.imul(t ^ (t >>> 7), 61 | t)) ^ t;
    return ((t ^ (t >>> 14)) >>> 0) / 4294967296;
  };
}

function shuffleWithRng<T>(items: readonly T[], rng: () => number): T[] {
  const arr = [...items];
  for (let i = arr.length - 1; i > 0; i -= 1) {
    const j = Math.floor(rng() * (i + 1));
    const tmp = arr[i];
    arr[i] = arr[j];
    arr[j] = tmp;
  }
  return arr;
}

/**
 * Computes exact, graceful OMR and Subjective target counts from the live DB pool
 * so a paper NEVER renders empty slots even for subjects with partial chapter seeding.
 */
export function computePaperTargets(params: {
  blueprint: ModelPaperBlueprint;
  mode: ModelPaperMode;
  availableMcqs: number;
  availableShort2m: number;
  availableLong5m: number;
}): {
  omrOfferCount: number;
  omrAttemptLimit: number;
  omrMaxMarks: number;
  short2mTarget: number;
  long5mTarget: number;
  subjectiveMaxCap: number;
  durationMinutes: number;
  isScaled: boolean;
} {
  const cfg =
    params.mode === "FULL_BOARD"
      ? params.blueprint.fullBoard
      : params.blueprint.miniMock;

  const omrOfferCount = Math.min(params.availableMcqs, cfg.omrOfferTarget);
  const omrAttemptLimit = Math.min(omrOfferCount, cfg.omrMaxMarks);
  const omrMaxMarks = omrAttemptLimit;

  const short2mTarget = Math.min(params.availableShort2m, cfg.short2mTarget);
  const long5mTarget = Math.min(params.availableLong5m, cfg.long5mTarget);

  const isScaled =
    params.mode === "FULL_BOARD" &&
    (omrMaxMarks < cfg.omrMaxMarks ||
      short2mTarget * 2 + long5mTarget * 5 < cfg.subjectiveMaxMarks);

  return {
    omrOfferCount,
    omrAttemptLimit,
    omrMaxMarks,
    short2mTarget,
    long5mTarget,
    subjectiveMaxCap: cfg.subjectiveMaxMarks,
    durationMinutes: cfg.durationMinutes,
    isScaled,
  };
}

/**
 * Picks up to `targetCount` MCQs with high-rigor Bihar Board calibration:
 * - Priority 1 (~38%): TOPPER tier (PYQ-tagged first)
 * - Priority 2 (~47%): BOARD tier (PYQ-tagged first)
 * - Priority 3 (~15%): FOUNDATION warmup (capped unless pool needs backfill)
 * Spreads selections evenly across chapters (and subjects for Mega Simulator) via round-robin.
 */
export function selectCalibratedMcqs(
  pool: readonly QuestionRow[],
  targetCount: number,
  seed: number = Date.now()
): QuestionRow[] {
  if (targetCount <= 0 || pool.length === 0) return [];
  if (pool.length <= targetCount) {
    return shuffleWithRng(pool, createSeededRandom(seed));
  }

  const rng = createSeededRandom(seed);

  const rankWeight = (q: QuestionRow): number => {
    const isPyq = Boolean(q.exam_year_tag && q.exam_year_tag.trim().length > 0);
    if (q.difficulty_tier === "TOPPER") return isPyq ? 0 : 1;
    if (q.difficulty_tier === "BOARD") return isPyq ? 2 : 3;
    return isPyq ? 4 : 5;
  };

  // Group by bucket: TOPPER, BOARD, FOUNDATION
  const topper = shuffleWithRng(
    pool.filter((q) => q.difficulty_tier === "TOPPER"),
    rng
  ).sort((a, b) => rankWeight(a) - rankWeight(b));
  const board = shuffleWithRng(
    pool.filter((q) => q.difficulty_tier === "BOARD"),
    rng
  ).sort((a, b) => rankWeight(a) - rankWeight(b));
  const foundation = shuffleWithRng(
    pool.filter((q) => q.difficulty_tier === "FOUNDATION"),
    rng
  ).sort((a, b) => rankWeight(a) - rankWeight(b));

  const roundRobinPick = (
    candidates: QuestionRow[],
    quota: number,
    alreadySelected: Set<string>
  ): QuestionRow[] => {
    if (quota <= 0 || candidates.length === 0) return [];
    const byChapter = new Map<string, QuestionRow[]>();
    for (const q of candidates) {
      if (alreadySelected.has(q.id)) continue;
      const key = `${q.subject_id}::${q.chapter_id}`;
      const list = byChapter.get(key) ?? [];
      list.push(q);
      byChapter.set(key, list);
    }

    const chapterKeys = shuffleWithRng(Array.from(byChapter.keys()), rng);
    const picked: QuestionRow[] = [];
    let progress = true;

    while (picked.length < quota && progress) {
      progress = false;
      for (const key of chapterKeys) {
        if (picked.length >= quota) break;
        const list = byChapter.get(key);
        if (list && list.length > 0) {
          const item = list.shift()!;
          alreadySelected.add(item.id);
          picked.push(item);
          progress = true;
        }
      }
    }
    return picked;
  };

  const selectedIds = new Set<string>();
  const topperQuota = Math.round(targetCount * 0.38);
  const boardQuota = Math.round(targetCount * 0.47);
  const foundationQuota = Math.max(0, targetCount - topperQuota - boardQuota);

  const chosen: QuestionRow[] = [];
  chosen.push(...roundRobinPick(topper, topperQuota, selectedIds));
  chosen.push(...roundRobinPick(board, boardQuota, selectedIds));
  chosen.push(...roundRobinPick(foundation, foundationQuota, selectedIds));

  // Backfill remainder prioritizing TOPPER -> BOARD -> FOUNDATION
  if (chosen.length < targetCount) {
    const remainingNeeded = targetCount - chosen.length;
    const backfillPool = [...topper, ...board, ...foundation].filter(
      (q) => !selectedIds.has(q.id)
    );
    chosen.push(...roundRobinPick(backfillPool, remainingNeeded, selectedIds));
  }

  // Final shuffle so difficulty tiers & chapters feel like an authentic board booklet
  return shuffleWithRng(chosen, rng);
}

/**
 * Picks calibrated SHORT_2M and LONG_5M subjective questions spread across chapters,
 * prioritizing PYQ-tagged & BOARD/TOPPER items, and gently filling up toward
 * `subjectiveMaxCap` if one type has fewer rows than target.
 */
export function selectCalibratedSubjectives(params: {
  short2mPool: readonly QuestionRow[];
  long5mPool: readonly QuestionRow[];
  short2mTarget: number;
  long5mTarget: number;
  subjectiveMaxCap: number;
  seed?: number;
}): QuestionRow[] {
  const rng = createSeededRandom(params.seed ?? Date.now() + 17);

  const prioritize = (arr: readonly QuestionRow[]): QuestionRow[] => {
    const shuffled = shuffleWithRng(arr, rng);
    return shuffled.sort((a, b) => {
      const aPyq = a.exam_year_tag ? 0 : 1;
      const bPyq = b.exam_year_tag ? 0 : 1;
      if (aPyq !== bPyq) return aPyq - bPyq;
      const tierScore = (t: DifficultyTier) =>
        t === "TOPPER" ? 0 : t === "BOARD" ? 1 : 2;
      return tierScore(a.difficulty_tier) - tierScore(b.difficulty_tier);
    });
  };

  const pickSpread = (
    candidates: QuestionRow[],
    count: number,
    usedIds: Set<string>
  ): QuestionRow[] => {
    if (count <= 0 || candidates.length === 0) return [];
    const byChapter = new Map<string, QuestionRow[]>();
    for (const q of candidates) {
      if (usedIds.has(q.id)) continue;
      const key = `${q.subject_id}::${q.chapter_id}`;
      const list = byChapter.get(key) ?? [];
      list.push(q);
      byChapter.set(key, list);
    }

    const keys = shuffleWithRng(Array.from(byChapter.keys()), rng);
    const out: QuestionRow[] = [];
    let moved = true;
    while (out.length < count && moved) {
      moved = false;
      for (const k of keys) {
        if (out.length >= count) break;
        const list = byChapter.get(k);
        if (list && list.length > 0) {
          const item = list.shift()!;
          usedIds.add(item.id);
          out.push(item);
          moved = true;
        }
      }
    }
    return out;
  };

  const usedIds = new Set<string>();
  const shortCandidates = prioritize(params.short2mPool);
  const longCandidates = prioritize(params.long5mPool);

  const selectedShort = pickSpread(shortCandidates, params.short2mTarget, usedIds);
  const selectedLong = pickSpread(longCandidates, params.long5mTarget, usedIds);

  let currentMarks = selectedShort.length * 2 + selectedLong.length * 5;

  // If short answers were fewer than target, gently add available 5M questions up to cap
  if (currentMarks + 5 <= params.subjectiveMaxCap) {
    const extraLongAllowed = Math.floor((params.subjectiveMaxCap - currentMarks) / 5);
    const extraLong = pickSpread(longCandidates, extraLongAllowed, usedIds);
    selectedLong.push(...extraLong);
    currentMarks += extraLong.length * 5;
  }

  // If long answers were fewer than target, gently add available 2M questions up to cap
  if (currentMarks + 2 <= params.subjectiveMaxCap) {
    const extraShortAllowed = Math.floor((params.subjectiveMaxCap - currentMarks) / 2);
    const extraShort = pickSpread(shortCandidates, extraShortAllowed, usedIds);
    selectedShort.push(...extraShort);
  }

  // Official BSEB order: Short Answer (2M) questions first, then Long Answer (5M) questions
  return [...selectedShort, ...selectedLong];
}

// =============================================================================
// OFFICIAL BSEB OMR GRADING WITH STRICT ATTEMPT CAP
// =============================================================================

export interface OmrGradeResult {
  omrScore: number;
  omrAttempted: number;
  omrCounted: number;
  omrIgnoredByCap: number;
  omrCorrect: number;
  omrWrong: number;
  review: OmrGradedItem[];
}

export function gradeOmrWithAttemptCap(params: {
  orderedQuestionIds: readonly string[];
  answers: Readonly<Record<string, "A" | "B" | "C" | "D" | undefined>>;
  questionMeta: ReadonlyMap<
    string,
    {
      correctOption: "A" | "B" | "C" | "D" | null;
      explanationHi: string | null;
      explanationEn: string | null;
    }
  >;
  attemptLimit: number;
}): OmrGradeResult {
  const safeLimit = Math.max(0, Math.floor(params.attemptLimit));
  let attempted = 0;
  let counted = 0;
  let ignoredByCap = 0;
  let correct = 0;
  let wrong = 0;

  const review: OmrGradedItem[] = [];

  params.orderedQuestionIds.forEach((qid, idx) => {
    const chosen = params.answers[qid] ?? null;
    const meta = params.questionMeta.get(qid);
    const correctOption = meta?.correctOption ?? null;

    if (!chosen) {
      review.push({
        questionId: qid,
        orderNo: idx + 1,
        selectedOption: null,
        correctOption,
        isCorrect: false,
        counted: false,
        ignoredByCap: false,
        explanationHi: meta?.explanationHi ?? null,
        explanationEn: meta?.explanationEn ?? null,
      });
      return;
    }

    attempted += 1;
    const withinCap = counted < safeLimit;
    const isCorrect = Boolean(correctOption && chosen === correctOption);

    if (withinCap) {
      counted += 1;
      if (isCorrect) {
        correct += 1;
      } else {
        wrong += 1;
      }
    } else {
      ignoredByCap += 1;
    }

    review.push({
      questionId: qid,
      orderNo: idx + 1,
      selectedOption: chosen,
      correctOption,
      isCorrect,
      counted: withinCap,
      ignoredByCap: !withinCap,
      explanationHi: meta?.explanationHi ?? null,
      explanationEn: meta?.explanationEn ?? null,
    });
  });

  return {
    omrScore: correct,
    omrAttempted: attempted,
    omrCounted: counted,
    omrIgnoredByCap: ignoredByCap,
    omrCorrect: correct,
    omrWrong: wrong,
    review,
  };
}
