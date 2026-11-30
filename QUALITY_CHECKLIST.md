# Students of Bihar (Class 9–12) — 10/10 BSEB Quality Education Checklist

> **Mission:** Every minute a rural Bihar student or government school teacher spends on this portal must build **genuine conceptual mastery** and directly reflect in **Bihar School Examination Board (BSEB)** Annual Board Exam marks — never shallow summaries, never rote shortcuts without understanding, and never unaligned off-syllabus noise.

All Student Study Notes, Interactive Play-Labs, Practice/Exam Question Pools, and Teacher Lesson Plans MUST pass every **Hard Gate** below and score at least **95 / 100** before release.

---

## Pillar 1 — Strict BSEB Syllabus & Annual Exam Blueprint Alignment (20 Marks)

1. **Official Textbook & Board Code Fidelity**
   - Every chapter maps 1:1 to the official BSEB / SCERT (BTBC) textbook and subject code (e.g., Class 10 Sanskrit SIL `105` — *पीयूषम् भाग-2* + *संस्कृत व्याकरण*; Class 10 English `113` — *Panorama Part-2*; Class 12 English — *Rainbow Part-2*).
   - Chapter numbers, Sanskrit/English titles, authors, sources (*उपनिषद्, पुराण, विदुरनीति, हितोपदेश, कर्णभारम्, काव्यमीमांसा*), and `bseb_weightage_marks` match BSEB exam weightage.
2. **Annual Board Paper Blueprint Alignment (e.g., BSEB Class 10 Sanskrit — 100 Marks)**
   - **Section A — Objective OMR (50 Marks):** 100 MCQs asked, student answers any 50 (roughly ~45% from *पीयूषम् भाग-2* textbook lines/facts/sources + ~55% from *संस्कृत व्याकरण* — संधि, समास, कारक-विभक्ति, उपसर्ग, प्रत्यय, लकार, धातु रूप, शब्द रूप).
   - **Section B — Subjective (50 Marks):**
     - **अपठित गद्यांश (Unseen Passage):** 13 Marks (Comprehension + एकपदेन + पूर्णवाक्येन + शीर्षक)
     - **संस्कृत पत्र-लेखन (Formal/Personal Letters):** 8 Marks (4 में से 2 पत्र, 4 + 4 अंक)
     - **अनुच्छेद-लेखन (7-Sentence Paragraph):** 7 Marks (7 सरल शुद्ध संस्कृत वाक्य)
     - **हिन्दी से संस्कृत अनुवाद:** 6 Marks (12 में से 6 वाक्य, कारक/लकार आधारित)
     - **लघु उत्तरीय प्रश्न (Hindi Medium from *पीयूषम्-2*):** 16 Marks (16 में से 8 प्रश्न × 2 अंक — **नोट:** BSEB कक्षा 10 संस्कृत के 2-अंकीय प्रश्न-उत्तर हिंदी में लिखे जाते हैं)
3. **Authentic PYQ Tagging & Exact Marking Schemes**
   - High-frequency board questions carry accurate `exam_year_tag` labels (e.g., `BSEB 2021`, `BSEB 2023`, `BSEB 2024`).
   - Every `SHORT_2M` has a 2-step `marking_scheme_json` summing cleanly to **2 marks**; every `LONG_5M` has a 3–4-step `marking_scheme_json` summing cleanly to **5 marks** (or board rubric equivalents).

---

## Pillar 2 — Essence-Preserving "Zero-to-Topper" Student Pedagogy (25 Marks)

