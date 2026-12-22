-- =============================================================================
-- Students of Bihar (9-12) — BSEB Class 9 Mathematics (Code 110) — Part 1 (Ch 1–8)
-- Subject ID: bseb-9-math (BSEB Code 110)
-- Covers: Number Systems, Polynomials, Coordinate Geometry, Linear Equations in Two Variables,
--         Introduction to Euclid's Geometry (NEW), Lines and Angles, Triangles, Quadrilaterals (NEW)
--         (8 Chapters, 8 Chapter Notes with 6 Visual Sections each, 8 Lesson Plans, 160 Questions: 128 PRACTICE + 32 EXAM_ONLY)
-- Deterministic UUID Namespace: 10000027-0001..0008-4000-8000-0000000000XX
-- 100% Idempotent (ON CONFLICT DO UPDATE) · Verified against QUALITY_CHECKLIST.md
-- =============================================================================

-- -----------------------------------------------------------------------------
-- 1. CHAPTERS CATALOG UPSERT
-- -----------------------------------------------------------------------------

INSERT INTO public.chapters (
  id, subject_id, chapter_no, title_en, title_hi, summary_en, summary_hi, bseb_weightage_marks, estimated_mins, is_published
) VALUES
  ('bseb-9-math-ch1', 'bseb-9-math', 1, 'Number Systems', 'संख्या पद्धति', 'Natural, whole, integer, rational & irrational numbers, locating sqrt(2), sqrt(3), sqrt(5) on the number line, decimal expansions, p/q conversion of recurring decimals, rationalising denominators, and laws of exponents for real numbers.', 'प्राकृत, पूर्ण, पूर्णांक, परिमेय व अपरिमेय संख्याएँ, संख्या रेखा पर √2, √3, √5 का निरूपण, दशमलव प्रसार, आवर्ती दशमलव का p/q रूप, हर का परिमेयकरण तथा वास्तविक संख्याओं के घातांक नियम।', 10, 20, true),
  ('bseb-9-math-ch2', 'bseb-9-math', 2, 'Polynomials', 'बहुपद', 'Polynomials in one variable, terms, coefficients, degree & classification, zeroes of a polynomial, Remainder Theorem, Factor Theorem, factorisation of quadratics & cubics, and algebraic identities including (x+y)^3 and x^3+y^3+z^3-3xyz.', 'एक चर वाले बहुपद, पद, गुणांक, घात व प्रकार, बहुपद के शून्यक, शेषफल प्रमेय, गुणनखंड प्रमेय, द्विघात व त्रिघात गुणनखंड तथा बीजीय सर्वसमिकाएँ (x+y)³, x³+y³+z³−3xyz।', 12, 24, true),
  ('bseb-9-math-ch3', 'bseb-9-math', 3, 'Coordinate Geometry', 'निर्देशांक ज्यामिति', 'Cartesian plane, horizontal x-axis and vertical y-axis, origin O(0,0), four quadrants and sign conventions, abscissa (x-coordinate) and ordinate (y-coordinate), points on axes, perpendicular distances from axes, and plotting ordered pairs.', 'कार्तीय तल, क्षैतिज x-अक्ष व ऊर्ध्वाधर y-अक्ष, मूलबिंदु O(0,0), चारों चतुर्थांश व चिह्न परिपाटी, भुज (x-निर्देशांक) व कोटि (y-निर्देशांक), अक्षों पर स्थित बिंदु तथा कार्तीय तल में बिंदु आलेखन।', 6, 16, true),
  ('bseb-9-math-ch4', 'bseb-9-math', 4, 'Linear Equations in Two Variables', 'दो चरों वाले रैखिक समीकरण', 'Standard form ax + by + c = 0, identifying coefficients a, b, c, infinitely many solutions of a linear equation in two variables, plotting straight-line graphs, equations of lines parallel to x-axis (y = b) and y-axis (x = a), and real-life linear models.', 'दो चरों वाले रैखिक समीकरण का मानक रूप ax + by + c = 0, अपरिमित रूप से अनेक हल, सरल रेखा आलेख निर्माण, x-अक्ष व y-अक्ष के समांतर रेखाएँ (y = b, x = a) तथा व्यावहारिक प्रश्न।', 8, 18, true),
  ('bseb-9-math-ch5', 'bseb-9-math', 5, 'Introduction to Euclid''s Geometry', 'यूक्लिड की ज्यामिति का परिचय', 'Historical roots of geometry (Indian Sulbasutras & Euclid''s Elements), Euclid''s 7 definitions & dimensions (solid, surface, line, point), 7 universal axioms, 5 geometric postulates including the Parallel Postulate, Playfair''s Axiom, and Theorem 5.1.', 'ज्यामिति की ऐतिहासिक पृष्ठभूमि (भारतीय शुल्बसूत्र व यूक्लिड की एलीमेंट्स), यूक्लिड की 7 परिभाषाएँ व विमाएँ, 7 अभिगृहीत (Axioms), पाँचों अभिधारणाएँ (Postulates), प्लेफेयर का अभिगृहीत तथा प्रमेय 5.1।', 4, 15, true),
  ('bseb-9-math-ch6', 'bseb-9-math', 6, 'Lines and Angles', 'रेखाएँ और कोण', 'Angle types (acute, right, obtuse, straight, reflex), complementary & supplementary angles, Linear Pair Axiom, Vertically Opposite Angles Theorem 6.1, parallel lines and transversal angles (corresponding, alternate interior, co-interior), Angle Sum Property of a Triangle (180 deg), and Exterior Angle Theorem.', 'कोणों के प्रकार (न्यून, सम, अधिक, ऋजु, प्रतिवर्ती), पूरक व संपूरक कोण, रैखिक युग्म अभिगृहीत, शीर्षाभिमुख कोण प्रमेय, समांतर रेखाएँ व तिर्यक रेखा (संगत, एकांतर, सह-अंतःकोण), त्रिभुज कोण योग 180° तथा बहिष्कोण प्रमेय।', 8, 20, true),
  ('bseb-9-math-ch7', 'bseb-9-math', 7, 'Triangles', 'त्रिभुज', 'Congruence of triangles and CPCT, all five congruence criteria (SAS, ASA, AAS, SSS, RHS), why AAA and SSA fail, isosceles triangle properties (Theorems 7.2 & 7.3), equilateral triangle angles (60 deg), and triangle inequalities (Theorems 7.6–7.8).', 'त्रिभुजों की सर्वांगसमता व CPCT, सर्वांगसमता की पाँचों कसौटियाँ (SAS, ASA, AAS, SSS, RHS), समद्विबाहु त्रिभुज के गुण (प्रमेय 7.2 व 7.3), समबाहु त्रिभुज (60°) तथा त्रिभुज की असमिकाएँ (प्रमेय 7.6–7.8)।', 10, 22, true),
  ('bseb-9-math-ch8', 'bseb-9-math', 8, 'Quadrilaterals', 'चतुर्भुज', 'Angle sum property of a quadrilateral (360 deg), types of quadrilaterals (trapezium, parallelogram, rectangle, rhombus, square), all 8 theorems on parallelograms, diagonal properties, and the Mid-Point Theorem (8.9) with its converse (8.10).', 'चतुर्भुज का कोण योग गुण (360°), चतुर्भुजों के प्रकार, समांतर चतुर्भुज के सभी 8 प्रमेय, आयत, समचतुर्भुज व वर्ग के विकर्ण गुण तथा मध्य-बिंदु प्रमेय (Mid-Point Theorem 8.9) एवं उसका विलोम (8.10)।', 8, 22, true)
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
-- CHAPTER 1: BSEB-9-MATH-CH1 — Number Systems
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-9-math-ch1',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: संख्या पद्धति (Number Systems)",
  "title_en": "30-Second Mindmap: Number Systems",
  "read_time_seconds": 30,
  "central_node": {
    "id": "math9-1-root",
    "label_hi": "वास्तविक संख्याएँ (R)",
    "label_en": "Real Numbers (R)",
    "subtitle_hi": "परिमेय (Q) + अपरिमेय (I) · BSEB भार: 10 अंक",
    "subtitle_en": "Rational (Q) + Irrational (I) · BSEB Weightage: 10 Marks"
  },
  "branches": [
    {
      "id": "math9-1-b1",
      "label_hi": "1. संख्या परिवार (N ⊂ W ⊂ Z ⊂ Q ⊂ R)",
      "label_en": "1. Number Family (N ⊂ W ⊂ Z ⊂ Q ⊂ R)",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "math9-1-b1a",
          "label_hi": "परिमेय संख्या (Q): p/q रूप जहाँ q ≠ 0 और p, q पूर्णांक हों",
          "label_en": "Rational (Q): p/q form where p, q are integers and q != 0"
        },
        {
          "id": "math9-1-b1b",
          "label_hi": "किन्हीं दो परिमेय संख्याओं के बीच अनंत परिमेय संख्याएँ होती हैं",
          "label_en": "Infinitely many rationals lie between any two rational numbers"
        }
      ]
    },
    {
      "id": "math9-1-b2",
      "label_hi": "2. अपरिमेय संख्याएँ व संख्या रेखा",
      "label_en": "2. Irrationals & Number Line",
      "color": "#B91C1C",
      "formula_latex": "c = \\sqrt{a^2 + b^2}",
      "children": [
        {
          "id": "math9-1-b2a",
          "label_hi": "√2, √3, √5, π अपरिमेय हैं (असांत अनावर्ती दशमलव)",
          "label_en": "sqrt(2), sqrt(3), sqrt(5), pi are irrational (non-terminating non-recurring)"
        },
        {
          "id": "math9-1-b2b",
          "label_hi": "पाइथागोरस से संख्या रेखा पर √2 (1²+1²) और √5 (2²+1²) दर्शाते हैं",
          "label_en": "Use Pythagoras on number line: sqrt(2) from 1^2+1^2, sqrt(5) from 2^2+1^2"
        }
      ]
    },
    {
      "id": "math9-1-b3",
      "label_hi": "3. हर का परिमेयकरण (Rationalisation)",
      "label_en": "3. Rationalising the Denominator",
      "color": "#047857",
      "formula_latex": "(\\sqrt{a}+\\sqrt{b})(\\sqrt{a}-\\sqrt{b}) = a - b",
      "children": [
        {
          "id": "math9-1-b3a",
          "label_hi": "1/(a + √b) में ऊपर-नीचे (a − √b) से गुणा करें",
          "label_en": "Multiply numerator & denominator of 1/(a + sqrt(b)) by (a - sqrt(b))"
        },
        {
          "id": "math9-1-b3b",
          "label_hi": "संयुग्मी (Conjugate) से हर से करणी (√) गायब हो जाती है",
          "label_en": "Conjugate multiplication removes the square root from denominator"
        }
      ]
    },
    {
      "id": "math9-1-b4",
      "label_hi": "4. वास्तविक संख्याओं के घातांक नियम",
      "label_en": "4. Laws of Exponents",
      "color": "#B45309",
      "formula_latex": "a^m \\cdot a^n = a^{m+n}, \\quad a^{p/q} = (\\sqrt[q]{a})^p",
      "children": [
        {
          "id": "math9-1-b4a",
          "label_hi": "(a^m)^n = a^(mn), a^m / a^n = a^(m−n), a^0 = 1",
          "label_en": "(a^m)^n = a^(mn), a^m / a^n = a^(m-n), a^0 = 1"
        },
        {
          "id": "math9-1-b4b",
          "label_hi": "ऋणात्मक घात: a^(−n) = 1 / a^n (जहाँ a > 0)",
          "label_en": "Negative exponent: a^(-n) = 1 / a^n (for a > 0)"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "math9-1-sec1",
    "order": 1,
    "heading_hi": "1. संख्याओं का पूरा परिवार — प्राकृत से वास्तविक संख्याओं तक",
    "heading_en": "1. The Complete Number Family — From Natural to Real Numbers",
    "analogy_hi": "पटना के गांधी मैदान के पास एक बड़े **मैट्र्योश्का डिब्बे** या अपने घर की **गोल टिफिन** की कल्पना कीजिए: सबसे छोटे कटोरे में गिनती की संख्याएँ ($1, 2, 3, \\dots = \\mathbb{N}$), उसमें शून्य ($0$) मिलाया तो पूर्ण संख्याएँ ($\\mathbb{W}$), ऋणात्मक संख्याएँ जोड़ीं तो पूर्णांक ($\\mathbb{Z}$), बटे वाली संख्याएँ ($\\frac{3}{4}, -\\frac{5}{2}$) जोड़ीं तो परिमेय संख्याएँ ($\\mathbb{Q}$), और जब इसमें $\\sqrt{2}, \\sqrt{3}, \\pi$ जैसी अपरिमेय संख्याएँ मिल जाती हैं तो पूरा **वास्तविक संख्याओं ($\\mathbb{R}$) का महासागर** बन जाता है!",
    "analogy_en": "Picture nested tiffin boxes from home: the innermost holds counting numbers ($1, 2, 3, \\dots = \\mathbb{N}$); add $0$ to get Whole numbers ($\\mathbb{W}$); add negatives for Integers ($\\mathbb{Z}$); add fractions ($p/q$) for Rationals ($\\mathbb{Q}$); finally combine with Irrationals ($\\sqrt{2}, \\sqrt{5}, \\pi$) to form the entire universe of **Real Numbers ($\\mathbb{R}$)**!",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "वास्तविक संख्या परिवार (R = Q ∪ I) का संकेंद्रित दृश्य",
      "title_en": "Nested Hierarchy of Real Numbers (R = Q ∪ Irrationals)",
      "caption_hi": "प्रत्येक प्राकृत संख्या पूर्ण, पूर्णांक और परिमेय है; परंतु परिमेय (Q) व अपरिमेय (I) अलग-अलग हैं और मिलकर R बनाते हैं।",
      "caption_en": "Every natural number is whole, integer, and rational; Rationals (Q) and Irrationals (I) are disjoint and together form R.",
      "viewBox": "0 0 640 270",
      "elements": [
        {
          "kind": "rect",
          "x": 18,
          "y": 18,
          "width": 604,
          "height": 234,
          "rx": 14,
          "fill": "#F8FAFC",
          "stroke": "#1E3A8A",
          "strokeWidth": 2.5
        },
        {
          "kind": "label",
          "x": 320,
          "y": 40,
          "text_hi": "वास्तविक संख्याएँ (R) = परिमेय (Q) + अपरिमेय (I)",
          "text_en": "Real Numbers (R) = Rational (Q) + Irrational (I)",
          "fill": "#1E3A8A",
          "fontSize": 14,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "rect",
          "x": 34,
          "y": 54,
          "width": 390,
          "height": 184,
          "rx": 12,
          "fill": "#EFF6FF",
          "stroke": "#2563EB",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 229,
          "y": 74,
          "text_hi": "परिमेय संख्याएँ (Q): p/q, q ≠ 0 (जैसे 3/4, -2/5, 0.333...)",
          "text_en": "Rational (Q): p/q, q != 0 (e.g. 3/4, -2/5, 0.333...)",
          "fill": "#1D4ED8",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "rect",
          "x": 54,
          "y": 86,
          "width": 350,
          "height": 138,
          "rx": 10,
          "fill": "#ECFDF5",
          "stroke": "#059669",
          "strokeWidth": 1.8
        },
        {
          "kind": "label",
          "x": 229,
          "y": 106,
          "text_hi": "पूर्णांक (Z): ..., -3, -2, -1, 0, 1, 2, 3, ...",
          "text_en": "Integers (Z): ..., -3, -2, -1, 0, 1, 2, 3, ...",
          "fill": "#047857",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "rect",
          "x": 76,
          "y": 118,
          "width": 306,
          "height": 94,
          "rx": 8,
          "fill": "#FFFBEB",
          "stroke": "#D97706",
          "strokeWidth": 1.8
        },
        {
          "kind": "label",
          "x": 229,
          "y": 138,
          "text_hi": "पूर्ण संख्याएँ (W): 0, 1, 2, 3, ...",
          "text_en": "Whole Numbers (W): 0, 1, 2, 3, ...",
          "fill": "#B45309",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "rect",
          "x": 102,
          "y": 150,
          "width": 254,
          "height": 50,
          "rx": 8,
          "fill": "#FFFFFF",
          "stroke": "#1E3A8A",
          "strokeWidth": 1.8
        },
        {
          "kind": "label",
          "x": 229,
          "y": 180,
          "text_hi": "प्राकृत संख्याएँ (N): 1, 2, 3, 4, ...",
          "text_en": "Natural Numbers (N): 1, 2, 3, 4, ...",
          "fill": "#1E3A8A",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "rect",
          "x": 440,
          "y": 54,
          "width": 166,
          "height": 184,
          "rx": 12,
          "fill": "#FEF2F2",
          "stroke": "#DC2626",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 523,
          "y": 84,
          "text_hi": "अपरिमेय (I)",
          "text_en": "Irrational (I)",
          "fill": "#B91C1C",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 523,
          "y": 114,
          "text_hi": "√2, √3, √5",
          "text_en": "√2, √3, √5",
          "fill": "#0F172A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 523,
          "y": 142,
          "text_hi": "π = 3.14159...",
          "text_en": "π = 3.14159...",
          "fill": "#0F172A",
          "fontSize": 12,
          "anchor": "middle",
          "bold": false
        },
        {
          "kind": "label",
          "x": 523,
          "y": 170,
          "text_hi": "0.101101110...",
          "text_en": "0.101101110...",
          "fill": "#0F172A",
          "fontSize": 12,
          "anchor": "middle",
          "bold": false
        },
        {
          "kind": "label",
          "x": 523,
          "y": 204,
          "text_hi": "p/q रूप असंभव",
          "text_en": "Not expressible as p/q",
          "fill": "#991B1B",
          "fontSize": 11,
          "anchor": "middle",
          "bold": true
        }
      ]
    },
    "concept_md_hi": "### परिमेय संख्या (Rational Number) की सटीक परिभाषा\nऐसी संख्या जिसे $\\frac{p}{q}$ के रूप में लिखा जा सके, जहाँ $p$ और $q$ पूर्णांक हैं तथा **$q \\neq 0$** है, **परिमेय संख्या** कहलाती है।\n- क्या **शून्य ($0$)** एक परिमेय संख्या है? **हाँ!** क्योंकि $0 = \\frac{0}{1} = \\frac{0}{5}$ जहाँ $p = 0, q = 1 \\neq 0$।\n- **दो संख्याओं के बीच $n$ परिमेय संख्याएँ निकालने की सुपर-आसान ट्रिक:**\n  यदि $3$ और $4$ के बीच $6$ परिमेय संख्याएँ निकालनी हों, तो हर को $n + 1 = 6 + 1 = 7$ बनाएँ:\n  $$3 = \\frac{21}{7}, \\qquad 4 = \\frac{28}{7}$$\n  अतः बीच की $6$ परिमेय संख्याएँ तुरंत मिल गईं: $\\frac{22}{7}, \\frac{23}{7}, \\frac{24}{7}, \\frac{25}{7}, \\frac{26}{7}, \\frac{27}{7}$!\n- **सत्य/असत्य कसौटी (NCERT Ex 1.1):**\n  1. प्रत्येक प्राकृत संख्या एक पूर्ण संख्या होती है — **सत्य** ($\\mathbb{N} \\subset \\mathbb{W}$)।\n  2. प्रत्येक पूर्णांक एक पूर्ण संख्या होती है — **असत्य** ($-3$ पूर्णांक है पर पूर्ण संख्या नहीं)।\n  3. प्रत्येक परिमेय संख्या एक पूर्ण संख्या होती है — **असत्य** ($\\frac{1}{2}$ पूर्ण संख्या नहीं)।",
    "concept_md_en": "### Exact Definition of a Rational Number\nA number $r$ is rational if it can be written as $\\frac{p}{q}$ where $p, q \\in \\mathbb{Z}$ and **$q \\neq 0$**.\n- Is **$0$** rational? **Yes!** Because $0 = \\frac{0}{1}$ with $q = 1 \\neq 0$.\n- **Fast Method to Insert $n$ Rationals Between Two Numbers:**\n  To find $6$ rationals between $3$ and $4$, multiply numerator & denominator by $n + 1 = 7$:\n  $$3 = \\frac{21}{7}, \\qquad 4 = \\frac{28}{7} \\implies \\frac{22}{7}, \\frac{23}{7}, \\frac{24}{7}, \\frac{25}{7}, \\frac{26}{7}, \\frac{27}{7}$$\n- Remember: Between any two distinct rational numbers lie **infinitely many** rational and irrational numbers!",
    "exam_tip_hi": "परीक्षा में $\\pi$ और $\\frac{22}{7}$ में कभी भ्रमित न हों: **$\\pi$ अपरिमेय संख्या है**, जबकि उसका सन्निकट मान **$\\frac{22}{7}$ एक परिमेय संख्या है**!",
    "exam_tip_en": "Never confuse $\\pi$ with $\\frac{22}{7}$: **$\\pi$ is irrational**, whereas its approximation **$\\frac{22}{7}$ is rational**!",
    "glossary_terms": [
      {
        "term_hi": "परिमेय संख्या (Rational Number)",
        "term_en": "Rational Number",
        "pronunciation_hi": "प-रि-मे-य सं-ख्या",
        "definition_hi": "वह संख्या जिसे $\\frac{p}{q}$ ($p, q \\in \\mathbb{Z},\\; q \\neq 0$) के रूप में व्यक्त किया जा सके।",
        "definition_en": "Any number expressible as $\\frac{p}{q}$ where $p, q$ are integers and $q \\neq 0$."
      },
      {
        "term_hi": "अपरिमेय संख्या (Irrational Number)",
        "term_en": "Irrational Number",
        "pronunciation_hi": "अ-प-रि-मे-य सं-ख्या",
        "definition_hi": "वह वास्तविक संख्या जिसे $\\frac{p}{q}$ रूप में नहीं लिखा जा सके तथा जिसका दशमलव प्रसार असांत अनावर्ती हो (जैसे $\\sqrt{2}, \\sqrt{3}, \\pi$)।",
        "definition_en": "A real number that cannot be written as $\\frac{p}{q}$; its decimal expansion is non-terminating and non-recurring."
      }
    ],
    "quick_check": {
      "q_hi": "क्या $\\sqrt{9}$ एक अपरिमेय संख्या है या परिमेय संख्या?",
      "q_en": "Is $\\sqrt{9}$ an irrational number or a rational number?",
      "answer_hi": "**परिमेय संख्या**, क्योंकि $\\sqrt{9} = 3 = \\frac{3}{1}$ (केवल पूर्ण वर्ग न होने वाली संख्याओं के वर्गमूल अपरिमेय होते हैं)।",
      "answer_en": "**Rational number**, because $\\sqrt{9} = 3 = \\frac{3}{1}$ (only square roots of non-perfect squares are irrational)."
    }
  },
  {
    "id": "math9-1-sec2",
    "order": 2,
    "heading_hi": "2. संख्या रेखा पर √2, √3, √5 का निरूपण एवं दशमलव प्रसार (p/q रूपांतरण)",
    "heading_en": "2. Locating sqrt(2), sqrt(3), sqrt(5) on Number Line & Recurring Decimals to p/q",
    "analogy_hi": "क्या आप स्केल से ठीक $\\sqrt{2} = 1.414213\\dots$ सेमी माप सकते हैं? स्केल से नहीं, पर **कम्पास (परकार) और पाइथागोरस प्रमेय** से बिल्कुल सटीक! $1$ इकाई आधार और $1$ इकाई ऊँचाई का समकोण त्रिभुज बनाइए — उसका कर्ण ठीक $\\sqrt{1^2 + 1^2} = \\sqrt{2}$ होगा। बस परकार से चाप काटकर संख्या रेखा पर उतार दीजिए!",
    "analogy_en": "You can never measure $\\sqrt{2} = 1.414213\\dots$ exactly on a ruler — yet **compass + Pythagoras** nails it! Draw a right triangle of base $1$ and height $1$: its hypotenuse is exactly $\\sqrt{2}$; swing a compass arc down onto the number line!",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "संख्या रेखा पर √2 और √5 का ज्यामितीय निरूपण (पाइथागोरस विधि)",
      "title_en": "Locating √2 and √5 on the Number Line using Pythagoras Theorem",
      "caption_hi": "OA = 1, AB = 1 ⇒ OB = √2; OC = 2, CD = 1 ⇒ OD = √5; परकार से चाप काटकर संख्या रेखा पर बिंदु P(√2) व Q(√5) प्राप्त होते हैं।",
      "caption_en": "OA = 1, AB = 1 => OB = √2; OC = 2, CD = 1 => OD = √5; compass arcs drop P(√2) and Q(√5) onto the number line.",
      "viewBox": "0 0 640 250",
      "elements": [
        {
          "kind": "arrow",
          "x1": 35,
          "y1": 195,
          "x2": 605,
          "y2": 195,
          "stroke": "#0F172A",
          "strokeWidth": 2.2
        },
        {
          "kind": "line",
          "x1": 90,
          "y1": 187,
          "x2": 90,
          "y2": 203,
          "stroke": "#0F172A",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 90,
          "y": 222,
          "text_hi": "0 (O)",
          "text_en": "0 (O)",
          "fill": "#0F172A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "line",
          "x1": 230,
          "y1": 187,
          "x2": 230,
          "y2": 203,
          "stroke": "#0F172A",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 230,
          "y": 222,
          "text_hi": "1 (A)",
          "text_en": "1 (A)",
          "fill": "#0F172A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "line",
          "x1": 370,
          "y1": 187,
          "x2": 370,
          "y2": 203,
          "stroke": "#0F172A",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 370,
          "y": 222,
          "text_hi": "2 (C)",
          "text_en": "2 (C)",
          "fill": "#0F172A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "line",
          "x1": 510,
          "y1": 187,
          "x2": 510,
          "y2": 203,
          "stroke": "#0F172A",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 510,
          "y": 222,
          "text_hi": "3",
          "text_en": "3",
          "fill": "#0F172A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "polygon",
          "points": "90,195 230,195 230,55",
          "fill": "#EFF6FF",
          "stroke": "#1E3A8A",
          "strokeWidth": 2.2
        },
        {
          "kind": "label",
          "x": 245,
          "y": 128,
          "text_hi": "1 इकाई",
          "text_en": "1 unit",
          "fill": "#1E3A8A",
          "fontSize": 12,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "label",
          "x": 230,
          "y": 45,
          "text_hi": "B",
          "text_en": "B",
          "fill": "#1E3A8A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 148,
          "y": 112,
          "text_hi": "OB = √2",
          "text_en": "OB = √2",
          "fill": "#1E3A8A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "path",
          "d": "M 230 55 A 198 198 0 0 1 288 195",
          "fill": "none",
          "stroke": "#DC2626",
          "strokeWidth": 2,
          "dashed": true
        },
        {
          "kind": "circle",
          "cx": 288,
          "cy": 195,
          "r": 5,
          "fill": "#DC2626",
          "stroke": "#FFFFFF",
          "strokeWidth": 1.5
        },
        {
          "kind": "label",
          "x": 288,
          "y": 236,
          "text_hi": "P(√2 ≈ 1.41)",
          "text_en": "P(√2 ≈ 1.41)",
          "fill": "#B91C1C",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "line",
          "x1": 370,
          "y1": 195,
          "x2": 370,
          "y2": 55,
          "stroke": "#059669",
          "strokeWidth": 2.2
        },
        {
          "kind": "line",
          "x1": 90,
          "y1": 195,
          "x2": 370,
          "y2": 55,
          "stroke": "#059669",
          "strokeWidth": 2.2
        },
        {
          "kind": "label",
          "x": 370,
          "y": 45,
          "text_hi": "D",
          "text_en": "D",
          "fill": "#047857",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 312,
          "y": 102,
          "text_hi": "OD = √5",
          "text_en": "OD = √5",
          "fill": "#047857",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "path",
          "d": "M 370 55 A 313 313 0 0 1 403 195",
          "fill": "none",
          "stroke": "#059669",
          "strokeWidth": 2,
          "dashed": true
        },
        {
          "kind": "circle",
          "cx": 403,
          "cy": 195,
          "r": 5,
          "fill": "#059669",
          "stroke": "#FFFFFF",
          "strokeWidth": 1.5
        },
        {
          "kind": "label",
          "x": 432,
          "y": 236,
          "text_hi": "Q(√5 ≈ 2.24)",
          "text_en": "Q(√5 ≈ 2.24)",
          "fill": "#047857",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        }
      ]
    },
    "concept_md_hi": "### संख्या रेखा पर $\\sqrt{5}$ दर्शाने के 3 चरण (BSEB 2-अंक प्रश्न)\n1. संख्या रेखा पर $O = 0$ से $C = 2$ तक $OC = 2$ इकाई लें।\n2. बिंदु $C$ पर $CD = 1$ इकाई का लंब (परपेंडिकुलर) खींचें। पाइथागोरस प्रमेय से:\n   $$OD = \\sqrt{OC^2 + CD^2} = \\sqrt{2^2 + 1^2} = \\sqrt{5}$$\n3. $O$ को केंद्र और $OD$ को त्रिज्या मानकर चाप खींचें जो संख्या रेखा को $Q$ पर काटता है; यही बिंदु $Q = \\sqrt{5}$ है!\n\n### वास्तविक संख्याओं के तीन प्रकार के दशमलव प्रसार\n1. **सांत (Terminating):** शेषफल $0$ हो जाए — जैसे $\\frac{7}{8} = 0.875$ $\\implies$ **परिमेय**।\n2. **असांत आवर्ती (Non-terminating Recurring):** अंक बार-बार दोहराएँ — जैसे $\\frac{1}{3} = 0.\\overline{3}$ $\\implies$ **परिमेय**।\n3. **असांत अनावर्ती (Non-terminating Non-recurring):** न रुके, न दोहराए — जैसे $0.101101110\\dots, \\sqrt{2}, \\pi$ $\\implies$ **अपरिमेय**।\n\n### आवर्ती दशमलव को $\\frac{p}{q}$ में बदलना (उदाहरण: $x = 1.2\\overline{7}$)\n- यहाँ $1$ अंक ($7$) दोहरा रहा है, अतः $10$ से गुणा करें:\n  $$x = 1.2777\\dots \\implies 10x = 12.777\\dots$$\n- घटाने पर: $10x - x = 12.777\\dots - 1.2777\\dots \\implies 9x = 11.5 = \\frac{115}{10} \\implies x = \\frac{115}{90} = \\frac{23}{18}$!",
    "concept_md_en": "### 3 Steps to Locate $\\sqrt{5}$ on the Number Line\n1. Mark $OC = 2$ units on the number line.\n2. Erect perpendicular $CD = 1$ unit at $C$; by Pythagoras, $OD = \\sqrt{2^2 + 1^2} = \\sqrt{5}$.\n3. With centre $O$ and radius $OD$, draw an arc cutting the number line at $Q$, which represents $\\sqrt{5}$.\n\n### Decimal Expansions & Converting Recurring Decimals to $\\frac{p}{q}$\n- **Terminating** ($0.875$) and **Non-terminating Recurring** ($0.\\overline{3}$) are **Rational**.\n- **Non-terminating Non-recurring** ($0.101101110\\dots$) are **Irrational**.\n- **Rule for $p/q$:** If $k$ digits repeat, multiply $x$ by $10^k$ and subtract to cancel the infinite tail! E.g. $x = 0.\\overline{27} \\implies 100x - x = 27 \\implies x = \\frac{27}{99} = \\frac{3}{11}$.",
    "exam_tip_hi": "OMR शॉर्टकट: $0.\\overline{a} = \\frac{a}{9}$, $0.\\overline{ab} = \\frac{ab}{99}$, और $0.a\\overline{b} = \\frac{ab - a}{90}$! उदाहरण: $0.4\\overline{7} = \\frac{47 - 4}{90} = \\frac{43}{90}$ — बस $2$ सेकंड में जाँच लें!",
    "exam_tip_en": "OMR shortcut: $0.\\overline{a} = \\frac{a}{9}$, $0.\\overline{ab} = \\frac{ab}{99}$, and $0.a\\overline{b} = \\frac{ab - a}{90}$! E.g., $0.4\\overline{7} = \\frac{47 - 4}{90} = \\frac{43}{90}$ in 2 seconds!",
    "glossary_terms": [
      {
        "term_hi": "सांत दशमलव (Terminating Decimal)",
        "term_en": "Terminating Decimal",
        "pronunciation_hi": "सांत द-श-म-लव",
        "definition_hi": "ऐसा दशमलव प्रसार जो कुछ निश्चित चरणों के बाद समाप्त (शेषफल $0$) हो जाता है, जैसे $\\frac{3}{8} = 0.375$।",
        "definition_en": "A decimal expansion that ends after a finite number of digits with zero remainder."
      },
      {
        "term_hi": "असांत आवर्ती (Non-terminating Recurring)",
        "term_en": "Non-terminating Recurring Decimal",
        "pronunciation_hi": "अ-सांत आ-वर्-ती",
        "definition_hi": "ऐसा दशमलव प्रसार जो अनंत तक चलता है पर अंकों का एक खंड बार-बार दोहराता है, जैसे $\\frac{1}{7} = 0.\\overline{142857}$।",
        "definition_en": "An infinite decimal in which a block of digits repeats periodically; always a rational number."
      }
    ],
    "quick_check": {
      "q_hi": "$0.\\overline{36}$ का सरलतम $\\frac{p}{q}$ रूप क्या होगा?",
      "q_en": "What is the simplest $\\frac{p}{q}$ form of $0.\\overline{36}$?",
      "answer_hi": "$\\frac{36}{99} = \\frac{4}{11}$।",
      "answer_en": "$\\frac{36}{99} = \\frac{4}{11}$."
    }
  },
  {
    "id": "math9-1-sec3",
    "order": 3,
    "heading_hi": "3. वास्तविक संख्याओं पर संक्रियाएँ एवं हर का परिमेयकरण (Rationalisation)",
    "heading_en": "3. Operations on Real Numbers & Rationalising the Denominator",
    "analogy_hi": "भाग देते समय यदि नीचे हर में अपरिमेय संख्या $\\sqrt{2}$ बैठी हो ($\\frac{1}{\\sqrt{2}}$), तो मान लीजिए आप $1$ रोटी को $1.414213\\dots$ अनंत टुकड़ों में बाँटने की कोशिश कर रहे हैं — यह बहुत कठिन है! इसलिए गणितज्ञ हर में से करणी ($\\sqrt{\\phantom{a}}$) को हटाकर उसे सुंदर पूर्णांक बना देते हैं: $\\frac{1}{\\sqrt{2}} \\times \\frac{\\sqrt{2}}{\\sqrt{2}} = \\frac{\\sqrt{2}}{2}$। यही **हर का परिमेयकरण** है!",
    "analogy_en": "Dividing $1$ by an unending decimal like $\\sqrt{2} = 1.414213\\dots$ is messy, whereas dividing $\\sqrt{2}$ by $2$ is effortless! Eliminating the radical from the denominator by multiplying top and bottom by its conjugate is **Rationalising the Denominator**!",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "हर का परिमेयकरण करने की 3-चरणीय अचूक विधि",
      "title_en": "3-Step Method to Rationalise Any Denominator",
      "direction": "TB",
      "steps": [
        {
          "id": "r1",
          "label_hi": "चरण 1: हर के प्रकार की पहचान करें",
          "label_en": "Step 1: Identify Denominator Type",
          "detail_hi": "एकपदी (√a) या द्विपदी (a + √b या √a − √b)",
          "detail_en": "Monomial (√a) or Binomial (a + √b or √a - √b)",
          "accent": "indigo"
        },
        {
          "id": "r2",
          "label_hi": "चरण 2: परिमेयकारी गुणक (Conjugate) से अंश व हर में गुणा करें",
          "label_en": "Step 2: Multiply Top & Bottom by Conjugate",
          "detail_hi": "√a के लिए √a; (a + √b) के लिए (a − √b); (√a − √b) के लिए (√a + √b)",
          "detail_en": "Use √a for √a; (a - √b) for (a + √b); (√a + √b) for (√a - √b)",
          "accent": "amber"
        },
        {
          "id": "r3",
          "label_hi": "चरण 3: सर्वसमिका (x + y)(x − y) = x² − y² लगाएँ",
          "label_en": "Step 3: Apply Identity (x + y)(x - y) = x^2 - y^2",
          "detail_hi": "हर से करणी (√) हटकर शुद्ध परिमेय संख्या बन जाएगी!",
          "detail_en": "The radical disappears from the denominator completely!",
          "accent": "emerald"
        }
      ],
      "edges": [
        {
          "from": "r1",
          "to": "r2",
          "label_hi": "चिह्न उलटें",
          "label_en": "Flip middle sign"
        },
        {
          "from": "r2",
          "to": "r3",
          "label_hi": "सरल करें",
          "label_en": "Simplify"
        }
      ]
    },
    "concept_md_hi": "### करणी (Radicals) की 4 अनिवार्य सर्वसमिकाएँ ($a > 0, b > 0$)\n1. $\\sqrt{ab} = \\sqrt{a}\\sqrt{b}$ तथा $\\sqrt{\\frac{a}{b}} = \\frac{\\sqrt{a}}{\\sqrt{b}}$\n2. $(\\sqrt{a} + \\sqrt{b})(\\sqrt{a} - \\sqrt{b}) = a - b$\n3. $(a + \\sqrt{b})(a - \\sqrt{b}) = a^2 - b$\n4. $(\\sqrt{a} + \\sqrt{b})^2 = a + 2\\sqrt{ab} + b$\n\n### परिमेय और अपरिमेय संक्रियाओं के स्वर्णिम नियम\n- एक परिमेय + एक अपरिमेय = **सदैव अपरिमेय** (जैसे $2 + \\sqrt{3}$)।\n- एक शून्येतर परिमेय $\\times$ एक अपरिमेय = **सदैव अपरिमेय** (जैसे $3\\sqrt{2}$)।\n- **सावधान!** दो अपरिमेय संख्याओं का योग, अंतर, गुणनफल या भागफल **परिमेय या अपरिमेय कुछ भी** हो सकता है! उदाहरण: $\\sqrt{2} \\times \\sqrt{2} = 2$ (परिमेय), जबकि $\\sqrt{2} \\times \\sqrt{3} = \\sqrt{6}$ (अपरिमेय)।\n\n### हल उदाहरण: $\\frac{1}{7 + 3\\sqrt{2}}$ के हर का परिमेयकरण करें\n$$\\frac{1}{7 + 3\\sqrt{2}} \\times \\frac{7 - 3\\sqrt{2}}{7 - 3\\sqrt{2}} = \\frac{7 - 3\\sqrt{2}}{7^2 - (3\\sqrt{2})^2} = \\frac{7 - 3\\sqrt{2}}{49 - 18} = \\frac{7 - 3\\sqrt{2}}{31}$$",
    "concept_md_en": "### 4 Essential Radical Identities ($a > 0, b > 0$)\n1. $\\sqrt{ab} = \\sqrt{a}\\sqrt{b}$ and $\\sqrt{\\frac{a}{b}} = \\frac{\\sqrt{a}}{\\sqrt{b}}$\n2. $(\\sqrt{a} + \\sqrt{b})(\\sqrt{a} - \\sqrt{b}) = a - b$\n3. $(a + \\sqrt{b})(a - \\sqrt{b}) = a^2 - b$\n4. $(\\sqrt{a} + \\sqrt{b})^2 = a + 2\\sqrt{ab} + b$\n\n### Combining Rationals & Irrationals\n- Rational $\\pm$ Irrational = **Always Irrational**; Non-zero Rational $\\times$ Irrational = **Always Irrational**.\n- **Trap Alert:** Sum, difference, product, or quotient of **two irrationals** can be either rational or irrational (e.g., $(2 + \\sqrt{3}) + (2 - \\sqrt{3}) = 4$ is rational!).\n\n### Worked Example\n$$\\frac{1}{7 + 3\\sqrt{2}} = \\frac{7 - 3\\sqrt{2}}{7^2 - (3\\sqrt{2})^2} = \\frac{7 - 3\\sqrt{2}}{49 - 18} = \\frac{7 - 3\\sqrt{2}}{31}$$",
    "exam_tip_hi": "$(3\\sqrt{2})^2$ निकालते समय दोनों का वर्ग करें: $3^2 \\times (\\sqrt{2})^2 = 9 \\times 2 = 18$ (गलती से $3 \\times 2 = 6$ कभी न लिखें)!",
    "exam_tip_en": "When squaring $(3\\sqrt{2})^2$, square BOTH parts: $3^2 \\times (\\sqrt{2})^2 = 9 \\times 2 = 18$ (never $3 \\times 2 = 6$)!",
    "glossary_terms": [
      {
        "term_hi": "हर का परिमेयकरण (Rationalisation)",
        "term_en": "Rationalisation of Denominator",
        "pronunciation_hi": "हर का प-रि-मे-य-क-रण",
        "definition_hi": "किसी व्यंजक के अपरिमेय हर को उपयुक्त परिमेयकारी गुणक से अंश व हर में गुणा करके परिमेय संख्या में बदलने की प्रक्रिया।",
        "definition_en": "The process of converting an irrational denominator into a rational number by multiplying top and bottom by a rationalising factor."
      },
      {
        "term_hi": "परिमेयकारी गुणक (Rationalising Factor)",
        "term_en": "Rationalising Factor (Conjugate)",
        "pronunciation_hi": "प-रि-मे-य-का-री गु-णक",
        "definition_hi": "वह व्यंजक जिससे किसी अपरिमेय व्यंजक में गुणा करने पर गुणनफल परिमेय बन जाए (जैसे $\\sqrt{a} + \\sqrt{b}$ का गुणक $\\sqrt{a} - \\sqrt{b}$)।",
        "definition_en": "An expression whose product with a given irrational expression is rational (e.g. $\\sqrt{a}-\\sqrt{b}$ for $\\sqrt{a}+\\sqrt{b}$)."
      }
    ],
    "quick_check": {
      "q_hi": "$(\\sqrt{5} + \\sqrt{2})^2$ का विस्तारित मान क्या होगा?",
      "q_en": "What is the expanded value of $(\\sqrt{5} + \\sqrt{2})^2$?",
      "answer_hi": "$5 + 2\\sqrt{10} + 2 = 7 + 2\\sqrt{10}$।",
      "answer_en": "$5 + 2\\sqrt{10} + 2 = 7 + 2\\sqrt{10}$."
    }
  },
  {
    "id": "math9-1-sec4",
    "order": 4,
    "heading_hi": "4. वास्तविक संख्याओं के घातांक नियम (Laws of Exponents)",
    "heading_en": "4. Laws of Exponents for Real Numbers",
    "analogy_hi": "यदि कोई कहे $2^{10}$ लिखिए, तो $2$ को दस बार गुणा लिखने के बजाय ऊपर छोटा-सा मुकुट $10$ बैठा देना ही **घातांक** है! और भिन्नात्मक घात $a^{1/n} = \\sqrt[n]{a}$ का सीधा अर्थ है \"$a$ का $n$वाँ मूल\" — जैसे $64^{1/3} = \\sqrt[3]{64} = 4$!",
    "analogy_en": "Exponents are mathematical shorthand for repeated multiplication, and fractional exponents like $a^{1/n} = \\sqrt[n]{a}$ simply mean the $n$th root — e.g. $64^{1/3} = 4$ because $4^3 = 64$!",
    "visual_diagram": {
      "type": "FORMULA_CARD",
      "title_hi": "घातांक के 6 महासूत्र (a > 0, b > 0; p, q परिमेय संख्याएँ)",
      "title_en": "6 Essential Laws of Exponents (a > 0, b > 0; p, q rational)",
      "formulas": [
        {
          "latex": "a^p \\cdot a^q = a^{p+q}",
          "meaning_hi": "समान आधार पर गुणा होने पर घातें जुड़ती हैं",
          "meaning_en": "Same base multiplied: add exponents",
          "example_hi": "2^(2/3) × 2^(1/3) = 2^1 = 2",
          "example_en": "2^(2/3) x 2^(1/3) = 2^1 = 2"
        },
        {
          "latex": "\\frac{a^p}{a^q} = a^{p-q}",
          "meaning_hi": "समान आधार पर भाग होने पर घातें घटती हैं",
          "meaning_en": "Same base divided: subtract exponents",
          "example_hi": "11^(1/2) / 11^(1/4) = 11^(1/4)",
          "example_en": "11^(1/2) / 11^(1/4) = 11^(1/4)"
        },
        {
          "latex": "(a^p)^q = a^{pq}",
          "meaning_hi": "घात के ऊपर घात होने पर घातों का गुणा होता है",
          "meaning_en": "Power of a power: multiply exponents",
          "example_hi": "(32)^(2/5) = (2^5)^(2/5) = 2^2 = 4",
          "example_en": "(32)^(2/5) = (2^5)^(2/5) = 2^2 = 4"
        },
        {
          "latex": "a^p \\cdot b^p = (ab)^p",
          "meaning_hi": "समान घात होने पर आधार आपस में गुणा हो जाते हैं",
          "meaning_en": "Same exponent: multiply the bases",
          "example_hi": "7^(1/2) × 8^(1/2) = 56^(1/2)",
          "example_en": "7^(1/2) x 8^(1/2) = 56^(1/2)"
        },
        {
          "latex": "a^{-n} = \\frac{1}{a^n}, \\qquad a^0 = 1",
          "meaning_hi": "ऋणात्मक घात व्युत्क्रम देती है; शून्य घात सदैव 1 होती है",
          "meaning_en": "Negative exponent gives reciprocal; zero power is 1",
          "example_hi": "125^(-1/3) = (5^3)^(-1/3) = 5^(-1) = 1/5",
          "example_en": "125^(-1/3) = (5^3)^(-1/3) = 5^(-1) = 1/5"
        }
      ]
    },
    "concept_md_hi": "### भिन्नात्मक घातांक ($a^{m/n}$) हल करने का 2-सेकंड मंत्र\nजब भी $16^{3/4}, 32^{2/5}, 125^{-1/3}$ जैसे प्रश्न आएँ, **आधार संख्या को अभाज्य घात रूप में तोड़ें** ताकि हर (denominator) कट जाए:\n1. $32^{2/5} = (2^5)^{2/5} = 2^{5 \\times \\frac{2}{5}} = 2^2 = 4$\n2. $16^{3/4} = (2^4)^{3/4} = 2^3 = 8$\n3. $125^{-1/3} = (5^3)^{-1/3} = 5^{-1} = \\frac{1}{5}$\n4. $\\left(\\frac{1}{3^3}\\right)^7 = (3^{-3})^7 = 3^{-21}$",
    "concept_md_en": "### 2-Second Trick for Fractional Exponents ($a^{m/n}$)\nAlways rewrite the base as a prime power matching the exponent denominator so the denominator cancels cleanly:\n1. $32^{2/5} = (2^5)^{2/5} = 2^2 = 4$\n2. $16^{3/4} = (2^4)^{3/4} = 2^3 = 8$\n3. $125^{-1/3} = (5^3)^{-1/3} = 5^{-1} = \\frac{1}{5}$",
    "exam_tip_hi": "याद रखें: $a^0 = 1$ (किसी भी शून्येतर संख्या की घात $0$ सदैव $1$ होती है — जैसे $(2026)^0 = 1$, कभी $0$ न लिखें!)।",
    "exam_tip_en": "Remember $a^0 = 1$ for any non-zero $a$ (e.g., $2026^0 = 1$, NEVER $0$!).",
    "glossary_terms": [
      {
        "term_hi": "आधार व घातांक (Base & Exponent)",
        "term_en": "Base and Exponent",
        "pronunciation_hi": "आ-धार व घा-तांक",
        "definition_hi": "$a^n$ में $a$ को आधार (Base) तथा $n$ को घातांक (Exponent) कहते हैं।",
        "definition_en": "In $a^n$, $a$ is the base and $n$ is the exponent (power)."
      },
      {
        "term_hi": "nवाँ मूल (nth Root)",
        "term_en": "nth Root",
        "pronunciation_hi": "एन-वाँ मूल",
        "definition_hi": "धनात्मक वास्तविक संख्या $a$ के लिए $a^{1/n} = \\sqrt[n]{a} = b$ यदि $b^n = a$ और $b > 0$।",
        "definition_en": "For real $a > 0$, $a^{1/n} = \\sqrt[n]{a} = b$ means $b^n = a$ with $b > 0$."
      }
    ],
    "quick_check": {
      "q_hi": "$9^{3/2}$ का मान ज्ञात करें।",
      "q_en": "Evaluate $9^{3/2}$.",
      "answer_hi": "$(3^2)^{3/2} = 3^3 = 27$।",
      "answer_en": "$(3^2)^{3/2} = 3^3 = 27$."
    }
  },
  {
    "id": "math9-1-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (NCERT/SCERT बिहार) के संपूर्ण अभ्यास हल एवं मुख्य उदाहरण (Ex 1.1–1.6)",
    "heading_en": "5. Complete NCERT / SCERT Bihar Textbook Exercises & Solved Examples (Ex 1.1–1.6)",
    "analogy_hi": "बिहार बोर्ड की कक्षा 9 वार्षिक परीक्षा में $90\\%$ से अधिक प्रश्न सीधे NCERT/SCERT की प्रश्नावली 1.1 से 1.6 के चुनिंदा प्रश्नों पर आधारित होते हैं — नीचे हर प्रश्नावली के प्रमुख हल एक साथ दिए गए हैं!",
    "analogy_en": "Over $90\\%$ of BSEB Class 9 Annual Exam problems come directly from NCERT/SCERT Exercises 1.1–1.6 — here is your complete solved master reference!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "NCERT/SCERT प्रश्नावली 1.1 से 1.6 — संपूर्ण अभ्यास हल कुंजी",
      "title_en": "NCERT/SCERT Exercises 1.1 to 1.6 — Complete Solution Key",
      "headers_hi": [
        "प्रश्नावली",
        "मुख्य पाठ्यपुस्तक प्रश्न",
        "विधि / सूत्र",
        "सटीक अंतिम उत्तर"
      ],
      "headers_en": [
        "Exercise",
        "Key Textbook Problem",
        "Method / Formula",
        "Exact Final Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "Ex 1.1 Q3",
            "3/5 और 4/5 के बीच 5 परिमेय संख्याएँ ज्ञात करें",
            "अंश-हर में (5+1)=6 से गुणा: 18/30 व 24/30",
            "19/30, 20/30, 21/30, 22/30, 23/30"
          ],
          "cells_en": [
            "Ex 1.1 Q3",
            "Find 5 rationals between 3/5 and 4/5",
            "Multiply top/bottom by 6: 18/30 & 24/30",
            "19/30, 20/30, 21/30, 22/30, 23/30"
          ]
        },
        {
          "cells_hi": [
            "Ex 1.2 Q3",
            "संख्या रेखा पर √5 कैसे निरूपित करें?",
            "समकोण त्रिभुज आधार 2, लंब 1 ⇒ कर्ण √5",
            "कर्ण की त्रिज्या से संख्या रेखा पर चाप"
          ],
          "cells_en": [
            "Ex 1.2 Q3",
            "Represent √5 on the number line",
            "Right triangle base 2, height 1 => hyp √5",
            "Compass arc of radius √5 on number line"
          ]
        },
        {
          "cells_hi": [
            "Ex 1.3 Q3(ii)",
            "0.4777... (0.4 बार 7) को p/q रूप में लिखें",
            "10x = 4.777..., 100x = 47.777... ⇒ 90x = 43",
            "43 / 90"
          ],
          "cells_en": [
            "Ex 1.3 Q3(ii)",
            "Express 0.4777... (bar on 7) in p/q form",
            "10x = 4.777..., 100x = 47.777... => 90x = 43",
            "43 / 90"
          ]
        },
        {
          "cells_hi": [
            "Ex 1.3 Q4",
            "0.99999... को p/q रूप में व्यक्त करें",
            "10x - x = 9 ⇒ 9x = 9",
            "1 (अंतर शून्य है!)"
          ],
          "cells_en": [
            "Ex 1.3 Q4",
            "Express 0.99999... in p/q form",
            "10x - x = 9 => 9x = 9",
            "1 (exact equality!)"
          ]
        },
        {
          "cells_hi": [
            "Ex 1.5 Q5(ii)",
            "1 / (√7 − √6) के हर का परिमेयकरण करें",
            "(√7 + √6) से अंश-हर में गुणा करें",
            "√7 + √6"
          ],
          "cells_en": [
            "Ex 1.5 Q5(ii)",
            "Rationalise 1 / (√7 - √6)",
            "Multiply top & bottom by (√7 + √6)",
            "√7 + √6"
          ]
        },
        {
          "cells_hi": [
            "Ex 1.5 Q5(iii)",
            "1 / (√5 + √2) के हर का परिमेयकरण करें",
            "(√5 − √2) से गुणा; हर = 5 − 2 = 3",
            "(√5 − √2) / 3"
          ],
          "cells_en": [
            "Ex 1.5 Q5(iii)",
            "Rationalise 1 / (√5 + √2)",
            "Multiply by (√5 - √2); denom = 5 - 2 = 3",
            "(√5 - √2) / 3"
          ]
        },
        {
          "cells_hi": [
            "Ex 1.6 Q2(iv)",
            "125^(-1/3) का मान ज्ञात करें",
            "(5^3)^(-1/3) = 5^(-1)",
            "1 / 5"
          ],
          "cells_en": [
            "Ex 1.6 Q2(iv)",
            "Evaluate 125^(-1/3)",
            "(5^3)^(-1/3) = 5^(-1)",
            "1 / 5"
          ]
        },
        {
          "cells_hi": [
            "Ex 1.6 Q3(i)",
            "2^(2/3) · 2^(1/5) को सरल करें",
            "a^p · a^q = a^(p+q); 2/3 + 1/5 = 13/15",
            "2^(13/15)"
          ],
          "cells_en": [
            "Ex 1.6 Q3(i)",
            "Simplify 2^(2/3) · 2^(1/5)",
            "a^p · a^q = a^(p+q); 2/3 + 1/5 = 13/15",
            "2^(13/15)"
          ]
        }
      ]
    },
    "concept_md_hi": "### पाठ्यपुस्तक के 2 उच्च-अंक हल उदाहरण\n**उदाहरण 1 (Ex 1.3 Q3):** $0.0\\overline{01}$ को $\\frac{p}{q}$ रूप में व्यक्त करें:\n- मान लें $x = 0.001001001\\dots$ (यहाँ $3$ अंक दोहराते हैं, अतः $1000$ से गुणा करें)\n- $1000x = 1.001001\\dots$\n- घटाने पर: $999x = 1 \\implies x = \\frac{1}{999}$।\n\n**उदाहरण 2 (Ex 1.5 Q2):** $(5 + \\sqrt{7})(2 + \\sqrt{5})$ को सरल करें:\n$$= 5(2 + \\sqrt{5}) + \\sqrt{7}(2 + \\sqrt{5}) = 10 + 5\\sqrt{5} + 2\\sqrt{7} + \\sqrt{35}$$",
    "concept_md_en": "### 2 High-Yield Textbook Worked Solutions\n**Example 1 (Ex 1.3 Q3):** Express $0.\\overline{001}$ in $\\frac{p}{q}$ form:\n- Let $x = 0.001001\\dots \\implies 1000x = 1.001001\\dots \\implies 999x = 1 \\implies x = \\frac{1}{999}$.\n\n**Example 2 (Ex 1.5 Q2):** Simplify $(5 + \\sqrt{7})(2 + \\sqrt{5})$:\n$$= 10 + 5\\sqrt{5} + 2\\sqrt{7} + \\sqrt{35}$$",
    "exam_tip_hi": "अभ्यास 1.3 का प्रश्न \"क्या $0.\\overline{9} = 1$?\" हर साल कक्षा 9 में पूछा जाता है — $9x = 9 \\implies x = 1$ दिखाकर स्पष्ट लिखें कि $0.\\overline{9}$ और $1$ के बीच कोई अंतर नहीं है!",
    "exam_tip_en": "Exercise 1.3 \"Show $0.\\overline{9} = 1$\" is a perennial Class 9 favourite — show $10x - x = 9 \\implies x = 1$ cleanly!",
    "glossary_terms": [
      {
        "term_hi": "आवर्ती खंड (Repeating Block)",
        "term_en": "Repeating Block (Period)",
        "pronunciation_hi": "आ-वर्-ती खंड",
        "definition_hi": "दशमलव प्रसार में वे अंक जिनके ऊपर रेखा (बार) लगी होती है और जो अनंत तक दोहराते हैं।",
        "definition_en": "The sequence of digits under the bar that repeats indefinitely in a recurring decimal."
      },
      {
        "term_hi": "वास्तविक संख्या रेखा",
        "term_en": "Real Number Line",
        "pronunciation_hi": "वास-त-विक सं-ख्या रे-खा",
        "definition_hi": "वह रेखा जिसका प्रत्येक बिंदु एक अद्वितीय वास्तविक संख्या को दर्शाता है।",
        "definition_en": "A line on which every point corresponds to a unique real number and vice versa."
      }
    ],
    "quick_check": {
      "q_hi": "$\\frac{1}{\\sqrt{7} - 2}$ का परिमेयकृत रूप क्या होगा?",
      "q_en": "What is the rationalised form of $\\frac{1}{\\sqrt{7} - 2}$?",
      "answer_hi": "$\\frac{\\sqrt{7} + 2}{7 - 4} = \\frac{\\sqrt{7} + 2}{3}$।",
      "answer_en": "$\\frac{\\sqrt{7} + 2}{7 - 4} = \\frac{\\sqrt{7} + 2}{3}$."
    }
  },
  {
    "id": "math9-1-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड कक्षा 9 वार्षिक परीक्षा प्रश्न बैंक एवं मॉडल प्रश्नोत्तर",
    "heading_en": "6. Bihar Board Class 9 Annual Exam Question Bank & Model Q&A",
    "analogy_hi": "कक्षा 9 की वार्षिक परीक्षा का यही अध्याय कक्षा 10 बोर्ड के \"वास्तविक संख्याएँ\" अध्याय की नींव है — यहाँ से $8$–$10$ अंक के सीधे प्रश्न आते हैं जिनमें $100\\%$ स्कोर करना बेहद आसान है!",
    "analogy_en": "This chapter builds the direct foundation for Class 10 Board Real Numbers — scoring $100\\%$ on these 8–10 marks in Class 9 guarantees confidence for Matric!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB कक्षा 9 वार्षिक परीक्षा — संख्या पद्धति मॉडल प्रश्न बैंक",
      "title_en": "BSEB Class 9 Annual Exam — Number Systems Model Question Bank",
      "headers_hi": [
        "श्रेणी",
        "संभावित परीक्षा प्रश्न",
        "अंक",
        "तुरंत जाँच कुंजी"
      ],
      "headers_en": [
        "Category",
        "High-Yield Exam Question",
        "Marks",
        "Instant Answer Key"
      ],
      "rows": [
        {
          "cells_hi": [
            "OMR 1",
            "निम्न में कौन अपरिमेय है: √4, √9, √2, 0.5?",
            "1M",
            "√2 (अपूर्ण वर्ग का वर्गमूल)"
          ],
          "cells_en": [
            "OMR 1",
            "Which is irrational: √4, √9, √2, 0.5?",
            "1M",
            "√2 (root of non-square)"
          ]
        },
        {
          "cells_hi": [
            "OMR 2",
            "(3 + √3)(3 − √3) का मान क्या होगा?",
            "1M",
            "9 − 3 = 6 (परिमेय)"
          ],
          "cells_en": [
            "OMR 2",
            "Value of (3 + √3)(3 - √3)?",
            "1M",
            "9 - 3 = 6 (rational)"
          ]
        },
        {
          "cells_hi": [
            "OMR 3",
            "16^(3/4) का मान क्या होगा?",
            "1M",
            "(2^4)^(3/4) = 2^3 = 8"
          ],
          "cells_en": [
            "OMR 3",
            "Value of 16^(3/4)?",
            "1M",
            "(2^4)^(3/4) = 2^3 = 8"
          ]
        },
        {
          "cells_hi": [
            "लघु (2M)",
            "0.4777... को p/q रूप में व्यक्त करें।",
            "2M",
            "x = 43 / 90"
          ],
          "cells_en": [
            "Short (2M)",
            "Express 0.4777... in p/q form.",
            "2M",
            "x = 43 / 90"
          ]
        },
        {
          "cells_hi": [
            "दीर्घ (5M)",
            "यदि (5+√3)/(7−4√3) = a + b√3 हो, तो a, b ज्ञात करें।",
            "5M",
            "a = 47, b = 27"
          ],
          "cells_en": [
            "Long (5M)",
            "If (5+√3)/(7-4√3) = a + b√3, find a and b.",
            "5M",
            "a = 47, b = 27"
          ]
        }
      ]
    },
    "concept_md_hi": "### वार्षिक परीक्षा में पूरे अंक लाने के 3 टिप्स\n1. **हर के परिमेयकरण** में हमेशा सर्वसमिका $(a+b)(a-b)=a^2-b^2$ को कोष्ठक में कारण सहित लिखें।\n2. **$x + \\frac{1}{x}$ वाले सुपर-प्रश्न:** यदि $x = 3 + 2\\sqrt{2}$ हो, तो चूँकि $3^2 - (2\\sqrt{2})^2 = 9 - 8 = 1$, इसलिए सीधे $\\frac{1}{x} = 3 - 2\\sqrt{2}$ और $x + \\frac{1}{x} = 6$!\n3. **घातांक** प्रश्नों में ऋणात्मक घात को अंत में धनात्मक भिन्न $\\frac{1}{a^n}$ में बदलकर उत्तर लिखें।",
    "concept_md_en": "### 3 Pro Tips for Full Marks in the Annual Exam\n1. Always cite $(a+b)(a-b)=a^2-b^2$ beside rationalisation steps.\n2. **Instant $x + \\frac{1}{x}$ Trick:** When $x = 3 + 2\\sqrt{2}$, notice $3^2 - (2\\sqrt{2})^2 = 9 - 8 = 1$, so $\\frac{1}{x} = 3 - 2\\sqrt{2}$ immediately and $x + \\frac{1}{x} = 6$!\n3. Convert final negative exponents cleanly into positive fractions.",
    "exam_tip_hi": "यदि $a^2 - b = 1$ हो, तो $\\frac{1}{a + \\sqrt{b}} = a - \\sqrt{b}$ सीधे प्राप्त होता है — जैसे $\\frac{1}{2 + \\sqrt{3}} = 2 - \\sqrt{3}$ और $\\frac{1}{\\sqrt{7} - \\sqrt{6}} = \\sqrt{7} + \\sqrt{6}$!",
    "exam_tip_en": "Whenever $a^2 - b = 1$, $\\frac{1}{a + \\sqrt{b}} = a - \\sqrt{b}$ instantly — e.g., $\\frac{1}{2 + \\sqrt{3}} = 2 - \\sqrt{3}$!",
    "glossary_terms": [
      {
        "term_hi": "संयुग्मी युग्म (Conjugate Pair)",
        "term_en": "Conjugate Pair",
        "pronunciation_hi": "सं-युग-मी युग्म",
        "definition_hi": "$a + \\sqrt{b}$ और $a - \\sqrt{b}$ जैसे युग्म जिनका योग तथा गुणनफल दोनों परिमेय होते हैं।",
        "definition_en": "Pairs like $a + \\sqrt{b}$ and $a - \\sqrt{b}$ whose sum and product are both rational."
      },
      {
        "term_hi": "पूर्ण वर्ग (Perfect Square)",
        "term_en": "Perfect Square",
        "pronunciation_hi": "पूर्ण वर्ग",
        "definition_hi": "वह पूर्णांक जो किसी पूर्णांक का वर्ग हो ($1, 4, 9, 16, 25, \\dots$); इनका वर्गमूल परिमेय होता है।",
        "definition_en": "An integer that is the square of an integer ($1, 4, 9, 16, \\dots$); its square root is rational."
      }
    ],
    "quick_check": {
      "q_hi": "यदि $x = 2 + \\sqrt{3}$ हो, तो $x + \\frac{1}{x}$ का मान क्या होगा?",
      "q_en": "If $x = 2 + \\sqrt{3}$, what is $x + \\frac{1}{x}$?",
      "answer_hi": "$\\frac{1}{x} = 2 - \\sqrt{3}$, अतः $x + \\frac{1}{x} = (2 + \\sqrt{3}) + (2 - \\sqrt{3}) = 4$।",
      "answer_en": "$\\frac{1}{x} = 2 - \\sqrt{3}$, so $x + \\frac{1}{x} = 4$."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [
    {
      "latex": "(\\sqrt{a} + \\sqrt{b})(\\sqrt{a} - \\sqrt{b}) = a - b",
      "label_hi": "हर के परिमेयकरण की मुख्य सर्वसमिका",
      "label_en": "Core Rationalisation Identity",
      "when_to_use_hi": "द्विपदी अपरिमेय हर का परिमेयकरण करने में",
      "when_to_use_en": "Rationalising binomial radical denominators"
    },
    {
      "latex": "a^p \\cdot a^q = a^{p+q}, \\qquad \\frac{a^p}{a^q} = a^{p-q}",
      "label_hi": "समान आधार के घातांक नियम",
      "label_en": "Product & Quotient Laws of Exponents",
      "when_to_use_hi": "समान आधार वाली संख्याओं के गुणा व भाग में",
      "when_to_use_en": "Multiplying or dividing powers with the same base"
    },
    {
      "latex": "(a^p)^q = a^{pq}, \\qquad a^{p/q} = (\\sqrt[q]{a})^p",
      "label_hi": "घात की घात एवं भिन्नात्मक घातांक",
      "label_en": "Power of a Power & Rational Exponents",
      "when_to_use_hi": "32^(2/5), 16^(3/4) जैसे भिन्नात्मक घात हल करने में",
      "when_to_use_en": "Evaluating fractional powers like 32^(2/5) and 16^(3/4)"
    },
    {
      "latex": "a^{-n} = \\frac{1}{a^n}, \\qquad a^0 = 1 \\; (a \\neq 0)",
      "label_hi": "ऋणात्मक एवं शून्य घातांक नियम",
      "label_en": "Negative & Zero Exponent Laws",
      "when_to_use_hi": "ऋणात्मक घात (जैसे 125^(-1/3)) सरल करने में",
      "when_to_use_en": "Simplifying negative and zero exponents"
    }
  ],
  "key_dates_or_facts": [
    {
      "tag": "0 ∈ Q",
      "fact_hi": "शून्य (0) एक परिमेय संख्या है क्योंकि 0 = 0/1 (q = 1 ≠ 0)।",
      "fact_en": "Zero (0) is rational since 0 = 0/1 (q = 1 != 0)."
    },
    {
      "tag": "π vs 22/7",
      "fact_hi": "π एक अपरिमेय संख्या है जबकि 22/7 परिमेय संख्या है।",
      "fact_en": "pi is irrational whereas 22/7 is rational."
    },
    {
      "tag": "Density",
      "fact_hi": "किन्हीं दो भिन्न वास्तविक संख्याओं के बीच अनंत परिमेय व अपरिमेय संख्याएँ होती हैं।",
      "fact_en": "Between any two distinct real numbers lie infinitely many rationals and irrationals."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "√9 या √16 को करणी चिह्न देखकर अपरिमेय बता देना।",
      "mistake_en": "Calling √9 or √16 irrational merely because of the radical sign.",
      "fix_hi": "पहले वर्गमूल निकालें: √9 = 3 (परिमेय); केवल अपूर्ण वर्ग का मूल अपरिमेय होता है।",
      "fix_en": "Simplify first: √9 = 3 is rational; only roots of non-perfect squares are irrational."
    },
    {
      "mistake_hi": "0.4777... में 4 पर बार न होने पर भी 47/99 लिख देना।",
      "mistake_en": "Writing 0.4777... as 47/99 even though 4 does not repeat.",
      "fix_hi": "10x = 4.777... और 100x = 47.777... घटाकर 90x = 43 ⇒ 43/90 निकालें।",
      "fix_en": "Compute 100x - 10x = 47.77... - 4.77... = 43 => x = 43/90."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "परिमेय-अपरिमेय पहचान व दो संख्याओं के बीच परिमेय निकालना",
      "topic_en": "Rational/Irrational Identification & Density",
      "years": [
        "Model 2023",
        "Model 2024",
        "Model 2025"
      ],
      "expected_marks": 2
    },
    {
      "topic_hi": "आवर्ती दशमलव का p/q रूपांतरण व हर का परिमेयकरण",
      "topic_en": "Recurring Decimal to p/q & Rationalisation",
      "years": [
        "Model 2023",
        "Model 2024",
        "Model 2025"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "भिन्नात्मक घातांक नियम (Ex 1.6)",
      "topic_en": "Fractional Laws of Exponents (Ex 1.6)",
      "years": [
        "Model 2024",
        "Model 2025"
      ],
      "expected_marks": 3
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
  'bseb-9-math-ch1',
  3,
  'छात्र परिमेय व अपरिमेय संख्याओं में अंतर कर सकेंगे, संख्या रेखा पर √2 व √5 दर्शा सकेंगे, आवर्ती दशमलव को p/q में बदल सकेंगे तथा हर का परिमेयकरण व घातांक नियम लागू कर सकेंगे।',
  'Students will classify rational and irrational numbers, locate √2 and √5 geometrically, convert recurring decimals to p/q, rationalise denominators, and apply real exponent laws.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "संख्या परिवार (N, W, Z, Q, I, R) एवं संख्या रेखा पर √2, √5",
    "phase_en": "Number Hierarchy & Locating √2, √5 via Pythagoras",
    "teacher_action_hi": "ब्लैकबोर्ड पर संकेंद्रित बॉक्स बनाकर N ⊂ W ⊂ Z ⊂ Q समझाएँ; फिर चाक व धागे (कम्पास) से 1-1 और 2-1 समकोण त्रिभुज बनाकर संख्या रेखा पर √2 व √5 का चाप काटकर दिखाएँ।",
    "teacher_action_en": "Draw nested boxes for N ⊂ W ⊂ Z ⊂ Q on the blackboard; use chalk and string as a compass to construct √2 and √5 on the number line.",
    "student_check_hi": "पूछें: 3/5 और 4/5 के बीच 4 परिमेय संख्याएँ तथा √5 के लिए आधार व लंब क्या होंगे?",
    "student_check_en": "Check: Find 4 rationals between 3/5 and 4/5, and state base/height for √5."
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "दशमलव प्रसार, आवर्ती दशमलव से p/q रूपांतरण व हर का परिमेयकरण",
    "phase_en": "Decimal Expansions, Recurring p/q & Rationalisation",
    "teacher_action_hi": "1/3, 7/8 और √2 के दशमलव की तुलना करें; x = 0.666... और x = 0.4777... को 10x, 100x विधि से हल करें तथा संयुग्मी द्वारा परिमेयकरण समझाएँ।",
    "teacher_action_en": "Compare decimal types; solve x = 0.666... and x = 0.4777... via 10x/100x subtraction, then demonstrate conjugate rationalisation.",
    "student_check_hi": "बोर्ड पर छात्र से 1/(√5 − √2) का परिमेयकरण करवाएँ।",
    "student_check_en": "Invite a student to rationalise 1/(√5 - √2) on the board."
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "वास्तविक संख्याओं के घातांक नियम (Ex 1.6) व मिश्रित अभ्यास",
    "phase_en": "Laws of Exponents for Real Numbers & Drill",
    "teacher_action_hi": "पाँचों घातांक नियम लिखकर 64^(1/2), 32^(2/5), 125^(-1/3) को अभाज्य घात तोड़कर हल कराएँ और 5-प्रश्न त्वरित मौखिक क्विज़ लें।",
    "teacher_action_en": "List the 5 exponent laws, solve 64^(1/2), 32^(2/5), 125^(-1/3) by prime-base rewriting, and run a 5-question oral rapid fire.",
    "student_check_hi": "पूछें: 16^(3/4) और (2026)^0 का मान क्या होगा?",
    "student_check_en": "Ask: Evaluate 16^(3/4) and (2026)^0."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड कुंजी (संख्या पद्धति)",
    "heading_en": "Blackboard Key (Number Systems)",
    "points_hi": [
      "N ⊂ W ⊂ Z ⊂ Q; वास्तविक संख्याएँ R = Q ∪ अपरिमेय (I)",
      "सांत व असांत आवर्ती = परिमेय | असांत अनावर्ती = अपरिमेय",
      "परिमेयकरण: 1/(√a − √b) × (√a + √b)/(√a + √b) = (√a + √b)/(a − b)",
      "घातांक: a^p · a^q = a^(p+q) | (a^p)^q = a^(pq) | a^(−n) = 1/a^n | a^0 = 1"
    ],
    "points_en": [
      "N ⊂ W ⊂ Z ⊂ Q; Real Numbers R = Q ∪ Irrationals (I)",
      "Terminating & Recurring = Rational | Non-terminating Non-recurring = Irrational",
      "Rationalisation: 1/(√a - √b) = (√a + √b)/(a - b)",
      "Exponents: a^p · a^q = a^(p+q) | (a^p)^q = a^(pq) | a^(-n) = 1/a^n | a^0 = 1"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "परिमेय बनाम अपरिमेय कार्ड दौड़ (Number Card Sort)",
    "title_en": "Rational vs Irrational Card Sort",
    "materials_hi": "कॉपी के कटे हुए 12 कागज के स्लिप व चाक",
    "materials_en": "12 paper slips and chalk",
    "steps_hi": "स्लिप पर 0, √4, √5, π, 22/7, 0.333..., 0.10110..., (2+√3)(2−√3) लिखकर जोड़ों में बाँटें; प्रत्येक जोड़ा ब्लैकबोर्ड के \"परिमेय\" या \"अपरिमेय\" स्तंभ में सही तर्क सहित लिखेगा।",
    "steps_en": "Distribute slips with 0, √4, √5, π, 22/7, 0.333..., 0.10110..., (2+√3)(2-√3); pairs classify each into Rational/Irrational columns with justification."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "3 और 4 के बीच 6 परिमेय संख्याएँ लिखें तथा 64^(1/2), 32^(1/5), 125^(1/3) का मान निकालें।",
    "task_en": "Find 6 rationals between 3 and 4, and evaluate 64^(1/2), 32^(1/5), 125^(1/3)."
  },
  {
    "level": "BOARD",
    "task_hi": "0.4777... को p/q रूप में लिखें तथा 1/(√7 − √6) और 1/(√5 + √2) के हर का परिमेयकरण करें।",
    "task_en": "Express 0.4777... as p/q and rationalise 1/(√7 - √6) and 1/(√5 + √2)."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "यदि (5 + √3)/(7 − 4√3) = a + b√3 हो, तो परिमेय संख्याएँ a और b ज्ञात करें।",
    "task_en": "If (5 + √3)/(7 - 4√3) = a + b√3, find rational numbers a and b."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र मानते हैं कि दो अपरिमेय संख्याओं का गुणनफल हमेशा अपरिमेय होता है।",
    "misconception_en": "Students believe the product of two irrational numbers is always irrational.",
    "correction_hi": "उदाहरण √2 × √2 = 2 और (√3 + 1)(√3 − 1) = 2 दिखाकर स्पष्ट करें कि परिणाम परिमेय भी हो सकता है।",
    "correction_en": "Show √2 x √2 = 2 and (√3 + 1)(√3 - 1) = 2 to prove the product can be rational."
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
    '10000027-0001-4000-8000-000000000001', 'bseb-9-math', 'bseb-9-math-ch1', 'Decimal Expansion Types', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Class 9',
    'दशमलव प्रसार देखकर परिमेय और अपरिमेय संख्या की पहचान कैसे करें?',
    'How do you distinguish rational and irrational numbers from their decimal expansions?',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "परिमेय (Q) और अपरिमेय (I) संख्याओं के दशमलव प्रसार में क्या अंतर है?",
  "front_en": "What is the difference between decimal expansions of Rational (Q) and Irrational (I) numbers?",
  "back_hi": "परिमेय (Q): सांत (Terminating) या असांत आवर्ती (Recurring)। अपरिमेय (I): असांत अनावर्ती (Non-terminating Non-recurring), जैसे √2, π।",
  "back_en": "Rational (Q): Terminating or Non-terminating Recurring. Irrational (I): Non-terminating Non-recurring, e.g. sqrt(2), pi.",
  "mnemonic_hi": "रुक जाए या दोहराए → परिमेय! न रुके न दोहराए → अपरिमेय!",
  "mnemonic_en": "Stops or repeats -> Rational! Never stops & never repeats -> Irrational!",
  "formula_latex": "\\mathbb{R} = \\mathbb{Q} \\cup \\mathbb{I}, \\quad \\mathbb{Q} \\cap \\mathbb{I} = \\emptyset"
}$json$::jsonb,
    true
  ),
  (
    '10000027-0001-4000-8000-000000000002', 'bseb-9-math', 'bseb-9-math-ch1', 'Rationalisation & Exponents', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Class 9',
    'हर के परिमेयकरण की मुख्य सर्वसमिका और ऋणात्मक घातांक नियम क्या हैं?',
    'State the core rationalisation identity and negative exponent rule.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "1/(√a − √b) का परिमेयकारी गुणक और a^(−n) का मान लिखें।",
  "front_en": "Write the rationalising factor of 1/(sqrt(a) - sqrt(b)) and the value of a^(-n).",
  "back_hi": "परिमेयकारी गुणक = (√a + √b) क्योंकि (√a − √b)(√a + √b) = a − b। तथा a^(−n) = 1 / a^n।",
  "back_en": "Rationalising factor is (sqrt(a) + sqrt(b)) since (sqrt(a) - sqrt(b))(sqrt(a) + sqrt(b)) = a - b; and a^(-n) = 1 / a^n.",
  "mnemonic_hi": "बीच का चिह्न पलटो, वर्गों का अंतर पाओ!",
  "mnemonic_en": "Flip the middle sign to get the difference of squares!",
  "formula_latex": "\\frac{1}{\\sqrt{a} - \\sqrt{b}} = \\frac{\\sqrt{a} + \\sqrt{b}}{a - b}, \\quad a^{-n} = \\frac{1}{a^n}"
}$json$::jsonb,
    true
  ),
  (
    '10000027-0001-4000-8000-000000000003', 'bseb-9-math', 'bseb-9-math-ch1', 'Number Systems Match', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB Class 9',
    'प्रत्येक व्यंजक को उसके सटीक सरल मान से मिलाएँ:',
    'Match each number expression with its exact simplified value:',
    NULL, NULL,
    'घातांक नियम और आवर्ती दशमलव नियम लगाएँ।', 'Apply exponent laws and recurring decimal conversion.',
    '64^(1/2) = 8, 125^(-1/3) = 1/5, 0.333... = 1/3 तथा (√5 − √2)(√5 + √2) = 5 − 2 = 3।', '64^(1/2) = 8, 125^(-1/3) = 1/5, 0.333... = 1/3, and (√5 - √2)(√5 + √2) = 3.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "प्रत्येक व्यंजक को सही मान से जोड़ें",
  "instruction_en": "Match each expression to its simplified value",
  "pairs": [
    {
      "id": "ns-m1",
      "left_hi": "64^(1/2)",
      "left_en": "64^(1/2)",
      "right_hi": "8",
      "right_en": "8"
    },
    {
      "id": "ns-m2",
      "left_hi": "125^(−1/3)",
      "left_en": "125^(-1/3)",
      "right_hi": "1 / 5",
      "right_en": "1 / 5"
    },
    {
      "id": "ns-m3",
      "left_hi": "0.3333... (0.3 बार)",
      "left_en": "0.3333... (0.3 bar)",
      "right_hi": "1 / 3",
      "right_en": "1 / 3"
    },
    {
      "id": "ns-m4",
      "left_hi": "(√5 − √2)(√5 + √2)",
      "left_en": "(√5 - √2)(√5 + √2)",
      "right_hi": "3",
      "right_en": "3"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000027-0001-4000-8000-000000000004', 'bseb-9-math', 'bseb-9-math-ch1', 'Number Line Construction of sqrt(5)', 'PRACTICE', 'DIAGRAM_LABEL', 'BOARD', 'BSEB Class 9',
    'संख्या रेखा पर $\sqrt{5}$ के निर्माण चित्र में बिंदु (1), (2) और (3) के सही मान चुनें:',
    'Identify the values at labels (1), (2), and (3) in the number line construction of $\sqrt{5}$:',
    NULL, NULL,
    'आधार $OC = 2$ इकाई, लंब $CD = 1$ इकाई $\implies$ कर्ण $OD = \sqrt{2^2 + 1^2} = \sqrt{5}$।', 'Base $OC = 2$, perpendicular $CD = 1 \implies$ hypotenuse $OD = \sqrt{2^2 + 1^2} = \sqrt{5}$.',
    'पाइथागोरस प्रमेय से आधार $2$, लंब $1$ और कर्ण $\sqrt{5}$ मिलता है, जिसका चाप संख्या रेखा पर $\sqrt{5}$ दर्शाता है।', 'By Pythagoras, base $2$ and height $1$ yield hypotenuse $\sqrt{5}$, swung onto the number line.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "DIAGRAM_LABEL",
  "instruction_hi": "आकृति में (1), (2) और (3) के सटीक मान पहचानें",
  "instruction_en": "Select the correct values for (1), (2), and (3)",
  "diagram": {
    "type": "SVG_DIAGRAM",
    "title_hi": "संख्या रेखा पर √5 का पाइथागोरस निर्माण",
    "title_en": "Pythagorean Construction of √5 on Number Line",
    "caption_hi": "आधार (1), लंब (2) तथा कर्ण (3) के सही मान चुनें।",
    "caption_en": "Identify base (1), height (2), and hypotenuse (3).",
    "viewBox": "0 0 560 230",
    "elements": [
      {
        "kind": "arrow",
        "x1": 40,
        "y1": 185,
        "x2": 520,
        "y2": 185,
        "stroke": "#0F172A",
        "strokeWidth": 2.2
      },
      {
        "kind": "polygon",
        "points": "100,185 340,185 340,65",
        "fill": "#ECFDF5",
        "stroke": "#059669",
        "strokeWidth": 2.2
      },
      {
        "kind": "label",
        "x": 100,
        "y": 208,
        "text_hi": "O (0)",
        "text_en": "O (0)",
        "fill": "#0F172A",
        "fontSize": 13,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "label",
        "x": 340,
        "y": 208,
        "text_hi": "C (2)",
        "text_en": "C (2)",
        "fill": "#0F172A",
        "fontSize": 13,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "label",
        "x": 340,
        "y": 52,
        "text_hi": "D",
        "text_en": "D",
        "fill": "#047857",
        "fontSize": 13,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "path",
        "d": "M 340 65 A 268 268 0 0 1 368 185",
        "fill": "none",
        "stroke": "#DC2626",
        "strokeWidth": 2,
        "dashed": true
      },
      {
        "kind": "circle",
        "cx": 220,
        "cy": 168,
        "r": 16,
        "fill": "#EFF6FF",
        "stroke": "#1E3A8A",
        "strokeWidth": 1.8
      },
      {
        "kind": "label",
        "x": 220,
        "y": 173,
        "text_hi": "(1)",
        "text_en": "(1)",
        "fill": "#1E3A8A",
        "fontSize": 13,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "circle",
        "cx": 368,
        "cy": 125,
        "r": 16,
        "fill": "#FFFBEB",
        "stroke": "#D97706",
        "strokeWidth": 1.8
      },
      {
        "kind": "label",
        "x": 368,
        "y": 130,
        "text_hi": "(2)",
        "text_en": "(2)",
        "fill": "#B45309",
        "fontSize": 13,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "circle",
        "cx": 205,
        "cy": 108,
        "r": 16,
        "fill": "#FEF2F2",
        "stroke": "#DC2626",
        "strokeWidth": 1.8
      },
      {
        "kind": "label",
        "x": 205,
        "y": 113,
        "text_hi": "(3)",
        "text_en": "(3)",
        "fill": "#B91C1C",
        "fontSize": 13,
        "anchor": "middle",
        "bold": true
      }
    ]
  },
  "hotspots": [
    {
      "id": "ns-h1",
      "x": 220,
      "y": 168,
      "label_code": "1",
      "answer_hi": "आधार = 2 इकाई",
      "answer_en": "Base = 2 units",
      "options_hi": [
        "आधार = 2 इकाई",
        "लंब = 1 इकाई",
        "कर्ण = √5"
      ],
      "options_en": [
        "Base = 2 units",
        "Height = 1 unit",
        "Hypotenuse = √5"
      ]
    },
    {
      "id": "ns-h2",
      "x": 368,
      "y": 125,
      "label_code": "2",
      "answer_hi": "लंब = 1 इकाई",
      "answer_en": "Height = 1 unit",
      "options_hi": [
        "आधार = 2 इकाई",
        "लंब = 1 इकाई",
        "कर्ण = √5"
      ],
      "options_en": [
        "Base = 2 units",
        "Height = 1 unit",
        "Hypotenuse = √5"
      ]
    },
    {
      "id": "ns-h3",
      "x": 205,
      "y": 108,
      "label_code": "3",
      "answer_hi": "कर्ण = √5",
      "answer_en": "Hypotenuse = √5",
      "options_hi": [
        "आधार = 2 इकाई",
        "लंब = 1 इकाई",
        "कर्ण = √5"
      ],
      "options_en": [
        "Base = 2 units",
        "Height = 1 unit",
        "Hypotenuse = √5"
      ]
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000027-0001-4000-8000-000000000005', 'bseb-9-math', 'bseb-9-math-ch1', 'Rationalisation Identity', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB Class 9',
    'हर के परिमेयकरण की मुख्य सर्वसमिका को सही क्रम में व्यवस्थित करें:',
    'Arrange the tokens in exact order to build the core rationalisation identity:',
    NULL, NULL,
    '(√a + √b) गुणा (√a − √b) बराबर a − b।', '(√a + √b) times (√a - √b) equals a - b.',
    'सही सर्वसमिका: (√a + √b) × (√a − √b) = a − b।', 'Exact identity: (√a + √b) × (√a − √b) = a − b.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "सही टोकन क्रम में लगाकर परिमेयकरण सर्वसमिका बनाएँ",
  "prompt_en": "Order the tokens to form the rationalisation identity",
  "grammar_formula": "(√a + √b) × (√a − √b) = a − b",
  "tokens": [
    "(√a + √b)",
    "×",
    "(√a − √b)",
    "=",
    "a",
    "−",
    "b"
  ],
  "distractors": [
    "a + b",
    "√ab",
    "a²"
  ],
  "correct_sentence": "(√a + √b) × (√a − √b) = a − b",
  "pronunciation_hi": "रूट ए प्-लस रूट बी गु-णा रूट ए मा-इ-नस रूट बी ब-रा-बर ए मा-इ-नस बी"
}$json$::jsonb,
    true
  ),
  (
    '10000027-0001-4000-8000-000000000006', 'bseb-9-math', 'bseb-9-math-ch1', 'Practical Rationalisation Lab', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB Class 9',
    'गया के एक विद्यालय की गणित प्रयोगशाला में छात्र को व्यंजक $\frac{1}{\sqrt{7} - \sqrt{5}}$ का मान दशमलव में निकालना है। गणना आसान करने के लिए पहला सही परिमेयकरण चरण क्या होगा?',
    'In a Gaya school math lab, a student wants to simplify $\frac{1}{\sqrt{7} - \sqrt{5}}$ before estimating its decimal value. Choose the right rationalisation step:',
    NULL, NULL,
    'हर $\sqrt{7} - \sqrt{5}$ का संयुग्मी $\sqrt{7} + \sqrt{5}$ है और $7 - 5 = 2$।', 'The conjugate of $\sqrt{7} - \sqrt{5}$ is $\sqrt{7} + \sqrt{5}$, and $7 - 5 = 2$.',
    'अंश व हर में $(\sqrt{7} + \sqrt{5})$ से गुणा करने पर $\frac{\sqrt{7} + \sqrt{5}}{7 - 5} = \frac{\sqrt{7} + \sqrt{5}}{2}$ प्राप्त होता है।', 'Multiplying top and bottom by $(\sqrt{7} + \sqrt{5})$ yields $\frac{\sqrt{7} + \sqrt{5}}{7 - 5} = \frac{\sqrt{7} + \sqrt{5}}{2}$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "PICTURE_GRAMMAR",
  "scene_title_hi": "गणित प्रयोगशाला: हर का परिमेयकरण",
  "scene_title_en": "Math Lab: Denominator Rationalisation",
  "prompt_hi": "1 / (√7 − √5) का सही परिमेयकृत रूप चुनें:",
  "prompt_en": "Choose the exact rationalised form of 1 / (√7 - √5):",
  "choices": [
    {
      "id": "c1",
      "icon": "Sigma",
      "label_hi": "(√7 + √5) / 2",
      "label_en": "(√7 + √5) / 2"
    },
    {
      "id": "c2",
      "icon": "FileText",
      "label_hi": "(√7 − √5) / 2",
      "label_en": "(√7 - √5) / 2"
    },
    {
      "id": "c3",
      "icon": "PenTool",
      "label_hi": "(√7 + √5) / 12",
      "label_en": "(√7 + √5) / 12"
    },
    {
      "id": "c4",
      "icon": "Search",
      "label_hi": "√7 + √5",
      "label_en": "√7 + √5"
    }
  ],
  "correct_choice_id": "c1"
}$json$::jsonb,
    true
  ),
  (
    '10000027-0001-4000-8000-000000000007', 'bseb-9-math', 'bseb-9-math-ch1', 'Irrational Identification', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'निम्नलिखित में से कौन एक **अपरिमेय संख्या** है?',
    'Which of the following is an **irrational number**?',
    $json$[{"key":"A","text_hi":"$\\sqrt{2}$","text_en":"$\\sqrt{2}$"},{"key":"B","text_hi":"$\\sqrt{4}$","text_en":"$\\sqrt{4}$"},{"key":"C","text_hi":"$0.25$","text_en":"$0.25$"},{"key":"D","text_hi":"$\\frac{22}{7}$","text_en":"$\\frac{22}{7}$"}]$json$::jsonb, 'A',
    '$\sqrt{4} = 2$, $0.25 = \frac{1}{4}$ और $\frac{22}{7}$ सभी परिमेय हैं।', '$\sqrt{4} = 2$, $0.25 = \frac{1}{4}$, and $\frac{22}{7}$ are all rational.',
    '$2$ पूर्ण वर्ग नहीं है, अतः $\sqrt{2}$ का दशमलव प्रसार असांत अनावर्ती है और यह अपरिमेय है।', 'Since $2$ is not a perfect square, $\sqrt{2}$ is irrational.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0001-4000-8000-000000000008', 'bseb-9-math', 'bseb-9-math-ch1', 'Density of Rationals', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'दो परिमेय संख्याओं $1$ और $2$ के बीच कितनी परिमेय संख्याएँ होती हैं?',
    'How many rational numbers lie between $1$ and $2$?',
    $json$[{"key":"A","text_hi":"केवल एक","text_en":"Only one"},{"key":"B","text_hi":"अपरिमित रूप से अनेक (अनंत)","text_en":"Infinitely many"},{"key":"C","text_hi":"केवल दस","text_en":"Only ten"},{"key":"D","text_hi":"एक भी नहीं","text_en":"None"}]$json$::jsonb, 'B',
    'किन्हीं दो भिन्न परिमेय संख्याओं का औसत सदैव उनके बीच एक नई परिमेय संख्या देता है।', 'The midpoint of any two rationals always creates another rational between them endlessly.',
    'किन्हीं भी दो परिमेय संख्याओं के बीच अपरिमित रूप से अनेक (अनंत) परिमेय संख्याएँ होती हैं।', 'There are infinitely many rational numbers between any two distinct rational numbers.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0001-4000-8000-000000000009', 'bseb-9-math', 'bseb-9-math-ch1', 'Fractional Exponents', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    '$64^{1/2}$ का मान क्या होगा?',
    'What is the value of $64^{1/2}$?',
    $json$[{"key":"A","text_hi":"$32$","text_en":"$32$"},{"key":"B","text_hi":"$4$","text_en":"$4$"},{"key":"C","text_hi":"$8$","text_en":"$8$"},{"key":"D","text_hi":"$16$","text_en":"$16$"}]$json$::jsonb, 'C',
    '$64 = 8^2$, अतः $(8^2)^{1/2}$ निकालें।', 'Rewrite $64 = 8^2$ and apply $(a^m)^n = a^{mn}$.',
    '$64^{1/2} = (8^2)^{1/2} = 8^{2 \times \frac{1}{2}} = 8^1 = 8$।', '$64^{1/2} = (8^2)^{1/2} = 8$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0001-4000-8000-000000000010', 'bseb-9-math', 'bseb-9-math-ch1', 'Recurring Decimal p/q', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    '$0.\overline{6}$ को $\frac{p}{q}$ के सरलतम रूप में लिखने पर क्या प्राप्त होगा?',
    'What is the simplest $\frac{p}{q}$ form of $0.\overline{6}$?',
    $json$[{"key":"A","text_hi":"$\\frac{3}{5}$","text_en":"$\\frac{3}{5}$"},{"key":"B","text_hi":"$\\frac{6}{10}$","text_en":"$\\frac{6}{10}$"},{"key":"C","text_hi":"$\\frac{1}{6}$","text_en":"$\\frac{1}{6}$"},{"key":"D","text_hi":"$\\frac{2}{3}$","text_en":"$\\frac{2}{3}$"}]$json$::jsonb, 'D',
    '$x = 0.666\dots \implies 10x - x = 6$ हल करें।', 'Set $x = 0.666\dots$ and solve $10x - x = 6$.',
    '$9x = 6 \implies x = \frac{6}{9} = \frac{2}{3}$।', '$9x = 6 \implies x = \frac{6}{9} = \frac{2}{3}$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0001-4000-8000-000000000011', 'bseb-9-math', 'bseb-9-math-ch1', 'Rationalising Denominator', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    '$\frac{1}{\sqrt{7} - \sqrt{6}}$ के हर का परिमेयकरण करने पर क्या मान प्राप्त होगा?',
    'What do we get upon rationalising the denominator of $\frac{1}{\sqrt{7} - \sqrt{6}}$?',
    $json$[{"key":"A","text_hi":"$\\sqrt{7} + \\sqrt{6}$","text_en":"$\\sqrt{7} + \\sqrt{6}$"},{"key":"B","text_hi":"$\\sqrt{7} - \\sqrt{6}$","text_en":"$\\sqrt{7} - \\sqrt{6}$"},{"key":"C","text_hi":"$\\frac{\\sqrt{7} + \\sqrt{6}}{13}$","text_en":"$\\frac{\\sqrt{7} + \\sqrt{6}}{13}$"},{"key":"D","text_hi":"$\\sqrt{13}$","text_en":"$\\sqrt{13}$"}]$json$::jsonb, 'A',
    '$\sqrt{7} + \sqrt{6}$ से अंश व हर में गुणा करें; हर $= 7 - 6 = 1$।', 'Multiply top and bottom by $\sqrt{7} + \sqrt{6}$; denominator $= 7 - 6 = 1$.',
    '$\frac{\sqrt{7} + \sqrt{6}}{(\sqrt{7})^2 - (\sqrt{6})^2} = \frac{\sqrt{7} + \sqrt{6}}{7 - 6} = \sqrt{7} + \sqrt{6}$।', '$\frac{\sqrt{7} + \sqrt{6}}{7 - 6} = \sqrt{7} + \sqrt{6}$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0001-4000-8000-000000000012', 'bseb-9-math', 'bseb-9-math-ch1', 'Radical Product', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    '$(3 + \sqrt{3})(3 - \sqrt{3})$ का सरल मान क्या होगा?',
    'What is the simplified value of $(3 + \sqrt{3})(3 - \sqrt{3})$?',
    $json$[{"key":"A","text_hi":"$9$","text_en":"$9$"},{"key":"B","text_hi":"$6$","text_en":"$6$"},{"key":"C","text_hi":"$12$","text_en":"$12$"},{"key":"D","text_hi":"$3\\sqrt{3}$","text_en":"$3\\sqrt{3}$"}]$json$::jsonb, 'B',
    '$(a + \sqrt{b})(a - \sqrt{b}) = a^2 - b$ लगाएँ।', 'Use $(a + \sqrt{b})(a - \sqrt{b}) = a^2 - b$.',
    '$3^2 - (\sqrt{3})^2 = 9 - 3 = 6$।', '$3^2 - (\sqrt{3})^2 = 9 - 3 = 6$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0001-4000-8000-000000000013', 'bseb-9-math', 'bseb-9-math-ch1', 'Decimal Nature', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    'परिमेय संख्या $\frac{36}{100}$ का दशमलव प्रसार किस प्रकार का है?',
    'What type of decimal expansion does $\frac{36}{100}$ have?',
    $json$[{"key":"A","text_hi":"असांत आवर्ती","text_en":"Non-terminating recurring"},{"key":"B","text_hi":"असांत अनावर्ती","text_en":"Non-terminating non-recurring"},{"key":"C","text_hi":"सांत (Terminating)","text_en":"Terminating"},{"key":"D","text_hi":"अपरिमेय","text_en":"Irrational"}]$json$::jsonb, 'C',
    '$\frac{36}{100} = 0.36$, जो ठीक दो दशमलव अंकों के बाद रुक जाता है।', '$\frac{36}{100} = 0.36$ ends cleanly after two decimal places.',
    '$\frac{36}{100} = 0.36$ का शेषफल शून्य हो जाता है, अतः यह **सांत** दशमलव प्रसार है।', '$\frac{36}{100} = 0.36$ terminates cleanly with remainder $0$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0001-4000-8000-000000000014', 'bseb-9-math', 'bseb-9-math-ch1', 'Negative Fractional Exponent', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB Class 9',
    '$125^{-1/3}$ का मान क्या होगा?',
    'What is the value of $125^{-1/3}$?',
    $json$[{"key":"A","text_hi":"$5$","text_en":"$5$"},{"key":"B","text_hi":"$-5$","text_en":"$-5$"},{"key":"C","text_hi":"$-\\frac{1}{5}$","text_en":"$-\\frac{1}{5}$"},{"key":"D","text_hi":"$\\frac{1}{5}$","text_en":"$\\frac{1}{5}$"}]$json$::jsonb, 'D',
    '$125 = 5^3$ और $a^{-n} = \frac{1}{a^n}$ याद रखें (ऋणात्मक घात चिह्न माइनस नहीं बनाती, व्युत्क्रम करती है!)।', 'Write $125 = 5^3$; a negative exponent gives a reciprocal, not a negative sign!',
    '$(5^3)^{-1/3} = 5^{-1} = \frac{1}{5}$।', '$(5^3)^{-1/3} = 5^{-1} = \frac{1}{5}$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0001-4000-8000-000000000015', 'bseb-9-math', 'bseb-9-math-ch1', 'Exponent Addition Law', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Class 9',
    '$2^{2/3} \cdot 2^{1/5}$ का सरल मान क्या होगा?',
    'What is the simplified value of $2^{2/3} \cdot 2^{1/5}$?',
    $json$[{"key":"A","text_hi":"$2^{13/15}$","text_en":"$2^{13/15}$"},{"key":"B","text_hi":"$2^{3/8}$","text_en":"$2^{3/8}$"},{"key":"C","text_hi":"$4^{13/15}$","text_en":"$4^{13/15}$"},{"key":"D","text_hi":"$2^{2/15}$","text_en":"$2^{2/15}$"}]$json$::jsonb, 'A',
    'आधार समान ($2$) है, अतः घातों $\frac{2}{3} + \frac{1}{5}$ को जोड़ें।', 'Same base $2$: add exponents $\frac{2}{3} + \frac{1}{5}$.',
    '$\frac{2}{3} + \frac{1}{5} = \frac{10 + 3}{15} = \frac{13}{15} \implies 2^{13/15}$।', '$\frac{2}{3} + \frac{1}{5} = \frac{13}{15}$, yielding $2^{13/15}$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0001-4000-8000-000000000016', 'bseb-9-math', 'bseb-9-math-ch1', '0.999... Equality', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Class 9',
    '$0.99999\dots$ ($0.\overline{9}$) का सटीक मान निम्नलिखित में किसके बराबर है?',
    'Which exact value equals $0.99999\dots$ ($0.\overline{9}$)?',
    $json$[{"key":"A","text_hi":"$\\frac{9}{10}$","text_en":"$\\frac{9}{10}$"},{"key":"B","text_hi":"$1$","text_en":"$1$"},{"key":"C","text_hi":"$\\frac{1}{9}$","text_en":"$\\frac{1}{9}$"},{"key":"D","text_hi":"$0.9$","text_en":"$0.9$"}]$json$::jsonb, 'B',
    '$x = 0.999\dots \implies 10x - x = 9$ हल करें।', 'Let $x = 0.999\dots$ and solve $10x - x = 9$.',
    '$9x = 9 \implies x = \frac{9}{9} = 1$।', '$9x = 9 \implies x = 1$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0001-4000-8000-000000000017', 'bseb-9-math', 'bseb-9-math-ch1', 'Conjugate Sum x + 1/x', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'यदि $x = 3 + 2\sqrt{2}$ हो, तो $x + \frac{1}{x}$ का मान क्या होगा?',
    'If $x = 3 + 2\sqrt{2}$, what is the value of $x + \frac{1}{x}$?',
    $json$[{"key":"A","text_hi":"$4\\sqrt{2}$","text_en":"$4\\sqrt{2}$"},{"key":"B","text_hi":"$3$","text_en":"$3$"},{"key":"C","text_hi":"$6$","text_en":"$6$"},{"key":"D","text_hi":"$2\\sqrt{2}$","text_en":"$2\\sqrt{2}$"}]$json$::jsonb, 'C',
    '$\frac{1}{x} = \frac{3 - 2\sqrt{2}}{9 - 8} = 3 - 2\sqrt{2}$ निकालें और $x$ में जोड़ें।', 'Rationalise $\frac{1}{x} = \frac{3 - 2\sqrt{2}}{9 - 8} = 3 - 2\sqrt{2}$, then add to $x$.',
    '$x + \frac{1}{x} = (3 + 2\sqrt{2}) + (3 - 2\sqrt{2}) = 6$।', '$x + \frac{1}{x} = (3 + 2\sqrt{2}) + (3 - 2\sqrt{2}) = 6$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0001-4000-8000-000000000018', 'bseb-9-math', 'bseb-9-math-ch1', 'Power Simplification', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB Class 9',
    '$16^{3/4}$ का मान क्या होगा?',
    'What is the value of $16^{3/4}$?',
    $json$[{"key":"A","text_hi":"$4$","text_en":"$4$"},{"key":"B","text_hi":"$12$","text_en":"$12$"},{"key":"C","text_hi":"$6$","text_en":"$6$"},{"key":"D","text_hi":"$8$","text_en":"$8$"}]$json$::jsonb, 'D',
    '$16 = 2^4$ रखकर $(2^4)^{3/4}$ हल करें।', 'Substitute $16 = 2^4$ into $(2^4)^{3/4}$.',
    '$16^{3/4} = (2^4)^{3/4} = 2^{4 \times \frac{3}{4}} = 2^3 = 8$।', '$16^{3/4} = (2^4)^{3/4} = 2^3 = 8$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0001-4000-8000-000000000019', 'bseb-9-math', 'bseb-9-math-ch1', 'Mixed Recurring Decimal 2M', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB Class 9',
    '$0.4\overline{7}$ (अर्थात $0.4777\dots$) को $\frac{p}{q}$ के रूप में व्यक्त कीजिए, जहाँ $p$ और $q$ पूर्णांक हैं तथा $q \neq 0$।',
    'Express $0.4\overline{7}$ (i.e., $0.4777\dots$) in the form $\frac{p}{q}$, where $p$ and $q$ are integers and $q \neq 0$.',
    NULL, NULL,
    'पहले $10x = 4.777\dots$ और फिर $100x = 47.777\dots$ बनाकर घटाएँ।', 'Form $10x = 4.777\dots$ and $100x = 47.777\dots$, then subtract.',
    NULL, NULL,
    'मान लें $x = 0.4777\dots$  ...(i)
दोनों पक्षों में $10$ से गुणा करने पर:
$$10x = 4.777\dots \quad \text{...(ii)}$$
समीकरण (ii) के दोनों पक्षों में पुनः $10$ से गुणा करने पर:
$$100x = 47.777\dots \quad \text{...(iii)}$$
समीकरण (iii) में से समीकरण (ii) घटाने पर:
$$100x - 10x = 47.777\dots - 4.777\dots$$
$$90x = 43 \implies x = \frac{43}{90}$$
**उत्तर:** $0.4\overline{7} = \frac{43}{90}$।', 'Let $x = 0.4777\dots$  ...(i)
Multiply both sides by $10$:
$$10x = 4.777\dots \quad \text{...(ii)}$$
Multiply (ii) by $10$:
$$100x = 47.777\dots \quad \text{...(iii)}$$
Subtracting (ii) from (iii):
$$90x = 43 \implies x = \frac{43}{90}$$
**Answer:** $0.4\overline{7} = \frac{43}{90}$.',
    $json$[{"cue_hi":"10x = 4.777... और 100x = 47.777...","cue_en":"10x = 4.777... and 100x = 47.777..."},{"cue_hi":"90x = 43 ⇒ x = 43/90","cue_en":"90x = 43 => x = 43/90"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"x मानकर सही समीकरण 10x = 4.777... तथा 100x = 47.777... बनाना","criterion_en":"Sets up 10x = 4.777... and 100x = 47.777... accurately"},{"step_no":2,"marks":1,"criterion_hi":"घटाकर 90x = 43 से शुद्ध उत्तर 43/90 निकालना","criterion_en":"Subtracts to get 90x = 43 and final answer 43/90"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0001-4000-8000-000000000020', 'bseb-9-math', 'bseb-9-math-ch1', 'Rationalisation Find a and b 5M', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB Class 9',
    'यदि $\frac{5 + \sqrt{3}}{7 - 4\sqrt{3}} = a + b\sqrt{3}$ हो, तो हर का परिमेयकरण करके परिमेय संख्याएँ $a$ और $b$ के मान ज्ञात कीजिए।',
    'If $\frac{5 + \sqrt{3}}{7 - 4\sqrt{3}} = a + b\sqrt{3}$, find the rational numbers $a$ and $b$ by rationalising the denominator.',
    NULL, NULL,
    'बाएँ पक्ष में अंश व हर को $(7 + 4\sqrt{3})$ से गुणा करें, सरल करें और परिमेय व अपरिमेय भागों की तुलना करें।', 'Multiply LHS top and bottom by $(7 + 4\sqrt{3})$, simplify, and equate rational & irrational parts.',
    NULL, NULL,
    '**चरण 1 (संयुग्मी से गुणा):**
बायाँ पक्ष (LHS) $= \frac{5 + \sqrt{3}}{7 - 4\sqrt{3}}$। हर का परिमेयकारी गुणक $(7 + 4\sqrt{3})$ है:
$$\text{LHS} = \frac{(5 + \sqrt{3})(7 + 4\sqrt{3})}{(7 - 4\sqrt{3})(7 + 4\sqrt{3})}$$

**चरण 2 (हर का सरलीकरण):**
सर्वसमिका $(x - y)(x + y) = x^2 - y^2$ से हर:
$$7^2 - (4\sqrt{3})^2 = 49 - (16 \times 3) = 49 - 48 = 1$$

**चरण 3 (अंश का विस्तार):**
$$5(7 + 4\sqrt{3}) + \sqrt{3}(7 + 4\sqrt{3}) = 35 + 20\sqrt{3} + 7\sqrt{3} + 4(3)$$
$$= (35 + 12) + (20 + 7)\sqrt{3} = 47 + 27\sqrt{3}$$

**चरण 4 (तुलना व अंतिम उत्तर):**
अतः $\text{LHS} = \frac{47 + 27\sqrt{3}}{1} = 47 + 27\sqrt{3} = a + b\sqrt{3}$।
दोनों पक्षों के परिमेय तथा अपरिमेय भागों की तुलना करने पर:
**$a = 47$ तथा $b = 27$**।', '**Step 1 (Conjugate Multiplication):**
Multiply top and bottom of LHS by $(7 + 4\sqrt{3})$:
$$\text{LHS} = \frac{(5 + \sqrt{3})(7 + 4\sqrt{3})}{(7 - 4\sqrt{3})(7 + 4\sqrt{3})}$$

**Step 2 (Denominator via Difference of Squares):**
$$7^2 - (4\sqrt{3})^2 = 49 - 48 = 1$$

**Step 3 (Expand Numerator):**
$$(5 + \sqrt{3})(7 + 4\sqrt{3}) = 35 + 20\sqrt{3} + 7\sqrt{3} + 12 = 47 + 27\sqrt{3}$$

**Step 4 (Compare Terms):**
$$47 + 27\sqrt{3} = a + b\sqrt{3} \implies a = 47,\; b = 27$$',
    $json$[{"cue_hi":"संयुग्मी (7 + 4√3) से अंश व हर में गुणा","cue_en":"Multiply top & bottom by conjugate (7 + 4√3)"},{"cue_hi":"हर = 49 − 48 = 1","cue_en":"Denominator = 49 - 48 = 1"},{"cue_hi":"अंश = (35 + 12) + (20 + 7)√3 = 47 + 27√3","cue_en":"Numerator = 47 + 27√3"},{"cue_hi":"तुलना से a = 47, b = 27","cue_en":"Equating parts gives a = 47, b = 27"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"सही संयुग्मी (7 + 4√3) पहचानकर अंश व हर में गुणा लिखना","criterion_en":"Identifies conjugate (7 + 4√3) and sets up multiplication"},{"step_no":2,"marks":1,"criterion_hi":"सर्वसमिका से हर 7² − (4√3)² = 49 − 48 = 1 निकालना","criterion_en":"Computes denominator 49 - 48 = 1 accurately"},{"step_no":3,"marks":2,"criterion_hi":"अंश का सही विस्तार कर 47 + 27√3 प्राप्त करना","criterion_en":"Expands numerator cleanly to 47 + 27√3"},{"step_no":4,"marks":1,"criterion_hi":"परिमेय व अपरिमेय भागों की तुलना कर a = 47, b = 27 लिखना","criterion_en":"Equates rational & radical parts to conclude a = 47, b = 27"}]$json$::jsonb,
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
-- CHAPTER 2: BSEB-9-MATH-CH2 — Polynomials
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-9-math-ch2',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: बहुपद (Polynomials)",
  "title_en": "30-Second Mindmap: Polynomials",
  "read_time_seconds": 30,
  "central_node": {
    "id": "math9-2-root",
    "label_hi": "बहुपद p(x)",
    "label_en": "Polynomial p(x)",
    "subtitle_hi": "घात, शून्यक, प्रमेय व सर्वसमिकाएँ · भार: 12 अंक",
    "subtitle_en": "Degree, Zeroes, Theorems & Identities · 12 Marks"
  },
  "branches": [
    {
      "id": "math9-2-b1",
      "label_hi": "1. पहचान, पद और घात (Degree)",
      "label_en": "1. Definition, Terms & Degree",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "math9-2-b1a",
          "label_hi": "चर की घात सदैव पूर्ण संख्या (0, 1, 2, 3...) होनी चाहिए",
          "label_en": "Exponent of variable must be a whole number (0, 1, 2, ...)"
        },
        {
          "id": "math9-2-b1b",
          "label_hi": "अचर बहुपद की घात = 0 | शून्य बहुपद (0) की घात अपरिभाषित",
          "label_en": "Non-zero constant degree = 0 | Zero polynomial degree undefined"
        }
      ]
    },
    {
      "id": "math9-2-b2",
      "label_hi": "2. शून्यक व शेषफल प्रमेय",
      "label_en": "2. Zeroes & Remainder Theorem",
      "color": "#047857",
      "formula_latex": "p(x) = (x - a)q(x) + p(a)",
      "children": [
        {
          "id": "math9-2-b2a",
          "label_hi": "शून्यक: x का वह मान जिस पर p(x) = 0 हो (ax+b का शून्यक −b/a)",
          "label_en": "Zero: value of x making p(x) = 0 (linear ax+b has zero -b/a)"
        },
        {
          "id": "math9-2-b2b",
          "label_hi": "p(x) को (x − a) से भाग देने पर शेषफल सीधे p(a) मिलता है",
          "label_en": "Dividing p(x) by (x - a) leaves remainder p(a) directly"
        }
      ]
    },
    {
      "id": "math9-2-b3",
      "label_hi": "3. गुणनखंड प्रमेय (Factor Theorem)",
      "label_en": "3. Factor Theorem & Factorisation",
      "color": "#B45309",
      "formula_latex": "(x - a) \\mid p(x) \\iff p(a) = 0",
      "children": [
        {
          "id": "math9-2-b3a",
          "label_hi": "द्विघात ax²+bx+c: मध्य पद को p+q = b, pq = ac में तोड़ें",
          "label_en": "Quadratic ax^2+bx+c: split middle term with p+q = b, pq = ac"
        },
        {
          "id": "math9-2-b3b",
          "label_hi": "त्रिघात: पहले एक शून्यक खोजें, फिर द्विघात भागफल का गुणनखंड करें",
          "label_en": "Cubic: find one trial root, divide to get quadratic, then factor"
        }
      ]
    },
    {
      "id": "math9-2-b4",
      "label_hi": "4. प्रमुख बीजीय सर्वसमिकाएँ",
      "label_en": "4. Master Algebraic Identities",
      "color": "#B91C1C",
      "formula_latex": "x^3 + y^3 + z^3 - 3xyz = (x+y+z)(x^2+y^2+z^2-xy-yz-zx)",
      "children": [
        {
          "id": "math9-2-b4a",
          "label_hi": "(x ± y)³ = x³ ± y³ ± 3xy(x ± y)",
          "label_en": "(x +/- y)^3 = x^3 +/- y^3 +/- 3xy(x +/- y)"
        },
        {
          "id": "math9-2-b4b",
          "label_hi": "यदि x + y + z = 0 ⇒ x³ + y³ + z³ = 3xyz (सुपर ट्रिक!)",
          "label_en": "If x + y + z = 0 => x^3 + y^3 + z^3 = 3xyz (Super Trick!)"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "math9-2-sec1",
    "order": 1,
    "heading_hi": "1. बहुपद क्या है? — पद, गुणांक और घात (Degree) का एक्स-रे",
    "heading_en": "1. What is a Polynomial? — X-Ray of Terms, Coefficients & Degree",
    "analogy_hi": "जैसे **बिहार संपर्क क्रांति ट्रेन** में कई डिब्बे (पद) आपस में $+$ या $-$ के कपलर से जुड़े होते हैं और सबसे आगे लगा इंजन (उच्चतम घात) ट्रेन की पहचान बताता है, वैसे ही $p(x) = 3x^3 - 5x^2 + 7x - 9$ एक **बहुपद (Polynomial)** है! बस एक सख्त शर्त है: चर $x$ की घात हमेशा **पूर्ण संख्या ($0, 1, 2, 3, \\dots$)** होनी चाहिए — ऋणात्मक या भिन्नात्मक घात वाला डिब्बा इस ट्रेन में नहीं जुड़ सकता!",
    "analogy_en": "Think of a polynomial like a train where each coach is a term linked by $+$ or $-$ and the highest exponent acts as the engine defining its **degree**! One strict ticket rule: every exponent on $x$ must be a **whole number ($0, 1, 2, \\dots$)** — no negative or fractional powers allowed!",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "बहुपद p(x) = 3x³ − 5x² + 7x − 9 की संरचना (Anatomy)",
      "title_en": "Anatomy of a Polynomial: p(x) = 3x^3 - 5x^2 + 7x - 9",
      "caption_hi": "उच्चतम घात 3 है ⇒ त्रिघात बहुपद; x² का गुणांक −5 (चिह्न सहित!) तथा अचर पद −9 है।",
      "caption_en": "Highest power is 3 => Cubic polynomial; coefficient of x^2 is -5 (include the sign!) and constant term is -9.",
      "viewBox": "0 0 640 245",
      "elements": [
        {
          "kind": "rect",
          "x": 35,
          "y": 78,
          "width": 125,
          "height": 64,
          "rx": 10,
          "fill": "#EFF6FF",
          "stroke": "#1E3A8A",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 97,
          "y": 118,
          "text_hi": "3x³",
          "text_en": "3x^3",
          "fill": "#1E3A8A",
          "fontSize": 22,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "rect",
          "x": 185,
          "y": 78,
          "width": 125,
          "height": 64,
          "rx": 10,
          "fill": "#FEF2F2",
          "stroke": "#DC2626",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 247,
          "y": 118,
          "text_hi": "− 5x²",
          "text_en": "- 5x^2",
          "fill": "#B91C1C",
          "fontSize": 22,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "rect",
          "x": 335,
          "y": 78,
          "width": 125,
          "height": 64,
          "rx": 10,
          "fill": "#ECFDF5",
          "stroke": "#059669",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 397,
          "y": 118,
          "text_hi": "+ 7x",
          "text_en": "+ 7x",
          "fill": "#047857",
          "fontSize": 22,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "rect",
          "x": 485,
          "y": 78,
          "width": 120,
          "height": 64,
          "rx": 10,
          "fill": "#FFFBEB",
          "stroke": "#D97706",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 545,
          "y": 118,
          "text_hi": "− 9",
          "text_en": "- 9",
          "fill": "#B45309",
          "fontSize": 22,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "arrow",
          "x1": 112,
          "y1": 42,
          "x2": 112,
          "y2": 75,
          "stroke": "#1E3A8A",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 112,
          "y": 32,
          "text_hi": "उच्चतम घात = 3 (त्रिघात)",
          "text_en": "Degree = 3 (Cubic)",
          "fill": "#1E3A8A",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "arrow",
          "x1": 247,
          "y1": 178,
          "x2": 247,
          "y2": 145,
          "stroke": "#DC2626",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 247,
          "y": 198,
          "text_hi": "x² का गुणांक = −5",
          "text_en": "Coeff of x^2 = -5",
          "fill": "#B91C1C",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "arrow",
          "x1": 397,
          "y1": 42,
          "x2": 397,
          "y2": 75,
          "stroke": "#059669",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 397,
          "y": 32,
          "text_hi": "चर x (घात = 1)",
          "text_en": "Variable x (power 1)",
          "fill": "#047857",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "arrow",
          "x1": 545,
          "y1": 178,
          "x2": 545,
          "y2": 145,
          "stroke": "#D97706",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 545,
          "y": 198,
          "text_hi": "अचर पद = −9 (x⁰)",
          "text_en": "Constant: -9 (x^0)",
          "fill": "#B45309",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        }
      ]
    },
    "concept_md_hi": "### बहुपद होने की कसौटी (BSEB का सबसे आम OMR ट्रैप!)\n- **ये बहुपद हैं:** $4x^2 - 3x + 7$, $y^2 + \\sqrt{2}$ (ध्यान दें: $\\sqrt{2}$ अचर है, चर $y$ पर रूट नहीं है!), $5$ (अचर बहुपद)।\n- **ये बहुपद नहीं हैं:** $x + \\frac{2}{x} = x + 2x^{-1}$ (ऋणात्मक घात $-1$), $3\\sqrt{t} + t\\sqrt{2} = 3t^{1/2} + t\\sqrt{2}$ (भिन्नात्मक घात $\\frac{1}{2}$)।\n\n### पदों व घात के आधार पर वर्गीकरण\n- **पदों के आधार पर:** एकपदी ($2x$), द्विपदी ($x^2 + 5$), त्रिपदी ($x^2 - 3x + 2$)।\n- **घात (Degree) के आधार पर:**\n  - घात $0$: शून्येतर अचर बहुपद (जैसे $7 = 7x^0$)\n  - घात $1$: रैखिक बहुपद ($ax + b, a \\neq 0$)\n  - घात $2$: द्विघात बहुपद ($ax^2 + bx + c, a \\neq 0$)\n  - घात $3$: त्रिघात बहुपद ($ax^3 + bx^2 + cx + d, a \\neq 0$)\n  - **विशेष:** शून्य बहुपद ($0$) की घात **परिभाषित नहीं** होती!",
    "concept_md_en": "### The Polynomial Test (Top BSEB OMR Trap!)\n- **Polynomials:** $4x^2 - 3x + 7$, $y^2 + \\sqrt{2}$ (the root is on constant $2$, NOT on variable $y$!), constant $5$.\n- **NOT Polynomials:** $x + \\frac{2}{x} = x + 2x^{-1}$ (negative power), $3\\sqrt{t} + t\\sqrt{2}$ (fractional power $t^{1/2}$).\n\n### Classification by Degree\n- Degree $0$: Non-zero constant ($7$) | Degree $1$: Linear ($ax+b$) | Degree $2$: Quadratic | Degree $3$: Cubic.\n- **Special Rule:** The degree of the **zero polynomial ($0$)** is **not defined**!",
    "exam_tip_hi": "गुणांक पूछते समय हमेशा **चिह्न सहित** उत्तर लिखें: बहुपद $2 - x^2 + x^3$ में $x^2$ का गुणांक **$-1$** है (गलती से $+1$ न चुनें)!",
    "exam_tip_en": "Always include the sign when reading a coefficient: in $2 - x^2 + x^3$, the coefficient of $x^2$ is **$-1$**, NOT $+1$!",
    "glossary_terms": [
      {
        "term_hi": "बहुपद की घात (Degree)",
        "term_en": "Degree of a Polynomial",
        "pronunciation_hi": "ब-हु-पद की घात",
        "definition_hi": "बहुपद में चर के उच्चतम घातांक को उस बहुपद की घात कहते हैं।",
        "definition_en": "The highest power of the variable appearing in a non-zero polynomial."
      },
      {
        "term_hi": "गुणांक (Coefficient)",
        "term_en": "Coefficient",
        "pronunciation_hi": "गु-णांक",
        "definition_hi": "बहुपद के किसी पद में चर के साथ गुणा में लिखी अचर संख्या (चिह्न सहित)।",
        "definition_en": "The numerical factor (including its sign) multiplying a variable term in a polynomial."
      }
    ],
    "quick_check": {
      "q_hi": "क्या $y + \\frac{2}{y}$ एक बहुपद है? कारण बताएँ।",
      "q_en": "Is $y + \\frac{2}{y}$ a polynomial? Give reason.",
      "answer_hi": "**नहीं**, क्योंकि $\\frac{2}{y} = 2y^{-1}$ में चर की घात $-1$ है जो पूर्ण संख्या नहीं है।",
      "answer_en": "**No**, because $\\frac{2}{y} = 2y^{-1}$ has exponent $-1$, which is not a whole number."
    }
  },
  {
    "id": "math9-2-sec2",
    "order": 2,
    "heading_hi": "2. बहुपद के शून्यक (Zeroes) एवं शेषफल प्रमेय (Remainder Theorem)",
    "heading_en": "2. Zeroes of a Polynomial & The Remainder Theorem",
    "analogy_hi": "किसी बहुपद $p(x)$ को एक **मशीन** मानिए जिसमें आप $x$ की संख्या डालते हैं और बाहर मान $p(x)$ निकलता है! जिस खास इनपुट $x = c$ पर मशीन का आउटपुट ठीक **$0$** आ जाए, वही $c$ उस बहुपद का **शून्यक (Zero)** कहलाता है। और शेषफल प्रमेय तो जादू है — बिना लंबा भाग किए ही $p(x)$ को $(x - a)$ से भाग देने पर शेषफल सीधे **$p(a)$** मिल जाता है!",
    "analogy_en": "Treat $p(x)$ like a number machine: any input $x = c$ that makes the output $p(c) = 0$ is called a **Zero** of $p(x)$. Better yet, the **Remainder Theorem** saves you from long division — dividing $p(x)$ by $(x - a)$ instantly leaves remainder **$p(a)$**!",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "शेषफल प्रमेय (Remainder Theorem) से 10 सेकंड में शेषफल निकालें",
      "title_en": "10-Second Remainder Theorem Pipeline",
      "direction": "LR",
      "steps": [
        {
          "id": "rm1",
          "label_hi": "भाजक को 0 के बराबर रखें",
          "label_en": "Set Divisor = 0",
          "detail_hi": "जैसे x + 1 = 0 ⇒ x = −1",
          "detail_en": "e.g. x + 1 = 0 => x = -1",
          "accent": "indigo"
        },
        {
          "id": "rm2",
          "label_hi": "यह x मान p(x) में रखें",
          "label_en": "Plug x into p(x)",
          "detail_hi": "p(−1) का मान निकालें",
          "detail_en": "Evaluate p(-1)",
          "accent": "amber"
        },
        {
          "id": "rm3",
          "label_hi": "प्राप्त मान ही शेषफल है!",
          "label_en": "Result = Exact Remainder!",
          "detail_hi": "यदि p(a) = 0 ⇒ गुणनखंड भी है",
          "detail_en": "If p(a) = 0 => exact factor too!",
          "accent": "emerald"
        }
      ],
      "edges": [
        {
          "from": "rm1",
          "to": "rm2",
          "label_hi": "शून्यक मिला",
          "label_en": "Found zero"
        },
        {
          "from": "rm2",
          "to": "rm3",
          "label_hi": "सरल किया",
          "label_en": "Simplified"
        }
      ]
    },
    "concept_md_hi": "### रैखिक बहुपद का शून्यक\nप्रत्येक रैखिक बहुपद $p(x) = ax + b$ ($a \\neq 0$) का ठीक **एक अद्वितीय शून्यक** होता है:\n$$ax + b = 0 \\implies x = -\\frac{b}{a}$$\n- उदाहरण: $p(x) = 3x - 2$ का शून्यक $x = \\frac{2}{3}$ है।\n- शून्येतर अचर बहुपद (जैसे $p(x) = 5$) का **कोई शून्यक नहीं** होता, जबकि शून्य बहुपद ($0$) के लिए **हर वास्तविक संख्या** एक शून्यक है।\n\n### शेषफल प्रमेय (Remainder Theorem)\nयदि $p(x)$ एक या एक से अधिक घात वाला बहुपद है और इसे रैखिक बहुपद $(x - a)$ से भाग दिया जाए, तो शेषफल **$p(a)$** होता है।\n- **उदाहरण:** $p(x) = x^3 + 3x^2 + 3x + 1$ को $(x + 1)$ से भाग देने पर शेषफल:\n  भाजक $x + 1 = 0 \\implies x = -1$ रखें:\n  $$p(-1) = (-1)^3 + 3(-1)^2 + 3(-1) + 1 = -1 + 3 - 3 + 1 = 0$$",
    "concept_md_en": "### Zero of a Linear Polynomial\nEvery linear polynomial $p(x) = ax + b$ ($a \\neq 0$) has a **unique zero** $x = -\\frac{b}{a}$.\n- A non-zero constant polynomial has **no zero**; every real number is a zero of the zero polynomial.\n\n### Remainder Theorem\nIf a polynomial $p(x)$ of degree $\\ge 1$ is divided by $(x - a)$, the remainder is **$p(a)$**.\n- **Example:** Divide $p(x) = x^3 - ax^2 + 6x - a$ by $(x - a)$:\n  $$\\text{Remainder} = p(a) = a^3 - a(a^2) + 6a - a = 5a$$",
    "exam_tip_hi": "सावधान! यदि भाजक $(x + a)$ हो तो $x = -a$ रखें, और यदि $(2x - 1)$ हो तो $x = \\frac{1}{2}$ रखें — हमेशा भाजक $= 0$ करके ही $x$ निकालें!",
    "exam_tip_en": "Watch the sign! For divisor $(x + a)$, plug $x = -a$; for $(2x - 1)$, plug $x = \\frac{1}{2}$ — always solve divisor $= 0$ first!",
    "glossary_terms": [
      {
        "term_hi": "बहुपद का शून्यक (Zero of Polynomial)",
        "term_en": "Zero of a Polynomial",
        "pronunciation_hi": "ब-हु-पद का शू-न्यक",
        "definition_hi": "चर $x$ का वह वास्तविक मान $c$ जिसके लिए $p(c) = 0$ हो जाए।",
        "definition_en": "A real number $c$ such that substituting $x = c$ makes $p(c) = 0$."
      },
      {
        "term_hi": "शेषफल प्रमेय (Remainder Theorem)",
        "term_en": "Remainder Theorem",
        "pronunciation_hi": "शे-ष-फल प्र-मेय",
        "definition_hi": "बहुपद $p(x)$ को $(x - a)$ से भाग देने पर शेषफल सीधे $p(a)$ प्राप्त होता है।",
        "definition_en": "The remainder on dividing polynomial $p(x)$ by $(x - a)$ equals $p(a)$."
      }
    ],
    "quick_check": {
      "q_hi": "$p(x) = x^3 - ax^2 + 6x - a$ को $(x - a)$ से भाग देने पर शेषफल क्या होगा?",
      "q_en": "Find the remainder when $p(x) = x^3 - ax^2 + 6x - a$ is divided by $(x - a)$.",
      "answer_hi": "$p(a) = a^3 - a^3 + 6a - a = 5a$।",
      "answer_en": "$p(a) = a^3 - a^3 + 6a - a = 5a$."
    }
  },
  {
    "id": "math9-2-sec3",
    "order": 3,
    "heading_hi": "3. गुणनखंड प्रमेय (Factor Theorem) तथा द्विघात व त्रिघात बहुपदों का गुणनखंड",
    "heading_en": "3. Factor Theorem & Factorising Quadratic and Cubic Polynomials",
    "analogy_hi": "जब आप $12$ को $3$ से भाग देते हैं और शेषफल **$0$** आता है, तो तुरंत कहते हैं \"$3$, संख्या $12$ का गुणनखंड है!\" बहुपदों में यही बात **गुणनखंड प्रमेय** बन जाती है: यदि $p(a) = 0$ हो, तो $(x - a)$ पक्का $p(x)$ का एक गुणनखंड होगा!",
    "analogy_en": "Just as remainder $0$ proves $3$ is a factor of $12$, getting $p(a) = 0$ proves $(x - a)$ is an exact factor of $p(x)$ — that is the **Factor Theorem**!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "द्विघात बनाम त्रिघात बहुपद के गुणनखंड की सटीक रणनीति",
      "title_en": "Exact Strategy for Factorising Quadratic vs Cubic Polynomials",
      "headers_hi": [
        "बहुपद प्रकार",
        "मुख्य विधि",
        "हल का उदाहरण",
        "अंतिम गुणनखंड"
      ],
      "headers_en": [
        "Polynomial Type",
        "Primary Method",
        "Worked Step",
        "Final Factors"
      ],
      "rows": [
        {
          "cells_hi": [
            "द्विघात: ax²+bx+c",
            "मध्य पद विभक्तिकरण (p+q=b, pq=ac)",
            "12x² − 7x + 1 ⇒ ac = 12 = (−4)(−3)",
            "(3x − 1)(4x − 1)"
          ],
          "cells_en": [
            "Quadratic: ax^2+bx+c",
            "Splitting middle term (p+q=b, pq=ac)",
            "12x^2 - 7x + 1 => ac = 12 = (-4)(-3)",
            "(3x - 1)(4x - 1)"
          ]
        },
        {
          "cells_hi": [
            "द्विघात: 6x²+5x−6",
            "pq = −36, p+q = +5 ⇒ 9 और −4",
            "6x² + 9x − 4x − 6 = 3x(2x+3) − 2(2x+3)",
            "(2x + 3)(3x − 2)"
          ],
          "cells_en": [
            "Quadratic: 6x^2+5x-6",
            "pq = -36, p+q = +5 => +9 and -4",
            "6x^2 + 9x - 4x - 6 = 3x(2x+3) - 2(2x+3)",
            "(2x + 3)(3x - 2)"
          ]
        },
        {
          "cells_hi": [
            "त्रिघात: x³−2x²−x+2",
            "गुणनखंड प्रमेय: अचर 2 के भाजक ±1, ±2 जाँचें",
            "p(1)=0 ⇒ (x−1)(x²−x−2)",
            "(x − 1)(x + 1)(x − 2)"
          ],
          "cells_en": [
            "Cubic: x^3-2x^2-x+2",
            "Factor Theorem: test divisors ±1, ±2 of 2",
            "p(1)=0 => (x-1)(x^2-x-2)",
            "(x - 1)(x + 1)(x - 2)"
          ]
        },
        {
          "cells_hi": [
            "अज्ञात k ज्ञात करना",
            "दिया गुणनखंड (x−1) ⇒ p(1) = 0 रखें",
            "p(x)=kx²−√2x+1 ⇒ k−√2+1=0",
            "k = √2 − 1"
          ],
          "cells_en": [
            "Find unknown k",
            "Given factor (x-1) => set p(1) = 0",
            "p(x)=kx^2-√2x+1 => k-√2+1=0",
            "k = √2 - 1"
          ]
        }
      ]
    },
    "concept_md_hi": "### गुणनखंड प्रमेय (Factor Theorem)\nयदि $p(x)$ घात $n \\ge 1$ का बहुपद है और $a$ कोई वास्तविक संख्या है, तो:\n1. $(x - a)$, $p(x)$ का एक गुणनखंड होता है यदि **$p(a) = 0$** हो।\n2. **$p(a) = 0$** होता है यदि $(x - a)$, $p(x)$ का एक गुणनखंड हो।\n\n### त्रिघात बहुपद का गुणनखंड करने का 3-चरणीय राजमार्ग\n**उदाहरण:** $p(x) = x^3 - 2x^2 - x + 2$:\n1. अचर पद $2$ के गुणनखंड $\\pm 1, \\pm 2$ रखकर जाँचें: $p(1) = 1 - 2 - 1 + 2 = 0 \\implies (x - 1)$ एक गुणनखंड है!\n2. $p(x)$ को $(x - 1)$ से भाग दें (या समूहन करें): $x^2(x - 2) - 1(x - 2) = (x - 2)(x^2 - 1)$।\n3. द्विघात भाग को आगे तोड़ें: $(x - 2)(x - 1)(x + 1)$।",
    "concept_md_en": "### Factor Theorem\nFor polynomial $p(x)$ of degree $n \\ge 1$ and any real number $a$:\n- $(x - a)$ is a factor of $p(x) \\iff p(a) = 0$.\n\n### 3-Step Highway to Factor Any Cubic Polynomial\n1. Test integer divisors of the constant term ($\\pm 1, \\pm 2, \\dots$) until $p(a) = 0$.\n2. Divide $p(x)$ by $(x - a)$ to get a quadratic quotient $q(x)$.\n3. Factor the quadratic $q(x)$ by splitting the middle term!",
    "exam_tip_hi": "त्वरित जाँच ट्रिक: यदि बहुपद के **सभी गुणांकों का योग $0$** हो, तो $(x - 1)$ पक्का उसका गुणनखंड होगा (क्योंकि $p(1) = 0$)!",
    "exam_tip_en": "Instant check: If the **sum of all coefficients equals $0$**, then $(x - 1)$ is guaranteed to be a factor (since $p(1) = 0$)!",
    "glossary_terms": [
      {
        "term_hi": "गुणनखंड प्रमेय (Factor Theorem)",
        "term_en": "Factor Theorem",
        "pronunciation_hi": "गु-णन-खंड प्र-मेय",
        "definition_hi": "$(x - a)$, बहुपद $p(x)$ का गुणनखंड है यदि और केवल यदि $p(a) = 0$।",
        "definition_en": "$(x - a)$ is a factor of polynomial $p(x)$ if and only if $p(a) = 0$."
      },
      {
        "term_hi": "मध्य पद विभक्तिकरण",
        "term_en": "Splitting the Middle Term",
        "pronunciation_hi": "मध्य पद वि-भक्-ति-क-रण",
        "definition_hi": "द्विघात $ax^2 + bx + c$ में $b$ को दो संख्याओं $p, q$ में तोड़ना ताकि $p + q = b$ तथा $pq = ac$ हो।",
        "definition_en": "Decomposing $b$ in $ax^2 + bx + c$ into $p + q = b$ with $pq = ac$ to factor by grouping."
      }
    ],
    "quick_check": {
      "q_hi": "यदि $(x - 1)$, बहुपद $p(x) = x^2 + x + k$ का एक गुणनखंड है, तो $k$ का मान क्या होगा?",
      "q_en": "If $(x - 1)$ is a factor of $p(x) = x^2 + x + k$, find $k$.",
      "answer_hi": "$p(1) = 0 \\implies 1 + 1 + k = 0 \\implies k = -2$।",
      "answer_en": "$p(1) = 0 \\implies 1 + 1 + k = 0 \\implies k = -2$."
    }
  },
  {
    "id": "math9-2-sec4",
    "order": 4,
    "heading_hi": "4. सभी 8 बीजीय सर्वसमिकाएँ — घन सूत्र व x³ + y³ + z³ − 3xyz का जादू",
    "heading_en": "4. All 8 Algebraic Identities — Cubic Formulas & The x^3+y^3+z^3-3xyz Powerhouse",
    "analogy_hi": "अगर कोई आपसे बिना लंबी गुणा किए $(-12)^3 + 7^3 + 5^3$ का मान $5$ सेकंड में पूछे, तो आम विद्यार्थी घबरा जाएगा — पर आप तुरंत देखेंगे कि $-12 + 7 + 5 = 0$, इसलिए सर्वसमिका VIII से उत्तर सीधे $3(-12)(7)(5) = -1260$! यही है बीजीय सर्वसमिकाओं की सुपरपावर!",
    "analogy_en": "Computing $(-12)^3 + 7^3 + 5^3$ by hand takes minutes, but spotting $-12 + 7 + 5 = 0$ immediately unlocks Identity VIII: $3(-12)(7)(5) = -1260$ in 5 seconds!",
    "visual_diagram": {
      "type": "FORMULA_CARD",
      "title_hi": "कक्षा 9 की 6 महा-सर्वसमिकाएँ (NCERT Ex 2.5)",
      "title_en": "6 Essential Class 9 Algebraic Identities (NCERT Ex 2.5)",
      "formulas": [
        {
          "latex": "(x + y + z)^2 = x^2 + y^2 + z^2 + 2xy + 2yz + 2zx",
          "meaning_hi": "तीन पदों के योग का वर्ग (सर्वसमिका V)",
          "meaning_en": "Square of a trinomial (Identity V)",
          "example_hi": "(x + 2y + 4z)^2 = x^2 + 4y^2 + 16z^2 + 4xy + 16yz + 8zx",
          "example_en": "(x + 2y + 4z)^2 = x^2 + 4y^2 + 16z^2 + 4xy + 16yz + 8zx"
        },
        {
          "latex": "(x + y)^3 = x^3 + y^3 + 3xy(x + y)",
          "meaning_hi": "योग का घन (सर्वसमिका VI)",
          "meaning_en": "Cube of a sum (Identity VI)",
          "example_hi": "(102)^3 = (100+2)^3 = 1061208",
          "example_en": "(102)^3 = (100+2)^3 = 1061208"
        },
        {
          "latex": "(x - y)^3 = x^3 - y^3 - 3xy(x - y)",
          "meaning_hi": "अंतर का घन (सर्वसमिका VII)",
          "meaning_en": "Cube of a difference (Identity VII)",
          "example_hi": "(99)^3 = (100-1)^3 = 970299",
          "example_en": "(99)^3 = (100-1)^3 = 970299"
        },
        {
          "latex": "x^3 + y^3 = (x + y)(x^2 - xy + y^2)",
          "meaning_hi": "दो घनों का योग गुणनखंड",
          "meaning_en": "Sum of two cubes factorisation",
          "example_hi": "27y^3 + 125z^3 = (3y+5z)(9y^2-15yz+25z^2)",
          "example_en": "27y^3 + 125z^3 = (3y+5z)(9y^2-15yz+25z^2)"
        },
        {
          "latex": "x^3 - y^3 = (x - y)(x^2 + xy + y^2)",
          "meaning_hi": "दो घनों का अंतर गुणनखंड",
          "meaning_en": "Difference of two cubes factorisation",
          "example_hi": "64m^3 - 343n^3 = (4m-7n)(16m^2+28mn+49n^2)",
          "example_en": "64m^3 - 343n^3 = (4m-7n)(16m^2+28mn+49n^2)"
        },
        {
          "latex": "x^3 + y^3 + z^3 - 3xyz = (x+y+z)(x^2+y^2+z^2-xy-yz-zx)",
          "meaning_hi": "सर्वसमिका VIII (यदि x+y+z = 0 तो x^3+y^3+z^3 = 3xyz)",
          "meaning_en": "Identity VIII (if x+y+z = 0 then x^3+y^3+z^3 = 3xyz)",
          "example_hi": "(-12)^3 + 7^3 + 5^3 = 3(-12)(7)(5) = -1260",
          "example_en": "(-12)^3 + 7^3 + 5^3 = 3(-12)(7)(5) = -1260"
        }
      ]
    },
    "concept_md_hi": "### सर्वसमिका VIII का विशेष वैकल्पिक रूप (NCERT Ex 2.5 Q12 — 5-अंक का पक्का प्रश्न!)\nसिद्ध करें कि:\n$$x^3 + y^3 + z^3 - 3xyz = \\frac{1}{2}(x + y + z)\\left[(x - y)^2 + (y - z)^2 + (z - x)^2\\right]$$\n**सरल प्रमाण (दायाँ पक्ष से):**\n1. कोष्ठक के तीनों वर्ग खोलें: $(x^2 - 2xy + y^2) + (y^2 - 2yz + z^2) + (z^2 - 2zx + x^2)$\n2. जोड़ने पर: $2x^2 + 2y^2 + 2z^2 - 2xy - 2yz - 2zx = 2(x^2 + y^2 + z^2 - xy - yz - zx)$\n3. बाहर $\\frac{1}{2}$ से $2$ कट जाता है और बायाँ पक्ष $(x+y+z)(x^2+y^2+z^2-xy-yz-zx) = x^3 + y^3 + z^3 - 3xyz$ सिद्ध हो जाता है!",
    "concept_md_en": "### Famous Alternative Form of Identity VIII (NCERT Ex 2.5 Q12)\nVerify:\n$$x^3 + y^3 + z^3 - 3xyz = \\frac{1}{2}(x + y + z)\\left[(x - y)^2 + (y - z)^2 + (z - x)^2\\right]$$\nExpanding the bracket gives $2(x^2 + y^2 + z^2 - xy - yz - zx)$; multiplying by $\\frac{1}{2}$ cancels the $2$ and recovers the LHS exactly!",
    "exam_tip_hi": "$x^3 + y^3$ और $x^3 - y^3$ के चिह्न याद रखने का सूत्र: पहले छोटे कोष्ठक में **समान चिह्न**, और बड़े कोष्ठक के बीच वाले पद में **उल्टा चिह्न** (जैसे $x^3 + y^3$ में $-xy$, और $x^3 - y^3$ में $+xy$)!",
    "exam_tip_en": "Sign rule for cubes: first bracket keeps the **same sign**, middle term of second bracket takes the **opposite sign** ($x^3+y^3$ has $-xy$; $x^3-y^3$ has $+xy$)!",
    "glossary_terms": [
      {
        "term_hi": "बीजीय सर्वसमिका (Algebraic Identity)",
        "term_en": "Algebraic Identity",
        "pronunciation_hi": "बी-जीय सर्व-स-मि-का",
        "definition_hi": "ऐसा बीजीय समीकरण जो चरों के **सभी** वास्तविक मानों के लिए सदैव सत्य होता है।",
        "definition_en": "An algebraic equation that holds true for ALL real values of the variables involved."
      },
      {
        "term_hi": "त्रिपदी का वर्ग",
        "term_en": "Square of a Trinomial",
        "pronunciation_hi": "त्रि-प-दी का वर्ग",
        "definition_hi": "$(x + y + z)^2 = x^2 + y^2 + z^2 + 2xy + 2yz + 2zx$।",
        "definition_en": "Expansion of $(x + y + z)^2$ into three squares plus three double cross-products."
      }
    ],
    "quick_check": {
      "q_hi": "बिना वास्तव में घन निकाले $(28)^3 + (-15)^3 + (-13)^3$ का मान क्या होगा?",
      "q_en": "Without actually calculating cubes, evaluate $(28)^3 + (-15)^3 + (-13)^3$.",
      "answer_hi": "चूँकि $28 + (-15) + (-13) = 0$, अतः मान $= 3(28)(-15)(-13) = 16380$।",
      "answer_en": "Since $28 + (-15) + (-13) = 0$, value $= 3(28)(-15)(-13) = 16380$."
    }
  },
  {
    "id": "math9-2-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (NCERT/SCERT बिहार) के संपूर्ण अभ्यास हल एवं मुख्य उदाहरण (Ex 2.1–2.5)",
    "heading_en": "5. Complete NCERT / SCERT Bihar Textbook Exercises & Solved Examples (Ex 2.1–2.5)",
    "analogy_hi": "प्रश्नावली 2.1 से 2.5 तक हर महत्वपूर्ण प्रश्न का सटीक हल और सूत्र-कुंजी नीचे सारणीबद्ध है — परीक्षा से एक दिन पहले बस इसे दोहरा लें!",
    "analogy_en": "Every key problem across NCERT/SCERT Exercises 2.1–2.5 is summarized below with its exact method and final answer!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "NCERT/SCERT प्रश्नावली 2.1 से 2.5 — संपूर्ण अभ्यास हल कुंजी",
      "title_en": "NCERT/SCERT Exercises 2.1 to 2.5 — Complete Solution Key",
      "headers_hi": [
        "प्रश्नावली",
        "मुख्य पाठ्यपुस्तक प्रश्न",
        "प्रयुक्त नियम",
        "सटीक अंतिम उत्तर"
      ],
      "headers_en": [
        "Exercise",
        "Key Textbook Problem",
        "Rule Used",
        "Exact Final Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "Ex 2.1 Q2(ii)",
            "2 − x² + x³ में x² का गुणांक लिखें",
            "चिह्न सहित गुणांक पढ़ें",
            "−1"
          ],
          "cells_en": [
            "Ex 2.1 Q2(ii)",
            "Coefficient of x^2 in 2 - x^2 + x^3",
            "Read coefficient with sign",
            "-1"
          ]
        },
        {
          "cells_hi": [
            "Ex 2.2 Q1(iii)",
            "p(x) = 5x − 4x² + 3 का x = 2 पर मान",
            "5(2) − 4(4) + 3 = 10 − 16 + 3",
            "−3"
          ],
          "cells_en": [
            "Ex 2.2 Q1(iii)",
            "Value of p(x) = 5x - 4x^2 + 3 at x = 2",
            "5(2) - 4(4) + 3 = 10 - 16 + 3",
            "-3"
          ]
        },
        {
          "cells_hi": [
            "Ex 2.2 Q4(iii)",
            "p(x) = 2x + 5 का शून्यक ज्ञात करें",
            "2x + 5 = 0 हल करें",
            "x = −5 / 2"
          ],
          "cells_en": [
            "Ex 2.2 Q4(iii)",
            "Find zero of p(x) = 2x + 5",
            "Solve 2x + 5 = 0",
            "x = -5 / 2"
          ]
        },
        {
          "cells_hi": [
            "Ex 2.3 Q2",
            "x³ − ax² + 6x − a को x − a से भाग पर शेषफल",
            "शेषफल प्रमेय p(a)",
            "5a"
          ],
          "cells_en": [
            "Ex 2.3 Q2",
            "Remainder when x^3 - ax^2 + 6x - a divided by x - a",
            "Remainder Theorem p(a)",
            "5a"
          ]
        },
        {
          "cells_hi": [
            "Ex 2.4 Q3(iii)",
            "kx² − √2x + 1 का गुणनखंड x − 1 है; k = ?",
            "p(1) = 0 ⇒ k − √2 + 1 = 0",
            "k = √2 − 1"
          ],
          "cells_en": [
            "Ex 2.4 Q3(iii)",
            "x - 1 is factor of kx^2 - √2x + 1; find k",
            "p(1) = 0 => k - √2 + 1 = 0",
            "k = √2 - 1"
          ]
        },
        {
          "cells_hi": [
            "Ex 2.4 Q5(ii)",
            "x³ − 3x² − 9x − 5 का गुणनखंड करें",
            "p(−1) = 0 ⇒ (x+1)(x²−4x−5)",
            "(x + 1)²(x − 5)"
          ],
          "cells_en": [
            "Ex 2.4 Q5(ii)",
            "Factorise x^3 - 3x^2 - 9x - 5",
            "p(-1) = 0 => (x+1)(x^2-4x-5)",
            "(x + 1)^2 (x - 5)"
          ]
        },
        {
          "cells_hi": [
            "Ex 2.5 Q2(i)",
            "103 × 107 का मान सर्वसमिका से निकालें",
            "(100+3)(100+7) = 10000+1000+21",
            "11021"
          ],
          "cells_en": [
            "Ex 2.5 Q2(i)",
            "Evaluate 103 x 107 via identity",
            "(100+3)(100+7) = 10000+1000+21",
            "11021"
          ]
        },
        {
          "cells_hi": [
            "Ex 2.5 Q11",
            "27x³ + y³ + z³ − 9xyz का गुणनखंड करें",
            "सर्वसमिका VIII: (3x)³+y³+z³−3(3x)yz",
            "(3x+y+z)(9x²+y²+z²−3xy−yz−3zx)"
          ],
          "cells_en": [
            "Ex 2.5 Q11",
            "Factorise 27x^3 + y^3 + z^3 - 9xyz",
            "Identity VIII with a=3x, b=y, c=z",
            "(3x+y+z)(9x^2+y^2+z^2-3xy-yz-3zx)"
          ]
        }
      ]
    },
    "concept_md_hi": "### Ex 2.5 का महत्वपूर्ण गुणनखंड हल (Q8 & Q15)\n1. **$8a^3 + b^3 + 12a^2b + 6ab^2$ का गुणनखंड:**\n   $$= (2a)^3 + b^3 + 3(2a)(b)(2a + b) = (2a + b)^3 = (2a + b)(2a + b)(2a + b)$$\n2. **आयत की संभावित लंबाई व चौड़ाई (क्षेत्रफल $= 25a^2 - 35a + 12$):**\n   मध्य पद तोड़ने पर $25 \\times 12 = 300 = (-15)(-20)$:\n   $$25a^2 - 20a - 15a + 12 = 5a(5a - 4) - 3(5a - 4) = (5a - 4)(5a - 3)$$\n   अतः संभावित लंबाई $= 5a - 3$ तथा चौड़ाई $= 5a - 4$।",
    "concept_md_en": "### Key Worked Factorisations from Ex 2.5 (Q8 & Q15)\n1. $8a^3 + b^3 + 12a^2b + 6ab^2 = (2a + b)^3$.\n2. **Rectangle dimensions for area $25a^2 - 35a + 12$:**\n   Split $-35a = -20a - 15a$ to get $(5a - 4)(5a - 3)$ as possible length and breadth!",
    "exam_tip_hi": "घनाभ (Cuboid) का आयतन $12ky^2 + 8ky - 20k$ दिया हो तो पहले उभयनिष्ठ $4k$ बाहर निकालें: $4k(3y^2 + 2y - 5) = 4k(3y + 5)(y - 1)$ — यही तीनों विमाएँ हैं!",
    "exam_tip_en": "For cuboid volume $12ky^2 + 8ky - 20k$, pull out GCF $4k$ first: $4k(3y+5)(y-1)$ gives all 3 dimensions cleanly!",
    "glossary_terms": [
      {
        "term_hi": "त्रिघात बहुपद (Cubic Polynomial)",
        "term_en": "Cubic Polynomial",
        "pronunciation_hi": "त्रि-घात ब-हु-पद",
        "definition_hi": "घात $3$ का बहुपद $ax^3 + bx^2 + cx + d$ ($a \\neq 0$), जिसके अधिकतम $3$ वास्तविक शून्यक हो सकते हैं।",
        "definition_en": "A degree-3 polynomial $ax^3 + bx^2 + cx + d$ ($a \\neq 0$), having at most 3 real zeroes."
      },
      {
        "term_hi": "शून्य बहुपद (Zero Polynomial)",
        "term_en": "Zero Polynomial",
        "pronunciation_hi": "शू-न्य ब-हु-पद",
        "definition_hi": "अचर बहुपद $p(x) = 0$, जिसकी घात परिभाषित नहीं होती।",
        "definition_en": "The constant polynomial $0$, whose degree is not defined."
      }
    ],
    "quick_check": {
      "q_hi": "$x^2 - \\frac{y^2}{100}$ का गुणनखंड क्या होगा?",
      "q_en": "Factorise $x^2 - \\frac{y^2}{100}$.",
      "answer_hi": "$\\left(x + \\frac{y}{10}\\right)\\left(x - \\frac{y}{10}\\right)$।",
      "answer_en": "$\\left(x + \\frac{y}{10}\\right)\\left(x - \\frac{y}{10}\\right)$."
    }
  },
  {
    "id": "math9-2-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड कक्षा 9 वार्षिक परीक्षा प्रश्न बैंक एवं मॉडल प्रश्नोत्तर",
    "heading_en": "6. Bihar Board Class 9 Annual Exam Question Bank & Model Q&A",
    "analogy_hi": "अध्याय 2 (बहुपद) कक्षा 9 गणित का सबसे अधिक भार ($12$ अंक) वाला अध्याय है — इसके प्रश्न OMR, लघु और दीर्घ तीनों खंडों में आते हैं!",
    "analogy_en": "Polynomials carries the highest weightage ($12$ marks) in Class 9 Part 1 — appearing across OMR, 2-mark, and 5-mark sections!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB कक्षा 9 वार्षिक परीक्षा — बहुपद मॉडल प्रश्न बैंक",
      "title_en": "BSEB Class 9 Annual Exam — Polynomials Model Question Bank",
      "headers_hi": [
        "श्रेणी",
        "संभावित परीक्षा प्रश्न",
        "अंक",
        "तुरंत जाँच कुंजी"
      ],
      "headers_en": [
        "Category",
        "High-Yield Exam Question",
        "Marks",
        "Instant Answer Key"
      ],
      "rows": [
        {
          "cells_hi": [
            "OMR 1",
            "शून्य बहुपद की घात क्या होती है?",
            "1M",
            "परिभाषित नहीं (Not defined)"
          ],
          "cells_en": [
            "OMR 1",
            "What is the degree of the zero polynomial?",
            "1M",
            "Not defined"
          ]
        },
        {
          "cells_hi": [
            "OMR 2",
            "अचर बहुपद 7 की घात कितनी है?",
            "1M",
            "0"
          ],
          "cells_en": [
            "OMR 2",
            "Degree of constant polynomial 7?",
            "1M",
            "0"
          ]
        },
        {
          "cells_hi": [
            "OMR 3",
            "यदि x + y + z = 0 तो x³ + y³ + z³ = ?",
            "1M",
            "3xyz"
          ],
          "cells_en": [
            "OMR 3",
            "If x + y + z = 0, then x^3 + y^3 + z^3 = ?",
            "1M",
            "3xyz"
          ]
        },
        {
          "cells_hi": [
            "लघु (2M)",
            "6x² + 5x − 6 का गुणनखंड कीजिए।",
            "2M",
            "(2x + 3)(3x − 2)"
          ],
          "cells_en": [
            "Short (2M)",
            "Factorise 6x^2 + 5x - 6.",
            "2M",
            "(2x + 3)(3x - 2)"
          ]
        },
        {
          "cells_hi": [
            "दीर्घ (5M)",
            "गुणनखंड प्रमेय से x³ − 3x² − 9x − 5 का गुणनखंड करें।",
            "5M",
            "(x + 1)²(x − 5)"
          ],
          "cells_en": [
            "Long (5M)",
            "Factorise x^3 - 3x^2 - 9x - 5 by Factor Theorem.",
            "5M",
            "(x + 1)^2 (x - 5)"
          ]
        }
      ]
    },
    "concept_md_hi": "### परीक्षा में पूरे 12/12 अंक पाने के स्वर्णिम नियम\n- **गुणनखंड जाँचें:** उत्तर आने पर मन में अंतिम दो पदों को गुणा करके मूल अचर पद से मिला लें — जैसे $(2x + 3)(3x - 2)$ में $3 \\times (-2) = -6$ (बिल्कुल सही!)।\n- **सर्वसमिका लिखना न भूलें:** बिना सर्वसमिका का नाम/सूत्र लिखे सीधे गुणा करने पर परीक्षा में अंक कटते हैं।",
    "concept_md_en": "### Golden Rules to Score 12/12\n- **Always back-check factors:** Multiply constant terms of your factors to verify the original constant term.\n- **Always state the identity used:** Direct multiplication without citing the algebraic identity loses marks.",
    "exam_tip_hi": "यदि $x + \\frac{1}{x} = k$ दिया हो, तो $x^2 + \\frac{1}{x^2} = k^2 - 2$ तथा $x^3 + \\frac{1}{x^3} = k^3 - 3k$ होता है!",
    "exam_tip_en": "If $x + \\frac{1}{x} = k$, then $x^2 + \\frac{1}{x^2} = k^2 - 2$ and $x^3 + \\frac{1}{x^3} = k^3 - 3k$!",
    "glossary_terms": [
      {
        "term_hi": "रैखिक बहुपद (Linear Polynomial)",
        "term_en": "Linear Polynomial",
        "pronunciation_hi": "रै-खिक ब-हु-पद",
        "definition_hi": "घात $1$ का बहुपद $ax + b$ ($a \\neq 0$), जिसका एकमात्र शून्यक $-\\frac{b}{a}$ होता है।",
        "definition_en": "A polynomial of degree $1$, $ax + b$ ($a \\neq 0$), with unique zero $-\\frac{b}{a}$."
      },
      {
        "term_hi": "द्विघात बहुपद (Quadratic Polynomial)",
        "term_en": "Quadratic Polynomial",
        "pronunciation_hi": "द्वि-घात ब-हु-पद",
        "definition_hi": "घात $2$ का बहुपद $ax^2 + bx + c$ ($a \\neq 0$)।",
        "definition_en": "A polynomial of degree $2$, $ax^2 + bx + c$ ($a \\neq 0$)."
      }
    ],
    "quick_check": {
      "q_hi": "यदि $p(x) = x^2 - 2\\sqrt{2}x + 1$ हो, तो $p(2\\sqrt{2})$ का मान क्या होगा?",
      "q_en": "If $p(x) = x^2 - 2\\sqrt{2}x + 1$, what is $p(2\\sqrt{2})$?",
      "answer_hi": "$(2\\sqrt{2})^2 - (2\\sqrt{2})(2\\sqrt{2}) + 1 = 8 - 8 + 1 = 1$।",
      "answer_en": "$8 - 8 + 1 = 1$."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [
    {
      "latex": "(x + y + z)^2 = x^2 + y^2 + z^2 + 2xy + 2yz + 2zx",
      "label_hi": "त्रिपदी का वर्ग (सर्वसमिका V)",
      "label_en": "Square of a Trinomial",
      "when_to_use_hi": "तीन पदों के योग/अंतर का वर्ग खोलने या गुणनखंड करने में",
      "when_to_use_en": "Expanding or factoring squares of 3-term expressions"
    },
    {
      "latex": "(x \\pm y)^3 = x^3 \\pm y^3 \\pm 3xy(x \\pm y)",
      "label_hi": "द्विपदी का घन (सर्वसमिका VI व VII)",
      "label_en": "Cube of Binomial Sum/Difference",
      "when_to_use_hi": "(99)^3, (102)^3 या घन विस्तार करने में",
      "when_to_use_en": "Evaluating cubes like 99^3, 102^3 and expanding binomial cubes"
    },
    {
      "latex": "x^3 \\pm y^3 = (x \\pm y)(x^2 \\mp xy + y^2)",
      "label_hi": "दो घनों का योग एवं अंतर",
      "label_en": "Sum & Difference of Two Cubes",
      "when_to_use_hi": "27y^3 + 125z^3 या 64m^3 - 343n^3 के गुणनखंड में",
      "when_to_use_en": "Factorising sums and differences of cubes"
    },
    {
      "latex": "x^3 + y^3 + z^3 - 3xyz = (x+y+z)(x^2+y^2+z^2-xy-yz-zx)",
      "label_hi": "सर्वसमिका VIII (x+y+z=0 पर 3xyz)",
      "label_en": "Identity VIII (3xyz when x+y+z=0)",
      "when_to_use_hi": "तीन घनों के योग व 27x^3+y^3+z^3-9xyz गुणनखंड में",
      "when_to_use_en": "Evaluating 3-cube sums and factoring cubic trinomials"
    }
  ],
  "key_dates_or_facts": [
    {
      "tag": "Degree 0",
      "fact_hi": "शून्येतर अचर बहुपद (जैसे 5, −9) की घात 0 होती है, जबकि शून्य बहुपद (0) की घात अपरिभाषित।",
      "fact_en": "Non-zero constant has degree 0; zero polynomial has undefined degree."
    },
    {
      "tag": "p(a) = 0",
      "fact_hi": "शेषफल प्रमेय से शेषफल p(a) और गुणनखंड प्रमेय से (x − a) गुणनखंड ⇔ p(a) = 0।",
      "fact_en": "Remainder is p(a); (x - a) is a factor iff p(a) = 0."
    },
    {
      "tag": "Cubic Trap",
      "fact_hi": "यदि x + y + z = 0 हो, तो सीधे x³ + y³ + z³ = 3xyz लगाएँ।",
      "fact_en": "Whenever x + y + z = 0, immediately apply x^3 + y^3 + z^3 = 3xyz."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "x + 1/x या √x + 2 को बहुपद मान लेना।",
      "mistake_en": "Treating x + 1/x or √x + 2 as polynomials.",
      "fix_hi": "चर की घात पूर्ण संख्या (0, 1, 2, ...) होनी चाहिए; −1 और 1/2 पूर्ण संख्या नहीं हैं।",
      "fix_en": "Variable exponents must be whole numbers (0, 1, 2, ...); -1 and 1/2 disqualify them."
    },
    {
      "mistake_hi": "(x + 2) से भाग देते समय p(+2) निकाल लेना।",
      "mistake_en": "Evaluating p(+2) instead of p(-2) when dividing by (x + 2).",
      "fix_hi": "हमेशा भाजक x + 2 = 0 से x = −2 निकालकर p(−2) रखें।",
      "fix_en": "Always solve divisor = 0 first: x + 2 = 0 => x = -2, so evaluate p(-2)."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "बहुपद पहचान, घात, गुणांक व शून्यक OMR",
      "topic_en": "Polynomial Test, Degree, Coefficient & Zeroes",
      "years": [
        "Model 2023",
        "Model 2024",
        "Model 2025"
      ],
      "expected_marks": 4
    },
    {
      "topic_hi": "शेषफल व गुणनखंड प्रमेय से अज्ञात k निकालना",
      "topic_en": "Remainder/Factor Theorem & Finding k",
      "years": [
        "Model 2023",
        "Model 2024",
        "Model 2025"
      ],
      "expected_marks": 3
    },
    {
      "topic_hi": "त्रिघात गुणनखंड एवं सर्वसमिका VIII (Ex 2.4–2.5)",
      "topic_en": "Cubic Factorisation & Identity VIII",
      "years": [
        "Model 2024",
        "Model 2025"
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
  'bseb-9-math-ch2',
  3,
  'छात्र बहुपद की पहचान, घात व शून्यक ज्ञात कर सकेंगे, शेषफल व गुणनखंड प्रमेय लागू कर सकेंगे तथा द्विघात-त्रिघात बहुपदों का गुणनखंड व बीजीय सर्वसमिकाओं का प्रयोग कर सकेंगे।',
  'Students will identify polynomials, degrees, and zeroes, apply Remainder and Factor Theorems, factorise quadratics and cubics, and apply all 8 algebraic identities.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "बहुपद की पहचान, घात, गुणांक व शून्यक",
    "phase_en": "Polynomial Definition, Degree, Coefficients & Zeroes",
    "teacher_action_hi": "बोर्ड पर 6 व्यंजक लिखकर छात्रों से छँटवाएँ कि कौन बहुपद हैं और क्यों नहीं; फिर रैखिक बहुपद ax+b का शून्यक −b/a समझाएँ।",
    "teacher_action_en": "Write 6 expressions on the board and let students filter polynomials vs non-polynomials; then derive linear zero -b/a.",
    "student_check_hi": "पूछें: 2 − x² + x³ में x² का गुणांक व बहुपद की घात क्या है?",
    "student_check_en": "Check: State the coefficient of x^2 and degree of 2 - x^2 + x^3."
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "शेषफल प्रमेय, गुणनखंड प्रमेय एवं त्रिघात गुणनखंड",
    "phase_en": "Remainder Theorem, Factor Theorem & Cubic Factorisation",
    "teacher_action_hi": "एक ही बहुपद पर लंबा भाग और शेषफल प्रमेय दोनों दिखाकर समय-बचत समझाएँ; फिर x³ − 3x² − 9x − 5 को गुणनखंड प्रमेय से हल कराएँ।",
    "teacher_action_en": "Compare long division with Remainder Theorem on one polynomial; then walk through factorising x^3 - 3x^2 - 9x - 5.",
    "student_check_hi": "छात्रों से 6x² + 5x − 6 का मध्य पद तोड़कर गुणनखंड करवाएँ।",
    "student_check_en": "Have students factorise 6x^2 + 5x - 6 by splitting the middle term."
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "बीजीय सर्वसमिकाएँ V से VIII (Ex 2.5)",
    "phase_en": "Algebraic Identities V to VIII",
    "teacher_action_hi": "(x+y)³, (x−y)³ व x³+y³+z³−3xyz लिखकर (−12)³ + 7³ + 5³ = −1260 का 5-सेकंड चमत्कार दिखाएँ।",
    "teacher_action_en": "Present cubic identities and demonstrate the 5-second solution of (-12)^3 + 7^3 + 5^3 = -1260.",
    "student_check_hi": "पूछें: 103 × 107 और 99³ को किस सर्वसमिका से हल करेंगे?",
    "student_check_en": "Ask: Which identities evaluate 103 x 107 and 99^3?"
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड कुंजी (बहुपद)",
    "heading_en": "Blackboard Key (Polynomials)",
    "points_hi": [
      "चर की घात ∈ {0, 1, 2, ...} | अचर घात = 0 | शून्य बहुपद घात अपरिभाषित",
      "शेषफल प्रमेय: (x − a) से भाग पर शेषफल = p(a); गुणनखंड ⇔ p(a) = 0",
      "(x ± y)³ = x³ ± y³ ± 3xy(x ± y) | x³ ± y³ = (x ± y)(x² ∓ xy + y²)",
      "यदि x + y + z = 0 ⇒ x³ + y³ + z³ = 3xyz"
    ],
    "points_en": [
      "Exponents in {0, 1, 2, ...} | Constant degree = 0 | Zero poly undefined",
      "Remainder Theorem: R = p(a) | Factor Theorem: (x - a) | p(x) <=> p(a) = 0",
      "(x +/- y)^3 = x^3 +/- y^3 +/- 3xy(x +/- y) | x^3 +/- y^3 = (x +/- y)(x^2 -/+ xy + y^2)",
      "If x + y + z = 0 => x^3 + y^3 + z^3 = 3xyz"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "सर्वसमिका रिले रेस (Identity Relay)",
    "title_en": "Algebraic Identity Relay",
    "materials_hi": "चाक और ब्लैकबोर्ड के दो खंड",
    "materials_en": "Chalk and two blackboard halves",
    "steps_hi": "कक्षा को दो टीमों में बाँटें; शिक्षक बायाँ पक्ष (जैसे x³ − y³, (x+y+z)², 104×96) बोलेंगे और प्रत्येक टीम का छात्र 15 सेकंड में दायाँ पक्ष लिखकर अंक जीतेगा।",
    "steps_en": "Split the class into two teams; teacher calls an expression (x^3 - y^3, (x+y+z)^2, 104x96) and team members race to write its exact expansion in 15 seconds."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "p(x) = 2x² − 3x + 5 के लिए p(0), p(1), p(−1) ज्ञात करें तथा 3x + 7 का शून्यक लिखें।",
    "task_en": "Evaluate p(0), p(1), p(-1) for p(x) = 2x^2 - 3x + 5 and find the zero of 3x + 7."
  },
  {
    "level": "BOARD",
    "task_hi": "12x² − 7x + 1 व 6x² + 5x − 6 का गुणनखंड करें तथा (99)³ का मान सर्वसमिका से निकालें।",
    "task_en": "Factorise 12x^2 - 7x + 1 and 6x^2 + 5x - 6, and evaluate 99^3 via identity."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "गुणनखंड प्रमेय से 2y³ + y² − 2y − 1 का गुणनखंड करें तथा 27x³ + y³ + z³ − 9xyz को गुणनखंडित करें।",
    "task_en": "Factorise 2y^3 + y^2 - 2y - 1 using Factor Theorem and factorise 27x^3 + y^3 + z^3 - 9xyz."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र अचर बहुपद (जैसे 7) और शून्य बहुपद (0) दोनों की घात 0 लिख देते हैं।",
    "misconception_en": "Students write degree 0 for both constant polynomials (like 7) and the zero polynomial (0).",
    "correction_hi": "7 = 7x⁰ की घात 0 है, पर 0 = 0x⁰ = 0x⁵ = 0x¹⁰⁰ होने से शून्य बहुपद की घात अपरिभाषित है।",
    "correction_en": "7 = 7x^0 has degree 0, whereas 0 = 0x^1 = 0x^5 = ... makes the zero polynomial degree undefined."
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
    '10000027-0002-4000-8000-000000000001', 'bseb-9-math', 'bseb-9-math-ch2', 'Remainder & Factor Theorems', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Class 9',
    'शेषफल प्रमेय और गुणनखंड प्रमेय के कथन क्या हैं?',
    'State the Remainder Theorem and the Factor Theorem.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "बहुपद p(x) को (x − a) से भाग देने पर शेषफल प्रमेय व गुणनखंड प्रमेय क्या कहते हैं?",
  "front_en": "What do the Remainder Theorem and Factor Theorem say for p(x) and (x - a)?",
  "back_hi": "शेषफल प्रमेय: शेषफल = p(a)। गुणनखंड प्रमेय: (x − a), p(x) का गुणनखंड है ⇔ p(a) = 0।",
  "back_en": "Remainder Theorem: Remainder = p(a). Factor Theorem: (x - a) is a factor of p(x) <=> p(a) = 0.",
  "mnemonic_hi": "शेषफल शून्य आया ⇒ गुणनखंड पक्का पाया!",
  "mnemonic_en": "Zero remainder => guaranteed factor!",
  "formula_latex": "R = p(a), \\qquad (x - a) \\mid p(x) \\iff p(a) = 0"
}$json$::jsonb,
    true
  ),
  (
    '10000027-0002-4000-8000-000000000002', 'bseb-9-math', 'bseb-9-math-ch2', 'Identity VIII Special Case', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Class 9',
    'सर्वसमिका VIII लिखें और बताएँ कि x + y + z = 0 होने पर क्या प्राप्त होता है?',
    'State Identity VIII and its special result when x + y + z = 0.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "x³ + y³ + z³ − 3xyz का सूत्र क्या है, और यदि x + y + z = 0 हो तो क्या होगा?",
  "front_en": "Write the identity for x^3 + y^3 + z^3 - 3xyz and its result when x + y + z = 0.",
  "back_hi": "x³ + y³ + z³ − 3xyz = (x+y+z)(x²+y²+z²−xy−yz−zx)। यदि x+y+z = 0, तो x³ + y³ + z³ = 3xyz।",
  "back_en": "x^3+y^3+z^3-3xyz = (x+y+z)(x^2+y^2+z^2-xy-yz-zx). When x+y+z = 0, x^3+y^3+z^3 = 3xyz.",
  "mnemonic_hi": "तीनों का योग शून्य ⇒ घनों का योग 3xyz!",
  "mnemonic_en": "Sum of three is zero => sum of cubes is 3xyz!",
  "formula_latex": "x + y + z = 0 \\implies x^3 + y^3 + z^3 = 3xyz"
}$json$::jsonb,
    true
  ),
  (
    '10000027-0002-4000-8000-000000000003', 'bseb-9-math', 'bseb-9-math-ch2', 'Algebraic Identities Match', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB Class 9',
    'प्रत्येक बीजीय व्यंजक को उसके सटीक विस्तार/गुणनखंड से मिलाएँ:',
    'Match each algebraic expression with its exact expansion or factorisation:',
    NULL, NULL,
    'चिह्नों पर विशेष ध्यान दें: x³ + y³ में −xy और x³ − y³ में +xy आता है।', 'Watch the middle sign: x^3 + y^3 has -xy while x^3 - y^3 has +xy.',
    'चारों मानक कक्षा 9 बीजीय सर्वसमिकाएँ सीधे मेल खाती हैं।', 'All four standard Class 9 algebraic identities match 1:1.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "सही सर्वसमिका जोड़े मिलाएँ",
  "instruction_en": "Match each expression to its exact identity",
  "pairs": [
    {
      "id": "py-m1",
      "left_hi": "x² − y²",
      "left_en": "x^2 - y^2",
      "right_hi": "(x + y)(x − y)",
      "right_en": "(x + y)(x - y)"
    },
    {
      "id": "py-m2",
      "left_hi": "(x + y)³",
      "left_en": "(x + y)^3",
      "right_hi": "x³ + y³ + 3xy(x + y)",
      "right_en": "x^3 + y^3 + 3xy(x + y)"
    },
    {
      "id": "py-m3",
      "left_hi": "x³ + y³",
      "left_en": "x^3 + y^3",
      "right_hi": "(x + y)(x² − xy + y²)",
      "right_en": "(x + y)(x^2 - xy + y^2)"
    },
    {
      "id": "py-m4",
      "left_hi": "x³ − y³",
      "left_en": "x^3 - y^3",
      "right_hi": "(x − y)(x² + xy + y²)",
      "right_en": "(x - y)(x^2 + xy + y^2)"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000027-0002-4000-8000-000000000004', 'bseb-9-math', 'bseb-9-math-ch2', 'Polynomial Parts Diagram', 'PRACTICE', 'DIAGRAM_LABEL', 'BOARD', 'BSEB Class 9',
    'बहुपद $p(x) = 4x^3 - 7x^2 + 2x - 5$ की आकृति में (1), (2) और (3) के सही मान चुनें:',
    'Identify labels (1), (2), and (3) for the polynomial $p(x) = 4x^3 - 7x^2 + 2x - 5$:',
    NULL, NULL,
    'उच्चतम घात $3$, $x^2$ का गुणांक चिह्न सहित $-7$, और अचर पद $-5$ है।', 'Degree is $3$, coefficient of $x^2$ is $-7$ (with sign), and constant term is $-5$.',
    'इस त्रिघात बहुपद की घात $3$, $x^2$ का गुणांक $-7$ तथा अचर पद $-5$ है।', 'This cubic polynomial has degree $3$, $x^2$ coefficient $-7$, and constant term $-5$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "DIAGRAM_LABEL",
  "instruction_hi": "बहुपद के अंकित भागों (1), (2) व (3) को पहचानें",
  "instruction_en": "Identify labeled parts (1), (2), and (3) of the polynomial",
  "diagram": {
    "type": "SVG_DIAGRAM",
    "title_hi": "बहुपद p(x) = 4x³ − 7x² + 2x − 5 के भाग पहचानें",
    "title_en": "Identify Parts of p(x) = 4x^3 - 7x^2 + 2x - 5",
    "caption_hi": "(1) बहुपद की घात, (2) x² का गुणांक, (3) अचर पद पहचानें।",
    "caption_en": "Identify (1) degree, (2) coefficient of x^2, (3) constant term.",
    "viewBox": "0 0 580 220",
    "elements": [
      {
        "kind": "rect",
        "x": 35,
        "y": 75,
        "width": 115,
        "height": 60,
        "rx": 8,
        "fill": "#EFF6FF",
        "stroke": "#1E3A8A",
        "strokeWidth": 2
      },
      {
        "kind": "label",
        "x": 92,
        "y": 112,
        "text_hi": "4x³",
        "text_en": "4x^3",
        "fill": "#1E3A8A",
        "fontSize": 20,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "rect",
        "x": 170,
        "y": 75,
        "width": 115,
        "height": 60,
        "rx": 8,
        "fill": "#FEF2F2",
        "stroke": "#DC2626",
        "strokeWidth": 2
      },
      {
        "kind": "label",
        "x": 227,
        "y": 112,
        "text_hi": "− 7x²",
        "text_en": "- 7x^2",
        "fill": "#B91C1C",
        "fontSize": 20,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "rect",
        "x": 305,
        "y": 75,
        "width": 115,
        "height": 60,
        "rx": 8,
        "fill": "#ECFDF5",
        "stroke": "#059669",
        "strokeWidth": 2
      },
      {
        "kind": "label",
        "x": 362,
        "y": 112,
        "text_hi": "+ 2x",
        "text_en": "+ 2x",
        "fill": "#047857",
        "fontSize": 20,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "rect",
        "x": 440,
        "y": 75,
        "width": 105,
        "height": 60,
        "rx": 8,
        "fill": "#FFFBEB",
        "stroke": "#D97706",
        "strokeWidth": 2
      },
      {
        "kind": "label",
        "x": 492,
        "y": 112,
        "text_hi": "− 5",
        "text_en": "- 5",
        "fill": "#B45309",
        "fontSize": 20,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "circle",
        "cx": 110,
        "cy": 38,
        "r": 16,
        "fill": "#EFF6FF",
        "stroke": "#1E3A8A",
        "strokeWidth": 1.8
      },
      {
        "kind": "label",
        "x": 110,
        "y": 43,
        "text_hi": "(1)",
        "text_en": "(1)",
        "fill": "#1E3A8A",
        "fontSize": 13,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "circle",
        "cx": 227,
        "cy": 174,
        "r": 16,
        "fill": "#FEF2F2",
        "stroke": "#DC2626",
        "strokeWidth": 1.8
      },
      {
        "kind": "label",
        "x": 227,
        "y": 179,
        "text_hi": "(2)",
        "text_en": "(2)",
        "fill": "#B91C1C",
        "fontSize": 13,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "circle",
        "cx": 492,
        "cy": 174,
        "r": 16,
        "fill": "#FFFBEB",
        "stroke": "#D97706",
        "strokeWidth": 1.8
      },
      {
        "kind": "label",
        "x": 492,
        "y": 179,
        "text_hi": "(3)",
        "text_en": "(3)",
        "fill": "#B45309",
        "fontSize": 13,
        "anchor": "middle",
        "bold": true
      }
    ]
  },
  "hotspots": [
    {
      "id": "py-h1",
      "x": 110,
      "y": 38,
      "label_code": "1",
      "answer_hi": "घात = 3",
      "answer_en": "Degree = 3",
      "options_hi": [
        "घात = 3",
        "गुणांक = −7",
        "अचर पद = −5"
      ],
      "options_en": [
        "Degree = 3",
        "Coeff = -7",
        "Constant = -5"
      ]
    },
    {
      "id": "py-h2",
      "x": 227,
      "y": 174,
      "label_code": "2",
      "answer_hi": "गुणांक = −7",
      "answer_en": "Coeff = -7",
      "options_hi": [
        "घात = 3",
        "गुणांक = −7",
        "अचर पद = −5"
      ],
      "options_en": [
        "Degree = 3",
        "Coeff = -7",
        "Constant = -5"
      ]
    },
    {
      "id": "py-h3",
      "x": 492,
      "y": 174,
      "label_code": "3",
      "answer_hi": "अचर पद = −5",
      "answer_en": "Constant = -5",
      "options_hi": [
        "घात = 3",
        "गुणांक = −7",
        "अचर पद = −5"
      ],
      "options_en": [
        "Degree = 3",
        "Coeff = -7",
        "Constant = -5"
      ]
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000027-0002-4000-8000-000000000005', 'bseb-9-math', 'bseb-9-math-ch2', 'Cubic Sum Identity', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB Class 9',
    'सर्वसमिका $(x + y)^3$ के विस्तार को सही क्रम में व्यवस्थित करें:',
    'Assemble the binomial cube identity $(x + y)^3$ in exact order:',
    NULL, NULL,
    '(x + y)³ बराबर x³ + y³ + 3xy × (x + y)।', '(x + y)^3 equals x^3 + y^3 + 3xy times (x + y).',
    'सही सर्वसमिका: (x + y)³ = x³ + y³ + 3xy(x + y)।', 'Exact identity: (x + y)^3 = x^3 + y^3 + 3xy(x + y).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "सही प्रतीकों को जोड़कर (x + y)³ की सर्वसमिका बनाएँ",
  "prompt_en": "Order the tokens to build the (x + y)^3 identity",
  "grammar_formula": "(x + y)³ = x³ + y³ + 3xy(x + y)",
  "tokens": [
    "(x + y)³",
    "=",
    "x³",
    "+",
    "y³",
    "+",
    "3xy(x + y)"
  ],
  "distractors": [
    "−",
    "2xy",
    "3xy(x − y)"
  ],
  "correct_sentence": "(x + y)³ = x³ + y³ + 3xy(x + y)",
  "pronunciation_hi": "एक्स प्-लस वाई होल क्यूब ब-रा-बर एक्स क्यूब प्-लस वाई क्यूब प्-लस थ्री एक्स वाई इन-टू एक्स प्-लस वाई"
}$json$::jsonb,
    true
  ),
  (
    '10000027-0002-4000-8000-000000000006', 'bseb-9-math', 'bseb-9-math-ch2', 'Cuboid Dimensions Factorisation', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB Class 9',
    'मुजफ्फरपुर के एक पैकिंग बॉक्स (घनाभ) का आयतन बहुपद $V(x) = 3x^2 - 12x$ द्वारा दर्शाया गया है। बॉक्स की तीन संभावित विमाएँ (लंबाई, चौड़ाई, ऊँचाई) क्या होंगी?',
    'A packing box (cuboid) in Muzaffarpur has volume $V(x) = 3x^2 - 12x$. Choose its three possible dimensions (length, breadth, height):',
    NULL, NULL,
    '$3x^2 - 12x$ से उभयनिष्ठ गुणनखंड $3x$ बाहर निकालें: $3 \times x \times (x - 4)$।', 'Factor out GCF $3x$ from $3x^2 - 12x$: $3 \times x \times (x - 4)$.',
    '$3x^2 - 12x = 3 \cdot x \cdot (x - 4)$, अतः तीन विमाएँ $3$, $x$ तथा $(x - 4)$ हैं।', '$3x^2 - 12x = 3 \cdot x \cdot (x - 4)$, giving dimensions $3$, $x$, and $(x - 4)$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "PICTURE_GRAMMAR",
  "scene_title_hi": "पैकिंग बॉक्स की विमाएँ ज्ञात करें",
  "scene_title_en": "Find Packing Box Dimensions",
  "prompt_hi": "आयतन 3x² − 12x के सही तीन गुणनखंड (विमाएँ) चुनें:",
  "prompt_en": "Select the exact 3 factored dimensions for volume 3x^2 - 12x:",
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "3, x और (x + 4)",
      "label_en": "3, x and (x + 4)"
    },
    {
      "id": "c2",
      "icon": "Sigma",
      "label_hi": "3, x और (x − 4)",
      "label_en": "3, x and (x - 4)"
    },
    {
      "id": "c3",
      "icon": "List",
      "label_hi": "3x, x और 4",
      "label_en": "3x, x and 4"
    },
    {
      "id": "c4",
      "icon": "PenTool",
      "label_hi": "x, (x − 3) और (x − 4)",
      "label_en": "x, (x - 3) and (x - 4)"
    }
  ],
  "correct_choice_id": "c2"
}$json$::jsonb,
    true
  ),
  (
    '10000027-0002-4000-8000-000000000007', 'bseb-9-math', 'bseb-9-math-ch2', 'Polynomial Identification', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'निम्नलिखित व्यंजकों में से कौन एक चर में **बहुपद** है?',
    'Which of the following expressions is a **polynomial** in one variable?',
    $json$[{"key":"A","text_hi":"$x^2 + \\sqrt{2}x + 1$","text_en":"$x^2 + \\sqrt{2}x + 1$"},{"key":"B","text_hi":"$x + \\frac{1}{x}$","text_en":"$x + \\frac{1}{x}$"},{"key":"C","text_hi":"$\\sqrt{x} + 2$","text_en":"$\\sqrt{x} + 2$"},{"key":"D","text_hi":"$x^{-2} + 5$","text_en":"$x^{-2} + 5$"}]$json$::jsonb, 'A',
    'चर $x$ की सभी घातें पूर्ण संख्या ($0, 1, 2, \dots$) होनी चाहिए; अचर पर $\sqrt{2}$ वैध है।', 'All exponents of $x$ must be whole numbers; $\sqrt{2}$ as a coefficient is completely valid.',
    '$x^2 + \sqrt{2}x + 1$ में $x$ की घातें $2, 1, 0$ (सभी पूर्ण संख्याएँ) हैं, अतः यही बहुपद है।', 'In $x^2 + \sqrt{2}x + 1$, variable exponents $2, 1, 0$ are all whole numbers.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0002-4000-8000-000000000008', 'bseb-9-math', 'bseb-9-math-ch2', 'Degree of Constant Polynomial', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'शून्येतर अचर बहुपद $7$ की घात (Degree) कितनी होती है?',
    'What is the degree of the non-zero constant polynomial $7$?',
    $json$[{"key":"A","text_hi":"$1$","text_en":"$1$"},{"key":"B","text_hi":"$0$","text_en":"$0$"},{"key":"C","text_hi":"$7$","text_en":"$7$"},{"key":"D","text_hi":"परिभाषित नहीं","text_en":"Not defined"}]$json$::jsonb, 'B',
    '$7 = 7x^0$ लिखा जा सकता है।', 'Rewrite $7$ as $7x^0$.',
    '$7 = 7x^0$ में चर $x$ की घात $0$ है, अतः किसी भी शून्येतर अचर बहुपद की घात $0$ होती है।', 'Since $7 = 7x^0$, every non-zero constant polynomial has degree $0$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0002-4000-8000-000000000009', 'bseb-9-math', 'bseb-9-math-ch2', 'Zero of Linear Polynomial', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'रैखिक बहुपद $p(x) = 2x + 5$ का शून्यक क्या होगा?',
    'What is the zero of the linear polynomial $p(x) = 2x + 5$?',
    $json$[{"key":"A","text_hi":"$\\frac{5}{2}$","text_en":"$\\frac{5}{2}$"},{"key":"B","text_hi":"$-\\frac{2}{5}$","text_en":"$-\\frac{2}{5}$"},{"key":"C","text_hi":"$-\\frac{5}{2}$","text_en":"$-\\frac{5}{2}$"},{"key":"D","text_hi":"$-5$","text_en":"$-5$"}]$json$::jsonb, 'C',
    '$2x + 5 = 0$ हल करें।', 'Solve $2x + 5 = 0$.',
    '$2x + 5 = 0 \implies 2x = -5 \implies x = -\frac{5}{2}$।', '$2x + 5 = 0 \implies x = -\frac{5}{2}$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0002-4000-8000-000000000010', 'bseb-9-math', 'bseb-9-math-ch2', 'Coefficient with Sign', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    'बहुपद $2 - x^2 + x^3$ में $x^2$ का गुणांक क्या है?',
    'What is the coefficient of $x^2$ in the polynomial $2 - x^2 + x^3$?',
    $json$[{"key":"A","text_hi":"$1$","text_en":"$1$"},{"key":"B","text_hi":"$2$","text_en":"$2$"},{"key":"C","text_hi":"$-2$","text_en":"$-2$"},{"key":"D","text_hi":"$-1$","text_en":"$-1$"}]$json$::jsonb, 'D',
    'पद $-x^2 = (-1) \cdot x^2$ को चिह्न सहित देखें।', 'Read $-x^2 = (-1) \cdot x^2$ including its negative sign.',
    'बहुपद $2 + (-1)x^2 + (1)x^3$ में $x^2$ का गुणांक $-1$ है।', 'The term $-x^2$ has coefficient $-1$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0002-4000-8000-000000000011', 'bseb-9-math', 'bseb-9-math-ch2', 'Remainder Theorem', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    'बहुपद $x^3 + 3x^2 + 3x + 1$ को $(x + 1)$ से भाग देने पर शेषफल क्या होगा?',
    'Find the remainder when $x^3 + 3x^2 + 3x + 1$ is divided by $(x + 1)$.',
    $json$[{"key":"A","text_hi":"$0$","text_en":"$0$"},{"key":"B","text_hi":"$1$","text_en":"$1$"},{"key":"C","text_hi":"$8$","text_en":"$8$"},{"key":"D","text_hi":"$-1$","text_en":"$-1$"}]$json$::jsonb, 'A',
    'शेषफल प्रमेय से $x = -1$ रखें।', 'Evaluate $p(-1)$ by the Remainder Theorem.',
    '$p(-1) = (-1)^3 + 3(-1)^2 + 3(-1) + 1 = -1 + 3 - 3 + 1 = 0$।', '$p(-1) = -1 + 3 - 3 + 1 = 0$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0002-4000-8000-000000000012', 'bseb-9-math', 'bseb-9-math-ch2', 'Value of Polynomial', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    '$x = 2$ पर बहुपद $p(x) = 5x - 4x^2 + 3$ का मान क्या होगा?',
    'What is the value of $p(x) = 5x - 4x^2 + 3$ at $x = 2$?',
    $json$[{"key":"A","text_hi":"$3$","text_en":"$3$"},{"key":"B","text_hi":"$-3$","text_en":"$-3$"},{"key":"C","text_hi":"$-6$","text_en":"$-6$"},{"key":"D","text_hi":"$6$","text_en":"$6$"}]$json$::jsonb, 'B',
    '$p(2) = 5(2) - 4(2^2) + 3$ की गणना करें।', 'Substitute $x = 2$: $5(2) - 4(4) + 3$.',
    '$p(2) = 10 - 16 + 3 = -3$।', '$p(2) = 10 - 16 + 3 = -3$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0002-4000-8000-000000000013', 'bseb-9-math', 'bseb-9-math-ch2', 'Quadratic Factorisation', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    'द्विघात बहुपद $12x^2 - 7x + 1$ का सही गुणनखंड क्या होगा?',
    'What is the correct factorisation of $12x^2 - 7x + 1$?',
    $json$[{"key":"A","text_hi":"$(3x + 1)(4x + 1)$","text_en":"$(3x + 1)(4x + 1)$"},{"key":"B","text_hi":"$(6x - 1)(2x - 1)$","text_en":"$(6x - 1)(2x - 1)$"},{"key":"C","text_hi":"$(3x - 1)(4x - 1)$","text_en":"$(3x - 1)(4x - 1)$"},{"key":"D","text_hi":"$(4x + 1)(3x - 1)$","text_en":"$(4x + 1)(3x - 1)$"}]$json$::jsonb, 'C',
    '$-7x = -4x - 3x$ में तोड़कर उभयनिष्ठ निकालें।', 'Split $-7x = -4x - 3x$ and group terms.',
    '$12x^2 - 4x - 3x + 1 = 4x(3x - 1) - 1(3x - 1) = (3x - 1)(4x - 1)$।', '$12x^2 - 4x - 3x + 1 = (3x - 1)(4x - 1)$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0002-4000-8000-000000000014', 'bseb-9-math', 'bseb-9-math-ch2', 'Factor Theorem Find k', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'यदि $(x - 1)$, बहुपद $p(x) = kx^2 - \sqrt{2}x + 1$ का एक गुणनखंड हो, तो $k$ का मान क्या होगा?',
    'If $(x - 1)$ is a factor of $p(x) = kx^2 - \sqrt{2}x + 1$, what is the value of $k$?',
    $json$[{"key":"A","text_hi":"$\\sqrt{2} + 1$","text_en":"$\\sqrt{2} + 1$"},{"key":"B","text_hi":"$1 - \\sqrt{2}$","text_en":"$1 - \\sqrt{2}$"},{"key":"C","text_hi":"$-\\sqrt{2} - 1$","text_en":"$-\\sqrt{2} - 1$"},{"key":"D","text_hi":"$\\sqrt{2} - 1$","text_en":"$\\sqrt{2} - 1$"}]$json$::jsonb, 'D',
    'गुणनखंड प्रमेय से $p(1) = 0$ रखें।', 'Set $p(1) = 0$ by the Factor Theorem.',
    '$k(1)^2 - \sqrt{2}(1) + 1 = 0 \implies k = \sqrt{2} - 1$।', '$k - \sqrt{2} + 1 = 0 \implies k = \sqrt{2} - 1$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0002-4000-8000-000000000015', 'bseb-9-math', 'bseb-9-math-ch2', 'Zero Polynomial Degree', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Class 9',
    'शून्य बहुपद (Zero Polynomial) की घात कितनी होती है?',
    'What is the degree of the zero polynomial?',
    $json$[{"key":"A","text_hi":"परिभाषित नहीं","text_en":"Not defined"},{"key":"B","text_hi":"$0$","text_en":"$0$"},{"key":"C","text_hi":"$1$","text_en":"$1$"},{"key":"D","text_hi":"$-1$","text_en":"$-1$"}]$json$::jsonb, 'A',
    '$0 = 0x^1 = 0x^5 = 0x^{100}$, इसलिए कोई एक निश्चित उच्चतम घात नहीं।', 'Since $0 = 0x^n$ for every $n$, there is no unique highest exponent.',
    'शून्य बहुपद ($0$) की घात परिभाषित नहीं होती (जबकि शून्येतर अचर बहुपद की घात $0$ होती है)।', 'The degree of the zero polynomial is not defined.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0002-4000-8000-000000000016', 'bseb-9-math', 'bseb-9-math-ch2', 'Identity Product', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Class 9',
    'सर्वसमिका $(x + a)(x + b) = x^2 + (a + b)x + ab$ का प्रयोग कर $103 \times 107$ का मान क्या होगा?',
    'Using $(x + a)(x + b) = x^2 + (a + b)x + ab$, what is $103 \times 107$?',
    $json$[{"key":"A","text_hi":"$11011$","text_en":"$11011$"},{"key":"B","text_hi":"$11021$","text_en":"$11021$"},{"key":"C","text_hi":"$10921$","text_en":"$10921$"},{"key":"D","text_hi":"$11201$","text_en":"$11201$"}]$json$::jsonb, 'B',
    '$(100 + 3)(100 + 7) = 100^2 + (3 + 7)(100) + 3 \times 7$।', 'Compute $100^2 + (3 + 7)(100) + 21$.',
    '$10000 + 1000 + 21 = 11021$।', '$10000 + 1000 + 21 = 11021$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0002-4000-8000-000000000017', 'bseb-9-math', 'bseb-9-math-ch2', 'Three Cubes Sum Trick', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'बिना वास्तव में घन निकाले $(-12)^3 + (7)^3 + (5)^3$ का मान क्या होगा?',
    'Without actually calculating the cubes, what is the value of $(-12)^3 + (7)^3 + (5)^3$?',
    $json$[{"key":"A","text_hi":"$1260$","text_en":"$1260$"},{"key":"B","text_hi":"$-420$","text_en":"$-420$"},{"key":"C","text_hi":"$-1260$","text_en":"$-1260$"},{"key":"D","text_hi":"$0$","text_en":"$0$"}]$json$::jsonb, 'C',
    'जाँचें: $-12 + 7 + 5 = 0$, अतः $3xyz$ सूत्र लगाएँ।', 'Check $-12 + 7 + 5 = 0$, then compute $3xyz$.',
    'चूँकि $x + y + z = -12 + 7 + 5 = 0$, अतः मान $= 3(-12)(7)(5) = -1260$।', 'Since $-12 + 7 + 5 = 0$, the sum equals $3(-12)(7)(5) = -1260$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0002-4000-8000-000000000018', 'bseb-9-math', 'bseb-9-math-ch2', 'Identity VIII Condition', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'यदि $x + y + z = 0$ हो, तो $x^3 + y^3 + z^3$ किसके बराबर होगा?',
    'If $x + y + z = 0$, then $x^3 + y^3 + z^3$ equals:',
    $json$[{"key":"A","text_hi":"$0$","text_en":"$0$"},{"key":"B","text_hi":"$xyz$","text_en":"$xyz$"},{"key":"C","text_hi":"$-3xyz$","text_en":"$-3xyz$"},{"key":"D","text_hi":"$3xyz$","text_en":"$3xyz$"}]$json$::jsonb, 'D',
    'सर्वसमिका $x^3 + y^3 + z^3 - 3xyz = (x+y+z)(\dots)$ में $x+y+z = 0$ रखें।', 'Put $x + y + z = 0$ into Identity VIII.',
    '$x^3 + y^3 + z^3 - 3xyz = 0 \implies x^3 + y^3 + z^3 = 3xyz$।', '$x^3 + y^3 + z^3 - 3xyz = 0 \implies x^3 + y^3 + z^3 = 3xyz$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0002-4000-8000-000000000019', 'bseb-9-math', 'bseb-9-math-ch2', 'Quadratic Factorisation 2M', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB Class 9',
    'मध्य पद को विभक्त करके द्विघात बहुपद $6x^2 + 5x - 6$ का गुणनखंड कीजिए।',
    'Factorise the quadratic polynomial $6x^2 + 5x - 6$ by splitting the middle term.',
    NULL, NULL,
    '$ac = 6 \times (-6) = -36$ के ऐसे दो गुणनखंड खोजें जिनका योग $+5$ हो ($+9$ और $-4$)।', 'Find two numbers whose product is $-36$ and sum is $+5$ ($+9$ and $-4$).',
    NULL, NULL,
    'दिया गया बहुपद: $6x^2 + 5x - 6$
यहाँ $a = 6, b = 5, c = -6 \implies ac = -36$।
हमें ऐसी दो संख्याएँ चाहिए जिनका गुणनफल $-36$ और योग $+5$ हो: वे संख्याएँ $+9$ और $-4$ हैं।
$$6x^2 + 5x - 6 = 6x^2 + 9x - 4x - 6$$
$$= 3x(2x + 3) - 2(2x + 3) = (2x + 3)(3x - 2)$$
**उत्तर:** $(2x + 3)(3x - 2)$।', 'Given polynomial: $6x^2 + 5x - 6$. Here $ac = -36$ and $b = 5$.
Choose $9$ and $-4$ since $9 \times (-4) = -36$ and $9 - 4 = 5$:
$$6x^2 + 9x - 4x - 6 = 3x(2x + 3) - 2(2x + 3) = (2x + 3)(3x - 2)$$
**Answer:** $(2x + 3)(3x - 2)$.',
    $json$[{"cue_hi":"ac = −36, मध्य पद +5x = +9x − 4x","cue_en":"ac = -36, split +5x = +9x - 4x"},{"cue_hi":"उभयनिष्ठ लेकर (2x + 3)(3x − 2)","cue_en":"Factor by grouping to get (2x + 3)(3x - 2)"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"सही मध्य पद विभक्तिकरण 6x² + 9x − 4x − 6 लिखना","criterion_en":"Splits middle term accurately as 6x^2 + 9x - 4x - 6"},{"step_no":2,"marks":1,"criterion_hi":"सही समूहन कर अंतिम गुणनखंड (2x + 3)(3x − 2) प्राप्त करना","criterion_en":"Groups common factors to obtain (2x + 3)(3x - 2)"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0002-4000-8000-000000000020', 'bseb-9-math', 'bseb-9-math-ch2', 'Cubic Factorisation 5M', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB Class 9',
    'गुणनखंड प्रमेय का प्रयोग करके त्रिघात बहुपद $p(x) = x^3 - 3x^2 - 9x - 5$ का पूर्ण गुणनखंड कीजिए।',
    'Using the Factor Theorem, completely factorise the cubic polynomial $p(x) = x^3 - 3x^2 - 9x - 5$.',
    NULL, NULL,
    'अचर पद $-5$ के भाजक $\pm 1, \pm 5$ में से $x = -1$ पर $p(-1) = 0$ जाँचें, फिर $(x + 1)$ से भाग दें।', 'Test divisors $\pm 1, \pm 5$ of $-5$: find $p(-1) = 0$, divide by $(x + 1)$, and factor the quadratic.',
    NULL, NULL,
    '**चरण 1 (प्रथम शून्यक खोजना):**
दिया है $p(x) = x^3 - 3x^2 - 9x - 5$। अचर पद $-5$ के संभावित गुणनखंड $\pm 1, \pm 5$ हैं।
$x = -1$ रखने पर:
$$p(-1) = (-1)^3 - 3(-1)^2 - 9(-1) - 5 = -1 - 3 + 9 - 5 = 0$$
अतः गुणनखंड प्रमेय से **$(x + 1)$**, $p(x)$ का एक गुणनखंड है।

**चरण 2 ($(x + 1)$ से विभाजन / पुनर्व्यवस्था):**
$$x^3 - 3x^2 - 9x - 5 = x^3 + x^2 - 4x^2 - 4x - 5x - 5$$
$$= x^2(x + 1) - 4x(x + 1) - 5(x + 1) = (x + 1)(x^2 - 4x - 5)$$

**चरण 3 (द्विघात भागफल का गुणनखंड):**
$$x^2 - 4x - 5 = x^2 - 5x + x - 5 = x(x - 5) + 1(x - 5) = (x - 5)(x + 1)$$

**चरण 4 (अंतिम उत्तर):**
$$p(x) = (x + 1)(x + 1)(x - 5) = (x + 1)^2(x - 5)$$', '**Step 1 (Trial Root via Factor Theorem):**
For $p(x) = x^3 - 3x^2 - 9x - 5$, test $x = -1$:
$$p(-1) = -1 - 3 + 9 - 5 = 0 \implies (x + 1) \text{ is a factor.}$$

**Step 2 (Divide / Regroup by $(x + 1)$):**
$$x^3 + x^2 - 4x^2 - 4x - 5x - 5 = (x + 1)(x^2 - 4x - 5)$$

**Step 3 (Factor the Quadratic Quotient):**
$$x^2 - 4x - 5 = (x - 5)(x + 1)$$

**Step 4 (Final Complete Factorisation):**
$$p(x) = (x + 1)^2(x - 5)$$',
    $json$[{"cue_hi":"p(−1) = −1 − 3 + 9 − 5 = 0 ⇒ (x + 1) गुणनखंड","cue_en":"p(-1) = 0 => (x + 1) is a factor"},{"cue_hi":"भागफल = x² − 4x − 5","cue_en":"Quotient = x^2 - 4x - 5"},{"cue_hi":"x² − 4x − 5 = (x − 5)(x + 1)","cue_en":"Quadratic factors to (x - 5)(x + 1)"},{"cue_hi":"अंतिम उत्तर: (x + 1)²(x − 5)","cue_en":"Final answer: (x + 1)^2 (x - 5)"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"p(−1) = 0 दिखाकर गुणनखंड प्रमेय से (x + 1) गुणनखंड सिद्ध करना","criterion_en":"Verifies p(-1) = 0 and identifies (x + 1) as a factor"},{"step_no":2,"marks":2,"criterion_hi":"सही विभाजन/पुनर्व्यवस्था कर द्विघात भागफल (x² − 4x − 5) निकालना","criterion_en":"Obtains quadratic quotient (x^2 - 4x - 5) accurately"},{"step_no":3,"marks":1,"criterion_hi":"द्विघात x² − 4x − 5 का गुणनखंड (x − 5)(x + 1) करना","criterion_en":"Factorises x^2 - 4x - 5 into (x - 5)(x + 1)"},{"step_no":4,"marks":1,"criterion_hi":"पूर्ण गुणनखंड (x + 1)(x + 1)(x − 5) = (x + 1)²(x − 5) लिखना","criterion_en":"States complete factorisation (x + 1)^2 (x - 5)"}]$json$::jsonb,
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
-- CHAPTER 3: BSEB-9-MATH-CH3 — Coordinate Geometry
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-9-math-ch3',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: निर्देशांक ज्यामिति (Coordinate Geometry)",
  "title_en": "30-Second Mindmap: Coordinate Geometry",
  "read_time_seconds": 30,
  "central_node": {
    "id": "math9-3-root",
    "label_hi": "कार्तीय तल (Cartesian Plane)",
    "label_en": "Cartesian Plane",
    "subtitle_hi": "बिंदु का अद्वितीय पता (x, y) · भार: 6 अंक",
    "subtitle_en": "Unique Address (x, y) of Every Point · 6 Marks"
  },
  "branches": [
    {
      "id": "math9-3-b1",
      "label_hi": "1. अक्ष एवं मूलबिंदु (Axes & Origin)",
      "label_en": "1. Coordinate Axes & Origin",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "math9-3-b1a",
          "label_hi": "क्षैतिज रेखा X'OX = x-अक्ष | ऊर्ध्वाधर रेखा Y'OY = y-अक्ष",
          "label_en": "Horizontal X'OX = x-axis | Vertical Y'OY = y-axis"
        },
        {
          "id": "math9-3-b1b",
          "label_hi": "दोनों अक्ष मूलबिंदु O(0, 0) पर 90° पर प्रतिच्छेद करते हैं",
          "label_en": "Both axes intersect perpendicularly at Origin O(0, 0)"
        }
      ]
    },
    {
      "id": "math9-3-b2",
      "label_hi": "2. चारों चतुर्थांश (4 Quadrants)",
      "label_en": "2. Four Quadrants & Signs",
      "color": "#047857",
      "children": [
        {
          "id": "math9-3-b2a",
          "label_hi": "I: (+, +) | II: (−, +) | III: (−, −) | IV: (+, −)",
          "label_en": "I: (+, +) | II: (-, +) | III: (-, -) | IV: (+, -)"
        },
        {
          "id": "math9-3-b2b",
          "label_hi": "गिनती सदैव वामावर्त (Anti-clockwise) दिशा में की जाती है",
          "label_en": "Numbered strictly anti-clockwise from top-right"
        }
      ]
    },
    {
      "id": "math9-3-b3",
      "label_hi": "3. भुज (Abscissa) व कोटि (Ordinate)",
      "label_en": "3. Abscissa (x) & Ordinate (y)",
      "color": "#B45309",
      "formula_latex": "P(x, y): \\; d_{x\\text{-axis}} = |y|, \\; d_{y\\text{-axis}} = |x|",
      "children": [
        {
          "id": "math9-3-b3a",
          "label_hi": "भुज = x-निर्देशांक = y-अक्ष से लांबिक दूरी (चिह्न सहित)",
          "label_en": "Abscissa = x-coordinate = signed distance from y-axis"
        },
        {
          "id": "math9-3-b3b",
          "label_hi": "कोटि = y-निर्देशांक = x-अक्ष से लांबिक दूरी (चिह्न सहित)",
          "label_en": "Ordinate = y-coordinate = signed distance from x-axis"
        }
      ]
    },
    {
      "id": "math9-3-b4",
      "label_hi": "4. अक्षों पर स्थित बिंदु व क्रमित युग्म",
      "label_en": "4. Points on Axes & Ordered Pairs",
      "color": "#B91C1C",
      "children": [
        {
          "id": "math9-3-b4a",
          "label_hi": "x-अक्ष पर हर बिंदु (x, 0) | y-अक्ष पर हर बिंदु (0, y)",
          "label_en": "Point on x-axis is (x, 0) | Point on y-axis is (0, y)"
        },
        {
          "id": "math9-3-b4b",
          "label_hi": "क्रम महत्वपूर्ण है: यदि x ≠ y तो (x, y) ≠ (y, x)",
          "label_en": "Order matters: (x, y) != (y, x) whenever x != y"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "math9-3-sec1",
    "order": 1,
    "heading_hi": "1. कार्तीय प्रणाली का जन्म — कक्षा की डेस्क से चारों चतुर्थांशों तक",
    "heading_en": "1. Birth of the Cartesian System — From Classroom Desks to 4 Quadrants",
    "analogy_hi": "अपनी कक्षा में अपनी बैठने की जगह किसी मित्र को कैसे बताएँगे? केवल \"पंक्ति 3\" कहना अधूरा है — जब आप कहते हैं **\"स्तंभ (Column) 2 और पंक्ति (Row) 3\"**, तभी आपका सटीक पता $(2, 3)$ तय होता है! फ्रांसीसी गणितज्ञ **रेने दकार्ते (René Descartes)** ने यही दो संख्याओं वाला पता पूरे समतल पर लागू किया और **कार्तीय तल (Cartesian Plane)** की खोज की!",
    "analogy_en": "To tell a friend your exact seat in class, one number is not enough — you give TWO independent references: **(Column 2, Row 3)**! French mathematician **René Descartes** generalized this exact 2-number address to the entire plane as the **Cartesian Coordinate System**!",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "कार्तीय तल: x-अक्ष, y-अक्ष, मूलबिंदु O(0,0) तथा चारों चतुर्थांश",
      "title_en": "Cartesian Plane: x-axis, y-axis, Origin O(0,0) & 4 Quadrants",
      "caption_hi": "दो लंबवत संख्या रेखाएँ समतल को 4 चतुर्थांशों (I, II, III, IV) में वामावर्त क्रम से बाँटती हैं।",
      "caption_en": "Two perpendicular number lines divide the plane into 4 quadrants (I, II, III, IV) anti-clockwise.",
      "viewBox": "0 0 640 280",
      "elements": [
        {
          "kind": "rect",
          "x": 320,
          "y": 25,
          "width": 250,
          "height": 115,
          "fill": "#ECFDF5",
          "stroke": "#A7F3D0",
          "strokeWidth": 1
        },
        {
          "kind": "rect",
          "x": 70,
          "y": 25,
          "width": 250,
          "height": 115,
          "fill": "#EFF6FF",
          "stroke": "#BFDBFE",
          "strokeWidth": 1
        },
        {
          "kind": "rect",
          "x": 70,
          "y": 140,
          "width": 250,
          "height": 115,
          "fill": "#FEF2F2",
          "stroke": "#FECACA",
          "strokeWidth": 1
        },
        {
          "kind": "rect",
          "x": 320,
          "y": 140,
          "width": 250,
          "height": 115,
          "fill": "#FFFBEB",
          "stroke": "#FDE68A",
          "strokeWidth": 1
        },
        {
          "kind": "arrow",
          "x1": 60,
          "y1": 140,
          "x2": 585,
          "y2": 140,
          "stroke": "#0F172A",
          "strokeWidth": 2.2
        },
        {
          "kind": "arrow",
          "x1": 580,
          "y1": 140,
          "x2": 60,
          "y2": 140,
          "stroke": "#0F172A",
          "strokeWidth": 2.2
        },
        {
          "kind": "arrow",
          "x1": 320,
          "y1": 262,
          "x2": 320,
          "y2": 18,
          "stroke": "#0F172A",
          "strokeWidth": 2.2
        },
        {
          "kind": "arrow",
          "x1": 320,
          "y1": 22,
          "x2": 320,
          "y2": 265,
          "stroke": "#0F172A",
          "strokeWidth": 2.2
        },
        {
          "kind": "label",
          "x": 598,
          "y": 145,
          "text_hi": "X (+)",
          "text_en": "X (+)",
          "fill": "#0F172A",
          "fontSize": 13,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "label",
          "x": 48,
          "y": 145,
          "text_hi": "X' (−)",
          "text_en": "X' (-)",
          "fill": "#0F172A",
          "fontSize": 13,
          "anchor": "end",
          "bold": true
        },
        {
          "kind": "label",
          "x": 320,
          "y": 14,
          "text_hi": "Y (+)",
          "text_en": "Y (+)",
          "fill": "#0F172A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 320,
          "y": 277,
          "text_hi": "Y' (−)",
          "text_en": "Y' (-)",
          "fill": "#0F172A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "circle",
          "cx": 320,
          "cy": 140,
          "r": 5,
          "fill": "#1E3A8A",
          "stroke": "#FFFFFF",
          "strokeWidth": 1.5
        },
        {
          "kind": "label",
          "x": 332,
          "y": 156,
          "text_hi": "O(0, 0)",
          "text_en": "O(0, 0)",
          "fill": "#1E3A8A",
          "fontSize": 12,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "label",
          "x": 445,
          "y": 68,
          "text_hi": "चतुर्थांश I",
          "text_en": "Quadrant I",
          "fill": "#047857",
          "fontSize": 14,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 445,
          "y": 92,
          "text_hi": "(+, +)  जैसे (3, 2)",
          "text_en": "(+, +)  e.g. (3, 2)",
          "fill": "#0F172A",
          "fontSize": 12,
          "anchor": "middle",
          "bold": false
        },
        {
          "kind": "label",
          "x": 195,
          "y": 68,
          "text_hi": "चतुर्थांश II",
          "text_en": "Quadrant II",
          "fill": "#1E3A8A",
          "fontSize": 14,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 195,
          "y": 92,
          "text_hi": "(−, +)  जैसे (−2, 4)",
          "text_en": "(-, +)  e.g. (-2, 4)",
          "fill": "#0F172A",
          "fontSize": 12,
          "anchor": "middle",
          "bold": false
        },
        {
          "kind": "label",
          "x": 195,
          "y": 192,
          "text_hi": "चतुर्थांश III",
          "text_en": "Quadrant III",
          "fill": "#B91C1C",
          "fontSize": 14,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 195,
          "y": 216,
          "text_hi": "(−, −)  जैसे (−3, −5)",
          "text_en": "(-, -)  e.g. (-3, -5)",
          "fill": "#0F172A",
          "fontSize": 12,
          "anchor": "middle",
          "bold": false
        },
        {
          "kind": "label",
          "x": 445,
          "y": 192,
          "text_hi": "चतुर्थांश IV",
          "text_en": "Quadrant IV",
          "fill": "#B45309",
          "fontSize": 14,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 445,
          "y": 216,
          "text_hi": "(+, −)  जैसे (3, −1)",
          "text_en": "(+, -)  e.g. (3, -1)",
          "fill": "#0F172A",
          "fontSize": 12,
          "anchor": "middle",
          "bold": false
        }
      ]
    },
    "concept_md_hi": "### कार्तीय तल के 4 आधारभूत अंग (NCERT Ex 3.2 Q1)\n1. **क्षैतिज रेखा ($X'OX$):** इसे **$x$-अक्ष** कहते हैं। $O$ के दाईं ओर धनात्मक ($+1, +2, \\dots$) और बाईं ओर ऋणात्मक ($-1, -2, \\dots$) मान होते हैं।\n2. **ऊर्ध्वाधर रेखा ($Y'OY$):** इसे **$y$-अक्ष** कहते हैं। $O$ के ऊपर धनात्मक और नीचे ऋणात्मक मान होते हैं।\n3. **मूलबिंदु (Origin):** जहाँ दोनों अक्ष एक-दूसरे को समकोण पर काटते हैं; इसके निर्देशांक सदैव **$O(0, 0)$** होते हैं।\n4. **चतुर्थांश (Quadrants):** दोनों अक्ष समतल को चार बराबर भागों में बाँटते हैं जिन्हें वामावर्त (घड़ी की सुई के विपरीत) क्रम से I, II, III, IV कहते हैं।",
    "concept_md_en": "### 4 Core Components of the Cartesian Plane (NCERT Ex 3.2 Q1)\n1. **Horizontal line ($X'OX$):** The **$x$-axis** (positive right, negative left).\n2. **Vertical line ($Y'OY$):** The **$y$-axis** (positive up, negative down).\n3. **Origin ($O$):** Intersection point of the two axes with coordinates **$(0, 0)$**.\n4. **Quadrants:** The 4 regions formed by the axes, numbered **I, II, III, IV** anti-clockwise.",
    "exam_tip_hi": "चतुर्थांश के चिह्न याद रखने का 1-सेकंड नियम: I और III में **समान चिह्न** ($(+,+)$ व $(-,-)$), जबकि II और IV में **विपरीत चिह्न** ($(-,+)$ व $(+,-)$)!",
    "exam_tip_en": "1-second quadrant sign trick: Quadrants I & III have **same signs** $(+,+), (-,-)$; Quadrants II & IV have **opposite signs** $(-,+), (+,-)$!",
    "glossary_terms": [
      {
        "term_hi": "मूलबिंदु (Origin)",
        "term_en": "Origin",
        "pronunciation_hi": "मूल-बिं-दु",
        "definition_hi": "$x$-अक्ष और $y$-अक्ष का प्रतिच्छेद बिंदु $O$, जिसके निर्देशांक $(0, 0)$ होते हैं।",
        "definition_en": "The intersection point $O(0, 0)$ where the $x$-axis and $y$-axis meet perpendicularly."
      },
      {
        "term_hi": "चतुर्थांश (Quadrant)",
        "term_en": "Quadrant",
        "pronunciation_hi": "च-तुर्-थांश",
        "definition_hi": "निर्देशांक अक्षों द्वारा कार्तीय तल का विभाजित किया गया प्रत्येक चौथाई भाग (I, II, III, IV)।",
        "definition_en": "Each of the four quarter-regions into which the coordinate axes divide the Cartesian plane."
      }
    ],
    "quick_check": {
      "q_hi": "बिंदु $(-5, 3)$ और $(4, -2)$ क्रमशः किन चतुर्थांशों में स्थित हैं?",
      "q_en": "In which quadrants do $(-5, 3)$ and $(4, -2)$ lie respectively?",
      "answer_hi": "$(-5, 3)$ **द्वितीय (II)** चतुर्थांश में तथा $(4, -2)$ **चतुर्थ (IV)** चतुर्थांश में स्थित है।",
      "answer_en": "$(-5, 3)$ lies in **Quadrant II** and $(4, -2)$ lies in **Quadrant IV**."
    }
  },
  {
    "id": "math9-3-sec2",
    "order": 2,
    "heading_hi": "2. भुज (Abscissa), कोटि (Ordinate) एवं अक्षों से लांबिक दूरी का रहस्य",
    "heading_en": "2. Abscissa, Ordinate & Perpendicular Distance from Axes",
    "analogy_hi": "बच्चे सबसे बड़ी गलती यहीं करते हैं! मान लीजिए आप मूलबिंदु से $4$ कदम दाईं ओर चलें और फिर $3$ कदम ऊपर चढ़ें तो बिंदु $(4, 3)$ पर पहुँचे। अब देखिए: **ज़मीन ($x$-अक्ष) से आपकी ऊँचाई** कितनी है? $3$ कदम (यानी **$y$-निर्देशांक**)! और **दीवार ($y$-अक्ष) से आपकी दूरी** कितनी है? $4$ कदम (यानी **$x$-निर्देशांक**)! याद रखें: **$x$-अक्ष से दूरी $= |y|$** और **$y$-अक्ष से दूरी $= |x|$**!",
    "analogy_en": "Walk $4$ steps right and climb $3$ steps up to reach $(4, 3)$: your height above the floor ($x$-axis) is $3$ ($|y|$), while your distance from the vertical wall ($y$-axis) is $4$ ($|x|$)! Always remember: **distance from $x$-axis $= |y|$, distance from $y$-axis $= |x|$**!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "भुज (Abscissa) बनाम कोटि (Ordinate) — पूर्ण तुलना सारणी",
      "title_en": "Abscissa vs Ordinate — Complete Comparison Table",
      "headers_hi": [
        "गुण / पहचान",
        "भुज (Abscissa)",
        "कोटि (Ordinate)"
      ],
      "headers_en": [
        "Property",
        "Abscissa (x-coordinate)",
        "Ordinate (y-coordinate)"
      ],
      "rows": [
        {
          "cells_hi": [
            "क्रमित युग्म (x, y) में स्थान",
            "पहली संख्या (x)",
            "दूसरी संख्या (y)"
          ],
          "cells_en": [
            "Position in (x, y)",
            "First number (x)",
            "Second number (y)"
          ]
        },
        {
          "cells_hi": [
            "किस अक्ष से दूरी दर्शाता है?",
            "y-अक्ष से लांबिक दूरी (चिह्न सहित)",
            "x-अक्ष से लांबिक दूरी (चिह्न सहित)"
          ],
          "cells_en": [
            "Measures distance from",
            "y-axis (signed perpendicular distance)",
            "x-axis (signed perpendicular distance)"
          ]
        },
        {
          "cells_hi": [
            "बिंदु (−4, 6) के लिए मान",
            "भुज = −4 (y-अक्ष से दूरी = 4 इकाई)",
            "कोटि = 6 (x-अक्ष से दूरी = 6 इकाई)"
          ],
          "cells_en": [
            "Example: point (-4, 6)",
            "Abscissa = -4 (dist from y-axis = 4)",
            "Ordinate = 6 (dist from x-axis = 6)"
          ]
        },
        {
          "cells_hi": [
            "कब शून्य (0) होता है?",
            "जब बिंदु y-अक्ष पर हो: (0, y)",
            "जब बिंदु x-अक्ष पर हो: (x, 0)"
          ],
          "cells_en": [
            "When is it 0?",
            "For every point on y-axis: (0, y)",
            "For every point on x-axis: (x, 0)"
          ]
        }
      ]
    },
    "concept_md_hi": "### परीक्षा में आने वाला सबसे बड़ा जाल (दूरी सदैव धनात्मक होती है!)\n- प्रश्न: बिंदु $P(-7, 3)$ की **$y$-अक्ष** से लांबिक दूरी क्या है?\n  - गलत उत्तर: $-7$ (दूरी कभी ऋणात्मक नहीं हो सकती!) या $3$ ($y$-निर्देशांक पढ़ लेना!)।\n  - **सही उत्तर:** $|x| = |-7| = 7$ इकाई!\n- प्रश्न: बिंदु $Q(5, -8)$ की **$x$-अक्ष** से लांबिक दूरी क्या है?\n  - **सही उत्तर:** $|y| = |-8| = 8$ इकाई!",
    "concept_md_en": "### Top Exam Trap: Distance is Always Non-Negative!\n- Distance of $P(-7, 3)$ from the **$y$-axis** is $|x| = |-7| = 7$ units (NEVER $-7$ and NEVER $3$!).\n- Distance of $Q(5, -8)$ from the **$x$-axis** is $|y| = |-8| = 8$ units!",
    "exam_tip_hi": "हिंदी में याद रखने की आसान ट्रिक: **\"भुज\"** (बाँहें क्षैतिज फैलती हैं $\\to x$), और **\"कोटि\"** (ऊँचाई ऊर्ध्वाधर $\\to y$)!",
    "exam_tip_en": "Quick memory trick: **Abscissa** comes before **Ordinate** alphabetically, just as **$x$** comes before **$y$**!",
    "glossary_terms": [
      {
        "term_hi": "भुज (Abscissa)",
        "term_en": "Abscissa",
        "pronunciation_hi": "भुज",
        "definition_hi": "किसी बिंदु का $x$-निर्देशांक, जो $y$-अक्ष से उसकी चिह्न सहित लांबिक दूरी बताता है।",
        "definition_en": "The $x$-coordinate of a point, representing its signed perpendicular distance from the $y$-axis."
      },
      {
        "term_hi": "कोटि (Ordinate)",
        "term_en": "Ordinate",
        "pronunciation_hi": "को-टि",
        "definition_hi": "किसी बिंदु का $y$-निर्देशांक, जो $x$-अक्ष से उसकी चिह्न सहित लांबिक दूरी बताता है।",
        "definition_en": "The $y$-coordinate of a point, representing its signed perpendicular distance from the $x$-axis."
      }
    ],
    "quick_check": {
      "q_hi": "बिंदु $(-3, -8)$ का भुज, कोटि तथा $x$-अक्ष से लांबिक दूरी लिखें।",
      "q_en": "Write the abscissa, ordinate, and perpendicular distance from the $x$-axis for $(-3, -8)$.",
      "answer_hi": "भुज $= -3$, कोटि $= -8$, और $x$-अक्ष से दूरी $= |-8| = 8$ इकाई।",
      "answer_en": "Abscissa $= -3$, ordinate $= -8$, distance from $x$-axis $= |-8| = 8$ units."
    }
  },
  {
    "id": "math9-3-sec3",
    "order": 3,
    "heading_hi": "3. कार्तीय तल में बिंदु का आलेखन (Plotting) एवं अक्षों पर स्थित बिंदु",
    "heading_en": "3. Plotting Points on the Cartesian Plane & Points on Axes",
    "analogy_hi": "बिंदु $(3, -4)$ आलेखित करना ठीक **लिफ्ट** चलाने जैसा है: पहले भूतल ($x$-अक्ष) पर चलकर लिफ्ट के दरवाज़े तक पहुँचिए ($3$ कदम दाईं ओर), फिर बटन दबाकर ऊपर या नीचे जाइए ($4$ मंज़िल नीचे, यानी $-4$)! पहले हमेशा चलना ($x$), फिर चढ़ना-उतरना ($y$)!",
    "analogy_en": "Plotting $(3, -4)$ is like taking an **elevator**: walk horizontally first along the lobby ($x$-axis to $+3$), then ride vertically ($4$ floors down to $-4$)! Always walk ($x$) before riding ($y$)!",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "किसी बिंदु P(x, y) को ग्राफ पेपर पर आलेखित करने के 3 चरण",
      "title_en": "3-Step Process to Plot Any Point P(x, y)",
      "direction": "LR",
      "steps": [
        {
          "id": "pl1",
          "label_hi": "चरण 1: मूलबिंदु O(0, 0) से चलें",
          "label_en": "Step 1: Start at Origin O(0, 0)",
          "detail_hi": "x-अक्ष पर |x| इकाई दाएँ (+) या बाएँ (−) जाएँ",
          "detail_en": "Move |x| units right (+) or left (-) on x-axis",
          "accent": "indigo"
        },
        {
          "id": "pl2",
          "label_hi": "चरण 2: ऊर्ध्वाधर जाएँ",
          "label_en": "Step 2: Move Vertically",
          "detail_hi": "वहाँ से y-अक्ष के समांतर |y| इकाई ऊपर (+) या नीचे (−) जाएँ",
          "detail_en": "Move |y| units up (+) or down (-) parallel to y-axis",
          "accent": "amber"
        },
        {
          "id": "pl3",
          "label_hi": "चरण 3: बिंदु अंकित करें",
          "label_en": "Step 3: Mark & Label P(x, y)",
          "detail_hi": "यदि x = 0 तो y-अक्ष पर; यदि y = 0 तो x-अक्ष पर",
          "detail_en": "If x = 0 stays on y-axis; if y = 0 stays on x-axis",
          "accent": "emerald"
        }
      ],
      "edges": [
        {
          "from": "pl1",
          "to": "pl2",
          "label_hi": "भुज तय",
          "label_en": "x fixed"
        },
        {
          "from": "pl2",
          "to": "pl3",
          "label_hi": "कोटि तय",
          "label_en": "y fixed"
        }
      ]
    },
    "concept_md_hi": "### अक्षों पर स्थित बिंदु किसी चतुर्थांश में नहीं होते!\n- बिंदु $(-1, 0)$ या $(5, 0)$: यहाँ कोटि $y = 0$ है, अतः ये सीधे **$x$-अक्ष** पर स्थित हैं (किसी चतुर्थांश में नहीं!)।\n- बिंदु $(0, 4)$ या $(0, -6)$: यहाँ भुज $x = 0$ है, अतः ये सीधे **$y$-अक्ष** पर स्थित हैं।\n- **क्रमित युग्म (Ordered Pair):** बिंदु $(3, 5)$ और बिंदु $(5, 3)$ **दो अलग-अलग स्थान** हैं! $(x, y) = (y, x)$ केवल तभी संभव है जब $x = y$ हो (जैसे $(2, 2)$)।",
    "concept_md_en": "### Points on Axes Belong to NO Quadrant!\n- Any point $(x, 0)$ with $x \\neq 0$ lies strictly on the **$x$-axis**.\n- Any point $(0, y)$ with $y \\neq 0$ lies strictly on the **$y$-axis**.\n- **Order Matters:** $(3, 5)$ and $(5, 3)$ are distinct points; $(x, y) = (y, x)$ only when $x = y$.",
    "exam_tip_hi": "यदि परीक्षा में पूछे \"$(-1, 0)$ किस चतुर्थांश में है?\" और विकल्पों में \"ऋणात्मक $x$-अक्ष पर\" दिया हो, तो हमेशा **$x$-अक्ष** चुनें — अक्षों पर स्थित बिंदु किसी चतुर्थांश के अंदर नहीं आते!",
    "exam_tip_en": "Points like $(-1, 0)$ or $(0, 5)$ lie on an axis, NOT inside any quadrant — always pick the axis option!",
    "glossary_terms": [
      {
        "term_hi": "क्रमित युग्म (Ordered Pair)",
        "term_en": "Ordered Pair",
        "pronunciation_hi": "क्र-मित युग्म",
        "definition_hi": "दो संख्याओं का निश्चित क्रम वाला जोड़ा $(x, y)$, जिसमें पहला मान भुज और दूसरा कोटि होता है।",
        "definition_en": "A pair of numbers $(x, y)$ written in a specific order where order determines the unique location."
      },
      {
        "term_hi": "कार्तीय तल (Cartesian Plane)",
        "term_en": "Cartesian / Coordinate Plane",
        "pronunciation_hi": "कार्-तीय तल",
        "definition_hi": "निर्देशांक अक्षों वाला समतल, जिसे निर्देशांक तल या $xy$-तल भी कहा जाता है।",
        "definition_en": "The two-dimensional plane equipped with perpendicular $x$- and $y$-axes."
      }
    ],
    "quick_check": {
      "q_hi": "बिंदु $(0, -7)$ किस अक्ष पर स्थित है और मूलबिंदु से कितनी दूरी पर है?",
      "q_en": "On which axis does $(0, -7)$ lie, and how far is it from the origin?",
      "answer_hi": "यह **ऋणात्मक $y$-अक्ष** पर मूलबिंदु से **$7$ इकाई** नीचे स्थित है।",
      "answer_en": "It lies on the **negative $y$-axis**, **$7$ units** below the origin."
    }
  },
  {
    "id": "math9-3-sec4",
    "order": 4,
    "heading_hi": "4. प्रतिबिंब (Mirror Image), अक्षीय दूरी तथा ज्यामितीय आकृति निर्माण",
    "heading_en": "4. Mirror Images Across Axes, Distances & Geometric Figures on Grid",
    "analogy_hi": "यदि $x$-अक्ष को **दर्पण (शीशा)** मान लें और ऊपर बिंदु $(4, 3)$ खड़ा हो, तो शीशे के ठीक नीचे उसका प्रतिबिंब $(4, -3)$ बनेगा — $x$ वही रहता है, बस $y$ का चिह्न पलट जाता है! इसी तरह $y$-अक्ष के दर्पण में $x$ का चिह्न पलटकर $(-4, 3)$ बन जाता है!",
    "analogy_en": "Imagine the $x$-axis as a flat mirror: a point $(4, 3)$ above it reflects straight below to $(4, -3)$ (only the $y$-sign flips)! Across the $y$-axis mirror, only the $x$-sign flips to $(-4, 3)$!",
    "visual_diagram": {
      "type": "FORMULA_CARD",
      "title_hi": "निर्देशांक ज्यामिति के 4 स्मार्ट नियम (कक्षा 9 व 10 सेतु)",
      "title_en": "4 Smart Coordinate Rules (Class 9 & Class 10 Bridge)",
      "formulas": [
        {
          "latex": "d(P, x\\text{-axis}) = |y|, \\qquad d(P, y\\text{-axis}) = |x|",
          "meaning_hi": "किसी बिंदु P(x, y) की दोनों अक्षों से लांबिक दूरियाँ",
          "meaning_en": "Perpendicular distances of P(x, y) from both axes",
          "example_hi": "P(-4, 6): x-अक्ष से 6, y-अक्ष से 4 इकाई",
          "example_en": "P(-4, 6): 6 from x-axis, 4 from y-axis"
        },
        {
          "latex": "M_x(x, y) = (x, -y)",
          "meaning_hi": "x-अक्ष में बिंदु (x, y) का दर्पण प्रतिबिंब (y का चिह्न बदलें)",
          "meaning_en": "Mirror image of (x, y) in the x-axis (flip y-sign)",
          "example_hi": "(4, -3) का x-अक्ष में प्रतिबिंब = (4, 3)",
          "example_en": "Reflection of (4, -3) in x-axis = (4, 3)"
        },
        {
          "latex": "M_y(x, y) = (-x, y)",
          "meaning_hi": "y-अक्ष में बिंदु (x, y) का दर्पण प्रतिबिंब (x का चिह्न बदलें)",
          "meaning_en": "Mirror image of (x, y) in the y-axis (flip x-sign)",
          "example_hi": "(4, -3) का y-अक्ष में प्रतिबिंब = (-4, -3)",
          "example_en": "Reflection of (4, -3) in y-axis = (-4, -3)"
        },
        {
          "latex": "d_h = |x_2 - x_1| \\; (y_1=y_2), \\qquad d_v = |y_2 - y_1| \\; (x_1=x_2)",
          "meaning_hi": "क्षैतिज या ऊर्ध्वाधर रेखा पर दो बिंदुओं के बीच की दूरी",
          "meaning_en": "Distance between two points on a horizontal or vertical line",
          "example_hi": "A(1, 2) व B(-3, 2) के बीच दूरी = |1 - (-3)| = 4",
          "example_en": "Distance between A(1, 2) and B(-3, 2) = 4"
        }
      ]
    },
    "concept_md_hi": "### कार्तीय तल पर आयत/वर्ग/त्रिभुज का क्षेत्रफल निकालना\nयदि चार शीर्ष $A(1, 2), B(-3, 2), C(-3, -2), D(1, -2)$ दिए हों:\n- क्षैतिज भुजा $AB = |1 - (-3)| = 4$ इकाई (दोनों का $y = 2$ समान है)\n- ऊर्ध्वाधर भुजा $BC = |2 - (-2)| = 4$ इकाई (दोनों का $x = -3$ समान है)\n- चूँकि चारों भुजाएँ $4$ इकाई और कोण $90^\\circ$ हैं, अतः $ABCD$ एक **वर्ग** है जिसका परिमाप $= 16$ इकाई व क्षेत्रफल $= 4 \\times 4 = 16$ वर्ग इकाई!",
    "concept_md_en": "### Areas of Grid Figures on the Cartesian Plane\nFor vertices $A(1, 2), B(-3, 2), C(-3, -2), D(1, -2)$:\n- Horizontal side $AB = |1 - (-3)| = 4$ units; vertical side $BC = |2 - (-2)| = 4$ units.\n- Thus $ABCD$ is a **square** of side $4$, perimeter $16$ units, and area $16$ sq. units!",
    "exam_tip_hi": "जिस अक्ष के सापेक्ष प्रतिबिंब निकालना हो, **उस अक्ष का निर्देशांक अपरिवर्तित रहता है** और दूसरे निर्देशांक का चिह्न उलट जाता है!",
    "exam_tip_en": "When reflecting across an axis, **that axis coordinate stays unchanged** while the other coordinate flips its sign!",
    "glossary_terms": [
      {
        "term_hi": "दर्पण प्रतिबिंब (Mirror Image)",
        "term_en": "Mirror Image (Reflection)",
        "pronunciation_hi": "दर्-पण प्र-ति-बिंब",
        "definition_hi": "किसी अक्ष के ठीक विपरीत ओर समान लांबिक दूरी पर स्थित सममित बिंदु।",
        "definition_en": "The symmetric point located at the same perpendicular distance on the opposite side of an axis."
      },
      {
        "term_hi": "लांबिक दूरी (Perpendicular Distance)",
        "term_en": "Perpendicular Distance",
        "pronunciation_hi": "लां-बिक दू-री",
        "definition_hi": "किसी बिंदु से किसी रेखा (अक्ष) तक की न्यूनतम $90^\\circ$ वाली धनात्मक दूरी।",
        "definition_en": "The shortest ($90^\\circ$) non-negative distance from a point to a line or axis."
      }
    ],
    "quick_check": {
      "q_hi": "बिंदु $(-2, 5)$ का $y$-अक्ष में प्रतिबिंब क्या होगा?",
      "q_en": "What is the mirror image of $(-2, 5)$ in the $y$-axis?",
      "answer_hi": "$(2, 5)$ ($y$-अक्ष में $x$ का चिह्न बदलता है, $y$ वही रहता है)।",
      "answer_en": "$(2, 5)$ (reflection in $y$-axis flips the $x$-sign while keeping $y$)."
    }
  },
  {
    "id": "math9-3-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (NCERT/SCERT बिहार) के संपूर्ण अभ्यास हल एवं मुख्य उदाहरण (Ex 3.1–3.3)",
    "heading_en": "5. Complete NCERT / SCERT Bihar Textbook Exercises & Solved Examples (Ex 3.1–3.3)",
    "analogy_hi": "अध्याय 3 की तीनों प्रश्नावलियाँ (3.1, 3.2, 3.3) बेहद छोटी और 100% अंक दिलाने वाली हैं — नीचे सभी मुख्य प्रश्नों के सटीक हल दिए गए हैं!",
    "analogy_en": "Exercises 3.1, 3.2, and 3.3 are concise and 100% scoring — master every textbook solution below!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "NCERT/SCERT प्रश्नावली 3.1 से 3.3 — संपूर्ण अभ्यास हल कुंजी",
      "title_en": "NCERT/SCERT Exercises 3.1 to 3.3 — Complete Solution Key",
      "headers_hi": [
        "प्रश्नावली",
        "मुख्य पाठ्यपुस्तक प्रश्न",
        "नियम / तर्क",
        "सटीक अंतिम उत्तर"
      ],
      "headers_en": [
        "Exercise",
        "Key Textbook Problem",
        "Rule / Reasoning",
        "Exact Final Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "Ex 3.1 Q1",
            "मेज़ पर रखे टेबल लैंप की स्थिति कैसे बताएँगे?",
            "दो लंबवत किनारों से दूरी मापकर (x, y)",
            "लगभग (25 सेमी, 15 सेमी) जैसा क्रमित युग्म"
          ],
          "cells_en": [
            "Ex 3.1 Q1",
            "How to locate a table lamp on a study table?",
            "Measure distances from 2 perpendicular edges",
            "An ordered pair like (25 cm, 15 cm)"
          ]
        },
        {
          "cells_hi": [
            "Ex 3.2 Q1(i)",
            "क्षैतिज और ऊर्ध्वाधर रेखाओं के नाम क्या हैं?",
            "कार्तीय तल की मानक परिभाषा",
            "क्षैतिज = x-अक्ष, ऊर्ध्वाधर = y-अक्ष"
          ],
          "cells_en": [
            "Ex 3.2 Q1(i)",
            "Names of horizontal and vertical lines?",
            "Standard Cartesian plane definition",
            "Horizontal: x-axis; Vertical: y-axis"
          ]
        },
        {
          "cells_hi": [
            "Ex 3.2 Q1(ii-iii)",
            "प्रत्येक भाग व प्रतिच्छेद बिंदु का नाम लिखें",
            "4 भाग तथा (0, 0)",
            "प्रत्येक भाग = चतुर्थांश; प्रतिच्छेद = मूलबिंदु"
          ],
          "cells_en": [
            "Ex 3.2 Q1(ii-iii)",
            "Name each part & intersection point",
            "4 regions and (0, 0)",
            "Part = Quadrant; Intersection = Origin"
          ]
        },
        {
          "cells_hi": [
            "Ex 3.2 Q2",
            "आकृति 3.14 से B, C, L, M के निर्देशांक",
            "B(−5,2), C(5,−5), L(0,5), M(−3,0)",
            "D का भुज = 6; H की कोटि = −3"
          ],
          "cells_en": [
            "Ex 3.2 Q2",
            "Coordinates from Fig 3.14 for B, C, L, M",
            "B(-5,2), C(5,-5), L(0,5), M(-3,0)",
            "Abscissa of D = 6; Ordinate of H = -3"
          ]
        },
        {
          "cells_hi": [
            "Ex 3.3 Q1",
            "(−2,4), (3,−1), (−1,0), (1,2), (−3,−5) के स्थान",
            "चिह्न नियम व अक्ष नियम लगाएँ",
            "II, IV, x-अक्ष, I, III क्रमशः"
          ],
          "cells_en": [
            "Ex 3.3 Q1",
            "Locate (-2,4), (3,-1), (-1,0), (1,2), (-3,-5)",
            "Apply quadrant sign & axis rules",
            "II, IV, x-axis, I, III respectively"
          ]
        },
        {
          "cells_hi": [
            "Ex 3.3 Q2",
            "सारणी (−2,8), (−1,7), (0,−1.25), (1,3), (3,−1) आलेखन",
            "1 सेमी = 1 इकाई पैमाना लेकर",
            "II, II, y-अक्ष, I, IV में सटीक बिंदु"
          ],
          "cells_en": [
            "Ex 3.3 Q2",
            "Plot (-2,8), (-1,7), (0,-1.25), (1,3), (3,-1)",
            "Use scale 1 cm = 1 unit",
            "Located in II, II, y-axis, I, IV"
          ]
        }
      ]
    },
    "concept_md_hi": "### Ex 3.1 Q2 (सड़क योजना / Street Plan का सार)\nनगर की दो मुख्य सड़कें केंद्र पर उत्तर-दक्षिण तथा पूर्व-पश्चिम में मिलती हैं और $5$ समांतर सड़कें दोनों दिशाओं में हैं।\n- $(4, 3)$ तक पहुँचने वाली ठीक **एक अद्वितीय** क्रॉस-स्ट्रीट है (उत्तर-दक्षिण की $4$थी और पूर्व-पश्चिम की $3$री सड़क का मिलन)।\n- $(3, 4)$ तक पहुँचने वाली भी ठीक **एक अद्वितीय** क्रॉस-स्ट्रीट है, जो $(4, 3)$ से बिल्कुल भिन्न है!",
    "concept_md_en": "### Key Takeaway of Ex 3.1 Q2 (City Street Plan)\nBoth $(4, 3)$ and $(3, 4)$ name **unique** intersections — confirming why coordinate pairs are strictly ordered!",
    "exam_tip_hi": "ग्राफ कॉपी में बिंदु आलेखित करते समय ऊपर दाएँ कोने पर **पैमाना (Scale: $1$ सेमी $= 1$ इकाई)** तथा चारों सिरों पर तीर ($X, X', Y, Y'$) अवश्य बनाएँ!",
    "exam_tip_en": "Always write the **Scale ($1$ cm $= 1$ unit)** at the top-right corner and draw arrowheads with $X, X', Y, Y'$ labels!",
    "glossary_terms": [
      {
        "term_hi": "पैमाना (Scale)",
        "term_en": "Graph Scale",
        "pronunciation_hi": "पै-मा-ना",
        "definition_hi": "ग्राफ पेपर पर $1$ सेमी या $1$ बड़े खाने द्वारा निरूपित इकाई संख्या।",
        "definition_en": "The number of units represented by $1$ cm or $1$ division on graph paper."
      },
      {
        "term_hi": "अक्ष (Coordinate Axes)",
        "term_en": "Coordinate Axes",
        "pronunciation_hi": "अक्ष",
        "definition_hi": "मूलबिंदु पर परस्पर लंबवत दो संदर्भ रेखाएँ ($x$-अक्ष व $y$-अक्ष)।",
        "definition_en": "The two mutually perpendicular reference lines ($x$-axis and $y$-axis) meeting at the origin."
      }
    ],
    "quick_check": {
      "q_hi": "क्या $(4, 3)$ और $(3, 4)$ एक ही बिंदु को दर्शाते हैं?",
      "q_en": "Do $(4, 3)$ and $(3, 4)$ represent the same point?",
      "answer_hi": "**नहीं**, क्योंकि पहले बिंदु में भुज $4$, कोटि $3$ है जबकि दूसरे में भुज $3$, कोटि $4$ है।",
      "answer_en": "**No**, because the abscissa and ordinate are interchanged ($4 \\neq 3$)."
    }
  },
  {
    "id": "math9-3-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड कक्षा 9 वार्षिक परीक्षा प्रश्न बैंक एवं मॉडल प्रश्नोत्तर",
    "heading_en": "6. Bihar Board Class 9 Annual Exam Question Bank & Model Q&A",
    "analogy_hi": "निर्देशांक ज्यामिति पूरे गणित का सबसे तेज़ स्कोरिंग अध्याय है — कक्षा 9 में $6$ अंक और अगले वर्ष कक्षा 10 बोर्ड में $10$ अंक सीधे इसी समझ से पक्के हो जाते हैं!",
    "analogy_en": "Coordinate Geometry is the fastest-scoring chapter in all of Math — mastering these $6$ marks in Class 9 directly powers $10$ marks in Class 10 Matric!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB कक्षा 9 वार्षिक परीक्षा — निर्देशांक ज्यामिति मॉडल बैंक",
      "title_en": "BSEB Class 9 Annual Exam — Coordinate Geometry Model Bank",
      "headers_hi": [
        "श्रेणी",
        "संभावित परीक्षा प्रश्न",
        "अंक",
        "तुरंत जाँच कुंजी"
      ],
      "headers_en": [
        "Category",
        "High-Yield Exam Question",
        "Marks",
        "Instant Answer Key"
      ],
      "rows": [
        {
          "cells_hi": [
            "OMR 1",
            "मूलबिंदु के निर्देशांक क्या होते हैं?",
            "1M",
            "(0, 0)"
          ],
          "cells_en": [
            "OMR 1",
            "Coordinates of the origin?",
            "1M",
            "(0, 0)"
          ]
        },
        {
          "cells_hi": [
            "OMR 2",
            "बिंदु (−4, 6) की x-अक्ष से दूरी क्या है?",
            "1M",
            "6 इकाई (|y|)"
          ],
          "cells_en": [
            "OMR 2",
            "Distance of (-4, 6) from x-axis?",
            "1M",
            "6 units (|y|)"
          ]
        },
        {
          "cells_hi": [
            "OMR 3",
            "बिंदु (4, −3) का x-अक्ष में प्रतिबिंब क्या होगा?",
            "1M",
            "(4, 3)"
          ],
          "cells_en": [
            "OMR 3",
            "Mirror image of (4, -3) in x-axis?",
            "1M",
            "(4, 3)"
          ]
        },
        {
          "cells_hi": [
            "लघु (2M)",
            "(−2,4), (3,−1), (−1,0), (−3,−5) के चतुर्थांश/अक्ष बताएँ।",
            "2M",
            "II, IV, x-अक्ष, III"
          ],
          "cells_en": [
            "Short (2M)",
            "Identify quadrants/axes of (-2,4), (3,-1), (-1,0), (-3,-5).",
            "2M",
            "II, IV, x-axis, III"
          ]
        },
        {
          "cells_hi": [
            "दीर्घ (5M)",
            "A(1,2), B(−3,2), C(−3,−2), D(1,−2) से बनी आकृति, परिमाप व क्षेत्रफल",
            "5M",
            "वर्ग (भुजा 4), परिमाप 16, क्षेत्रफल 16"
          ],
          "cells_en": [
            "Long (5M)",
            "Figure, perimeter & area of A(1,2), B(-3,2), C(-3,-2), D(1,-2)",
            "5M",
            "Square (side 4), P = 16, Area = 16"
          ]
        }
      ]
    },
    "concept_md_hi": "### अंतिम 1-मिनट OMR रिवीजन कुंजी\n- $x$-अक्ष पर प्रत्येक बिंदु की कोटि $= 0$; $y$-अक्ष पर प्रत्येक बिंदु का भुज $= 0$।\n- यदि भुज और कोटि दोनों धनात्मक हों $\\to$ चतुर्थांश I; दोनों ऋणात्मक हों $\\to$ चतुर्थांश III।\n- दोनों अक्षों के बीच का कोण $= 90^\\circ$ (लंबवत)।",
    "concept_md_en": "### 1-Minute OMR Revision Key\n- On $x$-axis, ordinate $= 0$; on $y$-axis, abscissa $= 0$.\n- Same non-zero signs lie in Quadrants I or III; opposite signs in II or IV.\n- Angle between the two coordinate axes is $90^\\circ$.",
    "exam_tip_hi": "यदि प्रश्न पूछे \"भुज और कोटि दोनों बराबर व शून्येतर हैं\" ($x = y \\neq 0$), तो बिंदु हमेशा चतुर्थांश **I या III** में होगा!",
    "exam_tip_en": "If abscissa equals ordinate and is non-zero ($x = y \\neq 0$), the point always lies in **Quadrant I or III**!",
    "glossary_terms": [
      {
        "term_hi": "निर्देशांक (Coordinates)",
        "term_en": "Coordinates",
        "pronunciation_hi": "निर्-दे-शांक",
        "definition_hi": "समतल में किसी बिंदु की सटीक स्थिति बताने वाले भुज व कोटि का युग्म $(x, y)$।",
        "definition_en": "The pair $(x, y)$ of abscissa and ordinate uniquely locating a point in the plane."
      },
      {
        "term_hi": "समकोणिक अक्ष",
        "term_en": "Rectangular Axes",
        "pronunciation_hi": "सम-को-णिक अक्ष",
        "definition_hi": "मूलबिंदु पर $90^\\circ$ के कोण पर काटने वाले $x$-अक्ष व $y$-अक्ष।",
        "definition_en": "Coordinate axes intersecting at right angles ($90^\\circ$) at the origin."
      }
    ],
    "quick_check": {
      "q_hi": "यदि किसी बिंदु की कोटि $0$ हो और भुज $-5$ हो, तो बिंदु के निर्देशांक क्या होंगे?",
      "q_en": "If a point has ordinate $0$ and abscissa $-5$, what are its coordinates?",
      "answer_hi": "$(-5, 0)$ (ऋणात्मक $x$-अक्ष पर स्थित)।",
      "answer_en": "$(-5, 0)$ (lies on the negative $x$-axis)."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [
    {
      "latex": "O = (0, 0), \\quad P_{x\\text{-axis}} = (x, 0), \\quad P_{y\\text{-axis}} = (0, y)",
      "label_hi": "मूलबिंदु तथा अक्षों पर स्थित बिंदु",
      "label_en": "Origin & Points on Coordinate Axes",
      "when_to_use_hi": "अक्षों पर बिंदु की पहचान और OMR प्रश्नों में",
      "when_to_use_en": "Identifying points lying on x-axis, y-axis, or origin"
    },
    {
      "latex": "d(P, x\\text{-axis}) = |y|, \\qquad d(P, y\\text{-axis}) = |x|",
      "label_hi": "अक्षों से लांबिक दूरी सूत्र",
      "label_en": "Perpendicular Distance from Axes",
      "when_to_use_hi": "किसी बिंदु की x-अक्ष या y-अक्ष से दूरी निकालने में",
      "when_to_use_en": "Computing perpendicular distance of P(x, y) from either axis"
    },
    {
      "latex": "M_x(x, y) = (x, -y), \\qquad M_y(x, y) = (-x, y)",
      "label_hi": "अक्षों के सापेक्ष दर्पण प्रतिबिंब",
      "label_en": "Mirror Reflections in Coordinate Axes",
      "when_to_use_hi": "x-अक्ष या y-अक्ष में बिंदु का प्रतिबिंब ज्ञात करने में",
      "when_to_use_en": "Finding reflection of a point across x-axis or y-axis"
    }
  ],
  "key_dates_or_facts": [
    {
      "tag": "Quadrants",
      "fact_hi": "I: (+,+), II: (−,+), III: (−,−), IV: (+,−) — सदैव वामावर्त क्रम।",
      "fact_en": "I: (+,+), II: (-,+), III: (-,-), IV: (+,-) in anti-clockwise order."
    },
    {
      "tag": "Order",
      "fact_hi": "यदि x ≠ y तो (x, y) ≠ (y, x); पहले हमेशा भुज (x), फिर कोटि (y)।",
      "fact_en": "If x != y then (x, y) != (y, x); always write abscissa x before ordinate y."
    },
    {
      "tag": "Axes",
      "fact_hi": "अक्षों पर स्थित बिंदु किसी भी चतुर्थांश में नहीं गिने जाते।",
      "fact_en": "Points lying on the x-axis or y-axis do not belong to any quadrant."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "बिंदु (−4, 6) की x-अक्ष से दूरी −4 या 4 लिख देना।",
      "mistake_en": "Giving the x-coordinate (-4 or 4) as distance from the x-axis.",
      "fix_hi": "x-अक्ष से दूरी सदैव |y| = 6 तथा y-अक्ष से दूरी सदैव |x| = 4 होती है!",
      "fix_en": "Distance from x-axis is |y| = 6; distance from y-axis is |x| = 4!"
    },
    {
      "mistake_hi": "बिंदु (0, −5) को x-अक्ष पर बता देना।",
      "mistake_en": "Saying (0, -5) lies on the x-axis because x = 0.",
      "fix_hi": "जहाँ x = 0 हो वह y-अक्ष है, और जहाँ y = 0 हो वह x-अक्ष है!",
      "fix_en": "x = 0 means y-axis; y = 0 means x-axis!"
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "चतुर्थांश व अक्ष पहचान OMR प्रश्न",
      "topic_en": "Quadrant & Axis Identification MCQs",
      "years": [
        "Model 2023",
        "Model 2024",
        "Model 2025"
      ],
      "expected_marks": 2
    },
    {
      "topic_hi": "भुज, कोटि व अक्षों से लांबिक दूरी",
      "topic_en": "Abscissa, Ordinate & Perpendicular Distances",
      "years": [
        "Model 2023",
        "Model 2024",
        "Model 2025"
      ],
      "expected_marks": 2
    },
    {
      "topic_hi": "कार्तीय तल पर बिंदु आलेखन व आकृति पहचान",
      "topic_en": "Plotting Ordered Pairs & Grid Geometry",
      "years": [
        "Model 2024",
        "Model 2025"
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
  'bseb-9-math-ch3',
  2,
  'छात्र कार्तीय तल के अक्ष, मूलबिंदु और चारों चतुर्थांशों की पहचान कर सकेंगे, भुज-कोटि व अक्षों से दूरी बता सकेंगे तथा ग्राफ पेपर पर बिंदुओं का सटीक आलेखन कर सकेंगे।',
  'Students will identify axes, origin, and 4 quadrants, distinguish abscissa/ordinate and axis distances, and accurately plot ordered pairs on graph paper.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "कक्षा सीटिंग ग्रिड गतिविधि से कार्तीय तल, चतुर्थांश व भुज-कोटि",
    "phase_en": "Classroom Seating Grid to Cartesian Plane, Quadrants & Terms",
    "teacher_action_hi": "कक्षा की बेंचों को स्तंभ (x) और पंक्ति (y) मानकर बीच के छात्र को O(0,0) घोषित करें; फिर बोर्ड पर चारों चतुर्थांशों के चिह्न तथा भुज-कोटि लिखवाएँ।",
    "teacher_action_en": "Turn classroom desks into a live coordinate grid with the center student as O(0,0); then map the 4 quadrant signs and abscissa/ordinate on the board.",
    "student_check_hi": "पूछें: (−4, 6) का भुज, कोटि, चतुर्थांश तथा x-अक्ष से दूरी क्या हैं?",
    "student_check_en": "Check: State abscissa, ordinate, quadrant, and distance from x-axis for (-4, 6)."
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "अक्षों पर बिंदु, दर्पण प्रतिबिंब एवं ग्राफ आलेखन अभ्यास",
    "phase_en": "Points on Axes, Reflections & Plotting Practice",
    "teacher_action_hi": "बोर्ड ग्रिड पर A(1,2), B(−3,2), C(−3,−2), D(1,−2) आलेखित कर वर्ग बनवाएँ तथा (0,−5) और (−5,0) का अंतर स्पष्ट करें।",
    "teacher_action_en": "Plot A(1,2), B(-3,2), C(-3,-2), D(1,-2) on a board grid to form a square, and contrast (0,-5) with (-5,0).",
    "student_check_hi": "छात्रों से (4, −3) का x-अक्ष और y-अक्ष में प्रतिबिंब पूछें।",
    "student_check_en": "Ask students for reflections of (4, -3) in both axes."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड कुंजी (निर्देशांक ज्यामिति)",
    "heading_en": "Blackboard Key (Coordinate Geometry)",
    "points_hi": [
      "मूलबिंदु O(0, 0) | चतुर्थांश: I(+,+), II(−,+), III(−,−), IV(+,−)",
      "भुज = x-निर्देशांक = y-अक्ष से दूरी | कोटि = y-निर्देशांक = x-अक्ष से दूरी",
      "x-अक्ष पर (x, 0) | y-अक्ष पर (0, y) | दूरी सदैव धनात्मक: |x|, |y|",
      "प्रतिबिंब: x-अक्ष में (x, −y) | y-अक्ष में (−x, y)"
    ],
    "points_en": [
      "Origin O(0, 0) | Quadrants: I(+,+), II(-,+), III(-,-), IV(+,-)",
      "Abscissa = x (dist from y-axis = |x|) | Ordinate = y (dist from x-axis = |y|)",
      "On x-axis: (x, 0) | On y-axis: (0, y)",
      "Reflection: in x-axis -> (x, -y) | in y-axis -> (-x, y)"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "मानव कार्तीय तल खेल (Human Coordinate Grid)",
    "title_en": "Human Coordinate Grid Game",
    "materials_hi": "फर्श पर चाक से खींची X व Y रेखाएँ",
    "materials_en": "Chalk X and Y axes drawn on classroom floor",
    "steps_hi": "शिक्षक कोई निर्देशांक (जैसे (−2, 1), (0, 3), (2, −2)) बोलेंगे; बुलाया गया छात्र मूलबिंदु से सही कदम चलकर उस स्थान पर खड़ा होगा और चतुर्थांश या अक्ष का नाम बोलेगा।",
    "steps_en": "Teacher calls out coordinates like (-2, 1), (0, 3), (2, -2); students walk from Origin on the floor grid to the exact spot and name the quadrant or axis."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "(−2,4), (3,−1), (−1,0), (1,2), (−3,−5), (0,−4) के चतुर्थांश या अक्ष लिखें।",
    "task_en": "State the quadrant or axis for (-2,4), (3,-1), (-1,0), (1,2), (-3,-5), (0,-4)."
  },
  {
    "level": "BOARD",
    "task_hi": "ग्राफ पेपर पर P(3,2), Q(−3,2), R(−3,−2), S(3,−2) आलेखित करें और आयत का क्षेत्रफल ज्ञात करें।",
    "task_en": "Plot P(3,2), Q(-3,2), R(-3,-2), S(3,-2) on graph paper and find the rectangle area."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "शीर्ष A(0, 4), B(−3, 0), C(3, 0) से बने त्रिभुज ABC को आलेखित करें और उसका आधार, ऊँचाई व क्षेत्रफल निकालें।",
    "task_en": "Plot triangle ABC with A(0, 4), B(-3, 0), C(3, 0) and find its base, height, and area."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र बिंदु (x, y) में x को x-अक्ष से दूरी समझ बैठते हैं।",
    "misconception_en": "Students assume x in (x, y) is the distance from the x-axis.",
    "correction_hi": "आकृति में लंब खींचकर दिखाएँ कि x-अक्ष से ऊँचाई y है और y-अक्ष से क्षैतिज दूरी x है।",
    "correction_en": "Draw perpendiculars on a plotted point to visually prove height from x-axis is |y| and distance from y-axis is |x|."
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
    '10000027-0003-4000-8000-000000000001', 'bseb-9-math', 'bseb-9-math-ch3', 'Four Quadrants Signs', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Class 9',
    'कार्तीय तल के चारों चतुर्थांशों के चिह्न और मूलबिंदु के निर्देशांक क्या होते हैं?',
    'State the signs of all four quadrants and the coordinates of the origin.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "चतुर्थांश I, II, III, IV के चिह्न परिपाटी और मूलबिंदु O के निर्देशांक बताएँ।",
  "front_en": "Give the sign conventions of Quadrants I, II, III, IV and the coordinates of Origin O.",
  "back_hi": "I: (+, +) | II: (−, +) | III: (−, −) | IV: (+, −) | मूलबिंदु O = (0, 0)।",
  "back_en": "I: (+, +) | II: (-, +) | III: (-, -) | IV: (+, -) | Origin O = (0, 0).",
  "mnemonic_hi": "I व III समान चिह्न; II व IV विपरीत चिह्न!",
  "mnemonic_en": "I & III have same signs; II & IV have opposite signs!",
  "formula_latex": "O = (0, 0), \\quad I(+,+),\\; II(-,+),\\; III(-,-),\\; IV(+,-)"
}$json$::jsonb,
    true
  ),
  (
    '10000027-0003-4000-8000-000000000002', 'bseb-9-math', 'bseb-9-math-ch3', 'Abscissa, Ordinate & Axis Distances', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Class 9',
    'बिंदु P(x, y) की x-अक्ष व y-अक्ष से लांबिक दूरी और अक्षों पर बिंदु का रूप क्या होता है?',
    'State the perpendicular distances of P(x, y) from both axes and the form of points on each axis.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "P(x, y) की x-अक्ष व y-अक्ष से दूरी क्या है? x-अक्ष व y-अक्ष पर स्थित बिंदु कैसे लिखे जाते हैं?",
  "front_en": "What are the distances of P(x, y) from the x- and y-axes? How are points on each axis written?",
  "back_hi": "x-अक्ष से दूरी = |y| (कोटि का परिमाण); y-अक्ष से दूरी = |x| (भुज का परिमाण)। x-अक्ष पर (x, 0); y-अक्ष पर (0, y)।",
  "back_en": "Dist from x-axis = |y|; dist from y-axis = |x|. Point on x-axis = (x, 0); on y-axis = (0, y).",
  "mnemonic_hi": "उल्टा अक्ष दूरी देता है: x-अक्ष से |y|, y-अक्ष से |x|!",
  "mnemonic_en": "Opposite coordinate gives axis distance: |y| from x-axis, |x| from y-axis!",
  "formula_latex": "d(P, x\\text{-axis}) = |y|, \\qquad d(P, y\\text{-axis}) = |x|"
}$json$::jsonb,
    true
  ),
  (
    '10000027-0003-4000-8000-000000000003', 'bseb-9-math', 'bseb-9-math-ch3', 'Point Location Match', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB Class 9',
    'प्रत्येक बिंदु को उसके सटीक चतुर्थांश या अक्ष से मिलाएँ:',
    'Match each coordinate point with its exact quadrant or axis:',
    NULL, NULL,
    'चिह्नों (+, −) और शून्य निर्देशांक की स्थिति देखें।', 'Check the signs (+, -) and any zero coordinate.',
    '(−3, 4) चतुर्थांश II में, (−2, −5) चतुर्थांश III में, (4, −1) चतुर्थांश IV में तथा (0, 6) y-अक्ष पर स्थित है।', '(-3, 4) is in Q II, (-2, -5) in Q III, (4, -1) in Q IV, and (0, 6) lies on the y-axis.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "बिंदुओं को सही स्थान से जोड़ें",
  "instruction_en": "Match each point to its exact location",
  "pairs": [
    {
      "id": "cg-m1",
      "left_hi": "(−3, 4)",
      "left_en": "(-3, 4)",
      "right_hi": "चतुर्थांश II (−, +)",
      "right_en": "Quadrant II (-, +)"
    },
    {
      "id": "cg-m2",
      "left_hi": "(−2, −5)",
      "left_en": "(-2, -5)",
      "right_hi": "चतुर्थांश III (−, −)",
      "right_en": "Quadrant III (-, -)"
    },
    {
      "id": "cg-m3",
      "left_hi": "(4, −1)",
      "left_en": "(4, -1)",
      "right_hi": "चतुर्थांश IV (+, −)",
      "right_en": "Quadrant IV (+, -)"
    },
    {
      "id": "cg-m4",
      "left_hi": "(0, 6)",
      "left_en": "(0, 6)",
      "right_hi": "y-अक्ष पर स्थित",
      "right_en": "Lies on y-axis"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000027-0003-4000-8000-000000000004', 'bseb-9-math', 'bseb-9-math-ch3', 'Reading Points on Cartesian Plane', 'PRACTICE', 'DIAGRAM_LABEL', 'BOARD', 'BSEB Class 9',
    'कार्तीय तल की आकृति में चिह्नित बिंदुओं (1), (2) और (3) के सटीक निर्देशांक पहचानें:',
    'Identify the exact coordinates of points (1), (2), and (3) plotted on the Cartesian plane:',
    NULL, NULL,
    'पहले क्षैतिज x मान और फिर ऊर्ध्वाधर y मान पढ़ें।', 'Read horizontal x-value first, then vertical y-value.',
    'बिंदु (1) चतुर्थांश II में (−3, 2), बिंदु (2) x-अक्ष पर (4, 0) और बिंदु (3) चतुर्थांश IV में (2, −3) पर स्थित है।', 'Point (1) is (-3, 2) in Q II, point (2) is (4, 0) on x-axis, and point (3) is (2, -3) in Q IV.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "DIAGRAM_LABEL",
  "instruction_hi": "ग्राफ पर अंकित बिंदुओं (1), (2) और (3) के निर्देशांक चुनें",
  "instruction_en": "Select exact coordinates for points (1), (2), and (3)",
  "diagram": {
    "type": "SVG_DIAGRAM",
    "title_hi": "कार्तीय तल पर बिंदुओं (1), (2), (3) के निर्देशांक पढ़ें",
    "title_en": "Read Coordinates of Points (1), (2), (3) on Cartesian Plane",
    "caption_hi": "प्रत्येक ग्रिड इकाई = 1; पहले भुज (x) फिर कोटि (y) पढ़ें।",
    "caption_en": "Each grid step = 1 unit; read abscissa (x) then ordinate (y).",
    "viewBox": "0 0 560 280",
    "elements": [
      {
        "kind": "arrow",
        "x1": 50,
        "y1": 140,
        "x2": 510,
        "y2": 140,
        "stroke": "#0F172A",
        "strokeWidth": 2
      },
      {
        "kind": "arrow",
        "x1": 280,
        "y1": 265,
        "x2": 280,
        "y2": 15,
        "stroke": "#0F172A",
        "strokeWidth": 2
      },
      {
        "kind": "label",
        "x": 520,
        "y": 144,
        "text_hi": "X",
        "text_en": "X",
        "fill": "#0F172A",
        "fontSize": 13,
        "anchor": "start",
        "bold": true
      },
      {
        "kind": "label",
        "x": 280,
        "y": 12,
        "text_hi": "Y",
        "text_en": "Y",
        "fill": "#0F172A",
        "fontSize": 13,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "line",
        "x1": 160,
        "y1": 140,
        "x2": 160,
        "y2": 60,
        "stroke": "#1E3A8A",
        "strokeWidth": 1.5,
        "dashed": true
      },
      {
        "kind": "line",
        "x1": 280,
        "y1": 60,
        "x2": 160,
        "y2": 60,
        "stroke": "#1E3A8A",
        "strokeWidth": 1.5,
        "dashed": true
      },
      {
        "kind": "label",
        "x": 160,
        "y": 158,
        "text_hi": "-3",
        "text_en": "-3",
        "fill": "#334155",
        "fontSize": 12,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "label",
        "x": 294,
        "y": 64,
        "text_hi": "+2",
        "text_en": "+2",
        "fill": "#334155",
        "fontSize": 12,
        "anchor": "start",
        "bold": true
      },
      {
        "kind": "circle",
        "cx": 160,
        "cy": 60,
        "r": 15,
        "fill": "#EFF6FF",
        "stroke": "#1E3A8A",
        "strokeWidth": 2
      },
      {
        "kind": "label",
        "x": 160,
        "y": 65,
        "text_hi": "(1)",
        "text_en": "(1)",
        "fill": "#1E3A8A",
        "fontSize": 12,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "label",
        "x": 440,
        "y": 168,
        "text_hi": "+4",
        "text_en": "+4",
        "fill": "#047857",
        "fontSize": 12,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "circle",
        "cx": 440,
        "cy": 140,
        "r": 15,
        "fill": "#ECFDF5",
        "stroke": "#059669",
        "strokeWidth": 2
      },
      {
        "kind": "label",
        "x": 440,
        "y": 145,
        "text_hi": "(2)",
        "text_en": "(2)",
        "fill": "#047857",
        "fontSize": 12,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "line",
        "x1": 360,
        "y1": 140,
        "x2": 360,
        "y2": 230,
        "stroke": "#DC2626",
        "strokeWidth": 1.5,
        "dashed": true
      },
      {
        "kind": "line",
        "x1": 280,
        "y1": 230,
        "x2": 360,
        "y2": 230,
        "stroke": "#DC2626",
        "strokeWidth": 1.5,
        "dashed": true
      },
      {
        "kind": "label",
        "x": 360,
        "y": 130,
        "text_hi": "+2",
        "text_en": "+2",
        "fill": "#334155",
        "fontSize": 12,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "label",
        "x": 266,
        "y": 234,
        "text_hi": "-3",
        "text_en": "-3",
        "fill": "#334155",
        "fontSize": 12,
        "anchor": "end",
        "bold": true
      },
      {
        "kind": "circle",
        "cx": 360,
        "cy": 230,
        "r": 15,
        "fill": "#FEF2F2",
        "stroke": "#DC2626",
        "strokeWidth": 2
      },
      {
        "kind": "label",
        "x": 360,
        "y": 235,
        "text_hi": "(3)",
        "text_en": "(3)",
        "fill": "#B91C1C",
        "fontSize": 12,
        "anchor": "middle",
        "bold": true
      }
    ]
  },
  "hotspots": [
    {
      "id": "cg-h1",
      "x": 160,
      "y": 60,
      "label_code": "1",
      "answer_hi": "(−3, 2)",
      "answer_en": "(-3, 2)",
      "options_hi": [
        "(−3, 2)",
        "(4, 0)",
        "(2, −3)"
      ],
      "options_en": [
        "(-3, 2)",
        "(4, 0)",
        "(2, -3)"
      ]
    },
    {
      "id": "cg-h2",
      "x": 440,
      "y": 140,
      "label_code": "2",
      "answer_hi": "(4, 0)",
      "answer_en": "(4, 0)",
      "options_hi": [
        "(−3, 2)",
        "(4, 0)",
        "(2, −3)"
      ],
      "options_en": [
        "(-3, 2)",
        "(4, 0)",
        "(2, -3)"
      ]
    },
    {
      "id": "cg-h3",
      "x": 360,
      "y": 230,
      "label_code": "3",
      "answer_hi": "(2, −3)",
      "answer_en": "(2, -3)",
      "options_hi": [
        "(−3, 2)",
        "(4, 0)",
        "(2, −3)"
      ],
      "options_en": [
        "(-3, 2)",
        "(4, 0)",
        "(2, -3)"
      ]
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000027-0003-4000-8000-000000000005', 'bseb-9-math', 'bseb-9-math-ch3', 'Ordered Pair Definition', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB Class 9',
    'किसी बिंदु के निर्देशांक युग्म का सही क्रम व्यवस्थित करें:',
    'Arrange the tokens in exact order to express a coordinate ordered pair:',
    NULL, NULL,
    'बिंदु P(x, y) में पहले भुज (x) और फिर कोटि (y) लिखी जाती है।', 'Point P(x, y) lists Abscissa (x) first, then Ordinate (y).',
    'सही रूप: P(x, y) = ( भुज , कोटि )।', 'Exact form: P(x, y) = ( Abscissa , Ordinate ).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "सही क्रम में टोकन जोड़कर निर्देशांक युग्म नियम बनाएँ",
  "prompt_en": "Arrange tokens to build the coordinate ordered pair rule",
  "grammar_formula": "P(x, y) = ( भुज , कोटि )",
  "tokens": [
    "P(x, y)",
    "=",
    "(",
    "भुज",
    ",",
    "कोटि",
    ")"
  ],
  "distractors": [
    "मूलबिंदु",
    "चतुर्थांश",
    "अक्ष"
  ],
  "correct_sentence": "P(x, y) = ( भुज , कोटि )",
  "pronunciation_hi": "पी एक्स वाई ब-रा-बर भुज कॉ-मा को-टि"
}$json$::jsonb,
    true
  ),
  (
    '10000027-0003-4000-8000-000000000006', 'bseb-9-math', 'bseb-9-math-ch3', 'Town Map Coordinate Navigation', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB Class 9',
    'दरभंगा शहर के नक्शे पर मुख्य चौक को मूलबिंदु $O(0, 0)$ मानकर आपका विद्यालय $4$ किमी पश्चिम (ऋणात्मक $x$-दिशा) और $3$ किमी दक्षिण (ऋणात्मक $y$-दिशा) में स्थित है। विद्यालय के निर्देशांक और चतुर्थांश क्या होंगे?',
    'On a Darbhanga town map with the main square as Origin $O(0, 0)$, your school lies $4$ km West (negative $x$) and $3$ km South (negative $y$). Choose its coordinates and quadrant:',
    NULL, NULL,
    'पश्चिम $\to x = -4$, दक्षिण $\to y = -3$; दोनों ऋणात्मक होने पर तृतीय चतुर्थांश (III) होता है।', 'West means $x = -4$, South means $y = -3$; $(-,-)$ is Quadrant III.',
    'विद्यालय के निर्देशांक $(-4, -3)$ हैं, जो तृतीय चतुर्थांश (III) में स्थित है।', 'The school is located at $(-4, -3)$ in Quadrant III.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "PICTURE_GRAMMAR",
  "scene_title_hi": "दरभंगा नगर नक्शा निर्देशांक खोज",
  "scene_title_en": "Darbhanga Town Map Coordinate Locator",
  "prompt_hi": "4 किमी पश्चिम व 3 किमी दक्षिण में स्थित विद्यालय का सही पता चुनें:",
  "prompt_en": "Choose the right coordinate and quadrant for 4 km West and 3 km South:",
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "(4, −3) — चतुर्थांश IV",
      "label_en": "(4, -3) — Quadrant IV"
    },
    {
      "id": "c2",
      "icon": "PenTool",
      "label_hi": "(−4, 3) — चतुर्थांश II",
      "label_en": "(-4, 3) — Quadrant II"
    },
    {
      "id": "c3",
      "icon": "Search",
      "label_hi": "(−4, −3) — चतुर्थांश III",
      "label_en": "(-4, -3) — Quadrant III"
    },
    {
      "id": "c4",
      "icon": "List",
      "label_hi": "(−3, −4) — चतुर्थांश I",
      "label_en": "(-3, -4) — Quadrant I"
    }
  ],
  "correct_choice_id": "c3"
}$json$::jsonb,
    true
  ),
  (
    '10000027-0003-4000-8000-000000000007', 'bseb-9-math', 'bseb-9-math-ch3', 'Origin Coordinates', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'कार्तीय तल में **मूलबिंदु (Origin)** के निर्देशांक क्या होते हैं?',
    'What are the coordinates of the **Origin** in the Cartesian plane?',
    $json$[{"key":"A","text_hi":"$(0, 0)$","text_en":"$(0, 0)$"},{"key":"B","text_hi":"$(1, 0)$","text_en":"$(1, 0)$"},{"key":"C","text_hi":"$(0, 1)$","text_en":"$(0, 1)$"},{"key":"D","text_hi":"$(1, 1)$","text_en":"$(1, 1)$"}]$json$::jsonb, 'A',
    'मूलबिंदु पर $x$-अक्ष और $y$-अक्ष दोनों के शून्य मिलते हैं।', 'Both $x$-axis and $y$-axis zeroes meet at the origin.',
    'मूलबिंदु $O$ के निर्देशांक सदैव $(0, 0)$ होते हैं।', 'The origin always has coordinates $(0, 0)$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0003-4000-8000-000000000008', 'bseb-9-math', 'bseb-9-math-ch3', 'Quadrant II', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'बिंदु $(-2, 4)$ किस चतुर्थांश में स्थित है?',
    'In which quadrant does the point $(-2, 4)$ lie?',
    $json$[{"key":"A","text_hi":"प्रथम चतुर्थांश (I)","text_en":"Quadrant I"},{"key":"B","text_hi":"द्वितीय चतुर्थांश (II)","text_en":"Quadrant II"},{"key":"C","text_hi":"तृतीय चतुर्थांश (III)","text_en":"Quadrant III"},{"key":"D","text_hi":"चतुर्थ चतुर्थांश (IV)","text_en":"Quadrant IV"}]$json$::jsonb, 'B',
    'यहाँ भुज ऋणात्मक ($-$) और कोटि धनात्मक ($+$) है।', 'Here $x < 0$ and $y > 0$, i.e. $(-, +)$.',
    'चिह्न $(-, +)$ द्वितीय चतुर्थांश (II) को दर्शाता है।', 'Signs $(-, +)$ belong to Quadrant II.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0003-4000-8000-000000000009', 'bseb-9-math', 'bseb-9-math-ch3', 'Abscissa Value', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'बिंदु $(-3, 5)$ का **भुज (Abscissa)** क्या है?',
    'What is the **abscissa** of the point $(-3, 5)$?',
    $json$[{"key":"A","text_hi":"$5$","text_en":"$5$"},{"key":"B","text_hi":"$3$","text_en":"$3$"},{"key":"C","text_hi":"$-3$","text_en":"$-3$"},{"key":"D","text_hi":"$-5$","text_en":"$-5$"}]$json$::jsonb, 'C',
    'भुज किसी बिंदु का पहला निर्देशांक ($x$-निर्देशांक) होता है।', 'Abscissa is the first ($x$) coordinate of the point.',
    'बिंदु $(-3, 5)$ में $x$-निर्देशांक अर्थात् भुज $-3$ है।', 'In $(-3, 5)$, the abscissa ($x$-coordinate) is $-3$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0003-4000-8000-000000000010', 'bseb-9-math', 'bseb-9-math-ch3', 'Ordinate Value', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    'बिंदु $(4, -7)$ की **कोटि (Ordinate)** क्या है?',
    'What is the **ordinate** of the point $(4, -7)$?',
    $json$[{"key":"A","text_hi":"$4$","text_en":"$4$"},{"key":"B","text_hi":"$7$","text_en":"$7$"},{"key":"C","text_hi":"$-4$","text_en":"$-4$"},{"key":"D","text_hi":"$-7$","text_en":"$-7$"}]$json$::jsonb, 'D',
    'कोटि किसी बिंदु का दूसरा निर्देशांक ($y$-निर्देशांक, चिह्न सहित) होती है।', 'Ordinate is the second ($y$) coordinate including its sign.',
    'बिंदु $(4, -7)$ में $y$-निर्देशांक अर्थात् कोटि $-7$ है।', 'In $(4, -7)$, the ordinate ($y$-coordinate) is $-7$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0003-4000-8000-000000000011', 'bseb-9-math', 'bseb-9-math-ch3', 'Point on y-axis', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    'बिंदु $(0, -5)$ कार्तीय तल में कहाँ स्थित है?',
    'Where does the point $(0, -5)$ lie in the Cartesian plane?',
    $json$[{"key":"A","text_hi":"$y$-अक्ष पर","text_en":"On the $y$-axis"},{"key":"B","text_hi":"$x$-अक्ष पर","text_en":"On the $x$-axis"},{"key":"C","text_hi":"तृतीय चतुर्थांश में","text_en":"In Quadrant III"},{"key":"D","text_hi":"चतुर्थ चतुर्थांश में","text_en":"In Quadrant IV"}]$json$::jsonb, 'A',
    'यहाँ $x$-निर्देशांक $0$ है, अतः यह बिंदु सीधे ऊर्ध्वाधर अक्ष पर होगा।', 'Since $x = 0$, the point lies directly on the vertical axis.',
    '$(0, y)$ रूप का प्रत्येक बिंदु $y$-अक्ष पर स्थित होता है।', 'Every point of the form $(0, y)$ lies on the $y$-axis.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0003-4000-8000-000000000012', 'bseb-9-math', 'bseb-9-math-ch3', 'Distance from x-axis', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    'बिंदु $(-4, 6)$ की **$x$-अक्ष** से लांबिक दूरी कितनी है?',
    'What is the perpendicular distance of the point $(-4, 6)$ from the **$x$-axis**?',
    $json$[{"key":"A","text_hi":"$4$ इकाई","text_en":"$4$ units"},{"key":"B","text_hi":"$6$ इकाई","text_en":"$6$ units"},{"key":"C","text_hi":"$-4$ इकाई","text_en":"$-4$ units"},{"key":"D","text_hi":"$10$ इकाई","text_en":"$10$ units"}]$json$::jsonb, 'B',
    '$x$-अक्ष से दूरी सदैव $|y|$ के बराबर होती है।', 'Perpendicular distance from the $x$-axis equals $|y|$.',
    'बिंदु $(-4, 6)$ की $x$-अक्ष से दूरी $= |y| = |6| = 6$ इकाई।', 'Distance from $x$-axis $= |y| = |6| = 6$ units.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0003-4000-8000-000000000013', 'bseb-9-math', 'bseb-9-math-ch3', 'Quadrant III', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    'बिंदु $(-3, -5)$ किस चतुर्थांश में स्थित है?',
    'In which quadrant does the point $(-3, -5)$ lie?',
    $json$[{"key":"A","text_hi":"प्रथम चतुर्थांश (I)","text_en":"Quadrant I"},{"key":"B","text_hi":"द्वितीय चतुर्थांश (II)","text_en":"Quadrant II"},{"key":"C","text_hi":"तृतीय चतुर्थांश (III)","text_en":"Quadrant III"},{"key":"D","text_hi":"चतुर्थ चतुर्थांश (IV)","text_en":"Quadrant IV"}]$json$::jsonb, 'C',
    'यहाँ भुज और कोटि दोनों ऋणात्मक ($-, -$) हैं।', 'Both abscissa and ordinate are negative: $(-, -)$.',
    'दोनों निर्देशांक ऋणात्मक होने पर बिंदु तृतीय चतुर्थांश (III) में होता है।', 'Negative $x$ and negative $y$ place $(-3, -5)$ in Quadrant III.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0003-4000-8000-000000000014', 'bseb-9-math', 'bseb-9-math-ch3', 'Distance from y-axis', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'बिंदु $(-7, 3)$ की **$y$-अक्ष** से लांबिक दूरी कितनी है?',
    'What is the perpendicular distance of the point $(-7, 3)$ from the **$y$-axis**?',
    $json$[{"key":"A","text_hi":"$-7$ इकाई","text_en":"$-7$ units"},{"key":"B","text_hi":"$3$ इकाई","text_en":"$3$ units"},{"key":"C","text_hi":"$4$ इकाई","text_en":"$4$ units"},{"key":"D","text_hi":"$7$ इकाई","text_en":"$7$ units"}]$json$::jsonb, 'D',
    '$y$-अक्ष से दूरी $= |x|$ होती है और दूरी कभी ऋणात्मक नहीं होती!', 'Distance from $y$-axis $= |x|$, and distance is always non-negative!',
    'बिंदु $(-7, 3)$ की $y$-अक्ष से दूरी $= |-7| = 7$ इकाई।', 'Distance from $y$-axis $= |-7| = 7$ units.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0003-4000-8000-000000000015', 'bseb-9-math', 'bseb-9-math-ch3', 'Quadrant IV', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Class 9',
    'बिंदु $(3, -1)$ किस चतुर्थांश में स्थित है?',
    'In which quadrant does the point $(3, -1)$ lie?',
    $json$[{"key":"A","text_hi":"चतुर्थ चतुर्थांश (IV)","text_en":"Quadrant IV"},{"key":"B","text_hi":"प्रथम चतुर्थांश (I)","text_en":"Quadrant I"},{"key":"C","text_hi":"द्वितीय चतुर्थांश (II)","text_en":"Quadrant II"},{"key":"D","text_hi":"तृतीय चतुर्थांश (III)","text_en":"Quadrant III"}]$json$::jsonb, 'A',
    'भुज धनात्मक ($+$) और कोटि ऋणात्मक ($-$) है।', 'Signs are $(+, -)$.',
    '$(+, -)$ चिह्न चतुर्थ चतुर्थांश (IV) को दर्शाता है।', 'Signs $(+, -)$ lie in Quadrant IV.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0003-4000-8000-000000000016', 'bseb-9-math', 'bseb-9-math-ch3', 'Ordinate on x-axis', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Class 9',
    '$x$-अक्ष पर स्थित प्रत्येक बिंदु की कोटि ($y$-निर्देशांक) सदैव कितनी होती है?',
    'What is the ordinate ($y$-coordinate) of every point lying on the $x$-axis?',
    $json$[{"key":"A","text_hi":"$1$","text_en":"$1$"},{"key":"B","text_hi":"$0$","text_en":"$0$"},{"key":"C","text_hi":"$-1$","text_en":"$-1$"},{"key":"D","text_hi":"कोई भी वास्तविक संख्या","text_en":"Any real number"}]$json$::jsonb, 'B',
    '$x$-अक्ष पर बिंदु का रूप $(x, 0)$ होता है।', 'Points on the $x$-axis have the form $(x, 0)$.',
    '$x$-अक्ष पर हर बिंदु का $y$-निर्देशांक (कोटि) शून्य ($0$) होता है।', 'Every point on the $x$-axis has ordinate $y = 0$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0003-4000-8000-000000000017', 'bseb-9-math', 'bseb-9-math-ch3', 'Mirror Image in x-axis', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'बिंदु $(4, -3)$ का **$x$-अक्ष** में दर्पण प्रतिबिंब (Mirror Image) क्या होगा?',
    'What is the mirror image of the point $(4, -3)$ in the **$x$-axis**?',
    $json$[{"key":"A","text_hi":"$(-4, -3)$","text_en":"$(-4, -3)$"},{"key":"B","text_hi":"$(-4, 3)$","text_en":"$(-4, 3)$"},{"key":"C","text_hi":"$(4, 3)$","text_en":"$(4, 3)$"},{"key":"D","text_hi":"$(-3, 4)$","text_en":"$(-3, 4)$"}]$json$::jsonb, 'C',
    '$x$-अक्ष में प्रतिबिंब लेते समय $x$ वही रहता है और $y$ का चिह्न बदल जाता है: $(x, -y)$।', 'Reflection in the $x$-axis maps $(x, y) \to (x, -y)$.',
    '$(4, -3)$ का $x$-अक्ष में प्रतिबिंब $= (4, -(-3)) = (4, 3)$।', 'Flipping the $y$-sign of $(4, -3)$ yields $(4, 3)$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0003-4000-8000-000000000018', 'bseb-9-math', 'bseb-9-math-ch3', 'Equal Abscissa and Ordinate', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'यदि किसी शून्येतर बिंदु का भुज और कोटि दोनों बराबर हों ($x = y \neq 0$), तो वह बिंदु किन चतुर्थांशों में हो सकता है?',
    'If a non-zero point has equal abscissa and ordinate ($x = y \neq 0$), which quadrants can it lie in?',
    $json$[{"key":"A","text_hi":"केवल चतुर्थांश I","text_en":"Only Quadrant I"},{"key":"B","text_hi":"चतुर्थांश II या IV","text_en":"Quadrant II or IV"},{"key":"C","text_hi":"चतुर्थांश I या II","text_en":"Quadrant I or II"},{"key":"D","text_hi":"चतुर्थांश I या III","text_en":"Quadrant I or III"}]$json$::jsonb, 'D',
    'समान चिह्न या तो $(+, +)$ होंगे या $(-, -)$।', 'Equal non-zero values share the same sign: either $(+, +)$ or $(-, -)$.',
    'यदि $x = y > 0$ तो चतुर्थांश I, और यदि $x = y < 0$ तो चतुर्थांश III में बिंदु स्थित होगा।', 'Positive equal coordinates lie in Q I; negative equal coordinates lie in Q III.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0003-4000-8000-000000000019', 'bseb-9-math', 'bseb-9-math-ch3', 'Quadrant & Axis Classification 2M', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB Class 9',
    'किस चतुर्थांश में या किस अक्ष पर बिंदु $(-2, 4)$, $(3, -1)$, $(-1, 0)$ और $(-3, -5)$ स्थित हैं? कारण सहित उत्तर लिखिए।',
    'In which quadrant or on which axis do each of the points $(-2, 4)$, $(3, -1)$, $(-1, 0)$, and $(-3, -5)$ lie? Give reasons.',
    NULL, NULL,
    'चारों बिंदुओं के भुज व कोटि के चिह्न और शून्य मान की जाँच करें।', 'Check the signs of $x, y$ and zero coordinates for all 4 points.',
    NULL, NULL,
    '1. **$(-2, 4)$:** भुज ऋणात्मक ($-2 < 0$) तथा कोटि धनात्मक ($4 > 0$), अतः यह **द्वितीय चतुर्थांश (II)** में स्थित है।
2. **$(3, -1)$:** भुज धनात्मक ($3 > 0$) तथा कोटि ऋणात्मक ($-1 < 0$), अतः यह **चतुर्थ चतुर्थांश (IV)** में स्थित है।
3. **$(-1, 0)$:** कोटि $y = 0$ तथा भुज $-1 < 0$, अतः यह **ऋणात्मक $x$-अक्ष** पर स्थित है।
4. **$(-3, -5)$:** भुज और कोटि दोनों ऋणात्मक हैं, अतः यह **तृतीय चतुर्थांश (III)** में स्थित है।', '1. **$(-2, 4)$:** $x < 0, y > 0 \implies$ **Quadrant II**.
2. **$(3, -1)$:** $x > 0, y < 0 \implies$ **Quadrant IV**.
3. **$(-1, 0)$:** $y = 0, x < 0 \implies$ **Negative $x$-axis**.
4. **$(-3, -5)$:** $x < 0, y < 0 \implies$ **Quadrant III**.',
    $json$[{"cue_hi":"(−2, 4) → II | (3, −1) → IV","cue_en":"(-2, 4) -> Q II | (3, -1) -> Q IV"},{"cue_hi":"(−1, 0) → x-अक्ष | (−3, −5) → III","cue_en":"(-1, 0) -> x-axis | (-3, -5) -> Q III"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"(−2, 4) द्वितीय व (3, −1) चतुर्थ चतुर्थांश कारण सहित सही बताना","criterion_en":"Correctly places (-2, 4) in Q II and (3, -1) in Q IV with signs"},{"step_no":2,"marks":1,"criterion_hi":"(−1, 0) को x-अक्ष व (−3, −5) को तृतीय चतुर्थांश सही बताना","criterion_en":"Correctly places (-1, 0) on x-axis and (-3, -5) in Q III"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0003-4000-8000-000000000020', 'bseb-9-math', 'bseb-9-math-ch3', 'Grid Square Plotting & Area 5M', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB Class 9',
    'कार्तीय तल पर बिंदुओं $A(1, 2)$, $B(-3, 2)$, $C(-3, -2)$ तथा $D(1, -2)$ की स्थिति व चतुर्थांश बताइए। इन्हें क्रम से मिलाने पर कौन-सी ज्यामितीय आकृति बनती है? इसकी भुजा, परिमाप और क्षेत्रफल ज्ञात कीजिए।',
    'Locate the quadrants of $A(1, 2)$, $B(-3, 2)$, $C(-3, -2)$, and $D(1, -2)$ on the Cartesian plane. Identify the geometric figure formed by joining $A, B, C, D$ in order, and find its side length, perimeter, and area.',
    NULL, NULL,
    'चारों शीर्ष चार अलग चतुर्थांशों में हैं; समान $y$ वाली क्षैतिज भुजाएँ व समान $x$ वाली ऊर्ध्वाधर भुजाएँ निकालें।', 'The 4 vertices sit in all 4 quadrants; compute horizontal and vertical side lengths using differences of coordinates.',
    NULL, NULL,
    '**चरण 1 (चतुर्थांश व स्थिति):**
- $A(1, 2)$: चतुर्थांश I $(+, +)$
- $B(-3, 2)$: चतुर्थांश II $(-, +)$
- $C(-3, -2)$: चतुर्थांश III $(-, -)$
- $D(1, -2)$: चतुर्थांश IV $(+, -)$

**चरण 2 (चारों भुजाओं की लंबाई):**
- $AB$: $y = 2$ समान है, अतः क्षैतिज लंबाई $= |1 - (-3)| = 4$ इकाई।
- $BC$: $x = -3$ समान है, अतः ऊर्ध्वाधर लंबाई $= |2 - (-2)| = 4$ इकाई।
- $CD$: $y = -2$ समान है, अतः क्षैतिज लंबाई $= |1 - (-3)| = 4$ इकाई।
- $DA$: $x = 1$ समान है, अतः ऊर्ध्वाधर लंबाई $= |2 - (-2)| = 4$ इकाई।

**चरण 3 (आकृति की पहचान):**
चूँकि क्षैतिज तथा ऊर्ध्वाधर रेखाएँ परस्पर लंबवत ($90^\circ$) हैं और चारों भुजाएँ बराबर ($4$ इकाई) हैं, अतः $ABCD$ एक **वर्ग (Square)** है।

**चरण 4 (परिमाप एवं क्षेत्रफल):**
- वर्ग का परिमाप $= 4 \times a = 4 \times 4 = 16$ इकाई।
- वर्ग का क्षेत्रफल $= a^2 = 4^2 = 16$ वर्ग इकाई।', '**Step 1 (Quadrants):**
$A(1,2) \in$ Q I, $B(-3,2) \in$ Q II, $C(-3,-2) \in$ Q III, $D(1,-2) \in$ Q IV.

**Step 2 (Side Lengths):**
$AB = |1 - (-3)| = 4$, $BC = |2 - (-2)| = 4$, $CD = |1 - (-3)| = 4$, $DA = |2 - (-2)| = 4$ units.

**Step 3 (Figure Identification):**
Horizontal and vertical segments meet at $90^\circ$ and all four sides equal $4$ units $\implies ABCD$ is a **Square**.

**Step 4 (Perimeter & Area):**
- $\text{Perimeter} = 4 \times 4 = 16$ units.
- $\text{Area} = 4^2 = 16$ sq. units.',
    $json$[{"cue_hi":"चारों शीर्ष क्रमशः I, II, III, IV चतुर्थांश में","cue_en":"Vertices lie in Q I, II, III, IV respectively"},{"cue_hi":"प्रत्येक भुजा = 4 इकाई तथा सभी कोण 90°","cue_en":"Each side = 4 units and all angles = 90 deg"},{"cue_hi":"आकृति = वर्ग (Square)","cue_en":"Figure formed = Square"},{"cue_hi":"परिमाप = 16 इकाई, क्षेत्रफल = 16 वर्ग इकाई","cue_en":"Perimeter = 16 units, Area = 16 sq. units"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"चारों बिंदुओं A, B, C, D के सही चतुर्थांश व आलेखन विवरण लिखना","criterion_en":"Identifies quadrants and plotting of all 4 vertices accurately"},{"step_no":2,"marks":1.5,"criterion_hi":"चारों भुजाओं AB = BC = CD = DA = 4 इकाई की सही गणना","criterion_en":"Computes all 4 side lengths as 4 units"},{"step_no":3,"marks":1,"criterion_hi":"90° कोण व समान भुजाओं के आधार पर वर्ग (Square) पहचानना","criterion_en":"Justifies that ABCD is a Square"},{"step_no":4,"marks":1.5,"criterion_hi":"परिमाप = 16 इकाई तथा क्षेत्रफल = 16 वर्ग इकाई सही निकालना","criterion_en":"Calculates Perimeter = 16 units and Area = 16 sq. units"}]$json$::jsonb,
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
-- CHAPTER 4: BSEB-9-MATH-CH4 — Linear Equations in Two Variables
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-9-math-ch4',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: दो चरों वाले रैखिक समीकरण",
  "title_en": "30-Second Mindmap: Linear Equations in Two Variables",
  "read_time_seconds": 30,
  "central_node": {
    "id": "math9-4-root",
    "label_hi": "ax + by + c = 0",
    "label_en": "Linear Equation: ax + by + c = 0",
    "subtitle_hi": "अनंत हल एवं सरल रेखा आलेख · भार: 8 अंक",
    "subtitle_en": "Infinite Solutions & Straight-Line Graph · 8 Marks"
  },
  "branches": [
    {
      "id": "math9-4-b1",
      "label_hi": "1. मानक रूप (Standard Form)",
      "label_en": "1. Standard Form ax + by + c = 0",
      "color": "#1E3A8A",
      "formula_latex": "ax + by + c = 0",
      "children": [
        {
          "id": "math9-4-b1a",
          "label_hi": "a, b, c वास्तविक संख्याएँ हैं और a, b दोनों एक साथ 0 नहीं हो सकते",
          "label_en": "a, b, c are real numbers with a and b not both zero"
        },
        {
          "id": "math9-4-b1b",
          "label_hi": "एक चर वाला समीकरण x = −5 भी 1·x + 0·y + 5 = 0 रूप में लिख सकते हैं",
          "label_en": "One-variable x = -5 writes as 1x + 0y + 5 = 0"
        }
      ]
    },
    {
      "id": "math9-4-b2",
      "label_hi": "2. अपरिमित रूप से अनेक हल",
      "label_en": "2. Infinitely Many Solutions",
      "color": "#047857",
      "children": [
        {
          "id": "math9-4-b2a",
          "label_hi": "प्रत्येक रैखिक समीकरण ax+by+c=0 के अनंत हल (x, y) होते हैं",
          "label_en": "Every linear equation in 2 variables has infinitely many solutions"
        },
        {
          "id": "math9-4-b2b",
          "label_hi": "सरल विधि: पहले x = 0 रखकर y निकालें, फिर y = 0 रखकर x निकालें",
          "label_en": "Easiest pair: plug x = 0 to find y, and y = 0 to find x"
        }
      ]
    },
    {
      "id": "math9-4-b3",
      "label_hi": "3. सरल रेखा आलेख (Straight-Line Graph)",
      "label_en": "3. Straight-Line Graph",
      "color": "#B45309",
      "formula_latex": "y = mx \\implies \\text{passes through } (0, 0)",
      "children": [
        {
          "id": "math9-4-b3a",
          "label_hi": "दो चरों वाले हर रैखिक समीकरण का आलेख एक सरल रेखा होता है",
          "label_en": "The graph of ax + by + c = 0 is always a straight line"
        },
        {
          "id": "math9-4-b3b",
          "label_hi": "रेखा पर स्थित हर बिंदु समीकरण का हल होता है (और विलोम भी सत्य)",
          "label_en": "Every point on the line satisfies the equation and vice versa"
        }
      ]
    },
    {
      "id": "math9-4-b4",
      "label_hi": "4. अक्षों के समांतर रेखाएँ",
      "label_en": "4. Lines Parallel to Axes",
      "color": "#B91C1C",
      "formula_latex": "y = 0 \\; (x\\text{-axis}), \\quad x = 0 \\; (y\\text{-axis})",
      "children": [
        {
          "id": "math9-4-b4a",
          "label_hi": "y = b सदैव x-अक्ष के समांतर रेखा होती है",
          "label_en": "y = b is a horizontal line parallel to the x-axis"
        },
        {
          "id": "math9-4-b4b",
          "label_hi": "x = a सदैव y-अक्ष के समांतर रेखा होती है",
          "label_en": "x = a is a vertical line parallel to the y-axis"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "math9-4-sec1",
    "order": 1,
    "heading_hi": "1. दो चरों वाला रैखिक समीकरण — मानक रूप ax + by + c = 0 की समझ",
    "heading_en": "1. Linear Equation in Two Variables — Understanding ax + by + c = 0",
    "analogy_hi": "मान लीजिए पटना में एक क्रिकेट मैच में बिहार के दो बल्लेबाजों यामिनी और फातिमा ने मिलकर कुल $100$ रन बनाए! आप नहीं जानते कि किसने कितने रन बनाए — यदि एक के रन $x$ और दूसरी के रन $y$ मान लें, तो तुरंत समीकरण बनता है: **$x + y = 100$** (अर्थात् $x + y - 100 = 0$)! यही दो चरों वाला रैखिक समीकरण है — जहाँ दोनों चरों की घात ठीक $1$ होती है।",
    "analogy_en": "Suppose two students Yamini and Fatima together contributed ₹$100$ to the Chief Minister Relief Fund: letting their contributions be $x$ and $y$ immediately gives **$x + y = 100$** (or $x + y - 100 = 0$)! Both variables appear to degree $1$ — a linear equation in two variables!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "किसी भी रैखिक समीकरण को मानक रूप ax + by + c = 0 में बदलना (NCERT Ex 4.1)",
      "title_en": "Converting Any Linear Equation to Standard Form ax + by + c = 0",
      "headers_hi": [
        "दिया गया समीकरण",
        "मानक रूप (ax + by + c = 0)",
        "a, b, c के सटीक मान"
      ],
      "headers_en": [
        "Given Equation",
        "Standard Form (ax + by + c = 0)",
        "Exact Values of a, b, c"
      ],
      "rows": [
        {
          "cells_hi": [
            "2x + 3y = 9.35",
            "2x + 3y − 9.35 = 0",
            "a = 2, b = 3, c = −9.35"
          ],
          "cells_en": [
            "2x + 3y = 9.35",
            "2x + 3y - 9.35 = 0",
            "a = 2, b = 3, c = -9.35"
          ]
        },
        {
          "cells_hi": [
            "x − y/5 − 10 = 0",
            "1·x + (−1/5)·y + (−10) = 0",
            "a = 1, b = −1/5, c = −10"
          ],
          "cells_en": [
            "x - y/5 - 10 = 0",
            "1x + (-1/5)y + (-10) = 0",
            "a = 1, b = -1/5, c = -10"
          ]
        },
        {
          "cells_hi": [
            "x = 3y",
            "1·x − 3y + 0 = 0",
            "a = 1, b = −3, c = 0"
          ],
          "cells_en": [
            "x = 3y",
            "1x - 3y + 0 = 0",
            "a = 1, b = -3, c = 0"
          ]
        },
        {
          "cells_hi": [
            "2x = −5y",
            "2x + 5y + 0 = 0",
            "a = 2, b = 5, c = 0"
          ],
          "cells_en": [
            "2x = -5y",
            "2x + 5y + 0 = 0",
            "a = 2, b = 5, c = 0"
          ]
        },
        {
          "cells_hi": [
            "y − 2 = 0",
            "0·x + 1·y − 2 = 0",
            "a = 0, b = 1, c = −2"
          ],
          "cells_en": [
            "y - 2 = 0",
            "0x + 1y - 2 = 0",
            "a = 0, b = 1, c = -2"
          ]
        }
      ]
    },
    "concept_md_hi": "### मानक रूप $ax + by + c = 0$ की 3 मुख्य बातें\n1. दाएँ पक्ष के सभी पदों को चिह्न बदलकर बाएँ पक्ष में ले आएँ ताकि दायाँ पक्ष $0$ हो जाए।\n2. यदि कोई चर ($x$ या $y$) गायब हो, तो उसका गुणांक $0$ लिखें (जैसे $3x + 2 = 0 \\implies 3x + 0 \\cdot y + 2 = 0$)।\n3. **इबारती प्रश्न (NCERT Ex 4.1 Q1):** \"एक नोटबुक की कीमत ($x$) एक कलम की कीमत ($y$) से दोगुनी है\" $\\implies x = 2y \\implies x - 2y = 0$।",
    "concept_md_en": "### 3 Key Rules for Standard Form $ax + by + c = 0$\n1. Move every term to the LHS with proper sign reversal so RHS $= 0$.\n2. Any missing variable carries coefficient $0$ (e.g. $3x + 2 = 0 \\implies 3x + 0y + 2 = 0$).\n3. **Word Model (Ex 4.1 Q1):** \"Cost of a notebook ($x$) is twice the cost of a pen ($y$)\" $\\implies x = 2y \\implies x - 2y = 0$.",
    "exam_tip_hi": "याद रखें: $a, b, c$ के मान **अद्वितीय नहीं** होते क्योंकि पूरे समीकरण में $-1$ से गुणा करने पर $2x + 3y - 6 = 0$ और $-2x - 3y + 6 = 0$ एक ही रेखा को दर्शाते हैं — पर हमेशा मानक धनात्मक $a$ चुनें!",
    "exam_tip_en": "Always write $a > 0$ cleanly by bringing all terms to the side that keeps the $x$-coefficient positive!",
    "glossary_terms": [
      {
        "term_hi": "दो चरों वाला रैखिक समीकरण",
        "term_en": "Linear Equation in Two Variables",
        "pronunciation_hi": "दो च-रों वा-ला रै-खिक स-मी-क-रण",
        "definition_hi": "$ax + by + c = 0$ रूप का समीकरण जहाँ $a, b, c$ वास्तविक संख्याएँ हों तथा $a, b$ दोनों एक साथ शून्य न हों।",
        "definition_en": "An equation of the form $ax + by + c = 0$ where $a, b, c \\in \\mathbb{R}$ and $a, b$ are not both zero."
      },
      {
        "term_hi": "समीकरण का हल (Solution)",
        "term_en": "Solution of Linear Equation",
        "pronunciation_hi": "स-मी-क-रण का हल",
        "definition_hi": "क्रमित युग्म $(x, y)$ जो समीकरण में रखने पर बायाँ पक्ष $=$ दायाँ पक्ष सत्य कर दे।",
        "definition_en": "An ordered pair $(x, y)$ that makes LHS $=$ RHS when substituted into the equation."
      }
    ],
    "quick_check": {
      "q_hi": "समीकरण $5 = 2x$ को $ax + by + c = 0$ के रूप में लिखें और $a, b, c$ बताएँ।",
      "q_en": "Express $5 = 2x$ in the form $ax + by + c = 0$ and state $a, b, c$.",
      "answer_hi": "$2x + 0 \\cdot y - 5 = 0 \\implies a = 2, b = 0, c = -5$।",
      "answer_en": "$2x + 0y - 5 = 0 \\implies a = 2, b = 0, c = -5$."
    }
  },
  {
    "id": "math9-4-sec2",
    "order": 2,
    "heading_hi": "2. अपरिमित रूप से अनेक हल निकालना एवं अज्ञात k ज्ञात करना",
    "heading_en": "2. Finding Infinitely Many Solutions & Solving for Unknown k",
    "analogy_hi": "एक चर वाले समीकरण $x + 2 = 5$ का केवल **एक** हल ($x = 3$) होता है। लेकिन जैसे ही दो चर आएँ ($x + y = 5$), अब आप $x$ को कुछ भी चुनिए, उसके संगत एक $y$ तैयार है: $(0,5), (1,4), (2,3), (2.5, 2.5), (-1,6) \\dots$ — यानी **अपरिमित रूप से अनेक (अनंत) हल**!",
    "analogy_en": "A 1-variable equation $x + 2 = 5$ locks down a single answer ($x = 3$), whereas $x + y = 5$ gives you total freedom — pick ANY real $x$ and there is a matching $y = 5 - x$, creating **infinitely many solutions**!",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "किसी रैखिक समीकरण के 4 सटीक हल निकालने की सबसे आसान विधि",
      "title_en": "Fastest Pipeline to Generate 4 Solutions of ax + by = c",
      "direction": "LR",
      "steps": [
        {
          "id": "sol1",
          "label_hi": "चरण 1: एक चर को अकेला करें",
          "label_en": "Step 1: Isolate One Variable",
          "detail_hi": "जैसे 2x + y = 7 ⇒ y = 7 − 2x",
          "detail_en": "e.g. 2x + y = 7 => y = 7 - 2x",
          "accent": "indigo"
        },
        {
          "id": "sol2",
          "label_hi": "चरण 2: सरल x मान चुनें",
          "label_en": "Step 2: Pick Simple x Values",
          "detail_hi": "x = 0, 1, 2, 3 (पूर्णांक चुनें)",
          "detail_en": "Try x = 0, 1, 2, 3 (clean integers)",
          "accent": "amber"
        },
        {
          "id": "sol3",
          "label_hi": "चरण 3: क्रमित युग्म लिखें",
          "label_en": "Step 3: Write Pairs (x, y)",
          "detail_hi": "(0, 7), (1, 5), (2, 3), (3, 1)",
          "detail_en": "(0, 7), (1, 5), (2, 3), (3, 1)",
          "accent": "emerald"
        }
      ],
      "edges": [
        {
          "from": "sol1",
          "to": "sol2",
          "label_hi": "मान रखें",
          "label_en": "Substitute"
        },
        {
          "from": "sol2",
          "to": "sol3",
          "label_hi": "हल प्राप्त",
          "label_en": "Solutions ready"
        }
      ]
    },
    "concept_md_hi": "### जाँचना कि क्या $(x_0, y_0)$ हल है? (NCERT Ex 4.2 Q3)\nउदाहरण: क्या $(4, 0)$ और $(\\sqrt{2}, 4\\sqrt{2})$ समीकरण $x - 2y = 4$ के हल हैं?\n- $(4, 0)$ के लिए: $\\text{LHS} = 4 - 2(0) = 4 = \\text{RHS} \\implies$ **हाँ, हल है!**\n- $(\\sqrt{2}, 4\\sqrt{2})$ के लिए: $\\text{LHS} = \\sqrt{2} - 2(4\\sqrt{2}) = -7\\sqrt{2} \\neq 4 \\implies$ **नहीं, हल नहीं है!**\n\n### अज्ञात $k$ का मान निकालना (BSEB का पसंदीदा 2-अंक प्रश्न)\nयदि $x = 2, y = 1$ समीकरण $2x + 3y = k$ का एक हल है, तो सीधे मान रखें:\n$$2(2) + 3(1) = k \\implies 4 + 3 = k \\implies k = 7$$",
    "concept_md_en": "### Testing Whether $(x_0, y_0)$ is a Solution\nSubstitute $x = x_0, y = y_0$ into the LHS: if it equals the RHS, it is a solution!\n- For $x - 2y = 4$: $(4, 0)$ gives $4 - 0 = 4$ (**Yes**), while $(2, 0)$ gives $2 \\neq 4$ (**No**).\n- **Finding $k$:** If $(2, 1)$ solves $2x + 3y = k$, then $k = 2(2) + 3(1) = 7$.",
    "exam_tip_hi": "हल लिखते समय हमेशा **पहले $x$ और फिर $y$** लिखें — $(4, 0)$ समीकरण $x - 2y = 4$ का हल है, लेकिन $(0, 4)$ नहीं है!",
    "exam_tip_en": "Never swap $(x, y)$: $(4, 0)$ solves $x - 2y = 4$, whereas $(0, 4)$ gives $-8 \\neq 4$!",
    "glossary_terms": [
      {
        "term_hi": "अपरिमित हल (Infinitely Many Solutions)",
        "term_en": "Infinitely Many Solutions",
        "pronunciation_hi": "अ-प-रि-मित हल",
        "definition_hi": "दो चरों वाले एकल रैखिक समीकरण को संतुष्ट करने वाले अनंत क्रमित युग्म, जो एक सरल रेखा बनाते हैं।",
        "definition_en": "The endless set of $(x, y)$ pairs satisfying $ax + by + c = 0$, forming a continuous straight line."
      },
      {
        "term_hi": "प्रतिस्थापन जाँच (Substitution Check)",
        "term_en": "Substitution Check",
        "pronunciation_hi": "प्र-ति-स्था-पन जाँच",
        "definition_hi": "दिए गए $x$ और $y$ मानों को समीकरण में रखकर $\\text{LHS} = \\text{RHS}$ सत्यापित करना।",
        "definition_en": "Plugging given $(x, y)$ into the equation to verify whether LHS equals RHS."
      }
    ],
    "quick_check": {
      "q_hi": "समीकरण $\\pi x + y = 9$ के दो सरल हल लिखें।",
      "q_en": "Write two simple solutions of $\\pi x + y = 9$.",
      "answer_hi": "$x = 0 \\implies (0, 9)$ तथा $x = 1 \\implies (1, 9 - \\pi)$।",
      "answer_en": "$x = 0 \\implies (0, 9)$ and $x = 1 \\implies (1, 9 - \\pi)$."
    }
  },
  {
    "id": "math9-4-sec3",
    "order": 3,
    "heading_hi": "3. दो चरों वाले रैखिक समीकरण का आलेख — सरल रेखा निर्माण",
    "heading_en": "3. Graph of a Linear Equation in Two Variables — Straight-Line Plotting",
    "analogy_hi": "रैखिक समीकरण का नाम **\"रैखिक (Linear)\"** क्यों पड़ा? क्योंकि इसके सभी हलों को जब आप ग्राफ पेपर पर बिंदुओं के रूप में उतारकर जोड़ते हैं, तो हमेशा एक **सीधी सरल रेखा (Straight Line)** बनती है! और एक सीधी रेखा खींचने के लिए कम से कम $2$ बिंदु काफी हैं (तीसरा बिंदु गलती जाँचने के लिए लिया जाता है)!",
    "analogy_en": "Why is it called a **\"Linear\"** equation? Because plotting all its solutions on graph paper ALWAYS creates a **straight line**! Two points uniquely fix the line, and a 3rd checkpoint catches any arithmetic slip!",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "सरल रेखा आलेख: x + y = 4 (अक्ष प्रतिच्छेद) तथा y = 2x (मूलबिंदु से होकर)",
      "title_en": "Straight-Line Graphs: x + y = 4 (Intercepts) & y = 2x (Through Origin)",
      "caption_hi": "x + y = 4 अक्षों को (4, 0) व (0, 4) पर काटती है; y = 2x सदैव मूलबिंदु O(0, 0) से गुजरती है।",
      "caption_en": "x + y = 4 cuts axes at (4, 0) and (0, 4); y = 2x passes strictly through Origin O(0, 0).",
      "viewBox": "0 0 640 270",
      "elements": [
        {
          "kind": "arrow",
          "x1": 60,
          "y1": 185,
          "x2": 580,
          "y2": 185,
          "stroke": "#0F172A",
          "strokeWidth": 2
        },
        {
          "kind": "arrow",
          "x1": 240,
          "y1": 255,
          "x2": 240,
          "y2": 20,
          "stroke": "#0F172A",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 590,
          "y": 189,
          "text_hi": "X",
          "text_en": "X",
          "fill": "#0F172A",
          "fontSize": 13,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "label",
          "x": 240,
          "y": 14,
          "text_hi": "Y",
          "text_en": "Y",
          "fill": "#0F172A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 226,
          "y": 202,
          "text_hi": "O(0,0)",
          "text_en": "O(0,0)",
          "fill": "#0F172A",
          "fontSize": 11,
          "anchor": "end",
          "bold": true
        },
        {
          "kind": "line",
          "x1": 200,
          "y1": 25,
          "x2": 440,
          "y2": 225,
          "stroke": "#1E3A8A",
          "strokeWidth": 2.8
        },
        {
          "kind": "circle",
          "cx": 240,
          "cy": 58,
          "r": 5,
          "fill": "#1E3A8A",
          "stroke": "#FFFFFF",
          "strokeWidth": 1.5
        },
        {
          "kind": "label",
          "x": 226,
          "y": 58,
          "text_hi": "(0, 4)",
          "text_en": "(0, 4)",
          "fill": "#1E3A8A",
          "fontSize": 12,
          "anchor": "end",
          "bold": true
        },
        {
          "kind": "circle",
          "cx": 392,
          "cy": 185,
          "r": 5,
          "fill": "#1E3A8A",
          "stroke": "#FFFFFF",
          "strokeWidth": 1.5
        },
        {
          "kind": "label",
          "x": 392,
          "y": 206,
          "text_hi": "(4, 0)",
          "text_en": "(4, 0)",
          "fill": "#1E3A8A",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 452,
          "y": 220,
          "text_hi": "x + y = 4",
          "text_en": "x + y = 4",
          "fill": "#1E3A8A",
          "fontSize": 13,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "line",
          "x1": 180,
          "y1": 245,
          "x2": 345,
          "y2": 35,
          "stroke": "#059669",
          "strokeWidth": 2.8
        },
        {
          "kind": "circle",
          "cx": 240,
          "cy": 185,
          "r": 5,
          "fill": "#059669",
          "stroke": "#FFFFFF",
          "strokeWidth": 1.5
        },
        {
          "kind": "circle",
          "cx": 290,
          "cy": 122,
          "r": 5,
          "fill": "#059669",
          "stroke": "#FFFFFF",
          "strokeWidth": 1.5
        },
        {
          "kind": "label",
          "x": 302,
          "y": 124,
          "text_hi": "(1, 2)",
          "text_en": "(1, 2)",
          "fill": "#047857",
          "fontSize": 12,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "label",
          "x": 354,
          "y": 42,
          "text_hi": "y = 2x (मूलबिंदु से)",
          "text_en": "y = 2x (through Origin)",
          "fill": "#047857",
          "fontSize": 13,
          "anchor": "start",
          "bold": true
        }
      ]
    },
    "concept_md_hi": "### आलेख के 3 महत्वपूर्ण बोर्ड नियम\n1. **अक्षों से कटान बिंदु (Intercepts):**\n   - रेखा $ax + by = c$ का **$x$-अक्ष** से कटान बिंदु निकालने के लिए **$y = 0$** रखें $\\implies \\left(\\frac{c}{a}, 0\\right)$।\n   - रेखा का **$y$-अक्ष** से कटान बिंदु निकालने के लिए **$x = 0$** रखें $\\implies \\left(0, \\frac{c}{b}\\right)$।\n2. **मूलबिंदु से गुजरने वाली रेखा ($c = 0$):** यदि अचर पद $c = 0$ हो (जैसे $y = 3x$, $y = -2x$), तो रेखा सदैव मूलबिंदु $O(0, 0)$ से होकर गुजरती है।\n3. **एक बिंदु से कितनी रेखाएँ गुजर सकती हैं?** किसी एक दिए गए बिंदु (जैसे $(2, 14)$) से होकर **अनंत (अपरिमित रूप से अनेक)** रेखाएँ गुजर सकती हैं — जैसे $x + y = 16$, $7x - y = 0$, $2x + y = 18$!",
    "concept_md_en": "### 3 Important Graph Properties\n1. **Axis Intercepts:** Plug $y = 0$ for the $x$-axis intersection and $x = 0$ for the $y$-axis intersection.\n2. **Lines Through Origin:** Any equation $y = kx$ (zero constant term $c = 0$) always passes through $(0, 0)$.\n3. **Lines Through One Point:** Infinitely many lines pass through a single point like $(2, 14)$ (e.g. $x + y = 16$ and $7x - y = 0$).",
    "exam_tip_hi": "यदि प्रश्न में बिंदु $(3, 4)$ रेखा $3y = ax + 7$ पर स्थित है, तो सीधा अर्थ है कि $x = 3, y = 4$ इस समीकरण को संतुष्ट करता है: $3(4) = a(3) + 7 \\implies a = \\frac{5}{3}$!",
    "exam_tip_en": "Saying \"$(3, 4)$ lies on the graph of $3y = ax + 7$\" directly means plug $x = 3, y = 4$: $12 = 3a + 7 \\implies a = \\frac{5}{3}$!",
    "glossary_terms": [
      {
        "term_hi": "रैखिक आलेख (Linear Graph)",
        "term_en": "Linear Graph",
        "pronunciation_hi": "रै-खिक आ-लेख",
        "definition_hi": "दो चरों वाले रैखिक समीकरण के सभी हलों को कार्तीय तल पर निरूपित करने वाली सरल रेखा।",
        "definition_en": "The straight line on the Cartesian plane representing all solutions of $ax + by + c = 0$."
      },
      {
        "term_hi": "अक्ष प्रतिच्छेद बिंदु",
        "term_en": "Axis Intercept",
        "pronunciation_hi": "अक्ष प्र-ति-च्छेद बिं-दु",
        "definition_hi": "वह बिंदु जहाँ सरल रेखा $x$-अक्ष ($y = 0$) या $y$-अक्ष ($x = 0$) को काटती है।",
        "definition_en": "The point where a line intersects the $x$-axis ($y = 0$) or the $y$-axis ($x = 0$)."
      }
    ],
    "quick_check": {
      "q_hi": "समीकरण $2x + 3y = 6$ का आलेख $x$-अक्ष और $y$-अक्ष को किन बिंदुओं पर काटता है?",
      "q_en": "At what points does the graph of $2x + 3y = 6$ cut the $x$-axis and $y$-axis?",
      "answer_hi": "$x$-अक्ष पर $(3, 0)$ तथा $y$-अक्ष पर $(0, 2)$।",
      "answer_en": "On $x$-axis at $(3, 0)$ and on $y$-axis at $(0, 2)$."
    }
  },
  {
    "id": "math9-4-sec4",
    "order": 4,
    "heading_hi": "4. x-अक्ष तथा y-अक्ष के समांतर रेखाओं के समीकरण (Ex 4.4)",
    "heading_en": "4. Equations of Lines Parallel to the x-axis and y-axis (Ex 4.4)",
    "analogy_hi": "यदि कोई रेलगाड़ी हमेशा $x$-अक्ष से ठीक $3$ मीटर ऊपर क्षैतिज पटरी पर सीधी चलती रहे, तो उसका $x$ बदलता रहता है पर उसकी ऊँचाई $y$ हमेशा $3$ ही रहती है — इसलिए उसका समीकरण **$y = 3$** है (जो $x$-अक्ष के समांतर है)! और ऊर्ध्वाधर खंभे पर $x$ स्थिर रहता है, इसलिए **$x = a$** रेखा $y$-अक्ष के समांतर होती है!",
    "analogy_en": "A horizontal railway track staying $3$ units above the $x$-axis keeps $y = 3$ everywhere — so **$y = 3$** is parallel to the $x$-axis! Likewise, a vertical pole fixes $x = a$, making **$x = a$** parallel to the $y$-axis!",
    "visual_diagram": {
      "type": "FORMULA_CARD",
      "title_hi": "अक्षों एवं उनके समांतर रेखाओं के 4 अचूक समीकरण",
      "title_en": "4 Essential Equations of Coordinate Axes & Parallel Lines",
      "formulas": [
        {
          "latex": "y = 0",
          "meaning_hi": "x-अक्ष का समीकरण (यहाँ हर बिंदु की कोटि 0 है)",
          "meaning_en": "Equation of the x-axis (ordinate is 0 everywhere)",
          "example_hi": "बिंदु (2, 0), (−5, 0) इस पर स्थित हैं",
          "example_en": "Points (2, 0), (-5, 0) lie on it"
        },
        {
          "latex": "x = 0",
          "meaning_hi": "y-अक्ष का समीकरण (यहाँ हर बिंदु का भुज 0 है)",
          "meaning_en": "Equation of the y-axis (abscissa is 0 everywhere)",
          "example_hi": "बिंदु (0, 3), (0, −4) इस पर स्थित हैं",
          "example_en": "Points (0, 3), (0, -4) lie on it"
        },
        {
          "latex": "y = b \\quad (0 \\cdot x + 1 \\cdot y = b)",
          "meaning_hi": "x-अक्ष के समांतर रेखा (दूरी |b| इकाई)",
          "meaning_en": "Line parallel to x-axis at distance |b|",
          "example_hi": "y = 3: x-अक्ष से 3 इकाई ऊपर क्षैतिज रेखा",
          "example_en": "y = 3: horizontal line 3 units above x-axis"
        },
        {
          "latex": "x = a \\quad (1 \\cdot x + 0 \\cdot y = a)",
          "meaning_hi": "y-अक्ष के समांतर रेखा (दूरी |a| इकाई)",
          "meaning_en": "Line parallel to y-axis at distance |a|",
          "example_hi": "2x + 9 = 0 ⇒ x = −4.5 (y-अक्ष के बाईं ओर)",
          "example_en": "2x + 9 = 0 => x = -4.5 (left of y-axis)"
        }
      ]
    },
    "concept_md_hi": "### एक चर बनाम दो चर में ज्यामितीय निरूपण (NCERT Ex 4.4)\nसमीकरण $y = 3$ का ज्यामितीय निरूपण:\n1. **एक चर में (संख्या रेखा पर):** यह केवल एक **अद्वितीय बिंदु** $y = 3$ को दर्शाता है।\n2. **दो चरों में (कार्तीय तल पर):** इसे $0 \\cdot x + y = 3$ लिखते हैं, जो $x$-अक्ष के समांतर और उससे $3$ इकाई ऊपर एक **सरल रेखा** को दर्शाता है (बिंदु $(0,3), (1,3), (-2,3)$)।",
    "concept_md_en": "### 1-Variable vs 2-Variable Geometric Representation (Ex 4.4)\nFor $y = 3$:\n1. **In 1 variable:** A single **point** at $3$ on the number line.\n2. **In 2 variables ($0x + y = 3$):** A **horizontal straight line** parallel to the $x$-axis, $3$ units above it.",
    "exam_tip_hi": "OMR का सबसे लोकप्रिय प्रश्न: \"$x$-अक्ष का समीकरण क्या है?\" $\\to$ **$y = 0$**, और \"$y$-अक्ष का समीकरण क्या है?\" $\\to$ **$x = 0$** (कभी उल्टा न चुनें)!",
    "exam_tip_en": "Classic OMR trap: Equation of $x$-axis is **$y = 0$**, and equation of $y$-axis is **$x = 0$** — never mix them up!",
    "glossary_terms": [
      {
        "term_hi": "क्षैतिज रेखा (Horizontal Line)",
        "term_en": "Horizontal Line (y = b)",
        "pronunciation_hi": "क्षै-तिज रे-खा",
        "definition_hi": "$y = b$ समीकरण वाली रेखा जो $x$-अक्ष के समांतर होती है।",
        "definition_en": "A line of equation $y = b$, always parallel to the $x$-axis."
      },
      {
        "term_hi": "ऊर्ध्वाधर रेखा (Vertical Line)",
        "term_en": "Vertical Line (x = a)",
        "pronunciation_hi": "ऊर्ध्-वा-धर रे-खा",
        "definition_hi": "$x = a$ समीकरण वाली रेखा जो $y$-अक्ष के समांतर होती है।",
        "definition_en": "A line of equation $x = a$, always parallel to the $y$-axis."
      }
    ],
    "quick_check": {
      "q_hi": "समीकरण $2x + 9 = 0$ का आलेख कार्तीय तल में किस अक्ष के समांतर होगा?",
      "q_en": "In the Cartesian plane, to which axis is the graph of $2x + 9 = 0$ parallel?",
      "answer_hi": "$x = -4.5$, अतः यह **$y$-अक्ष के समांतर** (उससे $4.5$ इकाई बाईं ओर) होगा।",
      "answer_en": "$x = -4.5$, so it is **parallel to the $y$-axis** ($4.5$ units to its left)."
    }
  },
  {
    "id": "math9-4-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (NCERT/SCERT बिहार) के संपूर्ण अभ्यास हल एवं मुख्य उदाहरण (Ex 4.1–4.4)",
    "heading_en": "5. Complete NCERT / SCERT Bihar Textbook Exercises & Solved Examples (Ex 4.1–4.4)",
    "analogy_hi": "प्रश्नावली 4.3 का टैक्सी किराया प्रश्न, कार्य-विस्थापन प्रश्न तथा सेल्सियस-फ़ारेनहाइट ($F = \\frac{9}{5}C + 32$) वाला प्रश्न बिहार बोर्ड कक्षा 9 की परीक्षा में बार-बार आता है — सभी के हल नीचे देखें!",
    "analogy_en": "The taxi fare, work-done, and Celsius-Fahrenheit ($F = \\frac{9}{5}C + 32$) problems from Ex 4.3 are top Class 9 exam favourites — all solved cleanly below!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "NCERT/SCERT प्रश्नावली 4.1 से 4.4 — संपूर्ण अभ्यास हल कुंजी",
      "title_en": "NCERT/SCERT Exercises 4.1 to 4.4 — Complete Solution Key",
      "headers_hi": [
        "प्रश्नावली",
        "मुख्य पाठ्यपुस्तक प्रश्न",
        "समीकरण / चरण",
        "सटीक अंतिम उत्तर"
      ],
      "headers_en": [
        "Exercise",
        "Key Textbook Problem",
        "Equation / Step",
        "Exact Final Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "Ex 4.1 Q1",
            "नोटबुक कीमत (x) = कलम कीमत (y) का दोगुना",
            "x = 2y ⇒ x − 2y = 0",
            "x − 2y = 0"
          ],
          "cells_en": [
            "Ex 4.1 Q1",
            "Notebook cost (x) = twice pen cost (y)",
            "x = 2y => x - 2y = 0",
            "x - 2y = 0"
          ]
        },
        {
          "cells_hi": [
            "Ex 4.2 Q1",
            "y = 3x + 5 के कितने हल हैं?",
            "दो चरों वाला रैखिक समीकरण",
            "अपरिमित रूप से अनेक हल"
          ],
          "cells_en": [
            "Ex 4.2 Q1",
            "How many solutions does y = 3x + 5 have?",
            "Linear equation in 2 variables",
            "Infinitely many solutions"
          ]
        },
        {
          "cells_hi": [
            "Ex 4.2 Q4",
            "यदि x = 2, y = 1 हल है 2x + 3y = k का, तो k = ?",
            "2(2) + 3(1) = k",
            "k = 7"
          ],
          "cells_en": [
            "Ex 4.2 Q4",
            "If x = 2, y = 1 solves 2x + 3y = k, find k",
            "2(2) + 3(1) = k",
            "k = 7"
          ]
        },
        {
          "cells_hi": [
            "Ex 4.3 Q3",
            "बिंदु (3, 4) रेखा 3y = ax + 7 पर है; a = ?",
            "3(4) = 3a + 7 ⇒ 3a = 5",
            "a = 5 / 3"
          ],
          "cells_en": [
            "Ex 4.3 Q3",
            "(3, 4) lies on 3y = ax + 7; find a",
            "3(4) = 3a + 7 => 3a = 5",
            "a = 5 / 3"
          ]
        },
        {
          "cells_hi": [
            "Ex 4.3 Q4",
            "टैक्सी किराया: प्रथम किमी ₹8, आगे ₹5/किमी",
            "y = 8 + 5(x − 1)",
            "5x − y + 3 = 0"
          ],
          "cells_en": [
            "Ex 4.3 Q4",
            "Taxi fare: first km Rs 8, subsequent Rs 5/km",
            "y = 8 + 5(x - 1)",
            "5x - y + 3 = 0"
          ]
        },
        {
          "cells_hi": [
            "Ex 4.3 Q8",
            "F = (9/5)C + 32 में कब F = C होता है?",
            "C = (9/5)C + 32 ⇒ −4C/5 = 32",
            "−40° (सेल्सियस व फ़ारेनहाइट समान)"
          ],
          "cells_en": [
            "Ex 4.3 Q8",
            "In F = (9/5)C + 32, when is F = C?",
            "C = (9/5)C + 32 => -4C/5 = 32",
            "-40 deg (C and F coincide)"
          ]
        },
        {
          "cells_hi": [
            "Ex 4.4 Q2",
            "2x + 9 = 0 का दो चरों में निरूपण",
            "x = −4.5 (1x + 0y + 4.5 = 0)",
            "y-अक्ष के समांतर 4.5 इकाई बाईं ओर रेखा"
          ],
          "cells_en": [
            "Ex 4.4 Q2",
            "2x + 9 = 0 in two variables",
            "x = -4.5 (1x + 0y + 4.5 = 0)",
            "Line parallel to y-axis, 4.5 units left"
          ]
        }
      ]
    },
    "concept_md_hi": "### Ex 4.3 Q8 (सेल्सियस व फ़ारेनहाइट संबंध) का पूर्ण हल\nदिया सूत्र: $F = \\left(\\frac{9}{5}\\right)C + 32$\n1. यदि $C = 30^\\circ$ हो, तो $F = \\frac{9}{5}(30) + 32 = 54 + 32 = 86^\\circ\\text{F}$।\n2. यदि $F = 95^\\circ$ हो, तो $95 - 32 = \\frac{9}{5}C \\implies 63 = \\frac{9}{5}C \\implies C = 35^\\circ\\text{C}$।\n3. यदि $F = C$ हो, तो:\n   $$C = \\frac{9}{5}C + 32 \\implies C - \\frac{9}{5}C = 32 \\implies -\\frac{4}{5}C = 32 \\implies C = -40^\\circ$$",
    "concept_md_en": "### Complete Worked Solution of Ex 4.3 Q8 (Celsius–Fahrenheit)\nGiven $F = \\frac{9}{5}C + 32$:\n1. At $C = 30^\\circ$: $F = 54 + 32 = 86^\\circ\\text{F}$.\n2. At $F = 95^\\circ$: $63 = \\frac{9}{5}C \\implies C = 35^\\circ\\text{C}$.\n3. Setting $F = C$: $-\\frac{4}{5}C = 32 \\implies C = -40^\\circ$.",
    "exam_tip_hi": "Ex 4.3 Q6 (अचर बल $5$ मात्रक से किया गया कार्य $y = 5x$): विस्थापन $2$ मात्रक होने पर कार्य $= 10$ मात्रक और विस्थापन $0$ होने पर कार्य $= 0$!",
    "exam_tip_en": "For work done $y = 5x$ (Ex 4.3 Q6): distance $2$ gives work $10$ units; distance $0$ gives work $0$!",
    "glossary_terms": [
      {
        "term_hi": "समानुपाती रैखिक संबंध",
        "term_en": "Direct Linear Relation (y = kx)",
        "pronunciation_hi": "स-मा-नु-पा-ती रै-खिक सं-बंध",
        "definition_hi": "ऐसा रैखिक समीकरण जिसमें अचर पद $c = 0$ हो और आलेख सदैव मूलबिंदु $(0, 0)$ से गुजरे।",
        "definition_en": "A linear equation with $c = 0$ whose straight-line graph always passes through the origin $(0, 0)$."
      },
      {
        "term_hi": "आलेख सारणी (Solution Table)",
        "term_en": "Solution Table",
        "pronunciation_hi": "आ-लेख सा-र-णी",
        "definition_hi": "आलेख खींचने से पहले चुने गए कम से कम $2$–$3$ संगत $(x, y)$ मानों की तालिका।",
        "definition_en": "A table listing at least 2–3 pairs of corresponding $(x, y)$ values before plotting a line."
      }
    ],
    "quick_check": {
      "q_hi": "यदि $F = \\frac{9}{5}C + 32$ में $C = 0^\\circ$ हो, तो $F$ कितना होगा?",
      "q_en": "In $F = \\frac{9}{5}C + 32$, what is $F$ when $C = 0^\\circ$?",
      "answer_hi": "$F = 32^\\circ\\text{F}$ (जल का हिमांक)।",
      "answer_en": "$F = 32^\\circ\\text{F}$ (freezing point of water)."
    }
  },
  {
    "id": "math9-4-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड कक्षा 9 वार्षिक परीक्षा प्रश्न बैंक एवं मॉडल प्रश्नोत्तर",
    "heading_en": "6. Bihar Board Class 9 Annual Exam Question Bank & Model Q&A",
    "analogy_hi": "यही अध्याय कक्षा 10 के \"दो चर वाले रैखिक समीकरण युग्म\" के 5-अंक ग्राफ प्रश्न की सीधी तैयारी है — यहाँ ग्राफ बनाना पक्का कर लिया तो मैट्रिक के 5 अंक अभी से जेब में!",
    "analogy_en": "This chapter directly prepares you for the guaranteed 5-mark Graph question in Class 10 Matric — master line plotting right now!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB कक्षा 9 वार्षिक परीक्षा — रैखिक समीकरण मॉडल प्रश्न बैंक",
      "title_en": "BSEB Class 9 Annual Exam — Linear Equations Model Question Bank",
      "headers_hi": [
        "श्रेणी",
        "संभावित परीक्षा प्रश्न",
        "अंक",
        "तुरंत जाँच कुंजी"
      ],
      "headers_en": [
        "Category",
        "High-Yield Exam Question",
        "Marks",
        "Instant Answer Key"
      ],
      "rows": [
        {
          "cells_hi": [
            "OMR 1",
            "x-अक्ष और y-अक्ष के समीकरण क्या हैं?",
            "1M",
            "x-अक्ष: y = 0; y-अक्ष: x = 0"
          ],
          "cells_en": [
            "OMR 1",
            "Equations of x-axis and y-axis?",
            "1M",
            "x-axis: y = 0; y-axis: x = 0"
          ]
        },
        {
          "cells_hi": [
            "OMR 2",
            "2x + 3y = 6 का आलेख x-अक्ष को कहाँ काटता है?",
            "1M",
            "(3, 0)"
          ],
          "cells_en": [
            "OMR 2",
            "Where does 2x + 3y = 6 meet x-axis?",
            "1M",
            "(3, 0)"
          ]
        },
        {
          "cells_hi": [
            "OMR 3",
            "F = (9/5)C + 32 में किस तापमान पर F = C?",
            "1M",
            "−40°"
          ],
          "cells_en": [
            "OMR 3",
            "At what temperature is F = C?",
            "1M",
            "-40 deg"
          ]
        },
        {
          "cells_hi": [
            "लघु (2M)",
            "x = 2, y = 1 हल है 2x + 3y = k का; k व 2 अन्य हल निकालें।",
            "2M",
            "k = 7; (0, 7/3), (−1, 3)"
          ],
          "cells_en": [
            "Short (2M)",
            "(2, 1) solves 2x + 3y = k; find k & 2 more solutions.",
            "2M",
            "k = 7; (0, 7/3), (-1, 3)"
          ]
        },
        {
          "cells_hi": [
            "दीर्घ (5M)",
            "टैक्सी किराया ₹8 (प्रथम किमी) + ₹5/किमी का समीकरण व 10 किमी किराया",
            "5M",
            "y = 5x + 3; 10 किमी पर ₹53"
          ],
          "cells_en": [
            "Long (5M)",
            "Taxi fare Rs 8 first km + Rs 5/km equation & 10 km fare",
            "5M",
            "y = 5x + 3; Rs 53 for 10 km"
          ]
        }
      ]
    },
    "concept_md_hi": "### आलेख प्रश्न में 5/5 अंक पाने की 4 जाँचें\n1. समीकरण से $y$ को $x$ के रूप में व्यक्त करें।\n2. कम से कम $3$ पूर्णांक बिंदुओं की सारणी बनाएँ।\n3. स्केल (रूलर) से तीनों बिंदुओं से गुजरती सीधी रेखा खींचकर उस पर समीकरण लिखें।\n4. यदि कोई अतिरिक्त मान (जैसे $10$ किमी का किराया) पूछा हो, तो अंत में उसकी स्पष्ट गणना लिखें।",
    "concept_md_en": "### 4-Point Checklist for Full 5/5 on Graph Questions\n1. Isolate $y$ cleanly in terms of $x$.\n2. Build a 3-point integer solution table.\n3. Draw a ruler-straight line through all 3 points and label it with its equation.\n4. Compute any follow-up value asked explicitly.",
    "exam_tip_hi": "यदि आपके तीनों सारणी बिंदु एक सीधी रेखा में न आएँ, तो तुरंत समझ जाएँ कि किसी एक बिंदु की गणना में त्रुटि है — यह तीसरा बिंदु आपकी खुद की सुरक्षा जाँच है!",
    "exam_tip_en": "If your 3 plotted points do not fall on one straight ruler edge, re-check your arithmetic — the 3rd point acts as a built-in error detector!",
    "glossary_terms": [
      {
        "term_hi": "संरेख बिंदु (Collinear Points)",
        "term_en": "Collinear Points",
        "pronunciation_hi": "सं-रेख बिं-दु",
        "definition_hi": "एक ही सरल रेखा पर स्थित तीन या अधिक बिंदु (रैखिक समीकरण के सभी हल संरेख होते हैं)।",
        "definition_en": "Three or more points lying on the exact same straight line."
      },
      {
        "term_hi": "रैखिक मॉडल (Linear Model)",
        "term_en": "Linear Model",
        "pronunciation_hi": "रै-खिक मॉ-डल",
        "definition_hi": "व्यावहारिक समस्या (जैसे किराया, तापमान, कार्य) को $ax + by + c = 0$ समीकरण में ढालना।",
        "definition_en": "Translating a real-world relationship (fare, temperature, work) into a linear equation."
      }
    ],
    "quick_check": {
      "q_hi": "क्या बिंदु $(1, 2)$ समीकरण $3x + 4y = 11$ के आलेख पर स्थित है?",
      "q_en": "Does the point $(1, 2)$ lie on the graph of $3x + 4y = 11$?",
      "answer_hi": "**हाँ**, क्योंकि $3(1) + 4(2) = 3 + 8 = 11$।",
      "answer_en": "**Yes**, because $3(1) + 4(2) = 11$."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [
    {
      "latex": "ax + by + c = 0 \\quad (a, b \\text{ not both } 0)",
      "label_hi": "दो चरों वाले रैखिक समीकरण का मानक रूप",
      "label_en": "Standard Form of Linear Equation in 2 Variables",
      "when_to_use_hi": "किसी भी रैखिक समीकरण से a, b, c निकालने में",
      "when_to_use_en": "Rewriting linear equations and reading a, b, c"
    },
    {
      "latex": "y = 0 \\; (x\\text{-axis}), \\qquad x = 0 \\; (y\\text{-axis})",
      "label_hi": "निर्देशांक अक्षों के समीकरण",
      "label_en": "Equations of Coordinate Axes",
      "when_to_use_hi": "OMR एवं अक्ष कटान बिंदु निकालने में",
      "when_to_use_en": "Finding axis equations and intercepts"
    },
    {
      "latex": "y = b \\; (\\parallel x\\text{-axis}), \\qquad x = a \\; (\\parallel y\\text{-axis})",
      "label_hi": "अक्षों के समांतर रेखाओं के समीकरण",
      "label_en": "Lines Parallel to x-axis and y-axis",
      "when_to_use_hi": "एक-चर समीकरणों के 2D आलेख निर्माण में",
      "when_to_use_en": "Graphing horizontal and vertical lines in 2D"
    },
    {
      "latex": "F = \\frac{9}{5}C + 32",
      "label_hi": "सेल्सियस-फ़ारेनहाइट रैखिक संबंध",
      "label_en": "Celsius–Fahrenheit Linear Relation",
      "when_to_use_hi": "तापमान रूपांतरण व F = C = -40° वाले प्रश्न में",
      "when_to_use_en": "Temperature conversion problems and F = C = -40 deg"
    }
  ],
  "key_dates_or_facts": [
    {
      "tag": "Infinite",
      "fact_hi": "दो चरों वाले हर रैखिक समीकरण के अपरिमित रूप से अनेक (अनंत) हल होते हैं।",
      "fact_en": "Every linear equation in two variables has infinitely many solutions."
    },
    {
      "tag": "Line",
      "fact_hi": "ax + by + c = 0 का आलेख सदैव एक सरल रेखा होता है।",
      "fact_en": "The graph of ax + by + c = 0 is always a straight line."
    },
    {
      "tag": "Origin",
      "fact_hi": "यदि c = 0 (अर्थात् y = kx), तो रेखा सदैव मूलबिंदु (0, 0) से गुजरती है।",
      "fact_en": "Whenever c = 0 (i.e. y = kx), the line always passes through Origin (0, 0)."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "x-अक्ष का समीकरण x = 0 और y-अक्ष का समीकरण y = 0 लिख देना।",
      "mistake_en": "Writing x = 0 for the x-axis and y = 0 for the y-axis.",
      "fix_hi": "x-अक्ष पर हर जगह y = 0 होता है, अतः x-अक्ष का समीकरण y = 0 है!",
      "fix_en": "On the x-axis, y is always 0, so the x-axis equation is y = 0!"
    },
    {
      "mistake_hi": "टैक्सी किराया प्रश्न में कुल दूरी x किमी के लिए 8 + 5x लिख देना।",
      "mistake_en": "Writing total taxi fare as 8 + 5x instead of 8 + 5(x - 1).",
      "fix_hi": "प्रथम 1 किमी के ₹8 पहले जुड़ चुके हैं, अतः शेष दूरी (x − 1) किमी पर ₹5 गुणा करें: 8 + 5(x−1) = 5x + 3!",
      "fix_en": "Since the first 1 km costs Rs 8, charge Rs 5 only on remaining (x - 1) km: y = 8 + 5(x - 1) = 5x + 3!"
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "मानक रूप, हल संख्या व अक्ष समीकरण OMR",
      "topic_en": "Standard Form, Infinite Solutions & Axis Equations",
      "years": [
        "Model 2023",
        "Model 2024",
        "Model 2025"
      ],
      "expected_marks": 3
    },
    {
      "topic_hi": "दिए गए हल से k या a का मान निकालना",
      "topic_en": "Finding Unknown k or a from a Solution",
      "years": [
        "Model 2023",
        "Model 2024",
        "Model 2025"
      ],
      "expected_marks": 2
    },
    {
      "topic_hi": "सरल रेखा आलेख, टैक्सी किराया व सेल्सियस-फ़ारेनहाइट",
      "topic_en": "Line Graph, Taxi Fare & Celsius-Fahrenheit",
      "years": [
        "Model 2024",
        "Model 2025"
      ],
      "expected_marks": 3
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
  'bseb-9-math-ch4',
  3,
  'छात्र रैखिक समीकरण को मानक रूप ax+by+c=0 में लिख सकेंगे, अनंत हल व अज्ञात k निकाल सकेंगे, सरल रेखा का आलेख बना सकेंगे तथा अक्षों के समांतर रेखाएँ पहचान सकेंगे।',
  'Students will express equations in standard form ax+by+c=0, find solutions and unknowns, plot straight-line graphs, and interpret lines parallel to axes.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "मानक रूप ax + by + c = 0 व अनंत हलों की अवधारणा",
    "phase_en": "Standard Form & Infinitely Many Solutions",
    "teacher_action_hi": "नोटबुक-कलम व क्रिकेट रन उदाहरण से ax+by+c=0 समझाएँ; फिर 2x + y = 7 के 4 अलग हल छात्रों से निकलवाकर अनंत हलों का विचार स्पष्ट करें।",
    "teacher_action_en": "Introduce ax+by+c=0 via notebook-pen and cricket runs examples; generate 4 solutions of 2x+y=7 with the class to demonstrate infinitely many solutions.",
    "student_check_hi": "पूछें: 2x = −5y में a, b, c क्या हैं तथा यदि (2,1) हल हो तो 2x+3y=k में k क्या होगा?",
    "student_check_en": "Check: State a, b, c for 2x = -5y and find k if (2, 1) solves 2x + 3y = k."
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "सरल रेखा आलेख निर्माण एवं व्यावहारिक मॉडल (टैक्सी व तापमान)",
    "phase_en": "Straight-Line Plotting & Word Models (Taxi & Temperature)",
    "teacher_action_hi": "बोर्ड पर x + y = 4 व y = 2x का आलेख खींचें; फिर टैक्सी किराया y = 8 + 5(x − 1) = 5x + 3 की सारणी व ग्राफ बनवाएँ।",
    "teacher_action_en": "Plot x + y = 4 and y = 2x on the board; then model the taxi fare problem y = 5x + 3.",
    "student_check_hi": "छात्रों से 2x + 3y = 6 के दोनों अक्ष कटान बिंदु निकलवाएँ।",
    "student_check_en": "Have students compute both axis intercepts of 2x + 3y = 6."
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "अक्षों के समांतर रेखाएँ (x = a, y = b) व 1D बनाम 2D निरूपण",
    "phase_en": "Lines Parallel to Axes (x = a, y = b) & 1D vs 2D Graphs",
    "teacher_action_hi": "y = 3 और 2x + 9 = 0 को पहले संख्या रेखा (बिंदु) और फिर कार्तीय तल (सरल रेखा) पर तुलनात्मक रूप से दिखाएँ।",
    "teacher_action_en": "Contrast y = 3 and 2x + 9 = 0 as single points on a number line vs parallel lines on the Cartesian plane.",
    "student_check_hi": "पूछें: x-अक्ष का समीकरण क्या है और y = −4 किस अक्ष के समांतर है?",
    "student_check_en": "Ask: What is the equation of the x-axis, and to which axis is y = -4 parallel?"
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड कुंजी (दो चरों वाले रैखिक समीकरण)",
    "heading_en": "Blackboard Key (Linear Equations in 2 Variables)",
    "points_hi": [
      "मानक रूप: ax + by + c = 0 (a, b दोनों एक साथ 0 नहीं)",
      "हलों की संख्या = अपरिमित (अनंत) | आलेख = सदैव सरल रेखा",
      "x-अक्ष: y = 0 | y-अक्ष: x = 0 | y = b (∥ x-अक्ष) | x = a (∥ y-अक्ष)",
      "y = kx सदैव मूलबिंदु (0, 0) से गुजरती है | F = (9/5)C + 32 (F = C = −40°)"
    ],
    "points_en": [
      "Standard form: ax + by + c = 0 (a, b not both 0)",
      "Solutions = Infinitely many | Graph = Always a straight line",
      "x-axis: y = 0 | y-axis: x = 0 | y = b (|| x-axis) | x = a (|| y-axis)",
      "y = kx always passes through (0, 0) | F = (9/5)C + 32 (F = C = -40 deg)"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "समीकरण-बिंदु मिलान दौड़ (Solution Relay)",
    "title_en": "Solution Checkpoint Relay",
    "materials_hi": "चाक और कक्षा की कॉपी",
    "materials_en": "Chalk and student notebooks",
    "steps_hi": "बोर्ड पर समीकरण x + 2y = 6 लिखें और प्रत्येक पंक्ति को अलग x मान (−2, 0, 2, 4, 6) दें; हर पंक्ति अपना संगत y निकालकर बोर्ड ग्राफ पर बिंदु लगाएगी और स्केल से जाँचेगी कि सभी एक सीध में हैं!",
    "steps_en": "Write x + 2y = 6 on the board and assign each row a different x (-2, 0, 2, 4, 6); rows compute y, plot their point on the board, and verify collinearity with a ruler!"
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "2x + y = 7 और x = 4y के चार-चार हल लिखें।",
    "task_en": "Find 4 solutions each for 2x + y = 7 and x = 4y."
  },
  {
    "level": "BOARD",
    "task_hi": "यदि बिंदु (3, 4) समीकरण 3y = ax + 7 के आलेख पर स्थित है, तो a ज्ञात करें तथा x + y = 5 का आलेख खींचें।",
    "task_en": "If (3, 4) lies on 3y = ax + 7, find a, and draw the graph of x + y = 5."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "F = (9/5)C + 32 का आलेख बनाएँ और ज्ञात करें कि C = 30° पर F क्या है तथा किस तापमान पर F = C होता है?",
    "task_en": "Graph F = (9/5)C + 32, find F at C = 30 deg, and determine where F = C."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र सोचते हैं कि y = 5 केवल एक बिंदु है और इसे दो चरों में रेखा नहीं मान सकते।",
    "misconception_en": "Students think y = 5 is only a point and cannot represent a line in 2D.",
    "correction_hi": "0·x + y = 5 लिखकर दिखाएँ कि x के हर मान (−2, 0, 3) के लिए y = 5 मिलता है, जो क्षैतिज सरल रेखा बनाता है।",
    "correction_en": "Rewrite as 0x + y = 5 so students see (-2,5), (0,5), (3,5) form a complete horizontal line."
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
    '10000027-0004-4000-8000-000000000001', 'bseb-9-math', 'bseb-9-math-ch4', 'Standard Form & Solutions', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Class 9',
    'दो चरों वाले रैखिक समीकरण का मानक रूप, हलों की संख्या और आलेख का आकार क्या होता है?',
    'State the standard form, number of solutions, and graph shape of a linear equation in two variables.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "दो चरों वाले रैखिक समीकरण का मानक रूप, कुल हल और आलेख बताइए।",
  "front_en": "Give the standard form, total solutions, and graph of a linear equation in two variables.",
  "back_hi": "मानक रूप: ax + by + c = 0 (a, b दोनों 0 नहीं)। हल: अपरिमित रूप से अनेक। आलेख: सदैव एक सरल रेखा।",
  "back_en": "Standard form: ax + by + c = 0 (a, b not both 0). Solutions: infinitely many. Graph: always a straight line.",
  "mnemonic_hi": "दो चर + घात 1 ⇒ अनंत हल + सीधी रेखा!",
  "mnemonic_en": "2 variables + degree 1 => infinite solutions + straight line!",
  "formula_latex": "ax + by + c = 0 \\implies \\text{Straight Line}"
}$json$::jsonb,
    true
  ),
  (
    '10000027-0004-4000-8000-000000000002', 'bseb-9-math', 'bseb-9-math-ch4', 'Coordinate Axes & Parallel Lines', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Class 9',
    'x-अक्ष, y-अक्ष तथा उनके समांतर रेखाओं के समीकरण क्या हैं?',
    'State the equations of the x-axis, y-axis, and lines parallel to them.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "x-अक्ष, y-अक्ष, x-अक्ष के समांतर रेखा और y-अक्ष के समांतर रेखा के समीकरण लिखें।",
  "front_en": "Write equations for x-axis, y-axis, a line parallel to x-axis, and a line parallel to y-axis.",
  "back_hi": "x-अक्ष: y = 0 | y-अक्ष: x = 0 | x-अक्ष के समांतर: y = b | y-अक्ष के समांतर: x = a।",
  "back_en": "x-axis: y = 0 | y-axis: x = 0 | Parallel to x-axis: y = b | Parallel to y-axis: x = a.",
  "mnemonic_hi": "जो चर समीकरण में है, रेखा दूसरे अक्ष के समांतर होती है!",
  "mnemonic_en": "y = b is parallel to x-axis; x = a is parallel to y-axis!",
  "formula_latex": "y = b \\parallel x\\text{-axis}, \\qquad x = a \\parallel y\\text{-axis}"
}$json$::jsonb,
    true
  ),
  (
    '10000027-0004-4000-8000-000000000003', 'bseb-9-math', 'bseb-9-math-ch4', 'Linear Equations Graph Match', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB Class 9',
    'प्रत्येक रैखिक समीकरण को उसके सही ज्यामितीय गुण से मिलाएँ:',
    'Match each linear equation with its exact geometric property:',
    NULL, NULL,
    'अक्ष समीकरण और मूलबिंदु से गुजरने वाली रेखा पहचानें।', 'Identify axis equations, parallel lines, and origin-passing lines.',
    'y = 0 x-अक्ष है, x = 0 y-अक्ष है, y = 4 x-अक्ष के समांतर है और y = 3x मूलबिंदु (0, 0) से गुजरती है।', 'y = 0 is x-axis, x = 0 is y-axis, y = 4 is parallel to x-axis, and y = 3x passes through Origin (0, 0).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "समीकरण को उसके सही आलेख गुण से मिलाएँ",
  "instruction_en": "Match each equation to its graph description",
  "pairs": [
    {
      "id": "le-m1",
      "left_hi": "y = 0",
      "left_en": "y = 0",
      "right_hi": "x-अक्ष का समीकरण",
      "right_en": "Equation of x-axis"
    },
    {
      "id": "le-m2",
      "left_hi": "x = 0",
      "left_en": "x = 0",
      "right_hi": "y-अक्ष का समीकरण",
      "right_en": "Equation of y-axis"
    },
    {
      "id": "le-m3",
      "left_hi": "y = 4",
      "left_en": "y = 4",
      "right_hi": "x-अक्ष के समांतर रेखा",
      "right_en": "Line parallel to x-axis"
    },
    {
      "id": "le-m4",
      "left_hi": "y = 3x",
      "left_en": "y = 3x",
      "right_hi": "मूलबिंदु (0, 0) से गुजरती रेखा",
      "right_en": "Line passing through Origin (0, 0)"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000027-0004-4000-8000-000000000004', 'bseb-9-math', 'bseb-9-math-ch4', 'Line Graph Intercepts Labeling', 'PRACTICE', 'DIAGRAM_LABEL', 'BOARD', 'BSEB Class 9',
    'समीकरण $x + 2y = 6$ के आलेख चित्र में चिह्नित (1), (2) और (3) के सही मान चुनें:',
    'Identify the values at labels (1), (2), and (3) on the graph of $x + 2y = 6$:',
    NULL, NULL,
    '$x = 0$ पर $y = 3$; $y = 0$ पर $x = 6$; और $x = 2$ पर $y = 2$।', 'At $x = 0, y = 3$; at $y = 0, x = 6$; at $x = 2, y = 2$.',
    'रेखा $x + 2y = 6$ के तीन प्रमुख बिंदु $(0, 3)$, $(2, 2)$ और $(6, 0)$ हैं।', 'Key points on $x + 2y = 6$ are $(0, 3)$, $(2, 2)$, and $(6, 0)$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "DIAGRAM_LABEL",
  "instruction_hi": "आलेख पर बिंदु (1), (2) व (3) के सही निर्देशांक चुनें",
  "instruction_en": "Select the exact coordinates for points (1), (2), and (3)",
  "diagram": {
    "type": "SVG_DIAGRAM",
    "title_hi": "रेखा x + 2y = 6 के आलेख बिंदु (1), (2), (3) पहचानें",
    "title_en": "Identify Points (1), (2), (3) on Line x + 2y = 6",
    "caption_hi": "y-अक्ष कटान (1), मध्य बिंदु (2) और x-अक्ष कटान (3) चुनें।",
    "caption_en": "Identify y-intercept (1), interior point (2), and x-intercept (3).",
    "viewBox": "0 0 560 250",
    "elements": [
      {
        "kind": "arrow",
        "x1": 60,
        "y1": 195,
        "x2": 510,
        "y2": 195,
        "stroke": "#0F172A",
        "strokeWidth": 2
      },
      {
        "kind": "arrow",
        "x1": 120,
        "y1": 235,
        "x2": 120,
        "y2": 20,
        "stroke": "#0F172A",
        "strokeWidth": 2
      },
      {
        "kind": "label",
        "x": 520,
        "y": 199,
        "text_hi": "X",
        "text_en": "X",
        "fill": "#0F172A",
        "fontSize": 13,
        "anchor": "start",
        "bold": true
      },
      {
        "kind": "label",
        "x": 120,
        "y": 14,
        "text_hi": "Y",
        "text_en": "Y",
        "fill": "#0F172A",
        "fontSize": 13,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "line",
        "x1": 90,
        "y1": 58,
        "x2": 470,
        "y2": 210,
        "stroke": "#1E3A8A",
        "strokeWidth": 2.8
      },
      {
        "kind": "label",
        "x": 380,
        "y": 118,
        "text_hi": "x + 2y = 6",
        "text_en": "x + 2y = 6",
        "fill": "#1E3A8A",
        "fontSize": 14,
        "anchor": "start",
        "bold": true
      },
      {
        "kind": "circle",
        "cx": 120,
        "cy": 70,
        "r": 16,
        "fill": "#EFF6FF",
        "stroke": "#1E3A8A",
        "strokeWidth": 2
      },
      {
        "kind": "label",
        "x": 120,
        "y": 75,
        "text_hi": "(1)",
        "text_en": "(1)",
        "fill": "#1E3A8A",
        "fontSize": 12,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "circle",
        "cx": 224,
        "cy": 112,
        "r": 16,
        "fill": "#FFFBEB",
        "stroke": "#D97706",
        "strokeWidth": 2
      },
      {
        "kind": "label",
        "x": 224,
        "y": 117,
        "text_hi": "(2)",
        "text_en": "(2)",
        "fill": "#B45309",
        "fontSize": 12,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "circle",
        "cx": 432,
        "cy": 195,
        "r": 16,
        "fill": "#ECFDF5",
        "stroke": "#059669",
        "strokeWidth": 2
      },
      {
        "kind": "label",
        "x": 432,
        "y": 200,
        "text_hi": "(3)",
        "text_en": "(3)",
        "fill": "#047857",
        "fontSize": 12,
        "anchor": "middle",
        "bold": true
      }
    ]
  },
  "hotspots": [
    {
      "id": "le-h1",
      "x": 120,
      "y": 70,
      "label_code": "1",
      "answer_hi": "(0, 3)",
      "answer_en": "(0, 3)",
      "options_hi": [
        "(0, 3)",
        "(2, 2)",
        "(6, 0)"
      ],
      "options_en": [
        "(0, 3)",
        "(2, 2)",
        "(6, 0)"
      ]
    },
    {
      "id": "le-h2",
      "x": 224,
      "y": 112,
      "label_code": "2",
      "answer_hi": "(2, 2)",
      "answer_en": "(2, 2)",
      "options_hi": [
        "(0, 3)",
        "(2, 2)",
        "(6, 0)"
      ],
      "options_en": [
        "(0, 3)",
        "(2, 2)",
        "(6, 0)"
      ]
    },
    {
      "id": "le-h3",
      "x": 432,
      "y": 195,
      "label_code": "3",
      "answer_hi": "(6, 0)",
      "answer_en": "(6, 0)",
      "options_hi": [
        "(0, 3)",
        "(2, 2)",
        "(6, 0)"
      ],
      "options_en": [
        "(0, 3)",
        "(2, 2)",
        "(6, 0)"
      ]
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000027-0004-4000-8000-000000000005', 'bseb-9-math', 'bseb-9-math-ch4', 'Standard Linear Form', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB Class 9',
    'दो चरों वाले रैखिक समीकरण का मानक रूप सही क्रम में बनाएँ:',
    'Arrange the tokens in order to build the standard form of a linear equation in two variables:',
    NULL, NULL,
    'ax + by + c = 0।', 'ax + by + c = 0.',
    'मानक रूप: ax + by + c = 0।', 'Standard form: ax + by + c = 0.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "टोकन क्रमबद्ध कर मानक रैखिक समीकरण बनाएँ",
  "prompt_en": "Order the tokens to form the standard linear equation",
  "grammar_formula": "ax + by + c = 0",
  "tokens": [
    "ax",
    "+",
    "by",
    "+",
    "c",
    "=",
    "0"
  ],
  "distractors": [
    "ax²",
    "xy",
    "1"
  ],
  "correct_sentence": "ax + by + c = 0",
  "pronunciation_hi": "ए एक्स प्-लस बी वाई प्-लस सी ब-रा-बर शू-न्य"
}$json$::jsonb,
    true
  ),
  (
    '10000027-0004-4000-8000-000000000006', 'bseb-9-math', 'bseb-9-math-ch4', 'Auto Rickshaw Fare Linear Model', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB Class 9',
    'भागलपुर स्टेशन से एक ऑटो-रिक्शा पहले $1$ किमी का किराया ₹$10$ और उसके बाद प्रत्येक अतिरिक्त किमी का ₹$6$ लेता है। कुल दूरी $x$ किमी और कुल किराया ₹$y$ मानकर सही रैखिक समीकरण चुनें:',
    'An auto-rickshaw from Bhagalpur station charges ₹$10$ for the first $1$ km and ₹$6$ for each subsequent km. Taking distance as $x$ km and total fare as ₹$y$, choose the exact linear equation:',
    NULL, NULL,
    '$y = 10 + 6(x - 1)$ को सरल करें!', 'Expand and simplify $y = 10 + 6(x - 1)$!',
    '$y = 10 + 6(x - 1) = 10 + 6x - 6 = 6x + 4$।', '$y = 10 + 6(x - 1) = 6x + 4$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "PICTURE_GRAMMAR",
  "scene_title_hi": "भागलपुर ऑटो-रिक्शा किराया मॉडल",
  "scene_title_en": "Bhagalpur Auto-Rickshaw Fare Model",
  "prompt_hi": "पहले किमी ₹10 व आगे ₹6/किमी के लिए सही रैखिक समीकरण चुनें:",
  "prompt_en": "Select the exact linear equation for Rs 10 first km + Rs 6/subsequent km:",
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "y = 6x + 10",
      "label_en": "y = 6x + 10"
    },
    {
      "id": "c2",
      "icon": "List",
      "label_hi": "y = 10x + 6",
      "label_en": "y = 10x + 6"
    },
    {
      "id": "c3",
      "icon": "PenTool",
      "label_hi": "y = 6x − 4",
      "label_en": "y = 6x - 4"
    },
    {
      "id": "c4",
      "icon": "Sigma",
      "label_hi": "y = 6x + 4",
      "label_en": "y = 6x + 4"
    }
  ],
  "correct_choice_id": "c4"
}$json$::jsonb,
    true
  ),
  (
    '10000027-0004-4000-8000-000000000007', 'bseb-9-math', 'bseb-9-math-ch4', 'Number of Solutions', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'रैखिक समीकरण $y = 3x + 5$ के कितने हल हैं?',
    'How many solutions does the linear equation $y = 3x + 5$ have?',
    $json$[{"key":"A","text_hi":"अपरिमित रूप से अनेक हल","text_en":"Infinitely many solutions"},{"key":"B","text_hi":"एक अद्वितीय हल","text_en":"A unique solution"},{"key":"C","text_hi":"केवल दो हल","text_en":"Only two solutions"},{"key":"D","text_hi":"कोई हल नहीं","text_en":"No solution"}]$json$::jsonb, 'A',
    'प्रत्येक $x$ मान के लिए एक संगत $y = 3x + 5$ मान प्राप्त होता है।', 'Every real choice of $x$ produces a matching $y$.',
    'दो चरों वाले एकल रैखिक समीकरण के अपरिमित रूप से अनेक हल होते हैं।', 'A linear equation in two variables always has infinitely many solutions.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0004-4000-8000-000000000008', 'bseb-9-math', 'bseb-9-math-ch4', 'Graph Shape', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'दो चरों वाले प्रत्येक रैखिक समीकरण का आलेख सदैव क्या होता है?',
    'The graph of every linear equation in two variables is always a:',
    $json$[{"key":"A","text_hi":"एक वृत्त","text_en":"A circle"},{"key":"B","text_hi":"एक सरल रेखा","text_en":"A straight line"},{"key":"C","text_hi":"एक त्रिभुज","text_en":"A triangle"},{"key":"D","text_hi":"केवल एक बिंदु","text_en":"A single point"}]$json$::jsonb, 'B',
    'रैखिक (Linear) शब्द ही "रेखा" से बना है।', 'The word "Linear" literally means forming a straight line.',
    '$ax + by + c = 0$ का आलेख सदैव एक सरल रेखा होता है।', 'Every linear equation in 2 variables graphs as a straight line.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0004-4000-8000-000000000009', 'bseb-9-math', 'bseb-9-math-ch4', 'Equation of x-axis', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    '$x$-अक्ष का समीकरण क्या होता है?',
    'What is the equation of the $x$-axis?',
    $json$[{"key":"A","text_hi":"$x = 0$","text_en":"$x = 0$"},{"key":"B","text_hi":"$x = 1$","text_en":"$x = 1$"},{"key":"C","text_hi":"$y = 0$","text_en":"$y = 0$"},{"key":"D","text_hi":"$x + y = 0$","text_en":"$x + y = 0$"}]$json$::jsonb, 'C',
    '$x$-अक्ष पर स्थित हर बिंदु की कोटि ($y$-मान) शून्य होती है।', 'Every point on the $x$-axis has $y$-coordinate equal to $0$.',
    'चूँकि $x$-अक्ष पर सदैव $y = 0$ होता है, अतः इसका समीकरण $y = 0$ है।', 'Since $y = 0$ at every point on the $x$-axis, its equation is $y = 0$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0004-4000-8000-000000000010', 'bseb-9-math', 'bseb-9-math-ch4', 'Verifying Solution', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    'निम्नलिखित में से कौन-सा क्रमित युग्म समीकरण $x - 2y = 4$ का एक हल है?',
    'Which ordered pair is a solution of the equation $x - 2y = 4$?',
    $json$[{"key":"A","text_hi":"$(0, 2)$","text_en":"$(0, 2)$"},{"key":"B","text_hi":"$(2, 0)$","text_en":"$(2, 0)$"},{"key":"C","text_hi":"$(1, 1)$","text_en":"$(1, 1)$"},{"key":"D","text_hi":"$(4, 0)$","text_en":"$(4, 0)$"}]$json$::jsonb, 'D',
    'प्रत्येक युग्म $(x, y)$ को $x - 2y$ में रखकर $4$ के बराबर जाँचें।', 'Substitute $(x, y)$ into $x - 2y$ and check which gives $4$.',
    '$(4, 0)$ रखने पर $4 - 2(0) = 4$ संतुष्ट होता है।', 'Plugging $(4, 0)$ gives $4 - 2(0) = 4$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0004-4000-8000-000000000011', 'bseb-9-math', 'bseb-9-math-ch4', 'Find k from Solution', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    'यदि $x = 2, y = 1$ समीकरण $2x + 3y = k$ का एक हल है, तो $k$ का मान क्या होगा?',
    'If $x = 2, y = 1$ is a solution of $2x + 3y = k$, what is the value of $k$?',
    $json$[{"key":"A","text_hi":"$7$","text_en":"$7$"},{"key":"B","text_hi":"$5$","text_en":"$5$"},{"key":"C","text_hi":"$8$","text_en":"$8$"},{"key":"D","text_hi":"$6$","text_en":"$6$"}]$json$::jsonb, 'A',
    'समीकरण में $x = 2$ और $y = 1$ रखें।', 'Substitute $x = 2$ and $y = 1$ into $2x + 3y = k$.',
    '$k = 2(2) + 3(1) = 4 + 3 = 7$।', '$k = 2(2) + 3(1) = 7$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0004-4000-8000-000000000012', 'bseb-9-math', 'bseb-9-math-ch4', 'Equation of y-axis', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    '$y$-अक्ष का समीकरण क्या होता है?',
    'What is the equation of the $y$-axis?',
    $json$[{"key":"A","text_hi":"$y = 0$","text_en":"$y = 0$"},{"key":"B","text_hi":"$x = 0$","text_en":"$x = 0$"},{"key":"C","text_hi":"$y = 1$","text_en":"$y = 1$"},{"key":"D","text_hi":"$x = y$","text_en":"$x = y$"}]$json$::jsonb, 'B',
    '$y$-अक्ष पर हर बिंदु का भुज ($x$-निर्देशांक) शून्य होता है।', 'Every point on the $y$-axis has $x$-coordinate equal to $0$.',
    '$y$-अक्ष का समीकरण $x = 0$ है।', 'The equation of the $y$-axis is $x = 0$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0004-4000-8000-000000000013', 'bseb-9-math', 'bseb-9-math-ch4', 'Parallel Line y = 5', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    'रैखिक समीकरण $y = 5$ का आलेख कार्तीय तल में कैसी रेखा है?',
    'In the Cartesian plane, what kind of line is the graph of $y = 5$?',
    $json$[{"key":"A","text_hi":"$y$-अक्ष के समांतर रेखा","text_en":"Line parallel to $y$-axis"},{"key":"B","text_hi":"मूलबिंदु से गुजरने वाली रेखा","text_en":"Line passing through origin"},{"key":"C","text_hi":"$x$-अक्ष के समांतर $5$ इकाई ऊपर रेखा","text_en":"Line parallel to $x$-axis, $5$ units above it"},{"key":"D","text_hi":"$x$-अक्ष के समांतर $5$ इकाई नीचे रेखा","text_en":"Line parallel to $x$-axis, $5$ units below it"}]$json$::jsonb, 'C',
    '$y = b$ ($b > 0$) सदैव $x$-अक्ष से $b$ इकाई ऊपर क्षैतिज रेखा होती है।', '$y = b$ with $b > 0$ is a horizontal line $b$ units above the $x$-axis.',
    '$0 \cdot x + y = 5$ में प्रत्येक $x$ के लिए $y = +5$ है, अतः यह $x$-अक्ष के समांतर $5$ इकाई ऊपर की रेखा है।', '$y = 5$ stays at height $+5$ for all $x$, so it is parallel to the $x$-axis, $5$ units above it.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0004-4000-8000-000000000014', 'bseb-9-math', 'bseb-9-math-ch4', 'Point on Graph Find a', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'यदि बिंदु $(3, 4)$ समीकरण $3y = ax + 7$ के आलेख पर स्थित है, तो $a$ का मान क्या होगा?',
    'If the point $(3, 4)$ lies on the graph of $3y = ax + 7$, what is the value of $a$?',
    $json$[{"key":"A","text_hi":"$\\frac{3}{5}$","text_en":"$\\frac{3}{5}$"},{"key":"B","text_hi":"$5$","text_en":"$5$"},{"key":"C","text_hi":"$\\frac{7}{3}$","text_en":"$\\frac{7}{3}$"},{"key":"D","text_hi":"$\\frac{5}{3}$","text_en":"$\\frac{5}{3}$"}]$json$::jsonb, 'D',
    '$x = 3, y = 4$ को $3y = ax + 7$ में रखें।', 'Substitute $x = 3, y = 4$ into $3y = ax + 7$.',
    '$3(4) = a(3) + 7 \implies 12 - 7 = 3a \implies a = \frac{5}{3}$।', '$12 = 3a + 7 \implies 3a = 5 \implies a = \frac{5}{3}$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0004-4000-8000-000000000015', 'bseb-9-math', 'bseb-9-math-ch4', 'Standard Form Coefficients', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Class 9',
    'समीकरण $2x = -5y$ को $ax + by + c = 0$ के रूप में लिखने पर $(a, b, c)$ के मान क्या होंगे?',
    'Expressing $2x = -5y$ in standard form $ax + by + c = 0$ gives $(a, b, c) = $:',
    $json$[{"key":"A","text_hi":"$(2, 5, 0)$","text_en":"$(2, 5, 0)$"},{"key":"B","text_hi":"$(2, -5, 0)$","text_en":"$(2, -5, 0)$"},{"key":"C","text_hi":"$(2, 5, 1)$","text_en":"$(2, 5, 1)$"},{"key":"D","text_hi":"$(5, 2, 0)$","text_en":"$(5, 2, 0)$"}]$json$::jsonb, 'A',
    '$-5y$ को बाईं ओर लाने पर $+5y$ बनता है और अचर पद $0$ है।', 'Moving $-5y$ to LHS yields $2x + 5y + 0 = 0$.',
    '$2x + 5y + 0 = 0 \implies a = 2, b = 5, c = 0$।', '$2x + 5y + 0 = 0 \implies (a, b, c) = (2, 5, 0)$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0004-4000-8000-000000000016', 'bseb-9-math', 'bseb-9-math-ch4', 'Line Through Origin', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Class 9',
    'रैखिक समीकरण $y = 3x$ का आलेख सदैव किस बिंदु से होकर गुजरता है?',
    'Through which point does the graph of $y = 3x$ always pass?',
    $json$[{"key":"A","text_hi":"$(3, 0)$","text_en":"$(3, 0)$"},{"key":"B","text_hi":"$(0, 0)$","text_en":"$(0, 0)$"},{"key":"C","text_hi":"$(0, 3)$","text_en":"$(0, 3)$"},{"key":"D","text_hi":"$(3, 1)$","text_en":"$(3, 1)$"}]$json$::jsonb, 'B',
    '$x = 0$ रखने पर $y = 3(0) = 0$ मिलता है।', 'Substitute $x = 0$ into $y = 3x$.',
    '$y = kx$ रूप की प्रत्येक रेखा मूलबिंदु $(0, 0)$ से गुजरती है।', 'Since $0 = 3(0)$, the line passes through Origin $(0, 0)$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0004-4000-8000-000000000017', 'bseb-9-math', 'bseb-9-math-ch4', 'Celsius Fahrenheit Equality', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'समीकरण $F = \frac{9}{5}C + 32$ में किस तापमान पर सेल्सियस और फ़ारेनहाइट का संख्यात्मक मान बराबर होता है?',
    'In $F = \frac{9}{5}C + 32$, at what temperature are Celsius and Fahrenheit numerically equal?',
    $json$[{"key":"A","text_hi":"$0^\\circ$","text_en":"$0^\\circ$"},{"key":"B","text_hi":"$40^\\circ$","text_en":"$40^\\circ$"},{"key":"C","text_hi":"$-40^\\circ$","text_en":"$-40^\\circ$"},{"key":"D","text_hi":"$-32^\\circ$","text_en":"$-32^\\circ$"}]$json$::jsonb, 'C',
    '$F = C$ रखकर $C = \frac{9}{5}C + 32$ हल करें।', 'Set $F = C$ and solve $C = \frac{9}{5}C + 32$.',
    '$C - \frac{9}{5}C = 32 \implies -\frac{4}{5}C = 32 \implies C = -40^\circ$।', '$-\frac{4}{5}C = 32 \implies C = -40^\circ$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0004-4000-8000-000000000018', 'bseb-9-math', 'bseb-9-math-ch4', 'x-axis Intercept of Line', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'समीकरण $2x + 3y = 6$ का आलेख $x$-अक्ष को किस बिंदु पर काटता है?',
    'At which point does the graph of $2x + 3y = 6$ intersect the $x$-axis?',
    $json$[{"key":"A","text_hi":"$(0, 2)$","text_en":"$(0, 2)$"},{"key":"B","text_hi":"$(2, 0)$","text_en":"$(2, 0)$"},{"key":"C","text_hi":"$(0, 3)$","text_en":"$(0, 3)$"},{"key":"D","text_hi":"$(3, 0)$","text_en":"$(3, 0)$"}]$json$::jsonb, 'D',
    '$x$-अक्ष पर $y = 0$ रखकर $2x = 6$ हल करें।', 'Put $y = 0$ into $2x + 3y = 6$.',
    '$y = 0$ रखने पर $2x = 6 \implies x = 3$, अतः बिंदु $(3, 0)$ है।', 'Setting $y = 0$ gives $2x = 6 \implies x = 3$, so the point is $(3, 0)$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0004-4000-8000-000000000019', 'bseb-9-math', 'bseb-9-math-ch4', 'Find k & Extra Solutions 2M', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB Class 9',
    'यदि $x = 2, y = 1$ समीकरण $2x + 3y = k$ का एक हल है, तो $k$ का मान ज्ञात कीजिए तथा प्राप्त समीकरण के दो अन्य हल भी लिखिए।',
    'If $x = 2, y = 1$ is a solution of $2x + 3y = k$, find $k$ and write two other solutions of the resulting equation.',
    NULL, NULL,
    'पहले $x = 2, y = 1$ रखकर $k = 7$ निकालें, फिर $2x + 3y = 7$ में $x = -1$ व $y = -1$ जैसे मान रखें।', 'First substitute $(2, 1)$ to get $k = 7$, then pick two convenient values to get other solutions.',
    NULL, NULL,
    '**चरण 1 ($k$ का मान):**
समीकरण $2x + 3y = k$ में $x = 2$ तथा $y = 1$ रखने पर:
$$2(2) + 3(1) = k \implies 4 + 3 = k \implies k = 7$$
अतः प्राप्त समीकरण $2x + 3y = 7$ है।

**चरण 2 (दो अन्य हल):**
- $x = -1$ रखने पर: $2(-1) + 3y = 7 \implies 3y = 9 \implies y = 3 \implies$ हल **$(-1, 3)$**।
- $y = -1$ रखने पर: $2x + 3(-1) = 7 \implies 2x = 10 \implies x = 5 \implies$ हल **$(5, -1)$**।', '**Step 1 (Find $k$):**
Substituting $x = 2, y = 1$ into $2x + 3y = k$ gives $k = 4 + 3 = 7$, so the equation is $2x + 3y = 7$.

**Step 2 (Two Other Solutions):**
- Putting $x = -1$: $-2 + 3y = 7 \implies y = 3 \implies (-1, 3)$.
- Putting $y = -1$: $2x - 3 = 7 \implies x = 5 \implies (5, -1)$.',
    $json$[{"cue_hi":"2(2) + 3(1) = k ⇒ k = 7","cue_en":"2(2) + 3(1) = k => k = 7"},{"cue_hi":"2x + 3y = 7 के अन्य हल: (−1, 3) व (5, −1)","cue_en":"Other solutions of 2x + 3y = 7: (-1, 3) and (5, -1)"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"x = 2, y = 1 रखकर शुद्ध मान k = 7 निकालना","criterion_en":"Substitutes (2, 1) cleanly to obtain k = 7"},{"step_no":2,"marks":1,"criterion_hi":"समीकरण 2x + 3y = 7 के कोई दो सही अतिरिक्त हल लिखना","criterion_en":"Provides two valid additional solutions of 2x + 3y = 7"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0004-4000-8000-000000000020', 'bseb-9-math', 'bseb-9-math-ch4', 'Taxi Fare Linear Equation & Graph 5M', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB Class 9',
    'एक नगर में टैक्सी का किराया निम्नलिखित है: पहले किलोमीटर का किराया ₹$8$ है और उसके बाद की दूरी के लिए प्रति किलोमीटर का किराया ₹$5$ है। यदि तय की गई दूरी $x$ किमी हो और कुल किराया ₹$y$ हो, तो इसका एक रैखिक समीकरण लिखिए, तीन बिंदुओं की सारणी बनाकर आलेख का वर्णन कीजिए तथा $10$ किमी की यात्रा का कुल किराया ज्ञात कीजिए।',
    'The taxi fare in a city is ₹$8$ for the first kilometre and ₹$5$ per km for subsequent distance. Taking the distance covered as $x$ km and total fare as ₹$y$, write a linear equation, construct a 3-point table for its graph, and compute the total fare for $10$ km.',
    NULL, NULL,
    'शेष दूरी $(x - 1)$ किमी पर ₹$5$ की दर से $y = 8 + 5(x - 1)$ बनाएँ।', 'Charge ₹$8$ for km 1 and ₹$5$ for remaining $(x - 1)$ km: $y = 8 + 5(x - 1)$.',
    NULL, NULL,
    '**चरण 1 (रैखिक समीकरण निर्माण):**
कुल दूरी $= x$ किमी, कुल किराया $= y$ रुपये।
प्रथम $1$ किमी का किराया $= 8$ रुपये।
शेष दूरी $= (x - 1)$ किमी, जिसका किराया $= 5(x - 1)$ रुपये।
अतः कुल किराया:
$$y = 8 + 5(x - 1) = 8 + 5x - 5 \implies y = 5x + 3$$
(मानक रूप: $5x - y + 3 = 0$)

**चरण 2 (आलेख हेतु 3 बिंदुओं की सारणी):**
- $x = 1 \implies y = 5(1) + 3 = 8 \implies A(1, 8)$
- $x = 2 \implies y = 5(2) + 3 = 13 \implies B(2, 13)$
- $x = 3 \implies y = 5(3) + 3 = 18 \implies C(3, 18)$

**चरण 3 (आलेख निर्माण):**
कार्तीय तल के प्रथम चतुर्थांश में पैमाना ($x$-अक्ष पर $1$ सेमी $= 1$ किमी, $y$-अक्ष पर $1$ सेमी $= 5$ रुपये) लेकर बिंदु $A(1, 8), B(2, 13), C(3, 18)$ आलेखित कर स्केल से मिलाने पर एक सीधी सरल रेखा प्राप्त होती है (जो बढ़ाए जाने पर $y$-अक्ष को $(0, 3)$ पर काटती है)।

**चरण 4 ($10$ किमी यात्रा का कुल किराया):**
समीकरण $y = 5x + 3$ में $x = 10$ रखने पर:
$$y = 5(10) + 3 = 50 + 3 = 53$$
**उत्तर:** $10$ किमी की यात्रा का कुल किराया **₹$53$** होगा।', '**Step 1 (Form Linear Equation):**
Fare for first km $= 8$; remaining distance $= (x - 1)$ km at $5$/km:
$$y = 8 + 5(x - 1) \implies y = 5x + 3 \quad (5x - y + 3 = 0)$$

**Step 2 (3-Point Solution Table):**
$x = 1 \implies (1, 8)$; $x = 2 \implies (2, 13)$; $x = 3 \implies (3, 18)$.

**Step 3 (Graph Description):**
Plot $(1, 8), (2, 13), (3, 18)$ in Quadrant I and join with a straight ruler edge to obtain the line $y = 5x + 3$ (with $y$-intercept $(0, 3)$).

**Step 4 (Fare for $10$ km):**
$$y = 5(10) + 3 = 53$$
**Answer:** Total fare for $10$ km is **₹$53$**.',
    $json$[{"cue_hi":"y = 8 + 5(x − 1) ⇒ y = 5x + 3","cue_en":"y = 8 + 5(x - 1) => y = 5x + 3"},{"cue_hi":"सारणी बिंदु: (1, 8), (2, 13), (3, 18)","cue_en":"Table points: (1, 8), (2, 13), (3, 18)"},{"cue_hi":"प्रथम चतुर्थांश में सरल रेखा आलेख","cue_en":"Straight-line graph in Quadrant I"},{"cue_hi":"x = 10 पर किराया = 5(10) + 3 = ₹53","cue_en":"At x = 10, total fare = Rs 53"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1.5,"criterion_hi":"शेष दूरी (x − 1) लेकर सही समीकरण y = 5x + 3 (5x − y + 3 = 0) बनाना","criterion_en":"Derives exact equation y = 5x + 3 using (x - 1) km"},{"step_no":2,"marks":1.5,"criterion_hi":"तीन सटीक बिंदुओं (1, 8), (2, 13), (3, 18) की सारणी बनाना","criterion_en":"Constructs accurate 3-point table (1, 8), (2, 13), (3, 18)"},{"step_no":3,"marks":1,"criterion_hi":"सरल रेखा आलेख का सही विवरण/निर्माण","criterion_en":"Accurately plots/describes the straight-line graph"},{"step_no":4,"marks":1,"criterion_hi":"x = 10 रखकर कुल किराया ₹53 निकालना","criterion_en":"Computes 10 km fare cleanly as Rs 53"}]$json$::jsonb,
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
-- CHAPTER 5: BSEB-9-MATH-CH5 — Introduction to Euclid's Geometry
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-9-math-ch5',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: यूक्लिड की ज्यामिति का परिचय",
  "title_en": "30-Second Mindmap: Introduction to Euclid's Geometry",
  "read_time_seconds": 30,
  "central_node": {
    "id": "math9-5-root",
    "label_hi": "यूक्लिड की ज्यामिति",
    "label_en": "Euclid's Geometry",
    "subtitle_hi": "परिभाषाएँ, 7 अभिगृहीत व 5 अभिधारणाएँ · भार: 4 अंक",
    "subtitle_en": "Definitions, 7 Axioms & 5 Postulates · 4 Marks"
  },
  "branches": [
    {
      "id": "math9-5-b1",
      "label_hi": "1. परिभाषाएँ व विमाएँ (Dimensions)",
      "label_en": "1. Definitions & Dimensions",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "math9-5-b1a",
          "label_hi": "ठोस (3D) → पृष्ठ (2D) → रेखा (1D) → बिंदु (0D)",
          "label_en": "Solid (3D) -> Surface (2D) -> Line (1D) -> Point (0D)"
        },
        {
          "id": "math9-5-b1b",
          "label_hi": "बिंदु, रेखा व तल को अपरिभाषित पद (Undefined Terms) माना जाता है",
          "label_en": "Point, line, and plane are accepted as undefined terms"
        }
      ]
    },
    {
      "id": "math9-5-b2",
      "label_hi": "2. यूक्लिड के 7 अभिगृहीत (Axioms)",
      "label_en": "2. Euclid's 7 Universal Axioms",
      "color": "#047857",
      "formula_latex": "a = c,\\; b = c \\implies a = b",
      "children": [
        {
          "id": "math9-5-b2a",
          "label_hi": "संपूर्ण गणित में प्रयुक्त स्वतःसिद्ध सत्य (बिना प्रमाण स्वीकार्य)",
          "label_en": "Self-evident truths valid across all branches of mathematics"
        },
        {
          "id": "math9-5-b2b",
          "label_hi": "अभिगृहीत 5 (सबसे प्रसिद्ध): पूर्ण अपने भाग से सदैव बड़ा होता है",
          "label_en": "Axiom 5 (Most Famous): The whole is greater than the part"
        }
      ]
    },
    {
      "id": "math9-5-b3",
      "label_hi": "3. यूक्लिड की 5 अभिधारणाएँ (Postulates)",
      "label_en": "3. Euclid's 5 Geometric Postulates",
      "color": "#B45309",
      "children": [
        {
          "id": "math9-5-b3a",
          "label_hi": "केवल ज्यामिति के लिए विशेष कल्पनाएँ (P1 से P4 अत्यंत सरल)",
          "label_en": "Geometry-specific assumptions (P1 to P4 are direct & simple)"
        },
        {
          "id": "math9-5-b3b",
          "label_hi": "P4: सभी समकोण बराबर | P5: अंतःकोण योग < 180° ⇒ रेखाएँ उसी ओर मिलेंगी",
          "label_en": "P4: All right angles equal | P5: Interior sum < 180 deg => lines meet"
        }
      ]
    },
    {
      "id": "math9-5-b4",
      "label_hi": "4. प्रमेय 5.1 व प्लेफेयर का अभिगृहीत",
      "label_en": "4. Theorem 5.1 & Playfair's Axiom",
      "color": "#B91C1C",
      "children": [
        {
          "id": "math9-5-b4a",
          "label_hi": "प्रमेय 5.1: दो भिन्न रेखाओं में 1 से अधिक उभयनिष्ठ बिंदु नहीं हो सकता",
          "label_en": "Theorem 5.1: Two distinct lines share at most one common point"
        },
        {
          "id": "math9-5-b4b",
          "label_hi": "प्लेफेयर (P5 समतुल्य): रेखा के बाहर बिंदु से ठीक 1 समांतर रेखा खींची जा सकती है",
          "label_en": "Playfair (P5 equivalent): Unique parallel line through an external point"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "math9-5-sec1",
    "order": 1,
    "heading_hi": "1. ज्यामिति की गौरवशाली परंपरा, यूक्लिड की एलीमेंट्स एवं विमाओं की सीढ़ी",
    "heading_en": "1. Heritage of Geometry, Euclid's Elements & The Dimension Ladder",
    "analogy_hi": "ज्यामिति (Geometry) का शाब्दिक अर्थ ही है **Geo (पृथ्वी) + Metrein (मापना)**! प्राचीन भारत के **शुल्बसूत्रों (800–500 ई.पू.)** में यज्ञ वेदियों के निर्माण और **श्रीयंत्र** में $9$ समद्विबाहु त्रिभुजों के अद्भुत ज्यामितीय प्रयोग मिलते हैं। बाद में मिस्र के अलेक्ज़ेंड्रिया में शिक्षक **यूक्लिड (300 ई.पू.)** ने संपूर्ण ज्यामिति को $13$ पुस्तकों की प्रसिद्ध श्रृंखला **\"एलीमेंट्स (Elements)\"** में व्यवस्थित कर दिया!",
    "analogy_en": "Geometry literally means **Geo (Earth) + Metrein (to measure)**! Ancient Indian **Sulbasutras (800–500 BCE)** used precise geometric rules for altars and the **Sriyantra** ($9$ interwoven isosceles triangles), while **Euclid (300 BCE)** systematized all geometry into the 13-book masterpiece **Elements**!",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "यूक्लिड की विमा सीढ़ी: ठोस (3D) से बिंदु (0D) तक का सफर",
      "title_en": "Euclid's Dimension Ladder: Solid (3D) to Point (0D)",
      "caption_hi": "ठोस की परिसीमा पृष्ठ (2D), पृष्ठ की परिसीमा रेखा (1D), और रेखा के सिरे बिंदु (0D) होते हैं — हर चरण में 1 विमा घटती है!",
      "caption_en": "Solid boundary is Surface (2D), Surface boundary is Line (1D), Line ends are Points (0D) — losing 1 dimension each step!",
      "viewBox": "0 0 640 220",
      "elements": [
        {
          "kind": "rect",
          "x": 20,
          "y": 40,
          "width": 125,
          "height": 120,
          "rx": 10,
          "fill": "#EFF6FF",
          "stroke": "#1E3A8A",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 82,
          "y": 74,
          "text_hi": "ठोस (Solid)",
          "text_en": "Solid",
          "fill": "#1E3A8A",
          "fontSize": 14,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 82,
          "y": 104,
          "text_hi": "3 विमाएँ (3D)",
          "text_en": "3 Dimensions",
          "fill": "#0F172A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 82,
          "y": 132,
          "text_hi": "लंबाई, चौड़ाई, ऊँचाई",
          "text_en": "L, B, H",
          "fill": "#475569",
          "fontSize": 11,
          "anchor": "middle",
          "bold": false
        },
        {
          "kind": "arrow",
          "x1": 148,
          "y1": 100,
          "x2": 174,
          "y2": 100,
          "stroke": "#D97706",
          "strokeWidth": 2.4
        },
        {
          "kind": "rect",
          "x": 178,
          "y": 40,
          "width": 125,
          "height": 120,
          "rx": 10,
          "fill": "#ECFDF5",
          "stroke": "#059669",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 240,
          "y": 74,
          "text_hi": "पृष्ठ (Surface)",
          "text_en": "Surface",
          "fill": "#047857",
          "fontSize": 14,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 240,
          "y": 104,
          "text_hi": "2 विमाएँ (2D)",
          "text_en": "2 Dimensions",
          "fill": "#0F172A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 240,
          "y": 132,
          "text_hi": "केवल लंबाई व चौड़ाई",
          "text_en": "Length & Breadth",
          "fill": "#475569",
          "fontSize": 11,
          "anchor": "middle",
          "bold": false
        },
        {
          "kind": "arrow",
          "x1": 306,
          "y1": 100,
          "x2": 332,
          "y2": 100,
          "stroke": "#D97706",
          "strokeWidth": 2.4
        },
        {
          "kind": "rect",
          "x": 336,
          "y": 40,
          "width": 125,
          "height": 120,
          "rx": 10,
          "fill": "#FFFBEB",
          "stroke": "#D97706",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 398,
          "y": 74,
          "text_hi": "रेखा (Line)",
          "text_en": "Line",
          "fill": "#B45309",
          "fontSize": 14,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 398,
          "y": 104,
          "text_hi": "1 विमा (1D)",
          "text_en": "1 Dimension",
          "fill": "#0F172A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 398,
          "y": 132,
          "text_hi": "चौड़ाई रहित लंबाई",
          "text_en": "Breadthless length",
          "fill": "#475569",
          "fontSize": 11,
          "anchor": "middle",
          "bold": false
        },
        {
          "kind": "arrow",
          "x1": 464,
          "y1": 100,
          "x2": 490,
          "y2": 100,
          "stroke": "#D97706",
          "strokeWidth": 2.4
        },
        {
          "kind": "rect",
          "x": 494,
          "y": 40,
          "width": 125,
          "height": 120,
          "rx": 10,
          "fill": "#FEF2F2",
          "stroke": "#DC2626",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 556,
          "y": 74,
          "text_hi": "बिंदु (Point)",
          "text_en": "Point",
          "fill": "#B91C1C",
          "fontSize": 14,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 556,
          "y": 104,
          "text_hi": "0 विमा (0D)",
          "text_en": "0 Dimensions",
          "fill": "#0F172A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 556,
          "y": 132,
          "text_hi": "जिसका कोई भाग नहीं",
          "text_en": "No part at all",
          "fill": "#475569",
          "fontSize": 11,
          "anchor": "middle",
          "bold": false
        },
        {
          "kind": "label",
          "x": 320,
          "y": 196,
          "text_hi": "याद रखें: परिसीमा (Boundary) हमेशा 1 विमा कम होती है!",
          "text_en": "Remember: Each boundary reduces dimension by 1!",
          "fill": "#1E3A8A",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        }
      ]
    },
    "concept_md_hi": "### यूक्लिड की 7 प्रमुख परिभाषाएँ (Book 1 of Elements)\n1. **बिंदु (Point):** वह है जिसका कोई भाग नहीं होता (विमा $= 0$)।\n2. **रेखा (Line):** चौड़ाई रहित लंबाई होती है (विमा $= 1$)।\n3. एक रेखा के सिरे (Ends) **बिंदु** होते हैं।\n4. **सीधी रेखा (Straight Line):** ऐसी रेखा जो स्वयं पर बिंदुओं के साथ सपाट रूप से स्थित होती है।\n5. **पृष्ठ (Surface):** वह है जिसकी केवल लंबाई और चौड़ाई होती है (विमा $= 2$)।\n6. पृष्ठ के किनारे (Edges) **रेखाएँ** होती हैं।\n7. **समतल पृष्ठ (Plane Surface):** ऐसा पृष्ठ जो स्वयं पर सीधी रेखाओं के साथ सपाट रूप से स्थित होता है।\n\n### आधुनिक गणित में अपरिभाषित पद (Undefined Terms)\nयूक्लिड की परिभाषाओं में \"भाग\", \"चौड़ाई\", \"लंबाई\" जैसे शब्द आए जिन्हें परिभाषित करने में अनंत श्रृंखला बन जाती है — इसलिए आधुनिक गणितज्ञ **बिंदु (Point), रेखा (Line) और तल (Plane)** को **अपरिभाषित पद** मान लेते हैं!",
    "concept_md_en": "### Euclid's 7 Key Definitions (Book 1 of Elements)\n1. A **point** is that which has no part ($0$D).\n2. A **line** is breadthless length ($1$D); its ends are **points**.\n3. A **surface** has length and breadth only ($2$D); its edges are **lines**.\n4. A **solid** has $3$ dimensions ($3$D); its boundaries are **surfaces**.\n- In modern geometry, **point, line, and plane** are taken as **undefined terms** to avoid circular definitions.",
    "exam_tip_hi": "OMR में हर साल पूछा जाता है: ठोस की विमाएँ $= 3$, पृष्ठ की $= 2$, रेखा की $= 1$, बिंदु की $= 0$, तथा यूक्लिड की \"एलीमेंट्स\" में कुल **$13$ अध्याय (पुस्तकें)** हैं!",
    "exam_tip_en": "High-yield OMR facts: Dimensions — Solid $= 3$, Surface $= 2$, Line $= 1$, Point $= 0$; Euclid's *Elements* has **$13$ books**!",
    "glossary_terms": [
      {
        "term_hi": "अपरिभाषित पद (Undefined Terms)",
        "term_en": "Undefined Terms",
        "pronunciation_hi": "अ-प-रि-भा-षित पद",
        "definition_hi": "ज्यामिति के मूलभूत पद (बिंदु, रेखा, तल) जिन्हें बिना औपचारिक परिभाषा के सहज रूप से स्वीकार किया जाता है।",
        "definition_en": "Foundational geometric primitives (point, line, plane) accepted intuitively without formal definition."
      },
      {
        "term_hi": "श्रीयंत्र (Sriyantra)",
        "term_en": "Sriyantra",
        "pronunciation_hi": "श्री-यंत्र",
        "definition_hi": "अथर्ववेद में वर्णित प्राचीन भारतीय ज्यामितीय आकृति जिसमें $9$ समद्विबाहु त्रिभुज अंतर्ग्रथित होकर $43$ उप-त्रिभुज बनाते हैं।",
        "definition_en": "Ancient Indian geometric figure from the Atharvaveda made of $9$ interwoven isosceles triangles forming $43$ subsidiary triangles."
      }
    ],
    "quick_check": {
      "q_hi": "ठोस (Solid) की परिसीमाएँ क्या कहलाती हैं और उनकी कितनी विमाएँ होती हैं?",
      "q_en": "What are the boundaries of a solid called, and how many dimensions do they have?",
      "answer_hi": "ठोस की परिसीमाएँ **पृष्ठ (Surfaces)** कहलाती हैं और इनकी **$2$ विमाएँ** होती हैं।",
      "answer_en": "Boundaries of solids are **surfaces**, which have **$2$ dimensions**."
    }
  },
  {
    "id": "math9-5-sec2",
    "order": 2,
    "heading_hi": "2. यूक्लिड के 7 अभिगृहीत (Axioms) — संपूर्ण गणित के स्वतःसिद्ध सत्य",
    "heading_en": "2. Euclid's 7 Universal Axioms — Self-Evident Truths of Mathematics",
    "analogy_hi": "यदि बिहार का कोई आम का बाग $2$ बीघे का है और आप उसमें से आधा बीघा हिस्सा लें, तो क्या पूरा बाग उस आधे हिस्से से बड़ा होगा? बिल्कुल! इसे सिद्ध करने की ज़रूरत ही नहीं — यही यूक्लिड का **अभिगृहीत 5 (\"पूर्ण अपने भाग से बड़ा होता है\")** है! ऐसे सर्वमान्य सत्य जो पूरे गणित में बिना प्रमाण स्वीकार किए जाते हैं, **अभिगृहीत (Axioms)** कहलाते हैं।",
    "analogy_en": "Does a whole mango orchard obviously exceed one corner plot inside it? Yes — it needs no proof! Universal self-evident truths used throughout all of mathematics (not just geometry) are **Euclid's Axioms**!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "यूक्लिड के सभी 7 अभिगृहीत (Axioms) एवं उनके बीजीय उदाहरण",
      "title_en": "All 7 of Euclid's Axioms with Algebraic Examples",
      "headers_hi": [
        "क्र.",
        "यूक्लिड का अभिगृहीत (Axiom)",
        "सरल बीजीय अर्थ"
      ],
      "headers_en": [
        "No.",
        "Euclid's Axiom",
        "Simple Algebraic Form"
      ],
      "rows": [
        {
          "cells_hi": [
            "1",
            "वे वस्तुएँ जो एक ही वस्तु के बराबर हों, एक-दूसरे के बराबर होती हैं",
            "यदि a = c और b = c ⇒ a = b"
          ],
          "cells_en": [
            "1",
            "Things equal to the same thing are equal to one another",
            "If a = c and b = c => a = b"
          ]
        },
        {
          "cells_hi": [
            "2",
            "यदि बराबरों को बराबरों में जोड़ा जाए, तो पूर्ण भी बराबर होते हैं",
            "यदि a = b ⇒ a + c = b + c"
          ],
          "cells_en": [
            "2",
            "If equals are added to equals, the wholes are equal",
            "If a = b => a + c = b + c"
          ]
        },
        {
          "cells_hi": [
            "3",
            "यदि बराबरों को बराबरों में से घटाया जाए, तो शेषफल भी बराबर होते हैं",
            "यदि a = b ⇒ a − c = b − c"
          ],
          "cells_en": [
            "3",
            "If equals are subtracted from equals, remainders are equal",
            "If a = b => a - c = b - c"
          ]
        },
        {
          "cells_hi": [
            "4",
            "वे वस्तुएँ जो परस्पर संपाती (Coincide) हों, एक-दूसरे के बराबर होती हैं",
            "यदि AB + BC पूरा AC ढँके ⇒ AB + BC = AC"
          ],
          "cells_en": [
            "4",
            "Things which coincide with one another are equal",
            "If AB + BC covers AC => AB + BC = AC"
          ]
        },
        {
          "cells_hi": [
            "5",
            "पूर्ण (Whole) अपने भाग (Part) से सदैव बड़ा होता है",
            "यदि a + b = c (b > 0) ⇒ c > a"
          ],
          "cells_en": [
            "5",
            "The whole is greater than the part",
            "If a + b = c (b > 0) => c > a"
          ]
        },
        {
          "cells_hi": [
            "6",
            "एक ही वस्तुओं के दुगुने (Doubles) परस्पर बराबर होते हैं",
            "यदि a = b ⇒ 2a = 2b"
          ],
          "cells_en": [
            "6",
            "Things which are double of the same things are equal",
            "If a = b => 2a = 2b"
          ]
        },
        {
          "cells_hi": [
            "7",
            "एक ही वस्तुओं के आधे (Halves) परस्पर बराबर होते हैं",
            "यदि a = b ⇒ a/2 = b/2"
          ],
          "cells_en": [
            "7",
            "Things which are halves of the same things are equal",
            "If a = b => a/2 = b/2"
          ]
        }
      ]
    },
    "concept_md_hi": "### अभिगृहीत (Axioms) बनाम अभिधारणाएँ (Postulates) — मुख्य अंतर\n- **अभिगृहीत (Axioms):** वे स्वतःसिद्ध कल्पनाएँ जो **संपूर्ण गणित** (अंकगणित, बीजगणित, ज्यामिति सभी) में निरंतर उपयोग होती हैं (जैसे $x - 5 = 10$ में दोनों ओर $+5$ जोड़ना = अभिगृहीत 2!)।\n- **अभिधारणाएँ (Postulates):** वे कल्पनाएँ जो **विशेष रूप से केवल ज्यामिति** से संबंधित हैं (बिंदु, रेखा, वृत्त, समकोण, समांतर रेखाएँ)।\n- **प्रमेय (Theorem):** ऐसा कथन जिसे परिभाषाओं, अभिगृहीतों और अभिधारणाओं का उपयोग करके **तर्क द्वारा सिद्ध** किया जाता है।",
    "concept_md_en": "### Axioms vs Postulates vs Theorems\n- **Axioms:** Common notions used throughout ALL branches of mathematics.\n- **Postulates:** Assumptions specific specifically to **geometry**.\n- **Theorems:** Statements **proved** logically using definitions, axioms, postulates, and previously proved theorems.",
    "exam_tip_hi": "NCERT Ex 5.1 Q7: \"अभिगृहीत 5 (पूर्ण अपने भाग से बड़ा होता है) को सर्वव्यापी सत्य क्यों माना जाता है?\" उत्तर: क्योंकि यह केवल ज्यामिति ही नहीं बल्कि विश्व की हर मापनीय वस्तु (संख्या, क्षेत्रफल, समय, भार) पर बिना अपवाद सत्य है!",
    "exam_tip_en": "NCERT Ex 5.1 Q7: Axiom 5 (\"whole > part\") is a universal truth because it holds unconditionally across numbers, areas, masses, and every branch of math and daily life!",
    "glossary_terms": [
      {
        "term_hi": "अभिगृहीत (Axiom)",
        "term_en": "Axiom (Common Notion)",
        "pronunciation_hi": "अ-भि-गृ-हीत",
        "definition_hi": "संपूर्ण गणित में बिना प्रमाण स्वीकार किया जाने वाला स्वतःसिद्ध सत्य कथन।",
        "definition_en": "A self-evident universal mathematical assumption accepted without proof across all branches of math."
      },
      {
        "term_hi": "संपाती (Coincide)",
        "term_en": "Coincide",
        "pronunciation_hi": "सं-पा-ती",
        "definition_hi": "दो आकृतियों या रेखाखंडों का एक-दूसरे को ठीक पूरी तरह ढँक लेना (अभिगृहीत 4 से वे बराबर होते हैं)।",
        "definition_en": "When two figures or segments overlap each other completely; by Axiom 4 they are equal."
      }
    ],
    "quick_check": {
      "q_hi": "समीकरण $x - 15 = 25$ हल करते समय दोनों पक्षों में $15$ जोड़ने पर यूक्लिड का कौन-सा अभिगृहीत लागू होता है?",
      "q_en": "Which Euclid axiom is used when adding $15$ to both sides of $x - 15 = 25$?",
      "answer_hi": "**अभिगृहीत 2** (यदि बराबरों को बराबरों में जोड़ा जाए, तो पूर्ण भी बराबर होते हैं)।",
      "answer_en": "**Axiom 2** (If equals are added to equals, the wholes are equal)."
    }
  },
  {
    "id": "math9-5-sec3",
    "order": 3,
    "heading_hi": "3. यूक्लिड की पाँचों अभिधारणाएँ (Postulates 1–5) — पाँचवीं अभिधारणा का रहस्य",
    "heading_en": "3. Euclid's Five Geometric Postulates — The Famous Fifth Postulate",
    "analogy_hi": "पहली चार अभिधारणाएँ तो इतनी सरल हैं कि हर बच्चा तुरंत मान लेगा (दो बिंदुओं से एक रेखा, रेखा को अनंत तक बढ़ाना, किसी भी केंद्र व त्रिज्या से वृत्त, सभी समकोण बराबर)। पर **पाँचवीं अभिधारणा** इतनी गहरी थी कि गणितज्ञ $2000$ वर्षों तक इसे अन्य चार से सिद्ध करने में लगे रहे — और इसी खोज से आगे चलकर **अयूक्लिडीय ज्यामिति (Non-Euclidean Geometry)** का जन्म हुआ!",
    "analogy_en": "Euclid's first four postulates are crystal clear, while **Postulate 5** sparked a 2,000-year quest by mathematicians to prove it from the first four — eventually giving birth to modern **Non-Euclidean Geometry**!",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "यूक्लिड की पाँचवीं अभिधारणा (Postulate 5): ∠1 + ∠2 < 180° ⇒ रेखाएँ उसी ओर मिलेंगी",
      "title_en": "Euclid's Fifth Postulate: ∠1 + ∠2 < 180° => Lines Meet on That Side",
      "caption_hi": "तिर्यक रेखा PQ के दाईं ओर बने अंतःकोण ∠1 + ∠2 < 180° हैं, अतः रेखाएँ AB और CD आगे बढ़ाने पर दाईं ओर बिंदु M पर मिलेंगी!",
      "caption_en": "Since interior angles ∠1 + ∠2 < 180° on the right of transversal PQ, lines AB and CD intersect at M on the right!",
      "viewBox": "0 0 640 245",
      "elements": [
        {
          "kind": "line",
          "x1": 60,
          "y1": 62,
          "x2": 530,
          "y2": 122,
          "stroke": "#1E3A8A",
          "strokeWidth": 2.5
        },
        {
          "kind": "line",
          "x1": 60,
          "y1": 186,
          "x2": 530,
          "y2": 122,
          "stroke": "#059669",
          "strokeWidth": 2.5
        },
        {
          "kind": "line",
          "x1": 215,
          "y1": 25,
          "x2": 185,
          "y2": 220,
          "stroke": "#DC2626",
          "strokeWidth": 2.2
        },
        {
          "kind": "circle",
          "cx": 530,
          "cy": 122,
          "r": 5,
          "fill": "#DC2626",
          "stroke": "#FFFFFF",
          "strokeWidth": 1.5
        },
        {
          "kind": "label",
          "x": 545,
          "y": 127,
          "text_hi": "मिलन बिंदु M",
          "text_en": "Meeting Point M",
          "fill": "#B91C1C",
          "fontSize": 13,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "label",
          "x": 74,
          "y": 52,
          "text_hi": "A",
          "text_en": "A",
          "fill": "#1E3A8A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 430,
          "y": 98,
          "text_hi": "B",
          "text_en": "B",
          "fill": "#1E3A8A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 74,
          "y": 204,
          "text_hi": "C",
          "text_en": "C",
          "fill": "#047857",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 430,
          "y": 156,
          "text_hi": "D",
          "text_en": "D",
          "fill": "#047857",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 222,
          "y": 34,
          "text_hi": "P",
          "text_en": "P",
          "fill": "#B91C1C",
          "fontSize": 13,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "label",
          "x": 192,
          "y": 222,
          "text_hi": "Q",
          "text_en": "Q",
          "fill": "#B91C1C",
          "fontSize": 13,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "label",
          "x": 238,
          "y": 102,
          "text_hi": "∠1",
          "text_en": "∠1",
          "fill": "#1E3A8A",
          "fontSize": 14,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 228,
          "y": 154,
          "text_hi": "∠2",
          "text_en": "∠2",
          "fill": "#047857",
          "fontSize": 14,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "rect",
          "x": 255,
          "y": 186,
          "width": 350,
          "height": 42,
          "rx": 8,
          "fill": "#FFFBEB",
          "stroke": "#D97706",
          "strokeWidth": 1.8
        },
        {
          "kind": "label",
          "x": 430,
          "y": 212,
          "text_hi": "∠1 + ∠2 < 180° ⇒ AB और CD दाईं ओर M पर प्रतिच्छेद करती हैं!",
          "text_en": "∠1 + ∠2 < 180° => AB and CD intersect at M on the right!",
          "fill": "#B45309",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        }
      ]
    },
    "concept_md_hi": "### यूक्लिड की पाँचों अभिधारणाएँ (Postulates 1–5)\n1. **अभिधारणा 1:** एक बिंदु से एक अन्य बिंदु तक एक सीधी रेखा खींची जा सकती है। (अभिगृहीत 5.1: दिए हुए दो भिन्न बिंदुओं से होकर एक **अद्वितीय** रेखा खींची जा सकती है।)\n2. **अभिधारणा 2:** एक सांत रेखा (रेखाखंड) को अनिश्चित रूप से बढ़ाया जा सकता है।\n3. **अभिधारणा 3:** किसी को केंद्र मानकर और किसी त्रिज्या से एक वृत्त खींचा जा सकता है।\n4. **अभिधारणा 4:** सभी समकोण एक-दूसरे के बराबर होते हैं (सभी $90^\\circ$ हैं)।\n5. **अभिधारणा 5 (समांतर अभिधारणा):** यदि एक सीधी रेखा दो सीधी रेखाओं पर गिरकर अपने एक ही ओर दो अंतःकोण इस प्रकार बनाए कि इन दोनों कोणों का योग मिलकर दो समकोणों ($180^\\circ$) से कम हो, तो वे दोनों सीधी रेखाएँ अनिश्चित रूप से बढ़ाए जाने पर उसी ओर मिलती हैं जिस ओर यह योग दो समकोणों से कम होता है।",
    "concept_md_en": "### Euclid's Five Postulates\n1. **Postulate 1:** A straight line may be drawn from any one point to any other point (Axiom 5.1: **unique** line through 2 distinct points).\n2. **Postulate 2:** A terminated line can be produced indefinitely.\n3. **Postulate 3:** A circle can be drawn with any centre and any radius.\n4. **Postulate 4:** All right angles are equal to one another.\n5. **Postulate 5:** If a straight line falling on two straight lines makes interior angles on the same side summing to less than two right angles ($< 180^\\circ$), the two lines produced indefinitely meet on that side.",
    "exam_tip_hi": "पाँचवीं अभिधारणा का सीधा निष्कर्ष (Ex 5.2 Q2): यदि दोनों अंतःकोणों का योग **ठीक $180^\\circ$** हो, तो रेखाएँ न दाईं ओर मिलेंगी न बाईं ओर — अर्थात् वे **समांतर रेखाएँ** होंगी!",
    "exam_tip_en": "Direct corollary of Postulate 5 (Ex 5.2 Q2): If $\\angle 1 + \\angle 2 = 180^\\circ$, the lines meet on NEITHER side — proving the existence of **parallel lines**!",
    "glossary_terms": [
      {
        "term_hi": "अभिधारणा (Postulate)",
        "term_en": "Postulate",
        "pronunciation_hi": "अ-भि-धा-र-णा",
        "definition_hi": "विशेष रूप से ज्यामिति में बिना प्रमाण स्वीकार किया जाने वाला आधारभूत कथन।",
        "definition_en": "A foundational assumption accepted without proof specifically within geometry."
      },
      {
        "term_hi": "सांत रेखा (Terminated Line)",
        "term_en": "Terminated Line (Line Segment)",
        "pronunciation_hi": "सांत रे-खा",
        "definition_hi": "यूक्लिड के शब्दों में आज का \"रेखाखंड (Line Segment)\" जिसके दो निश्चित अंत बिंदु होते हैं।",
        "definition_en": "Euclid's term for what we today call a line segment with two fixed endpoints."
      }
    ],
    "quick_check": {
      "q_hi": "दो भिन्न बिंदुओं से होकर कितनी सीधी रेखाएँ खींची जा सकती हैं?",
      "q_en": "How many distinct straight lines can pass through two distinct points?",
      "answer_hi": "ठीक **एक अद्वितीय रेखा** (अभिगृहीत 5.1)।",
      "answer_en": "Exactly **one unique straight line** (Axiom 5.1)."
    }
  },
  {
    "id": "math9-5-sec4",
    "order": 4,
    "heading_hi": "4. प्रमेय 5.1, प्लेफेयर का अभिगृहीत एवं यूक्लिडीय प्रमाण विधि",
    "heading_en": "4. Theorem 5.1, Playfair's Axiom & Deductive Proof Technique",
    "analogy_hi": "दो सीधी पटरियाँ यदि एक बार किसी जंक्शन $P$ पर काटती हैं, तो क्या वे आगे जाकर दोबारा $Q$ पर भी काट सकती हैं? नहीं — क्योंकि यदि वे $P$ और $Q$ दोनों पर काटतीं, तो $P$ और $Q$ से होकर **दो अलग सीधी रेखाएँ** गुजर जातीं, जो अभिगृहीत 5.1 (दो बिंदुओं से केवल एक अद्वितीय रेखा) का सीधा उल्लंघन है! यही **प्रमेय 5.1 का विरोधाभास प्रमाण** है!",
    "analogy_en": "Can two distinct straight lines cross at TWO points $P$ and $Q$? Never — otherwise TWO distinct lines would pass through $P$ and $Q$, contradicting Axiom 5.1 (only ONE unique line through two points)! That clean contradiction proves **Theorem 5.1**!",
    "visual_diagram": {
      "type": "FORMULA_CARD",
      "title_hi": "अध्याय 5 के 4 प्रमुख प्रमेय व बीजीय ज्यामिति सूत्र",
      "title_en": "4 Key Theorems & Algebraic-Geometry Proofs of Chapter 5",
      "formulas": [
        {
          "latex": "A - C - B,\\; AC = BC \\implies AC = \\frac{1}{2}AB",
          "meaning_hi": "मध्यबिंदु संबंध (अभिगृहीत 2 व 4 द्वारा सिद्ध)",
          "meaning_en": "Midpoint relation (proved via Axioms 2 & 4)",
          "example_hi": "AC + AC = AB ⇒ 2AC = AB ⇒ AC = (1/2)AB",
          "example_en": "AC + AC = AB => 2AC = AB => AC = (1/2)AB"
        },
        {
          "latex": "A - B - C - D,\\; AC = BD \\implies AB = CD",
          "meaning_hi": "दोनों पक्षों से BC घटाने पर (अभिगृहीत 3)",
          "meaning_en": "Subtracting common segment BC (Axiom 3)",
          "example_hi": "AC - BC = BD - BC ⇒ AB = CD",
          "example_en": "AC - BC = BD - BC => AB = CD"
        },
        {
          "latex": "l \\neq m \\implies |l \\cap m| \\le 1",
          "meaning_hi": "प्रमेय 5.1: दो भिन्न रेखाओं में अधिकतम 1 उभयनिष्ठ बिंदु",
          "meaning_en": "Theorem 5.1: Two distinct lines intersect in at most 1 point",
          "example_hi": "या तो समांतर (0 बिंदु) या प्रतिच्छेदी (1 बिंदु)",
          "example_en": "Either parallel (0 points) or intersecting (1 point)"
        }
      ]
    },
    "concept_md_hi": "### पाँचवीं अभिधारणा का समतुल्य रूपांतरण — प्लेफेयर का अभिगृहीत (1729)\nस्कॉटिश गणितज्ञ **जॉन प्लेफेयर** ने यूक्लिड की पाँचवीं अभिधारणा को अत्यंत सरल रूप में व्यक्त किया:\n- *\"प्रत्येक रेखा $l$ और उस पर न स्थित प्रत्येक बिंदु $P$ के लिए, एक अद्वितीय रेखा $m$ ऐसी होती है जो $P$ से होकर जाती है और $l$ के समांतर है।\"*\n- समतुल्य कथन: **\"दो भिन्न प्रतिच्छेदी रेखाएँ एक ही रेखा के समांतर नहीं हो सकतीं।\"**\n\n### महत्वपूर्ण प्रमाण (NCERT Ex 5.1 Q6): यदि $AC = BD$, तो सिद्ध करें $AB = CD$\n- आकृति में बिंदु क्रम से $A, B, C, D$ एक रेखा पर हैं, अतः $AC = AB + BC$ तथा $BD = BC + CD$।\n- दिया है $AC = BD \\implies AB + BC = BC + CD$।\n- यूक्लिड के **अभिगृहीत 3** (बराबरों में से बराबर घटाना) से दोनों ओर $BC$ घटाने पर: **$AB = CD$** (इति सिद्धम्)!",
    "concept_md_en": "### Equivalent Version of Postulate 5 — Playfair's Axiom (1729)\n*For every line $l$ and every point $P$ not lying on $l$, there exists a unique line $m$ passing through $P$ and parallel to $l$.*\n- Equivalently: **Two distinct intersecting lines cannot both be parallel to the same line.**\n\n### Worked Proof (Ex 5.1 Q6): Given $AC = BD$, prove $AB = CD$\n$AB + BC = AC = BD = BC + CD$. Subtracting $BC$ from both sides by **Axiom 3** yields **$AB = CD$**!",
    "exam_tip_hi": "ज्यामितीय प्रमाण में हर चरण के सामने कोष्ठक में **यूक्लिड के अभिगृहीत की संख्या व कथन** अवश्य लिखें — तभी पूरे अंक मिलते हैं!",
    "exam_tip_en": "In Euclid proofs, always cite the exact **Axiom number and statement** beside each step for full marks!",
    "glossary_terms": [
      {
        "term_hi": "प्लेफेयर का अभिगृहीत",
        "term_en": "Playfair's Axiom",
        "pronunciation_hi": "प्ले-फे-यर का अ-भि-गृ-हीत",
        "definition_hi": "पाँचवीं अभिधारणा का समतुल्य कथन: रेखा के बाहर स्थित बिंदु से उस रेखा के समांतर केवल एक अद्वितीय रेखा खींची जा सकती है।",
        "definition_en": "Equivalent form of Postulate 5: through a point outside a line, exactly one parallel line can be drawn."
      },
      {
        "term_hi": "संगत निकाय (Consistent System)",
        "term_en": "Consistent System of Axioms",
        "pronunciation_hi": "सं-गत नि-काय",
        "definition_hi": "अभिगृहीतों का ऐसा समूह जिससे किसी भी एक अभिगृहीत का विरोधाभासी कथन निगमित न किया जा सके।",
        "definition_en": "A set of axioms from which it is impossible to deduce a contradiction to any axiom or proved statement."
      }
    ],
    "quick_check": {
      "q_hi": "एक रेखाखंड $AB$ के कितने मध्यबिंदु (Midpoints) होते हैं?",
      "q_en": "How many midpoints does a line segment $AB$ have?",
      "answer_hi": "ठीक **एक अद्वितीय मध्यबिंदु** (अभिगृहीत 7: एक ही वस्तु के आधे परस्पर बराबर होते हैं, अतः $AC = AD \\implies C$ और $D$ संपाती हैं)।",
      "answer_en": "Exactly **one unique midpoint** (by Axiom 7, halves of $AB$ are equal, so two midpoints must coincide)."
    }
  },
  {
    "id": "math9-5-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (NCERT/SCERT बिहार) के संपूर्ण अभ्यास हल एवं मुख्य उदाहरण (Ex 5.1–5.2)",
    "heading_en": "5. Complete NCERT / SCERT Bihar Textbook Exercises & Solved Examples (Ex 5.1–5.2)",
    "analogy_hi": "अध्याय 5 की दोनों प्रश्नावलियों (Ex 5.1 व Ex 5.2) के सभी सत्य/असत्य, परिभाषाएँ और प्रमाण नीचे एक साथ सारणीबद्ध हैं!",
    "analogy_en": "Every True/False statement, definition, and proof from NCERT/SCERT Exercises 5.1 & 5.2 is solved concisely below!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "NCERT/SCERT प्रश्नावली 5.1 एवं 5.2 — संपूर्ण अभ्यास हल कुंजी",
      "title_en": "NCERT/SCERT Exercises 5.1 & 5.2 — Complete Solution Key",
      "headers_hi": [
        "प्रश्नावली",
        "पाठ्यपुस्तक प्रश्न",
        "सत्य/असत्य या नियम",
        "सटीक कारण / हल"
      ],
      "headers_en": [
        "Exercise",
        "Textbook Problem",
        "True/False or Rule",
        "Exact Reason / Solution"
      ],
      "rows": [
        {
          "cells_hi": [
            "Ex 5.1 Q1(i)",
            "एक बिंदु से होकर केवल एक रेखा खींची जा सकती है",
            "असत्य (False)",
            "एक बिंदु से होकर अनंत रेखाएँ खींची जा सकती हैं"
          ],
          "cells_en": [
            "Ex 5.1 Q1(i)",
            "Only one line can pass through a single point",
            "False",
            "Infinitely many lines pass through one point"
          ]
        },
        {
          "cells_hi": [
            "Ex 5.1 Q1(ii)",
            "दो भिन्न बिंदुओं से होकर अनंत रेखाएँ गुजरती हैं",
            "असत्य (False)",
            "दो भिन्न बिंदुओं से ठीक एक अद्वितीय रेखा गुजरती है"
          ],
          "cells_en": [
            "Ex 5.1 Q1(ii)",
            "Infinite lines pass through two distinct points",
            "False",
            "Exactly one unique line passes through two points"
          ]
        },
        {
          "cells_hi": [
            "Ex 5.1 Q1(iii-v)",
            "सांत रेखा बढ़ाना; बराबर वृत्तों की त्रिज्याएँ; AB=PQ=XY",
            "तीनों सत्य (True)",
            "क्रमशः P2, अभिगृहीत 4 (संपाती) और अभिगृहीत 1 से"
          ],
          "cells_en": [
            "Ex 5.1 Q1(iii-v)",
            "Terminated line extended; equal circles; AB=PQ=XY",
            "All 3 True",
            "By Postulate 2, Axiom 4 (coincide), and Axiom 1"
          ]
        },
        {
          "cells_hi": [
            "Ex 5.1 Q4",
            "यदि C, A व B के बीच है और AC = BC, सिद्ध करें AC = (1/2)AB",
            "अभिगृहीत 2 व 4",
            "AC + AC = AC + BC = AB ⇒ 2AC = AB ⇒ AC = (1/2)AB"
          ],
          "cells_en": [
            "Ex 5.1 Q4",
            "C between A, B with AC = BC; prove AC = (1/2)AB",
            "Axioms 2 & 4",
            "AC + AC = AC + BC = AB => 2AC = AB => AC = (1/2)AB"
          ]
        },
        {
          "cells_hi": [
            "Ex 5.1 Q5",
            "सिद्ध करें रेखाखंड AB का एक और केवल एक मध्यबिंदु है",
            "विरोधाभास + अभिगृहीत 7",
            "दो मध्यबिंदु C, D मानने पर AC = AD = (1/2)AB ⇒ C, D संपाती"
          ],
          "cells_en": [
            "Ex 5.1 Q5",
            "Prove every line segment has a unique midpoint",
            "Contradiction + Axiom 7",
            "Two midpoints C, D give AC = AD = (1/2)AB => C = D"
          ]
        },
        {
          "cells_hi": [
            "Ex 5.1 Q6",
            "यदि AC = BD तो सिद्ध करें AB = CD",
            "अभिगृहीत 3 (घटाव)",
            "AC − BC = BD − BC ⇒ AB = CD"
          ],
          "cells_en": [
            "Ex 5.1 Q6",
            "If AC = BD, prove AB = CD",
            "Axiom 3 (subtraction)",
            "AC - BC = BD - BC => AB = CD"
          ]
        },
        {
          "cells_hi": [
            "Ex 5.2 Q1–Q2",
            "पाँचवीं अभिधारणा का सरल रूप व समांतर रेखाओं का अस्तित्व",
            "प्लेफेयर अभिगृहीत",
            "यदि अंतःकोण योग = 180° तो रेखाएँ कहीं नहीं मिलतीं (समांतर)"
          ],
          "cells_en": [
            "Ex 5.2 Q1-Q2",
            "Simpler form of Postulate 5 & parallel lines existence",
            "Playfair's Axiom",
            "If interior angles sum = 180 deg, lines never meet (parallel)"
          ]
        }
      ]
    },
    "concept_md_hi": "### Ex 5.1 Q2 की 5 मानक परिभाषाएँ\n1. **समांतर रेखाएँ (Parallel Lines):** एक ही तल में स्थित वे रेखाएँ जो बढ़ाए जाने पर कहीं प्रतिच्छेद न करें।\n2. **लंब रेखाएँ (Perpendicular Lines):** वे दो रेखाएँ जो एक-दूसरे को समकोण ($90^\\circ$) पर काटें।\n3. **रेखाखंड (Line Segment):** एक रेखा का वह भाग जिसके दो निश्चित अंत बिंदु हों।\n4. **वृत्त की त्रिज्या (Radius):** वृत्त के केंद्र से परिधि के किसी भी बिंदु की निश्चित दूरी।\n5. **वर्ग (Square):** ऐसा चतुर्भुज जिसकी चारों भुजाएँ बराबर और चारों कोण समकोण ($90^\\circ$) हों।",
    "concept_md_en": "### 5 Standard Definitions from Ex 5.1 Q2\nParallel lines (coplanar, never meet), Perpendicular lines (intersect at $90^\\circ$), Line segment (part of a line with 2 endpoints), Radius (center to circle distance), and Square (4 equal sides and four $90^\\circ$ angles).",
    "exam_tip_hi": "Ex 5.1 Q3 में दिए दो अतिरिक्त अभिधारणाओं वाले निकाय के बारे में पूछें तो लिखें: यह निकाय **संगत (Consistent)** है, इसमें अपरिभाषित पद \"बिंदु\" व \"रेखा\" हैं, और यह यूक्लिड की अभिधारणाओं से नहीं निकलता।",
    "exam_tip_en": "For Ex 5.1 Q3, note clearly that the given system IS **consistent**, contains undefined terms (point, line), and does NOT follow from Euclid's postulates.",
    "glossary_terms": [
      {
        "term_hi": "समबाहु त्रिभुज (Equilateral Triangle)",
        "term_en": "Equilateral Triangle",
        "pronunciation_hi": "सम-बा-हु त्रि-भुज",
        "definition_hi": "ऐसा त्रिभुज जिसकी तीनों भुजाएँ बराबर हों (उदाहरण 2 में यूक्लिड ने P3 व अभिगृहीत 1 से इसका निर्माण सिद्ध किया)।",
        "definition_en": "A triangle with all three sides equal (constructed in Euclid Example 2 via Postulate 3 & Axiom 1)."
      },
      {
        "term_hi": "प्रमेय (Theorem)",
        "term_en": "Theorem",
        "pronunciation_hi": "प्र-मेय",
        "definition_hi": "ऐसा गणितीय कथन जिसे पहले से स्थापित अभिगृहीतों, अभिधारणाओं और तर्क से सिद्ध किया जाता है।",
        "definition_en": "A mathematical statement proved deductively using definitions, axioms, postulates, and logic."
      }
    ],
    "quick_check": {
      "q_hi": "यदि दो वृत्त बराबर हैं, तो उनकी त्रिज्याएँ कैसी होती हैं और किस अभिगृहीत से?",
      "q_en": "If two circles are equal, what can you say about their radii and by which axiom?",
      "answer_hi": "उनकी त्रिज्याएँ **बराबर** होती हैं (अभिगृहीत 4: एक वृत्त को दूसरे पर रखने पर वे संपाती होंगे, अतः केंद्र व परिधि संपाती होंगे)।",
      "answer_en": "Their radii are **equal** (Axiom 4: superimposing equal circles makes their centres and boundaries coincide)."
    }
  },
  {
    "id": "math9-5-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड कक्षा 9 वार्षिक परीक्षा प्रश्न बैंक एवं मॉडल प्रश्नोत्तर",
    "heading_en": "6. Bihar Board Class 9 Annual Exam Question Bank & Model Q&A",
    "analogy_hi": "अध्याय 5 बहुत छोटा है — केवल 15 मिनट की समझ से आप परीक्षा के 4/4 अंक बिना किसी कठिन गणना के पक्के कर सकते हैं!",
    "analogy_en": "Chapter 5 is compact and concept-driven — 15 minutes of crisp revision locks in 4/4 marks with zero heavy arithmetic!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB कक्षा 9 वार्षिक परीक्षा — यूक्लिड की ज्यामिति मॉडल बैंक",
      "title_en": "BSEB Class 9 Annual Exam — Euclid's Geometry Model Bank",
      "headers_hi": [
        "श्रेणी",
        "संभावित परीक्षा प्रश्न",
        "अंक",
        "तुरंत जाँच कुंजी"
      ],
      "headers_en": [
        "Category",
        "High-Yield Exam Question",
        "Marks",
        "Instant Answer Key"
      ],
      "rows": [
        {
          "cells_hi": [
            "OMR 1",
            "यूक्लिड की \"एलीमेंट्स\" में कुल कितने अध्याय (पुस्तकें) हैं?",
            "1M",
            "13 पुस्तकें"
          ],
          "cells_en": [
            "OMR 1",
            "How many books are in Euclid's Elements?",
            "1M",
            "13 books"
          ]
        },
        {
          "cells_hi": [
            "OMR 2",
            "ठोस, पृष्ठ, रेखा, बिंदु की विमाएँ क्रमशः कितनी हैं?",
            "1M",
            "3, 2, 1, 0"
          ],
          "cells_en": [
            "OMR 2",
            "Dimensions of solid, surface, line, point?",
            "1M",
            "3, 2, 1, 0"
          ]
        },
        {
          "cells_hi": [
            "OMR 3",
            "\"पूर्ण अपने भाग से बड़ा होता है\" कौन-सा अभिगृहीत है?",
            "1M",
            "अभिगृहीत 5"
          ],
          "cells_en": [
            "OMR 3",
            "\"The whole is greater than the part\" is which axiom?",
            "1M",
            "Axiom 5"
          ]
        },
        {
          "cells_hi": [
            "लघु (2M)",
            "AC = BC (C, A व B के बीच) ⇒ सिद्ध करें AC = (1/2)AB।",
            "2M",
            "2AC = AB ⇒ AC = (1/2)AB"
          ],
          "cells_en": [
            "Short (2M)",
            "Given AC = BC (C between A, B), prove AC = (1/2)AB.",
            "2M",
            "2AC = AB => AC = (1/2)AB"
          ]
        },
        {
          "cells_hi": [
            "दीर्घ (5M)",
            "पाँचवीं अभिधारणा, प्लेफेयर अभिगृहीत व प्रमेय 5.1 का प्रमाण।",
            "5M",
            "अंतःकोण < 180°, अद्वितीय समांतर, विरोधाभास प्रमाण"
          ],
          "cells_en": [
            "Long (5M)",
            "Postulate 5, Playfair's Axiom & Theorem 5.1 proof.",
            "5M",
            "Interior < 180 deg, unique parallel, contradiction proof"
          ]
        }
      ]
    },
    "concept_md_hi": "### अंतिम 1-मिनट रिवीजन पॉइंट्स\n- थेल्स (Thales) ने पहली बार ज्ञात प्रमाण दिया कि वृत्त व्यास द्वारा समद्विभाजित होता है।\n- यूक्लिड के अभिगृहीत $7$ हैं और अभिधारणाएँ $5$ हैं।\n- दो भिन्न रेखाएँ अधिकतम $1$ बिंदु पर प्रतिच्छेद कर सकती हैं।",
    "concept_md_en": "### 1-Minute Revision Points\n- Thales gave the first known deductive proof (a circle is bisected by its diameter).\n- Euclid listed $7$ Axioms and $5$ Postulates.\n- Two distinct lines share at most $1$ point.",
    "exam_tip_hi": "अभिगृहीत (Axiom = पूरे गणित के लिए) और अभिधारणा (Postulate = केवल ज्यामिति के लिए) का अंतर एक पंक्ति में याद रखें!",
    "exam_tip_en": "Remember in one line: Axioms apply across ALL math; Postulates are specific to geometry!",
    "glossary_terms": [
      {
        "term_hi": "अयूक्लिडीय ज्यामिति",
        "term_en": "Non-Euclidean Geometry",
        "pronunciation_hi": "अ-यू-क्लि-डीय ज्या-मि-ति",
        "definition_hi": "गोलीय (Spherical) जैसे वक्र पृष्ठों की ज्यामिति जहाँ यूक्लिड की पाँचवीं अभिधारणा लागू नहीं होती और त्रिभुज के कोणों का योग $180^\\circ$ से अधिक होता है।",
        "definition_en": "Geometry on curved surfaces (like a sphere) where Postulate 5 fails and triangle angle sums exceed $180^\\circ$."
      },
      {
        "term_hi": "विरोधाभास प्रमाण",
        "term_en": "Proof by Contradiction",
        "pronunciation_hi": "वि-रो-धा-भास प्र-माण",
        "definition_hi": "कथन को असत्य मानकर किसी स्थापित अभिगृहीत का विरोध दिखाना (जैसे प्रमेय 5.1 में)।",
        "definition_en": "Assuming the opposite of a claim and reaching a conflict with an established axiom (as in Theorem 5.1)."
      }
    ],
    "quick_check": {
      "q_hi": "किस यूनानी गणितज्ञ ने सबसे पहले सिद्ध किया था कि वृत्त को उसका व्यास समद्विभाजित करता है?",
      "q_en": "Which Greek mathematician gave the first known proof that a circle is bisected by its diameter?",
      "answer_hi": "**थेल्स (Thales)**।",
      "answer_en": "**Thales**."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [
    {
      "latex": "a = c,\\; b = c \\implies a = b \\quad (\\text{Axiom 1})",
      "label_hi": "यूक्लिड का अभिगृहीत 1 (समानता संक्रमण)",
      "label_en": "Euclid's Axiom 1 (Transitivity of Equality)",
      "when_to_use_hi": "दो राशियों को तीसरी समान राशि के माध्यम से बराबर सिद्ध करने में",
      "when_to_use_en": "Equating two quantities equal to a third common quantity"
    },
    {
      "latex": "a = b \\implies a + c = b + c,\\; a - c = b - c \\quad (\\text{Axioms 2, 3})",
      "label_hi": "यूक्लिड के अभिगृहीत 2 व 3 (योग व घटाव)",
      "label_en": "Euclid's Axioms 2 & 3 (Addition & Subtraction)",
      "when_to_use_hi": "रेखाखंड प्रमाणों (AC = BD ⇒ AB = CD) में",
      "when_to_use_en": "Segment proofs like AC = BD => AB = CD"
    },
    {
      "latex": "\\angle 1 + \\angle 2 < 180^\\circ \\implies \\text{Lines meet on that side (Postulate 5)}",
      "label_hi": "यूक्लिड की पाँचवीं अभिधारणा (समांतर कसौटी)",
      "label_en": "Euclid's Fifth Postulate (Parallel Criterion)",
      "when_to_use_hi": "दो रेखाओं के प्रतिच्छेदी या समांतर होने की जाँच में",
      "when_to_use_en": "Testing whether two lines intersect or stay parallel"
    }
  ],
  "key_dates_or_facts": [
    {
      "tag": "Elements",
      "fact_hi": "यूक्लिड की पुस्तक \"एलीमेंट्स\" में 13 अध्याय, 23 परिभाषाएँ (प्रथम पुस्तक), 7 अभिगृहीत व 5 अभिधारणाएँ हैं।",
      "fact_en": "Euclid's Elements contains 13 books, 7 axioms, and 5 postulates."
    },
    {
      "tag": "3-2-1-0",
      "fact_hi": "विमा क्रम: ठोस (3) → पृष्ठ (2) → रेखा (1) → बिंदु (0)।",
      "fact_en": "Dimension hierarchy: Solid (3) -> Surface (2) -> Line (1) -> Point (0)."
    },
    {
      "tag": "Sriyantra",
      "fact_hi": "अथर्ववेद के श्रीयंत्र में 9 समद्विबाहु त्रिभुज मिलकर 43 उप-त्रिभुज बनाते हैं।",
      "fact_en": "The Sriyantra in Atharvaveda weaves 9 isosceles triangles into 43 subsidiary triangles."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "अभिगृहीत (Axiom) और अभिधारणा (Postulate) को एक ही समझ लेना।",
      "mistake_en": "Confusing Axioms with Postulates.",
      "fix_hi": "अभिगृहीत संपूर्ण गणित के लिए हैं (7), जबकि अभिधारणाएँ केवल ज्यामिति के लिए हैं (5)!",
      "fix_en": "Axioms (7) apply to all math; Postulates (5) are specific to geometry!"
    },
    {
      "mistake_hi": "पृष्ठ (Surface) की विमाएँ 3 या बिंदु की विमा 1 लिख देना।",
      "mistake_en": "Writing 3 dimensions for a surface or 1 for a point.",
      "fix_hi": "हमेशा 3-2-1-0 याद रखें: ठोस 3, पृष्ठ 2, रेखा 1, बिंदु 0!",
      "fix_en": "Remember 3-2-1-0: Solid 3, Surface 2, Line 1, Point 0!"
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "विमाएँ (3-2-1-0), एलीमेंट्स व श्रीयंत्र OMR",
      "topic_en": "Dimensions (3-2-1-0), Elements & Sriyantra MCQs",
      "years": [
        "Model 2023",
        "Model 2024",
        "Model 2025"
      ],
      "expected_marks": 2
    },
    {
      "topic_hi": "अभिगृहीत 1–7 से रेखाखंड प्रमाण (Ex 5.1 Q4–Q6)",
      "topic_en": "Segment Proofs via Euclid Axioms (Ex 5.1 Q4-Q6)",
      "years": [
        "Model 2024",
        "Model 2025"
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
  'bseb-9-math-ch5',
  2,
  'छात्र यूक्लिड की परिभाषाओं व विमाओं को समझ सकेंगे, 7 अभिगृहीतों और 5 अभिधारणाओं में अंतर कर सकेंगे तथा अभिगृहीतों से सरल ज्यामितीय प्रमाण लिख सकेंगे।',
  'Students will distinguish dimensions, Euclid''s 7 axioms, and 5 postulates, understand Playfair''s Axiom, and write short deductive geometric proofs.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "भारतीय शुल्बसूत्र, यूक्लिड की एलीमेंट्स, विमा सीढ़ी व 7 अभिगृहीत",
    "phase_en": "Sulbasutras, Elements, Dimension Ladder & 7 Axioms",
    "teacher_action_hi": "चाक का डिब्बा (3D ठोस) दिखाकर उसकी सतह (2D), किनारा (1D) और कोना (0D बिंदु) प्रत्यक्ष दिखाएँ; फिर तराजू के उदाहरण से अभिगृहीत 1–7 समझाएँ।",
    "teacher_action_en": "Hold up a chalk box (3D solid) to point out its face (2D surface), edge (1D line), and corner (0D point); use a balance scale to demonstrate Axioms 1–7.",
    "student_check_hi": "पूछें: पृष्ठ की परिसीमा क्या होती है और अभिगृहीत 5 क्या कहता है?",
    "student_check_en": "Check: What are the boundaries of a surface, and what does Axiom 5 state?"
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "पाँचों अभिधारणाएँ, प्लेफेयर अभिगृहीत एवं Ex 5.1 के प्रमाण",
    "phase_en": "Five Postulates, Playfair's Axiom & Ex 5.1 Proofs",
    "teacher_action_hi": "बोर्ड पर पाँचवीं अभिधारणा का ∠1 + ∠2 < 180° चित्र बनाकर समझाएँ; फिर AC = BC ⇒ AC = (1/2)AB और प्रमेय 5.1 का विरोधाभास प्रमाण कराएँ।",
    "teacher_action_en": "Draw Postulate 5 with ∠1 + ∠2 < 180° on the board; then prove AC = (1/2)AB and Theorem 5.1 by contradiction.",
    "student_check_hi": "छात्रों से AC = BD ⇒ AB = CD में प्रयुक्त अभिगृहीत का नाम पूछें।",
    "student_check_en": "Ask students which axiom proves AB = CD from AC = BD."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड कुंजी (यूक्लिड की ज्यामिति)",
    "heading_en": "Blackboard Key (Euclid's Geometry)",
    "points_hi": [
      "विमाएँ: ठोस (3D) → पृष्ठ (2D) → रेखा (1D) → बिंदु (0D)",
      "अभिगृहीत (7): पूरे गणित के लिए | अभिधारणाएँ (5): केवल ज्यामिति के लिए",
      "अभिगृहीत 5: पूर्ण अपने भाग से बड़ा होता है",
      "अभिधारणा 5: अंतःकोण योग < 180° ⇒ रेखाएँ उसी ओर मिलेंगी | प्रमेय 5.1: अधिकतम 1 कटान बिंदु"
    ],
    "points_en": [
      "Dimensions: Solid (3D) -> Surface (2D) -> Line (1D) -> Point (0D)",
      "Axioms (7): Universal math | Postulates (5): Geometry only",
      "Axiom 5: The whole is greater than the part",
      "Postulate 5: Interior sum < 180 deg => lines meet | Thm 5.1: At most 1 intersection"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "चाक-बॉक्स विमा अन्वेषण एवं धागा प्रयोग",
    "title_en": "Chalk-Box Dimension & String Experiment",
    "materials_hi": "एक चाक का डिब्बा और एक धागा",
    "materials_en": "A chalk box and a piece of string",
    "steps_hi": "दो छात्रों से बोर्ड पर दो बिंदु A व B लगवाकर धागा तानने को कहें (अद्वितीय रेखा = अभिगृहीत 5.1); फिर तीसरे छात्र से एक ही बिंदु P से कई रेखाएँ खींचवाकर दोनों का अंतर दिखाएँ।",
    "steps_en": "Have two students stretch a string between points A and B (unique line, Axiom 5.1), while a third draws multiple rays through a single point P to contrast both."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "यूक्लिड के सातों अभिगृहीत व पाँचों अभिधारणाएँ अपनी कॉपी में उदाहरण सहित लिखें।",
    "task_en": "Write Euclid's 7 axioms and 5 postulates with examples in your notebook."
  },
  {
    "level": "BOARD",
    "task_hi": "यदि बिंदु C, A और B के बीच इस प्रकार है कि AC = BC, तो सिद्ध करें AC = (1/2)AB।",
    "task_en": "If C lies between A and B with AC = BC, prove AC = (1/2)AB."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "सिद्ध करें कि किसी दिए गए रेखाखंड AB पर एक समबाहु त्रिभुज की रचना की जा सकती है (अभिधारणा 3 व अभिगृहीत 1 से)।",
    "task_en": "Prove that an equilateral triangle can be constructed on any given line segment AB."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र मानते हैं कि किसी भी कथन को बिना किसी आधार के सिद्ध किया जा सकता है।",
    "misconception_en": "Students think every geometric term and truth can be defined and proved from scratch.",
    "correction_hi": "समझाएँ कि अनंत चक्र से बचने के लिए कुछ अपरिभाषित पद (बिंदु, रेखा, तल) और अभिगृहीत आवश्यक होते हैं।",
    "correction_en": "Explain that undefined terms (point, line, plane) and axioms are essential foundations to avoid infinite regress."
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
    '10000027-0005-4000-8000-000000000001', 'bseb-9-math', 'bseb-9-math-ch5', 'Axioms vs Postulates', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Class 9',
    'अभिगृहीत (Axioms) और अभिधारणाओं (Postulates) में मुख्य अंतर क्या है?',
    'What is the key difference between Axioms and Postulates?',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "यूक्लिड ने अभिगृहीत (Axioms) और अभिधारणाओं (Postulates) को कैसे अलग किया?",
  "front_en": "How did Euclid distinguish between Axioms and Postulates?",
  "back_hi": "अभिगृहीत (7): संपूर्ण गणित में प्रयुक्त स्वतःसिद्ध सत्य। अभिधारणाएँ (5): विशेष रूप से केवल ज्यामिति के लिए आधारभूत कल्पनाएँ।",
  "back_en": "Axioms (7): Self-evident truths used across all mathematics. Postulates (5): Assumptions specific to geometry.",
  "mnemonic_hi": "अभिगृहीत = सब गणित; अभिधारणा = ज्यामिति!",
  "mnemonic_en": "Axioms = All math; Postulates = Plane geometry!",
  "formula_latex": "\\text{7 Axioms (All Math)} + \\text{5 Postulates (Geometry)}"
}$json$::jsonb,
    true
  ),
  (
    '10000027-0005-4000-8000-000000000002', 'bseb-9-math', 'bseb-9-math-ch5', 'Euclid Postulate 5 & Playfair', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Class 9',
    'यूक्लिड की पाँचवीं अभिधारणा और उसके समतुल्य प्लेफेयर का अभिगृहीत क्या है?',
    'State Euclid''s Fifth Postulate and Playfair''s equivalent axiom.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "पाँचवीं अभिधारणा कब रेखाओं के मिलने की गारंटी देती है, और प्लेफेयर का अभिगृहीत क्या कहता है?",
  "front_en": "When does Postulate 5 guarantee lines meet, and what does Playfair's Axiom say?",
  "back_hi": "जब एक ही ओर के अंतःकोणों का योग < 180° हो तो रेखाएँ उसी ओर मिलेंगी। प्लेफेयर: रेखा के बाहर स्थित बिंदु से केवल 1 अद्वितीय समांतर रेखा खींची जा सकती है।",
  "back_en": "Lines meet on the side where interior angles sum < 180 deg. Playfair: Through a point outside a line, a unique parallel line exists.",
  "mnemonic_hi": "अंतःकोण < 180° ⇒ मिलेंगी; = 180° ⇒ समांतर!",
  "mnemonic_en": "Interior sum < 180 deg => meet; = 180 deg => parallel!",
  "formula_latex": "\\angle 1 + \\angle 2 < 180^\\circ \\implies \\text{Intersecting Lines}"
}$json$::jsonb,
    true
  ),
  (
    '10000027-0005-4000-8000-000000000003', 'bseb-9-math', 'bseb-9-math-ch5', 'Dimensions Match', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB Class 9',
    'प्रत्येक ज्यामितीय अवधारणा को उसकी सही विमाओं की संख्या से मिलाएँ:',
    'Match each geometric object with its exact number of dimensions:',
    NULL, NULL,
    'सीढ़ी याद रखें: ठोस 3 → पृष्ठ 2 → रेखा 1 → बिंदु 0।', 'Remember the ladder: Solid 3 -> Surface 2 -> Line 1 -> Point 0.',
    'ठोस की 3, पृष्ठ की 2, रेखा की 1 तथा बिंदु की 0 विमाएँ होती हैं।', 'Solid has 3, surface 2, line 1, and point 0 dimensions.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "प्रत्येक आकृति को उसकी विमा संख्या से जोड़ें",
  "instruction_en": "Match each geometric concept to its dimension count",
  "pairs": [
    {
      "id": "eu-m1",
      "left_hi": "ठोस (Solid)",
      "left_en": "Solid",
      "right_hi": "3 विमाएँ (3D)",
      "right_en": "3 Dimensions"
    },
    {
      "id": "eu-m2",
      "left_hi": "पृष्ठ (Surface)",
      "left_en": "Surface",
      "right_hi": "2 विमाएँ (2D)",
      "right_en": "2 Dimensions"
    },
    {
      "id": "eu-m3",
      "left_hi": "रेखा (Line)",
      "left_en": "Line",
      "right_hi": "1 विमा (1D)",
      "right_en": "1 Dimension"
    },
    {
      "id": "eu-m4",
      "left_hi": "बिंदु (Point)",
      "left_en": "Point",
      "right_hi": "0 विमा (0D)",
      "right_en": "0 Dimensions"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000027-0005-4000-8000-000000000004', 'bseb-9-math', 'bseb-9-math-ch5', 'Postulate 5 Diagram Labeling', 'PRACTICE', 'DIAGRAM_LABEL', 'BOARD', 'BSEB Class 9',
    'यूक्लिड की पाँचवीं अभिधारणा के चित्र में अंकित (1), (2) और (3) के सही कथन चुनें:',
    'Identify the exact labels (1), (2), and (3) in Euclid''s Fifth Postulate diagram:',
    NULL, NULL,
    'बाईं ओर अंतःकोण योग $> 180^\circ$, दाईं ओर अंतःकोण योग $< 180^\circ$, तथा दाईं ओर प्रतिच्छेद बिंदु है।', 'Left interior sum $> 180^\circ$, right interior sum $< 180^\circ$, and intersection occurs on the right.',
    'जिस ओर अंतःकोणों का योग $180^\circ$ से कम होता है, दोनों रेखाएँ उसी ओर प्रतिच्छेद करती हैं।', 'Lines intersect on the side where co-interior angles sum to less than $180^\circ$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "DIAGRAM_LABEL",
  "instruction_hi": "आकृति में चिह्नित (1), (2) और (3) के सही विवरण चुनें",
  "instruction_en": "Select the right description for labels (1), (2), and (3)",
  "diagram": {
    "type": "SVG_DIAGRAM",
    "title_hi": "यूक्लिड की पाँचवीं अभिधारणा आकृति विश्लेषण",
    "title_en": "Analyzing Euclid's Fifth Postulate Diagram",
    "caption_hi": "बाईं ओर (1), दाईं ओर अंतःकोण योग (2), तथा मिलन बिंदु (3) पहचानें।",
    "caption_en": "Identify left side (1), right interior sum (2), and intersection (3).",
    "viewBox": "0 0 560 220",
    "elements": [
      {
        "kind": "line",
        "x1": 50,
        "y1": 55,
        "x2": 470,
        "y2": 112,
        "stroke": "#1E3A8A",
        "strokeWidth": 2.5
      },
      {
        "kind": "line",
        "x1": 50,
        "y1": 170,
        "x2": 470,
        "y2": 112,
        "stroke": "#059669",
        "strokeWidth": 2.5
      },
      {
        "kind": "line",
        "x1": 215,
        "y1": 25,
        "x2": 195,
        "y2": 200,
        "stroke": "#DC2626",
        "strokeWidth": 2.2
      },
      {
        "kind": "circle",
        "cx": 125,
        "cy": 112,
        "r": 16,
        "fill": "#EFF6FF",
        "stroke": "#1E3A8A",
        "strokeWidth": 2
      },
      {
        "kind": "label",
        "x": 125,
        "y": 117,
        "text_hi": "(1)",
        "text_en": "(1)",
        "fill": "#1E3A8A",
        "fontSize": 12,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "circle",
        "cx": 275,
        "cy": 112,
        "r": 16,
        "fill": "#FFFBEB",
        "stroke": "#D97706",
        "strokeWidth": 2
      },
      {
        "kind": "label",
        "x": 275,
        "y": 117,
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
        "cy": 112,
        "r": 16,
        "fill": "#FEF2F2",
        "stroke": "#DC2626",
        "strokeWidth": 2
      },
      {
        "kind": "label",
        "x": 470,
        "y": 117,
        "text_hi": "(3)",
        "text_en": "(3)",
        "fill": "#B91C1C",
        "fontSize": 12,
        "anchor": "middle",
        "bold": true
      }
    ]
  },
  "hotspots": [
    {
      "id": "eu-h1",
      "x": 125,
      "y": 112,
      "label_code": "1",
      "answer_hi": "योग > 180° (नहीं मिलेंगी)",
      "answer_en": "Sum > 180 deg (diverge)",
      "options_hi": [
        "योग > 180° (नहीं मिलेंगी)",
        "योग < 180° (अभिधारणा 5)",
        "प्रतिच्छेद बिंदु M"
      ],
      "options_en": [
        "Sum > 180 deg (diverge)",
        "Sum < 180 deg (Postulate 5)",
        "Intersection Point M"
      ]
    },
    {
      "id": "eu-h2",
      "x": 275,
      "y": 112,
      "label_code": "2",
      "answer_hi": "योग < 180° (अभिधारणा 5)",
      "answer_en": "Sum < 180 deg (Postulate 5)",
      "options_hi": [
        "योग > 180° (नहीं मिलेंगी)",
        "योग < 180° (अभिधारणा 5)",
        "प्रतिच्छेद बिंदु M"
      ],
      "options_en": [
        "Sum > 180 deg (diverge)",
        "Sum < 180 deg (Postulate 5)",
        "Intersection Point M"
      ]
    },
    {
      "id": "eu-h3",
      "x": 470,
      "y": 112,
      "label_code": "3",
      "answer_hi": "प्रतिच्छेद बिंदु M",
      "answer_en": "Intersection Point M",
      "options_hi": [
        "योग > 180° (नहीं मिलेंगी)",
        "योग < 180° (अभिधारणा 5)",
        "प्रतिच्छेद बिंदु M"
      ],
      "options_en": [
        "Sum > 180 deg (diverge)",
        "Sum < 180 deg (Postulate 5)",
        "Intersection Point M"
      ]
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000027-0005-4000-8000-000000000005', 'bseb-9-math', 'bseb-9-math-ch5', 'Euclid Axiom 5 Statement', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB Class 9',
    'यूक्लिड के प्रसिद्ध पाँचवें अभिगृहीत को सही क्रम में बनाएँ:',
    'Arrange the tokens in exact order to state Euclid''s famous Fifth Axiom:',
    NULL, NULL,
    'पूर्ण अपने भाग से बड़ा होता है।', 'The whole is greater than the part.',
    'अभिगृहीत 5: पूर्ण अपने भाग से बड़ा होता है।', 'Axiom 5: The whole is greater than the part.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "शब्दों को सही क्रम में लगाकर यूक्लिड का अभिगृहीत 5 बनाएँ",
  "prompt_en": "Order the tokens to form Euclid's Axiom 5",
  "grammar_formula": "पूर्ण अपने भाग से बड़ा होता है",
  "tokens": [
    "पूर्ण",
    "अपने",
    "भाग",
    "से",
    "बड़ा",
    "होता",
    "है"
  ],
  "distractors": [
    "छोटा",
    "बराबर",
    "शून्य"
  ],
  "correct_sentence": "पूर्ण अपने भाग से बड़ा होता है",
  "pronunciation_hi": "पूर्ण अ-प-ने भाग से ब-ड़ा हो-ता है"
}$json$::jsonb,
    true
  ),
  (
    '10000027-0005-4000-8000-000000000006', 'bseb-9-math', 'bseb-9-math-ch5', 'Practical Euclid Axiom Application', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB Class 9',
    'नालंदा के एक किसान के पास दो बराबर क्षेत्रफल के खेत $A$ और $B$ हैं। सरकार ने सड़क चौड़ीकरण के लिए दोनों खेतों से ठीक $2$ कट्ठा बराबर ज़मीन काट ली। यूक्लिड के किस अभिगृहीत से दोनों बचे हुए खेतों के क्षेत्रफल अभी भी बराबर हैं?',
    'A Nalanda farmer owns two fields $A$ and $B$ of equal area. Exactly $2$ kattha of equal area is subtracted from each for a road. Which Euclid axiom proves the remaining fields still have equal area?',
    NULL, NULL,
    'बराबरों में से बराबर घटाया जा रहा है!', 'Equals are being subtracted from equals!',
    'अभिगृहीत 3: यदि बराबरों को बराबरों में से घटाया जाए, तो शेषफल भी बराबर होते हैं।', 'Axiom 3: If equals are subtracted from equals, the remainders are equal.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "PICTURE_GRAMMAR",
  "scene_title_hi": "नालंदा खेत क्षेत्रफल एवं यूक्लिड अभिगृहीत",
  "scene_title_en": "Nalanda Field Area & Euclid Axiom",
  "prompt_hi": "बराबर खेतों से बराबर हिस्सा घटाने पर कौन-सा अभिगृहीत लागू होता है?",
  "prompt_en": "Which axiom applies when equal areas are subtracted from equal fields?",
  "choices": [
    {
      "id": "c1",
      "icon": "Sigma",
      "label_hi": "अभिगृहीत 3 (बराबरों से बराबर घटाना)",
      "label_en": "Axiom 3 (Equals subtracted from equals)"
    },
    {
      "id": "c2",
      "icon": "FileText",
      "label_hi": "अभिगृहीत 2 (बराबरों में बराबर जोड़ना)",
      "label_en": "Axiom 2 (Equals added to equals)"
    },
    {
      "id": "c3",
      "icon": "List",
      "label_hi": "अभिगृहीत 6 (दुगुने बराबर होते हैं)",
      "label_en": "Axiom 6 (Doubles of same are equal)"
    },
    {
      "id": "c4",
      "icon": "PenTool",
      "label_hi": "अभिधारणा 3 (वृत्त की रचना)",
      "label_en": "Postulate 3 (Drawing a circle)"
    }
  ],
  "correct_choice_id": "c1"
}$json$::jsonb,
    true
  ),
  (
    '10000027-0005-4000-8000-000000000007', 'bseb-9-math', 'bseb-9-math-ch5', 'Solid Dimensions', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'एक **ठोस (Solid)** की कुल कितनी विमाएँ (Dimensions) होती हैं?',
    'How many dimensions does a **solid** have?',
    $json$[{"key":"A","text_hi":"$3$","text_en":"$3$"},{"key":"B","text_hi":"$2$","text_en":"$2$"},{"key":"C","text_hi":"$1$","text_en":"$1$"},{"key":"D","text_hi":"$0$","text_en":"$0$"}]$json$::jsonb, 'A',
    'ठोस में लंबाई, चौड़ाई और ऊँचाई तीनों होती हैं।', 'A solid possesses length, breadth, and height.',
    'प्रत्येक ठोस की $3$ विमाएँ (लंबाई, चौड़ाई, ऊँचाई) होती हैं।', 'A solid has $3$ dimensions.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0005-4000-8000-000000000008', 'bseb-9-math', 'bseb-9-math-ch5', 'Surface Dimensions', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'एक **पृष्ठ (Surface)** की कितनी विमाएँ होती हैं?',
    'How many dimensions does a **surface** have?',
    $json$[{"key":"A","text_hi":"$1$","text_en":"$1$"},{"key":"B","text_hi":"$2$","text_en":"$2$"},{"key":"C","text_hi":"$3$","text_en":"$3$"},{"key":"D","text_hi":"$0$","text_en":"$0$"}]$json$::jsonb, 'B',
    'यूक्लिड के अनुसार पृष्ठ की केवल लंबाई और चौड़ाई होती है।', 'According to Euclid, a surface has length and breadth only.',
    'पृष्ठ (Surface) द्विविमीय ($2$ विमाएँ) होता है।', 'A surface has $2$ dimensions.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0005-4000-8000-000000000009', 'bseb-9-math', 'bseb-9-math-ch5', 'Euclid Elements Books', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'यूक्लिड ने अपने प्रसिद्ध ग्रंथ **"एलीमेंट्स (Elements)"** को कुल कितने अध्यायों (पुस्तकों) में विभाजित किया था?',
    'Into how many chapters (books) did Euclid divide his famous treatise **"Elements"**?',
    $json$[{"key":"A","text_hi":"$7$","text_en":"$7$"},{"key":"B","text_hi":"$10$","text_en":"$10$"},{"key":"C","text_hi":"$13$","text_en":"$13$"},{"key":"D","text_hi":"$5$","text_en":"$5$"}]$json$::jsonb, 'C',
    'एलीमेंट्स में $10$ से अधिक पुस्तकें हैं।', 'Elements contains more than $10$ books.',
    'यूक्लिड की "एलीमेंट्स" $13$ पुस्तकों (अध्यायों) में विभाजित है।', 'Euclid''s Elements is divided into $13$ books.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0005-4000-8000-000000000010', 'bseb-9-math', 'bseb-9-math-ch5', 'Axiom 5 Identification', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    '"पूर्ण अपने भाग से बड़ा होता है" — यह यूक्लिड का कौन-सा अभिगृहीत है?',
    '"The whole is greater than the part" is which of Euclid''s axioms?',
    $json$[{"key":"A","text_hi":"अभिगृहीत 1","text_en":"Axiom 1"},{"key":"B","text_hi":"अभिगृहीत 3","text_en":"Axiom 3"},{"key":"C","text_hi":"अभिगृहीत 4","text_en":"Axiom 4"},{"key":"D","text_hi":"अभिगृहीत 5","text_en":"Axiom 5"}]$json$::jsonb, 'D',
    'यह $7$ अभिगृहीतों में पाँचवें स्थान पर है।', 'It is the fifth among the $7$ universal axioms.',
    'यूक्लिड का अभिगृहीत 5 कहता है: "पूर्ण अपने भाग से बड़ा होता है।"', 'Euclid''s Axiom 5 states that the whole is greater than the part.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0005-4000-8000-000000000011', 'bseb-9-math', 'bseb-9-math-ch5', 'Unique Line Through Two Points', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    'दो भिन्न बिंदुओं से होकर कुल कितनी सीधी रेखाएँ खींची जा सकती हैं?',
    'How many straight lines can be drawn passing through two distinct points?',
    $json$[{"key":"A","text_hi":"केवल एक अद्वितीय रेखा","text_en":"Exactly one unique line"},{"key":"B","text_hi":"दो रेखाएँ","text_en":"Two lines"},{"key":"C","text_hi":"अपरिमित रूप से अनेक रेखाएँ","text_en":"Infinitely many lines"},{"key":"D","text_hi":"एक भी नहीं","text_en":"None"}]$json$::jsonb, 'A',
    'अभिगृहीत 5.1 (अभिधारणा 1 का परिणाम) याद करें।', 'Recall Axiom 5.1 following Postulate 1.',
    'दो भिन्न बिंदुओं से होकर एक और केवल एक अद्वितीय सीधी रेखा खींची जा सकती है।', 'There is a unique straight line passing through two distinct points.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0005-4000-8000-000000000012', 'bseb-9-math', 'bseb-9-math-ch5', 'Euclid Postulate 4', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    'निम्नलिखित में से कौन यूक्लिड की **चौथी अभिधारणा (Postulate 4)** है?',
    'Which of the following is Euclid''s **Fourth Postulate**?',
    $json$[{"key":"A","text_hi":"पूर्ण अपने भाग से बड़ा होता है","text_en":"The whole is greater than the part"},{"key":"B","text_hi":"सभी समकोण एक-दूसरे के बराबर होते हैं","text_en":"All right angles are equal to one another"},{"key":"C","text_hi":"एक ही वस्तु के आधे बराबर होते हैं","text_en":"Halves of the same thing are equal"},{"key":"D","text_hi":"रेखा की चौड़ाई नहीं होती","text_en":"A line has no breadth"}]$json$::jsonb, 'B',
    'अभिधारणा 4 का संबंध $90^\circ$ कोणों की समानता से है।', 'Postulate 4 concerns equality of $90^\circ$ angles.',
    'यूक्लिड की चौथी अभिधारणा: "सभी समकोण एक-दूसरे के बराबर होते हैं।"', 'Euclid''s Postulate 4 states that all right angles are equal to one another.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0005-4000-8000-000000000013', 'bseb-9-math', 'bseb-9-math-ch5', 'Boundaries of Solids', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    'ठोसों (Solids) की परिसीमाएँ (Boundaries) क्या कहलाती हैं?',
    'What are the boundaries of solids called?',
    $json$[{"key":"A","text_hi":"बिंदु (Points)","text_en":"Points"},{"key":"B","text_hi":"वक्र (Curves)","text_en":"Curves"},{"key":"C","text_hi":"पृष्ठ (Surfaces)","text_en":"Surfaces"},{"key":"D","text_hi":"रेखाएँ (Lines)","text_en":"Lines"}]$json$::jsonb, 'C',
    '3D ठोस की बाहरी सीमा 2D होती है।', 'The outer boundary of a 3D solid is 2D.',
    'ठोसों की परिसीमाएँ पृष्ठ (Surfaces) होती हैं और पृष्ठों की परिसीमाएँ रेखाएँ/वक्र होती हैं।', 'The boundaries of solids are surfaces.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0005-4000-8000-000000000014', 'bseb-9-math', 'bseb-9-math-ch5', 'Segment Proof Axiom 3', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'एक ही रेखा पर चार बिंदु क्रमशः $A, B, C, D$ स्थित हैं। यदि $AC = BD$ हो, तो यूक्लिड के अभिगृहीत 3 से दोनों ओर $BC$ घटाने पर क्या प्राप्त होगा?',
    'Four points $A, B, C, D$ lie in order on a line. If $AC = BD$, subtracting $BC$ from both sides by Axiom 3 gives:',
    $json$[{"key":"A","text_hi":"$AB = BC$","text_en":"$AB = BC$"},{"key":"B","text_hi":"$BC = CD$","text_en":"$BC = CD$"},{"key":"C","text_hi":"$AD = BC$","text_en":"$AD = BC$"},{"key":"D","text_hi":"$AB = CD$","text_en":"$AB = CD$"}]$json$::jsonb, 'D',
    '$AC = AB + BC$ और $BD = BC + CD$ में से $BC$ घटाएँ।', 'Subtract $BC$ from $AB + BC = BC + CD$.',
    '$AC - BC = BD - BC \implies AB = CD$।', '$AC - BC = BD - BC \implies AB = CD$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0005-4000-8000-000000000015', 'bseb-9-math', 'bseb-9-math-ch5', 'Point Dimensions', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Class 9',
    'एक **बिंदु (Point)** की कितनी विमाएँ होती हैं?',
    'How many dimensions does a **point** have?',
    $json$[{"key":"A","text_hi":"$0$","text_en":"$0$"},{"key":"B","text_hi":"$1$","text_en":"$1$"},{"key":"C","text_hi":"$2$","text_en":"$2$"},{"key":"D","text_hi":"$3$","text_en":"$3$"}]$json$::jsonb, 'A',
    'बिंदु की न लंबाई होती है, न चौड़ाई, न ऊँचाई।', 'A point has no length, breadth, or thickness.',
    'बिंदु विमाहीन ($0$ विमा) होता है।', 'A point has $0$ dimensions.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0005-4000-8000-000000000016', 'bseb-9-math', 'bseb-9-math-ch5', 'Ancient Indian Sriyantra', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Class 9',
    'प्राचीन भारत के प्रसिद्ध ज्यामितीय **श्रीयंत्र (Sriyantra)** में कुल कितने अंतर्ग्रथित समद्विबाहु त्रिभुज होते हैं?',
    'How many interwoven isosceles triangles compose the ancient Indian **Sriyantra**?',
    $json$[{"key":"A","text_hi":"$7$","text_en":"$7$"},{"key":"B","text_hi":"$9$","text_en":"$9$"},{"key":"C","text_hi":"$12$","text_en":"$12$"},{"key":"D","text_hi":"$5$","text_en":"$5$"}]$json$::jsonb, 'B',
    'ये $9$ त्रिभुज मिलकर $43$ छोटे उप-त्रिभुज बनाते हैं।', 'They interweave to produce $43$ subsidiary triangles.',
    'अथर्ववेद के श्रीयंत्र में $9$ समद्विबाहु त्रिभुज अंतर्ग्रथित होते हैं।', 'The Sriyantra consists of $9$ interwoven isosceles triangles.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0005-4000-8000-000000000017', 'bseb-9-math', 'bseb-9-math-ch5', 'Fifth Postulate Recognition', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'यदि एक तिर्यक रेखा दो सीधी रेखाओं पर गिरकर एक ही ओर दो अंतःकोणों का योग $180^\circ$ से कम बनाए, तो वे दोनों रेखाएँ उसी ओर आगे बढ़ाने पर मिलती हैं — यह कथन क्या है?',
    'If a line falling on two straight lines makes interior angles on the same side summing to less than $180^\circ$, the lines meet on that side. This statement is:',
    $json$[{"key":"A","text_hi":"यूक्लिड का अभिगृहीत 5","text_en":"Euclid's Axiom 5"},{"key":"B","text_hi":"यूक्लिड की अभिधारणा 2","text_en":"Euclid's Postulate 2"},{"key":"C","text_hi":"यूक्लिड की पाँचवीं अभिधारणा (Postulate 5)","text_en":"Euclid's Fifth Postulate (Postulate 5)"},{"key":"D","text_hi":"पाइथागोरस प्रमेय","text_en":"Pythagoras Theorem"}]$json$::jsonb, 'C',
    'अभिगृहीत 5 और अभिधारणा 5 में भ्रमित न हों — यह समांतर रेखाओं से जुड़ी अभिधारणा है!', 'Do not confuse Axiom 5 with Postulate 5 — this is the geometric Parallel Postulate!',
    'यह यूक्लिड की प्रसिद्ध पाँचवीं अभिधारणा (Postulate 5) है।', 'This is Euclid''s famous Fifth Postulate.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0005-4000-8000-000000000018', 'bseb-9-math', 'bseb-9-math-ch5', 'Theorem 5.1 Common Points', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'प्रमेय 5.1 के अनुसार दो भिन्न सीधी रेखाओं में अधिकतम कितने उभयनिष्ठ बिंदु हो सकते हैं?',
    'According to Theorem 5.1, two distinct straight lines can have at most how many points in common?',
    $json$[{"key":"A","text_hi":"$2$","text_en":"$2$"},{"key":"B","text_hi":"अनंत","text_en":"Infinitely many"},{"key":"C","text_hi":"$3$","text_en":"$3$"},{"key":"D","text_hi":"$1$","text_en":"$1$"}]$json$::jsonb, 'D',
    'दो बिंदुओं से केवल एक ही रेखा गुजर सकती है, दो भिन्न रेखाएँ नहीं।', 'Two points uniquely fix a single line.',
    'प्रमेय 5.1: दो भिन्न रेखाओं में $1$ से अधिक उभयनिष्ठ बिंदु नहीं हो सकता।', 'Theorem 5.1 proves two distinct lines share at most $1$ point.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0005-4000-8000-000000000019', 'bseb-9-math', 'bseb-9-math-ch5', 'Midpoint Proof via Euclid Axioms 2M', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB Class 9',
    'यदि दो बिंदुओं $A$ और $B$ के बीच एक बिंदु $C$ ऐसा स्थित है कि $AC = BC$ है, तो यूक्लिड के अभिगृहीतों द्वारा सिद्ध कीजिए कि $AC = \frac{1}{2}AB$ है।',
    'If a point $C$ lies between two points $A$ and $B$ such that $AC = BC$, prove using Euclid''s axioms that $AC = \frac{1}{2}AB$.',
    NULL, NULL,
    'दोनों पक्षों में $AC$ जोड़ें (अभिगृहीत 2) और $AC + BC = AB$ (अभिगृहीत 4) लगाएँ।', 'Add $AC$ to both sides (Axiom 2) and use $AC + BC = AB$ (Axiom 4).',
    NULL, NULL,
    '**दिया है:** बिंदु $C$, बिंदुओं $A$ और $B$ के बीच स्थित है तथा $AC = BC$।
**सिद्ध करना है:** $AC = \frac{1}{2}AB$।

**उपपत्ति (Proof):**
$$AC = BC$$
दोनों पक्षों में $AC$ जोड़ने पर (यूक्लिड का **अभिगृहीत 2**: बराबरों को बराबरों में जोड़ने पर पूर्ण बराबर होते हैं):
$$AC + AC = BC + AC \implies 2AC = AC + BC$$
परंतु $AC + BC$, रेखाखंड $AB$ के साथ संपाती है (यूक्लिड का **अभिगृहीत 4**), अतः $AC + BC = AB$।
$$2AC = AB \implies AC = \frac{1}{2}AB$$
**(इति सिद्धम्)**', '**Given:** $C$ lies between $A$ and $B$ with $AC = BC$.
Adding $AC$ to both sides (**Axiom 2**):
$$AC + AC = BC + AC \implies 2AC = AC + BC$$
Since $AC + BC$ coincides with $AB$ (**Axiom 4**), $AC + BC = AB$.
Hence $2AC = AB \implies AC = \frac{1}{2}AB$ (Proved).',
    $json$[{"cue_hi":"AC = BC में दोनों ओर AC जोड़ें (अभिगृहीत 2)","cue_en":"Add AC to both sides (Axiom 2)"},{"cue_hi":"AC + BC = AB (अभिगृहीत 4) ⇒ 2AC = AB ⇒ AC = (1/2)AB","cue_en":"AC + BC = AB (Axiom 4) => AC = (1/2)AB"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"दोनों पक्षों में AC जोड़कर अभिगृहीत 2 का उल्लेख करना","criterion_en":"Adds AC to both sides citing Axiom 2"},{"step_no":2,"marks":1,"criterion_hi":"अभिगृहीत 4 से AC + BC = AB रखकर AC = (1/2)AB सिद्ध करना","criterion_en":"Substitutes AC + BC = AB via Axiom 4 to prove AC = (1/2)AB"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0005-4000-8000-000000000020', 'bseb-9-math', 'bseb-9-math-ch5', 'Postulate 5, Playfair & Theorem 5.1 Proof 5M', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB Class 9',
    '(क) यूक्लिड की पाँचवीं अभिधारणा तथा उसका समतुल्य प्लेफेयर का अभिगृहीत लिखिए।
(ख) प्रमेय 5.1 सिद्ध कीजिए: "दो भिन्न रेखाओं में एक से अधिक उभयनिष्ठ बिंदु नहीं हो सकता।"',
    '(a) State Euclid''s Fifth Postulate and Playfair''s equivalent axiom.
(b) Prove Theorem 5.1: ''Two distinct lines cannot have more than one point in common.''',
    NULL, NULL,
    'प्रमेय 5.1 में विरोधाभास विधि अपनाएँ: मान लें दो भिन्न रेखाएँ $l$ और $m$ दो भिन्न बिंदुओं $P$ व $Q$ पर काटती हैं।', 'For Theorem 5.1, assume for contradiction that two distinct lines $l$ and $m$ intersect at two distinct points $P$ and $Q$.',
    NULL, NULL,
    '**भाग (क) — यूक्लिड की पाँचवीं अभिधारणा:**
यदि एक सीधी रेखा दो सीधी रेखाओं पर गिरकर अपने एक ही ओर दो अंतःकोण इस प्रकार बनाए कि इन दोनों कोणों का योग दो समकोणों ($180^\circ$) से कम हो, तो वे दोनों सीधी रेखाएँ अनिश्चित रूप से बढ़ाए जाने पर उसी ओर मिलती हैं जिस ओर यह योग $180^\circ$ से कम होता है।

**प्लेफेयर का अभिगृहीत (समतुल्य रूप):**
प्रत्येक रेखा $l$ और उस पर न स्थित प्रत्येक बिंदु $P$ के लिए, एक अद्वितीय रेखा $m$ ऐसी होती है जो $P$ से होकर जाती है और $l$ के समांतर है।

**भाग (ख) — प्रमेय 5.1 का प्रमाण (विरोधाभास विधि):**
- **दिया है:** दो भिन्न रेखाएँ $l$ और $m$।
- **सिद्ध करना है:** $l$ और $m$ में अधिकतम एक उभयनिष्ठ बिंदु हो सकता है।
- **उपपत्ति:** माना कि (संभव हो तो) दो भिन्न रेखाएँ $l$ और $m$ दो भिन्न बिंदुओं $P$ और $Q$ पर प्रतिच्छेद करती हैं।
- इसका अर्थ है कि दो भिन्न बिंदुओं $P$ और $Q$ से होकर दो भिन्न रेखाएँ $l$ और $m$ गुजर रही हैं।
- परंतु यूक्लिड के **अभिगृहीत 5.1** के अनुसार, दो भिन्न बिंदुओं से होकर **केवल एक अद्वितीय रेखा** ही खींची जा सकती है! यह विरोधाभास है।
- अतः हमारी मान्यता गलत है। इसलिए दो भिन्न रेखाओं में एक से अधिक उभयनिष्ठ बिंदु नहीं हो सकता। **(इति सिद्धम्)**', '**Part (a) — Euclid''s Fifth Postulate:**
If a straight line falling on two straight lines makes interior angles on the same side summing to less than two right angles ($180^\circ$), the two lines produced indefinitely meet on that side.

**Playfair''s Axiom (Equivalent):**
For every line $l$ and every point $P$ not on $l$, there exists a unique line $m$ through $P$ parallel to $l$.

**Part (b) — Proof of Theorem 5.1 (By Contradiction):**
Suppose two distinct lines $l$ and $m$ intersect in two distinct points $P$ and $Q$. Then BOTH lines $l$ and $m$ pass through the two distinct points $P$ and $Q$. This contradicts **Axiom 5.1**, which states that only ONE unique line can pass through two distinct points. Hence our assumption is false, and two distinct lines cannot have more than one point in common. **(Proved)**',
    $json$[{"cue_hi":"अभिधारणा 5: एक ही ओर अंतःकोण योग < 180° ⇒ उसी ओर मिलेंगी","cue_en":"Postulate 5: Same-side interior sum < 180 deg => intersect on that side"},{"cue_hi":"प्लेफेयर: बाहर के बिंदु P से रेखा l के समांतर अद्वितीय रेखा m","cue_en":"Playfair: Unique parallel line m through external point P"},{"cue_hi":"प्रमेय 5.1: 2 कटान बिंदु P, Q मानें ⇒ अभिगृहीत 5.1 का विरोध","cue_en":"Thm 5.1: Assume 2 points P, Q => contradicts Axiom 5.1"},{"cue_hi":"निष्कर्ष: अधिकतम 1 उभयनिष्ठ बिंदु","cue_en":"Conclusion: At most 1 common point"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1.5,"criterion_hi":"यूक्लिड की पाँचवीं अभिधारणा का शुद्ध पूर्ण कथन लिखना","criterion_en":"States Euclid's Fifth Postulate completely and accurately"},{"step_no":2,"marks":1,"criterion_hi":"प्लेफेयर के समतुल्य अभिगृहीत का सही कथन लिखना","criterion_en":"States Playfair's equivalent axiom cleanly"},{"step_no":3,"marks":1.5,"criterion_hi":"प्रमेय 5.1 हेतु दो कटान बिंदु P, Q मानकर अभिगृहीत 5.1 से विरोधाभास दिखाना","criterion_en":"Assumes 2 common points P, Q and derives contradiction with Axiom 5.1"},{"step_no":4,"marks":1,"criterion_hi":"स्पष्ट निष्कर्ष सहित प्रमाण समाप्त करना","criterion_en":"Concludes proof cleanly that at most 1 common point exists"}]$json$::jsonb,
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
-- CHAPTER 6: BSEB-9-MATH-CH6 — Lines and Angles
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-9-math-ch6',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: रेखाएँ और कोण (Lines & Angles)",
  "title_en": "30-Second Mindmap: Lines and Angles",
  "read_time_seconds": 30,
  "central_node": {
    "id": "math9-6-root",
    "label_hi": "रेखाएँ और कोण",
    "label_en": "Lines & Angles",
    "subtitle_hi": "रैखिक युग्म, समांतर रेखाएँ व त्रिभुज 180° · 8 अंक",
    "subtitle_en": "Linear Pair, Parallel Lines & Triangle 180 deg · 8M"
  },
  "branches": [
    {
      "id": "math9-6-b1",
      "label_hi": "1. कोण युग्म व शीर्षाभिमुख कोण",
      "label_en": "1. Angle Pairs & Vertically Opposite",
      "color": "#1E3A8A",
      "formula_latex": "\\angle 1 + \\angle 2 = 180^\\circ \\; (\\text{Linear Pair})",
      "children": [
        {
          "id": "math9-6-b1a",
          "label_hi": "पूरक योग = 90° | संपूरक योग = 180° | प्रतिवर्ती = 360° − θ",
          "label_en": "Complement sum = 90 deg | Supplement sum = 180 deg | Reflex = 360 - theta"
        },
        {
          "id": "math9-6-b1b",
          "label_hi": "प्रमेय 6.1: दो प्रतिच्छेदी रेखाओं के शीर्षाभिमुख कोण बराबर होते हैं",
          "label_en": "Theorem 6.1: Vertically opposite angles of intersecting lines are equal"
        }
      ]
    },
    {
      "id": "math9-6-b2",
      "label_hi": "2. समांतर रेखाएँ व तिर्यक रेखा",
      "label_en": "2. Parallel Lines & Transversal",
      "color": "#047857",
      "children": [
        {
          "id": "math9-6-b2a",
          "label_hi": "संगत कोण (F-आकृति) = बराबर | एकांतर अंतःकोण (Z-आकृति) = बराबर",
          "label_en": "Corresponding (F-shape) = Equal | Alternate Interior (Z-shape) = Equal"
        },
        {
          "id": "math9-6-b2b",
          "label_hi": "एक ही ओर के अंतःकोण (C-आकृति / Co-interior) संपूरक (योग = 180°)",
          "label_en": "Co-interior angles (C-shape) are supplementary (sum = 180 deg)"
        }
      ]
    },
    {
      "id": "math9-6-b3",
      "label_hi": "3. त्रिभुज का कोण योग गुण (प्रमेय 6.7)",
      "label_en": "3. Angle Sum Property (Theorem 6.7)",
      "color": "#B45309",
      "formula_latex": "\\angle A + \\angle B + \\angle C = 180^\\circ",
      "children": [
        {
          "id": "math9-6-b3a",
          "label_hi": "किसी भी त्रिभुज के तीनों अंतःकोणों का योग सदैव 180° होता है",
          "label_en": "Sum of all three interior angles of any triangle is always 180 deg"
        },
        {
          "id": "math9-6-b3b",
          "label_hi": "प्रमाण: शीर्ष A से आधार BC के समांतर रेखा खींचकर एकांतर कोण लगाएँ",
          "label_en": "Proof: Draw line through A parallel to BC and use alternate angles"
        }
      ]
    },
    {
      "id": "math9-6-b4",
      "label_hi": "4. बहिष्कोण प्रमेय (Theorem 6.8)",
      "label_en": "4. Exterior Angle Theorem (6.8)",
      "color": "#B91C1C",
      "formula_latex": "\\angle_{\\text{ext}} = \\angle_1 + \\angle_2",
      "children": [
        {
          "id": "math9-6-b4a",
          "label_hi": "बहिष्कोण = दोनों अंतः अभिमुख कोणों का योग",
          "label_en": "Exterior angle = Sum of the two interior opposite angles"
        },
        {
          "id": "math9-6-b4b",
          "label_hi": "बहिष्कोण प्रत्येक अंतः अभिमुख कोण से सदैव बड़ा होता है",
          "label_en": "Exterior angle is always strictly greater than either remote interior angle"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "math9-6-sec1",
    "order": 1,
    "heading_hi": "1. कोणों के प्रकार, रैखिक युग्म अभिगृहीत एवं शीर्षाभिमुख कोण प्रमेय (6.1)",
    "heading_en": "1. Angle Types, Linear Pair Axiom & Vertically Opposite Angles (Theorem 6.1)",
    "analogy_hi": "अपने घर की **कैंची (Scissors)** को खोलकर देखिए! जब दो ब्लेड एक बिंदु $O$ पर काटते हैं, तो आमने-सामने बनने वाले दोनों कोण (शीर्षाभिमुख कोण) ठीक बराबर खुलते हैं — चाहे कैंची कम खोलें या ज़्यादा! और एक सीधी लकड़ी के ऊपर कोई दूसरी छड़ी टिका दें तो दोनों ओर बने कोणों का जोड़ हमेशा ठीक **$180^\\circ$ (रैखिक युग्म)** होता है!",
    "analogy_en": "Open a pair of **scissors**! The opposite blades always form equal **vertically opposite angles** no matter how wide you open them; meanwhile any two adjacent angles sitting along one straight blade always add up to **$180^\\circ$ (Linear Pair)**!",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "प्रतिच्छेदी रेखाएँ: शीर्षाभिमुख कोण (∠1 = ∠3) एवं रैखिक युग्म (∠1 + ∠2 = 180°)",
      "title_en": "Intersecting Lines: Vertically Opposite (∠1 = ∠3) & Linear Pair (∠1 + ∠2 = 180°)",
      "caption_hi": "∠1 + ∠2 = 180° तथा ∠2 + ∠3 = 180° ⇒ ∠1 = ∠3 (प्रमेय 6.1 का 2-पंक्ति प्रमाण!)।",
      "caption_en": "∠1 + ∠2 = 180° and ∠2 + ∠3 = 180° => ∠1 = ∠3 (the 2-line proof of Theorem 6.1!).",
      "viewBox": "0 0 640 235",
      "elements": [
        {
          "kind": "line",
          "x1": 60,
          "y1": 185,
          "x2": 340,
          "y2": 45,
          "stroke": "#1E3A8A",
          "strokeWidth": 2.8
        },
        {
          "kind": "line",
          "x1": 60,
          "y1": 45,
          "x2": 340,
          "y2": 185,
          "stroke": "#059669",
          "strokeWidth": 2.8
        },
        {
          "kind": "circle",
          "cx": 200,
          "cy": 115,
          "r": 4.5,
          "fill": "#DC2626",
          "stroke": "#FFFFFF",
          "strokeWidth": 1.5
        },
        {
          "kind": "label",
          "x": 200,
          "y": 140,
          "text_hi": "O",
          "text_en": "O",
          "fill": "#0F172A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 75,
          "y": 38,
          "text_hi": "A",
          "text_en": "A",
          "fill": "#047857",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 332,
          "y": 200,
          "text_hi": "B",
          "text_en": "B",
          "fill": "#047857",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 75,
          "y": 200,
          "text_hi": "C",
          "text_en": "C",
          "fill": "#1E3A8A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 332,
          "y": 38,
          "text_hi": "D",
          "text_en": "D",
          "fill": "#1E3A8A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 142,
          "y": 120,
          "text_hi": "∠1",
          "text_en": "∠1",
          "fill": "#B91C1C",
          "fontSize": 15,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 200,
          "y": 78,
          "text_hi": "∠2",
          "text_en": "∠2",
          "fill": "#1E3A8A",
          "fontSize": 15,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 258,
          "y": 120,
          "text_hi": "∠3",
          "text_en": "∠3",
          "fill": "#B91C1C",
          "fontSize": 15,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 200,
          "y": 162,
          "text_hi": "∠4",
          "text_en": "∠4",
          "fill": "#1E3A8A",
          "fontSize": 15,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "rect",
          "x": 375,
          "y": 36,
          "width": 245,
          "height": 155,
          "rx": 10,
          "fill": "#F8FAFC",
          "stroke": "#1E3A8A",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 497,
          "y": 66,
          "text_hi": "मुख्य कोण संबंध",
          "text_en": "Key Angle Relations",
          "fill": "#1E3A8A",
          "fontSize": 14,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 497,
          "y": 98,
          "text_hi": "शीर्षाभिमुख: ∠1 = ∠3, ∠2 = ∠4",
          "text_en": "Vertically Opp: ∠1 = ∠3, ∠2 = ∠4",
          "fill": "#B91C1C",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 497,
          "y": 128,
          "text_hi": "रैखिक युग्म: ∠1 + ∠2 = 180°",
          "text_en": "Linear Pair: ∠1 + ∠2 = 180°",
          "fill": "#047857",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 497,
          "y": 158,
          "text_hi": "प्रतिवर्ती ∠1 = 360° − ∠1",
          "text_en": "Reflex ∠1 = 360° - ∠1",
          "fill": "#B45309",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        }
      ]
    },
    "concept_md_hi": "### कोणों का त्वरित वर्गीकरण\n- **न्यून कोण (Acute):** $0^\\circ < \\theta < 90^\\circ$ | **समकोण (Right):** $\\theta = 90^\\circ$\n- **अधिक कोण (Obtuse):** $90^\\circ < \\theta < 180^\\circ$ | **ऋजु कोण (Straight):** $\\theta = 180^\\circ$\n- **प्रतिवर्ती कोण (Reflex):** $180^\\circ < \\theta < 360^\\circ$ (निकालने का सूत्र: प्रतिवर्ती $\\angle A = 360^\\circ - \\angle A$)\n\n### पूरक, संपूरक और रैखिक युग्म\n- **पूरक कोण (Complementary):** दो कोण जिनका योग $90^\\circ$ हो (जैसे $35^\\circ$ का पूरक $= 55^\\circ$)।\n- **संपूरक कोण (Supplementary):** दो कोण जिनका योग $180^\\circ$ हो (जैसे $110^\\circ$ का संपूरक $= 70^\\circ$)।\n- **रैखिक युग्म अभिगृहीत (Axiom 6.1):** यदि एक किरण एक रेखा पर खड़ी हो, तो इस प्रकार बने दोनों आसन्न कोणों का योग $180^\\circ$ होता है। (विलोम Axiom 6.2: यदि आसन्न कोणों का योग $180^\\circ$ हो, तो उभयनिष्ठ न होने वाली भुजाएँ एक सीधी रेखा बनाती हैं।)",
    "concept_md_en": "### Quick Angle Reference\n- Acute ($0^\\circ < \\theta < 90^\\circ$), Right ($90^\\circ$), Obtuse ($90^\\circ < \\theta < 180^\\circ$), Straight ($180^\\circ$), Reflex ($180^\\circ < \\theta < 360^\\circ$, computed via $360^\\circ - \\theta$).\n- **Complementary:** sum $= 90^\\circ$ | **Supplementary:** sum $= 180^\\circ$.\n- **Linear Pair Axiom (6.1 & 6.2):** Adjacent angles on a straight line sum to $180^\\circ$, and conversely!",
    "exam_tip_hi": "जब भी किसी प्रश्न में **\"प्रतिवर्ती (Reflex) $\\angle COE$\"** पूछे, तो पहले सामान्य $\\angle COE$ निकालें और अंत में **$360^\\circ$ से घटाना न भूलें**!",
    "exam_tip_en": "Whenever a question asks for **reflex $\\angle COE$**, compute $\\angle COE$ first and NEVER forget the final step $360^\\circ - \\angle COE$!",
    "glossary_terms": [
      {
        "term_hi": "रैखिक युग्म (Linear Pair)",
        "term_en": "Linear Pair of Angles",
        "pronunciation_hi": "रै-खिक युग्म",
        "definition_hi": "एक ही सीधी रेखा पर बने दो आसन्न कोण जिनकी विपरीत किरणें सरल रेखा बनाती हैं; इनका योग $180^\\circ$ होता है।",
        "definition_en": "Two adjacent angles whose non-common arms form opposite rays on a straight line; their sum is $180^\\circ$."
      },
      {
        "term_hi": "शीर्षाभिमुख कोण",
        "term_en": "Vertically Opposite Angles",
        "pronunciation_hi": "शीर्-षा-भि-मुख कोण",
        "definition_hi": "दो रेखाओं के प्रतिच्छेद करने पर आमने-सामने बने कोण, जो सदैव बराबर होते हैं (प्रमेय 6.1)।",
        "definition_en": "Opposite angles formed when two straight lines intersect; always equal (Theorem 6.1)."
      }
    ],
    "quick_check": {
      "q_hi": "उस कोण की माप क्या है जो अपने पूरक कोण के बराबर होता है?",
      "q_en": "What is the measure of an angle equal to its own complement?",
      "answer_hi": "$x + x = 90^\\circ \\implies 2x = 90^\\circ \\implies x = 45^\\circ$।",
      "answer_en": "$x + x = 90^\\circ \\implies x = 45^\\circ$."
    }
  },
  {
    "id": "math9-6-sec2",
    "order": 2,
    "heading_hi": "2. समांतर रेखाएँ और तिर्यक रेखा — F, Z और C आकृति की सुपर ट्रिक!",
    "heading_en": "2. Parallel Lines & a Transversal — The F, Z & C Shape Super Trick!",
    "analogy_hi": "बिहार में रेल की दो सीधी समांतर पटरियों को तिरछा पार करती सड़क (तिर्यक रेखा) देखिए! यहाँ बनने वाले $8$ कोणों को याद रखने की दुनिया की सबसे आसान ट्रिक है **F–Z–C कोड**:\n- **F-आकृति = संगत कोण (बराबर)**\n- **Z-आकृति = एकांतर अंतःकोण (बराबर)**\n- **C-आकृति = तिर्यक रेखा के एक ही ओर के अंतःकोण (योग $= 180^\\circ$)**!",
    "analogy_en": "Imagine a road crossing two parallel railway tracks! Remember all angle laws instantly with the **F–Z–C Code**: **F** = Corresponding (equal), **Z** = Alternate Interior (equal), **C** = Co-interior (sum $= 180^\\circ$)!",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "समांतर रेखाएँ (l ∥ m) और तिर्यक रेखा t द्वारा निर्मित सभी 8 कोण",
      "title_en": "Parallel Lines (l ∥ m) Cut by Transversal t — All 8 Angles",
      "caption_hi": "संगत: ∠1=∠5, ∠2=∠6, ∠3=∠7, ∠4=∠8 | एकांतर अंतः: ∠3=∠5, ∠4=∠6 | सह-अंतः: ∠4+∠5 = 180°।",
      "caption_en": "Corresponding: ∠1=∠5, ∠2=∠6, ∠3=∠7, ∠4=∠8 | Alt Interior: ∠3=∠5, ∠4=∠6 | Co-interior: ∠4+∠5 = 180°.",
      "viewBox": "0 0 640 250",
      "elements": [
        {
          "kind": "arrow",
          "x1": 45,
          "y1": 78,
          "x2": 390,
          "y2": 78,
          "stroke": "#1E3A8A",
          "strokeWidth": 2.6
        },
        {
          "kind": "label",
          "x": 400,
          "y": 82,
          "text_hi": "l",
          "text_en": "l",
          "fill": "#1E3A8A",
          "fontSize": 14,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "arrow",
          "x1": 45,
          "y1": 178,
          "x2": 390,
          "y2": 178,
          "stroke": "#1E3A8A",
          "strokeWidth": 2.6
        },
        {
          "kind": "label",
          "x": 400,
          "y": 182,
          "text_hi": "m (l ∥ m)",
          "text_en": "m (l ∥ m)",
          "fill": "#1E3A8A",
          "fontSize": 14,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "line",
          "x1": 270,
          "y1": 22,
          "x2": 155,
          "y2": 235,
          "stroke": "#DC2626",
          "strokeWidth": 2.4
        },
        {
          "kind": "label",
          "x": 278,
          "y": 34,
          "text_hi": "तिर्यक t",
          "text_en": "Transversal t",
          "fill": "#B91C1C",
          "fontSize": 12,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "label",
          "x": 215,
          "y": 66,
          "text_hi": "∠1",
          "text_en": "∠1",
          "fill": "#1E3A8A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 266,
          "y": 66,
          "text_hi": "∠2",
          "text_en": "∠2",
          "fill": "#047857",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 248,
          "y": 98,
          "text_hi": "∠3",
          "text_en": "∠3",
          "fill": "#1E3A8A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 200,
          "y": 98,
          "text_hi": "∠4",
          "text_en": "∠4",
          "fill": "#047857",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 162,
          "y": 166,
          "text_hi": "∠5",
          "text_en": "∠5",
          "fill": "#1E3A8A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 212,
          "y": 166,
          "text_hi": "∠6",
          "text_en": "∠6",
          "fill": "#047857",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 194,
          "y": 198,
          "text_hi": "∠7",
          "text_en": "∠7",
          "fill": "#1E3A8A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 144,
          "y": 198,
          "text_hi": "∠8",
          "text_en": "∠8",
          "fill": "#047857",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "rect",
          "x": 425,
          "y": 34,
          "width": 200,
          "height": 185,
          "rx": 10,
          "fill": "#F8FAFC",
          "stroke": "#059669",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 525,
          "y": 62,
          "text_hi": "F–Z–C सुपर नियम",
          "text_en": "F-Z-C Super Rule",
          "fill": "#047857",
          "fontSize": 14,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 525,
          "y": 94,
          "text_hi": "F (संगत): ∠1 = ∠5",
          "text_en": "F (Corresp): ∠1 = ∠5",
          "fill": "#1E3A8A",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 525,
          "y": 124,
          "text_hi": "Z (एकांतर): ∠3 = ∠5",
          "text_en": "Z (Alt Int): ∠3 = ∠5",
          "fill": "#B45309",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 525,
          "y": 154,
          "text_hi": "C (सह-अंतः): ∠4+∠5 = 180°",
          "text_en": "C (Co-int): ∠4+∠5 = 180°",
          "fill": "#B91C1C",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 525,
          "y": 188,
          "text_hi": "प्रमेय 6.6: l∥n, m∥n ⇒ l∥m",
          "text_en": "Thm 6.6: l∥n, m∥n => l∥m",
          "fill": "#334155",
          "fontSize": 11,
          "anchor": "middle",
          "bold": false
        }
      ]
    },
    "concept_md_hi": "### समांतर रेखाओं के 4 स्वर्णिम प्रमेय (प्रमेय 6.2 से 6.6)\n1. **संगत कोण अभिगृहीत (Axiom 6.3 & 6.4):** यदि $l \\parallel m$, तो संगत कोण बराबर होते हैं ($\\angle 1 = \\angle 5, \\angle 2 = \\angle 6$) — और विलोम भी सत्य है!\n2. **एकांतर अंतःकोण (प्रमेय 6.2 & 6.3):** यदि $l \\parallel m$, तो एकांतर अंतःकोण बराबर होते हैं ($\\angle 3 = \\angle 5, \\angle 4 = \\angle 6$)।\n3. **तिर्यक रेखा के एक ही ओर के अंतःकोण (प्रमेय 6.4 & 6.5):** यदि $l \\parallel m$, तो सह-अंतःकोणों का प्रत्येक युग्म **संपूरक** होता है ($\\angle 4 + \\angle 5 = 180^\\circ, \\angle 3 + \\angle 6 = 180^\\circ$)।\n4. **प्रमेय 6.6:** वे रेखाएँ जो एक ही रेखा के समांतर हों, परस्पर समांतर होती हैं ($l \\parallel n$ और $m \\parallel n \\implies l \\parallel m$)।",
    "concept_md_en": "### 4 Golden Parallel-Line Theorems (6.2 to 6.6)\n1. **Corresponding Angles (Axioms 6.3–6.4):** Equal $\\iff l \\parallel m$.\n2. **Alternate Interior Angles (Thms 6.2–6.3):** Equal $\\iff l \\parallel m$.\n3. **Co-Interior Angles (Thms 6.4–6.5):** Supplementary (sum $= 180^\\circ$) $\\iff l \\parallel m$.\n4. **Theorem 6.6:** Lines parallel to the same line are parallel to one another.",
    "exam_tip_hi": "जब दो समांतर रेखाओं के बीच कोई \"मुड़ा हुआ कोना\" (जैसे $PQ \\parallel ST$, NCERT Ex 6.2 Q4) दिखे, तो **उस मुड़े बिंदु से होकर एक अतिरिक्त समांतर रेखा खींच दें** — प्रश्न $3$ पंक्तियों में हल हो जाएगा!",
    "exam_tip_en": "Whenever a zig-zag angle sits between parallel lines (like Ex 6.2 Q4), **draw an auxiliary parallel line through the bend** — the angle splits cleanly in 3 lines!",
    "glossary_terms": [
      {
        "term_hi": "तिर्यक रेखा (Transversal)",
        "term_en": "Transversal Line",
        "pronunciation_hi": "तिर्-यक रे-खा",
        "definition_hi": "वह रेखा जो दो या अधिक रेखाओं को भिन्न बिंदुओं पर प्रतिच्छेद करती है।",
        "definition_en": "A line that intersects two or more lines at distinct points."
      },
      {
        "term_hi": "एकांतर अंतःकोण",
        "term_en": "Alternate Interior Angles",
        "pronunciation_hi": "ए-कां-तर अं-तः-कोण",
        "definition_hi": "तिर्यक रेखा के विपरीत ओर व दो रेखाओं के भीतर बनने वाले Z-आकृति के कोण; समांतर रेखाओं में ये बराबर होते हैं।",
        "definition_en": "Z-shaped interior angles on opposite sides of a transversal; equal when lines are parallel."
      }
    ],
    "quick_check": {
      "q_hi": "यदि दो समांतर रेखाओं को तिर्यक रेखा काटे और एक सह-अंतःकोण $75^\\circ$ हो, तो उसी ओर का दूसरा सह-अंतःकोण कितना होगा?",
      "q_en": "If one co-interior angle between parallel lines is $75^\\circ$, what is the other co-interior angle on the same side?",
      "answer_hi": "$180^\\circ - 75^\\circ = 105^\\circ$ (सह-अंतःकोण संपूरक होते हैं)।",
      "answer_en": "$180^\\circ - 75^\\circ = 105^\\circ$ (co-interior angles are supplementary)."
    }
  },
  {
    "id": "math9-6-sec3",
    "order": 3,
    "heading_hi": "3. त्रिभुज का कोण योग गुण (180°) तथा बहिष्कोण प्रमेय (प्रमेय 6.7 व 6.8)",
    "heading_en": "3. Angle Sum Property of a Triangle (180°) & Exterior Angle Theorem (6.7 & 6.8)",
    "analogy_hi": "किसी कागज़ का त्रिभुज काटकर उसके तीनों कोनों को फाड़िए और एक सीधी रेखा पर सटाकर रखिए — वे तीनों कोने मिलकर हमेशा एक **सीधा अर्धवृत्त ($180^\\circ$)** बनाते हैं! गणित में हम यही जादू शीर्ष $A$ से आधार $BC$ के समांतर रेखा खींचकर $4$ पंक्तियों में सिद्ध कर देते हैं!",
    "analogy_en": "Tear off the 3 corners of any paper triangle and line them up along a ruler — they ALWAYS form a straight angle of **$180^\\circ$**! In geometry, one parallel line through vertex $A$ proves this for every triangle in the universe!",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "प्रमेय 6.7 (∠A + ∠B + ∠C = 180°) सिद्ध करने के 4 चरण",
      "title_en": "4-Step Proof Pipeline for Theorem 6.7 (∠A + ∠B + ∠C = 180°)",
      "direction": "TB",
      "steps": [
        {
          "id": "t1",
          "label_hi": "चरण 1 (रचना): शीर्ष A से आधार BC के समांतर रेखा XAY खींचें",
          "label_en": "Step 1 (Construction): Draw line XAY through A parallel to BC",
          "detail_hi": "यहाँ XAY ∥ BC है",
          "detail_en": "Line XAY ∥ BC",
          "accent": "indigo"
        },
        {
          "id": "t2",
          "label_hi": "चरण 2 (सरल रेखा गुण): ∠XAB + ∠BAC + ∠YAC = 180°",
          "label_en": "Step 2 (Straight Line): ∠XAB + ∠BAC + ∠YAC = 180°",
          "detail_hi": "एक ही रेखा के एक ओर के कोणों का योग 180°",
          "detail_en": "Angles on a straight line sum to 180 deg",
          "accent": "amber"
        },
        {
          "id": "t3",
          "label_hi": "चरण 3 (एकांतर अंतःकोण): ∠XAB = ∠B तथा ∠YAC = ∠C",
          "label_en": "Step 3 (Alternate Interior): ∠XAB = ∠B and ∠YAC = ∠C",
          "detail_hi": "चूँकि XAY ∥ BC और AB, AC तिर्यक रेखाएँ हैं",
          "detail_en": "Since XAY ∥ BC with transversals AB, AC",
          "accent": "amber"
        },
        {
          "id": "t4",
          "label_hi": "चरण 4 (प्रतिस्थापन): ∠B + ∠A + ∠C = 180° (इति सिद्धम्!)",
          "label_en": "Step 4 (Substitute): ∠A + ∠B + ∠C = 180° (Q.E.D.!)",
          "detail_hi": "प्रत्येक त्रिभुज के तीनों कोणों का योग सदैव 180°",
          "detail_en": "True for every triangle in Euclidean geometry",
          "accent": "emerald"
        }
      ],
      "edges": [
        {
          "from": "t1",
          "to": "t2",
          "label_hi": "सरल रेखा",
          "label_en": "Straight line"
        },
        {
          "from": "t2",
          "to": "t3",
          "label_hi": "Z-कोण बराबर",
          "label_en": "Z-angles equal"
        },
        {
          "from": "t3",
          "to": "t4",
          "label_hi": "मान रखें",
          "label_en": "Substitute"
        }
      ]
    },
    "concept_md_hi": "### प्रमेय 6.8 — बहिष्कोण प्रमेय (Exterior Angle Property)\nयदि किसी त्रिभुज $PQR$ की भुजा $QR$ को $S$ तक बढ़ाया जाए, तो इस प्रकार बना बहिष्कोण $\\angle PRS$ दोनों अंतः अभिमुख कोणों ($\\angle P$ व $\\angle Q$) के योग के बराबर होता है:\n$$\\angle PRS = \\angle P + \\angle Q$$\n- **सरल प्रमाण:** $\\angle PRS + \\angle PRQ = 180^\\circ$ (रैखिक युग्म) तथा $\\angle P + \\angle Q + \\angle PRQ = 180^\\circ$ (कोण योग)। दोनों की तुलना करने पर $\\angle PRQ$ कट जाता है और **$\\angle PRS = \\angle P + \\angle Q$** सिद्ध हो जाता है!",
    "concept_md_en": "### Theorem 6.8 — Exterior Angle Property\nIf side $QR$ of $\\triangle PQR$ is produced to $S$, the exterior angle equals the sum of the two interior opposite angles:\n$$\\angle PRS = \\angle P + \\angle Q$$\nProof: Both $\\angle PRS + \\angle PRQ$ and $\\angle P + \\angle Q + \\angle PRQ$ equal $180^\\circ$; cancelling $\\angle PRQ$ proves the theorem instantly!",
    "exam_tip_hi": "NCERT Ex 6.3 Q6 (5-अंक का सुपर प्रश्न): यदि $\\angle PQR$ व बहिष्कोण $\\angle PRS$ के समद्विभाजक बिंदु $T$ पर मिलें, तो **$\\angle QTR = \\frac{1}{2}\\angle QPR$** — इसे केवल दो बार बहिष्कोण प्रमेय लगाकर $4$ पंक्तियों में सिद्ध किया जाता है!",
    "exam_tip_en": "NCERT Ex 6.3 Q6: Bisectors of $\\angle PQR$ and exterior $\\angle PRS$ meet at $T \\implies \\angle QTR = \\frac{1}{2}\\angle QPR$ — proved in 4 lines using Theorem 6.8 twice!",
    "glossary_terms": [
      {
        "term_hi": "बहिष्कोण (Exterior Angle)",
        "term_en": "Exterior Angle of a Triangle",
        "pronunciation_hi": "ब-हिष्-कोण",
        "definition_hi": "त्रिभुज की किसी एक भुजा को आगे बढ़ाने पर बाहर की ओर बनने वाला कोण, जो दोनों दूरस्थ अंतःकोणों के योग के बराबर होता है।",
        "definition_en": "The outside angle formed by extending one side of a triangle; equals the sum of the two remote interior angles."
      },
      {
        "term_hi": "कोण समद्विभाजक (Angle Bisector)",
        "term_en": "Angle Bisector",
        "pronunciation_hi": "कोण सम-द्वि-भा-जक",
        "definition_hi": "वह किरण जो किसी कोण को ठीक दो बराबर भागों में बाँटती है।",
        "definition_en": "A ray that divides a given angle into two equal halves."
      }
    ],
    "quick_check": {
      "q_hi": "यदि किसी त्रिभुज का बहिष्कोण $125^\\circ$ और एक अंतः अभिमुख कोण $55^\\circ$ हो, तो दूसरा अंतः अभिमुख कोण क्या होगा?",
      "q_en": "If an exterior angle of a triangle is $125^\\circ$ and one interior opposite angle is $55^\\circ$, find the other.",
      "answer_hi": "$125^\\circ - 55^\\circ = 70^\\circ$।",
      "answer_en": "$125^\\circ - 55^\\circ = 70^\\circ$."
    }
  },
  {
    "id": "math9-6-sec4",
    "order": 4,
    "heading_hi": "4. रेखाएँ और कोण के 5 अनिवार्य बोर्ड सूत्र एवं अनुपात ट्रिक्स",
    "heading_en": "4. Five Essential Lines & Angles Formulas & Ratio Tricks",
    "analogy_hi": "चाहे कोण $2:3$ अनुपात में संपूरक हों या $2:3:4$ अनुपात में त्रिभुज के भीतर हों — बस $x$ मानकर योग को $90^\\circ$, $180^\\circ$ या $360^\\circ$ के बराबर रखिए और सेकंडों में हर कोण पा लीजिए!",
    "analogy_en": "Whether angles are in a ratio for complements ($90^\\circ$), supplements/triangles ($180^\\circ$), or around a point ($360^\\circ$), assign $x$ and solve in seconds!",
    "visual_diagram": {
      "type": "FORMULA_CARD",
      "title_hi": "रेखाएँ और कोण — 5 अनिवार्य सूत्र कार्ड",
      "title_en": "Lines & Angles — 5 Essential Formula Cards",
      "formulas": [
        {
          "latex": "\\text{Complement}(\\theta) = 90^\\circ - \\theta, \\quad \\text{Supplement}(\\theta) = 180^\\circ - \\theta",
          "meaning_hi": "पूरक व संपूरक कोण निकालने के सूत्र",
          "meaning_en": "Complementary and supplementary angle formulas",
          "example_hi": "35° का पूरक = 55°; 110° का संपूरक = 70°",
          "example_en": "Complement of 35 deg = 55 deg; Supplement of 110 deg = 70 deg"
        },
        {
          "latex": "\\text{Reflex}(\\theta) = 360^\\circ - \\theta",
          "meaning_hi": "प्रतिवर्ती कोण (Reflex Angle) का सूत्र",
          "meaning_en": "Formula for reflex angle",
          "example_hi": "60° का प्रतिवर्ती कोण = 300°",
          "example_en": "Reflex of 60 deg = 300 deg"
        },
        {
          "latex": "\\angle 1 + \\angle 2 = 180^\\circ \\; (\\text{Linear Pair / Co-interior})",
          "meaning_hi": "रैखिक युग्म व समांतर रेखाओं के सह-अंतःकोण",
          "meaning_en": "Linear pair & co-interior angles sum to 180 deg",
          "example_hi": "यदि एक कोण 48°, तो संलग्न रैखिक युग्म = 132°",
          "example_en": "If one angle is 48 deg, adjacent linear pair = 132 deg"
        },
        {
          "latex": "\\angle A + \\angle B + \\angle C = 180^\\circ, \\quad \\angle_{\\text{ext}} = \\angle A + \\angle B",
          "meaning_hi": "त्रिभुज का कोण योग गुण व बहिष्कोण प्रमेय",
          "meaning_en": "Triangle angle sum & exterior angle property",
          "example_hi": "अनुपात 2:3:4 ⇒ 40°, 60°, 80°",
          "example_en": "Ratio 2:3:4 => 40 deg, 60 deg, 80 deg"
        }
      ]
    },
    "concept_md_hi": "### कोण समद्विभाजक का त्वरित सूत्र (Ex 6.3 Example 8 & Q6)\n- यदि $\\triangle ABC$ में $\\angle B$ व $\\angle C$ के **अंतः समद्विभाजक** $O$ पर मिलें, तो $\\angle BOC = 90^\\circ + \\frac{1}{2}\\angle A$।\n- यदि बाह्य समद्विभाजक $O$ पर मिलें (NCERT Example 8), तो **$\\angle BOC = 90^\\circ - \\frac{1}{2}\\angle A$**।",
    "concept_md_en": "### Angle Bisector Shortcut Formulas (NCERT Example 8)\n- Internal bisectors of $\\angle B, \\angle C$ meet at $O \\implies \\angle BOC = 90^\\circ + \\frac{1}{2}\\angle A$.\n- External bisectors meet at $O \\implies \\angle BOC = 90^\\circ - \\frac{1}{2}\\angle A$.",
    "exam_tip_hi": "एक ही बिंदु के चारों ओर बने सभी कोणों का योग सदैव **$360^\\circ$** होता है (जैसे Ex 6.1 Q4 में $x + y + w + z = 360^\\circ$ से $x + y = 180^\\circ$ सिद्ध करना)!",
    "exam_tip_en": "Angles all around a single point always sum to **$360^\\circ$** — the key step in Ex 6.1 Q4!",
    "glossary_terms": [
      {
        "term_hi": "पूरक कोण (Complementary)",
        "term_en": "Complementary Angles",
        "pronunciation_hi": "पू-रक कोण",
        "definition_hi": "ऐसे दो कोण जिनका योग ठीक $90^\\circ$ (एक समकोण) हो।",
        "definition_en": "Two angles whose measures add up to exactly $90^\\circ$."
      },
      {
        "term_hi": "संपूरक कोण (Supplementary)",
        "term_en": "Supplementary Angles",
        "pronunciation_hi": "सं-पू-रक कोण",
        "definition_hi": "ऐसे दो कोण जिनका योग ठीक $180^\\circ$ (दो समकोण) हो।",
        "definition_en": "Two angles whose measures add up to exactly $180^\\circ$."
      }
    ],
    "quick_check": {
      "q_hi": "यदि किसी त्रिभुज के कोण $1:2:3$ अनुपात में हों, तो वह किस प्रकार का त्रिभुज होगा?",
      "q_en": "If the angles of a triangle are in ratio $1:2:3$, what type of triangle is it?",
      "answer_hi": "$x + 2x + 3x = 180^\\circ \\implies x = 30^\\circ$, अतः कोण $30^\\circ, 60^\\circ, 90^\\circ$ — यह एक **समकोण त्रिभुज** है!",
      "answer_en": "Angles are $30^\\circ, 60^\\circ, 90^\\circ$ — it is a **right-angled triangle**!"
    }
  },
  {
    "id": "math9-6-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (NCERT/SCERT बिहार) के संपूर्ण अभ्यास हल एवं मुख्य उदाहरण (Ex 6.1–6.3)",
    "heading_en": "5. Complete NCERT / SCERT Bihar Textbook Exercises & Solved Examples (Ex 6.1–6.3)",
    "analogy_hi": "प्रश्नावली 6.1, 6.2 और 6.3 के सभी प्रमुख आकृति-आधारित प्रश्नों के सटीक हल और प्रयुक्त प्रमेय नीचे सारणी में दिए गए हैं!",
    "analogy_en": "All key figure-based questions from NCERT/SCERT Exercises 6.1, 6.2, and 6.3 are solved with theorems below!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "NCERT/SCERT प्रश्नावली 6.1 से 6.3 — संपूर्ण अभ्यास हल कुंजी",
      "title_en": "NCERT/SCERT Exercises 6.1 to 6.3 — Complete Solution Key",
      "headers_hi": [
        "प्रश्नावली",
        "मुख्य पाठ्यपुस्तक प्रश्न",
        "प्रयुक्त नियम / प्रमेय",
        "सटीक अंतिम उत्तर"
      ],
      "headers_en": [
        "Exercise",
        "Key Textbook Problem",
        "Rule / Theorem Used",
        "Exact Final Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "Ex 6.1 Q1",
            "∠AOC + ∠BOE = 70°, ∠BOD = 40°; ∠BOE व प्रतिवर्ती ∠COE",
            "शीर्षाभिमुख व रैखिक युग्म",
            "∠BOE = 30°, प्रतिवर्ती ∠COE = 250°"
          ],
          "cells_en": [
            "Ex 6.1 Q1",
            "∠AOC + ∠BOE = 70°, ∠BOD = 40°; find ∠BOE & reflex ∠COE",
            "Vertically opp & linear pair",
            "∠BOE = 30°, reflex ∠COE = 250°"
          ]
        },
        {
          "cells_hi": [
            "Ex 6.1 Q2",
            "∠POY = 90°, a : b = 2 : 3; c ज्ञात करें",
            "a+b = 90° ⇒ a=36°, b=54°; b+c=180°",
            "c = 126°"
          ],
          "cells_en": [
            "Ex 6.1 Q2",
            "∠POY = 90°, a : b = 2 : 3; find c",
            "a+b = 90° => b = 54°; b+c = 180°",
            "c = 126°"
          ]
        },
        {
          "cells_hi": [
            "Ex 6.1 Q5",
            "OR ⊥ PQ पर किरण OS; सिद्ध करें ∠ROS = (1/2)(∠QOS − ∠POS)",
            "∠QOS − ∠ROS = 90° = ∠POS + ∠ROS",
            "2∠ROS = ∠QOS − ∠POS (सिद्ध)"
          ],
          "cells_en": [
            "Ex 6.1 Q5",
            "OR ⊥ PQ with ray OS; prove ∠ROS = (1/2)(∠QOS - ∠POS)",
            "∠QOS - ∠ROS = 90° = ∠POS + ∠ROS",
            "2∠ROS = ∠QOS - ∠POS (Proved)"
          ]
        },
        {
          "cells_hi": [
            "Ex 6.2 Q2",
            "AB ∥ CD ∥ EF, y : z = 3 : 7; x ज्ञात करें",
            "x = z (एकांतर) तथा x + y = 180°",
            "x = 126°"
          ],
          "cells_en": [
            "Ex 6.2 Q2",
            "AB ∥ CD ∥ EF, y : z = 3 : 7; find x",
            "x = z (alternate) and x + y = 180°",
            "x = 126°"
          ]
        },
        {
          "cells_hi": [
            "Ex 6.2 Q4",
            "PQ ∥ ST, ∠PQR = 110°, ∠RST = 130°; ∠QRS = ?",
            "R से समांतर रेखा खींचकर सह-अंतःकोण 70° व 50°",
            "∠QRS = 180° − 120° = 60°"
          ],
          "cells_en": [
            "Ex 6.2 Q4",
            "PQ ∥ ST, ∠PQR = 110°, ∠RST = 130°; find ∠QRS",
            "Parallel line through R gives 70° & 50°",
            "∠QRS = 60°"
          ]
        },
        {
          "cells_hi": [
            "Ex 6.2 Q5",
            "AB ∥ CD, ∠APQ = 50°, ∠PRD = 127°; x, y = ?",
            "एकांतर अंतःकोण x = 50°; 50° + y = 127°",
            "x = 50°, y = 77°"
          ],
          "cells_en": [
            "Ex 6.2 Q5",
            "AB ∥ CD, ∠APQ = 50°, ∠PRD = 127°; find x, y",
            "Alternate x = 50°; 50° + y = 127°",
            "x = 50°, y = 77°"
          ]
        },
        {
          "cells_hi": [
            "Ex 6.3 Q1",
            "△PQR में बहिष्कोण ∠SPR = 135°, ∠PQT = 110°; ∠PRQ = ?",
            "रैखिक युग्म से ∠P=45°, ∠Q=70° ⇒ 180°−115°",
            "∠PRQ = 65°"
          ],
          "cells_en": [
            "Ex 6.3 Q1",
            "In △PQR, ∠SPR = 135°, ∠PQT = 110°; find ∠PRQ",
            "Linear pairs give ∠P=45°, ∠Q=70°",
            "∠PRQ = 65°"
          ]
        },
        {
          "cells_hi": [
            "Ex 6.3 Q6",
            "∠PQR व ∠PRS के समद्विभाजक T पर मिलें; सिद्ध करें ∠QTR = (1/2)∠QPR",
            "△PQR व △TQR में बहिष्कोण प्रमेय 6.8",
            "∠QTR = (1/2)∠QPR (सिद्ध)"
          ],
          "cells_en": [
            "Ex 6.3 Q6",
            "Bisectors of ∠PQR & ∠PRS meet at T; prove ∠QTR = (1/2)∠QPR",
            "Apply Exterior Angle Thm 6.8 twice",
            "∠QTR = (1/2)∠QPR (Proved)"
          ]
        }
      ]
    },
    "concept_md_hi": "### Ex 6.2 Q4 का स्मार्ट हल ($PQ \\parallel ST, \\angle PQR = 110^\\circ, \\angle RST = 130^\\circ$)\n- बिंदु $R$ से होकर $ST$ के समांतर रेखा $XY$ खींचें (अतः $XY \\parallel PQ$ भी)।\n- $\\angle PQR + \\angle QRX = 180^\\circ \\implies \\angle QRX = 180^\\circ - 110^\\circ = 70^\\circ$ (सह-अंतःकोण)।\n- $\\angle RST + \\angle SRY = 180^\\circ \\implies \\angle SRY = 180^\\circ - 130^\\circ = 50^\\circ$ (सह-अंतःकोण)।\n- सरल रेखा $XY$ पर: $70^\\circ + \\angle QRS + 50^\\circ = 180^\\circ \\implies \\angle QRS = 60^\\circ$!",
    "concept_md_en": "### Clean Solution of Ex 6.2 Q4\nDraw $XY \\parallel ST$ through $R$ (so $XY \\parallel PQ$). Co-interior angles give $\\angle QRX = 180^\\circ - 110^\\circ = 70^\\circ$ and $\\angle SRY = 180^\\circ - 130^\\circ = 50^\\circ$. Straight line $XY$ yields $\\angle QRS = 180^\\circ - 70^\\circ - 50^\\circ = 60^\\circ$!",
    "exam_tip_hi": "Ex 6.1 Q5 ($\\angle ROS = \\frac{1}{2}(\\angle QOS - \\angle POS)$) और Ex 6.3 Q6 ($\\angle QTR = \\frac{1}{2}\\angle QPR$) कक्षा 9 के दो सबसे प्रसिद्ध सिद्ध करने वाले प्रश्न हैं — दोनों को अभ्यास से पक्का कर लें!",
    "exam_tip_en": "Ex 6.1 Q5 and Ex 6.3 Q6 are the two most famous proof problems in Chapter 6 — practice both!",
    "glossary_terms": [
      {
        "term_hi": "सह-अंतःकोण (Co-interior Angles)",
        "term_en": "Co-interior / Consecutive Interior Angles",
        "pronunciation_hi": "सह-अं-तः-कोण",
        "definition_hi": "तिर्यक रेखा के एक ही ओर बने दो अंतःकोण जिनका योग समांतर रेखाओं में $180^\\circ$ होता है।",
        "definition_en": "Interior angles on the same side of a transversal; supplementary when lines are parallel."
      },
      {
        "term_hi": "संगत कोण (Corresponding Angles)",
        "term_en": "Corresponding Angles",
        "pronunciation_hi": "सं-गत कोण",
        "definition_hi": "दो रेखाओं व तिर्यक रेखा के सापेक्ष समान स्थिति (F-आकृति) में स्थित कोण; समांतर रेखाओं में ये बराबर होते हैं।",
        "definition_en": "Angles occupying matching positions (F-shape) relative to two lines and a transversal; equal for parallel lines."
      }
    ],
    "quick_check": {
      "q_hi": "यदि दो रेखाएँ $AB$ व $CD$ बिंदु $O$ पर काटें और $\\angle AOC = 55^\\circ$ हो, तो $\\angle BOD$ और $\\angle AOD$ कितने होंगे?",
      "q_en": "If lines $AB$ and $CD$ intersect at $O$ with $\\angle AOC = 55^\\circ$, find $\\angle BOD$ and $\\angle AOD$.",
      "answer_hi": "$\\angle BOD = 55^\\circ$ (शीर्षाभिमुख) तथा $\\angle AOD = 180^\\circ - 55^\\circ = 125^\\circ$ (रैखिक युग्म)।",
      "answer_en": "$\\angle BOD = 55^\\circ$ (vertically opposite) and $\\angle AOD = 125^\\circ$ (linear pair)."
    }
  },
  {
    "id": "math9-6-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड कक्षा 9 वार्षिक परीक्षा प्रश्न बैंक एवं मॉडल प्रश्नोत्तर",
    "heading_en": "6. Bihar Board Class 9 Annual Exam Question Bank & Model Q&A",
    "analogy_hi": "ज्यामिति के प्रमेयों से डरने की ज़रूरत नहीं — \"दिया है → सिद्ध करना है → रचना → उपपत्ति\" के 4 साँचे में लिखने पर प्रमेय में पूरे $5/5$ अंक मिलते हैं!",
    "analogy_en": "Writing every theorem in the 4-part template (Given -> To Prove -> Construction -> Proof) makes geometry proofs an assured $5/5$!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB कक्षा 9 वार्षिक परीक्षा — रेखाएँ और कोण मॉडल प्रश्न बैंक",
      "title_en": "BSEB Class 9 Annual Exam — Lines & Angles Model Question Bank",
      "headers_hi": [
        "श्रेणी",
        "संभावित परीक्षा प्रश्न",
        "अंक",
        "तुरंत जाँच कुंजी"
      ],
      "headers_en": [
        "Category",
        "High-Yield Exam Question",
        "Marks",
        "Instant Answer Key"
      ],
      "rows": [
        {
          "cells_hi": [
            "OMR 1",
            "35° का पूरक कोण तथा 110° का संपूरक कोण क्या होगा?",
            "1M",
            "पूरक = 55°, संपूरक = 70°"
          ],
          "cells_en": [
            "OMR 1",
            "Complement of 35 deg and supplement of 110 deg?",
            "1M",
            "55 deg and 70 deg"
          ]
        },
        {
          "cells_hi": [
            "OMR 2",
            "60° कोण का प्रतिवर्ती (Reflex) कोण कितना होगा?",
            "1M",
            "360° − 60° = 300°"
          ],
          "cells_en": [
            "OMR 2",
            "Reflex angle of 60 deg?",
            "1M",
            "360 - 60 = 300 deg"
          ]
        },
        {
          "cells_hi": [
            "OMR 3",
            "त्रिभुज के कोण 2:3:4 अनुपात में हैं; सबसे बड़ा कोण?",
            "1M",
            "80° (40°, 60°, 80°)"
          ],
          "cells_en": [
            "OMR 3",
            "Triangle angles in ratio 2:3:4; largest angle?",
            "1M",
            "80 deg (40, 60, 80)"
          ]
        },
        {
          "cells_hi": [
            "लघु (2M)",
            "AB, CD बिंदु O पर काटें; ∠AOC+∠BOE=70°, ∠BOD=40°; ∠BOE व प्रतिवर्ती ∠COE",
            "2M",
            "∠BOE = 30°, प्रतिवर्ती ∠COE = 250°"
          ],
          "cells_en": [
            "Short (2M)",
            "AB, CD meet at O; ∠AOC+∠BOE=70°, ∠BOD=40°; find ∠BOE & reflex ∠COE",
            "2M",
            "∠BOE = 30°, reflex ∠COE = 250°"
          ]
        },
        {
          "cells_hi": [
            "दीर्घ (5M)",
            "सिद्ध करें त्रिभुज के तीनों कोणों का योग 180° है + 2:3:4 कोण ज्ञात करें।",
            "5M",
            "समांतर रेखा रचना + 40°, 60°, 80°"
          ],
          "cells_en": [
            "Long (5M)",
            "Prove triangle angle sum = 180 deg + solve 2:3:4 ratio.",
            "5M",
            "Parallel line proof + 40, 60, 80 deg"
          ]
        }
      ]
    },
    "concept_md_hi": "### प्रमेय लिखने का गोल्डन फॉर्मेट\n1. स्वच्छ पेंसिल से नामांकित आकृति बनाएँ।\n2. **दिया है (Given)**, **सिद्ध करना है (To Prove)**, **रचना (Construction)** और **उपपत्ति (Proof)** — चारों शीर्षक स्पष्ट लिखें।\n3. हर समीकरण के दाईं ओर कारण (रैखिक युग्म / एकांतर अंतःकोण / शीर्षाभिमुख कोण) कोष्ठक में अवश्य लिखें।",
    "concept_md_en": "### Golden Theorem Format\nDraw a neat labeled figure, write Given / To Prove / Construction / Proof clearly, and justify every angle equality in parentheses!",
    "exam_tip_hi": "यदि दो समांतर रेखाओं के एकांतर कोण $(3x - 20)^\\circ$ और $(2x + 10)^\\circ$ हों, तो उन्हें सीधे बराबर रखें ($3x - 20 = 2x + 10 \\implies x = 30$); जबकि यदि वे सह-अंतःकोण हों, तो उनका योग $= 180^\\circ$ रखें!",
    "exam_tip_en": "Alternate/corresponding angles: set them EQUAL; co-interior/linear-pair angles: set their SUM $= 180^\\circ$!",
    "glossary_terms": [
      {
        "term_hi": "आसन्न कोण (Adjacent Angles)",
        "term_en": "Adjacent Angles",
        "pronunciation_hi": "आ-सन्न कोण",
        "definition_hi": "दो कोण जिनका एक उभयनिष्ठ शीर्ष, एक उभयनिष्ठ भुजा हो और गैर-उभयनिष्ठ भुजाएँ विपरीत ओर हों।",
        "definition_en": "Two angles sharing a common vertex and common arm with non-common arms on opposite sides."
      },
      {
        "term_hi": "अंतः अभिमुख कोण",
        "term_en": "Interior Opposite Angles",
        "pronunciation_hi": "अं-तः अ-भि-मुख कोण",
        "definition_hi": "त्रिभुज के किसी बहिष्कोण से दूर स्थित दोनों अंतःकोण जिनका योग बहिष्कोण के बराबर होता है।",
        "definition_en": "The two interior angles remote from a given exterior angle of a triangle."
      }
    ],
    "quick_check": {
      "q_hi": "उस कोण की माप क्या है जो अपने संपूरक कोण के बराबर होता है?",
      "q_en": "What is the measure of an angle equal to its own supplement?",
      "answer_hi": "$x + x = 180^\\circ \\implies x = 90^\\circ$।",
      "answer_en": "$x + x = 180^\\circ \\implies x = 90^\\circ$."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [
    {
      "latex": "\\angle 1 + \\angle 2 = 180^\\circ \\; (\\text{Linear Pair / Co-interior})",
      "label_hi": "रैखिक युग्म व सह-अंतःकोण योग",
      "label_en": "Linear Pair & Co-Interior Sum",
      "when_to_use_hi": "एक रेखा पर आसन्न कोण या समांतर रेखाओं के बीच C-कोण हल करने में",
      "when_to_use_en": "Solving straight-line adjacent or co-interior angle problems"
    },
    {
      "latex": "\\text{Reflex}(\\theta) = 360^\\circ - \\theta",
      "label_hi": "प्रतिवर्ती कोण (Reflex Angle)",
      "label_en": "Reflex Angle Formula",
      "when_to_use_hi": "Ex 6.1 Q1 व प्रतिवर्ती कोण प्रश्नों में",
      "when_to_use_en": "Computing reflex angles like reflex ∠COE"
    },
    {
      "latex": "\\angle A + \\angle B + \\angle C = 180^\\circ",
      "label_hi": "त्रिभुज का कोण योग गुण (प्रमेय 6.7)",
      "label_en": "Triangle Angle Sum Property (Theorem 6.7)",
      "when_to_use_hi": "त्रिभुज के अज्ञात कोण व अनुपात प्रश्न हल करने में",
      "when_to_use_en": "Finding unknown or ratio-based angles of a triangle"
    },
    {
      "latex": "\\angle_{\\text{ext}} = \\angle_1 + \\angle_2",
      "label_hi": "बहिष्कोण प्रमेय (प्रमेय 6.8)",
      "label_en": "Exterior Angle Theorem (Theorem 6.8)",
      "when_to_use_hi": "त्रिभुज के बाह्य कोण व Ex 6.3 Q6 प्रमाण में",
      "when_to_use_en": "Evaluating exterior angles and proving angle-bisector results"
    }
  ],
  "key_dates_or_facts": [
    {
      "tag": "F-Z-C",
      "fact_hi": "समांतर रेखाओं में F (संगत) बराबर, Z (एकांतर) बराबर, C (सह-अंतः) योग = 180°।",
      "fact_en": "Parallel lines: F (corresponding) equal, Z (alternate) equal, C (co-interior) sum = 180 deg."
    },
    {
      "tag": "45° & 90°",
      "fact_hi": "45° अपने पूरक के बराबर और 90° अपने संपूरक के बराबर होता है।",
      "fact_en": "45 deg equals its complement; 90 deg equals its supplement."
    },
    {
      "tag": "Thm 6.1",
      "fact_hi": "प्रतिच्छेदी रेखाओं के शीर्षाभिमुख कोण सदैव बराबर होते हैं।",
      "fact_en": "Vertically opposite angles formed by intersecting lines are always equal."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "सह-अंतःकोणों (C-आकृति) को भी बराबर रख देना।",
      "mistake_en": "Setting co-interior angles equal instead of summing them to 180 deg.",
      "fix_hi": "याद रखें: संगत (F) व एकांतर (Z) बराबर होते हैं, जबकि सह-अंतः (C) का योग 180° होता है!",
      "fix_en": "Corresponding (F) & Alternate (Z) are equal, whereas Co-interior (C) sum to 180 deg!"
    },
    {
      "mistake_hi": "प्रतिवर्ती कोण पूछने पर केवल 110° लिखकर छोड़ देना (360° से न घटाना)।",
      "mistake_en": "Leaving the acute/obtuse angle instead of subtracting from 360 deg for reflex angle.",
      "fix_hi": "प्रतिवर्ती कोण सदैव 180° से 360° के बीच होता है: 360° − 110° = 250°!",
      "fix_en": "A reflex angle always lies between 180 and 360 deg: 360 - 110 = 250 deg!"
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "पूरक, संपूरक, प्रतिवर्ती व अनुपात OMR प्रश्न",
      "topic_en": "Complement, Supplement, Reflex & Ratio MCQs",
      "years": [
        "Model 2023",
        "Model 2024",
        "Model 2025"
      ],
      "expected_marks": 3
    },
    {
      "topic_hi": "समांतर रेखा व तिर्यक रेखा (Ex 6.1–6.2)",
      "topic_en": "Parallel Lines & Transversal Problems",
      "years": [
        "Model 2023",
        "Model 2024",
        "Model 2025"
      ],
      "expected_marks": 2
    },
    {
      "topic_hi": "प्रमेय 6.7 (त्रिभुज कोण योग 180°) व बहिष्कोण प्रमेय",
      "topic_en": "Theorem 6.7 Proof & Exterior Angle Property",
      "years": [
        "Model 2024",
        "Model 2025"
      ],
      "expected_marks": 3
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
  'bseb-9-math-ch6',
  3,
  'छात्र रैखिक युग्म व शीर्षाभिमुख कोण प्रमेय सिद्ध कर सकेंगे, समांतर रेखाओं के संगत/एकांतर/सह-अंतःकोण नियम लागू कर सकेंगे तथा त्रिभुज कोण योग 180° व बहिष्कोण प्रमेय सिद्ध कर सकेंगे।',
  'Students will prove Vertically Opposite Angles, apply F-Z-C parallel line laws, and prove Triangle Angle Sum (180 deg) and Exterior Angle Theorems.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "कोणों के प्रकार, पूरक-संपूरक, रैखिक युग्म व प्रमेय 6.1",
    "phase_en": "Angle Types, Linear Pair & Vertically Opposite Theorem 6.1",
    "teacher_action_hi": "दो लकड़ी की छड़ियों को क्रॉस करके शीर्षाभिमुख कोण और रैखिक युग्म दिखाएँ; प्रमेय 6.1 का 4-पंक्ति प्रमाण व Ex 6.1 Q1 हल कराएँ।",
    "teacher_action_en": "Cross two wooden sticks to demonstrate linear pairs and vertically opposite angles; prove Theorem 6.1 and solve Ex 6.1 Q1.",
    "student_check_hi": "पूछें: 35° का पूरक, 110° का संपूरक और 60° का प्रतिवर्ती कोण क्या हैं?",
    "student_check_en": "Check: Find complement of 35 deg, supplement of 110 deg, and reflex of 60 deg."
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "समांतर रेखाएँ व तिर्यक रेखा — F, Z, C कोड एवं Ex 6.2",
    "phase_en": "Parallel Lines & Transversal — F-Z-C Code & Ex 6.2",
    "teacher_action_hi": "रंगीन चाक से बोर्ड पर F (संगत), Z (एकांतर) और C (सह-अंतः) आकृतियाँ उभारें; फिर Ex 6.2 Q4 (सहायक समांतर रेखा रचना) हल कराएँ।",
    "teacher_action_en": "Highlight F, Z, and C angle shapes with colored chalk on parallel lines, then solve Ex 6.2 Q4 via auxiliary parallel line.",
    "student_check_hi": "यदि एकांतर अंतःकोण (3x − 20)° व (2x + 10)° हों तो x निकलवाएँ।",
    "student_check_en": "Have students solve 3x - 20 = 2x + 10 for alternate interior angles."
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "कागज़ मोड़ गतिविधि से प्रमेय 6.7 (180°) व बहिष्कोण प्रमेय 6.8",
    "phase_en": "Paper-Tear Activity to Theorem 6.7 (180°) & Exterior Angle Theorem 6.8",
    "teacher_action_hi": "कागज़ के त्रिभुज के तीनों कोने फाड़कर एक सीधी रेखा पर जोड़कर 180° दिखाएँ; फिर समांतर रेखा रचना द्वारा प्रमेय 6.7 व बहिष्कोण प्रमेय सिद्ध करें।",
    "teacher_action_en": "Tear off 3 corners of a paper triangle to form a straight 180 deg line, then formally prove Theorems 6.7 and 6.8.",
    "student_check_hi": "पूछें: 2:3:4 अनुपात वाले त्रिभुज के तीनों कोण क्या होंगे?",
    "student_check_en": "Ask: Find all three angles of a triangle with ratio 2:3:4."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड कुंजी (रेखाएँ और कोण)",
    "heading_en": "Blackboard Key (Lines and Angles)",
    "points_hi": [
      "पूरक = 90° | संपूरक = 180° | प्रतिवर्ती = 360° − θ | रैखिक युग्म = 180°",
      "प्रमेय 6.1: शीर्षाभिमुख कोण बराबर | समांतर रेखा: F (संगत) =, Z (एकांतर) =, C (सह-अंतः) = 180°",
      "प्रमेय 6.7: ∠A + ∠B + ∠C = 180° (रचना: शीर्ष A से BC के समांतर रेखा)",
      "प्रमेय 6.8: बहिष्कोण = दोनों अंतः अभिमुख कोणों का योग"
    ],
    "points_en": [
      "Comp = 90 deg | Supp = 180 deg | Reflex = 360 - theta | Linear pair = 180 deg",
      "Thm 6.1: Vertically opp equal | Parallel: F (corresp)=, Z (alt)=, C (co-int)=180 deg",
      "Thm 6.7: ∠A + ∠B + ∠C = 180 deg (draw parallel line through A)",
      "Thm 6.8: Exterior angle = sum of two interior opposite angles"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "कागज़ का त्रिभुज 180° सत्यापन प्रयोग",
    "title_en": "Paper Triangle 180° Corner-Tear Experiment",
    "materials_hi": "कॉपी का एक पन्ना और स्केल",
    "materials_en": "A notebook sheet and ruler",
    "steps_hi": "हर छात्र अपनी पसंद का कोई भी त्रिभुज (न्यून, अधिक या समकोण) कागज़ पर काटकर तीनों कोनों पर 1, 2, 3 लिखेगा, उन्हें फाड़कर कॉपी की सीधी पंक्ति पर सटाकर रखेगा और देखेगा कि हर त्रिभुज का योग ठीक 180° आता है!",
    "steps_en": "Each student cuts any triangle (acute, obtuse, or right), labels corners 1, 2, 3, tears them off, and aligns them along a ruled line to witness 180 deg firsthand!"
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "40°, 65°, 82° के पूरक कोण तथा 105°, 130° के संपूरक कोण ज्ञात करें।",
    "task_en": "Find complements of 40°, 65°, 82° and supplements of 105°, 130°."
  },
  {
    "level": "BOARD",
    "task_hi": "NCERT Ex 6.1 Q1 व Ex 6.2 Q4 को कारण सहित अपनी कॉपी में हल करें।",
    "task_en": "Solve NCERT Ex 6.1 Q1 and Ex 6.2 Q4 with full angle justifications."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "सिद्ध करें कि त्रिभुज के तीनों कोणों का योग 180° होता है तथा Ex 6.3 Q6 (∠QTR = (1/2)∠QPR) सिद्ध करें।",
    "task_en": "Prove Theorem 6.7 (angle sum = 180 deg) and Ex 6.3 Q6 (∠QTR = (1/2)∠QPR)."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र सोचते हैं कि किन्हीं भी दो रेखाओं को तिर्यक रेखा काटने पर संगत कोण बराबर हो जाते हैं।",
    "misconception_en": "Students assume corresponding or alternate angles are always equal for ANY two lines.",
    "correction_hi": "असमांतर रेखाओं का चित्र बनाकर दिखाएँ कि ये कोण केवल तभी बराबर होते हैं जब दोनों रेखाएँ समांतर (l ∥ m) हों।",
    "correction_en": "Draw non-parallel lines with a transversal to stress that equal angles hold ONLY when the lines are parallel."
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
    '10000027-0006-4000-8000-000000000001', 'bseb-9-math', 'bseb-9-math-ch6', 'Parallel Lines F-Z-C Rules', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Class 9',
    'जब दो समांतर रेखाओं को एक तिर्यक रेखा काटती है, तो संगत, एकांतर व सह-अंतःकोणों में क्या संबंध होता है?',
    'State the relations for corresponding, alternate interior, and co-interior angles on parallel lines.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "दो समांतर रेखाओं को तिर्यक रेखा काटने पर संगत (F), एकांतर अंतः (Z) और सह-अंतः (C) कोणों के नियम बताएँ।",
  "front_en": "State the F (corresponding), Z (alternate interior), and C (co-interior) angle rules for parallel lines.",
  "back_hi": "संगत कोण (F) = बराबर | एकांतर अंतःकोण (Z) = बराबर | तिर्यक रेखा के एक ही ओर के अंतःकोण (C) = संपूरक (योग 180°)।",
  "back_en": "Corresponding (F) = Equal | Alternate interior (Z) = Equal | Co-interior (C) = Supplementary (sum 180 deg).",
  "mnemonic_hi": "F और Z बराबर, C का जोड़ 180°!",
  "mnemonic_en": "F and Z are Equal; C sums to 180 deg!",
  "formula_latex": "l \\parallel m \\implies \\angle_1 = \\angle_5,\\; \\angle_3 = \\angle_5,\\; \\angle_4 + \\angle_5 = 180^\\circ"
}$json$::jsonb,
    true
  ),
  (
    '10000027-0006-4000-8000-000000000002', 'bseb-9-math', 'bseb-9-math-ch6', 'Triangle Angle Sum & Exterior Angle', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Class 9',
    'त्रिभुज के कोण योग गुण (प्रमेय 6.7) और बहिष्कोण प्रमेय (प्रमेय 6.8) के कथन क्या हैं?',
    'State the Angle Sum Property (Theorem 6.7) and Exterior Angle Theorem (Theorem 6.8) of a triangle.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "त्रिभुज के तीनों अंतःकोणों का योग तथा बहिष्कोण प्रमेय का सूत्र लिखें।",
  "front_en": "Write the sum of interior angles and the Exterior Angle Theorem for a triangle.",
  "back_hi": "प्रमेय 6.7: ∠A + ∠B + ∠C = 180°। प्रमेय 6.8: त्रिभुज का बहिष्कोण = दोनों अंतः अभिमुख कोणों का योग (∠ext = ∠1 + ∠2)।",
  "back_en": "Thm 6.7: ∠A + ∠B + ∠C = 180 deg. Thm 6.8: Exterior angle equals sum of the two interior opposite angles.",
  "mnemonic_hi": "भीतर तीनों = 180°; बाहर का कोण = अंदर के दो दूर कोणों का जोड़!",
  "mnemonic_en": "Inside three = 180 deg; outside angle = sum of the two far inside angles!",
  "formula_latex": "\\angle A + \\angle B + \\angle C = 180^\\circ, \\qquad \\angle_{\\text{ext}} = \\angle_1 + \\angle_2"
}$json$::jsonb,
    true
  ),
  (
    '10000027-0006-4000-8000-000000000003', 'bseb-9-math', 'bseb-9-math-ch6', 'Angle Definitions Match', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB Class 9',
    'प्रत्येक कोण युग्म/प्रकार को उसके सटीक माप या योग से मिलाएँ:',
    'Match each angle type or pair with its exact measure or sum:',
    NULL, NULL,
    'पूरक 90°, संपूरक 180°, प्रतिवर्ती 180°–360° और पूर्ण कोण 360° याद रखें।', 'Recall complementary 90 deg, supplementary 180 deg, reflex 180-360 deg, vertically opposite equal.',
    'चारों मानक कोण संबंध 1:1 मेल खाते हैं।', 'All four standard angle relations match accurately.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "सही कोण संबंध जोड़े मिलाएँ",
  "instruction_en": "Match each angle concept to its exact property",
  "pairs": [
    {
      "id": "la-m1",
      "left_hi": "पूरक कोण युग्म (Complementary)",
      "left_en": "Complementary angles",
      "right_hi": "योग = 90°",
      "right_en": "Sum = 90 deg"
    },
    {
      "id": "la-m2",
      "left_hi": "रैखिक युग्म (Linear Pair)",
      "left_en": "Linear pair of angles",
      "right_hi": "योग = 180°",
      "right_en": "Sum = 180 deg"
    },
    {
      "id": "la-m3",
      "left_hi": "प्रतिवर्ती कोण (Reflex Angle)",
      "left_en": "Reflex angle",
      "right_hi": "180° से बड़ा, 360° से छोटा",
      "right_en": "Between 180 deg and 360 deg"
    },
    {
      "id": "la-m4",
      "left_hi": "शीर्षाभिमुख कोण (Vertically Opp)",
      "left_en": "Vertically opposite angles",
      "right_hi": "सदैव बराबर होते हैं",
      "right_en": "Always equal"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000027-0006-4000-8000-000000000004', 'bseb-9-math', 'bseb-9-math-ch6', 'Transversal Angle Identification', 'PRACTICE', 'DIAGRAM_LABEL', 'BOARD', 'BSEB Class 9',
    'समांतर रेखाओं $l \parallel m$ व तिर्यक रेखा $t$ में यदि $\angle 1 = 120^\circ$ हो, तो चित्र में चिह्नित कोण (1), (2) और (3) के सटीक मान पहचानें:',
    'In parallel lines $l \parallel m$ cut by transversal $t$ with $\angle 1 = 120^\circ$, identify the exact measures of angles (1), (2), and (3):',
    NULL, NULL,
    'रैखिक युग्म का योग $180^\circ$, संगत कोण बराबर, और सह-अंतःकोणों का योग $180^\circ$ होता है।', 'Linear pair sums to $180^\circ$, corresponding angles are equal, and co-interior angles sum to $180^\circ$.',
    '$\angle 1 = 120^\circ$ के साथ (1) रैखिक युग्म $= 60^\circ$, (2) संगत कोण $= 120^\circ$, तथा (3) सह-अंतःकोण $= 60^\circ$ है।', 'With $\angle 1 = 120^\circ$, (1) is Linear Pair ($60^\circ$), (2) is Corresponding ($120^\circ$), and (3) is Co-interior ($60^\circ$).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "DIAGRAM_LABEL",
  "instruction_hi": "∠1 = 120° के सापेक्ष (1), (2) और (3) का सही कोण नाम व मान चुनें",
  "instruction_en": "Select the exact angle name & measure for (1), (2), and (3) given ∠1 = 120°",
  "diagram": {
    "type": "SVG_DIAGRAM",
    "title_hi": "समांतर रेखाएँ (l ∥ m): ∠1 = 120° से (1), (2), (3) पहचानें",
    "title_en": "Parallel Lines (l ∥ m): Identify (1), (2), (3) from ∠1 = 120°",
    "caption_hi": "∠1 = 120° दिया है; रैखिक युग्म (1), संगत कोण (2) तथा सह-अंतःकोण (3) पहचानें।",
    "caption_en": "Given ∠1 = 120°; identify linear pair (1), corresponding (2), and co-interior (3).",
    "viewBox": "0 0 560 240",
    "elements": [
      {
        "kind": "arrow",
        "x1": 60,
        "y1": 75,
        "x2": 500,
        "y2": 75,
        "stroke": "#1E3A8A",
        "strokeWidth": 2.5
      },
      {
        "kind": "arrow",
        "x1": 60,
        "y1": 175,
        "x2": 500,
        "y2": 175,
        "stroke": "#1E3A8A",
        "strokeWidth": 2.5
      },
      {
        "kind": "line",
        "x1": 340,
        "y1": 20,
        "x2": 210,
        "y2": 230,
        "stroke": "#DC2626",
        "strokeWidth": 2.4
      },
      {
        "kind": "label",
        "x": 510,
        "y": 79,
        "text_hi": "l",
        "text_en": "l",
        "fill": "#1E3A8A",
        "fontSize": 13,
        "anchor": "start",
        "bold": true
      },
      {
        "kind": "label",
        "x": 510,
        "y": 179,
        "text_hi": "m",
        "text_en": "m",
        "fill": "#1E3A8A",
        "fontSize": 13,
        "anchor": "start",
        "bold": true
      },
      {
        "kind": "label",
        "x": 268,
        "y": 60,
        "text_hi": "∠1 = 120°",
        "text_en": "∠1 = 120°",
        "fill": "#1E3A8A",
        "fontSize": 13,
        "anchor": "end",
        "bold": true
      },
      {
        "kind": "circle",
        "cx": 345,
        "cy": 55,
        "r": 16,
        "fill": "#EFF6FF",
        "stroke": "#1E3A8A",
        "strokeWidth": 2
      },
      {
        "kind": "label",
        "x": 345,
        "y": 60,
        "text_hi": "(1)",
        "text_en": "(1)",
        "fill": "#1E3A8A",
        "fontSize": 12,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "circle",
        "cx": 205,
        "cy": 155,
        "r": 16,
        "fill": "#ECFDF5",
        "stroke": "#059669",
        "strokeWidth": 2
      },
      {
        "kind": "label",
        "x": 205,
        "y": 160,
        "text_hi": "(2)",
        "text_en": "(2)",
        "fill": "#047857",
        "fontSize": 12,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "circle",
        "cx": 295,
        "cy": 155,
        "r": 16,
        "fill": "#FFFBEB",
        "stroke": "#D97706",
        "strokeWidth": 2
      },
      {
        "kind": "label",
        "x": 295,
        "y": 160,
        "text_hi": "(3)",
        "text_en": "(3)",
        "fill": "#B45309",
        "fontSize": 12,
        "anchor": "middle",
        "bold": true
      }
    ]
  },
  "hotspots": [
    {
      "id": "la-h1",
      "x": 345,
      "y": 55,
      "label_code": "1",
      "answer_hi": "रैखिक युग्म (60°)",
      "answer_en": "Linear Pair (60 deg)",
      "options_hi": [
        "रैखिक युग्म (60°)",
        "संगत कोण (120°)",
        "सह-अंतःकोण (60°)"
      ],
      "options_en": [
        "Linear Pair (60 deg)",
        "Corresponding (120 deg)",
        "Co-interior (60 deg)"
      ]
    },
    {
      "id": "la-h2",
      "x": 205,
      "y": 155,
      "label_code": "2",
      "answer_hi": "संगत कोण (120°)",
      "answer_en": "Corresponding (120 deg)",
      "options_hi": [
        "रैखिक युग्म (60°)",
        "संगत कोण (120°)",
        "सह-अंतःकोण (60°)"
      ],
      "options_en": [
        "Linear Pair (60 deg)",
        "Corresponding (120 deg)",
        "Co-interior (60 deg)"
      ]
    },
    {
      "id": "la-h3",
      "x": 295,
      "y": 155,
      "label_code": "3",
      "answer_hi": "सह-अंतःकोण (60°)",
      "answer_en": "Co-interior (60 deg)",
      "options_hi": [
        "रैखिक युग्म (60°)",
        "संगत कोण (120°)",
        "सह-अंतःकोण (60°)"
      ],
      "options_en": [
        "Linear Pair (60 deg)",
        "Corresponding (120 deg)",
        "Co-interior (60 deg)"
      ]
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000027-0006-4000-8000-000000000005', 'bseb-9-math', 'bseb-9-math-ch6', 'Triangle Angle Sum Formula', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB Class 9',
    'त्रिभुज के कोण योग गुण (प्रमेय 6.7) का समीकरण सही क्रम में बनाएँ:',
    'Arrange the tokens in order to build the Angle Sum Property of △ABC:',
    NULL, NULL,
    '∠A + ∠B + ∠C = 180°।', '∠A + ∠B + ∠C = 180°.',
    'प्रमेय 6.7: ∠A + ∠B + ∠C = 180°।', 'Theorem 6.7: ∠A + ∠B + ∠C = 180°.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "सही प्रतीकों को क्रमबद्ध कर त्रिभुज कोण योग सूत्र बनाएँ",
  "prompt_en": "Order the tokens to build the triangle angle sum formula",
  "grammar_formula": "∠A + ∠B + ∠C = 180°",
  "tokens": [
    "∠A",
    "+",
    "∠B",
    "+",
    "∠C",
    "=",
    "180°"
  ],
  "distractors": [
    "90°",
    "360°",
    "−"
  ],
  "correct_sentence": "∠A + ∠B + ∠C = 180°",
  "pronunciation_hi": "कोण ए प्-लस कोण बी प्-लस कोण सी ब-रा-बर एक सौ अस्-सी डि-ग्री"
}$json$::jsonb,
    true
  ),
  (
    '10000027-0006-4000-8000-000000000006', 'bseb-9-math', 'bseb-9-math-ch6', 'Bridge Parallel Beam Angle Design', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB Class 9',
    'पटना के महात्मा गांधी सेतु की मरम्मत में दो समांतर स्टील गर्डर $AB \parallel CD$ को एक तिरछा सपोर्ट बीम $EF$ काटता है। यदि एक ओर का अंतःकोण $115^\circ$ है, तो उसी ओर का दूसरा सह-अंतःकोण कितना रखा जाएगा?',
    'During bridge girder alignment in Patna, two parallel steel beams $AB \parallel CD$ are crossed by a diagonal brace $EF$. If one interior angle is $115^\circ$, what must the co-interior angle on the same side be?',
    NULL, NULL,
    'समांतर रेखाओं के एक ही ओर के अंतःकोण संपूरक (योग $= 180^\circ$) होते हैं!', 'Co-interior angles between parallel lines sum to $180^\circ$!',
    '$180^\circ - 115^\circ = 65^\circ$।', '$180^\circ - 115^\circ = 65^\circ$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "PICTURE_GRAMMAR",
  "scene_title_hi": "सेतु समांतर गर्डर कोण संतुलन",
  "scene_title_en": "Bridge Parallel Girder Angle Check",
  "prompt_hi": "समांतर बीमों के बीच 115° के संगत सह-अंतःकोण की सटीक माप चुनें:",
  "prompt_en": "Choose the exact co-interior angle paired with 115 deg between parallel beams:",
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "115° (बराबर कोण)",
      "label_en": "115 deg (equal angle)"
    },
    {
      "id": "c2",
      "icon": "Sigma",
      "label_hi": "65° (संपूरक: 180° − 115°)",
      "label_en": "65 deg (supplementary: 180 - 115)"
    },
    {
      "id": "c3",
      "icon": "PenTool",
      "label_hi": "75°",
      "label_en": "75 deg"
    },
    {
      "id": "c4",
      "icon": "List",
      "label_hi": "245° (प्रतिवर्ती कोण)",
      "label_en": "245 deg (reflex angle)"
    }
  ],
  "correct_choice_id": "c2"
}$json$::jsonb,
    true
  ),
  (
    '10000027-0006-4000-8000-000000000007', 'bseb-9-math', 'bseb-9-math-ch6', 'Complementary Angle', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    '$35^\circ$ के कोण का **पूरक कोण (Complement)** क्या होगा?',
    'What is the **complement** of an angle of $35^\circ$?',
    $json$[{"key":"A","text_hi":"$55^\\circ$","text_en":"$55^\\circ$"},{"key":"B","text_hi":"$145^\\circ$","text_en":"$145^\\circ$"},{"key":"C","text_hi":"$65^\\circ$","text_en":"$65^\\circ$"},{"key":"D","text_hi":"$45^\\circ$","text_en":"$45^\\circ$"}]$json$::jsonb, 'A',
    'पूरक कोण $= 90^\circ - \theta$।', 'Complement $= 90^\circ - \theta$.',
    '$90^\circ - 35^\circ = 55^\circ$।', '$90^\circ - 35^\circ = 55^\circ$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0006-4000-8000-000000000008', 'bseb-9-math', 'bseb-9-math-ch6', 'Supplementary Angle', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    '$110^\circ$ के कोण का **संपूरक कोण (Supplement)** क्या होगा?',
    'What is the **supplement** of an angle of $110^\circ$?',
    $json$[{"key":"A","text_hi":"$80^\\circ$","text_en":"$80^\\circ$"},{"key":"B","text_hi":"$70^\\circ$","text_en":"$70^\\circ$"},{"key":"C","text_hi":"$60^\\circ$","text_en":"$60^\\circ$"},{"key":"D","text_hi":"$250^\\circ$","text_en":"$250^\\circ$"}]$json$::jsonb, 'B',
    'संपूरक कोण $= 180^\circ - \theta$।', 'Supplement $= 180^\circ - \theta$.',
    '$180^\circ - 110^\circ = 70^\circ$।', '$180^\circ - 110^\circ = 70^\circ$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0006-4000-8000-000000000009', 'bseb-9-math', 'bseb-9-math-ch6', 'Triangle Angle Sum', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'किसी भी त्रिभुज के तीनों अंतःकोणों का योग सदैव कितना होता है?',
    'What is the sum of the three interior angles of any triangle?',
    $json$[{"key":"A","text_hi":"$90^\\circ$","text_en":"$90^\\circ$"},{"key":"B","text_hi":"$360^\\circ$","text_en":"$360^\\circ$"},{"key":"C","text_hi":"$180^\\circ$","text_en":"$180^\\circ$"},{"key":"D","text_hi":"$270^\\circ$","text_en":"$270^\\circ$"}]$json$::jsonb, 'C',
    'दो समकोणों का योग याद करें।', 'Recall the sum of two right angles.',
    'प्रमेय 6.7 के अनुसार किसी त्रिभुज के तीनों कोणों का योग $180^\circ$ होता है।', 'By Theorem 6.7, the interior angles of a triangle always sum to $180^\circ$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0006-4000-8000-000000000010', 'bseb-9-math', 'bseb-9-math-ch6', 'Reflex Angle', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    '$60^\circ$ के कोण के संगत **प्रतिवर्ती कोण (Reflex Angle)** की माप क्या होगी?',
    'What is the measure of the **reflex angle** corresponding to $60^\circ$?',
    $json$[{"key":"A","text_hi":"$120^\\circ$","text_en":"$120^\\circ$"},{"key":"B","text_hi":"$30^\\circ$","text_en":"$30^\\circ$"},{"key":"C","text_hi":"$240^\\circ$","text_en":"$240^\\circ$"},{"key":"D","text_hi":"$300^\\circ$","text_en":"$300^\\circ$"}]$json$::jsonb, 'D',
    'प्रतिवर्ती कोण $= 360^\circ - 60^\circ$।', 'Compute $360^\circ - 60^\circ$.',
    '$360^\circ - 60^\circ = 300^\circ$।', '$360^\circ - 60^\circ = 300^\circ$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0006-4000-8000-000000000011', 'bseb-9-math', 'bseb-9-math-ch6', 'Supplementary Ratio', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    'यदि दो संपूरक कोणों का अनुपात $2 : 3$ हो, तो छोटे कोण की माप क्या होगी?',
    'If two supplementary angles are in the ratio $2 : 3$, what is the measure of the smaller angle?',
    $json$[{"key":"A","text_hi":"$72^\\circ$","text_en":"$72^\\circ$"},{"key":"B","text_hi":"$108^\\circ$","text_en":"$108^\\circ$"},{"key":"C","text_hi":"$36^\\circ$","text_en":"$36^\\circ$"},{"key":"D","text_hi":"$54^\\circ$","text_en":"$54^\\circ$"}]$json$::jsonb, 'A',
    '$2x + 3x = 180^\circ \implies x = 36^\circ$, फिर छोटा कोण $= 2x$।', 'Solve $2x + 3x = 180^\circ$ for $x$, then compute $2x$.',
    '$5x = 180^\circ \implies x = 36^\circ$, अतः छोटा कोण $= 2 \times 36^\circ = 72^\circ$।', '$5x = 180^\circ \implies x = 36^\circ$, so the smaller angle is $2(36^\circ) = 72^\circ$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0006-4000-8000-000000000012', 'bseb-9-math', 'bseb-9-math-ch6', 'Co-Interior Angles Property', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    'जब एक तिर्यक रेखा दो समांतर रेखाओं को प्रतिच्छेद करती है, तो तिर्यक रेखा के एक ही ओर के अंतःकोणों का प्रत्येक युग्म कैसा होता है?',
    'When a transversal intersects two parallel lines, each pair of interior angles on the same side of the transversal is:',
    $json$[{"key":"A","text_hi":"पूरक (योग $= 90^\\circ$)","text_en":"Complementary (sum $= 90^\\circ$)"},{"key":"B","text_hi":"संपूरक (योग $= 180^\\circ$)","text_en":"Supplementary (sum $= 180^\\circ$)"},{"key":"C","text_hi":"सदैव बराबर","text_en":"Always equal"},{"key":"D","text_hi":"योग $= 360^\\circ$","text_en":"Sum $= 360^\\circ$"}]$json$::jsonb, 'B',
    'प्रमेय 6.4 (C-आकृति कोण) याद करें।', 'Recall Theorem 6.4 (C-shape co-interior angles).',
    'समांतर रेखाओं में तिर्यक रेखा के एक ही ओर के अंतःकोण संपूरक (योग $= 180^\circ$) होते हैं।', 'Co-interior angles between parallel lines are supplementary (sum $= 180^\circ$).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0006-4000-8000-000000000013', 'bseb-9-math', 'bseb-9-math-ch6', 'Angle Equal to Complement', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    'वह कोण कौन-सा है जो अपने ही पूरक कोण के बराबर होता है?',
    'Which angle is equal to its own complement?',
    $json$[{"key":"A","text_hi":"$30^\\circ$","text_en":"$30^\\circ$"},{"key":"B","text_hi":"$60^\\circ$","text_en":"$60^\\circ$"},{"key":"C","text_hi":"$45^\\circ$","text_en":"$45^\\circ$"},{"key":"D","text_hi":"$90^\\circ$","text_en":"$90^\\circ$"}]$json$::jsonb, 'C',
    '$x + x = 90^\circ$ हल करें।', 'Solve $x + x = 90^\circ$.',
    '$2x = 90^\circ \implies x = 45^\circ$।', '$2x = 90^\circ \implies x = 45^\circ$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0006-4000-8000-000000000014', 'bseb-9-math', 'bseb-9-math-ch6', 'Exterior Angle Calculation', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'यदि किसी त्रिभुज के दो अंतः अभिमुख कोण $50^\circ$ और $65^\circ$ हैं, तो संगत बहिष्कोण की माप क्या होगी?',
    'If two interior opposite angles of a triangle are $50^\circ$ and $65^\circ$, what is the measure of the exterior angle?',
    $json$[{"key":"A","text_hi":"$65^\\circ$","text_en":"$65^\\circ$"},{"key":"B","text_hi":"$130^\\circ$","text_en":"$130^\\circ$"},{"key":"C","text_hi":"$105^\\circ$","text_en":"$105^\\circ$"},{"key":"D","text_hi":"$115^\\circ$","text_en":"$115^\\circ$"}]$json$::jsonb, 'D',
    'बहिष्कोण प्रमेय 6.8 से दोनों अंतः अभिमुख कोणों को जोड़ें।', 'Add the two interior opposite angles by Theorem 6.8.',
    'बहिष्कोण $= 50^\circ + 65^\circ = 115^\circ$।', 'Exterior angle $= 50^\circ + 65^\circ = 115^\circ$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0006-4000-8000-000000000015', 'bseb-9-math', 'bseb-9-math-ch6', 'Angle Equal to Supplement', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Class 9',
    'वह कोण कौन-सा है जो अपने ही संपूरक कोण के बराबर होता है?',
    'Which angle is equal to its own supplement?',
    $json$[{"key":"A","text_hi":"$90^\\circ$","text_en":"$90^\\circ$"},{"key":"B","text_hi":"$45^\\circ$","text_en":"$45^\\circ$"},{"key":"C","text_hi":"$180^\\circ$","text_en":"$180^\\circ$"},{"key":"D","text_hi":"$60^\\circ$","text_en":"$60^\\circ$"}]$json$::jsonb, 'A',
    '$x + x = 180^\circ$ हल करें।', 'Solve $x + x = 180^\circ$.',
    '$2x = 180^\circ \implies x = 90^\circ$।', '$2x = 180^\circ \implies x = 90^\circ$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0006-4000-8000-000000000016', 'bseb-9-math', 'bseb-9-math-ch6', 'Intersecting Lines Linear Pair', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Class 9',
    'दो रेखाओं के प्रतिच्छेद करने पर यदि एक कोण $48^\circ$ हो, तो उसके आसन्न (रैखिक युग्म) कोण की माप क्या होगी?',
    'When two lines intersect and one angle is $48^\circ$, what is the measure of the adjacent linear-pair angle?',
    $json$[{"key":"A","text_hi":"$48^\\circ$","text_en":"$48^\\circ$"},{"key":"B","text_hi":"$132^\\circ$","text_en":"$132^\\circ$"},{"key":"C","text_hi":"$42^\\circ$","text_en":"$42^\\circ$"},{"key":"D","text_hi":"$142^\\circ$","text_en":"$142^\\circ$"}]$json$::jsonb, 'B',
    'रैखिक युग्म का योग $180^\circ$ होता है।', 'Adjacent angles on a line sum to $180^\circ$.',
    '$180^\circ - 48^\circ = 132^\circ$।', '$180^\circ - 48^\circ = 132^\circ$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0006-4000-8000-000000000017', 'bseb-9-math', 'bseb-9-math-ch6', 'Triangle Angle Ratio', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'यदि किसी त्रिभुज के तीनों कोणों का अनुपात $2 : 3 : 4$ है, तो सबसे बड़े कोण की माप क्या होगी?',
    'If the angles of a triangle are in the ratio $2 : 3 : 4$, what is the measure of the largest angle?',
    $json$[{"key":"A","text_hi":"$40^\\circ$","text_en":"$40^\\circ$"},{"key":"B","text_hi":"$60^\\circ$","text_en":"$60^\\circ$"},{"key":"C","text_hi":"$80^\\circ$","text_en":"$80^\\circ$"},{"key":"D","text_hi":"$90^\\circ$","text_en":"$90^\\circ$"}]$json$::jsonb, 'C',
    '$2x + 3x + 4x = 180^\circ$ से $x = 20^\circ$ निकालें।', 'Solve $9x = 180^\circ$ to get $x = 20^\circ$, then find $4x$.',
    '$9x = 180^\circ \implies x = 20^\circ \implies$ सबसे बड़ा कोण $= 4 \times 20^\circ = 80^\circ$।', '$9x = 180^\circ \implies x = 20^\circ$, so largest angle $= 4(20^\circ) = 80^\circ$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0006-4000-8000-000000000018', 'bseb-9-math', 'bseb-9-math-ch6', 'Alternate Interior Algebra', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'दो समांतर रेखाओं को एक तिर्यक रेखा काटती है। यदि दो एकांतर अंतःकोण $(3x - 20)^\circ$ तथा $(2x + 10)^\circ$ हों, तो $x$ का मान क्या होगा?',
    'A transversal cuts two parallel lines. If a pair of alternate interior angles are $(3x - 20)^\circ$ and $(2x + 10)^\circ$, what is $x$?',
    $json$[{"key":"A","text_hi":"$20$","text_en":"$20$"},{"key":"B","text_hi":"$38$","text_en":"$38$"},{"key":"C","text_hi":"$10$","text_en":"$10$"},{"key":"D","text_hi":"$30$","text_en":"$30$"}]$json$::jsonb, 'D',
    'समांतर रेखाओं में एकांतर अंतःकोण बराबर होते हैं: $3x - 20 = 2x + 10$।', 'Equate the alternate interior angles: $3x - 20 = 2x + 10$.',
    '$3x - 2x = 10 + 20 \implies x = 30$।', '$3x - 2x = 10 + 20 \implies x = 30$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0006-4000-8000-000000000019', 'bseb-9-math', 'bseb-9-math-ch6', 'Intersecting Lines & Reflex Angle 2M', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB Class 9',
    'रेखाएँ $AB$ और $CD$ बिंदु $O$ पर प्रतिच्छेद करती हैं। यदि $\angle AOC + \angle BOE = 70^\circ$ है और $\angle BOD = 40^\circ$ है, तो $\angle BOE$ और **प्रतिवर्ती $\angle COE$** ज्ञात कीजिए।',
    'Lines $AB$ and $CD$ intersect at $O$. If $\angle AOC + \angle BOE = 70^\circ$ and $\angle BOD = 40^\circ$, find $\angle BOE$ and **reflex $\angle COE$**.',
    NULL, NULL,
    'शीर्षाभिमुख कोण से $\angle AOC = 40^\circ$ निकालें, फिर सरल रेखा $AOB$ पर $\angle COE$ और अंत में $360^\circ - \angle COE$ करें।', 'Use vertically opposite $\angle AOC = 40^\circ$, then straight line $AOB$ for $\angle COE$, and subtract from $360^\circ$.',
    NULL, NULL,
    '**चरण 1 ($\angle BOE$ ज्ञात करना):**
चूँकि रेखाएँ $AB$ और $CD$ बिंदु $O$ पर प्रतिच्छेद करती हैं (शीर्षाभिमुख कोण):
$$\angle AOC = \angle BOD = 40^\circ$$
दिया है $\angle AOC + \angle BOE = 70^\circ \implies 40^\circ + \angle BOE = 70^\circ \implies \angle BOE = 30^\circ$।

**चरण 2 (प्रतिवर्ती $\angle COE$ ज्ञात करना):**
सरल रेखा $AOB$ पर बने कोणों का योग $180^\circ$ है:
$$\angle AOC + \angle COE + \angle BOE = 180^\circ$$
$$70^\circ + \angle COE = 180^\circ \implies \angle COE = 110^\circ$$
अतः **प्रतिवर्ती $\angle COE = 360^\circ - 110^\circ = 250^\circ$**।', '**Step 1 (Find $\angle BOE$):**
$\angle AOC = \angle BOD = 40^\circ$ (vertically opposite angles).
Since $\angle AOC + \angle BOE = 70^\circ$, $\angle BOE = 70^\circ - 40^\circ = 30^\circ$.

**Step 2 (Find reflex $\angle COE$):**
On straight line $AOB$: $(\angle AOC + \angle BOE) + \angle COE = 180^\circ \implies \angle COE = 110^\circ$.
Hence **reflex $\angle COE = 360^\circ - 110^\circ = 250^\circ$**.',
    $json$[{"cue_hi":"∠AOC = ∠BOD = 40° ⇒ ∠BOE = 30°","cue_en":"∠AOC = ∠BOD = 40° => ∠BOE = 30°"},{"cue_hi":"∠COE = 110° ⇒ प्रतिवर्ती ∠COE = 360° − 110° = 250°","cue_en":"∠COE = 110° => reflex ∠COE = 250°"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"शीर्षाभिमुख कोण से ∠AOC = 40° तथा ∠BOE = 30° सही निकालना","criterion_en":"Finds ∠AOC = 40 deg and ∠BOE = 30 deg accurately"},{"step_no":2,"marks":1,"criterion_hi":"∠COE = 110° निकालकर प्रतिवर्ती ∠COE = 250° सिद्ध करना","criterion_en":"Computes ∠COE = 110 deg and reflex ∠COE = 250 deg"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0006-4000-8000-000000000020', 'bseb-9-math', 'bseb-9-math-ch6', 'Theorem 6.7 Proof & Ratio Application 5M', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB Class 9',
    'सिद्ध कीजिए कि किसी त्रिभुज के तीनों अंतःकोणों का योग $180^\circ$ होता है (प्रमेय 6.7)। इस प्रमेय का उपयोग करके उस त्रिभुज के तीनों कोण ज्ञात कीजिए जिनके कोणों का अनुपात $2 : 3 : 4$ है।',
    'Prove that the sum of the three interior angles of a triangle is $180^\circ$ (Theorem 6.7). Using this theorem, find all three angles of a triangle whose angles are in the ratio $2 : 3 : 4$.',
    NULL, NULL,
    '$\triangle ABC$ के शीर्ष $A$ से आधार $BC$ के समांतर रेखा $XAY$ खींचकर एकांतर अंतःकोण बराबर दिखाएँ, फिर $2x + 3x + 4x = 180^\circ$ हल करें।', 'Draw line $XAY \parallel BC$ through $A$, apply alternate interior angles on straight line $XAY$, then solve $2x + 3x + 4x = 180^\circ$.',
    NULL, NULL,
    '**चरण 1 (दिया है, सिद्ध करना है व रचना):**
- **दिया है:** एक त्रिभुज $\triangle ABC$ जिसके तीन अंतःकोण $\angle 1 = \angle A$, $\angle 2 = \angle B$, $\angle 3 = \angle C$ हैं।
- **सिद्ध करना है:** $\angle 1 + \angle 2 + \angle 3 = 180^\circ$।
- **रचना:** शीर्ष $A$ से होकर भुजा $BC$ के समांतर एक रेखा $XAY$ खींचिए। माना $\angle XAB = \angle 4$ तथा $\angle YAC = \angle 5$।

**चरण 2 (सरल रेखा गुण):**
चूँकि $XAY$ एक सीधी रेखा है, अतः इसके एक ओर बिंदु $A$ पर बने कोणों का योग $180^\circ$ होगा:
$$\angle 4 + \angle 1 + \angle 5 = 180^\circ \quad \text{...(i)}$$

**चरण 3 (एकांतर अंतःकोण एवं प्रतिस्थापन):**
चूँकि $XAY \parallel BC$ और $AB, AC$ तिर्यक रेखाएँ हैं (एकांतर अंतःकोण):
$$\angle 4 = \angle 2, \qquad \angle 5 = \angle 3$$
इन मानों को समीकरण (i) में रखने पर:
$$\angle 2 + \angle 1 + \angle 3 = 180^\circ \implies \angle A + \angle B + \angle C = 180^\circ$$
**(इति सिद्धम्)**

**चरण 4 (अनुपात $2 : 3 : 4$ का हल):**
माना तीनों कोण $2x, 3x$ और $4x$ हैं। प्रमेय 6.7 से:
$$2x + 3x + 4x = 180^\circ \implies 9x = 180^\circ \implies x = 20^\circ$$
अतः तीनों कोण: **$2(20^\circ) = 40^\circ$, $3(20^\circ) = 60^\circ$ तथा $4(20^\circ) = 80^\circ$**।', '**Step 1 (Given, To Prove & Construction):**
In $\triangle ABC$ with interior angles $\angle 1 = \angle A, \angle 2 = \angle B, \angle 3 = \angle C$, draw line $XAY \parallel BC$ through vertex $A$, forming $\angle 4 = \angle XAB$ and $\angle 5 = \angle YAC$.

**Step 2 (Straight Line Property):**
$$\angle 4 + \angle 1 + \angle 5 = 180^\circ \quad \text{...(i)}$$

**Step 3 (Alternate Interior Angles):**
Since $XAY \parallel BC$, $\angle 4 = \angle 2$ and $\angle 5 = \angle 3$. Substituting into (i):
$$\angle A + \angle B + \angle C = 180^\circ \quad \text{(Proved)}$$

**Step 4 (Finding Angles in Ratio $2:3:4$):**
$2x + 3x + 4x = 180^\circ \implies 9x = 180^\circ \implies x = 20^\circ$.
Hence the three angles are **$40^\circ, 60^\circ, 80^\circ$**.',
    $json$[{"cue_hi":"रचना: शीर्ष A से आधार BC के समांतर रेखा XAY खींचें","cue_en":"Construction: Draw line XAY ∥ BC through vertex A"},{"cue_hi":"सरल रेखा XAY पर ∠4 + ∠1 + ∠5 = 180°","cue_en":"Straight line XAY gives ∠4 + ∠1 + ∠5 = 180 deg"},{"cue_hi":"एकांतर अंतःकोण ∠4 = ∠2, ∠5 = ∠3 ⇒ ∠A + ∠B + ∠C = 180°","cue_en":"Alternate angles ∠4 = ∠2, ∠5 = ∠3 => sum = 180 deg"},{"cue_hi":"9x = 180° ⇒ x = 20° ⇒ कोण 40°, 60°, 80°","cue_en":"9x = 180 => x = 20 => angles 40, 60, 80 deg"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"दिया है, सिद्ध करना है एवं शीर्ष A से समांतर रेखा XAY की सही रचना","criterion_en":"States Given, To Prove, and draws parallel line XAY through A"},{"step_no":2,"marks":1.5,"criterion_hi":"सरल रेखा कोण योग 180° तथा एकांतर अंतःकोण बराबर दिखाना","criterion_en":"Applies straight-line sum 180 deg and alternate interior angle equalities"},{"step_no":3,"marks":1,"criterion_hi":"प्रतिस्थापन से ∠A + ∠B + ∠C = 180° सिद्ध करना","criterion_en":"Substitutes to prove ∠A + ∠B + ∠C = 180 deg"},{"step_no":4,"marks":1.5,"criterion_hi":"9x = 180° हल कर तीनों कोण 40°, 60°, 80° शुद्ध निकालना","criterion_en":"Solves 9x = 180 deg to find 40, 60, 80 deg accurately"}]$json$::jsonb,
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
-- CHAPTER 7: BSEB-9-MATH-CH7 — Triangles
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-9-math-ch7',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: त्रिभुज (Triangles)",
  "title_en": "30-Second Mindmap: Triangles",
  "read_time_seconds": 30,
  "central_node": {
    "id": "math9-7-root",
    "label_hi": "त्रिभुज की सर्वांगसमता",
    "label_en": "Congruence of Triangles",
    "subtitle_hi": "5 कसौटियाँ, समद्विबाहु गुण व असमिकाएँ · 10 अंक",
    "subtitle_en": "5 Criteria, Isosceles & Inequalities · 10 Marks"
  },
  "branches": [
    {
      "id": "math9-7-b1",
      "label_hi": "1. सर्वांगसमता व CPCT",
      "label_en": "1. Congruence (≅) & CPCT",
      "color": "#1E3A8A",
      "formula_latex": "\\triangle ABC \\cong \\triangle PQR \\implies \\text{CPCT}",
      "children": [
        {
          "id": "math9-7-b1a",
          "label_hi": "समान आकार व समान माप वाली आकृतियाँ सर्वांगसम (≅) होती हैं",
          "label_en": "Figures of identical shape and identical size are congruent (≅)"
        },
        {
          "id": "math9-7-b1b",
          "label_hi": "CPCT: सर्वांगसम त्रिभुजों के संगत भाग (भुजा व कोण) बराबर होते हैं",
          "label_en": "CPCT: Corresponding parts of congruent triangles are equal"
        }
      ]
    },
    {
      "id": "math9-7-b2",
      "label_hi": "2. पाँचों मान्य कसौटियाँ (5 Rules)",
      "label_en": "2. Five Valid Criteria",
      "color": "#047857",
      "children": [
        {
          "id": "math9-7-b2a",
          "label_hi": "मान्य: SAS, ASA, AAS, SSS तथा RHS (केवल समकोण त्रिभुज हेतु)",
          "label_en": "Valid: SAS, ASA, AAS, SSS, and RHS (for right triangles)"
        },
        {
          "id": "math9-7-b2b",
          "label_hi": "अमान्य (Traps): AAA और SSA सर्वांगसमता की कसौटी नहीं हैं!",
          "label_en": "Invalid (Traps): AAA and SSA do NOT guarantee congruence!"
        }
      ]
    },
    {
      "id": "math9-7-b3",
      "label_hi": "3. समद्विबाहु त्रिभुज (प्रमेय 7.2 व 7.3)",
      "label_en": "3. Isosceles Triangle Theorems",
      "color": "#B45309",
      "formula_latex": "AB = AC \\iff \\angle C = \\angle B",
      "children": [
        {
          "id": "math9-7-b3a",
          "label_hi": "बराबर भुजाओं के सम्मुख कोण बराबर होते हैं (और विलोम भी सत्य)",
          "label_en": "Angles opposite equal sides are equal (and converse holds)"
        },
        {
          "id": "math9-7-b3b",
          "label_hi": "समबाहु त्रिभुज (AB=BC=CA) का प्रत्येक कोण ठीक 60° होता है",
          "label_en": "Each angle of an equilateral triangle is exactly 60 deg"
        }
      ]
    },
    {
      "id": "math9-7-b4",
      "label_hi": "4. त्रिभुज की असमिकाएँ (Ex 7.4)",
      "label_en": "4. Inequalities in a Triangle",
      "color": "#B91C1C",
      "formula_latex": "a + b > c, \\qquad AB > AC \\iff \\angle C > \\angle B",
      "children": [
        {
          "id": "math9-7-b4a",
          "label_hi": "बड़ी भुजा का सम्मुख कोण बड़ा होता है (समकोण में कर्ण सबसे बड़ी भुजा)",
          "label_en": "Angle opposite longer side is larger (hypotenuse is longest in right triangle)"
        },
        {
          "id": "math9-7-b4b",
          "label_hi": "किन्हीं दो भुजाओं का योग तीसरी भुजा से सदैव बड़ा होता है (a + b > c)",
          "label_en": "Sum of any two sides is strictly greater than the third side"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "math9-7-sec1",
    "order": 1,
    "heading_hi": "1. सर्वांगसमता (Congruence) एवं पाँचों कसौटियाँ — SAS, ASA, AAS, SSS, RHS",
    "heading_en": "1. Congruence & All Five Criteria — SAS, ASA, AAS, SSS, RHS",
    "analogy_hi": "अपने बटुए से एक ही वर्ष के दो **₹$10$ के सिक्के** या एक ही पासपोर्ट फोटो की **दो प्रतियाँ** उठाइए — एक को दूसरे के ऊपर रखने पर वह उसे पूरी तरह ढँक लेता है! गणित में ऐसे हूबहू जुड़वाँ त्रिभुजों को **सर्वांगसम (Congruent, $\\cong$)** कहते हैं। और एक बार दो त्रिभुज सर्वांगसम सिद्ध हो गए, तो उनकी बाकी बची हर संगत भुजा व कोण **CPCT** से स्वतः बराबर हो जाते हैं!",
    "analogy_en": "Stack two identical ₹$10$ coins or two identical passport photos — one covers the other completely! In geometry, exact twins with equal shape and equal size are **Congruent ($\\cong$)**, and once proved congruent, every remaining matching side or angle is automatically equal by **CPCT**!",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "सर्वांगसमता की 4 प्रमुख कसौटियाँ: SAS, ASA, SSS तथा RHS का दृश्य सार",
      "title_en": "Visual Guide to Congruence Criteria: SAS, ASA, SSS & RHS",
      "caption_hi": "SAS में कोण दोनों भुजाओं के बीच (अंतर्गत) होना अनिवार्य है; RHS में समकोण (90°), कर्ण (H) और एक भुजा (S) बराबर होती है।",
      "caption_en": "In SAS the angle MUST be included between the two sides; RHS needs 90°, equal Hypotenuse, and one equal Side.",
      "viewBox": "0 0 640 250",
      "elements": [
        {
          "kind": "rect",
          "x": 18,
          "y": 20,
          "width": 142,
          "height": 210,
          "rx": 10,
          "fill": "#EFF6FF",
          "stroke": "#1E3A8A",
          "strokeWidth": 1.8
        },
        {
          "kind": "label",
          "x": 89,
          "y": 46,
          "text_hi": "1. SAS (अभिगृहीत)",
          "text_en": "1. SAS (Axiom)",
          "fill": "#1E3A8A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "polygon",
          "points": "38,162 140,162 72,82",
          "fill": "#FFFFFF",
          "stroke": "#1E3A8A",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 52,
          "y": 120,
          "text_hi": "S",
          "text_en": "S",
          "fill": "#DC2626",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 89,
          "y": 178,
          "text_hi": "S",
          "text_en": "S",
          "fill": "#DC2626",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 58,
          "y": 152,
          "text_hi": "A",
          "text_en": "A",
          "fill": "#047857",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 89,
          "y": 212,
          "text_hi": "2 भुजा + अंतर्गत कोण",
          "text_en": "2 sides + included ∠",
          "fill": "#334155",
          "fontSize": 11,
          "anchor": "middle",
          "bold": false
        },
        {
          "kind": "rect",
          "x": 172,
          "y": 20,
          "width": 142,
          "height": 210,
          "rx": 10,
          "fill": "#ECFDF5",
          "stroke": "#059669",
          "strokeWidth": 1.8
        },
        {
          "kind": "label",
          "x": 243,
          "y": 46,
          "text_hi": "2. ASA / AAS",
          "text_en": "2. ASA / AAS",
          "fill": "#047857",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "polygon",
          "points": "192,162 294,162 243,82",
          "fill": "#FFFFFF",
          "stroke": "#059669",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 212,
          "y": 152,
          "text_hi": "A",
          "text_en": "A",
          "fill": "#DC2626",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 274,
          "y": 152,
          "text_hi": "A",
          "text_en": "A",
          "fill": "#DC2626",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 243,
          "y": 178,
          "text_hi": "S",
          "text_en": "S",
          "fill": "#1E3A8A",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 243,
          "y": 212,
          "text_hi": "2 कोण + संगत भुजा",
          "text_en": "2 angles + side",
          "fill": "#334155",
          "fontSize": 11,
          "anchor": "middle",
          "bold": false
        },
        {
          "kind": "rect",
          "x": 326,
          "y": 20,
          "width": 142,
          "height": 210,
          "rx": 10,
          "fill": "#FFFBEB",
          "stroke": "#D97706",
          "strokeWidth": 1.8
        },
        {
          "kind": "label",
          "x": 397,
          "y": 46,
          "text_hi": "3. SSS (प्रमेय 7.4)",
          "text_en": "3. SSS (Thm 7.4)",
          "fill": "#B45309",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "polygon",
          "points": "346,162 448,162 397,82",
          "fill": "#FFFFFF",
          "stroke": "#D97706",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 363,
          "y": 120,
          "text_hi": "S",
          "text_en": "S",
          "fill": "#B45309",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 431,
          "y": 120,
          "text_hi": "S",
          "text_en": "S",
          "fill": "#B45309",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 397,
          "y": 178,
          "text_hi": "S",
          "text_en": "S",
          "fill": "#B45309",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 397,
          "y": 212,
          "text_hi": "तीनों भुजाएँ बराबर",
          "text_en": "All 3 sides equal",
          "fill": "#334155",
          "fontSize": 11,
          "anchor": "middle",
          "bold": false
        },
        {
          "kind": "rect",
          "x": 480,
          "y": 20,
          "width": 142,
          "height": 210,
          "rx": 10,
          "fill": "#FEF2F2",
          "stroke": "#DC2626",
          "strokeWidth": 1.8
        },
        {
          "kind": "label",
          "x": 551,
          "y": 46,
          "text_hi": "4. RHS (प्रमेय 7.5)",
          "text_en": "4. RHS (Thm 7.5)",
          "fill": "#B91C1C",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "polygon",
          "points": "502,162 602,162 502,80",
          "fill": "#FFFFFF",
          "stroke": "#DC2626",
          "strokeWidth": 2
        },
        {
          "kind": "rect",
          "x": 502,
          "y": 148,
          "width": 14,
          "height": 14,
          "fill": "none",
          "stroke": "#DC2626",
          "strokeWidth": 1.5
        },
        {
          "kind": "label",
          "x": 562,
          "y": 114,
          "text_hi": "H (कर्ण)",
          "text_en": "H (Hyp)",
          "fill": "#B91C1C",
          "fontSize": 11,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "label",
          "x": 492,
          "y": 124,
          "text_hi": "S",
          "text_en": "S",
          "fill": "#1E3A8A",
          "fontSize": 12,
          "anchor": "end",
          "bold": true
        },
        {
          "kind": "label",
          "x": 551,
          "y": 212,
          "text_hi": "90° + कर्ण + 1 भुजा",
          "text_en": "90 deg + Hyp + Side",
          "fill": "#334155",
          "fontSize": 11,
          "anchor": "middle",
          "bold": false
        }
      ]
    },
    "concept_md_hi": "### सर्वांगसमता की पाँचों मान्य कसौटियाँ\n1. **SAS (भुजा-कोण-भुजा अभिगृहीत 7.1):** दो भुजाएँ और उनके **अंतर्गत कोण** बराबर हों।\n2. **ASA (कोण-भुजा-कोण प्रमेय 7.1):** दो कोण और उनकी अंतर्गत भुजा बराबर हों।\n3. **AAS (कोण-कोण-भुजा):** कोई दो कोण और एक गैर-अंतर्गत संगत भुजा बराबर हों (क्योंकि तीसरे कोण का मान $180^\\circ$ से स्वतः बराबर हो जाता है!)।\n4. **SSS (भुजा-भुजा-भुजा प्रमेय 7.4):** एक त्रिभुज की तीनों भुजाएँ दूसरे की तीनों भुजाओं के बराबर हों।\n5. **RHS (समकोण-कर्ण-भुजा प्रमेय 7.5):** दो समकोण त्रिभुजों के **कर्ण** और **एक संगत भुजा** बराबर हों।\n\n### कौन-सी कसौटियाँ काम नहीं करतीं? (OMR का सबसे बड़ा ट्रैप!)\n- **AAA (कोण-कोण-कोण):** दो अलग आकार के समबाहु त्रिभुजों के कोण $60^\\circ, 60^\\circ, 60^\\circ$ होते हैं पर भुजाएँ अलग हैं — वे केवल **समरूप** हैं, सर्वांगसम नहीं!\n- **SSA / ASS:** दो भुजाएँ और गैर-अंतर्गत कोण बराबर होने से सर्वांगसमता सिद्ध नहीं होती।",
    "concept_md_en": "### The 5 Valid Congruence Criteria\n- **SAS** (2 sides + included angle), **ASA** (2 angles + included side), **AAS** (2 angles + non-included side), **SSS** (3 sides), **RHS** (Right angle + Hypotenuse + 1 Side).\n- **Two Famous Traps that FAIL:** **AAA** (gives similarity, not equal size) and **SSA** (non-included angle does not lock the triangle)!",
    "exam_tip_hi": "सर्वांगसमता लिखते समय **शीर्षों का क्रम (Correspondence)** बहुत महत्वपूर्ण है: यदि $\\triangle ABC \\cong \\triangle PQR$, तो $A \\leftrightarrow P, B \\leftrightarrow Q, C \\leftrightarrow R$, अतः $BC = QR$ और $\\angle B = \\angle Q$ (कभी क्रम उल्टा न लिखें)!",
    "exam_tip_en": "Vertex order matters strictly! $\\triangle ABC \\cong \\triangle PQR$ forces $A \\leftrightarrow P, B \\leftrightarrow Q, C \\leftrightarrow R$, so $BC = QR$ by CPCT!",
    "glossary_terms": [
      {
        "term_hi": "सर्वांगसम त्रिभुज (Congruent Triangles)",
        "term_en": "Congruent Triangles",
        "pronunciation_hi": "सर्-वांग-सम त्रि-भुज",
        "definition_hi": "दो त्रिभुज जिनके आकार व माप पूर्णतः समान हों; एक को दूसरे पर रखने पर पूर्णतः ढँक लेते हैं ($\\cong$)।",
        "definition_en": "Two triangles identical in both shape and size that superimpose on each other exactly ($\\cong$)."
      },
      {
        "term_hi": "CPCT (संगत भाग)",
        "term_en": "CPCT (Corresponding Parts)",
        "pronunciation_hi": "सी-पी-सी-टी",
        "definition_hi": "Corresponding Parts of Congruent Triangles — सर्वांगसम त्रिभुजों की संगत भुजाएँ व संगत कोण सदैव बराबर होते हैं।",
        "definition_en": "Corresponding Parts of Congruent Triangles are always equal."
      }
    ],
    "quick_check": {
      "q_hi": "यदि $\\triangle ABC \\cong \\triangle DEF$ हो, तो भुजा $AC$ किस भुजा के बराबर होगी?",
      "q_en": "If $\\triangle ABC \\cong \\triangle DEF$, which side equals $AC$?",
      "answer_hi": "$AC = DF$ (CPCT द्वारा: $A \\leftrightarrow D, C \\leftrightarrow F$)।",
      "answer_en": "$AC = DF$ (by CPCT since $A \\leftrightarrow D, C \\leftrightarrow F$)."
    }
  },
  {
    "id": "math9-7-sec2",
    "order": 2,
    "heading_hi": "2. समद्विबाहु त्रिभुज के गुण (प्रमेय 7.2 व 7.3) एवं समबाहु त्रिभुज",
    "heading_en": "2. Isosceles Triangle Properties (Theorems 7.2 & 7.3) & Equilateral Triangles",
    "analogy_hi": "झोपड़ी की तिरछी छत या **टेंट (तंबू)** के सामने वाले समद्विबाहु त्रिभुज को देखिए — यदि दोनों तिरछे बाँस ($AB = AC$) बराबर लंबाई के हैं, तो ज़मीन के साथ दोनों किनारों पर बने झुकाव के कोण ($\\angle B = \\angle C$) भी ठीक बराबर होते हैं! यही **प्रमेय 7.2** है!",
    "analogy_en": "Look at the triangular front of a symmetric tent: when the two slanted poles have equal length ($AB = AC$), the two base angles touching the ground ($\\angle B = \\angle C$) MUST be equal — that is **Theorem 7.2**!",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "प्रमेय 7.2 (यदि AB = AC तो ∠B = ∠C) सिद्ध करने की 4-चरणीय विधि",
      "title_en": "4-Step Proof of Theorem 7.2 (AB = AC => ∠B = ∠C)",
      "direction": "TB",
      "steps": [
        {
          "id": "iso1",
          "label_hi": "चरण 1 (रचना): ∠A का कोण समद्विभाजक AD खींचें जो BC से D पर मिले",
          "label_en": "Step 1 (Construction): Draw bisector AD of ∠A meeting BC at D",
          "detail_hi": "रचना से ∠BAD = ∠CAD",
          "detail_en": "By construction ∠BAD = ∠CAD",
          "accent": "indigo"
        },
        {
          "id": "iso2",
          "label_hi": "चरण 2 (△BAD व △CAD की तुलना): AB = AC, ∠BAD = ∠CAD, AD = AD",
          "label_en": "Step 2 (Compare △BAD & △CAD): AB = AC, ∠BAD = ∠CAD, AD = AD",
          "detail_hi": "दिया है, रचना से, तथा उभयनिष्ठ भुजा",
          "detail_en": "Given, by construction, and common side",
          "accent": "amber"
        },
        {
          "id": "iso3",
          "label_hi": "चरण 3 (SAS सर्वांगसमता): △BAD ≅ △CAD",
          "label_en": "Step 3 (SAS Congruence): △BAD ≅ △CAD",
          "detail_hi": "दो भुजाएँ व उनके अंतर्गत कोण बराबर हैं",
          "detail_en": "Two sides and included angle are equal",
          "accent": "amber"
        },
        {
          "id": "iso4",
          "label_hi": "चरण 4 (CPCT निष्कर्ष): ∠ABD = ∠ACD ⇒ ∠B = ∠C (इति सिद्धम्!)",
          "label_en": "Step 4 (CPCT Conclusion): ∠B = ∠C (Q.E.D.!)",
          "detail_hi": "साथ ही BD = CD व ∠ADB = ∠ADC = 90° (AD लंब समद्विभाजक भी है!)",
          "detail_en": "Also BD = CD and AD ⊥ BC automatically!",
          "accent": "emerald"
        }
      ],
      "edges": [
        {
          "from": "iso1",
          "to": "iso2",
          "label_hi": "2 त्रिभुज बने",
          "label_en": "Split into 2 triangles"
        },
        {
          "from": "iso2",
          "to": "iso3",
          "label_hi": "SAS नियम",
          "label_en": "Apply SAS"
        },
        {
          "from": "iso3",
          "to": "iso4",
          "label_hi": "CPCT लगाएँ",
          "label_en": "Use CPCT"
        }
      ]
    },
    "concept_md_hi": "### प्रमेय 7.2, प्रमेय 7.3 और समबाहु त्रिभुज परिणाम\n- **प्रमेय 7.2:** समद्विबाहु त्रिभुज की बराबर भुजाओं के सम्मुख कोण बराबर होते हैं ($AB = AC \\implies \\angle C = \\angle B$)।\n- **प्रमेय 7.3 (विलोम):** किसी त्रिभुज के बराबर कोणों की सम्मुख भुजाएँ बराबर होती हैं ($\\angle B = \\angle C \\implies AC = AB$)।\n- **समबाहु त्रिभुज (NCERT Ex 7.2 Q8):** यदि $AB = BC = CA$, तो प्रमेय 7.2 से $\\angle A = \\angle B = \\angle C$। कोण योग $180^\\circ$ से $3\\angle A = 180^\\circ \\implies$ **प्रत्येक कोण $= 60^\\circ$**!\n- **समद्विबाहु समकोण त्रिभुज:** यदि $\\angle B = 90^\\circ$ और $AB = BC$, तो शेष दोनों न्यून कोण $= \\frac{90^\\circ}{2} = 45^\\circ$ प्रत्येक!",
    "concept_md_en": "### Theorems 7.2, 7.3 & Equilateral Triangle Result\n- **Theorem 7.2:** Equal sides have equal opposite angles ($AB = AC \\implies \\angle B = \\angle C$).\n- **Theorem 7.3 (Converse):** Equal angles have equal opposite sides ($\\angle B = \\angle C \\implies AB = AC$).\n- **Equilateral Triangle (Ex 7.2 Q8):** $AB = BC = CA \\implies \\angle A = \\angle B = \\angle C = \\frac{180^\\circ}{3} = 60^\\circ$!",
    "exam_tip_hi": "यदि समद्विबाहु त्रिभुज में शीर्ष कोण $\\angle A$ दिया हो ($AB = AC$), तो आधार का प्रत्येक कोण सीधे **$\\frac{180^\\circ - \\angle A}{2}$** से निकालें! जैसे $\\angle A = 80^\\circ \\implies \\angle B = \\angle C = 50^\\circ$!",
    "exam_tip_en": "When vertex angle $\\angle A$ is given with $AB = AC$, each base angle is immediately **$\\frac{180^\\circ - \\angle A}{2}$**!",
    "glossary_terms": [
      {
        "term_hi": "समद्विबाहु त्रिभुज (Isosceles Triangle)",
        "term_en": "Isosceles Triangle",
        "pronunciation_hi": "सम-द्वि-बा-हु त्रि-भुज",
        "definition_hi": "ऐसा त्रिभुज जिसकी कोई दो भुजाएँ बराबर हों (उनके सम्मुख कोण भी बराबर होते हैं)।",
        "definition_en": "A triangle having at least two equal sides (and consequently two equal opposite angles)."
      },
      {
        "term_hi": "शीर्षलंब (Altitude)",
        "term_en": "Altitude of a Triangle",
        "pronunciation_hi": "शीर्-ष-लंब",
        "definition_hi": "त्रिभुज के किसी शीर्ष से सम्मुख भुजा पर डाला गया लंब ($90^\\circ$) रेखाखंड।",
        "definition_en": "A perpendicular segment drawn from a vertex of a triangle to the opposite side."
      }
    ],
    "quick_check": {
      "q_hi": "यदि समद्विबाहु $\\triangle ABC$ में $AB = AC$ और $\\angle B = 65^\\circ$ हो, तो शीर्ष कोण $\\angle A$ कितना होगा?",
      "q_en": "In isosceles $\\triangle ABC$ with $AB = AC$ and $\\angle B = 65^\\circ$, find $\\angle A$.",
      "answer_hi": "$\\angle C = \\angle B = 65^\\circ \\implies \\angle A = 180^\\circ - 130^\\circ = 50^\\circ$।",
      "answer_en": "$\\angle C = 65^\\circ \\implies \\angle A = 180^\\circ - 130^\\circ = 50^\\circ$."
    }
  },
  {
    "id": "math9-7-sec3",
    "order": 3,
    "heading_hi": "3. त्रिभुज में असमिकाएँ (Inequalities in a Triangle — प्रमेय 7.6, 7.7 व 7.8)",
    "heading_en": "3. Inequalities in a Triangle (Theorems 7.6, 7.7 & 7.8)",
    "analogy_hi": "मान लीजिए आपको स्कूल से घर जाना है — सीधे रास्ते ($c$) से जाएँगे या दोस्त के घर घूमकर ($a + b$) जाएँगे? हमेशा घूमकर जाने वाली दो भुजाओं का योग सीधे रास्ते से **बड़ा** होगा ($a + b > c$)! यही **त्रिभुज असमिका (प्रमेय 7.8)** है — और दो छड़ियों का मुँह जितना बड़ा खोलेंगे (बड़ा कोण), सामने की दूरी (सम्मुख भुजा) भी उतनी ही लंबी होगी!",
    "analogy_en": "Walking directly from school to home ($c$) is ALWAYS shorter than detouring via a friend's house ($a + b$) — so **$a + b > c$**! And the wider you open two sticks (larger angle), the longer the gap across them (longer opposite side)!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "त्रिभुज की तीनों असमिका प्रमेय (NCERT Ex 7.4 मास्टर सारणी)",
      "title_en": "All Three Triangle Inequality Theorems (NCERT Ex 7.4)",
      "headers_hi": [
        "प्रमेय",
        "कथन (Statement)",
        "प्रमुख परिणाम / उदाहरण"
      ],
      "headers_en": [
        "Theorem",
        "Statement",
        "Key Consequence / Example"
      ],
      "rows": [
        {
          "cells_hi": [
            "प्रमेय 7.6",
            "यदि त्रिभुज की दो भुजाएँ असमान हों, तो लंबी भुजा के सामने का कोण बड़ा होता है",
            "AB > AC ⇒ ∠C > ∠B"
          ],
          "cells_en": [
            "Theorem 7.6",
            "Angle opposite to the longer side is larger",
            "AB > AC => ∠C > ∠B"
          ]
        },
        {
          "cells_hi": [
            "प्रमेय 7.7",
            "किसी त्रिभुज में बड़े कोण की सम्मुख भुजा लंबी होती है",
            "समकोण त्रिभुज में 90° सबसे बड़ा कोण ⇒ कर्ण सबसे लंबी भुजा (Ex 7.4 Q1)"
          ],
          "cells_en": [
            "Theorem 7.7",
            "Side opposite to the larger angle is longer",
            "In a right triangle, 90 deg is largest => Hypotenuse is longest side"
          ]
        },
        {
          "cells_hi": [
            "प्रमेय 7.8",
            "त्रिभुज की किन्हीं दो भुजाओं का योग तीसरी भुजा से बड़ा होता है",
            "a + b > c, b + c > a, c + a > b (अतः 2, 3, 5 सेमी से त्रिभुज असंभव!)"
          ],
          "cells_en": [
            "Theorem 7.8",
            "Sum of any two sides of a triangle is greater than the third side",
            "a + b > c (so lengths 2, 3, 5 cm CANNOT form a triangle!)"
          ]
        },
        {
          "cells_hi": [
            "लंबतम दूरी (Q6)",
            "एक रेखा पर स्थित न होने वाले बिंदु से खींचे सभी रेखाखंडों में लंब सबसे छोटा होता है",
            "समकोण त्रिभुज में कर्ण > लंब (प्रमेय 7.7 से)"
          ],
          "cells_en": [
            "Shortest Seg (Q6)",
            "Of all segments from a point to a line, the perpendicular is shortest",
            "Hypotenuse > perpendicular leg by Theorem 7.7"
          ]
        }
      ]
    },
    "concept_md_hi": "### त्रिभुज बनने की त्वरित जाँच (OMR सुपर ट्रिक!)\nतीन दी गई भुजाओं $a, b, c$ से त्रिभुज केवल तभी बन सकता है जब **दो छोटी भुजाओं का योग सबसे बड़ी भुजा से सख्त रूप से बड़ा हो**:\n- $5, 6, 9$: $5 + 6 = 11 > 9 \\implies$ **त्रिभुज संभव है!**\n- $2, 3, 5$: $2 + 3 = 5$ (बड़ा नहीं, बराबर है!) $\\implies$ **असंभव!**\n- $3, 4, 8$: $3 + 4 = 7 < 8 \\implies$ **असंभव!**\n- **अंतर नियम:** तीसरी भुजा सदैव शेष दो भुजाओं के अंतर से बड़ी और योग से छोटी होती है: $|a - b| < c < a + b$।",
    "concept_md_en": "### Instant Triangle Feasibility Test\nCheck whether the sum of the **two smaller sides** strictly exceeds the **longest side**:\n- $5, 6, 9$: $5 + 6 = 11 > 9$ (**Valid**).\n- $2, 3, 5$: $2 + 3 = 5$ (not strictly greater $\\implies$ **Impossible**!).\n- Generally: $|a - b| < c < a + b$.",
    "exam_tip_hi": "Ex 7.4 Q1 (\"सिद्ध करें कि समकोण त्रिभुज में कर्ण सबसे लंबी भुजा होती है\"): केवल $3$ पंक्तियाँ लिखें — चूँकि $\\angle B = 90^\\circ$, अतः $\\angle A + \\angle C = 90^\\circ \\implies \\angle B > \\angle A$ और $\\angle B > \\angle C$; प्रमेय 7.7 से $AC > BC$ तथा $AC > AB$!",
    "exam_tip_en": "Ex 7.4 Q1 takes just 3 lines: $\\angle B = 90^\\circ \\implies \\angle A + \\angle C = 90^\\circ \\implies \\angle B$ is strictly largest $\\implies$ opposite side $AC$ (hypotenuse) is longest by Thm 7.7!",
    "glossary_terms": [
      {
        "term_hi": "त्रिभुज असमिका (Triangle Inequality)",
        "term_en": "Triangle Inequality",
        "pronunciation_hi": "त्रि-भुज अ-स-मि-का",
        "definition_hi": "प्रमेय 7.8: किसी त्रिभुज की किन्हीं दो भुजाओं की लंबाइयों का योग सदैव तीसरी भुजा की लंबाई से अधिक होता है।",
        "definition_en": "Theorem 7.8: The sum of the lengths of any two sides of a triangle is strictly greater than the third side."
      },
      {
        "term_hi": "कर्ण (Hypotenuse)",
        "term_en": "Hypotenuse",
        "pronunciation_hi": "कर्ण",
        "definition_hi": "समकोण त्रिभुज में $90^\\circ$ के कोण के ठीक सामने स्थित सबसे लंबी भुजा।",
        "definition_en": "The side opposite the $90^\\circ$ right angle — always the longest side of a right triangle."
      }
    ],
    "quick_check": {
      "q_hi": "क्या $4$ सेमी, $5$ सेमी और $10$ सेमी भुजाओं से कोई त्रिभुज बनाया जा सकता है?",
      "q_en": "Can a triangle be constructed with sides $4$ cm, $5$ cm, and $10$ cm?",
      "answer_hi": "**नहीं**, क्योंकि $4 + 5 = 9 < 10$ (दो भुजाओं का योग तीसरी से बड़ा नहीं है)।",
      "answer_en": "**No**, because $4 + 5 = 9 < 10$, violating the Triangle Inequality."
    }
  },
  {
    "id": "math9-7-sec4",
    "order": 4,
    "heading_hi": "4. अध्याय 7 के 5 महासूत्र — सर्वांगसमता, समद्विबाहु व असमिका कार्ड",
    "heading_en": "4. Five Master Formulas of Chapter 7 — Congruence, Isosceles & Inequalities",
    "analogy_hi": "पूरे अध्याय 7 के सभी 8 प्रमेय नीचे 4 संक्षिप्त सूत्र-कार्डों में समाए हैं — परीक्षा से पहले इन्हें देखकर हर प्रमाण में सही कारण तुरंत याद आ जाएगा!",
    "analogy_en": "All 8 theorems of Chapter 7 fit inside 4 crisp formula cards below — scan them before any test to recall every exact justification!",
    "visual_diagram": {
      "type": "FORMULA_CARD",
      "title_hi": "त्रिभुज (अध्याय 7) — 4 अनिवार्य प्रमेय कार्ड",
      "title_en": "Triangles (Chapter 7) — 4 Essential Theorem Cards",
      "formulas": [
        {
          "latex": "\\text{Valid: SAS, ASA, AAS, SSS, RHS} \\quad (\\text{Invalid: AAA, SSA})",
          "meaning_hi": "त्रिभुज सर्वांगसमता की पाँचों मान्य कसौटियाँ एवं 2 अमान्य जाल",
          "meaning_en": "5 valid congruence criteria and 2 invalid traps",
          "example_hi": "समकोण त्रिभुज में कर्ण व एक भुजा समान ⇒ RHS",
          "example_en": "Right triangle with equal hyp & leg => RHS"
        },
        {
          "latex": "AB = AC \\iff \\angle C = \\angle B",
          "meaning_hi": "समद्विबाहु त्रिभुज प्रमेय (7.2) व उसका विलोम (7.3)",
          "meaning_en": "Isosceles Triangle Theorem (7.2) and Converse (7.3)",
          "example_hi": "यदि AB = AC और ∠A = 70° ⇒ ∠B = ∠C = 55°",
          "example_en": "If AB = AC and ∠A = 70 deg => ∠B = ∠C = 55 deg"
        },
        {
          "latex": "AB > AC \\iff \\angle C > \\angle B",
          "meaning_hi": "असमिका प्रमेय 7.6 व 7.7 (बड़ी भुजा ⇔ बड़ा सम्मुख कोण)",
          "meaning_en": "Inequality Theorems 7.6 & 7.7 (longer side <=> larger angle)",
          "example_hi": "समकोण त्रिभुज में कर्ण सबसे बड़ी भुजा होती है",
          "example_en": "Hypotenuse is the longest side of a right triangle"
        },
        {
          "latex": "a + b > c, \\quad b + c > a, \\quad c + a > b",
          "meaning_hi": "त्रिभुज असमिका प्रमेय 7.8",
          "meaning_en": "Triangle Inequality Theorem 7.8",
          "example_hi": "5, 6, 9 वैध हैं (5+6 > 9); 2, 3, 5 अवैध हैं",
          "example_en": "5, 6, 9 valid (5+6 > 9); 2, 3, 5 invalid"
        }
      ]
    },
    "concept_md_hi": "### प्रमाणों में सर्वांगसमता कसौटी चुनने का 3-सेकंड चेकलिस्ट\n- यदि **तीनों भुजाएँ** दी हों $\\to$ **SSS**\n- यदि **$90^\\circ$ कोण और कर्ण** बराबर हों $\\to$ **RHS**\n- यदि **दो भुजाएँ और बीच का कोण** बराबर हों $\\to$ **SAS**\n- यदि **दो कोण और कोई एक संगत भुजा** बराबर हों $\\to$ **ASA** या **AAS**!",
    "concept_md_en": "### 3-Second Checklist to Pick the Right Congruence Rule\n- 3 sides $\\to$ **SSS** | $90^\\circ$ + hypotenuse + side $\\to$ **RHS** | 2 sides + included angle $\\to$ **SAS** | 2 angles + side $\\to$ **ASA / AAS**!",
    "exam_tip_hi": "उभयनिष्ठ भुजा ($AD = AD$), शीर्षाभिमुख कोण ($\\angle AOD = \\angle BOC$) तथा एकांतर अंतःकोण ($l \\parallel m$) — ये तीन \"छिपी हुई समानताएँ\" हर ज्यामिति प्रमाण में तीसरी शर्त पूरी करती हैं!",
    "exam_tip_en": "Common side ($AD = AD$), vertically opposite angles, and alternate interior angles are the 3 \"hidden equalities\" that complete almost every congruence proof!",
    "glossary_terms": [
      {
        "term_hi": "माध्यिका (Median)",
        "term_en": "Median of a Triangle",
        "pronunciation_hi": "माध्-यि-का",
        "definition_hi": "त्रिभुज के किसी शीर्ष को सम्मुख भुजा के मध्यबिंदु से मिलाने वाला रेखाखंड।",
        "definition_en": "A line segment joining a vertex of a triangle to the midpoint of the opposite side."
      },
      {
        "term_hi": "लंब समद्विभाजक",
        "term_en": "Perpendicular Bisector",
        "pronunciation_hi": "लंब सम-द्वि-भा-जक",
        "definition_hi": "वह रेखा जो किसी रेखाखंड को उसके मध्यबिंदु पर $90^\\circ$ के कोण पर दो बराबर भागों में बाँटती है।",
        "definition_en": "A line dividing a line segment into two equal halves at a $90^\\circ$ right angle."
      }
    ],
    "quick_check": {
      "q_hi": "यदि दो त्रिभुजों में दो भुजाएँ और एक गैर-अंतर्गत कोण बराबर हों (SSA), तो क्या वे सदैव सर्वांगसम होंगे?",
      "q_en": "If two triangles share two sides and a non-included angle (SSA), must they be congruent?",
      "answer_hi": "**नहीं**, क्योंकि SSA सर्वांगसमता की कसौटी नहीं है (केवल अंतर्गत कोण SAS या समकोण-कर्ण RHS मान्य है)।",
      "answer_en": "**No**, SSA is not a valid congruence criterion (only included-angle SAS or right-angle RHS works)."
    }
  },
  {
    "id": "math9-7-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (NCERT/SCERT बिहार) के संपूर्ण अभ्यास हल एवं मुख्य उदाहरण (Ex 7.1–7.4)",
    "heading_en": "5. Complete NCERT / SCERT Bihar Textbook Exercises & Solved Examples (Ex 7.1–7.4)",
    "analogy_hi": "प्रश्नावली 7.1 से 7.4 तक हर प्रमुख प्रमाण में कौन-सी सर्वांगसमता कसौटी व मुख्य चरण लगते हैं, नीचे सारणीबद्ध कुंजी में तुरंत देखें!",
    "analogy_en": "Every key proof across NCERT/SCERT Exercises 7.1–7.4 is mapped to its exact congruence rule and final conclusion below!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "NCERT/SCERT प्रश्नावली 7.1 से 7.4 — संपूर्ण अभ्यास हल कुंजी",
      "title_en": "NCERT/SCERT Exercises 7.1 to 7.4 — Complete Solution Key",
      "headers_hi": [
        "प्रश्नावली",
        "मुख्य पाठ्यपुस्तक प्रश्न",
        "प्रयुक्त कसौटी / प्रमेय",
        "मुख्य निष्कर्ष (CPCT / प्रमाण)"
      ],
      "headers_en": [
        "Exercise",
        "Key Textbook Problem",
        "Rule / Theorem Used",
        "Key Conclusion (CPCT / Proof)"
      ],
      "rows": [
        {
          "cells_hi": [
            "Ex 7.1 Q1",
            "चतुर्भुज ACBD में AC = AD, AB कोण A को समद्विभाजित करता है",
            "SAS (AC=AD, ∠CAB=∠DAB, AB=AB)",
            "△ABC ≅ △ABD ⇒ BC = BD (CPCT)"
          ],
          "cells_en": [
            "Ex 7.1 Q1",
            "Quad ACBD: AC = AD, AB bisects ∠A",
            "SAS (AC=AD, ∠CAB=∠DAB, AB=AB)",
            "△ABC ≅ △ABD => BC = BD (CPCT)"
          ]
        },
        {
          "cells_hi": [
            "Ex 7.1 Q3",
            "AD व BC रेखाखंड AB पर बराबर लंब हैं; CD, AB को समद्विभाजित करता है",
            "AAS (90°, शीर्षाभिमुख, AD=BC)",
            "△OAD ≅ △OBC ⇒ OA = OB"
          ],
          "cells_en": [
            "Ex 7.1 Q3",
            "AD & BC are equal perpendiculars to AB",
            "AAS (90°, vertically opp, AD=BC)",
            "△OAD ≅ △OBC => OA = OB"
          ]
        },
        {
          "cells_hi": [
            "Ex 7.1 Q6",
            "AC = AE, AB = AD, ∠BAD = ∠EAC ⇒ BC = DE",
            "दोनों कोणों में ∠DAC जोड़कर SAS",
            "△ABC ≅ △ADE ⇒ BC = DE (CPCT)"
          ],
          "cells_en": [
            "Ex 7.1 Q6",
            "AC = AE, AB = AD, ∠BAD = ∠EAC => BC = DE",
            "Add ∠DAC to both angles, then SAS",
            "△ABC ≅ △ADE => BC = DE (CPCT)"
          ]
        },
        {
          "cells_hi": [
            "Ex 7.2 Q2",
            "AD, BC का लंब समद्विभाजक है ⇒ △ABC समद्विबाहु है",
            "SAS (BD=CD, 90°, AD=AD)",
            "△ABD ≅ △ACD ⇒ AB = AC"
          ],
          "cells_en": [
            "Ex 7.2 Q2",
            "AD is perpendicular bisector of BC => isosceles",
            "SAS (BD=CD, 90°, AD=AD)",
            "△ABD ≅ △ACD => AB = AC"
          ]
        },
        {
          "cells_hi": [
            "Ex 7.2 Q8",
            "दर्शाइए समबाहु त्रिभुज का प्रत्येक कोण 60° होता है",
            "प्रमेय 7.2 + कोण योग 180°",
            "3∠A = 180° ⇒ ∠A = ∠B = ∠C = 60°"
          ],
          "cells_en": [
            "Ex 7.2 Q8",
            "Show each angle of an equilateral triangle is 60 deg",
            "Thm 7.2 + angle sum 180 deg",
            "3∠A = 180° => ∠A = ∠B = ∠C = 60°"
          ]
        },
        {
          "cells_hi": [
            "Ex 7.3 Q1",
            "समान आधार BC पर दो समद्विबाहु △ABC व △DBC",
            "SSS से △ABD ≅ △ACD, फिर SAS",
            "AP, ∠A व ∠D समद्विभाजित करता है व BC का लंब समद्विभाजक"
          ],
          "cells_en": [
            "Ex 7.3 Q1",
            "Two isosceles △ABC & △DBC on same base BC",
            "SSS for △ABD ≅ △ACD, then SAS",
            "AP bisects ∠A & ∠D and perp-bisects BC"
          ]
        },
        {
          "cells_hi": [
            "Ex 7.3 Q4",
            "शीर्षलंब BE = CF ⇒ सिद्ध करें △ABC समद्विबाहु है",
            "RHS (△BCE ≅ △CBF में BC कर्ण, BE=CF)",
            "∠B = ∠C (CPCT) ⇒ AB = AC (प्रमेय 7.3)"
          ],
          "cells_en": [
            "Ex 7.3 Q4",
            "Equal altitudes BE = CF => △ABC is isosceles",
            "RHS on △BCE ≅ △CBF (hyp BC, BE=CF)",
            "∠B = ∠C => AB = AC (Thm 7.3)"
          ]
        },
        {
          "cells_hi": [
            "Ex 7.4 Q1",
            "दर्शाइए समकोण त्रिभुज में कर्ण सबसे लंबी भुजा है",
            "∠B = 90° ⇒ ∠B > ∠A, ∠B > ∠C",
            "प्रमेय 7.7 से कर्ण AC > BC व AC > AB"
          ],
          "cells_en": [
            "Ex 7.4 Q1",
            "Show hypotenuse is longest side in right triangle",
            "∠B = 90° > ∠A and ∠C",
            "By Thm 7.7, hypotenuse AC is longest"
          ]
        }
      ]
    },
    "concept_md_hi": "### Ex 7.3 Q4 (RHS सर्वांगसमता का उत्कृष्ट उदाहरण)\n- **दिया है:** $\\triangle ABC$ में दो बराबर शीर्षलंब $BE = CF$ ($BE \\perp AC, CF \\perp AB$)।\n- **सिद्ध करना है:** $AB = AC$।\n- **उपपत्ति:** समकोण $\\triangle BCE$ और $\\triangle CBF$ में:\n  1. $\\angle BEC = \\angle CFB = 90^\\circ$ (शीर्षलंब)\n  2. $BC = CB$ (उभयनिष्ठ कर्ण)\n  3. $BE = CF$ (दिया है)\n  अतः **RHS** कसौटी से $\\triangle BCE \\cong \\triangle CBF \\implies \\angle BCE = \\angle CBF$ (CPCT) $\\implies \\angle C = \\angle B \\implies AB = AC$ (प्रमेय 7.3)!",
    "concept_md_en": "### Classic RHS Proof (Ex 7.3 Q4)\nIn right triangles $\\triangle BCE$ and $\\triangle CBF$: $\\angle BEC = \\angle CFB = 90^\\circ$, common hypotenuse $BC = CB$, and $BE = CF$. By **RHS**, $\\triangle BCE \\cong \\triangle CBF \\implies \\angle C = \\angle B$ (CPCT) $\\implies AB = AC$ (Theorem 7.3)!",
    "exam_tip_hi": "Ex 7.1 Q6 और Ex 7.2 Q6 जैसे प्रश्नों में जब बीच का एक छोटा कोण दोनों त्रिभुजों से छूटा हो, तो दोनों ओर वह उभयनिष्ठ कोण जोड़ दें — SAS तुरंत तैयार हो जाता है!",
    "exam_tip_en": "Whenever two given equal angles leave out a middle gap angle (like Ex 7.1 Q6), add the common gap angle to both sides — SAS clicks into place immediately!",
    "glossary_terms": [
      {
        "term_hi": "अंतर्गत कोण (Included Angle)",
        "term_en": "Included Angle",
        "pronunciation_hi": "अं-तर्-गत कोण",
        "definition_hi": "त्रिभुज की किन्हीं दो भुजाओं के ठीक बीच उनके उभयनिष्ठ शीर्ष पर बना कोण (SAS के लिए अनिवार्य)।",
        "definition_en": "The angle formed directly between two given sides at their shared vertex (essential for SAS)."
      },
      {
        "term_hi": "समरूप त्रिभुज (Similar Triangles)",
        "term_en": "Similar Triangles",
        "pronunciation_hi": "सम-रूप त्रि-भुज",
        "definition_hi": "समान आकार (समान कोण) वाले त्रिभुज जिनकी माप भिन्न हो सकती है — AAA से समरूपता मिलती है, सर्वांगसमता नहीं।",
        "definition_en": "Triangles of the same shape (equal angles) but not necessarily equal size — AAA yields similarity, not congruence."
      }
    ],
    "quick_check": {
      "q_hi": "यदि $\\triangle PQR$ में $\\angle P = 70^\\circ, \\angle Q = 50^\\circ, \\angle R = 60^\\circ$ हो, तो सबसे लंबी भुजा कौन-सी होगी?",
      "q_en": "In $\\triangle PQR$ with $\\angle P = 70^\\circ, \\angle Q = 50^\\circ, \\angle R = 60^\\circ$, which side is longest?",
      "answer_hi": "सबसे बड़ा कोण $\\angle P = 70^\\circ$ है, अतः इसके सामने की भुजा **$QR$** सबसे लंबी होगी (प्रमेय 7.7)।",
      "answer_en": "Largest angle is $\\angle P = 70^\\circ$, so opposite side **$QR$** is the longest (Theorem 7.7)."
    }
  },
  {
    "id": "math9-7-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड कक्षा 9 वार्षिक परीक्षा प्रश्न बैंक एवं मॉडल प्रश्नोत्तर",
    "heading_en": "6. Bihar Board Class 9 Annual Exam Question Bank & Model Q&A",
    "analogy_hi": "त्रिभुज अध्याय से कक्षा 9 की वार्षिक परीक्षा में $10$ अंक आते हैं — प्रमेय 7.2, समबाहु त्रिभुज $60^\\circ$ तथा त्रिभुज असमिका पर हर वर्ष सीधे प्रश्न पूछे जाते हैं!",
    "analogy_en": "Triangles carries $10$ marks in the Class 9 Annual Exam — Theorem 7.2, equilateral $60^\\circ$, and triangle inequalities appear every single year!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB कक्षा 9 वार्षिक परीक्षा — त्रिभुज मॉडल प्रश्न बैंक",
      "title_en": "BSEB Class 9 Annual Exam — Triangles Model Question Bank",
      "headers_hi": [
        "श्रेणी",
        "संभावित परीक्षा प्रश्न",
        "अंक",
        "तुरंत जाँच कुंजी"
      ],
      "headers_en": [
        "Category",
        "High-Yield Exam Question",
        "Marks",
        "Instant Answer Key"
      ],
      "rows": [
        {
          "cells_hi": [
            "OMR 1",
            "निम्न में कौन सर्वांगसमता कसौटी नहीं है: SAS, ASA, SSA, SSS?",
            "1M",
            "SSA (अमान्य कसौटी)"
          ],
          "cells_en": [
            "OMR 1",
            "Which is NOT a congruence rule: SAS, ASA, SSA, SSS?",
            "1M",
            "SSA (invalid rule)"
          ]
        },
        {
          "cells_hi": [
            "OMR 2",
            "समबाहु त्रिभुज का प्रत्येक कोण कितना होता है?",
            "1M",
            "60°"
          ],
          "cells_en": [
            "OMR 2",
            "Each angle of an equilateral triangle?",
            "1M",
            "60 deg"
          ]
        },
        {
          "cells_hi": [
            "OMR 3",
            "किन भुजाओं से त्रिभुज संभव है: (2,3,5) या (5,6,9)?",
            "1M",
            "(5, 6, 9) क्योंकि 5 + 6 > 9"
          ],
          "cells_en": [
            "OMR 3",
            "Which sides form a triangle: (2,3,5) or (5,6,9)?",
            "1M",
            "(5, 6, 9) since 5 + 6 > 9"
          ]
        },
        {
          "cells_hi": [
            "लघु (2M)",
            "सिद्ध करें समबाहु त्रिभुज का प्रत्येक कोण 60° होता है।",
            "2M",
            "प्रमेय 7.2 + 3∠A = 180° ⇒ 60°"
          ],
          "cells_en": [
            "Short (2M)",
            "Prove each angle of an equilateral triangle is 60 deg.",
            "2M",
            "Thm 7.2 + 3∠A = 180° => 60°"
          ]
        },
        {
          "cells_hi": [
            "दीर्घ (5M)",
            "प्रमेय 7.2 सिद्ध करें (AB = AC ⇒ ∠B = ∠C) + ∠A = 70° से ∠B, ∠C निकालें।",
            "5M",
            "SAS प्रमाण + ∠B = ∠C = 55°"
          ],
          "cells_en": [
            "Long (5M)",
            "Prove Thm 7.2 (AB = AC => ∠B = ∠C) + find ∠B, ∠C for ∠A = 70°.",
            "5M",
            "SAS proof + ∠B = ∠C = 55°"
          ]
        }
      ]
    },
    "concept_md_hi": "### परीक्षा में पूरे अंक लाने की कुंजी\n- दो त्रिभुजों को सर्वांगसम लिखते समय हमेशा तीनों बराबर शर्तों के सामने कारण (`दिया है`, `उभयनिष्ठ`, `रचना से`, `शीर्षाभिमुख`) लिखें।\n- सर्वांगसमता सिद्ध होने के तुरंत बाद जो भुजा या कोण बराबर लिखें, उसके सामने `(CPCT द्वारा)` अवश्य लिखें।",
    "concept_md_en": "### Key to Full Marks in Congruence Proofs\nList all 3 equal parts with crisp reasons (Given / Common / Construction / Vertically opposite), name the criterion (SAS/ASA/AAS/SSS/RHS), and cite `(by CPCT)` for any deduced equality!",
    "exam_tip_hi": "यदि समकोण त्रिभुज की दो भुजाएँ $AB = BC$ बराबर हों, तो वह **समद्विबाहु समकोण त्रिभुज** होता है जिसके कोण सदैव $90^\\circ, 45^\\circ, 45^\\circ$ होते हैं!",
    "exam_tip_en": "An isosceles right triangle always has angles $90^\\circ, 45^\\circ, 45^\\circ$!",
    "glossary_terms": [
      {
        "term_hi": "समद्विबाहु समकोण त्रिभुज",
        "term_en": "Isosceles Right Triangle",
        "pronunciation_hi": "सम-द्वि-बा-हु सम-कोण त्रि-भुज",
        "definition_hi": "ऐसा समकोण त्रिभुज जिसमें $90^\\circ$ बनाने वाली दोनों भुजाएँ बराबर हों (कोण $90^\\circ, 45^\\circ, 45^\\circ$)।",
        "definition_en": "A right triangle whose two perpendicular legs are equal, giving angles $90^\\circ, 45^\\circ, 45^\\circ$."
      },
      {
        "term_hi": "उभयनिष्ठ भुजा (Common Side)",
        "term_en": "Common Side",
        "pronunciation_hi": "उ-भय-निष्ठ भु-जा",
        "definition_hi": "वह भुजा जो दो संलग्न त्रिभुजों दोनों में साझा होती है (जैसे $AD = AD$)।",
        "definition_en": "A side shared by two adjacent triangles in a figure (reflexively equal to itself)."
      }
    ],
    "quick_check": {
      "q_hi": "यदि $\\triangle ABC$ में $\\angle A = 90^\\circ$ और $AB = AC$ हो, तो $\\angle B$ व $\\angle C$ के मान क्या होंगे?",
      "q_en": "In $\\triangle ABC$ with $\\angle A = 90^\\circ$ and $AB = AC$, find $\\angle B$ and $\\angle C$.",
      "answer_hi": "$\\angle B = \\angle C = \\frac{180^\\circ - 90^\\circ}{2} = 45^\\circ$।",
      "answer_en": "$\\angle B = \\angle C = 45^\\circ$."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [
    {
      "latex": "\\text{Congruence Rules: SAS, ASA, AAS, SSS, RHS}",
      "label_hi": "सर्वांगसमता की पाँचों मान्य कसौटियाँ",
      "label_en": "Five Valid Congruence Criteria",
      "when_to_use_hi": "दो त्रिभुजों को सर्वांगसम सिद्ध करने में (AAA व SSA अमान्य)",
      "when_to_use_en": "Proving two triangles congruent (never use AAA or SSA)"
    },
    {
      "latex": "AB = AC \\iff \\angle C = \\angle B",
      "label_hi": "समद्विबाहु त्रिभुज प्रमेय (7.2) व विलोम (7.3)",
      "label_en": "Isosceles Triangle Theorem & Converse",
      "when_to_use_hi": "बराबर भुजाओं से कोण या बराबर कोणों से भुजाएँ सिद्ध करने में",
      "when_to_use_en": "Relating equal sides and equal opposite angles"
    },
    {
      "latex": "AB > AC \\iff \\angle C > \\angle B",
      "label_hi": "त्रिभुज भुजा-कोण असमिका (प्रमेय 7.6 व 7.7)",
      "label_en": "Side-Angle Inequality (Theorems 7.6 & 7.7)",
      "when_to_use_hi": "सबसे लंबी भुजा या सबसे बड़े कोण की पहचान में",
      "when_to_use_en": "Identifying longest side or largest angle in a triangle"
    },
    {
      "latex": "a + b > c, \\qquad b + c > a, \\qquad c + a > b",
      "label_hi": "त्रिभुज असमिका (प्रमेय 7.8)",
      "label_en": "Triangle Inequality (Theorem 7.8)",
      "when_to_use_hi": "तीन दी गई लंबाइयों से त्रिभुज की संभवता जाँचने में",
      "when_to_use_en": "Checking whether 3 side lengths can form a triangle"
    }
  ],
  "key_dates_or_facts": [
    {
      "tag": "CPCT",
      "fact_hi": "सर्वांगसम त्रिभुजों के संगत भाग (भुजाएँ व कोण) सदैव बराबर होते हैं।",
      "fact_en": "Corresponding Parts of Congruent Triangles are always equal."
    },
    {
      "tag": "60°",
      "fact_hi": "समबाहु त्रिभुज का प्रत्येक कोण ठीक 60° होता है।",
      "fact_en": "Every interior angle of an equilateral triangle is 60 deg."
    },
    {
      "tag": "Hypotenuse",
      "fact_hi": "समकोण त्रिभुज में कर्ण (90° के सम्मुख भुजा) सदैव सबसे लंबी भुजा होती है।",
      "fact_en": "The hypotenuse opposite 90 deg is always the longest side of a right triangle."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "तीनों कोण बराबर देखकर AAA को सर्वांगसमता कसौटी लिख देना।",
      "mistake_en": "Using AAA as a congruence criterion when all three angles match.",
      "fix_hi": "AAA से त्रिभुज केवल समरूप (Similar) होते हैं, सर्वांगसम होने के लिए कम से कम एक संगत भुजा बराबर होनी चाहिए!",
      "fix_en": "AAA gives similarity only; congruence always requires at least one matching equal side!"
    },
    {
      "mistake_hi": "SAS लगाते समय गैर-अंतर्गत कोण लेकर सर्वांगसमता सिद्ध कर देना।",
      "mistake_en": "Applying SAS when the equal angle is NOT between the two equal sides.",
      "fix_hi": "जाँचें कि कोण ठीक दोनों बराबर भुजाओं के उभयनिष्ठ शीर्ष पर बना हो (वरना वह SSA है जो अमान्य है)!",
      "fix_en": "Verify the angle sits right at the shared vertex of the two equal sides (otherwise it is invalid SSA)!"
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "सर्वांगसमता कसौटी पहचान (SAS/ASA/SSS/RHS vs AAA/SSA)",
      "topic_en": "Congruence Criteria Identification MCQs",
      "years": [
        "Model 2023",
        "Model 2024",
        "Model 2025"
      ],
      "expected_marks": 3
    },
    {
      "topic_hi": "समद्विबाहु त्रिभुज प्रमेय 7.2 व समबाहु 60° प्रमाण",
      "topic_en": "Isosceles Theorem 7.2 & Equilateral 60 deg Proof",
      "years": [
        "Model 2023",
        "Model 2024",
        "Model 2025"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "त्रिभुज असमिका व कर्ण सबसे लंबी भुजा (Ex 7.4)",
      "topic_en": "Triangle Inequalities & Longest Side (Ex 7.4)",
      "years": [
        "Model 2024",
        "Model 2025"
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
  'bseb-9-math-ch7',
  3,
  'छात्र सर्वांगसमता की पाँचों कसौटियों (SAS, ASA, AAS, SSS, RHS) का प्रयोग कर सकेंगे, समद्विबाहु त्रिभुज प्रमेय 7.2 व 7.3 सिद्ध कर सकेंगे तथा त्रिभुज की असमिकाओं (Ex 7.4) से प्रश्न हल कर सकेंगे।',
  'Students will apply all 5 congruence criteria, prove Isosceles Triangle Theorems 7.2 & 7.3, and solve triangle inequality problems.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "सर्वांगसमता का अर्थ, CPCT व पाँचों कसौटियाँ (बनाम AAA/SSA)",
    "phase_en": "Congruence, CPCT & Five Criteria (vs AAA/SSA Traps)",
    "teacher_action_hi": "कागज़ से कटे दो जुड़वाँ त्रिभुजों को एक के ऊपर एक रखकर सर्वांगसमता और CPCT दिखाएँ; फिर छोटे व बड़े समबाहु त्रिभुज से दिखाएँ कि AAA क्यों विफल होता है।",
    "teacher_action_en": "Superimpose two paper cutout twin triangles to show congruence & CPCT; contrast two differently sized equilateral triangles to disprove AAA.",
    "student_check_hi": "पूछें: यदि △ABC ≅ △PQR तो भुजा QR और कोण P किसके बराबर हैं?",
    "student_check_en": "Check: If △ABC ≅ △PQR, what equal QR and ∠P?"
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "समद्विबाहु त्रिभुज प्रमेय 7.2, 7.3 एवं समबाहु 60° प्रमाण",
    "phase_en": "Isosceles Theorems 7.2, 7.3 & Equilateral 60 deg Proof",
    "teacher_action_hi": "बोर्ड पर कोण समद्विभाजक AD की रचना से प्रमेय 7.2 सिद्ध कराएँ और Ex 7.2 Q8 (समबाहु 60°) व Ex 7.3 Q4 (RHS) हल कराएँ।",
    "teacher_action_en": "Prove Theorem 7.2 via angle bisector AD on the board, then solve Ex 7.2 Q8 (equilateral 60 deg) and Ex 7.3 Q4 (RHS).",
    "student_check_hi": "छात्रों से AB = AC, ∠A = 70° होने पर ∠B व ∠C निकलवाएँ।",
    "student_check_en": "Have students compute ∠B and ∠C when AB = AC and ∠A = 70 deg."
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "त्रिभुज की असमिकाएँ (प्रमेय 7.6, 7.7, 7.8) — छड़ी प्रयोग",
    "phase_en": "Triangle Inequalities (Theorems 7.6–7.8) — Stick Demo",
    "teacher_action_hi": "2 सेमी, 3 सेमी और 6 सेमी की 3 छड़ियों/माचिस तिल्लियों से दिखाएँ कि वे मिलकर त्रिभुज नहीं बना पातीं (2+3 < 6), फिर कर्ण सबसे लंबी भुजा सिद्ध करें।",
    "teacher_action_en": "Use sticks of 2, 3, and 6 units to physically show 2+3 < 6 cannot close a triangle, then prove hypotenuse is longest.",
    "student_check_hi": "पूछें: क्या 5, 6, 9 सेमी से त्रिभुज बनेगा? और △PQR में ∠R > ∠Q तो कौन-सी भुजा बड़ी है?",
    "student_check_en": "Ask: Do 5, 6, 9 form a triangle? In △PQR, if ∠R > ∠Q, which side is longer?"
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड कुंजी (त्रिभुज)",
    "heading_en": "Blackboard Key (Triangles)",
    "points_hi": [
      "मान्य कसौटियाँ: SAS, ASA, AAS, SSS, RHS | अमान्य: AAA, SSA",
      "CPCT: सर्वांगसम त्रिभुजों की संगत भुजाएँ व कोण बराबर होते हैं",
      "प्रमेय 7.2 व 7.3: AB = AC ⇔ ∠C = ∠B | समबाहु का प्रत्येक कोण = 60°",
      "असमिकाएँ: बड़ा कोण ⇔ लंबी सम्मुख भुजा | दो भुजाओं का योग > तीसरी भुजा (a + b > c)"
    ],
    "points_en": [
      "Valid: SAS, ASA, AAS, SSS, RHS | Invalid: AAA, SSA",
      "CPCT: Corresponding parts of congruent triangles are equal",
      "Thms 7.2 & 7.3: AB = AC <=> ∠C = ∠B | Equilateral angle = 60 deg",
      "Inequalities: Larger angle <=> longer opposite side | a + b > c"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "तीन छड़ी त्रिभुज निर्माण चुनौती (Three-Stick Challenge)",
    "title_en": "Three-Stick Triangle Inequality Challenge",
    "materials_hi": "अलग-अलग लंबाई (3, 4, 5, 8 सेमी) की कागज़ की पट्टियाँ या तिल्लियाँ",
    "materials_en": "Paper strips or sticks of lengths 3, 4, 5, 8 cm",
    "steps_hi": "समूहों को (3, 4, 5) और (3, 4, 8) के सेट देकर त्रिभुज बनाने को कहें; छात्र स्वयं खोज निकालेंगे कि केवल a + b > c होने पर ही त्रिभुज बंद होता है!",
    "steps_en": "Give groups strip sets (3, 4, 5) and (3, 4, 8) to assemble triangles — students discover firsthand that only a + b > c closes a triangle!"
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "यदि △ABC में AB = AC और ∠A = 80° हो तो ∠B व ∠C ज्ञात करें, तथा जाँचें कि (4, 5, 10) से त्रिभुज बनेगा या नहीं।",
    "task_en": "Find ∠B, ∠C if AB = AC and ∠A = 80 deg, and test whether (4, 5, 10) forms a triangle."
  },
  {
    "level": "BOARD",
    "task_hi": "NCERT Ex 7.1 Q1 तथा Ex 7.2 Q8 (समबाहु प्रत्येक कोण 60°) सिद्ध करें।",
    "task_en": "Prove NCERT Ex 7.1 Q1 and Ex 7.2 Q8 (equilateral triangle angles = 60 deg)."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "प्रमेय 7.2 सिद्ध करें तथा Ex 7.4 Q1 (समकोण त्रिभुज में कर्ण सबसे लंबी भुजा) का प्रमाण लिखें।",
    "task_en": "Prove Theorem 7.2 and Ex 7.4 Q1 (hypotenuse is the longest side)."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र सोचते हैं कि यदि दो भुजाओं का योग तीसरी के बराबर हो (जैसे 2 + 3 = 5) तो पतला त्रिभुज बन जाएगा।",
    "misconception_en": "Students think equal sum (2 + 3 = 5) can still form a flat triangle.",
    "correction_hi": "स्केल पर दिखाएँ कि 2 + 3 = 5 एक सीधी रेखा (संरेख बिंदु) बन जाती है, त्रिभुज का क्षेत्रफल शून्य हो जाता है — इसलिए सख्त > चिह्न आवश्यक है!",
    "correction_en": "Show on a ruler that 2 + 3 = 5 collapses into a flat line segment with zero area — strict > is mandatory!"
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
    '10000027-0007-4000-8000-000000000001', 'bseb-9-math', 'bseb-9-math-ch7', 'Five Congruence Criteria', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Class 9',
    'त्रिभुज सर्वांगसमता की पाँचों मान्य कसौटियाँ और दो अमान्य जाल कौन-से हैं?',
    'Name the 5 valid triangle congruence criteria and the 2 invalid traps.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "सर्वांगसमता की सभी 5 मान्य कसौटियाँ लिखें और बताएँ कि कौन-से 2 संयोजन मान्य नहीं हैं।",
  "front_en": "List all 5 valid congruence criteria and the 2 combinations that fail.",
  "back_hi": "मान्य (5): SAS, ASA, AAS, SSS, RHS। अमान्य (2): AAA (केवल समरूपता देता है) तथा SSA (अंतर्गत कोण नहीं)।",
  "back_en": "Valid (5): SAS, ASA, AAS, SSS, RHS. Invalid (2): AAA (similarity only) and SSA (non-included angle).",
  "mnemonic_hi": "SAS, ASA, AAS, SSS, RHS पक्के; AAA और SSA कच्चे!",
  "mnemonic_en": "SAS, ASA, AAS, SSS, RHS work; AAA and SSA fail!",
  "formula_latex": "\\text{Valid: SAS, ASA, AAS, SSS, RHS}"
}$json$::jsonb,
    true
  ),
  (
    '10000027-0007-4000-8000-000000000002', 'bseb-9-math', 'bseb-9-math-ch7', 'Isosceles & Triangle Inequality', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Class 9',
    'समद्विबाहु त्रिभुज प्रमेय (7.2) और त्रिभुज असमिका प्रमेय (7.8) के कथन लिखें।',
    'State the Isosceles Triangle Theorem (7.2) and Triangle Inequality Theorem (7.8).',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "प्रमेय 7.2 (समद्विबाहु) तथा प्रमेय 7.8 (त्रिभुज असमिका) क्या कहते हैं?",
  "front_en": "What do Theorem 7.2 (Isosceles) and Theorem 7.8 (Triangle Inequality) state?",
  "back_hi": "प्रमेय 7.2: बराबर भुजाओं के सम्मुख कोण बराबर होते हैं (AB = AC ⇒ ∠C = ∠B)। प्रमेय 7.8: त्रिभुज की किन्हीं दो भुजाओं का योग तीसरी से बड़ा होता है (a + b > c)।",
  "back_en": "Thm 7.2: Angles opposite equal sides are equal (AB = AC => ∠C = ∠B). Thm 7.8: Sum of any two sides > third side (a + b > c).",
  "mnemonic_hi": "बराबर भुजा ⇒ बराबर कोण; दो का जोड़ > तीसरी भुजा!",
  "mnemonic_en": "Equal sides => equal opposite angles; two sides summed > third side!",
  "formula_latex": "AB = AC \\iff \\angle C = \\angle B, \\qquad a + b > c"
}$json$::jsonb,
    true
  ),
  (
    '10000027-0007-4000-8000-000000000003', 'bseb-9-math', 'bseb-9-math-ch7', 'Congruence Rules Match', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB Class 9',
    'प्रत्येक दी गई शर्त को उसकी सटीक सर्वांगसमता कसौटी से मिलाएँ:',
    'Match each given condition with the exact congruence criterion:',
    NULL, NULL,
    '90° + कर्ण ⇒ RHS; तीनों भुजाएँ ⇒ SSS; दो भुजा + बीच का कोण ⇒ SAS।', '90 deg + hyp => RHS; 3 sides => SSS; 2 sides + included angle => SAS.',
    'चारों सर्वांगसमता कसौटियाँ अपनी परिभाषाओं से सीधे मेल खाती हैं।', 'All four congruence rules match their exact definitions.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "शर्त को सही सर्वांगसमता कसौटी से जोड़ें",
  "instruction_en": "Match each condition to its exact congruence rule",
  "pairs": [
    {
      "id": "tr-m1",
      "left_hi": "दो भुजाएँ व अंतर्गत कोण बराबर",
      "left_en": "Two sides & included angle equal",
      "right_hi": "SAS कसौटी",
      "right_en": "SAS Criterion"
    },
    {
      "id": "tr-m2",
      "left_hi": "दो कोण व अंतर्गत भुजा बराबर",
      "left_en": "Two angles & included side equal",
      "right_hi": "ASA कसौटी",
      "right_en": "ASA Criterion"
    },
    {
      "id": "tr-m3",
      "left_hi": "तीनों संगत भुजाएँ बराबर",
      "left_en": "All three corresponding sides equal",
      "right_hi": "SSS कसौटी",
      "right_en": "SSS Criterion"
    },
    {
      "id": "tr-m4",
      "left_hi": "समकोण, कर्ण व एक भुजा बराबर",
      "left_en": "Right angle, hypotenuse & one leg equal",
      "right_hi": "RHS कसौटी",
      "right_en": "RHS Criterion"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000027-0007-4000-8000-000000000004', 'bseb-9-math', 'bseb-9-math-ch7', 'Isosceles Triangle Congruence Proof Diagram', 'PRACTICE', 'DIAGRAM_LABEL', 'BOARD', 'BSEB Class 9',
    'समद्विबाहु $\triangle ABC$ ($AB = AC, \angle A = 80^\circ$) में कोण समद्विभाजक $AD$ खींचा गया है। आकृति में चिह्नित (1), (2) और (3) के सटीक मान पहचानें:',
    'In isosceles $\triangle ABC$ ($AB = AC, \angle A = 80^\circ$) with angle bisector $AD$, identify the exact values at labels (1), (2), and (3):',
    NULL, NULL,
    'समद्विभाजक $AD$ कोण $A$ को $40^\circ$-$40^\circ$ में बाँटता है, $\angle B = \angle C = 50^\circ$, और $AD \perp BC$ ($90^\circ$)!', 'Bisector $AD$ splits $80^\circ$ into $40^\circ$ each, base angles are $50^\circ$, and $AD \perp BC$ gives $90^\circ$!',
    '$\angle BAD = 40^\circ$, $\angle B = 50^\circ$ (प्रमेय 7.2), तथा $\angle ADC = 90^\circ$ (CPCT व रैखिक युग्म से)।', '$\angle BAD = 40^\circ$, $\angle B = 50^\circ$ (Thm 7.2), and $\angle ADC = 90^\circ$ (CPCT + linear pair).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "DIAGRAM_LABEL",
  "instruction_hi": "समद्विबाहु △ABC में अंकित कोणों (1), (2) व (3) के सही मान चुनें",
  "instruction_en": "Select exact angle measures for (1), (2), and (3) in isosceles △ABC",
  "diagram": {
    "type": "SVG_DIAGRAM",
    "title_hi": "समद्विबाहु △ABC (AB = AC, ∠A = 80°) में कोण पहचानें",
    "title_en": "Identify Angles in Isosceles △ABC (AB = AC, ∠A = 80°)",
    "caption_hi": "AD, ∠A का समद्विभाजक है; ∠BAD (1), आधार कोण ∠B (2), तथा ∠ADC (3) पहचानें।",
    "caption_en": "AD bisects ∠A; identify ∠BAD (1), base angle ∠B (2), and ∠ADC (3).",
    "viewBox": "0 0 560 250",
    "elements": [
      {
        "kind": "polygon",
        "points": "280,30 120,210 440,210",
        "fill": "#EFF6FF",
        "stroke": "#1E3A8A",
        "strokeWidth": 2.5
      },
      {
        "kind": "line",
        "x1": 280,
        "y1": 30,
        "x2": 280,
        "y2": 210,
        "stroke": "#DC2626",
        "strokeWidth": 2,
        "dashed": true
      },
      {
        "kind": "label",
        "x": 280,
        "y": 20,
        "text_hi": "A (80°)",
        "text_en": "A (80°)",
        "fill": "#1E3A8A",
        "fontSize": 13,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "label",
        "x": 105,
        "y": 218,
        "text_hi": "B",
        "text_en": "B",
        "fill": "#1E3A8A",
        "fontSize": 13,
        "anchor": "end",
        "bold": true
      },
      {
        "kind": "label",
        "x": 455,
        "y": 218,
        "text_hi": "C",
        "text_en": "C",
        "fill": "#1E3A8A",
        "fontSize": 13,
        "anchor": "start",
        "bold": true
      },
      {
        "kind": "label",
        "x": 280,
        "y": 230,
        "text_hi": "D",
        "text_en": "D",
        "fill": "#B91C1C",
        "fontSize": 13,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "circle",
        "cx": 252,
        "cy": 96,
        "r": 16,
        "fill": "#FEF2F2",
        "stroke": "#DC2626",
        "strokeWidth": 1.8
      },
      {
        "kind": "label",
        "x": 252,
        "y": 101,
        "text_hi": "(1)",
        "text_en": "(1)",
        "fill": "#B91C1C",
        "fontSize": 12,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "circle",
        "cx": 174,
        "cy": 190,
        "r": 16,
        "fill": "#ECFDF5",
        "stroke": "#059669",
        "strokeWidth": 1.8
      },
      {
        "kind": "label",
        "x": 174,
        "y": 195,
        "text_hi": "(2)",
        "text_en": "(2)",
        "fill": "#047857",
        "fontSize": 12,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "circle",
        "cx": 308,
        "cy": 190,
        "r": 16,
        "fill": "#FFFBEB",
        "stroke": "#D97706",
        "strokeWidth": 1.8
      },
      {
        "kind": "label",
        "x": 308,
        "y": 195,
        "text_hi": "(3)",
        "text_en": "(3)",
        "fill": "#B45309",
        "fontSize": 12,
        "anchor": "middle",
        "bold": true
      }
    ]
  },
  "hotspots": [
    {
      "id": "tr-h1",
      "x": 252,
      "y": 96,
      "label_code": "1",
      "answer_hi": "40°",
      "answer_en": "40 deg",
      "options_hi": [
        "40°",
        "50°",
        "90°"
      ],
      "options_en": [
        "40 deg",
        "50 deg",
        "90 deg"
      ]
    },
    {
      "id": "tr-h2",
      "x": 174,
      "y": 190,
      "label_code": "2",
      "answer_hi": "50°",
      "answer_en": "50 deg",
      "options_hi": [
        "40°",
        "50°",
        "90°"
      ],
      "options_en": [
        "40 deg",
        "50 deg",
        "90 deg"
      ]
    },
    {
      "id": "tr-h3",
      "x": 308,
      "y": 190,
      "label_code": "3",
      "answer_hi": "90°",
      "answer_en": "90 deg",
      "options_hi": [
        "40°",
        "50°",
        "90°"
      ],
      "options_en": [
        "40 deg",
        "50 deg",
        "90 deg"
      ]
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000027-0007-4000-8000-000000000005', 'bseb-9-math', 'bseb-9-math-ch7', 'Triangle Inequality Rule', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB Class 9',
    'त्रिभुज असमिका (प्रमेय 7.8) का सूत्र सही क्रम में व्यवस्थित करें:',
    'Assemble the Triangle Inequality property for △ABC in exact order:',
    NULL, NULL,
    'AB + BC > AC।', 'AB + BC > AC.',
    'प्रमेय 7.8: त्रिभुज की दो भुजाओं का योग तीसरी भुजा से बड़ा होता है: AB + BC > AC।', 'Theorem 7.8: Sum of any two sides exceeds the third side: AB + BC > AC.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "सही प्रतीकों को जोड़कर त्रिभुज असमिका बनाएँ",
  "prompt_en": "Order the tokens to form the Triangle Inequality",
  "grammar_formula": "AB + BC > AC",
  "tokens": [
    "AB",
    "+",
    "BC",
    ">",
    "AC"
  ],
  "distractors": [
    "<",
    "=",
    "−"
  ],
  "correct_sentence": "AB + BC > AC",
  "pronunciation_hi": "ए बी प्-लस बी सी इज़ ग्रे-टर दैन ए सी"
}$json$::jsonb,
    true
  ),
  (
    '10000027-0007-4000-8000-000000000006', 'bseb-9-math', 'bseb-9-math-ch7', 'Bamboo Roof Truss Feasibility', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB Class 9',
    'पूर्णिया के एक बढ़ई को घर की छत के लिए त्रिभुजाकार बाँस का ढाँचा बनाना है। उसके पास $4$ अलग-अलग बाँस सेट हैं — त्रिभुज असमिका (प्रमेय 7.8) के अनुसार इनमें से **कौन-सा सेट** वास्तव में एक त्रिभुज बना पाएगा?',
    'A carpenter in Purnia wants to build a triangular bamboo roof truss. By the Triangle Inequality (Theorem 7.8), which of the 4 bamboo length sets can actually form a triangle?',
    NULL, NULL,
    'जाँचें कि किस सेट में दो छोटी भुजाओं का योग सबसे बड़ी भुजा से सख्त रूप से अधिक है!', 'Check which set has the sum of its two smaller lengths strictly greater than the longest!',
    '$6 + 7 = 13 > 10$, अतः केवल $(6\text{ ft}, 7\text{ ft}, 10\text{ ft})$ से त्रिभुज बनेगा। बाकी तीनों में योग तीसरी से छोटा या बराबर है!', 'Only $6 + 7 = 13 > 10$ satisfies the strict Triangle Inequality.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "PICTURE_GRAMMAR",
  "scene_title_hi": "त्रिभुजाकार बाँस छत ढाँचा चयन",
  "scene_title_en": "Triangular Bamboo Roof Truss Selection",
  "prompt_hi": "किस लंबाई के सेट से त्रिभुजाकार ढाँचा बन सकता है?",
  "prompt_en": "Which bamboo length set can build a valid triangle?",
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "3 फीट, 4 फीट, 8 फीट",
      "label_en": "3 ft, 4 ft, 8 ft"
    },
    {
      "id": "c2",
      "icon": "List",
      "label_hi": "4 फीट, 5 फीट, 9 फीट",
      "label_en": "4 ft, 5 ft, 9 ft"
    },
    {
      "id": "c3",
      "icon": "Sigma",
      "label_hi": "6 फीट, 7 फीट, 10 फीट",
      "label_en": "6 ft, 7 ft, 10 ft"
    },
    {
      "id": "c4",
      "icon": "PenTool",
      "label_hi": "2 फीट, 3 फीट, 6 फीट",
      "label_en": "2 ft, 3 ft, 6 ft"
    }
  ],
  "correct_choice_id": "c3"
}$json$::jsonb,
    true
  ),
  (
    '10000027-0007-4000-8000-000000000007', 'bseb-9-math', 'bseb-9-math-ch7', 'Invalid Congruence Rule', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'निम्नलिखित में से कौन त्रिभुजों की **सर्वांगसमता की कसौटी नहीं** है?',
    'Which of the following is **NOT** a criterion for congruence of triangles?',
    $json$[{"key":"A","text_hi":"SSA","text_en":"SSA"},{"key":"B","text_hi":"SAS","text_en":"SAS"},{"key":"C","text_hi":"ASA","text_en":"ASA"},{"key":"D","text_hi":"SSS","text_en":"SSS"}]$json$::jsonb, 'A',
    'दो भुजाओं के साथ कोण उनके बीच (अंतर्गत) होना आवश्यक है।', 'With two sides, the equal angle must be the included angle.',
    'SAS, ASA, AAS, SSS और RHS मान्य कसौटियाँ हैं; SSA (और AAA) सर्वांगसमता की कसौटी नहीं हैं।', 'SSA is not a valid congruence criterion (only included-angle SAS works).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0007-4000-8000-000000000008', 'bseb-9-math', 'bseb-9-math-ch7', 'Equilateral Triangle Angle', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'एक **समबाहु त्रिभुज (Equilateral Triangle)** के प्रत्येक अंतःकोण की माप कितनी होती है?',
    'What is the measure of each interior angle of an **equilateral triangle**?',
    $json$[{"key":"A","text_hi":"$45^\\circ$","text_en":"$45^\\circ$"},{"key":"B","text_hi":"$60^\\circ$","text_en":"$60^\\circ$"},{"key":"C","text_hi":"$90^\\circ$","text_en":"$90^\\circ$"},{"key":"D","text_hi":"$120^\\circ$","text_en":"$120^\\circ$"}]$json$::jsonb, 'B',
    'तीनों कोण बराबर हैं और उनका योग $180^\circ$ है।', 'All three angles are equal and sum to $180^\circ$.',
    '$\frac{180^\circ}{3} = 60^\circ$।', '$\frac{180^\circ}{3} = 60^\circ$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0007-4000-8000-000000000009', 'bseb-9-math', 'bseb-9-math-ch7', 'Isosceles Opposite Angles', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    '$\triangle ABC$ में यदि $AB = AC$ और $\angle B = 50^\circ$ हो, तो $\angle C$ का मान क्या होगा?',
    'In $\triangle ABC$, if $AB = AC$ and $\angle B = 50^\circ$, what is $\angle C$?',
    $json$[{"key":"A","text_hi":"$40^\\circ$","text_en":"$40^\\circ$"},{"key":"B","text_hi":"$80^\\circ$","text_en":"$80^\\circ$"},{"key":"C","text_hi":"$50^\\circ$","text_en":"$50^\\circ$"},{"key":"D","text_hi":"$130^\\circ$","text_en":"$130^\\circ$"}]$json$::jsonb, 'C',
    'प्रमेय 7.2: बराबर भुजाओं के सम्मुख कोण बराबर होते हैं।', 'By Theorem 7.2, angles opposite equal sides are equal.',
    '$AB = AC \implies \angle C = \angle B = 50^\circ$।', '$AB = AC \implies \angle C = \angle B = 50^\circ$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0007-4000-8000-000000000010', 'bseb-9-math', 'bseb-9-math-ch7', 'CPCT Correspondence', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    'यदि $\triangle ABC \cong \triangle PQR$ हो, तो CPCT द्वारा भुजा $BC$ किस भुजा के बराबर होगी?',
    'If $\triangle ABC \cong \triangle PQR$, which side equals $BC$ by CPCT?',
    $json$[{"key":"A","text_hi":"$PQ$","text_en":"$PQ$"},{"key":"B","text_hi":"$PR$","text_en":"$PR$"},{"key":"C","text_hi":"$QP$","text_en":"$QP$"},{"key":"D","text_hi":"$QR$","text_en":"$QR$"}]$json$::jsonb, 'D',
    'शीर्ष क्रम मिलाएँ: $B \leftrightarrow Q$ तथा $C \leftrightarrow R$।', 'Match vertex positions: $B \leftrightarrow Q$ and $C \leftrightarrow R$.',
    'संगत क्रम के अनुसार भुजा $BC = QR$।', 'By matching vertex order in $\triangle ABC \cong \triangle PQR$, $BC = QR$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0007-4000-8000-000000000011', 'bseb-9-math', 'bseb-9-math-ch7', 'Longest Side in Right Triangle', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    'किसी समकोण त्रिभुज में सबसे लंबी भुजा सदैव कौन-सी होती है?',
    'Which side is always the longest side in a right-angled triangle?',
    $json$[{"key":"A","text_hi":"कर्ण (Hypotenuse)","text_en":"Hypotenuse"},{"key":"B","text_hi":"आधार (Base)","text_en":"Base"},{"key":"C","text_hi":"लंब (Perpendicular)","text_en":"Perpendicular"},{"key":"D","text_hi":"तीनों भुजाएँ बराबर होती हैं","text_en":"All three sides are equal"}]$json$::jsonb, 'A',
    'समकोण त्रिभुज में $90^\circ$ सबसे बड़ा कोण होता है — प्रमेय 7.7 लगाएँ।', '$90^\circ$ is strictly the largest angle — apply Theorem 7.7.',
    'बड़े कोण की सम्मुख भुजा लंबी होती है, अतः $90^\circ$ के सामने स्थित **कर्ण** सबसे लंबी भुजा है।', 'The hypotenuse lies opposite the largest angle ($90^\circ$), so it is always the longest side.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0007-4000-8000-000000000012', 'bseb-9-math', 'bseb-9-math-ch7', 'Isosceles Base Angle from Vertex', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    '$\triangle ABC$ में यदि $AB = AC$ तथा $\angle A = 80^\circ$ हो, तो $\angle B$ का मान क्या होगा?',
    'In $\triangle ABC$, if $AB = AC$ and $\angle A = 80^\circ$, what is $\angle B$?',
    $json$[{"key":"A","text_hi":"$40^\\circ$","text_en":"$40^\\circ$"},{"key":"B","text_hi":"$50^\\circ$","text_en":"$50^\\circ$"},{"key":"C","text_hi":"$80^\\circ$","text_en":"$80^\\circ$"},{"key":"D","text_hi":"$100^\\circ$","text_en":"$100^\\circ$"}]$json$::jsonb, 'B',
    '$\angle B = \angle C$ तथा $80^\circ + 2\angle B = 180^\circ$ हल करें।', 'Since $\angle B = \angle C$, solve $80^\circ + 2\angle B = 180^\circ$.',
    '$2\angle B = 100^\circ \implies \angle B = 50^\circ$।', '$2\angle B = 100^\circ \implies \angle B = 50^\circ$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0007-4000-8000-000000000013', 'bseb-9-math', 'bseb-9-math-ch7', 'RHS Criterion Recognition', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    'दो समकोण त्रिभुजों के कर्ण और एक-एक संगत भुजा बराबर हों, तो वे किस कसौटी से सर्वांगसम होते हैं?',
    'Two right-angled triangles having equal hypotenuses and one equal corresponding side are congruent by:',
    $json$[{"key":"A","text_hi":"SSS","text_en":"SSS"},{"key":"B","text_hi":"ASA","text_en":"ASA"},{"key":"C","text_hi":"RHS","text_en":"RHS"},{"key":"D","text_hi":"AAS","text_en":"AAS"}]$json$::jsonb, 'C',
    'Right angle + Hypotenuse + Side का संक्षिप्त नाम याद करें।', 'Recall Right angle + Hypotenuse + Side.',
    'प्रमेय 7.5 के अनुसार यह **RHS** सर्वांगसमता कसौटी है।', 'By Theorem 7.5, this is the **RHS** congruence criterion.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0007-4000-8000-000000000014', 'bseb-9-math', 'bseb-9-math-ch7', 'Triangle Inequality Valid Triplet', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'निम्नलिखित में से भुजाओं का कौन-सा समूह एक **त्रिभुज बना सकता है**?',
    'Which of the following triplets of side lengths **can form a triangle**?',
    $json$[{"key":"A","text_hi":"$2\\text{ cm},\\; 3\\text{ cm},\\; 5\\text{ cm}$","text_en":"$2\\text{ cm},\\; 3\\text{ cm},\\; 5\\text{ cm}$"},{"key":"B","text_hi":"$3\\text{ cm},\\; 4\\text{ cm},\\; 8\\text{ cm}$","text_en":"$3\\text{ cm},\\; 4\\text{ cm},\\; 8\\text{ cm}$"},{"key":"C","text_hi":"$1\\text{ cm},\\; 2\\text{ cm},\\; 4\\text{ cm}$","text_en":"$1\\text{ cm},\\; 2\\text{ cm},\\; 4\\text{ cm}$"},{"key":"D","text_hi":"$5\\text{ cm},\\; 6\\text{ cm},\\; 9\\text{ cm}$","text_en":"$5\\text{ cm},\\; 6\\text{ cm},\\; 9\\text{ cm}$"}]$json$::jsonb, 'D',
    'दो छोटी भुजाओं का योग सबसे बड़ी भुजा से सख्त रूप से बड़ा ($a + b > c$) होना चाहिए।', 'Sum of the two smaller sides must strictly exceed the largest side.',
    '$5 + 6 = 11 > 9$, अतः केवल $(5, 6, 9)$ से त्रिभुज संभव है।', '$5 + 6 = 11 > 9$ satisfies the Triangle Inequality.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0007-4000-8000-000000000015', 'bseb-9-math', 'bseb-9-math-ch7', 'Side Opposite Larger Angle', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Class 9',
    '$\triangle PQR$ में यदि $\angle R > \angle Q$ हो, तो प्रमेय 7.7 से कौन-सा संबंध सत्य होगा?',
    'In $\triangle PQR$, if $\angle R > \angle Q$, which inequality holds by Theorem 7.7?',
    $json$[{"key":"A","text_hi":"$PQ > PR$","text_en":"$PQ > PR$"},{"key":"B","text_hi":"$PR > PQ$","text_en":"$PR > PQ$"},{"key":"C","text_hi":"$QR > PQ$","text_en":"$QR > PQ$"},{"key":"D","text_hi":"$PQ = PR$","text_en":"$PQ = PR$"}]$json$::jsonb, 'A',
    '$\angle R$ के सामने भुजा $PQ$ और $\angle Q$ के सामने भुजा $PR$ है।', 'Side opposite $\angle R$ is $PQ$; side opposite $\angle Q$ is $PR$.',
    'बड़े कोण की सम्मुख भुजा लंबी होती है, अतः $\angle R > \angle Q \implies PQ > PR$।', 'Side opposite the larger angle is longer, so $\angle R > \angle Q \implies PQ > PR$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0007-4000-8000-000000000016', 'bseb-9-math', 'bseb-9-math-ch7', 'AAA Similarity vs Congruence', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Class 9',
    'यदि दो त्रिभुजों के तीनों संगत कोण बराबर हों ($AAA$), तो वे दोनों त्रिभुज सदैव कैसे होते हैं?',
    'If all three pairs of corresponding angles of two triangles are equal ($AAA$), the triangles are always:',
    $json$[{"key":"A","text_hi":"सदैव सर्वांगसम","text_en":"Always congruent"},{"key":"B","text_hi":"समरूप, परंतु आवश्यक नहीं कि सर्वांगसम हों","text_en":"Similar, not necessarily congruent"},{"key":"C","text_hi":"सदैव समकोण त्रिभुज","text_en":"Always right-angled"},{"key":"D","text_hi":"बराबर क्षेत्रफल वाले","text_en":"Equal in area"}]$json$::jsonb, 'B',
    'एक छोटे और एक बड़े समबाहु त्रिभुज की तुलना करें।', 'Compare a small and a large equilateral triangle.',
    'AAA से आकार समान (समरूप) होता है, पर भुजाओं की लंबाई अलग हो सकती है, अतः वे आवश्यक रूप से सर्वांगसम नहीं होते।', 'Equal angles guarantee similarity, not equal size/congruence.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0007-4000-8000-000000000017', 'bseb-9-math', 'bseb-9-math-ch7', 'Isosceles Right Triangle Angles', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'एक समद्विबाहु समकोण $\triangle ABC$ में $\angle B = 90^\circ$ तथा $AB = BC$ है। इसके प्रत्येक न्यून कोण की माप क्या होगी?',
    'In an isosceles right $\triangle ABC$ with $\angle B = 90^\circ$ and $AB = BC$, what is the measure of each acute angle?',
    $json$[{"key":"A","text_hi":"$30^\\circ$","text_en":"$30^\\circ$"},{"key":"B","text_hi":"$60^\\circ$","text_en":"$60^\\circ$"},{"key":"C","text_hi":"$45^\\circ$","text_en":"$45^\\circ$"},{"key":"D","text_hi":"$50^\\circ$","text_en":"$50^\\circ$"}]$json$::jsonb, 'C',
    '$\angle A = \angle C$ तथा $\angle A + \angle C = 90^\circ$।', '$\angle A = \angle C$ and $\angle A + \angle C = 90^\circ$.',
    '$2\angle A = 90^\circ \implies \angle A = \angle C = 45^\circ$।', '$2\angle A = 90^\circ \implies \angle A = \angle C = 45^\circ$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0007-4000-8000-000000000018', 'bseb-9-math', 'bseb-9-math-ch7', 'Perpendicular Bisector Implies Isosceles', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB Class 9',
    '$\triangle ABC$ में यदि शीर्षलंब $AD$ भुजा $BC$ का लंब समद्विभाजक भी है ($BD = CD, AD \perp BC$), तो $\triangle ABC$ किस प्रकार का त्रिभुज होगा?',
    'In $\triangle ABC$, if altitude $AD$ is also the perpendicular bisector of $BC$, what kind of triangle must $\triangle ABC$ be?',
    $json$[{"key":"A","text_hi":"विषमबाहु त्रिभुज","text_en":"Scalene triangle"},{"key":"B","text_hi":"सदैव समकोण त्रिभुज","text_en":"Always right-angled"},{"key":"C","text_hi":"अधिक कोण त्रिभुज","text_en":"Obtuse triangle"},{"key":"D","text_hi":"समद्विबाहु त्रिभुज ($AB = AC$)","text_en":"Isosceles triangle ($AB = AC$)"}]$json$::jsonb, 'D',
    '$\triangle ABD \cong \triangle ACD$ (SAS से) लगाकर CPCT देखें।', 'Prove $\triangle ABD \cong \triangle ACD$ by SAS and apply CPCT.',
    'SAS से $\triangle ABD \cong \triangle ACD \implies AB = AC$ (CPCT), अतः $\triangle ABC$ समद्विबाहु है।', 'By SAS, $\triangle ABD \cong \triangle ACD \implies AB = AC$ (CPCT), so $\triangle ABC$ is isosceles.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0007-4000-8000-000000000019', 'bseb-9-math', 'bseb-9-math-ch7', 'Equilateral Triangle 60 deg Proof 2M', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB Class 9',
    'दर्शाइए कि किसी समबाहु त्रिभुज का प्रत्येक कोण $60^\circ$ होता है।',
    'Show that each angle of an equilateral triangle is $60^\circ$.',
    NULL, NULL,
    'प्रमेय 7.2 से तीनों कोण बराबर सिद्ध करें, फिर कोण योग $180^\circ$ लगाएँ।', 'Show all 3 angles equal via Theorem 7.2, then apply the $180^\circ$ angle sum.',
    NULL, NULL,
    '**दिया है:** एक समबाहु त्रिभुज $\triangle ABC$ जिसमें $AB = BC = CA$।

**चरण 1 (प्रमेय 7.2 द्वारा कोण समानता):**
- चूँकि $AB = AC \implies \angle C = \angle B$ (बराबर भुजाओं के सम्मुख कोण)
- चूँकि $BC = AC \implies \angle A = \angle B$
अतः $\angle A = \angle B = \angle C$।

**चरण 2 (त्रिभुज का कोण योग गुण):**
$$\angle A + \angle B + \angle C = 180^\circ$$
$$\angle A + \angle A + \angle A = 180^\circ \implies 3\angle A = 180^\circ \implies \angle A = 60^\circ$$
अतः $\angle A = \angle B = \angle C = 60^\circ$। **(इति सिद्धम्)**', '**Given:** Equilateral $\triangle ABC$ with $AB = BC = CA$.
By Theorem 7.2: $AB = AC \implies \angle C = \angle B$, and $BC = AC \implies \angle A = \angle B$, so $\angle A = \angle B = \angle C$.
By Angle Sum Property: $3\angle A = 180^\circ \implies \angle A = \angle B = \angle C = 60^\circ$. **(Proved)**',
    $json$[{"cue_hi":"AB = BC = CA ⇒ ∠A = ∠B = ∠C (प्रमेय 7.2)","cue_en":"AB = BC = CA => ∠A = ∠B = ∠C (Thm 7.2)"},{"cue_hi":"3∠A = 180° ⇒ प्रत्येक कोण = 60°","cue_en":"3∠A = 180° => each angle = 60°"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"प्रमेय 7.2 से ∠A = ∠B = ∠C कारण सहित सिद्ध करना","criterion_en":"Proves ∠A = ∠B = ∠C via Theorem 7.2"},{"step_no":2,"marks":1,"criterion_hi":"कोण योग 180° से 3∠A = 180° ⇒ प्रत्येक कोण 60° निकालना","criterion_en":"Applies 180 deg angle sum to deduce each angle is 60 deg"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0007-4000-8000-000000000020', 'bseb-9-math', 'bseb-9-math-ch7', 'Theorem 7.2 Isosceles Proof & Numerical 5M', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB Class 9',
    'सिद्ध कीजिए कि एक समद्विबाहु त्रिभुज की बराबर भुजाओं के सम्मुख कोण बराबर होते हैं (प्रमेय 7.2)। इसका उपयोग कर समद्विबाहु $\triangle ABC$ में यदि $AB = AC$ और $\angle A = 70^\circ$ हो, तो $\angle B$ और $\angle C$ ज्ञात कीजिए।',
    'Prove that angles opposite to equal sides of an isosceles triangle are equal (Theorem 7.2). Using this result, find $\angle B$ and $\angle C$ in $\triangle ABC$ where $AB = AC$ and $\angle A = 70^\circ$.',
    NULL, NULL,
    '$\angle A$ का समद्विभाजक $AD$ खींचें, SAS से $\triangle BAD \cong \triangle CAD$ दिखाएँ, CPCT से $\angle B = \angle C$, फिर $70^\circ + 2\angle B = 180^\circ$ हल करें।', 'Draw bisector $AD$ of $\angle A$, prove $\triangle BAD \cong \triangle CAD$ by SAS, deduce $\angle B = \angle C$ by CPCT, then solve $70^\circ + 2\angle B = 180^\circ$.',
    NULL, NULL,
    '**चरण 1 (दिया है, सिद्ध करना है व रचना):**
- **दिया है:** एक समद्विबाहु $\triangle ABC$ जिसमें $AB = AC$।
- **सिद्ध करना है:** $\angle B = \angle C$।
- **रचना:** $\angle A$ का कोण समद्विभाजक $AD$ खींचिए जो भुजा $BC$ को बिंदु $D$ पर मिलता है (अतः $\angle BAD = \angle CAD$)।

**चरण 2 ($\triangle BAD$ व $\triangle CAD$ में तुलना):**
1. $AB = AC$ (दिया है)
2. $\angle BAD = \angle CAD$ (रचना से)
3. $AD = AD$ (उभयनिष्ठ भुजा)

**चरण 3 (SAS सर्वांगसमता व CPCT निष्कर्ष):**
अतः **SAS सर्वांगसमता नियम** से:
$$\triangle BAD \cong \triangle CAD$$
इसलिए CPCT द्वारा **$\angle ABD = \angle ACD$** अर्थात् **$\angle B = \angle C$**। **(इति सिद्धम्)**

**चरण 4 (आंकिक अनुप्रयोग: $\angle A = 70^\circ$):**
चूँकि $AB = AC$, अतः प्रमेय 7.2 से $\angle B = \angle C$।
त्रिभुज के कोण योग गुण से:
$$\angle A + \angle B + \angle C = 180^\circ \implies 70^\circ + 2\angle B = 180^\circ$$
$$2\angle B = 110^\circ \implies \angle B = \angle C = 55^\circ$$', '**Step 1 (Given, To Prove & Construction):**
In $\triangle ABC$ with $AB = AC$, draw the angle bisector $AD$ of $\angle A$ meeting $BC$ at $D$ (so $\angle BAD = \angle CAD$).

**Step 2 (Compare $\triangle BAD$ and $\triangle CAD$):**
$AB = AC$ (given), $\angle BAD = \angle CAD$ (construction), $AD = AD$ (common).

**Step 3 (SAS & CPCT):**
By **SAS**, $\triangle BAD \cong \triangle CAD \implies \angle B = \angle C$ (by CPCT). **(Proved)**

**Step 4 (Numerical Application):**
With $\angle A = 70^\circ$ and $\angle B = \angle C$:
$$70^\circ + 2\angle B = 180^\circ \implies 2\angle B = 110^\circ \implies \angle B = \angle C = 55^\circ$$',
    $json$[{"cue_hi":"रचना: ∠A का समद्विभाजक AD खींचें","cue_en":"Construction: Draw bisector AD of ∠A"},{"cue_hi":"AB=AC, ∠BAD=∠CAD, AD=AD ⇒ △BAD ≅ △CAD (SAS)","cue_en":"SAS congruence of △BAD and △CAD"},{"cue_hi":"CPCT से ∠B = ∠C सिद्ध","cue_en":"CPCT yields ∠B = ∠C"},{"cue_hi":"70° + 2∠B = 180° ⇒ ∠B = ∠C = 55°","cue_en":"70 + 2∠B = 180 => ∠B = ∠C = 55 deg"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"दिया है, सिद्ध करना है एवं कोण समद्विभाजक AD की सही रचना","criterion_en":"States Given, To Prove, and draws angle bisector AD"},{"step_no":2,"marks":1.5,"criterion_hi":"△BAD व △CAD की तीनों शर्तें लिखकर SAS सर्वांगसमता सिद्ध करना","criterion_en":"Establishes △BAD ≅ △CAD via SAS with full reasons"},{"step_no":3,"marks":1,"criterion_hi":"CPCT द्वारा ∠B = ∠C निष्कर्ष निकालना","criterion_en":"Concludes ∠B = ∠C via CPCT"},{"step_no":4,"marks":1.5,"criterion_hi":"∠A = 70° रखकर शुद्ध उत्तर ∠B = ∠C = 55° प्राप्त करना","criterion_en":"Computes ∠B = ∠C = 55 deg cleanly for ∠A = 70 deg"}]$json$::jsonb,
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
-- CHAPTER 8: BSEB-9-MATH-CH8 — Quadrilaterals
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-9-math-ch8',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: चतुर्भुज (Quadrilaterals)",
  "title_en": "30-Second Mindmap: Quadrilaterals",
  "read_time_seconds": 30,
  "central_node": {
    "id": "math9-8-root",
    "label_hi": "चतुर्भुज (Quadrilaterals)",
    "label_en": "Quadrilaterals",
    "subtitle_hi": "360°, समांतर चतुर्भुज व मध्य-बिंदु प्रमेय · 8 अंक",
    "subtitle_en": "360 deg, Parallelogram & Mid-Point Thm · 8M"
  },
  "branches": [
    {
      "id": "math9-8-b1",
      "label_hi": "1. कोण योग (360°) व परिवार",
      "label_en": "1. Angle Sum (360°) & Family",
      "color": "#1E3A8A",
      "formula_latex": "\\angle A + \\angle B + \\angle C + \\angle D = 360^\\circ",
      "children": [
        {
          "id": "math9-8-b1a",
          "label_hi": "एक विकर्ण चतुर्भुज को 2 त्रिभुजों (180°+180° = 360°) में बाँटता है",
          "label_en": "One diagonal splits a quadrilateral into 2 triangles (180+180 = 360 deg)"
        },
        {
          "id": "math9-8-b1b",
          "label_hi": "प्रत्येक वर्ग एक आयत व समचतुर्भुज दोनों है, और ये सभी समांतर चतुर्भुज हैं",
          "label_en": "Every square is both rectangle & rhombus, and all are parallelograms"
        }
      ]
    },
    {
      "id": "math9-8-b2",
      "label_hi": "2. समांतर चतुर्भुज के 5 मुख्य गुण",
      "label_en": "2. Core Parallelogram Theorems",
      "color": "#047857",
      "children": [
        {
          "id": "math9-8-b2a",
          "label_hi": "विकर्ण इसे 2 सर्वांगसम त्रिभुजों में बाँटता है; सम्मुख भुजाएँ व कोण बराबर",
          "label_en": "Diagonal gives 2 congruent triangles; opposite sides & angles equal"
        },
        {
          "id": "math9-8-b2b",
          "label_hi": "आसन्न कोण संपूरक (180°); विकर्ण परस्पर समद्विभाजित करते हैं (OA=OC)",
          "label_en": "Adjacent angles sum to 180 deg; diagonals bisect each other"
        }
      ]
    },
    {
      "id": "math9-8-b3",
      "label_hi": "3. आयत, समचतुर्भुज व वर्ग के विकर्ण",
      "label_en": "3. Diagonals of Special Types",
      "color": "#B45309",
      "children": [
        {
          "id": "math9-8-b3a",
          "label_hi": "आयत: विकर्ण बराबर | समचतुर्भुज: विकर्ण 90° पर लंब समद्विभाजित",
          "label_en": "Rectangle: Equal diagonals | Rhombus: Perpendicular bisectors (90 deg)"
        },
        {
          "id": "math9-8-b3b",
          "label_hi": "वर्ग: विकर्ण बराबर भी और 90° पर समद्विभाजित भी करते हैं!",
          "label_en": "Square: Diagonals are BOTH equal AND perpendicular bisectors!"
        }
      ]
    },
    {
      "id": "math9-8-b4",
      "label_hi": "4. मध्य-बिंदु प्रमेय (प्रमेय 8.9 व 8.10)",
      "label_en": "4. Mid-Point Theorem & Converse",
      "color": "#B91C1C",
      "formula_latex": "EF \\parallel BC, \\qquad EF = \\frac{1}{2}BC",
      "children": [
        {
          "id": "math9-8-b4a",
          "label_hi": "त्रिभुज की 2 भुजाओं के मध्यबिंदुओं को मिलाने वाला रेखाखंड तीसरी के समांतर व आधा",
          "label_en": "Segment joining midpoints of 2 sides is parallel to & half of 3rd side"
        },
        {
          "id": "math9-8-b4b",
          "label_hi": "किसी भी चतुर्भुज की भुजाओं के मध्यबिंदु मिलाने पर सदैव समांतर चतुर्भुज बनता है!",
          "label_en": "Joining midpoints of ANY quadrilateral always forms a parallelogram!"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "math9-8-sec1",
    "order": 1,
    "heading_hi": "1. चतुर्भुज का कोण योग (360°) तथा समांतर चतुर्भुज के सभी गुण (प्रमेय 8.1–8.8)",
    "heading_en": "1. Angle Sum (360°) & All Properties of a Parallelogram (Theorems 8.1–8.8)",
    "analogy_hi": "अपनी कॉपी के पन्ने (आयत), काजू कतली मिठाई (समचतुर्भुज), और लूडो के बोर्ड (वर्ग) को देखिए — ये तीनों एक ही बड़े परिवार **समांतर चतुर्भुज (Parallelogram)** की संतान हैं! यदि किसी भी चतुर्भुज में एक विकर्ण खींच दें, तो वह दो त्रिभुजों में बँट जाता है, इसलिए चारों कोणों का योग हमेशा **$180^\\circ + 180^\\circ = 360^\\circ$** होता है!",
    "analogy_en": "A notebook page (rectangle), a diamond-shaped Kaju Katli sweet (rhombus), and a chessboard (square) all belong to the **Parallelogram** family! Drawing one diagonal splits any quadrilateral into 2 triangles, instantly proving its angle sum is **$180^\\circ + 180^\\circ = 360^\\circ$**!",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "समांतर चतुर्भुज ABCD के सभी 5 गुण एक ही चित्र में (प्रमेय 8.1–8.7)",
      "title_en": "All 5 Properties of Parallelogram ABCD in One Visual (Theorems 8.1–8.7)",
      "caption_hi": "AB ∥ DC, AD ∥ BC | AB = DC, AD = BC | ∠A = ∠C, ∠B = ∠D | ∠A + ∠B = 180° | OA = OC, OB = OD।",
      "caption_en": "AB ∥ DC, AD ∥ BC | AB = DC, AD = BC | ∠A = ∠C, ∠B = ∠D | ∠A + ∠B = 180° | OA = OC, OB = OD.",
      "viewBox": "0 0 640 245",
      "elements": [
        {
          "kind": "polygon",
          "points": "120,195 360,195 430,55 190,55",
          "fill": "#EFF6FF",
          "stroke": "#1E3A8A",
          "strokeWidth": 2.6
        },
        {
          "kind": "line",
          "x1": 120,
          "y1": 195,
          "x2": 430,
          "y2": 55,
          "stroke": "#DC2626",
          "strokeWidth": 1.8,
          "dashed": true
        },
        {
          "kind": "line",
          "x1": 190,
          "y1": 55,
          "x2": 360,
          "y2": 195,
          "stroke": "#059669",
          "strokeWidth": 1.8,
          "dashed": true
        },
        {
          "kind": "circle",
          "cx": 275,
          "cy": 125,
          "r": 4.5,
          "fill": "#DC2626",
          "stroke": "#FFFFFF",
          "strokeWidth": 1.5
        },
        {
          "kind": "label",
          "x": 106,
          "y": 205,
          "text_hi": "A",
          "text_en": "A",
          "fill": "#1E3A8A",
          "fontSize": 14,
          "anchor": "end",
          "bold": true
        },
        {
          "kind": "label",
          "x": 374,
          "y": 205,
          "text_hi": "B",
          "text_en": "B",
          "fill": "#1E3A8A",
          "fontSize": 14,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "label",
          "x": 444,
          "y": 55,
          "text_hi": "C",
          "text_en": "C",
          "fill": "#1E3A8A",
          "fontSize": 14,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "label",
          "x": 176,
          "y": 55,
          "text_hi": "D",
          "text_en": "D",
          "fill": "#1E3A8A",
          "fontSize": 14,
          "anchor": "end",
          "bold": true
        },
        {
          "kind": "label",
          "x": 275,
          "y": 112,
          "text_hi": "O",
          "text_en": "O",
          "fill": "#B91C1C",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 240,
          "y": 215,
          "text_hi": "AB = DC (AB ∥ DC)",
          "text_en": "AB = DC (AB ∥ DC)",
          "fill": "#1E3A8A",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 120,
          "y": 122,
          "text_hi": "AD = BC",
          "text_en": "AD = BC",
          "fill": "#047857",
          "fontSize": 12,
          "anchor": "end",
          "bold": true
        },
        {
          "kind": "rect",
          "x": 465,
          "y": 32,
          "width": 162,
          "height": 185,
          "rx": 10,
          "fill": "#F8FAFC",
          "stroke": "#059669",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 546,
          "y": 60,
          "text_hi": "प्रमेय 8.1 से 8.8",
          "text_en": "Theorems 8.1–8.8",
          "fill": "#047857",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 546,
          "y": 90,
          "text_hi": "△ABC ≅ △CDA",
          "text_en": "△ABC ≅ △CDA",
          "fill": "#1E3A8A",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 546,
          "y": 118,
          "text_hi": "∠A = ∠C, ∠B = ∠D",
          "text_en": "∠A = ∠C, ∠B = ∠D",
          "fill": "#B45309",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 546,
          "y": 146,
          "text_hi": "∠A + ∠B = 180°",
          "text_en": "∠A + ∠B = 180°",
          "fill": "#B91C1C",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 546,
          "y": 174,
          "text_hi": "OA = OC, OB = OD",
          "text_en": "OA = OC, OB = OD",
          "fill": "#047857",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 546,
          "y": 202,
          "text_hi": "1 युग्म = व ∥ ⇒ ▱",
          "text_en": "1 pair = & ∥ => ▱",
          "fill": "#334155",
          "fontSize": 11,
          "anchor": "middle",
          "bold": false
        }
      ]
    },
    "concept_md_hi": "### समांतर चतुर्भुज के आठों प्रमेय (Theorems 8.1–8.8)\n- **प्रमेय 8.1:** किसी समांतर चतुर्भुज का एक विकर्ण उसे **दो सर्वांगसम त्रिभुजों** में विभाजित करता है ($\\triangle ABC \\cong \\triangle CDA$, ASA द्वारा)।\n- **प्रमेय 8.2 व 8.3:** समांतर चतुर्भुज की **सम्मुख भुजाएँ बराबर** होती हैं ($AB = DC, AD = BC$) — और विलोम भी सत्य है!\n- **प्रमेय 8.4 व 8.5:** समांतर चतुर्भुज के **सम्मुख कोण बराबर** होते हैं ($\\angle A = \\angle C, \\angle B = \\angle D$) तथा दो आसन्न कोण **संपूरक** ($\\angle A + \\angle B = 180^\\circ$) होते हैं।\n- **प्रमेय 8.6 व 8.7:** समांतर चतुर्भुज के **विकर्ण परस्पर समद्विभाजित** करते हैं ($OA = OC, OB = OD$) — और विलोम भी सत्य है!\n- **प्रमेय 8.8 (सुपर शॉर्टकट!):** कोई चतुर्भुज एक समांतर चतुर्भुज होता है यदि उसकी सम्मुख भुजाओं का **केवल एक युग्म बराबर और समांतर दोनों** हो!",
    "concept_md_en": "### All 8 Parallelogram Theorems (8.1–8.8)\n- **Thm 8.1:** A diagonal divides a parallelogram into **two congruent triangles** (by ASA).\n- **Thms 8.2 & 8.3:** Opposite sides are equal $\\iff$ parallelogram.\n- **Thms 8.4 & 8.5:** Opposite angles are equal $\\iff$ parallelogram (and adjacent angles sum to $180^\\circ$).\n- **Thms 8.6 & 8.7:** Diagonals bisect each other $\\iff$ parallelogram.\n- **Thm 8.8 (Master Proof Tool):** One pair of opposite sides **both equal and parallel** $\\implies$ parallelogram!",
    "exam_tip_hi": "अध्याय 8 के लगभग हर सिद्ध करने वाले प्रश्न में **प्रमेय 8.8** सबसे छोटा रास्ता है — बस किसी एक युग्म को बराबर और समांतर दोनों दिखा दीजिए, पूरा चतुर्भुज समांतर चतुर्भुज सिद्ध हो जाएगा!",
    "exam_tip_en": "Theorem 8.8 is the fastest shortcut in Chapter 8 proofs — show just ONE pair of opposite sides equal AND parallel to prove a parallelogram!",
    "glossary_terms": [
      {
        "term_hi": "समांतर चतुर्भुज (Parallelogram)",
        "term_en": "Parallelogram",
        "pronunciation_hi": "स-मां-तर च-तुर्-भुज",
        "definition_hi": "ऐसा चतुर्भुज जिसकी सम्मुख भुजाओं के दोनों युग्म परस्पर समांतर हों ($AB \\parallel DC, AD \\parallel BC$)।",
        "definition_en": "A quadrilateral in which both pairs of opposite sides are parallel."
      },
      {
        "term_hi": "विकर्ण (Diagonal)",
        "term_en": "Diagonal",
        "pronunciation_hi": "वि-कर्ण",
        "definition_hi": "चतुर्भुज के दो असंगत (सम्मुख) शीर्षों को मिलाने वाला रेखाखंड ($AC$ या $BD$)।",
        "definition_en": "A line segment connecting two opposite (non-adjacent) vertices of a polygon."
      }
    ],
    "quick_check": {
      "q_hi": "यदि समांतर चतुर्भुज $ABCD$ में $\\angle A = 75^\\circ$ हो, तो $\\angle B, \\angle C$ और $\\angle D$ क्या होंगे?",
      "q_en": "In parallelogram $ABCD$, if $\\angle A = 75^\\circ$, find $\\angle B, \\angle C,$ and $\\angle D$.",
      "answer_hi": "$\\angle C = 75^\\circ$ (सम्मुख कोण), $\\angle B = \\angle D = 180^\\circ - 75^\\circ = 105^\\circ$ (आसन्न संपूरक)।",
      "answer_en": "$\\angle C = 75^\\circ$ (opposite) and $\\angle B = \\angle D = 105^\\circ$ (adjacent supplementary)."
    }
  },
  {
    "id": "math9-8-sec2",
    "order": 2,
    "heading_hi": "2. विशेष समांतर चतुर्भुज — आयत, समचतुर्भुज और वर्ग की तुलना (विकर्ण गुण)",
    "heading_en": "2. Special Parallelograms — Rectangle, Rhombus & Square (Diagonal Properties)",
    "analogy_hi": "यदि आप समांतर चतुर्भुज को एक सीधा $90^\\circ$ कोना दें तो वह **आयत** बन जाता है; यदि चारों भुजाएँ बराबर कर दें तो वह **समचतुर्भुज** बन जाता है; और यदि दोनों वरदान ($90^\\circ$ + चारों भुजाएँ बराबर) एक साथ दे दें, तो संपूर्ण सममित **वर्ग (Square)** तैयार हो जाता है!",
    "analogy_en": "Give a parallelogram one $90^\\circ$ corner and it becomes a **Rectangle**; make all 4 sides equal and it becomes a **Rhombus**; combine BOTH gifts ($90^\\circ$ + 4 equal sides) and you get the supreme **Square**!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "समांतर चतुर्भुज, आयत, समचतुर्भुज और वर्ग के विकर्ण व भुजा गुणों की महा-सारणी",
      "title_en": "Master Comparison: Parallelogram, Rectangle, Rhombus & Square",
      "headers_hi": [
        "गुण (Property)",
        "समांतर चतुर्भुज",
        "आयत (Rectangle)",
        "समचतुर्भुज (Rhombus)",
        "वर्ग (Square)"
      ],
      "headers_en": [
        "Property",
        "Parallelogram",
        "Rectangle",
        "Rhombus",
        "Square"
      ],
      "rows": [
        {
          "cells_hi": [
            "भुजाएँ",
            "सम्मुख बराबर व समांतर",
            "सम्मुख बराबर व समांतर",
            "चारों भुजाएँ बराबर",
            "चारों भुजाएँ बराबर"
          ],
          "cells_en": [
            "Sides",
            "Opposite equal & ∥",
            "Opposite equal & ∥",
            "All 4 sides equal",
            "All 4 sides equal"
          ]
        },
        {
          "cells_hi": [
            "अंतःकोण",
            "सम्मुख बराबर",
            "चारों कोण 90°",
            "सम्मुख बराबर",
            "चारों कोण 90°"
          ],
          "cells_en": [
            "Angles",
            "Opposite equal",
            "All 4 angles 90°",
            "Opposite equal",
            "All 4 angles 90°"
          ]
        },
        {
          "cells_hi": [
            "क्या विकर्ण बराबर हैं?",
            "आवश्यक नहीं",
            "हाँ (AC = BD)",
            "आवश्यक नहीं",
            "हाँ (AC = BD)"
          ],
          "cells_en": [
            "Diagonals equal?",
            "Not necessarily",
            "Yes (AC = BD)",
            "Not necessarily",
            "Yes (AC = BD)"
          ]
        },
        {
          "cells_hi": [
            "क्या विकर्ण 90° पर काटते हैं?",
            "आवश्यक नहीं",
            "आवश्यक नहीं",
            "हाँ (AC ⊥ BD)",
            "हाँ (AC ⊥ BD)"
          ],
          "cells_en": [
            "Diagonals ⊥ (90°)?",
            "Not necessarily",
            "Not necessarily",
            "Yes (AC ⊥ BD)",
            "Yes (AC ⊥ BD)"
          ]
        },
        {
          "cells_hi": [
            "क्या विकर्ण समद्विभाजित करते हैं?",
            "हाँ",
            "हाँ",
            "हाँ (90° पर)",
            "हाँ (बराबर व 90° पर)"
          ],
          "cells_en": [
            "Diagonals bisect?",
            "Yes",
            "Yes",
            "Yes (at 90°)",
            "Yes (equal & at 90°)"
          ]
        }
      ]
    },
    "concept_md_hi": "### परीक्षा के 3 गोल्डन विकर्ण परिणाम (NCERT Ex 8.1 Q2–Q5)\n1. यदि समांतर चतुर्भुज के **विकर्ण बराबर** हों $\\implies$ वह **आयत** है।\n2. यदि चतुर्भुज के विकर्ण परस्पर **समकोण ($90^\\circ$) पर समद्विभाजित** करें $\\implies$ वह **समचतुर्भुज** है।\n3. यदि चतुर्भुज के विकर्ण **बराबर** हों और परस्पर **समकोण पर समद्विभाजित** करें $\\implies$ वह **वर्ग** है!\n- **विशेष तथ्य:** समांतर चतुर्भुज के दो आसन्न कोणों के कोण समद्विभाजक सदैव **$90^\\circ$** पर प्रतिच्छेद करते हैं (क्योंकि $\\frac{1}{2}\\angle A + \\frac{1}{2}\\angle B = \\frac{180^\\circ}{2} = 90^\\circ$)!",
    "concept_md_en": "### 3 Golden Diagonal Criteria (NCERT Ex 8.1 Q2–Q5)\n1. Parallelogram with **equal diagonals** $\\implies$ **Rectangle**.\n2. Quadrilateral whose diagonals **bisect at $90^\\circ$** $\\implies$ **Rhombus**.\n3. Diagonals **equal AND perpendicularly bisecting** $\\implies$ **Square**!\n- Bisectors of any two adjacent angles of a parallelogram always meet at **$90^\\circ$**!",
    "exam_tip_hi": "समचतुर्भुज (Rhombus) के विकर्ण शीर्ष कोणों को भी समद्विभाजित करते हैं और $90^\\circ$ पर काटते हैं, जबकि आयत के विकर्ण बराबर होते हैं पर सामान्यतः $90^\\circ$ पर नहीं काटते!",
    "exam_tip_en": "Rhombus diagonals bisect vertex angles at $90^\\circ$ (not equal); Rectangle diagonals are equal (not at $90^\\circ$); Square has BOTH!",
    "glossary_terms": [
      {
        "term_hi": "समचतुर्भुज (Rhombus)",
        "term_en": "Rhombus",
        "pronunciation_hi": "सम-च-तुर्-भुज",
        "definition_hi": "ऐसा समांतर चतुर्भुज जिसकी चारों भुजाएँ बराबर हों और विकर्ण एक-दूसरे को $90^\\circ$ पर समद्विभाजित करें।",
        "definition_en": "A parallelogram with all four sides equal and diagonals bisecting each other at $90^\\circ$."
      },
      {
        "term_hi": "समलंब (Trapezium)",
        "term_en": "Trapezium",
        "pronunciation_hi": "सम-लंब",
        "definition_hi": "ऐसा चतुर्भुज जिसमें सम्मुख भुजाओं का केवल **एक युग्म** समांतर होता है।",
        "definition_en": "A quadrilateral with exactly one pair of opposite sides parallel."
      }
    ],
    "quick_check": {
      "q_hi": "यदि किसी समांतर चतुर्भुज के दोनों विकर्ण बराबर लंबाई के हों, तो वह किस प्रकार का चतुर्भुज होगा?",
      "q_en": "If the diagonals of a parallelogram are equal in length, what quadrilateral must it be?",
      "answer_hi": "**आयत (Rectangle)** (Ex 8.1 Q2)।",
      "answer_en": "**Rectangle** (Ex 8.1 Q2)."
    }
  },
  {
    "id": "math9-8-sec3",
    "order": 3,
    "heading_hi": "3. मध्य-बिंदु प्रमेय (Mid-Point Theorem 8.9) एवं उसका विलोम (8.10)",
    "heading_en": "3. The Mid-Point Theorem (Theorem 8.9) & Its Converse (Theorem 8.10)",
    "analogy_hi": "किसी भी त्रिभुज $\\triangle ABC$ की बाईं और दाईं भुजा के ठीक बीच के दो बिंदु $E$ और $F$ पकड़कर एक धागा $EF$ बाँधिए — यह धागा हमेशा नीचे के आधार $BC$ के **बिल्कुल समांतर** रहता है और इसकी लंबाई ठीक आधार $BC$ की **आधी ($\\frac{1}{2}BC$)** होती है! यही कक्षा 9 ज्यामिति का सबसे प्रसिद्ध **मध्य-बिंदु प्रमेय (Mid-Point Theorem)** है!",
    "analogy_en": "Tie a string between the exact midpoints $E$ and $F$ of two sides of ANY triangle $\\triangle ABC$ — that string ALWAYS runs **parallel to the base $BC$** and measures **exactly half of $BC$**! That is the celebrated **Mid-Point Theorem**!",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "मध्य-बिंदु प्रमेय (प्रमेय 8.9): EF ∥ BC तथा EF = (1/2)BC की रचना सहित उपपत्ति",
      "title_en": "Mid-Point Theorem (Thm 8.9): EF ∥ BC & EF = (1/2)BC with Proof Construction",
      "caption_hi": "रचना CD ∥ BA से △AEF ≅ △CDF (ASA) ⇒ BCDE समांतर चतुर्भुज ⇒ EF ∥ BC और EF = (1/2)ED = (1/2)BC!",
      "caption_en": "Constructing CD ∥ BA gives △AEF ≅ △CDF (ASA) => BCDE is a parallelogram => EF ∥ BC and EF = (1/2)BC!",
      "viewBox": "0 0 640 250",
      "elements": [
        {
          "kind": "polygon",
          "points": "220,35 90,205 390,205",
          "fill": "#EFF6FF",
          "stroke": "#1E3A8A",
          "strokeWidth": 2.5
        },
        {
          "kind": "line",
          "x1": 155,
          "y1": 120,
          "x2": 305,
          "y2": 120,
          "stroke": "#059669",
          "strokeWidth": 2.8
        },
        {
          "kind": "line",
          "x1": 305,
          "y1": 120,
          "x2": 455,
          "y2": 120,
          "stroke": "#DC2626",
          "strokeWidth": 2.2,
          "dashed": true
        },
        {
          "kind": "line",
          "x1": 390,
          "y1": 205,
          "x2": 455,
          "y2": 120,
          "stroke": "#DC2626",
          "strokeWidth": 2.2,
          "dashed": true
        },
        {
          "kind": "circle",
          "cx": 155,
          "cy": 120,
          "r": 4.5,
          "fill": "#059669",
          "stroke": "#FFFFFF",
          "strokeWidth": 1.5
        },
        {
          "kind": "circle",
          "cx": 305,
          "cy": 120,
          "r": 4.5,
          "fill": "#059669",
          "stroke": "#FFFFFF",
          "strokeWidth": 1.5
        },
        {
          "kind": "circle",
          "cx": 455,
          "cy": 120,
          "r": 4.5,
          "fill": "#DC2626",
          "stroke": "#FFFFFF",
          "strokeWidth": 1.5
        },
        {
          "kind": "label",
          "x": 220,
          "y": 24,
          "text_hi": "A",
          "text_en": "A",
          "fill": "#1E3A8A",
          "fontSize": 14,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 76,
          "y": 214,
          "text_hi": "B",
          "text_en": "B",
          "fill": "#1E3A8A",
          "fontSize": 14,
          "anchor": "end",
          "bold": true
        },
        {
          "kind": "label",
          "x": 394,
          "y": 224,
          "text_hi": "C",
          "text_en": "C",
          "fill": "#1E3A8A",
          "fontSize": 14,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 140,
          "y": 122,
          "text_hi": "E (मध्य)",
          "text_en": "E (mid)",
          "fill": "#047857",
          "fontSize": 12,
          "anchor": "end",
          "bold": true
        },
        {
          "kind": "label",
          "x": 305,
          "y": 108,
          "text_hi": "F (मध्य)",
          "text_en": "F (mid)",
          "fill": "#047857",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 468,
          "y": 122,
          "text_hi": "D (CD ∥ BA)",
          "text_en": "D (CD ∥ BA)",
          "fill": "#B91C1C",
          "fontSize": 12,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "rect",
          "x": 472,
          "y": 146,
          "width": 156,
          "height": 84,
          "rx": 8,
          "fill": "#ECFDF5",
          "stroke": "#059669",
          "strokeWidth": 1.8
        },
        {
          "kind": "label",
          "x": 550,
          "y": 172,
          "text_hi": "निष्कर्ष (Thm 8.9)",
          "text_en": "Result (Thm 8.9)",
          "fill": "#047857",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 550,
          "y": 196,
          "text_hi": "EF ∥ BC",
          "text_en": "EF ∥ BC",
          "fill": "#1E3A8A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 550,
          "y": 218,
          "text_hi": "EF = (1/2) BC",
          "text_en": "EF = (1/2) BC",
          "fill": "#B91C1C",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        }
      ]
    },
    "concept_md_hi": "### प्रमेय 8.9 (मध्य-बिंदु प्रमेय) व प्रमेय 8.10 (विलोम)\n- **प्रमेय 8.9:** किसी त्रिभुज की किन्हीं दो भुजाओं के मध्य-बिंदुओं को मिलाने वाला रेखाखंड तीसरी भुजा के **समांतर** होता है और लंबाई में उसका **आधा** होता है ($EF \\parallel BC$ तथा $EF = \\frac{1}{2}BC$)।\n- **प्रमेय 8.10 (विलोम):** किसी त्रिभुज की एक भुजा के मध्य-बिंदु से दूसरी भुजा के समांतर खींची गई रेखा तीसरी भुजा को **समद्विभाजित** करती है (मध्य-बिंदु पर काटती है)।\n\n### मध्य-बिंदु चतुर्भुज के 3 सुपर OMR तथ्य (NCERT Ex 8.2 Q1–Q3)\n1. **किसी भी चतुर्भुज** की भुजाओं के मध्य-बिंदुओं को क्रम से मिलाने पर सदैव एक **समांतर चतुर्भुज** बनता है!\n2. **आयत (Rectangle)** की भुजाओं के मध्य-बिंदु मिलाने पर सदैव एक **समचतुर्भुज (Rhombus)** बनता है!\n3. **समचतुर्भुज (Rhombus)** की भुजाओं के मध्य-बिंदु मिलाने पर सदैव एक **आयत (Rectangle)** बनता है!",
    "concept_md_en": "### Theorems 8.9 & 8.10 (Mid-Point Theorem & Converse)\n- **Thm 8.9:** Segment joining midpoints $E, F$ of sides $AB, AC$ satisfies $EF \\parallel BC$ and $EF = \\frac{1}{2}BC$.\n- **Thm 8.10 (Converse):** A line through the midpoint of one side parallel to a second side bisects the third side.\n- **Midpoint Quad Facts (Ex 8.2):** Midpoints of **any quadrilateral** $\\to$ **Parallelogram**; of a **Rectangle** $\\to$ **Rhombus**; of a **Rhombus** $\\to$ **Rectangle**!",
    "exam_tip_hi": "याद रखने की जोड़ी ट्रिक: **आयत $\\leftrightarrow$ समचतुर्भुज** (आयत के मध्यबिंदुओं से समचतुर्भुज और समचतुर्भुज के मध्यबिंदुओं से आयत बनता है), तथा वर्ग के मध्यबिंदुओं से वर्ग ही बनता है!",
    "exam_tip_en": "Swap trick: Midpoints of **Rectangle $\\to$ Rhombus**, **Rhombus $\\to$ Rectangle**, **Square $\\to$ Square**, **Any Quad $\\to$ Parallelogram**!",
    "glossary_terms": [
      {
        "term_hi": "मध्य-बिंदु प्रमेय (Mid-Point Theorem)",
        "term_en": "Mid-Point Theorem",
        "pronunciation_hi": "मध्य-बिं-दु प्र-मेय",
        "definition_hi": "प्रमेय 8.9: त्रिभुज की दो भुजाओं के मध्य-बिंदुओं को मिलाने वाला रेखाखंड तीसरी भुजा के समांतर और उसका आधा होता है।",
        "definition_en": "Theorem 8.9: The segment joining midpoints of two sides of a triangle is parallel to and half of the third side."
      },
      {
        "term_hi": "समद्विभाजित करना (Bisect)",
        "term_en": "Bisect",
        "pronunciation_hi": "सम-द्वि-भा-जित क-र-ना",
        "definition_hi": "किसी रेखाखंड या कोण को ठीक दो बराबर भागों में विभाजित करना।",
        "definition_en": "To divide a line segment or angle into two exactly equal halves."
      }
    ],
    "quick_check": {
      "q_hi": "यदि $\\triangle ABC$ की भुजाओं $AB, BC, CA$ के मध्यबिंदु $D, E, F$ हैं और $\\triangle ABC$ का परिमाप $28$ सेमी है, तो $\\triangle DEF$ का परिमाप क्या होगा?",
      "q_en": "If $D, E, F$ are midpoints of the sides of $\\triangle ABC$ with perimeter $28$ cm, find the perimeter of $\\triangle DEF$.",
      "answer_hi": "मध्य-बिंदु प्रमेय से प्रत्येक भुजा आधी होगी, अतः परिमाप $= \\frac{28}{2} = 14$ सेमी!",
      "answer_en": "By the Mid-Point Theorem, each side is halved, so perimeter $= \\frac{28}{2} = 14$ cm!"
    }
  },
  {
    "id": "math9-8-sec4",
    "order": 4,
    "heading_hi": "4. अध्याय 8 के 4 महासूत्र — कोण योग, समांतर चतुर्भुज व मध्य-बिंदु कार्ड",
    "heading_en": "4. Four Master Formula Cards of Chapter 8 — Quadrilaterals",
    "analogy_hi": "पूरे अध्याय 8 के सभी प्रमेय नीचे 4 संक्षिप्त सूत्र-कार्डों में एकत्रित हैं — परीक्षा कक्ष में जाने से पहले बस इन्हें एक बार देख लें!",
    "analogy_en": "All core theorems of Chapter 8 are distilled into 4 crisp formula cards below for instant exam-morning recall!",
    "visual_diagram": {
      "type": "FORMULA_CARD",
      "title_hi": "चतुर्भुज (अध्याय 8) — 4 अनिवार्य सूत्र व प्रमेय कार्ड",
      "title_en": "Quadrilaterals (Chapter 8) — 4 Essential Formula Cards",
      "formulas": [
        {
          "latex": "\\angle A + \\angle B + \\angle C + \\angle D = 360^\\circ",
          "meaning_hi": "चतुर्भुज का कोण योग गुण",
          "meaning_en": "Angle Sum Property of a Quadrilateral",
          "example_hi": "अनुपात 3:5:9:13 ⇒ 36°, 60°, 108°, 156°",
          "example_en": "Ratio 3:5:9:13 => 36°, 60°, 108°, 156°"
        },
        {
          "latex": "\\angle A = \\angle C, \\quad \\angle A + \\angle B = 180^\\circ",
          "meaning_hi": "समांतर चतुर्भुज के सम्मुख कोण बराबर व आसन्न कोण संपूरक",
          "meaning_en": "Parallelogram opposite angles equal & adjacent angles supplementary",
          "example_hi": "∠A = 70° ⇒ ∠C = 70°, ∠B = ∠D = 110°",
          "example_en": "∠A = 70° => ∠C = 70°, ∠B = ∠D = 110°"
        },
        {
          "latex": "EF \\parallel BC, \\qquad EF = \\frac{1}{2}BC",
          "meaning_hi": "मध्य-बिंदु प्रमेय (प्रमेय 8.9)",
          "meaning_en": "Mid-Point Theorem (Theorem 8.9)",
          "example_hi": "यदि BC = 12 सेमी ⇒ EF = 6 सेमी",
          "example_en": "If BC = 12 cm => EF = 6 cm"
        },
        {
          "latex": "\\text{Perimeter}(\\triangle DEF) = \\frac{1}{2}\\text{Perimeter}(\\triangle ABC)",
          "meaning_hi": "मध्य-बिंदुओं से बने अंतः त्रिभुज का परिमाप",
          "meaning_en": "Perimeter of midpoint triangle equals half the original",
          "example_hi": "△ABC परिमाप 28 सेमी ⇒ △DEF परिमाप 14 सेमी",
          "example_en": "Perimeter 28 cm => midpoint triangle perimeter 14 cm"
        }
      ]
    },
    "concept_md_hi": "### प्रमेय 8.1 से 8.10 — त्वरित मानचित्र\n- किसी चतुर्भुज को **समांतर चतुर्भुज** सिद्ध करने के $4$ रास्ते हैं: (i) दोनों सम्मुख भुजा युग्म बराबर, या (ii) दोनों सम्मुख कोण युग्म बराबर, या (iii) विकर्ण समद्विभाजित करें, या (iv) **एक युग्म बराबर व समांतर दोनों** (प्रमेय 8.8)!",
    "concept_md_en": "### 4 Ways to Prove a Quadrilateral is a Parallelogram\nShow (i) both pairs of opposite sides equal, OR (ii) both pairs of opposite angles equal, OR (iii) diagonals bisect each other, OR (iv) **one pair of opposite sides both equal and parallel** (Theorem 8.8)!",
    "exam_tip_hi": "Ex 8.2 Q1 (किसी भी चतुर्भुज के मध्यबिंदु $P, Q, R, S$ मिलाने पर समांतर चतुर्भुज): बस विकर्ण $AC$ खींचिए और $\\triangle ABC$ व $\\triangle ADC$ में दो बार **मध्य-बिंदु प्रमेय** लगाइए — $PQ \\parallel AC, PQ = \\frac{1}{2}AC$ और $SR \\parallel AC, SR = \\frac{1}{2}AC \\implies PQ = SR$ व $PQ \\parallel SR \\implies PQRS$ समांतर चतुर्भुज!",
    "exam_tip_en": "Ex 8.2 Q1 takes 4 crisp lines: draw diagonal $AC$, apply Mid-Point Theorem twice to get $PQ \\parallel AC \\parallel SR$ and $PQ = \\frac{1}{2}AC = SR$, then conclude parallelogram by Thm 8.8!",
    "glossary_terms": [
      {
        "term_hi": "आसन्न कोण (Adjacent Angles)",
        "term_en": "Consecutive / Adjacent Angles",
        "pronunciation_hi": "आ-सन्न कोण",
        "definition_hi": "चतुर्भुज की एक ही भुजा पर स्थित दो संलग्न कोण (समांतर चतुर्भुज में इनका योग $180^\\circ$ होता है)।",
        "definition_en": "Two consecutive angles sharing a side of a quadrilateral; supplementary in a parallelogram."
      },
      {
        "term_hi": "मध्य-बिंदु त्रिभुज",
        "term_en": "Midpoint / Medial Triangle",
        "pronunciation_hi": "मध्य-बिं-दु त्रि-भुज",
        "definition_hi": "त्रिभुज की तीनों भुजाओं के मध्य-बिंदुओं को मिलाने से बना त्रिभुज जो मूल त्रिभुज को $4$ सर्वांगसम त्रिभुजों में बाँटता है।",
        "definition_en": "Triangle formed by joining all three side midpoints; divides the original triangle into 4 congruent triangles."
      }
    ],
    "quick_check": {
      "q_hi": "किसी त्रिभुज की तीनों भुजाओं के मध्य-बिंदुओं को मिलाने पर मूल त्रिभुज कितने सर्वांगसम त्रिभुजों में बँट जाता है?",
      "q_en": "Joining all three midpoints of a triangle divides it into how many congruent triangles?",
      "answer_hi": "**$4$ सर्वांगसम त्रिभुजों** में (NCERT Example 8)!",
      "answer_en": "**$4$ congruent triangles** (NCERT Example 8)!"
    }
  },
  {
    "id": "math9-8-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (NCERT/SCERT बिहार) के संपूर्ण अभ्यास हल एवं मुख्य उदाहरण (Ex 8.1–8.2)",
    "heading_en": "5. Complete NCERT / SCERT Bihar Textbook Exercises & Solved Examples (Ex 8.1–8.2)",
    "analogy_hi": "प्रश्नावली 8.1 और 8.2 के सभी उच्च-अंक प्रश्नों व प्रमाणों की सटीक रणनीति नीचे सारणीबद्ध है!",
    "analogy_en": "All high-yield numericals and proofs across NCERT/SCERT Exercises 8.1 and 8.2 are summarized cleanly below!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "NCERT/SCERT प्रश्नावली 8.1 एवं 8.2 — संपूर्ण अभ्यास हल कुंजी",
      "title_en": "NCERT/SCERT Exercises 8.1 & 8.2 — Complete Solution Key",
      "headers_hi": [
        "प्रश्नावली",
        "मुख्य पाठ्यपुस्तक प्रश्न",
        "प्रयुक्त प्रमेय / चरण",
        "सटीक अंतिम उत्तर / निष्कर्ष"
      ],
      "headers_en": [
        "Exercise",
        "Key Textbook Problem",
        "Theorem / Step",
        "Exact Answer / Conclusion"
      ],
      "rows": [
        {
          "cells_hi": [
            "Ex 8.1 Q1",
            "चतुर्भुज के कोणों का अनुपात 3:5:9:13; सभी कोण ज्ञात करें",
            "30x = 360° ⇒ x = 12°",
            "36°, 60°, 108°, 156°"
          ],
          "cells_en": [
            "Ex 8.1 Q1",
            "Quadrilateral angles in ratio 3:5:9:13",
            "30x = 360° => x = 12°",
            "36°, 60°, 108°, 156°"
          ]
        },
        {
          "cells_hi": [
            "Ex 8.1 Q2",
            "समांतर चतुर्भुज के विकर्ण बराबर ⇒ दर्शाइए यह आयत है",
            "SSS से △ABC ≅ △DCB ⇒ ∠B = ∠C = 90°",
            "ABCD एक आयत है (सिद्ध)"
          ],
          "cells_en": [
            "Ex 8.1 Q2",
            "Parallelogram with equal diagonals gives Rectangle",
            "SSS on △ABC ≅ △DCB => ∠B = ∠C = 90°",
            "ABCD is a rectangle (Proved)"
          ]
        },
        {
          "cells_hi": [
            "Ex 8.1 Q3",
            "विकर्ण परस्पर 90° पर समद्विभाजित करें ⇒ समचतुर्भुज",
            "SAS से चारों आसन्न त्रिभुज सर्वांगसम",
            "AB = BC = CD = DA ⇒ समचतुर्भुज"
          ],
          "cells_en": [
            "Ex 8.1 Q3",
            "Diagonals perpendicularly bisect => Rhombus",
            "SAS on adjacent triangles at O",
            "All 4 sides equal => Rhombus"
          ]
        },
        {
          "cells_hi": [
            "Ex 8.1 Q7",
            "समचतुर्भुज ABCD में विकर्ण AC, ∠A व ∠C समद्विभाजित करता है",
            "समद्विबाहु △ABC व एकांतर कोण",
            "AC, ∠A व ∠C को समद्विभाजित करता है"
          ],
          "cells_en": [
            "Ex 8.1 Q7",
            "Diagonal AC of rhombus bisects ∠A & ∠C",
            "Isosceles △ABC + alternate angles",
            "AC bisects ∠A & ∠C (Proved)"
          ]
        },
        {
          "cells_hi": [
            "Ex 8.2 Q1",
            "किसी भी चतुर्भुज के मध्यबिंदु P,Q,R,S मिलाने पर बना PQRS",
            "विकर्ण AC खींचकर 2 बार मध्य-बिंदु प्रमेय",
            "PQ = SR, PQ ∥ SR ⇒ PQRS समांतर चतुर्भुज"
          ],
          "cells_en": [
            "Ex 8.2 Q1",
            "Midpoints P,Q,R,S of any quadrilateral ABCD",
            "Draw AC, apply Mid-Point Thm twice",
            "PQ = SR & PQ ∥ SR => Parallelogram"
          ]
        },
        {
          "cells_hi": [
            "Ex 8.2 Q2",
            "समचतुर्भुज के मध्यबिंदु P,Q,R,S मिलाने पर बना PQRS",
            "मध्य-बिंदु प्रमेय + AC ⊥ BD (90°)",
            "PQRS एक आयत (Rectangle) है"
          ],
          "cells_en": [
            "Ex 8.2 Q2",
            "Midpoints of a rhombus joined in order",
            "Mid-Point Thm + AC ⊥ BD (90°)",
            "PQRS is a Rectangle"
          ]
        },
        {
          "cells_hi": [
            "Ex 8.2 Q3",
            "आयत के मध्यबिंदु P,Q,R,S मिलाने पर बना PQRS",
            "मध्य-बिंदु प्रमेय + AC = BD (बराबर विकर्ण)",
            "PQ = QR = RS = SP ⇒ समचतुर्भुज"
          ],
          "cells_en": [
            "Ex 8.2 Q3",
            "Midpoints of a rectangle joined in order",
            "Mid-Point Thm + AC = BD (equal diags)",
            "PQ = QR = RS = SP => Rhombus"
          ]
        },
        {
          "cells_hi": [
            "Ex 8.2 Q7",
            "समकोण △ABC (∠C=90°) में कर्ण AB के मध्य M से MD ∥ BC",
            "मध्य-बिंदु प्रमेय का विलोम (8.10)",
            "D, AC का मध्यबिंदु; MD ⊥ AC; CM = MA = (1/2)AB"
          ],
          "cells_en": [
            "Ex 8.2 Q7",
            "Right △ABC (∠C=90°), M mid of AB, MD ∥ BC",
            "Converse of Mid-Point Thm (8.10)",
            "D mid of AC, MD ⊥ AC, CM = MA = (1/2)AB"
          ]
        }
      ]
    },
    "concept_md_hi": "### Ex 8.2 Q4 (समलंब ABCD में $AB \\parallel DC$, $E$ भुजा $AD$ का मध्य-बिंदु, $EF \\parallel AB$)\nसिद्ध करना है कि $F$, भुजा $BC$ का मध्य-बिंदु है:\n1. विकर्ण $BD$ खींचिए जो $EF$ को बिंदु $G$ पर काटता है।\n2. $\\triangle DAB$ में $E$, $AD$ का मध्य-बिंदु है और $EG \\parallel AB \\implies$ **प्रमेय 8.10 (विलोम)** से $G$, विकर्ण $BD$ का मध्य-बिंदु है।\n3. अब $\\triangle BCD$ में $G$, $BD$ का मध्य-बिंदु है और $GF \\parallel DC \\implies$ पुनः **प्रमेय 8.10** से **$F$, भुजा $BC$ का मध्य-बिंदु है** (इति सिद्धम्)!",
    "concept_md_en": "### Clean 3-Line Proof of Ex 8.2 Q4 (Trapezium Midpoint)\nDraw diagonal $BD$ cutting $EF$ at $G$. In $\\triangle DAB$, Converse of Mid-Point Theorem makes $G$ midpoint of $BD$. In $\\triangle BCD$, Converse of Mid-Point Theorem again makes $F$ midpoint of $BC$!",
    "exam_tip_hi": "Ex 8.1 Q12 (समलंब $ABCD$ में $AB \\parallel CD$ तथा $AD = BC$) सिद्ध करने के लिए $AB$ को $E$ तक बढ़ाकर $CE \\parallel DA$ रचना करते हैं ताकि $AECD$ समांतर चतुर्भुज बन जाए!",
    "exam_tip_en": "For isosceles trapezium Ex 8.1 Q12 ($AB \\parallel CD, AD = BC$), extend $AB$ to $E$ with $CE \\parallel DA$ to form parallelogram $AECD$!",
    "glossary_terms": [
      {
        "term_hi": "अंतः समद्विभाजक",
        "term_en": "Internal Angle Bisector",
        "pronunciation_hi": "अं-तः सम-द्वि-भा-जक",
        "definition_hi": "चतुर्भुज के अंतःकोणों को समद्विभाजित करने वाली रेखाएँ (समांतर चतुर्भुज में इनके प्रतिच्छेद से आयत बनता है — NCERT Example 5)।",
        "definition_en": "Bisectors of interior angles (in a parallelogram, they always enclose a rectangle — NCERT Example 5)."
      },
      {
        "term_hi": "समांतर चतुर्भुज का क्षेत्रफल-विभाजन",
        "term_en": "Diagonal Congruence Split",
        "pronunciation_hi": "वि-कर्ण सर्-वांग-सम वि-भा-जन",
        "definition_hi": "प्रमेय 8.1: समांतर चतुर्भुज का प्रत्येक विकर्ण उसे दो सर्वांगसम (अतः समान क्षेत्रफल वाले) त्रिभुजों में बाँटता है।",
        "definition_en": "Theorem 8.1: Each diagonal divides a parallelogram into two congruent triangles of equal area."
      }
    ],
    "quick_check": {
      "q_hi": "समांतर चतुर्भुज के चारों अंतःकोणों के समद्विभाजकों से घिरी आकृति कौन-सी होती है?",
      "q_en": "What figure is enclosed by the bisectors of all four interior angles of a parallelogram?",
      "answer_hi": "एक **आयत (Rectangle)** (NCERT Example 5 — प्रत्येक कोण $90^\\circ$ सिद्ध होता है)।",
      "answer_en": "A **Rectangle** (NCERT Example 5 — each angle equals $90^\\circ$)."
    }
  },
  {
    "id": "math9-8-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड कक्षा 9 वार्षिक परीक्षा प्रश्न बैंक एवं मॉडल प्रश्नोत्तर",
    "heading_en": "6. Bihar Board Class 9 Annual Exam Question Bank & Model Q&A",
    "analogy_hi": "मध्य-बिंदु प्रमेय (8.9) और चतुर्भुज अनुपात प्रश्न ($3:5:9:13$) बिहार बोर्ड कक्षा 9 की वार्षिक परीक्षा में सबसे अधिक पूछे जाने वाले प्रश्न हैं — दोनों पर पूरा अधिकार बना लें!",
    "analogy_en": "The Mid-Point Theorem (8.9) and ratio angle problem ($3:5:9:13$) are the #1 most tested Chapter 8 questions in Class 9 exams!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB कक्षा 9 वार्षिक परीक्षा — चतुर्भुज मॉडल प्रश्न बैंक",
      "title_en": "BSEB Class 9 Annual Exam — Quadrilaterals Model Question Bank",
      "headers_hi": [
        "श्रेणी",
        "संभावित परीक्षा प्रश्न",
        "अंक",
        "तुरंत जाँच कुंजी"
      ],
      "headers_en": [
        "Category",
        "High-Yield Exam Question",
        "Marks",
        "Instant Answer Key"
      ],
      "rows": [
        {
          "cells_hi": [
            "OMR 1",
            "किसी चतुर्भुज के चारों कोणों का योग कितना होता है?",
            "1M",
            "360°"
          ],
          "cells_en": [
            "OMR 1",
            "Sum of four interior angles of a quadrilateral?",
            "1M",
            "360 deg"
          ]
        },
        {
          "cells_hi": [
            "OMR 2",
            "△ABC में E, F मध्यबिंदु हैं और BC = 12 सेमी; EF = ?",
            "1M",
            "6 सेमी (मध्य-बिंदु प्रमेय)"
          ],
          "cells_en": [
            "OMR 2",
            "E, F midpoints in △ABC with BC = 12 cm; EF = ?",
            "1M",
            "6 cm (Mid-Point Theorem)"
          ]
        },
        {
          "cells_hi": [
            "OMR 3",
            "किसी चतुर्भुज की भुजाओं के मध्यबिंदु मिलाने पर क्या बनता है?",
            "1M",
            "समांतर चतुर्भुज"
          ],
          "cells_en": [
            "OMR 3",
            "Figure formed by joining midpoints of any quad?",
            "1M",
            "Parallelogram"
          ]
        },
        {
          "cells_hi": [
            "लघु (2M)",
            "चतुर्भुज के कोणों का अनुपात 3:5:9:13 है; सभी कोण ज्ञात करें।",
            "2M",
            "36°, 60°, 108°, 156°"
          ],
          "cells_en": [
            "Short (2M)",
            "Quad angles in ratio 3:5:9:13; find all four.",
            "2M",
            "36°, 60°, 108°, 156°"
          ]
        },
        {
          "cells_hi": [
            "दीर्घ (5M)",
            "मध्य-बिंदु प्रमेय (8.9) का कथन लिखकर सिद्ध कीजिए।",
            "5M",
            "रचना CD ∥ BA + ASA + समांतर चतुर्भुज BCDE"
          ],
          "cells_en": [
            "Long (5M)",
            "State and prove the Mid-Point Theorem (8.9).",
            "5M",
            "Construct CD ∥ BA + ASA + parallelogram BCDE"
          ]
        }
      ]
    },
    "concept_md_hi": "### अंतिम 1-मिनट रिवीजन कुंजी\n- चतुर्भुज के कोणों का योग $= 360^\\circ$।\n- समांतर चतुर्भुज के दो आसन्न कोणों के समद्विभाजक $90^\\circ$ पर मिलते हैं।\n- मध्य-बिंदु प्रमेय: $EF \\parallel BC$ तथा $EF = \\frac{1}{2}BC$।",
    "concept_md_en": "### 1-Minute Revision Key\n- Quadrilateral angle sum $= 360^\\circ$.\n- Adjacent angle bisectors of a parallelogram meet at $90^\\circ$.\n- Mid-Point Theorem: $EF \\parallel BC$ and $EF = \\frac{1}{2}BC$.",
    "exam_tip_hi": "यदि किसी चतुर्भुज के तीन कोण $75^\\circ, 90^\\circ, 75^\\circ$ दिए हों तो सीधे $360^\\circ - (75^\\circ + 90^\\circ + 75^\\circ) = 360^\\circ - 240^\\circ = 120^\\circ$ निकालें!",
    "exam_tip_en": "Given 3 angles of a quadrilateral, subtract their sum from $360^\\circ$ immediately!",
    "glossary_terms": [
      {
        "term_hi": "आयत (Rectangle)",
        "term_en": "Rectangle",
        "pronunciation_hi": "आ-यत",
        "definition_hi": "ऐसा समांतर चतुर्भुज जिसका प्रत्येक कोण $90^\\circ$ हो और दोनों विकर्ण बराबर लंबाई के हों।",
        "definition_en": "A parallelogram with all angles $90^\\circ$ and equal-length diagonals."
      },
      {
        "term_hi": "वर्ग (Square)",
        "term_en": "Square",
        "pronunciation_hi": "वर्ग",
        "definition_hi": "ऐसा समचतुर्भुज और आयत जिसकी चारों भुजाएँ बराबर, चारों कोण $90^\\circ$, और विकर्ण बराबर व परस्पर लंब समद्विभाजक हों।",
        "definition_en": "A quadrilateral combining all properties of rectangle and rhombus: 4 equal sides, four $90^\\circ$ angles, equal perpendicular-bisecting diagonals."
      }
    ],
    "quick_check": {
      "q_hi": "यदि समांतर चतुर्भुज $ABCD$ के विकर्ण $AC$ व $BD$ बिंदु $O$ पर काटते हैं और $OA = 5$ सेमी है, तो पूरे विकर्ण $AC$ की लंबाई कितनी होगी?",
      "q_en": "If diagonals $AC$ and $BD$ of parallelogram $ABCD$ intersect at $O$ with $OA = 5$ cm, find $AC$.",
      "answer_hi": "$AC = 2 \\times OA = 10$ सेमी (प्रमेय 8.6: विकर्ण परस्पर समद्विभाजित करते हैं)।",
      "answer_en": "$AC = 2 \\times OA = 10$ cm (Theorem 8.6: diagonals bisect each other)."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [
    {
      "latex": "\\angle A + \\angle B + \\angle C + \\angle D = 360^\\circ",
      "label_hi": "चतुर्भुज का कोण योग गुण",
      "label_en": "Quadrilateral Angle Sum Property",
      "when_to_use_hi": "अज्ञात चौथा कोण व अनुपात प्रश्न (3:5:9:13) हल करने में",
      "when_to_use_en": "Finding missing fourth angle or ratio-based quadrilateral angles"
    },
    {
      "latex": "\\angle A = \\angle C, \\quad \\angle A + \\angle B = 180^\\circ \\; (\\text{Parallelogram})",
      "label_hi": "समांतर चतुर्भुज कोण गुण",
      "label_en": "Parallelogram Angle Relations",
      "when_to_use_hi": "समांतर चतुर्भुज के सम्मुख व आसन्न कोण निकालने में",
      "when_to_use_en": "Evaluating opposite and adjacent angles of a parallelogram"
    },
    {
      "latex": "EF \\parallel BC, \\qquad EF = \\frac{1}{2}BC \\; (\\text{Mid-Point Theorem 8.9})",
      "label_hi": "मध्य-बिंदु प्रमेय (Theorem 8.9)",
      "label_en": "Mid-Point Theorem (Theorem 8.9)",
      "when_to_use_hi": "मध्यबिंदु रेखाखंड की लंबाई व Ex 8.2 के सभी प्रमाणों में",
      "when_to_use_en": "Computing midpoint segment lengths and Ex 8.2 proofs"
    }
  ],
  "key_dates_or_facts": [
    {
      "tag": "Thm 8.8",
      "fact_hi": "सम्मुख भुजाओं का केवल एक युग्म बराबर और समांतर हो ⇒ चतुर्भुज समांतर चतुर्भुज होता है।",
      "fact_en": "One pair of opposite sides equal and parallel guarantees a parallelogram."
    },
    {
      "tag": "Diagonals",
      "fact_hi": "आयत: बराबर | समचतुर्भुज: 90° पर समद्विभाजित | वर्ग: बराबर भी और 90° पर भी।",
      "fact_en": "Rectangle: equal | Rhombus: perpendicular bisectors | Square: both!"
    },
    {
      "tag": "Midpoints",
      "fact_hi": "किसी भी चतुर्भुज के मध्यबिंदु ⇒ समांतर चतुर्भुज; आयत ⇒ समचतुर्भुज; समचतुर्भुज ⇒ आयत।",
      "fact_en": "Midpoints of Any Quad -> Parallelogram; Rectangle -> Rhombus; Rhombus -> Rectangle."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "मान लेना कि समांतर चतुर्भुज या समचतुर्भुज के विकर्ण हमेशा बराबर होते हैं।",
      "mistake_en": "Assuming diagonals of a parallelogram or rhombus are always equal.",
      "fix_hi": "केवल आयत और वर्ग के विकर्ण बराबर होते हैं; समचतुर्भुज के विकर्ण 90° पर काटते हैं पर लंबाई अलग हो सकती है!",
      "fix_en": "Only Rectangles and Squares have equal diagonals; Rhombus diagonals meet at 90 deg but need not be equal!"
    },
    {
      "mistake_hi": "मध्य-बिंदु प्रमेय में EF = 2·BC लिख देना।",
      "mistake_en": "Writing EF = 2 BC instead of EF = (1/2) BC in Mid-Point Theorem.",
      "fix_hi": "भीतर का मध्य-बिंदु रेखाखंड EF छोटा (आधा) होता है: EF = (1/2)BC, अतः BC = 2·EF!",
      "fix_en": "The inner midpoint segment EF is the shorter half: EF = (1/2)BC!"
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "चतुर्भुज कोण योग 360° व अनुपात (Ex 8.1 Q1)",
      "topic_en": "Angle Sum 360 deg & Ratio Problems",
      "years": [
        "Model 2023",
        "Model 2024",
        "Model 2025"
      ],
      "expected_marks": 2
    },
    {
      "topic_hi": "समांतर चतुर्भुज, आयत, समचतुर्भुज व वर्ग के विकर्ण गुण",
      "topic_en": "Parallelogram & Special Diagonal Properties",
      "years": [
        "Model 2023",
        "Model 2024",
        "Model 2025"
      ],
      "expected_marks": 3
    },
    {
      "topic_hi": "मध्य-बिंदु प्रमेय (8.9) प्रमाण एवं Ex 8.2 अनुप्रयोग",
      "topic_en": "Mid-Point Theorem Proof & Ex 8.2 Applications",
      "years": [
        "Model 2024",
        "Model 2025"
      ],
      "expected_marks": 3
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
  'bseb-9-math-ch8',
  3,
  'छात्र चतुर्भुज का कोण योग 360° सिद्ध कर सकेंगे, समांतर चतुर्भुज व उसके विशेष रूपों (आयत, समचतुर्भुज, वर्ग) के विकर्ण गुण समझ सकेंगे तथा मध्य-बिंदु प्रमेय (8.9) व विलोम (8.10) सिद्ध व लागू कर सकेंगे।',
  'Students will prove the 360 deg angle sum, compare diagonal properties of special parallelograms, and prove & apply the Mid-Point Theorem and its converse.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "चतुर्भुज कोण योग 360° व समांतर चतुर्भुज के प्रमेय 8.1–8.8",
    "phase_en": "Quadrilateral 360° Sum & Parallelogram Theorems 8.1–8.8",
    "teacher_action_hi": "कागज़ के समांतर चतुर्भुज को विकर्ण से काटकर दो सर्वांगसम त्रिभुजों को एक के ऊपर एक रखकर प्रमेय 8.1 दिखाएँ; फिर Ex 8.1 Q1 (3:5:9:13) हल कराएँ।",
    "teacher_action_en": "Cut a paper parallelogram along one diagonal and overlap the two halves to demonstrate Thm 8.1, then solve Ex 8.1 Q1.",
    "student_check_hi": "पूछें: यदि समांतर चतुर्भुज में ∠A = 70°, तो ∠B और ∠C कितने होंगे?",
    "student_check_en": "Check: In parallelogram ABCD with ∠A = 70 deg, find ∠B and ∠C."
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "आयत, समचतुर्भुज व वर्ग के विकर्ण गुण तुलना",
    "phase_en": "Diagonal Properties of Rectangle, Rhombus & Square",
    "teacher_action_hi": "बोर्ड पर तुलना सारणी बनाकर विकर्ण समानता (आयत), 90° लंब समद्विभाजन (समचतुर्भुज) और दोनों (वर्ग) स्पष्ट करें; Ex 8.1 Q2 कराएँ।",
    "teacher_action_en": "Build the comparison table for diagonals of rectangle, rhombus, and square; prove Ex 8.1 Q2.",
    "student_check_hi": "पूछें: किस चतुर्भुज के विकर्ण 90° पर समद्विभाजित करते हैं पर बराबर होना आवश्यक नहीं?",
    "student_check_en": "Ask: Which quadrilateral has perpendicular bisecting diagonals not necessarily equal?"
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "मध्य-बिंदु प्रमेय (8.9), विलोम (8.10) एवं Ex 8.2 Q1",
    "phase_en": "Mid-Point Theorem (8.9), Converse (8.10) & Ex 8.2 Q1",
    "teacher_action_hi": "रचना CD ∥ BA द्वारा बोर्ड पर प्रमेय 8.9 का पूर्ण प्रमाण कराएँ और Ex 8.2 Q1 (किसी भी चतुर्भुज के मध्यबिंदु ⇒ समांतर चतुर्भुज) हल कराएँ।",
    "teacher_action_en": "Prove Theorem 8.9 cleanly via CD ∥ BA on the board, then apply it to Ex 8.2 Q1.",
    "student_check_hi": "पूछें: यदि BC = 12 सेमी हो तो मध्यबिंदु खंड EF कितना होगा?",
    "student_check_en": "Check: If BC = 12 cm, what is the midpoint segment EF?"
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड कुंजी (चतुर्भुज)",
    "heading_en": "Blackboard Key (Quadrilaterals)",
    "points_hi": [
      "∠A + ∠B + ∠C + ∠D = 360° | समांतर चतुर्भुज: ∠A = ∠C, ∠A + ∠B = 180°",
      "प्रमेय 8.8: 1 युग्म बराबर व समांतर ⇒ समांतर चतुर्भुज",
      "विकर्ण: आयत (बराबर) | समचतुर्भुज (90° समद्विभाजन) | वर्ग (दोनों)",
      "मध्य-बिंदु प्रमेय (8.9): EF ∥ BC तथा EF = (1/2)BC"
    ],
    "points_en": [
      "∠A + ∠B + ∠C + ∠D = 360° | Parallelogram: ∠A = ∠C, ∠A + ∠B = 180°",
      "Thm 8.8: One pair equal & parallel => Parallelogram",
      "Diagonals: Rectangle (equal) | Rhombus (⊥ bisectors) | Square (both)",
      "Mid-Point Theorem (8.9): EF ∥ BC and EF = (1/2)BC"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "कागज़ मोड़ मध्य-बिंदु चतुर्भुज प्रयोग (Paper-Fold Midpoint Lab)",
    "title_en": "Paper-Fold Midpoint Quadrilateral Lab",
    "materials_hi": "कॉपी का कोई भी अनियमित चतुर्भुज कटा पन्ना और स्केल",
    "materials_en": "Any irregular quadrilateral paper cutout and ruler",
    "steps_hi": "हर छात्र अपनी पसंद का कोई भी टेढ़ा-मेढ़ा चतुर्भुज कागज़ से काटेगा, प्रत्येक भुजा को मोड़कर चारों मध्य-बिंदु चिह्नित कर मिलाएगा और स्केल से नापकर आश्चर्य से देखेगा कि हमेशा समांतर चतुर्भुज ही बनता है!",
    "steps_en": "Every student cuts any irregular quadrilateral, folds each side in half to mark midpoints, connects them, and measures opposite sides to discover a parallelogram ALWAYS emerges!"
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "चतुर्भुज के तीन कोण 75°, 90°, 75° हैं; चौथा कोण निकालें। तथा △ABC में BC = 16 सेमी होने पर मध्यबिंदु खंड EF ज्ञात करें।",
    "task_en": "Find the 4th angle of a quad with 75°, 90°, 75°; find midpoint segment EF when BC = 16 cm."
  },
  {
    "level": "BOARD",
    "task_hi": "NCERT Ex 8.1 Q1 (3:5:9:13) तथा Ex 8.2 Q1 सिद्ध करें।",
    "task_en": "Solve NCERT Ex 8.1 Q1 (ratio 3:5:9:13) and prove Ex 8.2 Q1."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "मध्य-बिंदु प्रमेय (8.9) का पूर्ण प्रमाण लिखें तथा सिद्ध करें कि आयत के मध्यबिंदु मिलाने पर समचतुर्भुज बनता है।",
    "task_en": "Write the complete proof of the Mid-Point Theorem (8.9) and prove midpoints of a rectangle form a rhombus."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र मानते हैं कि हर समांतर चतुर्भुज एक आयत या समचतुर्भुज होता है।",
    "misconception_en": "Students reverse the hierarchy and think every parallelogram is a rectangle or rhombus.",
    "correction_hi": "स्पष्ट करें: हर आयत, समचतुर्भुज व वर्ग समांतर चतुर्भुज होता है, परंतु इसका उल्टा सदैव सत्य नहीं है!",
    "correction_en": "Clarify: Every rectangle, rhombus, and square IS a parallelogram, but the converse is not always true!"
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
    '10000027-0008-4000-8000-000000000001', 'bseb-9-math', 'bseb-9-math-ch8', 'Parallelogram Properties', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Class 9',
    'समांतर चतुर्भुज (Parallelogram) के 4 मुख्य गुण क्या हैं?',
    'State the 4 core properties of a parallelogram.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "समांतर चतुर्भुज की भुजाओं, कोणों और विकर्णों के 4 मुख्य गुण बताएँ।",
  "front_en": "State the 4 main properties of sides, angles, and diagonals of a parallelogram.",
  "back_hi": "1. सम्मुख भुजाएँ बराबर व समांतर | 2. सम्मुख कोण बराबर | 3. आसन्न कोण संपूरक (180°) | 4. विकर्ण परस्पर समद्विभाजित करते हैं और प्रत्येक विकर्ण 2 सर्वांगसम त्रिभुज बनाता है।",
  "back_en": "1. Opposite sides equal & parallel | 2. Opposite angles equal | 3. Adjacent angles sum to 180 deg | 4. Diagonals bisect each other & split into 2 congruent triangles.",
  "mnemonic_hi": "सम्मुख बराबर, आसन्न 180°, विकर्ण आधे-आधे!",
  "mnemonic_en": "Opposites equal, adjacents 180 deg, diagonals bisect!",
  "formula_latex": "AB = DC,\\; \\angle A = \\angle C,\\; \\angle A + \\angle B = 180^\\circ,\\; OA = OC"
}$json$::jsonb,
    true
  ),
  (
    '10000027-0008-4000-8000-000000000002', 'bseb-9-math', 'bseb-9-math-ch8', 'Mid-Point Theorem', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Class 9',
    'मध्य-बिंदु प्रमेय (प्रमेय 8.9) और उसका विलोम (प्रमेय 8.10) क्या कहते हैं?',
    'State the Mid-Point Theorem (8.9) and its Converse (8.10).',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "प्रमेय 8.9 (मध्य-बिंदु प्रमेय) व प्रमेय 8.10 (विलोम) का संक्षिप्त कथन लिखें।",
  "front_en": "State Theorem 8.9 (Mid-Point Theorem) and Theorem 8.10 (Converse).",
  "back_hi": "प्रमेय 8.9: दो भुजाओं के मध्यबिंदु E, F को मिलाने पर EF ∥ BC और EF = (1/2)BC। विलोम (8.10): एक भुजा के मध्यबिंदु से दूसरी के समांतर रेखा तीसरी भुजा को समद्विभाजित करती है।",
  "back_en": "Thm 8.9: Joining midpoints E, F gives EF ∥ BC and EF = (1/2)BC. Thm 8.10: Line from 1 midpoint parallel to 2nd side bisects 3rd side.",
  "mnemonic_hi": "दो मध्यबिंदु मिलाओ ⇒ तीसरी के समांतर और ठीक आधी लंबाई पाओ!",
  "mnemonic_en": "Join 2 midpoints => parallel to and half of the 3rd side!",
  "formula_latex": "EF \\parallel BC, \\qquad EF = \\frac{1}{2}BC"
}$json$::jsonb,
    true
  ),
  (
    '10000027-0008-4000-8000-000000000003', 'bseb-9-math', 'bseb-9-math-ch8', 'Special Quadrilaterals Diagonals Match', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB Class 9',
    'प्रत्येक विशेष चतुर्भुज को उसके विशिष्ट गुण से मिलाएँ:',
    'Match each special quadrilateral with its defining diagonal or side property:',
    NULL, NULL,
    'आयत = बराबर विकर्ण; समचतुर्भुज = 90° पर समद्विभाजन; वर्ग = दोनों; समलंब = 1 समांतर युग्म।', 'Rectangle = equal diags; Rhombus = 90 deg bisection; Square = both; Trapezium = 1 parallel pair.',
    'चारों विशेष चतुर्भुज अपने अद्वितीय गुण से 1:1 मेल खाते हैं।', 'All four special quadrilaterals match their defining properties.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "चतुर्भुज को उसके सही गुण से मिलाएँ",
  "instruction_en": "Match each quadrilateral to its defining property",
  "pairs": [
    {
      "id": "qd-m1",
      "left_hi": "समलंब (Trapezium)",
      "left_en": "Trapezium",
      "right_hi": "सम्मुख भुजाओं का केवल एक युग्म समांतर",
      "right_en": "Exactly one pair of opposite sides parallel"
    },
    {
      "id": "qd-m2",
      "left_hi": "आयत (Rectangle)",
      "left_en": "Rectangle",
      "right_hi": "विकर्ण बराबर लंबाई के (आवश्यक नहीं कि 90° पर)",
      "right_en": "Diagonals equal in length"
    },
    {
      "id": "qd-m3",
      "left_hi": "समचतुर्भुज (Rhombus)",
      "left_en": "Rhombus",
      "right_hi": "विकर्ण परस्पर 90° पर समद्विभाजित करते हैं",
      "right_en": "Diagonals bisect perpendicularly at 90 deg"
    },
    {
      "id": "qd-m4",
      "left_hi": "वर्ग (Square)",
      "left_en": "Square",
      "right_hi": "विकर्ण बराबर भी और 90° पर समद्विभाजित भी",
      "right_en": "Diagonals both equal and perpendicular bisectors"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000027-0008-4000-8000-000000000004', 'bseb-9-math', 'bseb-9-math-ch8', 'Parallelogram Angle & Midpoint Diagram', 'PRACTICE', 'DIAGRAM_LABEL', 'BOARD', 'BSEB Class 9',
    'समांतर चतुर्भुज $ABCD$ में $\angle A = 65^\circ$, $AB = 10\text{ cm}$ और विकर्ण $AC = 14\text{ cm}$ बिंदु $O$ पर काटते हैं। आकृति में चिह्नित (1), (2) और (3) के सटीक मान पहचानें:',
    'In parallelogram $ABCD$ with $\angle A = 65^\circ$, $AB = 10\text{ cm}$, and diagonal $AC = 14\text{ cm}$ intersecting at $O$, identify (1), (2), and (3):',
    NULL, NULL,
    'आसन्न कोण $\angle B = 180^\circ - 65^\circ = 115^\circ$, सम्मुख भुजा $DC = 10\text{ cm}$, और अर्ध-विकर्ण $OA = 7\text{ cm}$!', 'Adjacent $\angle B = 115^\circ$, opposite side $DC = 10\text{ cm}$, and half-diagonal $OA = 7\text{ cm}$!',
    'समांतर चतुर्भुज के गुणों से $\angle B = 115^\circ$, $DC = AB = 10\text{ cm}$ तथा $OA = \frac{14}{2} = 7\text{ cm}$।', 'By parallelogram properties, $\angle B = 115^\circ$, $DC = 10\text{ cm}$, and $OA = 7\text{ cm}$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "DIAGRAM_LABEL",
  "instruction_hi": "समांतर चतुर्भुज में (1), (2) व (3) के सटीक मान चुनें",
  "instruction_en": "Select exact values for labels (1), (2), and (3) on the parallelogram",
  "diagram": {
    "type": "SVG_DIAGRAM",
    "title_hi": "समांतर चतुर्भुज ABCD: ∠A = 65°, AB = 10 cm, AC = 14 cm",
    "title_en": "Parallelogram ABCD: ∠A = 65°, AB = 10 cm, AC = 14 cm",
    "caption_hi": "आसन्न कोण ∠B (1), सम्मुख भुजा DC (2) तथा अर्ध-विकर्ण OA (3) पहचानें।",
    "caption_en": "Identify adjacent ∠B (1), opposite side DC (2), and half-diagonal OA (3).",
    "viewBox": "0 0 560 240",
    "elements": [
      {
        "kind": "polygon",
        "points": "110,195 390,195 450,55 170,55",
        "fill": "#EFF6FF",
        "stroke": "#1E3A8A",
        "strokeWidth": 2.5
      },
      {
        "kind": "line",
        "x1": 110,
        "y1": 195,
        "x2": 450,
        "y2": 55,
        "stroke": "#DC2626",
        "strokeWidth": 2,
        "dashed": true
      },
      {
        "kind": "line",
        "x1": 170,
        "y1": 55,
        "x2": 390,
        "y2": 195,
        "stroke": "#059669",
        "strokeWidth": 1.8,
        "dashed": true
      },
      {
        "kind": "circle",
        "cx": 280,
        "cy": 125,
        "r": 4,
        "fill": "#DC2626",
        "stroke": "#FFFFFF",
        "strokeWidth": 1.5
      },
      {
        "kind": "label",
        "x": 96,
        "y": 205,
        "text_hi": "A (65°)",
        "text_en": "A (65°)",
        "fill": "#1E3A8A",
        "fontSize": 13,
        "anchor": "end",
        "bold": true
      },
      {
        "kind": "label",
        "x": 404,
        "y": 205,
        "text_hi": "B",
        "text_en": "B",
        "fill": "#1E3A8A",
        "fontSize": 13,
        "anchor": "start",
        "bold": true
      },
      {
        "kind": "label",
        "x": 462,
        "y": 55,
        "text_hi": "C",
        "text_en": "C",
        "fill": "#1E3A8A",
        "fontSize": 13,
        "anchor": "start",
        "bold": true
      },
      {
        "kind": "label",
        "x": 158,
        "y": 55,
        "text_hi": "D",
        "text_en": "D",
        "fill": "#1E3A8A",
        "fontSize": 13,
        "anchor": "end",
        "bold": true
      },
      {
        "kind": "label",
        "x": 250,
        "y": 215,
        "text_hi": "AB = 10 cm",
        "text_en": "AB = 10 cm",
        "fill": "#334155",
        "fontSize": 12,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "circle",
        "cx": 360,
        "cy": 175,
        "r": 16,
        "fill": "#ECFDF5",
        "stroke": "#059669",
        "strokeWidth": 1.8
      },
      {
        "kind": "label",
        "x": 360,
        "y": 180,
        "text_hi": "(1)",
        "text_en": "(1)",
        "fill": "#047857",
        "fontSize": 12,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "circle",
        "cx": 310,
        "cy": 36,
        "r": 16,
        "fill": "#FFFBEB",
        "stroke": "#D97706",
        "strokeWidth": 1.8
      },
      {
        "kind": "label",
        "x": 310,
        "y": 41,
        "text_hi": "(2)",
        "text_en": "(2)",
        "fill": "#B45309",
        "fontSize": 12,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "circle",
        "cx": 195,
        "cy": 160,
        "r": 16,
        "fill": "#FEF2F2",
        "stroke": "#DC2626",
        "strokeWidth": 1.8
      },
      {
        "kind": "label",
        "x": 195,
        "y": 165,
        "text_hi": "(3)",
        "text_en": "(3)",
        "fill": "#B91C1C",
        "fontSize": 12,
        "anchor": "middle",
        "bold": true
      }
    ]
  },
  "hotspots": [
    {
      "id": "qd-h1",
      "x": 360,
      "y": 175,
      "label_code": "1",
      "answer_hi": "∠B = 115°",
      "answer_en": "∠B = 115 deg",
      "options_hi": [
        "∠B = 115°",
        "DC = 10 cm",
        "OA = 7 cm"
      ],
      "options_en": [
        "∠B = 115 deg",
        "DC = 10 cm",
        "OA = 7 cm"
      ]
    },
    {
      "id": "qd-h2",
      "x": 310,
      "y": 36,
      "label_code": "2",
      "answer_hi": "DC = 10 cm",
      "answer_en": "DC = 10 cm",
      "options_hi": [
        "∠B = 115°",
        "DC = 10 cm",
        "OA = 7 cm"
      ],
      "options_en": [
        "∠B = 115 deg",
        "DC = 10 cm",
        "OA = 7 cm"
      ]
    },
    {
      "id": "qd-h3",
      "x": 195,
      "y": 160,
      "label_code": "3",
      "answer_hi": "OA = 7 cm",
      "answer_en": "OA = 7 cm",
      "options_hi": [
        "∠B = 115°",
        "DC = 10 cm",
        "OA = 7 cm"
      ],
      "options_en": [
        "∠B = 115 deg",
        "DC = 10 cm",
        "OA = 7 cm"
      ]
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000027-0008-4000-8000-000000000005', 'bseb-9-math', 'bseb-9-math-ch8', 'Mid-Point Theorem Formula', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB Class 9',
    'मध्य-बिंदु प्रमेय (प्रमेय 8.9) का गणितीय निष्कर्ष सही क्रम में बनाएँ:',
    'Arrange the tokens in order to build the Mid-Point Theorem conclusion:',
    NULL, NULL,
    'EF ∥ BC और EF = (1/2) × BC।', 'EF ∥ BC and EF = (1/2) × BC.',
    'मध्य-बिंदु प्रमेय: EF ∥ BC और EF = (1/2) × BC।', 'Mid-Point Theorem: EF ∥ BC and EF = (1/2) × BC.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "प्रतीकों को क्रमबद्ध कर मध्य-बिंदु प्रमेय का सूत्र बनाएँ",
  "prompt_en": "Order the tokens to form the Mid-Point Theorem formula",
  "grammar_formula": "EF ∥ BC और EF = (1/2) × BC",
  "tokens": [
    "EF",
    "∥",
    "BC",
    "और",
    "EF",
    "=",
    "(1/2)",
    "×",
    "BC"
  ],
  "distractors": [
    "⊥",
    "2",
    "AB"
  ],
  "correct_sentence": "EF ∥ BC और EF = (1/2) × BC",
  "pronunciation_hi": "ई एफ स-मां-तर बी सी और ई एफ ब-रा-बर ए-क ब-टा दो गु-णा बी सी"
}$json$::jsonb,
    true
  ),
  (
    '10000027-0008-4000-8000-000000000006', 'bseb-9-math', 'bseb-9-math-ch8', 'Triangular Park Midpoint Path', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB Class 9',
    'सोनपुर में एक त्रिभुजाकार पार्क $\triangle ABC$ के मुख्य आधार मार्ग $BC$ की लंबाई $48\text{ m}$ है। नगर परिषद भुजाओं $AB$ और $AC$ के ठीक मध्य-बिंदुओं $E$ तथा $F$ को जोड़कर एक नया पैदल पथ $EF$ बनाना चाहती है। मध्य-बिंदु प्रमेय से पथ $EF$ की दिशा और लंबाई क्या होगी?',
    'In a triangular park $\triangle ABC$ in Sonepur, the base walkway $BC$ is $48\text{ m}$ long. A new path $EF$ joins the exact midpoints of sides $AB$ and $AC$. By the Mid-Point Theorem, what are the direction and length of $EF$?',
    NULL, NULL,
    'मध्य-बिंदु प्रमेय (8.9) से $EF \parallel BC$ और $EF = \frac{1}{2}BC = \frac{48}{2}$!', 'By Theorem 8.9, $EF \parallel BC$ and $EF = \frac{1}{2}BC = \frac{48}{2}$!',
    'पथ $EF$ मार्ग $BC$ के समांतर होगा और इसकी लंबाई $\frac{48}{2} = 24\text{ m}$ होगी।', 'Path $EF$ runs parallel to $BC$ with exact length $\frac{48}{2} = 24\text{ m}$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "PICTURE_GRAMMAR",
  "scene_title_hi": "सोनपुर त्रिभुजाकार पार्क पैदल पथ योजना",
  "scene_title_en": "Sonepur Triangular Park Walkway Plan",
  "prompt_hi": "आधार BC = 48 m के लिए मध्य-बिंदु पथ EF की सही दिशा व लंबाई चुनें:",
  "prompt_en": "Choose the right direction and length of midpoint path EF for BC = 48 m:",
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "BC पर लंबवत और 24 m लंबा",
      "label_en": "Perpendicular to BC and 24 m long"
    },
    {
      "id": "c2",
      "icon": "List",
      "label_hi": "BC के समांतर और 48 m लंबा",
      "label_en": "Parallel to BC and 48 m long"
    },
    {
      "id": "c3",
      "icon": "PenTool",
      "label_hi": "BC के समांतर और 96 m लंबा",
      "label_en": "Parallel to BC and 96 m long"
    },
    {
      "id": "c4",
      "icon": "Sigma",
      "label_hi": "BC के समांतर और 24 m लंबा",
      "label_en": "Parallel to BC and 24 m long"
    }
  ],
  "correct_choice_id": "c4"
}$json$::jsonb,
    true
  ),
  (
    '10000027-0008-4000-8000-000000000007', 'bseb-9-math', 'bseb-9-math-ch8', 'Quadrilateral Angle Sum', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'किसी भी चतुर्भुज के चारों अंतःकोणों का योग सदैव कितना होता है?',
    'What is the sum of the four interior angles of any quadrilateral?',
    $json$[{"key":"A","text_hi":"$360^\\circ$","text_en":"$360^\\circ$"},{"key":"B","text_hi":"$180^\\circ$","text_en":"$180^\\circ$"},{"key":"C","text_hi":"$270^\\circ$","text_en":"$270^\\circ$"},{"key":"D","text_hi":"$540^\\circ$","text_en":"$540^\\circ$"}]$json$::jsonb, 'A',
    'एक विकर्ण चतुर्भुज को दो त्रिभुजों में बाँटता है ($180^\circ + 180^\circ$)।', 'One diagonal divides any quadrilateral into two triangles ($180^\circ + 180^\circ$).',
    'किसी चतुर्भुज के चारों कोणों का योग सदैव $360^\circ$ होता है।', 'The four interior angles of any quadrilateral always sum to $360^\circ$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0008-4000-8000-000000000008', 'bseb-9-math', 'bseb-9-math-ch8', 'Parallelogram Opposite Angle', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'समांतर चतुर्भुज $ABCD$ में यदि $\angle A = 70^\circ$ हो, तो सम्मुख कोण $\angle C$ की माप क्या होगी?',
    'In parallelogram $ABCD$, if $\angle A = 70^\circ$, what is the measure of opposite angle $\angle C$?',
    $json$[{"key":"A","text_hi":"$110^\\circ$","text_en":"$110^\\circ$"},{"key":"B","text_hi":"$70^\\circ$","text_en":"$70^\\circ$"},{"key":"C","text_hi":"$140^\\circ$","text_en":"$140^\\circ$"},{"key":"D","text_hi":"$90^\\circ$","text_en":"$90^\\circ$"}]$json$::jsonb, 'B',
    'प्रमेय 8.4: समांतर चतुर्भुज के सम्मुख कोण बराबर होते हैं।', 'By Theorem 8.4, opposite angles of a parallelogram are equal.',
    '$\angle C = \angle A = 70^\circ$।', '$\angle C = \angle A = 70^\circ$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0008-4000-8000-000000000009', 'bseb-9-math', 'bseb-9-math-ch8', 'Parallelogram Adjacent Angle', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'समांतर चतुर्भुज $ABCD$ में यदि $\angle A = 70^\circ$ हो, तो आसन्न कोण $\angle B$ की माप क्या होगी?',
    'In parallelogram $ABCD$, if $\angle A = 70^\circ$, what is the measure of adjacent angle $\angle B$?',
    $json$[{"key":"A","text_hi":"$70^\\circ$","text_en":"$70^\\circ$"},{"key":"B","text_hi":"$20^\\circ$","text_en":"$20^\\circ$"},{"key":"C","text_hi":"$110^\\circ$","text_en":"$110^\\circ$"},{"key":"D","text_hi":"$120^\\circ$","text_en":"$120^\\circ$"}]$json$::jsonb, 'C',
    'समांतर चतुर्भुज के दो आसन्न कोण संपूरक ($180^\circ$) होते हैं।', 'Adjacent angles of a parallelogram sum to $180^\circ$.',
    '$\angle B = 180^\circ - 70^\circ = 110^\circ$।', '$\angle B = 180^\circ - 70^\circ = 110^\circ$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0008-4000-8000-000000000010', 'bseb-9-math', 'bseb-9-math-ch8', 'Rhombus Diagonal Property', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    'किस चतुर्भुज के विकर्ण परस्पर समकोण ($90^\circ$) पर समद्विभाजित करते हैं परंतु उनका आपस में बराबर होना आवश्यक नहीं है?',
    'In which quadrilateral do the diagonals bisect each other at $90^\circ$ while not necessarily being equal in length?',
    $json$[{"key":"A","text_hi":"आयत (Rectangle)","text_en":"Rectangle"},{"key":"B","text_hi":"समलंब (Trapezium)","text_en":"Trapezium"},{"key":"C","text_hi":"सामान्य समांतर चतुर्भुज","text_en":"General parallelogram"},{"key":"D","text_hi":"समचतुर्भुज (Rhombus)","text_en":"Rhombus"}]$json$::jsonb, 'D',
    'चार बराबर भुजाओं वाला चतुर्भुज जिसके विकर्ण $90^\circ$ पर काटते हैं।', 'Four equal sides with perpendicular bisecting diagonals.',
    'समचतुर्भुज (Rhombus) के विकर्ण परस्पर $90^\circ$ पर समद्विभाजित करते हैं (परंतु लंबाई अलग हो सकती है)।', 'A rhombus has perpendicular bisecting diagonals that need not be equal.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0008-4000-8000-000000000011', 'bseb-9-math', 'bseb-9-math-ch8', 'Theorem 8.1 Diagonal Split', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    'प्रमेय 8.1 के अनुसार समांतर चतुर्भुज का एक विकर्ण उसे कैसे दो त्रिभुजों में विभाजित करता है?',
    'By Theorem 8.1, a diagonal of a parallelogram divides it into two triangles that are always:',
    $json$[{"key":"A","text_hi":"दो सर्वांगसम त्रिभुज","text_en":"Two congruent triangles"},{"key":"B","text_hi":"दो समबाहु त्रिभुज","text_en":"Two equilateral triangles"},{"key":"C","text_hi":"दो समकोण त्रिभुज","text_en":"Two right triangles"},{"key":"D","text_hi":"दो असमान क्षेत्रफल के त्रिभुज","text_en":"Two unequal-area triangles"}]$json$::jsonb, 'A',
    'प्रमेय 8.1 का कथन याद करें (ASA से $\triangle ABC \cong \triangle CDA$)।', 'Recall Theorem 8.1 ($\triangle ABC \cong \triangle CDA$ by ASA).',
    'समांतर चतुर्भुज का प्रत्येक विकर्ण उसे दो सर्वांगसम त्रिभुजों में बाँटता है।', 'Every diagonal splits a parallelogram into two congruent triangles.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0008-4000-8000-000000000012', 'bseb-9-math', 'bseb-9-math-ch8', 'Mid-Point Theorem Numerical', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    '$\triangle ABC$ में $E$ और $F$ क्रमशः भुजाओं $AB$ तथा $AC$ के मध्य-बिंदु हैं। यदि $BC = 12\text{ cm}$ हो, तो रेखाखंड $EF$ की लंबाई क्या होगी?',
    'In $\triangle ABC$, $E$ and $F$ are the midpoints of sides $AB$ and $AC$. If $BC = 12\text{ cm}$, what is the length of $EF$?',
    $json$[{"key":"A","text_hi":"$24\\text{ cm}$","text_en":"$24\\text{ cm}$"},{"key":"B","text_hi":"$6\\text{ cm}$","text_en":"$6\\text{ cm}$"},{"key":"C","text_hi":"$12\\text{ cm}$","text_en":"$12\\text{ cm}$"},{"key":"D","text_hi":"$4\\text{ cm}$","text_en":"$4\\text{ cm}$"}]$json$::jsonb, 'B',
    'मध्य-बिंदु प्रमेय से $EF = \frac{1}{2}BC$।', 'Apply $EF = \frac{1}{2}BC$ by the Mid-Point Theorem.',
    '$EF = \frac{1}{2} \times 12 = 6\text{ cm}$।', '$EF = \frac{1}{2}(12) = 6\text{ cm}$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0008-4000-8000-000000000013', 'bseb-9-math', 'bseb-9-math-ch8', 'Fourth Angle of Quadrilateral', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    'यदि किसी चतुर्भुज के तीन कोण $75^\circ$, $90^\circ$ और $75^\circ$ हैं, तो चौथे कोण की माप क्या होगी?',
    'If three angles of a quadrilateral are $75^\circ$, $90^\circ$, and $75^\circ$, what is the fourth angle?',
    $json$[{"key":"A","text_hi":"$90^\\circ$","text_en":"$90^\\circ$"},{"key":"B","text_hi":"$105^\\circ$","text_en":"$105^\\circ$"},{"key":"C","text_hi":"$120^\\circ$","text_en":"$120^\\circ$"},{"key":"D","text_hi":"$110^\\circ$","text_en":"$110^\\circ$"}]$json$::jsonb, 'C',
    '$360^\circ$ में से तीनों कोणों का योग $(75^\circ + 90^\circ + 75^\circ = 240^\circ)$ घटाएँ।', 'Subtract $75^\circ + 90^\circ + 75^\circ = 240^\circ$ from $360^\circ$.',
    'चौथा कोण $= 360^\circ - 240^\circ = 120^\circ$।', 'Fourth angle $= 360^\circ - 240^\circ = 120^\circ$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0008-4000-8000-000000000014', 'bseb-9-math', 'bseb-9-math-ch8', 'Midpoints of Any Quadrilateral', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'किसी भी चतुर्भुज की भुजाओं के मध्य-बिंदुओं को क्रम से मिलाने पर सदैव कौन-सी आकृति बनती है?',
    'The figure formed by joining the midpoints of the consecutive sides of ANY quadrilateral is always a:',
    $json$[{"key":"A","text_hi":"वर्ग (Square)","text_en":"Square"},{"key":"B","text_hi":"समचतुर्भुज (Rhombus)","text_en":"Rhombus"},{"key":"C","text_hi":"समलंब (Trapezium)","text_en":"Trapezium"},{"key":"D","text_hi":"समांतर चतुर्भुज (Parallelogram)","text_en":"Parallelogram"}]$json$::jsonb, 'D',
    'NCERT Ex 8.2 Q1: एक विकर्ण खींचकर दो बार मध्य-बिंदु प्रमेय लगाएँ।', 'Recall NCERT Ex 8.2 Q1 using Mid-Point Theorem twice.',
    'दोनों विपरीत मध्य-बिंदु खंड विकर्ण के समांतर और उसके आधे होते हैं, अतः वे सदैव एक **समांतर चतुर्भुज** बनाते हैं।', 'Opposite midpoint segments are both parallel to and half of the diagonal, always forming a **parallelogram**.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0008-4000-8000-000000000015', 'bseb-9-math', 'bseb-9-math-ch8', 'Equal Diagonals of Parallelogram', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Class 9',
    'यदि किसी समांतर चतुर्भुज के दोनों विकर्ण लंबाई में बराबर हों, तो वह सदैव क्या होता है?',
    'If the diagonals of a parallelogram are equal in length, it is always a:',
    $json$[{"key":"A","text_hi":"आयत (Rectangle)","text_en":"Rectangle"},{"key":"B","text_hi":"समलंब (Trapezium)","text_en":"Trapezium"},{"key":"C","text_hi":"पतंग (Kite)","text_en":"Kite"},{"key":"D","text_hi":"समचतुर्भुज (जो आयत न हो)","text_en":"Non-rectangular rhombus"}]$json$::jsonb, 'A',
    'NCERT Ex 8.1 Q2 याद करें: बराबर विकर्णों वाला समांतर चतुर्भुज प्रत्येक कोण $90^\circ$ बनाता है।', 'Recall Ex 8.1 Q2: equal diagonals force each angle of the parallelogram to be $90^\circ$.',
    'बराबर विकर्णों वाला समांतर चतुर्भुज सदैव एक **आयत** होता है।', 'A parallelogram with equal diagonals is always a **rectangle**.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0008-4000-8000-000000000016', 'bseb-9-math', 'bseb-9-math-ch8', 'Quadrilateral Ratio Smallest Angle', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Class 9',
    'यदि एक चतुर्भुज के कोण $3 : 5 : 9 : 13$ के अनुपात में हैं, तो इसके सबसे छोटे कोण की माप क्या होगी?',
    'If the angles of a quadrilateral are in the ratio $3 : 5 : 9 : 13$, what is the measure of its smallest angle?',
    $json$[{"key":"A","text_hi":"$12^\\circ$","text_en":"$12^\\circ$"},{"key":"B","text_hi":"$36^\\circ$","text_en":"$36^\\circ$"},{"key":"C","text_hi":"$60^\\circ$","text_en":"$60^\\circ$"},{"key":"D","text_hi":"$48^\\circ$","text_en":"$48^\\circ$"}]$json$::jsonb, 'B',
    '$3x + 5x + 9x + 13x = 360^\circ \implies 30x = 360^\circ \implies x = 12^\circ$।', 'Solve $30x = 360^\circ$ to get $x = 12^\circ$, then find $3x$.',
    '$x = 12^\circ \implies$ सबसे छोटा कोण $= 3 \times 12^\circ = 36^\circ$।', '$x = 12^\circ$, so the smallest angle is $3(12^\circ) = 36^\circ$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0008-4000-8000-000000000017', 'bseb-9-math', 'bseb-9-math-ch8', 'Midpoints of a Rectangle', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'किसी **आयत (Rectangle)** की भुजाओं के मध्य-बिंदुओं को क्रम से मिलाने पर सदैव कौन-सा चतुर्भुज बनता है?',
    'The quadrilateral formed by joining the midpoints of the sides of a **rectangle** in order is always a:',
    $json$[{"key":"A","text_hi":"आयत (Rectangle)","text_en":"Rectangle"},{"key":"B","text_hi":"समलंब (Trapezium)","text_en":"Trapezium"},{"key":"C","text_hi":"समचतुर्भुज (Rhombus)","text_en":"Rhombus"},{"key":"D","text_hi":"वर्ग (सदैव)","text_en":"Always a square"}]$json$::jsonb, 'C',
    'आयत के दोनों विकर्ण $AC = BD$ बराबर होते हैं, अतः मध्य-बिंदु प्रमेय से चारों भुजाएँ बराबर हो जाती हैं!', 'Since rectangle diagonals $AC = BD$, all 4 midpoint segments equal $\frac{1}{2}AC$!',
    'NCERT Ex 8.2 Q3: आयत के मध्यबिंदु मिलाने पर चारों भुजाएँ बराबर ($\frac{1}{2}AC = \frac{1}{2}BD$) होती हैं, अतः यह सदैव **समचतुर्भुज** बनता है।', 'All four sides equal half the equal diagonals of the rectangle, always forming a **rhombus**.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0008-4000-8000-000000000018', 'bseb-9-math', 'bseb-9-math-ch8', 'Adjacent Angle Bisectors of Parallelogram', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'समांतर चतुर्भुज के किन्हीं दो आसन्न कोणों के समद्विभाजक सदैव किस कोण पर प्रतिच्छेद करते हैं?',
    'At what angle do the bisectors of any two adjacent angles of a parallelogram always intersect?',
    $json$[{"key":"A","text_hi":"$45^\\circ$","text_en":"$45^\\circ$"},{"key":"B","text_hi":"$60^\\circ$","text_en":"$60^\\circ$"},{"key":"C","text_hi":"$120^\\circ$","text_en":"$120^\\circ$"},{"key":"D","text_hi":"$90^\\circ$","text_en":"$90^\\circ$"}]$json$::jsonb, 'D',
    '$\angle A + \angle B = 180^\circ \implies \frac{1}{2}\angle A + \frac{1}{2}\angle B = 90^\circ$।', 'Half of $\angle A + \angle B = 180^\circ$ is $90^\circ$, leaving $180^\circ - 90^\circ$ for the third angle!',
    'बने त्रिभुज में दो कोणों का योग $\frac{180^\circ}{2} = 90^\circ$, अतः प्रतिच्छेद कोण $= 180^\circ - 90^\circ = 90^\circ$।', 'The two half-angles sum to $90^\circ$, forcing the intersection angle to be $180^\circ - 90^\circ = 90^\circ$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0008-4000-8000-000000000019', 'bseb-9-math', 'bseb-9-math-ch8', 'Quadrilateral Angles Ratio 2M', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB Class 9',
    'एक चतुर्भुज के कोण $3 : 5 : 9 : 13$ के अनुपात में हैं। इस चतुर्भुज के सभी कोण ज्ञात कीजिए।',
    'The angles of a quadrilateral are in the ratio $3 : 5 : 9 : 13$. Find all the angles of the quadrilateral.',
    NULL, NULL,
    'कोणों को $3x, 5x, 9x, 13x$ मानकर योग $360^\circ$ के बराबर रखें।', 'Let the angles be $3x, 5x, 9x, 13x$ and set their sum equal to $360^\circ$.',
    NULL, NULL,
    'माना चतुर्भुज के चारों कोण क्रमशः $3x, 5x, 9x$ तथा $13x$ हैं।
चतुर्भुज के कोण योग गुण से:
$$3x + 5x + 9x + 13x = 360^\circ$$
$$30x = 360^\circ \implies x = \frac{360^\circ}{30} = 12^\circ$$
अतः चारों कोण:
- $3x = 3 \times 12^\circ = 36^\circ$
- $5x = 5 \times 12^\circ = 60^\circ$
- $9x = 9 \times 12^\circ = 108^\circ$
- $13x = 13 \times 12^\circ = 156^\circ$
**उत्तर:** **$36^\circ, 60^\circ, 108^\circ$ और $156^\circ$**।', 'Let the four angles be $3x, 5x, 9x,$ and $13x$.
By the Angle Sum Property of a quadrilateral:
$$3x + 5x + 9x + 13x = 360^\circ \implies 30x = 360^\circ \implies x = 12^\circ$$
Hence the four angles are $36^\circ, 60^\circ, 108^\circ,$ and $156^\circ$.',
    $json$[{"cue_hi":"3x + 5x + 9x + 13x = 30x = 360° ⇒ x = 12°","cue_en":"30x = 360 deg => x = 12 deg"},{"cue_hi":"चारों कोण: 36°, 60°, 108°, 156°","cue_en":"Angles: 36, 60, 108, 156 deg"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"30x = 360° समीकरण बनाकर x = 12° शुद्ध निकालना","criterion_en":"Forms 30x = 360 deg and solves x = 12 deg accurately"},{"step_no":2,"marks":1,"criterion_hi":"चारों कोण 36°, 60°, 108°, 156° सही गणना कर लिखना","criterion_en":"Computes all four angles 36, 60, 108, 156 deg cleanly"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000027-0008-4000-8000-000000000020', 'bseb-9-math', 'bseb-9-math-ch8', 'Mid-Point Theorem Proof 5M', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB Class 9',
    '**मध्य-बिंदु प्रमेय (प्रमेय 8.9)** का कथन लिखिए और सिद्ध कीजिए कि किसी त्रिभुज की किन्हीं दो भुजाओं के मध्य-बिंदुओं को मिलाने वाला रेखाखंड तीसरी भुजा के समांतर होता है तथा लंबाई में उसका आधा होता है।',
    'State and prove the **Mid-Point Theorem (Theorem 8.9)**: the line segment joining the mid-points of two sides of a triangle is parallel to the third side and equal to half of it.',
    NULL, NULL,
    'शीर्ष $C$ से $BA$ के समांतर रेखा खींचें जो बढ़ाए गए $EF$ को $D$ पर मिले; ASA से $\triangle AEF \cong \triangle CDF$ दिखाएँ, फिर $BCDE$ को समांतर चतुर्भुज सिद्ध करें।', 'Draw $CD \parallel BA$ meeting $EF$ produced at $D$, prove $\triangle AEF \cong \triangle CDF$ by ASA, deduce $BCDE$ is a parallelogram, and conclude $EF \parallel BC, EF = \frac{1}{2}BC$.',
    NULL, NULL,
    '**चरण 1 (कथन, दिया है, सिद्ध करना है व रचना):**
- **दिया है:** $\triangle ABC$ में $E$ और $F$ क्रमशः भुजाओं $AB$ और $AC$ के मध्य-बिंदु हैं ($AE = BE$ तथा $AF = CF$)।
- **सिद्ध करना है:** $EF \parallel BC$ तथा $EF = \frac{1}{2}BC$।
- **रचना:** बिंदु $C$ से भुजा $BA$ के समांतर एक रेखा $CD$ खींचिए जो $EF$ को आगे बढ़ाने पर बिंदु $D$ पर मिलती है।

**चरण 2 ($\triangle AEF$ व $\triangle CDF$ की सर्वांगसमता):**
1. $\angle EAF = \angle DCF$ (एकांतर अंतःकोण, चूँकि $AB \parallel CD$)
2. $AF = CF$ ($F$, $AC$ का मध्य-बिंदु है)
3. $\angle AFE = \angle CFD$ (शीर्षाभिमुख कोण)
अतः **ASA सर्वांगसमता** से $\triangle AEF \cong \triangle CDF$।
CPCT द्वारा: **$AE = CD$** तथा **$EF = DF$**।

**चरण 3 ($BCDE$ को समांतर चतुर्भुज सिद्ध करना):**
चूँकि $E$, $AB$ का मध्य-बिंदु है, अतः $BE = AE = CD$। साथ ही रचना से $BE \parallel CD$।
प्रमेय 8.8 से (सम्मुख भुजाओं का एक युग्म बराबर व समांतर दोनों है), चतुर्भुज **$BCDE$ एक समांतर चतुर्भुज** है।

**चरण 4 (अंतिम निष्कर्ष):**
चूँकि $BCDE$ समांतर चतुर्भुज है:
- $ED \parallel BC \implies \mathbf{EF \parallel BC}$
- $ED = BC \implies EF + DF = BC \implies 2EF = BC \implies \mathbf{EF = \frac{1}{2}BC}$ (क्योंकि $EF = DF$)। **(इति सिद्धम्)**', '**Step 1 (Given, To Prove & Construction):**
In $\triangle ABC$, $E$ and $F$ are midpoints of $AB$ and $AC$. To prove: $EF \parallel BC$ and $EF = \frac{1}{2}BC$.
Construction: Through $C$, draw $CD \parallel BA$ meeting $EF$ produced at $D$.

**Step 2 (Congruence by ASA):**
In $\triangle AEF$ and $\triangle CDF$: $\angle EAF = \angle DCF$ (alternate interior), $AF = CF$ (midpoint), $\angle AFE = \angle CFD$ (vertically opposite).
By **ASA**, $\triangle AEF \cong \triangle CDF \implies AE = CD$ and $EF = DF$ (CPCT).

**Step 3 (Prove $BCDE$ is a Parallelogram):**
Since $BE = AE = CD$ and $BE \parallel CD$, by Theorem 8.8, **$BCDE$ is a parallelogram**.

**Step 4 (Final Conclusion):**
Hence $ED \parallel BC \implies EF \parallel BC$, and $ED = BC \implies EF + DF = 2EF = BC \implies EF = \frac{1}{2}BC$. **(Proved)**',
    $json$[{"cue_hi":"रचना: C से CD ∥ BA खींचें जो बढ़े EF को D पर मिले","cue_en":"Construction: Draw CD ∥ BA meeting EF produced at D"},{"cue_hi":"ASA से △AEF ≅ △CDF ⇒ AE = CD, EF = DF (CPCT)","cue_en":"ASA gives △AEF ≅ △CDF => AE = CD, EF = DF"},{"cue_hi":"BE = CD व BE ∥ CD ⇒ BCDE समांतर चतुर्भुज (प्रमेय 8.8)","cue_en":"BE = CD and BE ∥ CD => BCDE is a parallelogram"},{"cue_hi":"ED ∥ BC व 2EF = BC ⇒ EF ∥ BC, EF = (1/2)BC","cue_en":"Conclude EF ∥ BC and EF = (1/2)BC"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"दिया है, सिद्ध करना है एवं CD ∥ BA की सटीक रचना लिखना","criterion_en":"States Given, To Prove, and exact construction CD ∥ BA"},{"step_no":2,"marks":1.5,"criterion_hi":"ASA से △AEF ≅ △CDF तथा CPCT से AE = CD, EF = DF सिद्ध करना","criterion_en":"Proves △AEF ≅ △CDF by ASA and deduces AE = CD, EF = DF"},{"step_no":3,"marks":1.5,"criterion_hi":"BE = CD व BE ∥ CD से BCDE को समांतर चतुर्भुज सिद्ध करना","criterion_en":"Proves BCDE is a parallelogram using Theorem 8.8"},{"step_no":4,"marks":1,"criterion_hi":"अंतिम निष्कर्ष EF ∥ BC एवं EF = (1/2)BC स्पष्ट सिद्ध करना","criterion_en":"Concludes EF ∥ BC and EF = (1/2)BC cleanly"}]$json$::jsonb,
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
