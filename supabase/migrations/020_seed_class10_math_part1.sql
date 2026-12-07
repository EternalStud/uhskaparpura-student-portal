-- =============================================================================
-- Students of Bihar (9-12) — BSEB Class 10 Mathematics (Code 110) — Part 1 (Ch 1–8)
-- Subject ID: bseb-10-math (BSEB Code 110)
-- Covers: Real Numbers, Polynomials, Pair of Linear Equations, Quadratic Equations (upgraded from 003),
--         Arithmetic Progressions, Triangles, Coordinate Geometry, Introduction to Trigonometry
--         (8 Chapters, 8 Lesson Plans, 160 Questions: 128 PRACTICE + 32 EXAM_ONLY)
-- Deterministic UUID Namespace: 10000020-0001..0008-4000-8000-0000000000XX
-- Preserves ALL 9 existing Ch 4 UUIDs 10000000-0020-4000-8000-000000000001..0009 via ON CONFLICT DO UPDATE
-- 100% Idempotent (ON CONFLICT DO UPDATE) · Verified against QUALITY_CHECKLIST.md
-- =============================================================================

-- -----------------------------------------------------------------------------
-- 1. CHAPTERS CATALOG UPSERT
-- -----------------------------------------------------------------------------

INSERT INTO public.chapters (
  id, subject_id, chapter_no, title_en, title_hi, summary_en, summary_hi, bseb_weightage_marks, estimated_mins, is_published
) VALUES
  ('bseb-10-math-ch1', 'bseb-10-math', 1, 'Real Numbers', 'वास्तविक संख्याएँ', 'Euclid''s division lemma & algorithm for HCF, Fundamental Theorem of Arithmetic, prime factorisation, irrationality proofs of sqrt(2), sqrt(3), sqrt(5), and terminating vs non-terminating recurring decimals.', 'यूक्लिड विभाजन प्रमेयिका व एल्गोरिथ्म द्वारा HCF, अंकगणित की आधारभूत प्रमेय, अभाज्य गुणनखंड, अपरिमेय संख्याओं की सिद्धि तथा सांत व असांत आवर्ती दशमलव प्रसार।', 10, 22, true),
  ('bseb-10-math-ch2', 'bseb-10-math', 2, 'Polynomials', 'बहुपद', 'Degree and types of polynomials, geometrical meaning of zeroes, relationship between zeroes and coefficients of quadratic and cubic polynomials, and division algorithm for polynomials.', 'बहुपद की घात व प्रकार, शून्यकों का ज्यामितीय अर्थ, द्विघात एवं त्रिघात बहुपद के शून्यकों व गुणांकों में संबंध तथा बहुपदों के लिए विभाजन एल्गोरिथ्म।', 8, 20, true),
  ('bseb-10-math-ch3', 'bseb-10-math', 3, 'Pair of Linear Equations in Two Variables', 'दो चर वाले रैखिक समीकरण युग्म', 'Consistency conditions via a1/a2, b1/b2, c1/c2, graphical method (BSEB 5-mark graph), substitution, elimination, cross-multiplication methods, reducible equations, and boat-stream/age/fraction word problems.', 'संगत व असंगत समीकरण युग्म की शर्तें (a1/a2, b1/b2, c1/c2), ग्राफीय विधि, प्रतिस्थापन, विलोपन, वज्र-गुणन विधि तथा नाव-धारा, आयु व भिन्न पर आधारित इबारती प्रश्न।', 10, 24, true),
  ('bseb-10-math-ch4', 'bseb-10-math', 4, 'Quadratic Equations', 'द्विघात समीकरण', 'Standard form ax^2+bx+c=0, factorisation, completing the square, Shridharacharya quadratic formula, discriminant D & nature of roots, and BSEB train/age/geometry word problems.', 'मानक रूप ax²+bx+c=0, गुणनखंड विधि, पूर्ण वर्ग विधि, श्रीधराचार्य द्विघाती सूत्र, विविक्तकर (D) व मूलों की प्रकृति तथा रेलगाड़ी/आयु/क्षेत्रफल के इबारती प्रश्न।', 12, 24, true),
  ('bseb-10-math-ch5', 'bseb-10-math', 5, 'Arithmetic Progressions', 'समांतर श्रेढ़ियाँ', 'Definition of AP, first term a and common difference d, nth term formula an = a + (n-1)d, nth term from end, sum of first n terms Sn, and real-world progression numericals.', 'समांतर श्रेढ़ी की परिभाषा, प्रथम पद (a) व सार्व अंतर (d), nवाँ पद an = a + (n-1)d, अंत से nवाँ पद, प्रथम n पदों का योगफल Sn तथा व्यावहारिक प्रश्न।', 8, 20, true),
  ('bseb-10-math-ch6', 'bseb-10-math', 6, 'Triangles', 'त्रिभुज', 'Similar vs congruent figures, Thales Theorem (Basic Proportionality Theorem) and converse, AA/SSS/SAS similarity criteria, ratio of areas of similar triangles, and Pythagoras Theorem with converse.', 'समरूप व सर्वांगसम आकृतियाँ, थेल्स प्रमेय (आधारभूत समानुपातिकता प्रमेय) एवं विलोम, AA/SSS/SAS समरूपता कसौटियाँ, समरूप त्रिभुजों के क्षेत्रफल का अनुपात तथा पाइथागोरस प्रमेय एवं विलोम।', 10, 24, true),
  ('bseb-10-math-ch7', 'bseb-10-math', 7, 'Coordinate Geometry', 'निर्देशांक ज्यामिति', 'Cartesian quadrants, abscissa & ordinate, distance formula, origin distance, internal section formula (m1:m2 and k:1), midpoint, centroid of a triangle, area of a triangle, and collinearity condition.', 'कार्तीय तल व चतुर्थांश, भुज एवं कोटि, दूरी सूत्र, मूल बिंदु से दूरी, विभाजन सूत्र, मध्यबिंदु, त्रिभुज का केंद्रक, त्रिभुज का क्षेत्रफल तथा संरेख होने की शर्त।', 10, 20, true),
  ('bseb-10-math-ch8', 'bseb-10-math', 8, 'Introduction to Trigonometry', 'त्रिकोणमिति का परिचय', 'Six trigonometric ratios (LAL/KKA & SOH-CAH-TOA), reciprocal & quotient relations, standard angles 0°-90° table, complementary angles (90°-theta), and the 3 fundamental identities with BSEB 5-mark proofs.', 'छह त्रिकोणमितीय अनुपात (लाल/कक्का), व्युत्क्रम संबंध, 0° से 90° की मानक कोण सारणी, पूरक कोण (90°−θ), तीन मूल सर्वसमिकाएँ तथा बिहार बोर्ड के 5-अंक सिद्ध करने वाले प्रश्न।', 14, 26, true)
ON CONFLICT (id) DO UPDATE SET
  subject_id           = EXCLUDED.subject_id,
  chapter_no           = EXCLUDED.chapter_no,
  title_en             = EXCLUDED.title_en,
  title_hi             = EXCLUDED.title_hi,
  summary_en           = EXCLUDED.summary_en,
  summary_hi           = EXCLUDED.summary_hi,
  bseb_weightage_marks = EXCLUDED.bseb_weightage_marks,
  estimated_mins       = EXCLUDED.estimated_mins,
  is_published         = EXCLUDED.is_published;

-- #############################################################################
-- CHAPTER 1: BSEB-10-MATH-CH1 — Real Numbers
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-math-ch1',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: वास्तविक संख्याएँ (Real Numbers)",
  "title_en": "30-Second Mindmap: Real Numbers",
  "read_time_seconds": 30,
  "central_node": {
    "id": "math1-root",
    "label_hi": "वास्तविक संख्याएँ (R)",
    "label_en": "Real Numbers (R)",
    "subtitle_hi": "परिमेय (Q) + अपरिमेय (I) · BSEB भार: 10 अंक",
    "subtitle_en": "Rational (Q) + Irrational (I) · BSEB Weightage: 10 Marks"
  },
  "branches": [
    {
      "id": "math1-b1",
      "label_hi": "1. यूक्लिड विभाजन प्रमेयिका",
      "label_en": "1. Euclid's Division Lemma",
      "color": "#1E3A8A",
      "formula_latex": "a = bq + r,\\; 0 \\le r < b",
      "children": [
        {
          "id": "math1-b1a",
          "label_hi": "भाज्य = भाजक × भागफल + शेषफल (a = bq + r)",
          "label_en": "Dividend = Divisor x Quotient + Remainder (a = bq + r)"
        },
        {
          "id": "math1-b1b",
          "label_hi": "HCF निकालने के लिए शेषफल r = 0 होने तक भाग दोहराएँ",
          "label_en": "Repeat division until remainder r = 0; last divisor is HCF"
        }
      ]
    },
    {
      "id": "math1-b2",
      "label_hi": "2. अंकगणित की आधारभूत प्रमेय",
      "label_en": "2. Fundamental Theorem of Arithmetic",
      "color": "#047857",
      "formula_latex": "\\text{HCF}(a,b) \\times \\text{LCM}(a,b) = a \\times b",
      "children": [
        {
          "id": "math1-b2a",
          "label_hi": "हर भाज्य संख्या अभाज्य संख्याओं का अद्वितीय गुणनफल है",
          "label_en": "Every composite number has a unique prime factorisation"
        },
        {
          "id": "math1-b2b",
          "label_hi": "HCF = उभयनिष्ठ की न्यूनतम घात | LCM = सभी की अधिकतम घात",
          "label_en": "HCF = smallest common powers | LCM = greatest powers of all primes"
        }
      ]
    },
    {
      "id": "math1-b3",
      "label_hi": "3. अपरिमेय संख्याएँ (Irrationals)",
      "label_en": "3. Irrational Numbers",
      "color": "#B91C1C",
      "children": [
        {
          "id": "math1-b3a",
          "label_hi": "विरोधाभास विधि: मान लें p/q परिमेय है (जहाँ p, q सह-अभाज्य)",
          "label_en": "Proof by contradiction: assume p/q is rational with coprime p, q"
        },
        {
          "id": "math1-b3b",
          "label_hi": "प्रमेय 1.3: यदि अभाज्य p, a² को विभाजित करे, तो p, a को भी करेगा",
          "label_en": "Theorem 1.3: If prime p divides a^2, then p divides a"
        }
      ]
    },
    {
      "id": "math1-b4",
      "label_hi": "4. सांत बनाम असांत आवर्ती दशमलव",
      "label_en": "4. Terminating vs Recurring Decimals",
      "color": "#B45309",
      "formula_latex": "q = 2^n \\cdot 5^m \\; (n, m \\ge 0)",
      "children": [
        {
          "id": "math1-b4a",
          "label_hi": "सरलतम रूप p/q में यदि हर q = 2^n × 5^m हो → सांत (Terminating)",
          "label_en": "In reduced p/q, if denominator q = 2^n x 5^m -> Terminating"
        },
        {
          "id": "math1-b4b",
          "label_hi": "यदि q में 2 और 5 के अलावा कोई अन्य अभाज्य गुणनखंड हो → असांत आवर्ती",
          "label_en": "If q has any prime factor other than 2 or 5 -> Non-terminating recurring"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "math1-sec1",
    "order": 1,
    "heading_hi": "1. यूक्लिड विभाजन प्रमेयिका और HCF निकालने का जादुई तरीका",
    "heading_en": "1. Euclid's Division Lemma & The Step-by-Step HCF Algorithm",
    "analogy_hi": "मान लीजिए मुजफ्फरपुर के लीची बागान में आपके पास $225$ टोकरियाँ हैं और एक टेम्पो में अधिकतम $135$ टोकरियाँ आती हैं। पहले फेरे के बाद $225 = 135 \\times 1 + 90$ टोकरियाँ बचती हैं। यही बचपन का भाग का नियम — **भाज्य = भाजक $\\times$ भागफल + शेषफल** — जब क्रमबद्ध रूप से लगाया जाता है तो महान यूनानी गणितज्ञ **यूक्लिड का विभाजन एल्गोरिथ्म** बन जाता है, जो बड़ी से बड़ी संख्याओं का म.स. (HCF) सेकंडों में निकाल देता है!",
    "analogy_en": "Imagine packing $225$ litchi baskets in a Muzaffarpur orchard into tempos that hold $135$ baskets each: $225 = 135 \\times 1 + 90$. Repeating this childhood division rule (Dividend = Divisor $\\times$ Quotient + Remainder) until the remainder hits $0$ is **Euclid's Division Algorithm** — the fastest way to compute the HCF of any two positive integers!",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "यूक्लिड विभाजन एल्गोरिथ्म: HCF(225, 135) = 45 का दृश्य प्रवाह",
      "title_en": "Euclid's Division Algorithm: Visual Trace of HCF(225, 135) = 45",
      "caption_hi": "हर चरण में पिछला भाजक नया भाज्य बनता है और शेषफल नया भाजक; r = 0 आते ही भाजक (45) ही HCF है।",
      "caption_en": "At each step, old divisor becomes new dividend and remainder becomes new divisor; when r = 0, divisor 45 is HCF.",
      "viewBox": "0 0 640 260",
      "elements": [
        {
          "kind": "rect",
          "x": 25,
          "y": 24,
          "width": 175,
          "height": 76,
          "rx": 10,
          "fill": "#EFF6FF",
          "stroke": "#1E3A8A",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 112,
          "y": 48,
          "text_hi": "चरण 1: r = 90 ≠ 0",
          "text_en": "Step 1: r = 90 ≠ 0",
          "fill": "#1E3A8A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 112,
          "y": 74,
          "text_hi": "225 = 135 × 1 + 90",
          "text_en": "225 = 135 × 1 + 90",
          "fill": "#0F172A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": false
        },
        {
          "kind": "arrow",
          "x1": 202,
          "y1": 62,
          "x2": 232,
          "y2": 62,
          "stroke": "#D97706",
          "strokeWidth": 2.5
        },
        {
          "kind": "rect",
          "x": 234,
          "y": 24,
          "width": 175,
          "height": 76,
          "rx": 10,
          "fill": "#FFFBEB",
          "stroke": "#D97706",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 321,
          "y": 48,
          "text_hi": "चरण 2: r = 45 ≠ 0",
          "text_en": "Step 2: r = 45 ≠ 0",
          "fill": "#B45309",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 321,
          "y": 74,
          "text_hi": "135 = 90 × 1 + 45",
          "text_en": "135 = 90 × 1 + 45",
          "fill": "#0F172A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": false
        },
        {
          "kind": "arrow",
          "x1": 411,
          "y1": 62,
          "x2": 441,
          "y2": 62,
          "stroke": "#059669",
          "strokeWidth": 2.5
        },
        {
          "kind": "rect",
          "x": 443,
          "y": 24,
          "width": 175,
          "height": 76,
          "rx": 10,
          "fill": "#ECFDF5",
          "stroke": "#059669",
          "strokeWidth": 2.5
        },
        {
          "kind": "label",
          "x": 530,
          "y": 48,
          "text_hi": "चरण 3: r = 0 (रुकें!)",
          "text_en": "Step 3: r = 0 (Stop!)",
          "fill": "#047857",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 530,
          "y": 74,
          "text_hi": "90 = 45 × 2 + 0",
          "text_en": "90 = 45 × 2 + 0",
          "fill": "#0F172A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": false
        },
        {
          "kind": "arrow",
          "x1": 530,
          "y1": 102,
          "x2": 530,
          "y2": 148,
          "stroke": "#059669",
          "strokeWidth": 2.5
        },
        {
          "kind": "rect",
          "x": 110,
          "y": 152,
          "width": 455,
          "height": 82,
          "rx": 12,
          "fill": "#F8FAFC",
          "stroke": "#1E3A8A",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 337,
          "y": 182,
          "text_hi": "अंतिम भाजक = 45  ⇒  HCF(225, 135) = 45",
          "text_en": "Final Divisor = 45  ⇒  HCF(225, 135) = 45",
          "fill": "#1E3A8A",
          "fontSize": 15,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 337,
          "y": 212,
          "text_hi": "प्रमेयिका शर्त: a = bq + r में शेषफल r सदैव 0 से (b − 1) तक होता है",
          "text_en": "Lemma Condition: In a = bq + r, remainder r always lies from 0 to (b - 1)",
          "fill": "#334155",
          "fontSize": 12,
          "anchor": "middle",
          "bold": false
        }
      ]
    },
    "concept_md_hi": "### यूक्लिड विभाजन प्रमेयिका (Euclid's Division Lemma — प्रमेय 1.1)\nदो धनात्मक पूर्णांक $a$ और $b$ दिए रहने पर, ऐसी अद्वितीय पूर्ण संख्याएँ $q$ और $r$ विद्यमान होती हैं कि:\n$$a = bq + r, \\qquad 0 \\le r < b$$\n- **$a$:** भाज्य (Dividend) | **$b$:** भाजक (Divisor) | **$q$:** भागफल (Quotient) | **$r$:** शेषफल (Remainder)।\n- ध्यान दें: शेषफल $r$ कभी ऋणात्मक नहीं हो सकता और हमेशा भाजक $b$ से छोटा होता है। उदाहरण: यदि $b = 4$, तो $r \\in \\{0, 1, 2, 3\\}$ ही हो सकता है!\n\n### यूक्लिड विभाजन एल्गोरिथ्म से HCF निकालना (BSEB 2-अंक का पक्का प्रश्न)\n**उदाहरण:** $867$ और $255$ का HCF ज्ञात करें:\n1. $867 > 255 \\implies 867 = 255 \\times 3 + 102$ (चूँकि $r = 102 \\neq 0$)\n2. $255 = 102 \\times 2 + 51$ (चूँकि $r = 51 \\neq 0$)\n3. $102 = 51 \\times 2 + 0$ (यहाँ शेषफल $r = 0$ आ गया!)\nअतः अंतिम भाजक **$51$** ही $\\text{HCF}(867, 255) = 51$ है।\n\n### विषम/सम पूर्णांक रूप सिद्ध करना\nकिसी भी धनात्मक विषम पूर्णांक को $6q+1, 6q+3$ या $6q+5$ के रूप में लिखा जा सकता है क्योंकि $b = 6$ लेने पर $r = 0, 1, 2, 3, 4, 5$ होते हैं — इनमें $6q, 6q+2, 6q+4$ संख्या $2$ से विभाज्य (सम) हैं, अतः विषम पूर्णांक केवल $6q+1, 6q+3, 6q+5$ ही होंगे।",
    "concept_md_en": "### Euclid's Division Lemma (Theorem 1.1)\nGiven any two positive integers $a$ and $b$, there exist unique whole numbers $q$ and $r$ satisfying:\n$$a = bq + r, \\qquad 0 \\le r < b$$\n- **$a$:** Dividend | **$b$:** Divisor | **$q$:** Quotient | **$r$:** Remainder.\n- Remainder $r$ is always non-negative and strictly less than $b$. For example, if $b = 4$, the only possible remainders are $0, 1, 2, 3$.\n\n### Computing HCF via Euclid's Division Algorithm (Guaranteed BSEB 2-Marker)\n**Example:** Find $\\text{HCF}(867, 255)$:\n1. $867 = 255 \\times 3 + 102$ ($r = 102 \\neq 0$)\n2. $255 = 102 \\times 2 + 51$ ($r = 51 \\neq 0$)\n3. $102 = 51 \\times 2 + 0$ ($r = 0$, stop!)\nHence the last non-zero divisor **$51$** gives $\\text{HCF}(867, 255) = 51$.\n\n### Proving Odd/Even Integer Forms\nTaking $b = 6$ gives $r \\in \\{0,1,2,3,4,5\\}$. Since $6q, 6q+2, 6q+4$ are divisible by $2$ (even), every positive odd integer must take the form $6q+1, 6q+3,$ or $6q+5$.",
    "exam_tip_hi": "OMR में अक्सर पूछा जाता है: यदि $a = bq + r$ में $a = 72, b = 9$ तो $r = ?$ ($0$), या यदि $b = 3$ तो $r$ के संभावित मान क्या होंगे ($0, 1, 2$) — हमेशा $0 \\le r < b$ की शर्त याद रखें!",
    "exam_tip_en": "BSEB OMR frequently tests the remainder range $0 \\le r < b$: for $b = 3$, only $r \\in \\{0, 1, 2\\}$ are valid (never $r = b$ or negative).",
    "glossary_terms": [
      {
        "term_hi": "प्रमेयिका (Lemma)",
        "term_en": "Lemma",
        "pronunciation_hi": "प्र-मे-यि-का",
        "definition_hi": "एक सिद्ध किया हुआ कथन जिसका उपयोग किसी अन्य कथन को सिद्ध करने में किया जाता है।",
        "definition_en": "A proven statement used as a stepping stone to prove another statement."
      },
      {
        "term_hi": "एल्गोरिथ्म (Algorithm)",
        "term_en": "Algorithm",
        "pronunciation_hi": "ऐल-गो-रिथ्म",
        "definition_hi": "किसी विशेष प्रकार की समस्या को हल करने के लिए सुपरिभाषित चरणों की श्रृंखला।",
        "definition_en": "A well-defined step-by-step procedure for solving a specific type of problem."
      }
    ],
    "quick_check": {
      "q_hi": "यदि यूक्लिड विभाजन प्रमेयिका $a = bq + r$ में $b = 5$ हो, तो शेषफल $r$ के कितने संभावित मान होंगे?",
      "q_en": "In $a = bq + r$ with $b = 5$, how many possible values can the remainder $r$ take?",
      "answer_hi": "**$5$ मान** ($r = 0, 1, 2, 3, 4$), क्योंकि $0 \\le r < 5$।",
      "answer_en": "**$5$ values** ($r = 0, 1, 2, 3, 4$), because $0 \\le r < 5$."
    }
  },
  {
    "id": "math1-sec2",
    "order": 2,
    "heading_hi": "2. अंकगणित की आधारभूत प्रमेय, अभाज्य गुणनखंड तथा HCF × LCM संबंध",
    "heading_en": "2. Fundamental Theorem of Arithmetic, Prime Factorisation & HCF x LCM Rule",
    "analogy_hi": "जैसे हर इंसान का **आधार कार्ड नंबर या फिंगरप्रिंट** अनोखा होता है, ठीक वैसे ही दुनिया की हर भाज्य संख्या (Composite Number) का अपना एक **अद्वितीय अभाज्य गुणनखंड (Unique Prime Fingerprint)** होता है! जैसे $140$ को आप किसी भी क्रम में तोड़ें, अंत में केवल $2^2 \\times 5 \\times 7$ ही मिलेगा।",
    "analogy_en": "Just as every person has a unique fingerprint, every composite number has a **unique prime factorisation** (ignoring order)! Break $140$ in any order and you will always land on $2^2 \\times 5 \\times 7$.",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "अभाज्य गुणनखंड से HCF और LCM निकालने की अचूक प्रक्रिया",
      "title_en": "Step-by-Step Pipeline to Compute HCF & LCM via Prime Factorisation",
      "direction": "TB",
      "steps": [
        {
          "id": "ft1",
          "label_hi": "चरण 1: प्रत्येक संख्या को अभाज्य घातों में लिखें",
          "label_en": "Step 1: Express each number as product of prime powers",
          "detail_hi": "उदाहरण: 96 = 2⁵ × 3¹ और 404 = 2² × 101¹",
          "detail_en": "Example: 96 = 2^5 x 3^1 and 404 = 2^2 x 101^1",
          "accent": "indigo"
        },
        {
          "id": "ft2",
          "label_hi": "चरण 2 (HCF): केवल उभयनिष्ठ अभाज्य गुणनखंड की सबसे छोटी घात लें",
          "label_en": "Step 2 (HCF): Multiply smallest powers of COMMON primes only",
          "detail_hi": "HCF(96, 404) = 2² = 4",
          "detail_en": "HCF(96, 404) = 2^2 = 4",
          "accent": "emerald"
        },
        {
          "id": "ft3",
          "label_hi": "चरण 3 (LCM): सभी शामिल अभाज्य गुणनखंडों की सबसे बड़ी घात लें",
          "label_en": "Step 3 (LCM): Multiply greatest powers of ALL involved primes",
          "detail_hi": "LCM(96, 404) = 2⁵ × 3¹ × 101¹ = 9696",
          "detail_en": "LCM(96, 404) = 2^5 x 3^1 x 101^1 = 9696",
          "accent": "amber"
        },
        {
          "id": "ft4",
          "label_hi": "चरण 4 (जाँच): दो संख्याओं के लिए HCF × LCM = a × b सत्यापित करें",
          "label_en": "Step 4 (Verify): For two numbers check HCF x LCM = a x b",
          "detail_hi": "4 × 9696 = 38784 तथा 96 × 404 = 38784 (सत्य!)",
          "detail_en": "4 x 9696 = 38784 and 96 x 404 = 38784 (Verified!)",
          "accent": "slate"
        }
      ],
      "edges": [
        {
          "from": "ft1",
          "to": "ft2"
        },
        {
          "from": "ft1",
          "to": "ft3"
        },
        {
          "from": "ft2",
          "to": "ft4"
        },
        {
          "from": "ft3",
          "to": "ft4"
        }
      ]
    },
    "concept_md_hi": "### अंकगणित की आधारभूत प्रमेय (प्रमेय 1.2)\nप्रत्येक भाज्य संख्या को अभाज्य संख्याओं के एक गुणनफल के रूप में व्यक्त (गुणनखंडित) किया जा सकता है, तथा यह गुणनखंडन अभाज्य गुणनखंडों के आने वाले क्रम के बिना **अद्वितीय** होता है।\n\n### दो संख्याओं का स्वर्ण संबंध\nकिन्हीं दो धनात्मक पूर्णांकों $a$ और $b$ के लिए:\n$$\\text{HCF}(a, b) \\times \\text{LCM}(a, b) = a \\times b$$\n> **सावधानी:** यह सूत्र **केवल दो संख्याओं** के लिए सत्य है; तीन संख्याओं ($a, b, c$) के लिए $\\text{HCF} \\times \\text{LCM} \\neq a \\times b \\times c$!\n\n### क्या $6^n$ या $4^n$ अंक $0$ पर समाप्त हो सकता है?\nकोई संख्या अंक $0$ पर तभी समाप्त होती है जब वह $10 = 2 \\times 5$ से विभाज्य हो — अर्थात् उसके अभाज्य गुणनखंड में **$2$ और $5$ दोनों** होने चाहिए।\n- $6^n = (2 \\times 3)^n = 2^n \\times 3^n$ में अभाज्य गुणनखंड $5$ नहीं है।\n- अंकगणित की आधारभूत प्रमेय की अद्वितीयता के कारण $6^n$ के गुणनखंड में $5$ कभी नहीं आ सकता।\n- अतः किसी भी प्राकृत संख्या $n$ के लिए $6^n$ अंक $0$ पर समाप्त नहीं हो सकता।\n\n### सह-अभाज्य (Co-prime) और सबसे छोटी संख्याएँ (BSEB OMR के हॉट सवाल)\n- सबसे छोटी **अभाज्य संख्या** $= 2$ (यह एकमात्र सम अभाज्य संख्या है)।\n- सबसे छोटी **भाज्य संख्या** $= 4$।\n- $\\text{HCF}(2, 4) = 2$ तथा $\\text{LCM}(2, 4) = 4$।\n- दो **लगातार संख्याओं** या दो **सह-अभाज्य संख्याओं** का HCF हमेशा **$1$** होता है।",
    "concept_md_en": "### Fundamental Theorem of Arithmetic (Theorem 1.2)\nEvery composite number can be expressed (factorised) as a product of primes, and this factorisation is **unique** apart from the order in which the prime factors occur.\n\n### Golden Relation for Two Positive Integers\nFor any two positive integers $a$ and $b$:\n$$\\text{HCF}(a, b) \\times \\text{LCM}(a, b) = a \\times b$$\n> **Caution:** This identity holds strictly for **two numbers**; in general, $\\text{HCF}(a,b,c) \\times \\text{LCM}(a,b,c) \\neq a \\times b \\times c$.\n\n### Can $6^n$ or $4^n$ Ever End with Digit $0$?\nA number ends in $0$ iff it is divisible by $10 = 2 \\times 5$, meaning its prime factorisation must contain **both $2$ and $5$**. Since $6^n = 2^n \\times 3^n$ lacks prime $5$, by uniqueness of prime factorisation, $6^n$ can never end with $0$ for any natural number $n$.\n\n### High-Frequency BSEB Number Facts\n- Smallest **prime number** $= 2$ (only even prime). Note: $1$ is neither prime nor composite!\n- Smallest **composite number** $= 4$. Their HCF is $2$ and product is $8$.\n- HCF of any two **consecutive integers** or **co-prime numbers** is always **$1$**.",
    "exam_tip_hi": "BSEB का सुपर-रिपीट सवाल: \"दो संख्याओं का HCF $= 27$ और LCM $= 162$ है। यदि एक संख्या $54$ हो तो दूसरी संख्या क्या होगी?\" सीधे लगाएँ: $b = \\frac{27 \\times 162}{54} = 81$!",
    "exam_tip_en": "Super-repeated BSEB problem: Given HCF, LCM, and one number $a$, compute the second number immediately using $b = \\frac{\\text{HCF} \\times \\text{LCM}}{a}$.",
    "glossary_terms": [
      {
        "term_hi": "भाज्य संख्या (Composite Number)",
        "term_en": "Composite Number",
        "pronunciation_hi": "भाज-य सं-ख्या",
        "definition_hi": "वह प्राकृत संख्या जिसके $2$ से अधिक गुणनखंड हों (जैसे $4, 6, 8, 9$)। संख्या $1$ न भाज्य है न अभाज्य।",
        "definition_en": "A natural number having more than two distinct factors (e.g. $4, 6, 8, 9$); $1$ is neither prime nor composite."
      },
      {
        "term_hi": "सह-अभाज्य संख्याएँ (Co-prime Numbers)",
        "term_en": "Co-prime Numbers",
        "pronunciation_hi": "सह-अ-भाज-य सं-ख्या-एँ",
        "definition_hi": "वे दो पूर्णांक जिनका महत्तम समापवर्तक (HCF) केवल $1$ हो (जैसे $8$ और $15$)।",
        "definition_en": "Two integers whose highest common factor (HCF) is $1$ (e.g., $8$ and $15$)."
      }
    ],
    "quick_check": {
      "q_hi": "सबसे छोटी अभाज्य संख्या और सबसे छोटी भाज्य संख्या का गुणनफल क्या होता है?",
      "q_en": "What is the product of the smallest prime number and the smallest composite number?",
      "answer_hi": "सबसे छोटी अभाज्य $= 2$ और सबसे छोटी भाज्य $= 4$, अतः गुणनफल $= 2 \\times 4 = 8$।",
      "answer_en": "Smallest prime $= 2$ and smallest composite $= 4$, so product $= 2 \\times 4 = 8$."
    }
  },
  {
    "id": "math1-sec3",
    "order": 3,
    "heading_hi": "3. अपरिमेय संख्याओं का पुनर्भ्रमण — विरोधाभास विधि (Proof by Contradiction)",
    "heading_en": "3. Revisiting Irrational Numbers — Proof by Contradiction Blueprint",
    "analogy_hi": "अदालत में जब कोई वकील किसी झूठे गवाह को पकड़ता है, तो पहले वह उसकी बात को **\"चलो मान लेते हैं कि तुम सच बोल रहे हो\"** कहकर आगे बढ़ाता है — और फिर उसी के बयान से दो आपस में टकराने वाले (विरोधाभासी) तथ्य निकालकर झूठ साबित कर देता है! $\\sqrt{2}, \\sqrt{3}, \\sqrt{5}$ को अपरिमेय सिद्ध करने की **विरोधाभास विधि** ठीक यही जासूसी कला है।",
    "analogy_en": "To prove a witness wrong in court, a sharp lawyer temporarily assumes their claim is true and derives an impossible contradiction! Proving $\\sqrt{2}, \\sqrt{3}, \\sqrt{5}$ irrational uses this exact **Proof by Contradiction** strategy.",
    "visual_diagram": {
      "type": "FORMULA_CARD",
      "title_hi": "अपरिमेयता सिद्धि के 4 स्वर्ण सूत्र एवं नियम",
      "title_en": "4 Golden Theorems & Rules for Irrationality Proofs",
      "formulas": [
        {
          "latex": "p \\mid a^2 \\implies p \\mid a",
          "meaning_hi": "प्रमेय 1.3: यदि कोई अभाज्य संख्या p, a² को विभाजित करती है, तो p, a को भी विभाजित करेगी",
          "meaning_en": "Theorem 1.3: If a prime p divides a^2, then p must also divide a",
          "example_hi": "यदि 3, p² को विभाजित करे ⇒ 3, p को विभाजित करेगा ⇒ p = 3c",
          "example_en": "If 3 divides p^2 -> 3 divides p -> write p = 3c"
        },
        {
          "latex": "\\sqrt{p} \\notin \\mathbb{Q} \\; (p \\text{ prime})",
          "meaning_hi": "किसी भी अभाज्य संख्या का वर्गमूल (√2, √3, √5, √7) हमेशा अपरिमेय होता है",
          "meaning_en": "Square root of any prime number (sqrt(2), sqrt(3), sqrt(5), sqrt(7)) is irrational",
          "example_hi": "√2, √3, √5 अपरिमेय हैं, जबकि √4 = 2 और √9 = 3 परिमेय हैं",
          "example_en": "sqrt(2), sqrt(3), sqrt(5) are irrational; sqrt(4) = 2 is rational"
        },
        {
          "latex": "r \\pm i \\notin \\mathbb{Q}, \\quad r \\cdot i \\notin \\mathbb{Q} \\; (r \\neq 0)",
          "meaning_hi": "एक शून्येतर परिमेय और एक अपरिमेय संख्या का योग, अंतर, गुणनफल व भागफल अपरिमेय होता है",
          "meaning_en": "Sum, difference, non-zero product, or quotient of a rational and irrational is irrational",
          "example_hi": "3 + 2√5, 5 - √3, 1/√2, 7√5 सभी अपरिमेय हैं",
          "example_en": "3 + 2sqrt(5), 5 - sqrt(3), 1/sqrt(2), 7sqrt(5) are all irrational"
        },
        {
          "latex": "(a + \\sqrt{b})(a - \\sqrt{b}) = a^2 - b \\in \\mathbb{Q}",
          "meaning_hi": "दो अपरिमेय संख्याओं का योग या गुणनफल कभी-कभी परिमेय भी हो सकता है!",
          "meaning_en": "Sum or product of two irrational numbers CAN sometimes be rational!",
          "example_hi": "(3 + √3)(3 - √3) = 9 - 3 = 6 (परिमेय!), √2 × √8 = √16 = 4 (परिमेय!)",
          "example_en": "(3 + sqrt(3))(3 - sqrt(3)) = 6 (Rational!), sqrt(2) x sqrt(8) = 4 (Rational!)"
        }
      ]
    },
    "concept_md_hi": "### $\\sqrt{2}$ एक अपरिमेय संख्या है — 5 आसान चरणों में सिद्ध करें (BSEB का सबसे प्रिय प्रश्न!)\n1. **विपरीत कल्पना:** मान लीजिए कि $\\sqrt{2}$ एक **परिमेय संख्या** है।\n2. **सह-अभाज्य रूप:** तब ऐसे दो सह-अभाज्य पूर्णांक $p$ और $q$ ($q \\neq 0$, $\\text{HCF}(p, q) = 1$) होंगे कि:\n$$\\sqrt{2} = \\frac{p}{q} \\implies p = \\sqrt{2}\\,q$$\n3. **दोनों पक्षों का वर्ग करने पर:**\n$$p^2 = 2q^2$$\nअतः $2$, संख्या $p^2$ को विभाजित करता है $\\implies$ प्रमेय 1.3 से $2$, संख्या $p$ को भी विभाजित करेगा।\n4. **प्रतिस्थापन:** माना $p = 2c$ (जहाँ $c$ कोई पूर्णांक है)। इसे $p^2 = 2q^2$ में रखने पर:\n$$(2c)^2 = 2q^2 \\implies 4c^2 = 2q^2 \\implies q^2 = 2c^2$$\nअतः $2$, $q^2$ को विभाजित करता है $\\implies$ $2$, $q$ को भी विभाजित करेगा।\n5. **विरोधाभास एवं निष्कर्ष:** इस प्रकार $p$ और $q$ दोनों का एक उभयनिष्ठ गुणनखंड **$2$** है। यह इस तथ्य का विरोधाभास है कि $p$ और $q$ सह-अभाज्य हैं। यह विरोधाभास हमारी गलत कल्पना के कारण उत्पन्न हुआ है। अतः **$\\sqrt{2}$ एक अपरिमेय संख्या है।** (इति सिद्धम्)\n\n### शॉर्टकट टाइप-2 प्रश्न: सिद्ध करें कि $3 + 2\\sqrt{5}$ अपरिमेय है\nमाना $3 + 2\\sqrt{5} = \\frac{p}{q}$ परिमेय है ($q \\neq 0$)।\n$$2\\sqrt{5} = \\frac{p}{q} - 3 = \\frac{p - 3q}{q} \\implies \\sqrt{5} = \\frac{p - 3q}{2q}$$\nचूँकि $p, q$ पूर्णांक हैं, दायाँ पक्ष $\\frac{p - 3q}{2q}$ परिमेय है, परंतु बायाँ पक्ष $\\sqrt{5}$ अपरिमेय है। यह असंभव (विरोधाभास) है। अतः $3 + 2\\sqrt{5}$ अपरिमेय है!",
    "concept_md_en": "### Classic Proof: $\\sqrt{2}$ is Irrational (5 Clean Steps for Full Board Marks)\n1. **Assume the contrary:** Suppose $\\sqrt{2}$ is a **rational number**.\n2. **Coprime representation:** Then there exist coprime integers $p, q$ ($q \\neq 0$, $\\text{HCF}(p, q) = 1$) such that $\\sqrt{2} = \\frac{p}{q} \\implies p = \\sqrt{2}\\,q$.\n3. **Square both sides:**\n$$p^2 = 2q^2$$\nThus $2$ divides $p^2$. By Theorem 1.3, $2$ also divides $p$.\n4. **Substitute $p = 2c$** (for some integer $c$) into $p^2 = 2q^2$:\n$$4c^2 = 2q^2 \\implies q^2 = 2c^2$$\nThus $2$ divides $q^2$, so $2$ also divides $q$.\n5. **Contradiction & Conclusion:** Hence $p$ and $q$ share a common factor $2$, contradicting that they are coprime. Therefore our assumption was wrong, and **$\\sqrt{2}$ is irrational**.\n\n### Type-2 Quick Proof: Show $3 + 2\\sqrt{5}$ is Irrational\nAssume $3 + 2\\sqrt{5} = \\frac{p}{q}$ ($p, q \\in \\mathbb{Z}, q \\neq 0$). Isolate $\\sqrt{5}$:\n$$\\sqrt{5} = \\frac{p - 3q}{2q}$$\nRHS is rational while LHS ($\\sqrt{5}$) is irrational — contradiction! Hence $3 + 2\\sqrt{5}$ is irrational.",
    "exam_tip_hi": "OMR का सबसे बड़ा जाल: **$\\pi$ (पाई) एक अपरिमेय संख्या है**, जबकि उसका लगभग मान **$\\frac{22}{7}$ एक परिमेय संख्या है**! हर साल BSEB यह प्रश्न पूछता है।",
    "exam_tip_en": "Biggest BSEB OMR trap: **$\\pi$ is IRRATIONAL**, whereas its approximation **$\\frac{22}{7}$ is RATIONAL**! Also check simplifications like $\\frac{\\sqrt{12}}{\\sqrt{3}} = \\sqrt{4} = 2$ (rational!).",
    "glossary_terms": [
      {
        "term_hi": "अपरिमेय संख्या (Irrational Number)",
        "term_en": "Irrational Number",
        "pronunciation_hi": "अ-प-रि-मे-य सं-ख्या",
        "definition_hi": "वह वास्तविक संख्या जिसे $\\frac{p}{q}$ ($p, q \\in \\mathbb{Z}, q \\neq 0$) के रूप में नहीं लिखा जा सकता; इसका दशमलव प्रसार असांत अनावर्ती होता है।",
        "definition_en": "A real number that cannot be written as $p/q$ ($p,q \\in \\mathbb{Z}, q \\neq 0$); its decimal expansion is non-terminating and non-repeating."
      },
      {
        "term_hi": "विरोधाभास विधि (Proof by Contradiction)",
        "term_en": "Proof by Contradiction",
        "pronunciation_hi": "वि-रो-धा-भास वि-धि",
        "definition_hi": "किसी कथन को सत्य सिद्ध करने के लिए उसके विपरीत मानकर तर्कसंगत विरोधाभास प्राप्त करने की विधि।",
        "definition_en": "A proof technique that assumes the opposite of what is to be proved and derives a logical contradiction."
      }
    ],
    "quick_check": {
      "q_hi": "क्या $(3 + \\sqrt{3})(3 - \\sqrt{3})$ परिमेय है या अपरिमेय?",
      "q_en": "Is $(3 + \\sqrt{3})(3 - \\sqrt{3})$ rational or irrational?",
      "answer_hi": "**परिमेय**, क्योंकि $(3 + \\sqrt{3})(3 - \\sqrt{3}) = 3^2 - (\\sqrt{3})^2 = 9 - 3 = 6$ है।",
      "answer_en": "**Rational**, because $(3 + \\sqrt{3})(3 - \\sqrt{3}) = 9 - 3 = 6$."
    }
  },
  {
    "id": "math1-sec4",
    "order": 4,
    "heading_hi": "4. परिमेय संख्याओं का दशमलव प्रसार — सांत (Terminating) बनाम असांत आवर्ती",
    "heading_en": "4. Decimal Expansions of Rational Numbers — Terminating vs Non-Terminating Recurring",
    "analogy_hi": "हमारी दशमलव प्रणाली का आधार **$10$** है, और $10$ के केवल दो ही अभाज्य दोस्त हैं: **$2$ और $5$** ($10 = 2 \\times 5$)! इसलिए किसी भिन्न $\\frac{p}{q}$ (सरलतम रूप में) के हर $q$ में यदि केवल $2$ या $5$ (या दोनों) हों, तो वह पूरी तरह कटकर **सांत दशमलव** बन जाती है; जैसे ही हर में $3, 7, 11$ जैसा कोई बाहरी मेहमान आया, भाग कभी खत्म नहीं होता (**असांत आवर्ती**)!",
    "analogy_en": "Our decimal system runs on base **$10 = 2 \\times 5$**. So in any reduced fraction $\\frac{p}{q}$, if the denominator $q$ is built purely from $2$s and $5$s ($2^n 5^m$), the division finishes cleanly (**Terminating**); the moment any outside prime like $3, 7, 11$ survives in $q$, the digits repeat forever (**Non-terminating recurring**)!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "बिना लंबी विभाजन किए दशमलव प्रसार की पहचान (प्रमेय 1.5, 1.6, 1.7)",
      "title_en": "Classifying Decimal Expansions Without Long Division (Theorems 1.5–1.7)",
      "headers_hi": [
        "भिन्न (p/q)",
        "सरलतम रूप व हर का अभाज्य गुणनखंड",
        "दशमलव प्रसार का प्रकार",
        "दशमलव स्थान / कारण"
      ],
      "headers_en": [
        "Fraction (p/q)",
        "Reduced Form & Denominator Primes",
        "Decimal Expansion Type",
        "Decimal Places / Reason"
      ],
      "rows": [
        {
          "cells_hi": [
            "13 / 3125",
            "13 / 5^5 (केवल 5 है)",
            "सांत (Terminating)",
            "5 दशमलव स्थान (0.00416)"
          ],
          "cells_en": [
            "13 / 3125",
            "13 / 5^5 (only 5s)",
            "Terminating",
            "5 decimal places (0.00416)"
          ]
        },
        {
          "cells_hi": [
            "17 / 8",
            "17 / 2^3 (केवल 2 है)",
            "सांत (Terminating)",
            "3 दशमलव स्थान (2.125)"
          ],
          "cells_en": [
            "17 / 8",
            "17 / 2^3 (only 2s)",
            "Terminating",
            "3 decimal places (2.125)"
          ]
        },
        {
          "cells_hi": [
            "6 / 15 (जाल प्रश्न!)",
            "2 / 5 (3 कट गया! हर = 5^1)",
            "सांत (Terminating)",
            "1 दशमलव स्थान (0.4) — पहले काटें!"
          ],
          "cells_en": [
            "6 / 15 (Trap!)",
            "2 / 5 (3 cancels! q = 5^1)",
            "Terminating",
            "1 decimal place (0.4) — reduce first!"
          ]
        },
        {
          "cells_hi": [
            "64 / 455",
            "64 / (5 × 7 × 13)",
            "असांत आवर्ती",
            "हर में 7 और 13 शामिल हैं"
          ],
          "cells_en": [
            "64 / 455",
            "64 / (5 x 7 x 13)",
            "Non-terminating recurring",
            "Denominator contains 7 and 13"
          ]
        },
        {
          "cells_hi": [
            "129 / (2^2 × 5^7 × 7^5)",
            "129 में 7 से भाग नहीं जाता",
            "असांत आवर्ती",
            "हर में अतिरिक्त अभाज्य 7^5 है"
          ],
          "cells_en": [
            "129 / (2^2 x 5^7 x 7^5)",
            "7 does not divide 129",
            "Non-terminating recurring",
            "Extra prime factor 7^5 in denominator"
          ]
        }
      ]
    },
    "concept_md_hi": "### तीन प्रमुख प्रमेय (प्रमेय 1.5, 1.6, 1.7)\n- **सांत दशमलव की शर्त:** किसी सरलतम परिमेय संख्या $\\frac{p}{q}$ (जहाँ $\\text{HCF}(p,q)=1$) का दशमलव प्रसार **सांत** होता है यदि और केवल यदि हर $q$ का अभाज्य गुणनखंड **$2^n \\cdot 5^m$** के रूप का हो (जहाँ $n, m$ ऋणेतर पूर्णांक हैं)।\n- **दशमलव के बाद कुल अंक कितने होंगे?** यदि $q = 2^n \\cdot 5^m$, तो दशमलव प्रसार ठीक **$\\max(n, m)$** अंकों के बाद समाप्त होगा!\n  - उदाहरण: $\\frac{23}{2^3 \\cdot 5^2}$ में $\\max(3, 2) = 3$ अंकों के बाद सांत होगा ($\\frac{23 \\times 5}{10^3} = 0.115$)।\n- **असांत आवर्ती (Non-Terminating Recurring):** यदि सरलतम रूप में हर $q$ में $2$ और $5$ के अतिरिक्त कोई अन्य अभाज्य गुणनखंड (जैसे $3, 7, 11$) हो, तो दशमलव प्रसार असांत आवर्ती होगा।\n\n### आवर्ती दशमलव को $p/q$ में बदलना (BSEB OMR सुपर ट्रिक)\n- **$0.\\overline{3}$ को $p/q$ में बदलें:** $x = 0.333... \\implies 10x = 3.333... \\implies 9x = 3 \\implies x = \\frac{3}{9} = \\frac{1}{3}$।\n- **$0.\\overline{23}$ को $p/q$ में बदलें:** $x = \\frac{23}{99}$।\n- **$2.\\overline{47}$ को $p/q$ में बदलें:** $2 + \\frac{47}{99} = \\frac{245}{99}$ (या $x = 2.4747... \\implies 99x = 245 \\implies x = \\frac{245}{99}$)।",
    "concept_md_en": "### Three Key Theorems (Theorems 1.5, 1.6, 1.7)\n- **Terminating Condition:** A reduced rational number $\\frac{p}{q}$ ($\\text{HCF}(p,q)=1$) has a **terminating decimal expansion** if and only if the prime factorisation of $q$ is of the form **$2^n \\cdot 5^m$** ($n, m \\ge 0$).\n- **Exact Decimal Places Rule:** When $q = 2^n \\cdot 5^m$, the decimal terminates after exactly **$\\max(n, m)$** decimal places! E.g., $\\frac{23}{2^3 \\cdot 5^2} = \\frac{115}{1000} = 0.115$ ($3$ places).\n- **Non-Terminating Recurring Condition:** If reduced $q$ contains any prime other than $2$ or $5$, the decimal expansion is non-terminating repeating.\n\n### Converting Bar Decimals to $p/q$ (BSEB Shortcut)\n- $0.\\overline{a} = \\frac{a}{9}$, $0.\\overline{ab} = \\frac{ab}{99}$, and $0.a\\overline{b} = \\frac{ab - a}{90}$.\n- Example: $0.\\overline{6} = \\frac{6}{9} = \\frac{2}{3}$, and $0.3\\overline{2} = \\frac{32 - 3}{90} = \\frac{29}{90}$.",
    "exam_tip_hi": "हमेशा पहले अंश और हर को काटकर **सरलतम रूप** बना लें! जैसे $\\frac{6}{15}$ को बिना काटे देखने पर हर $15 = 3 \\times 5$ असांत लगता है, पर काटने पर $\\frac{2}{5}$ बन जाता है जो **सांत** है!",
    "exam_tip_en": "ALWAYS cancel common factors first! $\\frac{6}{15}$ looks non-terminating because $15 = 3 \\times 5$, but simplifying gives $\\frac{2}{5}$, which is **terminating**!",
    "glossary_terms": [
      {
        "term_hi": "सांत दशमलव (Terminating Decimal)",
        "term_en": "Terminating Decimal",
        "pronunciation_hi": "सांत द-श-म-लव",
        "definition_hi": "ऐसा दशमलव प्रसार जो सीमित अंकों के बाद पूर्णतः समाप्त हो जाए (हर $q = 2^n 5^m$)।",
        "definition_en": "A decimal expansion that ends after a finite number of digits (denominator $q = 2^n 5^m$)."
      },
      {
        "term_hi": "असांत आवर्ती दशमलव",
        "term_en": "Non-Terminating Recurring Decimal",
        "pronunciation_hi": "अ-सांत आ-वर-ती द-श-म-लव",
        "definition_hi": "ऐसा दशमलव प्रसार जो समाप्त न हो बल्कि अंकों का एक निश्चित समूह बार-बार दोहराए (परिमेय संख्या)।",
        "definition_en": "A decimal expansion that never ends but repeats a fixed block of digits periodically (rational)."
      }
    ],
    "quick_check": {
      "q_hi": "परिमेय संख्या $\\frac{14587}{1250}$ का दशमलव प्रसार कितने दशमलव स्थानों के बाद सांत होगा?",
      "q_en": "After how many decimal places will $\\frac{14587}{1250}$ terminate?",
      "answer_hi": "हर $1250 = 2^1 \\times 5^4$ है; $\\max(1, 4) = 4$, अतः **$4$ दशमलव स्थानों** के बाद सांत होगा।",
      "answer_en": "Denominator $1250 = 2^1 \\times 5^4$; $\\max(1, 4) = 4$, so it terminates after **$4$ decimal places**."
    }
  },
  {
    "id": "math1-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (NCERT/SCERT बिहार) के संपूर्ण अभ्यास हल एवं प्रमुख संख्यात्मक उदाहरण",
    "heading_en": "5. Complete NCERT/SCERT Bihar Textbook Exercise Solutions & Key Numericals",
    "analogy_hi": "गणित केवल पढ़कर नहीं, बल्कि प्रश्नावली 1.1 से 1.4 तक के हर प्रतिनिधि प्रश्न को चरणबद्ध हल करके समझ में आता है। नीचे बिहार बोर्ड पाठ्यपुस्तक के सबसे महत्वपूर्ण अभ्यास प्रश्नों का सटीक हल दिया गया है।",
    "analogy_en": "True mastery in math comes from solving representative problems from Exercises 1.1 through 1.4 step by step. Here is the complete worked bank of key NCERT/SCERT Bihar textbook exercises.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "प्रश्नावली 1.1 – 1.4: प्रमुख अभ्यास प्रश्नों का त्वरित उत्तर-कोश",
      "title_en": "Exercises 1.1 – 1.4: Quick Worked Solution Matrix",
      "headers_hi": [
        "प्रश्नावली / प्रश्न",
        "प्रश्न का सार",
        "मुख्य विधि / सूत्र",
        "अंतिम उत्तर"
      ],
      "headers_en": [
        "Exercise / Q",
        "Problem Summary",
        "Core Method / Formula",
        "Final Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "Ex 1.1 Q1(i)",
            "HCF(135, 225) ज्ञात करें",
            "यूक्लिड विभाजन एल्गोरिथ्म",
            "HCF = 45"
          ],
          "cells_en": [
            "Ex 1.1 Q1(i)",
            "Find HCF(135, 225)",
            "Euclid's Division Algorithm",
            "HCF = 45"
          ]
        },
        {
          "cells_hi": [
            "Ex 1.1 Q1(ii)",
            "HCF(196, 38220) ज्ञात करें",
            "38220 = 196 × 195 + 0",
            "HCF = 196"
          ],
          "cells_en": [
            "Ex 1.1 Q1(ii)",
            "Find HCF(196, 38220)",
            "38220 = 196 x 195 + 0",
            "HCF = 196"
          ]
        },
        {
          "cells_hi": [
            "Ex 1.1 Q3",
            "616 जवान और 32 बैंड स्तंभ",
            "अधिकतम स्तंभ = HCF(616, 32)",
            "8 स्तंभ"
          ],
          "cells_en": [
            "Ex 1.1 Q3",
            "616 army members, 32 band",
            "Max columns = HCF(616, 32)",
            "8 columns"
          ]
        },
        {
          "cells_hi": [
            "Ex 1.2 Q4",
            "HCF(306, 657) = 9 तो LCM = ?",
            "LCM = (306 × 657) / 9",
            "LCM = 22338"
          ],
          "cells_en": [
            "Ex 1.2 Q4",
            "Given HCF(306, 657)=9, find LCM",
            "LCM = (306 x 657) / 9",
            "LCM = 22338"
          ]
        },
        {
          "cells_hi": [
            "Ex 1.2 Q7",
            "सोनिया (18 min), रवि (12 min) मिलन",
            "न्यूनतम समय = LCM(18, 12)",
            "36 मिनट बाद"
          ],
          "cells_en": [
            "Ex 1.2 Q7",
            "Sonia (18 min), Ravi (12 min)",
            "Next meeting = LCM(18, 12)",
            "After 36 minutes"
          ]
        },
        {
          "cells_hi": [
            "Ex 1.3 Q1",
            "सिद्ध करें √5 अपरिमेय है",
            "विरोधाभास विधि (p = 5c)",
            "सिद्ध (अपरिमेय)"
          ],
          "cells_en": [
            "Ex 1.3 Q1",
            "Prove sqrt(5) is irrational",
            "Proof by contradiction (p=5c)",
            "Proved irrational"
          ]
        }
      ]
    },
    "concept_md_hi": "### प्रमुख अभ्यास प्रश्नों के पूर्ण चरणबद्ध हल\n\n**1. प्रश्नावली 1.1 Q3 (परेड स्तंभ समस्या):** किसी परेड में $616$ सदस्यों वाली सेना की टुकड़ी को $32$ सदस्यों वाले आर्मी बैंड के पीछे मार्च करना है। स्तंभों की अधिकतम संख्या ज्ञात करें।\n- अधिकतम स्तंभों की संख्या $= \\text{HCF}(616, 32)$।\n- यूक्लिड एल्गोरिथ्म से: $616 = 32 \\times 19 + 8$ तथा $32 = 8 \\times 4 + 0$।\n- अतः स्तंभों की अधिकतम संख्या **$8$** है।\n\n**2. प्रश्नावली 1.2 Q3 (तीन संख्याओं का HCF व LCM):** $12, 15$ और $21$ का अभाज्य गुणनखंडन द्वारा HCF व LCM निकालें।\n- $12 = 2^2 \\times 3$, $15 = 3 \\times 5$, $21 = 3 \\times 7$।\n- उभयनिष्ठ गुणनखंड $= 3 \\implies \\text{HCF} = 3$।\n- $\\text{LCM} = 2^2 \\times 3 \\times 5 \\times 7 = 420$।\n\n**3. प्रश्नावली 1.2 Q4 (बोर्ड का सबसे महत्वपूर्ण प्रश्न):** दिया है $\\text{HCF}(306, 657) = 9$, तो $\\text{LCM}(306, 657)$ ज्ञात करें।\n$$\\text{LCM} = \\frac{306 \\times 657}{9} = 34 \\times 657 = 22338$$\n\n**4. प्रश्नावली 1.2 Q6 (भाज्य संख्या व्याख्या):** व्याख्या करें कि $7 \\times 11 \\times 13 + 13$ भाज्य संख्या क्यों है?\n$$7 \\times 11 \\times 13 + 13 = 13(7 \\times 11 + 1) = 13 \\times 78 = 13 \\times 2 \\times 3 \\times 13$$\nचूँकि इसके दो से अधिक गुणनखंड ($1, 2, 3, 13, \\dots$) हैं, यह एक **भाज्य संख्या** है।\n\n**5. प्रश्नावली 1.4 Q1(viii):** $\\frac{6}{15} = \\frac{2}{5}$ — हर में केवल $5^1$ है, अतः दशमलव प्रसार **सांत** ($0.4$) है।",
    "concept_md_en": "### Step-by-Step Worked Textbook Solutions\n\n**1. Ex 1.1 Q3 (Army Parade):** Find max columns for $616$ members behind a $32$-member band.\n- Required columns $= \\text{HCF}(616, 32)$. Euclid: $616 = 32 \\times 19 + 8$, $32 = 8 \\times 4 + 0 \\implies$ **8 columns**.\n\n**2. Ex 1.2 Q3:** Prime factorise $12 = 2^2 \\times 3$, $15 = 3 \\times 5$, $21 = 3 \\times 7$.\n- $\\text{HCF} = 3$; $\\text{LCM} = 2^2 \\times 3 \\times 5 \\times 7 = 420$.\n\n**3. Ex 1.2 Q4:** Given $\\text{HCF}(306, 657) = 9$, compute LCM:\n$$\\text{LCM}(306, 657) = \\frac{306 \\times 657}{9} = 34 \\times 657 = 22338$$\n\n**4. Ex 1.2 Q6:** Why is $7 \\times 11 \\times 13 + 13$ composite?\n$$7 \\times 11 \\times 13 + 13 = 13(77 + 1) = 13 \\times 78$$\nSince it is a product of integers greater than $1$ (more than two factors), it is **composite**.\n\n**5. Ex 1.4 Q1(viii):** Simplify $\\frac{6}{15} = \\frac{2}{5}$. Denominator is $5^1 = 2^0 \\cdot 5^1 \\implies$ **Terminating** ($0.4$).",
    "exam_tip_hi": "जब भी इबारती प्रश्न में **\"अधिकतम / बड़े से बड़ा\"** लिखा हो तो **HCF** निकालें, और जब **\"न्यूनतम / पुनः एक साथ कब मिलेंगे\"** लिखा हो तो **LCM** निकालें!",
    "exam_tip_en": "Word-problem compass: **\"Maximum / largest size\"** signals **HCF**, while **\"minimum / next time together\"** signals **LCM**!",
    "glossary_terms": [
      {
        "term_hi": "महत्तम समापवर्तक (HCF)",
        "term_en": "Highest Common Factor (HCF)",
        "pronunciation_hi": "म-हत-तम स-मा-प-वर-तक",
        "definition_hi": "दी गई संख्याओं को पूर्णतः विभाजित करने वाली सबसे बड़ी उभयनिष्ठ संख्या।",
        "definition_en": "The greatest positive integer that divides all given numbers without remainder."
      },
      {
        "term_hi": "लघुत्तम समापवर्त्य (LCM)",
        "term_en": "Least Common Multiple (LCM)",
        "pronunciation_hi": "ल-घुत-तम स-मा-प-वर-त्य",
        "definition_hi": "दी गई संख्याओं से पूर्णतः विभाजित होने वाली सबसे छोटी धनात्मक संख्या।",
        "definition_en": "The smallest positive integer that is a multiple of all given numbers."
      }
    ],
    "quick_check": {
      "q_hi": "यदि $\\text{HCF}(306, 657) = 9$ हो, तो $\\text{LCM}(306, 657)$ का मान क्या होगा?",
      "q_en": "If $\\text{HCF}(306, 657) = 9$, what is $\\text{LCM}(306, 657)$?",
      "answer_hi": "$\\frac{306 \\times 657}{9} = 34 \\times 657 = 22338$।",
      "answer_en": "$\\frac{306 \\times 657}{9} = 34 \\times 657 = 22338$."
    }
  },
  {
    "id": "math1-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड विगत वर्षों के प्रश्न (BSEB PYQ 2018–2025 मास्टर बैंक)",
    "heading_en": "6. Bihar Board Previous Years Questions (BSEB PYQ 2018–2025 Master Bank)",
    "analogy_hi": "बिहार बोर्ड मैट्रिक गणित में **वास्तविक संख्याएँ** सबसे उच्च स्कोरिंग अध्याय है — हर साल कम से कम $6$–$8$ OMR ऑब्जेक्टिव और $1$–$2$ लघु उत्तरीय प्रश्न सीधे इन्हीं 5 पैटर्न से आते हैं!",
    "analogy_en": "Real Numbers is one of the highest-return chapters in BSEB Matric Math: every single year $6$–$8$ OMR MCQs and $1$–$2$ subjective questions come directly from these exact 5 PYQ patterns!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB मैट्रिक PYQ (2018–2025) — बार-बार पूछे गए प्रश्न व सटीक हल",
      "title_en": "BSEB Matric PYQ (2018–2025) — Most Repeated Questions & Exact Solutions",
      "headers_hi": [
        "BSEB वर्ष",
        "पूछा गया प्रश्न",
        "प्रकार / अंक",
        "सटीक उत्तर व कुंजी"
      ],
      "headers_en": [
        "BSEB Year",
        "Question Asked",
        "Type / Marks",
        "Exact Answer & Key"
      ],
      "rows": [
        {
          "cells_hi": [
            "2019, 2022, 2024",
            "π (पाई) कैसी संख्या है?",
            "OMR (1M)",
            "अपरिमेय संख्या (जबकि 22/7 परिमेय है)"
          ],
          "cells_en": [
            "2019, 2022, 2024",
            "What type of number is pi?",
            "OMR (1M)",
            "Irrational (whereas 22/7 is rational)"
          ]
        },
        {
          "cells_hi": [
            "2020, 2023, 2025",
            "दो लगातार संख्याओं का HCF क्या होता है?",
            "OMR (1M)",
            "1 (सदैव सह-अभाज्य होती हैं)"
          ],
          "cells_en": [
            "2020, 2023, 2025",
            "HCF of two consecutive numbers?",
            "OMR (1M)",
            "1 (always co-prime)"
          ]
        },
        {
          "cells_hi": [
            "2021, 2024",
            "5005 के कितने अभाज्य गुणनखंड हैं?",
            "OMR (1M)",
            "4 (5 × 7 × 11 × 13)"
          ],
          "cells_en": [
            "2021, 2024",
            "How many prime factors does 5005 have?",
            "OMR (1M)",
            "4 (5 x 7 x 11 x 13)"
          ]
        },
        {
          "cells_hi": [
            "2022, 2024",
            "0.333... (0.3 bar) का p/q रूप क्या है?",
            "OMR / 2M",
            "1/3 (x = 3/9 = 1/3)"
          ],
          "cells_en": [
            "2022, 2024",
            "Express 0.333... (0.3 bar) as p/q",
            "OMR / 2M",
            "1/3 (x = 3/9 = 1/3)"
          ]
        },
        {
          "cells_hi": [
            "2018, 2021, 2023, 2025",
            "सिद्ध करें कि √3 (या √2 / √5) अपरिमेय है",
            "लघु (2M)",
            "विरोधाभास विधि: p² = 3q² ⇒ p, q का उभयनिष्ठ गुणनखंड 3"
          ],
          "cells_en": [
            "2018, 2021, 2023, 2025",
            "Prove sqrt(3) (or sqrt(2)/sqrt(5)) is irrational",
            "Short (2M)",
            "Contradiction: p^2 = 3q^2 => common factor 3"
          ]
        }
      ]
    },
    "concept_md_hi": "### BSEB परीक्षक की कॉपी-जाँच कसौटी (Examiner Marking Guide)\n1. **लघु उत्तरीय (2 अंक) — यूक्लिड एल्गोरिथ्म (BSEB 2020, 2023, 2025):**\n   - प्रश्न: *यूक्लिड विभाजन एल्गोरिथ्म से $135$ और $225$ का HCF निकालें।*\n   - परीक्षक $1$ अंक प्रत्येक सही $a = bq + r$ चरण पर और $1$ अंक अंतिम भाजक को स्पष्ट रूप से $\\text{HCF} = 45$ लिखने पर देते हैं।\n2. **लघु उत्तरीय (2 अंक) — आवर्ती दशमलव को भिन्न में बदलना (BSEB 2019, 2022, 2024):**\n   - प्रश्न: *$1.\\overline{8}$ को $\\frac{p}{q}$ के रूप में लिखें।*\n   - हल: माना $x = 1.888\\dots$ (समी. 1)। दोनों ओर $10$ से गुणा करने पर $10x = 18.888\\dots$ (समी. 2)।\n   - समी. (2) $-$ समी. (1): $9x = 17 \\implies x = \\frac{17}{9}$।\n3. **उच्च-स्कोरिंग OMR ट्रिक्स:**\n   - $144$ के अभाज्य गुणनखंड में $2$ का घातांक $= 4$ (क्योंकि $144 = 2^4 \\times 3^2$) — **BSEB 2021, 2023**।\n   - यदि $p$ और $q$ दो अभाज्य संख्याएँ हों, तो $\\text{HCF}(p, q) = 1$ तथा $\\text{LCM}(p, q) = pq$ — **BSEB 2022, 2024**।\n   - दो परिमेय संख्याओं के बीच **अनंत (Infinite)** परिमेय संख्याएँ होती हैं — **BSEB 2019, 2023**।",
    "concept_md_en": "### BSEB Examiner Step-Marking Blueprint\n1. **Short Answer (2M) — Euclid HCF (BSEB 2020, 2023, 2025):** Write every division step cleanly in $a = bq + r$ format ($1$ mark) and box the final non-zero divisor as HCF ($1$ mark).\n2. **Short Answer (2M) — Bar Decimal to $p/q$ (BSEB 2019, 2022, 2024):** Express $1.\\overline{8}$: $x = 1.888\\dots$, $10x = 18.888\\dots \\implies 9x = 17 \\implies x = \\frac{17}{9}$.\n3. **Rapid OMR Score Boosters:**\n   - Exponent of $2$ in prime factorisation of $144 = 2^4 \\times 3^2$ is **$4$** (BSEB 2021, 2023).\n   - For distinct primes $p, q$: $\\text{HCF}(p,q) = 1$ and $\\text{LCM}(p,q) = pq$ (BSEB 2022, 2024).\n   - Between any two rational numbers there lie **infinitely many** rational numbers (BSEB 2019, 2023).",
    "exam_tip_hi": "अपरिमेयता सिद्धि में **\"जहाँ $p$ और $q$ सह-अभाज्य पूर्णांक हैं तथा $q \\neq 0$\"** यह पंक्ति अवश्य लिखें — इसी एक पंक्ति से विरोधाभास सिद्ध होता है और पूरे अंक मिलते हैं!",
    "exam_tip_en": "In every irrationality proof, explicitly state **\"where $p$ and $q$ are coprime integers with $q \\neq 0$\"** — that single condition drives the contradiction and earns full examiner credit!",
    "glossary_terms": [
      {
        "term_hi": "अभाज्य घातांक (Prime Exponent)",
        "term_en": "Prime Exponent",
        "pronunciation_hi": "अ-भाज-य घा-तांक",
        "definition_hi": "किसी संख्या के अभाज्य गुणनखंड में कोई विशेष अभाज्य संख्या जितनी बार आती है (जैसे $144 = 2^4 \\times 3^2$ में $2$ का घातांक $4$)।",
        "definition_en": "The power to which a prime appears in a number's prime factorisation (exponent of $2$ in $144$ is $4$)."
      },
      {
        "term_hi": "पूर्ण वर्ग संख्या (Perfect Square)",
        "term_en": "Perfect Square",
        "pronunciation_hi": "पूर्ण वर्ग सं-ख्या",
        "definition_hi": "ऐसी संख्या जिसका वर्गमूल पूर्णांक (परिमेय) हो (जैसे $\\sqrt{16} = 4, \\sqrt{25} = 5$)।",
        "definition_en": "An integer whose square root is a whole number (making its square root rational, e.g. $\\sqrt{16} = 4$)."
      }
    ],
    "quick_check": {
      "q_hi": "$144$ के अभाज्य गुणनखंड में $2$ का अधिकतम घातांक कितना है? (BSEB 2023)",
      "q_en": "What is the exponent of $2$ in the prime factorisation of $144$? (BSEB 2023)",
      "answer_hi": "$144 = 16 \\times 9 = 2^4 \\times 3^2$, अतः $2$ का अधिकतम घातांक **$4$** है।",
      "answer_en": "$144 = 16 \\times 9 = 2^4 \\times 3^2$, so the exponent of $2$ is **$4$**."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [
    {
      "latex": "a = bq + r, \\quad 0 \\le r < b",
      "label_hi": "यूक्लिड विभाजन प्रमेयिका",
      "label_en": "Euclid's Division Lemma",
      "when_to_use_hi": "HCF निकालने तथा विषम/सम पूर्णांक रूप सिद्ध करने में",
      "when_to_use_en": "Finding HCF and proving integer divisibility forms"
    },
    {
      "latex": "\\text{HCF}(a, b) \\times \\text{LCM}(a, b) = a \\times b",
      "label_hi": "HCF और LCM का संबंध (दो संख्याएँ)",
      "label_en": "HCF-LCM Product Rule (Two Numbers)",
      "when_to_use_hi": "तीन मान ज्ञात होने पर चौथा मान (दूसरी संख्या या LCM) निकालने में",
      "when_to_use_en": "Finding missing LCM, HCF, or second number when three values are given"
    },
    {
      "latex": "q = 2^n \\cdot 5^m \\; (n, m \\in \\mathbb{W})",
      "label_hi": "सांत दशमलव प्रसार की शर्त",
      "label_en": "Terminating Decimal Condition",
      "when_to_use_hi": "बिना भाग दिए सांत/असांत आवर्ती दशमलव पहचानने में",
      "when_to_use_en": "Testing terminating vs recurring decimals without long division"
    },
    {
      "latex": "0.\\overline{a} = \\frac{a}{9}, \\quad 0.\\overline{ab} = \\frac{ab}{99}",
      "label_hi": "आवर्ती दशमलव का p/q रूपांतरण",
      "label_en": "Recurring Decimal to Fraction Rule",
      "when_to_use_hi": "OMR ऑब्जेक्टिव में बार (Bar) वाली संख्याओं को तुरंत भिन्न बनाने में",
      "when_to_use_en": "Quick OMR conversion of repeating decimals to p/q form"
    }
  ],
  "key_dates_or_facts": [
    {
      "tag": "π vs 22/7",
      "fact_hi": "π एक अपरिमेय संख्या है, जबकि 22/7 एक परिमेय संख्या है।",
      "fact_en": "pi is irrational, whereas 22/7 is rational."
    },
    {
      "tag": "1 ≠ Prime",
      "fact_hi": "संख्या 1 न अभाज्य है और न ही भाज्य; सबसे छोटी अभाज्य = 2, सबसे छोटी भाज्य = 4।",
      "fact_en": "1 is neither prime nor composite; smallest prime = 2, smallest composite = 4."
    },
    {
      "tag": "Co-prime",
      "fact_hi": "दो लगातार पूर्णांकों या दो अभाज्य संख्याओं का HCF सदैव 1 होता है।",
      "fact_en": "HCF of any two consecutive integers or two distinct primes is always 1."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "6/15 जैसे भिन्न को बिना सरल किए हर 15 = 3×5 देखकर असांत टिक कर देना।",
      "mistake_en": "Marking 6/15 as non-terminating without first reducing it to 2/5.",
      "fix_hi": "हमेशा पहले अंश व हर का उभयनिष्ठ गुणनखंड काटें, उसके बाद ही q = 2^n · 5^m जाँचें।",
      "fix_en": "Always simplify p/q to lowest terms before checking denominator prime factors."
    },
    {
      "mistake_hi": "तीन संख्याओं के लिए भी HCF × LCM = a × b × c लगा देना।",
      "mistake_en": "Applying HCF x LCM = a x b x c to three numbers.",
      "fix_hi": "यह सूत्र केवल दो संख्याओं के लिए है; तीन संख्याओं का HCF व LCM अभाज्य गुणनखंडन से ही निकालें।",
      "fix_en": "Use HCF x LCM = product ONLY for two numbers; use prime factorisation for three."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "यूक्लिड एल्गोरिथ्म से HCF निकालना",
      "topic_en": "HCF via Euclid's Division Algorithm",
      "years": [
        "2020",
        "2022",
        "2023",
        "2025"
      ],
      "expected_marks": 2
    },
    {
      "topic_hi": "√2, √3, √5 या 3+2√5 को अपरिमेय सिद्ध करना",
      "topic_en": "Irrationality Proofs",
      "years": [
        "2019",
        "2021",
        "2023",
        "2024",
        "2025"
      ],
      "expected_marks": 2
    },
    {
      "topic_hi": "सांत/असांत दशमलव व अभाज्य गुणनखंड OMR",
      "topic_en": "Terminating Decimals & Prime Factorisation MCQs",
      "years": [
        "2018",
        "2021",
        "2022",
        "2024",
        "2025"
      ],
      "expected_marks": 6
    }
  ]
}$json$::jsonb,
  $json${"hindi_reviewed":true,"english_reviewed":true,"visuals_count":6,"analogy_count":6,"bseb_pyq_mapped":true,"syllabus_year":"2026-27"}$json$::jsonb,
  'PUBLISHED',
  1
) ON CONFLICT (chapter_id) DO UPDATE SET
  mindmap_json        = EXCLUDED.mindmap_json,
  sections_json       = EXCLUDED.sections_json,
  board_capsule_json  = EXCLUDED.board_capsule_json,
  quality_checks_json = EXCLUDED.quality_checks_json,
  status              = EXCLUDED.status,
  version             = EXCLUDED.version;

INSERT INTO public.lesson_plans (
  chapter_id, duration_periods, objectives_hi, objectives_en,
  teaching_steps_json, blackboard_points_json, classroom_activities_json, homework_json, common_student_misconceptions_json
) VALUES (
  'bseb-10-math-ch1',
  3,
  'छात्र यूक्लिड विभाजन एल्गोरिथ्म से HCF निकाल सकेंगे, अंकगणित की आधारभूत प्रमेय से HCF/LCM व सांत-असांत दशमलव पहचान सकेंगे तथा विरोधाभास विधि से अपरिमेय संख्याएँ सिद्ध कर सकेंगे।',
  'Students will compute HCF via Euclid''s algorithm, apply the Fundamental Theorem of Arithmetic for HCF/LCM and decimal classification, and construct rigorous irrationality proofs.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "यूक्लिड विभाजन प्रमेयिका एवं एल्गोरिथ्म (HCF)",
    "phase_en": "Euclid's Division Lemma & Algorithm (HCF)",
    "teacher_action_hi": "चाक से 225 और 135 को लंबे भाग से तोड़कर हर चरण को a = bq + r रूप में ब्लैकबोर्ड पर लिखें; 0 ≤ r < b की शर्त उदाहरणों से स्पष्ट करें।",
    "teacher_action_en": "Model long division of 225 by 135 on the blackboard, translating each step into a = bq + r while highlighting 0 <= r < b.",
    "student_check_hi": "छात्रों से 867 और 255 का पहला यूक्लिड चरण कॉपी में तुरंत लिखवाएँ।",
    "student_check_en": "Cold-call students to write the first Euclid step for 867 and 255."
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "अभाज्य गुणनखंड वृक्ष, HCF × LCM = ab और सांत दशमलव",
    "phase_en": "Factor Trees, HCF x LCM = ab & Terminating Decimals",
    "teacher_action_hi": "बोर्ड पर 140 और 156 का गुणनखंड वृक्ष (Factor Tree) बनवाएँ; 6/15 को काटकर 2/5 दिखाएँ कि सरलीकरण क्यों आवश्यक है।",
    "teacher_action_en": "Draw factor trees for 140 and 156; demonstrate reducing 6/15 to 2/5 to prevent the terminating-decimal trap.",
    "student_check_hi": "पूछें: 17/8 और 64/455 में कौन सांत है और क्यों?",
    "student_check_en": "Check: Which of 17/8 and 64/455 terminates and why?"
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "विरोधाभास विधि (√2, √3 अपरिमेयता सिद्धि) एवं PYQ ड्रिल",
    "phase_en": "Proof by Contradiction (sqrt(2), sqrt(3)) & PYQ Drill",
    "teacher_action_hi": "√3 को अपरिमेय सिद्ध करने के 5 निश्चित चरण बोर्ड पर लिखवाएँ और दिखाएँ कि केवल 3 की जगह 2 या 5 बदलकर हर सिद्धि बन जाती है।",
    "teacher_action_en": "Walk through the 5-step template proving sqrt(3) irrational and show how swapping 3 with 2 or 5 handles all prime roots.",
    "student_check_hi": "छात्रों से 5 - √3 को अपरिमेय सिद्ध करने का 3-पंक्ति हल लिखवाएँ।",
    "student_check_en": "Have students write the 3-line isolation proof for 5 - sqrt(3)."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड सूत्र-कोश (वास्तविक संख्याएँ)",
    "heading_en": "Blackboard Formula Box (Real Numbers)",
    "points_hi": [
      "यूक्लिड प्रमेयिका: a = bq + r (0 ≤ r < b)",
      "दो संख्याएँ: HCF(a, b) × LCM(a, b) = a × b",
      "सांत दशमलव ⇔ सरलतम हर q = 2^n · 5^m",
      "π अपरिमेय है, परंतु 22/7 परिमेय है"
    ],
    "points_en": [
      "Euclid's Lemma: a = bq + r (0 <= r < b)",
      "Two numbers: HCF(a, b) x LCM(a, b) = a x b",
      "Terminating decimal <=> reduced denominator q = 2^n . 5^m",
      "pi is irrational, whereas 22/7 is rational"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "अभाज्य गुणनखंड रिले दौड़ (Factor-Tree Relay)",
    "title_en": "Factor-Tree Blackboard Relay",
    "materials_hi": "चाक और 4 समूहों के लिए संख्या कार्ड (140, 156, 3825, 5005)",
    "materials_en": "Chalk and 4 number slips (140, 156, 3825, 5005)",
    "steps_hi": "कक्षा को 4 समूहों में बाँटें। प्रत्येक छात्र बारी-बारी से बोर्ड पर एक अभाज्य गुणनखंड विभाजित करेगा; सबसे पहले शुद्ध अभाज्य घात रूप लिखने वाला समूह विजेता होगा।",
    "steps_en": "Split the class into 4 teams. Each member performs one prime division step in relay until the complete prime-power form is boxed."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "140, 156 और 5005 के अभाज्य गुणनखंड लिखें तथा यूक्लिड एल्गोरिथ्म से HCF(135, 225) निकालें।",
    "task_en": "Write prime factorisations of 140, 156, 5005 and compute HCF(135, 225) via Euclid algorithm."
  },
  {
    "level": "BOARD",
    "task_hi": "यदि HCF(306, 657) = 9 हो तो LCM निकालें तथा सिद्ध करें कि √3 एक अपरिमेय संख्या है।",
    "task_en": "Find LCM(306, 657) given HCF = 9, and prove that sqrt(3) is irrational."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "यूक्लिड प्रमेयिका से दर्शाइए कि किसी धनात्मक पूर्णांक का वर्ग 3m या 3m + 1 के रूप का होता है।",
    "task_en": "Use Euclid lemma to prove the square of any positive integer is of the form 3m or 3m + 1."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र संख्या 1 को सबसे छोटी अभाज्य संख्या मान लेते हैं।",
    "misconception_en": "Students assume 1 is the smallest prime number.",
    "correction_hi": "स्पष्ट करें कि अभाज्य संख्या के ठीक 2 भिन्न गुणनखंड होने चाहिए; 1 का केवल एक गुणनखंड है, अतः सबसे छोटी अभाज्य संख्या 2 है।",
    "correction_en": "Clarify primes must have exactly 2 distinct factors; 1 has only one factor, so 2 is the smallest prime."
  },
  {
    "misconception_hi": "छात्र 22/7 और π दोनों को एक ही मानकर 22/7 को भी अपरिमेय लिख देते हैं।",
    "misconception_en": "Students mark 22/7 as irrational because pi is approximately 22/7.",
    "correction_hi": "22/7 शुद्ध p/q (पूर्णांक/पूर्णांक) रूप में है इसलिए परिमेय है, जबकि π का सटीक मान असांत अनावर्ती (अपरिमेय) है।",
    "correction_en": "22/7 is a ratio of two integers (rational), while true pi is non-terminating non-repeating (irrational)."
  }
]$json$::jsonb
) ON CONFLICT (chapter_id) DO UPDATE SET
  duration_periods                   = EXCLUDED.duration_periods,
  objectives_hi                      = EXCLUDED.objectives_hi,
  objectives_en                      = EXCLUDED.objectives_en,
  teaching_steps_json                = EXCLUDED.teaching_steps_json,
  blackboard_points_json             = EXCLUDED.blackboard_points_json,
  classroom_activities_json          = EXCLUDED.classroom_activities_json,
  homework_json                      = EXCLUDED.homework_json,
  common_student_misconceptions_json = EXCLUDED.common_student_misconceptions_json;

INSERT INTO public.questions (
  id, subject_id, chapter_id, topic_tag, bank_pool, question_type, difficulty_tier, exam_year_tag,
  q_hi, q_en, options_json, correct_option, clue_hi, clue_en, explanation_hi, explanation_en,
  model_answer_hi, model_answer_en, memory_cues_json, marking_scheme_json, visual_asset_json, is_published
) VALUES
  (
    '10000020-0001-4000-8000-000000000001', 'bseb-10-math', 'bseb-10-math-ch1', 'Euclid''s Division Lemma', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2024',
    'यूक्लिड विभाजन प्रमेयिका और शेषफल की शर्त क्या है?',
    'State Euclid''s Division Lemma and the condition on remainder r.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "दो धनात्मक पूर्णांकों a और b के लिए यूक्लिड विभाजन प्रमेयिका क्या कहती है?",
  "front_en": "What does Euclid's Division Lemma state for positive integers a and b?",
  "back_hi": "a = bq + r, जहाँ शेषफल r हमेशा 0 ≤ r < b होता है। जब r = 0 आ जाए तो अंतिम भाजक b ही HCF(a, b) होता है।",
  "back_en": "a = bq + r where 0 <= r < b. Repeating until r = 0 yields the final divisor b as HCF(a, b).",
  "mnemonic_hi": "भाज्य = भाजक × भागफल + शेष (शेष हमेशा भाजक से छोटा!)",
  "mnemonic_en": "Dividend = Divisor x Quotient + Remainder (r strictly less than b!)",
  "formula_latex": "a = bq + r, \\quad 0 \\le r < b"
}$json$::jsonb,
    true
  ),
  (
    '10000020-0001-4000-8000-000000000002', 'bseb-10-math', 'bseb-10-math-ch1', 'Terminating Decimals', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2023',
    'किसी परिमेय संख्या p/q का दशमलव प्रसार कब सांत होता है?',
    'When does a rational number p/q have a terminating decimal expansion?',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "बिना लंबी भाग किए कैसे जानेंगे कि सरलतम भिन्न p/q सांत दशमलव है या असांत आवर्ती?",
  "front_en": "How can you tell without long division whether reduced fraction p/q terminates?",
  "back_hi": "यदि सरलतम रूप में हर q का अभाज्य गुणनखंड केवल 2^n · 5^m के रूप का हो तो सांत (अंक = max(n, m)); अन्यथा असांत आवर्ती।",
  "back_en": "If reduced denominator q has prime form 2^n . 5^m, it terminates after max(n, m) places; else non-terminating recurring.",
  "mnemonic_hi": "दस बना 2 और 5 से — हर में सिर्फ 2 या 5 हो तो सांत!",
  "mnemonic_en": "Base 10 = 2 x 5: only 2s and 5s in reduced q means terminating!",
  "formula_latex": "q = 2^n \\cdot 5^m \\quad (n, m \\ge 0)"
}$json$::jsonb,
    true
  ),
  (
    '10000020-0001-4000-8000-000000000003', 'bseb-10-math', 'bseb-10-math-ch1', 'Number Classification', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2024',
    'प्रत्येक संख्या या नियम को उसके सही गुणधर्म से मिलाएँ:',
    'Match each number or rule with its correct property:',
    NULL, NULL,
    'π बनाम 22/7 और सबसे छोटी अभाज्य/भाज्य संख्याओं का अंतर याद करें।', 'Recall pi vs 22/7 and the smallest prime vs smallest composite numbers.',
    'π अपरिमेय है, 22/7 परिमेय है, सबसे छोटी अभाज्य संख्या 2 है, और HCF × LCM = a × b दो संख्याओं का नियम है।', 'pi is irrational, 22/7 is rational, 2 is the smallest prime, and HCF x LCM = a x b links two numbers.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "बाएँ स्तंभ के गणितीय पद को दाएँ स्तंभ की सही पहचान से जोड़ें",
  "instruction_en": "Pair each left mathematical item with its right classification",
  "pairs": [
    {
      "id": "r1",
      "left_hi": "π (पाई)",
      "left_en": "pi",
      "right_hi": "अपरिमेय संख्या",
      "right_en": "Irrational number"
    },
    {
      "id": "r2",
      "left_hi": "22 / 7",
      "left_en": "22 / 7",
      "right_hi": "परिमेय संख्या",
      "right_en": "Rational number"
    },
    {
      "id": "r3",
      "left_hi": "सबसे छोटी सम अभाज्य संख्या",
      "left_en": "Smallest even prime",
      "right_hi": "2",
      "right_en": "2"
    },
    {
      "id": "r4",
      "left_hi": "दो सह-अभाज्य संख्याओं का HCF",
      "left_en": "HCF of two co-primes",
      "right_hi": "1",
      "right_en": "1"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000020-0001-4000-8000-000000000004', 'bseb-10-math', 'bseb-10-math-ch1', 'Prime Factor Tree', 'PRACTICE', 'DIAGRAM_LABEL', 'BOARD', 'BSEB 2023',
    'संख्या $140$ के अभाज्य गुणनखंड वृक्ष (Factor Tree) में लुप्त मान (1), (2) और (3) पहचानें:',
    'Identify the missing values (1), (2), and (3) in the prime factor tree of $140$:',
    NULL, NULL,
    '$140 = 2 \times 70$, $70 = 2 \times 35$, और $35 = 5 \times 7$।', 'Follow $140 = 2 \times 70$, $70 = 2 \times 35$, and $35 = 5 \times 7$.',
    '$140 = 2 \times 70 = 2 \times 2 \times 35 = 2^2 \times 5 \times 7$, अतः (1) = 70, (2) = 35 और (3) = 7।', '$140 = 2 \times 70 = 2 \times 2 \times 35 = 2^2 \times 5 \times 7$, so (1) = 70, (2) = 35, and (3) = 7.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "DIAGRAM_LABEL",
  "instruction_hi": "गुणनखंड वृक्ष के बिंदु (1), (2) और (3) का सही मान चुनें",
  "instruction_en": "Select the correct number for nodes (1), (2), and (3) of the factor tree",
  "diagram": {
    "type": "SVG_DIAGRAM",
    "title_hi": "140 का अभाज्य गुणनखंड वृक्ष (Factor Tree)",
    "title_en": "Prime Factor Tree of 140",
    "caption_hi": "प्रत्येक शाखा ऊपर वाली संख्या के दो गुणनखंड दर्शाती है।",
    "caption_en": "Each branch splits the parent node into two factors.",
    "viewBox": "0 0 560 270",
    "elements": [
      {
        "kind": "line",
        "x1": 280,
        "y1": 44,
        "x2": 185,
        "y2": 100,
        "stroke": "#64748B",
        "strokeWidth": 2
      },
      {
        "kind": "line",
        "x1": 280,
        "y1": 44,
        "x2": 365,
        "y2": 100,
        "stroke": "#64748B",
        "strokeWidth": 2
      },
      {
        "kind": "line",
        "x1": 365,
        "y1": 120,
        "x2": 275,
        "y2": 170,
        "stroke": "#64748B",
        "strokeWidth": 2
      },
      {
        "kind": "line",
        "x1": 365,
        "y1": 120,
        "x2": 435,
        "y2": 170,
        "stroke": "#64748B",
        "strokeWidth": 2
      },
      {
        "kind": "line",
        "x1": 435,
        "y1": 190,
        "x2": 360,
        "y2": 235,
        "stroke": "#64748B",
        "strokeWidth": 2
      },
      {
        "kind": "line",
        "x1": 435,
        "y1": 190,
        "x2": 495,
        "y2": 235,
        "stroke": "#64748B",
        "strokeWidth": 2
      },
      {
        "kind": "circle",
        "cx": 280,
        "cy": 36,
        "r": 22,
        "fill": "#EFF6FF",
        "stroke": "#1E3A8A",
        "strokeWidth": 2
      },
      {
        "kind": "label",
        "x": 280,
        "y": 41,
        "text_hi": "140",
        "text_en": "140",
        "fill": "#1E3A8A",
        "fontSize": 15,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "circle",
        "cx": 185,
        "cy": 108,
        "r": 19,
        "fill": "#ECFDF5",
        "stroke": "#059669",
        "strokeWidth": 2
      },
      {
        "kind": "label",
        "x": 185,
        "y": 113,
        "text_hi": "2",
        "text_en": "2",
        "fill": "#047857",
        "fontSize": 15,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "circle",
        "cx": 365,
        "cy": 108,
        "r": 20,
        "fill": "#FFFBEB",
        "stroke": "#D97706",
        "strokeWidth": 2
      },
      {
        "kind": "label",
        "x": 365,
        "y": 113,
        "text_hi": "(1)",
        "text_en": "(1)",
        "fill": "#B45309",
        "fontSize": 14,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "circle",
        "cx": 275,
        "cy": 178,
        "r": 19,
        "fill": "#ECFDF5",
        "stroke": "#059669",
        "strokeWidth": 2
      },
      {
        "kind": "label",
        "x": 275,
        "y": 183,
        "text_hi": "2",
        "text_en": "2",
        "fill": "#047857",
        "fontSize": 15,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "circle",
        "cx": 435,
        "cy": 178,
        "r": 20,
        "fill": "#FFFBEB",
        "stroke": "#D97706",
        "strokeWidth": 2
      },
      {
        "kind": "label",
        "x": 435,
        "y": 183,
        "text_hi": "(2)",
        "text_en": "(2)",
        "fill": "#B45309",
        "fontSize": 14,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "circle",
        "cx": 360,
        "cy": 242,
        "r": 19,
        "fill": "#ECFDF5",
        "stroke": "#059669",
        "strokeWidth": 2
      },
      {
        "kind": "label",
        "x": 360,
        "y": 247,
        "text_hi": "5",
        "text_en": "5",
        "fill": "#047857",
        "fontSize": 15,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "circle",
        "cx": 495,
        "cy": 242,
        "r": 20,
        "fill": "#FFFBEB",
        "stroke": "#D97706",
        "strokeWidth": 2
      },
      {
        "kind": "label",
        "x": 495,
        "y": 247,
        "text_hi": "(3)",
        "text_en": "(3)",
        "fill": "#B45309",
        "fontSize": 14,
        "anchor": "middle",
        "bold": true
      }
    ]
  },
  "hotspots": [
    {
      "id": "ft-h1",
      "x": 365,
      "y": 108,
      "label_code": "1",
      "answer_hi": "70",
      "answer_en": "70",
      "options_hi": [
        "70",
        "35",
        "7"
      ],
      "options_en": [
        "70",
        "35",
        "7"
      ]
    },
    {
      "id": "ft-h2",
      "x": 435,
      "y": 178,
      "label_code": "2",
      "answer_hi": "35",
      "answer_en": "35",
      "options_hi": [
        "70",
        "35",
        "7"
      ],
      "options_en": [
        "70",
        "35",
        "7"
      ]
    },
    {
      "id": "ft-h3",
      "x": 495,
      "y": 242,
      "label_code": "3",
      "answer_hi": "7",
      "answer_en": "7",
      "options_hi": [
        "70",
        "35",
        "7"
      ],
      "options_en": [
        "70",
        "35",
        "7"
      ]
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000020-0001-4000-8000-000000000005', 'bseb-10-math', 'bseb-10-math-ch1', 'Fundamental Theorem', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB 2022',
    'दो धनात्मक पूर्णांकों के HCF और LCM के स्वर्ण नियम को सही क्रम में सजाएँ:',
    'Arrange the golden relation between HCF and LCM of two numbers in exact order:',
    NULL, NULL,
    'बाएँ पक्ष में HCF और LCM का गुणनफल होता है।', 'The left side holds the product of HCF and LCM.',
    'दो धनात्मक पूर्णांकों a और b के लिए सदैव HCF(a, b) × LCM(a, b) = a × b होता है।', 'For any two positive integers a and b, HCF(a, b) x LCM(a, b) = a x b.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "सही शब्दों को क्रम से चुनकर दो संख्याओं का HCF-LCM नियम बनाएँ",
  "prompt_en": "Assemble the tokens in order to form the HCF-LCM product rule",
  "grammar_formula": "HCF(a, b) × LCM(a, b) = a × b",
  "tokens": [
    "दो",
    "संख्याओं",
    "का",
    "गुणनफल",
    "=",
    "HCF",
    "×",
    "LCM"
  ],
  "distractors": [
    "योगफल",
    "+",
    "तीन"
  ],
  "correct_sentence": "दो संख्याओं का गुणनफल = HCF × LCM",
  "pronunciation_hi": "दो सं-ख्या-ओं का गु-णन-फल ब-रा-बर एच-सी-एफ गु-णा एल-सी-एम"
}$json$::jsonb,
    true
  ),
  (
    '10000020-0001-4000-8000-000000000006', 'bseb-10-math', 'bseb-10-math-ch1', 'Real-Life HCF/LCM Application', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2024',
    'पटना के गांधी मैदान में एक वृत्ताकार पथ का चक्कर लगाने में सोनिया को $18$ मिनट और रवि को $12$ मिनट लगते हैं। दोनों एक ही स्थान से एक साथ चलें, तो पुनः प्रारंभिक बिंदु पर कितने मिनट बाद मिलेंगे?',
    'Sonia takes $18$ minutes and Ravi takes $12$ minutes to complete one round of a circular track at Gandhi Maidan, Patna. Starting together, after how many minutes will they meet again at the starting point?',
    NULL, NULL,
    'दोनों के पुनः एक साथ मिलने का न्यूनतम समय निकालने के लिए LCM चाहिए या HCF?', 'To find the earliest simultaneous return to the start, decide between LCM and HCF.',
    'दोनों $18$ और $12$ के सबसे छोटे उभयनिष्ठ गुणज यानी $\text{LCM}(18, 12)$ पर मिलेंगे। $18 = 2 \times 3^2$, $12 = 2^2 \times 3 \implies \text{LCM} = 2^2 \times 3^2 = 36$ मिनट।', 'They meet again at $\text{LCM}(18, 12)$. Since $18 = 2 \times 3^2$ and $12 = 2^2 \times 3$, $\text{LCM} = 4 \times 9 = 36$ minutes.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "PICTURE_GRAMMAR",
  "scene_title_hi": "गांधी मैदान वृत्ताकार ट्रैक चुनौती",
  "scene_title_en": "Gandhi Maidan Circular Track Challenge",
  "prompt_hi": "सोनिया (18 मिनट/चक्कर) और रवि (12 मिनट/चक्कर) के पुनः प्रारंभिक बिंदु पर मिलने का सही गणितीय उपाय चुनें:",
  "prompt_en": "Choose the right mathematical strategy and answer for Sonia (18 min/lap) and Ravi (12 min/lap):",
  "choices": [
    {
      "id": "c1",
      "icon": "Sigma",
      "label_hi": "LCM(18, 12) निकालें = 36 मिनट बाद",
      "label_en": "Compute LCM(18, 12) = after 36 minutes"
    },
    {
      "id": "c2",
      "icon": "FileText",
      "label_hi": "HCF(18, 12) निकालें = 6 मिनट बाद",
      "label_en": "Compute HCF(18, 12) = after 6 minutes"
    },
    {
      "id": "c3",
      "icon": "Search",
      "label_hi": "दोनों का योग करें = 30 मिनट बाद",
      "label_en": "Add both times = after 30 minutes"
    },
    {
      "id": "c4",
      "icon": "List",
      "label_hi": "दोनों का गुणनफल लें = 216 मिनट बाद",
      "label_en": "Multiply both times = after 216 minutes"
    }
  ],
  "correct_choice_id": "c1"
}$json$::jsonb,
    true
  ),
  (
    '10000020-0001-4000-8000-000000000007', 'bseb-10-math', 'bseb-10-math-ch1', 'Irrational Numbers', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'निम्नलिखित में से कौन-सी संख्या अपरिमेय संख्या है?',
    'Which of the following is an irrational number?',
    $json$[{"key":"A","text_hi":"$\\pi$","text_en":"$\\pi$"},{"key":"B","text_hi":"$\\frac{22}{7}$","text_en":"$\\frac{22}{7}$"},{"key":"C","text_hi":"$\\sqrt{\\frac{16}{25}}$","text_en":"$\\sqrt{\\frac{16}{25}}$"},{"key":"D","text_hi":"$0.\\overline{3}$","text_en":"$0.\\overline{3}$"}]$json$::jsonb, 'A',
    'परिमेय संख्या को $p/q$ रूप में लिखा जा सकता है; वर्गमूल और आवर्ती दशमलव की जाँच करें।', 'Rational numbers can be written as $p/q$; simplify the root and check repeating decimals.',
    '$\frac{22}{7}$ परिमेय है, $\sqrt{\frac{16}{25}} = \frac{4}{5}$ परिमेय है और $0.\overline{3} = \frac{1}{3}$ परिमेय है; केवल $\pi$ का दशमलव प्रसार असांत अनावर्ती है, अतः $\pi$ अपरिमेय है।', '$\frac{22}{7}$, $\sqrt{\frac{16}{25}} = \frac{4}{5}$, and $0.\overline{3} = \frac{1}{3}$ are all rational; only $\pi$ is irrational.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0001-4000-8000-000000000008', 'bseb-10-math', 'bseb-10-math-ch1', 'Co-prime Numbers', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    'दो लगातार संख्याओं का म.स. (HCF) क्या होता है?',
    'What is the HCF of any two consecutive positive integers?',
    $json$[{"key":"A","text_hi":"$0$","text_en":"$0$"},{"key":"B","text_hi":"$1$","text_en":"$1$"},{"key":"C","text_hi":"$2$","text_en":"$2$"},{"key":"D","text_hi":"$4$","text_en":"$4$"}]$json$::jsonb, 'B',
    'उदाहरण के लिए $7$ और $8$ या $14$ और $15$ का सबसे बड़ा उभयनिष्ठ गुणनखंड सोचें।', 'Test any consecutive pair like $7, 8$ or $14, 15$.',
    'कोई भी दो क्रमागत संख्याएँ $n$ और $n+1$ सदैव सह-अभाज्य होती हैं, इसलिए उनका HCF हमेशा $1$ होता है।', 'Any two consecutive integers $n$ and $n+1$ are always coprime, so $\text{HCF}(n, n+1) = 1$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0001-4000-8000-000000000009', 'bseb-10-math', 'bseb-10-math-ch1', 'Prime & Composite', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2022',
    'सबसे छोटी भाज्य संख्या और सबसे छोटी अभाज्य संख्या का गुणनफल कितना होता है?',
    'What is the product of the smallest composite number and the smallest prime number?',
    $json$[{"key":"A","text_hi":"$2$","text_en":"$2$"},{"key":"B","text_hi":"$4$","text_en":"$4$"},{"key":"C","text_hi":"$8$","text_en":"$8$"},{"key":"D","text_hi":"$6$","text_en":"$6$"}]$json$::jsonb, 'C',
    'याद रखें: $1$ न भाज्य है न अभाज्य!', 'Remember: $1$ is neither prime nor composite!',
    'सबसे छोटी अभाज्य संख्या $= 2$ तथा सबसे छोटी भाज्य संख्या $= 4$। अतः गुणनफल $= 2 \times 4 = 8$।', 'Smallest prime $= 2$ and smallest composite $= 4$, so their product is $2 \times 4 = 8$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0001-4000-8000-000000000010', 'bseb-10-math', 'bseb-10-math-ch1', 'Prime Exponent', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2023',
    '$144$ के अभाज्य गुणनखंड में $2$ का घातांक (exponent) कितना है?',
    'What is the exponent of $2$ in the prime factorisation of $144$?',
    $json$[{"key":"A","text_hi":"$2$","text_en":"$2$"},{"key":"B","text_hi":"$3$","text_en":"$3$"},{"key":"C","text_hi":"$6$","text_en":"$6$"},{"key":"D","text_hi":"$4$","text_en":"$4$"}]$json$::jsonb, 'D',
    '$144$ को लगातार $2$ से भाग देते जाएँ जब तक विषम संख्या न बचे।', 'Divide $144$ repeatedly by $2$ until an odd quotient remains.',
    '$144 = 2 \times 72 = 2^2 \times 36 = 2^3 \times 18 = 2^4 \times 9 = 2^4 \times 3^2$। अतः $2$ का घातांक $4$ है।', '$144 = 16 \times 9 = 2^4 \times 3^2$, so the exponent of $2$ is $4$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0001-4000-8000-000000000011', 'bseb-10-math', 'bseb-10-math-ch1', 'Terminating Decimals', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    'निम्नलिखित में से किस परिमेय संख्या का दशमलव प्रसार सांत (Terminating) है?',
    'Which of the following rational numbers has a terminating decimal expansion?',
    $json$[{"key":"A","text_hi":"$\\frac{6}{15}$","text_en":"$\\frac{6}{15}$"},{"key":"B","text_hi":"$\\frac{11}{21}$","text_en":"$\\frac{11}{21}$"},{"key":"C","text_hi":"$\\frac{17}{30}$","text_en":"$\\frac{17}{30}$"},{"key":"D","text_hi":"$\\frac{29}{343}$","text_en":"$\\frac{29}{343}$"}]$json$::jsonb, 'A',
    'पहले हर भिन्न को काटकर सरलतम रूप में बदलें, फिर हर का अभाज्य गुणनखंड $2^n \cdot 5^m$ जाँचें।', 'Simplify every fraction first, then check whether the denominator has only primes $2$ and $5$.',
    '$\frac{6}{15} = \frac{2}{5}$ का हर केवल $5^1$ है, अतः यह सांत ($0.4$) है। बाकी में $3$ या $7$ हर में बचा रहता है।', '$\frac{6}{15} = \frac{2}{5}$ has denominator $5^1$ only, so it terminates ($0.4$). All others retain primes $3$ or $7$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0001-4000-8000-000000000012', 'bseb-10-math', 'bseb-10-math-ch1', 'HCF-LCM Relation', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2021',
    'यदि दो संख्याओं का HCF $= 25$ और LCM $= 50$ हो, तो दोनों संख्याओं का गुणनफल क्या होगा?',
    'If the HCF of two numbers is $25$ and their LCM is $50$, what is the product of the two numbers?',
    $json$[{"key":"A","text_hi":"$1150$","text_en":"$1150$"},{"key":"B","text_hi":"$1250$","text_en":"$1250$"},{"key":"C","text_hi":"$1300$","text_en":"$1300$"},{"key":"D","text_hi":"$1350$","text_en":"$1350$"}]$json$::jsonb, 'B',
    'दो संख्याओं का गुणनफल $= \text{HCF} \times \text{LCM}$।', 'Use Product $= \text{HCF} \times \text{LCM}$.',
    '$a \times b = \text{HCF}(a, b) \times \text{LCM}(a, b) = 25 \times 50 = 1250$।', '$a \times b = 25 \times 50 = 1250$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0001-4000-8000-000000000013', 'bseb-10-math', 'bseb-10-math-ch1', 'Recurring Decimal to Fraction', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    'आवर्ती दशमलव $0.\overline{7}$ का सरलतम $\frac{p}{q}$ रूप क्या होगा?',
    'What is the simplest $\frac{p}{q}$ form of the recurring decimal $0.\overline{7}$?',
    $json$[{"key":"A","text_hi":"$\\frac{7}{10}$","text_en":"$\\frac{7}{10}$"},{"key":"B","text_hi":"$\\frac{7}{90}$","text_en":"$\\frac{7}{90}$"},{"key":"C","text_hi":"$\\frac{7}{9}$","text_en":"$\\frac{7}{9}$"},{"key":"D","text_hi":"$\\frac{7}{99}$","text_en":"$\\frac{7}{99}$"}]$json$::jsonb, 'C',
    'माना $x = 0.777\dots$ और $10x - x$ निकालें।', 'Set $x = 0.777\dots$ and compute $10x - x$.',
    '$10x = 7.777\dots$ और $x = 0.777\dots$। घटाने पर $9x = 7 \implies x = \frac{7}{9}$।', 'Subtracting $x = 0.777\dots$ from $10x = 7.777\dots$ gives $9x = 7 \implies x = \frac{7}{9}$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0001-4000-8000-000000000014', 'bseb-10-math', 'bseb-10-math-ch1', 'Prime Factorisation HCF', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2025',
    'यदि $a = 2^3 \times 3 \times 5$ और $b = 2^4 \times 5 \times 7$ हो, तो $\text{LCM}(a, b)$ क्या होगा?',
    'If $a = 2^3 \times 3 \times 5$ and $b = 2^4 \times 5 \times 7$, what is $\text{LCM}(a, b)$?',
    $json$[{"key":"A","text_hi":"$40$","text_en":"$40$"},{"key":"B","text_hi":"$560$","text_en":"$560$"},{"key":"C","text_hi":"$1120$","text_en":"$1120$"},{"key":"D","text_hi":"$1680$","text_en":"$1680$"}]$json$::jsonb, 'D',
    'LCM में सभी अभाज्य गुणनखंडों ($2, 3, 5, 7$) की अधिकतम घातों का गुणा करते हैं।', 'For LCM, take the highest power of every prime ($2, 3, 5, 7$).',
    '$\text{LCM}(a, b) = 2^4 \times 3 \times 5 \times 7 = 16 \times 3 \times 5 \times 7 = 1680$।', '$\text{LCM}(a, b) = 2^4 \times 3 \times 5 \times 7 = 16 \times 105 = 1680$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0001-4000-8000-000000000015', 'bseb-10-math', 'bseb-10-math-ch1', 'Prime Factor Count', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2024',
    'संख्या $5005$ के कितने भिन्न अभाज्य गुणनखंड हैं?',
    'How many distinct prime factors does $5005$ have?',
    $json$[{"key":"A","text_hi":"$4$","text_en":"$4$"},{"key":"B","text_hi":"$2$","text_en":"$2$"},{"key":"C","text_hi":"$3$","text_en":"$3$"},{"key":"D","text_hi":"$5$","text_en":"$5$"}]$json$::jsonb, 'A',
    '$5005 = 5 \times 1001$; अब $1001$ को $7, 11, 13$ से विभाजित करें।', 'Write $5005 = 5 \times 1001$ and factorise $1001$.',
    '$5005 = 5 \times 7 \times 11 \times 13$। अतः इसके कुल $4$ भिन्न अभाज्य गुणनखंड हैं।', '$5005 = 5 \times 7 \times 11 \times 13$, which has exactly $4$ distinct prime factors.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0001-4000-8000-000000000016', 'bseb-10-math', 'bseb-10-math-ch1', 'Decimal Places Count', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2023',
    'परिमेय संख्या $\frac{43}{2^4 \times 5^3}$ का दशमलव प्रसार दशमलव के कितने स्थानों के बाद सांत होगा?',
    'After how many decimal places will the decimal expansion of $\frac{43}{2^4 \times 5^3}$ terminate?',
    $json$[{"key":"A","text_hi":"$3$","text_en":"$3$"},{"key":"B","text_hi":"$4$","text_en":"$4$"},{"key":"C","text_hi":"$7$","text_en":"$7$"},{"key":"D","text_hi":"$1$","text_en":"$1$"}]$json$::jsonb, 'B',
    '$\max(n, m)$ नियम लगाएँ जहाँ $q = 2^n \cdot 5^m$।', 'Apply the $\max(n, m)$ rule for $q = 2^n \cdot 5^m$.',
    'अंश $43$ और हर सह-अभाज्य हैं; $n = 4, m = 3$ इसलिए $\max(4, 3) = 4$ दशमलव स्थानों के बाद सांत होगा ($0.0215$)।', 'Since $\max(4, 3) = 4$, multiplying numerator & denominator by $5$ gives $\frac{215}{10^4} = 0.0215$ ($4$ places).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0001-4000-8000-000000000017', 'bseb-10-math', 'bseb-10-math-ch1', 'Euclid Lemma Value', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2025',
    'यदि दो संख्याओं का HCF $= 27$ और LCM $= 162$ है तथा उनमें से एक संख्या $54$ है, तो दूसरी संख्या क्या होगी?',
    'If the HCF of two numbers is $27$, their LCM is $162$, and one number is $54$, what is the other number?',
    $json$[{"key":"A","text_hi":"$36$","text_en":"$36$"},{"key":"B","text_hi":"$45$","text_en":"$45$"},{"key":"C","text_hi":"$81$","text_en":"$81$"},{"key":"D","text_hi":"$108$","text_en":"$108$"}]$json$::jsonb, 'C',
    'दूसरी संख्या $= \frac{\text{HCF} \times \text{LCM}}{54}$ लगाएँ।', 'Compute Second number $= (\text{HCF} \times \text{LCM}) / 54$.',
    'दूसरी संख्या $= \frac{27 \times 162}{54} = \frac{162}{2} = 81$।', 'Other number $= \frac{27 \times 162}{54} = \frac{162}{2} = 81$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0001-4000-8000-000000000018', 'bseb-10-math', 'bseb-10-math-ch1', 'Rational Simplification Trap', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2022',
    'संख्या $\frac{\sqrt{12}}{\sqrt{3}}$ कैसी संख्या है?',
    'What kind of number is $\frac{\sqrt{12}}{\sqrt{3}}$?',
    $json$[{"key":"A","text_hi":"अपरिमेय संख्या","text_en":"Irrational number"},{"key":"B","text_hi":"अभाज्य नहीं, केवल काल्पनिक","text_en":"Imaginary number"},{"key":"C","text_hi":"असांत अनावर्ती","text_en":"Non-terminating non-repeating"},{"key":"D","text_hi":"परिमेय संख्या","text_en":"Rational number"}]$json$::jsonb, 'D',
    'पहले $\sqrt{\frac{12}{3}}$ को सरल करें!', 'Simplify $\sqrt{\frac{12}{3}}$ first!',
    '$\frac{\sqrt{12}}{\sqrt{3}} = \sqrt{\frac{12}{3}} = \sqrt{4} = 2$, जो एक पूर्णांक और परिमेय संख्या है।', '$\frac{\sqrt{12}}{\sqrt{3}} = \sqrt{4} = 2$, which is an integer and therefore a rational number.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0001-4000-8000-000000000019', 'bseb-10-math', 'bseb-10-math-ch1', 'Euclid''s Algorithm 2M', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2024',
    'यूक्लिड विभाजन एल्गोरिथ्म का प्रयोग करके $867$ और $255$ का म.स. (HCF) ज्ञात करें।',
    'Use Euclid''s division algorithm to find the HCF of $867$ and $255$.',
    NULL, NULL,
    '$a = bq + r$ तब तक लगाएँ जब तक शेषफल $r = 0$ न आ जाए।', 'Apply $a = bq + r$ repeatedly until remainder $r = 0$.',
    NULL, NULL,
    'चूँकि $867 > 255$, अतः यूक्लिड विभाजन प्रमेयिका $a = bq + r$ ($0 \le r < b$) का प्रयोग करने पर:

1. $867 = 255 \times 3 + 102$ (यहाँ शेषफल $r = 102 \neq 0$)
2. अब $255$ और $102$ पर पुनः प्रमेयिका लगाने पर:
   $255 = 102 \times 2 + 51$ (यहाँ शेषफल $r = 51 \neq 0$)
3. अब $102$ और $51$ पर पुनः प्रमेयिका लगाने पर:
   $102 = 51 \times 2 + 0$ (यहाँ शेषफल $r = 0$ प्राप्त हो गया)

चूँकि अंतिम शून्येतर भाजक **$51$** है, अतः:
$$\text{HCF}(867, 255) = 51$$', 'Since $867 > 255$, applying Euclid''s division lemma $a = bq + r$ ($0 \le r < b$):

1. $867 = 255 \times 3 + 102$ ($r = 102 \neq 0$)
2. $255 = 102 \times 2 + 51$ ($r = 51 \neq 0$)
3. $102 = 51 \times 2 + 0$ ($r = 0$, process stops)

Since the final divisor is **$51$**:
$$\text{HCF}(867, 255) = 51$$',
    $json$[{"cue_hi":"हर चरण को a = bq + r रूप में लिखें","cue_en":"Write every step in a = bq + r form"},{"cue_hi":"r = 0 आते ही उस चरण का भाजक ही HCF है","cue_en":"Divisor when r = 0 is the final HCF"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"यूक्लिड प्रमेयिका के प्रथम दो विभाजन चरण (r = 102, r = 51) शुद्ध लिखना","criterion_en":"Writes first two division steps (r = 102, r = 51) accurately"},{"step_no":2,"marks":1,"criterion_hi":"अंतिम चरण r = 0 दिखाकर HCF(867, 255) = 51 स्पष्ट लिखना","criterion_en":"Reaches r = 0 and concludes HCF(867, 255) = 51"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0001-4000-8000-000000000020', 'bseb-10-math', 'bseb-10-math-ch1', 'Irrationality Proof 5M', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2025',
    'सिद्ध करें कि $\sqrt{3}$ एक अपरिमेय संख्या है। इसके आधार पर दर्शाइए कि $2 + 5\sqrt{3}$ भी एक अपरिमेय संख्या है।',
    'Prove that $\sqrt{3}$ is an irrational number. Using this result, show that $2 + 5\sqrt{3}$ is also irrational.',
    NULL, NULL,
    'भाग 1 में $\sqrt{3} = p/q$ मानकर विरोधाभास दिखाएँ; भाग 2 में $2 + 5\sqrt{3} = r$ मानकर $\sqrt{3}$ को अलग करें।', 'Part 1: assume $\sqrt{3} = p/q$ coprime and derive common factor $3$. Part 2: isolate $\sqrt{3}$ from $2 + 5\sqrt{3} = r$.',
    NULL, NULL,
    '**भाग 1: $\sqrt{3}$ को अपरिमेय सिद्ध करना**
1. विपरीत मान लीजिए कि $\sqrt{3}$ एक परिमेय संख्या है। तब ऐसे सह-अभाज्य पूर्णांक $p$ और $q$ ($q \neq 0$, $\text{HCF}(p,q) = 1$) होंगे कि:
$$\sqrt{3} = \frac{p}{q} \implies p = \sqrt{3}\,q$$
2. दोनों पक्षों का वर्ग करने पर:
$$p^2 = 3q^2$$
अतः $3$, $p^2$ को विभाजित करता है। प्रमेय 1.3 के अनुसार $3$, $p$ को भी विभाजित करेगा।
3. माना $p = 3c$ (जहाँ $c$ कोई पूर्णांक है)। इसे $p^2 = 3q^2$ में रखने पर:
$$(3c)^2 = 3q^2 \implies 9c^2 = 3q^2 \implies q^2 = 3c^2$$
अतः $3$, $q^2$ को विभाजित करता है, जिससे $3$, $q$ को भी विभाजित करेगा।
4. इस प्रकार $p$ और $q$ दोनों का एक उभयनिष्ठ गुणनखंड $3$ है, जो इस तथ्य का विरोधाभास है कि $p$ और $q$ सह-अभाज्य हैं। अतः **$\sqrt{3}$ एक अपरिमेय संख्या है।**

**भाग 2: $2 + 5\sqrt{3}$ को अपरिमेय सिद्ध करना**
यदि संभव हो, तो मान लें कि $2 + 5\sqrt{3} = r$ एक परिमेय संख्या है। तब:
$$5\sqrt{3} = r - 2 \implies \sqrt{3} = \frac{r - 2}{5}$$
चूँकि $r, 2, 5$ परिमेय हैं, दायाँ पक्ष $\frac{r - 2}{5}$ परिमेय है, परंतु बायाँ पक्ष $\sqrt{3}$ अपरिमेय है (भाग 1 से)। यह विरोधाभास है। अतः **$2 + 5\sqrt{3}$ एक अपरिमेय संख्या है।** (इति सिद्धम्)', '**Part 1: Proving $\sqrt{3}$ is Irrational**
1. Assume the contrary: $\sqrt{3} = \frac{p}{q}$, where $p, q$ are coprime integers ($q \neq 0$, $\text{HCF}(p,q)=1$).
2. Squaring both sides gives $p^2 = 3q^2$. Thus $3$ divides $p^2$, so by Theorem 1.3, $3$ divides $p$.
3. Put $p = 3c$ ($c \in \mathbb{Z}$): $9c^2 = 3q^2 \implies q^2 = 3c^2$. Thus $3$ divides $q^2$, hence $3$ divides $q$.
4. Therefore $p$ and $q$ share a common factor $3$, contradicting that they are coprime. Hence **$\sqrt{3}$ is irrational**.

**Part 2: Proving $2 + 5\sqrt{3}$ is Irrational**
Assume $2 + 5\sqrt{3} = r$ is rational. Rearranging gives:
$$\sqrt{3} = \frac{r - 2}{5}$$
The RHS is rational whereas the LHS ($\sqrt{3}$) is irrational — a contradiction. Hence **$2 + 5\sqrt{3}$ is irrational**.',
    $json$[{"cue_hi":"p, q सह-अभाज्य (HCF = 1) अवश्य लिखें","cue_en":"State p, q coprime (HCF = 1) explicitly"},{"cue_hi":"p² = 3q² ⇒ 3 | p ⇒ p = 3c ⇒ 3 | q","cue_en":"p^2 = 3q^2 -> 3|p -> p=3c -> 3|q"},{"cue_hi":"भाग 2 में √3 को अकेला कर विरोधाभास दिखाएँ","cue_en":"Isolate sqrt(3) in Part 2 to expose contradiction"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"√3 = p/q (सह-अभाज्य, q ≠ 0) मानना और p² = 3q² प्राप्त करना","criterion_en":"Sets up coprime p/q and derives p^2 = 3q^2"},{"step_no":2,"marks":1.5,"criterion_hi":"p = 3c रखकर सिद्ध करना कि 3, p व q दोनों को विभाजित करता है","criterion_en":"Substitutes p = 3c to show 3 divides both p and q"},{"step_no":3,"marks":1,"criterion_hi":"विरोधाभास स्पष्ट कर √3 को अपरिमेय निष्कर्षित करना","criterion_en":"States contradiction clearly to conclude sqrt(3) is irrational"},{"step_no":4,"marks":1.5,"criterion_hi":"√3 = (r - 2)/5 द्वारा 2 + 5√3 को अपरिमेय सिद्ध करना","criterion_en":"Isolates sqrt(3) = (r - 2)/5 to prove 2 + 5sqrt(3) irrational"}]$json$::jsonb,
    NULL,
    true
  )
ON CONFLICT (id) DO UPDATE SET
  subject_id          = EXCLUDED.subject_id,
  chapter_id          = EXCLUDED.chapter_id,
  topic_tag           = EXCLUDED.topic_tag,
  bank_pool           = EXCLUDED.bank_pool,
  question_type       = EXCLUDED.question_type,
  difficulty_tier     = EXCLUDED.difficulty_tier,
  exam_year_tag       = EXCLUDED.exam_year_tag,
  q_hi                = EXCLUDED.q_hi,
  q_en                = EXCLUDED.q_en,
  options_json        = EXCLUDED.options_json,
  correct_option      = EXCLUDED.correct_option,
  clue_hi             = EXCLUDED.clue_hi,
  clue_en             = EXCLUDED.clue_en,
  explanation_hi      = EXCLUDED.explanation_hi,
  explanation_en      = EXCLUDED.explanation_en,
  model_answer_hi     = EXCLUDED.model_answer_hi,
  model_answer_en     = EXCLUDED.model_answer_en,
  memory_cues_json    = EXCLUDED.memory_cues_json,
  marking_scheme_json = EXCLUDED.marking_scheme_json,
  visual_asset_json   = EXCLUDED.visual_asset_json,
  is_published        = EXCLUDED.is_published;

-- #############################################################################
-- CHAPTER 2: BSEB-10-MATH-CH2 — Polynomials
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-math-ch2',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: बहुपद (Polynomials)",
  "title_en": "30-Second Mindmap: Polynomials",
  "read_time_seconds": 30,
  "central_node": {
    "id": "math2-root",
    "label_hi": "बहुपद p(x)",
    "label_en": "Polynomials p(x)",
    "subtitle_hi": "चर की घात पूर्ण संख्या · BSEB भार: 8 अंक",
    "subtitle_en": "Whole-Number Powers · BSEB Weightage: 8 Marks"
  },
  "branches": [
    {
      "id": "math2-b1",
      "label_hi": "1. घात एवं प्रकार",
      "label_en": "1. Degree & Types",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "math2-b1a",
          "label_hi": "रैखिक (घात 1): ax + b → अधिकतम 1 शून्यक",
          "label_en": "Linear (deg 1): ax + b -> at most 1 zero"
        },
        {
          "id": "math2-b1b",
          "label_hi": "द्विघात (घात 2): ax² + bx + c → अधिकतम 2 शून्यक",
          "label_en": "Quadratic (deg 2): ax^2+bx+c -> at most 2 zeroes"
        },
        {
          "id": "math2-b1c",
          "label_hi": "त्रिघात (घात 3): ax³ + bx² + cx + d → अधिकतम 3 शून्यक",
          "label_en": "Cubic (deg 3): ax^3+bx^2+cx+d -> at most 3 zeroes"
        }
      ]
    },
    {
      "id": "math2-b2",
      "label_hi": "2. ज्यामितीय अर्थ (आलेख)",
      "label_en": "2. Geometrical Meaning",
      "color": "#047857",
      "children": [
        {
          "id": "math2-b2a",
          "label_hi": "y = p(x) का ग्राफ़ X-अक्ष को जितने बिंदुओं पर काटे = शून्यकों की संख्या",
          "label_en": "Number of X-axis intersections of y = p(x) = number of zeroes"
        },
        {
          "id": "math2-b2b",
          "label_hi": "द्विघात का ग्राफ़ परवलय (Parabola): a > 0 ऊपर, a < 0 नीचे",
          "label_en": "Quadratic graph is a parabola: opens up (a > 0) or down (a < 0)"
        }
      ]
    },
    {
      "id": "math2-b3",
      "label_hi": "3. शून्यक व गुणांक संबंध",
      "label_en": "3. Zeroes & Coefficients",
      "color": "#B45309",
      "formula_latex": "\\alpha + \\beta = -\\frac{b}{a}, \\; \\alpha\\beta = \\frac{c}{a}",
      "children": [
        {
          "id": "math2-b3a",
          "label_hi": "द्विघात निर्माण: k[x² − (α+β)x + αβ]",
          "label_en": "Form quadratic: k[x^2 - (alpha+beta)x + alpha*beta]"
        },
        {
          "id": "math2-b3b",
          "label_hi": "त्रिघात: α+β+γ = -b/a, Σ(αβ) = c/a, αβγ = -d/a",
          "label_en": "Cubic: sum = -b/a, pairwise = c/a, product = -d/a"
        }
      ]
    },
    {
      "id": "math2-b4",
      "label_hi": "4. विभाजन एल्गोरिथ्म",
      "label_en": "4. Division Algorithm",
      "color": "#B91C1C",
      "formula_latex": "p(x) = g(x) \\cdot q(x) + r(x)",
      "children": [
        {
          "id": "math2-b4a",
          "label_hi": "या तो r(x) = 0 या घात r(x) < घात g(x)",
          "label_en": "Either r(x) = 0 or deg r(x) < deg g(x)"
        },
        {
          "id": "math2-b4b",
          "label_hi": "यदि r(x) = 0, तो g(x) बहुपद p(x) का गुणनखंड है",
          "label_en": "If r(x) = 0, g(x) is an exact factor of p(x)"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "math2-sec1",
    "order": 1,
    "heading_hi": "1. बहुपद की पहचान और शून्यकों का ज्यामितीय (ग्राफीय) अर्थ",
    "heading_en": "1. Identifying Polynomials & Geometrical Meaning of Zeroes",
    "analogy_hi": "पटना के गांधी सेतु के नीचे गंगा की सतह को **X-अक्ष** मान लीजिए और पुल की मेहराब (Arch) को **बहुपद $y = p(x)$ का ग्राफ़**! मेहराब के स्तंभ जहाँ-जहाँ पानी की सतह (X-अक्ष) को छूते या काटते हैं, उन बिंदुओं पर ऊँचाई $y = 0$ हो जाती है — गणित में वही बिंदु उस बहुपद के **शून्यक (Zeroes)** कहलाते हैं!",
    "analogy_en": "Picture the Ganga river surface under Patna's bridge as the **X-axis** and the bridge arch as the graph of **$y = p(x)$**. Every spot where the arch meets or crosses the water level has height $y = 0$ — those exact X-coordinates are the **Zeroes** of the polynomial!",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "शून्यकों का ज्यामितीय अर्थ: y = p(x) का ग्राफ़ बनाम X-अक्ष कटान बिंदु",
      "title_en": "Geometrical Meaning of Zeroes: Graph of y = p(x) vs X-Axis Intersections",
      "caption_hi": "बायाँ परवलय X-अक्ष को 2 बिंदुओं पर काटता है (2 शून्यक); दायाँ त्रिघात वक्र 3 बिंदुओं पर काटता है (3 शून्यक)।",
      "caption_en": "Left parabola cuts X-axis at 2 points (2 zeroes); right cubic wave cuts X-axis at 3 points (3 zeroes).",
      "viewBox": "0 0 640 250",
      "elements": [
        {
          "kind": "rect",
          "x": 18,
          "y": 16,
          "width": 292,
          "height": 218,
          "rx": 10,
          "fill": "#F8FAFC",
          "stroke": "#CBD5E1",
          "strokeWidth": 1.5
        },
        {
          "kind": "arrow",
          "x1": 38,
          "y1": 155,
          "x2": 292,
          "y2": 155,
          "stroke": "#334155",
          "strokeWidth": 1.8
        },
        {
          "kind": "arrow",
          "x1": 165,
          "y1": 218,
          "x2": 165,
          "y2": 36,
          "stroke": "#334155",
          "strokeWidth": 1.8
        },
        {
          "kind": "path",
          "d": "M 75 56 Q 165 280 255 56",
          "fill": "none",
          "stroke": "#1E3A8A",
          "strokeWidth": 3
        },
        {
          "kind": "circle",
          "cx": 120,
          "cy": 155,
          "r": 5.5,
          "fill": "#059669"
        },
        {
          "kind": "circle",
          "cx": 210,
          "cy": 155,
          "r": 5.5,
          "fill": "#059669"
        },
        {
          "kind": "label",
          "x": 165,
          "y": 204,
          "text_hi": "द्विघात: 2 शून्यक (α, β)",
          "text_en": "Quadratic: 2 Zeroes (α, β)",
          "fill": "#1E3A8A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 288,
          "y": 147,
          "text_hi": "X",
          "text_en": "X",
          "fill": "#334155",
          "fontSize": 12,
          "anchor": "end",
          "bold": true
        },
        {
          "kind": "rect",
          "x": 330,
          "y": 16,
          "width": 292,
          "height": 218,
          "rx": 10,
          "fill": "#F8FAFC",
          "stroke": "#CBD5E1",
          "strokeWidth": 1.5
        },
        {
          "kind": "arrow",
          "x1": 350,
          "y1": 135,
          "x2": 604,
          "y2": 135,
          "stroke": "#334155",
          "strokeWidth": 1.8
        },
        {
          "kind": "arrow",
          "x1": 477,
          "y1": 218,
          "x2": 477,
          "y2": 36,
          "stroke": "#334155",
          "strokeWidth": 1.8
        },
        {
          "kind": "path",
          "d": "M 378 205 C 405 45, 445 45, 477 135 C 509 225, 549 225, 578 55",
          "fill": "none",
          "stroke": "#B45309",
          "strokeWidth": 3
        },
        {
          "kind": "circle",
          "cx": 394,
          "cy": 135,
          "r": 5.5,
          "fill": "#DC2626"
        },
        {
          "kind": "circle",
          "cx": 477,
          "cy": 135,
          "r": 5.5,
          "fill": "#DC2626"
        },
        {
          "kind": "circle",
          "cx": 560,
          "cy": 135,
          "r": 5.5,
          "fill": "#DC2626"
        },
        {
          "kind": "label",
          "x": 477,
          "y": 204,
          "text_hi": "त्रिघात: 3 शून्यक (α, β, γ)",
          "text_en": "Cubic: 3 Zeroes (α, β, γ)",
          "fill": "#B45309",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 600,
          "y": 127,
          "text_hi": "X",
          "text_en": "X",
          "fill": "#334155",
          "fontSize": 12,
          "anchor": "end",
          "bold": true
        }
      ]
    },
    "concept_md_hi": "### कौन-सा व्यंजक बहुपद (Polynomial) है और कौन नहीं? (BSEB का हर साल का OMR प्रश्न!)\nकिसी बीजीय व्यंजक के बहुपद होने की एकमात्र अटल शर्त: **चर $x$ की प्रत्येक घात एक पूर्ण संख्या ($0, 1, 2, 3, \\dots$) होनी चाहिए!**\n- **बहुपद हैं:** $3x^2 - 5x + 7$, $\\sqrt{2}x^2 + 3x - 1$ (ध्यान दें: $\\sqrt{2}$ गुणांक है, $x$ वर्गमूल के बाहर है!), $5$ (अचर बहुपद, घात $= 0$)।\n- **बहुपद नहीं हैं:**\n  - $x + \\frac{1}{x} = x + x^{-1}$ (ऋणात्मक घात $-1$)\n  - $3\\sqrt{x} + 2 = 3x^{1/2} + 2$ (भिन्नात्मक घात $1/2$)\n  - $\\frac{1}{x^2 - 1}$ (चर हर में है)\n\n### शून्यक (Zero) की परिभाषा\nवास्तविक संख्या $k$, बहुपद $p(x)$ का शून्यक कहलाती है यदि **$p(k) = 0$**।\n- ज्यामितीय रूप से, $y = p(x)$ का आलेख **X-अक्ष** को जितने बिंदुओं पर काटता या स्पर्श करता है, उतने ही उसके वास्तविक शून्यक होते हैं (Y-अक्ष के कटान को **कभी न गिनें!**)।\n- घात $n$ वाले बहुपद के **अधिकतम $n$** शून्यक हो सकते हैं।",
    "concept_md_en": "### When is an Expression a Polynomial? (Guaranteed Annual BSEB MCQ!)\nA single golden rule: **every exponent of the variable $x$ must be a whole number ($0, 1, 2, 3, \\dots$)!**\n- **Valid polynomials:** $3x^2 - 5x + 7$, $\\sqrt{2}\\,x^2 + 3x - 1$ (here $\\sqrt{2}$ is a constant coefficient, NOT on $x$!), and non-zero constants like $5$ (degree $0$).\n- **NOT polynomials:** $x + \\frac{1}{x}$ (power $-1$), $3\\sqrt{x} + 2$ (power $1/2$), $\\frac{1}{x-1}$ (variable in denominator).\n\n### Definition & Graphical Rule of Zeroes\nA real number $k$ is a zero of $p(x)$ if **$p(k) = 0$**. Graphically, the number of zeroes of $y = p(x)$ equals the number of points where the curve cuts or touches the **X-axis** (never count Y-axis crossings!). A degree-$n$ polynomial has **at most $n$** real zeroes.",
    "exam_tip_hi": "OMR में अक्सर $\\sqrt{2}x^2 + 5x + 1$ और $2x^2 + \\sqrt{x} + 1$ साथ दिए जाते हैं — याद रखें $\\sqrt{2}$ चलने योग्य है, पर $\\sqrt{x}$ बहुपद नहीं है!",
    "exam_tip_en": "Watch the OMR trap: $\\sqrt{2}\\,x^2 + 5x + 1$ IS a polynomial (root on constant), while $2x^2 + \\sqrt{x} + 1$ is NOT (root on variable $x$)!",
    "glossary_terms": [
      {
        "term_hi": "बहुपद की घात (Degree)",
        "term_en": "Degree of a Polynomial",
        "pronunciation_hi": "ब-हु-पद की घात",
        "definition_hi": "बहुपद $p(x)$ में चर $x$ की अधिकतम घातांक को बहुपद की घात कहते हैं।",
        "definition_en": "The highest power of the variable $x$ appearing in the polynomial $p(x)$."
      },
      {
        "term_hi": "शून्यक (Zero of Polynomial)",
        "term_en": "Zero of a Polynomial",
        "pronunciation_hi": "शून-यक",
        "definition_hi": "चर $x$ का वह मान $k$ जिसके लिए बहुपद का मान शून्य ($p(k) = 0$) हो जाए।",
        "definition_en": "A value $k$ of variable $x$ such that $p(k) = 0$."
      }
    ],
    "quick_check": {
      "q_hi": "यदि $y = p(x)$ का आलेख X-अक्ष के समानांतर एक सीधी रेखा हो (जो X-अक्ष पर न हो), तो शून्यकों की संख्या कितनी होगी?",
      "q_en": "If the graph of $y = p(x)$ is a horizontal line parallel to (and not on) the X-axis, how many zeroes does it have?",
      "answer_hi": "**$0$ (शून्य)**, क्योंकि रेखा X-अक्ष को एक भी बिंदु पर नहीं काटती।",
      "answer_en": "**$0$ (zero)**, because the line never intersects the X-axis."
    }
  },
  {
    "id": "math2-sec2",
    "order": 2,
    "heading_hi": "2. द्विघात एवं त्रिघात बहुपद के शून्यकों व गुणांकों का संबंध",
    "heading_en": "2. Relationship Between Zeroes and Coefficients (Quadratic & Cubic)",
    "analogy_hi": "मान लीजिए आपको किसी द्विघात बहुपद के दो शून्यकों $\\alpha$ और $\\beta$ का केवल **जोड़** और **गुणा** जानना है — तो पूरा गुणनखंड तोड़कर समय क्यों बर्बाद करें? गुणांक $a, b, c$ सीधे एक्स-रे की तरह बता देते हैं: योग $= -\\frac{b}{a}$ और गुणनफल $= \\frac{c}{a}$!",
    "analogy_en": "Why factor an entire polynomial just to find $\\alpha + \\beta$ or $\\alpha\\beta$? The coefficients $a, b, c$ act like an instant shortcut giving sum $= -\\frac{b}{a}$ and product $= \\frac{c}{a}$ in two seconds!",
    "visual_diagram": {
      "type": "FORMULA_CARD",
      "title_hi": "शून्यक–गुणांक संबंध एवं सममित सर्वसमिकाएँ (BSEB स्कोरर सूत्र)",
      "title_en": "Zero–Coefficient Relations & Symmetric Identities (BSEB High-Yield)",
      "formulas": [
        {
          "latex": "\\alpha + \\beta = -\\frac{b}{a}, \\qquad \\alpha\\beta = \\frac{c}{a}",
          "meaning_hi": "द्विघात बहुपद ax² + bx + c के शून्यकों का योग और गुणनफल",
          "meaning_en": "Sum and product of zeroes of quadratic ax^2 + bx + c",
          "example_hi": "x² - 7x + 12 के लिए α + β = 7 तथा αβ = 12",
          "example_en": "For x^2 - 7x + 12: alpha + beta = 7, alpha*beta = 12"
        },
        {
          "latex": "p(x) = k\\big[x^2 - (\\alpha + \\beta)x + \\alpha\\beta\\big]",
          "meaning_hi": "दिए गए शून्यकों (या योग व गुणनफल) से द्विघात बहुपद बनाने का सूत्र",
          "meaning_en": "Constructing a quadratic polynomial from sum and product of zeroes",
          "example_hi": "यदि योग = 1/4, गुणनफल = -1 ⇒ 4[x² - (1/4)x - 1] = 4x² - x - 4",
          "example_en": "Sum = 1/4, product = -1 => 4x^2 - x - 4"
        },
        {
          "latex": "\\frac{1}{\\alpha} + \\frac{1}{\\beta} = \\frac{\\alpha + \\beta}{\\alpha\\beta} = -\\frac{b}{c}",
          "meaning_hi": "शून्यकों के व्युत्क्रमों का योग (हर साल BSEB OMR में!)",
          "meaning_en": "Sum of reciprocals of zeroes (tested almost every year in BSEB!)",
          "example_hi": "x² + x - 2 के लिए 1/α + 1/β = -1/(-2) = 1/2",
          "example_en": "For x^2 + x - 2: 1/alpha + 1/beta = -1/(-2) = 1/2"
        },
        {
          "latex": "\\alpha^2 + \\beta^2 = (\\alpha + \\beta)^2 - 2\\alpha\\beta",
          "meaning_hi": "शून्यकों के वर्गों का योग निकालने की सर्वसमिका",
          "meaning_en": "Sum of squares of zeroes identity",
          "example_hi": "यदि α+β = 5, αβ = 6 ⇒ α² + β² = 25 - 12 = 13",
          "example_en": "If sum = 5, product = 6 => alpha^2 + beta^2 = 25 - 12 = 13"
        },
        {
          "latex": "\\alpha+\\beta+\\gamma = -\\frac{b}{a},\\; \\alpha\\beta+\\beta\\gamma+\\gamma\\alpha = \\frac{c}{a},\\; \\alpha\\beta\\gamma = -\\frac{d}{a}",
          "meaning_hi": "त्रिघात बहुपद ax³ + bx² + cx + d के तीनों संबंध",
          "meaning_en": "Three relations for cubic polynomial ax^3 + bx^2 + cx + d",
          "example_hi": "चिह्न क्रम याद रखें: −, +, − (वैकल्पिक चिह्न!)",
          "example_en": "Remember alternating signs: -, +, -"
        }
      ]
    },
    "concept_md_hi": "### द्विघात बहुपद के शून्यक निकालना व संबंध की सत्यता जाँचना (BSEB 2M पक्का)\n**उदाहरण:** $p(x) = 6x^2 - 7x - 3$ के शून्यक ज्ञात करें और गुणांकों से संबंध सत्यापित करें।\n- यहाँ $a = 6, b = -7, c = -3$। गुणा $ac = -18$, जोड़ $b = -7 \\implies -9$ और $+2$।\n- $6x^2 - 9x + 2x - 3 = 3x(2x - 3) + 1(2x - 3) = (2x - 3)(3x + 1)$।\n- शून्यक: $2x - 3 = 0 \\implies \\alpha = \\frac{3}{2}$ और $3x + 1 = 0 \\implies \\beta = -\\frac{1}{3}$।\n- **सत्यापन:**\n  - $\\alpha + \\beta = \\frac{3}{2} - \\frac{1}{3} = \\frac{9 - 2}{6} = \\frac{7}{6}$ तथा $-\\frac{b}{a} = -\\frac{-7}{6} = \\frac{7}{6}$ (सत्य!)\n  - $\\alpha\\beta = \\frac{3}{2} \\times \\left(-\\frac{1}{3}\\right) = -\\frac{1}{2}$ तथा $\\frac{c}{a} = \\frac{-3}{6} = -\\frac{1}{2}$ (सत्य!)\n\n### विशेष प्रकार के द्विघात बहुपद (बिना $b$ या बिना $c$ वाले)\n- **$t^2 - 15 = 0$:** $(t - \\sqrt{15})(t + \\sqrt{15}) = 0 \\implies t = \\sqrt{15}, -\\sqrt{15}$।\n- **$4u^2 + 8u = 0$:** $4u(u + 2) = 0 \\implies u = 0, -2$।",
    "concept_md_en": "### Finding Zeroes & Verifying Relations (Guaranteed BSEB 2-Marker)\n**Example:** Find zeroes of $6x^2 - 7x - 3$ ($a=6, b=-7, c=-3$).\n- Split $-7x = -9x + 2x$: $(2x - 3)(3x + 1) = 0 \\implies \\alpha = \\frac{3}{2}, \\beta = -\\frac{1}{3}$.\n- **Verification:** $\\alpha + \\beta = \\frac{3}{2} - \\frac{1}{3} = \\frac{7}{6} = -\\frac{b}{a}$, and $\\alpha\\beta = -\\frac{1}{2} = \\frac{c}{a}$.\n\n### Special Missing-Term Quadratics\n- **$t^2 - 15 = 0$:** Use $a^2 - b^2 \\implies t = \\pm\\sqrt{15}$.\n- **$4u^2 + 8u = 0$:** Factor $4u(u + 2) = 0 \\implies u = 0, -2$.",
    "exam_tip_hi": "OMR में यदि प्रश्न कहे **\"शून्यक $\\alpha = 2$ और $\\beta = -3$ हैं\"**, तो पहले योग ($-1$) और गुणा ($-6$) निकालें; पर यदि कहे **\"शून्यकों का योग $2$ और गुणनफल $-3$ है\"**, तो सीधे $x^2 - 2x - 3$ लिखें! प्रश्न ध्यान से पढ़ें!",
    "exam_tip_en": "Read carefully: \"Zeroes are $2$ and $-3$\" requires computing sum/product first; \"Sum is $2$ and product is $-3$\" plugs directly into $x^2 - Sx + P$!",
    "glossary_terms": [
      {
        "term_hi": "गुणांक (Coefficient)",
        "term_en": "Coefficient",
        "pronunciation_hi": "गु-णांक",
        "definition_hi": "बहुपद के किसी पद में चर के साथ गुणा होने वाली वास्तविक अचर संख्या (जैसे $ax^2$ में $a$)।",
        "definition_en": "The constant numerical factor multiplying a variable power in a polynomial term."
      },
      {
        "term_hi": "द्विघात बहुपद (Quadratic Polynomial)",
        "term_en": "Quadratic Polynomial",
        "pronunciation_hi": "द्वि-घात ब-हु-पद",
        "definition_hi": "घात $2$ का बहुपद $ax^2 + bx + c$ जहाँ $a \\neq 0$।",
        "definition_en": "A degree-$2$ polynomial $ax^2 + bx + c$ with $a \\neq 0$."
      }
    ],
    "quick_check": {
      "q_hi": "यदि बहुपद $x^2 - 2x - 3$ के शून्यक $\\alpha, \\beta$ हों, तो $\\frac{1}{\\alpha} + \\frac{1}{\\beta}$ का मान क्या होगा?",
      "q_en": "If $\\alpha, \\beta$ are zeroes of $x^2 - 2x - 3$, what is $\\frac{1}{\\alpha} + \\frac{1}{\\beta}$?",
      "answer_hi": "$\\frac{1}{\\alpha} + \\frac{1}{\\beta} = -\\frac{b}{c} = -\\frac{-2}{-3} = -\\frac{2}{3}$।",
      "answer_en": "$\\frac{1}{\\alpha} + \\frac{1}{\\beta} = -\\frac{b}{c} = -\\frac{-2}{-3} = -\\frac{2}{3}$."
    }
  },
  {
    "id": "math2-sec3",
    "order": 3,
    "heading_hi": "3. बहुपदों के लिए विभाजन एल्गोरिथ्म (Division Algorithm for Polynomials)",
    "heading_en": "3. Division Algorithm for Polynomials",
    "analogy_hi": "जिस तरह संख्या $25$ को $4$ से भाग देने पर $25 = 4 \\times 6 + 1$ मिलता है (शेष $1 < 4$), उसी तरह बड़े बहुपद $p(x)$ को छोटे बहुपद $g(x)$ से भाग देने पर $p(x) = g(x) \\cdot q(x) + r(x)$ मिलता है — बस यहाँ आकार की जगह **घात (Degree)** छोटी होती जाती है!",
    "analogy_en": "Just like integer division $25 = 4 \\times 6 + 1$ (remainder smaller than divisor), polynomial division yields $p(x) = g(x) \\cdot q(x) + r(x)$ where the **degree** of remainder $r(x)$ drops strictly below the degree of $g(x)$!",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "बहुपद लंबी विभाजन के 4 अचूक चरण (गलती शून्य!)",
      "title_en": "4 Error-Free Steps of Polynomial Long Division",
      "direction": "TB",
      "steps": [
        {
          "id": "pd1",
          "label_hi": "चरण 1: भाज्य p(x) व भाजक g(x) को घटती घात के क्रम में सजाएँ",
          "label_en": "Step 1: Arrange p(x) and g(x) in descending powers of x",
          "detail_hi": "मानक क्रम अनिवार्य है (जैसे x³ - 3x² + 5x - 3)",
          "detail_en": "Standard descending order is mandatory (e.g. x^3 - 3x^2 + 5x - 3)",
          "accent": "indigo"
        },
        {
          "id": "pd2",
          "label_hi": "चरण 2: भागफल का पद = (भाज्य का पहला पद) / (भाजक का पहला पद)",
          "label_en": "Step 2: Quotient term = (leading term of dividend) / (leading term of divisor)",
          "detail_hi": "उदाहरण: x³ / x² = x",
          "detail_en": "Example: x^3 / x^2 = x",
          "accent": "amber"
        },
        {
          "id": "pd3",
          "label_hi": "चरण 3: प्राप्त पद से पूरे g(x) में गुणा करें और चिह्न बदलकर घटाएँ",
          "label_en": "Step 3: Multiply entire g(x) by term, flip signs, and subtract",
          "detail_hi": "समान घात वाले पदों को ठीक एक-दूसरे के नीचे लिखें",
          "detail_en": "Align like powers strictly in vertical columns",
          "accent": "emerald"
        },
        {
          "id": "pd4",
          "label_hi": "चरण 4: जब r(x) = 0 या r(x) की घात g(x) से कम हो जाए तो रुकें!",
          "label_en": "Step 4: Stop when r(x) = 0 or degree of r(x) is less than g(x)",
          "detail_hi": "जाँच: p(x) = g(x)·q(x) + r(x) सत्यापित करें",
          "detail_en": "Verify p(x) = g(x)*q(x) + r(x)",
          "accent": "slate"
        }
      ],
      "edges": [
        {
          "from": "pd1",
          "to": "pd2"
        },
        {
          "from": "pd2",
          "to": "pd3"
        },
        {
          "from": "pd3",
          "to": "pd4"
        }
      ]
    },
    "concept_md_hi": "### बहुपद विभाजन एल्गोरिथ्म का कथन\nयदि $p(x)$ और $g(x)$ कोई दो बहुपद हैं जहाँ $g(x) \\neq 0$, तो हम ऐसे अद्वितीय बहुपद $q(x)$ और $r(x)$ प्राप्त कर सकते हैं कि:\n$$p(x) = g(x) \\cdot q(x) + r(x)$$\nजहाँ या तो $r(x) = 0$ है, अथवा $\\text{deg}\\,r(x) < \\text{deg}\\,g(x)$।\n\n### घात नियम (BSEB OMR का फेवरेट प्रश्न!)\nयदि $\\text{deg}\\,p(x) = m$ और $\\text{deg}\\,g(x) = n$ ($m \\ge n$), तो:\n$$\\text{deg}\\,q(x) = m - n$$\n- उदाहरण: यदि $\\text{deg}\\,p(x) = 6$ और $\\text{deg}\\,g(x) = 2$, तो $\\frac{p(x)}{g(x)}$ (भागफल) की घात $= 6 - 2 = 4$ होगी! **(BSEB 2021, 2023, 2024)**\n\n### गुणनखंड प्रमेय का उपयोग\nयदि $p(x)$ को $(x - a)$ से भाग देने पर शेषफल $r = p(a) = 0$ हो, तो $(x - a)$ बहुपद $p(x)$ का एक **गुणनखंड** होता है। इसी से 4-घात वाले बहुपद के शेष दो शून्यक निकाले जाते हैं!",
    "concept_md_en": "### Statement of the Division Algorithm\nFor any polynomials $p(x)$ and $g(x)$ with $g(x) \\neq 0$, there exist unique polynomials $q(x)$ and $r(x)$ such that:\n$$p(x) = g(x) \\cdot q(x) + r(x)$$\nwhere either $r(x) = 0$ or $\\text{deg}\\,r(x) < \\text{deg}\\,g(x)$.\n\n### Degree Subtraction Rule (BSEB OMR Favourite!)\nIf $\\text{deg}\\,p(x) = m$ and $\\text{deg}\\,g(x) = n$ ($m \\ge n$), then $\\text{deg}\\,q(x) = m - n$. For example, degree $6$ divided by degree $2$ yields quotient degree $6 - 2 = 4$! **(BSEB 2021, 2023, 2024)**\n\n### Factor Theorem Link\nIf $r(x) = 0$, then $g(x)$ is a factor of $p(x)$. Knowing two zeroes $\\alpha, \\beta$ of a biquadratic polynomial lets us divide by $(x - \\alpha)(x - \\beta)$ to find the remaining two zeroes!",
    "exam_tip_hi": "बहुपद विभाजन में 90% गलतियाँ **घटाते समय चिह्न न बदलने** से होती हैं — नीचे वाली पंक्ति के हर पद का चिह्न ($+ \\leftrightarrow -$) गोले में बदलकर लिखें!",
    "exam_tip_en": "90% of polynomial division mistakes happen during subtraction — circle the flipped signs ($+ \\leftrightarrow -$) under every term of the subtracted row!",
    "glossary_terms": [
      {
        "term_hi": "भागफल बहुपद (Quotient Polynomial)",
        "term_en": "Quotient Polynomial",
        "pronunciation_hi": "भाग-फल ब-हु-पद",
        "definition_hi": "$p(x)$ को $g(x)$ से विभाजित करने पर प्राप्त बहुपद $q(x)$, जिसकी घात $\\text{deg}\\,p - \\text{deg}\\,g$ होती है।",
        "definition_en": "The resulting polynomial $q(x)$ upon dividing $p(x)$ by $g(x)$, with degree $\\text{deg}\\,p - \\text{deg}\\,g$."
      },
      {
        "term_hi": "शेषफल बहुपद (Remainder Polynomial)",
        "term_en": "Remainder Polynomial",
        "pronunciation_hi": "शेष-फल ब-हु-पद",
        "definition_hi": "विभाजन के अंत में बचा बहुपद $r(x)$, जिसकी घात हमेशा भाजक $g(x)$ से कम होती है (या $r(x) = 0$)।",
        "definition_en": "The leftover polynomial $r(x)$ after division, either $0$ or strictly lower in degree than $g(x)$."
      }
    ],
    "quick_check": {
      "q_hi": "यदि $p(x)$ की घात $7$ और $g(x)$ की घात $3$ हो, तो भागफल $q(x)$ की घात क्या होगी?",
      "q_en": "If $\\text{deg}\\,p(x) = 7$ and $\\text{deg}\\,g(x) = 3$, what is $\\text{deg}\\,q(x)$?",
      "answer_hi": "$7 - 3 = 4$।",
      "answer_en": "$7 - 3 = 4$."
    }
  },
  {
    "id": "math2-sec4",
    "order": 4,
    "heading_hi": "4. रैखिक, द्विघात और त्रिघात बहुपद की संपूर्ण तुलना",
    "heading_en": "4. Complete Comparison: Linear vs Quadratic vs Cubic Polynomials",
    "analogy_hi": "एक ही तालिका में तीनों बहुपदों की घात, मानक रूप, आलेख का आकार और शून्यकों की अधिकतम संख्या देख लेने से परीक्षा से पहले पूरा अध्याय 15 सेकंड में पक्का हो जाता है!",
    "analogy_en": "Seeing linear, quadratic, and cubic polynomials side-by-side in one chart locks in their degrees, graph shapes, and coefficient relations in 15 seconds before the exam!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "रैखिक, द्विघात और त्रिघात बहुपद का तुलनात्मक मास्टर चार्ट",
      "title_en": "Master Comparison Chart: Linear vs Quadratic vs Cubic Polynomials",
      "headers_hi": [
        "विशेषता",
        "रैखिक बहुपद",
        "द्विघात बहुपद",
        "त्रिघात बहुपद"
      ],
      "headers_en": [
        "Feature",
        "Linear Polynomial",
        "Quadratic Polynomial",
        "Cubic Polynomial"
      ],
      "rows": [
        {
          "cells_hi": [
            "अधिकतम घात (Degree)",
            "1",
            "2",
            "3"
          ],
          "cells_en": [
            "Degree",
            "1",
            "2",
            "3"
          ]
        },
        {
          "cells_hi": [
            "मानक रूप (a ≠ 0)",
            "ax + b",
            "ax² + bx + c",
            "ax³ + bx² + cx + d"
          ],
          "cells_en": [
            "Standard Form (a ≠ 0)",
            "ax + b",
            "ax^2 + bx + c",
            "ax^3 + bx^2 + cx + d"
          ]
        },
        {
          "cells_hi": [
            "अधिकतम वास्तविक शून्यक",
            "1",
            "2",
            "3"
          ],
          "cells_en": [
            "Max Real Zeroes",
            "1",
            "2",
            "3"
          ]
        },
        {
          "cells_hi": [
            "आलेख (Graph) का आकार",
            "सरल रेखा (Straight line)",
            "परवलय (Parabola)",
            "S-आकार वक्र (Cubic curve)"
          ],
          "cells_en": [
            "Graph Shape",
            "Straight line",
            "Parabola",
            "S-shaped cubic curve"
          ]
        },
        {
          "cells_hi": [
            "शून्यकों का योग",
            "x = -b/a (एकल शून्यक)",
            "α + β = -b/a",
            "α + β + γ = -b/a"
          ],
          "cells_en": [
            "Sum of Zeroes",
            "Single zero x = -b/a",
            "alpha + beta = -b/a",
            "alpha + beta + gamma = -b/a"
          ]
        },
        {
          "cells_hi": [
            "शून्यकों का गुणनफल",
            "लागू नहीं",
            "αβ = c/a",
            "αβγ = -d/a"
          ],
          "cells_en": [
            "Product of Zeroes",
            "N/A",
            "alpha*beta = c/a",
            "alpha*beta*gamma = -d/a"
          ]
        }
      ]
    },
    "concept_md_hi": "### अचर और शून्य बहुपद का सूक्ष्म अंतर (Topper OMR Trap!)\n- **अचर बहुपद (Non-zero constant polynomial):** जैसे $p(x) = 7 = 7x^0$। इसकी घात **$0$** होती है और इसका **कोई शून्यक नहीं** होता।\n- **शून्य बहुपद (Zero polynomial):** $p(x) = 0$। इसकी घात **अपरिभाषित (Not defined)** होती है।\n\n### परवलय $y = ax^2 + bx + c$ के खुलने की दिशा\n- यदि $a > 0$ (जैसे $x^2 - 4$), तो परवलय **ऊपर की ओर** खुलता है ($\\cup$-आकार)।\n- यदि $a < 0$ (जैसे $-x^2 + 4$), तो परवलय **नीचे की ओर** खुलता है ($\\cap$-आकार)।\n- यदि किसी द्विघात बहुपद के दोनों शून्यक धनात्मक हों तो $a, b, c$ के चिह्न $(+, -, +)$ या $(-, +, -)$ होंगे; यदि $a, b, c$ तीनों धनात्मक हों तो दोनों वास्तविक शून्यक **ऋणात्मक** होते हैं!",
    "concept_md_en": "### Constant vs Zero Polynomial (Topper OMR Trap!)\n- **Non-zero constant polynomial** (e.g., $p(x) = 7 = 7x^0$): Degree $= 0$, has **no zeroes**.\n- **Zero polynomial** ($p(x) = 0$): Degree is **undefined**.\n\n### Parabola Direction & Sign of Zeroes\n- For $y = ax^2 + bx + c$: $a > 0$ opens **upwards**, $a < 0$ opens **downwards**.\n- If $a, b, c$ are all positive (and $D \\ge 0$), then $\\alpha + \\beta = -b/a < 0$ and $\\alpha\\beta = c/a > 0$, forcing **both zeroes to be negative**!",
    "exam_tip_hi": "BSEB का टॉप-लेवल OMR प्रश्न: \"द्विघात बहुपद $x^2 + 99x + 127$ के शून्यक कैसे होंगे?\" चूँकि योग $= -99 < 0$ और गुणनफल $= +127 > 0$, अतः **दोनों शून्यक ऋणात्मक** होंगे!",
    "exam_tip_en": "Classic Topper MCQ: For $x^2 + 99x + 127$, sum $= -99 < 0$ and product $= +127 > 0$, so **both zeroes are negative**!",
    "glossary_terms": [
      {
        "term_hi": "त्रिघात बहुपद (Cubic Polynomial)",
        "term_en": "Cubic Polynomial",
        "pronunciation_hi": "त्रि-घात ब-हु-पद",
        "definition_hi": "घात $3$ का बहुपद $ax^3 + bx^2 + cx + d$ ($a \\neq 0$), जिसके अधिकतम $3$ वास्तविक शून्यक होते हैं।",
        "definition_en": "A degree-$3$ polynomial $ax^3 + bx^2 + cx + d$ ($a \\neq 0$) having at most $3$ real zeroes."
      },
      {
        "term_hi": "परवलय (Parabola)",
        "term_en": "Parabola",
        "pronunciation_hi": "प-र-व-लय",
        "definition_hi": "द्विघात बहुपद $y = ax^2 + bx + c$ के आलेख से बनने वाला U-आकार का सममित वक्र।",
        "definition_en": "The symmetric U-shaped curve formed by graphing a quadratic polynomial $y = ax^2 + bx + c$."
      }
    ],
    "quick_check": {
      "q_hi": "शून्येतर अचर बहुपद $p(x) = 5$ की घात कितनी होती है?",
      "q_en": "What is the degree of the non-zero constant polynomial $p(x) = 5$?",
      "answer_hi": "**$0$** (क्योंकि $5 = 5x^0$)।",
      "answer_en": "**$0$** (since $5 = 5x^0$)."
    }
  },
  {
    "id": "math2-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (NCERT/SCERT बिहार) के संपूर्ण अभ्यास हल एवं प्रमुख संख्यात्मक उदाहरण",
    "heading_en": "5. Complete NCERT/SCERT Bihar Textbook Exercise Solutions & Key Numericals",
    "analogy_hi": "प्रश्नावली 2.1 (ग्राफ़ पढ़ना), प्रश्नावली 2.2 (शून्यक निकालना व बहुपद बनाना) और प्रश्नावली 2.3 (बहुपद विभाजन) से सीधे बिहार बोर्ड के 2-अंक व 5-अंक के प्रश्न बनते हैं।",
    "analogy_en": "Exercises 2.1 (reading graphs), 2.2 (zeroes & forming quadratics), and 2.3 (polynomial division) feed directly into BSEB 2-mark and 5-mark exam questions.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "प्रश्नावली 2.1 – 2.3: प्रमुख NCERT/SCERT प्रश्नों के सटीक उत्तर",
      "title_en": "Exercises 2.1 – 2.3: Key NCERT/SCERT Worked Solutions Matrix",
      "headers_hi": [
        "प्रश्नावली / प्रश्न",
        "प्रश्न का सार",
        "हल का मुख्य चरण",
        "अंतिम उत्तर"
      ],
      "headers_en": [
        "Exercise / Q",
        "Problem Summary",
        "Key Step",
        "Final Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "Ex 2.2 Q1(i)",
            "x² - 2x - 8 के शून्यक",
            "(x - 4)(x + 2) = 0",
            "4 तथा -2"
          ],
          "cells_en": [
            "Ex 2.2 Q1(i)",
            "Zeroes of x^2 - 2x - 8",
            "(x - 4)(x + 2) = 0",
            "4 and -2"
          ]
        },
        {
          "cells_hi": [
            "Ex 2.2 Q1(iv)",
            "4u² + 8u के शून्यक",
            "4u(u + 2) = 0",
            "0 तथा -2"
          ],
          "cells_en": [
            "Ex 2.2 Q1(iv)",
            "Zeroes of 4u^2 + 8u",
            "4u(u + 2) = 0",
            "0 and -2"
          ]
        },
        {
          "cells_hi": [
            "Ex 2.2 Q1(v)",
            "t² - 15 के शून्यक",
            "(t - √15)(t + √15) = 0",
            "√15 तथा -√15"
          ],
          "cells_en": [
            "Ex 2.2 Q1(v)",
            "Zeroes of t^2 - 15",
            "(t - sqrt(15))(t + sqrt(15)) = 0",
            "sqrt(15) and -sqrt(15)"
          ]
        },
        {
          "cells_hi": [
            "Ex 2.2 Q2(i)",
            "योग = 1/4, गुणनफल = -1",
            "4[x² - (1/4)x - 1]",
            "4x² - x - 4"
          ],
          "cells_en": [
            "Ex 2.2 Q2(i)",
            "Sum = 1/4, Product = -1",
            "4[x^2 - (1/4)x - 1]",
            "4x^2 - x - 4"
          ]
        },
        {
          "cells_hi": [
            "Ex 2.2 Q2(ii)",
            "योग = √2, गुणनफल = 1/3",
            "3[x² - √2x + 1/3]",
            "3x² - 3√2x + 1"
          ],
          "cells_en": [
            "Ex 2.2 Q2(ii)",
            "Sum = sqrt(2), Product = 1/3",
            "3[x^2 - sqrt(2)x + 1/3]",
            "3x^2 - 3sqrt(2)x + 1"
          ]
        },
        {
          "cells_hi": [
            "Ex 2.3 Q1(i)",
            "(x³ - 3x² + 5x - 3) ÷ (x² - 2)",
            "लंबी भाग विधि",
            "q(x) = x - 3, r(x) = 7x - 9"
          ],
          "cells_en": [
            "Ex 2.3 Q1(i)",
            "(x^3 - 3x^2 + 5x - 3) / (x^2 - 2)",
            "Long division",
            "q(x) = x - 3, r(x) = 7x - 9"
          ]
        }
      ]
    },
    "concept_md_hi": "### प्रमुख अभ्यास प्रश्नों के पूर्ण चरणबद्ध हल\n\n**1. प्रश्नावली 2.2 Q2(i):** एक द्विघात बहुपद ज्ञात करें जिसके शून्यकों का योग $\\frac{1}{4}$ और गुणनफल $-1$ है।\n- सूत्र: $p(x) = k[x^2 - (\\alpha + \\beta)x + \\alpha\\beta]$\n- मान रखने पर: $p(x) = k\\left[x^2 - \\frac{1}{4}x + (-1)\\right]$\n- हर $4$ हटाने के लिए $k = 4$ लेने पर: **$p(x) = 4x^2 - x - 4$**।\n\n**2. प्रश्नावली 2.3 Q1(i):** $p(x) = x^3 - 3x^2 + 5x - 3$ को $g(x) = x^2 - 2$ से भाग दें।\n- पहला पद: $\\frac{x^3}{x^2} = x$। गुणा: $x(x^2 - 2) = x^3 - 2x$।\n- घटाने पर नया भाज्य: $-3x^2 + 7x - 3$।\n- दूसरा पद: $\\frac{-3x^2}{x^2} = -3$। गुणा: $-3(x^2 - 2) = -3x^2 + 6$।\n- घटाने पर शेषफल: $7x - 9$ (यहाँ घात $1 <$ भाजक की घात $2$)।\n- **उत्तर:** भागफल $q(x) = x - 3$, शेषफल $r(x) = 7x - 9$।\n\n**3. प्रश्नावली 2.3 Q4 (अत्यंत महत्वपूर्ण):** यदि $x^3 - 3x^2 + x + 2$ को $g(x)$ से भाग देने पर $q(x) = x - 2$ और $r(x) = -2x + 4$ हो, तो $g(x)$ ज्ञात करें।\n- $g(x) = \\frac{p(x) - r(x)}{q(x)} = \\frac{(x^3 - 3x^2 + x + 2) - (-2x + 4)}{x - 2} = \\frac{x^3 - 3x^2 + 3x - 2}{x - 2} = x^2 - x + 1$।",
    "concept_md_en": "### Step-by-Step Worked Textbook Solutions\n\n**1. Ex 2.2 Q2(i):** Sum $= \\frac{1}{4}$, Product $= -1$.\n- $p(x) = k\\left[x^2 - \\frac{1}{4}x - 1\\right]$. Choose $k = 4$ to clear fractions: **$4x^2 - x - 4$**.\n\n**2. Ex 2.3 Q1(i):** Divide $x^3 - 3x^2 + 5x - 3$ by $x^2 - 2$.\n- First term $x$: subtract $x^3 - 2x \\implies -3x^2 + 7x - 3$.\n- Second term $-3$: subtract $-3x^2 + 6 \\implies r(x) = 7x - 9$.\n- **Result:** $q(x) = x - 3$, $r(x) = 7x - 9$.\n\n**3. Ex 2.3 Q4:** Find $g(x)$ given $p(x) = x^3 - 3x^2 + x + 2$, $q(x) = x - 2$, $r(x) = -2x + 4$.\n- $g(x) = \\frac{p(x) - r(x)}{q(x)} = \\frac{x^3 - 3x^2 + 3x - 2}{x - 2} = x^2 - x + 1$.",
    "exam_tip_hi": "द्विघात बहुपद निर्माण में यदि योग या गुणनफल भिन्न में हो (जैसे $\\frac{1}{4}$ या $\\frac{1}{3}$), तो $k$ को हर के LCM के बराबर लेकर पूर्णांक गुणांक वाला सुंदर बहुपद लिखें!",
    "exam_tip_en": "When sum or product is fractional, choose $k$ equal to the LCM of denominators so the final polynomial has clean integer coefficients!",
    "glossary_terms": [
      {
        "term_hi": "चतुर्घाती बहुपद (Biquadratic)",
        "term_en": "Biquadratic Polynomial",
        "pronunciation_hi": "च-तुर-घा-ती ब-हु-पद",
        "definition_hi": "घात $4$ का बहुपद, जिसके अधिकतम $4$ शून्यक होते हैं (जैसे $3x^4 + 6x^3 - 2x^2 - 10x - 5$)।",
        "definition_en": "A degree-$4$ polynomial having at most $4$ zeroes."
      },
      {
        "term_hi": "गुणनखंड प्रमेय (Factor Theorem)",
        "term_en": "Factor Theorem",
        "pronunciation_hi": "गु-णन-खंड प्र-मेय",
        "definition_hi": "यदि $p(a) = 0$ हो, तो $(x - a)$ बहुपद $p(x)$ का एक गुणनखंड होता है।",
        "definition_en": "If $p(a) = 0$, then $(x - a)$ is a factor of polynomial $p(x)$."
      }
    ],
    "quick_check": {
      "q_hi": "द्विघात बहुपद $t^2 - 15$ के दोनों शून्यक क्या हैं?",
      "q_en": "What are the two zeroes of the quadratic polynomial $t^2 - 15$?",
      "answer_hi": "$\\sqrt{15}$ और $-\\sqrt{15}$।",
      "answer_en": "$\\sqrt{15}$ and $-\\sqrt{15}$."
    }
  },
  {
    "id": "math2-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड विगत वर्षों के प्रश्न (BSEB PYQ 2018–2025 मास्टर बैंक)",
    "heading_en": "6. Bihar Board Previous Years Questions (BSEB PYQ 2018–2025 Master Bank)",
    "analogy_hi": "बिहार बोर्ड में बहुपद से प्रतिवर्ष 5–6 OMR प्रश्न और 1 लघु/दीर्घ उत्तरीय प्रश्न निश्चित रूप से आते हैं — विशेषकर $\\frac{1}{\\alpha}+\\frac{1}{\\beta}$, बहुपद की पहचान, और शून्यक निकालना!",
    "analogy_en": "Every year BSEB asks 5–6 OMR MCQs and 1 subjective question from Polynomials — especially $\\frac{1}{\\alpha}+\\frac{1}{\\beta}$, identifying valid polynomials, and finding zeroes!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB मैट्रिक PYQ (2018–2025) — बहुपद के सुपर-रिपीट प्रश्न",
      "title_en": "BSEB Matric PYQ (2018–2025) — Most Repeated Polynomial Questions",
      "headers_hi": [
        "BSEB वर्ष",
        "पूछा गया प्रश्न",
        "प्रकार / अंक",
        "सटीक उत्तर व ट्रिक"
      ],
      "headers_en": [
        "BSEB Year",
        "Question Asked",
        "Type / Marks",
        "Exact Answer & Trick"
      ],
      "rows": [
        {
          "cells_hi": [
            "2019, 2021, 2024",
            "द्विघात बहुपद के शून्यकों की अधिकतम संख्या कितनी होती है?",
            "OMR (1M)",
            "2 (त्रिघात की 3, रैखिक की 1)"
          ],
          "cells_en": [
            "2019, 2021, 2024",
            "Maximum number of zeroes of a quadratic polynomial?",
            "OMR (1M)",
            "2 (cubic has 3, linear has 1)"
          ]
        },
        {
          "cells_hi": [
            "2020, 2023, 2025",
            "x² - 3 के शून्यक क्या हैं?",
            "OMR (1M)",
            "+√3 और -√3"
          ],
          "cells_en": [
            "2020, 2023, 2025",
            "Zeroes of x^2 - 3?",
            "OMR (1M)",
            "+sqrt(3) and -sqrt(3)"
          ]
        },
        {
          "cells_hi": [
            "2021, 2023, 2024",
            "यदि α, β बहुपद x² - 5x + 7 के शून्यक हों तो 1/α + 1/β = ?",
            "OMR (1M)",
            "5/7 (-b/c = 5/7)"
          ],
          "cells_en": [
            "2021, 2023, 2024",
            "If alpha, beta are zeroes of x^2-5x+7, find 1/alpha+1/beta",
            "OMR (1M)",
            "5/7 (via -b/c)"
          ]
        },
        {
          "cells_hi": [
            "2022, 2024",
            "यदि p(x) का एक गुणनखंड (x + 1) है तो p(x) का एक शून्यक होगा?",
            "OMR (1M)",
            "-1 (x + 1 = 0 ⇒ x = -1)"
          ],
          "cells_en": [
            "2022, 2024",
            "If (x + 1) is a factor of p(x), one zero is?",
            "OMR (1M)",
            "-1 (set x + 1 = 0)"
          ]
        },
        {
          "cells_hi": [
            "2020, 2022, 2025",
            "x² + 7x + 10 के शून्यक निकालकर गुणांक संबंध सत्यापित करें",
            "लघु (2M)",
            "शून्यक -2, -5; योग -7, गुणनफल 10"
          ],
          "cells_en": [
            "2020, 2022, 2025",
            "Find zeroes of x^2 + 7x + 10 and verify relations",
            "Short (2M)",
            "Zeroes -2, -5; sum -7, prod 10"
          ]
        }
      ]
    },
    "concept_md_hi": "### BSEB के 3 अचूक 1-सेकंड शॉर्टकट (OMR टाइम सेवर)\n1. **व्युत्क्रम योग ट्रिक:** $\\frac{1}{\\alpha} + \\frac{1}{\\beta} = -\\frac{b}{c}$ (बिना $a$ की चिंता किए सीधे $-b/c$ निकालें!)।\n2. **व्युत्क्रम शून्यक शर्त:** यदि एक शून्यक दूसरे का व्युत्क्रम ($\\beta = \\frac{1}{\\alpha}$) हो, तो $\\alpha\\beta = 1 \\implies \\frac{c}{a} = 1 \\implies c = a$!\n   - उदाहरण (BSEB 2023): यदि $x^2 + 3x + k$ के शून्यक एक-दूसरे के व्युत्क्रम हों, तो $k = 1$।\n3. **बराबर पर विपरीत चिह्न शर्त:** यदि शून्यक $\\alpha$ और $-\\alpha$ हों, तो $\\alpha + (-\\alpha) = 0 \\implies -\\frac{b}{a} = 0 \\implies b = 0$!\n   - उदाहरण (BSEB 2024): यदि $x^2 + (k - 2)x - 9$ के शून्यक बराबर किंतु विपरीत चिह्न के हों, तो $k - 2 = 0 \\implies k = 2$।",
    "concept_md_en": "### 3 Instant BSEB OMR Shortcuts\n1. **Reciprocal Sum:** $\\frac{1}{\\alpha} + \\frac{1}{\\beta} = -\\frac{b}{c}$ directly!\n2. **Reciprocal Zeroes Condition:** If one zero is reciprocal of the other ($\\alpha\\beta = 1$), then **$c = a$** immediately!\n3. **Equal & Opposite Zeroes Condition:** If zeroes are $\\alpha$ and $-\\alpha$ (sum $= 0$), then **$b = 0$** immediately!",
    "exam_tip_hi": "यदि प्रश्न में दिया हो कि $p(x) = x^2 - 3x - 4$ का एक शून्यक $4$ है, तो दूसरा शून्यक सीधे $\\alpha\\beta = c/a = -4 \\implies 4\\beta = -4 \\implies \\beta = -1$ से 2 सेकंड में निकालें!",
    "exam_tip_en": "Given one zero of a quadratic, find the second zero instantly from $\\alpha + \\beta = -b/a$ or $\\alpha\\beta = c/a$ without factoring!",
    "glossary_terms": [
      {
        "term_hi": "व्युत्क्रम शून्यक (Reciprocal Zeroes)",
        "term_en": "Reciprocal Zeroes",
        "pronunciation_hi": "व्युत-क्रम शून-यक",
        "definition_hi": "जब एक शून्यक $\\alpha$ हो और दूसरा $\\frac{1}{\\alpha}$ हो; ऐसे में गुणनफल $\\alpha\\beta = 1 \\implies c = a$ होता है।",
        "definition_en": "Zeroes of the form $\\alpha$ and $1/\\alpha$, whose product is $1$ (meaning $c = a$)."
      },
      {
        "term_hi": "अचर पद (Constant Term)",
        "term_en": "Constant Term",
        "pronunciation_hi": "अ-चर पद",
        "definition_hi": "बहुपद का वह पद जिसमें चर $x$ नहीं होता (जैसे $ax^2 + bx + c$ में $c$)।",
        "definition_en": "The term in a polynomial free of variable $x$ (such as $c$ in $ax^2 + bx + c$)."
      }
    ],
    "quick_check": {
      "q_hi": "यदि द्विघात बहुपद $5x^2 - 7x + k$ के शून्यक एक-दूसरे के व्युत्क्रम हों, तो $k$ का मान क्या होगा?",
      "q_en": "If the zeroes of $5x^2 - 7x + k$ are reciprocals of each other, what is $k$?",
      "answer_hi": "व्युत्क्रम शून्यकों के लिए $c = a \\implies k = 5$।",
      "answer_en": "For reciprocal zeroes, $c = a \\implies k = 5$."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [
    {
      "latex": "\\alpha + \\beta = -\\frac{b}{a}, \\quad \\alpha\\beta = \\frac{c}{a}",
      "label_hi": "द्विघात शून्यक–गुणांक संबंध",
      "label_en": "Quadratic Zero-Coefficient Relations",
      "when_to_use_hi": "शून्यकों का योग, गुणनफल या सत्यापन करने में",
      "when_to_use_en": "Computing or verifying sum and product of quadratic zeroes"
    },
    {
      "latex": "p(x) = k[x^2 - (\\alpha + \\beta)x + \\alpha\\beta]",
      "label_hi": "द्विघात बहुपद निर्माण सूत्र",
      "label_en": "Quadratic Polynomial Construction",
      "when_to_use_hi": "शून्यकों का योग और गुणनफल दिए रहने पर बहुपद बनाने में",
      "when_to_use_en": "Forming a quadratic polynomial from given sum & product"
    },
    {
      "latex": "\\frac{1}{\\alpha} + \\frac{1}{\\beta} = -\\frac{b}{c}",
      "label_hi": "व्युत्क्रम शून्यक योग शॉर्टकट",
      "label_en": "Sum of Reciprocal Zeroes Shortcut",
      "when_to_use_hi": "BSEB OMR में 2 सेकंड में 1/α + 1/β निकालने में",
      "when_to_use_en": "Instant OMR evaluation of 1/alpha + 1/beta"
    },
    {
      "latex": "\\alpha+\\beta+\\gamma = -\\frac{b}{a}, \\; \\alpha\\beta\\gamma = -\\frac{d}{a}",
      "label_hi": "त्रिघात बहुपद संबंध",
      "label_en": "Cubic Polynomial Relations",
      "when_to_use_hi": "त्रिघात बहुपद ax³ + bx² + cx + d के प्रश्नों में",
      "when_to_use_en": "Cubic polynomial zero-coefficient problems"
    },
    {
      "latex": "p(x) = g(x) \\cdot q(x) + r(x)",
      "label_hi": "बहुपद विभाजन एल्गोरिथ्म",
      "label_en": "Polynomial Division Algorithm",
      "when_to_use_hi": "भागफल, शेषफल व शेष शून्यक ज्ञात करने में",
      "when_to_use_en": "Finding quotient, remainder, or remaining zeroes of higher-degree polynomials"
    }
  ],
  "key_dates_or_facts": [
    {
      "tag": "Degree",
      "fact_hi": "बहुपद में चर की घात हमेशा पूर्ण संख्या (0, 1, 2, ...) होनी चाहिए।",
      "fact_en": "Variable exponents in a polynomial must always be whole numbers (0, 1, 2, ...)."
    },
    {
      "tag": "X-Axis",
      "fact_hi": "y = p(x) का आलेख X-अक्ष को जितने बिंदुओं पर काटता है, उतने ही शून्यक होते हैं।",
      "fact_en": "Number of X-axis intersections of y = p(x) equals the number of real zeroes."
    },
    {
      "tag": "Reciprocal",
      "fact_hi": "व्युत्क्रम शून्यकों की शर्त: c = a; विपरीत चिह्न शून्यकों की शर्त: b = 0।",
      "fact_en": "Reciprocal zeroes => c = a; equal & opposite zeroes => b = 0."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "द्विघात बहुपद निर्माण में x² + (α+β)x + αβ लिख देना (बीच का ऋण चिह्न भूलना)।",
      "mistake_en": "Writing + instead of - before the sum of zeroes in x^2 - (alpha+beta)x + alpha*beta.",
      "fix_hi": "हमेशा याद रखें: x² के बाद माइनस (−) योग और फिर प्लस (+) गुणनफल आता है।",
      "fix_en": "Always remember: minus sum, plus product -> x^2 - Sx + P."
    },
    {
      "mistake_hi": "ग्राफ़ में Y-अक्ष के कटान बिंदु को भी शून्यक में गिन लेना।",
      "mistake_en": "Counting the Y-axis intersection as a zero of p(x).",
      "fix_hi": "शून्यक का अर्थ y = 0 है, जो केवल X-अक्ष पर होता है; Y-अक्ष कटान को कभी न गिनें।",
      "fix_en": "Zeroes satisfy y = 0, which occurs strictly on the X-axis — ignore Y-axis crossings."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "बहुपद की पहचान एवं घात OMR",
      "topic_en": "Polynomial Identification & Degree MCQs",
      "years": [
        "2019",
        "2021",
        "2023",
        "2025"
      ],
      "expected_marks": 2
    },
    {
      "topic_hi": "शून्यकों का योग, गुणनफल व 1/α + 1/β",
      "topic_en": "Zero-Coefficient Relations & 1/alpha + 1/beta",
      "years": [
        "2020",
        "2022",
        "2024",
        "2025"
      ],
      "expected_marks": 4
    },
    {
      "topic_hi": "बहुपद विभाजन एवं शेष शून्यक निकालना",
      "topic_en": "Polynomial Division & Finding All Zeroes",
      "years": [
        "2019",
        "2022",
        "2024"
      ],
      "expected_marks": 5
    }
  ]
}$json$::jsonb,
  $json${"hindi_reviewed":true,"english_reviewed":true,"visuals_count":6,"analogy_count":6,"bseb_pyq_mapped":true,"syllabus_year":"2026-27"}$json$::jsonb,
  'PUBLISHED',
  1
) ON CONFLICT (chapter_id) DO UPDATE SET
  mindmap_json        = EXCLUDED.mindmap_json,
  sections_json       = EXCLUDED.sections_json,
  board_capsule_json  = EXCLUDED.board_capsule_json,
  quality_checks_json = EXCLUDED.quality_checks_json,
  status              = EXCLUDED.status,
  version             = EXCLUDED.version;

INSERT INTO public.lesson_plans (
  chapter_id, duration_periods, objectives_hi, objectives_en,
  teaching_steps_json, blackboard_points_json, classroom_activities_json, homework_json, common_student_misconceptions_json
) VALUES (
  'bseb-10-math-ch2',
  3,
  'छात्र बहुपद की पहचान व घात बता सकेंगे, आलेख से शून्यकों की संख्या गिन सकेंगे, शून्यक-गुणांक संबंध सत्यापित कर सकेंगे तथा बहुपद विभाजन एल्गोरिथ्म का प्रयोग कर सकेंगे।',
  'Students will classify polynomials, read zeroes graphically, verify zero-coefficient relations, build quadratics from zeroes, and apply the polynomial division algorithm.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "बहुपद पहचान और ग्राफ़ पर शून्यकों की गिनती",
    "phase_en": "Identifying Polynomials & Graphical Zeroes",
    "teacher_action_hi": "बोर्ड पर 6 बीजीय व्यंजक लिखकर छात्र-संवाद से छाँटें कि कौन बहुपद है; फिर 4 ग्राफ़ बनाकर X-अक्ष कटान गिनवाएँ।",
    "teacher_action_en": "Put 6 expressions on the board to filter valid polynomials, then sketch 4 curves and count X-axis intersections.",
    "student_check_hi": "पूछें: क्या √3x² + 2x - 5 बहुपद है? क्या x + 1/x बहुपद है?",
    "student_check_en": "Ask: Is sqrt(3)x^2 + 2x - 5 a polynomial? What about x + 1/x?"
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "शून्यक-गुणांक संबंध और द्विघात बहुपद निर्माण",
    "phase_en": "Zero-Coefficient Relations & Quadratic Formation",
    "teacher_action_hi": "x² - 2x - 8 और 6x² - 7x - 3 हल कर α+β = -b/a व αβ = c/a सत्यापित कराएँ; फिर 1/α + 1/β = -b/c ट्रिक सिखाएँ।",
    "teacher_action_en": "Solve x^2 - 2x - 8 and 6x^2 - 7x - 3, verify relations, and derive the 1/alpha + 1/beta = -b/c shortcut.",
    "student_check_hi": "छात्रों से योग = 1/4, गुणनफल = -1 से द्विघात बहुपद बनवाएँ।",
    "student_check_en": "Have students construct the quadratic with sum = 1/4 and product = -1."
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "बहुपद विभाजन एल्गोरिथ्म व 5-अंक अभ्यास",
    "phase_en": "Polynomial Division Algorithm & 5-Mark Problem",
    "teacher_action_hi": "लंबी भाग के दौरान चिह्न परिवर्तन को रंगीन चाक या गोले में दिखाएँ; 4-घात वाले बहुपद के शेष दो शून्यक निकालने की विधि कराएँ।",
    "teacher_action_en": "Highlight sign flips during long division in circled chalk and demonstrate finding remaining zeroes of a biquadratic.",
    "student_check_hi": "छात्रों से x³ - 3x² + 5x - 3 को x² - 2 से भाग देने का प्रथम चरण कराएँ।",
    "student_check_en": "Check students on the first subtraction step of (x^3-3x^2+5x-3) / (x^2-2)."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड कुंजी (बहुपद)",
    "heading_en": "Blackboard Key (Polynomials)",
    "points_hi": [
      "बहुपद शर्त: चर x की घात केवल पूर्ण संख्या (0, 1, 2, ...)",
      "द्विघात: α + β = -b/a, αβ = c/a, 1/α + 1/β = -b/c",
      "बहुपद निर्माण: k[x² - (α + β)x + αβ]",
      "विभाजन: p(x) = g(x)·q(x) + r(x), deg q = deg p - deg g"
    ],
    "points_en": [
      "Polynomial rule: exponents of x must be whole numbers",
      "Quadratic: alpha+beta = -b/a, alpha*beta = c/a, 1/alpha+1/beta = -b/c",
      "Construction: k[x^2 - (alpha+beta)x + alpha*beta]",
      "Division: p(x) = g(x)*q(x) + r(x), deg q = deg p - deg g"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "शून्यक-जासूस ग्राफ़ कार्ड खेल",
    "title_en": "Zero-Detective Graph Flashcards",
    "materials_hi": "कागज़ के 6 कार्ड जिन पर अलग-अलग वक्र (0, 1, 2, 3, 4 X-अक्ष कटान) बने हों",
    "materials_en": "6 paper cards sketching curves with 0, 1, 2, 3, and 4 X-axis crossings",
    "steps_hi": "शिक्षक प्रत्येक कार्ड 3 सेकंड के लिए दिखाएँगे और छात्र उँगलियाँ उठाकर शून्यकों की संख्या बताएँगे। Y-अक्ष कटान वाले जाल कार्ड पर चर्चा करें।",
    "steps_en": "Flash each card for 3 seconds; students hold up fingers for the number of zeroes. Debrief cards with distracting Y-axis intercepts."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "x² + 7x + 10 और t² - 15 के शून्यक ज्ञात करें।",
    "task_en": "Find the zeroes of x^2 + 7x + 10 and t^2 - 15."
  },
  {
    "level": "BOARD",
    "task_hi": "द्विघात बहुपद बनाएँ जिसके शून्यकों का योग -3 और गुणनफल 2 है; तथा x³ - 3x² + 5x - 3 को x² - 2 से भाग दें।",
    "task_en": "Form a quadratic with sum -3 and product 2; divide x^3 - 3x^2 + 5x - 3 by x^2 - 2."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "3x⁴ + 6x³ - 2x² - 10x - 5 के अन्य सभी शून्यक ज्ञात करें यदि दो शून्यक √(5/3) और -√(5/3) हैं।",
    "task_en": "Find all other zeroes of 3x^4 + 6x^3 - 2x^2 - 10x - 5 given two zeroes sqrt(5/3) and -sqrt(5/3)."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र 1/α + 1/β को -b/a ही लिख देते हैं।",
    "misconception_en": "Students confuse 1/alpha + 1/beta with -b/a.",
    "correction_hi": "लघुत्तम लेकर दिखाएँ: (α+β)/(αβ) = (-b/a)/(c/a) = -b/c (यहाँ a कट जाता है!)।",
    "correction_en": "Show the fraction step: (alpha+beta)/(alpha*beta) = (-b/a)/(c/a) = -b/c."
  },
  {
    "misconception_hi": "द्विघात बहुपद बनाते समय प्रश्न में दिए गए शून्यकों को ही सीधे योग व गुणनफल मान लेना।",
    "misconception_en": "Plugging individual zeroes directly as S and P into x^2 - Sx + P.",
    "correction_hi": "अंतर स्पष्ट करें: यदि \"शून्यक 2 और 3 हैं\" तो पहले S = 5, P = 6 निकालें; यदि \"योग 2 व गुणनफल 3 है\" तब सीधे रखें।",
    "correction_en": "Distinguish given zeroes (compute S, P first) from given sum and product (substitute directly)."
  }
]$json$::jsonb
) ON CONFLICT (chapter_id) DO UPDATE SET
  duration_periods                   = EXCLUDED.duration_periods,
  objectives_hi                      = EXCLUDED.objectives_hi,
  objectives_en                      = EXCLUDED.objectives_en,
  teaching_steps_json                = EXCLUDED.teaching_steps_json,
  blackboard_points_json             = EXCLUDED.blackboard_points_json,
  classroom_activities_json          = EXCLUDED.classroom_activities_json,
  homework_json                      = EXCLUDED.homework_json,
  common_student_misconceptions_json = EXCLUDED.common_student_misconceptions_json;

INSERT INTO public.questions (
  id, subject_id, chapter_id, topic_tag, bank_pool, question_type, difficulty_tier, exam_year_tag,
  q_hi, q_en, options_json, correct_option, clue_hi, clue_en, explanation_hi, explanation_en,
  model_answer_hi, model_answer_en, memory_cues_json, marking_scheme_json, visual_asset_json, is_published
) VALUES
  (
    '10000020-0002-4000-8000-000000000001', 'bseb-10-math', 'bseb-10-math-ch2', 'Quadratic Zeroes Relations', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2024',
    'द्विघात बहुपद के शून्यकों का योग, गुणनफल और व्युत्क्रम योग के सूत्र क्या हैं?',
    'State the formulas for sum, product, and sum of reciprocals of zeroes of a quadratic polynomial.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "द्विघात बहुपद ax² + bx + c के शून्यक α, β हों तो α+β, αβ और 1/α + 1/β के सूत्र बताइए।",
  "front_en": "For ax^2 + bx + c with zeroes alpha, beta, state alpha+beta, alpha*beta, and 1/alpha + 1/beta.",
  "back_hi": "α + β = −b/a, αβ = c/a, तथा 1/α + 1/β = (α+β)/(αβ) = −b/c।",
  "back_en": "alpha + beta = -b/a, alpha*beta = c/a, and 1/alpha + 1/beta = -b/c.",
  "mnemonic_hi": "योग = −b/a, गुणा = c/a, उल्टा योग = −b/c!",
  "mnemonic_en": "Sum = -b/a, Product = c/a, Reciprocal Sum = -b/c!",
  "formula_latex": "\\alpha + \\beta = -\\frac{b}{a},\\; \\alpha\\beta = \\frac{c}{a},\\; \\frac{1}{\\alpha}+\\frac{1}{\\beta} = -\\frac{b}{c}"
}$json$::jsonb,
    true
  ),
  (
    '10000020-0002-4000-8000-000000000002', 'bseb-10-math', 'bseb-10-math-ch2', 'Cubic Relations', 'PRACTICE', 'FLASHCARD', 'BOARD', 'BSEB 2023',
    'त्रिघात बहुपद ax³ + bx² + cx + d के शून्यकों और गुणांकों में क्या संबंध है?',
    'State the relations between zeroes and coefficients of cubic polynomial ax^3 + bx^2 + cx + d.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "त्रिघात बहुपद ax³ + bx² + cx + d के शून्यक α, β, γ हों तो तीनों संबंध लिखें।",
  "front_en": "Write all three relations for zeroes alpha, beta, gamma of ax^3 + bx^2 + cx + d.",
  "back_hi": "α + β + γ = −b/a; αβ + βγ + γα = c/a; αβγ = −d/a।",
  "back_en": "alpha+beta+gamma = -b/a; alpha*beta+beta*gamma+gamma*alpha = c/a; alpha*beta*gamma = -d/a.",
  "mnemonic_hi": "वैकल्पिक चिह्न याद रखें: −b/a, +c/a, −d/a!",
  "mnemonic_en": "Remember alternating signs: -b/a, +c/a, -d/a!",
  "formula_latex": "\\alpha+\\beta+\\gamma=-\\frac{b}{a},\\; \\alpha\\beta+\\beta\\gamma+\\gamma\\alpha=\\frac{c}{a},\\; \\alpha\\beta\\gamma=-\\frac{d}{a}"
}$json$::jsonb,
    true
  ),
  (
    '10000020-0002-4000-8000-000000000003', 'bseb-10-math', 'bseb-10-math-ch2', 'Polynomial Types', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2022',
    'प्रत्येक बहुपद प्रकार को उसकी घात व अधिकतम शून्यकों से मिलाएँ:',
    'Match each polynomial type with its degree and property:',
    NULL, NULL,
    'रैखिक = घात 1, द्विघात = घात 2, त्रिघात = घात 3, अचर = घात 0।', 'Linear = deg 1, Quadratic = deg 2, Cubic = deg 3, Non-zero constant = deg 0.',
    'रैखिक की घात 1, द्विघात की 2, त्रिघात की 3 तथा शून्येतर अचर बहुपद की घात 0 होती है।', 'Linear has degree 1, quadratic 2, cubic 3, and non-zero constant polynomial has degree 0.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "प्रत्येक बहुपद को उसकी सही घात से मिलाएँ",
  "instruction_en": "Match each polynomial with its exact degree",
  "pairs": [
    {
      "id": "p1",
      "left_hi": "रैखिक बहुपद (3x + 5)",
      "left_en": "Linear polynomial (3x + 5)",
      "right_hi": "घात 1 (अधिकतम 1 शून्यक)",
      "right_en": "Degree 1 (max 1 zero)"
    },
    {
      "id": "p2",
      "left_hi": "द्विघात बहुपद (x² − 4)",
      "left_en": "Quadratic polynomial (x^2 - 4)",
      "right_hi": "घात 2 (परवलय आलेख)",
      "right_en": "Degree 2 (parabola graph)"
    },
    {
      "id": "p3",
      "left_hi": "त्रिघात बहुपद (x³ − x)",
      "left_en": "Cubic polynomial (x^3 - x)",
      "right_hi": "घात 3 (अधिकतम 3 शून्यक)",
      "right_en": "Degree 3 (max 3 zeroes)"
    },
    {
      "id": "p4",
      "left_hi": "अचर बहुपद (p(x) = 9)",
      "left_en": "Constant polynomial (p(x) = 9)",
      "right_hi": "घात 0 (कोई शून्यक नहीं)",
      "right_en": "Degree 0 (no zeroes)"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000020-0002-4000-8000-000000000004', 'bseb-10-math', 'bseb-10-math-ch2', 'Graphical Zeroes', 'PRACTICE', 'DIAGRAM_LABEL', 'BOARD', 'BSEB 2024',
    'बहुपद $y = x^2 - 4$ के आलेख पर चिह्नित बिंदु (1), (2) और (3) को पहचानें:',
    'Identify the labeled points (1), (2), and (3) on the graph of polynomial $y = x^2 - 4$:',
    NULL, NULL,
    'जहाँ $y = 0$ है ($x = -2, +2$) वे शून्यक हैं; जहाँ $x = 0$ है ($y = -4$) वह Y-अंतःखंड (शीर्ष) है।', 'Points where $y = 0$ ($x = -2, +2$) are zeroes; where $x = 0$ ($y = -4$) is the Y-intercept/vertex.',
    '$x^2 - 4 = 0 \implies x = -2$ और $x = +2$ दोनों शून्यक हैं, तथा $(0, -4)$ परवलय का न्यूनतम बिंदु (शीर्ष) है।', '$x^2 - 4 = 0$ gives zeroes $(-2, 0)$ and $(2, 0)$, while $(0, -4)$ is the vertex on the Y-axis.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "DIAGRAM_LABEL",
  "instruction_hi": "आलेख के बिंदु (1), (2) और (3) के सही निर्देशांक/नाम चुनें",
  "instruction_en": "Select the right label for points (1), (2), and (3) on the graph",
  "diagram": {
    "type": "SVG_DIAGRAM",
    "title_hi": "बहुपद y = x² − 4 का आलेख पहचानें",
    "title_en": "Identify Points on Graph of y = x^2 - 4",
    "caption_hi": "X-अक्ष कटान = शून्यक | Y-अक्ष पर सबसे निचला बिंदु = शीर्ष",
    "caption_en": "X-axis crossings = Zeroes | Lowest point on Y-axis = Vertex",
    "viewBox": "0 0 560 250",
    "elements": [
      {
        "kind": "arrow",
        "x1": 60,
        "y1": 120,
        "x2": 500,
        "y2": 120,
        "stroke": "#334155",
        "strokeWidth": 2
      },
      {
        "kind": "arrow",
        "x1": 280,
        "y1": 235,
        "x2": 280,
        "y2": 20,
        "stroke": "#334155",
        "strokeWidth": 2
      },
      {
        "kind": "path",
        "d": "M 150 28 Q 280 350 410 28",
        "fill": "none",
        "stroke": "#1E3A8A",
        "strokeWidth": 3.2
      },
      {
        "kind": "circle",
        "cx": 205,
        "cy": 120,
        "r": 7,
        "fill": "#059669"
      },
      {
        "kind": "circle",
        "cx": 355,
        "cy": 120,
        "r": 7,
        "fill": "#059669"
      },
      {
        "kind": "circle",
        "cx": 280,
        "cy": 189,
        "r": 7,
        "fill": "#D97706"
      },
      {
        "kind": "label",
        "x": 184,
        "y": 108,
        "text_hi": "(1)",
        "text_en": "(1)",
        "fill": "#047857",
        "fontSize": 15,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "label",
        "x": 376,
        "y": 108,
        "text_hi": "(2)",
        "text_en": "(2)",
        "fill": "#047857",
        "fontSize": 15,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "label",
        "x": 280,
        "y": 214,
        "text_hi": "(3)",
        "text_en": "(3)",
        "fill": "#B45309",
        "fontSize": 15,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "label",
        "x": 495,
        "y": 112,
        "text_hi": "X-अक्ष",
        "text_en": "X-axis",
        "fill": "#334155",
        "fontSize": 12,
        "anchor": "end",
        "bold": true
      }
    ]
  },
  "hotspots": [
    {
      "id": "p-h1",
      "x": 205,
      "y": 120,
      "label_code": "1",
      "answer_hi": "ऋणात्मक शून्यक (−2, 0)",
      "answer_en": "Negative Zero (-2, 0)",
      "options_hi": [
        "ऋणात्मक शून्यक (−2, 0)",
        "धनात्मक शून्यक (+2, 0)",
        "शीर्ष / Y-अंतःखंड (0, −4)"
      ],
      "options_en": [
        "Negative Zero (-2, 0)",
        "Positive Zero (+2, 0)",
        "Vertex / Y-intercept (0, -4)"
      ]
    },
    {
      "id": "p-h2",
      "x": 355,
      "y": 120,
      "label_code": "2",
      "answer_hi": "धनात्मक शून्यक (+2, 0)",
      "answer_en": "Positive Zero (+2, 0)",
      "options_hi": [
        "ऋणात्मक शून्यक (−2, 0)",
        "धनात्मक शून्यक (+2, 0)",
        "शीर्ष / Y-अंतःखंड (0, −4)"
      ],
      "options_en": [
        "Negative Zero (-2, 0)",
        "Positive Zero (+2, 0)",
        "Vertex / Y-intercept (0, -4)"
      ]
    },
    {
      "id": "p-h3",
      "x": 280,
      "y": 189,
      "label_code": "3",
      "answer_hi": "शीर्ष / Y-अंतःखंड (0, −4)",
      "answer_en": "Vertex / Y-intercept (0, -4)",
      "options_hi": [
        "ऋणात्मक शून्यक (−2, 0)",
        "धनात्मक शून्यक (+2, 0)",
        "शीर्ष / Y-अंतःखंड (0, −4)"
      ],
      "options_en": [
        "Negative Zero (-2, 0)",
        "Positive Zero (+2, 0)",
        "Vertex / Y-intercept (0, -4)"
      ]
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000020-0002-4000-8000-000000000005', 'bseb-10-math', 'bseb-10-math-ch2', 'Division Algorithm', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB 2023',
    'बहुपदों के विभाजन एल्गोरिथ्म का सही सूत्र क्रमबद्ध करें:',
    'Assemble the Division Algorithm for polynomials in exact order:',
    NULL, NULL,
    'बाएँ पक्ष में भाज्य p(x) होता है।', 'Dividend p(x) stands on the left side.',
    'बहुपद विभाजन एल्गोरिथ्म: p(x) = g(x) × q(x) + r(x)।', 'Division algorithm for polynomials: p(x) = g(x) x q(x) + r(x).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "बहुपद विभाजन एल्गोरिथ्म के पदों को सही क्रम में जोड़ें",
  "prompt_en": "Order the tokens to form the polynomial division algorithm",
  "grammar_formula": "p(x) = g(x) × q(x) + r(x)",
  "tokens": [
    "p(x)",
    "=",
    "g(x)",
    "×",
    "q(x)",
    "+",
    "r(x)"
  ],
  "distractors": [
    "−",
    "÷",
    "0"
  ],
  "correct_sentence": "p(x) = g(x) × q(x) + r(x)",
  "pronunciation_hi": "पी एक्स ब-रा-बर जी एक्स गु-णा क्यू एक्स प्-लस आर एक्स"
}$json$::jsonb,
    true
  ),
  (
    '10000020-0002-4000-8000-000000000006', 'bseb-10-math', 'bseb-10-math-ch2', 'Forming Quadratic Polynomial', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2024',
    'बोर्ड परीक्षा में प्रश्न आया: "एक द्विघात बहुपद ज्ञात करें जिसके शून्यकों का योग $-3$ और गुणनफल $2$ है।" सही बहुपद चुनें:',
    'Board exam prompt: "Find a quadratic polynomial whose sum of zeroes is $-3$ and product is $2$." Choose the exact polynomial:',
    NULL, NULL,
    'सूत्र $x^2 - (\alpha + \beta)x + \alpha\beta$ में $-(-3) = +3$ का ध्यान रखें!', 'Watch the double negative $-(-3) = +3$ in $x^2 - (\alpha + \beta)x + \alpha\beta$!',
    '$p(x) = x^2 - (-3)x + 2 = x^2 + 3x + 2$। इसके शून्यक $-1$ और $-2$ हैं (योग $-3$, गुणनफल $2$)।', '$p(x) = x^2 - (-3)x + 2 = x^2 + 3x + 2$, whose zeroes are $-1$ and $-2$ (sum $-3$, product $2$).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "PICTURE_GRAMMAR",
  "scene_title_hi": "द्विघात बहुपद निर्माण प्रयोगशाला",
  "scene_title_en": "Quadratic Polynomial Builder Lab",
  "prompt_hi": "शून्यकों का योग = −3 तथा गुणनफल = 2 के लिए सही द्विघात बहुपद चुनें:",
  "prompt_en": "Select the valid quadratic polynomial for sum = -3 and product = 2:",
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "x² − 3x + 2 (बीच का चिह्न नहीं बदला)",
      "label_en": "x^2 - 3x + 2 (missed double negative)"
    },
    {
      "id": "c2",
      "icon": "Sigma",
      "label_hi": "x² + 3x + 2 (सूत्र x² − (−3)x + 2 से)",
      "label_en": "x^2 + 3x + 2 (via x^2 - (-3)x + 2)"
    },
    {
      "id": "c3",
      "icon": "PenTool",
      "label_hi": "x² + 2x − 3 (योग व गुणनफल उलट दिए)",
      "label_en": "x^2 + 2x - 3 (swapped sum and product)"
    },
    {
      "id": "c4",
      "icon": "List",
      "label_hi": "x² − 3x − 2",
      "label_en": "x^2 - 3x - 2"
    }
  ],
  "correct_choice_id": "c2"
}$json$::jsonb,
    true
  ),
  (
    '10000020-0002-4000-8000-000000000007', 'bseb-10-math', 'bseb-10-math-ch2', 'Polynomial Identification', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'निम्नलिखित में से कौन बहुपद **नहीं** है?',
    'Which of the following is **NOT** a polynomial?',
    $json$[{"key":"A","text_hi":"$x + \\frac{1}{x}$","text_en":"$x + \\frac{1}{x}$"},{"key":"B","text_hi":"$\\sqrt{2}x^2 - 3x + 1$","text_en":"$\\sqrt{2}x^2 - 3x + 1$"},{"key":"C","text_hi":"$x^3 - 5$","text_en":"$x^3 - 5$"},{"key":"D","text_hi":"$\\frac{2}{3}x + 1$","text_en":"$\\frac{2}{3}x + 1$"}]$json$::jsonb, 'A',
    'चर $x$ की घात ऋणात्मक या भिन्नात्मक नहीं होनी चाहिए।', 'Variable $x$ cannot have a negative or fractional exponent.',
    '$x + \frac{1}{x} = x + x^{-1}$ में $x$ की घात $-1$ (पूर्ण संख्या नहीं) है, अतः यह बहुपद नहीं है।', '$x + \frac{1}{x} = x + x^{-1}$ has exponent $-1$, which is not a whole number, so it is not a polynomial.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0002-4000-8000-000000000008', 'bseb-10-math', 'bseb-10-math-ch2', 'Zeroes of Quadratic', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    'द्विघात बहुपद $x^2 - 3$ के शून्यक क्या होंगे?',
    'What are the zeroes of the quadratic polynomial $x^2 - 3$?',
    $json$[{"key":"A","text_hi":"$3, -3$","text_en":"$3, -3$"},{"key":"B","text_hi":"$\\sqrt{3}, -\\sqrt{3}$","text_en":"$\\sqrt{3}, -\\sqrt{3}$"},{"key":"C","text_hi":"$\\sqrt{3}, \\sqrt{3}$","text_en":"$\\sqrt{3}, \\sqrt{3}$"},{"key":"D","text_hi":"$9, -9$","text_en":"$9, -9$"}]$json$::jsonb, 'B',
    '$x^2 - 3 = 0 \implies x^2 = 3$ का वर्गमूल दोनों चिह्नों सहित लें।', 'Solve $x^2 = 3$ taking both positive and negative square roots.',
    '$x^2 - 3 = (x - \sqrt{3})(x + \sqrt{3}) = 0 \implies x = \sqrt{3}, -\sqrt{3}$।', '$x^2 - 3 = (x - \sqrt{3})(x + \sqrt{3}) = 0 \implies x = \sqrt{3}$ and $-\sqrt{3}$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0002-4000-8000-000000000009', 'bseb-10-math', 'bseb-10-math-ch2', 'Sum of Zeroes', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2022',
    'बहुपद $2x^2 - 8x + 6$ के शून्यकों का योग कितना होगा?',
    'What is the sum of zeroes of the polynomial $2x^2 - 8x + 6$?',
    $json$[{"key":"A","text_hi":"$-4$","text_en":"$-4$"},{"key":"B","text_hi":"$3$","text_en":"$3$"},{"key":"C","text_hi":"$4$","text_en":"$4$"},{"key":"D","text_hi":"$-3$","text_en":"$-3$"}]$json$::jsonb, 'C',
    '$\alpha + \beta = -\frac{b}{a}$ में $a = 2, b = -8$ रखें।', 'Plug $a = 2, b = -8$ into $\alpha + \beta = -\frac{b}{a}$.',
    '$\alpha + \beta = -\frac{-8}{2} = +4$।', '$\alpha + \beta = -\frac{-8}{2} = +4$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0002-4000-8000-000000000010', 'bseb-10-math', 'bseb-10-math-ch2', 'Sum of Reciprocals', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    'यदि $\alpha$ और $\beta$ बहुपद $x^2 - 5x + 7$ के शून्यक हों, तो $\frac{1}{\alpha} + \frac{1}{\beta}$ का मान क्या होगा?',
    'If $\alpha$ and $\beta$ are the zeroes of $x^2 - 5x + 7$, what is $\frac{1}{\alpha} + \frac{1}{\beta}$?',
    $json$[{"key":"A","text_hi":"$-\\frac{5}{7}$","text_en":"$-\\frac{5}{7}$"},{"key":"B","text_hi":"$\\frac{7}{5}$","text_en":"$\\frac{7}{5}$"},{"key":"C","text_hi":"$-\\frac{7}{5}$","text_en":"$-\\frac{7}{5}$"},{"key":"D","text_hi":"$\\frac{5}{7}$","text_en":"$\\frac{5}{7}$"}]$json$::jsonb, 'D',
    'शॉर्टकट $\frac{1}{\alpha} + \frac{1}{\beta} = \frac{\alpha + \beta}{\alpha\beta} = -\frac{b}{c}$ लगाएँ।', 'Apply $\frac{1}{\alpha} + \frac{1}{\beta} = -\frac{b}{c}$.',
    'यहाँ $a = 1, b = -5, c = 7$। अतः $\frac{1}{\alpha} + \frac{1}{\beta} = -\frac{-5}{7} = \frac{5}{7}$।', 'With $b = -5, c = 7$, $\frac{1}{\alpha} + \frac{1}{\beta} = -\frac{-5}{7} = \frac{5}{7}$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0002-4000-8000-000000000011', 'bseb-10-math', 'bseb-10-math-ch2', 'Degree of Quotient', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2023',
    'यदि $p(x)$ की घात $6$ और $g(x)$ की घात $2$ हो, तो $\frac{p(x)}{g(x)}$ (भागफल) की घात क्या होगी?',
    'If $\text{deg}\,p(x) = 6$ and $\text{deg}\,g(x) = 2$, what is the degree of the quotient $\frac{p(x)}{g(x)}$?',
    $json$[{"key":"A","text_hi":"$4$","text_en":"$4$"},{"key":"B","text_hi":"$3$","text_en":"$3$"},{"key":"C","text_hi":"$8$","text_en":"$8$"},{"key":"D","text_hi":"$12$","text_en":"$12$"}]$json$::jsonb, 'A',
    'भाग देते समय घातों को घटाया जाता है (विभाजित नहीं किया जाता!)।', 'Degrees subtract (not divide!) when dividing polynomials.',
    '$\text{deg}\,q(x) = \text{deg}\,p(x) - \text{deg}\,g(x) = 6 - 2 = 4$।', '$\text{deg}\,q(x) = 6 - 2 = 4$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0002-4000-8000-000000000012', 'bseb-10-math', 'bseb-10-math-ch2', 'Factor Theorem', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2022',
    'यदि $(x + 2)$ बहुपद $x^2 + kx + 6$ का एक गुणनखंड है, तो $k$ का मान क्या होगा?',
    'If $(x + 2)$ is a factor of $x^2 + kx + 6$, what is the value of $k$?',
    $json$[{"key":"A","text_hi":"$2$","text_en":"$2$"},{"key":"B","text_hi":"$5$","text_en":"$5$"},{"key":"C","text_hi":"$-5$","text_en":"$-5$"},{"key":"D","text_hi":"$3$","text_en":"$3$"}]$json$::jsonb, 'B',
    'गुणनखंड प्रमेय से $x = -2$ रखने पर बहुपद का मान $0$ होगा।', 'By Factor Theorem, substitute $x = -2$ and equate to $0$.',
    '$(-2)^2 + k(-2) + 6 = 0 \implies 4 - 2k + 6 = 0 \implies 2k = 10 \implies k = 5$।', '$(-2)^2 - 2k + 6 = 0 \implies 10 - 2k = 0 \implies k = 5$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0002-4000-8000-000000000013', 'bseb-10-math', 'bseb-10-math-ch2', 'Cubic Product of Zeroes', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2021',
    'त्रिघात बहुपद $2x^3 - 5x^2 + 3x - 8$ के तीनों शून्यकों का गुणनफल ($\alpha\beta\gamma$) क्या होगा?',
    'What is the product of all three zeroes ($\alpha\beta\gamma$) of $2x^3 - 5x^2 + 3x - 8$?',
    $json$[{"key":"A","text_hi":"$-4$","text_en":"$-4$"},{"key":"B","text_hi":"$\\frac{5}{2}$","text_en":"$\\frac{5}{2}$"},{"key":"C","text_hi":"$4$","text_en":"$4$"},{"key":"D","text_hi":"$\\frac{3}{2}$","text_en":"$\\frac{3}{2}$"}]$json$::jsonb, 'C',
    'त्रिघात बहुपद में $\alpha\beta\gamma = -\frac{d}{a}$ होता है।', 'Use $\alpha\beta\gamma = -\frac{d}{a}$ with $a = 2, d = -8$.',
    '$\alpha\beta\gamma = -\frac{d}{a} = -\frac{-8}{2} = +4$।', '$\alpha\beta\gamma = -\frac{-8}{2} = +4$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0002-4000-8000-000000000014', 'bseb-10-math', 'bseb-10-math-ch2', 'Sign of Zeroes', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2025',
    'द्विघात बहुपद $x^2 + 99x + 127$ के दोनों शून्यक कैसे होंगे?',
    'What are the signs of the two zeroes of the quadratic polynomial $x^2 + 99x + 127$?',
    $json$[{"key":"A","text_hi":"दोनों धनात्मक","text_en":"Both positive"},{"key":"B","text_hi":"एक धनात्मक और एक ऋणात्मक","text_en":"One positive and one negative"},{"key":"C","text_hi":"दोनों बराबर","text_en":"Both equal"},{"key":"D","text_hi":"दोनों ऋणात्मक","text_en":"Both negative"}]$json$::jsonb, 'D',
    '$\alpha + \beta = -99 < 0$ और $\alpha\beta = +127 > 0$ के चिह्नों का विश्लेषण करें।', 'Analyse $\alpha + \beta = -99 < 0$ and $\alpha\beta = +127 > 0$.',
    'चूँकि गुणनफल धनात्मक ($+127$) है, दोनों शून्यकों के चिह्न समान हैं; और योग ऋणात्मक ($-99$) है, अतः दोनों शून्यक ऋणात्मक हैं।', 'Positive product means same signs; negative sum forces both zeroes to be negative.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0002-4000-8000-000000000015', 'bseb-10-math', 'bseb-10-math-ch2', 'Reciprocal Zeroes', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2024',
    'यदि द्विघात बहुपद $3x^2 - 5x + k$ के शून्यक एक-दूसरे के व्युत्क्रम हों, तो $k$ का मान क्या होगा?',
    'If the zeroes of $3x^2 - 5x + k$ are reciprocals of each other, what is $k$?',
    $json$[{"key":"A","text_hi":"$3$","text_en":"$3$"},{"key":"B","text_hi":"$-3$","text_en":"$-3$"},{"key":"C","text_hi":"$5$","text_en":"$5$"},{"key":"D","text_hi":"$\\frac{1}{3}$","text_en":"$\\frac{1}{3}$"}]$json$::jsonb, 'A',
    'व्युत्क्रम शून्यकों का गुणनफल $\alpha \cdot \frac{1}{\alpha} = 1$ होता है।', 'Product of reciprocal zeroes equals $1$, so $\frac{c}{a} = 1$.',
    '$\alpha\beta = 1 \implies \frac{k}{3} = 1 \implies k = 3$।', '$\frac{k}{3} = 1 \implies k = 3$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0002-4000-8000-000000000016', 'bseb-10-math', 'bseb-10-math-ch2', 'Forming Quadratic from Zeroes', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2023',
    'वह द्विघात बहुपद क्या होगा जिसके शून्यक $2$ और $-5$ हैं?',
    'Which quadratic polynomial has zeroes $2$ and $-5$?',
    $json$[{"key":"A","text_hi":"$x^2 - 3x - 10$","text_en":"$x^2 - 3x - 10$"},{"key":"B","text_hi":"$x^2 + 3x - 10$","text_en":"$x^2 + 3x - 10$"},{"key":"C","text_hi":"$x^2 - 3x + 10$","text_en":"$x^2 - 3x + 10$"},{"key":"D","text_hi":"$x^2 + 3x + 10$","text_en":"$x^2 + 3x + 10$"}]$json$::jsonb, 'B',
    'पहले योग $= 2 + (-5) = -3$ और गुणनफल $= 2 \times (-5) = -10$ निकालें।', 'Compute sum $= 2 + (-5) = -3$ and product $= -10$ first.',
    '$p(x) = x^2 - (\alpha + \beta)x + \alpha\beta = x^2 - (-3)x + (-10) = x^2 + 3x - 10$।', '$p(x) = x^2 - (-3)x + (-10) = x^2 + 3x - 10$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0002-4000-8000-000000000017', 'bseb-10-math', 'bseb-10-math-ch2', 'Symmetric Identity', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2024',
    'यदि $x^2 - 5x + 6$ के शून्यक $\alpha, \beta$ हों, तो $\alpha^2 + \beta^2$ का मान क्या होगा?',
    'If $\alpha, \beta$ are the zeroes of $x^2 - 5x + 6$, what is $\alpha^2 + \beta^2$?',
    $json$[{"key":"A","text_hi":"$11$","text_en":"$11$"},{"key":"B","text_hi":"$25$","text_en":"$25$"},{"key":"C","text_hi":"$13$","text_en":"$13$"},{"key":"D","text_hi":"$37$","text_en":"$37$"}]$json$::jsonb, 'C',
    '$\alpha^2 + \beta^2 = (\alpha + \beta)^2 - 2\alpha\beta$।', 'Use $\alpha^2 + \beta^2 = (\alpha + \beta)^2 - 2\alpha\beta$.',
    '$\alpha + \beta = 5$ और $\alpha\beta = 6$। अतः $\alpha^2 + \beta^2 = 5^2 - 2(6) = 25 - 12 = 13$।', '$\alpha + \beta = 5$ and $\alpha\beta = 6$, so $\alpha^2 + \beta^2 = 25 - 12 = 13$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0002-4000-8000-000000000018', 'bseb-10-math', 'bseb-10-math-ch2', 'Equal & Opposite Zeroes', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2025',
    'यदि बहुपद $x^2 + (k - 4)x - 16$ के शून्यक परिमाण में बराबर किंतु विपरीत चिह्न के हों, तो $k$ का मान क्या होगा?',
    'If the zeroes of $x^2 + (k - 4)x - 16$ are equal in magnitude but opposite in sign, what is $k$?',
    $json$[{"key":"A","text_hi":"$0$","text_en":"$0$"},{"key":"B","text_hi":"$-4$","text_en":"$-4$"},{"key":"C","text_hi":"$16$","text_en":"$16$"},{"key":"D","text_hi":"$4$","text_en":"$4$"}]$json$::jsonb, 'D',
    'विपरीत चिह्न के बराबर शून्यकों का योगफल $0$ होता है, अतः $b = 0$।', 'Sum of equal and opposite zeroes is $0$, forcing $b = 0$.',
    '$\alpha + (-\alpha) = 0 \implies -(k - 4) = 0 \implies k = 4$।', 'Setting sum $-(k - 4) = 0$ yields $k = 4$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0002-4000-8000-000000000019', 'bseb-10-math', 'bseb-10-math-ch2', 'Zeroes & Verification 2M', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2024',
    'द्विघात बहुपद $x^2 - 2x - 8$ के शून्यक ज्ञात कीजिए और शून्यकों तथा गुणांकों के बीच के संबंध की सत्यता की जाँच कीजिए।',
    'Find the zeroes of the quadratic polynomial $x^2 - 2x - 8$ and verify the relationship between its zeroes and coefficients.',
    NULL, NULL,
    'मध्य पद $-2x$ को $-4x + 2x$ में तोड़ें और $\alpha + \beta = -b/a, \alpha\beta = c/a$ सत्यापित करें।', 'Split $-2x = -4x + 2x$ to get zeroes, then verify sum and product.',
    NULL, NULL,
    'दिया गया बहुपद: $p(x) = x^2 - 2x - 8$ (यहाँ $a = 1, b = -2, c = -8$)।

**चरण 1 — शून्यक ज्ञात करना:**
$$x^2 - 4x + 2x - 8 = 0 \implies x(x - 4) + 2(x - 4) = 0 \implies (x - 4)(x + 2) = 0$$
अतः शून्यक $\alpha = 4$ और $\beta = -2$ हैं।

**चरण 2 — संबंध की सत्यता की जाँच:**
- शून्यकों का योग: $\alpha + \beta = 4 + (-2) = 2$ तथा $-\frac{b}{a} = -\frac{-2}{1} = 2$ (सत्यापित!)
- शून्यकों का गुणनफल: $\alpha\beta = 4 \times (-2) = -8$ तथा $\frac{c}{a} = \frac{-8}{1} = -8$ (सत्यापित!)', 'Given $p(x) = x^2 - 2x - 8$ ($a = 1, b = -2, c = -8$).

**Step 1 — Zeroes:**
$$x^2 - 4x + 2x - 8 = 0 \implies (x - 4)(x + 2) = 0 \implies \alpha = 4,\; \beta = -2$$

**Step 2 — Verification:**
- Sum: $\alpha + \beta = 4 + (-2) = 2$ and $-\frac{b}{a} = -\frac{-2}{1} = 2$ (Verified).
- Product: $\alpha\beta = 4(-2) = -8$ and $\frac{c}{a} = \frac{-8}{1} = -8$ (Verified).',
    $json$[{"cue_hi":"गुणा = -8, जोड़ = -2 ⇒ (-4, +2)","cue_en":"Product = -8, Sum = -2 -> (-4, +2)"},{"cue_hi":"दोनों संबंध (योग और गुणनफल) अलग-अलग जाँचें","cue_en":"Verify both sum and product explicitly"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"गुणनखंड कर शून्यक α = 4 और β = -2 सही निकालना","criterion_en":"Factorises and finds zeroes 4 and -2 accurately"},{"step_no":2,"marks":1,"criterion_hi":"योग (-b/a = 2) तथा गुणनफल (c/a = -8) दोनों संबंध सत्यापित करना","criterion_en":"Verifies both sum (-b/a) and product (c/a) relations"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0002-4000-8000-000000000020', 'bseb-10-math', 'bseb-10-math-ch2', 'Biquadratic Zeroes 5M', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2023',
    'बहुपद $3x^4 + 6x^3 - 2x^2 - 10x - 5$ के अन्य सभी शून्यक ज्ञात कीजिए, यदि इसके दो शून्यक $\sqrt{\frac{5}{3}}$ और $-\sqrt{\frac{5}{3}}$ हैं।',
    'Obtain all other zeroes of $3x^4 + 6x^3 - 2x^2 - 10x - 5$, if two of its zeroes are $\sqrt{\frac{5}{3}}$ and $-\sqrt{\frac{5}{3}}$.',
    NULL, NULL,
    'दोनों शून्यकों से द्विघात गुणनखंड $(3x^2 - 5)$ बनाएँ, उससे दिए गए बहुपद को भाग दें और भागफल के शून्यक निकालें।', 'Form quadratic factor $(3x^2 - 5)$ from the two given zeroes, divide $p(x)$ by it, and solve the quotient.',
    NULL, NULL,
    '**चरण 1 — दिए गए शून्यकों से गुणनखंड बनाना:**
चूँकि $\sqrt{\frac{5}{3}}$ और $-\sqrt{\frac{5}{3}}$ शून्यक हैं, अतः इनका गुणनफल एक गुणनखंड होगा:
$$\left(x - \sqrt{\frac{5}{3}}\right)\left(x + \sqrt{\frac{5}{3}}\right) = x^2 - \frac{5}{3} = \frac{1}{3}(3x^2 - 5)$$
अतः $g(x) = 3x^2 - 5$ दिए गए बहुपद $p(x)$ का एक गुणनखंड है।

**चरण 2 — $p(x)$ को $3x^2 - 5$ से विभाजित करना:**
- पहला पद: $\frac{3x^4}{3x^2} = x^2 \implies x^2(3x^2 - 5) = 3x^4 - 5x^2$। घटाने पर: $6x^3 + 3x^2 - 10x - 5$।
- दूसरा पद: $\frac{6x^3}{3x^2} = 2x \implies 2x(3x^2 - 5) = 6x^3 - 10x$। घटाने पर: $3x^2 - 5$।
- तीसरा पद: $\frac{3x^2}{3x^2} = 1 \implies 1(3x^2 - 5) = 3x^2 - 5$। घटाने पर शेषफल $= 0$।

**चरण 3 — भागफल के गुणनखंड:**
प्राप्त भागफल $q(x) = x^2 + 2x + 1 = (x + 1)^2 = (x + 1)(x + 1)$।

**चरण 4 — अन्य सभी शून्यक:**
$(x + 1)(x + 1) = 0 \implies x = -1, -1$।
**उत्तर:** बहुपद के अन्य दो शून्यक **$-1$ और $-1$** हैं।', '**Step 1 — Quadratic Factor from Given Zeroes:**
$$\left(x - \sqrt{\frac{5}{3}}\right)\left(x + \sqrt{\frac{5}{3}}\right) = x^2 - \frac{5}{3} \implies g(x) = 3x^2 - 5$$

**Step 2 — Polynomial Long Division ($p(x) \div (3x^2 - 5)$):**
- $x^2(3x^2 - 5) = 3x^4 - 5x^2$; remainder $= 6x^3 + 3x^2 - 10x - 5$.
- $+2x(3x^2 - 5) = 6x^3 - 10x$; remainder $= 3x^2 - 5$.
- $+1(3x^2 - 5) = 3x^2 - 5$; remainder $= 0$.

**Step 3 — Factorising Quotient:**
$$q(x) = x^2 + 2x + 1 = (x + 1)^2$$

**Step 4 — Remaining Zeroes:**
Setting $(x + 1)^2 = 0$ gives $x = -1, -1$.
**Answer:** The other two zeroes are **$-1$ and $-1$**.',
    $json$[{"cue_hi":"दो शून्यकों से गुणनखंड (3x² - 5) बनाएँ","cue_en":"Build factor (3x^2 - 5) from the two given zeroes"},{"cue_hi":"भागफल q(x) = x² + 2x + 1, शेषफल = 0","cue_en":"Division yields q(x) = x^2 + 2x + 1 with remainder 0"},{"cue_hi":"(x + 1)² = 0 से दो बराबर शून्यक -1, -1","cue_en":"(x + 1)^2 = 0 gives repeated zeroes -1 and -1"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"दिए गए शून्यकों से द्विघात गुणनखंड (3x² - 5) या (x² - 5/3) बनाना","criterion_en":"Forms quadratic factor (3x^2 - 5) or (x^2 - 5/3)"},{"step_no":2,"marks":2,"criterion_hi":"लंबी भाग प्रक्रिया से शुद्ध भागफल x² + 2x + 1 और शेषफल 0 प्राप्त करना","criterion_en":"Divides accurately to obtain quotient x^2 + 2x + 1 and remainder 0"},{"step_no":3,"marks":1,"criterion_hi":"भागफल x² + 2x + 1 = (x + 1)² का गुणनखंडन","criterion_en":"Factorises quotient into (x + 1)^2"},{"step_no":4,"marks":1,"criterion_hi":"अन्य दो शून्यक -1 और -1 स्पष्ट उत्तर के रूप में लिखना","criterion_en":"States final remaining zeroes -1 and -1 clearly"}]$json$::jsonb,
    NULL,
    true
  )
ON CONFLICT (id) DO UPDATE SET
  subject_id          = EXCLUDED.subject_id,
  chapter_id          = EXCLUDED.chapter_id,
  topic_tag           = EXCLUDED.topic_tag,
  bank_pool           = EXCLUDED.bank_pool,
  question_type       = EXCLUDED.question_type,
  difficulty_tier     = EXCLUDED.difficulty_tier,
  exam_year_tag       = EXCLUDED.exam_year_tag,
  q_hi                = EXCLUDED.q_hi,
  q_en                = EXCLUDED.q_en,
  options_json        = EXCLUDED.options_json,
  correct_option      = EXCLUDED.correct_option,
  clue_hi             = EXCLUDED.clue_hi,
  clue_en             = EXCLUDED.clue_en,
  explanation_hi      = EXCLUDED.explanation_hi,
  explanation_en      = EXCLUDED.explanation_en,
  model_answer_hi     = EXCLUDED.model_answer_hi,
  model_answer_en     = EXCLUDED.model_answer_en,
  memory_cues_json    = EXCLUDED.memory_cues_json,
  marking_scheme_json = EXCLUDED.marking_scheme_json,
  visual_asset_json   = EXCLUDED.visual_asset_json,
  is_published        = EXCLUDED.is_published;

-- #############################################################################
-- CHAPTER 3: BSEB-10-MATH-CH3 — Pair of Linear Equations in Two Variables
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-math-ch3',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: दो चर वाले रैखिक समीकरण युग्म",
  "title_en": "30-Second Mindmap: Pair of Linear Equations in Two Variables",
  "read_time_seconds": 30,
  "central_node": {
    "id": "math3-root",
    "label_hi": "a₁x + b₁y + c₁ = 0 & a₂x + b₂y + c₂ = 0",
    "label_en": "a1x + b1y + c1 = 0 & a2x + b2y + c2 = 0",
    "subtitle_hi": "दो सरल रेखाएँ · BSEB भार: 10 अंक (5M ग्राफ़ पक्का!)",
    "subtitle_en": "Two Straight Lines · BSEB Weightage: 10 Marks (5M Graph!)"
  },
  "branches": [
    {
      "id": "math3-b1",
      "label_hi": "1. अद्वितीय हल (अविरोधी / संगत)",
      "label_en": "1. Unique Solution (Consistent)",
      "color": "#047857",
      "formula_latex": "\\frac{a_1}{a_2} \\neq \\frac{b_1}{b_2}",
      "children": [
        {
          "id": "math3-b1a",
          "label_hi": "आलेख: प्रतिच्छेदी रेखाएँ (1 बिंदु पर कटान)",
          "label_en": "Graph: Intersecting lines (1 common point)"
        },
        {
          "id": "math3-b1b",
          "label_hi": "समीकरण युग्म संगत व स्वतंत्र (अविरोधी)",
          "label_en": "Pair is consistent and independent"
        }
      ]
    },
    {
      "id": "math3-b2",
      "label_hi": "2. अनंत हल (आश्रित / संगत)",
      "label_en": "2. Infinitely Many Solutions",
      "color": "#1E3A8A",
      "formula_latex": "\\frac{a_1}{a_2} = \\frac{b_1}{b_2} = \\frac{c_1}{c_2}",
      "children": [
        {
          "id": "math3-b2a",
          "label_hi": "आलेख: संपाती रेखाएँ (एक के ऊपर एक)",
          "label_en": "Graph: Coincident lines (overlapping)"
        },
        {
          "id": "math3-b2b",
          "label_hi": "समीकरण युग्म संगत व आश्रित (Dependent)",
          "label_en": "Pair is consistent and dependent"
        }
      ]
    },
    {
      "id": "math3-b3",
      "label_hi": "3. कोई हल नहीं (विरोधी / असंगत)",
      "label_en": "3. No Solution (Inconsistent)",
      "color": "#B91C1C",
      "formula_latex": "\\frac{a_1}{a_2} = \\frac{b_1}{b_2} \\neq \\frac{c_1}{c_2}",
      "children": [
        {
          "id": "math3-b3a",
          "label_hi": "आलेख: समानांतर रेखाएँ (कभी नहीं मिलतीं)",
          "label_en": "Graph: Parallel lines (never meet)"
        },
        {
          "id": "math3-b3b",
          "label_hi": "समीकरण युग्म असंगत / विरोधी",
          "label_en": "Pair is inconsistent"
        }
      ]
    },
    {
      "id": "math3-b4",
      "label_hi": "4. हल करने की 4 विधियाँ",
      "label_en": "4. Four Solving Methods",
      "color": "#B45309",
      "children": [
        {
          "id": "math3-b4a",
          "label_hi": "ग्राफीय विधि (5M), प्रतिस्थापन, विलोपन",
          "label_en": "Graphical (5M), Substitution, Elimination"
        },
        {
          "id": "math3-b4b",
          "label_hi": "वज्र-गुणन (Cross-Multiplication) व नाव-धारा अनुप्रयोग",
          "label_en": "Cross-Multiplication & Boat-Stream applications"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "math3-sec1",
    "order": 1,
    "heading_hi": "1. दो रेखाओं की तीन ज्यामितीय स्थितियाँ — एक झलक में पूरा रहस्य",
    "heading_en": "1. Three Geometric Cases of Two Straight Lines — The Whole Chapter at a Glance",
    "analogy_hi": "पटना की दो सड़कों की कल्पना कीजिए: (1) डाकबंगला चौराहे पर दो सड़कें **एक बिंदु पर काटती हैं** — वही **अद्वितीय हल** है! (2) राजेंद्रनगर रेलवे की दो पटरियाँ **समानांतर** चलती हैं और कभी नहीं मिलतीं — यानी **कोई हल नहीं**! (3) एक ही सड़क के ऊपर दूसरी सड़क बिछी हो (**संपाती**) — तो हर बिंदु साझा है, यानी **अनंत हल**!",
    "analogy_en": "Picture two roads in Patna: (1) Two roads crossing at Dakbungalow Chauraha meet at **one unique point** (Unique solution); (2) Two parallel railway tracks **never meet** (No solution); (3) Two overlapping lines lie **on top of each other** (Infinitely many solutions)!",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "दो रैखिक समीकरणों के आलेख की तीन संभावित स्थितियाँ",
      "title_en": "Three Possible Graphical Cases of a Pair of Linear Equations",
      "caption_hi": "प्रतिच्छेदी (1 हल), संपाती (अनंत हल) तथा समानांतर (0 हल) — अनुपात देखकर 3 सेकंड में पहचानें।",
      "caption_en": "Intersecting (1 solution), Coincident (infinite solutions), Parallel (0 solutions).",
      "viewBox": "0 0 640 230",
      "elements": [
        {
          "kind": "rect",
          "x": 14,
          "y": 16,
          "width": 194,
          "height": 198,
          "rx": 10,
          "fill": "#ECFDF5",
          "stroke": "#059669",
          "strokeWidth": 2
        },
        {
          "kind": "line",
          "x1": 42,
          "y1": 145,
          "x2": 180,
          "y2": 52,
          "stroke": "#1E3A8A",
          "strokeWidth": 3
        },
        {
          "kind": "line",
          "x1": 42,
          "y1": 58,
          "x2": 180,
          "y2": 142,
          "stroke": "#D97706",
          "strokeWidth": 3
        },
        {
          "kind": "circle",
          "cx": 112,
          "cy": 99,
          "r": 6,
          "fill": "#059669"
        },
        {
          "kind": "label",
          "x": 111,
          "y": 174,
          "text_hi": "प्रतिच्छेदी (1 हल)",
          "text_en": "Intersecting (1 Sol)",
          "fill": "#047857",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 111,
          "y": 196,
          "text_hi": "a1/a2 ≠ b1/b2",
          "text_en": "a1/a2 ≠ b1/b2",
          "fill": "#0F172A",
          "fontSize": 12,
          "anchor": "middle",
          "bold": false
        },
        {
          "kind": "rect",
          "x": 223,
          "y": 16,
          "width": 194,
          "height": 198,
          "rx": 10,
          "fill": "#EFF6FF",
          "stroke": "#1E3A8A",
          "strokeWidth": 2
        },
        {
          "kind": "line",
          "x1": 252,
          "y1": 145,
          "x2": 388,
          "y2": 55,
          "stroke": "#1E3A8A",
          "strokeWidth": 5.5
        },
        {
          "kind": "line",
          "x1": 252,
          "y1": 145,
          "x2": 388,
          "y2": 55,
          "stroke": "#F59E0B",
          "strokeWidth": 2,
          "dashed": true
        },
        {
          "kind": "label",
          "x": 320,
          "y": 174,
          "text_hi": "संपाती (अनंत हल)",
          "text_en": "Coincident (Infinite)",
          "fill": "#1E3A8A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 320,
          "y": 196,
          "text_hi": "a1/a2 = b1/b2 = c1/c2",
          "text_en": "a1/a2 = b1/b2 = c1/c2",
          "fill": "#0F172A",
          "fontSize": 12,
          "anchor": "middle",
          "bold": false
        },
        {
          "kind": "rect",
          "x": 432,
          "y": 16,
          "width": 194,
          "height": 198,
          "rx": 10,
          "fill": "#FEF2F2",
          "stroke": "#DC2626",
          "strokeWidth": 2
        },
        {
          "kind": "line",
          "x1": 460,
          "y1": 126,
          "x2": 594,
          "y2": 46,
          "stroke": "#1E3A8A",
          "strokeWidth": 3
        },
        {
          "kind": "line",
          "x1": 464,
          "y1": 158,
          "x2": 598,
          "y2": 78,
          "stroke": "#DC2626",
          "strokeWidth": 3
        },
        {
          "kind": "label",
          "x": 529,
          "y": 174,
          "text_hi": "समानांतर (कोई हल नहीं)",
          "text_en": "Parallel (No Solution)",
          "fill": "#B91C1C",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 529,
          "y": 196,
          "text_hi": "a1/a2 = b1/b2 ≠ c1/c2",
          "text_en": "a1/a2 = b1/b2 ≠ c1/c2",
          "fill": "#0F172A",
          "fontSize": 12,
          "anchor": "middle",
          "bold": false
        }
      ]
    },
    "concept_md_hi": "### दो चर वाले रैखिक समीकरण युग्म का मानक रूप\n$$a_1x + b_1y + c_1 = 0, \\qquad a_2x + b_2y + c_2 = 0$$\nजहाँ $a_1^2 + b_1^2 \\neq 0$ और $a_2^2 + b_2^2 \\neq 0$।\n\n### संगत (Consistent) बनाम असंगत (Inconsistent) की पहचान\n- **संगत (Consistent):** कम से कम एक हल हो! इसमें **दो स्थितियाँ** आती हैं — अद्वितीय हल (अविरोधी) **और** अनंत हल (आश्रित)।\n- **असंगत / विरोधी (Inconsistent):** एक भी हल न हो (केवल समानांतर रेखाएँ)।\n\n### $k$ का मान ज्ञात करना (BSEB का सबसे प्रिय प्रश्न!)\n**उदाहरण:** $kx + 3y = 7$ तथा $2x + 6y = 14$ के अनंत हल होने के लिए $k$ का मान ज्ञात करें।\n- अनंत हल के लिए $\\frac{a_1}{a_2} = \\frac{b_1}{b_2} = \\frac{c_1}{c_2} \\implies \\frac{k}{2} = \\frac{3}{6} = \\frac{7}{14} \\implies \\frac{k}{2} = \\frac{1}{2} \\implies k = 1$।",
    "concept_md_en": "### Standard Form of a Pair of Linear Equations\n$$a_1x + b_1y + c_1 = 0, \\qquad a_2x + b_2y + c_2 = 0$$\nwith $a_1^2 + b_1^2 \\neq 0$ and $a_2^2 + b_2^2 \\neq 0$.\n\n### Consistent vs Inconsistent Systems\n- **Consistent:** At least one solution exists — includes BOTH **Unique Solution** (intersecting) and **Infinitely Many Solutions** (coincident).\n- **Inconsistent:** Zero solutions exist — **Parallel lines** only.\n\n### Finding Unknown $k$ (BSEB Favourite!)\nFor $kx + 3y = 7$ and $2x + 6y = 14$ to have infinitely many solutions: $\\frac{k}{2} = \\frac{3}{6} = \\frac{7}{14} \\implies k = 1$.",
    "exam_tip_hi": "अनुपात निकालने से पहले सुनिश्चित करें कि दोनों समीकरणों के अचर पद $c_1, c_2$ बराबर चिह्न की **एक ही तरफ** हों (दोनों LHS में या दोनों RHS में) — वरना चिह्न की गलती हो जाएगी!",
    "exam_tip_en": "Before comparing $c_1/c_2$, make sure BOTH constants sit on the **same side** of the equals sign (both LHS or both RHS)!",
    "glossary_terms": [
      {
        "term_hi": "संगत युग्म (Consistent Pair)",
        "term_en": "Consistent Pair",
        "pronunciation_hi": "सं-गत युग्-म",
        "definition_hi": "ऐसा रैखिक समीकरण युग्म जिसका कम से कम एक हल (अद्वितीय या अनंत) विद्यमान हो।",
        "definition_en": "A pair of linear equations that possesses at least one solution (unique or infinite)."
      },
      {
        "term_hi": "संपाती रेखाएँ (Coincident Lines)",
        "term_en": "Coincident Lines",
        "pronunciation_hi": "सं-पा-ती रे-खा-एँ",
        "definition_hi": "वे दो रेखाएँ जो पूर्णतः एक-दूसरे के ऊपर स्थित हों और अनंत उभयनिष्ठ बिंदु रखती हों।",
        "definition_en": "Two lines lying completely on top of each other, sharing infinitely many solutions."
      }
    ],
    "quick_check": {
      "q_hi": "यदि दो रैखिक समीकरणों के आलेख समानांतर रेखाएँ हों, तो समीकरण युग्म के कितने हल होंगे?",
      "q_en": "If the graphs of two linear equations are parallel lines, how many solutions does the system have?",
      "answer_hi": "**कोई हल नहीं ($0$ हल)** — समीकरण युग्म असंगत (विरोधी) होता है।",
      "answer_en": "**No solution ($0$ solutions)** — the pair is inconsistent."
    }
  },
  {
    "id": "math3-sec2",
    "order": 2,
    "heading_hi": "2. अनुपात तुलना मास्टर तालिका — हर साल 4–5 अंक सीधे पक्के!",
    "heading_en": "2. Master Ratio-Comparison Table — 4–5 Guaranteed Marks Every Year!",
    "analogy_hi": "डॉक्टर जैसे नाड़ी पकड़कर बीमारी बता देते हैं, वैसे ही $a_1/a_2, b_1/b_2, c_1/c_2$ के तीन अनुपात देखते ही आप बिना ग्राफ़ खींचे समीकरण युग्म की पूरी कुंडली बता सकते हैं!",
    "analogy_en": "Just as a doctor reads a pulse, checking the three ratios $a_1/a_2, b_1/b_2, c_1/c_2$ reveals the complete geometric and algebraic behaviour of any linear pair in seconds!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "रैखिक समीकरण युग्म: अनुपात, आलेख, हल व संगतता की संपूर्ण सारणी",
      "title_en": "Pair of Linear Equations: Complete Ratio, Graph, Solution & Consistency Chart",
      "headers_hi": [
        "अनुपात शर्त",
        "आलेखीय निरूपण",
        "बीजगणितीय हल",
        "युग्म की प्रकृति",
        "उदाहरण"
      ],
      "headers_en": [
        "Ratio Condition",
        "Graphical Form",
        "Algebraic Solutions",
        "Nature of Pair",
        "Example"
      ],
      "rows": [
        {
          "cells_hi": [
            "a1/a2 ≠ b1/b2",
            "प्रतिच्छेदी रेखाएँ",
            "केवल एक (अद्वितीय) हल",
            "संगत (अविरोधी)",
            "x - 2y = 0, 3x + 4y = 20"
          ],
          "cells_en": [
            "a1/a2 ≠ b1/b2",
            "Intersecting lines",
            "Exactly one (unique) solution",
            "Consistent (independent)",
            "x - 2y = 0, 3x + 4y = 20"
          ]
        },
        {
          "cells_hi": [
            "a1/a2 = b1/b2 = c1/c2",
            "संपाती रेखाएँ",
            "अपरिमित रूप से अनेक हल",
            "संगत (आश्रित)",
            "2x + 3y = 9, 4x + 6y = 18"
          ],
          "cells_en": [
            "a1/a2 = b1/b2 = c1/c2",
            "Coincident lines",
            "Infinitely many solutions",
            "Consistent (dependent)",
            "2x + 3y = 9, 4x + 6y = 18"
          ]
        },
        {
          "cells_hi": [
            "a1/a2 = b1/b2 ≠ c1/c2",
            "समानांतर रेखाएँ",
            "कोई हल नहीं",
            "असंगत (विरोधी)",
            "x + 2y = 4, 2x + 4y = 12"
          ],
          "cells_en": [
            "a1/a2 = b1/b2 ≠ c1/c2",
            "Parallel lines",
            "No solution",
            "Inconsistent",
            "x + 2y = 4, 2x + 4y = 12"
          ]
        }
      ]
    },
    "concept_md_hi": "### ग्राफीय विधि (Graphical Method — BSEB में 5 अंक लगभग हर वर्ष!)\nग्राफ़ पेपर पर पूरे $5$ अंक पाने के 4 नियम:\n1. **दोनों समीकरणों की मान-सारणी (Table of Values)** बनाएँ — प्रत्येक रेखा के लिए कम से कम **2 (बेहतर 3) पूर्णांक बिंदु** चुनें (जैसे $x = 0$ और $y = 0$ रखने से अंतःखंड तुरंत मिल जाते हैं!)।\n2. ग्राफ़ पेपर पर X-अक्ष ($XOX'$) और Y-अक्ष ($YOY'$) खींचकर **पैमाना (Scale: 1 बड़ा खाना = 1 इकाई)** दाएँ ऊपर लिखें।\n3. दोनों सरल रेखाएँ स्केल से खींचकर उनके ऊपर उनका समीकरण लिख दें।\n4. **प्रतिच्छेद बिंदु $(x, y)$** को गोले से चिह्नित कर स्पष्ट लिखें: **\"अतः अभीष्ट हल $x = \\dots, y = \\dots$ है।\"**\n\n> **बोनस जाँच:** ग्राफ़ बनाने से पहले मन में विलोपन विधि से $(x, y)$ निकाल लें, ताकि आपकी दोनों रेखाएँ बिल्कुल सटीक प्रतिच्छेद बिंदु पर काटें!",
    "concept_md_en": "### Graphical Method (Guaranteed 5-Marker in BSEB!)\nFour steps to score $5/5$ on the BSEB graph question:\n1. Build a **value table** for each line with at least 2–3 clean integer points (try $x = 0$ and $y = 0$ first!).\n2. Draw labeled axes $XOX'$ and $YOY'$ and write the **Scale** (e.g., $1\\text{ cm} = 1\\text{ unit}$) at the top right.\n3. Plot points, draw crisp straight lines with a ruler, and label each line with its equation.\n4. Circle the intersection point $(x, y)$ and state the final solution clearly.\n\n> **Pro Check:** Solve algebraically in rough work first so you know the exact intersection point before plotting!",
    "exam_tip_hi": "बिहार बोर्ड की कॉपी में ग्राफ़ के साथ **मान-सारणी (Value Table)** और **प्रतिच्छेद बिंदु के निर्देशांक** साफ़-साफ़ लिखने पर ही पूरे $5$ में से $5$ अंक मिलते हैं!",
    "exam_tip_en": "Always show the **value tables** alongside the graph and explicitly write the coordinates of the intersection point to earn full $5/5$ marks!",
    "glossary_terms": [
      {
        "term_hi": "असंगत / विरोधी युग्म",
        "term_en": "Inconsistent Pair",
        "pronunciation_hi": "अ-सं-गत / वि-रो-धी युग्-म",
        "definition_hi": "ऐसा समीकरण युग्म जिसका कोई हल नहीं होता (समानांतर रेखाएँ, $\\frac{a_1}{a_2} = \\frac{b_1}{b_2} \\neq \\frac{c_1}{c_2}$)।",
        "definition_en": "A linear system with zero solutions (parallel lines, $\\frac{a_1}{a_2} = \\frac{b_1}{b_2} \\neq \\frac{c_1}{c_2}$)."
      },
      {
        "term_hi": "प्रतिच्छेद बिंदु (Point of Intersection)",
        "term_en": "Point of Intersection",
        "pronunciation_hi": "प्र-तिच-छेद बिं-दु",
        "definition_hi": "वह उभयनिष्ठ बिंदु $(x, y)$ जहाँ दोनों सरल रेखाएँ एक-दूसरे को काटती हैं — यही युग्म का अद्वितीय हल है।",
        "definition_en": "The unique common point $(x, y)$ where two lines cross, giving the solution of the system."
      }
    ],
    "quick_check": {
      "q_hi": "समीकरण युग्म $2x + 3y = 5$ और $4x + 6y = 15$ का आलेख कैसी रेखाएँ होंगी?",
      "q_en": "What type of lines represent $2x + 3y = 5$ and $4x + 6y = 15$?",
      "answer_hi": "यहाँ $\\frac{2}{4} = \\frac{3}{6} \\neq \\frac{5}{15}$ ($\\frac{1}{2} = \\frac{1}{2} \\neq \\frac{1}{3}$), अतः **समानांतर रेखाएँ (कोई हल नहीं)**।",
      "answer_en": "Here $\\frac{2}{4} = \\frac{3}{6} \\neq \\frac{5}{15}$, so **parallel lines (no solution)**."
    }
  },
  {
    "id": "math3-sec3",
    "order": 3,
    "heading_hi": "3. बीजगणितीय विधियाँ — प्रतिस्थापन, विलोपन और वज्र-गुणन विधि",
    "heading_en": "3. Algebraic Methods — Substitution, Elimination & Cross-Multiplication",
    "analogy_hi": "दो चर $x$ और $y$ को एक साथ हल करना दो नावों पर एक साथ पैर रखने जैसा है — इसलिए हर बीजगणितीय विधि का एक ही लक्ष्य है: **किसी एक चर को गायब करो, दूसरे का मान निकालो, और फिर पहले का मान पाओ!**",
    "analogy_en": "Solving for $x$ and $y$ simultaneously is tricky — so every algebraic method shares one clever goal: **eliminate one variable to find the other, then back-substitute!**",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "सही बीजगणितीय विधि चुनने का स्मार्ट निर्णय चार्ट",
      "title_en": "Smart Decision Flowchart for Choosing the Best Algebraic Method",
      "direction": "TB",
      "steps": [
        {
          "id": "lin1",
          "label_hi": "समीकरण देखें: क्या किसी चर का गुणांक 1 या -1 है?",
          "label_en": "Inspect equations: does any variable have coefficient 1 or -1?",
          "detail_hi": "जैसे x + y = 14 या s - t = 3",
          "detail_en": "e.g. x + y = 14 or s - t = 3",
          "accent": "indigo"
        },
        {
          "id": "lin2",
          "label_hi": "प्रतिस्थापन (Substitution): एक चर को दूसरे के पद में रख दें",
          "label_en": "Substitution: express one variable in terms of the other",
          "detail_hi": "x = 14 - y को दूसरे समीकरण में रखें",
          "detail_en": "Substitute x = 14 - y into the second equation",
          "accent": "emerald"
        },
        {
          "id": "lin3",
          "label_hi": "विलोपन (Elimination — सबसे तेज़!): गुणांक बराबर कर जोड़ें या घटाएँ",
          "label_en": "Elimination (Fastest!): equalize a coefficient and add/subtract",
          "detail_hi": "समान चिह्न → घटाएँ | विपरीत चिह्न → जोड़ें",
          "detail_en": "Same sign -> subtract | Opposite sign -> add",
          "accent": "amber"
        },
        {
          "id": "lin4",
          "label_hi": "वज्र-गुणन (Cross-Multiplication): बड़े या अक्षर गुणांकों के लिए सूत्र",
          "label_en": "Cross-Multiplication: direct formula for large/literal coefficients",
          "detail_hi": "2312 क्रम: b → c → a → b लिखकर तिर्यक गुणा करें",
          "detail_en": "2312 cycle: write b -> c -> a -> b and cross-multiply",
          "accent": "slate"
        }
      ],
      "edges": [
        {
          "from": "lin1",
          "to": "lin2",
          "label_hi": "हाँ (सरल)",
          "label_en": "Yes (simple)"
        },
        {
          "from": "lin1",
          "to": "lin3",
          "label_hi": "सामान्यतः सर्वश्रेष्ठ",
          "label_en": "Best overall"
        },
        {
          "from": "lin3",
          "to": "lin4",
          "label_hi": "जब विधि निर्दिष्ट हो",
          "label_en": "When specified"
        }
      ]
    },
    "concept_md_hi": "### 1. विलोपन विधि (Elimination Method — सबसे तेज़ और सुरक्षित)\n**उदाहरण:** $3x + 4y = 10$ (समी. 1) तथा $2x - 2y = 2$ (समी. 2) हल करें।\n- समी. (2) को $2$ से गुणा करें ताकि $y$ का गुणांक $4$ हो जाए: $4x - 4y = 4$ (समी. 3)।\n- समी. (1) $+$ समी. (3) (विपरीत चिह्न $+4y$ और $-4y$ कट जाएँगे):\n  $$7x = 14 \\implies x = 2$$\n- $x = 2$ को समी. (2) में रखने पर: $2(2) - 2y = 2 \\implies 2y = 2 \\implies y = 1$।\n- **उत्तर:** $x = 2, y = 1$।\n\n### 2. वज्र-गुणन विधि (Cross-Multiplication — \"2312\" ट्रिक!)\nसमीकरण $a_1x + b_1y + c_1 = 0$ और $a_2x + b_2y + c_2 = 0$ के लिए गुणांकों को **2312** ($b, c, a, b$) क्रम में लिखें:\n$$\\frac{x}{b_1c_2 - b_2c_1} = \\frac{y}{c_1a_2 - c_2a_1} = \\frac{1}{a_1b_2 - a_2b_1}$$\nअतः $x = \\frac{b_1c_2 - b_2c_1}{a_1b_2 - a_2b_1}$ तथा $y = \\frac{c_1a_2 - c_2a_1}{a_1b_2 - a_2b_1}$ (जहाँ $a_1b_2 - a_2b_1 \\neq 0$)।",
    "concept_md_en": "### 1. Elimination Method (Fastest & Cleanest)\n**Example:** Solve $3x + 4y = 10$ (1) and $2x - 2y = 2$ (2).\n- Multiply (2) by $2$: $4x - 4y = 4$ (3).\n- Add (1) + (3): $7x = 14 \\implies x = 2$. Back-substitute: $4 - 2y = 2 \\implies y = 1$.\n\n### 2. Cross-Multiplication Method (\"2312\" Cycle Trick)\nFor $a_1x + b_1y + c_1 = 0$ and $a_2x + b_2y + c_2 = 0$, arrange columns $b, c, a, b$:\n$$\\frac{x}{b_1c_2 - b_2c_1} = \\frac{y}{c_1a_2 - c_2a_1} = \\frac{1}{a_1b_2 - a_2b_1}$$",
    "exam_tip_hi": "वज्र-गुणन विधि लगाने से पहले **दोनों समीकरणों के RHS को $0$ बनाना अनिवार्य है** ($a_1x + b_1y + c_1 = 0$ रूप में)! अन्यथा $x$ और $y$ के चिह्न उलट जाएँगे!",
    "exam_tip_en": "Before applying cross-multiplication, ALWAYS move constants to LHS so RHS $= 0$ ($a_1x + b_1y + c_1 = 0$), otherwise the signs of $x$ and $y$ flip!",
    "glossary_terms": [
      {
        "term_hi": "विलोपन विधि (Elimination Method)",
        "term_en": "Elimination Method",
        "pronunciation_hi": "वि-लो-पन वि-धि",
        "definition_hi": "किसी एक चर के गुणांक समान बनाकर समीकरणों को जोड़ या घटाकर उस चर को विलुप्त करने की विधि।",
        "definition_en": "Solving by equalizing a variable's coefficients and adding/subtracting to eliminate it."
      },
      {
        "term_hi": "प्रतिस्थापन विधि (Substitution Method)",
        "term_en": "Substitution Method",
        "pronunciation_hi": "प्र-ति-स्था-पन वि-धि",
        "definition_hi": "एक समीकरण से किसी एक चर का मान दूसरे चर के पदों में निकालकर दूसरे समीकरण में प्रतिस्थापित करने की विधि।",
        "definition_en": "Expressing one variable in terms of the other from one equation and substituting into the second."
      }
    ],
    "quick_check": {
      "q_hi": "यदि $x + y = 14$ और $x - y = 4$ हो, तो $x$ और $y$ के मान क्या होंगे?",
      "q_en": "If $x + y = 14$ and $x - y = 4$, what are $x$ and $y$?",
      "answer_hi": "दोनों को जोड़ने पर $2x = 18 \\implies x = 9$, और $y = 14 - 9 = 5$।",
      "answer_en": "Adding gives $2x = 18 \\implies x = 9$, and $y = 14 - 9 = 5$."
    }
  },
  {
    "id": "math3-sec4",
    "order": 4,
    "heading_hi": "4. नाव-धारा, दो-अंकीय संख्या, आयु और भिन्न पर आधारित इबारती प्रश्न",
    "heading_en": "4. Word Problems Mastery: Boat-Stream, Two-Digit Numbers, Age & Fractions",
    "analogy_hi": "जब गंगा नदी में नाव **धारा के अनुकूल (Downstream)** चलती है तो नदी का बहाव नाव को आगे धकेलता है — चाल **जुड़ जाती है** ($u + v$)! और जब **धारा के प्रतिकूल (Upstream)** चलती है तो बहाव रोकता है — चाल **घट जाती है** ($u - v$)! बस यही एक विचार 5-अंक के नाव-धारा सवाल को हलुआ बना देता है।",
    "analogy_en": "When a boat rows **downstream** on the Ganga, the current pushes it forward — speeds **add** ($u + v$). Rowing **upstream**, the current opposes it — speeds **subtract** ($u - v$). That single insight unlocks every 5-mark boat-stream problem!",
    "visual_diagram": {
      "type": "FORMULA_CARD",
      "title_hi": "इबारती प्रश्नों के 4 ब्रह्मास्त्र मॉडल (Word Problem Templates)",
      "title_en": "4 Master Algebraic Models for BSEB Word Problems",
      "formulas": [
        {
          "latex": "v_{\\text{down}} = u + v, \\qquad v_{\\text{up}} = u - v",
          "meaning_hi": "नाव की स्थिर जल में चाल = u, धारा की चाल = v (सदैव u > v)",
          "meaning_en": "Boat speed in still water = u, stream speed = v (always u > v)",
          "unit": "km/h",
          "example_hi": "अनुकूल समय = d/(u+v), प्रतिकूल समय = d/(u-v)",
          "example_en": "Downstream time = d/(u+v), Upstream time = d/(u-v)"
        },
        {
          "latex": "N = 10x + y, \\qquad N_{\\text{rev}} = 10y + x",
          "meaning_hi": "दो अंकों की संख्या जहाँ दहाई का अंक = x तथा इकाई का अंक = y",
          "meaning_en": "Two-digit number with tens digit x and units digit y; reversed = 10y + x",
          "example_hi": "अंक पलटने पर अंतर: (10x+y) - (10y+x) = 9(x - y)",
          "example_en": "Difference on reversing digits = 9(x - y)"
        },
        {
          "latex": "p = \\frac{1}{x}, \\quad q = \\frac{1}{y} \\implies a_1 p + b_1 q = c_1",
          "meaning_hi": "रैखिक रूप में बदले जा सकने वाले समीकरण (Reducible Equations)",
          "meaning_en": "Equations reducible to linear form by substituting p = 1/x, q = 1/y",
          "example_hi": "2/x + 3/y = 13 को 2p + 3q = 13 बनाकर हल करें",
          "example_en": "Turn 2/x + 3/y = 13 into 2p + 3q = 13"
        },
        {
          "latex": "\\text{Fraction} = \\frac{x}{y}",
          "meaning_hi": "भिन्न समस्या: अंश = x, हर = y; फिर शर्तानुसार दो समीकरण बनाएँ",
          "meaning_en": "Fraction problems: set numerator = x, denominator = y",
          "example_hi": "अंश में 1 जोड़ें और हर में 1 घटाएँ ⇒ (x+1)/(y-1) = 1",
          "example_en": "Add 1 to numerator, subtract 1 from denominator -> (x+1)/(y-1) = 1"
        }
      ]
    },
    "concept_md_hi": "### दो अंकों की संख्या वाला क्लासिक प्रश्न (BSEB 2020, 2023)\n**प्रश्न:** दो अंकों की एक संख्या के अंकों का योग $9$ है। इस संख्या का $9$ गुना, संख्या के अंकों को पलटने से बनी संख्या का $2$ गुना है। संख्या ज्ञात करें।\n- माना दहाई का अंक $= x$, इकाई का अंक $= y$। मूल संख्या $= 10x + y$, पलटी संख्या $= 10y + x$।\n- शर्त 1: $x + y = 9$ (समी. 1)\n- शर्त 2: $9(10x + y) = 2(10y + x) \\implies 90x + 9y = 20y + 2x \\implies 88x - 11y = 0 \\implies 8x - y = 0$ (समी. 2)\n- समी. (1) $+$ समी. (2): $9x = 9 \\implies x = 1 \\implies y = 8$।\n- **अभीष्ट संख्या:** $10(1) + 8 = 18$! (जाँच: $9 \\times 18 = 162$ और $2 \\times 81 = 162$!)\n\n### आयु समस्या ट्रिक\n- $5$ वर्ष **पूर्व** (ago): $(x - 5)$ और $(y - 5)$\n- $5$ वर्ष **पश्चात्** (hence): $(x + 5)$ और $(y + 5)$ — दोनों की आयु समान रूप से घटती या बढ़ती है!",
    "concept_md_en": "### Classic Two-Digit Number Problem (BSEB 2020, 2023)\nSum of digits is $9$; $9$ times the number equals twice the number obtained by reversing its digits.\n- Let tens $= x$, units $= y$. Condition 1: $x + y = 9$.\n- Condition 2: $9(10x + y) = 2(10y + x) \\implies 88x - 11y = 0 \\implies y = 8x$.\n- Solving gives $x = 1, y = 8 \\implies$ **Number $= 18$** (Check: $9 \\times 18 = 162 = 2 \\times 81$!).\n\n### Age Problem Rule\nRemember that $t$ years ago subtracts $t$ from BOTH ages $(x-t, y-t)$, and $t$ years later adds $t$ to BOTH $(x+t, y+t)$.",
    "exam_tip_hi": "दो अंकों की संख्या वाले सवाल में कभी $x + y$ को संख्या न लिखें — दहाई का अंक $10$ से गुणा होता है, इसलिए संख्या हमेशा **$10x + y$** ही होती है!",
    "exam_tip_en": "Never write a two-digit number as $x + y$ or $xy$ — place value makes it **$10x + y$**!",
    "glossary_terms": [
      {
        "term_hi": "अनुकूल चाल (Downstream Speed)",
        "term_en": "Downstream Speed",
        "pronunciation_hi": "अ-नु-कूल चाल",
        "definition_hi": "धारा की दिशा में नाव की प्रभावी चाल, जो शांत जल की चाल व धारा की चाल के योग ($u + v$) के बराबर होती है।",
        "definition_en": "Effective boat speed moving with the current, equal to $u + v$."
      },
      {
        "term_hi": "प्रतिकूल चाल (Upstream Speed)",
        "term_en": "Upstream Speed",
        "pronunciation_hi": "प्र-ति-कूल चाल",
        "definition_hi": "धारा के विपरीत दिशा में नाव की प्रभावी चाल, जो $u - v$ के बराबर होती है।",
        "definition_en": "Effective boat speed moving against the current, equal to $u - v$."
      }
    ],
    "quick_check": {
      "q_hi": "यदि शांत जल में नाव की चाल $10\\text{ km/h}$ और धारा की चाल $2\\text{ km/h}$ हो, तो प्रतिकूल (Upstream) चाल कितनी होगी?",
      "q_en": "If boat speed in still water is $10\\text{ km/h}$ and stream speed is $2\\text{ km/h}$, what is the upstream speed?",
      "answer_hi": "$u - v = 10 - 2 = 8\\text{ km/h}$।",
      "answer_en": "$u - v = 10 - 2 = 8\\text{ km/h}$."
    }
  },
  {
    "id": "math3-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (NCERT/SCERT बिहार) के संपूर्ण अभ्यास हल एवं प्रमुख संख्यात्मक उदाहरण",
    "heading_en": "5. Complete NCERT/SCERT Bihar Textbook Exercise Solutions & Key Numericals",
    "analogy_hi": "प्रश्नावली 3.1 से 3.6 तक के हर प्रकार (आलेख, अनुपात जाँच, प्रतिस्थापन, विलोपन, वज्र-गुणन और नाव-धारा) के सबसे महत्वपूर्ण NCERT/SCERT प्रश्नों के सटीक हल यहाँ एक स्थान पर संकलित हैं।",
    "analogy_en": "Every key exercise pattern from NCERT/SCERT Exercises 3.1–3.6 — graphs, ratio tests, substitution, elimination, cross-multiplication, and boat-stream — is worked out right here.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "प्रश्नावली 3.1 – 3.6: प्रमुख पाठ्यपुस्तक प्रश्नों के त्वरित हल",
      "title_en": "Exercises 3.1 – 3.6: Quick Worked Solutions Matrix",
      "headers_hi": [
        "प्रश्नावली / प्रश्न",
        "प्रश्न का सार",
        "विधि / मुख्य समीकरण",
        "अंतिम उत्तर"
      ],
      "headers_en": [
        "Exercise / Q",
        "Problem Summary",
        "Method / Core Equations",
        "Final Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "Ex 3.2 Q5",
            "आयताकार बाग: अर्धपरिमाप 36m, L = B + 4",
            "x + y = 36, x - y = 4",
            "लंबाई = 20 m, चौड़ाई = 16 m"
          ],
          "cells_en": [
            "Ex 3.2 Q5",
            "Garden half-perimeter 36m, L = B + 4",
            "x + y = 36, x - y = 4",
            "Length = 20 m, Width = 16 m"
          ]
        },
        {
          "cells_hi": [
            "Ex 3.3 Q3(v)",
            "भिन्न: +2 से 9/11, +3 से 5/6",
            "11x - 9y = -4, 6x - 5y = -3",
            "भिन्न = 7 / 9"
          ],
          "cells_en": [
            "Ex 3.3 Q3(v)",
            "Fraction: +2 -> 9/11, +3 -> 5/6",
            "11x - 9y = -4, 6x - 5y = -3",
            "Fraction = 7 / 9"
          ]
        },
        {
          "cells_hi": [
            "Ex 3.4 Q2(iv)",
            "मीना को ₹2000 के ₹50 व ₹100 के 25 नोट",
            "x + y = 25, 50x + 100y = 2000",
            "₹50 के 10 नोट, ₹100 के 15 नोट"
          ],
          "cells_en": [
            "Ex 3.4 Q2(iv)",
            "Meena Rs 2000 in 25 notes (Rs 50 & 100)",
            "x + y = 25, 50x + 100y = 2000",
            "10 notes of Rs 50, 15 of Rs 100"
          ]
        },
        {
          "cells_hi": [
            "Ex 3.5 Q2(ii)",
            "3x+y=1 व (2k-1)x+(k-1)y=2k+1 का कोई हल नहीं",
            "3/(2k-1) = 1/(k-1)",
            "k = 2"
          ],
          "cells_en": [
            "Ex 3.5 Q2(ii)",
            "No solution for 3x+y=1 & (2k-1)x+(k-1)y=2k+1",
            "3/(2k-1) = 1/(k-1)",
            "k = 2"
          ]
        },
        {
          "cells_hi": [
            "Ex 3.6 Q2(i)",
            "रितु: अनुकूल 20km/2h, प्रतिकूल 4km/2h",
            "u + v = 10, u - v = 2",
            "नाव = 6 km/h, धारा = 4 km/h"
          ],
          "cells_en": [
            "Ex 3.6 Q2(i)",
            "Ritu: 20km down in 2h, 4km up in 2h",
            "u + v = 10, u - v = 2",
            "Boat = 6 km/h, Stream = 4 km/h"
          ]
        }
      ]
    },
    "concept_md_hi": "### प्रमुख अभ्यास प्रश्नों के पूर्ण चरणबद्ध हल\n\n**1. प्रश्नावली 3.3 Q3(v) (भिन्न समस्या):** यदि किसी भिन्न के अंश और हर दोनों में $2$ जोड़ दिया जाए तो वह $\\frac{9}{11}$ हो जाती है। यदि दोनों में $3$ जोड़ दिया जाए तो वह $\\frac{5}{6}$ हो जाती है। भिन्न ज्ञात करें।\n- माना भिन्न $= \\frac{x}{y}$।\n- शर्त 1: $\\frac{x + 2}{y + 2} = \\frac{9}{11} \\implies 11x + 22 = 9y + 18 \\implies 11x - 9y = -4$ (समी. 1)\n- शर्त 2: $\\frac{x + 3}{y + 3} = \\frac{5}{6} \\implies 6x + 18 = 5y + 15 \\implies 6x - 5y = -3$ (समी. 2)\n- समी. (1) $\\times 5 -$ समी. (2) $\\times 9$: $(55x - 45y) - (54x - 45y) = -20 - (-27) \\implies x = 7$।\n- समी. (2) से: $42 - 5y = -3 \\implies 5y = 45 \\implies y = 9$। **उत्तर:** अभीष्ट भिन्न $= \\frac{7}{9}$।\n\n**2. प्रश्नावली 3.6 Q2(i) (रितु की नाव-धारा समस्या — BSEB सुपरहिट):**\n- अनुकूल: $\\frac{20}{u + v} = 2 \\implies u + v = 10$ (समी. 1)\n- प्रतिकूल: $\\frac{4}{u - v} = 2 \\implies u - v = 2$ (समी. 2)\n- जोड़ने पर $2u = 12 \\implies u = 6\\text{ km/h}$; घटाने पर $2v = 8 \\implies v = 4\\text{ km/h}$।",
    "concept_md_en": "### Step-by-Step Worked Textbook Solutions\n\n**1. Ex 3.3 Q3(v) (Fraction Problem):** Let fraction $= \\frac{x}{y}$.\n- $\\frac{x+2}{y+2} = \\frac{9}{11} \\implies 11x - 9y = -4$; $\\frac{x+3}{y+3} = \\frac{5}{6} \\implies 6x - 5y = -3$.\n- Eliminate $y$: $5(11x - 9y) - 9(6x - 5y) = -20 + 27 \\implies x = 7 \\implies y = 9$. **Fraction $= \\frac{7}{9}$**.\n\n**2. Ex 3.6 Q2(i) (Ritu Boat-Stream):**\n- Downstream: $u + v = 20/2 = 10$; Upstream: $u - v = 4/2 = 2$.\n- Adding gives $2u = 12 \\implies u = 6\\text{ km/h}$ (still water), $v = 4\\text{ km/h}$ (current).",
    "exam_tip_hi": "इबारती प्रश्न हल करने के बाद अपने उत्तर ($x, y$) को प्रश्न की **दोनों शर्तों में मौखिक रूप से रखकर जाँच** लें — 5 सेकंड की यह जाँच 100% सटीकता की गारंटी है!",
    "exam_tip_en": "After solving any word problem, plug $(x, y)$ back into BOTH original sentences mentally to verify 100% accuracy in 5 seconds!",
    "glossary_terms": [
      {
        "term_hi": "वज्र-गुणन (Cross-Multiplication)",
        "term_en": "Cross-Multiplication",
        "pronunciation_hi": "वज्र-गु-णन",
        "definition_hi": "गुणांकों के तिर्यक गुणनफल के अंतर द्वारा सीधे $x$ और $y$ ज्ञात करने की सूत्रबद्ध विधि।",
        "definition_en": "Formula-based algebraic method computing $x$ and $y$ directly via determinant cross-products."
      },
      {
        "term_hi": "समानीत समीकरण (Reducible Equations)",
        "term_en": "Reducible Equations",
        "pronunciation_hi": "स-मा-नीत स-मी-क-रण",
        "definition_hi": "ऐसे अरैखिक समीकरण (जैसे $\\frac{1}{x}, \\frac{1}{y}$ वाले) जिन्हें उपयुक्त प्रतिस्थापन द्वारा रैखिक रूप में बदला जा सके।",
        "definition_en": "Non-linear equations (involving $1/x, 1/y$) transformable into linear pairs via substitution."
      }
    ],
    "quick_check": {
      "q_hi": "यदि $u + v = 10$ और $u - v = 2$ हो, तो $u$ और $v$ के मान क्या होंगे?",
      "q_en": "If $u + v = 10$ and $u - v = 2$, what are $u$ and $v$?",
      "answer_hi": "$u = 6$ और $v = 4$।",
      "answer_en": "$u = 6$ and $v = 4$."
    }
  },
  {
    "id": "math3-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड विगत वर्षों के प्रश्न (BSEB PYQ 2018–2025 मास्टर बैंक)",
    "heading_en": "6. Bihar Board Previous Years Questions (BSEB PYQ 2018–2025 Master Bank)",
    "analogy_hi": "बिहार बोर्ड मैट्रिक गणित में **एक 5-अंक का ग्राफीय हल प्रश्न** लगभग हर साल पेपर के खंड-B में फिक्स रहता है, और खंड-A में $k$ का मान तथा संगत/असंगत से 4–5 OMR प्रश्न आते हैं!",
    "analogy_en": "In BSEB Matric Math, a **5-mark Graphical Solution** appears almost every year in Section B, paired with 4–5 OMR MCQs on $k$-values and consistency in Section A!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB मैट्रिक PYQ (2018–2025) — रैखिक समीकरण युग्म मास्टर बैंक",
      "title_en": "BSEB Matric PYQ (2018–2025) — Linear Equations Master Bank",
      "headers_hi": [
        "BSEB वर्ष",
        "पूछा गया प्रश्न",
        "प्रकार / अंक",
        "सटीक उत्तर व कुंजी"
      ],
      "headers_en": [
        "BSEB Year",
        "Question Asked",
        "Type / Marks",
        "Exact Answer & Key"
      ],
      "rows": [
        {
          "cells_hi": [
            "2019, 2022, 2024",
            "युग्म x + 2y = 5 तथा 3x + ky = 15 के अनंत हल हों तो k = ?",
            "OMR (1M)",
            "k = 6 (1/3 = 2/k = 5/15)"
          ],
          "cells_en": [
            "2019, 2022, 2024",
            "Infinite solutions for x+2y=5 & 3x+ky=15: k = ?",
            "OMR (1M)",
            "k = 6 (1/3 = 2/k = 5/15)"
          ]
        },
        {
          "cells_hi": [
            "2020, 2023, 2025",
            "यदि युग्म असंगत हो तो रेखाएँ कैसी होंगी?",
            "OMR (1M)",
            "समानांतर रेखाएँ (Parallel)"
          ],
          "cells_en": [
            "2020, 2023, 2025",
            "If system is inconsistent, lines are?",
            "OMR (1M)",
            "Parallel lines"
          ]
        },
        {
          "cells_hi": [
            "2021, 2024",
            "यदि 2x + 3y = 11 और 2x - 4y = -24 तो x, y = ?",
            "OMR / 2M",
            "x = -2, y = 5"
          ],
          "cells_en": [
            "2021, 2024",
            "Solve 2x + 3y = 11 and 2x - 4y = -24",
            "OMR / 2M",
            "x = -2, y = 5"
          ]
        },
        {
          "cells_hi": [
            "2022, 2025",
            "kx - 5y = 2 तथा 6x + 2y = 7 का कोई हल न हो तो k = ?",
            "OMR (1M)",
            "k = -15 (k/6 = -5/2)"
          ],
          "cells_en": [
            "2022, 2025",
            "No solution for kx-5y=2 & 6x+2y=7: k = ?",
            "OMR (1M)",
            "k = -15 (k/6 = -5/2)"
          ]
        },
        {
          "cells_hi": [
            "2018–2025 (हर वर्ष)",
            "ग्राफीय विधि से हल करें: x + 3y = 6 तथा 2x - 3y = 12",
            "दीर्घ (5M)",
            "प्रतिच्छेद बिंदु (6, 0) ⇒ x = 6, y = 0"
          ],
          "cells_en": [
            "2018–2025 (Yearly)",
            "Solve graphically: x + 3y = 6 & 2x - 3y = 12",
            "Long (5M)",
            "Intersection (6, 0) => x = 6, y = 0"
          ]
        }
      ]
    },
    "concept_md_hi": "### BSEB 5-अंक ग्राफीय प्रश्न का परीक्षक रूब्रिक\n- **1.5 अंक:** दोनों समीकरणों की शुद्ध मान-सारणी (प्रति समीकरण न्यूनतम 2 पूर्णांक बिंदु)।\n- **2.0 अंक:** सही पैमाने सहित दोनों सरल रेखाओं का ग्राफ़ पेपर पर सटीक आलेखन व नामांकन।\n- **1.5 अंक:** प्रतिच्छेद बिंदु के निर्देशांक $(x, y)$ को स्पष्ट दर्शाकर अंतिम हल लिखना।\n\n### विशेष OMR जाल: दो चरों वाले एक अकेले रैखिक समीकरण के कितने हल होते हैं?\n- **उत्तर:** **अनंत (Infinitely many)**! जैसे $x + y = 5$ के अनंत जोड़े $(0,5), (1,4), (2,3), \\dots$ संभव हैं — **BSEB 2021, 2023, 2025**!",
    "concept_md_en": "### BSEB 5-Mark Graph Question Examiner Rubric\n- **1.5 Marks:** Accurate value tables for both equations (at least 2 integer points each).\n- **2.0 Marks:** Clean labeled axes, scale, and accurate plotting of both straight lines.\n- **1.5 Marks:** Marking intersection point $(x, y)$ and writing the final solution.\n\n### Classic OMR Trap\nA SINGLE linear equation in two variables (like $x + y = 5$) has **infinitely many solutions** — tested in **BSEB 2021, 2023, 2025**!",
    "exam_tip_hi": "\"विरोधी\" का अर्थ **असंगत (कोई हल नहीं)**, \"अविरोधी\" का अर्थ **अद्वितीय हल**, और \"आश्रित\" का अर्थ **अनंत हल** — बिहार बोर्ड हिंदी माध्यम के इन तीनों शब्दों को पक्का याद रखें!",
    "exam_tip_en": "Know the exact Hindi BSEB terminology: विरोधी = Inconsistent (no solution), अविरोधी = Consistent unique, आश्रित = Dependent (infinite solutions)!",
    "glossary_terms": [
      {
        "term_hi": "आश्रित युग्म (Dependent Pair)",
        "term_en": "Dependent Pair",
        "pronunciation_hi": "आ-श्रित युग्-म",
        "definition_hi": "संपाती रेखाओं वाला समीकरण युग्म जिसमें एक समीकरण दूसरे का अचर गुणज होता है (अनंत हल)।",
        "definition_en": "A coincident pair where one equation is a constant multiple of the other (infinite solutions)."
      },
      {
        "term_hi": "विरोधी युग्म (Inconsistent)",
        "term_en": "Inconsistent System",
        "pronunciation_hi": "वि-रो-धी युग्-म",
        "definition_hi": "दो असंगत समीकरण जो एक साथ कभी संतुष्ट नहीं हो सकते (समानांतर रेखाएँ)।",
        "definition_en": "Two contradictory equations that cannot be satisfied simultaneously (parallel lines)."
      }
    ],
    "quick_check": {
      "q_hi": "एक अकेले दो चर वाले रैखिक समीकरण $2x + 3y = 12$ के कुल कितने हल हो सकते हैं?",
      "q_en": "How many solutions can a single linear equation $2x + 3y = 12$ have?",
      "answer_hi": "**अनंत (अपरिमित रूप से अनेक) हल**।",
      "answer_en": "**Infinitely many solutions**."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [
    {
      "latex": "\\frac{a_1}{a_2} \\neq \\frac{b_1}{b_2}",
      "label_hi": "अद्वितीय हल / प्रतिच्छेदी रेखाएँ",
      "label_en": "Unique Solution / Intersecting Lines",
      "when_to_use_hi": "संगत अविरोधी युग्म की शर्त या k निकालने में",
      "when_to_use_en": "Checking consistency with unique solution or finding k"
    },
    {
      "latex": "\\frac{a_1}{a_2} = \\frac{b_1}{b_2} = \\frac{c_1}{c_2}",
      "label_hi": "अनंत हल / संपाती रेखाएँ",
      "label_en": "Infinite Solutions / Coincident Lines",
      "when_to_use_hi": "आश्रित संगत युग्म की जाँच में",
      "when_to_use_en": "Checking dependent consistent systems"
    },
    {
      "latex": "\\frac{a_1}{a_2} = \\frac{b_1}{b_2} \\neq \\frac{c_1}{c_2}",
      "label_hi": "कोई हल नहीं / समानांतर रेखाएँ",
      "label_en": "No Solution / Parallel Lines",
      "when_to_use_hi": "असंगत / विरोधी युग्म में k का मान निकालने हेतु",
      "when_to_use_en": "Finding k for inconsistent / parallel line pairs"
    },
    {
      "latex": "\\frac{x}{b_1c_2 - b_2c_1} = \\frac{y}{c_1a_2 - c_2a_1} = \\frac{1}{a_1b_2 - a_2b_1}",
      "label_hi": "वज्र-गुणन सूत्र (Cross-Multiplication)",
      "label_en": "Cross-Multiplication Formula",
      "when_to_use_hi": "अद्वितीय हल होने पर सीधे x व y निकालने में",
      "when_to_use_en": "Directly solving linear pairs with unique solution"
    }
  ],
  "key_dates_or_facts": [
    {
      "tag": "1 Equation",
      "fact_hi": "दो चरों वाले एक अकेले रैखिक समीकरण के अनंत हल होते हैं।",
      "fact_en": "A single linear equation in two variables has infinitely many solutions."
    },
    {
      "tag": "2-Digit",
      "fact_hi": "दहाई x और इकाई y वाली संख्या = 10x + y; अंक पलटने पर = 10y + x।",
      "fact_en": "Two-digit number = 10x + y; reversed digits = 10y + x."
    },
    {
      "tag": "Boat",
      "fact_hi": "अनुकूल चाल = u + v और प्रतिकूल चाल = u - v (जहाँ u = नाव, v = धारा)।",
      "fact_en": "Downstream speed = u + v; upstream speed = u - v."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "अचर पदों c1, c2 को विपरीत पक्षों में छोड़कर अनुपात c1/c2 निकाल लेना।",
      "mistake_en": "Comparing c1/c2 while one constant is on LHS and the other on RHS.",
      "fix_hi": "दोनों समीकरणों को a1x + b1y + c1 = 0 के एकसमान रूप में लाकर ही अनुपात लें।",
      "fix_en": "Rewrite both equations in identical standard form before taking ratios."
    },
    {
      "mistake_hi": "विलोपन में समीकरण घटाते समय दूसरे समीकरण के केवल पहले पद का चिह्न बदलना।",
      "mistake_en": "Changing the sign of only the first term when subtracting two equations.",
      "fix_hi": "घटाते समय नीचे वाले पूरे समीकरण के तीनों पदों के चिह्न बदलें।",
      "fix_en": "Flip the signs of ALL three terms in the subtracted equation."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "ग्राफीय विधि से समीकरण युग्म का हल",
      "topic_en": "Graphical Method Solution (5M)",
      "years": [
        "2018",
        "2020",
        "2022",
        "2024",
        "2025"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "a1/a2, b1/b2, c1/c2 से k का मान व संगतता",
      "topic_en": "Consistency Ratios & Finding k",
      "years": [
        "2019",
        "2021",
        "2023",
        "2024",
        "2025"
      ],
      "expected_marks": 4
    },
    {
      "topic_hi": "विलोपन / प्रतिस्थापन / वज्र-गुणन विधि",
      "topic_en": "Algebraic Solving Methods",
      "years": [
        "2020",
        "2022",
        "2023",
        "2024"
      ],
      "expected_marks": 2
    }
  ]
}$json$::jsonb,
  $json${"hindi_reviewed":true,"english_reviewed":true,"visuals_count":6,"analogy_count":6,"bseb_pyq_mapped":true,"syllabus_year":"2026-27"}$json$::jsonb,
  'PUBLISHED',
  1
) ON CONFLICT (chapter_id) DO UPDATE SET
  mindmap_json        = EXCLUDED.mindmap_json,
  sections_json       = EXCLUDED.sections_json,
  board_capsule_json  = EXCLUDED.board_capsule_json,
  quality_checks_json = EXCLUDED.quality_checks_json,
  status              = EXCLUDED.status,
  version             = EXCLUDED.version;

INSERT INTO public.lesson_plans (
  chapter_id, duration_periods, objectives_hi, objectives_en,
  teaching_steps_json, blackboard_points_json, classroom_activities_json, homework_json, common_student_misconceptions_json
) VALUES (
  'bseb-10-math-ch3',
  3,
  'छात्र अनुपात शर्तों से रेखाओं की प्रकृति व हलों की संख्या बता सकेंगे, ग्राफ़ पेपर पर सटीक 5-अंक हल खींच सकेंगे तथा विलोपन, प्रतिस्थापन व वज्र-गुणन से इबारती प्रश्न हल कर सकेंगे।',
  'Students will classify linear pairs using coefficient ratios, plot accurate 5-mark graphical solutions, and solve algebraic and word problems via elimination, substitution, and cross-multiplication.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "अनुपात शर्तें और ग्राफीय विधि का लाइव प्रदर्शन",
    "phase_en": "Ratio Conditions & Live Graphical Demonstration",
    "teacher_action_hi": "बोर्ड पर ग्रिड खींचकर x + y = 5 और x - y = 1 की मान-सारणी बनाएँ और प्रतिच्छेद बिंदु (3, 2) दिखाकर तीनों अनुपात स्थितियों की सारणी बनवाएँ।",
    "teacher_action_en": "Draw a blackboard grid, plot x + y = 5 and x - y = 1 to reveal (3, 2), and tabulate all three ratio conditions.",
    "student_check_hi": "छात्रों से 2x + 3y = 8 और 4x + 6y = 7 के लिए रेखाओं की स्थिति पूछें।",
    "student_check_en": "Cold-call students to classify 2x + 3y = 8 and 4x + 6y = 7."
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "प्रतिस्थापन, विलोपन और वज्र-गुणन (2312 चक्र)",
    "phase_en": "Substitution, Elimination & Cross-Multiplication (2312 Cycle)",
    "teacher_action_hi": "एक ही समीकरण युग्म (3x + 4y = 10, 2x - 2y = 2) को तीनों बीजगणितीय विधियों से हल कर तुलना कराएँ कि विलोपन कितना तेज़ है।",
    "teacher_action_en": "Solve the same system by all three algebraic methods side-by-side to build fluency and method selection.",
    "student_check_hi": "सभी छात्रों से 2312 क्रम लिखकर x के नीचे आने वाला हर लिखवाएँ।",
    "student_check_en": "Check students on writing the 2312 cycle for cross-multiplication."
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "इबारती प्रश्न (नाव-धारा, दो-अंकीय संख्या, भिन्न) व बोर्ड अभ्यास",
    "phase_en": "Word Problems (Boat-Stream, 2-Digit, Fractions) & Board Drill",
    "teacher_action_hi": "गंगा में नाव चलने का चित्र बनाकर u + v और u - v समझाएँ तथा रितु वाला प्रश्न और दो-अंकीय संख्या प्रश्न हल कराएँ।",
    "teacher_action_en": "Sketch a boat on a river to motivate u + v and u - v, then walk through the Ritu and 2-digit problems.",
    "student_check_hi": "पूछें: यदि दो अंकों की संख्या का दहाई अंक x और इकाई y है तो पलटने पर संख्या क्या बनेगी?",
    "student_check_en": "Ask: If tens digit is x and units is y, what is the reversed number?"
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड कुंजी (रैखिक समीकरण युग्म)",
    "heading_en": "Blackboard Key (Linear Equation Pairs)",
    "points_hi": [
      "a1/a2 ≠ b1/b2 ⇒ प्रतिच्छेदी, 1 हल (संगत)",
      "a1/a2 = b1/b2 = c1/c2 ⇒ संपाती, अनंत हल (संगत आश्रित)",
      "a1/a2 = b1/b2 ≠ c1/c2 ⇒ समानांतर, कोई हल नहीं (असंगत)",
      "वज्र-गुणन क्रम 2312: x/(b1c2-b2c1) = y/(c1a2-c2a1) = 1/(a1b2-a2b1)"
    ],
    "points_en": [
      "a1/a2 != b1/b2 => Intersecting, 1 solution (Consistent)",
      "a1/a2 = b1/b2 = c1/c2 => Coincident, Infinite solutions",
      "a1/a2 = b1/b2 != c1/c2 => Parallel, No solution (Inconsistent)",
      "Cross-multiplication 2312: x/(b1c2-b2c1) = y/(c1a2-c2a1) = 1/(a1b2-a2b1)"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "हाथों से रेखा बनाओ (Arm-Lines Consistency Drill)",
    "title_en": "Arm-Lines Ratio Drill",
    "materials_hi": "केवल ब्लैकबोर्ड व चाक (शून्य खर्च)",
    "materials_en": "Blackboard and chalk only (zero cost)",
    "steps_hi": "शिक्षक बोर्ड पर समीकरण युग्म लिखेंगे। छात्र अपने दोनों हाथों से क्रॉस (प्रतिच्छेदी), समानांतर या एक-दूसरे पर सटे (संपाती) आकार बनाकर 5 सेकंड में उत्तर देंगे।",
    "steps_en": "Teacher writes a pair on the board; students hold arms crossed (intersecting), parallel, or stacked (coincident) within 5 seconds."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "विलोपन विधि से हल करें: x + y = 5 और 2x - 3y = 4।",
    "task_en": "Solve by elimination: x + y = 5 and 2x - 3y = 4."
  },
  {
    "level": "BOARD",
    "task_hi": "ग्राफीय विधि से हल करें: x + 3y = 6 और 2x - 3y = 12।",
    "task_en": "Solve graphically: x + 3y = 6 and 2x - 3y = 12."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "रितु धारा के अनुकूल 2 घंटे में 20 km और प्रतिकूल 2 घंटे में 4 km तैर सकती है; उसकी स्थिर जल में चाल व धारा की चाल निकालें।",
    "task_en": "Ritu rows 20 km downstream in 2 h and 4 km upstream in 2 h; find her still-water speed and current speed."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र केवल प्रतिच्छेदी रेखाओं को ही \"संगत\" मानते हैं और संपाती रेखाओं को असंगत कह देते हैं।",
    "misconception_en": "Students think only intersecting lines are consistent and label coincident lines inconsistent.",
    "correction_hi": "स्पष्ट करें: संगत = \"कम से कम एक हल\"; इसलिए अद्वितीय हल और अनंत हल दोनों संगत हैं।",
    "correction_en": "Clarify consistent means \"at least one solution\", covering both unique and infinite solutions."
  },
  {
    "misconception_hi": "अनुकूल/प्रतिकूल चाल में v - u लिख देना।",
    "misconception_en": "Writing upstream speed as v - u instead of u - v.",
    "correction_hi": "नाव आगे तभी बढ़ पाएगी जब नाव की चाल u धारा की चाल v से बड़ी हो, अतः प्रतिकूल चाल सदैव u - v है।",
    "correction_en": "The boat moves upstream only if boat speed u > current speed v, so upstream speed is always u - v."
  }
]$json$::jsonb
) ON CONFLICT (chapter_id) DO UPDATE SET
  duration_periods                   = EXCLUDED.duration_periods,
  objectives_hi                      = EXCLUDED.objectives_hi,
  objectives_en                      = EXCLUDED.objectives_en,
  teaching_steps_json                = EXCLUDED.teaching_steps_json,
  blackboard_points_json             = EXCLUDED.blackboard_points_json,
  classroom_activities_json          = EXCLUDED.classroom_activities_json,
  homework_json                      = EXCLUDED.homework_json,
  common_student_misconceptions_json = EXCLUDED.common_student_misconceptions_json;

INSERT INTO public.questions (
  id, subject_id, chapter_id, topic_tag, bank_pool, question_type, difficulty_tier, exam_year_tag,
  q_hi, q_en, options_json, correct_option, clue_hi, clue_en, explanation_hi, explanation_en,
  model_answer_hi, model_answer_en, memory_cues_json, marking_scheme_json, visual_asset_json, is_published
) VALUES
  (
    '10000020-0003-4000-8000-000000000001', 'bseb-10-math', 'bseb-10-math-ch3', 'Consistency Conditions', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2024',
    'रैखिक समीकरण युग्म के अद्वितीय, अनंत और कोई हल न होने की तीनों अनुपात शर्तें क्या हैं?',
    'State all three ratio conditions for unique, infinite, and no solutions of a linear pair.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "a₁x + b₁y + c₁ = 0 और a₂x + b₂y + c₂ = 0 के लिए प्रतिच्छेदी, संपाती और समानांतर रेखाओं की शर्तें बताइए।",
  "front_en": "Give the ratio conditions for intersecting, coincident, and parallel lines.",
  "back_hi": "प्रतिच्छेदी (1 हल): a₁/a₂ ≠ b₁/b₂ | संपाती (अनंत हल): a₁/a₂ = b₁/b₂ = c₁/c₂ | समानांतर (0 हल): a₁/a₂ = b₁/b₂ ≠ c₁/c₂।",
  "back_en": "Intersecting: a1/a2 != b1/b2 | Coincident: a1/a2 = b1/b2 = c1/c2 | Parallel: a1/a2 = b1/b2 != c1/c2.",
  "mnemonic_hi": "पहला असमान = 1 हल; तीनों समान = अनंत; आखिरी असमान = 0 हल!",
  "mnemonic_en": "First unequal = 1 sol; all equal = infinite; last unequal = 0 sol!",
  "formula_latex": "\\frac{a_1}{a_2} = \\frac{b_1}{b_2} \\neq \\frac{c_1}{c_2}"
}$json$::jsonb,
    true
  ),
  (
    '10000020-0003-4000-8000-000000000002', 'bseb-10-math', 'bseb-10-math-ch3', 'Cross-Multiplication Formula', 'PRACTICE', 'FLASHCARD', 'BOARD', 'BSEB 2023',
    'वज्र-गुणन विधि (Cross-Multiplication) का सूत्र क्या है?',
    'State the Cross-Multiplication formula for solving a pair of linear equations.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "a₁x + b₁y + c₁ = 0 और a₂x + b₂y + c₂ = 0 के लिए वज्र-गुणन सूत्र लिखें।",
  "front_en": "Write the cross-multiplication formula for a1x + b1y + c1 = 0 and a2x + b2y + c2 = 0.",
  "back_hi": "x/(b₁c₂ − b₂c₁) = y/(c₁a₂ − c₂a₁) = 1/(a₁b₂ − a₂b₁), जहाँ a₁b₂ − a₂b₁ ≠ 0। याद करने का क्रम: 2312 (b, c, a, b)।",
  "back_en": "x/(b1c2 - b2c1) = y/(c1a2 - c2a1) = 1/(a1b2 - a2b1) with a1b2 != a2b1. Memory cycle: 2312 (b, c, a, b).",
  "mnemonic_hi": "2312 चक्र (b → c → a → b) और RHS = 0 पहले बनाना न भूलें!",
  "mnemonic_en": "Use 2312 cycle (b -> c -> a -> b) and make RHS = 0 first!",
  "formula_latex": "\\frac{x}{b_1c_2 - b_2c_1} = \\frac{y}{c_1a_2 - c_2a_1} = \\frac{1}{a_1b_2 - a_2b_1}"
}$json$::jsonb,
    true
  ),
  (
    '10000020-0003-4000-8000-000000000003', 'bseb-10-math', 'bseb-10-math-ch3', 'Line Pair Classification', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2024',
    'प्रत्येक अनुपात शर्त या शब्दावली को उसके सही अर्थ से मिलाएँ:',
    'Match each ratio condition or term to its exact meaning:',
    NULL, NULL,
    'संगत अविरोधी = 1 हल, आश्रित = अनंत हल, विरोधी = 0 हल।', 'Independent consistent = 1 sol, dependent = infinite, inconsistent = 0 sol.',
    'a1/a2 ≠ b1/b2 प्रतिच्छेदी (1 हल), तीनों बराबर संपाती (अनंत हल), a1/a2 = b1/b2 ≠ c1/c2 समानांतर (0 हल) तथा अनुकूल चाल u + v होती है।', 'a1/a2 != b1/b2 is intersecting, all equal is coincident, first two equal only is parallel, and downstream speed is u + v.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "बाएँ स्तंभ की शर्त को दाएँ स्तंभ के सही परिणाम से मिलाएँ",
  "instruction_en": "Match each condition on the left with its correct result on the right",
  "pairs": [
    {
      "id": "l1",
      "left_hi": "a₁/a₂ ≠ b₁/b₂",
      "left_en": "a1/a2 ≠ b1/b2",
      "right_hi": "प्रतिच्छेदी रेखाएँ (अद्वितीय हल)",
      "right_en": "Intersecting lines (Unique solution)"
    },
    {
      "id": "l2",
      "left_hi": "a₁/a₂ = b₁/b₂ = c₁/c₂",
      "left_en": "a1/a2 = b1/b2 = c1/c2",
      "right_hi": "संपाती रेखाएँ (अनंत हल)",
      "right_en": "Coincident lines (Infinite solutions)"
    },
    {
      "id": "l3",
      "left_hi": "a₁/a₂ = b₁/b₂ ≠ c₁/c₂",
      "left_en": "a1/a2 = b1/b2 ≠ c1/c2",
      "right_hi": "समानांतर रेखाएँ (कोई हल नहीं)",
      "right_en": "Parallel lines (No solution)"
    },
    {
      "id": "l4",
      "left_hi": "धारा के अनुकूल चाल",
      "left_en": "Downstream speed",
      "right_hi": "u + v (नाव + धारा)",
      "right_en": "u + v (boat + stream)"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000020-0003-4000-8000-000000000004', 'bseb-10-math', 'bseb-10-math-ch3', 'Graphical Intersection', 'PRACTICE', 'DIAGRAM_LABEL', 'BOARD', 'BSEB 2023',
    'समीकरण युग्म $x + y = 5$ और $x - y = 1$ के आलेख में चिह्नित बिंदु (1), (2) और (3) को पहचानें:',
    'Identify labeled points (1), (2), and (3) on the graph of $x + y = 5$ and $x - y = 1$:',
    NULL, NULL,
    '$x + y = 5$ अक्षों को $(0, 5)$ व $(5, 0)$ पर काटती है, तथा दोनों रेखाएँ $(3, 2)$ पर मिलती हैं।', '$x + y = 5$ meets axes at $(0, 5)$ and $(5, 0)$, and both lines intersect at $(3, 2)$.',
    'दोनों समीकरणों को जोड़ने पर $2x = 6 \implies x = 3, y = 2$ (प्रतिच्छेद बिंदु), और $x + y = 5$ के अक्ष कटान $(0, 5)$ व $(5, 0)$ हैं।', 'Adding gives $2x = 6 \implies (3, 2)$ is the intersection, while $(0, 5)$ and $(5, 0)$ are intercepts of $x + y = 5$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "DIAGRAM_LABEL",
  "instruction_hi": "आलेख के बिंदु (1), (2) और (3) के सही निर्देशांक चुनें",
  "instruction_en": "Select the exact coordinates for points (1), (2), and (3) on the graph",
  "diagram": {
    "type": "SVG_DIAGRAM",
    "title_hi": "आलेख: x + y = 5 तथा x − y = 1 का प्रतिच्छेद बिंदु",
    "title_en": "Graph: Intersection of x + y = 5 and x - y = 1",
    "caption_hi": "दो सरल रेखाओं का प्रतिच्छेद बिंदु ही समीकरण युग्म का अद्वितीय हल है।",
    "caption_en": "The intersection of the two lines gives the unique solution.",
    "viewBox": "0 0 560 260",
    "elements": [
      {
        "kind": "arrow",
        "x1": 60,
        "y1": 210,
        "x2": 500,
        "y2": 210,
        "stroke": "#334155",
        "strokeWidth": 2
      },
      {
        "kind": "arrow",
        "x1": 120,
        "y1": 245,
        "x2": 120,
        "y2": 20,
        "stroke": "#334155",
        "strokeWidth": 2
      },
      {
        "kind": "line",
        "x1": 120,
        "y1": 50,
        "x2": 370,
        "y2": 210,
        "stroke": "#1E3A8A",
        "strokeWidth": 3
      },
      {
        "kind": "line",
        "x1": 140,
        "y1": 230,
        "x2": 420,
        "y2": 51,
        "stroke": "#D97706",
        "strokeWidth": 3
      },
      {
        "kind": "circle",
        "cx": 120,
        "cy": 50,
        "r": 7,
        "fill": "#1E3A8A"
      },
      {
        "kind": "circle",
        "cx": 270,
        "cy": 146,
        "r": 7.5,
        "fill": "#059669"
      },
      {
        "kind": "circle",
        "cx": 370,
        "cy": 210,
        "r": 7,
        "fill": "#B45309"
      },
      {
        "kind": "label",
        "x": 144,
        "y": 54,
        "text_hi": "(1)",
        "text_en": "(1)",
        "fill": "#1E3A8A",
        "fontSize": 15,
        "anchor": "start",
        "bold": true
      },
      {
        "kind": "label",
        "x": 270,
        "y": 128,
        "text_hi": "(2)",
        "text_en": "(2)",
        "fill": "#047857",
        "fontSize": 15,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "label",
        "x": 370,
        "y": 235,
        "text_hi": "(3)",
        "text_en": "(3)",
        "fill": "#B45309",
        "fontSize": 15,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "label",
        "x": 495,
        "y": 202,
        "text_hi": "X-अक्ष",
        "text_en": "X-axis",
        "fill": "#334155",
        "fontSize": 12,
        "anchor": "end",
        "bold": true
      }
    ]
  },
  "hotspots": [
    {
      "id": "l-h1",
      "x": 120,
      "y": 50,
      "label_code": "1",
      "answer_hi": "Y-अंतःखंड (0, 5)",
      "answer_en": "Y-intercept (0, 5)",
      "options_hi": [
        "Y-अंतःखंड (0, 5)",
        "हल / प्रतिच्छेद बिंदु (3, 2)",
        "X-अंतःखंड (5, 0)"
      ],
      "options_en": [
        "Y-intercept (0, 5)",
        "Solution / Intersection (3, 2)",
        "X-intercept (5, 0)"
      ]
    },
    {
      "id": "l-h2",
      "x": 270,
      "y": 146,
      "label_code": "2",
      "answer_hi": "हल / प्रतिच्छेद बिंदु (3, 2)",
      "answer_en": "Solution / Intersection (3, 2)",
      "options_hi": [
        "Y-अंतःखंड (0, 5)",
        "हल / प्रतिच्छेद बिंदु (3, 2)",
        "X-अंतःखंड (5, 0)"
      ],
      "options_en": [
        "Y-intercept (0, 5)",
        "Solution / Intersection (3, 2)",
        "X-intercept (5, 0)"
      ]
    },
    {
      "id": "l-h3",
      "x": 370,
      "y": 210,
      "label_code": "3",
      "answer_hi": "X-अंतःखंड (5, 0)",
      "answer_en": "X-intercept (5, 0)",
      "options_hi": [
        "Y-अंतःखंड (0, 5)",
        "हल / प्रतिच्छेद बिंदु (3, 2)",
        "X-अंतःखंड (5, 0)"
      ],
      "options_en": [
        "Y-intercept (0, 5)",
        "Solution / Intersection (3, 2)",
        "X-intercept (5, 0)"
      ]
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000020-0003-4000-8000-000000000005', 'bseb-10-math', 'bseb-10-math-ch3', 'Parallel Lines Condition', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB 2022',
    'समानांतर रेखाओं (कोई हल नहीं) की अनुपात शर्त को सही क्रम में सजाएँ:',
    'Arrange the tokens to form the ratio condition for parallel lines (no solution):',
    NULL, NULL,
    'पहले दो अनुपात बराबर होते हैं और तीसरा असमान होता है।', 'The first two ratios are equal while the third is unequal.',
    'कोई हल न होने (समानांतर रेखाओं) की शर्त: a1/a2 = b1/b2 ≠ c1/c2।', 'Condition for no solution (parallel lines): a1/a2 = b1/b2 ≠ c1/c2.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "सही प्रतीकों को क्रमबद्ध कर समानांतर रेखाओं की शर्त बनाएँ",
  "prompt_en": "Assemble the symbols for the parallel lines (no solution) condition",
  "grammar_formula": "a1/a2 = b1/b2 ≠ c1/c2",
  "tokens": [
    "a1/a2",
    "=",
    "b1/b2",
    "≠",
    "c1/c2"
  ],
  "distractors": [
    ">",
    "0"
  ],
  "correct_sentence": "a1/a2 = b1/b2 ≠ c1/c2",
  "pronunciation_hi": "ए-वन ब-टा ए-टू ब-रा-बर बी-वन ब-टा बी-टू नॉट ई-क्वल सी-वन ब-टा सी-टू"
}$json$::jsonb,
    true
  ),
  (
    '10000020-0003-4000-8000-000000000006', 'bseb-10-math', 'bseb-10-math-ch3', 'Boat-Stream Modelling', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2024',
    'एक नाविक गंगा नदी में धारा के अनुकूल $2$ घंटे में $20\text{ km}$ और प्रतिकूल $2$ घंटे में $4\text{ km}$ नाव चलाता है। यदि स्थिर जल में चाल $u$ और धारा की चाल $v$ हो, तो सही समीकरण युग्म चुनें:',
    'A boatman rows $20\text{ km}$ downstream in $2\text{ h}$ and $4\text{ km}$ upstream in $2\text{ h}$. With still-water speed $u$ and stream speed $v$, choose the exact linear pair:',
    NULL, NULL,
    'चाल = दूरी / समय: अनुकूल चाल $= u + v = 20/2$, प्रतिकूल चाल $= u - v = 4/2$।', 'Speed = Distance / Time: downstream $u + v = 20/2$ and upstream $u - v = 4/2$.',
    'अनुकूल चाल $u + v = \frac{20}{2} = 10$ तथा प्रतिकूल चाल $u - v = \frac{4}{2} = 2$, जिन्हें हल करने पर $u = 6\text{ km/h}, v = 4\text{ km/h}$ मिलता है।', 'Downstream gives $u + v = 10$ and upstream gives $u - v = 2$, solving to $u = 6\text{ km/h}, v = 4\text{ km/h}$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "PICTURE_GRAMMAR",
  "scene_title_hi": "गंगा नदी नाव-धारा समीकरण मॉडलिंग",
  "scene_title_en": "Ganga River Boat-Stream Equation Modelling",
  "prompt_hi": "2 घंटे में 20 km अनुकूल और 2 घंटे में 4 km प्रतिकूल के लिए सही समीकरण युग्म चुनें:",
  "prompt_en": "Pick the correct pair of equations for 20 km downstream in 2 h and 4 km upstream in 2 h:",
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "u + v = 20 तथा u − v = 4",
      "label_en": "u + v = 20 and u - v = 4"
    },
    {
      "id": "c2",
      "icon": "PenTool",
      "label_hi": "u − v = 10 तथा u + v = 2",
      "label_en": "u - v = 10 and u + v = 2"
    },
    {
      "id": "c3",
      "icon": "Sigma",
      "label_hi": "u + v = 10 तथा u − v = 2 (हल: u = 6, v = 4)",
      "label_en": "u + v = 10 and u - v = 2 (u = 6, v = 4)"
    },
    {
      "id": "c4",
      "icon": "List",
      "label_hi": "2u + v = 20 तथा 2u − v = 4",
      "label_en": "2u + v = 20 and 2u - v = 4"
    }
  ],
  "correct_choice_id": "c3"
}$json$::jsonb,
    true
  ),
  (
    '10000020-0003-4000-8000-000000000007', 'bseb-10-math', 'bseb-10-math-ch3', 'Inconsistent Graph', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'यदि दो रैखिक समीकरणों का युग्म **असंगत (विरोधी)** हो, तो उनके आलेख की रेखाएँ कैसी होंगी?',
    'If a pair of linear equations is **inconsistent**, what will their graphical lines be?',
    $json$[{"key":"A","text_hi":"समानांतर रेखाएँ","text_en":"Parallel lines"},{"key":"B","text_hi":"सदैव प्रतिच्छेदी रेखाएँ","text_en":"Always intersecting lines"},{"key":"C","text_hi":"संपाती रेखाएँ","text_en":"Coincident lines"},{"key":"D","text_hi":"लंबवत रेखाएँ","text_en":"Perpendicular lines"}]$json$::jsonb, 'A',
    'असंगत युग्म का अर्थ है — कोई भी उभयनिष्ठ हल न होना।', 'Inconsistent means zero common points between the two lines.',
    'असंगत (विरोधी) समीकरण युग्म का कोई हल नहीं होता, अतः दोनों रेखाएँ समानांतर होती हैं।', 'An inconsistent system has no solution, so its two lines are parallel.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0003-4000-8000-000000000008', 'bseb-10-math', 'bseb-10-math-ch3', 'Single Linear Equation', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    'दो चरों वाले एक रैखिक समीकरण $x + 2y = 9$ के कुल कितने हल होंगे?',
    'How many solutions does a single linear equation $x + 2y = 9$ in two variables have?',
    $json$[{"key":"A","text_hi":"केवल एक हल","text_en":"Only one solution"},{"key":"B","text_hi":"अनंत (अनेक) हल","text_en":"Infinitely many solutions"},{"key":"C","text_hi":"दो हल","text_en":"Two solutions"},{"key":"D","text_hi":"कोई हल नहीं","text_en":"No solution"}]$json$::jsonb, 'B',
    '$y$ का कोई भी मान रखने पर $x = 9 - 2y$ का एक नया मान मिलता जाता है।', 'Every real choice of $y$ produces a valid $x = 9 - 2y$.',
    'दो चरों वाले एक अकेले रैखिक समीकरण का आलेख एक सरल रेखा है जिस पर अनंत बिंदु होते हैं, अतः इसके अनंत हल हैं।', 'A straight line contains infinitely many points, giving infinitely many solutions.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0003-4000-8000-000000000009', 'bseb-10-math', 'bseb-10-math-ch3', 'Simple Linear Solve', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2022',
    'समीकरण युग्म $x + y = 10$ और $x - y = 2$ का हल क्या होगा?',
    'What is the solution of the system $x + y = 10$ and $x - y = 2$?',
    $json$[{"key":"A","text_hi":"$x = 4, y = 6$","text_en":"$x = 4, y = 6$"},{"key":"B","text_hi":"$x = 5, y = 5$","text_en":"$x = 5, y = 5$"},{"key":"C","text_hi":"$x = 6, y = 4$","text_en":"$x = 6, y = 4$"},{"key":"D","text_hi":"$x = 8, y = 2$","text_en":"$x = 8, y = 2$"}]$json$::jsonb, 'C',
    'दोनों समीकरणों को सीधे जोड़ दें ताकि $y$ कट जाए।', 'Add both equations directly to eliminate $y$.',
    'जोड़ने पर $2x = 12 \implies x = 6$, और $6 + y = 10 \implies y = 4$।', 'Adding gives $2x = 12 \implies x = 6$, and $y = 10 - 6 = 4$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0003-4000-8000-000000000010', 'bseb-10-math', 'bseb-10-math-ch3', 'Infinite Solutions k', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    '$k$ के किस मान के लिए समीकरण युग्म $x + 2y = 5$ और $3x + ky = 15$ के अनंत हल होंगे?',
    'For what value of $k$ do $x + 2y = 5$ and $3x + ky = 15$ have infinitely many solutions?',
    $json$[{"key":"A","text_hi":"$2$","text_en":"$2$"},{"key":"B","text_hi":"$3$","text_en":"$3$"},{"key":"C","text_hi":"$5$","text_en":"$5$"},{"key":"D","text_hi":"$6$","text_en":"$6$"}]$json$::jsonb, 'D',
    'अनंत हल के लिए $\frac{a_1}{a_2} = \frac{b_1}{b_2} = \frac{c_1}{c_2}$ लगाएँ।', 'Apply $\frac{a_1}{a_2} = \frac{b_1}{b_2} = \frac{c_1}{c_2}$.',
    '$\frac{1}{3} = \frac{2}{k} = \frac{5}{15} \implies \frac{2}{k} = \frac{1}{3} \implies k = 6$।', '$\frac{1}{3} = \frac{2}{k} = \frac{5}{15} \implies k = 6$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0003-4000-8000-000000000011', 'bseb-10-math', 'bseb-10-math-ch3', 'No Solution k', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2025',
    '$k$ के किस मान के लिए $kx - 5y = 2$ और $6x + 2y = 7$ का कोई हल नहीं होगा?',
    'For what value of $k$ will $kx - 5y = 2$ and $6x + 2y = 7$ have no solution?',
    $json$[{"key":"A","text_hi":"$-15$","text_en":"$-15$"},{"key":"B","text_hi":"$15$","text_en":"$15$"},{"key":"C","text_hi":"$-6$","text_en":"$-6$"},{"key":"D","text_hi":"$-10$","text_en":"$-10$"}]$json$::jsonb, 'A',
    'कोई हल नहीं $\implies \frac{a_1}{a_2} = \frac{b_1}{b_2} \neq \frac{c_1}{c_2}$।', 'Use $\frac{k}{6} = \frac{-5}{2} \neq \frac{2}{7}$.',
    '$\frac{k}{6} = \frac{-5}{2} \implies 2k = -30 \implies k = -15$ (और $-5/2 \neq 2/7$ भी सत्य है)।', '$\frac{k}{6} = \frac{-5}{2} \implies k = -15$, and $-5/2 \neq 2/7$ holds.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0003-4000-8000-000000000012', 'bseb-10-math', 'bseb-10-math-ch3', 'Unique Solution k', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2023',
    'समीकरण युग्म $kx + 2y = 5$ और $3x + y = 1$ का अद्वितीय हल होने के लिए शर्त क्या होगी?',
    'What is the condition on $k$ for $kx + 2y = 5$ and $3x + y = 1$ to have a unique solution?',
    $json$[{"key":"A","text_hi":"$k = 6$","text_en":"$k = 6$"},{"key":"B","text_hi":"$k \\neq 6$","text_en":"$k \\neq 6$"},{"key":"C","text_hi":"$k = 3$","text_en":"$k = 3$"},{"key":"D","text_hi":"$k \\neq 3$","text_en":"$k \\neq 3$"}]$json$::jsonb, 'B',
    'अद्वितीय हल के लिए $\frac{a_1}{a_2} \neq \frac{b_1}{b_2}$ होता है।', 'Unique solution requires $\frac{a_1}{a_2} \neq \frac{b_1}{b_2}$.',
    '$\frac{k}{3} \neq \frac{2}{1} \implies k \neq 6$।', '$\frac{k}{3} \neq \frac{2}{1} \implies k \neq 6$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0003-4000-8000-000000000013', 'bseb-10-math', 'bseb-10-math-ch3', 'System Classification', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2021',
    'समीकरण युग्म $2x - 3y = 8$ और $4x - 6y = 9$ कैसा युग्म है?',
    'How is the pair $2x - 3y = 8$ and $4x - 6y = 9$ classified?',
    $json$[{"key":"A","text_hi":"संगत (अद्वितीय हल)","text_en":"Consistent (unique solution)"},{"key":"B","text_hi":"आश्रित (अनंत हल)","text_en":"Dependent (infinite solutions)"},{"key":"C","text_hi":"असंगत / विरोधी (कोई हल नहीं)","text_en":"Inconsistent (no solution)"},{"key":"D","text_hi":"लंबवत रेखाएँ","text_en":"Perpendicular lines"}]$json$::jsonb, 'C',
    'तीनों अनुपात $\frac{2}{4}, \frac{-3}{-6}, \frac{8}{9}$ की तुलना करें।', 'Compare $\frac{2}{4}, \frac{-3}{-6},$ and $\frac{8}{9}$.',
    '$\frac{2}{4} = \frac{1}{2}, \frac{-3}{-6} = \frac{1}{2}$, लेकिन $\frac{8}{9} \neq \frac{1}{2}$। अतः यह असंगत (समानांतर) युग्म है।', '$\frac{2}{4} = \frac{-3}{-6} = \frac{1}{2} \neq \frac{8}{9}$, so the system is inconsistent (no solution).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0003-4000-8000-000000000014', 'bseb-10-math', 'bseb-10-math-ch3', 'Linear Algebraic Trick', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2024',
    'यदि $2x + 3y = 11$ और $2x - 4y = -24$ हो, तो $y$ और $x$ के मान क्रमशः क्या होंगे?',
    'If $2x + 3y = 11$ and $2x - 4y = -24$, what are $y$ and $x$ respectively?',
    $json$[{"key":"A","text_hi":"$y = 2, x = -5$","text_en":"$y = 2, x = -5$"},{"key":"B","text_hi":"$y = -5, x = 2$","text_en":"$y = -5, x = 2$"},{"key":"C","text_hi":"$y = 4, x = -1$","text_en":"$y = 4, x = -1$"},{"key":"D","text_hi":"$y = 5, x = -2$","text_en":"$y = 5, x = -2$"}]$json$::jsonb, 'D',
    'पहले समीकरण में से दूसरे को घटाएँ: $3y - (-4y) = 11 - (-24)$।', 'Subtract equation 2 from equation 1: $7y = 35$.',
    'घटाने पर $7y = 35 \implies y = 5$। पहले समीकरण में रखने पर $2x + 15 = 11 \implies 2x = -4 \implies x = -2$।', 'Subtracting gives $7y = 35 \implies y = 5$, then $2x + 15 = 11 \implies x = -2$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0003-4000-8000-000000000015', 'bseb-10-math', 'bseb-10-math-ch3', 'Lines Parallel to Axes', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2024',
    'समीकरण $x = 3$ और $y = -4$ द्वारा निरूपित सरल रेखाओं का प्रतिच्छेद बिंदु क्या होगा?',
    'What is the point of intersection of the lines $x = 3$ and $y = -4$?',
    $json$[{"key":"A","text_hi":"$(3, -4)$","text_en":"$(3, -4)$"},{"key":"B","text_hi":"$(-4, 3)$","text_en":"$(-4, 3)$"},{"key":"C","text_hi":"$(3, 4)$","text_en":"$(3, 4)$"},{"key":"D","text_hi":"$(0, -4)$","text_en":"$(0, -4)$"}]$json$::jsonb, 'A',
    'प्रतिच्छेद बिंदु के निर्देशांक $(x, y)$ क्रम में लिखे जाते हैं।', 'Write the common coordinates in $(x, y)$ order.',
    '$x = 3$ (Y-अक्ष के समानांतर) और $y = -4$ (X-अक्ष के समानांतर) बिंदु $(3, -4)$ पर लंबवत काटती हैं।', 'The vertical line $x = 3$ and horizontal line $y = -4$ intersect perpendicularly at $(3, -4)$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0003-4000-8000-000000000016', 'bseb-10-math', 'bseb-10-math-ch3', 'Coincident Condition', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2023',
    'यदि रैखिक समीकरण युग्म के आलेख **संपाती रेखाएँ** हों, तो समीकरण युग्म के कितने हल होंगे?',
    'If the graphs of a pair of linear equations are **coincident lines**, how many solutions exist?',
    $json$[{"key":"A","text_hi":"केवल एक हल","text_en":"Exactly one solution"},{"key":"B","text_hi":"अनंत (अपरिमित रूप से अनेक) हल","text_en":"Infinitely many solutions"},{"key":"C","text_hi":"कोई हल नहीं","text_en":"No solution"},{"key":"D","text_hi":"दो हल","text_en":"Two solutions"}]$json$::jsonb, 'B',
    'संपाती रेखाएँ एक के ऊपर एक पूरी तरह ढकी रहती हैं।', 'Coincident lines overlap at every single point.',
    'संपाती रेखाओं के प्रत्येक बिंदु दोनों समीकरणों को संतुष्ट करते हैं, अतः अनंत हल होते हैं।', 'Every point on the overlapping line satisfies both equations, giving infinitely many solutions.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0003-4000-8000-000000000017', 'bseb-10-math', 'bseb-10-math-ch3', 'Symmetric System Shortcut', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2025',
    'यदि $23x + 29y = 98$ और $29x + 23y = 110$ हो, तो $x + y$ का मान क्या होगा?',
    'If $23x + 29y = 98$ and $29x + 23y = 110$, what is the value of $x + y$?',
    $json$[{"key":"A","text_hi":"$2$","text_en":"$2$"},{"key":"B","text_hi":"$3$","text_en":"$3$"},{"key":"C","text_hi":"$4$","text_en":"$4$"},{"key":"D","text_hi":"$6$","text_en":"$6$"}]$json$::jsonb, 'C',
    'जब $x$ और $y$ के गुणांक अदला-बदली हों, तो दोनों समीकरणों को सीधे जोड़ दें!', 'When coefficients are swapped, simply add the two equations!',
    'जोड़ने पर $52x + 52y = 208 \implies 52(x + y) = 208 \implies x + y = \frac{208}{52} = 4$।', 'Adding gives $52(x + y) = 208 \implies x + y = 4$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0003-4000-8000-000000000018', 'bseb-10-math', 'bseb-10-math-ch3', 'Linear Relation Substitution', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2022',
    'यदि $x = 2, y = 1$ समीकरण $2x + ky = 7$ का एक हल है, तो $k$ का मान क्या होगा?',
    'If $x = 2, y = 1$ is a solution of $2x + ky = 7$, what is the value of $k$?',
    $json$[{"key":"A","text_hi":"$1$","text_en":"$1$"},{"key":"B","text_hi":"$2$","text_en":"$2$"},{"key":"C","text_hi":"$5$","text_en":"$5$"},{"key":"D","text_hi":"$3$","text_en":"$3$"}]$json$::jsonb, 'D',
    'समीकरण में $x = 2$ और $y = 1$ प्रतिस्थापित करें।', 'Substitute $x = 2$ and $y = 1$ directly into $2x + ky = 7$.',
    '$2(2) + k(1) = 7 \implies 4 + k = 7 \implies k = 3$।', '$2(2) + k(1) = 7 \implies k = 3$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0003-4000-8000-000000000019', 'bseb-10-math', 'bseb-10-math-ch3', 'Elimination Method 2M', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2024',
    'विलोपन विधि से निम्नलिखित रैखिक समीकरण युग्म को हल करें: $3x + 4y = 10$ तथा $2x - 2y = 2$।',
    'Solve the following pair of linear equations by the elimination method: $3x + 4y = 10$ and $2x - 2y = 2$.',
    NULL, NULL,
    'दूसरे समीकरण को $2$ से गुणा कर पहले में जोड़ें ताकि $y$ विलुप्त हो जाए।', 'Multiply the second equation by $2$ and add to the first to eliminate $y$.',
    NULL, NULL,
    'दिए गए समीकरण हैं:
$3x + 4y = 10 \quad \dots(1)$
$2x - 2y = 2 \quad \dots(2)$

**चरण 1 — $y$ का विलोपन:**
समीकरण (2) के दोनों पक्षों में $2$ से गुणा करने पर:
$4x - 4y = 4 \quad \dots(3)$
समीकरण (1) और (3) को जोड़ने पर:
$$(3x + 4y) + (4x - 4y) = 10 + 4 \implies 7x = 14 \implies x = 2$$

**चरण 2 — $y$ का मान निकालना:**
$x = 2$ को समीकरण (2) में रखने पर:
$$2(2) - 2y = 2 \implies 4 - 2y = 2 \implies 2y = 2 \implies y = 1$$
**उत्तर:** $x = 2, \; y = 1$।', 'Given equations: $3x + 4y = 10$ ...(1) and $2x - 2y = 2$ ...(2).

**Step 1 — Eliminate $y$:**
Multiply (2) by $2$: $4x - 4y = 4$ ...(3).
Add (1) + (3): $7x = 14 \implies x = 2$.

**Step 2 — Find $y$:**
Substitute $x = 2$ into (2): $2(2) - 2y = 2 \implies 2y = 2 \implies y = 1$.
**Answer:** $x = 2, \; y = 1$.',
    $json$[{"cue_hi":"समी. (2) × 2 ⇒ 4x - 4y = 4","cue_en":"Eq (2) x 2 => 4x - 4y = 4"},{"cue_hi":"विपरीत चिह्न (+4y, -4y) होने पर जोड़ें","cue_en":"Add equations when signs are opposite (+4y, -4y)"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"गुणांक बराबर कर y का विलोपन तथा x = 2 निकालना","criterion_en":"Equalizes coefficients, eliminates y, and finds x = 2"},{"step_no":2,"marks":1,"criterion_hi":"x = 2 प्रतिस्थापित कर y = 1 निकालना व अंतिम उत्तर लिखना","criterion_en":"Substitutes x = 2 to obtain y = 1 and states final solution"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0003-4000-8000-000000000020', 'bseb-10-math', 'bseb-10-math-ch3', 'Graphical Method 5M', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2025',
    'ग्राफीय विधि से समीकरण युग्म $x + 3y = 6$ तथा $2x - 3y = 12$ को हल कीजिए। साथ ही इन रेखाओं और Y-अक्ष से बने त्रिभुज के शीर्षों के निर्देशांक भी लिखिए।',
    'Solve the pair of linear equations $x + 3y = 6$ and $2x - 3y = 12$ graphically. Also write the coordinates of the vertices of the triangle formed by these lines and the Y-axis.',
    NULL, NULL,
    'दोनों रेखाओं के लिए $x = 0$ और $y = 0$ रखकर मान-सारणी बनाएँ; प्रतिच्छेद बिंदु $(6, 0)$ प्राप्त होगा।', 'Use $x = 0$ and $y = 0$ to build both value tables; the lines intersect at $(6, 0)$.',
    NULL, NULL,
    '**चरण 1 — समीकरण (1): $x + 3y = 6$ की मान-सारणी**
$y = \frac{6 - x}{3}$ में:
- $x = 0 \implies y = 2 \implies$ बिंदु $A(0, 2)$
- $x = 6 \implies y = 0 \implies$ बिंदु $B(6, 0)$
- $x = 3 \implies y = 1 \implies$ बिंदु $C(3, 1)$

**चरण 2 — समीकरण (2): $2x - 3y = 12$ की मान-सारणी**
$y = \frac{2x - 12}{3}$ में:
- $x = 0 \implies y = -4 \implies$ बिंदु $P(0, -4)$
- $x = 6 \implies y = 0 \implies$ बिंदु $B(6, 0)$
- $x = 3 \implies y = -2 \implies$ बिंदु $Q(3, -2)$

**चरण 3 — आलेखन एवं प्रतिच्छेद बिंदु (पैमाना: 1 सेमी = 1 इकाई)**
ग्राफ़ पेपर पर $A(0, 2)$ व $B(6, 0)$ को मिलाकर पहली रेखा तथा $P(0, -4)$ व $B(6, 0)$ को मिलाकर दूसरी रेखा खींचने पर दोनों रेखाएँ ठीक बिंदु **$B(6, 0)$** पर प्रतिच्छेद करती हैं।
अतः अभीष्ट हल: **$x = 6, \; y = 0$**।

**चरण 4 — Y-अक्ष के साथ बने त्रिभुज के शीर्ष एवं क्षेत्रफल**
दोनों रेखाओं व Y-अक्ष से बने त्रिभुज $\triangle ABP$ के तीन शीर्ष हैं: **$A(0, 2)$, $B(6, 0)$ तथा $P(0, -4)$**।
(बोनस जाँच: आधार $AP = 2 - (-4) = 6$ इकाई, ऊँचाई $= 6$ इकाई, अतः क्षेत्रफल $= \frac{1}{2} \times 6 \times 6 = 18$ वर्ग इकाई।)', '**Step 1 — Value Table for $x + 3y = 6$:**
$A(0, 2)$, $C(3, 1)$, $B(6, 0)$.

**Step 2 — Value Table for $2x - 3y = 12$:**
$P(0, -4)$, $Q(3, -2)$, $B(6, 0)$.

**Step 3 — Plotting & Solution (Scale: 1 cm = 1 unit):**
Plotting both lines on graph paper shows they intersect cleanly at **$B(6, 0)$**.
Hence the unique solution is **$x = 6, \; y = 0$**.

**Step 4 — Vertices of Triangle with Y-axis:**
The three vertices of $\triangle ABP$ are **$A(0, 2)$, $B(6, 0)$, and $P(0, -4)$** (area $= \frac{1}{2} \times 6 \times 6 = 18\text{ sq. units}$).',
    $json$[{"cue_hi":"x+3y=6 के बिंदु: (0,2), (3,1), (6,0)","cue_en":"Points for x+3y=6: (0,2), (3,1), (6,0)"},{"cue_hi":"2x-3y=12 के बिंदु: (0,-4), (3,-2), (6,0)","cue_en":"Points for 2x-3y=12: (0,-4), (3,-2), (6,0)"},{"cue_hi":"प्रतिच्छेद बिंदु (6, 0) ⇒ x = 6, y = 0","cue_en":"Intersection (6, 0) => x = 6, y = 0"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1.5,"criterion_hi":"दोनों समीकरणों की शुद्ध मान-सारणी बनाना","criterion_en":"Constructs accurate value tables for both equations"},{"step_no":2,"marks":1.5,"criterion_hi":"सही पैमाने पर दोनों सरल रेखाओं का नामांकित आलेख खींचना","criterion_en":"Plots and labels both straight lines accurately with scale"},{"step_no":3,"marks":1,"criterion_hi":"प्रतिच्छेद बिंदु (6, 0) पहचानकर हल x = 6, y = 0 लिखना","criterion_en":"Identifies intersection (6, 0) and states x = 6, y = 0"},{"step_no":4,"marks":1,"criterion_hi":"Y-अक्ष से बने त्रिभुज के तीनों शीर्ष (0,2), (6,0), (0,-4) लिखना","criterion_en":"Lists all three triangle vertices (0,2), (6,0), (0,-4)"}]$json$::jsonb,
    NULL,
    true
  )
ON CONFLICT (id) DO UPDATE SET
  subject_id          = EXCLUDED.subject_id,
  chapter_id          = EXCLUDED.chapter_id,
  topic_tag           = EXCLUDED.topic_tag,
  bank_pool           = EXCLUDED.bank_pool,
  question_type       = EXCLUDED.question_type,
  difficulty_tier     = EXCLUDED.difficulty_tier,
  exam_year_tag       = EXCLUDED.exam_year_tag,
  q_hi                = EXCLUDED.q_hi,
  q_en                = EXCLUDED.q_en,
  options_json        = EXCLUDED.options_json,
  correct_option      = EXCLUDED.correct_option,
  clue_hi             = EXCLUDED.clue_hi,
  clue_en             = EXCLUDED.clue_en,
  explanation_hi      = EXCLUDED.explanation_hi,
  explanation_en      = EXCLUDED.explanation_en,
  model_answer_hi     = EXCLUDED.model_answer_hi,
  model_answer_en     = EXCLUDED.model_answer_en,
  memory_cues_json    = EXCLUDED.memory_cues_json,
  marking_scheme_json = EXCLUDED.marking_scheme_json,
  visual_asset_json   = EXCLUDED.visual_asset_json,
  is_published        = EXCLUDED.is_published;

-- #############################################################################
-- CHAPTER 4: BSEB-10-MATH-CH4 — Quadratic Equations
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-math-ch4',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: द्विघात समीकरण (Quadratic Equations)",
  "title_en": "30-Second Mindmap: Quadratic Equations",
  "read_time_seconds": 30,
  "central_node": {
    "id": "quad-root",
    "label_hi": "ax² + bx + c = 0 (a ≠ 0)",
    "label_en": "ax^2 + bx + c = 0 (a ≠ 0)",
    "subtitle_hi": "अधिकतम घात = 2 · अधिकतम 2 मूल (α, β) · BSEB भार: 12 अंक",
    "subtitle_en": "Degree = 2 · At most 2 roots (alpha, beta) · BSEB: 12 Marks"
  },
  "branches": [
    {
      "id": "q-methods",
      "label_hi": "1. हल करने की 3 विधियाँ",
      "label_en": "1. Three Solving Methods",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "qm1",
          "label_hi": "गुणनखंड विधि (मध्य पद विभाजन: गुणा = ac, जोड़ = b)",
          "label_en": "Factorisation (Split middle term: prod = ac, sum = b)"
        },
        {
          "id": "qm2",
          "label_hi": "श्रीधराचार्य / द्विघाती सूत्र व पूर्ण वर्ग विधि",
          "label_en": "Shridharacharya Quadratic Formula & Completing Square",
          "formula_latex": "x = \\frac{-b \\pm \\sqrt{b^2 - 4ac}}{2a}"
        }
      ]
    },
    {
      "id": "q-discriminant",
      "label_hi": "2. विविक्तकर (D = b² − 4ac)",
      "label_en": "2. Discriminant (D = b^2 - 4ac)",
      "color": "#D97706",
      "formula_latex": "D = b^2 - 4ac",
      "children": [
        {
          "id": "qd1",
          "label_hi": "D > 0: दो भिन्न वास्तविक मूल | D = 0: दो बराबर मूल (−b/2a)",
          "label_en": "D > 0: 2 distinct real roots | D = 0: 2 equal roots (-b/2a)"
        },
        {
          "id": "qd2",
          "label_hi": "D < 0: कोई वास्तविक मूल नहीं (काल्पनिक)",
          "label_en": "D < 0: No real roots (imaginary)"
        }
      ]
    },
    {
      "id": "q-relations",
      "label_hi": "3. मूलों से समीकरण निर्माण",
      "label_en": "3. Forming Equation from Roots",
      "color": "#059669",
      "formula_latex": "\\alpha + \\beta = -\\frac{b}{a},\\quad \\alpha\\beta = \\frac{c}{a}",
      "children": [
        {
          "id": "qr1",
          "label_hi": "मूल α, β दिए हों ⇒ x² − (α + β)x + αβ = 0",
          "label_en": "Given roots alpha, beta => x^2 - (alpha+beta)x + alpha*beta = 0"
        }
      ]
    },
    {
      "id": "q-word",
      "label_hi": "4. इबारती प्रश्न (5 अंक)",
      "label_en": "4. Word Problems (5 Marks)",
      "color": "#B91C1C",
      "children": [
        {
          "id": "qw1",
          "label_hi": "रेलगाड़ी चाल: d/x − d/(x+s) = t (ऋणात्मक मान अमान्य!)",
          "label_en": "Train speed: d/x - d/(x+s) = t (reject negative speed!)"
        },
        {
          "id": "qw2",
          "label_hi": "क्रमागत संख्याएँ: x, x+1 | समकोण त्रिभुज: पाइथागोरस",
          "label_en": "Consecutive integers: x, x+1 | Right triangle: Pythagoras"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "math-sec-1-parabola",
    "order": 1,
    "heading_hi": "1. द्विघात समीकरण और मूल (Roots) को ग्राफ़ से आँखों से देखें",
    "heading_en": "1. Visually See What a Quadratic Equation & Its Roots Mean",
    "analogy_hi": "मान लीजिए आपके गाँव में एक आयताकार धान का खेत है जिसका क्षेत्रफल $80\\text{ m}^2$ है और लंबाई, चौड़ाई से $2\\text{ m}$ अधिक है। यदि चौड़ाई $= x$, तो लंबाई $= x + 2$। क्षेत्रफल होगा $x(x+2) = 80 \\Rightarrow x^2 + 2x - 80 = 0$। यही है **द्विघात समीकरण** — इसमें $x^2$ आना ज़रूरी है ($a \\neq 0$)! ग्राफ़ पर इसका आकार हवा में फेंकी गई क्रिकेट गेंद जैसा (परवलय / Parabola) बनता है, और यह X-अक्ष को जहाँ काटता है वही इसके **मूल (Roots)** हैं!",
    "analogy_en": "Suppose your family has a rectangular paddy field of area $80\\text{ m}^2$ whose length is $2\\text{ m}$ more than its breadth. If breadth $= x$, length $= x+2$, so $x(x+2)=80 \\Rightarrow x^2 + 2x - 80 = 0$. That is a **Quadratic Equation**! On a graph it curves like a cricket ball thrown in the sky (a parabola), and the exact points where it crosses the X-axis are its **roots**!",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "परवलय ग्राफ़: y = x² − 5x + 6 के मूल (x = 2 तथा x = 3)",
      "title_en": "Parabola Graph: Roots of y = x^2 - 5x + 6 at x = 2 and x = 3",
      "caption_hi": "वक्र X-अक्ष को x = 2 और x = 3 पर काटता है — इसलिए x = 2 और x = 3 इस समीकरण के वास्तविक मूल (Roots) हैं।",
      "caption_en": "The curve crosses the X-axis at x = 2 and x = 3 — proving visually why x = 2 and x = 3 are the two real roots.",
      "viewBox": "0 0 600 280",
      "elements": [
        {
          "kind": "arrow",
          "x1": 60,
          "y1": 200,
          "x2": 540,
          "y2": 200,
          "stroke": "#334155",
          "strokeWidth": 2
        },
        {
          "kind": "arrow",
          "x1": 150,
          "y1": 260,
          "x2": 150,
          "y2": 25,
          "stroke": "#334155",
          "strokeWidth": 2
        },
        {
          "kind": "line",
          "x1": 350,
          "y1": 40,
          "x2": 350,
          "y2": 240,
          "stroke": "#94A3B8",
          "strokeWidth": 1.5,
          "dashed": true
        },
        {
          "kind": "path",
          "d": "M 210 40 Q 350 385 490 40",
          "fill": "none",
          "stroke": "#1E3A8A",
          "strokeWidth": 3.5
        },
        {
          "kind": "circle",
          "cx": 292,
          "cy": 200,
          "r": 6,
          "fill": "#059669"
        },
        {
          "kind": "circle",
          "cx": 408,
          "cy": 200,
          "r": 6,
          "fill": "#059669"
        },
        {
          "kind": "circle",
          "cx": 350,
          "cy": 212,
          "r": 5,
          "fill": "#D97706"
        },
        {
          "kind": "label",
          "x": 545,
          "y": 205,
          "text_hi": "X-अक्ष",
          "text_en": "X-axis",
          "fill": "#334155",
          "fontSize": 12,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "label",
          "x": 160,
          "y": 34,
          "text_hi": "Y-अक्ष",
          "text_en": "Y-axis",
          "fill": "#334155",
          "fontSize": 12,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "label",
          "x": 275,
          "y": 186,
          "text_hi": "मूल α = 2",
          "text_en": "Root α = 2",
          "fill": "#059669",
          "fontSize": 13,
          "anchor": "end",
          "bold": true
        },
        {
          "kind": "label",
          "x": 422,
          "y": 186,
          "text_hi": "मूल β = 3",
          "text_en": "Root β = 3",
          "fill": "#059669",
          "fontSize": 13,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "label",
          "x": 350,
          "y": 236,
          "text_hi": "शीर्ष (Vertex: x = 2.5)",
          "text_en": "Vertex (x = 2.5)",
          "fill": "#D97706",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 465,
          "y": 60,
          "text_hi": "y = x² − 5x + 6",
          "text_en": "y = x^2 - 5x + 6",
          "fill": "#1E3A8A",
          "fontSize": 14,
          "anchor": "start",
          "bold": true
        }
      ]
    },
    "concept_md_hi": "### मानक रूप (Standard Form)\n$$ax^2 + bx + c = 0, \\qquad a, b, c \\in \\mathbb{R},\\; a \\neq 0$$\n- **$a$:** $x^2$ का गुणांक (यह कभी $0$ नहीं हो सकता, वरना समीकरण रैखिक बन जाएगा!)\n- **$b$:** $x$ का गुणांक | **$c$:** अचर पद (Constant term)\n\n**गुणनखंड विधि (3 आसान चरण):** उदाहरण $x^2 - 5x + 6 = 0$\n1. $a \\times c = 1 \\times 6 = +6$ निकालें।\n2. दो ऐसी संख्याएँ खोजें जिनका **गुणा $+6$** और **जोड़ $-5$** हो $\\rightarrow$ **$-2$ और $-3$**।\n3. लिखें: $x^2 - 2x - 3x + 6 = 0 \\Rightarrow (x - 2)(x - 3) = 0 \\Rightarrow x = 2, 3$।\n\n### द्विघात समीकरण की पहचान कैसे करें?\nहमेशा कोष्ठक खोलकर सरल करें! जैसे $(x + 1)^2 = x^2 + 3x + 5$ में दोनों तरफ का $x^2$ कट जाता है, इसलिए यह द्विघात समीकरण **नहीं** है!",
    "concept_md_en": "### Standard Form\n$$ax^2 + bx + c = 0, \\qquad a, b, c \\in \\mathbb{R},\\; a \\neq 0$$\n- **$a$:** Coefficient of $x^2$ (must never be $0$, otherwise it reduces to linear!)\n- **$b$:** Coefficient of $x$ | **$c$:** Constant term.\n\n**Factorisation in 3 Easy Steps:** Example $x^2 - 5x + 6 = 0$\n1. Compute $a \\times c = 1 \\times 6 = +6$.\n2. Find two numbers with product $+6$ and sum $-5 \\rightarrow -2$ and $-3$.\n3. Split & factor: $(x - 2)(x - 3) = 0 \\Rightarrow x = 2, 3$.\n\nAlways expand and simplify first before deciding whether an equation is quadratic!",
    "exam_tip_hi": "ध्यान दें: यदि प्रश्न में $x + \\frac{1}{x} = 3$ हो तो पहले $x$ से गुणा कर मानक रूप ($x^2 - 3x + 1 = 0$) बनाएँ, तभी $a, b, c$ पहचानें!",
    "exam_tip_en": "Tip: If given $x + \\frac{1}{x} = 3$, multiply through by $x$ to get standard form $x^2 - 3x + 1 = 0$ before reading $a, b, c$!",
    "glossary_terms": [
      {
        "term_hi": "द्विघात समीकरण के मूल (Roots)",
        "term_en": "Roots of a Quadratic Equation",
        "pronunciation_hi": "द्वि-घात स-मी-क-रण के मूल",
        "definition_hi": "चर $x$ के वे मान जो समीकरण $ax^2 + bx + c = 0$ को संतुष्ट ($\\text{LHS} = 0$) करते हैं।",
        "definition_en": "Values of $x$ that satisfy $ax^2 + bx + c = 0$ (making LHS $= 0$)."
      },
      {
        "term_hi": "मानक रूप (Standard Form)",
        "term_en": "Standard Form",
        "pronunciation_hi": "मा-नक रूप",
        "definition_hi": "द्विघात समीकरण का $ax^2 + bx + c = 0$ रूप, जहाँ $a \\neq 0$ तथा सभी पद एक पक्ष में हों।",
        "definition_en": "The canonical form $ax^2 + bx + c = 0$ with $a \\neq 0$ and RHS equal to zero."
      }
    ],
    "quick_check": {
      "q_hi": "क्या $(x + 2)^2 = x^2 + 5x - 1$ एक द्विघात समीकरण है?",
      "q_en": "Is $(x + 2)^2 = x^2 + 5x - 1$ a quadratic equation?",
      "answer_hi": "**नहीं**, क्योंकि $x^2 + 4x + 4 = x^2 + 5x - 1 \\implies x - 5 = 0$, जिसमें $x^2$ कट जाता है।",
      "answer_en": "**No**, because $x^2$ cancels out leaving linear equation $x - 5 = 0$."
    }
  },
  {
    "id": "math-sec-2-discriminant",
    "order": 2,
    "heading_hi": "2. श्रीधराचार्य सूत्र और विविक्तकर (Discriminant D) का जादू",
    "heading_en": "2. Shridharacharya Formula & The Power of Discriminant (D)",
    "analogy_hi": "विविक्तकर $D = b^2 - 4ac$ एक **एक्स-रे मशीन** जैसा है! बिना पूरा समीकरण हल किए, सिर्फ $D$ का चिह्न ($+$, $0$, या $-$) देखकर आप 5 सेकंड में बता सकते हैं कि उत्तर वास्तविक आएँगे, बराबर आएँगे या निकलेंगे ही नहीं!",
    "analogy_en": "The Discriminant $D = b^2 - 4ac$ works like an **X-ray machine**! Without even solving the equation, just checking whether $D$ is positive, zero, or negative tells you the exact nature of the roots in 5 seconds!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "विविक्तकर D = b² − 4ac और मूलों की प्रकृति (हर वर्ष BSEB में 3-4 अंक पक्के!)",
      "title_en": "Discriminant D = b^2 - 4ac & Nature of Roots (Guaranteed 3-4 Marks in BSEB!)",
      "headers_hi": [
        "D का मान",
        "मूलों की प्रकृति",
        "X-अक्ष से ग्राफ़ का संबंध",
        "मूल का सूत्र"
      ],
      "headers_en": [
        "Value of D",
        "Nature of Roots",
        "Graph vs X-Axis",
        "Root Formula"
      ],
      "rows": [
        {
          "cells_hi": [
            "D > 0 (धनात्मक)",
            "दो भिन्न वास्तविक मूल",
            "X-अक्ष को 2 बिंदुओं पर काटता है",
            "x = (−b ± √D) / 2a"
          ],
          "cells_en": [
            "D > 0 (Positive)",
            "Two distinct real roots",
            "Cuts X-axis at 2 points",
            "x = (-b ± √D) / 2a"
          ]
        },
        {
          "cells_hi": [
            "D = 0 (शून्य)",
            "दो बराबर वास्तविक मूल",
            "X-अक्ष को 1 बिंदु पर स्पर्श करता है",
            "x = −b / 2a, −b / 2a"
          ],
          "cells_en": [
            "D = 0 (Zero)",
            "Two equal real roots",
            "Touches X-axis at 1 point",
            "x = -b / 2a, -b / 2a"
          ]
        },
        {
          "cells_hi": [
            "D < 0 (ऋणात्मक)",
            "कोई वास्तविक मूल नहीं",
            "X-अक्ष को कभी नहीं छूता",
            "वास्तविक हल संभव नहीं"
          ],
          "cells_en": [
            "D < 0 (Negative)",
            "No real roots (imaginary)",
            "Never touches X-axis",
            "No real solution"
          ]
        }
      ]
    },
    "concept_md_hi": "### द्विघाती सूत्र (भारत के महान गणितज्ञ श्रीधराचार्य का सूत्र)\nजब गुणनखंड आसानी से न टूटे, तो यह ब्रह्मास्त्र हमेशा काम करता है:\n$$D = b^2 - 4ac, \\qquad x = \\frac{-b \\pm \\sqrt{D}}{2a}$$\n\n**उदाहरण ($k$ का मान ज्ञात करना — BSEB का सबसे पसंदीदा प्रश्न):**\nयदि $2x^2 + kx + 3 = 0$ के दोनों मूल बराबर हैं, तो $k$ ज्ञात करें।\n- यहाँ $a = 2, b = k, c = 3$।\n- बराबर मूलों के लिए $D = 0 \\implies b^2 - 4ac = 0$\n- $k^2 - 4(2)(3) = 0 \\implies k^2 = 24 \\implies k = \\pm \\sqrt{24} = \\pm 2\\sqrt{6}$।",
    "concept_md_en": "### Quadratic Formula (Shridharacharya's Formula)\nWhenever splitting the middle term feels tricky, this universal formula ALWAYS works:\n$$D = b^2 - 4ac, \\qquad x = \\frac{-b \\pm \\sqrt{D}}{2a}$$\n\n**Classic BSEB Example (Find $k$ for equal roots):**\nIf $2x^2 + kx + 3 = 0$ has two equal roots, find $k$.\n- Here $a = 2, b = k, c = 3$.\n- Equal roots $\\implies D = 0 \\implies k^2 - 4(2)(3) = 0 \\implies k^2 = 24 \\implies k = \\pm 2\\sqrt{6}$.",
    "exam_tip_hi": "सावधानी: $k^2 = 24$ का वर्गमूल निकालते समय हमेशा **$\\pm$ (प्लस-माइनस दोनों)** लिखें — सिर्फ $+2\\sqrt{6}$ लिखने पर आधा अंक कट सकता है!",
    "exam_tip_en": "Watch out: When taking the square root of $k^2 = 24$, always include **both $\\pm$ signs** ($\\pm 2\\sqrt{6}$) to get full credit!",
    "glossary_terms": [
      {
        "term_hi": "विविक्तकर (Discriminant, D)",
        "term_en": "Discriminant (D)",
        "pronunciation_hi": "वि-विक्त-कर",
        "definition_hi": "व्यंजक $b^2 - 4ac$ जो द्विघात समीकरण के मूलों की प्रकृति (वास्तविक, समान या काल्पनिक) बताता है।",
        "definition_en": "The expression $b^2 - 4ac$ that determines the nature of the roots of a quadratic equation."
      },
      {
        "term_hi": "श्रीधराचार्य सूत्र",
        "term_en": "Shridharacharya Formula",
        "pronunciation_hi": "श्री-ध-रा-चा-र्य सूत्र",
        "definition_hi": "द्विघात समीकरण के मूल निकालने का सार्वत्रिक सूत्र $x = \\frac{-b \\pm \\sqrt{b^2 - 4ac}}{2a}$।",
        "definition_en": "The universal quadratic formula $x = \\frac{-b \\pm \\sqrt{b^2 - 4ac}}{2a}$ attributed to Indian mathematician Shridharacharya."
      }
    ],
    "quick_check": {
      "q_hi": "यदि $ax^2 + bx + c = 0$ के दोनों मूल वास्तविक और समान हों, तो प्रत्येक मूल किसके बराबर होगा?",
      "q_en": "If $ax^2 + bx + c = 0$ has two equal real roots, what does each root equal?",
      "answer_hi": "चूँकि $D = 0$, अतः प्रत्येक मूल $x = -\\frac{b}{2a}$ होता है।",
      "answer_en": "Since $D = 0$, each root equals $x = -\\frac{b}{2a}$."
    }
  },
  {
    "id": "math-sec-3-flowchart",
    "order": 3,
    "heading_hi": "3. परीक्षा में कौन-सी विधि चुनें? (स्मार्ट निर्णय चार्ट + पूर्ण वर्ग विधि)",
    "heading_en": "3. Which Method Should You Choose in the Exam? (Flowchart + Completing the Square)",
    "analogy_hi": "हर ताले की एक सबसे तेज़ चाबी होती है — सवाल देखते ही 3 सेकंड में सही विधि चुनिए और परीक्षा में 2 कीमती मिनट बचाइए!",
    "analogy_en": "Every lock has a fastest key — pick the right method in 3 seconds and save precious exam minutes!",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "द्विघात समीकरण हल करने का 4-चरण फ्लोचार्ट",
      "title_en": "4-Step Decision Flowchart for Solving Quadratic Equations",
      "direction": "TB",
      "steps": [
        {
          "id": "s1",
          "label_hi": "चरण 1: मानक रूप ax² + bx + c = 0 में लिखें",
          "label_en": "Step 1: Rewrite in standard form ax^2 + bx + c = 0",
          "accent": "indigo"
        },
        {
          "id": "s2",
          "label_hi": "चरण 2: D = b² − 4ac निकालें",
          "label_en": "Step 2: Compute D = b^2 - 4ac",
          "accent": "amber"
        },
        {
          "id": "s3",
          "label_hi": "यदि D < 0 → रुकें! कोई वास्तविक मूल नहीं लिखें",
          "label_en": "If D < 0 -> Stop! State No real roots",
          "accent": "slate"
        },
        {
          "id": "s4",
          "label_hi": "यदि D ≥ 0 → गुणनखंड या x = (−b ± √D)/2a से मूल निकालें",
          "label_en": "If D >= 0 -> Factorise or apply x = (-b ± √D)/2a",
          "accent": "emerald"
        }
      ],
      "edges": [
        {
          "from": "s1",
          "to": "s2"
        },
        {
          "from": "s2",
          "to": "s3",
          "label_hi": "D < 0",
          "label_en": "D < 0"
        },
        {
          "from": "s2",
          "to": "s4",
          "label_hi": "D ≥ 0",
          "label_en": "D >= 0"
        }
      ]
    },
    "concept_md_hi": "### पूर्ण वर्ग बनाने की विधि (Completing the Square — 4 सरल चरण)\nउदाहरण: $2x^2 - 7x + 3 = 0$\n1. $x^2$ के गुणांक $2$ से पूरे समीकरण को भाग दें: $x^2 - \\frac{7}{2}x + \\frac{3}{2} = 0$\n2. अचर पद को दाएँ पक्ष में भेजें: $x^2 - \\frac{7}{2}x = -\\frac{3}{2}$\n3. $x$ के गुणांक के आधे के वर्ग $\\left(\\frac{7}{4}\\right)^2 = \\frac{49}{16}$ को दोनों पक्षों में जोड़ें:\n$$\\left(x - \\frac{7}{4}\\right)^2 = -\\frac{3}{2} + \\frac{49}{16} = \\frac{25}{16}$$\n4. वर्गमूल लेने पर: $x - \\frac{7}{4} = \\pm\\frac{5}{4} \\implies x = 3$ या $x = \\frac{1}{2}$।\n\n### मूलों से वापस द्विघात समीकरण बनाना\nयदि किसी द्विघात समीकरण के दो मूल $\\alpha$ और $\\beta$ दिए गए हों, तो समीकरण होगा:\n$$x^2 - (\\alpha + \\beta)x + \\alpha\\beta = 0$$",
    "concept_md_en": "### Completing the Square Method (4 Clean Steps)\nExample: $2x^2 - 7x + 3 = 0$\n1. Divide by $a = 2$: $x^2 - \\frac{7}{2}x + \\frac{3}{2} = 0$.\n2. Move constant right: $x^2 - \\frac{7}{2}x = -\\frac{3}{2}$.\n3. Add $\\left(\\frac{7}{4}\\right)^2 = \\frac{49}{16}$ to both sides: $\\left(x - \\frac{7}{4}\\right)^2 = \\frac{25}{16}$.\n4. Take square roots: $x - \\frac{7}{4} = \\pm\\frac{5}{4} \\implies x = 3$ or $x = \\frac{1}{2}$.\n\n### Forming a Quadratic Equation from Given Roots\n$$x^2 - (\\alpha + \\beta)x + \\alpha\\beta = 0$$",
    "exam_tip_hi": "आयु, रेलगाड़ी या आयत वाले 5-अंक के प्रश्नों में अंतिम उत्तर में **ऋणात्मक समय/दूरी/आयु को अमान्य (Rejected)** लिखना न भूलें!",
    "exam_tip_en": "In 5-mark word problems (age, train speed, field sides), always reject negative values of speed, length, or age explicitly!",
    "glossary_terms": [
      {
        "term_hi": "पूर्ण वर्ग विधि",
        "term_en": "Completing the Square",
        "pronunciation_hi": "पूर्ण वर्ग वि-धि",
        "definition_hi": "समीकरण के बाएँ पक्ष को $(x \\pm p)^2$ रूप में बदलकर वर्गमूल द्वारा मूल ज्ञात करने की विधि।",
        "definition_en": "Method that rewrites the LHS as a perfect square $(x \\pm p)^2$ to extract roots."
      },
      {
        "term_hi": "अमान्य मूल (Rejected Root)",
        "term_en": "Rejected Root",
        "pronunciation_hi": "अ-मान-य मूल",
        "definition_hi": "इबारती प्रश्न में प्राप्त ऋणात्मक मान जो भौतिक राशि (चाल, लंबाई, आयु) के लिए असंभव होता है।",
        "definition_en": "An algebraic root (usually negative) discarded because speed, length, or age must be positive."
      }
    ],
    "quick_check": {
      "q_hi": "यदि किसी द्विघात समीकरण के दो मूल $3$ और $-5$ हैं, तो समीकरण क्या होगा?",
      "q_en": "What is the quadratic equation whose roots are $3$ and $-5$?",
      "answer_hi": "योग $= -2$, गुणनफल $= -15 \\implies x^2 - (-2)x + (-15) = 0 \\implies x^2 + 2x - 15 = 0$।",
      "answer_en": "Sum $= -2$, product $= -15 \\implies x^2 + 2x - 15 = 0$."
    }
  },
  {
    "id": "math4-sec4-word",
    "order": 4,
    "heading_hi": "4. इबारती प्रश्नों के अचूक सूत्र — रेलगाड़ी, संख्या, समकोण त्रिभुज व आयु",
    "heading_en": "4. Mastering 5-Mark Word Problems — Train, Consecutive Numbers, Right Triangle & Age",
    "analogy_hi": "पटना से गया की दूरी $360\\text{ km}$ मानिए: यदि ट्रेन की चाल $5\\text{ km/h}$ बढ़ा दें, तो पहले के समय और नए समय का अंतर $1$ घंटा कम हो जाता है! बस **धीमी चाल का समय $-$ तेज़ चाल का समय $=$ बचा समय** — इसी एक पंक्ति से सारे रेलगाड़ी सवाल हल हो जाते हैं!",
    "analogy_en": "When a train speeds up by $5\\text{ km/h}$ on a $360\\text{ km}$ run, the slower time minus the faster time equals the $1$ hour saved! That single equation unlocks every BSEB train problem!",
    "visual_diagram": {
      "type": "FORMULA_CARD",
      "title_hi": "द्विघात इबारती प्रश्नों के 4 प्रमुख सूत्र-मॉडल",
      "title_en": "4 Core Equation Models for Quadratic Word Problems",
      "formulas": [
        {
          "latex": "\\frac{d}{x} - \\frac{d}{x + s} = \\Delta t",
          "meaning_hi": "रेलगाड़ी / कार चाल समस्या: चाल s बढ़ने पर समय Δt घंटे कम लगता है",
          "meaning_en": "Train/car speed model: increasing speed by s saves Δt hours",
          "unit": "km/h",
          "example_hi": "360/x - 360/(x+5) = 1 ⇒ x² + 5x - 1800 = 0 ⇒ x = 40 km/h",
          "example_en": "360/x - 360/(x+5) = 1 => x^2 + 5x - 1800 = 0 => x = 40 km/h"
        },
        {
          "latex": "x^2 + (x + 1)^2 = S",
          "meaning_hi": "दो क्रमागत धनात्मक पूर्णांकों के वर्गों का योग S है",
          "meaning_en": "Sum of squares of two consecutive positive integers equals S",
          "example_hi": "S = 365 ⇒ x² + x - 182 = 0 ⇒ x = 13, x + 1 = 14",
          "example_en": "S = 365 => x^2 + x - 182 = 0 => integers are 13 and 14"
        },
        {
          "latex": "x^2 + (x - 7)^2 = 13^2",
          "meaning_hi": "समकोण त्रिभुज समस्या: ऊँचाई आधार से 7 cm कम और कर्ण 13 cm",
          "meaning_en": "Right triangle model: altitude 7 cm less than base, hypotenuse 13 cm",
          "example_hi": "आधार x = 12 cm, ऊँचाई = 5 cm",
          "example_en": "Base = 12 cm, Altitude = 5 cm"
        },
        {
          "latex": "\\frac{1}{x} + \\frac{1}{x - 10} = \\frac{8}{75}",
          "meaning_hi": "दो नलों द्वारा हौज भरने की समय समस्या (Ex 4.3 Q9)",
          "meaning_en": "Two water taps filling a tank together (Ex 4.3 Q9)",
          "example_hi": "छोटा नल 25 घंटे, बड़ा नल 15 घंटे",
          "example_en": "Smaller tap 25 hours, larger tap 15 hours"
        }
      ]
    },
    "concept_md_hi": "### क्रमागत पूर्णांकों के वर्गों का योग $= 365$ (BSEB 2021, 2023)\nमाना दो क्रमागत धनात्मक पूर्णांक $x$ और $x + 1$ हैं।\n$$x^2 + (x + 1)^2 = 365 \\implies 2x^2 + 2x + 1 = 365 \\implies 2x^2 + 2x - 364 = 0$$\n$2$ से भाग देने पर:\n$$x^2 + x - 182 = 0 \\implies (x + 14)(x - 13) = 0 \\implies x = 13$$\n(यहाँ $x = -14$ ऋणात्मक होने के कारण अमान्य है)। अतः पूर्णांक **$13$ और $14$** हैं!\n\n### व्युत्क्रम योग समस्या (रहमान की आयु — Ex 4.3 Q4)\n$3$ वर्ष पूर्व आयु $= x - 3$, $5$ वर्ष बाद $= x + 5$:\n$$\\frac{1}{x - 3} + \\frac{1}{x + 5} = \\frac{1}{3} \\implies x^2 - 4x - 21 = 0 \\implies (x - 7)(x + 3) = 0 \\implies x = 7$$ वर्ष!",
    "concept_md_en": "### Sum of Squares of Two Consecutive Positive Integers is $365$\nLet the integers be $x$ and $x + 1$:\n$$x^2 + (x + 1)^2 = 365 \\implies 2x^2 + 2x - 364 = 0 \\implies x^2 + x - 182 = 0$$\nFactorising: $(x + 14)(x - 13) = 0 \\implies x = 13$ (reject $-14$). Thus the integers are **$13$ and $14$**.\n\n### Rehman's Age Problem (Ex 4.3 Q4)\n$$\\frac{1}{x - 3} + \\frac{1}{x + 5} = \\frac{1}{3} \\implies x^2 - 4x - 21 = 0 \\implies x = 7$$ years.",
    "exam_tip_hi": "समय के अंतर वाले समीकरण में हमेशा **बड़ा समय (धीमी चाल $\\frac{d}{x}$) पहले** और **छोटा समय (तेज़ चाल $\\frac{d}{x+s}$) बाद में** घटाएँ ताकि दायाँ पक्ष धनात्मक रहे!",
    "exam_tip_en": "In speed-time difference equations, always put **slower time ($d/x$) FIRST** minus **faster time ($d/(x+s)$)** so the RHS stays positive!",
    "glossary_terms": [
      {
        "term_hi": "क्रमागत पूर्णांक (Consecutive Integers)",
        "term_en": "Consecutive Integers",
        "pronunciation_hi": "क्र-मा-गत पूर-णांक",
        "definition_hi": "लगातार आने वाले पूर्णांक $x, x+1$ (और क्रमागत विषम/सम पूर्णांक $x, x+2$)।",
        "definition_en": "Successive integers $x, x+1$ (or consecutive odd/even integers $x, x+2$)."
      },
      {
        "term_hi": "व्युत्क्रम (Reciprocal)",
        "term_en": "Reciprocal",
        "pronunciation_hi": "व्युत-क्रम",
        "definition_hi": "किसी शून्येतर संख्या $x$ का गुणात्मक प्रतिलोम $\\frac{1}{x}$।",
        "definition_en": "The multiplicative inverse $\\frac{1}{x}$ of a non-zero number $x$."
      }
    ],
    "quick_check": {
      "q_hi": "दो क्रमागत धनात्मक पूर्णांकों का गुणनफल $306$ है। छोटा पूर्णांक क्या होगा?",
      "q_en": "The product of two consecutive positive integers is $306$. What is the smaller integer?",
      "answer_hi": "$x(x + 1) = 306 \\implies x^2 + x - 306 = 0 \\implies (x + 18)(x - 17) = 0 \\implies x = 17$।",
      "answer_en": "$x(x + 1) = 306 \\implies (x + 18)(x - 17) = 0 \\implies x = 17$."
    }
  },
  {
    "id": "math4-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (NCERT/SCERT बिहार) के संपूर्ण अभ्यास हल एवं प्रमुख संख्यात्मक उदाहरण",
    "heading_en": "5. Complete NCERT/SCERT Bihar Textbook Exercise Solutions & Key Numericals",
    "analogy_hi": "प्रश्नावली 4.1 से 4.4 तक के सबसे अधिक पूछे जाने वाले सभी प्रतिनिधि NCERT/SCERT प्रश्न यहाँ पूर्ण चरणबद्ध हल के साथ तैयार हैं।",
    "analogy_en": "All high-priority NCERT/SCERT Bihar exercises from 4.1 through 4.4 are consolidated here with crisp step-by-step solutions.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "प्रश्नावली 4.1 – 4.4: प्रमुख NCERT/SCERT प्रश्नों के सटीक हल",
      "title_en": "Exercises 4.1 – 4.4: Key NCERT/SCERT Worked Solutions Matrix",
      "headers_hi": [
        "प्रश्नावली / प्रश्न",
        "प्रश्न का सार",
        "मुख्य समीकरण / विधि",
        "अंतिम उत्तर"
      ],
      "headers_en": [
        "Exercise / Q",
        "Problem Summary",
        "Core Equation / Method",
        "Final Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "Ex 4.2 Q1(iii)",
            "√2x² + 7x + 5√2 = 0 के मूल",
            "(√2x + 5)(x + √2) = 0",
            "x = -5/√2, -√2"
          ],
          "cells_en": [
            "Ex 4.2 Q1(iii)",
            "Roots of √2x^2 + 7x + 5√2 = 0",
            "(√2x + 5)(x + √2) = 0",
            "x = -5/√2, -√2"
          ]
        },
        {
          "cells_hi": [
            "Ex 4.2 Q3",
            "दो संख्याएँ जिनका योग 27 व गुणनफल 182",
            "x² - 27x + 182 = 0",
            "13 तथा 14"
          ],
          "cells_en": [
            "Ex 4.2 Q3",
            "Two numbers with sum 27, product 182",
            "x^2 - 27x + 182 = 0",
            "13 and 14"
          ]
        },
        {
          "cells_hi": [
            "Ex 4.2 Q5",
            "समकोण त्रिभुज: कर्ण 13, ऊँचाई = आधार - 7",
            "x² - 7x - 60 = 0",
            "आधार = 12 cm, ऊँचाई = 5 cm"
          ],
          "cells_en": [
            "Ex 4.2 Q5",
            "Right triangle: hyp 13, alt = base - 7",
            "x^2 - 7x - 60 = 0",
            "Base = 12 cm, Altitude = 5 cm"
          ]
        },
        {
          "cells_hi": [
            "Ex 4.3 Q3(ii)",
            "1/(x+4) - 1/(x-7) = 11/30",
            "x² - 3x + 2 = 0",
            "x = 1, 2"
          ],
          "cells_en": [
            "Ex 4.3 Q3(ii)",
            "1/(x+4) - 1/(x-7) = 11/30",
            "x^2 - 3x + 2 = 0",
            "x = 1, 2"
          ]
        },
        {
          "cells_hi": [
            "Ex 4.4 Q2(ii)",
            "kx(x - 2) + 6 = 0 के बराबर मूल",
            "D = 4k² - 24k = 0 (k ≠ 0)",
            "k = 6"
          ],
          "cells_en": [
            "Ex 4.4 Q2(ii)",
            "Equal roots of kx(x - 2) + 6 = 0",
            "D = 4k^2 - 24k = 0 (k != 0)",
            "k = 6"
          ]
        }
      ]
    },
    "concept_md_hi": "### प्रमुख अभ्यास प्रश्नों के पूर्ण चरणबद्ध हल\n\n**1. प्रश्नावली 4.2 Q1(iii) (करणी गुणनखंड — BSEB फेवरेट):** $\\sqrt{2}x^2 + 7x + 5\\sqrt{2} = 0$\n- यहाँ $a \\cdot c = \\sqrt{2} \\times 5\\sqrt{2} = 10$ तथा $b = 7 \\implies 5$ और $2$।\n- $\\sqrt{2}x^2 + 5x + 2x + 5\\sqrt{2} = 0 \\implies x(\\sqrt{2}x + 5) + \\sqrt{2}(\\sqrt{2}x + 5) = 0$\n- $(\\sqrt{2}x + 5)(x + \\sqrt{2}) = 0 \\implies x = -\\frac{5}{\\sqrt{2}},\\; -\\sqrt{2}$।\n\n**2. प्रश्नावली 4.4 Q2(ii) ($k = 0$ अमान्य जाल!):** $kx(x - 2) + 6 = 0 \\implies kx^2 - 2kx + 6 = 0$\n- बराबर मूलों के लिए $D = 0 \\implies (-2k)^2 - 4(k)(6) = 0 \\implies 4k^2 - 24k = 0 \\implies 4k(k - 6) = 0$\n- अतः $k = 0$ या $k = 6$। चूँकि $k = 0$ रखने पर $x^2$ का पद समाप्त हो जाएगा ($a \\neq 0$), अतः **$k = 6$** ही एकमात्र मान्य उत्तर है!",
    "concept_md_en": "### Step-by-Step Worked Textbook Solutions\n\n**1. Ex 4.2 Q1(iii):** $\\sqrt{2}x^2 + 7x + 5\\sqrt{2} = 0$.\n- $ac = 10, b = 7 \\implies$ split $7x = 5x + 2x$: $(\\sqrt{2}x + 5)(x + \\sqrt{2}) = 0 \\implies x = -\\frac{5}{\\sqrt{2}}, -\\sqrt{2}$.\n\n**2. Ex 4.4 Q2(ii) (Classic $k = 0$ Trap):** $kx^2 - 2kx + 6 = 0$.\n- $D = 4k^2 - 24k = 0 \\implies 4k(k - 6) = 0 \\implies k = 0$ or $6$. Reject $k = 0$ since $a \\neq 0$! Hence **$k = 6$**.",
    "exam_tip_hi": "Ex 4.4 Q2(ii) में $k = 0$ को अमान्य लिखना बिल्कुल न भूलें क्योंकि $a = k \\neq 0$ द्विघात समीकरण की मूल शर्त है!",
    "exam_tip_en": "Always reject $k = 0$ in $kx(x-2)+6=0$ because a quadratic equation strictly requires $a = k \\neq 0$!",
    "glossary_terms": [
      {
        "term_hi": "वास्तविक मूल (Real Roots)",
        "term_en": "Real Roots",
        "pronunciation_hi": "वास-त-विक मूल",
        "definition_hi": "वे मूल जो वास्तविक संख्या रेखा पर स्थित होते हैं — ये केवल $D \\ge 0$ होने पर ही अस्तित्व में होते हैं।",
        "definition_en": "Roots lying on the real number line, existing if and only if $D \\ge 0$."
      },
      {
        "term_hi": "काल्पनिक मूल (Imaginary Roots)",
        "term_en": "Imaginary Roots",
        "pronunciation_hi": "काल-प-निक मूल",
        "definition_hi": "जब $D < 0$ हो तो ऋणात्मक संख्या का वर्गमूल वास्तविक नहीं होता — इसे \"कोई वास्तविक मूल नहीं\" लिखते हैं।",
        "definition_en": "When $D < 0$, the square root of a negative number is non-real, so the equation has no real roots."
      }
    ],
    "quick_check": {
      "q_hi": "समीकरण $kx(x - 2) + 6 = 0$ के दो बराबर मूल हों, तो $k$ का मान्य मान क्या होगा?",
      "q_en": "What is the valid value of $k$ if $kx(x - 2) + 6 = 0$ has two equal roots?",
      "answer_hi": "**$k = 6$** ($k = 0$ अमान्य है क्योंकि तब $a = 0$ हो जाएगा)।",
      "answer_en": "**$k = 6$** ($k = 0$ is rejected since $a$ cannot be $0$)."
    }
  },
  {
    "id": "math4-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड विगत वर्षों के प्रश्न (BSEB PYQ 2018–2025 मास्टर बैंक)",
    "heading_en": "6. Bihar Board Previous Years Questions (BSEB PYQ 2018–2025 Master Bank)",
    "analogy_hi": "द्विघात समीकरण बिहार बोर्ड का सबसे बड़ा बीजगणित स्कोरर (12 अंक!) है — हर वर्ष विविक्तकर $D$, मूलों की प्रकृति, $k$ का मान और रेलगाड़ी/आयु वाले प्रश्न लगातार दोहराए जाते हैं।",
    "analogy_en": "Quadratic Equations carries a massive 12-mark weightage in BSEB — discriminant $D$, nature of roots, $k$-values, and train/age word problems repeat every single year!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB मैट्रिक PYQ (2018–2025) — द्विघात समीकरण मास्टर बैंक",
      "title_en": "BSEB Matric PYQ (2018–2025) — Quadratic Equations Master Bank",
      "headers_hi": [
        "BSEB वर्ष",
        "पूछा गया प्रश्न",
        "प्रकार / अंक",
        "सटीक उत्तर व कुंजी"
      ],
      "headers_en": [
        "BSEB Year",
        "Question Asked",
        "Type / Marks",
        "Exact Answer & Key"
      ],
      "rows": [
        {
          "cells_hi": [
            "2019, 2022, 2024",
            "2x² - 4x + 3 = 0 का विविक्तकर D क्या है?",
            "OMR (1M)",
            "D = (-4)² - 24 = -8 (कोई वास्तविक मूल नहीं)"
          ],
          "cells_en": [
            "2019, 2022, 2024",
            "Discriminant of 2x^2 - 4x + 3 = 0?",
            "OMR (1M)",
            "D = 16 - 24 = -8 (No real roots)"
          ]
        },
        {
          "cells_hi": [
            "2020, 2023, 2025",
            "यदि px² + qx + r = 0 के मूल बराबर हों तो संबंध?",
            "OMR (1M)",
            "q² = 4pr (D = 0 से)"
          ],
          "cells_en": [
            "2020, 2023, 2025",
            "Condition for equal roots of px^2 + qx + r = 0?",
            "OMR (1M)",
            "q^2 = 4pr (from D = 0)"
          ]
        },
        {
          "cells_hi": [
            "2021, 2023, 2024",
            "x² - 4x + k = 0 के मूल समान हों तो k = ?",
            "OMR / 2M",
            "k = 4 (16 - 4k = 0)"
          ],
          "cells_en": [
            "2021, 2023, 2024",
            "Equal roots for x^2 - 4x + k = 0: k = ?",
            "OMR / 2M",
            "k = 4 (16 - 4k = 0)"
          ]
        },
        {
          "cells_hi": [
            "2022, 2024",
            "द्विघात सूत्र से 2x² - 7x + 3 = 0 हल करें",
            "लघु (2M)",
            "D = 25; x = 3, 1/2"
          ],
          "cells_en": [
            "2022, 2024",
            "Solve 2x^2 - 7x + 3 = 0 by quadratic formula",
            "Short (2M)",
            "D = 25; x = 3, 1/2"
          ]
        },
        {
          "cells_hi": [
            "2019, 2022, 2024",
            "360 km रेलगाड़ी चाल (+5 km/h पर 1 घंटा कम)",
            "दीर्घ (5M)",
            "x² + 5x - 1800 = 0 ⇒ चाल = 40 km/h"
          ],
          "cells_en": [
            "2019, 2022, 2024",
            "360 km train (+5 km/h saves 1 hour)",
            "Long (5M)",
            "x^2 + 5x - 1800 = 0 => Speed = 40 km/h"
          ]
        }
      ]
    },
    "concept_md_hi": "### BSEB परीक्षक की विशेष टिप्पणियाँ\n- **अक्षर-परिवर्तन जाल (BSEB 2021, 2024):** कभी-कभी समीकरण $ax^2 + bx + c = 0$ की जगह **$bx^2 + ax + c = 0$** या **$px^2 + qx + r = 0$** दे दिया जाता है! हमेशा $x^2$ का गुणांक, $x$ का गुणांक और अचर पद देखकर विविक्तकर लगाएँ — जैसे $bx^2 + ax + c = 0$ के लिए $D = a^2 - 4bc$ होगा!\n- **वास्तविक मूल होने की शर्त:** \"वास्तविक और असमान\" कहे तो $D > 0$, और केवल \"वास्तविक मूल\" कहे तो **$D \\ge 0$** (समान व असमान दोनों शामिल!)।",
    "concept_md_en": "### Special BSEB Examiner Alerts\n- **Swapped-Letter Trap (BSEB 2021, 2024):** Watch out for $bx^2 + ax + c = 0$ — here the discriminant is $a^2 - 4bc$, NOT $b^2 - 4ac$!\n- **Real Roots Condition:** \"Real and distinct\" means $D > 0$, while simply \"real roots\" means **$D \\ge 0$**.",
    "exam_tip_hi": "यदि प्रश्न में $3\\sqrt{3}x^2 + 10x + \\sqrt{3} = 0$ का विविक्तकर पूछे तो शांत मन से गुणा करें: $4(3\\sqrt{3})(\\sqrt{3}) = 4 \\times 9 = 36$, अतः $D = 100 - 36 = 64$! **(BSEB 2023)**",
    "exam_tip_en": "For radical coefficients like $3\\sqrt{3}x^2 + 10x + \\sqrt{3} = 0$, compute $\\sqrt{3} \\times \\sqrt{3} = 3$ cleanly: $D = 100 - 4(9) = 64$! **(BSEB 2023)**",
    "glossary_terms": [
      {
        "term_hi": "मूलों का योग (Sum of Roots)",
        "term_en": "Sum of Roots",
        "pronunciation_hi": "मू-लों का योग",
        "definition_hi": "द्विघात समीकरण $ax^2 + bx + c = 0$ के दोनों मूलों का योग $\\alpha + \\beta = -\\frac{b}{a}$।",
        "definition_en": "Sum of the two roots of $ax^2 + bx + c = 0$, given by $-\\frac{b}{a}$."
      },
      {
        "term_hi": "मूलों का गुणनफल (Product of Roots)",
        "term_en": "Product of Roots",
        "pronunciation_hi": "मू-लों का गु-णन-फल",
        "definition_hi": "दोनों मूलों का गुणनफल $\\alpha\\beta = \\frac{c}{a}$।",
        "definition_en": "Product of the two roots of $ax^2 + bx + c = 0$, given by $\\frac{c}{a}$."
      }
    ],
    "quick_check": {
      "q_hi": "समीकरण $3\\sqrt{3}x^2 + 10x + \\sqrt{3} = 0$ का विविक्तकर (D) कितना होगा? (BSEB 2023)",
      "q_en": "What is the discriminant of $3\\sqrt{3}x^2 + 10x + \\sqrt{3} = 0$? (BSEB 2023)",
      "answer_hi": "$D = 10^2 - 4(3\\sqrt{3})(\\sqrt{3}) = 100 - 36 = 64$।",
      "answer_en": "$D = 10^2 - 4(3\\sqrt{3})(\\sqrt{3}) = 100 - 36 = 64$."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [
    {
      "latex": "D = b^2 - 4ac",
      "label_hi": "विविक्तकर (Discriminant)",
      "label_en": "Discriminant",
      "when_to_use_hi": "मूलों की प्रकृति पहचानने व k का मान निकालने में",
      "when_to_use_en": "Checking nature of roots and solving for k"
    },
    {
      "latex": "x = \\frac{-b \\pm \\sqrt{b^2 - 4ac}}{2a}",
      "label_hi": "द्विघाती (श्रीधराचार्य) सूत्र",
      "label_en": "Quadratic Formula",
      "when_to_use_hi": "किसी भी द्विघात समीकरण के मूल निकालने का सार्वत्रिक सूत्र",
      "when_to_use_en": "Universal formula for computing roots of any quadratic"
    },
    {
      "latex": "\\alpha + \\beta = -\\frac{b}{a},\\quad \\alpha\\beta = \\frac{c}{a}",
      "label_hi": "मूलों का योग व गुणनफल",
      "label_en": "Sum & Product of Roots",
      "when_to_use_hi": "बिना मूल निकाले योग, गुणनफल या 1/α + 1/β निकालने में",
      "when_to_use_en": "Finding sum/product of roots directly from coefficients"
    },
    {
      "latex": "x^2 - (\\alpha + \\beta)x + \\alpha\\beta = 0",
      "label_hi": "दिए गए मूलों से द्विघात समीकरण निर्माण",
      "label_en": "Forming Quadratic Equation from Roots",
      "when_to_use_hi": "जब दो मूल α, β दिए गए हों",
      "when_to_use_en": "Constructing the equation from known roots"
    }
  ],
  "key_dates_or_facts": [
    {
      "tag": "a ≠ 0",
      "fact_hi": "द्विघात समीकरण के लिए x² का गुणांक a कभी शून्य नहीं हो सकता।",
      "fact_en": "Coefficient a of x^2 can never be zero."
    },
    {
      "tag": "D = 0",
      "fact_hi": "बराबर मूलों की शर्त: b² = 4ac, और प्रत्येक मूल = −b / 2a।",
      "fact_en": "Condition for equal roots: b^2 = 4ac, and each root = -b / 2a."
    },
    {
      "tag": "Real",
      "fact_hi": "वास्तविक मूलों का अस्तित्व केवल D ≥ 0 होने पर ही होता है।",
      "fact_en": "Real roots exist if and only if D >= 0."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "यदि b ऋणात्मक (जैसे b = -5) हो, तो b² को -25 लिख देना।",
      "mistake_en": "Writing (-5)^2 as -25 instead of +25.",
      "fix_hi": "किसी भी ऋणात्मक संख्या का वर्ग हमेशा धनात्मक होता है: (-5)² = +25।",
      "fix_en": "Always wrap negative b in brackets: (-5)^2 = +25."
    },
    {
      "mistake_hi": "k² = 24 का वर्गमूल केवल +2√6 लिखकर -2√6 छोड़ देना।",
      "mistake_en": "Dropping the minus sign when solving k^2 = 24.",
      "fix_hi": "सदैव ± दोनों चिह्न लिखें: k = ±2√6।",
      "fix_en": "Always write both signs: k = ±2sqrt(6)."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "विविक्तकर D निकालना व मूलों की प्रकृति",
      "topic_en": "Discriminant & Nature of Roots",
      "years": [
        "2020",
        "2022",
        "2023",
        "2024",
        "2025"
      ],
      "expected_marks": 4
    },
    {
      "topic_hi": "बराबर मूलों के लिए k का मान",
      "topic_en": "Finding k for Equal Roots",
      "years": [
        "2021",
        "2023",
        "2024"
      ],
      "expected_marks": 2
    },
    {
      "topic_hi": "रेलगाड़ी / आयु / संख्या पर इबारती प्रश्न",
      "topic_en": "Word Problems (Train / Age / Numbers)",
      "years": [
        "2019",
        "2022",
        "2024"
      ],
      "expected_marks": 5
    }
  ]
}$json$::jsonb,
  $json${"hindi_reviewed":true,"english_reviewed":true,"visuals_count":6,"analogy_count":6,"bseb_pyq_mapped":true,"syllabus_year":"2026-27"}$json$::jsonb,
  'PUBLISHED',
  2
) ON CONFLICT (chapter_id) DO UPDATE SET
  mindmap_json        = EXCLUDED.mindmap_json,
  sections_json       = EXCLUDED.sections_json,
  board_capsule_json  = EXCLUDED.board_capsule_json,
  quality_checks_json = EXCLUDED.quality_checks_json,
  status              = EXCLUDED.status,
  version             = EXCLUDED.version;

INSERT INTO public.lesson_plans (
  chapter_id, duration_periods, objectives_hi, objectives_en,
  teaching_steps_json, blackboard_points_json, classroom_activities_json, homework_json, common_student_misconceptions_json
) VALUES (
  'bseb-10-math-ch4',
  3,
  'छात्र द्विघात समीकरण की पहचान कर सकेंगे, गुणनखंड, पूर्ण वर्ग व श्रीधराचार्य सूत्र से मूल निकाल सकेंगे, विविक्तकर D से मूलों की प्रकृति बता सकेंगे तथा दैनिक जीवन के इबारती प्रश्न हल कर सकेंगे।',
  'Students will identify quadratic equations, compute roots via factorisation, completing the square, and Shridharacharya formula, classify roots using discriminant D, and solve word problems.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "मानक रूप, पहचान एवं गुणनखंड विधि (मध्य पद विभाजन)",
    "phase_en": "Standard Form, Identification & Factorisation",
    "teacher_action_hi": "आयताकार खेत x(x+2) = 80 से द्विघात समीकरण की अवधारणा समझाएँ और गुणा = ac, जोड़ = b तालिका से 4 चिह्न संयोजनों के प्रश्न हल कराएँ।",
    "teacher_action_en": "Motivate ax^2+bx+c=0 via rectangular field area, then model splitting the middle term across all 4 sign cases.",
    "student_check_hi": "पूछें: क्या (x+1)² = x² + 3x + 5 द्विघात समीकरण है? (नहीं, x² कट जाता है!)",
    "student_check_en": "Check: Is (x+1)^2 = x^2 + 3x + 5 quadratic? (No — x^2 cancels!)"
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "विविक्तकर D, मूलों की प्रकृति व श्रीधराचार्य सूत्र",
    "phase_en": "Discriminant D, Nature of Roots & Quadratic Formula",
    "teacher_action_hi": "परवलय के 3 चित्र (2 कटान, 1 स्पर्श, 0 कटान) बनाकर D>0, D=0, D<0 समझाएँ तथा 2x² + kx + 3 = 0 में k का मान निकलवाएँ।",
    "teacher_action_en": "Sketch 3 parabolas (2 cuts, 1 touch, 0 cuts) for D>0, D=0, D<0 and solve equal-roots k problems.",
    "student_check_hi": "सभी छात्रों से 2x² - 4x + 3 = 0 का D निकलवाएँ।",
    "student_check_en": "Have every student compute D for 2x^2 - 4x + 3 = 0."
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "इबारती प्रश्न (रेलगाड़ी, क्रमागत पूर्णांक) व PYQ लाइव अभ्यास",
    "phase_en": "Word Problems (Train, Consecutive Integers) & PYQ Drill",
    "teacher_action_hi": "समय = दूरी / चाल से 360 km रेलगाड़ी प्रश्न को 4 सरल चरणों में तोड़कर हल कराएँ और ऋणात्मक चाल अमान्य करने का कारण बताएँ।",
    "teacher_action_en": "Break the 360 km train-speed board problem into 4 clean steps and emphasize rejecting negative roots.",
    "student_check_hi": "पूछें: यदि चाल x = 40 और x = -45 आए, तो कौन-सा मान्य है और क्यों?",
    "student_check_en": "Ask: Between x = 40 and x = -45, which speed must be rejected and why?"
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड कुंजी (द्विघात समीकरण)",
    "heading_en": "Blackboard Key (Quadratic Equations)",
    "points_hi": [
      "मानक रूप: ax² + bx + c = 0 (a ≠ 0)",
      "विविक्तकर: D = b² − 4ac",
      "श्रीधराचार्य सूत्र: x = (−b ± √D) / 2a",
      "D > 0 (2 भिन्न वास्तविक) | D = 0 (2 बराबर, -b/2a) | D < 0 (कोई वास्तविक मूल नहीं)"
    ],
    "points_en": [
      "Standard form: ax^2 + bx + c = 0 (a != 0)",
      "Discriminant: D = b^2 - 4ac",
      "Quadratic formula: x = (-b ± √D) / 2a",
      "D > 0 (2 distinct real) | D = 0 (2 equal, -b/2a) | D < 0 (no real roots)"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "गुणनखंड जोड़ी कार्ड खेल",
    "title_en": "Factor-Pair Card Match",
    "materials_hi": "कागज़ की पर्चियाँ जिन पर ac और b के मान लिखे हों",
    "materials_en": "Paper slips showing target product (ac) and sum (b)",
    "steps_hi": "छात्रों को 2-2 की जोड़ी में बाँटें; एक पर्ची पर लिखा होगा \"गुणा = 12, जोड़ = -7\" और छात्रों को 15 सेकंड में (-3, -4) बताना होगा।",
    "steps_en": "Pair up students; each card shows e.g. \"Product = 12, Sum = -7\" and pairs race to call out (-3, -4) in 15 seconds."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "समीकरण x² − 7x + 12 = 0 और x² + 5x + 6 = 0 को गुणनखंड विधि से हल करें।",
    "task_en": "Solve x^2 - 7x + 12 = 0 and x^2 + 5x + 6 = 0 by factorisation."
  },
  {
    "level": "BOARD",
    "task_hi": "k का मान ज्ञात करें यदि kx(x − 2) + 6 = 0 के दो बराबर मूल हों।",
    "task_en": "Find the value of k if kx(x - 2) + 6 = 0 has two equal roots."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "दो क्रमागत धनात्मक पूर्णांक ज्ञात करें जिनके वर्गों का योग 365 हो।",
    "task_en": "Find two consecutive positive integers whose sum of squares is 365."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र x² = 16 से केवल x = 4 लिखते हैं, x = -4 भूल जाते हैं।",
    "misconception_en": "Students write only x = 4 from x^2 = 16 and forget x = -4.",
    "correction_hi": "दिखाएँ कि (−4) × (−4) भी +16 होता है, इसलिए द्विघात समीकरण के हमेशा 2 मूल होते हैं।",
    "correction_en": "Demonstrate (-4)x(-4) = +16 too, so quadratics always carry two roots."
  },
  {
    "misconception_hi": "kx(x - 2) + 6 = 0 में k = 0 को भी मान्य उत्तर मान लेना।",
    "misconception_en": "Accepting k = 0 as a valid answer for equal roots of kx(x - 2) + 6 = 0.",
    "correction_hi": "दिखाएँ कि k = 0 रखने पर 6 = 0 (असंभव) बचता है और a ≠ 0 का उल्लंघन होता है।",
    "correction_en": "Show that k = 0 destroys the x^2 term (giving 6 = 0), violating a != 0."
  }
]$json$::jsonb
) ON CONFLICT (chapter_id) DO UPDATE SET
  duration_periods                   = EXCLUDED.duration_periods,
  objectives_hi                      = EXCLUDED.objectives_hi,
  objectives_en                      = EXCLUDED.objectives_en,
  teaching_steps_json                = EXCLUDED.teaching_steps_json,
  blackboard_points_json             = EXCLUDED.blackboard_points_json,
  classroom_activities_json          = EXCLUDED.classroom_activities_json,
  homework_json                      = EXCLUDED.homework_json,
  common_student_misconceptions_json = EXCLUDED.common_student_misconceptions_json;

INSERT INTO public.questions (
  id, subject_id, chapter_id, topic_tag, bank_pool, question_type, difficulty_tier, exam_year_tag,
  q_hi, q_en, options_json, correct_option, clue_hi, clue_en, explanation_hi, explanation_en,
  model_answer_hi, model_answer_en, memory_cues_json, marking_scheme_json, visual_asset_json, is_published
) VALUES
  (
    '10000000-0020-4000-8000-000000000001', 'bseb-10-math', 'bseb-10-math-ch4', 'Quadratic Formula', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2024',
    'श्रीधराचार्य सूत्र और विविक्तकर क्या है?',
    'What is the Shridharacharya Quadratic Formula and Discriminant?',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "द्विघात समीकरण ax² + bx + c = 0 के लिए विविक्तकर (D) और मूल (x) का सूत्र क्या है?",
  "front_en": "State the Discriminant (D) and Quadratic Formula for ax^2 + bx + c = 0.",
  "back_hi": "D = b² − 4ac तथा x = (−b ± √D) / 2a। यदि D = 0 हो तो दोनों बराबर मूल x = −b / 2a होते हैं।",
  "back_en": "D = b^2 - 4ac and x = (-b ± √D) / 2a. When D = 0, both equal roots equal -b / 2a.",
  "mnemonic_hi": "माइनस b, प्लस-माइनस रूट D, पूरे के नीचे 2a!",
  "mnemonic_en": "Minus b, plus-or-minus root D, all over 2a!",
  "formula_latex": "x = \\frac{-b \\pm \\sqrt{b^2 - 4ac}}{2a}"
}$json$::jsonb,
    true
  ),
  (
    '10000000-0020-4000-8000-000000000002', 'bseb-10-math', 'bseb-10-math-ch4', 'Discriminant Cases', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2023',
    'विविक्तकर (D) की स्थिति को मूलों की सही प्रकृति से मिलाएँ:',
    'Match each Discriminant condition with the correct nature of roots:',
    NULL, NULL,
    'D का चिह्न देखें: +, 0 या −।', 'Check the sign of D: positive, zero, or negative.',
    'D > 0 पर दो अलग वास्तविक मूल, D = 0 पर दो समान वास्तविक मूल और D < 0 पर कोई वास्तविक मूल नहीं होता।', 'D > 0 yields two distinct real roots, D = 0 gives equal real roots, and D < 0 means no real roots.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "सही जोड़े मिलाएँ",
  "instruction_en": "Match each condition to its outcome",
  "pairs": [
    {
      "id": "q1",
      "left_hi": "D > 0 (b² > 4ac)",
      "left_en": "D > 0 (b^2 > 4ac)",
      "right_hi": "दो भिन्न वास्तविक मूल",
      "right_en": "Two distinct real roots"
    },
    {
      "id": "q2",
      "left_hi": "D = 0 (b² = 4ac)",
      "left_en": "D = 0 (b^2 = 4ac)",
      "right_hi": "दो समान वास्तविक मूल (−b/2a)",
      "right_en": "Two equal real roots (-b/2a)"
    },
    {
      "id": "q3",
      "left_hi": "D < 0 (b² < 4ac)",
      "left_en": "D < 0 (b^2 < 4ac)",
      "right_hi": "कोई वास्तविक मूल नहीं",
      "right_en": "No real roots"
    },
    {
      "id": "q4",
      "left_hi": "मूलों का योग (α + β)",
      "left_en": "Sum of roots (alpha + beta)",
      "right_hi": "−b / a",
      "right_en": "-b / a"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000000-0020-4000-8000-000000000003', 'bseb-10-math', 'bseb-10-math-ch4', 'Discriminant Value', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'द्विघात समीकरण $2x^2 - 4x + 3 = 0$ का विविक्तकर (Discriminant) क्या होगा?',
    'What is the discriminant of the quadratic equation $2x^2 - 4x + 3 = 0$?',
    $json$[{"key":"A","text_hi":"$-4$","text_en":"$-4$"},{"key":"B","text_hi":"$0$","text_en":"$0$"},{"key":"C","text_hi":"$-8$","text_en":"$-8$"},{"key":"D","text_hi":"$40$","text_en":"$40$"}]$json$::jsonb, 'C',
    'यहाँ $a=2, b=-4, c=3$ है। $D = b^2 - 4ac$ में मान रखें।', 'Identify $a=2, b=-4, c=3$ and plug into $D = b^2 - 4ac$.',
    '$D = (-4)^2 - 4(2)(3) = 16 - 24 = -8$। चूँकि $D < 0$, इसके कोई वास्तविक मूल नहीं हैं।', '$D = (-4)^2 - 4(2)(3) = 16 - 24 = -8$. Since $D < 0$, it has no real roots.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000000-0020-4000-8000-000000000004', 'bseb-10-math', 'bseb-10-math-ch4', 'Equal Roots k', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2023',
    'यदि द्विघात समीकरण $x^2 - 4x + k = 0$ के मूल समान हों, तो $k$ का मान क्या होगा?',
    'If the roots of $x^2 - 4x + k = 0$ are equal, what is the value of $k$?',
    $json$[{"key":"A","text_hi":"$2$","text_en":"$2$"},{"key":"B","text_hi":"$4$","text_en":"$4$"},{"key":"C","text_hi":"$-4$","text_en":"$-4$"},{"key":"D","text_hi":"$16$","text_en":"$16$"}]$json$::jsonb, 'B',
    'समान मूल के लिए $D = b^2 - 4ac = 0$ रखें।', 'Set $D = b^2 - 4ac = 0$ for equal roots.',
    '$a = 1, b = -4, c = k$। $(-4)^2 - 4(1)(k) = 0 \Rightarrow 16 = 4k \Rightarrow k = 4$।', '$a = 1, b = -4, c = k$. $(-4)^2 - 4(1)(k) = 0 \Rightarrow 16 = 4k \Rightarrow k = 4$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000000-0020-4000-8000-000000000005', 'bseb-10-math', 'bseb-10-math-ch4', 'Sum of Roots', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2024',
    'द्विघात समीकरण $3x^2 - 12x + 5 = 0$ के मूलों का योगफल कितना होगा?',
    'What is the sum of the roots of the quadratic equation $3x^2 - 12x + 5 = 0$?',
    $json$[{"key":"A","text_hi":"$-4$","text_en":"$-4$"},{"key":"B","text_hi":"$4$","text_en":"$4$"},{"key":"C","text_hi":"$\\frac{5}{3}$","text_en":"$\\frac{5}{3}$"},{"key":"D","text_hi":"$-\\frac{5}{3}$","text_en":"$-\\frac{5}{3}$"}]$json$::jsonb, 'B',
    'मूलों का योग $= -b / a$ होता है; $b = -12$ का ऋण चिह्न ध्यान रखें।', 'Sum of roots $= -b / a$; watch the minus sign of $b = -12$.',
    '$\alpha + \beta = -\frac{b}{a} = -\frac{-12}{3} = +4$।', '$\alpha + \beta = -\frac{b}{a} = -\frac{-12}{3} = +4$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000000-0020-4000-8000-000000000006', 'bseb-10-math', 'bseb-10-math-ch4', 'Factorisation', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2022',
    'समीकरण $6x^2 - x - 2 = 0$ के दोनों मूल क्या हैं?',
    'What are the two roots of $6x^2 - x - 2 = 0$?',
    $json$[{"key":"A","text_hi":"$\\frac{2}{3}$ और $-\\frac{1}{2}$","text_en":"$\\frac{2}{3}$ and $-\\frac{1}{2}$"},{"key":"B","text_hi":"$-\\frac{2}{3}$ और $\\frac{1}{2}$","text_en":"$-\\frac{2}{3}$ and $\\frac{1}{2}$"},{"key":"C","text_hi":"$\\frac{3}{2}$ और $-2$","text_en":"$\\frac{3}{2}$ and $-2$"},{"key":"D","text_hi":"$\\frac{1}{3}$ और $-2$","text_en":"$\\frac{1}{3}$ and $-2$"}]$json$::jsonb, 'A',
    '$ac = -12$, मध्य पद $-x$ को $-4x + 3x$ में तोड़ें।', '$ac = -12$; split $-x$ as $-4x + 3x$.',
    '$6x^2 - 4x + 3x - 2 = 0 \Rightarrow 2x(3x-2) + 1(3x-2) = 0 \Rightarrow (3x-2)(2x+1) = 0 \Rightarrow x = \frac{2}{3}, -\frac{1}{2}$।', '$6x^2 - 4x + 3x - 2 = 0 \Rightarrow (3x-2)(2x+1) = 0 \Rightarrow x = \frac{2}{3}, -\frac{1}{2}$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000000-0020-4000-8000-000000000007', 'bseb-10-math', 'bseb-10-math-ch4', 'Equal Roots 2M', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2023',
    'समीकरण $2x^2 + kx + 3 = 0$ में $k$ का ऐसा मान ज्ञात करें जिसके लिए समीकरण के दो बराबर मूल हों।',
    'Find the values of $k$ for which the quadratic equation $2x^2 + kx + 3 = 0$ has two equal roots.',
    NULL, NULL,
    '$a=2, b=k, c=3$ लेकर $D = b^2 - 4ac = 0$ हल करें।', 'Put $a=2, b=k, c=3$ into $D = b^2 - 4ac = 0$.',
    NULL, NULL,
    'दिए गए समीकरण $2x^2 + kx + 3 = 0$ की तुलना $ax^2 + bx + c = 0$ से करने पर:
$a = 2,\; b = k,\; c = 3$

चूँकि दोनों मूल बराबर हैं, अतः विविक्तकर $D = 0$:
$$b^2 - 4ac = 0 \implies k^2 - 4(2)(3) = 0$$
$$k^2 - 24 = 0 \implies k^2 = 24 \implies k = \pm\sqrt{24} = \pm 2\sqrt{6}$$', 'Comparing $2x^2 + kx + 3 = 0$ with $ax^2 + bx + c = 0$: $a = 2, b = k, c = 3$.
For two equal roots, $D = 0$:
$$k^2 - 4(2)(3) = 0 \implies k^2 = 24 \implies k = \pm 2\sqrt{6}$$',
    $json$[{"cue_hi":"समान मूल ⇒ D = b² - 4ac = 0","cue_en":"Equal roots => D = b^2 - 4ac = 0"},{"cue_hi":"उत्तर में ± दोनों चिह्न लिखें (±2√6)","cue_en":"Include ± sign in square root (±2sqrt(6))"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"a = 2, b = k, c = 3 पहचानना व बराबर मूलों की शर्त D = b² - 4ac = 0 लिखना","criterion_en":"Identifies a=2, b=k, c=3 and writes D = b^2 - 4ac = 0"},{"step_no":2,"marks":1,"criterion_hi":"k² = 24 हल कर सही उत्तर k = ±2√6 लिखना","criterion_en":"Solves k^2 = 24 accurately to obtain k = ±2sqrt(6)"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000000-0020-4000-8000-000000000008', 'bseb-10-math', 'bseb-10-math-ch4', 'Train Speed Word Problem 5M', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2024',
    'एक रेलगाड़ी एकसमान चाल से $360\text{ km}$ की दूरी तय करती है। यदि यह चाल $5\text{ km/h}$ अधिक होती, तो वह उसी यात्रा में $1$ घंटा कम समय लेती। रेलगाड़ी की चाल ज्ञात करें।',
    'A train travels $360\text{ km}$ at a uniform speed. If the speed had been $5\text{ km/h}$ more, it would have taken $1\text{ hour}$ less for the same journey. Find the speed of the train.',
    NULL, NULL,
    'माना चाल $= x\text{ km/h}$। तब $\frac{360}{x} - \frac{360}{x+5} = 1$।', 'Let speed $= x\text{ km/h}$. Form $\frac{360}{x} - \frac{360}{x+5} = 1$.',
    NULL, NULL,
    'माना रेलगाड़ी की सामान्य चाल $= x\text{ km/h}$।
- सामान्य समय $t_1 = \frac{360}{x}$ घंटे
- चाल $5\text{ km/h}$ बढ़ाने पर नई चाल $= (x + 5)\text{ km/h}$, नया समय $t_2 = \frac{360}{x + 5}$ घंटे

**प्रश्नानुसार:**
$$\frac{360}{x} - \frac{360}{x+5} = 1$$
$$360\left[\frac{(x+5) - x}{x(x+5)}\right] = 1 \implies \frac{1800}{x^2 + 5x} = 1$$
$$x^2 + 5x - 1800 = 0$$

**गुणनखंड द्वारा हल ($45 \times 40 = 1800$ तथा $45 - 40 = 5$):**
$$x^2 + 45x - 40x - 1800 = 0 \implies (x + 45)(x - 40) = 0$$
अतः $x = -45$ या $x = 40$।
चूँकि चाल ऋणात्मक नहीं हो सकती, अतः $x = -45$ अमान्य है।

**उत्तर:** रेलगाड़ी की चाल **$40\text{ km/h}$** है।', 'Let the uniform speed of the train be $x\text{ km/h}$.
- Usual time $= \frac{360}{x}$ hours; faster time $= \frac{360}{x+5}$ hours.

**According to the problem:**
$$\frac{360}{x} - \frac{360}{x+5} = 1 \implies \frac{360 \times 5}{x(x+5)} = 1 \implies x^2 + 5x - 1800 = 0$$

**Factorising ($45 \times 40 = 1800$ and $45 - 40 = 5$):**
$$(x + 45)(x - 40) = 0 \implies x = -45 \text{ or } x = 40$$
Since speed cannot be negative, reject $x = -45$.

**Answer:** Speed of the train is **$40\text{ km/h}$**.',
    $json$[{"cue_hi":"समय = दूरी / चाल","cue_en":"Time = Distance / Speed"},{"cue_hi":"1800 = 45 × 40 (अंतर = 5)","cue_en":"1800 = 45 x 40 (diff = 5)"},{"cue_hi":"ऋणात्मक चाल अमान्य लिखें","cue_en":"Reject negative speed explicitly"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"चर x मानकर दोनों समय व्यंजक लिखना","criterion_en":"Defines x and writes both time expressions"},{"step_no":2,"marks":1.5,"criterion_hi":"द्विघात समीकरण x² + 5x - 1800 = 0 बनाना","criterion_en":"Derives x^2 + 5x - 1800 = 0 accurately"},{"step_no":3,"marks":1.5,"criterion_hi":"गुणनखंड या सूत्र से x = 40, -45 निकालना","criterion_en":"Solves roots x = 40 and x = -45"},{"step_no":4,"marks":1,"criterion_hi":"ऋणात्मक मान अस्वीकार कर अंतिम उत्तर 40 km/h लिखना","criterion_en":"Rejects negative root and states 40 km/h with units"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000000-0020-4000-8000-000000000009', 'bseb-10-math', 'bseb-10-math-ch4', 'Parabola Roots Diagram', 'PRACTICE', 'DIAGRAM_LABEL', 'BOARD', 'BSEB 2024',
    'द्विघात समीकरण $y = x^2 - 5x + 6$ के ग्राफ़ पर बिंदु (1), (2) और (3) को पहचानें:',
    'Identify the labeled points (1), (2), and (3) on the parabola graph of $y = x^2 - 5x + 6$:',
    NULL, NULL,
    'जहाँ वक्र X-अक्ष को काटता है वे दोनों मूल (Roots) हैं और सबसे निचला बिंदु शीर्ष (Vertex) है।', 'Where the curve crosses the X-axis are its roots, and its lowest turning point is the vertex.',
    'परवलय X-अक्ष को $x = 2$ और $x = 3$ पर काटता है (दो वास्तविक मूल) और $x = 2.5$ पर न्यूनतम बिंदु (शीर्ष) है।', 'The parabola crosses the X-axis at roots $x = 2$ and $x = 3$, with its vertex at $x = 2.5$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "DIAGRAM_LABEL",
  "instruction_hi": "ग्राफ़ के बिंदु (1), (2) और (3) का सही नाम चुनें",
  "instruction_en": "Choose the right label for points (1), (2), and (3)",
  "diagram": {
    "type": "SVG_DIAGRAM",
    "title_hi": "परवलय के मुख्य बिंदु पहचानें",
    "title_en": "Identify Key Features of the Parabola",
    "caption_hi": "y = x² − 5x + 6 का आलेख",
    "caption_en": "Graph of y = x^2 - 5x + 6",
    "viewBox": "0 0 560 240",
    "elements": [
      {
        "kind": "arrow",
        "x1": 50,
        "y1": 170,
        "x2": 510,
        "y2": 170,
        "stroke": "#334155",
        "strokeWidth": 2
      },
      {
        "kind": "arrow",
        "x1": 120,
        "y1": 225,
        "x2": 120,
        "y2": 20,
        "stroke": "#334155",
        "strokeWidth": 2
      },
      {
        "kind": "path",
        "d": "M 180 30 Q 320 345 460 30",
        "fill": "none",
        "stroke": "#1E3A8A",
        "strokeWidth": 3.5
      },
      {
        "kind": "circle",
        "cx": 265,
        "cy": 170,
        "r": 7,
        "fill": "#059669"
      },
      {
        "kind": "circle",
        "cx": 375,
        "cy": 170,
        "r": 7,
        "fill": "#059669"
      },
      {
        "kind": "circle",
        "cx": 320,
        "cy": 188,
        "r": 7,
        "fill": "#D97706"
      },
      {
        "kind": "label",
        "x": 250,
        "y": 154,
        "text_hi": "(1)",
        "text_en": "(1)",
        "fill": "#059669",
        "fontSize": 15,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "label",
        "x": 390,
        "y": 154,
        "text_hi": "(2)",
        "text_en": "(2)",
        "fill": "#059669",
        "fontSize": 15,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "label",
        "x": 320,
        "y": 212,
        "text_hi": "(3)",
        "text_en": "(3)",
        "fill": "#D97706",
        "fontSize": 15,
        "anchor": "middle",
        "bold": true
      }
    ]
  },
  "hotspots": [
    {
      "id": "m1",
      "x": 265,
      "y": 170,
      "label_code": "1",
      "answer_hi": "पहला मूल (x = 2)",
      "answer_en": "First Root (x = 2)",
      "options_hi": [
        "पहला मूल (x = 2)",
        "दूसरा मूल (x = 3)",
        "शीर्ष (Vertex)"
      ],
      "options_en": [
        "First Root (x = 2)",
        "Second Root (x = 3)",
        "Vertex"
      ]
    },
    {
      "id": "m2",
      "x": 375,
      "y": 170,
      "label_code": "2",
      "answer_hi": "दूसरा मूल (x = 3)",
      "answer_en": "Second Root (x = 3)",
      "options_hi": [
        "पहला मूल (x = 2)",
        "दूसरा मूल (x = 3)",
        "शीर्ष (Vertex)"
      ],
      "options_en": [
        "First Root (x = 2)",
        "Second Root (x = 3)",
        "Vertex"
      ]
    },
    {
      "id": "m3",
      "x": 320,
      "y": 188,
      "label_code": "3",
      "answer_hi": "शीर्ष (Vertex)",
      "answer_en": "Vertex",
      "options_hi": [
        "पहला मूल (x = 2)",
        "दूसरा मूल (x = 3)",
        "शीर्ष (Vertex)"
      ],
      "options_en": [
        "First Root (x = 2)",
        "Second Root (x = 3)",
        "Vertex"
      ]
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000020-0004-4000-8000-000000000010', 'bseb-10-math', 'bseb-10-math-ch4', 'Nature of Roots & Equation Formation', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2023',
    'यदि किसी द्विघात समीकरण के दो मूल α और β दिए हों तो समीकरण कैसे बनाएँगे?',
    'How do you construct a quadratic equation given its two roots alpha and beta?',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "मूल α और β से द्विघात समीकरण बनाने का सूत्र तथा वास्तविक मूलों के अस्तित्व की शर्त लिखें।",
  "front_en": "Write the formula to form a quadratic equation from roots alpha, beta and the condition for real roots.",
  "back_hi": "समीकरण: x² − (α + β)x + αβ = 0। वास्तविक मूलों के अस्तित्व की शर्त: D = b² − 4ac ≥ 0।",
  "back_en": "Equation: x^2 - (alpha + beta)x + alpha*beta = 0. Real roots exist iff D = b^2 - 4ac >= 0.",
  "mnemonic_hi": "x² माइनस योग x प्लस गुणनफल = 0!",
  "mnemonic_en": "x^2 minus Sum times x plus Product = 0!",
  "formula_latex": "x^2 - (\\alpha + \\beta)x + \\alpha\\beta = 0"
}$json$::jsonb,
    true
  ),
  (
    '10000020-0004-4000-8000-000000000011', 'bseb-10-math', 'bseb-10-math-ch4', 'Discriminant Formula', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB 2022',
    'द्विघात समीकरण के बराबर मूलों की शर्त को सही क्रम में सजाएँ:',
    'Arrange the tokens to form the condition for equal roots of a quadratic equation:',
    NULL, NULL,
    'विविक्तकर D का मान शून्य के बराबर रखें।', 'Set the discriminant b^2 - 4ac equal to zero.',
    'बराबर मूलों के लिए D = b² − 4ac = 0 होता है।', 'For equal roots, D = b^2 - 4ac = 0.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "समान मूलों की शर्त बनाने के लिए प्रतीकों को सही क्रम में जोड़ें",
  "prompt_en": "Order the symbols to state the equal-roots discriminant condition",
  "grammar_formula": "D = b² − 4ac = 0",
  "tokens": [
    "D",
    "=",
    "b²",
    "−",
    "4ac",
    "=",
    "0"
  ],
  "distractors": [
    "+",
    "2ac",
    "<"
  ],
  "correct_sentence": "D = b² − 4ac = 0",
  "pronunciation_hi": "डी ब-रा-बर बी स्क्-वैयर मा-इ-नस चार ए सी ब-रा-बर शून-य"
}$json$::jsonb,
    true
  ),
  (
    '10000020-0004-4000-8000-000000000012', 'bseb-10-math', 'bseb-10-math-ch4', 'Equal Roots Trap', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2024',
    'एक छात्र ने समीकरण $kx(x - 2) + 6 = 0$ के बराबर मूलों के लिए $4k(k - 6) = 0$ हल कर $k = 0$ और $k = 6$ दोनों लिख दिए। बोर्ड परीक्षक की दृष्टि से सही निष्कर्ष चुनें:',
    'A student solved $4k(k - 6) = 0$ for equal roots of $kx(x - 2) + 6 = 0$ and wrote both $k = 0$ and $k = 6$. Choose the mathematically valid board conclusion:',
    NULL, NULL,
    'द्विघात समीकरण की पहली शर्त $a \neq 0$ की जाँच करें!', 'Check the fundamental quadratic requirement $a \neq 0$!',
    'यहाँ $a = k$ है। यदि $k = 0$ रखें तो $0 \cdot x^2 - 0 + 6 = 0 \implies 6 = 0$ जो असंभव है। अतः केवल $k = 6$ मान्य है।', 'Here $a = k$. Putting $k = 0$ destroys the $x^2$ term (giving $6 = 0$). Hence ONLY $k = 6$ is valid.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "PICTURE_GRAMMAR",
  "scene_title_hi": "द्विघात समीकरण परीक्षक जाँच प्रयोगशाला",
  "scene_title_en": "Quadratic Equation Examiner Audit Lab",
  "prompt_hi": "kx(x − 2) + 6 = 0 के दो बराबर मूलों के लिए k का कौन-सा निष्कर्ष पूर्ण अंक दिलाएगा?",
  "prompt_en": "Which conclusion for equal roots of kx(x - 2) + 6 = 0 earns full board credit?",
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "k = 0 और k = 6 दोनों मान्य हैं",
      "label_en": "Both k = 0 and k = 6 are valid"
    },
    {
      "id": "c2",
      "icon": "PenTool",
      "label_hi": "केवल k = 0 मान्य है",
      "label_en": "Only k = 0 is valid"
    },
    {
      "id": "c3",
      "icon": "Search",
      "label_hi": "k = ±6 दोनों मान्य हैं",
      "label_en": "Both k = +6 and k = -6 are valid"
    },
    {
      "id": "c4",
      "icon": "Sigma",
      "label_hi": "केवल k = 6 मान्य है (क्योंकि a = k ≠ 0 अनिवार्य है)",
      "label_en": "Only k = 6 is valid (since a = k ≠ 0 is mandatory)"
    }
  ],
  "correct_choice_id": "c4"
}$json$::jsonb,
    true
  ),
  (
    '10000020-0004-4000-8000-000000000013', 'bseb-10-math', 'bseb-10-math-ch4', 'Quadratic Identification', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'निम्नलिखित में से कौन एक द्विघात समीकरण **है**?',
    'Which of the following **is** a quadratic equation?',
    $json$[{"key":"A","text_hi":"$(x + 1)^2 = 2(x - 3)$","text_en":"$(x + 1)^2 = 2(x - 3)$"},{"key":"B","text_hi":"$(x + 2)^2 = x^2 + 3x + 1$","text_en":"$(x + 2)^2 = x^2 + 3x + 1$"},{"key":"C","text_hi":"$x^3 - x^2 = x^2 + 3x - 1$","text_en":"$x^3 - x^2 = x^2 + 3x - 1$"},{"key":"D","text_hi":"$x + \\frac{1}{x} = x^2$","text_en":"$x + \\frac{1}{x} = x^2$"}]$json$::jsonb, 'A',
    'कोष्ठक खोलकर सरल करें — द्विघात समीकरण में चर की अधिकतम घात ठीक $2$ होनी चाहिए।', 'Expand each option carefully to check which leaves degree exactly $2$.',
    '$(x+1)^2 = 2(x-3) \implies x^2 + 2x + 1 = 2x - 6 \implies x^2 + 7 = 0$ (घात $2$, शुद्ध द्विघात समीकरण!)।', '$(x+1)^2 = 2(x-3)$ simplifies to $x^2 + 7 = 0$, a clean quadratic equation.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0004-4000-8000-000000000014', 'bseb-10-math', 'bseb-10-math-ch4', 'Product of Roots', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    'द्विघात समीकरण $4x^2 + 4x + 1 = 0$ के मूलों की प्रकृति कैसी होगी?',
    'What is the nature of the roots of $4x^2 + 4x + 1 = 0$?',
    $json$[{"key":"A","text_hi":"वास्तविक और असमान","text_en":"Real and distinct"},{"key":"B","text_hi":"वास्तविक और बराबर","text_en":"Real and equal"},{"key":"C","text_hi":"कोई वास्तविक मूल नहीं","text_en":"No real roots"},{"key":"D","text_hi":"अपरिमेय मूल","text_en":"Irrational roots"}]$json$::jsonb, 'B',
    '$D = b^2 - 4ac = 4^2 - 4(4)(1)$ निकालें।', 'Compute $D = 4^2 - 4(4)(1)$.',
    '$D = 16 - 16 = 0$, अतः समीकरण के दो वास्तविक और बराबर मूल ($x = -\frac{1}{2}, -\frac{1}{2}$) हैं।', '$D = 16 - 16 = 0$, meaning two real and equal roots ($x = -\frac{1}{2}, -\frac{1}{2}$).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0004-4000-8000-000000000015', 'bseb-10-math', 'bseb-10-math-ch4', 'Radical Discriminant', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2023',
    'समीकरण $3\sqrt{3}x^2 + 10x + \sqrt{3} = 0$ का विविक्तकर क्या होगा?',
    'What is the discriminant of $3\sqrt{3}x^2 + 10x + \sqrt{3} = 0$?',
    $json$[{"key":"A","text_hi":"$36$","text_en":"$36$"},{"key":"B","text_hi":"$100$","text_en":"$100$"},{"key":"C","text_hi":"$64$","text_en":"$64$"},{"key":"D","text_hi":"$48$","text_en":"$48$"}]$json$::jsonb, 'C',
    '$a = 3\sqrt{3}, b = 10, c = \sqrt{3}$; याद रखें $\sqrt{3} \times \sqrt{3} = 3$।', 'Use $a = 3\sqrt{3}, b = 10, c = \sqrt{3}$ with $\sqrt{3} \times \sqrt{3} = 3$.',
    '$D = 10^2 - 4(3\sqrt{3})(\sqrt{3}) = 100 - 4(9) = 100 - 36 = 64$।', '$D = 100 - 4(3 \times 3) = 100 - 36 = 64$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0004-4000-8000-000000000016', 'bseb-10-math', 'bseb-10-math-ch4', 'Swapped Coefficient Discriminant', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    'यदि द्विघात समीकरण $bx^2 + ax + c = 0$ के दोनों मूल बराबर हों, तो निम्नलिखित में से कौन सत्य है?',
    'If $bx^2 + ax + c = 0$ has two equal roots, which relation holds?',
    $json$[{"key":"A","text_hi":"$b^2 = 4ac$","text_en":"$b^2 = 4ac$"},{"key":"B","text_hi":"$c^2 = 4ab$","text_en":"$c^2 = 4ab$"},{"key":"C","text_hi":"$a^2 + 4bc = 0$","text_en":"$a^2 + 4bc = 0$"},{"key":"D","text_hi":"$a^2 = 4bc$","text_en":"$a^2 = 4bc$"}]$json$::jsonb, 'D',
    'सावधान! यहाँ $x^2$ का गुणांक $b$ और $x$ का गुणांक $a$ है!', 'Watch out! Here coefficient of $x^2$ is $b$ and coefficient of $x$ is $a$!',
    'बराबर मूलों के लिए $(x\text{-coeff})^2 - 4(x^2\text{-coeff})(\text{const}) = 0 \implies a^2 - 4bc = 0 \implies a^2 = 4bc$।', 'Setting discriminant to zero gives $a^2 - 4bc = 0 \implies a^2 = 4bc$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0004-4000-8000-000000000017', 'bseb-10-math', 'bseb-10-math-ch4', 'Given Root Finding k', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2022',
    'यदि द्विघात समीकरण $x^2 + kx - 12 = 0$ का एक मूल $3$ हो, तो $k$ का मान क्या होगा?',
    'If one root of $x^2 + kx - 12 = 0$ is $3$, what is the value of $k$?',
    $json$[{"key":"A","text_hi":"$1$","text_en":"$1$"},{"key":"B","text_hi":"$-1$","text_en":"$-1$"},{"key":"C","text_hi":"$4$","text_en":"$4$"},{"key":"D","text_hi":"$-4$","text_en":"$-4$"}]$json$::jsonb, 'A',
    'मूल समीकरण को संतुष्ट करता है — $x = 3$ रख दें!', 'Substitute $x = 3$ into the equation and solve for $k$.',
    '$3^2 + 3k - 12 = 0 \implies 9 + 3k - 12 = 0 \implies 3k = 3 \implies k = 1$।', '$9 + 3k - 12 = 0 \implies 3k = 3 \implies k = 1$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0004-4000-8000-000000000018', 'bseb-10-math', 'bseb-10-math-ch4', 'Real Roots Inequality', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2025',
    '$k$ के किन मानों के लिए द्विघात समीकरण $x^2 + 4x + k = 0$ के मूल वास्तविक और भिन्न होंगे?',
    'For what values of $k$ does $x^2 + 4x + k = 0$ have two real and distinct roots?',
    $json$[{"key":"A","text_hi":"$k > 4$","text_en":"$k > 4$"},{"key":"B","text_hi":"$k = 4$","text_en":"$k = 4$"},{"key":"C","text_hi":"$k \\ge 4$","text_en":"$k \\ge 4$"},{"key":"D","text_hi":"$k < 4$","text_en":"$k < 4$"}]$json$::jsonb, 'D',
    'वास्तविक व भिन्न मूलों के लिए $D > 0 \implies 4^2 - 4(1)(k) > 0$।', 'Real and distinct roots require $D > 0 \implies 16 - 4k > 0$.',
    '$16 - 4k > 0 \implies 16 > 4k \implies k < 4$।', '$16 - 4k > 0 \implies 4k < 16 \implies k < 4$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0004-4000-8000-000000000019', 'bseb-10-math', 'bseb-10-math-ch4', 'Equation from Roots', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2024',
    'वह द्विघात समीकरण क्या होगा जिसके दो मूल $4$ और $-2$ हैं?',
    'What is the quadratic equation whose roots are $4$ and $-2$?',
    $json$[{"key":"A","text_hi":"$x^2 + 2x - 8 = 0$","text_en":"$x^2 + 2x - 8 = 0$"},{"key":"B","text_hi":"$x^2 - 2x + 8 = 0$","text_en":"$x^2 - 2x + 8 = 0$"},{"key":"C","text_hi":"$x^2 - 2x - 8 = 0$","text_en":"$x^2 - 2x - 8 = 0$"},{"key":"D","text_hi":"$x^2 + 2x + 8 = 0$","text_en":"$x^2 + 2x + 8 = 0$"}]$json$::jsonb, 'C',
    'योग $= 4 + (-2) = 2$, गुणनफल $= 4 \times (-2) = -8$ को $x^2 - Sx + P = 0$ में रखें।', 'Plug sum $= 2$ and product $= -8$ into $x^2 - Sx + P = 0$.',
    '$x^2 - (2)x + (-8) = 0 \implies x^2 - 2x - 8 = 0$।', '$x^2 - 2x - 8 = 0$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0004-4000-8000-000000000020', 'bseb-10-math', 'bseb-10-math-ch4', 'Equal Roots Both Signs', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2025',
    'यदि द्विघात समीकरण $9x^2 + 6kx + 4 = 0$ के मूल समान हों, तो $k$ का मान क्या होगा?',
    'If the roots of $9x^2 + 6kx + 4 = 0$ are equal, what are the values of $k$?',
    $json$[{"key":"A","text_hi":"केवल $2$","text_en":"Only $2$"},{"key":"B","text_hi":"$\\pm 4$","text_en":"$\\pm 4$"},{"key":"C","text_hi":"$\\pm 3$","text_en":"$\\pm 3$"},{"key":"D","text_hi":"$\\pm 2$","text_en":"$\\pm 2$"}]$json$::jsonb, 'D',
    '$D = (6k)^2 - 4(9)(4) = 0$ हल करें और $\pm$ दोनों चिह्न लें!', 'Solve $36k^2 - 144 = 0$ keeping both $\pm$ signs.',
    '$36k^2 - 144 = 0 \implies k^2 = 4 \implies k = \pm 2$।', '$36k^2 = 144 \implies k^2 = 4 \implies k = \pm 2$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  )
ON CONFLICT (id) DO UPDATE SET
  subject_id          = EXCLUDED.subject_id,
  chapter_id          = EXCLUDED.chapter_id,
  topic_tag           = EXCLUDED.topic_tag,
  bank_pool           = EXCLUDED.bank_pool,
  question_type       = EXCLUDED.question_type,
  difficulty_tier     = EXCLUDED.difficulty_tier,
  exam_year_tag       = EXCLUDED.exam_year_tag,
  q_hi                = EXCLUDED.q_hi,
  q_en                = EXCLUDED.q_en,
  options_json        = EXCLUDED.options_json,
  correct_option      = EXCLUDED.correct_option,
  clue_hi             = EXCLUDED.clue_hi,
  clue_en             = EXCLUDED.clue_en,
  explanation_hi      = EXCLUDED.explanation_hi,
  explanation_en      = EXCLUDED.explanation_en,
  model_answer_hi     = EXCLUDED.model_answer_hi,
  model_answer_en     = EXCLUDED.model_answer_en,
  memory_cues_json    = EXCLUDED.memory_cues_json,
  marking_scheme_json = EXCLUDED.marking_scheme_json,
  visual_asset_json   = EXCLUDED.visual_asset_json,
  is_published        = EXCLUDED.is_published;

-- #############################################################################
-- CHAPTER 5: BSEB-10-MATH-CH5 — Arithmetic Progressions
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-math-ch5',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: समांतर श्रेढ़ियाँ (Arithmetic Progressions)",
  "title_en": "30-Second Mindmap: Arithmetic Progressions (AP)",
  "read_time_seconds": 30,
  "central_node": {
    "id": "math5-root",
    "label_hi": "समांतर श्रेढ़ी (A.P.)",
    "label_en": "Arithmetic Progression (A.P.)",
    "subtitle_hi": "a, a+d, a+2d, ... · BSEB भार: 8 अंक",
    "subtitle_en": "a, a+d, a+2d, ... · BSEB Weightage: 8 Marks"
  },
  "branches": [
    {
      "id": "math5-b1",
      "label_hi": "1. सार्व अंतर (Common Difference d)",
      "label_en": "1. Common Difference (d)",
      "color": "#1E3A8A",
      "formula_latex": "d = a_{k+1} - a_k",
      "children": [
        {
          "id": "math5-b1a",
          "label_hi": "d धनात्मक (+), ऋणात्मक (−) या शून्य (0) हो सकता है",
          "label_en": "d can be positive (+), negative (-), or zero (0)"
        },
        {
          "id": "math5-b1b",
          "label_hi": "यदि a, b, c समांतर श्रेढ़ी में हों ⇒ 2b = a + c",
          "label_en": "If a, b, c are in AP => 2b = a + c"
        }
      ]
    },
    {
      "id": "math5-b2",
      "label_hi": "2. nवाँ पद (General Term)",
      "label_en": "2. nth Term Formula",
      "color": "#047857",
      "formula_latex": "a_n = a + (n - 1)d",
      "children": [
        {
          "id": "math5-b2a",
          "label_hi": "अंत से nवाँ पद = l − (n − 1)d (जहाँ l अंतिम पद है)",
          "label_en": "nth term from end = l - (n - 1)d"
        },
        {
          "id": "math5-b2b",
          "label_hi": "पदों की संख्या n सदैव धनात्मक पूर्णांक (1, 2, 3...) होती है",
          "label_en": "Number of terms n is always a positive integer"
        }
      ]
    },
    {
      "id": "math5-b3",
      "label_hi": "3. प्रथम n पदों का योगफल (Sn)",
      "label_en": "3. Sum of First n Terms (Sn)",
      "color": "#B45309",
      "formula_latex": "S_n = \\frac{n}{2}[2a + (n - 1)d]",
      "children": [
        {
          "id": "math5-b3a",
          "label_hi": "अंतिम पद l ज्ञात होने पर: Sn = (n/2)(a + l)",
          "label_en": "When last term l is known: Sn = (n/2)(a + l)"
        },
        {
          "id": "math5-b3b",
          "label_hi": "प्रथम n प्राकृत संख्याओं का योग = n(n + 1)/2",
          "label_en": "Sum of first n natural numbers = n(n + 1)/2"
        }
      ]
    },
    {
      "id": "math5-b4",
      "label_hi": "4. स्मार्ट बोर्ड ट्रिक्स",
      "label_en": "4. Smart Board Tricks",
      "color": "#B91C1C",
      "formula_latex": "a_n = S_n - S_{n-1}",
      "children": [
        {
          "id": "math5-b4a",
          "label_hi": "तीन संख्याएँ AP में मानें: (a − d), a, (a + d)",
          "label_en": "Choose 3 terms in AP as (a - d), a, (a + d)"
        },
        {
          "id": "math5-b4b",
          "label_hi": "यदि an = pn + q हो, तो सार्व अंतर d = p (n का गुणांक!)",
          "label_en": "If an = pn + q, common difference d = p directly!"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "math5-sec1",
    "order": 1,
    "heading_hi": "1. समांतर श्रेढ़ी (A.P.) क्या है? — सीढ़ी और गुल्लक से सहज समझ",
    "heading_en": "1. What is an Arithmetic Progression? — Staircase & Piggy-Bank Intuition",
    "analogy_hi": "मान लीजिए आपने छठ पर्व से पहले अपनी गुल्लक में पहले दिन ₹$10$ डाले और उसके बाद हर दिन पिछले दिन से ठीक ₹$5$ अधिक डालते गए ($10, 15, 20, 25, \\dots$)! या फिर अपने स्कूल की सीढ़ी के हर पायदान की ऊँचाई देखिए — हर अगला कदम ठीक एक **नियत अंतर ($d$)** से ऊपर उठता है! संख्याओं की ऐसी ही नियमित सीढ़ी को **समांतर श्रेढ़ी (A.P.)** कहते हैं।",
    "analogy_en": "Imagine dropping ₹$10$ into your piggy bank on Day 1 and increasing your deposit by a fixed ₹$5$ every day ($10, 15, 20, 25, \\dots$), or climbing evenly spaced stairs where every step rises by the exact same height **$d$** — that uniform ladder of numbers is an **Arithmetic Progression (A.P.)**!",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "समांतर श्रेढ़ी की सीढ़ी: a = 10, d = +5 का दृश्य रूप",
      "title_en": "AP Staircase Visualization: First Term a = 10, Common Difference d = +5",
      "caption_hi": "हर अगले पद पर पहुँचने के लिए ठीक एक ही सार्व अंतर d = +5 जोड़ा जाता है; nवें पद पर (n − 1) छलाँगें लगती हैं!",
      "caption_en": "Each step adds the exact same common difference d = +5; reaching term a_n takes (n - 1) jumps!",
      "viewBox": "0 0 640 240",
      "elements": [
        {
          "kind": "rect",
          "x": 40,
          "y": 155,
          "width": 95,
          "height": 55,
          "rx": 6,
          "fill": "#EFF6FF",
          "stroke": "#1E3A8A",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 87,
          "y": 178,
          "text_hi": "a1 = 10",
          "text_en": "a1 = 10",
          "fill": "#1E3A8A",
          "fontSize": 14,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 87,
          "y": 198,
          "text_hi": "a + 0d",
          "text_en": "a + 0d",
          "fill": "#475569",
          "fontSize": 11,
          "anchor": "middle",
          "bold": false
        },
        {
          "kind": "rect",
          "x": 165,
          "y": 120,
          "width": 95,
          "height": 90,
          "rx": 6,
          "fill": "#ECFDF5",
          "stroke": "#059669",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 212,
          "y": 152,
          "text_hi": "a2 = 15",
          "text_en": "a2 = 15",
          "fill": "#047857",
          "fontSize": 14,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 212,
          "y": 174,
          "text_hi": "a + 1d",
          "text_en": "a + 1d",
          "fill": "#475569",
          "fontSize": 11,
          "anchor": "middle",
          "bold": false
        },
        {
          "kind": "rect",
          "x": 290,
          "y": 85,
          "width": 95,
          "height": 125,
          "rx": 6,
          "fill": "#FFFBEB",
          "stroke": "#D97706",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 337,
          "y": 124,
          "text_hi": "a3 = 20",
          "text_en": "a3 = 20",
          "fill": "#B45309",
          "fontSize": 14,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 337,
          "y": 146,
          "text_hi": "a + 2d",
          "text_en": "a + 2d",
          "fill": "#475569",
          "fontSize": 11,
          "anchor": "middle",
          "bold": false
        },
        {
          "kind": "rect",
          "x": 415,
          "y": 50,
          "width": 95,
          "height": 160,
          "rx": 6,
          "fill": "#EFF6FF",
          "stroke": "#1E3A8A",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 462,
          "y": 98,
          "text_hi": "a4 = 25",
          "text_en": "a4 = 25",
          "fill": "#1E3A8A",
          "fontSize": 14,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 462,
          "y": 120,
          "text_hi": "a + 3d",
          "text_en": "a + 3d",
          "fill": "#475569",
          "fontSize": 11,
          "anchor": "middle",
          "bold": false
        },
        {
          "kind": "arrow",
          "x1": 110,
          "y1": 148,
          "x2": 162,
          "y2": 124,
          "stroke": "#D97706",
          "strokeWidth": 2.2
        },
        {
          "kind": "label",
          "x": 130,
          "y": 126,
          "text_hi": "+5",
          "text_en": "+5",
          "fill": "#B45309",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "arrow",
          "x1": 235,
          "y1": 113,
          "x2": 287,
          "y2": 89,
          "stroke": "#D97706",
          "strokeWidth": 2.2
        },
        {
          "kind": "label",
          "x": 255,
          "y": 91,
          "text_hi": "+5",
          "text_en": "+5",
          "fill": "#B45309",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "arrow",
          "x1": 360,
          "y1": 78,
          "x2": 412,
          "y2": 54,
          "stroke": "#D97706",
          "strokeWidth": 2.2
        },
        {
          "kind": "label",
          "x": 380,
          "y": 56,
          "text_hi": "+5",
          "text_en": "+5",
          "fill": "#B45309",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "rect",
          "x": 525,
          "y": 26,
          "width": 100,
          "height": 184,
          "rx": 8,
          "fill": "#FEF2F2",
          "stroke": "#DC2626",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 575,
          "y": 95,
          "text_hi": "nवाँ पद",
          "text_en": "nth Term",
          "fill": "#B91C1C",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 575,
          "y": 122,
          "text_hi": "a + (n−1)d",
          "text_en": "a + (n-1)d",
          "fill": "#0F172A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        }
      ]
    },
    "concept_md_hi": "### समांतर श्रेढ़ी की मानक परिभाषा\nसंख्याओं की ऐसी सूची जिसमें प्रत्येक पद (प्रथम पद को छोड़कर) अपने ठीक पहले वाले पद में एक निश्चित संख्या $d$ जोड़ने पर प्राप्त होता है, **समांतर श्रेढ़ी (A.P.)** कहलाती है।\n- **प्रथम पद:** $a$ (या $a_1$)\n- **सार्व अंतर (Common Difference):** $d = a_2 - a_1 = a_3 - a_2 = \\dots = a_{k+1} - a_k$\n- **व्यापक रूप:** $a,\\; a + d,\\; a + 2d,\\; a + 3d,\\; \\dots,\\; a + (n-1)d$\n\n### जाँचने का नियम: क्या दी गई सूची A.P. है?\nकम से कम दो क्रमागत अंतर निकालें: $a_2 - a_1$ और $a_3 - a_2$।\n- यदि $a_2 - a_1 = a_3 - a_2$, तो सूची A.P. है!\n- **करणी (Root) वाला बिहार बोर्ड फेवरेट उदाहरण:** क्या $\\sqrt{2}, \\sqrt{8}, \\sqrt{18}, \\sqrt{32}, \\dots$ एक A.P. है?\n  - इन्हें सरल करें: $\\sqrt{2},\\; 2\\sqrt{2},\\; 3\\sqrt{2},\\; 4\\sqrt{2}, \\dots$\n  - अंतर: $2\\sqrt{2} - \\sqrt{2} = \\sqrt{2}$ और $3\\sqrt{2} - 2\\sqrt{2} = \\sqrt{2}$ (समान!) $\\implies$ **हाँ, यह A.P. है और $d = \\sqrt{2}$**!",
    "concept_md_en": "### Standard Definition of an A.P.\nAn Arithmetic Progression is a list of numbers in which each term (after the first) is obtained by adding a fixed number $d$ to the preceding term:\n$$a,\\; a + d,\\; a + 2d,\\; a + 3d,\\; \\dots,\\; a + (n-1)d$$\n- **First term:** $a$ | **Common difference:** $d = a_{k+1} - a_k$.\n- **Classic Radical Test:** Simplify $\\sqrt{2}, \\sqrt{8}, \\sqrt{18}, \\sqrt{32} \\rightarrow \\sqrt{2}, 2\\sqrt{2}, 3\\sqrt{2}, 4\\sqrt{2}$. Constant difference $d = \\sqrt{2} \\implies$ **Yes, it is an A.P.!**",
    "exam_tip_hi": "सार्व अंतर निकालते समय हमेशा **बाद वाले पद में से पहले वाला पद घटाएँ** ($d = a_2 - a_1$, कभी $a_1 - a_2$ न करें!) — घटती श्रेढ़ी में $d$ ऋणात्मक आता है!",
    "exam_tip_en": "Always compute $d = a_2 - a_1$ (second minus first, NEVER first minus second!) — decreasing A.P.s have negative $d$!",
    "glossary_terms": [
      {
        "term_hi": "सार्व अंतर (Common Difference)",
        "term_en": "Common Difference (d)",
        "pronunciation_hi": "सार्व अं-तर",
        "definition_hi": "समांतर श्रेढ़ी के किन्हीं दो क्रमागत पदों का नियत अंतर $d = a_{n+1} - a_n$, जो धनात्मक, ऋणात्मक या शून्य हो सकता है।",
        "definition_en": "The fixed difference $d = a_{n+1} - a_n$ between consecutive terms of an AP (positive, negative, or zero)."
      },
      {
        "term_hi": "समांतर माध्य (Arithmetic Mean)",
        "term_en": "Arithmetic Mean",
        "pronunciation_hi": "स-मां-तर माध-य",
        "definition_hi": "यदि $a, b, c$ समांतर श्रेढ़ी में हों, तो मध्य पद $b = \\frac{a + c}{2}$ को $a$ और $c$ का समांतर माध्य कहते हैं।",
        "definition_en": "When $a, b, c$ are in AP, the middle term $b = \\frac{a+c}{2}$ is the arithmetic mean of $a$ and $c$."
      }
    ],
    "quick_check": {
      "q_hi": "समांतर श्रेढ़ी $10, 7, 4, \\dots$ का सार्व अंतर ($d$) क्या होगा?",
      "q_en": "What is the common difference ($d$) of the A.P. $10, 7, 4, \\dots$?",
      "answer_hi": "$d = 7 - 10 = -3$।",
      "answer_en": "$d = 7 - 10 = -3$."
    }
  },
  {
    "id": "math5-sec2",
    "order": 2,
    "heading_hi": "2. समांतर श्रेढ़ी के 5 महासूत्र — nवाँ पद, योगफल और स्मार्ट सर्वसमिकाएँ",
    "heading_en": "2. Five Master Formulas of A.P. — nth Term, Sum & Board Shortcuts",
    "analogy_hi": "महान गणितज्ञ कार्ल फ्रेडरिक गॉस ने केवल $10$ वर्ष की उम्र में $1 + 2 + 3 + \\dots + 100$ को जोड़े बनाकर ($1+100=101, 2+99=101$, ऐसे $50$ जोड़े $= 5050$) सेकंडों में जोड़ दिया था! वही जोड़ी-बनाने की तकनीक हमारा योगफल सूत्र $S_n = \\frac{n}{2}(a + l)$ है!",
    "analogy_en": "At age 10, Gauss summed $1 + 2 + \\dots + 100$ in seconds by pairing first and last terms ($50 \\times 101 = 5050$)! That exact pairing trick gives us the sum formula $S_n = \\frac{n}{2}(a + l)$!",
    "visual_diagram": {
      "type": "FORMULA_CARD",
      "title_hi": "समांतर श्रेढ़ी के 5 अनिवार्य बोर्ड सूत्र",
      "title_en": "5 Essential Board Formulas for Arithmetic Progressions",
      "formulas": [
        {
          "latex": "a_n = a + (n - 1)d",
          "meaning_hi": "प्रारंभ से nवाँ पद (व्यापक पद / General Term)",
          "meaning_en": "nth term from the beginning (General Term)",
          "example_hi": "a = 2, d = 5 के लिए a10 = 2 + 9(5) = 47",
          "example_en": "For a = 2, d = 5: a10 = 2 + 9(5) = 47"
        },
        {
          "latex": "a_{n\\text{ (end)}} = l - (n - 1)d",
          "meaning_hi": "अंतिम पद l से nवाँ पद (पीछे से गिनती करने का सीधा सूत्र)",
          "meaning_en": "nth term from the end when last term is l",
          "example_hi": "AP 3, 8, 13, ..., 253 में अंत से 20वाँ पद = 253 - 19(5) = 158",
          "example_en": "In 3, 8, 13, ..., 253: 20th term from end = 253 - 19(5) = 158"
        },
        {
          "latex": "S_n = \\frac{n}{2}\\big[2a + (n - 1)d\\big]",
          "meaning_hi": "प्रथम n पदों का योगफल (जब a, d और n ज्ञात हों)",
          "meaning_en": "Sum of first n terms given a, d, and n",
          "example_hi": "AP 2, 7, 12... के 10 पदों का योग = 5[4 + 45] = 245",
          "example_en": "Sum of 10 terms of 2, 7, 12... = 5[4 + 45] = 245"
        },
        {
          "latex": "S_n = \\frac{n}{2}(a + l)",
          "meaning_hi": "प्रथम पद a और अंतिम पद l ज्ञात होने पर तेज़ योगफल सूत्र",
          "meaning_en": "Fast sum formula when first term a and last term l are known",
          "example_hi": "1 से 50 तक योग = (50/2)(1 + 50) = 25 × 51 = 1275",
          "example_en": "Sum 1 to 50 = (50/2)(1 + 50) = 1275"
        },
        {
          "latex": "a_n = S_n - S_{n-1}, \\qquad S_{\\text{nat}} = \\frac{n(n+1)}{2}",
          "meaning_hi": "योगफल सूत्र Sn से nवाँ पद निकालना तथा प्रथम n प्राकृत संख्याओं का योग",
          "meaning_en": "Recovering an from Sn, and sum of first n natural numbers",
          "example_hi": "प्रथम n विषम संख्याओं का योग = n² (जैसे 1+3+5+7 = 16 = 4²)",
          "example_en": "Sum of first n odd numbers = n^2 (e.g. 1+3+5+7 = 16)"
        }
      ]
    },
    "concept_md_hi": "### महत्वपूर्ण संबंध: $S_n$ से $a_n$ कैसे निकालें?\nयदि किसी A.P. के प्रथम $n$ पदों का योगफल $S_n$ दिया हो (जैसे $S_n = 4n - n^2$), तो:\n- पहला पद $a_1 = S_1$\n- दो पदों का योग $S_2 = a_1 + a_2 \\implies a_2 = S_2 - S_1$\n- सार्व अंतर $d = a_2 - a_1$\n- व्यापक $n$वाँ पद $a_n = S_n - S_{n-1}$\n\n### यदि दो पद दिए हों (जैसे $a_3 = 5$ और $a_7 = 9$), तो $d$ निकालने का 2-सेकंड शॉर्टकट\n$$d = \\frac{a_p - a_q}{p - q} = \\frac{a_7 - a_3}{7 - 3} = \\frac{9 - 5}{4} = 1$$\nऔर फिर $a_3 = a + 2d \\implies 5 = a + 2(1) \\implies a = 3$!",
    "concept_md_en": "### Recovering Terms from $S_n$\nGiven $S_n$ (e.g., $S_n = 4n - n^2$): $a_1 = S_1$, $a_2 = S_2 - S_1$, $d = a_2 - a_1$, and in general $a_n = S_n - S_{n-1}$.\n\n### 2-Second Difference Shortcut\nGiven any two terms $a_p$ and $a_q$, immediately compute:\n$$d = \\frac{a_p - a_q}{p - q}$$",
    "exam_tip_hi": "यदि किसी प्रश्न में $a_n = 3n + 5$ जैसा रैखिक व्यंजक दिया हो, तो बिना $a_1, a_2$ निकाले तुरंत पहचान लें: **$n$ का गुणांक ($3$) ही सार्व अंतर $d$ है!**",
    "exam_tip_en": "Whenever $a_n = pn + q$ is linear in $n$, the coefficient of $n$ ($p$) is IMMEDIATELY the common difference $d$!",
    "glossary_terms": [
      {
        "term_hi": "व्यापक पद (General Term)",
        "term_en": "General Term",
        "pronunciation_hi": "व्या-पक पद",
        "definition_hi": "श्रेढ़ी का $n$वाँ पद $a_n = a + (n-1)d$, जिसमें $n$ का मान रखकर कोई भी पद निकाला जा सकता है।",
        "definition_en": "The $n$th term formula $a_n = a + (n-1)d$ generating every term of the AP."
      },
      {
        "term_hi": "परिमित समांतर श्रेढ़ी (Finite AP)",
        "term_en": "Finite AP",
        "pronunciation_hi": "प-रि-मित स-मां-तर श्रे-ढ़ी",
        "definition_hi": "ऐसी A.P. जिसमें पदों की संख्या सीमित हो और एक निश्चित अंतिम पद $l$ विद्यमान हो।",
        "definition_en": "An AP containing a finite number of terms with a definite last term $l$."
      }
    ],
    "quick_check": {
      "q_hi": "यदि किसी A.P. का $n$वाँ पद $a_n = 5 - 3n$ हो, तो इसका सार्व अंतर $d$ क्या होगा?",
      "q_en": "If the $n$th term of an AP is $a_n = 5 - 3n$, what is its common difference $d$?",
      "answer_hi": "$n$ का गुणांक **$-3$** है (जाँच: $a_1 = 2, a_2 = -1 \\implies d = -1 - 2 = -3$)।",
      "answer_en": "Coefficient of $n$ is **$-3$** (check: $a_1 = 2, a_2 = -1 \\implies d = -3$)."
    }
  },
  {
    "id": "math5-sec3",
    "order": 3,
    "heading_hi": "3. परीक्षा में कौन-सा सूत्र लगाएँ? — 4-चरणीय निर्णय फ्लोचार्ट",
    "heading_en": "3. Which A.P. Formula Should You Pick? — 4-Step Decision Flowchart",
    "analogy_hi": "A.P. के प्रश्नों में केवल पाँच खिलाड़ी होते हैं: **$a, d, n, a_n, S_n$**! सवाल पढ़ते ही जो मान दिए हैं उन्हें सूचीबद्ध कीजिए और सही सूत्र पर सीधा निशाना साधिए!",
    "analogy_en": "Every AP problem revolves around just five variables: **$a, d, n, a_n, S_n$**! List what is given first, and the exact formula reveals itself instantly.",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "समांतर श्रेढ़ी हल करने का स्मार्ट रणनीति फ्लोचार्ट",
      "title_en": "Smart Strategy Flowchart for Solving Any A.P. Problem",
      "direction": "TB",
      "steps": [
        {
          "id": "ap1",
          "label_hi": "चरण 1: प्रश्न से a, d, n, l (या an) और Sn के ज्ञात मान लिखें",
          "label_en": "Step 1: List known values among a, d, n, an (or l), and Sn",
          "accent": "indigo"
        },
        {
          "id": "ap2",
          "label_hi": "यदि कोई विशेष पद या पदों की संख्या (n) पूछी हो → an = a + (n−1)d लगाएँ",
          "label_en": "Need a specific term or count n? -> Use an = a + (n-1)d",
          "detail_hi": "यदि n भिन्न या ऋणात्मक आए ⇒ वह संख्या AP का पद नहीं है!",
          "detail_en": "If n is fractional or negative => that number is NOT a term of the AP!",
          "accent": "emerald"
        },
        {
          "id": "ap3",
          "label_hi": "यदि योगफल पूछा हो और अंतिम पद l ज्ञात हो → Sn = (n/2)(a + l)",
          "label_en": "Need sum and last term l is known? -> Use Sn = (n/2)(a + l)",
          "accent": "amber"
        },
        {
          "id": "ap4",
          "label_hi": "यदि l अज्ञात हो पर a, d, n ज्ञात हों → Sn = (n/2)[2a + (n−1)d]",
          "label_en": "Need sum without l (a, d, n known)? -> Use Sn = (n/2)[2a + (n-1)d]",
          "accent": "slate"
        }
      ],
      "edges": [
        {
          "from": "ap1",
          "to": "ap2"
        },
        {
          "from": "ap1",
          "to": "ap3"
        },
        {
          "from": "ap1",
          "to": "ap4"
        }
      ]
    },
    "concept_md_hi": "### \"क्या संख्या $K$ इस A.P. का कोई पद है?\" — जाँचने की सटीक विधि\n**उदाहरण:** क्या $301$ संख्याओं की सूची $5, 11, 17, 23, \\dots$ का कोई पद है?\n- यहाँ $a = 5, d = 6$। मान लें $a_n = 301$:\n$$5 + (n - 1)(6) = 301 \\implies 6(n - 1) = 296 \\implies n - 1 = \\frac{148}{3} \\implies n = \\frac{151}{3}$$\nचूँकि $n$ एक धनात्मक पूर्णांक **नहीं** है, अतः $301$ इस A.P. का कोई पद नहीं है!\n\n### \"कौन-सा पद पहला ऋणात्मक पद होगा?\" (Topper टाइप)\nघटती A.P. (जैसे $121, 117, 113, \\dots$ जहाँ $a = 121, d = -4$) के लिए शर्त **$a_n < 0$** रखें:\n$$121 + (n - 1)(-4) < 0 \\implies 125 - 4n < 0 \\implies n > 31.25 \\implies n = 32$$\nअतः **$32$वाँ पद** ($a_{32} = -3$) पहला ऋणात्मक पद है!",
    "concept_md_en": "### Checking Whether a Number Belongs to an A.P.\nSet $a_n = K$ and solve for $n$. If $n$ comes out to be a **positive integer**, then $K$ is the $n$th term; if fractional or negative, $K$ is NOT in the A.P.\n\n### Finding the First Negative Term (Topper Type)\nFor decreasing AP $121, 117, 113, \\dots$ ($a = 121, d = -4$), solve $a_n < 0$:\n$$121 - 4(n - 1) < 0 \\implies 4n > 125 \\implies n > 31.25 \\implies n = 32$$",
    "exam_tip_hi": "यदि प्रश्न में $S_n$ दिया हो और $n$ निकालना हो, तो एक द्विघात समीकरण बनता है — यदि $n$ के दोनों मान धनात्मक पूर्णांक आ जाएँ (जैसे $n = 4$ और $n = 13$), तो दोनों उत्तर संभव हैं क्योंकि बीच के ऋणात्मक पद धनात्मक पदों को काटकर शून्य योग दे देते हैं!",
    "exam_tip_en": "When solving for $n$ from $S_n$, two positive integer solutions can both be valid if later negative terms cancel earlier positive terms!",
    "glossary_terms": [
      {
        "term_hi": "प्रथम ऋणात्मक पद",
        "term_en": "First Negative Term",
        "pronunciation_hi": "प्र-थम ऋ-णात्-मक पद",
        "definition_hi": "घटती हुई A.P. ($d < 0$) में सबसे छोटा प्राकृत $n$ जिसके लिए $a_n < 0$ प्राप्त हो।",
        "definition_en": "The smallest positive integer $n$ in a decreasing AP ($d < 0$) satisfying $a_n < 0$."
      },
      {
        "term_hi": "अपरिमित समांतर श्रेढ़ी (Infinite AP)",
        "term_en": "Infinite AP",
        "pronunciation_hi": "अ-प-रि-मित स-मां-तर श्रे-ढ़ी",
        "definition_hi": "ऐसी A.P. जिसका कोई अंतिम पद न हो और जो अनंत तक चलती जाए (जैसे $2, 4, 6, 8, \\dots$)।",
        "definition_en": "An AP with infinitely many terms and no last term."
      }
    ],
    "quick_check": {
      "q_hi": "यदि $a_n$ के सूत्र से $n = 15.5$ प्राप्त हो, तो इसका क्या अर्थ होता है?",
      "q_en": "If solving $a_n = K$ yields $n = 15.5$, what does it mean?",
      "answer_hi": "चूँकि $n$ प्राकृत संख्या (धनात्मक पूर्णांक) नहीं है, अतः दी गई संख्या $K$ उस A.P. का कोई पद **नहीं** है।",
      "answer_en": "Since $n$ must be a positive integer, $K$ is **not** a term of the given A.P."
    }
  },
  {
    "id": "math5-sec4",
    "order": 4,
    "heading_hi": "4. सार्व अंतर (d) के प्रकार एवं विशेष संख्या-योग सारणी",
    "heading_en": "4. Types of Common Difference (d) & Special Sum Reference Table",
    "analogy_hi": "एक ही सारणी में धनात्मक, ऋणात्मक व शून्य सार्व अंतर तथा सम, विषम और प्राकृत संख्याओं के योगफल सूत्र याद कर लेने से OMR के प्रश्न 5 सेकंड में हल होते हैं!",
    "analogy_en": "Keeping the behaviour of positive, negative, and zero $d$ alongside sum formulas for natural, even, and odd numbers in one table turns OMR questions into 5-second wins!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "A.P. के प्रकार एवं विशेष श्रेणियों के योगफल सूत्र",
      "title_en": "A.P. Behaviours & Special Series Sum Formulas",
      "headers_hi": [
        "श्रेढ़ी का प्रकार / उदाहरण",
        "प्रथम पद (a) व सार्व अंतर (d)",
        "nवाँ पद (an)",
        "प्रथम n पदों का योग (Sn)"
      ],
      "headers_en": [
        "Series Type / Example",
        "First Term (a) & Diff (d)",
        "nth Term (an)",
        "Sum of First n Terms (Sn)"
      ],
      "rows": [
        {
          "cells_hi": [
            "बढ़ती A.P. (d > 0): 4, 9, 14, ...",
            "a = 4, d = +5",
            "5n - 1",
            "(n/2)(5n + 3)"
          ],
          "cells_en": [
            "Increasing AP (d > 0): 4, 9, 14, ...",
            "a = 4, d = +5",
            "5n - 1",
            "(n/2)(5n + 3)"
          ]
        },
        {
          "cells_hi": [
            "घटती A.P. (d < 0): 20, 17, 14, ...",
            "a = 20, d = -3",
            "23 - 3n",
            "(n/2)(43 - 3n)"
          ],
          "cells_en": [
            "Decreasing AP (d < 0): 20, 17, 14, ...",
            "a = 20, d = -3",
            "23 - 3n",
            "(n/2)(43 - 3n)"
          ]
        },
        {
          "cells_hi": [
            "अचर A.P. (d = 0): 7, 7, 7, ...",
            "a = 7, d = 0",
            "7",
            "7n"
          ],
          "cells_en": [
            "Constant AP (d = 0): 7, 7, 7, ...",
            "a = 7, d = 0",
            "7",
            "7n"
          ]
        },
        {
          "cells_hi": [
            "प्रथम n प्राकृत संख्याएँ (1+2+...+n)",
            "a = 1, d = 1",
            "n",
            "n(n + 1) / 2"
          ],
          "cells_en": [
            "First n natural numbers (1+2+...+n)",
            "a = 1, d = 1",
            "n",
            "n(n + 1) / 2"
          ]
        },
        {
          "cells_hi": [
            "प्रथम n सम संख्याएँ (2+4+6+...)",
            "a = 2, d = 2",
            "2n",
            "n(n + 1)"
          ],
          "cells_en": [
            "First n even numbers (2+4+6+...)",
            "a = 2, d = 2",
            "2n",
            "n(n + 1)"
          ]
        },
        {
          "cells_hi": [
            "प्रथम n विषम संख्याएँ (1+3+5+...)",
            "a = 1, d = 2",
            "2n - 1",
            "n²"
          ],
          "cells_en": [
            "First n odd numbers (1+3+5+...)",
            "a = 1, d = 2",
            "2n - 1",
            "n^2"
          ]
        }
      ]
    },
    "concept_md_hi": "### तीन अज्ञात पदों का सममित चुनाव (जब योग व गुणनफल दिया हो)\nयदि प्रश्न कहे कि किसी A.P. की **तीन संख्याओं का योग $24$** और गुणनफल $440$ है:\n- उन्हें $a, a+d, a+2d$ मानने के बजाय **$(a - d),\\; a,\\; (a + d)$** मानें!\n- जोड़ते ही $d$ कट जाता है: $(a - d) + a + (a + d) = 24 \\implies 3a = 24 \\implies a = 8$!\n- अब गुणनफल: $(8 - d)(8)(8 + d) = 440 \\implies 64 - d^2 = 55 \\implies d^2 = 9 \\implies d = \\pm 3$।\n- अतः तीनों संख्याएँ **$5, 8, 11$** (या $11, 8, 5$) हैं!",
    "concept_md_en": "### Smart Symmetric Choice for 3 Terms in A.P.\nWhen sum and product of 3 AP terms are given (e.g., sum $= 24$, product $= 440$), always pick **$(a - d), a, (a + d)$**:\n- Sum cancels $d$ instantly: $3a = 24 \\implies a = 8$.\n- Product gives $8(64 - d^2) = 440 \\implies d^2 = 9 \\implies d = \\pm 3$, yielding **$5, 8, 11$**!",
    "exam_tip_hi": "यदि $k+2,\\; 4k-6,\\; 3k-2$ एक A.P. के तीन क्रमागत पद हैं, तो तुरंत **$2b = a + c$** (मध्य पद का दोगुना = पहला + तीसरा) लगाएँ: $2(4k-6) = (k+2)+(3k-2) \\implies 8k - 12 = 4k \\implies k = 3$!",
    "exam_tip_en": "For three consecutive AP terms $A, B, C$, immediately set $2B = A + C$ to solve for unknown $k$ in 2 lines!",
    "glossary_terms": [
      {
        "term_hi": "अचर समांतर श्रेढ़ी",
        "term_en": "Constant A.P.",
        "pronunciation_hi": "अ-चर स-मां-तर श्रे-ढ़ी",
        "definition_hi": "ऐसी A.P. जिसका सार्व अंतर $d = 0$ हो और सभी पद समान हों (जैसे $5, 5, 5, \\dots$)।",
        "definition_en": "An AP whose common difference is $d = 0$ so every term is identical."
      },
      {
        "term_hi": "तीन क्रमागत पद",
        "term_en": "Three Consecutive Terms",
        "pronunciation_hi": "तीन क्र-मा-गत पद",
        "definition_hi": "यदि $x, y, z$ A.P. में हैं तो $y - x = z - y \\iff 2y = x + z$।",
        "definition_en": "Three successive terms $x, y, z$ of an AP obey $2y = x + z$."
      }
    ],
    "quick_check": {
      "q_hi": "प्रथम $20$ विषम प्राकृत संख्याओं ($1 + 3 + 5 + \\dots$) का योगफल कितना होगा?",
      "q_en": "What is the sum of the first $20$ odd natural numbers?",
      "answer_hi": "सूत्र $S_n = n^2$ से $20^2 = 400$।",
      "answer_en": "Using $S_n = n^2$: $20^2 = 400$."
    }
  },
  {
    "id": "math5-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (NCERT/SCERT बिहार) के संपूर्ण अभ्यास हल एवं प्रमुख संख्यात्मक उदाहरण",
    "heading_en": "5. Complete NCERT/SCERT Bihar Textbook Exercise Solutions & Key Numericals",
    "analogy_hi": "प्रश्नावली 5.1 (A.P. पहचान), 5.2 ($n$वाँ पद व विभाज्यता प्रश्न) तथा 5.3 ($S_n$ योगफल व व्यावहारिक सवाल) के सभी प्रमुख प्रकारों के चरणबद्ध हल यहाँ दिए गए हैं।",
    "analogy_en": "All major problem archetypes across AP Exercises 5.1, 5.2, and 5.3 — identification, divisibility counts, nth term from end, and sum applications — are worked out cleanly below.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "प्रश्नावली 5.1 – 5.3: प्रमुख संख्यात्मक अभ्यास प्रश्नों के सटीक उत्तर",
      "title_en": "Exercises 5.1 – 5.3: Key Worked Numericals Summary Table",
      "headers_hi": [
        "प्रकार / संदर्भ",
        "प्रतिनिधि प्रश्न",
        "मुख्य सूत्र / चरण",
        "अंतिम उत्तर"
      ],
      "headers_en": [
        "Type / Focus",
        "Representative Problem",
        "Key Formula / Step",
        "Final Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "nवाँ पद (Ex 5.2)",
            "AP 10, 7, 4, ... का 30वाँ पद",
            "a30 = 10 + 29(-3)",
            "-77"
          ],
          "cells_en": [
            "nth Term (Ex 5.2)",
            "30th term of AP 10, 7, 4, ...",
            "a30 = 10 + 29(-3)",
            "-77"
          ]
        },
        {
          "cells_hi": [
            "पदों की संख्या",
            "AP 7, 13, 19, ..., 205 में कुल पद",
            "205 = 7 + (n-1)6",
            "n = 34 पद"
          ],
          "cells_en": [
            "Count of Terms",
            "Number of terms in 7, 13, 19, ..., 205",
            "205 = 7 + (n-1)6",
            "n = 34 terms"
          ]
        },
        {
          "cells_hi": [
            "विभाज्यता गिनती",
            "तीन अंकों की कितनी संख्याएँ 7 से विभाज्य हैं?",
            "105, 112, ..., 994 (d = 7)",
            "n = 128 संख्याएँ"
          ],
          "cells_en": [
            "Divisibility Count",
            "How many 3-digit numbers are divisible by 7?",
            "105, 112, ..., 994 (d = 7)",
            "n = 128 numbers"
          ]
        },
        {
          "cells_hi": [
            "अंत से पद",
            "AP 3, 8, 13, ..., 253 में अंत से 20वाँ पद",
            "l - (20-1)d = 253 - 95",
            "158"
          ],
          "cells_en": [
            "Term from End",
            "20th term from end of 3, 8, 13, ..., 253",
            "l - 19d = 253 - 95",
            "158"
          ]
        },
        {
          "cells_hi": [
            "योगफल (Ex 5.3)",
            "8 के प्रथम 15 गुणजों का योगफल",
            "a = 8, d = 8, n = 15",
            "S15 = 960"
          ],
          "cells_en": [
            "Sum (Ex 5.3)",
            "Sum of first 15 multiples of 8",
            "a = 8, d = 8, n = 15",
            "S15 = 960"
          ]
        },
        {
          "cells_hi": [
            "बचत अनुप्रयोग",
            "प्रथम माह ₹500, हर माह ₹100 वृद्धि — 12 माह योग",
            "S12 = 6[1000 + 1100]",
            "₹12,600"
          ],
          "cells_en": [
            "Savings Application",
            "Rs 500 month 1, +Rs 100/month for 12 months",
            "S12 = 6[1000 + 1100]",
            "Rs 12,600"
          ]
        }
      ]
    },
    "concept_md_hi": "### प्रमुख अभ्यास प्रश्नों के पूर्ण चरणबद्ध हल\n\n**1. तीन अंकों वाली कितनी संख्याएँ $7$ से विभाज्य हैं? (BSEB सुपर-हिट प्रश्न)**\n- सबसे छोटी $3$-अंकीय संख्या जो $7$ से कटे $= 105$ ($100 \\div 7$ में शेष $2$, अतः $100 + 5 = 105$)।\n- सबसे बड़ी $3$-अंकीय संख्या जो $7$ से कटे $= 994$ ($999 \\div 7$ में शेष $5$, अतः $999 - 5 = 994$)।\n- A.P.: $105, 112, 119, \\dots, 994$ जहाँ $a = 105, d = 7, a_n = 994$।\n- $994 = 105 + (n - 1)7 \\implies 889 = 7(n - 1) \\implies n - 1 = 127 \\implies n = 128$।\n- **उत्तर:** कुल **$128$** संख्याएँ $7$ से विभाज्य हैं।\n\n**2. $8$ के प्रथम $15$ गुणजों का योगफल ज्ञात करें:**\n- A.P.: $8, 16, 24, \\dots$ ($a = 8, d = 8, n = 15$)।\n- $S_{15} = \\frac{15}{2}[2(8) + (15 - 1)(8)] = \\frac{15}{2}[16 + 112] = \\frac{15}{2} \\times 128 = 15 \\times 64 = 960$।\n\n**3. यदि $a_{11} = 38$ और $a_{16} = 73$ हो, तो $31$वाँ पद ज्ञात करें:**\n- $d = \\frac{73 - 38}{16 - 11} = \\frac{35}{5} = 7$।\n- $a_{11} = a + 10(7) = 38 \\implies a = 38 - 70 = -32$।\n- $a_{31} = -32 + 30(7) = -32 + 210 = 178$।",
    "concept_md_en": "### Step-by-Step Worked Practice Solutions\n\n**1. Count of 3-Digit Numbers Divisible by $7$:**\n- First $= 105$, Last $= 994$, $d = 7$.\n- $994 = 105 + (n - 1)7 \\implies 889 = 7(n - 1) \\implies n = 128$.\n\n**2. Sum of First $15$ Multiples of $8$:**\n- $a = 8, d = 8, n = 15 \\implies S_{15} = \\frac{15}{2}[16 + 112] = 15 \\times 64 = 960$.\n\n**3. Given $a_{11} = 38$ and $a_{16} = 73$, find $a_{31}$:**\n- $d = \\frac{73 - 38}{5} = 7$, $a = 38 - 70 = -32$, so $a_{31} = -32 + 30(7) = 178$.",
    "exam_tip_hi": "तीन अंकों की विभाज्यता वाले सवाल में पहली संख्या निकालने के लिए $100$ को भाजक से भाग दें और $(b - r)$ जोड़ें; अंतिम संख्या के लिए $999$ से शेषफल $r$ घटाएँ!",
    "exam_tip_en": "To find the first 3-digit multiple of $b$, add $(b - r)$ to $100$; for the last multiple, subtract remainder $r$ from $999$!",
    "glossary_terms": [
      {
        "term_hi": "गुणज (Multiple)",
        "term_en": "Multiple",
        "pronunciation_hi": "गु-णज",
        "definition_hi": "किसी संख्या $k$ को प्राकृत संख्याओं से गुणा करने पर प्राप्त संख्याएँ ($k, 2k, 3k, \\dots$), जो $d = k$ वाली A.P. बनाती हैं।",
        "definition_en": "Numbers obtained by multiplying $k$ by natural numbers ($k, 2k, 3k, \\dots$), forming an AP with $d = k$."
      },
      {
        "term_hi": "अंत से nवाँ पद",
        "term_en": "nth Term from the End",
        "pronunciation_hi": "अंत से एन-वाँ पद",
        "definition_hi": "अंतिम पद $l$ को प्रथम पद और $-d$ को सार्व अंतर मानकर प्राप्त पद $l - (n-1)d$।",
        "definition_en": "Term counted backwards from last term $l$, computed directly as $l - (n-1)d$."
      }
    ],
    "quick_check": {
      "q_hi": "A.P. $3, 8, 13, \\dots, 253$ में अंतिम पद से $10$वाँ पद क्या होगा?",
      "q_en": "What is the $10$th term from the end of AP $3, 8, 13, \\dots, 253$?",
      "answer_hi": "$l - (10 - 1)d = 253 - 9(5) = 253 - 45 = 208$।",
      "answer_en": "$l - 9d = 253 - 45 = 208$."
    }
  },
  {
    "id": "math5-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड विगत वर्षों के प्रश्न (BSEB PYQ 2018–2025 मास्टर बैंक)",
    "heading_en": "6. Bihar Board Previous Years Questions (BSEB PYQ 2018–2025 Master Bank)",
    "analogy_hi": "बिहार बोर्ड में समांतर श्रेढ़ी से हर वर्ष 5–6 बेहद आसान OMR ऑब्जेक्टिव और 1–2 लघु उत्तरीय प्रश्न आते हैं — यदि सूत्र और चिह्न पक्के हों तो इस अध्याय में पूरे 100% अंक पक्के हैं!",
    "analogy_en": "BSEB asks 5–6 fast OMR MCQs and 1–2 short subjective questions from AP every year — mastering these exact patterns guarantees 100% accuracy!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB मैट्रिक PYQ (2018–2025) — समांतर श्रेढ़ी मास्टर बैंक",
      "title_en": "BSEB Matric PYQ (2018–2025) — Arithmetic Progressions Master Bank",
      "headers_hi": [
        "BSEB वर्ष",
        "पूछा गया प्रश्न",
        "प्रकार / अंक",
        "सटीक उत्तर व कुंजी"
      ],
      "headers_en": [
        "BSEB Year",
        "Question Asked",
        "Type / Marks",
        "Exact Answer & Key"
      ],
      "rows": [
        {
          "cells_hi": [
            "2019, 2022, 2024",
            "AP 4, 10, 16, 22, ... का सार्व अंतर d क्या है?",
            "OMR (1M)",
            "d = 10 - 4 = 6"
          ],
          "cells_en": [
            "2019, 2022, 2024",
            "Common difference of AP 4, 10, 16, 22, ...?",
            "OMR (1M)",
            "d = 10 - 4 = 6"
          ]
        },
        {
          "cells_hi": [
            "2020, 2023, 2025",
            "यदि 2/3, a, 2 किसी AP के क्रमागत पद हों तो a = ?",
            "OMR (1M)",
            "a = (2/3 + 2)/2 = 4/3"
          ],
          "cells_en": [
            "2020, 2023, 2025",
            "If 2/3, a, 2 are consecutive AP terms, a = ?",
            "OMR (1M)",
            "a = (2/3 + 2)/2 = 4/3"
          ]
        },
        {
          "cells_hi": [
            "2021, 2023, 2024",
            "AP 2, 7, 12, ... का 10वाँ पद क्या होगा?",
            "OMR (1M)",
            "a10 = 2 + 9(5) = 47"
          ],
          "cells_en": [
            "2021, 2023, 2024",
            "10th term of AP 2, 7, 12, ...?",
            "OMR (1M)",
            "a10 = 2 + 9(5) = 47"
          ]
        },
        {
          "cells_hi": [
            "2022, 2024",
            "यदि an = 3n + 5 हो तो सार्व अंतर d = ?",
            "OMR (1M)",
            "d = 3 (n का गुणांक)"
          ],
          "cells_en": [
            "2022, 2024",
            "If an = 3n + 5, find common difference d",
            "OMR (1M)",
            "d = 3 (coefficient of n)"
          ]
        },
        {
          "cells_hi": [
            "2019, 2021, 2025",
            "AP 3, 8, 13, 18, ... का कौन-सा पद 78 है?",
            "लघु (2M)",
            "78 = 3 + (n-1)5 ⇒ 16वाँ पद"
          ],
          "cells_en": [
            "2019, 2021, 2025",
            "Which term of AP 3, 8, 13, 18, ... is 78?",
            "Short (2M)",
            "78 = 3 + (n-1)5 => 16th term"
          ]
        }
      ]
    },
    "concept_md_hi": "### BSEB के 2 सुपर-फास्ट OMR सूत्र\n1. **दो पदों का अंतर ($a_p - a_q$):**\n   $$a_p - a_q = (p - q)d$$\n   - उदाहरण (BSEB 2023): किसी A.P. का सार्व अंतर $5$ है, तो $a_{18} - a_{13}$ क्या होगा? सीधे: $(18 - 13) \\times 5 = 25$!\n2. **प्रथम $n$ धनात्मक पूर्णांकों का योग:** $1 + 2 + 3 + \\dots + 100 = \\frac{100 \\times 101}{2} = 5050$ (BSEB 2020, 2024)।",
    "concept_md_en": "### 2 Instant BSEB OMR Formulas\n1. **Term Difference:** $a_p - a_q = (p - q)d$. If $d = 5$, then $a_{18} - a_{13} = 5 \\times 5 = 25$ directly!\n2. **Sum $1$ to $100$:** $\\frac{100 \\times 101}{2} = 5050$.",
    "exam_tip_hi": "यदि $0$ और $50$ के बीच की विषम संख्याओं का योग पूछे ($1 + 3 + \\dots + 49$), तो कुल $n = 25$ विषम संख्याएँ हैं, अतः सीधे $n^2 = 25^2 = 625$ लिखें!",
    "exam_tip_en": "Sum of odd numbers between $0$ and $50$ ($1 + 3 + \\dots + 49$): there are $n = 25$ odd numbers, so sum $= 25^2 = 625$!",
    "glossary_terms": [
      {
        "term_hi": "पद-अंतर सूत्र",
        "term_en": "Term Difference Property",
        "pronunciation_hi": "पद-अं-तर सूत्र",
        "definition_hi": "किसी भी A.P. में $a_p - a_q = (p - q)d$, जिसमें प्रथम पद $a$ की आवश्यकता ही नहीं पड़ती।",
        "definition_en": "In any AP, $a_p - a_q = (p - q)d$ independently of first term $a$."
      },
      {
        "term_hi": "योगफल सूत्र (Sum Formula)",
        "term_en": "Sum Formula",
        "pronunciation_hi": "योग-फल सूत्र",
        "definition_hi": "प्रथम $n$ पदों के योग का सूत्र $S_n = \\frac{n}{2}[2a + (n-1)d] = \\frac{n}{2}(a + l)$।",
        "definition_en": "Formula for the sum of first $n$ terms of an AP: $S_n = \\frac{n}{2}[2a + (n-1)d]$."
      }
    ],
    "quick_check": {
      "q_hi": "यदि किसी A.P. का सार्व अंतर $d = 4$ हो, तो $a_{20} - a_{15}$ का मान क्या होगा?",
      "q_en": "If the common difference of an AP is $d = 4$, what is $a_{20} - a_{15}$?",
      "answer_hi": "$(20 - 15) \\times 4 = 5 \\times 4 = 20$।",
      "answer_en": "$(20 - 15) \\times 4 = 20$."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [
    {
      "latex": "a_n = a + (n - 1)d",
      "label_hi": "A.P. का nवाँ पद",
      "label_en": "nth Term of an A.P.",
      "when_to_use_hi": "कोई पद या पदों की संख्या n ज्ञात करने में",
      "when_to_use_en": "Finding any specific term or total number of terms n"
    },
    {
      "latex": "S_n = \\frac{n}{2}[2a + (n - 1)d] = \\frac{n}{2}(a + l)",
      "label_hi": "प्रथम n पदों का योगफल",
      "label_en": "Sum of First n Terms",
      "when_to_use_hi": "श्रेढ़ी के पदों का कुल योगफल निकालने में",
      "when_to_use_en": "Computing total sum of n terms of an AP"
    },
    {
      "latex": "a_{n\\text{ (end)}} = l - (n - 1)d",
      "label_hi": "अंत से nवाँ पद",
      "label_en": "nth Term from the End",
      "when_to_use_hi": "अंतिम पद l से पीछे की ओर कोई पद निकालने में",
      "when_to_use_en": "Finding a term counted backwards from last term l"
    },
    {
      "latex": "a_p - a_q = (p - q)d, \\quad 2b = a + c",
      "label_hi": "पद-अंतर व समांतर माध्य सूत्र",
      "label_en": "Term-Difference & Arithmetic Mean",
      "when_to_use_hi": "त्वरित OMR प्रश्नों में d या मध्य पद निकालने हेतु",
      "when_to_use_en": "Fast OMR evaluation of d or missing middle term"
    }
  ],
  "key_dates_or_facts": [
    {
      "tag": "n ∈ N",
      "fact_hi": "पदों की संख्या n सदैव धनात्मक पूर्णांक (1, 2, 3, ...) होनी चाहिए।",
      "fact_en": "Term index n must always be a positive integer (1, 2, 3, ...)."
    },
    {
      "tag": "d Sign",
      "fact_hi": "सार्व अंतर d धनात्मक, ऋणात्मक या शून्य हो सकता है; हमेशा d = a2 - a1 निकालें।",
      "fact_en": "Common difference d may be positive, negative, or zero; always compute a2 - a1."
    },
    {
      "tag": "Odd Sum",
      "fact_hi": "प्रथम n विषम संख्याओं का योग = n² तथा प्रथम n प्राकृत संख्याओं का योग = n(n+1)/2।",
      "fact_en": "Sum of first n odd numbers = n^2; first n natural numbers = n(n+1)/2."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "घटती A.P. (जैसे 10, 7, 4) में d = 10 - 7 = +3 लिख देना।",
      "mistake_en": "Computing d = 10 - 7 = +3 instead of 7 - 10 = -3 for a decreasing AP.",
      "fix_hi": "हमेशा दूसरा पद घटाव पहला पद (a2 - a1) करें।",
      "fix_en": "Always subtract first term from second term: d = a2 - a1."
    },
    {
      "mistake_hi": "nवाँ पद निकालते समय a + nd लिख देना ((n - 1) की जगह n लगा देना)।",
      "mistake_en": "Writing a + nd instead of a + (n - 1)d for the nth term.",
      "fix_hi": "याद रखें: 10वें पद में 9d जुड़ता है, यानी हमेशा (n - 1)d!",
      "fix_en": "Remember the 10th term adds 9d — always one less than n!"
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "सार्व अंतर d, मध्य पद व nवाँ पद OMR",
      "topic_en": "Common Difference, Middle Term & nth Term MCQs",
      "years": [
        "2019",
        "2021",
        "2023",
        "2024",
        "2025"
      ],
      "expected_marks": 4
    },
    {
      "topic_hi": "विभाज्यता गिनती (3-अंकीय संख्याएँ) व अंत से पद",
      "topic_en": "Divisibility Counting & Term from End",
      "years": [
        "2020",
        "2022",
        "2024"
      ],
      "expected_marks": 2
    },
    {
      "topic_hi": "प्रथम n पदों का योगफल Sn व व्यावहारिक प्रश्न",
      "topic_en": "Sum Sn & Practical Word Problems",
      "years": [
        "2019",
        "2022",
        "2023",
        "2025"
      ],
      "expected_marks": 5
    }
  ]
}$json$::jsonb,
  $json${"hindi_reviewed":true,"english_reviewed":true,"visuals_count":6,"analogy_count":6,"bseb_pyq_mapped":true,"syllabus_year":"2026-27"}$json$::jsonb,
  'PUBLISHED',
  1
) ON CONFLICT (chapter_id) DO UPDATE SET
  mindmap_json        = EXCLUDED.mindmap_json,
  sections_json       = EXCLUDED.sections_json,
  board_capsule_json  = EXCLUDED.board_capsule_json,
  quality_checks_json = EXCLUDED.quality_checks_json,
  status              = EXCLUDED.status,
  version             = EXCLUDED.version;

INSERT INTO public.lesson_plans (
  chapter_id, duration_periods, objectives_hi, objectives_en,
  teaching_steps_json, blackboard_points_json, classroom_activities_json, homework_json, common_student_misconceptions_json
) VALUES (
  'bseb-10-math-ch5',
  3,
  'छात्र A.P. की पहचान कर सकेंगे, nवाँ पद व पदों की संख्या निकाल सकेंगे, अंत से पद ज्ञात कर सकेंगे तथा योगफल Sn के सूत्र से व्यावहारिक प्रश्न हल कर सकेंगे।',
  'Students will identify APs, compute nth terms and term counts, evaluate terms from the end, and apply Sn formulas to real-life progression problems.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "A.P. की अवधारणा, सार्व अंतर d व nवाँ पद व्युत्पत्ति",
    "phase_en": "AP Intuition, Common Difference & Deriving an",
    "teacher_action_hi": "सीढ़ी के पायदानों और गुल्लक बचत (10, 15, 20, ...) से a, a+d, a+2d दिखाकर an = a + (n-1)d सूत्र स्वयं छात्रों से निकलवाएँ।",
    "teacher_action_en": "Use staircase heights and piggy-bank savings to guide students to discover an = a + (n-1)d themselves.",
    "student_check_hi": "पूछें: 10, 7, 4, ... का 15वाँ पद क्या होगा?",
    "student_check_en": "Ask: What is the 15th term of 10, 7, 4, ...?"
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "विभाज्यता प्रश्न, दो पदों से A.P. निर्माण व अंत से nवाँ पद",
    "phase_en": "Divisibility Counts, Two-Term AP & Term from End",
    "teacher_action_hi": "तीन अंकों की 7 से विभाज्य संख्याओं की गिनती तथा d = (ap - aq)/(p - q) शॉर्टकट बोर्ड पर हल कराएँ।",
    "teacher_action_en": "Solve the 3-digit multiples of 7 problem and teach the d = (ap - aq)/(p - q) shortcut.",
    "student_check_hi": "छात्रों से a18 - a13 का मान निकलवाएँ यदि d = 5 हो।",
    "student_check_en": "Have students compute a18 - a13 when d = 5."
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "गॉस की जोड़ी विधि से Sn सूत्र व व्यावहारिक अनुप्रयोग",
    "phase_en": "Deriving Sn via Gauss Pairing & Real-World Problems",
    "teacher_action_hi": "1+2+...+100 को उल्टे क्रम 100+99+...+1 के नीचे जोड़कर Sn = (n/2)(a + l) सिद्ध करें और बचत/गुणज प्रश्न कराएँ।",
    "teacher_action_en": "Derive Sn = (n/2)(a + l) by adding forward and reversed sums, then solve multiples and savings problems.",
    "student_check_hi": "पूछें: 8 के प्रथम 15 गुणजों के योग में a, d, n क्या होंगे?",
    "student_check_en": "Check: Identify a, d, n for the sum of first 15 multiples of 8."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड कुंजी (समांतर श्रेढ़ियाँ)",
    "heading_en": "Blackboard Key (Arithmetic Progressions)",
    "points_hi": [
      "सार्व अंतर: d = a2 − a1 | तीन पद AP में ⇔ 2b = a + c",
      "nवाँ पद: an = a + (n − 1)d | अंत से nवाँ पद = l − (n − 1)d",
      "योगफल: Sn = (n/2)[2a + (n − 1)d] = (n/2)(a + l)",
      "विशेष योग: प्रथम n प्राकृत = n(n+1)/2 | प्रथम n विषम = n²"
    ],
    "points_en": [
      "Common diff: d = a2 - a1 | 3 terms in AP <=> 2b = a + c",
      "nth term: an = a + (n - 1)d | from end = l - (n - 1)d",
      "Sum: Sn = (n/2)[2a + (n - 1)d] = (n/2)(a + l)",
      "Special sums: natural = n(n+1)/2 | odd = n^2"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "मानव समांतर श्रेढ़ी पंक्ति (Human A.P. Line)",
    "title_en": "Human A.P. Sequence Game",
    "materials_hi": "चाक और स्लेट या कॉपी के पन्ने",
    "materials_en": "Chalk and notebook slips",
    "steps_hi": "5 छात्रों को आगे बुलाकर पहले छात्र को a = 4 और सबको नियम d = +3 दें; वे क्रमशः 4, 7, 10, 13, 16 बोलेंगे। फिर कक्षा के बाकी छात्र 20वें स्थान की संख्या और सभी 5 का योग बताएँगे।",
    "steps_en": "Call 5 students forward with a = 4 and step d = +3 to call out 4, 7, 10, 13, 16; the class races to compute the 20th term and sum."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "AP 2, 7, 12, ... का 10वाँ पद तथा प्रथम 10 पदों का योगफल ज्ञात करें।",
    "task_en": "Find the 10th term and sum of first 10 terms of AP 2, 7, 12, ..."
  },
  {
    "level": "BOARD",
    "task_hi": "3 से विभाज्य दो अंकों की सभी संख्याओं की गिनती और उनका योगफल ज्ञात करें।",
    "task_en": "Count and sum all 2-digit numbers divisible by 3."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "किसी AP के प्रथम 7 पदों का योग 49 और प्रथम 17 पदों का योग 289 है; इसके प्रथम n पदों का योग ज्ञात करें।",
    "task_en": "If sum of first 7 terms of an AP is 49 and first 17 terms is 289, find the sum of first n terms."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र मानते हैं कि A.P. हमेशा बढ़ती हुई ही होती है और d ऋणात्मक नहीं हो सकता।",
    "misconception_en": "Students assume an AP must always increase and d cannot be negative or zero.",
    "correction_hi": "घटती AP (20, 15, 10) और अचर AP (5, 5, 5) दिखाकर स्पष्ट करें कि d < 0 और d = 0 भी वैध हैं।",
    "correction_en": "Demonstrate decreasing (d < 0) and constant (d = 0) APs to show all real d values are valid."
  }
]$json$::jsonb
) ON CONFLICT (chapter_id) DO UPDATE SET
  duration_periods                   = EXCLUDED.duration_periods,
  objectives_hi                      = EXCLUDED.objectives_hi,
  objectives_en                      = EXCLUDED.objectives_en,
  teaching_steps_json                = EXCLUDED.teaching_steps_json,
  blackboard_points_json             = EXCLUDED.blackboard_points_json,
  classroom_activities_json          = EXCLUDED.classroom_activities_json,
  homework_json                      = EXCLUDED.homework_json,
  common_student_misconceptions_json = EXCLUDED.common_student_misconceptions_json;

INSERT INTO public.questions (
  id, subject_id, chapter_id, topic_tag, bank_pool, question_type, difficulty_tier, exam_year_tag,
  q_hi, q_en, options_json, correct_option, clue_hi, clue_en, explanation_hi, explanation_en,
  model_answer_hi, model_answer_en, memory_cues_json, marking_scheme_json, visual_asset_json, is_published
) VALUES
  (
    '10000020-0005-4000-8000-000000000001', 'bseb-10-math', 'bseb-10-math-ch5', 'nth Term Formula', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2024',
    'समांतर श्रेढ़ी का प्रारंभ से और अंत से nवाँ पद निकालने का सूत्र क्या है?',
    'State the formulas for the nth term of an AP from the start and from the end.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "प्रथम पद a, सार्व अंतर d और अंतिम पद l वाली A.P. के लिए प्रारंभ से तथा अंत से nवाँ पद लिखें।",
  "front_en": "Write the nth term from the start and from the end of an AP with a, d, and last term l.",
  "back_hi": "प्रारंभ से: aₙ = a + (n − 1)d | अंत से: l − (n − 1)d।",
  "back_en": "From start: an = a + (n - 1)d | From end: l - (n - 1)d.",
  "mnemonic_hi": "आगे से चलें तो + (n−1)d, पीछे से लौटें तो − (n−1)d!",
  "mnemonic_en": "Forward adds (n-1)d from a; backward subtracts (n-1)d from l!",
  "formula_latex": "a_n = a + (n - 1)d, \\quad a_{n\\text{ (end)}} = l - (n - 1)d"
}$json$::jsonb,
    true
  ),
  (
    '10000020-0005-4000-8000-000000000002', 'bseb-10-math', 'bseb-10-math-ch5', 'Sum Formula Sn', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2023',
    'समांतर श्रेढ़ी के प्रथम n पदों के योगफल (Sn) के दोनों सूत्र क्या हैं?',
    'State both formulas for the sum of the first n terms (Sn) of an AP.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "A.P. के प्रथम n पदों का योगफल (Sn) निकालने के दोनों सूत्र लिखें।",
  "front_en": "Write both forms of the sum Sn of the first n terms of an AP.",
  "back_hi": "Sn = (n/2)[2a + (n − 1)d] तथा अंतिम पद l ज्ञात होने पर Sn = (n/2)(a + l)। साथ ही aₙ = Sₙ − Sₙ₋₁।",
  "back_en": "Sn = (n/2)[2a + (n - 1)d] and Sn = (n/2)(a + l) when last term l is known. Also an = Sn - S(n-1).",
  "mnemonic_hi": "पदों का आधा × (पहला + अंतिम)!",
  "mnemonic_en": "Half the count times (first term + last term)!",
  "formula_latex": "S_n = \\frac{n}{2}[2a + (n - 1)d] = \\frac{n}{2}(a + l)"
}$json$::jsonb,
    true
  ),
  (
    '10000020-0005-4000-8000-000000000003', 'bseb-10-math', 'bseb-10-math-ch5', 'AP Formulas Match', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2024',
    'प्रत्येक A.P. अवधारणा को उसके सटीक सूत्र से मिलाएँ:',
    'Match each AP concept with its exact formula:',
    NULL, NULL,
    'प्राकृत योग = n(n+1)/2 और विषम योग = n² याद रखें।', 'Recall natural sum = n(n+1)/2 and odd sum = n^2.',
    'समांतर माध्य (a+c)/2, दो पदों का अंतर (p-q)d, प्रथम n प्राकृत संख्याओं का योग n(n+1)/2 तथा प्रथम n विषम संख्याओं का योग n² होता है।', 'Arithmetic mean is (a+c)/2, term difference is (p-q)d, sum of first n naturals is n(n+1)/2, and sum of first n odds is n^2.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "सही सूत्र जोड़े मिलाएँ",
  "instruction_en": "Match each AP quantity to its exact formula",
  "pairs": [
    {
      "id": "ap-m1",
      "left_hi": "a और c का समांतर माध्य (b)",
      "left_en": "Arithmetic mean of a and c",
      "right_hi": "(a + c) / 2",
      "right_en": "(a + c) / 2"
    },
    {
      "id": "ap-m2",
      "left_hi": "दो पदों का अंतर (ap − aq)",
      "left_en": "Difference (ap - aq)",
      "right_hi": "(p − q)d",
      "right_en": "(p - q)d"
    },
    {
      "id": "ap-m3",
      "left_hi": "प्रथम n प्राकृत संख्याओं का योग",
      "left_en": "Sum of first n natural numbers",
      "right_hi": "n(n + 1) / 2",
      "right_en": "n(n + 1) / 2"
    },
    {
      "id": "ap-m4",
      "left_hi": "प्रथम n विषम संख्याओं का योग",
      "left_en": "Sum of first n odd numbers",
      "right_hi": "n²",
      "right_en": "n^2"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000020-0005-4000-8000-000000000004', 'bseb-10-math', 'bseb-10-math-ch5', 'AP Staircase Pattern', 'PRACTICE', 'DIAGRAM_LABEL', 'BOARD', 'BSEB 2023',
    'समांतर श्रेढ़ी $5, 9, 13, \dots$ की सीढ़ी आकृति में लुप्त मान (1), (2) और (3) पहचानें:',
    'Identify the missing values (1), (2), and (3) on the AP staircase of $5, 9, 13, \dots$:',
    NULL, NULL,
    'यहाँ $a = 5$ और $d = 9 - 5 = 4$ है; $a_4 = 13 + 4 = 17$ और $a_{10} = 5 + 9(4) = 41$।', 'Here $a = 5$ and $d = 4$, so $a_4 = 17$ and $a_{10} = 5 + 9(4) = 41$.',
    'प्रत्येक चरण में सार्व अंतर $d = +4$ जुड़ता है, अतः चौथा पद $a_4 = 17$ तथा दसवाँ पद $a_{10} = 41$ है।', 'Each step adds common difference $d = +4$, giving $a_4 = 17$ and $a_{10} = 41$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "DIAGRAM_LABEL",
  "instruction_hi": "सीढ़ी के बिंदु (1), (2) और (3) का सही मान चुनें",
  "instruction_en": "Select the right value for labels (1), (2), and (3)",
  "diagram": {
    "type": "SVG_DIAGRAM",
    "title_hi": "A.P. सीढ़ी: 5, 9, 13, ... के लुप्त मान पहचानें",
    "title_en": "Identify Missing Values on A.P. Staircase: 5, 9, 13, ...",
    "caption_hi": "सार्व अंतर d, चौथा पद a4 तथा दसवाँ पद a10 पहचानें।",
    "caption_en": "Identify common difference d, 4th term a4, and 10th term a10.",
    "viewBox": "0 0 580 230",
    "elements": [
      {
        "kind": "rect",
        "x": 30,
        "y": 150,
        "width": 85,
        "height": 55,
        "rx": 6,
        "fill": "#EFF6FF",
        "stroke": "#1E3A8A",
        "strokeWidth": 2
      },
      {
        "kind": "label",
        "x": 72,
        "y": 182,
        "text_hi": "a1 = 5",
        "text_en": "a1 = 5",
        "fill": "#1E3A8A",
        "fontSize": 14,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "rect",
        "x": 140,
        "y": 120,
        "width": 85,
        "height": 85,
        "rx": 6,
        "fill": "#EFF6FF",
        "stroke": "#1E3A8A",
        "strokeWidth": 2
      },
      {
        "kind": "label",
        "x": 182,
        "y": 165,
        "text_hi": "a2 = 9",
        "text_en": "a2 = 9",
        "fill": "#1E3A8A",
        "fontSize": 14,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "rect",
        "x": 250,
        "y": 90,
        "width": 85,
        "height": 115,
        "rx": 6,
        "fill": "#EFF6FF",
        "stroke": "#1E3A8A",
        "strokeWidth": 2
      },
      {
        "kind": "label",
        "x": 292,
        "y": 150,
        "text_hi": "a3 = 13",
        "text_en": "a3 = 13",
        "fill": "#1E3A8A",
        "fontSize": 14,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "rect",
        "x": 360,
        "y": 60,
        "width": 85,
        "height": 145,
        "rx": 6,
        "fill": "#ECFDF5",
        "stroke": "#059669",
        "strokeWidth": 2
      },
      {
        "kind": "label",
        "x": 402,
        "y": 132,
        "text_hi": "a4 = (2)",
        "text_en": "a4 = (2)",
        "fill": "#047857",
        "fontSize": 14,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "rect",
        "x": 470,
        "y": 30,
        "width": 85,
        "height": 175,
        "rx": 6,
        "fill": "#FFFBEB",
        "stroke": "#D97706",
        "strokeWidth": 2
      },
      {
        "kind": "label",
        "x": 512,
        "y": 118,
        "text_hi": "a10 = (3)",
        "text_en": "a10 = (3)",
        "fill": "#B45309",
        "fontSize": 14,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "arrow",
        "x1": 105,
        "y1": 140,
        "x2": 142,
        "y2": 118,
        "stroke": "#DC2626",
        "strokeWidth": 2.2
      },
      {
        "kind": "circle",
        "cx": 122,
        "cy": 108,
        "r": 16,
        "fill": "#FEF2F2",
        "stroke": "#DC2626",
        "strokeWidth": 1.8
      },
      {
        "kind": "label",
        "x": 122,
        "y": 113,
        "text_hi": "(1)",
        "text_en": "(1)",
        "fill": "#B91C1C",
        "fontSize": 13,
        "anchor": "middle",
        "bold": true
      }
    ]
  },
  "hotspots": [
    {
      "id": "ap-h1",
      "x": 122,
      "y": 108,
      "label_code": "1",
      "answer_hi": "d = +4",
      "answer_en": "d = +4",
      "options_hi": [
        "d = +4",
        "17",
        "41"
      ],
      "options_en": [
        "d = +4",
        "17",
        "41"
      ]
    },
    {
      "id": "ap-h2",
      "x": 402,
      "y": 132,
      "label_code": "2",
      "answer_hi": "17",
      "answer_en": "17",
      "options_hi": [
        "d = +4",
        "17",
        "41"
      ],
      "options_en": [
        "d = +4",
        "17",
        "41"
      ]
    },
    {
      "id": "ap-h3",
      "x": 512,
      "y": 118,
      "label_code": "3",
      "answer_hi": "41",
      "answer_en": "41",
      "options_hi": [
        "d = +4",
        "17",
        "41"
      ],
      "options_en": [
        "d = +4",
        "17",
        "41"
      ]
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000020-0005-4000-8000-000000000005', 'bseb-10-math', 'bseb-10-math-ch5', 'AP General Term Structure', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB 2022',
    'समांतर श्रेढ़ी के nवें पद का व्यापक सूत्र सही क्रम में बनाएँ:',
    'Assemble the general nth term formula of an AP in exact order:',
    NULL, NULL,
    'an बराबर a प्लस (n − 1) गुणा d।', 'an equals a plus (n - 1) times d.',
    'समांतर श्रेढ़ी का व्यापक पद: an = a + (n − 1) × d।', 'General term of an AP: an = a + (n - 1) x d.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "सही प्रतीकों को क्रमबद्ध कर nवें पद का सूत्र बनाएँ",
  "prompt_en": "Arrange the tokens in order to build the nth term formula",
  "grammar_formula": "an = a + (n − 1) × d",
  "tokens": [
    "an",
    "=",
    "a",
    "+",
    "(n − 1)",
    "×",
    "d"
  ],
  "distractors": [
    "(n + 1)",
    "−",
    "2a"
  ],
  "correct_sentence": "an = a + (n − 1) × d",
  "pronunciation_hi": "ए एन ब-रा-बर ए प्-लस एन मा-इ-नस एक गु-णा डी"
}$json$::jsonb,
    true
  ),
  (
    '10000020-0005-4000-8000-000000000006', 'bseb-10-math', 'bseb-10-math-ch5', 'Practical AP Savings', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2024',
    'पटना के एक छात्र ने छात्रवृत्ति के पहले महीने में ₹$200$ बचाए और हर अगले महीने अपनी बचत ₹$50$ बढ़ाई। $10$ महीनों के अंत में उसकी कुल बचत निकालने की सही गणना चुनें:',
    'A Patna student saves ₹$200$ in month 1 and increases savings by ₹$50$ each subsequent month. Choose the right calculation for total savings over $10$ months:',
    NULL, NULL,
    'यहाँ $a = 200, d = 50, n = 10$; कुल बचत के लिए $S_{10}$ निकालें, न कि $a_{10}$!', 'Total savings requires $S_{10}$ with $a = 200, d = 50, n = 10$, not just $a_{10}$!',
    '$S_{10} = \frac{10}{2}[2(200) + 9(50)] = 5[400 + 450] = 5 \times 850 =$ ₹$4250$।', '$S_{10} = 5[400 + 450] = 5 \times 850 =$ ₹$4250$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "PICTURE_GRAMMAR",
  "scene_title_hi": "छात्रवृत्ति मासिक बचत योजना",
  "scene_title_en": "Scholarship Monthly Savings Plan",
  "prompt_hi": "a = ₹200, d = ₹50, n = 10 माह की कुल बचत के लिए सही सूत्र व उत्तर चुनें:",
  "prompt_en": "Choose the right formula and total savings for a = Rs 200, d = Rs 50, n = 10 months:",
  "choices": [
    {
      "id": "c1",
      "icon": "Sigma",
      "label_hi": "S10 = (10/2)[400 + 450] = ₹4250",
      "label_en": "S10 = (10/2)[400 + 450] = Rs 4250"
    },
    {
      "id": "c2",
      "icon": "FileText",
      "label_hi": "a10 = 200 + 9(50) = ₹650",
      "label_en": "a10 = 200 + 9(50) = Rs 650"
    },
    {
      "id": "c3",
      "icon": "List",
      "label_hi": "10 × 200 + 50 = ₹2050",
      "label_en": "10 x 200 + 50 = Rs 2050"
    },
    {
      "id": "c4",
      "icon": "PenTool",
      "label_hi": "S10 = (10/2)[200 + 500] = ₹3500",
      "label_en": "S10 = (10/2)[200 + 500] = Rs 3500"
    }
  ],
  "correct_choice_id": "c1"
}$json$::jsonb,
    true
  ),
  (
    '10000020-0005-4000-8000-000000000007', 'bseb-10-math', 'bseb-10-math-ch5', 'Common Difference', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'समांतर श्रेढ़ी $4, 10, 16, 22, \dots$ का सार्व अंतर ($d$) क्या होगा?',
    'What is the common difference ($d$) of the A.P. $4, 10, 16, 22, \dots$?',
    $json$[{"key":"A","text_hi":"$6$","text_en":"$6$"},{"key":"B","text_hi":"$4$","text_en":"$4$"},{"key":"C","text_hi":"$-6$","text_en":"$-6$"},{"key":"D","text_hi":"$2$","text_en":"$2$"}]$json$::jsonb, 'A',
    'दूसरा पद घटाव पहला पद ($a_2 - a_1$) निकालें।', 'Compute $a_2 - a_1$.',
    '$d = 10 - 4 = 6$।', '$d = 10 - 4 = 6$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0005-4000-8000-000000000008', 'bseb-10-math', 'bseb-10-math-ch5', 'nth Term Calculation', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    'समांतर श्रेढ़ी $2, 7, 12, \dots$ का $10$वाँ पद क्या होगा?',
    'What is the $10$th term of the A.P. $2, 7, 12, \dots$?',
    $json$[{"key":"A","text_hi":"$42$","text_en":"$42$"},{"key":"B","text_hi":"$47$","text_en":"$47$"},{"key":"C","text_hi":"$52$","text_en":"$52$"},{"key":"D","text_hi":"$45$","text_en":"$45$"}]$json$::jsonb, 'B',
    '$a = 2, d = 5$, अतः $a_{10} = a + 9d$।', 'Plug $a = 2, d = 5$ into $a_{10} = a + 9d$.',
    '$a_{10} = 2 + 9(5) = 2 + 45 = 47$।', '$a_{10} = 2 + 45 = 47$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0005-4000-8000-000000000009', 'bseb-10-math', 'bseb-10-math-ch5', 'Decreasing AP Term', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2022',
    'समांतर श्रेढ़ी $10, 7, 4, \dots$ का $30$वाँ पद क्या होगा?',
    'What is the $30$th term of the A.P. $10, 7, 4, \dots$?',
    $json$[{"key":"A","text_hi":"$97$","text_en":"$97$"},{"key":"B","text_hi":"$77$","text_en":"$77$"},{"key":"C","text_hi":"$-77$","text_en":"$-77$"},{"key":"D","text_hi":"$-87$","text_en":"$-87$"}]$json$::jsonb, 'C',
    'ध्यान दें: यहाँ $d = 7 - 10 = -3$ ऋणात्मक है!', 'Note that $d = 7 - 10 = -3$ is negative!',
    '$a_{30} = 10 + 29(-3) = 10 - 87 = -77$।', '$a_{30} = 10 + 29(-3) = 10 - 87 = -77$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0005-4000-8000-000000000010', 'bseb-10-math', 'bseb-10-math-ch5', 'Arithmetic Mean', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    'यदि $\frac{2}{3},\; a,\; 2$ किसी समांतर श्रेढ़ी के तीन क्रमागत पद हों, तो $a$ का मान क्या होगा?',
    'If $\frac{2}{3},\; a,\; 2$ are three consecutive terms of an A.P., what is $a$?',
    $json$[{"key":"A","text_hi":"$\\frac{2}{3}$","text_en":"$\\frac{2}{3}$"},{"key":"B","text_hi":"$\\frac{5}{3}$","text_en":"$\\frac{5}{3}$"},{"key":"C","text_hi":"$\\frac{8}{3}$","text_en":"$\\frac{8}{3}$"},{"key":"D","text_hi":"$\\frac{4}{3}$","text_en":"$\\frac{4}{3}$"}]$json$::jsonb, 'D',
    'मध्य पद $a = \frac{\frac{2}{3} + 2}{2}$।', 'Use $a = \frac{\frac{2}{3} + 2}{2}$.',
    '$a = \frac{\frac{2 + 6}{3}}{2} = \frac{8}{6} = \frac{4}{3}$।', '$a = \frac{8/3}{2} = \frac{4}{3}$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0005-4000-8000-000000000011', 'bseb-10-math', 'bseb-10-math-ch5', 'Which Term is 78', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2025',
    'समांतर श्रेढ़ी $3, 8, 13, 18, \dots$ का कौन-सा पद $78$ है?',
    'Which term of the A.P. $3, 8, 13, 18, \dots$ is $78$?',
    $json$[{"key":"A","text_hi":"$16$वाँ पद","text_en":"$16$th term"},{"key":"B","text_hi":"$15$वाँ पद","text_en":"$15$th term"},{"key":"C","text_hi":"$17$वाँ पद","text_en":"$17$th term"},{"key":"D","text_hi":"$14$वाँ पद","text_en":"$14$th term"}]$json$::jsonb, 'A',
    '$78 = 3 + (n - 1)(5)$ हल करें।', 'Solve $78 = 3 + (n - 1)(5)$ for $n$.',
    '$5(n - 1) = 75 \implies n - 1 = 15 \implies n = 16$।', '$5(n - 1) = 75 \implies n = 16$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0005-4000-8000-000000000012', 'bseb-10-math', 'bseb-10-math-ch5', 'Linear General Term', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2023',
    'यदि किसी A.P. का $n$वाँ पद $a_n = 7 - 4n$ हो, तो इसका सार्व अंतर ($d$) क्या होगा?',
    'If the $n$th term of an A.P. is $a_n = 7 - 4n$, what is its common difference ($d$)?',
    $json$[{"key":"A","text_hi":"$4$","text_en":"$4$"},{"key":"B","text_hi":"$-4$","text_en":"$-4$"},{"key":"C","text_hi":"$7$","text_en":"$7$"},{"key":"D","text_hi":"$3$","text_en":"$3$"}]$json$::jsonb, 'B',
    '$a_1 = 3$ और $a_2 = -1$ निकालकर $a_2 - a_1$ करें।', 'Find $a_1 = 3$ and $a_2 = -1$, then compute $a_2 - a_1$.',
    '$a_1 = 7 - 4 = 3$, $a_2 = 7 - 8 = -1 \implies d = -1 - 3 = -4$ ($n$ का गुणांक)।', '$a_1 = 3, a_2 = -1 \implies d = -4$ (directly the coefficient of $n$).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0005-4000-8000-000000000013', 'bseb-10-math', 'bseb-10-math-ch5', 'Radical AP Difference', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    'समांतर श्रेढ़ी $\sqrt{2},\; \sqrt{8},\; \sqrt{18},\; \sqrt{32},\; \dots$ का अगला ($5$वाँ) पद क्या होगा?',
    'What is the next ($5$th) term of the A.P. $\sqrt{2},\; \sqrt{8},\; \sqrt{18},\; \sqrt{32},\; \dots$?',
    $json$[{"key":"A","text_hi":"$\\sqrt{40}$","text_en":"$\\sqrt{40}$"},{"key":"B","text_hi":"$\\sqrt{48}$","text_en":"$\\sqrt{48}$"},{"key":"C","text_hi":"$\\sqrt{50}$","text_en":"$\\sqrt{50}$"},{"key":"D","text_hi":"$\\sqrt{64}$","text_en":"$\\sqrt{64}$"}]$json$::jsonb, 'C',
    'पदों को $\sqrt{2}, 2\sqrt{2}, 3\sqrt{2}, 4\sqrt{2}$ रूप में लिखें।', 'Rewrite terms as $\sqrt{2}, 2\sqrt{2}, 3\sqrt{2}, 4\sqrt{2}$.',
    'पाँचवाँ पद $= 5\sqrt{2} = \sqrt{25 \times 2} = \sqrt{50}$।', 'The 5th term is $5\sqrt{2} = \sqrt{50}$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0005-4000-8000-000000000014', 'bseb-10-math', 'bseb-10-math-ch5', 'Term Difference Shortcut', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2023',
    'यदि किसी A.P. का सार्व अंतर $5$ हो, तो $a_{18} - a_{13}$ का मान क्या होगा?',
    'If the common difference of an A.P. is $5$, what is the value of $a_{18} - a_{13}$?',
    $json$[{"key":"A","text_hi":"$5$","text_en":"$5$"},{"key":"B","text_hi":"$20$","text_en":"$20$"},{"key":"C","text_hi":"$30$","text_en":"$30$"},{"key":"D","text_hi":"$25$","text_en":"$25$"}]$json$::jsonb, 'D',
    '$a_{18} - a_{13} = (a + 17d) - (a + 12d) = 5d$।', 'Simplify $(a + 17d) - (a + 12d) = 5d$.',
    '$a_{18} - a_{13} = (18 - 13)d = 5 \times 5 = 25$।', '$a_{18} - a_{13} = 5d = 5 \times 5 = 25$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0005-4000-8000-000000000015', 'bseb-10-math', 'bseb-10-math-ch5', 'Sum of Odd Numbers', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2024',
    '$0$ और $50$ के बीच की सभी विषम संख्याओं का योगफल कितना होगा?',
    'What is the sum of all odd numbers between $0$ and $50$?',
    $json$[{"key":"A","text_hi":"$625$","text_en":"$625$"},{"key":"B","text_hi":"$525$","text_en":"$525$"},{"key":"C","text_hi":"$600$","text_en":"$600$"},{"key":"D","text_hi":"$650$","text_en":"$650$"}]$json$::jsonb, 'A',
    'श्रेढ़ी $1, 3, 5, \dots, 49$ में कुल $n = 25$ विषम संख्याएँ हैं; योग $= n^2$।', 'There are $n = 25$ odd numbers from $1$ to $49$; sum $= n^2$.',
    '$S_{25} = \frac{25}{2}(1 + 49) = 25 \times 25 = 625$।', '$S_{25} = \frac{25}{2}(1 + 49) = 625$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0005-4000-8000-000000000016', 'bseb-10-math', 'bseb-10-math-ch5', 'Unknown k in AP', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2022',
    'यदि $2k + 1,\; 3k + 3,\; 5k - 1$ एक A.P. के तीन क्रमागत पद हैं, तो $k$ का मान क्या होगा?',
    'If $2k + 1,\; 3k + 3,\; 5k - 1$ are three consecutive terms of an A.P., what is $k$?',
    $json$[{"key":"A","text_hi":"$4$","text_en":"$4$"},{"key":"B","text_hi":"$6$","text_en":"$6$"},{"key":"C","text_hi":"$5$","text_en":"$5$"},{"key":"D","text_hi":"$3$","text_en":"$3$"}]$json$::jsonb, 'B',
    '$2(3k + 3) = (2k + 1) + (5k - 1)$ हल करें।', 'Set $2(3k + 3) = (2k + 1) + (5k - 1)$.',
    '$6k + 6 = 7k \implies k = 6$।', '$6k + 6 = 7k \implies k = 6$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0005-4000-8000-000000000017', 'bseb-10-math', 'bseb-10-math-ch5', 'Sum of First n Terms', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2025',
    'यदि किसी A.P. के प्रथम $n$ पदों का योग $S_n = 3n^2 + 5n$ हो, तो इसका पहला पद $a_1$ और सार्व अंतर $d$ क्रमशः क्या होंगे?',
    'If the sum of first $n$ terms of an A.P. is $S_n = 3n^2 + 5n$, what are $a_1$ and $d$ respectively?',
    $json$[{"key":"A","text_hi":"$8, 3$","text_en":"$8, 3$"},{"key":"B","text_hi":"$5, 6$","text_en":"$5, 6$"},{"key":"C","text_hi":"$8, 6$","text_en":"$8, 6$"},{"key":"D","text_hi":"$6, 8$","text_en":"$6, 8$"}]$json$::jsonb, 'C',
    '$a_1 = S_1$ तथा $a_2 = S_2 - S_1$ निकालकर $d = a_2 - a_1$ करें।', 'Compute $a_1 = S_1$, $a_2 = S_2 - S_1$, and $d = a_2 - a_1$.',
    '$S_1 = 3 + 5 = 8 = a_1$। $S_2 = 12 + 10 = 22 \implies a_2 = 22 - 8 = 14$। अतः $d = 14 - 8 = 6$।', '$a_1 = S_1 = 8$; $S_2 = 22 \implies a_2 = 14 \implies d = 14 - 8 = 6$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0005-4000-8000-000000000018', 'bseb-10-math', 'bseb-10-math-ch5', 'Number of Terms in Finite AP', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2023',
    'परिमित समांतर श्रेढ़ी $7, 13, 19, \dots, 205$ में कुल कितने पद हैं?',
    'How many terms are there in the finite A.P. $7, 13, 19, \dots, 205$?',
    $json$[{"key":"A","text_hi":"$32$","text_en":"$32$"},{"key":"B","text_hi":"$33$","text_en":"$33$"},{"key":"C","text_hi":"$35$","text_en":"$35$"},{"key":"D","text_hi":"$34$","text_en":"$34$"}]$json$::jsonb, 'D',
    '$a = 7, d = 6, a_n = 205$ को $a_n = a + (n-1)d$ में रखें।', 'Solve $205 = 7 + (n - 1)(6)$.',
    '$6(n - 1) = 198 \implies n - 1 = 33 \implies n = 34$।', '$6(n - 1) = 198 \implies n = 34$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0005-4000-8000-000000000019', 'bseb-10-math', 'bseb-10-math-ch5', 'Divisibility Count 2M', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2024',
    'दो अंकों वाली कितनी संख्याएँ $3$ से विभाज्य हैं? सूत्र द्वारा ज्ञात कीजिए।',
    'How many two-digit numbers are divisible by $3$? Find using the A.P. formula.',
    NULL, NULL,
    'दो अंकों की पहली संख्या $12$ और अंतिम संख्या $99$ है ($d = 3$)।', 'First two-digit multiple of $3$ is $12$ and last is $99$ ($d = 3$).',
    NULL, NULL,
    '$3$ से विभाज्य दो अंकों की संख्याओं की सूची:
$12, 15, 18, \dots, 99$
यह एक समांतर श्रेढ़ी है जिसमें प्रथम पद $a = 12$, सार्व अंतर $d = 3$ तथा अंतिम पद $a_n = 99$ है।

सूत्र $a_n = a + (n - 1)d$ का प्रयोग करने पर:
$$99 = 12 + (n - 1) \times 3$$
$$87 = 3(n - 1) \implies n - 1 = \frac{87}{3} = 29 \implies n = 30$$
**उत्तर:** दो अंकों वाली कुल **$30$** संख्याएँ $3$ से विभाज्य हैं।', 'Two-digit numbers divisible by $3$: $12, 15, 18, \dots, 99$.
This is an AP with $a = 12, d = 3, a_n = 99$.
Using $a_n = a + (n - 1)d$:
$$99 = 12 + 3(n - 1) \implies 87 = 3(n - 1) \implies n - 1 = 29 \implies n = 30$$
**Answer:** **$30$** two-digit numbers are divisible by $3$.',
    $json$[{"cue_hi":"श्रेढ़ी: 12, 15, ..., 99 (a = 12, d = 3)","cue_en":"AP: 12, 15, ..., 99 (a = 12, d = 3)"},{"cue_hi":"99 = 12 + 3(n - 1) ⇒ n = 30","cue_en":"99 = 12 + 3(n - 1) => n = 30"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"A.P. 12, 15, ..., 99 बनाकर a = 12, d = 3, an = 99 पहचानना","criterion_en":"Forms AP 12, 15, ..., 99 and identifies a, d, an"},{"step_no":2,"marks":1,"criterion_hi":"an = a + (n - 1)d हल कर शुद्ध उत्तर n = 30 निकालना","criterion_en":"Solves an = a + (n - 1)d accurately for n = 30"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0005-4000-8000-000000000020', 'bseb-10-math', 'bseb-10-math-ch5', 'AP Sum Proof & Calculation 5M', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2025',
    'यदि किसी समांतर श्रेढ़ी के प्रथम $7$ पदों का योग $49$ है और प्रथम $17$ पदों का योग $289$ है, तो इसके प्रथम $n$ पदों का योग ज्ञात कीजिए तथा $20$वाँ पद भी निकालिए।',
    'If the sum of the first $7$ terms of an A.P. is $49$ and that of the first $17$ terms is $289$, find the sum of its first $n$ terms and also compute its $20$th term.',
    NULL, NULL,
    '$S_7 = 49$ और $S_{17} = 289$ से $a$ व $d$ में दो रैखिक समीकरण बनाकर हल करें; $a = 1, d = 2$ मिलेगा।', 'Form two linear equations in $a$ and $d$ from $S_7 = 49$ and $S_{17} = 289$ to get $a = 1, d = 2$.',
    NULL, NULL,
    'माना A.P. का प्रथम पद $= a$ और सार्व अंतर $= d$ है। सूत्र: $S_n = \frac{n}{2}[2a + (n - 1)d]$।

**चरण 1 — $S_7 = 49$ से पहला समीकरण:**
$$\frac{7}{2}[2a + 6d] = 49 \implies 7(a + 3d) = 49 \implies a + 3d = 7 \quad \dots(1)$$

**चरण 2 — $S_{17} = 289$ से दूसरा समीकरण:**
$$\frac{17}{2}[2a + 16d] = 289 \implies 17(a + 8d) = 289 \implies a + 8d = 17 \quad \dots(2)$$

**चरण 3 — $a$ और $d$ का मान निकालना:**
समीकरण (2) में से (1) घटाने पर:
$$(a + 8d) - (a + 3d) = 17 - 7 \implies 5d = 10 \implies d = 2$$
$d = 2$ को समी. (1) में रखने पर: $a + 3(2) = 7 \implies a = 1$।

**चरण 4 — प्रथम $n$ पदों का योग $S_n$ तथा $20$वाँ पद:**
$$S_n = \frac{n}{2}[2(1) + (n - 1)(2)] = \frac{n}{2}[2 + 2n - 2] = \frac{n}{2}(2n) = n^2$$
तथा $20$वाँ पद: $a_{20} = a + 19d = 1 + 19(2) = 39$।
**उत्तर:** प्रथम $n$ पदों का योग $= n^2$ तथा $20$वाँ पद $= 39$ है।', 'Let first term $= a$ and common difference $= d$.

**Step 1 ($S_7 = 49$):** $\frac{7}{2}[2a + 6d] = 49 \implies a + 3d = 7$ ...(1).

**Step 2 ($S_{17} = 289$):** $\frac{17}{2}[2a + 16d] = 289 \implies a + 8d = 17$ ...(2).

**Step 3 (Solve for $a, d$):** Subtracting (1) from (2) gives $5d = 10 \implies d = 2$, hence $a = 1$.

**Step 4 (Compute $S_n$ and $a_{20}$):**
$$S_n = \frac{n}{2}[2(1) + 2(n - 1)] = n^2, \qquad a_{20} = 1 + 19(2) = 39$$
**Answer:** $S_n = n^2$ and $a_{20} = 39$.',
    $json$[{"cue_hi":"S7 = 49 ⇒ a + 3d = 7","cue_en":"S7 = 49 => a + 3d = 7"},{"cue_hi":"S17 = 289 ⇒ a + 8d = 17","cue_en":"S17 = 289 => a + 8d = 17"},{"cue_hi":"a = 1, d = 2 ⇒ Sn = n² और a20 = 39","cue_en":"a = 1, d = 2 => Sn = n^2 and a20 = 39"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1.5,"criterion_hi":"S7 = 49 और S17 = 289 से समीकरण a + 3d = 7 व a + 8d = 17 बनाना","criterion_en":"Derives equations a + 3d = 7 and a + 8d = 17 cleanly"},{"step_no":2,"marks":1.5,"criterion_hi":"दोनों समीकरण हल कर a = 1 और d = 2 ज्ञात करना","criterion_en":"Solves the pair to find a = 1 and d = 2"},{"step_no":3,"marks":1,"criterion_hi":"प्रथम n पदों का योग Sn = n² सिद्ध करना","criterion_en":"Computes Sn = n^2 accurately"},{"step_no":4,"marks":1,"criterion_hi":"20वाँ पद a20 = 39 सही निकालना","criterion_en":"Evaluates 20th term a20 = 39"}]$json$::jsonb,
    NULL,
    true
  )
ON CONFLICT (id) DO UPDATE SET
  subject_id          = EXCLUDED.subject_id,
  chapter_id          = EXCLUDED.chapter_id,
  topic_tag           = EXCLUDED.topic_tag,
  bank_pool           = EXCLUDED.bank_pool,
  question_type       = EXCLUDED.question_type,
  difficulty_tier     = EXCLUDED.difficulty_tier,
  exam_year_tag       = EXCLUDED.exam_year_tag,
  q_hi                = EXCLUDED.q_hi,
  q_en                = EXCLUDED.q_en,
  options_json        = EXCLUDED.options_json,
  correct_option      = EXCLUDED.correct_option,
  clue_hi             = EXCLUDED.clue_hi,
  clue_en             = EXCLUDED.clue_en,
  explanation_hi      = EXCLUDED.explanation_hi,
  explanation_en      = EXCLUDED.explanation_en,
  model_answer_hi     = EXCLUDED.model_answer_hi,
  model_answer_en     = EXCLUDED.model_answer_en,
  memory_cues_json    = EXCLUDED.memory_cues_json,
  marking_scheme_json = EXCLUDED.marking_scheme_json,
  visual_asset_json   = EXCLUDED.visual_asset_json,
  is_published        = EXCLUDED.is_published;

-- #############################################################################
-- CHAPTER 6: BSEB-10-MATH-CH6 — Triangles
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-math-ch6',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: त्रिभुज (Triangles)",
  "title_en": "30-Second Mindmap: Triangles",
  "read_time_seconds": 30,
  "central_node": {
    "id": "math6-root",
    "label_hi": "समरूप त्रिभुज (ΔABC ~ ΔPQR)",
    "label_en": "Similar Triangles (ΔABC ~ ΔPQR)",
    "subtitle_hi": "समान आकार · अनुपाती भुजाएँ · BSEB भार: 10 अंक (5M प्रमेय पक्का!)",
    "subtitle_en": "Same Shape · Proportional Sides · BSEB: 10 Marks (5M Theorem!)"
  },
  "branches": [
    {
      "id": "math6-b1",
      "label_hi": "1. थेल्स प्रमेय (BPT — 5M)",
      "label_en": "1. Thales Theorem (BPT — 5M)",
      "color": "#1E3A8A",
      "formula_latex": "DE \\parallel BC \\iff \\frac{AD}{DB} = \\frac{AE}{EC}",
      "children": [
        {
          "id": "math6-b1a",
          "label_hi": "एक भुजा के समानांतर रेखा अन्य दो भुजाओं को समान अनुपात में बाँटती है",
          "label_en": "Line parallel to one side divides other two sides in equal ratio"
        },
        {
          "id": "math6-b1b",
          "label_hi": "विलोम: AD/DB = AE/EC होने पर DE || BC होता है",
          "label_en": "Converse: AD/DB = AE/EC implies DE || BC"
        }
      ]
    },
    {
      "id": "math6-b2",
      "label_hi": "2. समरूपता कसौटियाँ",
      "label_en": "2. Similarity Criteria",
      "color": "#047857",
      "children": [
        {
          "id": "math6-b2a",
          "label_hi": "AAA / AA (दो कोण बराबर ⇒ तीसरा स्वतः बराबर)",
          "label_en": "AAA / AA (two equal angles force the third equal)"
        },
        {
          "id": "math6-b2b",
          "label_hi": "SSS (तीनों भुजाएँ समानुपाती) तथा SAS (दो भुजाएँ व बीच का कोण)",
          "label_en": "SSS (3 proportional sides) & SAS (2 sides + included angle)"
        }
      ]
    },
    {
      "id": "math6-b3",
      "label_hi": "3. क्षेत्रफल अनुपात प्रमेय",
      "label_en": "3. Area Ratio Theorem",
      "color": "#B45309",
      "formula_latex": "\\frac{\\text{ar}(\\triangle ABC)}{\\text{ar}(\\triangle PQR)} = \\left(\\frac{AB}{PQ}\\right)^2",
      "children": [
        {
          "id": "math6-b3a",
          "label_hi": "क्षेत्रफल अनुपात = संगत भुजा (या माध्यिका / ऊँचाई) के वर्ग का अनुपात",
          "label_en": "Area ratio = square of ratio of corresponding sides/medians/altitudes"
        },
        {
          "id": "math6-b3b",
          "label_hi": "परिमाप अनुपात = भुजा अनुपात (बिना वर्ग के!)",
          "label_en": "Perimeter ratio = side ratio (without squaring!)"
        }
      ]
    },
    {
      "id": "math6-b4",
      "label_hi": "4. पाइथागोरस प्रमेय (5M)",
      "label_en": "4. Pythagoras Theorem (5M)",
      "color": "#B91C1C",
      "formula_latex": "AC^2 = AB^2 + BC^2",
      "children": [
        {
          "id": "math6-b4a",
          "label_hi": "समकोण त्रिभुज: कर्ण² = लंब² + आधार²",
          "label_en": "Right triangle: Hypotenuse^2 = Perpendicular^2 + Base^2"
        },
        {
          "id": "math6-b4b",
          "label_hi": "प्रसिद्ध त्रिक: (3,4,5), (5,12,13), (6,8,10), (8,15,17), (7,24,25)",
          "label_en": "Key triplets: (3,4,5), (5,12,13), (6,8,10), (8,15,17), (7,24,25)"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "math6-sec1",
    "order": 1,
    "heading_hi": "1. समरूपता और थेल्स प्रमेय (आधारभूत समानुपातिकता प्रमेय — BPT)",
    "heading_en": "1. Similarity & Thales Theorem (Basic Proportionality Theorem — BPT)",
    "analogy_hi": "अपनी पासपोर्ट साइज़ फ़ोटो और उसी फ़ोटो के बड़े फ़्रेम वाले पोस्टर को देखिए — दोनों का **आकार (Shape) बिल्कुल एक जैसा** है, बस माप (Size) समान अनुपात में बढ़ गया है! ज्यामिति में इसी को **समरूपता (Similarity)** कहते हैं। और यदि किसी त्रिभुज के आधार के समानांतर एक लकड़ी की पट्टी रख दें, तो वह दोनों तिरछी भुजाओं को ठीक बराबर अनुपात में बाँटती है — यही विश्व-प्रसिद्ध **थेल्स प्रमेय (BPT)** है!",
    "analogy_en": "Compare your passport photo with a wall-sized enlargement of the exact same picture — identical **shape**, uniformly scaled **size**! That is **Similarity**. Placing a line parallel to the base of a triangle cuts the other two sides in the exact same proportion — the celebrated **Thales Theorem (BPT)**!",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "थेल्स प्रमेय (BPT): ΔABC में DE ∥ BC ⇒ AD/DB = AE/EC",
      "title_en": "Thales Theorem (BPT): In ΔABC, DE || BC => AD/DB = AE/EC",
      "caption_hi": "रचना: BE व CD को मिलाएँ तथा EN ⊥ AB और DM ⊥ AC खींचें — क्षेत्रफल अनुपात से प्रमेय 4 पंक्तियों में सिद्ध हो जाती है।",
      "caption_en": "Construction: Join BE, CD and draw EN ⊥ AB, DM ⊥ AC — area ratios prove AD/DB = AE/EC in 4 lines.",
      "viewBox": "0 0 600 265",
      "elements": [
        {
          "kind": "polygon",
          "points": "300,26 115,232 485,232",
          "fill": "#F8FAFC",
          "stroke": "#1E3A8A",
          "strokeWidth": 2.5
        },
        {
          "kind": "line",
          "x1": 207,
          "y1": 129,
          "x2": 393,
          "y2": 129,
          "stroke": "#059669",
          "strokeWidth": 3
        },
        {
          "kind": "line",
          "x1": 207,
          "y1": 129,
          "x2": 485,
          "y2": 232,
          "stroke": "#94A3B8",
          "strokeWidth": 1.5,
          "dashed": true
        },
        {
          "kind": "line",
          "x1": 393,
          "y1": 129,
          "x2": 115,
          "y2": 232,
          "stroke": "#94A3B8",
          "strokeWidth": 1.5,
          "dashed": true
        },
        {
          "kind": "line",
          "x1": 393,
          "y1": 129,
          "x2": 245,
          "y2": 87,
          "stroke": "#D97706",
          "strokeWidth": 1.8,
          "dashed": true
        },
        {
          "kind": "line",
          "x1": 207,
          "y1": 129,
          "x2": 355,
          "y2": 87,
          "stroke": "#D97706",
          "strokeWidth": 1.8,
          "dashed": true
        },
        {
          "kind": "circle",
          "cx": 300,
          "cy": 26,
          "r": 4.5,
          "fill": "#1E3A8A"
        },
        {
          "kind": "circle",
          "cx": 115,
          "cy": 232,
          "r": 4.5,
          "fill": "#1E3A8A"
        },
        {
          "kind": "circle",
          "cx": 485,
          "cy": 232,
          "r": 4.5,
          "fill": "#1E3A8A"
        },
        {
          "kind": "circle",
          "cx": 207,
          "cy": 129,
          "r": 5,
          "fill": "#059669"
        },
        {
          "kind": "circle",
          "cx": 393,
          "cy": 129,
          "r": 5,
          "fill": "#059669"
        },
        {
          "kind": "label",
          "x": 300,
          "y": 18,
          "text_hi": "A",
          "text_en": "A",
          "fill": "#1E3A8A",
          "fontSize": 15,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 98,
          "y": 242,
          "text_hi": "B",
          "text_en": "B",
          "fill": "#1E3A8A",
          "fontSize": 15,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 502,
          "y": 242,
          "text_hi": "C",
          "text_en": "C",
          "fill": "#1E3A8A",
          "fontSize": 15,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 188,
          "y": 132,
          "text_hi": "D",
          "text_en": "D",
          "fill": "#047857",
          "fontSize": 14,
          "anchor": "end",
          "bold": true
        },
        {
          "kind": "label",
          "x": 412,
          "y": 132,
          "text_hi": "E",
          "text_en": "E",
          "fill": "#047857",
          "fontSize": 14,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "label",
          "x": 232,
          "y": 82,
          "text_hi": "N",
          "text_en": "N",
          "fill": "#B45309",
          "fontSize": 12,
          "anchor": "end",
          "bold": true
        },
        {
          "kind": "label",
          "x": 368,
          "y": 82,
          "text_hi": "M",
          "text_en": "M",
          "fill": "#B45309",
          "fontSize": 12,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "label",
          "x": 300,
          "y": 254,
          "text_hi": "DE ∥ BC  ⇒  AD / DB = AE / EC",
          "text_en": "DE || BC  =>  AD / DB = AE / EC",
          "fill": "#047857",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        }
      ]
    },
    "concept_md_hi": "### समरूप (Similar) बनाम सर्वांगसम (Congruent)\n- **सभी वृत्त**, **सभी वर्ग**, तथा **सभी समबाहु त्रिभुज** सदैव **समरूप** होते हैं (चाहे उनकी माप अलग-अलग हो)! **(BSEB OMR में हर साल!)**\n- प्रत्येक सर्वांगसम आकृति समरूप होती है, परंतु प्रत्येक समरूप आकृति का सर्वांगसम होना आवश्यक **नहीं** है।\n\n### थेल्स प्रमेय (प्रमेय 6.1) का कथन व उपप्रमेय\nयदि किसी त्रिभुज की एक भुजा के समानांतर अन्य दो भुजाओं को भिन्न-भिन्न बिंदुओं पर प्रतिच्छेद करने के लिए एक रेखा खींची जाए, तो वे अन्य दो भुजाएँ एक ही अनुपात में विभाजित हो जाती हैं:\n$$DE \\parallel BC \\implies \\frac{AD}{DB} = \\frac{AE}{EC}$$\n**महत्वपूर्ण उपप्रमेय (Corollaries):**\n$$\\frac{AD}{AB} = \\frac{AE}{AC}, \\qquad \\frac{DB}{AB} = \\frac{EC}{AC}$$\n\n### थेल्स प्रमेय का विलोम (प्रमेय 6.2)\nयदि एक रेखा किसी त्रिभुज की दो भुजाओं को एक ही अनुपात ($\\frac{AD}{DB} = \\frac{AE}{EC}$) में विभाजित करे, तो वह तीसरी भुजा के **समानांतर ($DE \\parallel BC$)** होती है।",
    "concept_md_en": "### Similar vs Congruent Figures\n- **All circles**, **all squares**, and **all equilateral triangles** are ALWAYS **similar**! **(Tested every year in BSEB OMR!)**\n- Every congruent pair is similar, but similar figures need not be congruent.\n\n### Thales Theorem (BPT — Theorem 6.1) & Corollaries\nIf a line drawn parallel to one side of a triangle intersects the other two sides at distinct points, those two sides are divided in the same ratio:\n$$DE \\parallel BC \\implies \\frac{AD}{DB} = \\frac{AE}{EC}, \\qquad \\frac{AD}{AB} = \\frac{AE}{AC}$$\n**Converse (Theorem 6.2):** If $\\frac{AD}{DB} = \\frac{AE}{EC}$, then $DE \\parallel BC$.",
    "exam_tip_hi": "BPT के संख्यात्मक प्रश्न में ध्यान दें कि प्रश्न में पूरा $AB$ दिया है या केवल भाग $DB$! यदि $AD = 2, AB = 5$ हो तो $DB = 5 - 2 = 3$ निकालें!",
    "exam_tip_en": "Always check whether the problem gives the partial segment $DB$ or the full side $AB$ ($DB = AB - AD$)!",
    "glossary_terms": [
      {
        "term_hi": "समरूप आकृतियाँ (Similar Figures)",
        "term_en": "Similar Figures",
        "pronunciation_hi": "स-म-रूप आ-कृ-ति-याँ",
        "definition_hi": "वे ज्यामितीय आकृतियाँ जिनका आकार समान हो (संगत कोण बराबर तथा संगत भुजाएँ समानुपाती हों), परंतु माप भिन्न हो सकती है।",
        "definition_en": "Figures with identical shape (equal corresponding angles and proportional corresponding sides), though sizes may differ."
      },
      {
        "term_hi": "थेल्स प्रमेय (Thales Theorem / BPT)",
        "term_en": "Thales Theorem (BPT)",
        "pronunciation_hi": "थेल्-स प्र-मेय",
        "definition_hi": "त्रिभुज की एक भुजा के समानांतर खींची गई रेखा शेष दो भुजाओं को समान अनुपात में विभाजित करती है।",
        "definition_en": "A line parallel to one side of a triangle divides the other two sides proportionally."
      }
    ],
    "quick_check": {
      "q_hi": "$\\triangle ABC$ में $DE \\parallel BC$ है। यदि $AD = 1.5\\text{ cm}, DB = 3\\text{ cm}$ और $AE = 1\\text{ cm}$ हो, तो $EC$ कितना होगा?",
      "q_en": "In $\\triangle ABC$, $DE \\parallel BC$. If $AD = 1.5\\text{ cm}, DB = 3\\text{ cm}, AE = 1\\text{ cm}$, find $EC$.",
      "answer_hi": "$\\frac{1.5}{3} = \\frac{1}{EC} \\implies \\frac{1}{2} = \\frac{1}{EC} \\implies EC = 2\\text{ cm}$।",
      "answer_en": "$\\frac{1.5}{3} = \\frac{1}{EC} \\implies EC = 2\\text{ cm}$."
    }
  },
  {
    "id": "math6-sec2",
    "order": 2,
    "heading_hi": "2. त्रिभुजों की समरूपता कसौटियाँ (AA/AAA, SSS, SAS) और संगतता नियम",
    "heading_en": "2. Triangle Similarity Criteria (AA/AAA, SSS, SAS) & Correspondence Order",
    "analogy_hi": "जैसे दो ताले एक ही चाबी से तभी खुलते हैं जब हर दाँत ठीक उसी स्थान पर मेल खाए, वैसे ही $\\triangle ABC \\sim \\triangle PQR$ लिखते समय **शीर्षों का क्रम** अत्यंत महत्वपूर्ण है — $A$ के संगत $P$, $B$ के संगत $Q$, और $C$ के संगत $R$!",
    "analogy_en": "Just as keys match locks notch-for-notch, writing $\\triangle ABC \\sim \\triangle PQR$ strictly pairs $A \\leftrightarrow P$, $B \\leftrightarrow Q$, and $C \\leftrightarrow R$!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "त्रिभुजों की समरूपता की तीनों कसौटियों का तुलनात्मक चार्ट",
      "title_en": "Comparison Chart of All Three Triangle Similarity Criteria",
      "headers_hi": [
        "कसौटी",
        "आवश्यक शर्त",
        "परिणाम (ΔABC ~ ΔPQR)",
        "प्रयोग की पहचान"
      ],
      "headers_en": [
        "Criterion",
        "Required Condition",
        "Result (ΔABC ~ ΔPQR)",
        "When to Apply"
      ],
      "rows": [
        {
          "cells_hi": [
            "AAA / AA समरूपता",
            "∠A = ∠P तथा ∠B = ∠Q (तीसरा स्वतः समान)",
            "AB/PQ = BC/QR = AC/PR",
            "जब समानांतर रेखाएँ या 90° कोण दिए हों (सबसे अधिक उपयोगी!)"
          ],
          "cells_en": [
            "AAA / AA Similarity",
            "∠A = ∠P and ∠B = ∠Q (third auto-equal)",
            "AB/PQ = BC/QR = AC/PR",
            "When parallel lines or 90° right angles appear (most common!)"
          ]
        },
        {
          "cells_hi": [
            "SSS समरूपता",
            "AB/PQ = BC/QR = AC/PR",
            "∠A = ∠P, ∠B = ∠Q, ∠C = ∠R",
            "जब दोनों त्रिभुजों की तीनों भुजाओं की लंबाइयाँ दी हों"
          ],
          "cells_en": [
            "SSS Similarity",
            "AB/PQ = BC/QR = AC/PR",
            "∠A = ∠P, ∠B = ∠Q, ∠C = ∠R",
            "When all three side lengths of both triangles are known"
          ]
        },
        {
          "cells_hi": [
            "SAS समरूपता",
            "AB/PQ = AC/PR तथा अंतर्निहित ∠A = ∠P",
            "तीसरी भुजा भी समानुपाती व शेष कोण बराबर",
            "जब दो समानुपाती भुजाओं के ठीक बीच का कोण समान हो"
          ],
          "cells_en": [
            "SAS Similarity",
            "AB/PQ = AC/PR and included ∠A = ∠P",
            "Third side proportional & remaining angles equal",
            "When the included angle between two proportional sides matches"
          ]
        }
      ]
    },
    "concept_md_hi": "### परछाई और खंभे की ऊँचाई (AA समरूपता का व्यावहारिक चमत्कार)\nएक ही समय पर सूर्य की किरणें ज़मीन के साथ समान कोण बनाती हैं, इसलिए किसी सीधे खड़े खंभे (ऊँचाई $H$, छाया $S$) और किसी छड़ी (ऊँचाई $h$, छाया $s$) से बने दोनों समकोण त्रिभुज **AA समरूपता** से समरूप होते हैं:\n$$\\frac{H}{h} = \\frac{S}{s}$$\n**उदाहरण:** यदि $6\\text{ m}$ ऊँचे स्तंभ की छाया $4\\text{ m}$ लंबी है और उसी समय एक मीनार की छाया $28\\text{ m}$ लंबी है, तो मीनार की ऊँचाई:\n$$\\frac{H}{6} = \\frac{28}{4} = 7 \\implies H = 42\\text{ m}$$\n\n### समलंब चतुर्भुज (Trapezium) के विकर्णों का अनुपात (BSEB 2M)\nयदि समलंब $ABCD$ में $AB \\parallel DC$ हो और विकर्ण बिंदु $O$ पर काटें, तो एकांतर कोणों से $\\triangle AOB \\sim \\triangle COD$ (AA कसौटी), अतः:\n$$\\frac{AO}{CO} = \\frac{BO}{DO}$$",
    "concept_md_en": "### Shadow & Tower Height (Practical AA Similarity)\nAt the same instant, sunlight creates identical angles with the ground, making the pole-shadow and tower-shadow right triangles AA-similar:\n$$\\frac{H}{h} = \\frac{S}{s}$$\nIf a $6\\text{ m}$ pole casts a $4\\text{ m}$ shadow while a tower casts a $28\\text{ m}$ shadow, then $H = 6 \\times \\frac{28}{4} = 42\\text{ m}$.\n\n### Trapezium Diagonals Property\nIn trapezium $ABCD$ ($AB \\parallel DC$) with diagonals meeting at $O$, AA similarity gives $\\triangle AOB \\sim \\triangle COD \\implies \\frac{AO}{CO} = \\frac{BO}{DO}$.",
    "exam_tip_hi": "यदि $\\triangle ABC \\sim \\triangle DEF$ में $\\angle A = 47^\\circ$ और $\\angle E = 83^\\circ$ हो, तो $\\angle B = \\angle E = 83^\\circ \\implies \\angle C = 180^\\circ - (47^\\circ + 83^\\circ) = 50^\\circ$! **(BSEB 2022, 2024)**",
    "exam_tip_en": "Given $\\triangle ABC \\sim \\triangle DEF$ with $\\angle A = 47^\\circ, \\angle E = 83^\\circ$, match $\\angle B = \\angle E = 83^\\circ$, giving $\\angle C = 180^\\circ - 130^\\circ = 50^\\circ$!",
    "glossary_terms": [
      {
        "term_hi": "AA समरूपता कसौटी",
        "term_en": "AA Similarity Criterion",
        "pronunciation_hi": "ए-ए स-म-रूप-ता क-सौ-टी",
        "definition_hi": "यदि एक त्रिभुज के दो कोण दूसरे त्रिभुज के दो संगत कोणों के बराबर हों, तो दोनों त्रिभुज समरूप होते हैं।",
        "definition_en": "If two angles of one triangle equal two angles of another, the triangles are similar."
      },
      {
        "term_hi": "संगत भुजाएँ (Corresponding Sides)",
        "term_en": "Corresponding Sides",
        "pronunciation_hi": "सं-गत भु-जा-एँ",
        "definition_hi": "दो समरूप त्रिभुजों में बराबर कोणों के ठीक सामने स्थित भुजाएँ, जिनका अनुपात सदैव समान रहता है।",
        "definition_en": "Sides opposite equal angles in two similar triangles, maintaining a constant scale ratio."
      }
    ],
    "quick_check": {
      "q_hi": "यदि $\\triangle ABC \\sim \\triangle PQR$, $\\angle A = 50^\\circ$ तथा $\\angle Q = 60^\\circ$ हो, तो $\\angle C$ कितना होगा?",
      "q_en": "If $\\triangle ABC \\sim \\triangle PQR$, $\\angle A = 50^\\circ$ and $\\angle Q = 60^\\circ$, find $\\angle C$.",
      "answer_hi": "$\\angle B = \\angle Q = 60^\\circ$, अतः $\\angle C = 180^\\circ - (50^\\circ + 60^\\circ) = 70^\\circ$।",
      "answer_en": "$\\angle B = \\angle Q = 60^\\circ$, so $\\angle C = 180^\\circ - 110^\\circ = 70^\\circ$."
    }
  },
  {
    "id": "math6-sec3",
    "order": 3,
    "heading_hi": "3. समरूप त्रिभुजों का क्षेत्रफल अनुपात प्रमेय एवं प्रमुख सूत्र-कोश",
    "heading_en": "3. Ratio of Areas of Similar Triangles Theorem & Master Formula Card",
    "analogy_hi": "मान लीजिए किसी वर्गाकार टाइल की भुजा दोगुनी ($2\\times$) कर दी जाए — तो उसका क्षेत्रफल दोगुना नहीं बल्कि **$2^2 = 4$ गुना** हो जाता है! ठीक यही नियम समरूप त्रिभुजों पर लागू होता है: भुजाओं का अनुपात $a : b$ हो, तो क्षेत्रफलों का अनुपात हमेशा **$a^2 : b^2$** होता है!",
    "analogy_en": "Double the side length of a square tile and its area grows not by $2\\times$ but by **$2^2 = 4\\times$**! Identically, if two similar triangles have side ratio $a : b$, their areas are in ratio **$a^2 : b^2$**!",
    "visual_diagram": {
      "type": "FORMULA_CARD",
      "title_hi": "त्रिभुज अध्याय के 4 महा-स्कोरिंग सूत्र (हर वर्ष 5–6 OMR पक्के!)",
      "title_en": "4 Super-Scoring Formulas of Triangles (5–6 Guaranteed OMR Every Year!)",
      "formulas": [
        {
          "latex": "\\frac{\\text{ar}(\\triangle ABC)}{\\text{ar}(\\triangle PQR)} = \\left(\\frac{AB}{PQ}\\right)^2 = \\left(\\frac{BC}{QR}\\right)^2 = \\left(\\frac{CA}{RP}\\right)^2",
          "meaning_hi": "प्रमेय 6.6: दो समरूप त्रिभुजों के क्षेत्रफलों का अनुपात संगत भुजाओं के वर्ग के अनुपात के बराबर होता है",
          "meaning_en": "Theorem 6.6: Ratio of areas of similar triangles equals the square of the ratio of corresponding sides",
          "example_hi": "भुजा अनुपात 4 : 9 ⇒ क्षेत्रफल अनुपात 16 : 81 (BSEB में हर साल!)",
          "example_en": "Side ratio 4 : 9 => Area ratio 16 : 81"
        },
        {
          "latex": "\\frac{\\text{Perimeter}(\\triangle ABC)}{\\text{Perimeter}(\\triangle PQR)} = \\frac{AB}{PQ} = \\frac{m_1}{m_2} = \\frac{h_1}{h_2}",
          "meaning_hi": "परिमाप, संगत माध्यिका (m) और संगत ऊँचाई (h) का अनुपात सीधे भुजा अनुपात के बराबर होता है",
          "meaning_en": "Ratios of perimeters, medians, and altitudes equal the linear side ratio directly",
          "example_hi": "भुजा अनुपात 3 : 5 ⇒ परिमाप अनुपात 3 : 5, क्षेत्रफल अनुपात 9 : 25",
          "example_en": "Side ratio 3 : 5 => Perimeter ratio 3 : 5, Area ratio 9 : 25"
        },
        {
          "latex": "h_{\\text{eq}} = \\frac{\\sqrt{3}}{2} a, \\qquad 3a^2 = 4AD^2",
          "meaning_hi": "समबाहु त्रिभुज (भुजा a) का शीर्षलंब AD = (√3/2)a ⇒ 3 × भुजा² = 4 × शीर्षलंब²",
          "meaning_en": "Equilateral triangle altitude AD = (sqrt(3)/2)a => 3a^2 = 4AD^2",
          "example_hi": "यदि भुजा a = 2a हो तो ऊँचाई = √3a",
          "example_en": "For side 2a, altitude = sqrt(3)*a"
        },
        {
          "latex": "AC^2 = AB^2 + BC^2",
          "meaning_hi": "पाइथागोरस प्रमेय (प्रमेय 6.8): समकोण (∠B = 90°) के सामने कर्ण का वर्ग = अन्य दो भुजाओं के वर्गों का योग",
          "meaning_en": "Pythagoras Theorem: Square of hypotenuse equals sum of squares of other two sides",
          "example_hi": "AB = 6, BC = 8 ⇒ AC = √(36 + 64) = 10 cm",
          "example_en": "AB = 6, BC = 8 => AC = sqrt(36 + 64) = 10 cm"
        }
      ]
    },
    "concept_md_hi": "### क्षेत्रफल से भुजा निकालना बनाम भुजा से क्षेत्रफल निकालना (OMR का सबसे तेज़ ट्रिक!)\n- **भुजा अनुपात $\\rightarrow$ क्षेत्रफल अनुपात:** **वर्ग (Square)** करें! जैसे $4 : 9 \\longrightarrow 16 : 81$।\n- **क्षेत्रफल अनुपात $\\rightarrow$ भुजा / माध्यिका / परिमाप अनुपात:** **वर्गमूल (Square Root)** लें! जैसे क्षेत्रफल $64 : 121 \\longrightarrow$ भुजा अनुपात $\\sqrt{64} : \\sqrt{121} = 8 : 11$!\n\n### हल किया हुआ उदाहरण (BSEB 2021, 2024)\nयदि $\\triangle ABC \\sim \\triangle DEF$, $\\text{ar}(\\triangle ABC) = 64\\text{ cm}^2$, $\\text{ar}(\\triangle DEF) = 121\\text{ cm}^2$ और $EF = 15.4\\text{ cm}$ हो, तो $BC$ ज्ञात करें:\n$$\\frac{64}{121} = \\left(\\frac{BC}{15.4}\\right)^2 \\implies \\frac{8}{11} = \\frac{BC}{15.4} \\implies BC = \\frac{8 \\times 15.4}{11} = 8 \\times 1.4 = 11.2\\text{ cm}$$",
    "concept_md_en": "### Rapid Conversion Rule (BSEB OMR Gold!)\n- **Sides $\\rightarrow$ Areas:** **Square** the ratio ($4 : 9 \\rightarrow 16 : 81$).\n- **Areas $\\rightarrow$ Sides / Medians / Perimeters:** Take the **square root** ($64 : 121 \\rightarrow 8 : 11$).\n\n**Worked Example:** If $\\triangle ABC \\sim \\triangle DEF$, areas are $64$ and $121\\text{ cm}^2$, and $EF = 15.4\\text{ cm}$, then $\\frac{BC}{15.4} = \\frac{8}{11} \\implies BC = 11.2\\text{ cm}$.",
    "exam_tip_hi": "OMR में ध्यान से पढ़ें कि प्रश्न ने **\"भुजाओं का अनुपात देकर क्षेत्रफल\"** पूछा है (वर्ग करें) या **\"क्षेत्रफलों का अनुपात देकर भुजाएँ\"** पूछी हैं (वर्गमूल लें)!",
    "exam_tip_en": "Read carefully whether the MCQ asks Area from Sides (SQUARE it) or Sides from Area (take SQUARE ROOT)!",
    "glossary_terms": [
      {
        "term_hi": "क्षेत्रफल अनुपात प्रमेय",
        "term_en": "Area Ratio Theorem",
        "pronunciation_hi": "क्षे-त्र-फल अ-नु-पात प्र-मेय",
        "definition_hi": "दो समरूप त्रिभुजों के क्षेत्रफलों का अनुपात उनकी संगत भुजाओं के वर्गों के अनुपात के बराबर होता है।",
        "definition_en": "Theorem stating that areas of similar triangles are proportional to squares of corresponding sides."
      },
      {
        "term_hi": "माध्यिका (Median)",
        "term_en": "Median",
        "pronunciation_hi": "माध-यि-का",
        "definition_hi": "त्रिभुज के किसी शीर्ष को उसकी सम्मुख भुजा के मध्यबिंदु से मिलाने वाला रेखाखंड।",
        "definition_en": "Line segment joining a triangle vertex to the midpoint of the opposite side."
      }
    ],
    "quick_check": {
      "q_hi": "दो समरूप त्रिभुजों के क्षेत्रफलों का अनुपात $49 : 81$ है। उनकी संगत भुजाओं का अनुपात क्या होगा?",
      "q_en": "The areas of two similar triangles are in ratio $49 : 81$. What is the ratio of their corresponding sides?",
      "answer_hi": "वर्गमूल लेने पर $\\sqrt{49} : \\sqrt{81} = 7 : 9$।",
      "answer_en": "Taking square roots gives $\\sqrt{49} : \\sqrt{81} = 7 : 9$."
    }
  },
  {
    "id": "math6-sec4",
    "order": 4,
    "heading_hi": "4. पाइथागोरस प्रमेय (प्रमेय 6.8) और उसका विलोम — समकोण का नियम",
    "heading_en": "4. Pythagoras Theorem (Theorem 6.8) & Its Converse — The Right-Angle Law",
    "analogy_hi": "गाँव के पक्के मकान की $8\\text{ m}$ ऊँची खिड़की तक पहुँचने के लिए यदि आप $10\\text{ m}$ लंबी बाँस की सीढ़ी टिकाते हैं, तो सीढ़ी का निचला सिरा दीवार से ठीक $\\sqrt{10^2 - 8^2} = 6\\text{ m}$ दूर रखना होगा! यही है **पाइथागोरस प्रमेय** — जिसे प्राचीन भारत के गणितज्ञ **बौधायन** ने भी अपने शुल्बसूत्र में दिया था!",
    "analogy_en": "Lean a $10\\text{ m}$ bamboo ladder against a wall to reach a window $8\\text{ m}$ high — its foot stands exactly $\\sqrt{10^2 - 8^2} = 6\\text{ m}$ from the wall! That is the **Pythagoras (Baudhayana) Theorem**!",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "पाइथागोरस प्रमेय सिद्धि आकृति: ΔABC में ∠B = 90° तथा BD ⊥ AC",
      "title_en": "Pythagoras Theorem Proof Diagram: Right ΔABC (∠B = 90°) with Altitude BD ⊥ AC",
      "caption_hi": "प्रमेय 6.7 से ΔADB ~ ΔABC तथा ΔBDC ~ ΔABC — दोनों से AB² + BC² = AC(AD + DC) = AC² सिद्ध होता है!",
      "caption_en": "Theorem 6.7 yields ΔADB ~ ΔABC and ΔBDC ~ ΔABC, summing cleanly to AB^2 + BC^2 = AC^2!",
      "viewBox": "0 0 600 250",
      "elements": [
        {
          "kind": "polygon",
          "points": "120,205 120,45 470,205",
          "fill": "#EFF6FF",
          "stroke": "#1E3A8A",
          "strokeWidth": 2.8
        },
        {
          "kind": "rect",
          "x": 120,
          "y": 185,
          "width": 20,
          "height": 20,
          "fill": "none",
          "stroke": "#DC2626",
          "strokeWidth": 2
        },
        {
          "kind": "line",
          "x1": 120,
          "y1": 205,
          "x2": 181,
          "y2": 73,
          "stroke": "#059669",
          "strokeWidth": 2.5,
          "dashed": true
        },
        {
          "kind": "circle",
          "cx": 120,
          "cy": 45,
          "r": 4.5,
          "fill": "#1E3A8A"
        },
        {
          "kind": "circle",
          "cx": 120,
          "cy": 205,
          "r": 4.5,
          "fill": "#1E3A8A"
        },
        {
          "kind": "circle",
          "cx": 470,
          "cy": 205,
          "r": 4.5,
          "fill": "#1E3A8A"
        },
        {
          "kind": "circle",
          "cx": 181,
          "cy": 73,
          "r": 5,
          "fill": "#059669"
        },
        {
          "kind": "label",
          "x": 108,
          "y": 40,
          "text_hi": "A",
          "text_en": "A",
          "fill": "#1E3A8A",
          "fontSize": 15,
          "anchor": "end",
          "bold": true
        },
        {
          "kind": "label",
          "x": 105,
          "y": 215,
          "text_hi": "B (90°)",
          "text_en": "B (90°)",
          "fill": "#DC2626",
          "fontSize": 14,
          "anchor": "end",
          "bold": true
        },
        {
          "kind": "label",
          "x": 484,
          "y": 214,
          "text_hi": "C",
          "text_en": "C",
          "fill": "#1E3A8A",
          "fontSize": 15,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "label",
          "x": 194,
          "y": 66,
          "text_hi": "D (BD ⊥ AC)",
          "text_en": "D (BD ⊥ AC)",
          "fill": "#047857",
          "fontSize": 13,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "label",
          "x": 315,
          "y": 118,
          "text_hi": "कर्ण AC",
          "text_en": "Hypotenuse AC",
          "fill": "#1E3A8A",
          "fontSize": 13,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "label",
          "x": 295,
          "y": 234,
          "text_hi": "AB² + BC² = AC²   तथा   BD² = AD × DC",
          "text_en": "AB^2 + BC^2 = AC^2   and   BD^2 = AD x DC",
          "fill": "#0F172A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        }
      ]
    },
    "concept_md_hi": "### पाइथागोरस प्रमेय (प्रमेय 6.8) की 4-चरणीय बोर्ड सिद्धि\n**दिया है:** समकोण $\\triangle ABC$ जिसमें $\\angle B = 90^\\circ$। **सिद्ध करना है:** $AC^2 = AB^2 + BC^2$।\n**रचना:** $BD \\perp AC$ खींचा।\n1. $\\triangle ADB \\sim \\triangle ABC$ (AA समरूपता: $\\angle A$ उभयनिष्ठ, $\\angle ADB = \\angle ABC = 90^\\circ$):\n   $$\\frac{AD}{AB} = \\frac{AB}{AC} \\implies AB^2 = AD \\cdot AC \\quad \\dots(1)$$\n2. $\\triangle BDC \\sim \\triangle ABC$ (AA समरूपता: $\\angle C$ उभयनिष्ठ, $\\angle BDC = \\angle ABC = 90^\\circ$):\n   $$\\frac{DC}{BC} = \\frac{BC}{AC} \\implies BC^2 = DC \\cdot AC \\quad \\dots(2)$$\n3. समी. (1) $+$ समी. (2):\n   $$AB^2 + BC^2 = AD \\cdot AC + DC \\cdot AC = AC(AD + DC) = AC \\cdot AC = AC^2$$\n**(इति सिद्धम्!)**\n\n### पाइथागोरस का विलोम (प्रमेय 6.9) — समकोण जाँचने का मंत्र\nयदि किसी त्रिभुज की सबसे बड़ी भुजा का वर्ग शेष दो भुजाओं के वर्गों के योग के बराबर हो, तो **सबसे बड़ी भुजा के ठीक सामने वाला कोण $90^\\circ$** होता है!\n- उदाहरण: यदि $AB = 6\\sqrt{3}\\text{ cm}, AC = 12\\text{ cm}, BC = 6\\text{ cm}$, तो $AB^2 + BC^2 = 108 + 36 = 144 = 12^2 = AC^2 \\implies$ सबसे बड़ी भुजा $AC$ के सामने **$\\angle B = 90^\\circ$**! **(BSEB 2020, 2023, 2025)**",
    "concept_md_en": "### 4-Step Board Proof of Pythagoras Theorem (Theorem 6.8)\nGiven $\\triangle ABC$ with $\\angle B = 90^\\circ$, draw altitude $BD \\perp AC$:\n1. $\\triangle ADB \\sim \\triangle ABC \\implies AB^2 = AD \\cdot AC$ ...(1).\n2. $\\triangle BDC \\sim \\triangle ABC \\implies BC^2 = DC \\cdot AC$ ...(2).\n3. Adding (1) + (2): $AB^2 + BC^2 = AC(AD + DC) = AC^2$.\n\n### Converse Check (Theorem 6.9)\nCheck whether the square of the **longest side** equals the sum of squares of the other two sides; if yes, the angle **opposite the longest side** is $90^\\circ$!",
    "exam_tip_hi": "पाइथागोरस विलोम के OMR प्रश्न ($6\\sqrt{3}, 12, 6$) में हमेशा **सबसे बड़ी भुजा ($12$)** के सामने वाला अक्षर देखें — यदि $AC = 12$ तो $AC$ के सामने का कोण **$\\angle B = 90^\\circ$** होगा!",
    "exam_tip_en": "In converse-Pythagoras MCQs, spot the **longest side** (say $AC = 12$) — the missing letter ($\\angle B$) is the $90^\\circ$ angle!",
    "glossary_terms": [
      {
        "term_hi": "कर्ण (Hypotenuse)",
        "term_en": "Hypotenuse",
        "pronunciation_hi": "कर्ण",
        "definition_hi": "समकोण त्रिभुज में $90^\\circ$ के ठीक सामने स्थित सबसे लंबी भुजा।",
        "definition_en": "The longest side of a right-angled triangle, directly opposite the $90^\\circ$ angle."
      },
      {
        "term_hi": "पाइथागोरस त्रिक (Pythagorean Triplet)",
        "term_en": "Pythagorean Triplet",
        "pronunciation_hi": "पा-इ-था-गो-रस त्रिक",
        "definition_hi": "तीन धनात्मक संख्याएँ $(a, b, c)$ जो $a^2 + b^2 = c^2$ को संतुष्ट करती हैं (जैसे $3, 4, 5$ और $5, 12, 13$)।",
        "definition_en": "Three positive numbers $(a, b, c)$ obeying $a^2 + b^2 = c^2$ (e.g., $3,4,5$ and $5,12,13$)."
      }
    ],
    "quick_check": {
      "q_hi": "एक समचतुर्भुज (Rhombus) के विकर्ण $12\\text{ cm}$ और $16\\text{ cm}$ हैं। इसकी प्रत्येक भुजा की लंबाई क्या होगी?",
      "q_en": "The diagonals of a rhombus are $12\\text{ cm}$ and $16\\text{ cm}$. What is the length of each side?",
      "answer_hi": "समचतुर्भुज के विकर्ण समकोण पर समद्विभाजित करते हैं: आधे विकर्ण $= 6\\text{ cm}$ व $8\\text{ cm} \\implies$ भुजा $= \\sqrt{6^2 + 8^2} = 10\\text{ cm}$।",
      "answer_en": "Half-diagonals are $6\\text{ cm}$ and $8\\text{ cm}$ at $90^\\circ \\implies$ side $= \\sqrt{6^2 + 8^2} = 10\\text{ cm}$."
    }
  },
  {
    "id": "math6-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (NCERT/SCERT बिहार) के संपूर्ण अभ्यास हल एवं प्रमुख संख्यात्मक उदाहरण",
    "heading_en": "5. Complete NCERT/SCERT Bihar Textbook Exercise Solutions & Key Numericals",
    "analogy_hi": "प्रश्नावली 6.1 से 6.5 तक के सबसे महत्वपूर्ण BPT अनुपात, समरूपता, क्षेत्रफल अनुपात और पाइथागोरस के अनुप्रयोगों के सटीक हल यहाँ संकलित हैं।",
    "analogy_en": "Key worked problems across Exercises 6.1–6.5 — BPT segments, shadow similarity, area ratios, ladder distance, and equilateral altitude — are solved cleanly below.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "प्रश्नावली 6.1 – 6.5: प्रमुख संख्यात्मक अभ्यास प्रश्नों का उत्तर-कोश",
      "title_en": "Exercises 6.1 – 6.5: Key Worked Solutions Matrix",
      "headers_hi": [
        "प्रश्नावली / विषय",
        "प्रतिनिधि प्रश्न",
        "मुख्य प्रमेय / सूत्र",
        "अंतिम उत्तर"
      ],
      "headers_en": [
        "Exercise / Topic",
        "Representative Problem",
        "Key Theorem / Formula",
        "Final Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "BPT (Ex 6.2)",
            "DE ∥ BC, AD = x, DB = x-2, AE = x+2, EC = x-1",
            "x/(x-2) = (x+2)/(x-1)",
            "x = 4"
          ],
          "cells_en": [
            "BPT (Ex 6.2)",
            "DE || BC, AD=x, DB=x-2, AE=x+2, EC=x-1",
            "x/(x-2) = (x+2)/(x-1)",
            "x = 4"
          ]
        },
        {
          "cells_hi": [
            "समरूपता (Ex 6.3)",
            "6 m खंभे की छाया 4 m; मीनार की छाया 28 m",
            "AA समरूपता: H/6 = 28/4",
            "मीनार ऊँचाई = 42 m"
          ],
          "cells_en": [
            "Similarity (Ex 6.3)",
            "6 m pole shadow 4 m; tower shadow 28 m",
            "AA Similarity: H/6 = 28/4",
            "Tower height = 42 m"
          ]
        },
        {
          "cells_hi": [
            "क्षेत्रफल (Ex 6.4)",
            "ΔABC ~ ΔDEF, क्षेत्रफल 64 व 121, EF = 15.4",
            "BC/15.4 = √(64/121) = 8/11",
            "BC = 11.2 cm"
          ],
          "cells_en": [
            "Area Ratio (Ex 6.4)",
            "ΔABC ~ ΔDEF, areas 64 & 121, EF = 15.4",
            "BC/15.4 = 8/11",
            "BC = 11.2 cm"
          ]
        },
        {
          "cells_hi": [
            "पाइथागोरस (Ex 6.5)",
            "10 m सीढ़ी 8 m ऊँची खिड़की तक टिकी है",
            "x = √(10² - 8²) = √36",
            "दीवार से दूरी = 6 m"
          ],
          "cells_en": [
            "Pythagoras (Ex 6.5)",
            "10 m ladder reaches 8 m window",
            "x = √(10^2 - 8^2)",
            "Foot distance = 6 m"
          ]
        },
        {
          "cells_hi": [
            "हवाई जहाज (Ex 6.5)",
            "उत्तर 1000 km/h व पश्चिम 1200 km/h (1.5 घंटे)",
            "d = √(1500² + 1800²)",
            "300√61 km"
          ],
          "cells_en": [
            "Two Planes (Ex 6.5)",
            "North 1000 km/h & West 1200 km/h for 1.5 h",
            "d = √(1500^2 + 1800^2)",
            "300√61 km"
          ]
        }
      ]
    },
    "concept_md_hi": "### प्रमुख अभ्यास प्रश्नों के पूर्ण चरणबद्ध हल\n\n**1. BPT बीजगणितीय प्रश्न (BSEB 2020, 2023):** $\\triangle ABC$ में $DE \\parallel BC$ है जहाँ $AD = x, DB = x - 2, AE = x + 2, EC = x - 1$। $x$ ज्ञात करें।\n- थेल्स प्रमेय से: $\\frac{x}{x - 2} = \\frac{x + 2}{x - 1}$\n- तिर्यक गुणा करने पर: $x(x - 1) = (x - 2)(x + 2) \\implies x^2 - x = x^2 - 4 \\implies -x = -4 \\implies x = 4$!\n\n**2. समद्विबाहु समकोण त्रिभुज सिद्ध प्रश्न:** यदि $\\triangle ABC$ में $\\angle C = 90^\\circ$ और $AC = BC$ हो, तो सिद्ध करें $AB^2 = 2AC^2$।\n- पाइथागोरस प्रमेय से: $AB^2 = AC^2 + BC^2$। चूँकि $BC = AC$, अतः $AB^2 = AC^2 + AC^2 = 2AC^2$!\n\n**3. समबाहु त्रिभुज शीर्षलंब संबंध (BSEB 2022, 2024):** भुजा $2a$ वाले समबाहु त्रिभुज $ABC$ में $AD \\perp BC$ खींचने पर $BD = a$ होगा। समकोण $\\triangle ABD$ में:\n$$AD^2 = AB^2 - BD^2 = (2a)^2 - a^2 = 3a^2 \\implies AD = \\sqrt{3}\\,a$$",
    "concept_md_en": "### Step-by-Step Worked Solutions\n\n**1. Algebraic BPT:** $\\frac{x}{x - 2} = \\frac{x + 2}{x - 1} \\implies x^2 - x = x^2 - 4 \\implies x = 4$.\n\n**2. Isosceles Right Triangle ($\\angle C = 90^\\circ, AC = BC$):** $AB^2 = AC^2 + BC^2 = 2AC^2$.\n\n**3. Equilateral Triangle of Side $2a$:** Altitude bisects base ($BD = a$), so $AD = \\sqrt{(2a)^2 - a^2} = \\sqrt{3}\\,a$.",
    "exam_tip_hi": "समचतुर्भुज की भुजाओं के वर्गों का योग उसके विकर्णों के वर्गों के योग के बराबर होता है ($4a^2 = d_1^2 + d_2^2$) — यह 2-अंक का सीधा बोर्ड प्रश्न है!",
    "exam_tip_en": "Remember for any rhombus: $4 \\times \\text{side}^2 = d_1^2 + d_2^2$ — a favourite 2-mark proof and OMR shortcut!",
    "glossary_terms": [
      {
        "term_hi": "शीर्षलंब (Altitude)",
        "term_en": "Altitude",
        "pronunciation_hi": "शीर्-ष-लंब",
        "definition_hi": "त्रिभुज के किसी शीर्ष से सम्मुख भुजा पर खींचा गया $90^\\circ$ का लंब रेखाखंड।",
        "definition_en": "A perpendicular segment dropped from a vertex to the opposite side of a triangle."
      },
      {
        "term_hi": "समलंब चतुर्भुज (Trapezium)",
        "term_en": "Trapezium",
        "pronunciation_hi": "स-म-लंब च-तुर्-भुज",
        "definition_hi": "वह चतुर्भुज जिसकी सम्मुख भुजाओं का ठीक एक युग्म समानांतर हो; इसके विकर्ण समान अनुपात में विभाजित होते हैं।",
        "definition_en": "A quadrilateral with one pair of parallel sides; its diagonals divide each other proportionally."
      }
    ],
    "quick_check": {
      "q_hi": "यदि भुजा $a$ वाले समबाहु त्रिभुज की ऊँचाई $h$ हो, तो $h$ का मान $a$ के पदों में क्या होगा?",
      "q_en": "What is the altitude $h$ of an equilateral triangle of side $a$?",
      "answer_hi": "$h = \\frac{\\sqrt{3}}{2}a$।",
      "answer_en": "$h = \\frac{\\sqrt{3}}{2}a$."
    }
  },
  {
    "id": "math6-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड विगत वर्षों के प्रश्न (BSEB PYQ 2018–2025 मास्टर बैंक)",
    "heading_en": "6. Bihar Board Previous Years Questions (BSEB PYQ 2018–2025 Master Bank)",
    "analogy_hi": "बिहार बोर्ड में **थेल्स प्रमेय (BPT)** या **पाइथागोरस प्रमेय** में से कोई एक 5-अंक का दीर्घ उत्तरीय प्रमेय लगभग हर वर्ष पक्का आता है, साथ ही क्षेत्रफल अनुपात व कोण पहचान पर 4–5 OMR प्रश्न आते हैं!",
    "analogy_en": "Almost every single year, either **Thales Theorem (BPT)** or **Pythagoras Theorem** appears as a 5-mark proof in BSEB, paired with 4–5 OMR MCQs on area ratios and right-angle checks!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB मैट्रिक PYQ (2018–2025) — त्रिभुज अध्याय के सुपर-रिपीट प्रश्न",
      "title_en": "BSEB Matric PYQ (2018–2025) — Most Repeated Triangle Questions",
      "headers_hi": [
        "BSEB वर्ष",
        "पूछा गया प्रश्न",
        "प्रकार / अंक",
        "सटीक उत्तर व कुंजी"
      ],
      "headers_en": [
        "BSEB Year",
        "Question Asked",
        "Type / Marks",
        "Exact Answer & Key"
      ],
      "rows": [
        {
          "cells_hi": [
            "2019, 2021, 2024",
            "दो समरूप त्रिभुजों की भुजाएँ 4 : 9 अनुपात में हैं; क्षेत्रफल अनुपात?",
            "OMR (1M)",
            "16 : 81 (वर्ग करें)"
          ],
          "cells_en": [
            "2019, 2021, 2024",
            "Sides of two similar triangles in ratio 4 : 9; ratio of areas?",
            "OMR (1M)",
            "16 : 81 (square the ratio)"
          ]
        },
        {
          "cells_hi": [
            "2020, 2023, 2025",
            "ΔABC में AB = 6√3, AC = 12, BC = 6 तो ∠B = ?",
            "OMR (1M)",
            "90° (क्योंकि 108 + 36 = 144)"
          ],
          "cells_en": [
            "2020, 2023, 2025",
            "In ΔABC, AB = 6√3, AC = 12, BC = 6, find ∠B",
            "OMR (1M)",
            "90° (since 108 + 36 = 144)"
          ]
        },
        {
          "cells_hi": [
            "2019, 2022, 2024",
            "सभी समबाहु त्रिभुज कैसे होते हैं?",
            "OMR (1M)",
            "समरूप (Similar)"
          ],
          "cells_en": [
            "2019, 2022, 2024",
            "All equilateral triangles are always?",
            "OMR (1M)",
            "Similar"
          ]
        },
        {
          "cells_hi": [
            "2021, 2023",
            "क्षेत्रफल अनुपात 9 : 4 है तो संगत भुजाओं का अनुपात?",
            "OMR (1M)",
            "3 : 2 (वर्गमूल लें)"
          ],
          "cells_en": [
            "2021, 2023",
            "Area ratio is 9 : 4; corresponding side ratio?",
            "OMR (1M)",
            "3 : 2 (square root)"
          ]
        },
        {
          "cells_hi": [
            "2018–2025 (वैकल्पिक वर्ष)",
            "थेल्स प्रमेय (BPT) अथवा पाइथागोरस प्रमेय सिद्ध करें",
            "दीर्घ (5M)",
            "चित्र + दिया है + सिद्ध करना है + रचना + उपपत्ति"
          ],
          "cells_en": [
            "2018–2025 (Alternating)",
            "Prove Thales Theorem (BPT) or Pythagoras Theorem",
            "Long (5M)",
            "Diagram + Given + To Prove + Construction + Proof"
          ]
        }
      ]
    },
    "concept_md_hi": "### 5-अंक के ज्यामिति प्रमेय में पूरे $5/5$ अंक पाने का 5-शीर्षक फॉर्मेट\nबिहार बोर्ड परीक्षक किसी भी प्रमेय में इन 5 भागों पर अलग-अलग अंक देते हैं:\n1. **साफ़ नामांकित आकृति (Figure)** — $1$ अंक\n2. **दिया है (Given)** और **सिद्ध करना है (To Prove)** — $1$ अंक\n3. **रचना (Construction)** — $0.5$ अंक\n4. **उपपत्ति / प्रमाण (Proof)** — $2.5$ अंक (हर चरण के बगल में कोष्ठक में कारण लिखें!)\n\nयदि आप यह 5-शीर्षक ढाँचा अपनाते हैं तो परीक्षक बिना एक भी आधा अंक काटे पूरे **$5/5$** अंक देते हैं!",
    "concept_md_en": "### 5-Heading Format for $5/5$ Marks in Geometry Proofs\nBSEB examiners award marks step-by-step across: (1) Neat Labeled Figure ($1$M), (2) Given & To Prove ($1$M), (3) Construction ($0.5$M), and (4) Rigorous Proof with bracketed reasons ($2.5$M).",
    "exam_tip_hi": "पाइथागोरस और थेल्स दोनों प्रमेयों के चित्र पेंसिल और स्केल से साफ़ बनाएँ तथा रचना वाली रेखाएँ सदैव **बिंदुदार (Dashed)** खींचें!",
    "exam_tip_en": "Draw theorem figures cleanly with pencil & ruler, always showing construction lines as **dashed lines**!",
    "glossary_terms": [
      {
        "term_hi": "उपपत्ति (Proof)",
        "term_en": "Proof",
        "pronunciation_hi": "उ-प-पत्-ति",
        "definition_hi": "ज्ञात प्रमेयों व तर्कसंगत चरणों की सहायता से किसी ज्यामितीय कथन को सत्य सिद्ध करने की प्रक्रिया।",
        "definition_en": "Step-by-step logical derivation proving a geometric theorem from axioms and prior results."
      },
      {
        "term_hi": "रचना (Construction)",
        "term_en": "Construction",
        "pronunciation_hi": "र-च-ना",
        "definition_hi": "उपपत्ति को सरल बनाने के लिए आकृति में जोड़ी गई सहायक बिंदुदार रेखाएँ या लंब।",
        "definition_en": "Auxiliary dashed segments or perpendiculars added to a diagram to complete a proof."
      }
    ],
    "quick_check": {
      "q_hi": "यदि दो समरूप त्रिभुजों की संगत भुजाओं का अनुपात $3 : 5$ है, तो उनके क्षेत्रफलों का अनुपात क्या होगा?",
      "q_en": "If corresponding sides of two similar triangles are in ratio $3 : 5$, what is the ratio of their areas?",
      "answer_hi": "$3^2 : 5^2 = 9 : 25$।",
      "answer_en": "$3^2 : 5^2 = 9 : 25$."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [
    {
      "latex": "DE \\parallel BC \\iff \\frac{AD}{DB} = \\frac{AE}{EC}",
      "label_hi": "थेल्स प्रमेय (BPT) एवं विलोम",
      "label_en": "Thales Theorem (BPT) & Converse",
      "when_to_use_hi": "समानांतर रेखा द्वारा कटी भुजाओं की लंबाई निकालने में",
      "when_to_use_en": "Finding unknown segments cut by a line parallel to a triangle side"
    },
    {
      "latex": "\\frac{\\text{ar}(\\triangle ABC)}{\\text{ar}(\\triangle PQR)} = \\left(\\frac{AB}{PQ}\\right)^2 = \\left(\\frac{m_1}{m_2}\\right)^2",
      "label_hi": "समरूप त्रिभुजों के क्षेत्रफल का अनुपात",
      "label_en": "Ratio of Areas of Similar Triangles",
      "when_to_use_hi": "भुजा/माध्यिका अनुपात से क्षेत्रफल या क्षेत्रफल से भुजा निकालने में",
      "when_to_use_en": "Converting between linear ratios and area ratios of similar triangles"
    },
    {
      "latex": "AC^2 = AB^2 + BC^2",
      "label_hi": "पाइथागोरस प्रमेय (∠B = 90°)",
      "label_en": "Pythagoras Theorem",
      "when_to_use_hi": "समकोण त्रिभुज की तीसरी भुजा निकालने व 90° कोण सिद्ध करने में",
      "when_to_use_en": "Computing sides of right triangles or testing right angles"
    },
    {
      "latex": "h = \\frac{\\sqrt{3}}{2}a, \\qquad 4a^2 = d_1^2 + d_2^2",
      "label_hi": "समबाहु ऊँचाई व समचतुर्भुज विकर्ण संबंध",
      "label_en": "Equilateral Altitude & Rhombus Diagonal Rule",
      "when_to_use_hi": "समबाहु त्रिभुज व समचतुर्भुज के त्वरित प्रश्नों में",
      "when_to_use_en": "Quick equilateral triangle and rhombus calculations"
    }
  ],
  "key_dates_or_facts": [
    {
      "tag": "Always ~",
      "fact_hi": "सभी वृत्त, सभी वर्ग और सभी समबाहु त्रिभुज सदैव समरूप होते हैं।",
      "fact_en": "All circles, all squares, and all equilateral triangles are always similar."
    },
    {
      "tag": "Perimeter",
      "fact_hi": "दो समरूप त्रिभुजों के परिमापों का अनुपात संगत भुजाओं के अनुपात के बराबर होता है (वर्ग नहीं!)।",
      "fact_en": "Perimeter ratio equals side ratio directly (no squaring!)."
    },
    {
      "tag": "Converse",
      "fact_hi": "सबसे बड़ी भुजा का वर्ग = अन्य दो वर्गों का योग ⇒ बड़ी भुजा के सामने का कोण 90°।",
      "fact_en": "Longest side squared equals sum of other two squares => angle opposite longest side is 90 deg."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "क्षेत्रफल अनुपात देकर भुजा अनुपात पूछने पर वर्गमूल की जगह वर्ग कर देना।",
      "mistake_en": "Squaring instead of taking square root when finding side ratio from area ratio.",
      "fix_hi": "भुजा छोटी इकाई है (cm) और क्षेत्रफल वर्ग इकाई (cm²): क्षेत्रफल → भुजा हमेशा वर्गमूल!",
      "fix_en": "Sides are linear (cm), areas are squared (cm^2): area to side ALWAYS takes square root!"
    },
    {
      "mistake_hi": "BPT में AD/AB की जगह AD/DB मानकर गलत अनुपात लिख देना।",
      "mistake_en": "Mixing up AD/DB with AD/AB in BPT proportions.",
      "fix_hi": "दोनों तरफ एक ही पैटर्न रखें: या तो ऊपर/नीचे (AD/DB = AE/EC), या ऊपर/पूरा (AD/AB = AE/AC)।",
      "fix_en": "Keep both sides consistent: part/part (AD/DB = AE/EC) or part/whole (AD/AB = AE/AC)."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "थेल्स प्रमेय (BPT) व पाइथागोरस प्रमेय की 5-अंक सिद्धि",
      "topic_en": "5-Mark Proofs: Thales & Pythagoras Theorems",
      "years": [
        "2018",
        "2020",
        "2022",
        "2024",
        "2025"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "समरूप त्रिभुजों का क्षेत्रफल व भुजा अनुपात",
      "topic_en": "Area & Side Ratios of Similar Triangles",
      "years": [
        "2019",
        "2021",
        "2023",
        "2024",
        "2025"
      ],
      "expected_marks": 3
    },
    {
      "topic_hi": "BPT संख्यात्मक प्रश्न व समकोण जाँच",
      "topic_en": "BPT Numericals & Right-Angle Verification",
      "years": [
        "2020",
        "2022",
        "2023",
        "2024"
      ],
      "expected_marks": 2
    }
  ]
}$json$::jsonb,
  $json${"hindi_reviewed":true,"english_reviewed":true,"visuals_count":6,"analogy_count":6,"bseb_pyq_mapped":true,"syllabus_year":"2026-27"}$json$::jsonb,
  'PUBLISHED',
  1
) ON CONFLICT (chapter_id) DO UPDATE SET
  mindmap_json        = EXCLUDED.mindmap_json,
  sections_json       = EXCLUDED.sections_json,
  board_capsule_json  = EXCLUDED.board_capsule_json,
  quality_checks_json = EXCLUDED.quality_checks_json,
  status              = EXCLUDED.status,
  version             = EXCLUDED.version;

INSERT INTO public.lesson_plans (
  chapter_id, duration_periods, objectives_hi, objectives_en,
  teaching_steps_json, blackboard_points_json, classroom_activities_json, homework_json, common_student_misconceptions_json
) VALUES (
  'bseb-10-math-ch6',
  3,
  'छात्र थेल्स प्रमेय (BPT) व पाइथागोरस प्रमेय को शुद्ध ज्यामितीय चरणों में सिद्ध कर सकेंगे, AA/SSS/SAS कसौटियाँ लगा सकेंगे तथा क्षेत्रफल अनुपात व BPT संख्यात्मक हल कर सकेंगे।',
  'Students will prove Thales and Pythagoras theorems cleanly, apply AA/SSS/SAS similarity criteria, and solve BPT, area-ratio, and right-triangle problems.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "समरूपता की समझ एवं थेल्स प्रमेय (BPT) की 5-अंक सिद्धि",
    "phase_en": "Similarity Concept & 5-Mark Thales Theorem Proof",
    "teacher_action_hi": "ब्लैकबोर्ड पर रंगीन चाक से ΔABC व DE || BC बनाकर 5-शीर्षक फॉर्मेट (चित्र, दिया है, सिद्ध करना है, रचना, उपपत्ति) में थेल्स प्रमेय सिद्ध कराएँ।",
    "teacher_action_en": "Prove Thales Theorem on the board using the 5-heading BSEB format with dashed construction altitudes.",
    "student_check_hi": "पूछें: ar(ΔBDE) = ar(ΔCDE) क्यों बराबर होते हैं? (समान आधार DE व समानांतर रेखाओं के बीच!)",
    "student_check_en": "Ask: Why is ar(ΔBDE) = ar(ΔCDE)? (Same base DE between parallel lines!)"
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "AA/SSS/SAS समरूपता कसौटियाँ और क्षेत्रफल अनुपात प्रमेय",
    "phase_en": "Similarity Criteria & Area Ratio Theorem",
    "teacher_action_hi": "खंभे की छाया वाले सवाल से AA समरूपता और भुजा 2× होने पर क्षेत्रफल 4× होने के चित्र से क्षेत्रफल प्रमेय स्पष्ट करें।",
    "teacher_action_en": "Use pole-shadow problems for AA similarity and a 2x scaled triangle grid to make the squared area ratio intuitive.",
    "student_check_hi": "क्षेत्रफल अनुपात 64 : 121 देकर तुरंत भुजा अनुपात पूछें।",
    "student_check_en": "Give area ratio 64 : 121 and ask for side ratio immediately."
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "पाइथागोरस प्रमेय (5-अंक सिद्धि), विलोम व सीढ़ी/समचतुर्भुज प्रश्न",
    "phase_en": "Pythagoras Theorem Proof, Converse & Applications",
    "teacher_action_hi": "ΔABC में BD ⊥ AC खींचकर दो समरूप जोड़े (ΔADB ~ ΔABC व ΔBDC ~ ΔABC) से AB² + BC² = AC² सिद्ध कराएँ।",
    "teacher_action_en": "Prove AB^2 + BC^2 = AC^2 via altitude BD ⊥ AC and verify right angles using the converse.",
    "student_check_hi": "भुजाएँ 6√3, 12, 6 देकर समकोण वाला शीर्ष पहचानवाएँ।",
    "student_check_en": "Have students identify the 90-degree vertex for sides 6sqrt(3), 12, 6."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड कुंजी (त्रिभुज)",
    "heading_en": "Blackboard Key (Triangles)",
    "points_hi": [
      "थेल्स प्रमेय (BPT): DE ∥ BC ⇔ AD/DB = AE/EC",
      "समरूपता कसौटियाँ: AA/AAA, SSS, SAS",
      "क्षेत्रफल अनुपात = (संगत भुजा का अनुपात)² = (माध्यिका अनुपात)²",
      "पाइथागोरस प्रमेय: ∠B = 90° ⇔ AC² = AB² + BC²"
    ],
    "points_en": [
      "Thales Theorem: DE || BC <=> AD/DB = AE/EC",
      "Similarity criteria: AA/AAA, SSS, SAS",
      "Area ratio = (side ratio)^2 = (median ratio)^2",
      "Pythagoras: ∠B = 90° <=> AC^2 = AB^2 + BC^2"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "कागज़ मोड़कर थेल्स सत्यापन (Paper-Fold BPT Lab)",
    "title_en": "Paper-Fold BPT Verification Lab",
    "materials_hi": "रफ़ कॉपी का कागज़, स्केल और पेंसिल",
    "materials_en": "Notebook sheet, ruler, and pencil",
    "steps_hi": "छात्र कागज़ पर कोई भी त्रिभुज काटें, आधार के समानांतर मोड़कर रेखा DE बनाएँ और स्केल से AD, DB, AE, EC नापकर दोनों अनुपात बराबर सत्यापित करें।",
    "steps_en": "Students draw a triangle, fold a line DE parallel to base BC, measure AD, DB, AE, EC with a ruler, and verify AD/DB ≈ AE/EC."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "यदि ΔABC में DE ∥ BC, AD = 3 cm, DB = 6 cm, AE = 4 cm तो EC ज्ञात करें; तथा भुजा अनुपात 5:7 पर क्षेत्रफल अनुपात लिखें।",
    "task_en": "Find EC if DE || BC with AD=3, DB=6, AE=4; find area ratio for side ratio 5:7."
  },
  {
    "level": "BOARD",
    "task_hi": "थेल्स प्रमेय (BPT) को स्वच्छ चित्र सहित पूर्ण 5-शीर्षक प्रारूप में सिद्ध करें।",
    "task_en": "Write the complete 5-heading proof of Thales Theorem (BPT) with a neat diagram."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "सिद्ध करें कि किसी समचतुर्भुज की भुजाओं के वर्गों का योग उसके विकर्णों के वर्गों के योग के बराबर होता है।",
    "task_en": "Prove that the sum of squares of the sides of a rhombus equals the sum of squares of its diagonals."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र क्षेत्रफल अनुपात की तरह परिमाप अनुपात को भी वर्ग (Square) कर देते हैं।",
    "misconception_en": "Students square the side ratio when asked for the ratio of perimeters.",
    "correction_hi": "स्पष्ट करें कि परिमाप एक लंबाई (1D) है, अतः परिमाप अनुपात सीधे भुजा अनुपात के बराबर होता है — केवल क्षेत्रफल (2D) वर्ग होता है।",
    "correction_en": "Clarify perimeter is a 1D length (linear ratio), while only 2D area uses the squared ratio."
  }
]$json$::jsonb
) ON CONFLICT (chapter_id) DO UPDATE SET
  duration_periods                   = EXCLUDED.duration_periods,
  objectives_hi                      = EXCLUDED.objectives_hi,
  objectives_en                      = EXCLUDED.objectives_en,
  teaching_steps_json                = EXCLUDED.teaching_steps_json,
  blackboard_points_json             = EXCLUDED.blackboard_points_json,
  classroom_activities_json          = EXCLUDED.classroom_activities_json,
  homework_json                      = EXCLUDED.homework_json,
  common_student_misconceptions_json = EXCLUDED.common_student_misconceptions_json;

INSERT INTO public.questions (
  id, subject_id, chapter_id, topic_tag, bank_pool, question_type, difficulty_tier, exam_year_tag,
  q_hi, q_en, options_json, correct_option, clue_hi, clue_en, explanation_hi, explanation_en,
  model_answer_hi, model_answer_en, memory_cues_json, marking_scheme_json, visual_asset_json, is_published
) VALUES
  (
    '10000020-0006-4000-8000-000000000001', 'bseb-10-math', 'bseb-10-math-ch6', 'Thales Theorem (BPT)', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2024',
    'थेल्स प्रमेय (आधारभूत समानुपातिकता प्रमेय) का कथन व सूत्र क्या है?',
    'State Thales Theorem (Basic Proportionality Theorem) and its formula.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "त्रिभुज ABC में यदि भुजा BC के समानांतर रेखा DE अन्य दो भुजाओं AB व AC को काटे, तो क्या अनुपात बराबर होते हैं?",
  "front_en": "In ΔABC, if DE || BC meets AB at D and AC at E, what proportions hold?",
  "back_hi": "AD / DB = AE / EC (तथा उपप्रमेय: AD / AB = AE / AC)। इसका विलोम: यदि AD/DB = AE/EC हो तो DE ∥ BC होता है।",
  "back_en": "AD/DB = AE/EC (and corollary AD/AB = AE/AC). Converse: if AD/DB = AE/EC then DE || BC.",
  "mnemonic_hi": "समानांतर रेखा = बराबर बँटवारा (ऊपर/नीचे = ऊपर/नीचे)!",
  "mnemonic_en": "Parallel line => Equal split (top/bottom = top/bottom)!",
  "formula_latex": "DE \\parallel BC \\iff \\frac{AD}{DB} = \\frac{AE}{EC}"
}$json$::jsonb,
    true
  ),
  (
    '10000020-0006-4000-8000-000000000002', 'bseb-10-math', 'bseb-10-math-ch6', 'Area Ratio Theorem', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2023',
    'दो समरूप त्रिभुजों के क्षेत्रफलों और संगत भुजाओं के बीच क्या संबंध है?',
    'What is the relation between areas and corresponding sides of two similar triangles?',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "यदि ΔABC ~ ΔPQR हो, तो उनके क्षेत्रफलों का अनुपात संगत भुजाओं से कैसे जुड़ा होता है?",
  "front_en": "If ΔABC ~ ΔPQR, how does ar(ΔABC)/ar(ΔPQR) relate to their corresponding sides?",
  "back_hi": "क्षेत्रफलों का अनुपात संगत भुजाओं के वर्गों के अनुपात के बराबर होता है: ar(ΔABC)/ar(ΔPQR) = (AB/PQ)² = (BC/QR)² = (CA/RP)²।",
  "back_en": "Ratio of areas equals the square of the ratio of corresponding sides: ar(ΔABC)/ar(ΔPQR) = (AB/PQ)^2.",
  "mnemonic_hi": "भुजा → क्षेत्रफल = वर्ग करो; क्षेत्रफल → भुजा = वर्गमूल लो!",
  "mnemonic_en": "Sides to Area = Square; Area to Sides = Square Root!",
  "formula_latex": "\\frac{\\text{ar}(\\triangle ABC)}{\\text{ar}(\\triangle PQR)} = \\left(\\frac{AB}{PQ}\\right)^2"
}$json$::jsonb,
    true
  ),
  (
    '10000020-0006-4000-8000-000000000003', 'bseb-10-math', 'bseb-10-math-ch6', 'Triangle Theorems Match', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2024',
    'प्रत्येक ज्यामितीय प्रमेय या तथ्य को उसके सटीक सूत्र से मिलाएँ:',
    'Match each triangle theorem or fact to its exact formula:',
    NULL, NULL,
    'थेल्स = अनुपात, क्षेत्रफल = वर्ग, पाइथागोरस = कर्ण², समबाहु ऊँचाई = (√3/2)a।', 'BPT = side ratio, Area = squared ratio, Pythagoras = hyp^2, equilateral altitude = (sqrt(3)/2)a.',
    'थेल्स प्रमेय AD/DB = AE/EC, समरूप क्षेत्रफल प्रमेय (AB/PQ)², पाइथागोरस AC² = AB² + BC² तथा समबाहु त्रिभुज की ऊँचाई (√3/2)a होती है।', 'BPT gives AD/DB = AE/EC, Area theorem gives (AB/PQ)^2, Pythagoras gives AC^2 = AB^2 + BC^2, and equilateral altitude is (sqrt(3)/2)a.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "प्रमेय को उसके सही गणितीय सूत्र से मिलाएँ",
  "instruction_en": "Match each theorem to its exact mathematical statement",
  "pairs": [
    {
      "id": "t1",
      "left_hi": "थेल्स प्रमेय (DE ∥ BC)",
      "left_en": "Thales Theorem (DE || BC)",
      "right_hi": "AD / DB = AE / EC",
      "right_en": "AD / DB = AE / EC"
    },
    {
      "id": "t2",
      "left_hi": "समरूप त्रिभुजों का क्षेत्रफल अनुपात",
      "left_en": "Area ratio of similar triangles",
      "right_hi": "(संगत भुजा का अनुपात)²",
      "right_en": "(Ratio of corresponding sides)^2"
    },
    {
      "id": "t3",
      "left_hi": "पाइथागोरस प्रमेय (∠B = 90°)",
      "left_en": "Pythagoras Theorem (∠B = 90°)",
      "right_hi": "AC² = AB² + BC²",
      "right_en": "AC^2 = AB^2 + BC^2"
    },
    {
      "id": "t4",
      "left_hi": "समबाहु त्रिभुज (भुजा a) का शीर्षलंब",
      "left_en": "Altitude of equilateral triangle (side a)",
      "right_hi": "(√3 / 2) a",
      "right_en": "(√3 / 2) a"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000020-0006-4000-8000-000000000004', 'bseb-10-math', 'bseb-10-math-ch6', 'BPT Numerical Diagram', 'PRACTICE', 'DIAGRAM_LABEL', 'BOARD', 'BSEB 2023',
    'दिए गए $\triangle ABC$ में $DE \parallel BC$ है जहाँ $AD = 3\text{ cm}, DB = 6\text{ cm}$ और $AE = 4\text{ cm}$ है। आकृति के बिंदु (1), (2) और (3) के सही मान पहचानें:',
    'In $\triangle ABC$ with $DE \parallel BC$, $AD = 3\text{ cm}, DB = 6\text{ cm}, AE = 4\text{ cm}$. Identify labeled values (1), (2), and (3):',
    NULL, NULL,
    'थेल्स प्रमेय से $\frac{3}{6} = \frac{4}{EC} \implies EC = 8\text{ cm}$, तथा $AC = AE + EC = 12\text{ cm}$।', 'By BPT, $\frac{3}{6} = \frac{4}{EC} \implies EC = 8\text{ cm}$ and full side $AC = 4 + 8 = 12\text{ cm}$.',
    '$AD/DB = 3/6 = 1/2$, अतः $EC = 8\text{ cm}$, $AC = 12\text{ cm}$, और $DE$ आधार $BC$ के समानांतर रेखाखंड है।', '$AD/DB = 1/2$ yields $EC = 8\text{ cm}$ and $AC = 12\text{ cm}$, with $DE \parallel BC$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "DIAGRAM_LABEL",
  "instruction_hi": "आकृति के चिह्नित भागों (1), (2) और (3) का सही मान चुनें",
  "instruction_en": "Select the correct value for labeled positions (1), (2), and (3)",
  "diagram": {
    "type": "SVG_DIAGRAM",
    "title_hi": "BPT अभ्यास आकृति: ΔABC में DE ∥ BC",
    "title_en": "BPT Practice Diagram: DE || BC in ΔABC",
    "caption_hi": "दिया है: AD = 3 cm, DB = 6 cm, AE = 4 cm",
    "caption_en": "Given: AD = 3 cm, DB = 6 cm, AE = 4 cm",
    "viewBox": "0 0 560 250",
    "elements": [
      {
        "kind": "polygon",
        "points": "280,25 110,220 450,220",
        "fill": "#F8FAFC",
        "stroke": "#1E3A8A",
        "strokeWidth": 2.5
      },
      {
        "kind": "line",
        "x1": 223,
        "y1": 90,
        "x2": 337,
        "y2": 90,
        "stroke": "#059669",
        "strokeWidth": 3
      },
      {
        "kind": "label",
        "x": 280,
        "y": 18,
        "text_hi": "A",
        "text_en": "A",
        "fill": "#1E3A8A",
        "fontSize": 15,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "label",
        "x": 96,
        "y": 226,
        "text_hi": "B",
        "text_en": "B",
        "fill": "#1E3A8A",
        "fontSize": 15,
        "anchor": "end",
        "bold": true
      },
      {
        "kind": "label",
        "x": 464,
        "y": 226,
        "text_hi": "C",
        "text_en": "C",
        "fill": "#1E3A8A",
        "fontSize": 15,
        "anchor": "start",
        "bold": true
      },
      {
        "kind": "label",
        "x": 205,
        "y": 92,
        "text_hi": "D",
        "text_en": "D",
        "fill": "#047857",
        "fontSize": 14,
        "anchor": "end",
        "bold": true
      },
      {
        "kind": "label",
        "x": 355,
        "y": 92,
        "text_hi": "E",
        "text_en": "E",
        "fill": "#047857",
        "fontSize": 14,
        "anchor": "start",
        "bold": true
      },
      {
        "kind": "label",
        "x": 235,
        "y": 60,
        "text_hi": "3 cm",
        "text_en": "3 cm",
        "fill": "#334155",
        "fontSize": 12,
        "anchor": "end",
        "bold": true
      },
      {
        "kind": "label",
        "x": 152,
        "y": 162,
        "text_hi": "6 cm",
        "text_en": "6 cm",
        "fill": "#334155",
        "fontSize": 12,
        "anchor": "end",
        "bold": true
      },
      {
        "kind": "label",
        "x": 325,
        "y": 60,
        "text_hi": "4 cm",
        "text_en": "4 cm",
        "fill": "#334155",
        "fontSize": 12,
        "anchor": "start",
        "bold": true
      },
      {
        "kind": "circle",
        "cx": 280,
        "cy": 90,
        "r": 14,
        "fill": "#ECFDF5",
        "stroke": "#059669",
        "strokeWidth": 2
      },
      {
        "kind": "label",
        "x": 280,
        "y": 95,
        "text_hi": "(1)",
        "text_en": "(1)",
        "fill": "#047857",
        "fontSize": 12,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "circle",
        "cx": 396,
        "cy": 158,
        "r": 15,
        "fill": "#FFFBEB",
        "stroke": "#D97706",
        "strokeWidth": 2
      },
      {
        "kind": "label",
        "x": 396,
        "y": 163,
        "text_hi": "(2)",
        "text_en": "(2)",
        "fill": "#B45309",
        "fontSize": 12,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "circle",
        "cx": 470,
        "cy": 118,
        "r": 15,
        "fill": "#EFF6FF",
        "stroke": "#1E3A8A",
        "strokeWidth": 2
      },
      {
        "kind": "label",
        "x": 470,
        "y": 123,
        "text_hi": "(3)",
        "text_en": "(3)",
        "fill": "#1E3A8A",
        "fontSize": 12,
        "anchor": "middle",
        "bold": true
      }
    ]
  },
  "hotspots": [
    {
      "id": "tr-h1",
      "x": 280,
      "y": 90,
      "label_code": "1",
      "answer_hi": "समानांतर रेखा (DE ∥ BC)",
      "answer_en": "Parallel line (DE || BC)",
      "options_hi": [
        "समानांतर रेखा (DE ∥ BC)",
        "EC = 8 cm",
        "पूरी भुजा AC = 12 cm"
      ],
      "options_en": [
        "Parallel line (DE || BC)",
        "EC = 8 cm",
        "Full side AC = 12 cm"
      ]
    },
    {
      "id": "tr-h2",
      "x": 396,
      "y": 158,
      "label_code": "2",
      "answer_hi": "EC = 8 cm",
      "answer_en": "EC = 8 cm",
      "options_hi": [
        "समानांतर रेखा (DE ∥ BC)",
        "EC = 8 cm",
        "पूरी भुजा AC = 12 cm"
      ],
      "options_en": [
        "Parallel line (DE || BC)",
        "EC = 8 cm",
        "Full side AC = 12 cm"
      ]
    },
    {
      "id": "tr-h3",
      "x": 470,
      "y": 118,
      "label_code": "3",
      "answer_hi": "पूरी भुजा AC = 12 cm",
      "answer_en": "Full side AC = 12 cm",
      "options_hi": [
        "समानांतर रेखा (DE ∥ BC)",
        "EC = 8 cm",
        "पूरी भुजा AC = 12 cm"
      ],
      "options_en": [
        "Parallel line (DE || BC)",
        "EC = 8 cm",
        "Full side AC = 12 cm"
      ]
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000020-0006-4000-8000-000000000005', 'bseb-10-math', 'bseb-10-math-ch6', 'Pythagoras Statement', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB 2022',
    'पाइथागोरस प्रमेय का हिंदी सूत्र सही क्रम में बनाएँ:',
    'Assemble the Pythagoras Theorem formula in Hindi in exact order:',
    NULL, NULL,
    'बाएँ पक्ष में कर्ण² होता है।', 'Hypotenuse squared stands on the left side.',
    'समकोण त्रिभुज में: कर्ण² = लंब² + आधार²।', 'In a right triangle: Hypotenuse^2 = Perpendicular^2 + Base^2.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "सही शब्दों को क्रमबद्ध कर पाइथागोरस सूत्र बनाएँ",
  "prompt_en": "Order the tokens to form the Pythagoras Theorem formula",
  "grammar_formula": "कर्ण² = लंब² + आधार²",
  "tokens": [
    "कर्ण²",
    "=",
    "लंब²",
    "+",
    "आधार²"
  ],
  "distractors": [
    "−",
    "×",
    "परिमाप"
  ],
  "correct_sentence": "कर्ण² = लंब² + आधार²",
  "pronunciation_hi": "कर्ण का वर्ग ब-रा-बर लंब का वर्ग प्-लस आ-धार का वर्ग"
}$json$::jsonb,
    true
  ),
  (
    '10000020-0006-4000-8000-000000000006', 'bseb-10-math', 'bseb-10-math-ch6', 'Ladder Pythagoras Application', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2024',
    'बिहार के एक गाँव में $13\text{ m}$ लंबी बाँस की सीढ़ी एक ऊर्ध्वाधर दीवार पर $12\text{ m}$ ऊँची छत तक टिकी है। सीढ़ी के निचले सिरे की दीवार के आधार से दूरी ज्ञात करने की सही गणना चुनें:',
    'A $13\text{ m}$ bamboo ladder leans against a vertical wall reaching $12\text{ m}$ high. Choose the right calculation for the distance of its foot from the wall:',
    NULL, NULL,
    'सीढ़ी समकोण त्रिभुज का **कर्ण ($13\text{ m}$)** है, दीवार लंब ($12\text{ m}$) है; आधार $= \sqrt{13^2 - 12^2}$।', 'The ladder is the hypotenuse ($13\text{ m}$), wall is $12\text{ m}$; base $= \sqrt{13^2 - 12^2}$.',
    'पाइथागोरस प्रमेय से आधार $= \sqrt{13^2 - 12^2} = \sqrt{169 - 144} = \sqrt{25} = 5\text{ m}$।', 'By Pythagoras Theorem, base $= \sqrt{169 - 144} = \sqrt{25} = 5\text{ m}$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "PICTURE_GRAMMAR",
  "scene_title_hi": "दीवार पर टिकी सीढ़ी — पाइथागोरस प्रयोगशाला",
  "scene_title_en": "Ladder Against Wall — Pythagoras Lab",
  "prompt_hi": "कर्ण = 13 m और ऊँचाई = 12 m के लिए दीवार से दूरी की सही विधि चुनें:",
  "prompt_en": "Pick the right calculation for foot distance given hypotenuse = 13 m and height = 12 m:",
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "√(13² + 12²) = √313 m (जोड़ दिया)",
      "label_en": "√(13^2 + 12^2) = √313 m"
    },
    {
      "id": "c2",
      "icon": "Sigma",
      "label_hi": "√(13² − 12²) = √25 = 5 m (सही पाइथागोरस त्रिक)",
      "label_en": "√(13^2 - 12^2) = √25 = 5 m"
    },
    {
      "id": "c3",
      "icon": "PenTool",
      "label_hi": "13 − 12 = 1 m",
      "label_en": "13 - 12 = 1 m"
    },
    {
      "id": "c4",
      "icon": "List",
      "label_hi": "(13 + 12) / 2 = 12.5 m",
      "label_en": "(13 + 12) / 2 = 12.5 m"
    }
  ],
  "correct_choice_id": "c2"
}$json$::jsonb,
    true
  ),
  (
    '10000020-0006-4000-8000-000000000007', 'bseb-10-math', 'bseb-10-math-ch6', 'Always Similar Figures', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'सभी समबाहु त्रिभुज (Equilateral Triangles) सदैव कैसे होते हैं?',
    'All equilateral triangles are always:',
    $json$[{"key":"A","text_hi":"समरूप (Similar)","text_en":"Similar"},{"key":"B","text_hi":"सर्वांगसम (Congruent)","text_en":"Congruent"},{"key":"C","text_hi":"समकोण (Right-angled)","text_en":"Right-angled"},{"key":"D","text_hi":"असमरूप (Non-similar)","text_en":"Non-similar"}]$json$::jsonb, 'A',
    'प्रत्येक समबाहु त्रिभुज के तीनों कोण $60^\circ$ के होते हैं।', 'Every equilateral triangle has all three angles equal to $60^\circ$.',
    'तीनों कोण $60^\circ$ होने से AAA कसौटी के अनुसार सभी समबाहु त्रिभुज सदैव समरूप होते हैं (माप अलग हो सकती है, अतः हमेशा सर्वांगसम नहीं)।', 'All angles being $60^\circ$ guarantees AAA similarity for every pair of equilateral triangles.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0006-4000-8000-000000000008', 'bseb-10-math', 'bseb-10-math-ch6', 'Area Ratio from Sides', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'दो समरूप त्रिभुजों की संगत भुजाएँ $4 : 9$ के अनुपात में हैं। इन त्रिभुजों के क्षेत्रफलों का अनुपात क्या होगा?',
    'Sides of two similar triangles are in the ratio $4 : 9$. What is the ratio of their areas?',
    $json$[{"key":"A","text_hi":"$2 : 3$","text_en":"$2 : 3$"},{"key":"B","text_hi":"$16 : 81$","text_en":"$16 : 81$"},{"key":"C","text_hi":"$4 : 9$","text_en":"$4 : 9$"},{"key":"D","text_hi":"$81 : 16$","text_en":"$81 : 16$"}]$json$::jsonb, 'B',
    'क्षेत्रफलों का अनुपात $=$ संगत भुजाओं के अनुपात का वर्ग ($4^2 : 9^2$) होता है।', 'Square the side ratio $4 : 9$.',
    '$4^2 : 9^2 = 16 : 81$।', '$4^2 : 9^2 = 16 : 81$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0006-4000-8000-000000000009', 'bseb-10-math', 'bseb-10-math-ch6', 'Sides from Area Ratio', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    'दो समरूप त्रिभुजों के क्षेत्रफलों का अनुपात $64 : 121$ है। उनकी संगत भुजाओं का अनुपात क्या होगा?',
    'The areas of two similar triangles are in ratio $64 : 121$. What is the ratio of their corresponding sides?',
    $json$[{"key":"A","text_hi":"$64 : 121$","text_en":"$64 : 121$"},{"key":"B","text_hi":"$11 : 8$","text_en":"$11 : 8$"},{"key":"C","text_hi":"$8 : 11$","text_en":"$8 : 11$"},{"key":"D","text_hi":"$4 : 11$","text_en":"$4 : 11$"}]$json$::jsonb, 'C',
    'क्षेत्रफल से भुजा निकालने के लिए वर्गमूल लें।', 'Take square roots of $64$ and $121$.',
    '$\sqrt{64} : \sqrt{121} = 8 : 11$।', '$\sqrt{64} : \sqrt{121} = 8 : 11$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0006-4000-8000-000000000010', 'bseb-10-math', 'bseb-10-math-ch6', 'Converse of Pythagoras', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2025',
    '$\triangle ABC$ में $AB = 6\sqrt{3}\text{ cm}, AC = 12\text{ cm}$ और $BC = 6\text{ cm}$ है, तो कोण $\angle B$ कितना होगा?',
    'In $\triangle ABC$, $AB = 6\sqrt{3}\text{ cm}, AC = 12\text{ cm},$ and $BC = 6\text{ cm}$. What is $\angle B$?',
    $json$[{"key":"A","text_hi":"$120^\\circ$","text_en":"$120^\\circ$"},{"key":"B","text_hi":"$60^\\circ$","text_en":"$60^\\circ$"},{"key":"C","text_hi":"$45^\\circ$","text_en":"$45^\\circ$"},{"key":"D","text_hi":"$90^\\circ$","text_en":"$90^\\circ$"}]$json$::jsonb, 'D',
    '$AB^2 + BC^2$ की तुलना सबसे बड़ी भुजा $AC^2$ से करें।', 'Compare $AB^2 + BC^2$ against $AC^2$.',
    '$AB^2 + BC^2 = (6\sqrt{3})^2 + 6^2 = 108 + 36 = 144 = 12^2 = AC^2$। पाइथागोरस के विलोम से $\angle B = 90^\circ$।', '$108 + 36 = 144 = AC^2$, so by converse of Pythagoras Theorem, $\angle B = 90^\circ$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0006-4000-8000-000000000011', 'bseb-10-math', 'bseb-10-math-ch6', 'BPT Segment Calculation', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2023',
    '$\triangle ABC$ में $DE \parallel BC$ है। यदि $\frac{AD}{DB} = \frac{3}{5}$ और $AC = 4.8\text{ cm}$ हो, तो $AE$ कितना होगा?',
    'In $\triangle ABC$, $DE \parallel BC$. If $\frac{AD}{DB} = \frac{3}{5}$ and $AC = 4.8\text{ cm}$, what is $AE$?',
    $json$[{"key":"A","text_hi":"$1.8\\text{ cm}$","text_en":"$1.8\\text{ cm}$"},{"key":"B","text_hi":"$3.0\\text{ cm}$","text_en":"$3.0\\text{ cm}$"},{"key":"C","text_hi":"$2.4\\text{ cm}$","text_en":"$2.4\\text{ cm}$"},{"key":"D","text_hi":"$2.0\\text{ cm}$","text_en":"$2.0\\text{ cm}$"}]$json$::jsonb, 'A',
    'यहाँ पूरा $AC$ दिया है, अतः $\frac{AD}{AB} = \frac{3}{3+5} = \frac{3}{8} = \frac{AE}{4.8}$ लगाएँ!', 'Use the part/whole form $\frac{AD}{AB} = \frac{3}{8} = \frac{AE}{4.8}$.',
    '$\frac{AE}{4.8} = \frac{3}{3 + 5} = \frac{3}{8} \implies AE = 3 \times 0.6 = 1.8\text{ cm}$।', '$\frac{AE}{4.8} = \frac{3}{8} \implies AE = 1.8\text{ cm}$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0006-4000-8000-000000000012', 'bseb-10-math', 'bseb-10-math-ch6', 'Similar Triangles Angle', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2022',
    'यदि $\triangle ABC \sim \triangle DEF$, $\angle A = 47^\circ$ तथा $\angle E = 83^\circ$ हो, तो $\angle C$ का मान क्या होगा?',
    'If $\triangle ABC \sim \triangle DEF$, $\angle A = 47^\circ,$ and $\angle E = 83^\circ$, what is $\angle C$?',
    $json$[{"key":"A","text_hi":"$60^\\circ$","text_en":"$60^\\circ$"},{"key":"B","text_hi":"$50^\\circ$","text_en":"$50^\\circ$"},{"key":"C","text_hi":"$70^\\circ$","text_en":"$70^\\circ$"},{"key":"D","text_hi":"$80^\\circ$","text_en":"$80^\\circ$"}]$json$::jsonb, 'B',
    'संगतता से $\angle B = \angle E = 83^\circ$ होगा।', 'Correspondence gives $\angle B = \angle E = 83^\circ$.',
    '$\angle C = 180^\circ - (47^\circ + 83^\circ) = 180^\circ - 130^\circ = 50^\circ$।', '$\angle C = 180^\circ - 130^\circ = 50^\circ$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0006-4000-8000-000000000013', 'bseb-10-math', 'bseb-10-math-ch6', 'Perimeter Ratio', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    'दो समरूप त्रिभुजों के परिमाप क्रमशः $30\text{ cm}$ और $20\text{ cm}$ हैं। यदि पहले त्रिभुज की एक भुजा $12\text{ cm}$ हो, तो दूसरे त्रिभुज की संगत भुजा क्या होगी?',
    'Perimeters of two similar triangles are $30\text{ cm}$ and $20\text{ cm}$. If one side of the first is $12\text{ cm}$, what is the corresponding side of the second?',
    $json$[{"key":"A","text_hi":"$6\\text{ cm}$","text_en":"$6\\text{ cm}$"},{"key":"B","text_hi":"$9\\text{ cm}$","text_en":"$9\\text{ cm}$"},{"key":"C","text_hi":"$8\\text{ cm}$","text_en":"$8\\text{ cm}$"},{"key":"D","text_hi":"$10\\text{ cm}$","text_en":"$10\\text{ cm}$"}]$json$::jsonb, 'C',
    'परिमापों का अनुपात सीधे संगत भुजाओं के अनुपात के बराबर होता है।', 'Use $\frac{30}{20} = \frac{12}{x}$.',
    '$\frac{30}{20} = \frac{12}{x} \implies \frac{3}{2} = \frac{12}{x} \implies x = 8\text{ cm}$।', '$\frac{3}{2} = \frac{12}{x} \implies x = 8\text{ cm}$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0006-4000-8000-000000000014', 'bseb-10-math', 'bseb-10-math-ch6', 'Rhombus Side from Diagonals', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2023',
    'एक समचतुर्भुज के विकर्ण $6\text{ cm}$ और $8\text{ cm}$ हैं। इसकी प्रत्येक भुजा की लंबाई क्या होगी?',
    'The diagonals of a rhombus are $6\text{ cm}$ and $8\text{ cm}$. What is the length of each side?',
    $json$[{"key":"A","text_hi":"$7\\text{ cm}$","text_en":"$7\\text{ cm}$"},{"key":"B","text_hi":"$10\\text{ cm}$","text_en":"$10\\text{ cm}$"},{"key":"C","text_hi":"$4\\text{ cm}$","text_en":"$4\\text{ cm}$"},{"key":"D","text_hi":"$5\\text{ cm}$","text_en":"$5\\text{ cm}$"}]$json$::jsonb, 'D',
    'विकर्णों के आधे भाग ($3\text{ cm}$ और $4\text{ cm}$) समकोण त्रिभुज की दो भुजाएँ बनाते हैं।', 'Half-diagonals $3\text{ cm}$ and $4\text{ cm}$ form a right triangle with the side as hypotenuse.',
    'भुजा $= \sqrt{3^2 + 4^2} = \sqrt{9 + 16} = 5\text{ cm}$।', 'Side $= \sqrt{3^2 + 4^2} = 5\text{ cm}$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0006-4000-8000-000000000015', 'bseb-10-math', 'bseb-10-math-ch6', 'Equilateral Triangle Altitude', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2024',
    '$10\text{ cm}$ भुजा वाले समबाहु त्रिभुज के शीर्षलंब (ऊँचाई) की लंबाई क्या होगी?',
    'What is the altitude of an equilateral triangle of side $10\text{ cm}$?',
    $json$[{"key":"A","text_hi":"$5\\sqrt{3}\\text{ cm}$","text_en":"$5\\sqrt{3}\\text{ cm}$"},{"key":"B","text_hi":"$10\\sqrt{3}\\text{ cm}$","text_en":"$10\\sqrt{3}\\text{ cm}$"},{"key":"C","text_hi":"$5\\text{ cm}$","text_en":"$5\\text{ cm}$"},{"key":"D","text_hi":"$5\\sqrt{2}\\text{ cm}$","text_en":"$5\\sqrt{2}\\text{ cm}$"}]$json$::jsonb, 'A',
    'समबाहु त्रिभुज की ऊँचाई $= \frac{\sqrt{3}}{2}a$।', 'Use $h = \frac{\sqrt{3}}{2}a$ with $a = 10$.',
    '$h = \frac{\sqrt{3}}{2} \times 10 = 5\sqrt{3}\text{ cm}$।', '$h = \frac{\sqrt{3}}{2} \times 10 = 5\sqrt{3}\text{ cm}$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0006-4000-8000-000000000016', 'bseb-10-math', 'bseb-10-math-ch6', 'Median Ratio from Area', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2023',
    'यदि दो समरूप त्रिभुजों के क्षेत्रफलों का अनुपात $25 : 49$ है, तो उनकी संगत माध्यिकाओं का अनुपात क्या होगा?',
    'If the ratio of areas of two similar triangles is $25 : 49$, what is the ratio of their corresponding medians?',
    $json$[{"key":"A","text_hi":"$25 : 49$","text_en":"$25 : 49$"},{"key":"B","text_hi":"$5 : 7$","text_en":"$5 : 7$"},{"key":"C","text_hi":"$7 : 5$","text_en":"$7 : 5$"},{"key":"D","text_hi":"$625 : 2401$","text_en":"$625 : 2401$"}]$json$::jsonb, 'B',
    'क्षेत्रफल अनुपात $=$ (माध्यिका अनुपात)$^2$, अतः वर्गमूल लें।', 'Take the square root of $25 : 49$.',
    'माध्यिकाओं का अनुपात $= \sqrt{25} : \sqrt{49} = 5 : 7$।', 'Median ratio $= \sqrt{25} : \sqrt{49} = 5 : 7$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0006-4000-8000-000000000017', 'bseb-10-math', 'bseb-10-math-ch6', 'Isosceles Right Triangle', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2025',
    'यदि $\triangle ABC$ एक समद्विबाहु समकोण त्रिभुज है जिसमें $\angle C = 90^\circ$ और $AC = 4\text{ cm}$ है, तो कर्ण $AB$ की लंबाई क्या होगी?',
    'If $\triangle ABC$ is an isosceles right triangle with $\angle C = 90^\circ$ and $AC = 4\text{ cm}$, what is the hypotenuse $AB$?',
    $json$[{"key":"A","text_hi":"$4\\text{ cm}$","text_en":"$4\\text{ cm}$"},{"key":"B","text_hi":"$8\\text{ cm}$","text_en":"$8\\text{ cm}$"},{"key":"C","text_hi":"$4\\sqrt{2}\\text{ cm}$","text_en":"$4\\sqrt{2}\\text{ cm}$"},{"key":"D","text_hi":"$2\\sqrt{2}\\text{ cm}$","text_en":"$2\\sqrt{2}\\text{ cm}$"}]$json$::jsonb, 'C',
    '$AB^2 = 2AC^2$ लगाएँ।', 'Apply $AB^2 = AC^2 + BC^2 = 2AC^2$.',
    '$AB = \sqrt{4^2 + 4^2} = \sqrt{32} = 4\sqrt{2}\text{ cm}$।', '$AB = \sqrt{16 + 16} = 4\sqrt{2}\text{ cm}$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0006-4000-8000-000000000018', 'bseb-10-math', 'bseb-10-math-ch6', 'Trapezium Diagonals Ratio', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2022',
    'समलंब चतुर्भुज $ABCD$ में $AB \parallel DC$ और विकर्ण $O$ पर काटते हैं। यदि $OA = 3, OC = 6$ और $OB = 4$ हो, तो $OD$ कितना होगा?',
    'In trapezium $ABCD$ ($AB \parallel DC$), diagonals meet at $O$. If $OA = 3, OC = 6,$ and $OB = 4$, find $OD$.',
    $json$[{"key":"A","text_hi":"$2$","text_en":"$2$"},{"key":"B","text_hi":"$6$","text_en":"$6$"},{"key":"C","text_hi":"$12$","text_en":"$12$"},{"key":"D","text_hi":"$8$","text_en":"$8$"}]$json$::jsonb, 'D',
    '$\triangle AOB \sim \triangle COD \implies \frac{OA}{OC} = \frac{OB}{OD}$।', 'Use $\frac{OA}{OC} = \frac{OB}{OD}$.',
    '$\frac{3}{6} = \frac{4}{OD} \implies \frac{1}{2} = \frac{4}{OD} \implies OD = 8$।', '$\frac{3}{6} = \frac{4}{OD} \implies OD = 8$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0006-4000-8000-000000000019', 'bseb-10-math', 'bseb-10-math-ch6', 'BPT Algebraic Numerical 2M', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2024',
    '$\triangle ABC$ में $DE \parallel BC$ है। यदि $AD = x,\; DB = x - 2,\; AE = x + 2$ तथा $EC = x - 1$ हो, तो $x$ का मान ज्ञात कीजिए।',
    'In $\triangle ABC$, $DE \parallel BC$. If $AD = x,\; DB = x - 2,\; AE = x + 2,$ and $EC = x - 1$, find the value of $x$.',
    NULL, NULL,
    'थेल्स प्रमेय $\frac{AD}{DB} = \frac{AE}{EC}$ लगाकर तिर्यक गुणा करें।', 'Apply BPT $\frac{AD}{DB} = \frac{AE}{EC}$ and cross-multiply.',
    NULL, NULL,
    'दिया है: $\triangle ABC$ में $DE \parallel BC$।

**चरण 1 — थेल्स प्रमेय (BPT) का प्रयोग:**
$$\frac{AD}{DB} = \frac{AE}{EC} \implies \frac{x}{x - 2} = \frac{x + 2}{x - 1}$$

**चरण 2 — तिर्यक गुणा एवं हल:**
$$x(x - 1) = (x - 2)(x + 2)$$
$$x^2 - x = x^2 - 4 \implies -x = -4 \implies x = 4$$
**उत्तर:** $x = 4$।', 'Given $DE \parallel BC$ in $\triangle ABC$.

**Step 1 (BPT):** $\frac{AD}{DB} = \frac{AE}{EC} \implies \frac{x}{x - 2} = \frac{x + 2}{x - 1}$.

**Step 2 (Solve):** Cross-multiplying gives $x^2 - x = x^2 - 4 \implies -x = -4 \implies x = 4$.
**Answer:** $x = 4$.',
    $json$[{"cue_hi":"DE ∥ BC ⇒ AD/DB = AE/EC","cue_en":"DE || BC => AD/DB = AE/EC"},{"cue_hi":"(x-2)(x+2) = x² - 4; दोनों ओर से x² कट जाएगा","cue_en":"(x-2)(x+2) = x^2 - 4; x^2 cancels cleanly"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"थेल्स प्रमेय लिखकर अनुपात x/(x-2) = (x+2)/(x-1) स्थापित करना","criterion_en":"Cites BPT and sets up x/(x-2) = (x+2)/(x-1)"},{"step_no":2,"marks":1,"criterion_hi":"तिर्यक गुणा कर शुद्ध उत्तर x = 4 प्राप्त करना","criterion_en":"Cross-multiplies cleanly to obtain x = 4"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0006-4000-8000-000000000020', 'bseb-10-math', 'bseb-10-math-ch6', 'Thales Theorem (BPT) Proof 5M', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2025',
    'थेल्स प्रमेय (आधारभूत समानुपातिकता प्रमेय) का कथन लिखें और सिद्ध करें कि यदि किसी त्रिभुज की एक भुजा के समानांतर अन्य दो भुजाओं को भिन्न-भिन्न बिंदुओं पर प्रतिच्छेद करने के लिए एक रेखा खींची जाए, तो वे अन्य दो भुजाएँ एक ही अनुपात में विभाजित हो जाती हैं।',
    'State and prove Thales Theorem (Basic Proportionality Theorem): If a line is drawn parallel to one side of a triangle to intersect the other two sides in distinct points, the other two sides are divided in the same ratio.',
    NULL, NULL,
    '$BE$ व $CD$ मिलाएँ, $EN \perp AB$ व $DM \perp AC$ खींचें और $\frac{\text{ar}(\triangle ADE)}{\text{ar}(\triangle BDE)}$ तथा $\frac{\text{ar}(\triangle ADE)}{\text{ar}(\triangle CDE)}$ की तुलना करें।', 'Join $BE, CD$, draw altitudes $EN \perp AB, DM \perp AC$, and compare area ratios with $\text{ar}(\triangle BDE) = \text{ar}(\triangle CDE)$.',
    NULL, NULL,
    '**दिया है:** $\triangle ABC$ जिसमें भुजा $BC$ के समानांतर रेखा $DE$ ($DE \parallel BC$), भुजाओं $AB$ और $AC$ को क्रमशः $D$ और $E$ पर काटती है।
**सिद्ध करना है:** $\frac{AD}{DB} = \frac{AE}{EC}$।
**रचना:** $B$ को $E$ से तथा $C$ को $D$ से मिलाया। $DM \perp AC$ और $EN \perp AB$ खींचा।

**उपपत्ति (Proof):**
1. त्रिभुज का क्षेत्रफल $= \frac{1}{2} \times \text{base} \times \text{height}$ से:
$$\frac{\text{ar}(\triangle ADE)}{\text{ar}(\triangle BDE)} = \frac{\frac{1}{2} \cdot AD \cdot EN}{\frac{1}{2} \cdot DB \cdot EN} = \frac{AD}{DB} \quad \dots(1)$$
2. इसी प्रकार भुजा $AC$ की ओर से:
$$\frac{\text{ar}(\triangle ADE)}{\text{ar}(\triangle CDE)} = \frac{\frac{1}{2} \cdot AE \cdot DM}{\frac{1}{2} \cdot EC \cdot DM} = \frac{AE}{EC} \quad \dots(2)$$
3. अब $\triangle BDE$ और $\triangle CDE$ एक ही आधार $DE$ तथा एक ही समानांतर रेखाओं $DE$ और $BC$ के बीच स्थित हैं, अतः:
$$\text{ar}(\triangle BDE) = \text{ar}(\triangle CDE) \quad \dots(3)$$
4. समीकरण (1), (2) और (3) से दोनों अनुपातों के हर बराबर हैं (और अंश समान हैं), अतः:
$$\frac{AD}{DB} = \frac{AE}{EC}$$ **(इति सिद्धम्!)**', '**Given:** $\triangle ABC$ with $DE \parallel BC$ intersecting $AB$ at $D$ and $AC$ at $E$.
**To Prove:** $\frac{AD}{DB} = \frac{AE}{EC}$.
**Construction:** Join $BE$ and $CD$; draw $EN \perp AB$ and $DM \perp AC$.

**Proof:**
1. $\frac{\text{ar}(\triangle ADE)}{\text{ar}(\triangle BDE)} = \frac{\frac{1}{2} \cdot AD \cdot EN}{\frac{1}{2} \cdot DB \cdot EN} = \frac{AD}{DB}$ ...(1)
2. $\frac{\text{ar}(\triangle ADE)}{\text{ar}(\triangle CDE)} = \frac{\frac{1}{2} \cdot AE \cdot DM}{\frac{1}{2} \cdot EC \cdot DM} = \frac{AE}{EC}$ ...(2)
3. Since $\triangle BDE$ and $\triangle CDE$ stand on the same base $DE$ between the same parallels $DE \parallel BC$, $\text{ar}(\triangle BDE) = \text{ar}(\triangle CDE)$ ...(3).
4. Combining (1), (2), and (3) yields $\frac{AD}{DB} = \frac{AE}{EC}$. **(Hence Proved!)**',
    $json$[{"cue_hi":"रचना: BE, CD मिलाएँ तथा EN ⊥ AB, DM ⊥ AC खींचें","cue_en":"Construct BE, CD and altitudes EN ⊥ AB, DM ⊥ AC"},{"cue_hi":"क्षेत्रफल अनुपात से समीकरण (1) AD/DB व (2) AE/EC","cue_en":"Area ratios yield (1) AD/DB and (2) AE/EC"},{"cue_hi":"समान आधार DE व समानांतर रेखाओं के बीच ⇒ ar(ΔBDE) = ar(ΔCDE)","cue_en":"Same base DE & parallels => ar(ΔBDE) = ar(ΔCDE)"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"शुद्ध नामांकित आकृति, दिया है एवं सिद्ध करना है लिखना","criterion_en":"Draws labeled figure and states Given & To Prove"},{"step_no":2,"marks":1,"criterion_hi":"सटीक रचना (BE, CD तथा लंब EN, DM) का उल्लेख","criterion_en":"States construction (BE, CD, EN ⊥ AB, DM ⊥ AC)"},{"step_no":3,"marks":1.5,"criterion_hi":"क्षेत्रफल अनुपात से समीकरण (1) AD/DB तथा (2) AE/EC प्राप्त करना","criterion_en":"Derives area ratios (1) AD/DB and (2) AE/EC cleanly"},{"step_no":4,"marks":1.5,"criterion_hi":"ar(ΔBDE) = ar(ΔCDE) का कारण स्पष्ट कर AD/DB = AE/EC सिद्ध करना","criterion_en":"Justifies equal areas and concludes AD/DB = AE/EC"}]$json$::jsonb,
    NULL,
    true
  )
ON CONFLICT (id) DO UPDATE SET
  subject_id          = EXCLUDED.subject_id,
  chapter_id          = EXCLUDED.chapter_id,
  topic_tag           = EXCLUDED.topic_tag,
  bank_pool           = EXCLUDED.bank_pool,
  question_type       = EXCLUDED.question_type,
  difficulty_tier     = EXCLUDED.difficulty_tier,
  exam_year_tag       = EXCLUDED.exam_year_tag,
  q_hi                = EXCLUDED.q_hi,
  q_en                = EXCLUDED.q_en,
  options_json        = EXCLUDED.options_json,
  correct_option      = EXCLUDED.correct_option,
  clue_hi             = EXCLUDED.clue_hi,
  clue_en             = EXCLUDED.clue_en,
  explanation_hi      = EXCLUDED.explanation_hi,
  explanation_en      = EXCLUDED.explanation_en,
  model_answer_hi     = EXCLUDED.model_answer_hi,
  model_answer_en     = EXCLUDED.model_answer_en,
  memory_cues_json    = EXCLUDED.memory_cues_json,
  marking_scheme_json = EXCLUDED.marking_scheme_json,
  visual_asset_json   = EXCLUDED.visual_asset_json,
  is_published        = EXCLUDED.is_published;

-- #############################################################################
-- CHAPTER 7: BSEB-10-MATH-CH7 — Coordinate Geometry
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-math-ch7',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: निर्देशांक ज्यामिति (Coordinate Geometry)",
  "title_en": "30-Second Mindmap: Coordinate Geometry",
  "read_time_seconds": 30,
  "central_node": {
    "id": "math7-root",
    "label_hi": "निर्देशांक ज्यामिति (x, y)",
    "label_en": "Coordinate Geometry (x, y)",
    "subtitle_hi": "भुज = x, कोटि = y · BSEB भार: 10 अंक (सुपर स्कोरर!)",
    "subtitle_en": "Abscissa = x, Ordinate = y · BSEB Weightage: 10 Marks"
  },
  "branches": [
    {
      "id": "math7-b1",
      "label_hi": "1. चतुर्थांश व दूरी सूत्र",
      "label_en": "1. Quadrants & Distance Formula",
      "color": "#1E3A8A",
      "formula_latex": "d = \\sqrt{(x_2 - x_1)^2 + (y_2 - y_1)^2}",
      "children": [
        {
          "id": "math7-b1a",
          "label_hi": "चतुर्थांश: I(+,+), II(−,+), III(−,−), IV(+,−)",
          "label_en": "Quadrants: I(+,+), II(-,+), III(-,-), IV(+,-)"
        },
        {
          "id": "math7-b1b",
          "label_hi": "मूल बिंदु (0, 0) से दूरी = √(x² + y²)",
          "label_en": "Distance from origin (0, 0) = sqrt(x^2 + y^2)"
        }
      ]
    },
    {
      "id": "math7-b2",
      "label_hi": "2. विभाजन सूत्र (Section Formula)",
      "label_en": "2. Section Formula",
      "color": "#047857",
      "formula_latex": "P\\left(\\frac{m_1x_2 + m_2x_1}{m_1 + m_2},\\; \\frac{m_1y_2 + m_2y_1}{m_1 + m_2}\\right)",
      "children": [
        {
          "id": "math7-b2a",
          "label_hi": "अनुपात निकालने के लिए सदैव k : 1 मानें",
          "label_en": "Always assume k : 1 when finding unknown ratio"
        },
        {
          "id": "math7-b2b",
          "label_hi": "X-अक्ष विभाजन में y = 0; Y-अक्ष विभाजन में x = 0",
          "label_en": "X-axis cut has y = 0; Y-axis cut has x = 0"
        }
      ]
    },
    {
      "id": "math7-b3",
      "label_hi": "3. मध्यबिंदु एवं केंद्रक",
      "label_en": "3. Midpoint & Centroid",
      "color": "#B45309",
      "formula_latex": "M\\left(\\frac{x_1+x_2}{2},\\frac{y_1+y_2}{2}\\right),\\; G\\left(\\frac{x_1+x_2+x_3}{3},\\frac{y_1+y_2+y_3}{3}\\right)",
      "children": [
        {
          "id": "math7-b3a",
          "label_hi": "समानांतर चतुर्भुज के विकर्णों का मध्यबिंदु एक ही होता है",
          "label_en": "Diagonals of a parallelogram share the exact same midpoint"
        },
        {
          "id": "math7-b3b",
          "label_hi": "वृत्त का केंद्र व्यास के दोनों सिरों का मध्यबिंदु होता है",
          "label_en": "Circle centre is midpoint of diameter endpoints"
        }
      ]
    },
    {
      "id": "math7-b4",
      "label_hi": "4. त्रिभुज क्षेत्रफल व संरेख शर्त",
      "label_en": "4. Triangle Area & Collinearity",
      "color": "#B91C1C",
      "formula_latex": "\\Delta = \\frac{1}{2}|x_1(y_2-y_3)+x_2(y_3-y_1)+x_3(y_1-y_2)|",
      "children": [
        {
          "id": "math7-b4a",
          "label_hi": "1-2-3 चक्रीय क्रम (23, 31, 12) याद रखें",
          "label_en": "Cyclic 1-2-3 order: (23, 31, 12)"
        },
        {
          "id": "math7-b4b",
          "label_hi": "तीन बिंदु संरेख (Collinear) ⇔ त्रिभुज का क्षेत्रफल Δ = 0",
          "label_en": "Three points collinear <=> Area Δ = 0"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "math7-sec1",
    "order": 1,
    "heading_hi": "1. कार्तीय तल, चतुर्थांश और दूरी सूत्र की पाइथागोरस व्युत्पत्ति",
    "heading_en": "1. Cartesian Plane, Quadrants & Pythagoras Derivation of Distance Formula",
    "analogy_hi": "जैसे आप किसी शहर का पता बताने के लिए कहते हैं — \"मुख्य सड़क पर $3$ गली पूरब ($x = 3$) जाओ, फिर $4$ गली उत्तर ($y = 4$) मुड़ो\" — ठीक वैसे ही कार्तीय तल में हर बिंदु का अनोखा पता $(x, y)$ होता है! और दो पतों के बीच सीधी हवाई दूरी निकालने के लिए बस एक छोटा समकोण त्रिभुज बनाकर पाइथागोरस प्रमेय लगा दीजिए — वही **दूरी सूत्र** है!",
    "analogy_en": "Giving directions in a town — \"walk $3$ lanes east ($x$), then $4$ lanes north ($y$)\" — is literally how Cartesian coordinates $(x, y)$ work! The straight crow-flies distance between two points comes directly from Pythagoras Theorem on the right triangle between them!",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "कार्तीय तल पर दूरी सूत्र की ज्यामितीय व्युत्पत्ति: AB = √[(x₂−x₁)² + (y₂−y₁)²]",
      "title_en": "Geometric Derivation of Distance Formula: AB = √[(x2-x1)^2 + (y2-y1)^2]",
      "caption_hi": "समकोण ΔACB में आधार AC = x₂ − x₁ तथा लंब BC = y₂ − y₁ ⇒ कर्ण AB = √[(x₂−x₁)² + (y₂−y₁)²]।",
      "caption_en": "In right ΔACB, base AC = x2 - x1 and height BC = y2 - y1 => hypotenuse AB = √[(x2-x1)^2 + (y2-y1)^2].",
      "viewBox": "0 0 600 265",
      "elements": [
        {
          "kind": "arrow",
          "x1": 60,
          "y1": 215,
          "x2": 550,
          "y2": 215,
          "stroke": "#334155",
          "strokeWidth": 2
        },
        {
          "kind": "arrow",
          "x1": 120,
          "y1": 250,
          "x2": 120,
          "y2": 20,
          "stroke": "#334155",
          "strokeWidth": 2
        },
        {
          "kind": "polygon",
          "points": "200,165 440,165 440,55",
          "fill": "#EFF6FF",
          "stroke": "#1E3A8A",
          "strokeWidth": 2.5
        },
        {
          "kind": "rect",
          "x": 422,
          "y": 147,
          "width": 18,
          "height": 18,
          "fill": "none",
          "stroke": "#DC2626",
          "strokeWidth": 1.8
        },
        {
          "kind": "line",
          "x1": 200,
          "y1": 165,
          "x2": 200,
          "y2": 215,
          "stroke": "#94A3B8",
          "strokeWidth": 1.5,
          "dashed": true
        },
        {
          "kind": "line",
          "x1": 440,
          "y1": 165,
          "x2": 440,
          "y2": 215,
          "stroke": "#94A3B8",
          "strokeWidth": 1.5,
          "dashed": true
        },
        {
          "kind": "circle",
          "cx": 200,
          "cy": 165,
          "r": 5.5,
          "fill": "#059669"
        },
        {
          "kind": "circle",
          "cx": 440,
          "cy": 55,
          "r": 5.5,
          "fill": "#059669"
        },
        {
          "kind": "circle",
          "cx": 440,
          "cy": 165,
          "r": 4.5,
          "fill": "#D97706"
        },
        {
          "kind": "label",
          "x": 185,
          "y": 155,
          "text_hi": "A(x₁, y₁)",
          "text_en": "A(x1, y1)",
          "fill": "#047857",
          "fontSize": 13,
          "anchor": "end",
          "bold": true
        },
        {
          "kind": "label",
          "x": 454,
          "y": 52,
          "text_hi": "B(x₂, y₂)",
          "text_en": "B(x2, y2)",
          "fill": "#047857",
          "fontSize": 13,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "label",
          "x": 452,
          "y": 174,
          "text_hi": "C(x₂, y₁)",
          "text_en": "C(x2, y1)",
          "fill": "#B45309",
          "fontSize": 12,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "label",
          "x": 320,
          "y": 186,
          "text_hi": "x₂ − x₁",
          "text_en": "x2 - x1",
          "fill": "#1E3A8A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 454,
          "y": 112,
          "text_hi": "y₂ − y₁",
          "text_en": "y2 - y1",
          "fill": "#1E3A8A",
          "fontSize": 13,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "label",
          "x": 300,
          "y": 98,
          "text_hi": "दूरी d = AB",
          "text_en": "Distance d = AB",
          "fill": "#DC2626",
          "fontSize": 13,
          "anchor": "end",
          "bold": true
        },
        {
          "kind": "label",
          "x": 108,
          "y": 232,
          "text_hi": "O(0,0)",
          "text_en": "O(0,0)",
          "fill": "#334155",
          "fontSize": 12,
          "anchor": "end",
          "bold": true
        },
        {
          "kind": "label",
          "x": 545,
          "y": 205,
          "text_hi": "X",
          "text_en": "X",
          "fill": "#334155",
          "fontSize": 13,
          "anchor": "end",
          "bold": true
        },
        {
          "kind": "label",
          "x": 132,
          "y": 30,
          "text_hi": "Y",
          "text_en": "Y",
          "fill": "#334155",
          "fontSize": 13,
          "anchor": "start",
          "bold": true
        }
      ]
    },
    "concept_md_hi": "### भुज (Abscissa) और कोटि (Ordinate) — BSEB में हर साल 2 OMR पक्के!\nकिसी बिंदु $P(x, y)$ में:\n- **$x$-निर्देशांक = भुज (Abscissa):** यह बिंदु की **Y-अक्ष से लांबिक दूरी** होती है!\n- **$y$-निर्देशांक = कोटि (Ordinate):** यह बिंदु की **X-अक्ष से लांबिक दूरी** होती है!\n  - **उदाहरण:** बिंदु $P(3, 4)$ की X-अक्ष से दूरी $= 4$ इकाई (कोटि!) तथा Y-अक्ष से दूरी $= 3$ इकाई (भुज!)। **(उल्टा संबंध याद रखें!)**\n\n### दूरी सूत्र (Distance Formula)\nदो बिंदुओं $A(x_1, y_1)$ तथा $B(x_2, y_2)$ के बीच की दूरी:\n$$AB = \\sqrt{(x_2 - x_1)^2 + (y_2 - y_1)^2}$$\n- **मूल बिंदु $O(0, 0)$ से किसी बिंदु $P(x, y)$ की दूरी:** $OP = \\sqrt{x^2 + y^2}$।\n- **उदाहरण:** बिंदु $(-3, 4)$ की मूल बिंदु से दूरी $= \\sqrt{(-3)^2 + 4^2} = \\sqrt{9 + 16} = 5$ इकाई।",
    "concept_md_en": "### Abscissa ($x$) vs Ordinate ($y$) — 2 Guaranteed BSEB OMRs!\nFor any point $P(x, y)$:\n- **$x$-coordinate (Abscissa)** $=$ perpendicular distance from the **Y-axis**.\n- **$y$-coordinate (Ordinate)** $=$ perpendicular distance from the **X-axis**.\n\n### Distance Formula\n$$AB = \\sqrt{(x_2 - x_1)^2 + (y_2 - y_1)^2}, \\qquad OP = \\sqrt{x^2 + y^2}$$",
    "exam_tip_hi": "BSEB का सबसे बड़ा जाल: **\"बिंदु $(4, -5)$ की X-अक्ष से दूरी क्या होगी?\"** — X-अक्ष से दूरी $= |y| = |-5| = 5$ इकाई (दूरी कभी ऋणात्मक नहीं होती, अतः $+5$ चुनें!)।",
    "exam_tip_en": "Biggest BSEB trap: distance from X-axis is **$|y|$** (always positive!) — for $(4, -5)$, distance from X-axis is $+5$, not $-5$ or $4$!",
    "glossary_terms": [
      {
        "term_hi": "भुज (Abscissa)",
        "term_en": "Abscissa",
        "pronunciation_hi": "भुज",
        "definition_hi": "किसी बिंदु $(x, y)$ का पहला मान ($x$-निर्देशांक), जो Y-अक्ष से बिंदु की क्षैतिज दूरी बताता है।",
        "definition_en": "The $x$-coordinate of a point $(x, y)$, measuring signed horizontal distance from the Y-axis."
      },
      {
        "term_hi": "कोटि (Ordinate)",
        "term_en": "Ordinate",
        "pronunciation_hi": "को-टि",
        "definition_hi": "किसी बिंदु $(x, y)$ का दूसरा मान ($y$-निर्देशांक), जो X-अक्ष से बिंदु की ऊर्ध्वाधर दूरी बताता है।",
        "definition_en": "The $y$-coordinate of a point $(x, y)$, measuring signed vertical distance from the X-axis."
      }
    ],
    "quick_check": {
      "q_hi": "बिंदु $P(-6, 8)$ की मूल बिंदु $(0, 0)$ से दूरी कितनी होगी?",
      "q_en": "What is the distance of point $P(-6, 8)$ from the origin $(0, 0)$?",
      "answer_hi": "$\\sqrt{(-6)^2 + 8^2} = \\sqrt{36 + 64} = \\sqrt{100} = 10$ इकाई।",
      "answer_en": "$\\sqrt{(-6)^2 + 8^2} = \\sqrt{100} = 10$ units."
    }
  },
  {
    "id": "math7-sec2",
    "order": 2,
    "heading_hi": "2. निर्देशांक ज्यामिति के 5 महासूत्र — दूरी, विभाजन, मध्यबिंदु, केंद्रक व क्षेत्रफल",
    "heading_en": "2. Five Master Formulas — Distance, Section, Midpoint, Centroid & Area",
    "analogy_hi": "इस पूरे अध्याय में कुल **5 सूत्र** हैं — यदि आप इन 5 सूत्रों को अंगुलियों पर याद कर लें, तो निर्देशांक ज्यामिति के 10 में से 10 अंक आपकी जेब में हैं!",
    "analogy_en": "This entire 10-mark chapter runs on just **5 crystal-clear formulas** — memorize these five and every question becomes effortless arithmetic!",
    "visual_diagram": {
      "type": "FORMULA_CARD",
      "title_hi": "निर्देशांक ज्यामिति का संपूर्ण 5-सूत्र मास्टर कार्ड",
      "title_en": "Complete 5-Formula Master Card for Coordinate Geometry",
      "formulas": [
        {
          "latex": "AB = \\sqrt{(x_2 - x_1)^2 + (y_2 - y_1)^2}, \\quad OP = \\sqrt{x^2 + y^2}",
          "meaning_hi": "दूरी सूत्र व मूल बिंदु से दूरी",
          "meaning_en": "Distance between two points & distance from origin",
          "example_hi": "(2, 3) व (4, 1) के बीच दूरी = √(4 + 4) = 2√2",
          "example_en": "Distance between (2, 3) and (4, 1) = √(4 + 4) = 2√2"
        },
        {
          "latex": "P(x, y) = \\left(\\frac{m_1x_2 + m_2x_1}{m_1 + m_2},\\; \\frac{m_1y_2 + m_2y_1}{m_1 + m_2}\\right)",
          "meaning_hi": "अंतः विभाजन सूत्र (m1 : m2 अनुपात में काटने वाला बिंदु)",
          "meaning_en": "Internal Section Formula (dividing AB in ratio m1 : m2)",
          "example_hi": "अनुपात निकालने हेतु m1:m2 = k:1 रखें ⇒ (kx2 + x1)/(k + 1)",
          "example_en": "Set ratio k : 1 to find unknown division ratio cleanly"
        },
        {
          "latex": "M(x, y) = \\left(\\frac{x_1 + x_2}{2},\\; \\frac{y_1 + y_2}{2}\\right)",
          "meaning_hi": "मध्यबिंदु सूत्र (m1 : m2 = 1 : 1)",
          "meaning_en": "Midpoint Formula (equal ratio 1 : 1)",
          "example_hi": "(2, -4) व (4, -2) का मध्यबिंदु = (3, -3)",
          "example_en": "Midpoint of (2, -4) and (4, -2) = (3, -3)"
        },
        {
          "latex": "G(x, y) = \\left(\\frac{x_1 + x_2 + x_3}{3},\\; \\frac{y_1 + y_2 + y_3}{3}\\right)",
          "meaning_hi": "त्रिभुज के केंद्रक (Centroid) के निर्देशांक (हर वर्ष BSEB में!)",
          "meaning_en": "Centroid of a triangle (tested every year in BSEB!)",
          "example_hi": "(2,3), (1,-3), (3,0) का केंद्रक = (6/3, 0/3) = (2, 0)",
          "example_en": "Centroid of (2,3), (1,-3), (3,0) = (2, 0)"
        },
        {
          "latex": "\\Delta = \\frac{1}{2}\\big|x_1(y_2 - y_3) + x_2(y_3 - y_1) + x_3(y_1 - y_2)\\big|",
          "meaning_hi": "त्रिभुज का क्षेत्रफल (यदि बिंदु संरेख हों तो Δ = 0)",
          "meaning_en": "Area of triangle (three points are collinear iff Δ = 0)",
          "example_hi": "1-2-3 चक्र याद रखें: x1(y2-y3) + x2(y3-y1) + x3(y1-y2)",
          "example_en": "Cyclic 1-2-3 pattern: x1(y2-y3) + x2(y3-y1) + x3(y1-y2)"
        }
      ]
    },
    "concept_md_hi": "### विभाजन सूत्र की अचूक तिर्यक-गुणा याददाश्त\nअंतः विभाजन में $m_1$ का गुणा हमेशा **दूसरे बिंदु** $(x_2, y_2)$ से और $m_2$ का गुणा **पहले बिंदु** $(x_1, y_1)$ से होता है!\n\n### चतुर्भुज (Quadrilateral) का क्षेत्रफल कैसे निकालें?\nयदि चतुर्भुज $ABCD$ के चारों शीर्ष क्रम से दिए हों, तो एक विकर्ण $AC$ खींचकर उसे दो त्रिभुजों $\\triangle ABC$ और $\\triangle ACD$ में बाँट लें और दोनों के धनात्मक क्षेत्रफलों को जोड़ दें:\n$$\\text{ar}(ABCD) = \\text{ar}(\\triangle ABC) + \\text{ar}(\\triangle ACD)$$\n\n### विशेष शॉर्टकट: यदि एक शीर्ष मूल बिंदु $(0, 0)$ हो!\nशीर्ष $(0, 0), (x_1, y_1), (x_2, y_2)$ वाले त्रिभुज का क्षेत्रफल सीधे:\n$$\\Delta = \\frac{1}{2}|x_1 y_2 - x_2 y_1|$$\nऔर यदि शीर्ष $(0, 0), (a, 0), (0, b)$ हों, तो समकोण त्रिभुज का क्षेत्रफल $= \\frac{1}{2}|ab|$! **(BSEB 2022, 2024)**",
    "concept_md_en": "### Quadrilateral Area & Origin-Vertex Shortcut\n- Split quadrilateral $ABCD$ along diagonal $AC$: $\\text{ar}(ABCD) = \\text{ar}(\\triangle ABC) + \\text{ar}(\\triangle ACD)$.\n- When one vertex is the origin $(0, 0)$: $\\Delta = \\frac{1}{2}|x_1 y_2 - x_2 y_1|$. For axes vertices $(0,0), (a,0), (0,b)$: $\\Delta = \\frac{1}{2}|ab|$!",
    "exam_tip_hi": "क्षेत्रफल हमेशा **धनात्मक** होता है! यदि गणना में अंदर ऋण चिह्न आए (जैसे $-12$), तो मापांक $|\\cdot|$ लगाकर धनात्मक $+12$ वर्ग इकाई लिखें!",
    "exam_tip_en": "Area is always **positive** — apply absolute value bars $|\\cdot|$ if the algebraic expression turns out negative!",
    "glossary_terms": [
      {
        "term_hi": "केंद्रक (Centroid)",
        "term_en": "Centroid",
        "pronunciation_hi": "कें-द्रक",
        "definition_hi": "त्रिभुज की तीनों माध्यिकाओं का संगमन बिंदु $G\\left(\\frac{x_1+x_2+x_3}{3}, \\frac{y_1+y_2+y_3}{3}\\right)$।",
        "definition_en": "Concurrency point of the three medians of a triangle, given by average of all three vertices."
      },
      {
        "term_hi": "संरेख बिंदु (Collinear Points)",
        "term_en": "Collinear Points",
        "pronunciation_hi": "सं-रेख बिं-दु",
        "definition_hi": "एक ही सरल रेखा पर स्थित तीन या अधिक बिंदु; ऐसे तीन बिंदुओं से बने त्रिभुज का क्षेत्रफल सदैव शून्य ($\\Delta = 0$) होता है।",
        "definition_en": "Three or more points lying on the same straight line; their triangle area equals zero ($\\Delta = 0$)."
      }
    ],
    "quick_check": {
      "q_hi": "शीर्षों $(2, 4), (0, 6)$ और $(4, -1)$ से बने त्रिभुज के केंद्रक के निर्देशांक क्या होंगे?",
      "q_en": "Find the centroid of the triangle with vertices $(2, 4), (0, 6),$ and $(4, -1)$.",
      "answer_hi": "$\\left(\\frac{2+0+4}{3}, \\frac{4+6-1}{3}\\right) = (2, 3)$।",
      "answer_en": "$\\left(\\frac{2+0+4}{3}, \\frac{4+6-1}{3}\\right) = (2, 3)$."
    }
  },
  {
    "id": "math7-sec3",
    "order": 3,
    "heading_hi": "3. चारों चतुर्थांश (Quadrants) और अक्षों के विशेष नियम (OMR जैकपॉट!)",
    "heading_en": "3. All Four Quadrants & Special Axis Rules (OMR Jackpot!)",
    "analogy_hi": "बिहार बोर्ड के हर साल के पेपर में 2 से 3 प्रश्न सीधे पूछते हैं: \"बिंदु $(-3, -5)$ किस पाद (चतुर्थांश) में स्थित है?\" इस एक सारणी को 10 सेकंड में पक्का कर लें और बिना पेन उठाए पूरे अंक बटोरें!",
    "analogy_en": "Every year BSEB asks 2–3 direct MCQs like \"Which quadrant contains $(-3, -5)$?\" Mastering this single table earns instant zero-calculation OMR marks!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "चतुर्थांश (पाद) एवं अक्षों के चिह्न-नियम की संपूर्ण सारणी",
      "title_en": "Complete Sign & Location Chart for Quadrants and Coordinate Axes",
      "headers_hi": [
        "स्थिति / चतुर्थांश (पाद)",
        "चिह्न (x, y)",
        "उदाहरण बिंदु",
        "विशेष बोर्ड तथ्य"
      ],
      "headers_en": [
        "Position / Quadrant",
        "Sign (x, y)",
        "Example Point",
        "Key Board Fact"
      ],
      "rows": [
        {
          "cells_hi": [
            "प्रथम पाद (Quadrant I)",
            "(+, +)",
            "(4, 7)",
            "x > 0 तथा y > 0 दोनों धनात्मक"
          ],
          "cells_en": [
            "Quadrant I",
            "(+, +)",
            "(4, 7)",
            "Both x > 0 and y > 0 positive"
          ]
        },
        {
          "cells_hi": [
            "द्वितीय पाद (Quadrant II)",
            "(−, +)",
            "(−3, 5)",
            "भुज ऋणात्मक, कोटि धनात्मक"
          ],
          "cells_en": [
            "Quadrant II",
            "(-, +)",
            "(-3, 5)",
            "Abscissa negative, ordinate positive"
          ]
        },
        {
          "cells_hi": [
            "तृतीय पाद (Quadrant III)",
            "(−, −)",
            "(−2, −6)",
            "x < 0 तथा y < 0 दोनों ऋणात्मक"
          ],
          "cells_en": [
            "Quadrant III",
            "(-, -)",
            "(-2, -6)",
            "Both x < 0 and y < 0 negative"
          ]
        },
        {
          "cells_hi": [
            "चतुर्थ पाद (Quadrant IV)",
            "(+, −)",
            "(5, −2)",
            "भुज धनात्मक, कोटि ऋणात्मक"
          ],
          "cells_en": [
            "Quadrant IV",
            "(+, -)",
            "(5, -2)",
            "Abscissa positive, ordinate negative"
          ]
        },
        {
          "cells_hi": [
            "X-अक्ष पर कोई बिंदु",
            "(x, 0)",
            "(6, 0)",
            "X-अक्ष पर सदैव कोटि y = 0 होती है"
          ],
          "cells_en": [
            "Point on X-axis",
            "(x, 0)",
            "(6, 0)",
            "Ordinate y is always 0 on X-axis"
          ]
        },
        {
          "cells_hi": [
            "Y-अक्ष पर कोई बिंदु",
            "(0, y)",
            "(0, −4)",
            "Y-अक्ष पर सदैव भुज x = 0 होता है"
          ],
          "cells_en": [
            "Point on Y-axis",
            "(0, y)",
            "(0, -4)",
            "Abscissa x is always 0 on Y-axis"
          ]
        }
      ]
    },
    "concept_md_hi": "### चतुर्भुजों की पहचान (दूरी सूत्र से 4 शीर्षों की जाँच)\nचार शीर्ष $A, B, C, D$ क्रम से दिए हों, तो चारों भुजाएँ ($AB, BC, CD, DA$) और दोनों विकर्ण ($AC, BD$) निकालें:\n- **वर्ग (Square):** चारों भुजाएँ बराबर **तथा** दोनों विकर्ण बराबर ($AC = BD$)।\n- **समचतुर्भुज (Rhombus):** चारों भुजाएँ बराबर, पर विकर्ण असमान ($AC \\neq BD$)।\n- **आयत (Rectangle):** सम्मुख भुजाएँ बराबर **तथा** दोनों विकर्ण बराबर ($AC = BD$)।\n- **समानांतर चतुर्भुज (Parallelogram):** सम्मुख भुजाएँ बराबर, पर विकर्ण असमान ($AC \\neq BD$)।",
    "concept_md_en": "### Classifying Quadrilaterals Using Distance Formula\nCompute all four sides and both diagonals $AC, BD$:\n- **Square:** All 4 sides equal AND $AC = BD$.\n- **Rhombus:** All 4 sides equal AND $AC \\neq BD$.\n- **Rectangle:** Opposite sides equal AND $AC = BD$.\n- **Parallelogram:** Opposite sides equal AND $AC \\neq BD$.",
    "exam_tip_hi": "समीकरण के रूप में भी पूछा जाता है: **X-अक्ष का समीकरण $y = 0$** है तथा **Y-अक्ष का समीकरण $x = 0$** है! **(BSEB 2021, 2023, 2025)**",
    "exam_tip_en": "Equation of the **X-axis is $y = 0$**, and equation of the **Y-axis is $x = 0$** — frequently tested in BSEB OMR!",
    "glossary_terms": [
      {
        "term_hi": "चतुर्थांश / पाद (Quadrant)",
        "term_en": "Quadrant",
        "pronunciation_hi": "च-तुर्-थांश / पाद",
        "definition_hi": "X-अक्ष और Y-अक्ष द्वारा कार्तीय तल को बाँटे गए चार भाग (प्रथम से चतुर्थ, वामावर्त क्रम में)।",
        "definition_en": "One of the four regions (I to IV counter-clockwise) formed by intersecting X and Y axes."
      },
      {
        "term_hi": "मूल बिंदु (Origin)",
        "term_en": "Origin",
        "pronunciation_hi": "मूल बिं-दु",
        "definition_hi": "X-अक्ष और Y-अक्ष का प्रतिच्छेद बिंदु $O(0, 0)$।",
        "definition_en": "The intersection point $O(0, 0)$ of the X-axis and Y-axis."
      }
    ],
    "quick_check": {
      "q_hi": "बिंदु $(-4, 7)$ किस चतुर्थांश (पाद) में स्थित है और इसकी कोटि क्या है?",
      "q_en": "In which quadrant does $(-4, 7)$ lie, and what is its ordinate?",
      "answer_hi": "चिह्न $(-, +)$ है, अतः **द्वितीय पाद (Quadrant II)** में है; कोटि ($y$-निर्देशांक) $= 7$।",
      "answer_en": "Sign is $(-, +) \\implies$ **Quadrant II**; ordinate ($y$-coordinate) $= 7$."
    }
  },
  {
    "id": "math7-sec4",
    "order": 4,
    "heading_hi": "4. प्रश्न देखते ही सही सूत्र चुनने का स्मार्ट फ्लोचार्ट",
    "heading_en": "4. Smart Decision Flowchart for Picking the Exact Coordinate Formula",
    "analogy_hi": "निर्देशांक ज्यामिति के हर शब्द में उसका सूत्र छिपा है — \"समदूरस्थ\" मतलब दूरी बराबर, \"किस अनुपात में\" मतलब $k:1$, और \"संरेख\" मतलब क्षेत्रफल $= 0$!",
    "analogy_en": "Every keyword reveals the formula instantly: \"equidistant\" means equal distances, \"in what ratio\" means $k:1$ section formula, and \"collinear\" means area $= 0$!",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "निर्देशांक ज्यामिति — कीवर्ड से सूत्र चुनाव फ्लोचार्ट",
      "title_en": "Coordinate Geometry — Keyword-to-Formula Decision Flowchart",
      "direction": "TB",
      "steps": [
        {
          "id": "cg1",
          "label_hi": "समदूरस्थ (Equidistant) या त्रिभुज/चतुर्भुज का प्रकार पूछा हो",
          "label_en": "Equidistant point or triangle/quadrilateral classification",
          "detail_hi": "दूरी सूत्र: PA² = PB² (दोनों ओर वर्ग कर वर्गमूल हटाएँ!)",
          "detail_en": "Distance formula: square PA^2 = PB^2 to remove square roots!",
          "accent": "indigo"
        },
        {
          "id": "cg2",
          "label_hi": "किस अनुपात में विभाजित करता है (Ratio) या समत्रिभाजन (Trisection)",
          "label_en": "Division ratio or points of trisection (1:2 and 2:1)",
          "detail_hi": "विभाजन सूत्र में अनुपात k : 1 मानें",
          "detail_en": "Assume k : 1 in Section Formula",
          "accent": "emerald"
        },
        {
          "id": "cg3",
          "label_hi": "व्यास का दूसरा सिरा / समानांतर चतुर्भुज का चौथा शीर्ष",
          "label_en": "Other end of diameter / 4th vertex of parallelogram",
          "detail_hi": "मध्यबिंदु सूत्र: (x1+x3)/2 = (x2+x4)/2",
          "detail_en": "Midpoint equality: (x1+x3)/2 = (x2+x4)/2",
          "accent": "amber"
        },
        {
          "id": "cg4",
          "label_hi": "तीन बिंदु संरेख (Collinear) हैं तो k का मान निकालें",
          "label_en": "Find k given three collinear points",
          "detail_hi": "त्रिभुज का क्षेत्रफल = 0 ⇒ x1(y2-y3) + x2(y3-y1) + x3(y1-y2) = 0",
          "detail_en": "Set Area = 0 => x1(y2-y3) + x2(y3-y1) + x3(y1-y2) = 0",
          "accent": "slate"
        }
      ],
      "edges": [
        {
          "from": "cg1",
          "to": "cg2"
        },
        {
          "from": "cg2",
          "to": "cg3"
        },
        {
          "from": "cg3",
          "to": "cg4"
        }
      ]
    },
    "concept_md_hi": "### समत्रिभाजन बिंदु (Points of Trisection) क्या होते हैं?\nकिसी रेखाखंड $AB$ को तीन बराबर भागों में बाँटने वाले दो बिंदु $P$ और $Q$ होते हैं:\n- पहला बिंदु $P$, रेखाखंड $AB$ को **$1 : 2$** के अनुपात में विभाजित करता है।\n- दूसरा बिंदु $Q$, रेखाखंड $AB$ को **$2 : 1$** के अनुपात में विभाजित करता है (अथवा $Q$, $P$ और $B$ का मध्यबिंदु होता है!)।\n\n### समानांतर चतुर्भुज के चौथे शीर्ष का 2-सेकंड शॉर्टकट\nयदि समानांतर चतुर्भुज $ABCD$ के शीर्ष क्रमशः $A(x_1, y_1), B(x_2, y_2), C(x_3, y_3), D(x_4, y_4)$ हों, तो विकर्णों के मध्यबिंदु बराबर होने से:\n$$x_1 + x_3 = x_2 + x_4, \\qquad y_1 + y_3 = y_2 + y_4$$",
    "concept_md_en": "### Trisection & Parallelogram 4th-Vertex Shortcut\n- Points of trisection $P, Q$ divide $AB$ in ratios **$1 : 2$** and **$2 : 1$**.\n- For vertices $A, B, C, D$ of a parallelogram in order, midpoint equality of diagonals gives **$x_1 + x_3 = x_2 + x_4$** and **$y_1 + y_3 = y_2 + y_4$**!",
    "exam_tip_hi": "X-अक्ष किसी रेखाखंड $AB$ को किस अनुपात में काटता है? सीधे $y$-विभाजन सूत्र को शून्य रखें: $\\frac{ky_2 + y_1}{k + 1} = 0 \\implies k = -\\frac{y_1}{y_2}$ (2 सेकंड में उत्तर!)।",
    "exam_tip_en": "Ratio in which the X-axis divides $AB$: directly compute **$k = -y_1 / y_2$** (and for Y-axis, **$k = -x_1 / x_2$**)!",
    "glossary_terms": [
      {
        "term_hi": "समदूरस्थ (Equidistant)",
        "term_en": "Equidistant",
        "pronunciation_hi": "स-म-दू-रस्थ",
        "definition_hi": "कोई बिंदु $P$ दो बिंदुओं $A$ और $B$ से समदूरस्थ है यदि $PA = PB$ (या $PA^2 = PB^2$)।",
        "definition_en": "A point $P$ at equal distance from two points $A$ and $B$, satisfying $PA = PB$ ($PA^2 = PB^2$)."
      },
      {
        "term_hi": "समत्रिभाजन (Trisection)",
        "term_en": "Trisection",
        "pronunciation_hi": "स-म-त्रि-भा-जन",
        "definition_hi": "किसी रेखाखंड को तीन बराबर भागों में विभाजित करना ($1:2$ और $2:1$ अनुपात बिंदुओं द्वारा)।",
        "definition_en": "Dividing a line segment into three equal parts via points dividing in ratios $1:2$ and $2:1$."
      }
    ],
    "quick_check": {
      "q_hi": "बिंदुओं $A(1, -5)$ और $B(-4, 5)$ को मिलाने वाले रेखाखंड को X-अक्ष किस अनुपात में विभाजित करता है?",
      "q_en": "In what ratio does the X-axis divide the segment joining $A(1, -5)$ and $B(-4, 5)$?",
      "answer_hi": "$k = -\\frac{y_1}{y_2} = -\\frac{-5}{5} = 1 \\implies$ **$1 : 1$** के अनुपात में।",
      "answer_en": "$k = -\\frac{-5}{5} = 1 \\implies$ ratio **$1 : 1$**."
    }
  },
  {
    "id": "math7-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (NCERT/SCERT बिहार) के संपूर्ण अभ्यास हल एवं प्रमुख संख्यात्मक उदाहरण",
    "heading_en": "5. Complete NCERT/SCERT Bihar Textbook Exercise Solutions & Key Numericals",
    "analogy_hi": "प्रश्नावली 7.1 (दूरी सूत्र), 7.2 (विभाजन व मध्यबिंदु) और 7.3 (त्रिभुज क्षेत्रफल व संरेख शर्त) के सभी प्रमुख बोर्ड-स्तरीय प्रश्नों के चरणबद्ध हल यहाँ दिए गए हैं।",
    "analogy_en": "All representative numerical problems across Exercises 7.1 (Distance), 7.2 (Section & Midpoint), and 7.3 (Area & Collinearity) are solved step-by-step below.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "प्रश्नावली 7.1 – 7.3: प्रमुख संख्यात्मक अभ्यास प्रश्नों का उत्तर-कोश",
      "title_en": "Exercises 7.1 – 7.3: Key Worked Numericals Summary Matrix",
      "headers_hi": [
        "प्रश्नावली / विषय",
        "प्रतिनिधि प्रश्न",
        "मुख्य सूत्र / चरण",
        "अंतिम उत्तर"
      ],
      "headers_en": [
        "Exercise / Topic",
        "Representative Problem",
        "Key Formula / Step",
        "Final Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "दूरी (Ex 7.1)",
            "(a, b) तथा (-a, -b) के बीच दूरी",
            "√[(2a)² + (2b)²]",
            "2√(a² + b²)"
          ],
          "cells_en": [
            "Distance (Ex 7.1)",
            "Distance between (a, b) and (-a, -b)",
            "√[(2a)^2 + (2b)^2]",
            "2√(a^2 + b^2)"
          ]
        },
        {
          "cells_hi": [
            "समदूरस्थ (Ex 7.1)",
            "X-अक्ष पर (2,-5) व (-2,9) से समदूरस्थ बिंदु",
            "PA² = PB² ⇒ 8x = -56",
            "(-7, 0)"
          ],
          "cells_en": [
            "Equidistant (Ex 7.1)",
            "Point on X-axis equidistant from (2,-5) & (-2,9)",
            "PA^2 = PB^2 => 8x = -56",
            "(-7, 0)"
          ]
        },
        {
          "cells_hi": [
            "विभाजन (Ex 7.2)",
            "(-1, 7) व (4, -3) को 2 : 3 में बाँटने वाला बिंदु",
            "((8-3)/5, (-6+21)/5)",
            "(1, 3)"
          ],
          "cells_en": [
            "Section (Ex 7.2)",
            "Point dividing (-1, 7) & (4, -3) in ratio 2 : 3",
            "((8-3)/5, (-6+21)/5)",
            "(1, 3)"
          ]
        },
        {
          "cells_hi": [
            "व्यास सिरा (Ex 7.2)",
            "केंद्र (2, -3) और B(1, 4) तो व्यास का सिरा A = ?",
            "(x+1)/2 = 2, (y+4)/2 = -3",
            "A(3, -10)"
          ],
          "cells_en": [
            "Diameter (Ex 7.2)",
            "Centre (2, -3) and B(1, 4); find endpoint A",
            "(x+1)/2 = 2, (y+4)/2 = -3",
            "A(3, -10)"
          ]
        },
        {
          "cells_hi": [
            "संरेख k (Ex 7.3)",
            "बिंदु (7,-2), (5,1), (3,k) संरेख हों तो k = ?",
            "Δ = 0 ⇒ 7(1-k)+5(k+2)+3(-3)=0",
            "k = 4"
          ],
          "cells_en": [
            "Collinear k (Ex 7.3)",
            "Find k if (7,-2), (5,1), (3,k) are collinear",
            "Δ = 0 => 8 - 2k = 0",
            "k = 4"
          ]
        }
      ]
    },
    "concept_md_hi": "### प्रमुख अभ्यास प्रश्नों के पूर्ण चरणबद्ध हल\n\n**1. बिंदुओं $(-1, 7)$ और $(4, -3)$ को मिलाने वाले रेखाखंड को $2 : 3$ के अनुपात में विभाजित करने वाला बिंदु:**\n- $x = \\frac{m_1x_2 + m_2x_1}{m_1 + m_2} = \\frac{2(4) + 3(-1)}{2 + 3} = \\frac{8 - 3}{5} = 1$\n- $y = \\frac{m_1y_2 + m_2y_1}{m_1 + m_2} = \\frac{2(-3) + 3(7)}{2 + 3} = \\frac{-6 + 21}{5} = 3$\n- **उत्तर:** $(1, 3)$।\n\n**2. यदि बिंदु $(7, -2), (5, 1)$ और $(3, k)$ संरेख हैं, तो $k$ का मान ज्ञात करें (BSEB सुपर-रिपीट):**\n- संरेख होने के लिए $\\Delta = 0 \\implies x_1(y_2 - y_3) + x_2(y_3 - y_1) + x_3(y_1 - y_2) = 0$\n- $7(1 - k) + 5(k - (-2)) + 3(-2 - 1) = 0$\n- $7 - 7k + 5k + 10 - 9 = 0 \\implies 8 - 2k = 0 \\implies k = 4$!\n\n**3. यदि $A(1, 2), B(4, y), C(x, 6)$ और $D(3, 5)$ समानांतर चतुर्भुज के शीर्ष हों, तो $x$ और $y$ निकालें:**\n- विकर्णों के मध्यबिंदु बराबर: $1 + x = 4 + 3 \\implies x = 6$, तथा $2 + 6 = y + 5 \\implies y = 3$।",
    "concept_md_en": "### Step-by-Step Worked Solutions\n\n**1. Section Formula ($2:3$):** $x = \\frac{2(4) + 3(-1)}{5} = 1$, $y = \\frac{2(-3) + 3(7)}{5} = 3 \\implies (1, 3)$.\n\n**2. Collinear Points $(7,-2), (5,1), (3,k)$:** $7(1-k) + 5(k+2) + 3(-3) = 0 \\implies 8 - 2k = 0 \\implies k = 4$.\n\n**3. Parallelogram Vertices:** $1 + x = 4 + 3 \\implies x = 6$; $2 + 6 = y + 5 \\implies y = 3$.",
    "exam_tip_hi": "दूरी सूत्र में $(a, b)$ और $(-a, -b)$ के बीच की दूरी $= \\sqrt{(2a)^2 + (2b)^2} = 2\\sqrt{a^2 + b^2}$ — यह BSEB में कम से कम 5 बार पूछा जा चुका है!",
    "exam_tip_en": "Distance between $(a, b)$ and $(-a, -b)$ is $2\\sqrt{a^2 + b^2}$ — repeated over 5 times in BSEB!",
    "glossary_terms": [
      {
        "term_hi": "अंतः विभाजन (Internal Division)",
        "term_en": "Internal Division",
        "pronunciation_hi": "अं-तः वि-भा-जन",
        "definition_hi": "रेखाखंड $AB$ के भीतर स्थित बिंदु $P$ जो उसे $m_1 : m_2$ अनुपात में बाँटता है।",
        "definition_en": "A point $P$ lying strictly between $A$ and $B$ dividing segment $AB$ in ratio $m_1 : m_2$."
      },
      {
        "term_hi": "चतुर्भुज का क्षेत्रफल",
        "term_en": "Area of a Quadrilateral",
        "pronunciation_hi": "च-तुर्-भुज का क्षे-त्र-फल",
        "definition_hi": "किसी एक विकर्ण द्वारा बने दो त्रिभुजों के धनात्मक क्षेत्रफलों का योग।",
        "definition_en": "Sum of the positive areas of the two triangles formed by drawing one diagonal."
      }
    ],
    "quick_check": {
      "q_hi": "बिंदुओं $(a, b)$ और $(-a, -b)$ के बीच की दूरी क्या होती है?",
      "q_en": "What is the distance between $(a, b)$ and $(-a, -b)$?",
      "answer_hi": "$\\sqrt{(-2a)^2 + (-2b)^2} = 2\\sqrt{a^2 + b^2}$।",
      "answer_en": "$2\\sqrt{a^2 + b^2}$."
    }
  },
  {
    "id": "math7-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड विगत वर्षों के प्रश्न (BSEB PYQ 2018–2025 मास्टर बैंक)",
    "heading_en": "6. Bihar Board Previous Years Questions (BSEB PYQ 2018–2025 Master Bank)",
    "analogy_hi": "निर्देशांक ज्यामिति BSEB मैट्रिक के OMR खंड का सबसे आसान 7–8 अंकों का खज़ाना है — नीचे 2018 से 2025 तक सबसे अधिक बार पूछे गए प्रश्न संकलित हैं!",
    "analogy_en": "Coordinate Geometry is the easiest 7–8 mark treasure trove in BSEB Section A OMR — review these top recurring 2018–2025 questions!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB मैट्रिक PYQ (2018–2025) — निर्देशांक ज्यामिति मास्टर बैंक",
      "title_en": "BSEB Matric PYQ (2018–2025) — Coordinate Geometry Master Bank",
      "headers_hi": [
        "BSEB वर्ष",
        "पूछा गया प्रश्न",
        "प्रकार / अंक",
        "सटीक उत्तर व कुंजी"
      ],
      "headers_en": [
        "BSEB Year",
        "Question Asked",
        "Type / Marks",
        "Exact Answer & Key"
      ],
      "rows": [
        {
          "cells_hi": [
            "2019, 2021, 2024",
            "बिंदु (-3, -5) किस पाद (चतुर्थांश) में स्थित है?",
            "OMR (1M)",
            "तृतीय पाद (-, -)"
          ],
          "cells_en": [
            "2019, 2021, 2024",
            "In which quadrant does (-3, -5) lie?",
            "OMR (1M)",
            "Quadrant III (-, -)"
          ]
        },
        {
          "cells_hi": [
            "2020, 2022, 2025",
            "बिंदु (4, -5) की मूल बिंदु से दूरी क्या होगी?",
            "OMR (1M)",
            "√(16 + 25) = √41"
          ],
          "cells_en": [
            "2020, 2022, 2025",
            "Distance of (4, -5) from origin?",
            "OMR (1M)",
            "√(16 + 25) = √41"
          ]
        },
        {
          "cells_hi": [
            "2019, 2023, 2024",
            "बिंदु (2, 3) और (4, 1) के बीच की दूरी?",
            "OMR (1M)",
            "√(4 + 4) = 2√2"
          ],
          "cells_en": [
            "2019, 2023, 2024",
            "Distance between (2, 3) and (4, 1)?",
            "OMR (1M)",
            "√(4 + 4) = 2√2"
          ]
        },
        {
          "cells_hi": [
            "2021, 2023, 2025",
            "बिंदु (4, 5) और (6, 5) का मध्यबिंदु क्या है?",
            "OMR (1M)",
            "(5, 5)"
          ],
          "cells_en": [
            "2021, 2023, 2025",
            "Midpoint of (4, 5) and (6, 5)?",
            "OMR (1M)",
            "(5, 5)"
          ]
        },
        {
          "cells_hi": [
            "2020, 2022, 2024",
            "शीर्ष (0,4), (0,0), (3,0) वाले त्रिभुज का क्षेत्रफल?",
            "OMR / 2M",
            "(1/2) × 3 × 4 = 6 वर्ग इकाई"
          ],
          "cells_en": [
            "2020, 2022, 2024",
            "Area of triangle with vertices (0,4), (0,0), (3,0)?",
            "OMR / 2M",
            "(1/2) x 3 x 4 = 6 sq. units"
          ]
        }
      ]
    },
    "concept_md_hi": "### 3 सुपर-फास्ट BSEB OMR टिप्स\n1. **केंद्रक प्रश्न:** यदि केंद्रक $G$ और दो शीर्ष दिए हों, तो तीसरा शीर्ष: $x_3 = 3x_G - (x_1 + x_2)$ तथा $y_3 = 3y_G - (y_1 + y_2)$!\n2. **त्रिकोणमितीय दूरी प्रश्न (BSEB 2023, 2025):** बिंदुओं $(a\\cos\\theta, 0)$ और $(0, a\\sin\\theta)$ के बीच की दूरी $= \\sqrt{a^2\\cos^2\\theta + a^2\\sin^2\\theta} = \\sqrt{a^2(1)} = a$!\n3. **अक्षों से दूरी:** बिंदु $(x, y)$ की X-अक्ष से दूरी $= |y|$ और Y-अक्ष से दूरी $= |x|$।",
    "concept_md_en": "### 3 Ultra-Fast BSEB OMR Tricks\n1. **Missing 3rd Vertex from Centroid $G$:** $x_3 = 3x_G - (x_1 + x_2)$, $y_3 = 3y_G - (y_1 + y_2)$.\n2. **Trig Distance Classic (BSEB 2023, 2025):** Distance between $(a\\cos\\theta, 0)$ and $(0, a\\sin\\theta)$ equals $\\sqrt{a^2(\\cos^2\\theta + \\sin^2\\theta)} = a$!\n3. **Axis Distances:** From X-axis $= |y|$; from Y-axis $= |x|$.",
    "exam_tip_hi": "त्रिभुज का क्षेत्रफल निकालते समय चिह्नों की गलती से बचने के लिए $x_1, y_1, x_2, y_2, x_3, y_3$ के मान पहले अलग पंक्ति में साफ़-साफ़ लिख लें!",
    "exam_tip_en": "Write down $x_1, y_1, x_2, y_2, x_3, y_3$ neatly before plugging into the area formula to eliminate sign slips!",
    "glossary_terms": [
      {
        "term_hi": "मापांक (Modulus / Absolute Value)",
        "term_en": "Absolute Value",
        "pronunciation_hi": "मा-पांक",
        "definition_hi": "किसी संख्या का चिह्न-रहित धनात्मक मान $|a|$, जिसका उपयोग दूरी और क्षेत्रफल को सदैव धनात्मक रखने में होता है।",
        "definition_en": "Non-negative magnitude $|a|$ of a real number, ensuring distances and areas remain positive."
      },
      {
        "term_hi": "लांबिक दूरी (Perpendicular Distance)",
        "term_en": "Perpendicular Distance",
        "pronunciation_hi": "लां-बिक दू-री",
        "definition_hi": "किसी बिंदु से किसी रेखा (जैसे X-अक्ष या Y-अक्ष) तक की न्यूनतम $90^\\circ$ दूरी।",
        "definition_en": "Shortest $90^\\circ$ distance from a point to a line such as the X-axis or Y-axis."
      }
    ],
    "quick_check": {
      "q_hi": "बिंदुओं $(a\\cos\\theta, 0)$ तथा $(0, a\\sin\\theta)$ के बीच की दूरी क्या होगी? ($a > 0$)",
      "q_en": "What is the distance between $(a\\cos\\theta, 0)$ and $(0, a\\sin\\theta)$ ($a > 0$)?",
      "answer_hi": "$\\sqrt{a^2\\cos^2\\theta + a^2\\sin^2\\theta} = \\sqrt{a^2} = a$ इकाई।",
      "answer_en": "$\\sqrt{a^2(\\cos^2\\theta + \\sin^2\\theta)} = a$ units."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [
    {
      "latex": "d = \\sqrt{(x_2 - x_1)^2 + (y_2 - y_1)^2}",
      "label_hi": "दूरी सूत्र (Distance Formula)",
      "label_en": "Distance Formula",
      "when_to_use_hi": "दो बिंदुओं के बीच दूरी, समदूरस्थ बिंदु व आकृति पहचानने में",
      "when_to_use_en": "Finding distances, equidistant points, and triangle/quadrilateral types"
    },
    {
      "latex": "P\\left(\\frac{m_1x_2 + m_2x_1}{m_1 + m_2},\\; \\frac{m_1y_2 + m_2y_1}{m_1 + m_2}\\right)",
      "label_hi": "अंतः विभाजन सूत्र",
      "label_en": "Internal Section Formula",
      "when_to_use_hi": "किसी रेखाखंड को m1 : m2 अनुपात में बाँटने वाला बिंदु या अनुपात k : 1 निकालने में",
      "when_to_use_en": "Finding division point or unknown division ratio k : 1"
    },
    {
      "latex": "M\\left(\\frac{x_1+x_2}{2},\\frac{y_1+y_2}{2}\\right), \\quad G\\left(\\frac{x_1+x_2+x_3}{3},\\frac{y_1+y_2+y_3}{3}\\right)",
      "label_hi": "मध्यबिंदु एवं त्रिभुज केंद्रक सूत्र",
      "label_en": "Midpoint & Centroid Formulas",
      "when_to_use_hi": "मध्यबिंदु, व्यास का सिरा व त्रिभुज केंद्रक निकालने में",
      "when_to_use_en": "Computing midpoints, diameter endpoints, and triangle centroid"
    },
    {
      "latex": "\\Delta = \\frac{1}{2}|x_1(y_2 - y_3) + x_2(y_3 - y_1) + x_3(y_1 - y_2)|",
      "label_hi": "त्रिभुज क्षेत्रफल एवं संरेख शर्त (Δ = 0)",
      "label_en": "Triangle Area & Collinearity (Δ = 0)",
      "when_to_use_hi": "त्रिभुज/चतुर्भुज का क्षेत्रफल व संरेख बिंदुओं में k का मान निकालने में",
      "when_to_use_en": "Computing areas and testing collinearity of three points"
    }
  ],
  "key_dates_or_facts": [
    {
      "tag": "Axes",
      "fact_hi": "X-अक्ष का समीकरण y = 0 तथा Y-अक्ष का समीकरण x = 0 होता है।",
      "fact_en": "Equation of X-axis is y = 0; equation of Y-axis is x = 0."
    },
    {
      "tag": "Distances",
      "fact_hi": "बिंदु (x, y) की X-अक्ष से दूरी = |y| और Y-अक्ष से दूरी = |x|।",
      "fact_en": "Distance of (x, y) from X-axis is |y|, and from Y-axis is |x|."
    },
    {
      "tag": "Collinear",
      "fact_hi": "तीन बिंदु संरेख होते हैं यदि और केवल यदि उनसे बने त्रिभुज का क्षेत्रफल Δ = 0 हो।",
      "fact_en": "Three points are collinear iff the area of the triangle they form is 0."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "बिंदु (3, 5) की X-अक्ष से दूरी को x-निर्देशांक (3) लिख देना।",
      "mistake_en": "Saying distance of (3, 5) from X-axis is 3 instead of 5.",
      "fix_hi": "याद रखें उल्टा नियम: X-अक्ष से दूरी = |y| (5) और Y-अक्ष से दूरी = |x| (3)।",
      "fix_en": "Remember the swapped rule: from X-axis = |y| (5), from Y-axis = |x| (3)."
    },
    {
      "mistake_hi": "विभाजन सूत्र में m1x1 + m2x2 लिख देना।",
      "mistake_en": "Multiplying m1 with x1 instead of x2 in the section formula.",
      "fix_hi": "हमेशा तिर्यक (Cross) गुणा करें: m1 के साथ x2 और m2 के साथ x1!",
      "fix_en": "Always cross-pair: m1 multiplies x2 and m2 multiplies x1!"
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "चतुर्थांश, भुज/कोटि, मूल बिंदु से दूरी व मध्यबिंदु OMR",
      "topic_en": "Quadrants, Abscissa/Ordinate, Origin Distance & Midpoint MCQs",
      "years": [
        "2019",
        "2021",
        "2023",
        "2024",
        "2025"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "समदूरस्थ बिंदु एवं विभाजन सूत्र (k : 1)",
      "topic_en": "Equidistant Point & Section Formula (k : 1)",
      "years": [
        "2020",
        "2022",
        "2024"
      ],
      "expected_marks": 2
    },
    {
      "topic_hi": "त्रिभुज/चतुर्भुज का क्षेत्रफल व संरेख बिंदुओं में k",
      "topic_en": "Area of Triangle/Quadrilateral & Collinearity",
      "years": [
        "2019",
        "2021",
        "2023",
        "2025"
      ],
      "expected_marks": 5
    }
  ]
}$json$::jsonb,
  $json${"hindi_reviewed":true,"english_reviewed":true,"visuals_count":6,"analogy_count":6,"bseb_pyq_mapped":true,"syllabus_year":"2026-27"}$json$::jsonb,
  'PUBLISHED',
  1
) ON CONFLICT (chapter_id) DO UPDATE SET
  mindmap_json        = EXCLUDED.mindmap_json,
  sections_json       = EXCLUDED.sections_json,
  board_capsule_json  = EXCLUDED.board_capsule_json,
  quality_checks_json = EXCLUDED.quality_checks_json,
  status              = EXCLUDED.status,
  version             = EXCLUDED.version;

INSERT INTO public.lesson_plans (
  chapter_id, duration_periods, objectives_hi, objectives_en,
  teaching_steps_json, blackboard_points_json, classroom_activities_json, homework_json, common_student_misconceptions_json
) VALUES (
  'bseb-10-math-ch7',
  3,
  'छात्र चतुर्थांश व अक्षों से दूरी पहचान सकेंगे, दूरी व विभाजन सूत्र का प्रयोग कर सकेंगे तथा मध्यबिंदु, केंद्रक, त्रिभुज क्षेत्रफल और संरेख शर्त से प्रश्न हल कर सकेंगे।',
  'Students will identify quadrants and axis distances, apply distance and section formulas, and solve midpoint, centroid, triangle area, and collinearity problems.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "चतुर्थांश, भुज-कोटि एवं दूरी सूत्र की व्युत्पत्ति",
    "phase_en": "Quadrants, Abscissa-Ordinate & Distance Formula",
    "teacher_action_hi": "बोर्ड पर बड़ा कार्तीय ग्रिड खींचकर चारों पाद के चिह्न, X/Y-अक्ष से दूरी और पाइथागोरस द्वारा दूरी सूत्र सिद्ध करें।",
    "teacher_action_en": "Draw a large Cartesian grid to map quadrant signs, axis distances, and derive the distance formula from Pythagoras.",
    "student_check_hi": "पूछें: बिंदु (-3, 4) किस पाद में है और मूल बिंदु से इसकी दूरी क्या है?",
    "student_check_en": "Ask: Which quadrant holds (-3, 4) and what is its distance from origin?"
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "विभाजन सूत्र, k:1 अनुपात ट्रिक, मध्यबिंदु और केंद्रक",
    "phase_en": "Section Formula, k:1 Ratio Trick, Midpoint & Centroid",
    "teacher_action_hi": "तिर्यक गुणा चित्र से विभाजन सूत्र समझाएँ और व्यास के दूसरे सिरे व केंद्रक के त्वरित अभ्यास कराएँ।",
    "teacher_action_en": "Use a cross-arrow diagram for section formula, then drill midpoint and centroid formulas.",
    "student_check_hi": "छात्रों से (4, 6) और (8, 2) का मध्यबिंदु 5 सेकंड में निकलवाएँ।",
    "student_check_en": "Have students find the midpoint of (4, 6) and (8, 2) in 5 seconds."
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "1-2-3 चक्रीय क्षेत्रफल सूत्र, संरेख शर्त एवं चतुर्भुज क्षेत्रफल",
    "phase_en": "1-2-3 Cyclic Area Formula, Collinearity & Quadrilateral Area",
    "teacher_action_hi": "वृत्ताकार घड़ी (1 → 2 → 3 → 1) बनाकर क्षेत्रफल सूत्र याद कराएँ और k के मान हेतु संरेख प्रश्न हल कराएँ।",
    "teacher_action_en": "Draw a circular 1->2->3 cycle to teach the triangle area formula and solve collinearity for k.",
    "student_check_hi": "पूछें: तीन बिंदु संरेख होने पर त्रिभुज के क्षेत्रफल का मान क्या होता है?",
    "student_check_en": "Ask: What is the area of the triangle formed by three collinear points?"
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड कुंजी (निर्देशांक ज्यामिति)",
    "heading_en": "Blackboard Key (Coordinate Geometry)",
    "points_hi": [
      "दूरी: √[(x2-x1)² + (y2-y1)²] | मूल बिंदु से: √(x² + y²)",
      "मध्यबिंदु: ((x1+x2)/2, (y1+y2)/2) | केंद्रक: ((x1+x2+x3)/3, (y1+y2+y3)/3)",
      "विभाजन: ((m1x2+m2x1)/(m1+m2), (m1y2+m2y1)/(m1+m2))",
      "क्षेत्रफल Δ = ½|x1(y2-y3)+x2(y3-y1)+x3(y1-y2)| (संरेख ⇔ Δ = 0)"
    ],
    "points_en": [
      "Distance: sqrt[(x2-x1)^2 + (y2-y1)^2] | Origin: sqrt(x^2 + y^2)",
      "Midpoint: ((x1+x2)/2, (y1+y2)/2) | Centroid: ((x1+x2+x3)/3, (y1+y2+y3)/3)",
      "Section: ((m1x2+m2x1)/(m1+m2), (m1y2+m2y1)/(m1+m2))",
      "Area Δ = 1/2|x1(y2-y3)+x2(y3-y1)+x3(y1-y2)| (Collinear <=> Δ = 0)"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "कक्षा-कक्ष कार्तीय ग्रिड खेल (Human Coordinate Grid)",
    "title_en": "Classroom Bench Coordinate Grid",
    "materials_hi": "केवल कक्षा की कतारें और चाक",
    "materials_en": "Classroom desk rows and chalk only",
    "steps_hi": "कक्षा के बीच की सीट को मूल बिंदु (0, 0) मान लें; शिक्षक निर्देशांक बोलेंगे (जैसे (-2, 1)) और उस सीट का छात्र खड़ा होकर अपना चतुर्थांश बताएगा।",
    "steps_en": "Designate the centre desk as origin (0, 0); teacher calls coordinates like (-2, 1) and that student stands to announce their quadrant."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "बिंदुओं (-5, 7) और (-1, 3) के बीच दूरी तथा उनका मध्यबिंदु ज्ञात करें।",
    "task_en": "Find distance and midpoint between (-5, 7) and (-1, 3)."
  },
  {
    "level": "BOARD",
    "task_hi": "X-अक्ष पर वह बिंदु ज्ञात करें जो (2, -5) और (-2, 9) से समदूरस्थ है।",
    "task_en": "Find the point on the X-axis equidistant from (2, -5) and (-2, 9)."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "शीर्षों (-4,-2), (-3,-5), (3,-2), (2,3) से बने चतुर्भुज का क्षेत्रफल ज्ञात करें।",
    "task_en": "Find the area of the quadrilateral with vertices (-4,-2), (-3,-5), (3,-2), and (2,3)."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र बिंदु (0, 5) को X-अक्ष पर और (5, 0) को Y-अक्ष पर मान लेते हैं।",
    "misconception_en": "Students confuse (0, 5) as lying on the X-axis and (5, 0) on the Y-axis.",
    "correction_hi": "समझाएँ: जिसका मान शून्येतर है बिंदु उसी अक्ष पर होगा — (0, 5) में y = 5 है अतः Y-अक्ष पर है!",
    "correction_en": "Teach the non-zero rule: the non-zero coordinate names the axis — (0, 5) has non-zero y, so it lies on the Y-axis!"
  }
]$json$::jsonb
) ON CONFLICT (chapter_id) DO UPDATE SET
  duration_periods                   = EXCLUDED.duration_periods,
  objectives_hi                      = EXCLUDED.objectives_hi,
  objectives_en                      = EXCLUDED.objectives_en,
  teaching_steps_json                = EXCLUDED.teaching_steps_json,
  blackboard_points_json             = EXCLUDED.blackboard_points_json,
  classroom_activities_json          = EXCLUDED.classroom_activities_json,
  homework_json                      = EXCLUDED.homework_json,
  common_student_misconceptions_json = EXCLUDED.common_student_misconceptions_json;

INSERT INTO public.questions (
  id, subject_id, chapter_id, topic_tag, bank_pool, question_type, difficulty_tier, exam_year_tag,
  q_hi, q_en, options_json, correct_option, clue_hi, clue_en, explanation_hi, explanation_en,
  model_answer_hi, model_answer_en, memory_cues_json, marking_scheme_json, visual_asset_json, is_published
) VALUES
  (
    '10000020-0007-4000-8000-000000000001', 'bseb-10-math', 'bseb-10-math-ch7', 'Distance & Origin Formula', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2024',
    'दूरी सूत्र और मूल बिंदु से किसी बिंदु P(x, y) की दूरी का सूत्र क्या है?',
    'State the distance formula and the distance of P(x, y) from the origin.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "दो बिंदुओं A(x₁, y₁) व B(x₂, y₂) के बीच की दूरी तथा मूल बिंदु O(0, 0) से P(x, y) की दूरी लिखें।",
  "front_en": "Write the distance between A(x1, y1) and B(x2, y2), and between origin O(0, 0) and P(x, y).",
  "back_hi": "AB = √[(x₂ − x₁)² + (y₂ − y₁)²] तथा OP = √(x² + y²)। ध्यान दें: X-अक्ष से दूरी = |y| और Y-अक्ष से दूरी = |x|।",
  "back_en": "AB = sqrt[(x2 - x1)^2 + (y2 - y1)^2] and OP = sqrt(x^2 + y^2). Distance from X-axis = |y|, from Y-axis = |x|.",
  "mnemonic_hi": "x का अंतर वर्ग + y का अंतर वर्ग, सबका वर्गमूल!",
  "mnemonic_en": "Square root of (dx squared + dy squared)!",
  "formula_latex": "d = \\sqrt{(x_2 - x_1)^2 + (y_2 - y_1)^2}, \\quad OP = \\sqrt{x^2 + y^2}"
}$json$::jsonb,
    true
  ),
  (
    '10000020-0007-4000-8000-000000000002', 'bseb-10-math', 'bseb-10-math-ch7', 'Midpoint & Centroid', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2023',
    'रेखाखंड के मध्यबिंदु और त्रिभुज के केंद्रक के निर्देशांक सूत्र क्या हैं?',
    'State the formulas for the midpoint of a segment and the centroid of a triangle.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "मध्यबिंदु (Midpoint) और त्रिभुज के केंद्रक (Centroid) के निर्देशांक कैसे निकालते हैं?",
  "front_en": "How do you compute the midpoint of two points and the centroid of three vertices?",
  "back_hi": "मध्यबिंदु M = ((x₁+x₂)/2, (y₁+y₂)/2) | केंद्रक G = ((x₁+x₂+x₃)/3, (y₁+y₂+y₃)/3)।",
  "back_en": "Midpoint M = ((x1+x2)/2, (y1+y2)/2) | Centroid G = ((x1+x2+x3)/3, (y1+y2+y3)/3).",
  "mnemonic_hi": "2 बिंदुओं का औसत = मध्यबिंदु; 3 शीर्षों का औसत = केंद्रक!",
  "mnemonic_en": "Average of 2 points = Midpoint; average of 3 vertices = Centroid!",
  "formula_latex": "M\\left(\\frac{x_1+x_2}{2},\\frac{y_1+y_2}{2}\\right),\\; G\\left(\\frac{x_1+x_2+x_3}{3},\\frac{y_1+y_2+y_3}{3}\\right)"
}$json$::jsonb,
    true
  ),
  (
    '10000020-0007-4000-8000-000000000003', 'bseb-10-math', 'bseb-10-math-ch7', 'Quadrant Signs Match', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2024',
    'प्रत्येक बिंदु को उसके सही चतुर्थांश (पाद) या अक्ष से मिलाएँ:',
    'Match each coordinate point to its exact quadrant or axis:',
    NULL, NULL,
    'I(+,+), II(-,+), III(-,-), IV(+,-) और Y-अक्ष पर x = 0।', 'I(+,+), II(-,+), III(-,-), IV(+,-) and x = 0 on the Y-axis.',
    '(-3, 5) द्वितीय पाद में, (-4, -2) तृतीय पाद में, (6, -1) चतुर्थ पाद में तथा (0, 7) Y-अक्ष पर स्थित है।', '(-3, 5) is in Q II, (-4, -2) in Q III, (6, -1) in Q IV, and (0, 7) lies on the Y-axis.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "प्रत्येक बिंदु को उसकी सही स्थिति से जोड़ें",
  "instruction_en": "Pair each point with its exact location on the Cartesian plane",
  "pairs": [
    {
      "id": "c-m1",
      "left_hi": "बिंदु (−3, 5)",
      "left_en": "Point (-3, 5)",
      "right_hi": "द्वितीय पाद (Quadrant II)",
      "right_en": "Quadrant II (-, +)"
    },
    {
      "id": "c-m2",
      "left_hi": "बिंदु (−4, −2)",
      "left_en": "Point (-4, -2)",
      "right_hi": "तृतीय पाद (Quadrant III)",
      "right_en": "Quadrant III (-, -)"
    },
    {
      "id": "c-m3",
      "left_hi": "बिंदु (6, −1)",
      "left_en": "Point (6, -1)",
      "right_hi": "चतुर्थ पाद (Quadrant IV)",
      "right_en": "Quadrant IV (+, -)"
    },
    {
      "id": "c-m4",
      "left_hi": "बिंदु (0, 7)",
      "left_en": "Point (0, 7)",
      "right_hi": "Y-अक्ष पर स्थित",
      "right_en": "On the Y-axis"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000020-0007-4000-8000-000000000004', 'bseb-10-math', 'bseb-10-math-ch7', 'Cartesian Grid Identification', 'PRACTICE', 'DIAGRAM_LABEL', 'BOARD', 'BSEB 2023',
    'दिए गए कार्तीय तल पर बिंदु (1), (2) और (3) को पहचानें (जहाँ (2) मूल बिंदु $O(0,0)$ और $B(6,8)$ का मध्यबिंदु है):',
    'Identify labeled points (1), (2), and (3) on the Cartesian plane where (2) is the midpoint of $O(0,0)$ and $B(6,8)$:',
    NULL, NULL,
    'द्वितीय पाद में $(-4, 5)$, मध्यबिंदु $= (3, 4)$, तथा तृतीय पाद में $(-3, -4)$ स्थित है।', 'Q II holds $(-4, 5)$, midpoint of $(0,0)$ and $(6,8)$ is $(3, 4)$, and Q III holds $(-3, -4)$.',
    '(1) द्वितीय पाद का बिंदु $(-4, 5)$, (2) मध्यबिंदु $(3, 4)$ और (3) तृतीय पाद का बिंदु $(-3, -4)$ है।', '(1) is Q II point $(-4, 5)$, (2) is midpoint $(3, 4)$, and (3) is Q III point $(-3, -4)$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "DIAGRAM_LABEL",
  "instruction_hi": "कार्तीय तल के बिंदु (1), (2) और (3) के सही निर्देशांक चुनें",
  "instruction_en": "Choose the right coordinates for points (1), (2), and (3)",
  "diagram": {
    "type": "SVG_DIAGRAM",
    "title_hi": "कार्तीय तल पर बिंदु व मध्यबिंदु पहचानें",
    "title_en": "Identify Points & Midpoint on the Cartesian Plane",
    "caption_hi": "रेखाखंड OB जहाँ O(0,0) और B(6,8) है; अन्य दो बिंदु द्वितीय व तृतीय पाद में हैं।",
    "caption_en": "Segment OB from O(0,0) to B(6,8); other two points lie in Q II and Q III.",
    "viewBox": "0 0 560 260",
    "elements": [
      {
        "kind": "arrow",
        "x1": 40,
        "y1": 140,
        "x2": 520,
        "y2": 140,
        "stroke": "#334155",
        "strokeWidth": 2
      },
      {
        "kind": "arrow",
        "x1": 280,
        "y1": 245,
        "x2": 280,
        "y2": 18,
        "stroke": "#334155",
        "strokeWidth": 2
      },
      {
        "kind": "line",
        "x1": 280,
        "y1": 140,
        "x2": 430,
        "y2": 44,
        "stroke": "#1E3A8A",
        "strokeWidth": 2.8
      },
      {
        "kind": "circle",
        "cx": 280,
        "cy": 140,
        "r": 4.5,
        "fill": "#334155"
      },
      {
        "kind": "circle",
        "cx": 430,
        "cy": 44,
        "r": 5.5,
        "fill": "#1E3A8A"
      },
      {
        "kind": "circle",
        "cx": 170,
        "cy": 74,
        "r": 7,
        "fill": "#D97706"
      },
      {
        "kind": "circle",
        "cx": 355,
        "cy": 92,
        "r": 7,
        "fill": "#059669"
      },
      {
        "kind": "circle",
        "cx": 195,
        "cy": 205,
        "r": 7,
        "fill": "#DC2626"
      },
      {
        "kind": "label",
        "x": 442,
        "y": 46,
        "text_hi": "B(6, 8)",
        "text_en": "B(6, 8)",
        "fill": "#1E3A8A",
        "fontSize": 13,
        "anchor": "start",
        "bold": true
      },
      {
        "kind": "label",
        "x": 148,
        "y": 66,
        "text_hi": "(1)",
        "text_en": "(1)",
        "fill": "#B45309",
        "fontSize": 15,
        "anchor": "end",
        "bold": true
      },
      {
        "kind": "label",
        "x": 374,
        "y": 98,
        "text_hi": "(2)",
        "text_en": "(2)",
        "fill": "#047857",
        "fontSize": 15,
        "anchor": "start",
        "bold": true
      },
      {
        "kind": "label",
        "x": 174,
        "y": 210,
        "text_hi": "(3)",
        "text_en": "(3)",
        "fill": "#B91C1C",
        "fontSize": 15,
        "anchor": "end",
        "bold": true
      },
      {
        "kind": "label",
        "x": 514,
        "y": 132,
        "text_hi": "X",
        "text_en": "X",
        "fill": "#334155",
        "fontSize": 12,
        "anchor": "end",
        "bold": true
      },
      {
        "kind": "label",
        "x": 292,
        "y": 28,
        "text_hi": "Y",
        "text_en": "Y",
        "fill": "#334155",
        "fontSize": 12,
        "anchor": "start",
        "bold": true
      }
    ]
  },
  "hotspots": [
    {
      "id": "cg-h1",
      "x": 170,
      "y": 74,
      "label_code": "1",
      "answer_hi": "द्वितीय पाद (−4, 5)",
      "answer_en": "Quadrant II (-4, 5)",
      "options_hi": [
        "द्वितीय पाद (−4, 5)",
        "मध्यबिंदु (3, 4)",
        "तृतीय पाद (−3, −4)"
      ],
      "options_en": [
        "Quadrant II (-4, 5)",
        "Midpoint (3, 4)",
        "Quadrant III (-3, -4)"
      ]
    },
    {
      "id": "cg-h2",
      "x": 355,
      "y": 92,
      "label_code": "2",
      "answer_hi": "मध्यबिंदु (3, 4)",
      "answer_en": "Midpoint (3, 4)",
      "options_hi": [
        "द्वितीय पाद (−4, 5)",
        "मध्यबिंदु (3, 4)",
        "तृतीय पाद (−3, −4)"
      ],
      "options_en": [
        "Quadrant II (-4, 5)",
        "Midpoint (3, 4)",
        "Quadrant III (-3, -4)"
      ]
    },
    {
      "id": "cg-h3",
      "x": 195,
      "y": 205,
      "label_code": "3",
      "answer_hi": "तृतीय पाद (−3, −4)",
      "answer_en": "Quadrant III (-3, -4)",
      "options_hi": [
        "द्वितीय पाद (−4, 5)",
        "मध्यबिंदु (3, 4)",
        "तृतीय पाद (−3, −4)"
      ],
      "options_en": [
        "Quadrant II (-4, 5)",
        "Midpoint (3, 4)",
        "Quadrant III (-3, -4)"
      ]
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000020-0007-4000-8000-000000000005', 'bseb-10-math', 'bseb-10-math-ch7', 'Collinearity Condition', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB 2022',
    'तीन बिंदुओं के संरेख (Collinear) होने की मुख्य शर्त को सही क्रम में सजाएँ:',
    'Assemble the core condition for three points to be collinear:',
    NULL, NULL,
    'तीन बिंदु संरेख होते हैं यदि उनसे बने त्रिभुज का क्षेत्रफल 0 हो।', 'Three points are collinear when the area of the triangle they form is 0.',
    'तीन बिंदु संरेख होते हैं यदि त्रिभुज का क्षेत्रफल = 0 हो।', 'Three points are collinear iff the area of their triangle equals 0.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "सही शब्दों को क्रम से जोड़कर संरेख शर्त बनाएँ",
  "prompt_en": "Order the tokens to state the collinearity condition",
  "grammar_formula": "संरेख ⇔ Δ = 0",
  "tokens": [
    "तीन",
    "बिंदु",
    "संरेख",
    "होंगे",
    "यदि",
    "त्रिभुज",
    "का",
    "क्षेत्रफल",
    "=",
    "0"
  ],
  "distractors": [
    "1",
    "परिमाप"
  ],
  "correct_sentence": "तीन बिंदु संरेख होंगे यदि त्रिभुज का क्षेत्रफल = 0",
  "pronunciation_hi": "तीन बिं-दु सं-रेख हों-गे य-दि त्रि-भुज का क्षे-त्र-फल ब-रा-बर शून-य"
}$json$::jsonb,
    true
  ),
  (
    '10000020-0007-4000-8000-000000000006', 'bseb-10-math', 'bseb-10-math-ch7', 'Circle Diameter Midpoint', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2024',
    'एक वृत्त का केंद्र $(2, -3)$ है और उसके व्यास $AB$ का एक सिरा $B(1, 4)$ है। दूसरे सिरे $A(x, y)$ के निर्देशांक निकालने की सही रणनीति व उत्तर चुनें:',
    'A circle has centre $(2, -3)$ and one diameter endpoint $B(1, 4)$. Choose the right method and coordinates for the other endpoint $A(x, y)$:',
    NULL, NULL,
    'केंद्र व्यास $AB$ का मध्यबिंदु है: $\frac{x + 1}{2} = 2$ तथा $\frac{y + 4}{2} = -3$।', 'Centre is midpoint of $AB$: $\frac{x + 1}{2} = 2$ and $\frac{y + 4}{2} = -3$.',
    '$x + 1 = 4 \implies x = 3$ तथा $y + 4 = -6 \implies y = -10$, अतः $A(3, -10)$।', '$x + 1 = 4 \implies x = 3$ and $y + 4 = -6 \implies y = -10$, giving $A(3, -10)$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "PICTURE_GRAMMAR",
  "scene_title_hi": "वृत्त के व्यास का अज्ञात सिरा खोजें",
  "scene_title_en": "Find Unknown Endpoint of a Circle Diameter",
  "prompt_hi": "केंद्र O(2, −3) और सिरा B(1, 4) होने पर दूसरे सिरे A के लिए सही हल चुनें:",
  "prompt_en": "Pick the right method and result for endpoint A given centre O(2, -3) and B(1, 4):",
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "मध्यबिंदु सूत्र: A(1.5, 0.5)",
      "label_en": "Midpoint of O and B: A(1.5, 0.5)"
    },
    {
      "id": "c2",
      "icon": "PenTool",
      "label_hi": "अंतर लें: A(1, −7)",
      "label_en": "Subtract coordinates: A(1, -7)"
    },
    {
      "id": "c3",
      "icon": "Sigma",
      "label_hi": "केंद्र = मध्यबिंदु ⇒ (x+1)/2 = 2, (y+4)/2 = −3 ⇒ A(3, −10)",
      "label_en": "Centre = midpoint => (x+1)/2 = 2, (y+4)/2 = -3 => A(3, -10)"
    },
    {
      "id": "c4",
      "icon": "List",
      "label_hi": "योग करें: A(3, 1)",
      "label_en": "Add coordinates: A(3, 1)"
    }
  ],
  "correct_choice_id": "c3"
}$json$::jsonb,
    true
  ),
  (
    '10000020-0007-4000-8000-000000000007', 'bseb-10-math', 'bseb-10-math-ch7', 'Quadrant Identification', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'बिंदु $(-3, -5)$ किस चतुर्थांश (पाद) में स्थित है?',
    'In which quadrant does the point $(-3, -5)$ lie?',
    $json$[{"key":"A","text_hi":"तृतीय पाद (Quadrant III)","text_en":"Quadrant III"},{"key":"B","text_hi":"प्रथम पाद (Quadrant I)","text_en":"Quadrant I"},{"key":"C","text_hi":"द्वितीय पाद (Quadrant II)","text_en":"Quadrant II"},{"key":"D","text_hi":"चतुर्थ पाद (Quadrant IV)","text_en":"Quadrant IV"}]$json$::jsonb, 'A',
    'यहाँ भुज और कोटि दोनों ऋणात्मक $(- , -)$ हैं।', 'Both coordinates are negative $(-, -)$.',
    '$(-, -)$ चिह्न तृतीय पाद (Quadrant III) के होते हैं।', 'Points with sign $(-, -)$ lie in Quadrant III.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0007-4000-8000-000000000008', 'bseb-10-math', 'bseb-10-math-ch7', 'Origin Distance', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    'बिंदु $P(-6, 8)$ की मूल बिंदु $(0, 0)$ से दूरी क्या होगी?',
    'What is the distance of point $P(-6, 8)$ from the origin $(0, 0)$?',
    $json$[{"key":"A","text_hi":"$8$ इकाई","text_en":"$8$ units"},{"key":"B","text_hi":"$10$ इकाई","text_en":"$10$ units"},{"key":"C","text_hi":"$14$ इकाई","text_en":"$14$ units"},{"key":"D","text_hi":"$2\\sqrt{7}$ इकाई","text_en":"$2\\sqrt{7}$ units"}]$json$::jsonb, 'B',
    'सूत्र $\sqrt{x^2 + y^2}$ में $x = -6, y = 8$ रखें।', 'Compute $\sqrt{(-6)^2 + 8^2}$.',
    '$OP = \sqrt{36 + 64} = \sqrt{100} = 10$ इकाई।', '$OP = \sqrt{36 + 64} = 10$ units.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0007-4000-8000-000000000009', 'bseb-10-math', 'bseb-10-math-ch7', 'Distance from X-Axis', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'बिंदु $(3, -4)$ की X-अक्ष से लांबिक दूरी कितनी होगी?',
    'What is the perpendicular distance of point $(3, -4)$ from the X-axis?',
    $json$[{"key":"A","text_hi":"$3$ इकाई","text_en":"$3$ units"},{"key":"B","text_hi":"$-4$ इकाई","text_en":"$-4$ units"},{"key":"C","text_hi":"$4$ इकाई","text_en":"$4$ units"},{"key":"D","text_hi":"$5$ इकाई","text_en":"$5$ units"}]$json$::jsonb, 'C',
    'X-अक्ष से दूरी सदैव कोटि का धनात्मक मान $|y|$ होती है!', 'Distance from the X-axis is always $|y|$ (non-negative)!',
    'बिंदु $(3, -4)$ की X-अक्ष से दूरी $= |-4| = 4$ इकाई।', 'Perpendicular distance from the X-axis $= |-4| = 4$ units.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0007-4000-8000-000000000010', 'bseb-10-math', 'bseb-10-math-ch7', 'Distance Between Two Points', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2023',
    'बिंदुओं $A(2, 3)$ तथा $B(4, 1)$ के बीच की दूरी क्या होगी?',
    'What is the distance between points $A(2, 3)$ and $B(4, 1)$?',
    $json$[{"key":"A","text_hi":"$2$","text_en":"$2$"},{"key":"B","text_hi":"$4$","text_en":"$4$"},{"key":"C","text_hi":"$\\sqrt{2}$","text_en":"$\\sqrt{2}$"},{"key":"D","text_hi":"$2\\sqrt{2}$","text_en":"$2\\sqrt{2}$"}]$json$::jsonb, 'D',
    '$\sqrt{(4 - 2)^2 + (1 - 3)^2}$ निकालें।', 'Compute $\sqrt{(4 - 2)^2 + (1 - 3)^2}$.',
    '$AB = \sqrt{2^2 + (-2)^2} = \sqrt{4 + 4} = \sqrt{8} = 2\sqrt{2}$।', '$AB = \sqrt{4 + 4} = \sqrt{8} = 2\sqrt{2}$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0007-4000-8000-000000000011', 'bseb-10-math', 'bseb-10-math-ch7', 'Midpoint Formula', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2025',
    'बिंदुओं $A(-2, 8)$ और $B(-6, -4)$ को मिलाने वाले रेखाखंड का मध्यबिंदु क्या होगा?',
    'What is the midpoint of the line segment joining $A(-2, 8)$ and $B(-6, -4)$?',
    $json$[{"key":"A","text_hi":"$(-4, 2)$","text_en":"$(-4, 2)$"},{"key":"B","text_hi":"$(-4, 6)$","text_en":"$(-4, 6)$"},{"key":"C","text_hi":"$(4, 2)$","text_en":"$(4, 2)$"},{"key":"D","text_hi":"$(-2, 4)$","text_en":"$(-2, 4)$"}]$json$::jsonb, 'A',
    '$\left(\frac{-2 + (-6)}{2}, \frac{8 + (-4)}{2}\right)$ निकालें।', 'Compute $\left(\frac{-2 - 6}{2}, \frac{8 - 4}{2}\right)$.',
    '$M = \left(\frac{-8}{2}, \frac{4}{2}\right) = (-4, 2)$।', '$M = (-8/2, 4/2) = (-4, 2)$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0007-4000-8000-000000000012', 'bseb-10-math', 'bseb-10-math-ch7', 'Centroid of Triangle', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    'जिस त्रिभुज के शीर्ष $(2, 4), (0, 6)$ और $(4, -1)$ हैं, उसके केंद्रक (Centroid) के निर्देशांक क्या होंगे?',
    'What are the coordinates of the centroid of the triangle with vertices $(2, 4), (0, 6),$ and $(4, -1)$?',
    $json$[{"key":"A","text_hi":"$(3, 2)$","text_en":"$(3, 2)$"},{"key":"B","text_hi":"$(2, 3)$","text_en":"$(2, 3)$"},{"key":"C","text_hi":"$(2, 4)$","text_en":"$(2, 4)$"},{"key":"D","text_hi":"$(6, 9)$","text_en":"$(6, 9)$"}]$json$::jsonb, 'B',
    'तीनों $x$ को जोड़कर $3$ से और तीनों $y$ को जोड़कर $3$ से भाग दें।', 'Divide the sum of $x$s by $3$ and sum of $y$s by $3$.',
    '$G = \left(\frac{2+0+4}{3}, \frac{4+6-1}{3}\right) = \left(\frac{6}{3}, \frac{9}{3}\right) = (2, 3)$।', '$G = (6/3, 9/3) = (2, 3)$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0007-4000-8000-000000000013', 'bseb-10-math', 'bseb-10-math-ch7', 'Triangle Area with Axes', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2022',
    'शीर्षों $(0, 4), (0, 0)$ और $(3, 0)$ वाले त्रिभुज का क्षेत्रफल क्या होगा?',
    'What is the area of the triangle with vertices $(0, 4), (0, 0),$ and $(3, 0)$?',
    $json$[{"key":"A","text_hi":"$12$ वर्ग इकाई","text_en":"$12$ sq. units"},{"key":"B","text_hi":"$7$ वर्ग इकाई","text_en":"$7$ sq. units"},{"key":"C","text_hi":"$6$ वर्ग इकाई","text_en":"$6$ sq. units"},{"key":"D","text_hi":"$5$ वर्ग इकाई","text_en":"$5$ sq. units"}]$json$::jsonb, 'C',
    'यह X व Y अक्षों पर आधार $3$ व ऊँचाई $4$ वाला समकोण त्रिभुज है!', 'This right triangle has base $3$ along X-axis and height $4$ along Y-axis.',
    'क्षेत्रफल $= \frac{1}{2} \times 3 \times 4 = 6$ वर्ग इकाई।', 'Area $= \frac{1}{2} \times 3 \times 4 = 6$ sq. units.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0007-4000-8000-000000000014', 'bseb-10-math', 'bseb-10-math-ch7', 'Collinear k Value', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2024',
    'यदि बिंदु $(2, 3), (4, k)$ और $(6, -3)$ संरेख हैं, तो $k$ का मान क्या होगा?',
    'If the points $(2, 3), (4, k),$ and $(6, -3)$ are collinear, what is $k$?',
    $json$[{"key":"A","text_hi":"$3$","text_en":"$3$"},{"key":"B","text_hi":"$-3$","text_en":"$-3$"},{"key":"C","text_hi":"$2$","text_en":"$2$"},{"key":"D","text_hi":"$0$","text_en":"$0$"}]$json$::jsonb, 'D',
    'संरेख $\implies \Delta = 0$ रखें (या देखें कि $4$, $2$ व $6$ का ठीक मध्यबिंदु है!)।', 'Set area $= 0$ (or notice $x=4$ is midpoint of $2$ and $6$!).',
    '$2(k + 3) + 4(-3 - 3) + 6(3 - k) = 0 \implies 2k + 6 - 24 + 18 - 6k = 0 \implies -4k = 0 \implies k = 0$।', '$2(k+3) + 4(-6) + 6(3-k) = 0 \implies -4k = 0 \implies k = 0$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0007-4000-8000-000000000015', 'bseb-10-math', 'bseb-10-math-ch7', 'Trigonometric Distance', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2023',
    'बिंदुओं $(a\cos\theta, 0)$ तथा $(0, a\sin\theta)$ के बीच की दूरी क्या होगी ($a > 0$)?',
    'What is the distance between $(a\cos\theta, 0)$ and $(0, a\sin\theta)$ ($a > 0$)?',
    $json$[{"key":"A","text_hi":"$a$","text_en":"$a$"},{"key":"B","text_hi":"$a^2$","text_en":"$a^2$"},{"key":"C","text_hi":"$2a$","text_en":"$2a$"},{"key":"D","text_hi":"$\\sqrt{a}$","text_en":"$\\sqrt{a}$"}]$json$::jsonb, 'A',
    'सर्वसमिका $\cos^2\theta + \sin^2\theta = 1$ का उपयोग करें।', 'Apply $\cos^2\theta + \sin^2\theta = 1$.',
    '$d = \sqrt{(0 - a\cos\theta)^2 + (a\sin\theta - 0)^2} = \sqrt{a^2(\cos^2\theta + \sin^2\theta)} = \sqrt{a^2} = a$।', '$d = \sqrt{a^2(\cos^2\theta + \sin^2\theta)} = a$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0007-4000-8000-000000000016', 'bseb-10-math', 'bseb-10-math-ch7', 'Y-Axis Equation', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2025',
    'Y-अक्ष का समीकरण क्या होता है?',
    'What is the equation of the Y-axis?',
    $json$[{"key":"A","text_hi":"$y = 0$","text_en":"$y = 0$"},{"key":"B","text_hi":"$x = 0$","text_en":"$x = 0$"},{"key":"C","text_hi":"$x = y$","text_en":"$x = y$"},{"key":"D","text_hi":"$x + y = 0$","text_en":"$x + y = 0$"}]$json$::jsonb, 'B',
    'Y-अक्ष के प्रत्येक बिंदु $(0, y)$ का कौन-सा निर्देशांक सदैव शून्य होता है?', 'Which coordinate is always zero on every point $(0, y)$ of the Y-axis?',
    'Y-अक्ष पर हर बिंदु का $x$-निर्देशांक (भुज) $0$ होता है, अतः Y-अक्ष का समीकरण $x = 0$ है।', 'Every point on the Y-axis has $x = 0$, so its equation is $x = 0$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0007-4000-8000-000000000017', 'bseb-10-math', 'bseb-10-math-ch7', 'Y-Axis Division Ratio', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2024',
    'बिंदुओं $(5, -6)$ और $(-1, -4)$ को जोड़ने वाले रेखाखंड को Y-अक्ष किस अनुपात में विभाजित करता है?',
    'In what ratio does the Y-axis divide the segment joining $(5, -6)$ and $(-1, -4)$?',
    $json$[{"key":"A","text_hi":"$1 : 5$","text_en":"$1 : 5$"},{"key":"B","text_hi":"$3 : 2$","text_en":"$3 : 2$"},{"key":"C","text_hi":"$5 : 1$","text_en":"$5 : 1$"},{"key":"D","text_hi":"$2 : 3$","text_en":"$2 : 3$"}]$json$::jsonb, 'C',
    'Y-अक्ष पर $x = 0 \implies \frac{k(-1) + 5}{k + 1} = 0$।', 'On Y-axis, $x = 0 \implies -k + 5 = 0$.',
    '$\frac{-k + 5}{k + 1} = 0 \implies k = 5$, अतः अभीष्ट अनुपात $5 : 1$ है।', '$-k + 5 = 0 \implies k = 5$, giving ratio $5 : 1$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0007-4000-8000-000000000018', 'bseb-10-math', 'bseb-10-math-ch7', 'Distance Parameter Finding y', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2022',
    'यदि बिंदुओं $P(2, -3)$ और $Q(10, y)$ के बीच की दूरी $10$ इकाई हो, तो $y$ के संभावित मान क्या होंगे?',
    'If the distance between $P(2, -3)$ and $Q(10, y)$ is $10$ units, what are the values of $y$?',
    $json$[{"key":"A","text_hi":"$3, 9$","text_en":"$3, 9$"},{"key":"B","text_hi":"$-3, 9$","text_en":"$-3, 9$"},{"key":"C","text_hi":"$6, -6$","text_en":"$6, -6$"},{"key":"D","text_hi":"$3, -9$","text_en":"$3, -9$"}]$json$::jsonb, 'D',
    '$(10 - 2)^2 + (y + 3)^2 = 10^2 \implies (y + 3)^2 = 36$।', 'Solve $8^2 + (y + 3)^2 = 100 \implies y + 3 = \pm 6$.',
    '$64 + (y + 3)^2 = 100 \implies (y + 3)^2 = 36 \implies y + 3 = \pm 6 \implies y = 3$ या $y = -9$।', '$(y + 3)^2 = 36 \implies y + 3 = \pm 6 \implies y = 3$ or $y = -9$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0007-4000-8000-000000000019', 'bseb-10-math', 'bseb-10-math-ch7', 'Equidistant Point on X-Axis 2M', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2024',
    'X-अक्ष पर वह बिंदु ज्ञात कीजिए जो $A(2, -5)$ और $B(-2, 9)$ से समदूरस्थ है।',
    'Find the point on the X-axis which is equidistant from $A(2, -5)$ and $B(-2, 9)$.',
    NULL, NULL,
    'X-अक्ष पर बिंदु $P(x, 0)$ मानें और $PA^2 = PB^2$ हल करें।', 'Let the point be $P(x, 0)$ and solve $PA^2 = PB^2$.',
    NULL, NULL,
    'माना X-अक्ष पर अभीष्ट बिंदु $P(x, 0)$ है।
चूँकि $P$, बिंदुओं $A(2, -5)$ व $B(-2, 9)$ से समदूरस्थ है, अतः $PA = PB \implies PA^2 = PB^2$।

**दूरी सूत्र से:**
$$(x - 2)^2 + (0 + 5)^2 = (x + 2)^2 + (0 - 9)^2$$
$$x^2 - 4x + 4 + 25 = x^2 + 4x + 4 + 81$$
$$-4x + 29 = 4x + 85 \implies -8x = 56 \implies x = -7$$
**उत्तर:** X-अक्ष पर अभीष्ट बिंदु **$(-7, 0)$** है।', 'Let the required point on the X-axis be $P(x, 0)$. Since $PA = PB$, $PA^2 = PB^2$:
$$(x - 2)^2 + 5^2 = (x + 2)^2 + (-9)^2$$
$$x^2 - 4x + 29 = x^2 + 4x + 85 \implies -8x = 56 \implies x = -7$$
**Answer:** The required point is **$(-7, 0)$**.',
    $json$[{"cue_hi":"X-अक्ष पर बिंदु = (x, 0)","cue_en":"Point on X-axis = (x, 0)"},{"cue_hi":"PA² = PB² से x² कट जाता है और x = -7 मिलता है","cue_en":"PA^2 = PB^2 cancels x^2 leaving x = -7"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"बिंदु P(x, 0) मानकर PA² = PB² समीकरण स्थापित करना","criterion_en":"Sets P(x, 0) and writes PA^2 = PB^2 correctly"},{"step_no":2,"marks":1,"criterion_hi":"समीकरण हल कर x = -7 और अभीष्ट बिंदु (-7, 0) लिखना","criterion_en":"Solves x = -7 and states point (-7, 0)"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0007-4000-8000-000000000020', 'bseb-10-math', 'bseb-10-math-ch7', 'Quadrilateral Area 5M', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2025',
    'उस चतुर्भुज का क्षेत्रफल ज्ञात कीजिए जिसके शीर्ष इसी क्रम में $A(-4, -2),\; B(-3, -5),\; C(3, -2)$ तथा $D(2, 3)$ हैं।',
    'Find the area of the quadrilateral whose vertices, taken in order, are $A(-4, -2),\; B(-3, -5),\; C(3, -2),$ and $D(2, 3)$.',
    NULL, NULL,
    'विकर्ण $AC$ खींचकर $\text{ar}(ABCD) = \text{ar}(\triangle ABC) + \text{ar}(\triangle ACD)$ निकालें।', 'Draw diagonal $AC$ and sum the areas of $\triangle ABC$ and $\triangle ACD$.',
    NULL, NULL,
    'दिए गए शीर्ष क्रम से हैं: $A(-4, -2),\; B(-3, -5),\; C(3, -2),\; D(2, 3)$।
विकर्ण $AC$ मिलाने पर चतुर्भुज $ABCD$ दो त्रिभुजों $\triangle ABC$ और $\triangle ACD$ में विभाजित होता है।

**चरण 1 — सूत्र:** $\Delta = \frac{1}{2}|x_1(y_2 - y_3) + x_2(y_3 - y_1) + x_3(y_1 - y_2)|$

**चरण 2 — $\triangle ABC$ का क्षेत्रफल ($A(-4,-2), B(-3,-5), C(3,-2)$):**
$$\text{ar}(\triangle ABC) = \frac{1}{2}\big|-4(-5 - (-2)) + (-3)(-2 - (-2)) + 3(-2 - (-5))\big|$$
$$= \frac{1}{2}\big|-4(-3) + (-3)(0) + 3(3)\big| = \frac{1}{2}|12 + 0 + 9| = \frac{21}{2} = 10.5$$ वर्ग इकाई।

**चरण 3 — $\triangle ACD$ का क्षेत्रफल ($A(-4,-2), C(3,-2), D(2,3)$):**
$$\text{ar}(\triangle ACD) = \frac{1}{2}\big|-4(-2 - 3) + 3(3 - (-2)) + 2(-2 - (-2))\big|$$
$$= \frac{1}{2}\big|-4(-5) + 3(5) + 2(0)\big| = \frac{1}{2}|20 + 15 + 0| = \frac{35}{2} = 17.5$$ वर्ग इकाई।

**चरण 4 — कुल क्षेत्रफल:**
$$\text{ar}(ABCD) = \frac{21}{2} + \frac{35}{2} = \frac{56}{2} = 28$$ वर्ग इकाई।
**उत्तर:** चतुर्भुज $ABCD$ का क्षेत्रफल **$28$ वर्ग इकाई** है।', 'Join diagonal $AC$ to split quadrilateral $ABCD$ into $\triangle ABC$ and $\triangle ACD$.

**Step 1 (Formula):** $\Delta = \frac{1}{2}|x_1(y_2 - y_3) + x_2(y_3 - y_1) + x_3(y_1 - y_2)|$.

**Step 2 ($\text{ar}(\triangle ABC)$):**
$$\frac{1}{2}|-4(-5+2) - 3(-2+2) + 3(-2+5)| = \frac{1}{2}|12 + 0 + 9| = \frac{21}{2}\text{ sq. units}$$

**Step 3 ($\text{ar}(\triangle ACD)$):**
$$\frac{1}{2}|-4(-2-3) + 3(3+2) + 2(-2+2)| = \frac{1}{2}|20 + 15 + 0| = \frac{35}{2}\text{ sq. units}$$

**Step 4 (Total Area):** $\text{ar}(ABCD) = \frac{21}{2} + \frac{35}{2} = 28$ sq. units.
**Answer:** **$28$ sq. units**.',
    $json$[{"cue_hi":"विकर्ण AC से दो त्रिभुज: ΔABC + ΔACD","cue_en":"Split via diagonal AC into ΔABC + ΔACD"},{"cue_hi":"ar(ΔABC) = 21/2, ar(ΔACD) = 35/2","cue_en":"ar(ΔABC) = 21/2, ar(ΔACD) = 35/2"},{"cue_hi":"कुल योग = 56/2 = 28 वर्ग इकाई","cue_en":"Total sum = 56/2 = 28 sq. units"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"विकर्ण AC खींचकर त्रिभुज क्षेत्रफल का शुद्ध सूत्र लिखना","criterion_en":"Splits via diagonal AC and states triangle area formula"},{"step_no":2,"marks":1.5,"criterion_hi":"ar(ΔABC) = 21/2 वर्ग इकाई की सटीक गणना","criterion_en":"Computes ar(ΔABC) = 21/2 accurately"},{"step_no":3,"marks":1.5,"criterion_hi":"ar(ΔACD) = 35/2 वर्ग इकाई की सटीक गणना","criterion_en":"Computes ar(ΔACD) = 35/2 accurately"},{"step_no":4,"marks":1,"criterion_hi":"दोनों को जोड़कर अंतिम उत्तर 28 वर्ग इकाई लिखना","criterion_en":"Adds both areas to conclude 28 sq. units"}]$json$::jsonb,
    NULL,
    true
  )
ON CONFLICT (id) DO UPDATE SET
  subject_id          = EXCLUDED.subject_id,
  chapter_id          = EXCLUDED.chapter_id,
  topic_tag           = EXCLUDED.topic_tag,
  bank_pool           = EXCLUDED.bank_pool,
  question_type       = EXCLUDED.question_type,
  difficulty_tier     = EXCLUDED.difficulty_tier,
  exam_year_tag       = EXCLUDED.exam_year_tag,
  q_hi                = EXCLUDED.q_hi,
  q_en                = EXCLUDED.q_en,
  options_json        = EXCLUDED.options_json,
  correct_option      = EXCLUDED.correct_option,
  clue_hi             = EXCLUDED.clue_hi,
  clue_en             = EXCLUDED.clue_en,
  explanation_hi      = EXCLUDED.explanation_hi,
  explanation_en      = EXCLUDED.explanation_en,
  model_answer_hi     = EXCLUDED.model_answer_hi,
  model_answer_en     = EXCLUDED.model_answer_en,
  memory_cues_json    = EXCLUDED.memory_cues_json,
  marking_scheme_json = EXCLUDED.marking_scheme_json,
  visual_asset_json   = EXCLUDED.visual_asset_json,
  is_published        = EXCLUDED.is_published;

-- #############################################################################
-- CHAPTER 8: BSEB-10-MATH-CH8 — Introduction to Trigonometry
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-math-ch8',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: त्रिकोणमिति का परिचय (Trigonometry)",
  "title_en": "30-Second Mindmap: Introduction to Trigonometry",
  "read_time_seconds": 30,
  "central_node": {
    "id": "math8-root",
    "label_hi": "त्रिकोणमिति (समकोण त्रिभुज)",
    "label_en": "Trigonometry (Right Triangle)",
    "subtitle_hi": "कोण व भुजाओं का संबंध · BSEB सर्वाधिक भार: 14 अंक!",
    "subtitle_en": "Angle-Side Ratios · Highest BSEB Weightage: 14 Marks!"
  },
  "branches": [
    {
      "id": "math8-b1",
      "label_hi": "1. छह अनुपात (लाल / कक्का)",
      "label_en": "1. Six Ratios (SOH-CAH-TOA)",
      "color": "#1E3A8A",
      "formula_latex": "\\sin\\theta = \\frac{P}{H},\\; \\cos\\theta = \\frac{B}{H},\\; \\tan\\theta = \\frac{P}{B}",
      "children": [
        {
          "id": "math8-b1a",
          "label_hi": "व्युत्क्रम: cosec = 1/sin, sec = 1/cos, cot = 1/tan",
          "label_en": "Reciprocals: cosec = 1/sin, sec = 1/cos, cot = 1/tan"
        },
        {
          "id": "math8-b1b",
          "label_hi": "tan θ = sin θ / cos θ तथा cot θ = cos θ / sin θ",
          "label_en": "tan θ = sin θ / cos θ and cot θ = cos θ / sin θ"
        }
      ]
    },
    {
      "id": "math8-b2",
      "label_hi": "2. मानक कोण (0° से 90°)",
      "label_en": "2. Standard Angles (0° to 90°)",
      "color": "#047857",
      "children": [
        {
          "id": "math8-b2a",
          "label_hi": "sin ट्रिक: √(0/4), √(1/4), √(2/4), √(3/4), √(4/4)",
          "label_en": "sin trick: sqrt(0/4), sqrt(1/4), sqrt(2/4), sqrt(3/4), sqrt(4/4)"
        },
        {
          "id": "math8-b2b",
          "label_hi": "cos के लिए sin की पंक्ति उलट दें; tan = sin / cos",
          "label_en": "Reverse sin row for cos; divide sin/cos for tan"
        }
      ]
    },
    {
      "id": "math8-b3",
      "label_hi": "3. पूरक कोण (90° − θ)",
      "label_en": "3. Complementary Angles (90° - θ)",
      "color": "#B45309",
      "formula_latex": "\\sin(90^\\circ - \\theta) = \\cos\\theta,\\; \\tan(90^\\circ - \\theta) = \\cot\\theta",
      "children": [
        {
          "id": "math8-b3a",
          "label_hi": "sin ↔ cos | tan ↔ cot | sec ↔ cosec",
          "label_en": "sin <-> cos | tan <-> cot | sec <-> cosec"
        },
        {
          "id": "math8-b3b",
          "label_hi": "यदि A + B = 90° ⇒ sin A / cos B = 1, tan A · tan B = 1",
          "label_en": "If A + B = 90° => sin A / cos B = 1, tan A · tan B = 1"
        }
      ]
    },
    {
      "id": "math8-b4",
      "label_hi": "4. तीन मूल सर्वसमिकाएँ (5M)",
      "label_en": "4. Three Core Identities (5M)",
      "color": "#B91C1C",
      "formula_latex": "\\sin^2\\theta + \\cos^2\\theta = 1,\\; \\sec^2\\theta - \\tan^2\\theta = 1",
      "children": [
        {
          "id": "math8-b4a",
          "label_hi": "1 + tan²θ = sec²θ  तथा  1 + cot²θ = cosec²θ",
          "label_en": "1 + tan^2θ = sec^2θ and 1 + cot^2θ = cosec^2θ"
        },
        {
          "id": "math8-b4b",
          "label_hi": "सिद्ध करने का मंत्र: सबको sin व cos में बदलें!",
          "label_en": "Proof mantra: convert everything to sin and cos!"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "math8-sec1",
    "order": 1,
    "heading_hi": "1. छह त्रिकोणमितीय अनुपात — लाल / कक्का (LAL / KKA) का अचूक मंत्र",
    "heading_en": "1. Six Trigonometric Ratios — The Instant LAL/KKA & SOH-CAH-TOA Secret",
    "analogy_hi": "पटना के गोलघर पर खड़े होकर यदि आप ज़मीन पर किसी बिंदु को देखें, तो ऊँचाई (**लंब $P$**), ज़मीन की दूरी (**आधार $B$**) और तिरछी दृष्टि-रेखा (**कर्ण $H$**) मिलकर एक समकोण त्रिभुज बनाते हैं! कोण $\\theta$ के ठीक सामने वाली भुजा हमेशा **लंब ($P$)** होती है — बस यही एक नियम याद रख लें तो कोण बदलने पर भी कभी गलती नहीं होगी!",
    "analogy_en": "Standing atop Patna's Golghar looking down at a landmark forms a right triangle with vertical height (**Perpendicular $P$**), ground distance (**Base $B$**), and line of sight (**Hypotenuse $H$**). Remember the golden rule: the side **directly opposite angle $\\theta$** is ALWAYS the Perpendicular ($P$)!",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "समकोण ΔABC में कोण θ के सापेक्ष लंब (P), आधार (B) तथा कर्ण (H)",
      "title_en": "Perpendicular (P), Base (B), and Hypotenuse (H) Relative to Angle θ in Right ΔABC",
      "caption_hi": "ध्यान दें: कर्ण (H) सदा 90° के सामने रहता है, जबकि कोण θ के सामने वाली भुजा लंब (P) और सटी भुजा आधार (B) होती है।",
      "caption_en": "Hypotenuse H is always opposite 90°; Opposite to θ is P, and Adjacent to θ is B.",
      "viewBox": "0 0 620 255",
      "elements": [
        {
          "kind": "polygon",
          "points": "90,210 380,210 380,45",
          "fill": "#EFF6FF",
          "stroke": "#1E3A8A",
          "strokeWidth": 2.8
        },
        {
          "kind": "rect",
          "x": 360,
          "y": 190,
          "width": 20,
          "height": 20,
          "fill": "none",
          "stroke": "#DC2626",
          "strokeWidth": 2
        },
        {
          "kind": "path",
          "d": "M 145 210 A 55 55 0 0 0 137 183",
          "fill": "none",
          "stroke": "#059669",
          "strokeWidth": 2.5
        },
        {
          "kind": "label",
          "x": 162,
          "y": 200,
          "text_hi": "θ",
          "text_en": "θ",
          "fill": "#047857",
          "fontSize": 16,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "label",
          "x": 74,
          "y": 218,
          "text_hi": "A",
          "text_en": "A",
          "fill": "#1E3A8A",
          "fontSize": 15,
          "anchor": "end",
          "bold": true
        },
        {
          "kind": "label",
          "x": 394,
          "y": 218,
          "text_hi": "B (90°)",
          "text_en": "B (90°)",
          "fill": "#DC2626",
          "fontSize": 14,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "label",
          "x": 392,
          "y": 44,
          "text_hi": "C",
          "text_en": "C",
          "fill": "#1E3A8A",
          "fontSize": 15,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "label",
          "x": 235,
          "y": 234,
          "text_hi": "आधार (Base, B / आ)",
          "text_en": "Base (B / Adjacent)",
          "fill": "#1E3A8A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 396,
          "y": 128,
          "text_hi": "लंब (P / ल)",
          "text_en": "Perpendicular (P)",
          "fill": "#047857",
          "fontSize": 13,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "label",
          "x": 205,
          "y": 112,
          "text_hi": "कर्ण (H / क)",
          "text_en": "Hypotenuse (H)",
          "fill": "#B45309",
          "fontSize": 13,
          "anchor": "end",
          "bold": true
        },
        {
          "kind": "rect",
          "x": 470,
          "y": 34,
          "width": 138,
          "height": 175,
          "rx": 10,
          "fill": "#FFFBEB",
          "stroke": "#D97706",
          "strokeWidth": 1.8
        },
        {
          "kind": "label",
          "x": 539,
          "y": 58,
          "text_hi": "लाल / कक्का",
          "text_en": "P B P / H H B",
          "fill": "#B45309",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 539,
          "y": 86,
          "text_hi": "sin θ = ल / क = P/H",
          "text_en": "sin θ = P / H",
          "fill": "#0F172A",
          "fontSize": 12,
          "anchor": "middle",
          "bold": false
        },
        {
          "kind": "label",
          "x": 539,
          "y": 112,
          "text_hi": "cos θ = आ / क = B/H",
          "text_en": "cos θ = B / H",
          "fill": "#0F172A",
          "fontSize": 12,
          "anchor": "middle",
          "bold": false
        },
        {
          "kind": "label",
          "x": 539,
          "y": 138,
          "text_hi": "tan θ = ल / आ = P/B",
          "text_en": "tan θ = P / B",
          "fill": "#0F172A",
          "fontSize": 12,
          "anchor": "middle",
          "bold": false
        },
        {
          "kind": "label",
          "x": 539,
          "y": 168,
          "text_hi": "उल्टा: cosec, sec, cot",
          "text_en": "Inverse: csc, sec, cot",
          "fill": "#047857",
          "fontSize": 11,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 539,
          "y": 192,
          "text_hi": "H² = P² + B²",
          "text_en": "H^2 = P^2 + B^2",
          "fill": "#1E3A8A",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        }
      ]
    },
    "concept_md_hi": "### छह त्रिकोणमितीय अनुपात एवं उनके व्युत्क्रम\nसमकोण त्रिभुज में न्यूनकोण $\\theta$ के लिए:\n- $\\sin\\theta = \\frac{P}{H}$, $\\quad \\csc\\theta = \\frac{H}{P} = \\frac{1}{\\sin\\theta}$\n- $\\cos\\theta = \\frac{B}{H}$, $\\quad \\sec\\theta = \\frac{H}{B} = \\frac{1}{\\cos\\theta}$\n- $\\tan\\theta = \\frac{P}{B} = \\frac{\\sin\\theta}{\\cos\\theta}$, $\\quad \\cot\\theta = \\frac{B}{P} = \\frac{\\cos\\theta}{\\sin\\theta} = \\frac{1}{\\tan\\theta}$\n\n### हल किया हुआ उदाहरण (BSEB में हर साल 2M!)\nयदि $\\sin A = \\frac{3}{4}$ हो, तो $\\cos A$ और $\\tan A$ ज्ञात करें।\n- माना $P = 3k, H = 4k$। पाइथागोरस प्रमेय से आधार $B = \\sqrt{(4k)^2 - (3k)^2} = \\sqrt{16k^2 - 9k^2} = \\sqrt{7}\\,k$।\n- अतः $\\cos A = \\frac{B}{H} = \\frac{\\sqrt{7}}{4}$ तथा $\\tan A = \\frac{P}{B} = \\frac{3}{\\sqrt{7}}$।",
    "concept_md_en": "### Six Trigonometric Ratios & Reciprocals\n- $\\sin\\theta = \\frac{P}{H} \\leftrightarrow \\csc\\theta = \\frac{H}{P}$ | $\\cos\\theta = \\frac{B}{H} \\leftrightarrow \\sec\\theta = \\frac{H}{B}$ | $\\tan\\theta = \\frac{P}{B} \\leftrightarrow \\cot\\theta = \\frac{B}{P}$.\n- **Quotient Rules:** $\\tan\\theta = \\frac{\\sin\\theta}{\\cos\\theta}$ and $\\cot\\theta = \\frac{\\cos\\theta}{\\sin\\theta}$.\n\n**Worked Example:** Given $\\sin A = \\frac{3}{4}$, let $P = 3k, H = 4k \\implies B = \\sqrt{16 - 9}\\,k = \\sqrt{7}\\,k \\implies \\cos A = \\frac{\\sqrt{7}}{4}, \\tan A = \\frac{3}{\\sqrt{7}}$.",
    "exam_tip_hi": "OMR में याद रखें: चूँकि कर्ण $H$ हमेशा सबसे बड़ी भुजा है, इसलिए **$\\sin\\theta$ और $\\cos\\theta$ का मान कभी $1$ से बड़ा नहीं हो सकता** ($\\le 1$), जबकि $\\sec\\theta$ व $\\csc\\theta$ हमेशा $\\ge 1$ होते हैं!",
    "exam_tip_en": "Since hypotenuse $H$ is the longest side, **$\\sin\\theta$ and $\\cos\\theta$ NEVER exceed $1$**, whereas $\\sec\\theta$ and $\\csc\\theta$ are always $\\ge 1$!",
    "glossary_terms": [
      {
        "term_hi": "त्रिकोणमितीय अनुपात",
        "term_en": "Trigonometric Ratios",
        "pronunciation_hi": "त्रि-कोण-मि-ती-य अ-नु-पात",
        "definition_hi": "समकोण त्रिभुज के किसी न्यूनकोण के सापेक्ष उसकी दो भुजाओं के अनुपात ($\\sin, \\cos, \\tan, \\csc, \\sec, \\cot$)।",
        "definition_en": "Ratios of pairs of sides of a right triangle relative to an acute reference angle."
      },
      {
        "term_hi": "व्युत्क्रम संबंध (Reciprocal Relation)",
        "term_en": "Reciprocal Relation",
        "pronunciation_hi": "व्युत-क्रम सं-बंध",
        "definition_hi": "वे युग्म जिनका गुणनफल सदैव $1$ होता है: $\\sin\\theta\\csc\\theta = 1,\\; \\cos\\theta\\sec\\theta = 1,\\; \\tan\\theta\\cot\\theta = 1$।",
        "definition_en": "Reciprocal pairs multiplying to $1$: $\\sin\\theta\\csc\\theta = 1, \\cos\\theta\\sec\\theta = 1, \\tan\\theta\\cot\\theta = 1$."
      }
    ],
    "quick_check": {
      "q_hi": "यदि $\\tan\\theta = \\frac{4}{3}$ हो, तो $\\sin\\theta$ का मान क्या होगा?",
      "q_en": "If $\\tan\\theta = \\frac{4}{3}$, what is $\\sin\\theta$?",
      "answer_hi": "$P = 4, B = 3 \\implies H = \\sqrt{16 + 9} = 5$, अतः $\\sin\\theta = \\frac{4}{5}$।",
      "answer_en": "$P = 4, B = 3 \\implies H = 5$, so $\\sin\\theta = \\frac{4}{5}$."
    }
  },
  {
    "id": "math8-sec2",
    "order": 2,
    "heading_hi": "2. मानक कोणों ($0^\\circ, 30^\\circ, 45^\\circ, 60^\\circ, 90^\\circ$) की अचूक सारणी व उँगली ट्रिक",
    "heading_en": "2. Exact Standard Angles Table (0°–90°) & The 10-Second Finger Trick",
    "analogy_hi": "इस पूरी सारणी के 30 मानों को रटने की बिल्कुल ज़रूरत नहीं! बस $0, 1, 2, 3, 4$ लिखिए, सबको $4$ से भाग देकर वर्गमूल लगाइए — $\\sin$ की पूरी पंक्ति तैयार! उसे उल्टा लिखिए — $\\cos$ तैयार! और $\\sin$ को $\\cos$ से भाग दीजिए — $\\tan$ तैयार!",
    "analogy_en": "Never rote-memorize 30 table entries! Just take $\\sqrt{0/4}, \\sqrt{1/4}, \\sqrt{2/4}, \\sqrt{3/4}, \\sqrt{4/4}$ for $\\sin$, reverse it for $\\cos$, divide for $\\tan$, and flip for reciprocals!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "त्रिकोणमितीय मानक कोण सारणी (0°, 30°, 45°, 60°, 90°) — हर परीक्षा में 5–6 अंक!",
      "title_en": "Standard Trigonometric Values Table (0°, 30°, 45°, 60°, 90°)",
      "headers_hi": [
        "अनुपात",
        "0°",
        "30°",
        "45°",
        "60°",
        "90°"
      ],
      "headers_en": [
        "Ratio",
        "0°",
        "30°",
        "45°",
        "60°",
        "90°"
      ],
      "rows": [
        {
          "cells_hi": [
            "sin θ",
            "0",
            "1/2",
            "1/√2",
            "√3/2",
            "1"
          ],
          "cells_en": [
            "sin θ",
            "0",
            "1/2",
            "1/√2",
            "√3/2",
            "1"
          ]
        },
        {
          "cells_hi": [
            "cos θ",
            "1",
            "√3/2",
            "1/√2",
            "1/2",
            "0"
          ],
          "cells_en": [
            "cos θ",
            "1",
            "√3/2",
            "1/√2",
            "1/2",
            "0"
          ]
        },
        {
          "cells_hi": [
            "tan θ",
            "0",
            "1/√3",
            "1",
            "√3",
            "अपरिभाषित (∞)"
          ],
          "cells_en": [
            "tan θ",
            "0",
            "1/√3",
            "1",
            "√3",
            "Not defined"
          ]
        },
        {
          "cells_hi": [
            "cosec θ",
            "अपरिभाषित",
            "2",
            "√2",
            "2/√3",
            "1"
          ],
          "cells_en": [
            "cosec θ",
            "Not defined",
            "2",
            "√2",
            "2/√3",
            "1"
          ]
        },
        {
          "cells_hi": [
            "sec θ",
            "1",
            "2/√3",
            "√2",
            "2",
            "अपरिभाषित"
          ],
          "cells_en": [
            "sec θ",
            "1",
            "2/√3",
            "√2",
            "2",
            "Not defined"
          ]
        },
        {
          "cells_hi": [
            "cot θ",
            "अपरिभाषित",
            "√3",
            "1",
            "1/√3",
            "0"
          ],
          "cells_en": [
            "cot θ",
            "Not defined",
            "√3",
            "1",
            "1/√3",
            "0"
          ]
        }
      ]
    },
    "concept_md_hi": "### सारणी से जुड़े BSEB के 4 सुपर-रिपीट OMR तथ्य\n1. **$\\theta$ बढ़ने पर प्रवृत्ति ($0^\\circ \\to 90^\\circ$):** $\\sin\\theta$ और $\\tan\\theta$ का मान **बढ़ता है**, जबकि $\\cos\\theta$ और $\\cot\\theta$ का मान **घटता है**।\n2. **किस कोण पर $\\sin\\theta = \\cos\\theta$?** केवल **$\\theta = 45^\\circ$** पर (दोनों $= \\frac{1}{\\sqrt{2}}$)! **(BSEB 2020, 2022, 2024)**\n3. **रेडियन (Radian) रूपांतरण ट्रिक:** $\\pi = 180^\\circ \\implies \\frac{\\pi}{2} = 90^\\circ, \\frac{\\pi}{3} = 60^\\circ, \\frac{\\pi}{4} = 45^\\circ, \\frac{\\pi}{6} = 30^\\circ$! जैसे $\\tan\\frac{\\pi}{3} = \\tan 60^\\circ = \\sqrt{3}$!\n4. **अति-महत्वपूर्ण सूत्र-मूल्य:**\n   - $\\frac{2\\tan 30^\\circ}{1 + \\tan^2 30^\\circ} = \\sin 60^\\circ = \\frac{\\sqrt{3}}{2}$\n   - $\\frac{1 - \\tan^2 45^\\circ}{1 + \\tan^2 45^\\circ} = \\frac{1 - 1}{1 + 1} = 0$\n   - $\\frac{2\\tan 30^\\circ}{1 - \\tan^2 30^\\circ} = \\tan 60^\\circ = \\sqrt{3}$",
    "concept_md_en": "### 4 Super-Repeated BSEB Facts from the Table\n1. As $\\theta$ increases from $0^\\circ$ to $90^\\circ$, $\\sin\\theta$ and $\\tan\\theta$ **increase**, while $\\cos\\theta$ and $\\cot\\theta$ **decrease**.\n2. $\\sin\\theta = \\cos\\theta$ uniquely at **$\\theta = 45^\\circ$** (and $\\tan 45^\\circ = \\cot 45^\\circ = 1$).\n3. **Radian Equivalence:** $\\pi = 180^\\circ \\implies \\frac{\\pi}{6} = 30^\\circ, \\frac{\\pi}{4} = 45^\\circ, \\frac{\\pi}{3} = 60^\\circ, \\frac{\\pi}{2} = 90^\\circ$.\n4. Classic OMR evaluations: $\\frac{1 - \\tan^2 45^\\circ}{1 + \\tan^2 45^\\circ} = 0$ and $\\frac{2\\tan 30^\\circ}{1 + \\tan^2 30^\\circ} = \\sin 60^\\circ$.",
    "exam_tip_hi": "बोर्ड परीक्षा शुरू होते ही रफ़ पन्ने के कोने में 20 सेकंड में यह सारणी लिख लें — इससे पूरे पेपर के 10+ त्रिकोणमिति सवालों में शून्य गलती होगी!",
    "exam_tip_en": "Jot down the 0°–90° table in 20 seconds on your rough sheet at the start of the exam to guarantee zero lookup slips!",
    "glossary_terms": [
      {
        "term_hi": "मानक कोण (Standard Angles)",
        "term_en": "Standard Angles",
        "pronunciation_hi": "मा-नक कोण",
        "definition_hi": "विशेष कोण $0^\\circ, 30^\\circ, 45^\\circ, 60^\\circ, 90^\\circ$ जिनके सटीक त्रिकोणमितीय मान ज्यामिति से ज्ञात हैं।",
        "definition_en": "Special angles $0^\\circ, 30^\\circ, 45^\\circ, 60^\\circ, 90^\\circ$ with exact radical trigonometric values."
      },
      {
        "term_hi": "रेडियन माप (Radian Measure)",
        "term_en": "Radian Measure",
        "pronunciation_hi": "रे-डि-यन माप",
        "definition_hi": "कोण माप की मानक इकाई जहाँ $\\pi$ रेडियन $= 180^\\circ$ होता है (अतः $\\pi/4 = 45^\\circ, \\pi/3 = 60^\\circ$)।",
        "definition_en": "Angular measure where $\\pi\\text{ rad} = 180^\\circ$ (so $\\pi/4 = 45^\\circ, \\pi/3 = 60^\\circ$)."
      }
    ],
    "quick_check": {
      "q_hi": "$\\sin^2 45^\\circ + \\cos^2 45^\\circ$ तथा $\\tan\\frac{\\pi}{3}$ के मान क्या होंगे?",
      "q_en": "What are the values of $\\sin^2 45^\\circ + \\cos^2 45^\\circ$ and $\\tan\\frac{\\pi}{3}$?",
      "answer_hi": "$\\sin^2 45^\\circ + \\cos^2 45^\\circ = 1$, तथा $\\tan\\frac{\\pi}{3} = \\tan 60^\\circ = \\sqrt{3}$।",
      "answer_en": "$\\sin^2 45^\\circ + \\cos^2 45^\\circ = 1$, and $\\tan\\frac{\\pi}{3} = \\tan 60^\\circ = \\sqrt{3}$."
    }
  },
  {
    "id": "math8-sec3",
    "order": 3,
    "heading_hi": "3. पूरक कोण (90° − θ) और तीन मूल त्रिकोणमितीय सर्वसमिकाएँ",
    "heading_en": "3. Complementary Angles (90° - θ) & Three Fundamental Identities",
    "analogy_hi": "समकोण त्रिभुज में एक कोण $90^\\circ$ है, तो बाकी दोनों न्यूनकोण मिलकर हमेशा **$90^\\circ$** होते हैं — यानी यदि एक $\\theta$ है, तो दूसरा $(90^\\circ - \\theta)$ है! एक कोण का लंब दूसरे कोण का आधार बन जाता है, इसलिए $\\sin(90^\\circ - \\theta) = \\cos\\theta$ स्वतः सिद्ध हो जाता है!",
    "analogy_en": "In any right triangle, the two acute angles always sum to $90^\\circ$: what is Opposite to $\\theta$ is Adjacent to $(90^\\circ - \\theta)$! That instantly explains why $\\sin(90^\\circ - \\theta) = \\cos\\theta$!",
    "visual_diagram": {
      "type": "FORMULA_CARD",
      "title_hi": "पूरक कोण एवं तीन मूल त्रिकोणमितीय सर्वसमिकाएँ (100% बोर्ड अनिवार्य)",
      "title_en": "Complementary Angles & Three Fundamental Trigonometric Identities",
      "formulas": [
        {
          "latex": "\\sin^2\\theta + \\cos^2\\theta = 1",
          "meaning_hi": "प्रथम मूल सर्वसमिका ⇒ sin²θ = 1 − cos²θ तथा cos²θ = 1 − sin²θ",
          "meaning_en": "Identity 1 => sin^2θ = 1 - cos^2θ and cos^2θ = 1 - sin^2θ",
          "example_hi": "sin²63° + sin²27° = sin²63° + cos²63° = 1 (BSEB फेवरेट!)",
          "example_en": "sin^2(63°) + sin^2(27°) = sin^2(63°) + cos^2(63°) = 1"
        },
        {
          "latex": "1 + \\tan^2\\theta = \\sec^2\\theta \\iff \\sec^2\\theta - \\tan^2\\theta = 1",
          "meaning_hi": "द्वितीय मूल सर्वसमिका ⇒ (sec θ − tan θ)(sec θ + tan θ) = 1",
          "meaning_en": "Identity 2 => sec^2θ - tan^2θ = 1 and tan^2θ = sec^2θ - 1",
          "example_hi": "9sec²A − 9tan²A = 9(sec²A − tan²A) = 9 × 1 = 9",
          "example_en": "9sec^2A - 9tan^2A = 9(1) = 9"
        },
        {
          "latex": "1 + \\cot^2\\theta = \\csc^2\\theta \\iff \\csc^2\\theta - \\cot^2\\theta = 1",
          "meaning_hi": "तृतीय मूल सर्वसमिका ⇒ cosec²θ − 1 = cot²θ",
          "meaning_en": "Identity 3 => cosec^2θ - cot^2θ = 1 and cot^2θ = cosec^2θ - 1",
          "example_hi": "1 + cot²θ = cosec²θ ⇒ √(1 + cot²θ) = cosec θ",
          "example_en": "1 + cot^2θ = cosec^2θ"
        },
        {
          "latex": "\\sin(90^\\circ - \\theta) = \\cos\\theta, \\; \\tan(90^\\circ - \\theta) = \\cot\\theta, \\; \\sec(90^\\circ - \\theta) = \\csc\\theta",
          "meaning_hi": "पूरक कोण युग्म (जहाँ A + B = 90° हो वहाँ एक को 90° − दूसरे में बदलें!)",
          "meaning_en": "Complementary angle pairs (whenever A + B = 90°, swap one ratio!)",
          "example_hi": "sin 18° / cos 72° = cos 72° / cos 72° = 1",
          "example_en": "sin 18° / cos 72° = 1"
        }
      ]
    },
    "concept_md_hi": "### पूरक कोण के 3 झटपट BSEB ट्रिक (2 सेकंड में उत्तर!)\n1. **भागफल ट्रिक:** यदि $A + B = 90^\\circ$, तो $\\frac{\\sin A}{\\cos B} = 1$, $\\frac{\\tan A}{\\cot B} = 1$, $\\frac{\\sec A}{\\csc B} = 1$।\n2. **घटाव ट्रिक:** यदि $A + B = 90^\\circ$, तो $\\cos A - \\sin B = 0$, $\\csc A - \\sec B = 0$, $\\tan A - \\cot B = 0$।\n3. **गुणनफल श्रृंखला ट्रिक:** यदि $A + B = 90^\\circ$, तो $\\tan A \\cdot \\tan B = 1$ और $\\cot A \\cdot \\cot B = 1$!\n   - उदाहरण (BSEB 2021, 2024): $\\tan 48^\\circ \\tan 23^\\circ \\tan 42^\\circ \\tan 67^\\circ = (\\tan 48^\\circ \\tan 42^\\circ)(\\tan 23^\\circ \\tan 67^\\circ) = 1 \\times 1 = 1$!\n   - और $\\tan 1^\\circ \\tan 2^\\circ \\tan 3^\\circ \\dots \\tan 89^\\circ = 1$ (क्योंकि सभी जोड़े $1$ बनते हैं और बीच में $\\tan 45^\\circ = 1$!)।\n\n### $\\triangle ABC$ के अंतःकोण वाला प्रसिद्ध 2-अंक प्रश्न\nचूँकि $A + B + C = 180^\\circ \\implies \\frac{B + C}{2} = 90^\\circ - \\frac{A}{2}$, अतः:\n$$\\sin\\left(\\frac{B + C}{2}\\right) = \\sin\\left(90^\\circ - \\frac{A}{2}\\right) = \\cos\\frac{A}{2}$$",
    "concept_md_en": "### 3 Instant Complementary-Angle Tricks (When $A + B = 90^\\circ$)\n1. **Quotients $= 1$:** $\\frac{\\sin A}{\\cos B} = \\frac{\\tan A}{\\cot B} = \\frac{\\sec A}{\\csc B} = 1$.\n2. **Differences $= 0$:** $\\cos A - \\sin B = \\csc A - \\sec B = 0$.\n3. **Products $= 1$:** $\\tan A \\cdot \\tan B = 1$, so $\\tan 48^\\circ \\tan 23^\\circ \\tan 42^\\circ \\tan 67^\\circ = 1$ and $\\tan 1^\\circ \\tan 2^\\circ \\dots \\tan 89^\\circ = 1$!\n\nAlso for any $\\triangle ABC$: $\\sin\\left(\\frac{B+C}{2}\\right) = \\cos\\frac{A}{2}$.",
    "exam_tip_hi": "सावधान! $9\\sec^2 A - 9\\tan^2 A = 9$, परंतु यदि क्रम उलटा हो यानी **$9\\tan^2 A - 9\\sec^2 A$**, तो उत्तर **$-9$** होगा! चिह्न और क्रम ज़रूर जाँचें!",
    "exam_tip_en": "Watch the sign order! $9\\sec^2 A - 9\\tan^2 A = +9$, but reversed $9\\tan^2 A - 9\\sec^2 A = -9$!",
    "glossary_terms": [
      {
        "term_hi": "पूरक कोण (Complementary Angles)",
        "term_en": "Complementary Angles",
        "pronunciation_hi": "पू-रक कोण",
        "definition_hi": "वे दो कोण जिनका योगफल ठीक $90^\\circ$ होता है (जैसे $18^\\circ$ और $72^\\circ$)।",
        "definition_en": "Two angles whose sum equals exactly $90^\\circ$ (such as $18^\\circ$ and $72^\\circ$)."
      },
      {
        "term_hi": "त्रिकोणमितीय सर्वसमिका (Identity)",
        "term_en": "Trigonometric Identity",
        "pronunciation_hi": "स-र्व-स-मि-का",
        "definition_hi": "ऐसा त्रिकोणमितीय समीकरण जो कोण $\\theta$ के सभी मान्य मानों के लिए सदैव सत्य हो (जैसे $\\sin^2\\theta + \\cos^2\\theta = 1$)।",
        "definition_en": "An equation involving trig ratios that holds true for every valid value of the angle $\\theta$."
      }
    ],
    "quick_check": {
      "q_hi": "$\\frac{\\sin 18^\\circ}{\\cos 72^\\circ} + \\frac{\\tan 26^\\circ}{\\cot 64^\\circ}$ का मान कितना होगा?",
      "q_en": "What is the value of $\\frac{\\sin 18^\\circ}{\\cos 72^\\circ} + \\frac{\\tan 26^\\circ}{\\cot 64^\\circ}$?",
      "answer_hi": "दोनों पूरक जोड़े $1$ देते हैं, अतः $1 + 1 = 2$।",
      "answer_en": "Both complementary fractions equal $1$, so $1 + 1 = 2$."
    }
  },
  {
    "id": "math8-sec4",
    "order": 4,
    "heading_hi": "4. किसी भी 5-अंक त्रिकोणमितीय सर्वसमिका को सिद्ध करने की 4-चरणीय मास्टर तकनीक",
    "heading_en": "4. Master 4-Step Technique to Prove ANY 5-Mark Trigonometric Identity",
    "analogy_hi": "बहुत से छात्र \"सिद्ध कीजिए (Prove that)\" देखकर घबरा जाते हैं — जबकि असल में 90% त्रिकोणमितीय सिद्धियाँ सिर्फ **3 चालों** से खुल जाती हैं: (1) सबको $\\sin, \\cos$ में बदलो, (2) LCM लो या संयुग्मी (Conjugate) से गुणा करो, और (3) $1 - \\sin^2\\theta = \\cos^2\\theta$ लगाओ!",
    "analogy_en": "90% of board \"Prove That\" trig identities crumble under just **3 universal moves**: (1) Convert to $\\sin$ & $\\cos$, (2) Take LCM or multiply by conjugate, and (3) Apply $1 - \\sin^2\\theta = \\cos^2\\theta$!",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "त्रिकोणमितीय सर्वसमिका सिद्ध करने का अचूक 4-चरणीय फ्लोचार्ट",
      "title_en": "4-Step Fail-Safe Flowchart for Proving Trigonometric Identities",
      "direction": "TB",
      "steps": [
        {
          "id": "tg1",
          "label_hi": "चरण 1: जटिल पक्ष (प्रायः LHS) से शुरुआत करें",
          "label_en": "Step 1: Start from the more complex side (usually LHS)",
          "accent": "indigo"
        },
        {
          "id": "tg2",
          "label_hi": "चरण 2: tan, cot, sec, cosec को sin और cos में बदलें",
          "label_en": "Step 2: Rewrite tan, cot, sec, cosec purely in sin and cos",
          "detail_hi": "यदि √((1+sinA)/(1-sinA)) हो तो हर के संयुग्मी (1+sinA) से अंश-हर में गुणा करें",
          "detail_en": "For radical fractions √((1+sinA)/(1-sinA)), multiply by conjugate (1+sinA)",
          "accent": "amber"
        },
        {
          "id": "tg3",
          "label_hi": "चरण 3: लघुत्तम (LCM) लें और बीजीय सूत्र (a² − b², (a+b)²) लगाएँ",
          "label_en": "Step 3: Take LCM and apply algebraic identities a^2 - b^2 or (a+b)^2",
          "accent": "emerald"
        },
        {
          "id": "tg4",
          "label_hi": "चरण 4: मूल सर्वसमिका (sin²A + cos²A = 1) से सरल कर RHS प्राप्त करें!",
          "label_en": "Step 4: Simplify with sin^2A + cos^2A = 1 to match RHS!",
          "accent": "slate"
        }
      ],
      "edges": [
        {
          "from": "tg1",
          "to": "tg2"
        },
        {
          "from": "tg2",
          "to": "tg3"
        },
        {
          "from": "tg3",
          "to": "tg4"
        }
      ]
    },
    "concept_md_hi": "### बिहार बोर्ड की सबसे प्रसिद्ध 5-अंक सिद्धि — संयुग्मी (Conjugate) विधि\n**सिद्ध करें:** $\\sqrt{\\frac{1 + \\sin A}{1 - \\sin A}} = \\sec A + \\tan A$\n- **LHS:** वर्गमूल के भीतर अंश व हर में $(1 + \\sin A)$ से गुणा करने पर:\n$$\\sqrt{\\frac{(1 + \\sin A)(1 + \\sin A)}{(1 - \\sin A)(1 + \\sin A)}} = \\sqrt{\\frac{(1 + \\sin A)^2}{1 - \\sin^2 A}} = \\sqrt{\\frac{(1 + \\sin A)^2}{\\cos^2 A}}$$\n- वर्गमूल हटाने पर:\n$$= \\frac{1 + \\sin A}{\\cos A} = \\frac{1}{\\cos A} + \\frac{\\sin A}{\\cos A} = \\sec A + \\tan A = \\text{RHS}$$ **(इति सिद्धम्!)**\n\n### दूसरी क्लासिक सिद्धि (2-अंक व 5-अंक)\n**सिद्ध करें:** $(\\csc\\theta - \\cot\\theta)^2 = \\frac{1 - \\cos\\theta}{1 + \\cos\\theta}$\n- LHS $= \\left(\\frac{1}{\\sin\\theta} - \\frac{\\cos\\theta}{\\sin\\theta}\\right)^2 = \\frac{(1 - \\cos\\theta)^2}{\\sin^2\\theta} = \\frac{(1 - \\cos\\theta)^2}{1 - \\cos^2\\theta} = \\frac{(1 - \\cos\\theta)^2}{(1 - \\cos\\theta)(1 + \\cos\\theta)} = \\frac{1 - \\cos\\theta}{1 + \\cos\\theta} = \\text{RHS}$!",
    "concept_md_en": "### Classic 5-Mark Conjugate Proof\nProve $\\sqrt{\\frac{1 + \\sin A}{1 - \\sin A}} = \\sec A + \\tan A$:\n$$\\text{LHS} = \\sqrt{\\frac{(1 + \\sin A)^2}{1 - \\sin^2 A}} = \\sqrt{\\frac{(1 + \\sin A)^2}{\\cos^2 A}} = \\frac{1 + \\sin A}{\\cos A} = \\sec A + \\tan A = \\text{RHS}$$\n\n### Classic Sin-Cos Proof\n$(\\csc\\theta - \\cot\\theta)^2 = \\frac{(1 - \\cos\\theta)^2}{\\sin^2\\theta} = \\frac{(1 - \\cos\\theta)^2}{(1 - \\cos\\theta)(1 + \\cos\\theta)} = \\frac{1 - \\cos\\theta}{1 + \\cos\\theta}$.",
    "exam_tip_hi": "यदि कोई सर्वसमिका एक तरफ से पूरी हल न दिखे, तो **LHS को सरल करके एक मध्य रूप लाएँ और RHS को भी उसी मध्य रूप तक ले आएँ** — यह पूर्णतः मान्य और पूरे अंक दिलाने वाली विधि है!",
    "exam_tip_en": "If reducing LHS directly to RHS feels stuck, simplify BOTH LHS and RHS independently to the same intermediate expression — 100% valid for full board credit!",
    "glossary_terms": [
      {
        "term_hi": "संयुग्मी गुणन (Conjugate Multiplication)",
        "term_en": "Conjugate Multiplication",
        "pronunciation_hi": "सं-युग-मी गु-णन",
        "definition_hi": "हर $(1 - \\sin A)$ को पूर्ण वर्ग या $\\cos^2 A$ बनाने के लिए अंश व हर में $(1 + \\sin A)$ से गुणा करने की विधि।",
        "definition_en": "Multiplying numerator and denominator by $(1 + \\sin A)$ to turn $(1 - \\sin A)$ into $1 - \\sin^2 A = \\cos^2 A$."
      },
      {
        "term_hi": "बायाँ व दायाँ पक्ष (LHS & RHS)",
        "term_en": "LHS and RHS",
        "pronunciation_hi": "बा-याँ व दा-याँ पक्ष",
        "definition_hi": "सर्वसमिका के बराबर चिह्न के बाईं ओर का व्यंजक (LHS) और दाईं ओर का व्यंजक (RHS)।",
        "definition_en": "Left-Hand Side and Right-Hand Side expressions of an identity."
      }
    ],
    "quick_check": {
      "q_hi": "$\\sqrt{\\frac{1 - \\cos A}{1 + \\cos A}}$ किसके बराबर होता है?",
      "q_en": "What does $\\sqrt{\\frac{1 - \\cos A}{1 + \\cos A}}$ simplify to?",
      "answer_hi": "संयुग्मी $(1 - \\cos A)$ से गुणा करने पर $\\frac{1 - \\cos A}{\\sin A} = \\csc A - \\cot A$।",
      "answer_en": "Multiplying by $(1 - \\cos A)$ yields $\\frac{1 - \\cos A}{\\sin A} = \\csc A - \\cot A$."
    }
  },
  {
    "id": "math8-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (NCERT/SCERT बिहार) के संपूर्ण अभ्यास हल एवं प्रमुख संख्यात्मक उदाहरण",
    "heading_en": "5. Complete NCERT/SCERT Bihar Textbook Exercise Solutions & Key Numericals",
    "analogy_hi": "प्रश्नावली 8.1 (अनुपात), 8.2 (मानक कोण), 8.3 (पूरक कोण) और 8.4 (सर्वसमिकाएँ) के सबसे अधिक बार परीक्षा में आने वाले प्रश्नों के सटीक हल यहाँ संकलित हैं।",
    "analogy_en": "All top exam-worthy numericals and proofs from Exercises 8.1, 8.2, 8.3, and 8.4 are worked out systematically below.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "प्रश्नावली 8.1 – 8.4: प्रमुख पाठ्यपुस्तक अभ्यास प्रश्नों का उत्तर-कोश",
      "title_en": "Exercises 8.1 – 8.4: Key Worked Solutions Matrix",
      "headers_hi": [
        "प्रश्नावली / विषय",
        "प्रतिनिधि प्रश्न",
        "मुख्य सूत्र / चरण",
        "अंतिम उत्तर"
      ],
      "headers_en": [
        "Exercise / Topic",
        "Representative Problem",
        "Key Formula / Step",
        "Final Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "Ex 8.1 (अनुपात)",
            "यदि 15 cot A = 8 तो sin A व sec A निकालें",
            "B = 8, P = 15 ⇒ H = 17",
            "sin A = 15/17, sec A = 17/8"
          ],
          "cells_en": [
            "Ex 8.1 (Ratios)",
            "Given 15 cot A = 8, find sin A & sec A",
            "B = 8, P = 15 => H = 17",
            "sin A = 15/17, sec A = 17/8"
          ]
        },
        {
          "cells_hi": [
            "Ex 8.2 (मानक कोण)",
            "sin 60° cos 30° + sin 30° cos 60°",
            "(√3/2)(√3/2) + (1/2)(1/2)",
            "3/4 + 1/4 = 1"
          ],
          "cells_en": [
            "Ex 8.2 (Angles)",
            "sin 60° cos 30° + sin 30° cos 60°",
            "(√3/2)(√3/2) + (1/2)(1/2)",
            "3/4 + 1/4 = 1"
          ]
        },
        {
          "cells_hi": [
            "Ex 8.2 (कोण A, B)",
            "tan(A+B) = √3 और tan(A-B) = 1/√3",
            "A + B = 60°, A - B = 30°",
            "A = 45°, B = 15°"
          ],
          "cells_en": [
            "Ex 8.2 (Find A, B)",
            "tan(A+B) = √3 and tan(A-B) = 1/√3",
            "A + B = 60°, A - B = 30°",
            "A = 45°, B = 15°"
          ]
        },
        {
          "cells_hi": [
            "Ex 8.3 (पूरक कोण)",
            "यदि sin 3A = cos(A - 26°), तो A = ?",
            "90° - 3A = A - 26° ⇒ 4A = 116°",
            "A = 29°"
          ],
          "cells_en": [
            "Ex 8.3 (Comp.)",
            "If sin 3A = cos(A - 26°), find A",
            "90° - 3A = A - 26° => 4A = 116°",
            "A = 29°"
          ]
        },
        {
          "cells_hi": [
            "Ex 8.4 (सर्वसमिका)",
            "(sec A + tan A)(1 - sin A) का मान",
            "((1+sinA)/cosA)(1-sinA) = cos²A/cosA",
            "cos A"
          ],
          "cells_en": [
            "Ex 8.4 (Identity)",
            "Evaluate (sec A + tan A)(1 - sin A)",
            "(1 - sin^2A) / cos A",
            "cos A"
          ]
        }
      ]
    },
    "concept_md_hi": "### प्रमुख अभ्यास प्रश्नों के पूर्ण चरणबद्ध हल\n\n**1. मानक कोण का क्लासिक 2-अंक प्रश्न (BSEB 2021, 2024):**\n$5\\cos^2 60^\\circ + 4\\sec^2 30^\\circ - \\tan^2 45^\\circ$ को $\\sin^2 30^\\circ + \\cos^2 30^\\circ$ से भाग देने पर मान निकालें।\n- हर $\\sin^2 30^\\circ + \\cos^2 30^\\circ = 1$ (सर्वसमिका से!)।\n- अंश $= 5\\left(\\frac{1}{2}\\right)^2 + 4\\left(\\frac{2}{\\sqrt{3}}\\right)^2 - 1^2 = \\frac{5}{4} + \\frac{16}{3} - 1 = \\frac{15 + 64 - 12}{12} = \\frac{67}{12}$!\n\n**2. यदि $\\tan(A + B) = \\sqrt{3}$ और $\\tan(A - B) = \\frac{1}{\\sqrt{3}}$ ($0^\\circ < A+B \\le 90^\\circ, A > B$), तो $A$ और $B$ ज्ञात करें:**\n- $\\tan(A + B) = \\tan 60^\\circ \\implies A + B = 60^\\circ$ (समी. 1)\n- $\\tan(A - B) = \\tan 30^\\circ \\implies A - B = 30^\\circ$ (समी. 2)\n- जोड़ने पर $2A = 90^\\circ \\implies A = 45^\\circ$, अतः $B = 60^\\circ - 45^\\circ = 15^\\circ$।\n\n**3. यदि $\\cot\\theta = \\frac{7}{8}$ हो, तो $\\frac{(1 + \\sin\\theta)(1 - \\sin\\theta)}{(1 + \\cos\\theta)(1 - \\cos\\theta)}$ का मान (स्मार्ट शॉर्टकट!):**\n$$= \\frac{1 - \\sin^2\\theta}{1 - \\cos^2\\theta} = \\frac{\\cos^2\\theta}{\\sin^2\\theta} = \\cot^2\\theta = \\left(\\frac{7}{8}\\right)^2 = \\frac{49}{64}$$",
    "concept_md_en": "### Step-by-Step Worked Solutions\n\n**1. Standard Angles Evaluation:**\n$$\\frac{5\\cos^2 60^\\circ + 4\\sec^2 30^\\circ - \\tan^2 45^\\circ}{\\sin^2 30^\\circ + \\cos^2 30^\\circ} = \\frac{\\frac{5}{4} + \\frac{16}{3} - 1}{1} = \\frac{15 + 64 - 12}{12} = \\frac{67}{12}$$\n\n**2. Finding $A$ and $B$:** $A + B = 60^\\circ$ and $A - B = 30^\\circ \\implies A = 45^\\circ, B = 15^\\circ$.\n\n**3. Smart Identity Shortcut:** Given $\\cot\\theta = \\frac{7}{8}$, $\\frac{(1+\\sin\\theta)(1-\\sin\\theta)}{(1+\\cos\\theta)(1-\\cos\\theta)} = \\frac{\\cos^2\\theta}{\\sin^2\\theta} = \\cot^2\\theta = \\frac{49}{64}$!",
    "exam_tip_hi": "Ex 8.1 के $\\cot\\theta = \\frac{7}{8}$ वाले सवाल में बिना $H = \\sqrt{113}$ निकाले सीधे $\\frac{1 - \\sin^2\\theta}{1 - \\cos^2\\theta} = \\cot^2\\theta = \\frac{49}{64}$ लिखने से 3 मिनट बचते हैं!",
    "exam_tip_en": "Skip computing $\\sqrt{113}$! Simplify $\\frac{(1+\\sin\\theta)(1-\\sin\\theta)}{(1+\\cos\\theta)(1-\\cos\\theta)} = \\cot^2\\theta = \\frac{49}{64}$ in two lines!",
    "glossary_terms": [
      {
        "term_hi": "समकोण त्रिकोणमिति",
        "term_en": "Right-Triangle Trigonometry",
        "pronunciation_hi": "स-म-कोण त्रि-कोण-मि-ति",
        "definition_hi": "समकोण त्रिभुज की भुजाओं और न्यूनकोणों के अनुपातों व संबंधों का अध्ययन।",
        "definition_en": "Study of side ratios and angle relations inside right-angled triangles."
      },
      {
        "term_hi": "पाइथागोरस सर्वसमिकाएँ",
        "term_en": "Pythagorean Identities",
        "pronunciation_hi": "पा-इ-था-गो-रस स-र्व-स-मि-का-एँ",
        "definition_hi": "पाइथागोरस प्रमेय $P^2 + B^2 = H^2$ को $H^2, B^2, P^2$ से भाग देने पर प्राप्त तीनों मूल सर्वसमिकाएँ।",
        "definition_en": "The three fundamental trig identities obtained by dividing $P^2 + B^2 = H^2$ by $H^2, B^2,$ and $P^2$."
      }
    ],
    "quick_check": {
      "q_hi": "यदि $\\cot\\theta = \\frac{7}{8}$ हो, तो $\\frac{(1 + \\sin\\theta)(1 - \\sin\\theta)}{(1 + \\cos\\theta)(1 - \\cos\\theta)}$ का मान क्या होगा?",
      "q_en": "If $\\cot\\theta = \\frac{7}{8}$, evaluate $\\frac{(1 + \\sin\\theta)(1 - \\sin\\theta)}{(1 + \\cos\\theta)(1 - \\cos\\theta)}$.",
      "answer_hi": "$\\cot^2\\theta = \\left(\\frac{7}{8}\\right)^2 = \\frac{49}{64}$।",
      "answer_en": "$\\cot^2\\theta = \\frac{49}{64}$."
    }
  },
  {
    "id": "math8-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड विगत वर्षों के प्रश्न (BSEB PYQ 2018–2025 मास्टर बैंक)",
    "heading_en": "6. Bihar Board Previous Years Questions (BSEB PYQ 2018–2025 Master Bank)",
    "analogy_hi": "बिहार बोर्ड मैट्रिक गणित में **अकेले त्रिकोणमिति से 14–20 अंक** (OMR + 2M + 5M मिलाकर) तक के प्रश्न पूछे जाते हैं! नीचे 2018–2025 के सबसे ज़्यादा दोहराए गए बोर्ड प्रश्न संकलित हैं।",
    "analogy_en": "Trigonometry alone powers **14–20 marks** in BSEB Matric Math across OMR, 2-mark, and 5-mark sections! Master this 2018–2025 PYQ bank to dominate the exam.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB मैट्रिक PYQ (2018–2025) — त्रिकोणमिति का सुपर-रिपीट मास्टर बैंक",
      "title_en": "BSEB Matric PYQ (2018–2025) — Most Repeated Trigonometry Questions",
      "headers_hi": [
        "BSEB वर्ष",
        "पूछा गया प्रश्न",
        "प्रकार / अंक",
        "सटीक उत्तर व कुंजी"
      ],
      "headers_en": [
        "BSEB Year",
        "Question Asked",
        "Type / Marks",
        "Exact Answer & Key"
      ],
      "rows": [
        {
          "cells_hi": [
            "2019, 2021, 2024",
            "9sec²θ − 9tan²θ बराबर है?",
            "OMR (1M)",
            "9 (9 × 1 = 9)"
          ],
          "cells_en": [
            "2019, 2021, 2024",
            "9sec^2θ - 9tan^2θ equals?",
            "OMR (1M)",
            "9 (via sec^2θ - tan^2θ = 1)"
          ]
        },
        {
          "cells_hi": [
            "2018, 2020, 2023, 2025",
            "sin 18° / cos 72° का मान क्या है?",
            "OMR (1M)",
            "1 (चूँकि 18° + 72° = 90°)"
          ],
          "cells_en": [
            "2018, 2020, 2023, 2025",
            "Value of sin 18° / cos 72°?",
            "OMR (1M)",
            "1 (since 18° + 72° = 90°)"
          ]
        },
        {
          "cells_hi": [
            "2020, 2022, 2024",
            "यदि √3 tan θ = 3 sin θ या tan θ = √3 तो θ = ?",
            "OMR (1M)",
            "θ = 60° (tan 60° = √3)"
          ],
          "cells_en": [
            "2020, 2022, 2024",
            "If tan θ = √3, find θ",
            "OMR (1M)",
            "θ = 60°"
          ]
        },
        {
          "cells_hi": [
            "2021, 2023, 2025",
            "(1 + tan²A) / (1 + cot²A) बराबर है?",
            "OMR (1M)",
            "sec²A / cosec²A = tan²A"
          ],
          "cells_en": [
            "2021, 2023, 2025",
            "(1 + tan^2A) / (1 + cot^2A) equals?",
            "OMR (1M)",
            "sec^2A / cosec^2A = tan^2A"
          ]
        },
        {
          "cells_hi": [
            "2019, 2022, 2024, 2025",
            "सिद्ध करें: √((1+sin A)/(1-sin A)) = sec A + tan A",
            "दीर्घ (5M)",
            "संयुग्मी (1 + sin A) से अंश-हर में गुणा करें"
          ],
          "cells_en": [
            "2019, 2022, 2024, 2025",
            "Prove √((1+sin A)/(1-sin A)) = sec A + tan A",
            "Long (5M)",
            "Multiply inside root by conjugate (1 + sin A)"
          ]
        }
      ]
    },
    "concept_md_hi": "### BSEB के 2 टॉप-स्कोरर OMR प्रश्न (हर छात्र को रटे होने चाहिए!)\n1. **$(1 + \\tan\\theta + \\sec\\theta)(1 + \\cot\\theta - \\csc\\theta)$ का मान (BSEB 2020, 2023):**\n   - $\\theta = 45^\\circ$ रखकर 3 सेकंड में जाँचें: $(1 + 1 + \\sqrt{2})(1 + 1 - \\sqrt{2}) = (2 + \\sqrt{2})(2 - \\sqrt{2}) = 4 - 2 = 2$!\n2. **$\\cos 1^\\circ \\cdot \\cos 2^\\circ \\cdot \\cos 3^\\circ \\dots \\cos 90^\\circ$ का मान (BSEB 2019, 2022, 2025):**\n   - चूँकि अंत में $\\cos 90^\\circ = 0$ का गुणा है, अतः पूरा गुणनफल **$0$** हो जाता है!",
    "concept_md_en": "### 2 Top-Scorer BSEB OMR Shortcuts\n1. Evaluate $(1 + \\tan\\theta + \\sec\\theta)(1 + \\cot\\theta - \\csc\\theta)$: test $\\theta = 45^\\circ \\implies (2+\\sqrt{2})(2-\\sqrt{2}) = 2$!\n2. $\\cos 1^\\circ \\cdot \\cos 2^\\circ \\dots \\cos 90^\\circ = 0$ immediately because $\\cos 90^\\circ = 0$!",
    "exam_tip_hi": "किसी भी त्रिकोणमितीय सर्वसमिका आधारित OMR में यदि अचर मान पूछा हो, तो **$\\theta = 45^\\circ$** रखकर 5 सेकंड में सटीक उत्तर की पुष्टि कर सकते हैं (बस ध्यान रहे हर शून्य न बने!)।",
    "exam_tip_en": "To verify any constant-value trigonometric identity MCQ in 5 seconds, plug in **$\\theta = 45^\\circ$** (as long as no denominator becomes $0$)!",
    "glossary_terms": [
      {
        "term_hi": "कोण-प्रतिस्थापन जाँच",
        "term_en": "Angle-Substitution Check",
        "pronunciation_hi": "कोण-प्र-ति-स्था-पन जाँच",
        "definition_hi": "OMR सर्वसमिका प्रश्नों में $\\theta = 45^\\circ$ या $30^\\circ$ रखकर सही विकल्प की त्वरित पुष्टि करने की विधि।",
        "definition_en": "Quick OMR verification by testing a safe angle like $45^\\circ$ in an identity."
      },
      {
        "term_hi": "न्यूनकोण (Acute Angle)",
        "term_en": "Acute Angle",
        "pronunciation_hi": "न्यून-कोण",
        "definition_hi": "$0^\\circ$ से अधिक और $90^\\circ$ से कम माप का कोण।",
        "definition_en": "An angle strictly greater than $0^\\circ$ and less than $90^\\circ$."
      }
    ],
    "quick_check": {
      "q_hi": "$\\cos 1^\\circ \\cdot \\cos 2^\\circ \\cdot \\cos 3^\\circ \\dots \\cos 90^\\circ$ का मान क्या होगा? (BSEB 2025)",
      "q_en": "What is the value of $\\cos 1^\\circ \\cdot \\cos 2^\\circ \\cdot \\cos 3^\\circ \\dots \\cos 90^\\circ$? (BSEB 2025)",
      "answer_hi": "**$0$**, क्योंकि $\\cos 90^\\circ = 0$ होता है।",
      "answer_en": "**$0$**, because $\\cos 90^\\circ = 0$."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [
    {
      "latex": "\\sin\\theta = \\frac{P}{H},\\; \\cos\\theta = \\frac{B}{H},\\; \\tan\\theta = \\frac{P}{B} = \\frac{\\sin\\theta}{\\cos\\theta}",
      "label_hi": "मूल त्रिकोणमितीय अनुपात",
      "label_en": "Basic Trigonometric Ratios",
      "when_to_use_hi": "समकोण त्रिभुज की भुजाओं से अनुपात निकालने में",
      "when_to_use_en": "Computing trig ratios from right-triangle sides"
    },
    {
      "latex": "\\sin^2\\theta + \\cos^2\\theta = 1",
      "label_hi": "प्रथम मूल सर्वसमिका",
      "label_en": "First Fundamental Identity",
      "when_to_use_hi": "sin और cos के वर्गों को जोड़ने या बदलने में",
      "when_to_use_en": "Converting between sin^2θ and cos^2θ in proofs & MCQs"
    },
    {
      "latex": "1 + \\tan^2\\theta = \\sec^2\\theta, \\quad 1 + \\cot^2\\theta = \\csc^2\\theta",
      "label_hi": "द्वितीय एवं तृतीय मूल सर्वसमिकाएँ",
      "label_en": "Second & Third Fundamental Identities",
      "when_to_use_hi": "sec-tan और cosec-cot के सभी 1M, 2M व 5M प्रश्नों में",
      "when_to_use_en": "All sec-tan and cosec-cot evaluations and proofs"
    },
    {
      "latex": "\\sin(90^\\circ - \\theta) = \\cos\\theta,\\; \\tan(90^\\circ - \\theta) = \\cot\\theta,\\; \\sec(90^\\circ - \\theta) = \\csc\\theta",
      "label_hi": "पूरक कोण सूत्र (90° − θ)",
      "label_en": "Complementary Angle Formulas",
      "when_to_use_hi": "जब दो कोणों का योग 90° हो (जैसे 18° + 72° = 90°)",
      "when_to_use_en": "Whenever two angles add up to 90°"
    }
  ],
  "key_dates_or_facts": [
    {
      "tag": "45° Match",
      "fact_hi": "θ = 45° पर sin θ = cos θ = 1/√2 तथा tan 45° = cot 45° = 1।",
      "fact_en": "At θ = 45°, sin θ = cos θ = 1/sqrt(2) and tan 45° = cot 45° = 1."
    },
    {
      "tag": "Bounds",
      "fact_hi": "न्यूनकोण के लिए sin θ व cos θ सदैव ≤ 1, तथा sec θ व cosec θ सदैव ≥ 1 होते हैं।",
      "fact_en": "For acute angles, sin θ and cos θ <= 1, while sec θ and cosec θ >= 1."
    },
    {
      "tag": "Radians",
      "fact_hi": "π = 180°, π/2 = 90°, π/3 = 60°, π/4 = 45°, π/6 = 30°।",
      "fact_en": "pi = 180°, pi/2 = 90°, pi/3 = 60°, pi/4 = 45°, pi/6 = 30°."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "sin(A + B) = sin A + sin B मान लेना।",
      "mistake_en": "Assuming sin(A + B) equals sin A + sin B.",
      "fix_hi": "sin कोई गुणा संख्या नहीं बल्कि फलन है! उदाहरण: sin(30° + 60°) = sin 90° = 1, जबकि sin 30° + sin 60° = (1+√3)/2 ≠ 1।",
      "fix_en": "sin is a function, not a multiplier: sin(30°+60°) = 1 != sin 30° + sin 60°."
    },
    {
      "mistake_hi": "कोण A से कोण C बदलने पर भी उसी भुजा को लंब (P) माने रहना।",
      "mistake_en": "Keeping the same side as perpendicular when switching from angle A to angle C.",
      "fix_hi": "कोण के ठीक सामने की भुजा लंब होती है — कोण A के लिए BC लंब है, तो कोण C के लिए AB लंब होगा!",
      "fix_en": "Perpendicular is ALWAYS opposite the chosen angle: BC for ∠A, AB for ∠C!"
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "मानक कोण सारणी व पूरक कोण OMR",
      "topic_en": "Standard Angle Table & Complementary Angles MCQs",
      "years": [
        "2018",
        "2020",
        "2022",
        "2024",
        "2025"
      ],
      "expected_marks": 6
    },
    {
      "topic_hi": "त्रिकोणमितीय अनुपात व tan 2A = cot(A - 18°) टाइप 2M",
      "topic_en": "Ratios & Complementary Equations (2M)",
      "years": [
        "2019",
        "2021",
        "2023",
        "2024"
      ],
      "expected_marks": 4
    },
    {
      "topic_hi": "त्रिकोणमितीय सर्वसमिका सिद्ध करने वाले 5-अंक प्रश्न",
      "topic_en": "5-Mark Trigonometric Identity Proofs",
      "years": [
        "2019",
        "2021",
        "2023",
        "2024",
        "2025"
      ],
      "expected_marks": 5
    }
  ]
}$json$::jsonb,
  $json${"hindi_reviewed":true,"english_reviewed":true,"visuals_count":6,"analogy_count":6,"bseb_pyq_mapped":true,"syllabus_year":"2026-27"}$json$::jsonb,
  'PUBLISHED',
  1
) ON CONFLICT (chapter_id) DO UPDATE SET
  mindmap_json        = EXCLUDED.mindmap_json,
  sections_json       = EXCLUDED.sections_json,
  board_capsule_json  = EXCLUDED.board_capsule_json,
  quality_checks_json = EXCLUDED.quality_checks_json,
  status              = EXCLUDED.status,
  version             = EXCLUDED.version;

INSERT INTO public.lesson_plans (
  chapter_id, duration_periods, objectives_hi, objectives_en,
  teaching_steps_json, blackboard_points_json, classroom_activities_json, homework_json, common_student_misconceptions_json
) VALUES (
  'bseb-10-math-ch8',
  3,
  'छात्र छह त्रिकोणमितीय अनुपातों की गणना कर सकेंगे, 0°–90° की मानक सारणी स्वयं बना सकेंगे, पूरक कोण प्रश्नों को हल कर सकेंगे तथा तीन मूल सर्वसमिकाओं से 5-अंक की सिद्धियाँ लिख सकेंगे।',
  'Students will compute all 6 trig ratios, construct the 0°–90° table from memory, solve complementary-angle equations, and prove 5-mark trigonometric identities.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "लाल/कक्का (LAL/KKA) व 0°–90° मानक सारणी निर्माण",
    "phase_en": "Six Ratios (LAL/KKA) & Constructing the 0°–90° Table",
    "teacher_action_hi": "समकोण ΔABC में कोण A व C बदलकर लंब-आधार का अंतर दिखाएँ और √(0/4) से √(4/4) ट्रिक से पूरी सारणी छात्रों से बनवाएँ।",
    "teacher_action_en": "Show how Opposite/Adjacent swap between ∠A and ∠C, then build the entire 0°–90° table from sqrt(0/4)..sqrt(4/4).",
    "student_check_hi": "कक्षा से बिना देखे sin 60°, tan 30°, sec 45° और cos 90° तुरंत पूछें।",
    "student_check_en": "Rapid-fire oral check on sin 60°, tan 30°, sec 45°, and cos 90°."
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "पूरक कोण (90° − θ) एवं तीन मूल सर्वसमिकाओं की व्युत्पत्ति",
    "phase_en": "Complementary Angles & Deriving the 3 Core Identities",
    "teacher_action_hi": "P² + B² = H² को क्रमशः H², B² और P² से भाग देकर तीनों सर्वसमिकाएँ 2 मिनट में सिद्ध करें तथा sin 18°/cos 72° जैसे पूरक प्रश्न कराएँ।",
    "teacher_action_en": "Divide P^2 + B^2 = H^2 by H^2, B^2, and P^2 to derive all 3 identities cleanly, then drill complementary pairs.",
    "student_check_hi": "छात्रों से 9sec²A - 9tan²A और tan 48° tan 42° का मान पूछें।",
    "student_check_en": "Check students on 9sec^2A - 9tan^2A and tan 48° tan 42°."
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "5-अंक सर्वसमिका सिद्धि कार्यशाला (संयुग्मी व sin-cos विधि)",
    "phase_en": "5-Mark Identity Proofs Workshop (Conjugate & Sin-Cos Methods)",
    "teacher_action_hi": "√((1+sinA)/(1-sinA)) = secA + tanA तथा (sinA+cosecA)² + (cosA+secA)² = 7 + tan²A + cot²A को चरणबद्ध ब्लैकबोर्ड पर हल कराएँ।",
    "teacher_action_en": "Walk through the conjugate radical proof and the (sinA + cosecA)^2 + (cosA + secA)^2 = 7 + tan^2A + cot^2A 5-marker.",
    "student_check_hi": "पूछें: √((1-cosA)/(1+cosA)) में अंश व हर किससे गुणा करेंगे?",
    "student_check_en": "Ask: What conjugate do we multiply by for sqrt((1-cosA)/(1+cosA))?"
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड कुंजी (त्रिकोणमिति)",
    "heading_en": "Blackboard Key (Trigonometry)",
    "points_hi": [
      "लाल/कक्का: sin = P/H, cos = B/H, tan = P/B = sin/cos",
      "sin (0°,30°,45°,60°,90°) = 0, 1/2, 1/√2, √3/2, 1",
      "पूरक कोण: sin(90°-θ)=cosθ, tan(90°-θ)=cotθ, sec(90°-θ)=cosecθ",
      "सर्वसमिकाएँ: sin²θ+cos²θ=1 | sec²θ-tan²θ=1 | cosec²θ-cot²θ=1"
    ],
    "points_en": [
      "SOH-CAH-TOA: sin = P/H, cos = B/H, tan = P/B = sin/cos",
      "sin(0°,30°,45°,60°,90°) = 0, 1/2, 1/sqrt(2), sqrt(3)/2, 1",
      "Complementary: sin(90°-θ)=cosθ, tan(90°-θ)=cotθ, sec(90°-θ)=cosecθ",
      "Identities: sin^2θ+cos^2θ=1 | sec^2θ-tan^2θ=1 | cosec^2θ-cot^2θ=1"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "पाँच-उँगली त्रिकोणमिति खेल (5-Finger Angle Drill)",
    "title_en": "5-Finger Standard Angle Game",
    "materials_hi": "केवल छात्र की बाईं हथेली (शून्य खर्च!)",
    "materials_en": "Student left hand only (zero cost!)",
    "steps_hi": "बाएँ हाथ की पाँचों उँगलियों को 0°, 30°, 45°, 60°, 90° नाम दें। जिस कोण का sin चाहिए उस उँगली को मोड़ें: नीचे बची उँगलियों की संख्या का √(नीचे)/2 = sin और √(ऊपर)/2 = cos होता है!",
    "steps_en": "Label left-hand fingers 0°, 30°, 45°, 60°, 90°. Fold the target angle finger: sqrt(fingers below)/2 = sin and sqrt(fingers above)/2 = cos!"
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "0° से 90° की पूरी त्रिकोणमितीय सारणी बिना देखे दो बार लिखें तथा यदि sin A = 3/5 तो cos A व tan A निकालें।",
    "task_en": "Write the full 0°-90° table from memory twice and find cos A, tan A if sin A = 3/5."
  },
  {
    "level": "BOARD",
    "task_hi": "यदि tan 2A = cot(A - 18°) (जहाँ 2A न्यूनकोण है), तो A का मान ज्ञात करें तथा sin 60°cos 30° + sin 30°cos 60° हल करें।",
    "task_en": "Find A if tan 2A = cot(A - 18°), and evaluate sin 60°cos 30° + sin 30°cos 60°."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "सिद्ध करें: (sin A + cosec A)² + (cos A + sec A)² = 7 + tan²A + cot²A।",
    "task_en": "Prove: (sin A + cosec A)^2 + (cos A + sec A)^2 = 7 + tan^2A + cot^2A."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र cos 0° = 0 और sin 0° = 1 उल्टा याद कर लेते हैं।",
    "misconception_en": "Students swap sin 0° = 0 and cos 0° = 1.",
    "correction_hi": "याद दिलाएँ: \"sin शून्य से शुरू (0 → 1) और cos एक से शुरू (1 → 0)\"!",
    "correction_en": "Anchor rule: \"sin starts at zero (0 -> 1), cos starts at one (1 -> 0)\"!"
  }
]$json$::jsonb
) ON CONFLICT (chapter_id) DO UPDATE SET
  duration_periods                   = EXCLUDED.duration_periods,
  objectives_hi                      = EXCLUDED.objectives_hi,
  objectives_en                      = EXCLUDED.objectives_en,
  teaching_steps_json                = EXCLUDED.teaching_steps_json,
  blackboard_points_json             = EXCLUDED.blackboard_points_json,
  classroom_activities_json          = EXCLUDED.classroom_activities_json,
  homework_json                      = EXCLUDED.homework_json,
  common_student_misconceptions_json = EXCLUDED.common_student_misconceptions_json;

INSERT INTO public.questions (
  id, subject_id, chapter_id, topic_tag, bank_pool, question_type, difficulty_tier, exam_year_tag,
  q_hi, q_en, options_json, correct_option, clue_hi, clue_en, explanation_hi, explanation_en,
  model_answer_hi, model_answer_en, memory_cues_json, marking_scheme_json, visual_asset_json, is_published
) VALUES
  (
    '10000020-0008-4000-8000-000000000001', 'bseb-10-math', 'bseb-10-math-ch8', 'Three Core Identities', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2024',
    'त्रिकोणमिति की तीनों मूल सर्वसमिकाएँ क्या हैं?',
    'State all three fundamental trigonometric identities.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "पाइथागोरस प्रमेय से प्राप्त तीनों मूल त्रिकोणमितीय सर्वसमिकाएँ लिखें।",
  "front_en": "Write the three fundamental Pythagorean trigonometric identities.",
  "back_hi": "(1) sin²θ + cos²θ = 1 | (2) 1 + tan²θ = sec²θ (अर्थात् sec²θ − tan²θ = 1) | (3) 1 + cot²θ = cosec²θ (अर्थात् cosec²θ − cot²θ = 1)।",
  "back_en": "(1) sin^2θ + cos^2θ = 1 | (2) 1 + tan^2θ = sec^2θ | (3) 1 + cot^2θ = cosec^2θ.",
  "mnemonic_hi": "sin²+cos² = 1, sec²−tan² = 1, cosec²−cot² = 1!",
  "mnemonic_en": "sin^2+cos^2 = 1, sec^2-tan^2 = 1, cosec^2-cot^2 = 1!",
  "formula_latex": "\\sin^2\\theta + \\cos^2\\theta = 1,\\; \\sec^2\\theta - \\tan^2\\theta = 1,\\; \\csc^2\\theta - \\cot^2\\theta = 1"
}$json$::jsonb,
    true
  ),
  (
    '10000020-0008-4000-8000-000000000002', 'bseb-10-math', 'bseb-10-math-ch8', 'Complementary Angles', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2023',
    'पूरक कोण (90° − θ) के सभी 6 त्रिकोणमितीय सूत्र क्या हैं?',
    'State all 6 complementary angle (90° - θ) trigonometric relations.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "sin(90°−θ), cos(90°−θ), tan(90°−θ), cot(90°−θ), sec(90°−θ) और cosec(90°−θ) के मान बताइए।",
  "front_en": "Give the values of all six ratios at (90° - θ).",
  "back_hi": "sin(90°−θ) = cos θ, cos(90°−θ) = sin θ | tan(90°−θ) = cot θ, cot(90°−θ) = tan θ | sec(90°−θ) = cosec θ, cosec(90°−θ) = sec θ।",
  "back_en": "sin <-> cos, tan <-> cot, and sec <-> cosec under (90° - θ).",
  "mnemonic_hi": "90° दिखते ही \"co\" जोड़ो या \"co\" हटाओ: sin ↔ cos, tan ↔ cot, sec ↔ cosec!",
  "mnemonic_en": "At 90° - θ, add or drop \"co\": sin <-> cos, tan <-> cot, sec <-> cosec!",
  "formula_latex": "\\sin(90^\\circ - \\theta) = \\cos\\theta,\\; \\tan(90^\\circ - \\theta) = \\cot\\theta,\\; \\sec(90^\\circ - \\theta) = \\csc\\theta"
}$json$::jsonb,
    true
  ),
  (
    '10000020-0008-4000-8000-000000000003', 'bseb-10-math', 'bseb-10-math-ch8', 'Standard Angles Match', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2024',
    'प्रत्येक त्रिकोणमितीय मानक कोण को उसके सटीक मान से मिलाएँ:',
    'Match each standard trigonometric expression to its exact value:',
    NULL, NULL,
    'sin 30° = 1/2, tan 60° = √3, cos 45° = 1/√2, sec 60° = 2।', 'Recall sin 30° = 1/2, tan 60° = sqrt(3), cos 45° = 1/sqrt(2), sec 60° = 2.',
    'मानक सारणी से: sin 30° = 1/2, tan 60° = √3, cos 45° = 1/√2 तथा sec 60° = 1/cos 60° = 2।', 'From the table: sin 30° = 1/2, tan 60° = sqrt(3), cos 45° = 1/sqrt(2), and sec 60° = 2.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "सही त्रिकोणमितीय मान जोड़े मिलाएँ",
  "instruction_en": "Match each trig angle to its exact value",
  "pairs": [
    {
      "id": "tg-m1",
      "left_hi": "sin 30°",
      "left_en": "sin 30°",
      "right_hi": "1 / 2",
      "right_en": "1 / 2"
    },
    {
      "id": "tg-m2",
      "left_hi": "tan 60°",
      "left_en": "tan 60°",
      "right_hi": "√3",
      "right_en": "√3"
    },
    {
      "id": "tg-m3",
      "left_hi": "cos 45°",
      "left_en": "cos 45°",
      "right_hi": "1 / √2",
      "right_en": "1 / √2"
    },
    {
      "id": "tg-m4",
      "left_hi": "sec 60°",
      "left_en": "sec 60°",
      "right_hi": "2",
      "right_en": "2"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000020-0008-4000-8000-000000000004', 'bseb-10-math', 'bseb-10-math-ch8', '3-4-5 Triangle Trig Ratios', 'PRACTICE', 'DIAGRAM_LABEL', 'BOARD', 'BSEB 2023',
    'दिए गए समकोण $\triangle ABC$ में भुजाएँ $AB = 4\text{ cm}, BC = 3\text{ cm}, AC = 5\text{ cm}$ हैं। कोण $\theta = \angle A$ के लिए चिह्नित (1), (2) और (3) को पहचानें:',
    'In right $\triangle ABC$ with $AB = 4\text{ cm}, BC = 3\text{ cm}, AC = 5\text{ cm}$, identify labels (1), (2), and (3) for angle $\theta = \angle A$:',
    NULL, NULL,
    'कोण $\theta$ के सामने $BC = 3$ लंब ($P$), सटा $AB = 4$ आधार ($B$) और $AC = 5$ कर्ण ($H$) है।', 'Opposite to $\theta$ is $P = 3$, adjacent is $B = 4$, and hypotenuse is $H = 5$.',
    '(1) कर्ण $H = 5\text{ cm}$, (2) लंब $P = 3\text{ cm}$ (जिससे $\sin\theta = 3/5$) और (3) आधार $B = 4\text{ cm}$ (जिससे $\cos\theta = 4/5$) है।', '(1) Hypotenuse $H = 5$, (2) Perpendicular $P = 3$ ($\sin\theta = 3/5$), and (3) Base $B = 4$ ($\cos\theta = 4/5$).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "DIAGRAM_LABEL",
  "instruction_hi": "कोण θ के सापेक्ष भुजा (1), (2) और (3) का सही नाम चुनें",
  "instruction_en": "Select the right trigonometric role for sides (1), (2), and (3) relative to angle θ",
  "diagram": {
    "type": "SVG_DIAGRAM",
    "title_hi": "समकोण ΔABC (3-4-5 त्रिक): कोण θ के लिए भुजाएँ पहचानें",
    "title_en": "Right ΔABC (3-4-5 Triplet): Identify Sides Relative to θ",
    "caption_hi": "∠B = 90°, AB = 4 cm, BC = 3 cm, AC = 5 cm",
    "caption_en": "∠B = 90°, AB = 4 cm, BC = 3 cm, AC = 5 cm",
    "viewBox": "0 0 560 245",
    "elements": [
      {
        "kind": "polygon",
        "points": "110,205 430,205 430,45",
        "fill": "#EFF6FF",
        "stroke": "#1E3A8A",
        "strokeWidth": 2.8
      },
      {
        "kind": "rect",
        "x": 410,
        "y": 185,
        "width": 20,
        "height": 20,
        "fill": "none",
        "stroke": "#DC2626",
        "strokeWidth": 2
      },
      {
        "kind": "label",
        "x": 96,
        "y": 212,
        "text_hi": "A (θ)",
        "text_en": "A (θ)",
        "fill": "#047857",
        "fontSize": 14,
        "anchor": "end",
        "bold": true
      },
      {
        "kind": "label",
        "x": 444,
        "y": 212,
        "text_hi": "B (90°)",
        "text_en": "B (90°)",
        "fill": "#DC2626",
        "fontSize": 14,
        "anchor": "start",
        "bold": true
      },
      {
        "kind": "label",
        "x": 444,
        "y": 46,
        "text_hi": "C",
        "text_en": "C",
        "fill": "#1E3A8A",
        "fontSize": 14,
        "anchor": "start",
        "bold": true
      },
      {
        "kind": "circle",
        "cx": 255,
        "cy": 112,
        "r": 16,
        "fill": "#FFFBEB",
        "stroke": "#D97706",
        "strokeWidth": 2
      },
      {
        "kind": "label",
        "x": 255,
        "y": 117,
        "text_hi": "(1)",
        "text_en": "(1)",
        "fill": "#B45309",
        "fontSize": 13,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "circle",
        "cx": 454,
        "cy": 125,
        "r": 16,
        "fill": "#ECFDF5",
        "stroke": "#059669",
        "strokeWidth": 2
      },
      {
        "kind": "label",
        "x": 454,
        "y": 130,
        "text_hi": "(2)",
        "text_en": "(2)",
        "fill": "#047857",
        "fontSize": 13,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "circle",
        "cx": 270,
        "cy": 224,
        "r": 16,
        "fill": "#EFF6FF",
        "stroke": "#1E3A8A",
        "strokeWidth": 2
      },
      {
        "kind": "label",
        "x": 270,
        "y": 229,
        "text_hi": "(3)",
        "text_en": "(3)",
        "fill": "#1E3A8A",
        "fontSize": 13,
        "anchor": "middle",
        "bold": true
      }
    ]
  },
  "hotspots": [
    {
      "id": "tg-h1",
      "x": 255,
      "y": 112,
      "label_code": "1",
      "answer_hi": "कर्ण H = 5 cm",
      "answer_en": "Hypotenuse H = 5 cm",
      "options_hi": [
        "कर्ण H = 5 cm",
        "लंब P = 3 cm (sin θ = 3/5)",
        "आधार B = 4 cm (cos θ = 4/5)"
      ],
      "options_en": [
        "Hypotenuse H = 5 cm",
        "Perpendicular P = 3 cm (sin θ = 3/5)",
        "Base B = 4 cm (cos θ = 4/5)"
      ]
    },
    {
      "id": "tg-h2",
      "x": 454,
      "y": 125,
      "label_code": "2",
      "answer_hi": "लंब P = 3 cm (sin θ = 3/5)",
      "answer_en": "Perpendicular P = 3 cm (sin θ = 3/5)",
      "options_hi": [
        "कर्ण H = 5 cm",
        "लंब P = 3 cm (sin θ = 3/5)",
        "आधार B = 4 cm (cos θ = 4/5)"
      ],
      "options_en": [
        "Hypotenuse H = 5 cm",
        "Perpendicular P = 3 cm (sin θ = 3/5)",
        "Base B = 4 cm (cos θ = 4/5)"
      ]
    },
    {
      "id": "tg-h3",
      "x": 270,
      "y": 224,
      "label_code": "3",
      "answer_hi": "आधार B = 4 cm (cos θ = 4/5)",
      "answer_en": "Base B = 4 cm (cos θ = 4/5)",
      "options_hi": [
        "कर्ण H = 5 cm",
        "लंब P = 3 cm (sin θ = 3/5)",
        "आधार B = 4 cm (cos θ = 4/5)"
      ],
      "options_en": [
        "Hypotenuse H = 5 cm",
        "Perpendicular P = 3 cm (sin θ = 3/5)",
        "Base B = 4 cm (cos θ = 4/5)"
      ]
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000020-0008-4000-8000-000000000005', 'bseb-10-math', 'bseb-10-math-ch8', 'Fundamental Identity Assembly', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB 2022',
    'द्वितीय मूल त्रिकोणमितीय सर्वसमिका को सही क्रम में सजाएँ:',
    'Assemble the second fundamental trigonometric identity in exact order:',
    NULL, NULL,
    'sec²θ में से tan²θ घटाने पर 1 मिलता है।', 'Subtracting tan^2θ from sec^2θ equals 1.',
    'द्वितीय मूल सर्वसमिका: sec²θ − tan²θ = 1 (अर्थात् 1 + tan²θ = sec²θ)।', 'Second fundamental identity: sec^2θ - tan^2θ = 1.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "सही प्रतीकों को क्रमबद्ध कर द्वितीय मूल सर्वसमिका बनाएँ",
  "prompt_en": "Order the tokens to form the sec-tan fundamental identity",
  "grammar_formula": "sec²θ − tan²θ = 1",
  "tokens": [
    "sec²θ",
    "−",
    "tan²θ",
    "=",
    "1"
  ],
  "distractors": [
    "+",
    "0",
    "cot²θ"
  ],
  "correct_sentence": "sec²θ − tan²θ = 1",
  "pronunciation_hi": "सेक स्क्-वैयर थी-टा मा-इ-नस टैन स्क्-वैयर थी-टा ब-रा-बर एक"
}$json$::jsonb,
    true
  ),
  (
    '10000020-0008-4000-8000-000000000006', 'bseb-10-math', 'bseb-10-math-ch8', 'Identity Proof Strategy', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2024',
    'बोर्ड परीक्षा में 5-अंक का प्रश्न आया: "सिद्ध करें $\sqrt{\frac{1 + \sin A}{1 - \sin A}} = \sec A + \tan A$।" सबसे तेज़ और पूर्ण-अंक दिलाने वाला पहला चरण चुनें:',
    'A 5-mark board question asks to prove $\sqrt{\frac{1 + \sin A}{1 - \sin A}} = \sec A + \tan A$. Choose the cleanest first step that guarantees full marks:',
    NULL, NULL,
    'वर्गमूल के अंदर हर $(1 - \sin A)$ के संयुग्मी $(1 + \sin A)$ से अंश व हर में गुणा करें ताकि नीचे $1 - \sin^2 A = \cos^2 A$ बन जाए!', 'Multiply numerator and denominator inside the root by conjugate $(1 + \sin A)$ to create $1 - \sin^2 A = \cos^2 A$!',
    'अंश व हर में $(1 + \sin A)$ से गुणा करने पर $\sqrt{\frac{(1 + \sin A)^2}{\cos^2 A}} = \frac{1 + \sin A}{\cos A} = \sec A + \tan A$ तुरंत सिद्ध हो जाता है।', 'Multiplying by $(1 + \sin A)$ yields $\sqrt{\frac{(1+\sin A)^2}{\cos^2 A}} = \frac{1 + \sin A}{\cos A} = \sec A + \tan A$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "PICTURE_GRAMMAR",
  "scene_title_hi": "5-अंक सर्वसमिका सिद्धि रणनीति प्रयोगशाला",
  "scene_title_en": "5-Mark Identity Proof Strategy Lab",
  "prompt_hi": "√((1 + sin A) / (1 − sin A)) = sec A + tan A सिद्ध करने का सर्वश्रेष्ठ प्रथम चरण चुनें:",
  "prompt_en": "Select the best opening step to prove sqrt((1 + sin A)/(1 - sin A)) = sec A + tan A:",
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "A = 30° रखकर दोनों पक्ष बराबर दिखा दें",
      "label_en": "Plug in A = 30° to show both sides equal"
    },
    {
      "id": "c2",
      "icon": "PenTool",
      "label_hi": "अंश और हर में केवल sin A जोड़ दें",
      "label_en": "Add sin A to numerator and denominator"
    },
    {
      "id": "c3",
      "icon": "List",
      "label_hi": "सीधे वर्गमूल हटाकर (1 + sin A)/(1 − sin A) लिख दें",
      "label_en": "Drop the square root directly"
    },
    {
      "id": "c4",
      "icon": "Sigma",
      "label_hi": "वर्गमूल के अंदर हर के संयुग्मी (1 + sin A) से अंश व हर में गुणा करें",
      "label_en": "Multiply numerator & denominator inside root by conjugate (1 + sin A)"
    }
  ],
  "correct_choice_id": "c4"
}$json$::jsonb,
    true
  ),
  (
    '10000020-0008-4000-8000-000000000007', 'bseb-10-math', 'bseb-10-math-ch8', 'Complementary Ratio', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    '$\frac{\sin 18^\circ}{\cos 72^\circ}$ का मान क्या होगा?',
    'What is the value of $\frac{\sin 18^\circ}{\cos 72^\circ}$?',
    $json$[{"key":"A","text_hi":"$1$","text_en":"$1$"},{"key":"B","text_hi":"$0$","text_en":"$0$"},{"key":"C","text_hi":"$\\frac{1}{2}$","text_en":"$\\frac{1}{2}$"},{"key":"D","text_hi":"$2$","text_en":"$2$"}]$json$::jsonb, 'A',
    '$18^\circ + 72^\circ = 90^\circ$, अतः $\sin 18^\circ = \sin(90^\circ - 72^\circ) = \cos 72^\circ$।', 'Since $18^\circ + 72^\circ = 90^\circ$, replace $\sin 18^\circ$ with $\cos 72^\circ$.',
    '$\frac{\sin(90^\circ - 72^\circ)}{\cos 72^\circ} = \frac{\cos 72^\circ}{\cos 72^\circ} = 1$।', '$\frac{\cos 72^\circ}{\cos 72^\circ} = 1$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0008-4000-8000-000000000008', 'bseb-10-math', 'bseb-10-math-ch8', 'Sec-Tan Identity', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    '$9\sec^2 A - 9\tan^2 A$ किसके बराबर है?',
    '$9\sec^2 A - 9\tan^2 A$ is equal to:',
    $json$[{"key":"A","text_hi":"$1$","text_en":"$1$"},{"key":"B","text_hi":"$9$","text_en":"$9$"},{"key":"C","text_hi":"$8$","text_en":"$8$"},{"key":"D","text_hi":"$0$","text_en":"$0$"}]$json$::jsonb, 'B',
    '$9$ उभयनिष्ठ (Common) निकालकर $\sec^2 A - \tan^2 A = 1$ लगाएँ।', 'Factor out $9$ and use $\sec^2 A - \tan^2 A = 1$.',
    '$9(\sec^2 A - \tan^2 A) = 9(1) = 9$।', '$9(\sec^2 A - \tan^2 A) = 9(1) = 9$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0008-4000-8000-000000000009', 'bseb-10-math', 'bseb-10-math-ch8', 'Equal Sin and Cos Angle', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    'न्यूनकोण $\theta$ के किस मान के लिए $\sin\theta = \cos\theta$ होता है?',
    'For what acute angle $\theta$ does $\sin\theta = \cos\theta$?',
    $json$[{"key":"A","text_hi":"$0^\\circ$","text_en":"$0^\\circ$"},{"key":"B","text_hi":"$30^\\circ$","text_en":"$30^\\circ$"},{"key":"C","text_hi":"$45^\\circ$","text_en":"$45^\\circ$"},{"key":"D","text_hi":"$60^\\circ$","text_en":"$60^\\circ$"}]$json$::jsonb, 'C',
    '$\frac{\sin\theta}{\cos\theta} = \tan\theta = 1$ किस कोण पर होता है?', 'Dividing by $\cos\theta$ gives $\tan\theta = 1$.',
    '$\sin 45^\circ = \cos 45^\circ = \frac{1}{\sqrt{2}}$, अतः $\theta = 45^\circ$।', '$\sin 45^\circ = \cos 45^\circ = \frac{1}{\sqrt{2}}$, so $\theta = 45^\circ$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0008-4000-8000-000000000010', 'bseb-10-math', 'bseb-10-math-ch8', 'Identity Ratio', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2025',
    '$\frac{1 + \tan^2 A}{1 + \cot^2 A}$ किसके बराबर है?',
    '$\frac{1 + \tan^2 A}{1 + \cot^2 A}$ is equal to:',
    $json$[{"key":"A","text_hi":"$\\sec^2 A$","text_en":"$\\sec^2 A$"},{"key":"B","text_hi":"$-1$","text_en":"$-1$"},{"key":"C","text_hi":"$\\cot^2 A$","text_en":"$\\cot^2 A$"},{"key":"D","text_hi":"$\\tan^2 A$","text_en":"$\\tan^2 A$"}]$json$::jsonb, 'D',
    '$1 + \tan^2 A = \sec^2 A$ और $1 + \cot^2 A = \csc^2 A$ रखें।', 'Substitute $\sec^2 A$ in numerator and $\csc^2 A$ in denominator.',
    '$\frac{\sec^2 A}{\csc^2 A} = \frac{1/\cos^2 A}{1/\sin^2 A} = \frac{\sin^2 A}{\cos^2 A} = \tan^2 A$।', '$\frac{\sec^2 A}{\csc^2 A} = \frac{\sin^2 A}{\cos^2 A} = \tan^2 A$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0008-4000-8000-000000000011', 'bseb-10-math', 'bseb-10-math-ch8', 'Standard Angle Radian', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2023',
    '$\tan\frac{\pi}{3}$ का मान क्या होगा?',
    'What is the value of $\tan\frac{\pi}{3}$?',
    $json$[{"key":"A","text_hi":"$\\sqrt{3}$","text_en":"$\\sqrt{3}$"},{"key":"B","text_hi":"$\\frac{1}{\\sqrt{3}}$","text_en":"$\\frac{1}{\\sqrt{3}}$"},{"key":"C","text_hi":"$1$","text_en":"$1$"},{"key":"D","text_hi":"$\\frac{\\sqrt{3}}{2}$","text_en":"$\\frac{\\sqrt{3}}{2}$"}]$json$::jsonb, 'A',
    '$\pi = 180^\circ$, अतः $\frac{\pi}{3} = 60^\circ$।', 'Since $\pi = 180^\circ$, $\frac{\pi}{3} = 60^\circ$.',
    '$\tan\frac{\pi}{3} = \tan 60^\circ = \sqrt{3}$।', '$\tan\frac{\pi}{3} = \tan 60^\circ = \sqrt{3}$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0008-4000-8000-000000000012', 'bseb-10-math', 'bseb-10-math-ch8', 'Ratio from Another Ratio', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2022',
    'यदि $\cos A = \frac{4}{5}$ हो, तो $\tan A$ का मान क्या होगा?',
    'If $\cos A = \frac{4}{5}$, what is the value of $\tan A$?',
    $json$[{"key":"A","text_hi":"$\\frac{4}{3}$","text_en":"$\\frac{4}{3}$"},{"key":"B","text_hi":"$\\frac{3}{4}$","text_en":"$\\frac{3}{4}$"},{"key":"C","text_hi":"$\\frac{3}{5}$","text_en":"$\\frac{3}{5}$"},{"key":"D","text_hi":"$\\frac{5}{4}$","text_en":"$\\frac{5}{4}$"}]$json$::jsonb, 'B',
    '$B = 4, H = 5 \implies P = \sqrt{25 - 16} = 3$।', 'From $B = 4, H = 5$, compute $P = 3$, then $\tan A = P/B$.',
    '$P = \sqrt{5^2 - 4^2} = 3$, अतः $\tan A = \frac{P}{B} = \frac{3}{4}$।', '$P = 3 \implies \tan A = \frac{P}{B} = \frac{3}{4}$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0008-4000-8000-000000000013', 'bseb-10-math', 'bseb-10-math-ch8', 'Tangent Product Chain', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    '$\tan 48^\circ \cdot \tan 23^\circ \cdot \tan 42^\circ \cdot \tan 67^\circ$ का मान क्या होगा?',
    'What is the value of $\tan 48^\circ \cdot \tan 23^\circ \cdot \tan 42^\circ \cdot \tan 67^\circ$?',
    $json$[{"key":"A","text_hi":"$0$","text_en":"$0$"},{"key":"B","text_hi":"$2$","text_en":"$2$"},{"key":"C","text_hi":"$1$","text_en":"$1$"},{"key":"D","text_hi":"$-1$","text_en":"$-1$"}]$json$::jsonb, 'C',
    'पूरक जोड़े बनाएँ: $(48^\circ, 42^\circ)$ और $(23^\circ, 67^\circ)$।', 'Group complementary pairs: $(48^\circ, 42^\circ)$ and $(23^\circ, 67^\circ)$.',
    '$(\tan 48^\circ \cot 48^\circ)(\tan 23^\circ \cot 23^\circ) = 1 \times 1 = 1$।', '$(\tan 48^\circ \cot 48^\circ)(\tan 23^\circ \cot 23^\circ) = 1 \times 1 = 1$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0008-4000-8000-000000000014', 'bseb-10-math', 'bseb-10-math-ch8', 'Identity Product Evaluation', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2023',
    '$(1 + \tan\theta + \sec\theta)(1 + \cot\theta - \csc\theta)$ का मान क्या होगा?',
    'What is the value of $(1 + \tan\theta + \sec\theta)(1 + \cot\theta - \csc\theta)$?',
    $json$[{"key":"A","text_hi":"$0$","text_en":"$0$"},{"key":"B","text_hi":"$1$","text_en":"$1$"},{"key":"C","text_hi":"$-1$","text_en":"$-1$"},{"key":"D","text_hi":"$2$","text_en":"$2$"}]$json$::jsonb, 'D',
    '$\sin, \cos$ में बदलें या त्वरित जाँच के लिए $\theta = 45^\circ$ रखकर देखें!', 'Convert to $\sin, \cos$ or test $\theta = 45^\circ$.',
    '$\theta = 45^\circ$ रखने पर: $(1 + 1 + \sqrt{2})(1 + 1 - \sqrt{2}) = (2 + \sqrt{2})(2 - \sqrt{2}) = 4 - 2 = 2$।', 'Substituting $\theta = 45^\circ$: $(2 + \sqrt{2})(2 - \sqrt{2}) = 4 - 2 = 2$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0008-4000-8000-000000000015', 'bseb-10-math', 'bseb-10-math-ch8', 'Standard Angle Formula', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2024',
    '$\frac{1 - \tan^2 45^\circ}{1 + \tan^2 45^\circ}$ का मान किसके बराबर है?',
    'What is the value of $\frac{1 - \tan^2 45^\circ}{1 + \tan^2 45^\circ}$?',
    $json$[{"key":"A","text_hi":"$0$","text_en":"$0$"},{"key":"B","text_hi":"$1$","text_en":"$1$"},{"key":"C","text_hi":"$\\tan 45^\\circ$","text_en":"$\\tan 45^\\circ$"},{"key":"D","text_hi":"$\\sin 45^\\circ$","text_en":"$\\sin 45^\\circ$"}]$json$::jsonb, 'A',
    '$\tan 45^\circ = 1$ रखकर सरल करें।', 'Substitute $\tan 45^\circ = 1$.',
    '$\frac{1 - 1^2}{1 + 1^2} = \frac{0}{2} = 0$।', '$\frac{1 - 1}{1 + 1} = 0$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0008-4000-8000-000000000016', 'bseb-10-math', 'bseb-10-math-ch8', 'Cosine Chain Zero Product', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2025',
    '$\cos 1^\circ \cdot \cos 2^\circ \cdot \cos 3^\circ \dots \cos 90^\circ$ का मान क्या होगा?',
    'What is the value of $\cos 1^\circ \cdot \cos 2^\circ \cdot \cos 3^\circ \dots \cos 90^\circ$?',
    $json$[{"key":"A","text_hi":"$1$","text_en":"$1$"},{"key":"B","text_hi":"$0$","text_en":"$0$"},{"key":"C","text_hi":"$-1$","text_en":"$-1$"},{"key":"D","text_hi":"$\\frac{1}{2}$","text_en":"$\\frac{1}{2}$"}]$json$::jsonb, 'B',
    'अंतिम पद $\cos 90^\circ$ का मान याद करें!', 'Recall the exact value of the last factor $\cos 90^\circ$!',
    'चूँकि $\cos 90^\circ = 0$ है, अतः किसी भी संख्या को $0$ से गुणा करने पर गुणनफल $0$ प्राप्त होता है।', 'Since $\cos 90^\circ = 0$, the entire product equals $0$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0008-4000-8000-000000000017', 'bseb-10-math', 'bseb-10-math-ch8', 'Complementary Squares Sum', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2023',
    '$\frac{\sin^2 63^\circ + \sin^2 27^\circ}{\cos^2 17^\circ + \cos^2 73^\circ}$ का मान कितना होगा?',
    'What is the value of $\frac{\sin^2 63^\circ + \sin^2 27^\circ}{\cos^2 17^\circ + \cos^2 73^\circ}$?',
    $json$[{"key":"A","text_hi":"$0$","text_en":"$0$"},{"key":"B","text_hi":"$2$","text_en":"$2$"},{"key":"C","text_hi":"$1$","text_en":"$1$"},{"key":"D","text_hi":"$\\frac{1}{2}$","text_en":"$\\frac{1}{2}$"}]$json$::jsonb, 'C',
    '$\sin 27^\circ = \cos 63^\circ$ और $\cos 73^\circ = \sin 17^\circ$ रखें।', 'Replace $\sin 27^\circ = \cos 63^\circ$ and $\cos 73^\circ = \sin 17^\circ$.',
    'अंश $= \sin^2 63^\circ + \cos^2 63^\circ = 1$, हर $= \cos^2 17^\circ + \sin^2 17^\circ = 1 \implies \frac{1}{1} = 1$।', 'Numerator $= 1$ and denominator $= 1$, so the fraction equals $1$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0008-4000-8000-000000000018', 'bseb-10-math', 'bseb-10-math-ch8', 'Sec-Tan Reciprocal Sum', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2024',
    'यदि $\sec\theta + \tan\theta = p$ हो, तो $\sec\theta - \tan\theta$ का मान क्या होगा?',
    'If $\sec\theta + \tan\theta = p$, what is the value of $\sec\theta - \tan\theta$?',
    $json$[{"key":"A","text_hi":"$p$","text_en":"$p$"},{"key":"B","text_hi":"$-p$","text_en":"$-p$"},{"key":"C","text_hi":"$p^2$","text_en":"$p^2$"},{"key":"D","text_hi":"$\\frac{1}{p}$","text_en":"$\\frac{1}{p}$"}]$json$::jsonb, 'D',
    '$\sec^2\theta - \tan^2\theta = (\sec\theta + \tan\theta)(\sec\theta - \tan\theta) = 1$।', 'Factor $\sec^2\theta - \tan^2\theta = 1$.',
    '$p(\sec\theta - \tan\theta) = 1 \implies \sec\theta - \tan\theta = \frac{1}{p}$।', '$p(\sec\theta - \tan\theta) = 1 \implies \sec\theta - \tan\theta = \frac{1}{p}$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0008-4000-8000-000000000019', 'bseb-10-math', 'bseb-10-math-ch8', 'Complementary Angle Equation 2M', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2024',
    'यदि $\tan 2A = \cot(A - 18^\circ)$ है, जहाँ $2A$ एक न्यूनकोण है, तो $A$ का मान ज्ञात कीजिए।',
    'If $\tan 2A = \cot(A - 18^\circ)$, where $2A$ is an acute angle, find the value of $A$.',
    NULL, NULL,
    '$\tan 2A = \cot(90^\circ - 2A)$ रखकर दोनों ओर के कोणों की तुलना करें।', 'Replace $\tan 2A$ with $\cot(90^\circ - 2A)$ and equate angles.',
    NULL, NULL,
    'दिया है: $\tan 2A = \cot(A - 18^\circ)$।

**चरण 1 — पूरक कोण सूत्र का प्रयोग:**
चूँकि $\tan\theta = \cot(90^\circ - \theta)$, अतः $\tan 2A = \cot(90^\circ - 2A)$ रखने पर:
$$\cot(90^\circ - 2A) = \cot(A - 18^\circ)$$

**चरण 2 — न्यूनकोणों की तुलना एवं हल:**
$$90^\circ - 2A = A - 18^\circ$$
$$90^\circ + 18^\circ = 3A \implies 3A = 108^\circ \implies A = \frac{108^\circ}{3} = 36^\circ$$
(जाँच: $2A = 72^\circ < 90^\circ$, न्यूनकोण है।)
**उत्तर:** $A = 36^\circ$।', 'Given $\tan 2A = \cot(A - 18^\circ)$.

**Step 1 (Complementary rule):** Using $\tan 2A = \cot(90^\circ - 2A)$:
$$\cot(90^\circ - 2A) = \cot(A - 18^\circ)$$

**Step 2 (Solve for $A$):**
$$90^\circ - 2A = A - 18^\circ \implies 3A = 108^\circ \implies A = 36^\circ$$
**Answer:** $A = 36^\circ$.',
    $json$[{"cue_hi":"tan 2A = cot(90° - 2A)","cue_en":"Rewrite tan 2A as cot(90° - 2A)"},{"cue_hi":"90° - 2A = A - 18° ⇒ 3A = 108° ⇒ A = 36°","cue_en":"90° - 2A = A - 18° => 3A = 108° => A = 36°"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"पूरक कोण सूत्र tan 2A = cot(90° - 2A) सही लिखना","criterion_en":"Applies complementary identity tan 2A = cot(90° - 2A)"},{"step_no":2,"marks":1,"criterion_hi":"समीकरण हल कर शुद्ध उत्तर A = 36° प्राप्त करना","criterion_en":"Solves equation cleanly to find A = 36°"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000020-0008-4000-8000-000000000020', 'bseb-10-math', 'bseb-10-math-ch8', 'Trigonometric Identity Proof 5M', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2025',
    'सिद्ध कीजिए कि:
$$(\sin A + \csc A)^2 + (\cos A + \sec A)^2 = 7 + \tan^2 A + \cot^2 A$$',
    'Prove that:
$$(\sin A + \csc A)^2 + (\cos A + \sec A)^2 = 7 + \tan^2 A + \cot^2 A$$',
    NULL, NULL,
    'दोनों वर्गों को $(a+b)^2$ से खोलें, $\sin A \cdot \csc A = 1$ व $\cos A \cdot \sec A = 1$ रखें और तीनों मूल सर्वसमिकाएँ लगाएँ!', 'Expand both squares with $(a+b)^2$, simplify reciprocal products to $1$, and substitute all three Pythagorean identities!',
    NULL, NULL,
    '**बायाँ पक्ष (LHS):**
$$\text{LHS} = (\sin A + \csc A)^2 + (\cos A + \sec A)^2$$

**चरण 1 — $(a + b)^2 = a^2 + b^2 + 2ab$ से विस्तार:**
$$= (\sin^2 A + \csc^2 A + 2\sin A \cdot \csc A) + (\cos^2 A + \sec^2 A + 2\cos A \cdot \sec A)$$

**चरण 2 — व्युत्क्रम संबंध ($\sin A \cdot \csc A = 1$ तथा $\cos A \cdot \sec A = 1$) का प्रयोग:**
$$= (\sin^2 A + \cos^2 A) + \csc^2 A + \sec^2 A + 2(1) + 2(1)$$

**चरण 3 — प्रथम मूल सर्वसमिका ($\sin^2 A + \cos^2 A = 1$) रखने पर:**
$$= 1 + \csc^2 A + \sec^2 A + 4 = 5 + \csc^2 A + \sec^2 A$$

**चरण 4 — द्वितीय व तृतीय सर्वसमिका ($\csc^2 A = 1 + \cot^2 A$ तथा $\sec^2 A = 1 + \tan^2 A$) रखने पर:**
$$= 5 + (1 + \cot^2 A) + (1 + \tan^2 A)$$
$$= 7 + \tan^2 A + \cot^2 A = \text{RHS}$$ **(इति सिद्धम्!)**', '**LHS:** $(\sin A + \csc A)^2 + (\cos A + \sec A)^2$.

**Step 1 — Expand using $(a + b)^2$:**
$$(\sin^2 A + \csc^2 A + 2\sin A\csc A) + (\cos^2 A + \sec^2 A + 2\cos A\sec A)$$

**Step 2 — Use reciprocal products ($\sin A\csc A = 1, \cos A\sec A = 1$):**
$$(\sin^2 A + \cos^2 A) + \csc^2 A + \sec^2 A + 2 + 2$$

**Step 3 — Apply $\sin^2 A + \cos^2 A = 1$:**
$$1 + 4 + \csc^2 A + \sec^2 A = 5 + \csc^2 A + \sec^2 A$$

**Step 4 — Substitute $\csc^2 A = 1 + \cot^2 A$ and $\sec^2 A = 1 + \tan^2 A$:**
$$5 + (1 + \cot^2 A) + (1 + \tan^2 A) = 7 + \tan^2 A + \cot^2 A = \text{RHS}$$ **(Hence Proved!)**',
    $json$[{"cue_hi":"दोनों कोष्ठकों को (a+b)² से खोलें","cue_en":"Expand both squares via (a+b)^2"},{"cue_hi":"sin·cosec = 1, cos·sec = 1, sin²+cos² = 1 ⇒ 5 + cosec² + sec²","cue_en":"Reciprocals & sin^2+cos^2=1 give 5 + cosec^2 + sec^2"},{"cue_hi":"cosec² = 1 + cot² व sec² = 1 + tan² ⇒ 7 + tan² + cot²","cue_en":"Replace cosec^2 and sec^2 to get 7 + tan^2 + cot^2"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"(a + b)² से दोनों वर्गों का शुद्ध विस्तार लिखना","criterion_en":"Expands both squared binomials accurately"},{"step_no":2,"marks":1.5,"criterion_hi":"sin A·cosec A = 1 तथा cos A·sec A = 1 से पदों को सरल करना","criterion_en":"Applies reciprocal products sin·cosec = 1 and cos·sec = 1"},{"step_no":3,"marks":1,"criterion_hi":"sin²A + cos²A = 1 रखकर 5 + cosec²A + sec²A प्राप्त करना","criterion_en":"Uses sin^2A + cos^2A = 1 to reach 5 + cosec^2A + sec^2A"},{"step_no":4,"marks":1.5,"criterion_hi":"cosec²A = 1 + cot²A व sec²A = 1 + tan²A रखकर RHS = 7 + tan²A + cot²A सिद्ध करना","criterion_en":"Substitutes remaining two identities to conclude 7 + tan^2A + cot^2A"}]$json$::jsonb,
    NULL,
    true
  )
ON CONFLICT (id) DO UPDATE SET
  subject_id          = EXCLUDED.subject_id,
  chapter_id          = EXCLUDED.chapter_id,
  topic_tag           = EXCLUDED.topic_tag,
  bank_pool           = EXCLUDED.bank_pool,
  question_type       = EXCLUDED.question_type,
  difficulty_tier     = EXCLUDED.difficulty_tier,
  exam_year_tag       = EXCLUDED.exam_year_tag,
  q_hi                = EXCLUDED.q_hi,
  q_en                = EXCLUDED.q_en,
  options_json        = EXCLUDED.options_json,
  correct_option      = EXCLUDED.correct_option,
  clue_hi             = EXCLUDED.clue_hi,
  clue_en             = EXCLUDED.clue_en,
  explanation_hi      = EXCLUDED.explanation_hi,
  explanation_en      = EXCLUDED.explanation_en,
  model_answer_hi     = EXCLUDED.model_answer_hi,
  model_answer_en     = EXCLUDED.model_answer_en,
  memory_cues_json    = EXCLUDED.memory_cues_json,
  marking_scheme_json = EXCLUDED.marking_scheme_json,
  visual_asset_json   = EXCLUDED.visual_asset_json,
  is_published        = EXCLUDED.is_published;