1. **Never Dilute the Subject's Literary, Cultural, or Scientific Essence**
   - Weak students need clarity, **NOT** stripped-down superficiality. Keep the living soul of each discipline intact:
     - **Sanskrit:** Every literary chapter MUST include:
       1. Key original Devanagari **श्लोक / गद्यांश**, **पदच्छेद / संधि-विच्छेद**, **अन्वय**, **शब्दार्थ** with pronunciation guides, **सरल हिंदी एवं अंग्रेज़ी भावार्थ**, **व्याकरणात्मक टिप्पणी**, and proud Bihar cultural links (*पाटलिपुत्र, मिथिला/विद्यापति, भीखनटोला*).
       2. **Complete Line-by-Line Hindi Translation (`sanX-sec5-translation`):** Sequential coverage of the entire textbook chapter (every verse and prose passage) with *पदच्छेद* and clear word-by-word meanings.
       3. **Complete Textbook Back-Exercise Solutions (`sanX-sec6-exercises`):** Every oral (*मौखिक*) and written (*लिखित*) exercise from *पीयूषम्* — *एकपदेन उत्तरत*, *पूर्णवाक्येन उत्तरत*, *रिक्तस्थानानि पूरयत*, and chapter grammar (*संधि, समास, प्रकृति-प्रत्यय, विलोम/पर्याय*) — accessible to both Students and Teachers.
     - **English / Hindi:** Original quotes/stanzas, Devanagari pronunciation bridges, word-by-word decoding, and 5-sentence Board Summary Formulas.
     - **Mathematics & Science:** Intuitive derivation steps, crisp `KaTeX` formulas, SI units, ray/circuit/process diagrams, and real numerical worked examples.
2. **Mandatory Bilingual Visual Chapter Anatomy (`chapter_notes`)**
   - **30-Second Mindmap (`mindmap_json`):** Central topic node + 4 color-coded `#RRGGBB` branches enabling rapid exam-morning recall.
   - **At Least 4 Bite-Sized Visual Sections (`sections_json`):**
     - `analogy_hi/en`: Relatable everyday Bihar life analogy before technical jargon.
     - `visual_diagram`: Validated declarative diagram (`TIMELINE`, `FLOWCHART`, `COMPARISON_TABLE`, `SVG_DIAGRAM`, or `FORMULA_CARD`).
     - `concept_md_hi/en`: Deep, clean Markdown explanation without walls of unbroken text.
     - `exam_tip_hi/en`: Direct mark-scoring insight.
     - `glossary_terms`: Key terms with `pronunciation_hi` and crisp bilingual definitions.
     - `quick_check`: Self-test micro question + instant reveal answer.
   - **Board Capsule (`board_capsule_json`):** High-yield `key_dates_or_facts`, authentic `common_bseb_mistakes` (e.g., Visarga `ः`, Halant `्`, confusing Upanishad/Purana sources, Kartri/Karma vibhakti traps), and `high_yield_pyq_topics`.

---

## Pillar 3 — Interactive "Play-to-Learn" & Fair Assessment Design (20 Marks)

1. **Complete 4-Stage Guided Mastery Coverage (`Read -> Play -> Quiz -> Subjective`)**
   - Every published chapter provides rich items across all 4 stages so students experience genuine active learning:
     - **Stage 2 — Play & Vocabulary Labs:** Minimum **2 `FLASHCARD`**, **1 `MATCH_PAIRS`** (4–5 authentic pairs), **2 `SENTENCE_BUILDER`** (ordered token assembly with realistic distractors and `grammar_formula` + `pronunciation_hi`), and **1 `SCENARIO_LAB`** (contextual choice lab).
     - **Stage 3 — Tiered Board Quiz Pool (`MCQ`):** Minimum **6 `PRACTICE` MCQs** stratified across `FOUNDATION` (confidence builder, >= 2), `BOARD` (exact BSEB OMR standard, >= 3), and `TOPPER` (analytical/multi-step trap, >= 1), PLUS **2–3 unseen `EXAM_ONLY` MCQs** reserved exclusively for Teacher 6-digit Live/Scheduled classroom exams.
     - **Stage 4 — Subjective Exam Writer:** Minimum **1–2 `SHORT_2M`** + **1 `LONG_5M`** with bulleted `memory_cues_json` and step-by-step `marking_scheme_json`.
2. **Strict Anti-Bias & Anti-Spoiler Rules**
   - **Balanced MCQ Answer Keys:** Within every chapter's MCQs (and globally across a subject), `A`, `B`, `C`, and `D` must each appear cleanly (~25% each — e.g., in an 8-MCQ chapter, exact **2 A, 2 B, 2 C, 2 D**).
   - **Balanced Scenario Choices:** Rotate `SCENARIO_LAB.correct_choice_id` evenly across `c1`, `c2`, `c3`, and `c4` across chapters.
   - **Zero UI Spoilers:** All `SCENARIO_LAB` choice icons must use neutral academic icons (`FileText`, `PenTool`, `Sparkles`, `MessageSquare`, `List`, `Search`, `Type`). Never attach `CheckCircle2` or `ShieldCheck` solely to the correct option.
   - **Zero Positional Leaks:** Never write `"Option B"`, `"विकल्प C"`, etc., inside `clue_*` or `explanation_*`.
   - **Devanagari `SENTENCE_BUILDER` Parity:** Keep `tokens.join(' ') === correct_sentence` exact (never append a stray `।` to `correct_sentence` unless present on the last token), and ensure no distractor duplicates a valid token.

---

## Pillar 4 — World-Class 40-Minute Teacher Lesson Plans (15 Marks)

Every chapter MUST equip Bihar school teachers with a practical, zero-prep-overhead classroom guide (`lesson_plans`):

1. **Realistic 40-Minute Period Structure (`teaching_steps_json`)**
   - 2 periods for standard textbook chapters; 3 periods for dense grammar/writing/numerical chapters.
   - Each period defines `phase_hi/en`, `teacher_action_hi/en` (explicitly incorporating **सस्वर उच्चारण / मॉडल पठन**, blackboard breakdowns, and storytelling hooks), and `student_check_hi/en` (immediate cold-call comprehension check).
2. **Ready-to-Write Blackboard Box (`blackboard_points_json`)**
   - Structured bullet points teachers can copy straight onto the green/blackboard (shloka/author tables, sandhi/vibhakti formulas, key board dates).
3. **Zero-Cost Classroom Inclusion Activity (`classroom_activities_json`)**
   - Peer pair/group oral games requiring only chalk, slate/notebook, or flash-slips — specifically designed to engage shy first-generation learners alongside advanced students.
4. **3-Tier Differentiated Homework (`homework_json`)**
   - Distinct `FOUNDATION` (oral/copy + vocabulary consolidation), `BOARD` (authentic 2-mark / translation / OMR drill), and `CHALLENGE` (creative summary, anvaya, or essay extension).
5. **Authentic Classroom Misconceptions (`common_student_misconceptions_json`)**
   - Real errors Bihar students actually make (e.g., *अहिन्दी भाषी छात्र 'ः' विसर्ग को 'ह' न बोलकर 'अ' छोड़ देते हैं*, *कर्मकारक द्वितीया और सम्प्रदान चतुर्थी में भ्रम*) paired with crisp teacher corrections.

---

## Pillar 5 — Technical, Schema, Security & Audience Hygiene Hard Gates (10 Marks — Zero Tolerance)

Every item below is a **blocking Hard Gate** (automatic fail if violated once):

1. **Valid JSONB & Idempotent SQL**
   - Every `$json$...$json$::jsonb` block parses cleanly with `JSON.parse()`.
   - Every SQL file is 100% idempotent via `ON CONFLICT (...) DO UPDATE SET ...`.
   - Single quotes inside regular SQL literals are properly escaped (`''`), never inside `$json$` JSON blocks.
2. **Globally Unique Deterministic UUIDs**
   - Each migration uses a dedicated namespace prefix (e.g., `10000008-*`, `10000009-*`) verified against all prior migrations for zero UUID collisions.
3. **Strict Diagram Schema Pass (`validateBilingualDiagramSpec`)**
   - Every `visual_diagram` and `scene_diagram` strictly passes `validateBilingualDiagramSpec` in `src/lib/sanitize/content.ts`: `.strict()` field compliance, valid viewBox dimensions, safe `#RRGGBB` hex colors only, whitelisted SVG primitives (`line|arrow|rect|circle|ellipse|path|polygon|label`), zero scripts/URLs.
4. **KaTeX & Devanagari Safety**
   - Never place Devanagari script inside KaTeX math delimiters (`$...$` / `$$...$$`) or `board_capsule_json.important_formulas` (keep `important_formulas: []` for Sanskrit/language chapters; put Sanskrit grammar sutras and shloka tables in Markdown/`COMPARISON_TABLE`/`key_dates_or_facts`).
5. **Linguistic Precision**
   - Accurate Sanskrit orthography: proper **विसर्ग (`ः`)**, **हलन्त (`्`)**, **अनुस्वार (`ं`)**, **अवग्रह (`ऽ`)**, and correct Upanishad/Grantha citations.
   - Accurate English grammar, punctuation, and Hindi-English bilingual parity.
6. **Strict Audience & UI Hygiene**
   - Zero raw HTML tags (`<div>`, `<span>`, `<br>`, `<script>`, etc.) in notes, questions, or diagrams.
   - Zero raw Unicode emojis inside curriculum notes, questions, or lesson plans (the UI provides clean Lucide vector icons; the only approved exception is the Home footer heart per user request).
   - Zero internal/developer/infrastructure jargon (`Supabase`, `PostgreSQL`, `Google Drive`, `Gemini`, `Super Admin`, `API`, `JSON`, `e-Shikshakosh`, `migration`, `UUID`) in student/teacher copy.

---

## Pillar 6 — Mandatory Automated Verification & Live Deployment Gate (10 Marks)

1. **Automated Pre-Apply Audit Script**
   - Run verification against all new seed SQL files checking: `JSON.parse`, `validateBilingualDiagramSpec`, `CHOICE_ICON_MAP` icon validity, `SENTENCE_BUILDER` token parity, per-chapter & global `A/B/C/D` MCQ balance, `c1`–`c4` scenario balance, `marking_scheme_json` mark sums, UUID uniqueness across all migrations `003`–latest, zero raw HTML, zero raw emojis, zero KaTeX Devanagari violations, and zero developer jargon.
2. **Live Database & Preflight Check**
   - Dry-run and apply via `node scripts/apply-migrations.mjs --from <prefix>` and verify live row counts.
   - Run `node scripts/preflight-check.mjs`.
3. **Application Build & Static Checks**
   - Sync `supabase/ALL_MIGRATIONS_COMBINED.sql` and update verified metrics in `README.md`.
   - Pass `npm run typecheck && npm run lint && npm run build` with 0 errors and 0 warnings before pushing.

---

## Pre-Release Sign-Off Table

| Gate | Requirement | Status Criteria |
| :--- | :--- | :--- |
| **G1** | Official BSEB Syllabus & Marks Weightage Match | 100% textbook/grammar coverage + PYQ tags |
| **G2** | Subject Essence Preserved (Shlokas/Padachhed/Derivations) | Authentic primary texts + deep Hindi/English clarity |
| **G3** | Visuals, Analogy & Mindmap Completeness | 4+ validated visuals, 4+ analogies, 4-branch mindmap per chapter |
| **G4** | Full 4-Stage Practice + Unseen `EXAM_ONLY` Pool | Flashcards, Match, Builder, Scenario, Tiered MCQs, 2M/5M |
| **G5** | Answer Distribution Balance (`A/B/C/D` & `c1`–`c4`) | Equal ~25% split per chapter and globally; zero spoilers |
| **G6** | Teacher 40-Min Lesson Plans Complete | Periods, blackboard box, oral drill, misconceptions, 3-tier HW |
| **G7** | Hygiene, Security & KaTeX Safety | 0 HTML tags, 0 raw emojis, 0 dev jargon, 0 broken KaTeX |
| **G8** | Automated Audit + Live DB + `typecheck/lint/build` Pass | Exit code `0` on every verification command |
