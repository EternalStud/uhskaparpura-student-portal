-- =============================================================================
-- Students of Bihar (9-12) — BSEB Class 9 Mathematics (Code 110) — Part 2 (Ch 9–15)
-- Subject ID: bseb-9-math (BSEB Code 110)
-- Covers: Ch 9 Areas of Parallelograms and Triangles (NEW), Ch 10 Circles (NEW),
--         Ch 11 Constructions (NEW), Ch 12 Heron’s Formula, Ch 13 Surface Areas and Volumes (NEW),
--         Ch 14 Statistics (NEW), Ch 15 Probability (NEW)
--         (7 Chapters, 7 Notes x 6 Sections, 7 Lesson Plans, 140 Questions)
-- Deterministic UUID Namespace: 10000028-0009..0015-4000-8000-0000000000XX
-- 100% Idempotent (ON CONFLICT DO UPDATE) · Verified against QUALITY_CHECKLIST.md
-- =============================================================================

-- -----------------------------------------------------------------------------
-- 1. CHAPTERS CATALOG UPSERT
-- -----------------------------------------------------------------------------

INSERT INTO public.chapters (
  id, subject_id, chapter_no, title_en, title_hi, summary_en, summary_hi, bseb_weightage_marks, estimated_mins, is_published
) VALUES
  ('bseb-9-math-ch9', 'bseb-9-math', 9, 'Areas of Parallelograms and Triangles', 'समांतर चतुर्भुजों और त्रिभुजों के क्षेत्रफल', 'Figures on the same base and between the same parallels, Theorem 9.1 (equal-area parallelograms), triangle-parallelogram half-area rule, Theorems 9.2 and 9.3 for equal-area triangles, and median equal-area bisection.', 'एक ही आधार और एक ही समांतर रेखाओं के बीच स्थित आकृतियाँ, प्रमेय 9.1 (समान क्षेत्रफल वाले समांतर चतुर्भुज), त्रिभुज-समांतर चतुर्भुज अर्ध-क्षेत्रफल नियम, प्रमेय 9.2 व 9.3 तथा माध्यिका द्वारा त्रिभुज का समान क्षेत्रफल विभाजन।', 7, 20, true),
  ('bseb-9-math-ch10', 'bseb-9-math', 10, 'Circles', 'वृत्त', 'Circle terminology, chords and angles at the centre (Theorems 10.1–10.2), perpendicular from centre bisects a chord (10.3–10.4), unique circle through 3 non-collinear points, equal chords equidistant from centre (10.6–10.7), central angle = 2 × inscribed angle (10.8), angle in a semicircle = 90°, and cyclic quadrilateral properties (10.11–10.12).', 'वृत्त की शब्दावली, जीवा व केंद्र पर कोण (प्रमेय 10.1–10.2), केंद्र से जीवा पर लंब समद्विभाजक (10.3–10.4), तीन असंरेख बिंदुओं से अद्वितीय वृत्त, समान जीवाओं की केंद्र से समान दूरी (10.6–10.7), चाप द्वारा केंद्र पर कोण = 2 × परिधि पर कोण (10.8), अर्धवृत्त में समकोण तथा चक्रीय चतुर्भुज के गुण (10.11–10.12)।', 10, 24, true),
  ('bseb-9-math-ch11', 'bseb-9-math', 11, 'Constructions', 'रचनाएँ', 'Pure ruler-and-compass constructions: perpendicular bisector of a line segment, angle bisector, constructing standard angles (60°, 90°, 45°, 30°, 15°, 75°, 105°, 135°, 22.5°), and all three types of triangle constructions (given base, base angle & sum of other two sides; difference of other two sides; or perimeter & both base angles) with geometric justifications.', 'केवल पटरी और परकार से शुद्ध ज्यामितीय रचनाएँ — रेखाखंड का लंब समद्विभाजक, कोण समद्विभाजक, मानक कोण (60°, 90°, 45°, 30°, 15°, 75°, 105°, 135°, 22.5°) तथा त्रिभुज रचना के तीनों प्रकार (आधार, आधार कोण और अन्य दो भुजाओं का योग; अंतर; अथवा परिमाप व दोनों आधार कोण) एवं गणितीय औचित्य।', 5, 20, true),
  ('bseb-9-math-ch12', 'bseb-9-math', 12, 'Heron''s Formula', 'हीरोन का सूत्र', 'Area of any triangle from its three sides using semi-perimeter s = (a+b+c)/2 and Heron’s formula √(s(s−a)(s−b)(s−c)), equilateral & isosceles triangle derivations, side-ratio & fencing problems, and area of quadrilaterals/trapeziums by diagonal splitting.', 'तीनों भुजाओं से किसी भी त्रिभुज का क्षेत्रफल — अर्धपरिमाप s = (a+b+c)/2 तथा हीरोन का सूत्र √(s(s−a)(s−b)(s−c)), समबाहु व समद्विबाहु त्रिभुज निगमन, भुजा-अनुपात एवं बाड़ लगाने के प्रश्न तथा विकर्ण द्वारा चतुर्भुजों/समलंबों का क्षेत्रफल।', 8, 20, true),
  ('bseb-9-math-ch13', 'bseb-9-math', 13, 'Surface Areas and Volumes', 'पृष्ठीय क्षेत्रफल और आयतन', 'Surface areas and volumes of all six 3D solids in Class 9: cuboid (4-wall area, TSA, volume, diagonal), cube, right circular cylinder, right circular cone (slant height l = √(r²+h²)), sphere, and hemisphere (CSA 2πr² vs TSA 3πr²), plus litre conversions (1 m³ = 1000 L).', 'कक्षा 9 के सभी छह त्रिविमीय ठोसों के पृष्ठीय क्षेत्रफल और आयतन — घनाभ (कमरे की 4 दीवारें, कुल क्षेत्रफल, आयतन, विकर्ण), घन, लंबवृत्तीय बेलन, लंबवृत्तीय शंकु (तिर्यक ऊँचाई l = √(r²+h²)), गोला और अर्धगोला (2πr² बनाम 3πr²) तथा लीटर रूपांतरण (1 m³ = 1000 L)।', 10, 26, true),
  ('bseb-9-math-ch14', 'bseb-9-math', 14, 'Statistics', 'सांख्यिकी', 'Collection of primary & secondary data, range, ungrouped & grouped frequency distribution tables (class limits, class width, class mark), graphical representation (bar graph, histogram with equal & adjusted unequal widths, frequency polygon), and measures of central tendency (Mean, Median for odd/even n, and Mode — NCERT Ex 14.1–14.4).', 'प्राथमिक व गौण आँकड़ों का संग्रह, परिसर, अवर्गीकृत व वर्गीकृत बारंबारता बंटन सारणी (वर्ग-सीमा, वर्ग-माप, वर्ग-चिह्न), आलेखीय निरूपण (दंड आलेख, समान व असमान चौड़ाई के आयतचित्र, बारंबारता बहुभुज) तथा केंद्रीय प्रवृत्ति के माप (माध्य, विषम व सम n हेतु माध्यक और बहुलक — NCERT Ex 14.1–14.4)।', 8, 22, true),
  ('bseb-9-math-ch15', 'bseb-9-math', 15, 'Probability', 'प्रायिकता', 'Empirical (experimental) probability P(E) = n(E)/n(S), trials and events, bounds 0 <= P(E) <= 1, sure and impossible events, complementary event P(E) + P(not E) = 1, coin tosses, dice throws, playing cards, and everyday life frequency-table experiments (NCERT Ex 15.1).', 'आनुभविक (प्रायोगिक) प्रायिकता P(E) = n(E)/n(S), अभिप्रयोग व घटना, सीमा 0 <= P(E) <= 1, निश्चित व असंभव घटनाएँ, पूरक घटना P(E) + P(E-bar) = 1, सिक्का, पासा, ताश तथा दैनिक जीवन के आँकड़ा-सारणी आधारित प्रयोग (NCERT Ex 15.1)।', 6, 18, true)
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
-- CHAPTER 9: BSEB-9-MATH-CH9 — Areas of Parallelograms and Triangles
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-9-math-ch9',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: समांतर चतुर्भुजों और त्रिभुजों के क्षेत्रफल",
  "title_en": "30-Second Mindmap: Areas of Parallelograms & Triangles",
  "read_time_seconds": 30,
  "central_node": {
    "id": "m9-9-root",
    "label_hi": "क्षेत्रफल प्रमेय (अध्याय 9)",
    "label_en": "Area Theorems (Ch 9)",
    "subtitle_hi": "एक ही आधार + एक ही समांतर रेखाएँ = बराबर क्षेत्रफल!",
    "subtitle_en": "Same Base + Same Parallels = Equal Area!"
  },
  "branches": [
    {
      "id": "m9-9-b1",
      "label_hi": "1. एक ही आधार व समांतर रेखाएँ",
      "label_en": "1. Same Base & Same Parallels",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "m9-9-b1a",
          "label_hi": "दोनों आकृतियों की एक भुजा (आधार) उभयनिष्ठ हो",
          "label_en": "Both figures must share one common side (base)"
        },
        {
          "id": "m9-9-b1b",
          "label_hi": "सभी विपरीत शीर्ष आधार के समांतर एक ही रेखा पर स्थित हों",
          "label_en": "Opposite vertices must lie on a single line parallel to base"
        }
      ]
    },
    {
      "id": "m9-9-b2",
      "label_hi": "2. समांतर चतुर्भुज प्रमेय (9.1)",
      "label_en": "2. Parallelogram Theorem (9.1)",
      "color": "#047857",
      "formula_latex": "\\operatorname{ar}(ABCD) = \\operatorname{ar}(EBCF) = b \\times h",
      "children": [
        {
          "id": "m9-9-b2a",
          "label_hi": "एक ही आधार व समांतर रेखाओं के बीच समांतर चतुर्भुज बराबर क्षेत्रफल के होते हैं",
          "label_en": "Parallelograms on same base & between same parallels have equal area"
        },
        {
          "id": "m9-9-b2b",
          "label_hi": "क्षेत्रफल = आधार × संगत शीर्षलंब (किसी भी भुजा से बराबर!)",
          "label_en": "Area = base × corresponding altitude (same from any side!)"
        }
      ]
    },
    {
      "id": "m9-9-b3",
      "label_hi": "3. त्रिभुज व समांतर चतुर्भुज संबंध",
      "label_en": "3. Triangle–Parallelogram Rule",
      "color": "#B45309",
      "formula_latex": "\\operatorname{ar}(\\triangle PBC) = \\frac{1}{2}\\operatorname{ar}(ABCD)",
      "children": [
        {
          "id": "m9-9-b3a",
          "label_hi": "समान आधार व समांतर रेखाओं के बीच त्रिभुज = समांतर चतुर्भुज का आधा",
          "label_en": "Triangle on same base & parallels = half the parallelogram area"
        },
        {
          "id": "m9-9-b3b",
          "label_hi": "प्रमेय 9.2: समान आधार व समांतर रेखाओं के बीच दो त्रिभुज बराबर क्षेत्रफल के",
          "label_en": "Thm 9.2: Triangles on same base & same parallels have equal area"
        }
      ]
    },
    {
      "id": "m9-9-b4",
      "label_hi": "4. माध्यिका का जादुई गुण",
      "label_en": "4. Magic Property of a Median",
      "color": "#7C3AED",
      "formula_latex": "\\operatorname{ar}(\\triangle ABD) = \\operatorname{ar}(\\triangle ACD) = \\frac{1}{2}\\operatorname{ar}(\\triangle ABC)",
      "children": [
        {
          "id": "m9-9-b4a",
          "label_hi": "माध्यिका त्रिभुज को बराबर क्षेत्रफल वाले दो त्रिभुजों में बाँटती है",
          "label_en": "A median divides a triangle into two triangles of equal area"
        },
        {
          "id": "m9-9-b4b",
          "label_hi": "सर्वांगसम आकृतियों के क्षेत्रफल बराबर होते हैं, पर विलोम हमेशा सत्य नहीं!",
          "label_en": "Congruent figures have equal area, but converse is not always true!"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "math9-9-sec1-same-base",
    "order": 1,
    "heading_hi": "1. एक ही आधार और एक ही समांतर रेखाओं के बीच आकृतियाँ",
    "heading_en": "1. Figures on the Same Base and Between the Same Parallels",
    "analogy_hi": "बिहार के गाँव में दो सीधी समांतर नहरों (या दो समांतर मेड़ों) के बीच बने खेतों को देखिए। यदि एक सीधा आयताकार धान का खेत $ABCD$ और एक तिरछा समांतर चतुर्भुज खेत $PBCQ$ नीचे की **उसी $20$ मीटर लंबी मेड़ $BC$** पर टिके हों और दोनों की ऊपर की सीमा उसी समांतर नहर $APQD$ पर खत्म हो, तो दोनों में ठीक **बराबर धान** लगेगा! परंतु यदि दूसरा खेत ऊपर वाली नहर तक पहुँचे ही नहीं (बीच में ही रुक जाए), तो वे एक ही समांतर रेखाओं के बीच **नहीं** माने जाएँगे।",
    "analogy_en": "Picture two straight parallel irrigation canals bordering a village farm in Bihar. If a rectangular paddy plot $ABCD$ and a slanted parallelogram plot $PBCQ$ share the exact same $20\\text{ m}$ bottom ridge $BC$ and both touch the upper parallel canal $APQD$, they hold the exact **same area**! If one plot stops short of the upper canal, they are NOT between the same parallels.",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "एक ही आधार BC और एक ही समांतर रेखाओं BC || AF के बीच आकृतियाँ",
      "title_en": "Parallelograms & Triangle on Same Base BC Between Same Parallels",
      "caption_hi": "समांतर चतुर्भुज ABCD, समांतर चतुर्भुज EBCF तथा त्रिभुज PBC सभी उभयनिष्ठ आधार BC पर और समांतर रेखाओं BC एवं AD के बीच स्थित हैं।",
      "caption_en": "Parallelogram ABCD, parallelogram EBCF, and triangle PBC all share base BC and lie between parallel lines BC and AF.",
      "viewBox": "0 0 640 270",
      "elements": [
        {
          "kind": "line",
          "x1": 40,
          "y1": 60,
          "x2": 600,
          "y2": 60,
          "stroke": "#1E3A8A",
          "strokeWidth": 2,
          "dashed": true
        },
        {
          "kind": "line",
          "x1": 40,
          "y1": 210,
          "x2": 600,
          "y2": 210,
          "stroke": "#1E3A8A",
          "strokeWidth": 2,
          "dashed": true
        },
        {
          "kind": "polygon",
          "points": "120,210 380,210 430,60 170,60",
          "fill": "#DBEAFE",
          "stroke": "#1E3A8A",
          "strokeWidth": 2.5
        },
        {
          "kind": "polygon",
          "points": "120,210 380,210 530,60 270,60",
          "fill": "none",
          "stroke": "#047857",
          "strokeWidth": 2.5
        },
        {
          "kind": "polygon",
          "points": "120,210 380,210 310,60",
          "fill": "#FEF3C7",
          "stroke": "#B45309",
          "strokeWidth": 2.5
        },
        {
          "kind": "line",
          "x1": 310,
          "y1": 60,
          "x2": 310,
          "y2": 210,
          "stroke": "#DC2626",
          "strokeWidth": 2,
          "dashed": true
        },
        {
          "kind": "rect",
          "x": 310,
          "y": 196,
          "width": 14,
          "height": 14,
          "fill": "none",
          "stroke": "#DC2626",
          "strokeWidth": 1.8
        },
        {
          "kind": "label",
          "x": 112,
          "y": 232,
          "text_hi": "B",
          "text_en": "B",
          "fill": "#1E3A8A",
          "fontSize": 14,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 388,
          "y": 232,
          "text_hi": "C",
          "text_en": "C",
          "fill": "#1E3A8A",
          "fontSize": 14,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 165,
          "y": 46,
          "text_hi": "A",
          "text_en": "A",
          "fill": "#1E3A8A",
          "fontSize": 14,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 432,
          "y": 46,
          "text_hi": "D",
          "text_en": "D",
          "fill": "#1E3A8A",
          "fontSize": 14,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 268,
          "y": 46,
          "text_hi": "E",
          "text_en": "E",
          "fill": "#047857",
          "fontSize": 14,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 532,
          "y": 46,
          "text_hi": "F",
          "text_en": "F",
          "fill": "#047857",
          "fontSize": 14,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 310,
          "y": 46,
          "text_hi": "P",
          "text_en": "P",
          "fill": "#B45309",
          "fontSize": 14,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 325,
          "y": 142,
          "text_hi": "ऊँचाई h",
          "text_en": "Height h",
          "fill": "#DC2626",
          "fontSize": 12,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "label",
          "x": 250,
          "y": 232,
          "text_hi": "उभयनिष्ठ आधार (Base b)",
          "text_en": "Common Base (b)",
          "fill": "#1E3A8A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        }
      ]
    },
    "concept_md_hi": "### क्षेत्रफल के दो आधारभूत अभिगृहीत (Axioms)\n1. **सर्वांगसमता नियम:** यदि दो आकृतियाँ $A$ और $B$ सर्वांगसम ($A \\cong B$) हैं, तो उनके क्षेत्रफल बराबर होते हैं: $\\operatorname{ar}(A) = \\operatorname{ar}(B)$। *(परंतु विलोम हमेशा सत्य नहीं: बराबर क्षेत्रफल वाले आयत और वर्ग सर्वांगसम नहीं होते!)*\n2. **योग नियम:** यदि कोई आकृति $T$ दो बिना अतिव्यापन (non-overlapping) भागों $P$ और $Q$ से बनी है, तो $\\operatorname{ar}(T) = \\operatorname{ar}(P) + \\operatorname{ar}(Q)$।\n\n### \"एक ही आधार व एक ही समांतर रेखाओं के बीच\" की 2 अनिवार्य शर्तें (NCERT Ex 9.1)\n- **शर्त 1 (उभयनिष्ठ आधार):** दोनों आकृतियों की कम-से-कम एक भुजा पूरी तरह एक ही होनी चाहिए।\n- **शर्त 2 (समांतर रेखा पर विपरीत शीर्ष):** आधार के सामने वाले सभी शीर्ष एक ही सीधी रेखा पर होने चाहिए जो आधार के समांतर हो।",
    "concept_md_en": "### Two Fundamental Area Axioms\n1. **Congruence Axiom:** If $A \\cong B$, then $\\operatorname{ar}(A) = \\operatorname{ar}(B)$. *(Converse is NOT always true: a $9\\times 4$ rectangle and a $6\\times 6$ square have equal area $36$ without being congruent!)*\n2. **Additivity Axiom:** If region $T$ splits into non-overlapping regions $P$ and $Q$, then $\\operatorname{ar}(T) = \\operatorname{ar}(P) + \\operatorname{ar}(Q)$.\n\n### Two Strict Conditions (NCERT Ex 9.1)\n- Both figures share a **common base** (exact same segment).\n- The vertices opposite to the common base lie on a **single line parallel to the base**.",
    "exam_tip_hi": "परीक्षा में NCERT Ex 9.1 के चित्रों में ध्यान दें: यदि एक त्रिभुज का शीर्ष विपरीत भुजा पर न होकर अंदर है, या आधार केवल भुजा का एक हिस्सा है, तो उत्तर \"नहीं\" लिखें!",
    "exam_tip_en": "In Ex 9.1 diagram questions, verify BOTH conditions: full common base AND all opposite vertices touching the exact parallel line!",
    "glossary_terms": [
      {
        "term_hi": "समतलीय क्षेत्र (Planar Region)",
        "term_en": "Planar Region",
        "pronunciation_hi": "सम-त-लीय क्षे-त्र",
        "definition_hi": "किसी सरल बंद आकृति द्वारा तल का घेरा हुआ भाग, जिसका परिमाण क्षेत्रफल कहलाता है।",
        "definition_en": "The part of the plane enclosed by a simple closed figure; its magnitude is its area."
      },
      {
        "term_hi": "उभयनिष्ठ आधार",
        "term_en": "Common Base",
        "pronunciation_hi": "उ-भय-निष्ठ आ-धार",
        "definition_hi": "वह रेखाखंड जो दो या अधिक ज्यामितीय आकृतियों की साझा भुजा होता है।",
        "definition_en": "The exact line segment shared as a side by two or more figures."
      }
    ],
    "quick_check": {
      "q_hi": "यदि दो आकृतियों के क्षेत्रफल बराबर हों, तो क्या उनका सर्वांगसम होना आवश्यक है?",
      "q_en": "If two figures have equal areas, must they necessarily be congruent?",
      "answer_hi": "नहीं! जैसे $9\\text{ cm}\\times 4\\text{ cm}$ आयत और $6\\text{ cm}\\times 6\\text{ cm}$ वर्ग दोनों का क्षेत्रफल $36\\text{ cm}^2$ है, पर वे सर्वांगसम नहीं हैं।",
      "answer_en": "No! A $9\\times 4$ rectangle and a $6\\times 6$ square both have area $36\\text{ cm}^2$ yet are not congruent."
    }
  },
  {
    "id": "math9-9-sec2-thm91",
    "order": 2,
    "heading_hi": "2. प्रमेय 9.1: एक ही आधार व समांतर रेखाओं के बीच समांतर चतुर्भुजों का क्षेत्रफल",
    "heading_en": "2. Theorem 9.1: Parallelograms on the Same Base & Between Same Parallels",
    "analogy_hi": "एक किताब की गड्डी (500 पन्नों की सीधी ढेरी) को मेज़ पर रखिए — सामने से वह एक **आयत** दिखती है। अब उस गड्डी को हल्का-सा एक तरफ तिरछा धकेल दीजिए — सामने से वह **समांतर चतुर्भुज** बन गई! क्या पन्नों की संख्या या कुल कागज़ का क्षेत्रफल बदला? **बिल्कुल नहीं!** क्योंकि नीचे का आधार और कुल ऊँचाई दोनों ठीक वही रहे!",
    "analogy_en": "Stack 500 sheets of notebook paper neatly on a desk — its front view is a **rectangle**. Now gently push the top sideways so it tilts into a **parallelogram**. Did the front area change? **Not by a single millimetre!** Both the base and perpendicular height remained identical!",
    "visual_diagram": {
      "type": "FORMULA_CARD",
      "title_hi": "अध्याय 9 के 4 प्रमुख क्षेत्रफल सूत्र व प्रमेय",
      "title_en": "4 Core Area Formulas & Theorems of Chapter 9",
      "formulas": [
        {
          "latex": "\\operatorname{ar}(\\text{Parallelogram}) = \\text{base} \\times \\text{altitude} = b \\times h",
          "meaning_hi": "समांतर चतुर्भुज का क्षेत्रफल = आधार × संगत शीर्षलंब (किसी भी भुजा युग्म से समान मान)",
          "meaning_en": "Area of parallelogram = base × corresponding altitude (equal for either pair of sides)",
          "example_hi": "AB × AE = AD × CF (Ex 9.2 Q1 का सीधा सूत्र!)",
          "example_en": "AB × AE = AD × CF (direct formula for Ex 9.2 Q1!)"
        },
        {
          "latex": "\\operatorname{ar}(\\triangle) = \\frac{1}{2} \\times \\text{base} \\times \\text{altitude} = \\frac{1}{2} b h",
          "meaning_hi": "त्रिभुज का क्षेत्रफल = समान आधार व समांतर रेखाओं वाले समांतर चतुर्भुज का आधा",
          "meaning_en": "Area of triangle = half the area of parallelogram on same base & between same parallels",
          "example_hi": "यदि समांतर चतुर्भुज ABCD = 48 cm² ⇒ △PBC = 24 cm²",
          "example_en": "If parallelogram ABCD = 48 cm² ⇒ △PBC = 24 cm²"
        },
        {
          "latex": "\\operatorname{ar}(\\text{Trapezium}) = \\frac{1}{2}(a + b) \\times h",
          "meaning_hi": "समलंब चतुर्भुज का क्षेत्रफल = 1/2 × (समांतर भुजाओं का योग) × ऊँचाई",
          "meaning_en": "Area of trapezium = 1/2 × (sum of parallel sides) × height",
          "example_hi": "a = 10 cm, b = 14 cm, h = 6 cm ⇒ क्षेत्रफल = 72 cm²",
          "example_en": "a = 10 cm, b = 14 cm, h = 6 cm ⇒ Area = 72 cm²"
        },
        {
          "latex": "\\operatorname{ar}(\\text{Rhombus}) = \\frac{1}{2} \\times d_1 \\times d_2",
          "meaning_hi": "समचतुर्भुज का क्षेत्रफल = 1/2 × दोनों विकर्णों का गुणनफल",
          "meaning_en": "Area of rhombus = 1/2 × product of its two diagonals",
          "example_hi": "d1 = 10 cm, d2 = 8 cm ⇒ क्षेत्रफल = 40 cm²",
          "example_en": "d1 = 10 cm, d2 = 8 cm ⇒ Area = 40 cm²"
        }
      ]
    },
    "concept_md_hi": "### प्रमेय 9.1 की संक्षिप्त व सटीक उपपत्ति (BSEB 5-अंकीय प्रमेय)\n**कथन:** एक ही आधार और एक ही समांतर रेखाओं के बीच स्थित समांतर चतुर्भुज क्षेत्रफल में बराबर होते हैं।\n- **दिया है:** समांतर चतुर्भुज $ABCD$ और $EFCD$ एक ही आधार $DC$ तथा समांतर रेखाओं $AF \\parallel DC$ के बीच स्थित हैं।\n- **सिद्ध करना है:** $\\operatorname{ar}(ABCD) = \\operatorname{ar}(EFCD)$।\n- **उपपत्ति:** $\\triangle ADE$ तथा $\\triangle BCF$ में:\n  1. $\\angle DAE = \\angle CBF$ (संगत कोण, चूँकि $AD \\parallel BC$ और तिर्यक रेखा $AF$ है)\n  2. $\\angle AED = \\angle BFC$ (संगत कोण, चूँकि $ED \\parallel FC$)\n  3. $AD = BC$ (समांतर चतुर्भुज $ABCD$ की सम्मुख भुजाएँ)\n  अतः **AAS सर्वांगसमता** से $\\triangle ADE \\cong \\triangle BCF \\implies \\operatorname{ar}(\\triangle ADE) = \\operatorname{ar}(\\triangle BCF)$।\n  अब दोनों ओर उभयनिष्ठ समलंब $EDCB$ जोड़ने पर:\n  $$\\operatorname{ar}(\\triangle ADE) + \\operatorname{ar}(EDCB) = \\operatorname{ar}(\\triangle BCF) + \\operatorname{ar}(EDCB) \\implies \\operatorname{ar}(ABCD) = \\operatorname{ar}(EFCD)$$\n\n### मुख्य हल उदाहरण (Ex 9.2 Q1)\nसमांतर चतुर्भुज $ABCD$ में $AE \\perp DC$ और $CF \\perp AD$ है। यदि $AB = 16\\text{ cm}$, $AE = 8\\text{ cm}$ और $CF = 10\\text{ cm}$, तो $AD$ ज्ञात करें।\n- $\\operatorname{ar}(ABCD) = CD \\times AE = 16 \\times 8 = 128\\text{ cm}^2$ (चूँकि $CD = AB = 16\\text{ cm}$)।\n- पुनः $\\operatorname{ar}(ABCD) = AD \\times CF \\implies AD \\times 10 = 128 \\implies AD = \\mathbf{12.8\\text{ cm}}$।",
    "concept_md_en": "### Proof of Theorem 9.1 (High-Yield 5-Mark Proof)\n**Statement:** Parallelograms on the same base and between the same parallels are equal in area.\n- In $\\triangle ADE$ and $\\triangle BCF$: $\\angle DAE = \\angle CBF$ (corresponding angles, $AD \\parallel BC$), $\\angle AED = \\angle BFC$ ($ED \\parallel FC$), and $AD = BC$ (opposite sides of parallelogram).\n- By **AAS congruence**, $\\triangle ADE \\cong \\triangle BCF \\implies \\operatorname{ar}(\\triangle ADE) = \\operatorname{ar}(\\triangle BCF)$.\n- Adding common quadrilateral $EDCB$ to both sides yields $\\operatorname{ar}(ABCD) = \\operatorname{ar}(EFCD)$.\n\n### Worked Example (Ex 9.2 Q1)\nWith $AB = CD = 16\\text{ cm}$, $AE = 8\\text{ cm}$, $CF = 10\\text{ cm}$: $AD \\times CF = CD \\times AE \\implies 10 \\times AD = 16 \\times 8 = 128 \\implies AD = \\mathbf{12.8\\text{ cm}}$.",
    "exam_tip_hi": "Ex 9.2 Q1 जैसे प्रश्नों में हमेशा दोनों ओर से क्षेत्रफल बराबर रखें: $b_1 \\times h_1 = b_2 \\times h_2$ — 30 सेकंड में सटीक उत्तर मिलेगा!",
    "exam_tip_en": "Always equate area using both base–altitude pairs: $b_1 h_1 = b_2 h_2$ for instant accuracy!",
    "glossary_terms": [
      {
        "term_hi": "संगत शीर्षलंब",
        "term_en": "Corresponding Altitude",
        "pronunciation_hi": "सं-गत शीर्-ष-लंब",
        "definition_hi": "चयनित आधार और उसकी समांतर सम्मुख भुजा के बीच की लंबवत दूरी।",
        "definition_en": "The perpendicular distance between the chosen base and its opposite parallel side."
      },
      {
        "term_hi": "AAS सर्वांगसमता",
        "term_en": "AAS Congruence Rule",
        "pronunciation_hi": "ए-ए-एस सर-वांग-सम-ता",
        "definition_hi": "दो कोण और एक असंलग्न भुजा बराबर होने पर दो त्रिभुजों की सर्वांगसमता।",
        "definition_en": "Congruence of two triangles having two pairs of equal angles and one non-included equal side."
      }
    ],
    "quick_check": {
      "q_hi": "एक समांतर चतुर्भुज की भुजाएँ $12\\text{ cm}$ व $8\\text{ cm}$ हैं। यदि बड़ी भुजा पर संगत ऊँचाई $6\\text{ cm}$ हो, तो छोटी भुजा पर संगत ऊँचाई क्या होगी?",
      "q_en": "A parallelogram has sides $12\\text{ cm}$ and $8\\text{ cm}$. If the altitude to the longer side is $6\\text{ cm}$, find the altitude to the shorter side.",
      "answer_hi": "क्षेत्रफल $= 12 \\times 6 = 72\\text{ cm}^2 \\implies h_2 = \\frac{72}{8} = 9\\text{ cm}$।",
      "answer_en": "Area $= 12 \\times 6 = 72\\text{ cm}^2 \\implies h_2 = \\frac{72}{8} = 9\\text{ cm}$."
    }
  },
  {
    "id": "math9-9-sec3-triangles-median",
    "order": 3,
    "heading_hi": "3. प्रमेय 9.2, 9.3 और माध्यिका का समान-क्षेत्रफल विभाजन गुण",
    "heading_en": "3. Theorems 9.2, 9.3 & Equal-Area Division by a Median",
    "analogy_hi": "मान लीजिए एक किसान के पास त्रिभुजाकार आम का बगीचा $\\triangle ABC$ है और वह उसे अपने दो बेटों में ठीक **आधा-आधा** बाँटना चाहता है। उसे केवल एक काम करना है: नीचे की भुजा $BC$ का ठीक **मध्य-बिंदु $D$** नापकर शीर्ष $A$ से सीधी मेड़ $AD$ (माध्यिका) खींच देनी है! दोनों हिस्सों का आधार बराबर ($BD = DC$) और ऊँचाई भी एक ही है, इसलिए दोनों बेटों को ठीक बराबर ज़मीन मिलेगी!",
    "analogy_en": "Suppose a farmer in Bihar wants to split a triangular mango orchard $\\triangle ABC$ equally between his two children. All he needs is to find the **midpoint $D$** of base $BC$ and draw the straight ridge $AD$ (the **median**)! Both sub-triangles share the exact same altitude and equal bases ($BD = DC$), guaranteeing 100% equal area!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "अध्याय 9 के सभी प्रमेयों व उपप्रमेयों की तुलनात्मक तालिका",
      "title_en": "Master Comparison of Chapter 9 Area Theorems & Corollaries",
      "headers_hi": [
        "प्रमेय / नियम",
        "आवश्यक शर्त",
        "गणितीय निष्कर्ष"
      ],
      "headers_en": [
        "Theorem / Property",
        "Required Condition",
        "Exact Area Conclusion"
      ],
      "rows": [
        {
          "cells_hi": [
            "प्रमेय 9.1 (समांतर चतुर्भुज)",
            "एक ही आधार व एक ही समांतर रेखाओं के बीच दो समांतर चतुर्भुज",
            "ar(ABCD) = ar(EFCD) = आधार × ऊँचाई"
          ],
          "cells_en": [
            "Theorem 9.1 (Parallelograms)",
            "Two parallelograms on same base & between same parallels",
            "ar(ABCD) = ar(EFCD) = base × height"
          ]
        },
        {
          "cells_hi": [
            "त्रिभुज–समांतर चतुर्भुज नियम",
            "त्रिभुज और समांतर चतुर्भुज एक ही आधार व समांतर रेखाओं के बीच",
            "ar(△PBC) = (1/2) × ar(ABCD)"
          ],
          "cells_en": [
            "Triangle–Parallelogram Rule",
            "Triangle & parallelogram on same base & between same parallels",
            "ar(△PBC) = (1/2) × ar(ABCD)"
          ]
        },
        {
          "cells_hi": [
            "प्रमेय 9.2 (समान क्षेत्रफल त्रिभुज)",
            "दो त्रिभुज एक ही आधार व एक ही समांतर रेखाओं के बीच",
            "ar(△ABC) = ar(△DBC)"
          ],
          "cells_en": [
            "Theorem 9.2 (Equal Triangles)",
            "Two triangles on same base & between same parallels",
            "ar(△ABC) = ar(△DBC)"
          ]
        },
        {
          "cells_hi": [
            "प्रमेय 9.3 (विलोम)",
            "एक ही आधार के एक ही ओर बराबर क्षेत्रफल वाले दो त्रिभुज",
            "उनके शीर्ष आधार के समांतर एक ही रेखा पर स्थित होते हैं (AD || BC)"
          ],
          "cells_en": [
            "Theorem 9.3 (Converse)",
            "Equal-area triangles on same base & same side",
            "They lie between the same parallels (AD || BC)"
          ]
        },
        {
          "cells_hi": [
            "माध्यिका गुण (Ex 9.3 Q1)",
            "AD, △ABC की माध्यिका है (D, BC का मध्य-बिंदु)",
            "ar(△ABD) = ar(△ACD) = (1/2) ar(△ABC)"
          ],
          "cells_en": [
            "Median Property (Ex 9.3 Q1)",
            "AD is median of △ABC (D is midpoint of BC)",
            "ar(△ABD) = ar(△ACD) = (1/2) ar(△ABC)"
          ]
        },
        {
          "cells_hi": [
            "समांतर चतुर्भुज के दोनों विकर्ण",
            "विकर्ण AC व BD बिंदु O पर प्रतिच्छेद करते हैं",
            "चारों त्रिभुजों का क्षेत्रफल बराबर = (1/4) ar(ABCD)"
          ],
          "cells_en": [
            "Both Diagonals of Parallelogram",
            "Diagonals AC & BD intersect at O",
            "All 4 small triangles equal = (1/4) ar(ABCD)"
          ]
        }
      ]
    },
    "concept_md_hi": "### दो अति-महत्त्वपूर्ण बोर्ड निष्कर्ष (Ex 9.2 Q2 व Ex 9.3 Q2)\n1. **मध्य-बिंदु चतुर्भुज (Ex 9.2 Q2):** यदि $E, F, G, H$ समांतर चतुर्भुज $ABCD$ की भुजाओं के मध्य-बिंदु हैं, तो $\\operatorname{ar}(EFGH) = \\frac{1}{2}\\operatorname{ar}(ABCD)$।\n   - *क्यों?* $H$ और $F$ को मिलाएँ: $HF \\parallel AB \\parallel DC$। ऊपर के आधे भाग में $\\triangle EHF = \\frac{1}{2}\\operatorname{ar}(ABFH)$ और नीचे $\\triangle GHF = \\frac{1}{2}\\operatorname{ar}(HFCD)$। दोनों को जोड़ते ही $\\operatorname{ar}(EFGH) = \\frac{1}{2}\\operatorname{ar}(ABCD)$ सिद्ध!\n2. **माध्यिका का मध्य-बिंदु (Ex 9.3 Q2):** यदि $\\triangle ABC$ की माध्यिका $AD$ का मध्य-बिंदु $E$ है, तो $\\operatorname{ar}(\\triangle BED) = \\frac{1}{4}\\operatorname{ar}(\\triangle ABC)$।\n   - *क्यों?* $AD$ माध्यिका $\\implies \\operatorname{ar}(\\triangle ABD) = \\frac{1}{2}\\operatorname{ar}(\\triangle ABC)$। अब $BE$, $\\triangle ABD$ की माध्यिका है $\\implies \\operatorname{ar}(\\triangle BED) = \\frac{1}{2}\\operatorname{ar}(\\triangle ABD) = \\frac{1}{4}\\operatorname{ar}(\\triangle ABC)$।",
    "concept_md_en": "### Two High-Frequency Board Results (Ex 9.2 Q2 & Ex 9.3 Q2)\n1. **Midpoint Quadrilateral (Ex 9.2 Q2):** Joining midpoints $E, F, G, H$ of sides of parallelogram $ABCD$ gives $\\operatorname{ar}(EFGH) = \\frac{1}{2}\\operatorname{ar}(ABCD)$.\n2. **Midpoint of a Median (Ex 9.3 Q2):** If $E$ is the midpoint of median $AD$ in $\\triangle ABC$, then $\\operatorname{ar}(\\triangle BED) = \\frac{1}{2}\\operatorname{ar}(\\triangle ABD) = \\frac{1}{4}\\operatorname{ar}(\\triangle ABC)$.",
    "exam_tip_hi": "समांतर चतुर्भुज के अंदर कोई भी बिंदु $P$ लेकर चारों शीर्षों से मिलाएँ (Ex 9.2 Q4), तो आमने-सामने के त्रिभुजों का योग बराबर होता है: $\\operatorname{ar}(\\triangle APB) + \\operatorname{ar}(\\triangle PCD) = \\frac{1}{2}\\operatorname{ar}(ABCD)$!",
    "exam_tip_en": "For any interior point $P$ of parallelogram $ABCD$, opposite triangle pairs sum to half the parallelogram: $\\operatorname{ar}(\\triangle APB) + \\operatorname{ar}(\\triangle PCD) = \\frac{1}{2}\\operatorname{ar}(ABCD)$!",
    "glossary_terms": [
      {
        "term_hi": "माध्यिका (Median)",
        "term_en": "Median of a Triangle",
        "pronunciation_hi": "माध्-यि-का",
        "definition_hi": "किसी शीर्ष को सम्मुख भुजा के मध्य-बिंदु से मिलाने वाला रेखाखंड, जो त्रिभुज को दो बराबर क्षेत्रफलों में बाँटता है।",
        "definition_en": "Line segment joining a vertex to the midpoint of the opposite side, bisecting the triangle’s area."
      },
      {
        "term_hi": "प्रमेय का विलोम",
        "term_en": "Converse of a Theorem",
        "pronunciation_hi": "प्र-मेय का वि-लोम",
        "definition_hi": "दिए गए कथन की शर्त और निष्कर्ष को आपस में बदलकर प्राप्त कथन (जैसे प्रमेय 9.3, प्रमेय 9.2 का विलोम है)।",
        "definition_en": "Statement formed by swapping the hypothesis and conclusion (Theorem 9.3 is the converse of Theorem 9.2)."
      }
    ],
    "quick_check": {
      "q_hi": "यदि $\\triangle ABC$ का क्षेत्रफल $40\\text{ cm}^2$ है और $AD$ उसकी माध्यिका है तथा $E$, $AD$ का मध्य-बिंदु है, तो $\\operatorname{ar}(\\triangle BED)$ कितना होगा?",
      "q_en": "If $\\operatorname{ar}(\\triangle ABC) = 40\\text{ cm}^2$, $AD$ is a median, and $E$ is midpoint of $AD$, find $\\operatorname{ar}(\\triangle BED)$.",
      "answer_hi": "$\\operatorname{ar}(\\triangle BED) = \\frac{1}{4} \\times 40 = 10\\text{ cm}^2$।",
      "answer_en": "$\\operatorname{ar}(\\triangle BED) = \\frac{1}{4} \\times 40 = 10\\text{ cm}^2$."
    }
  },
  {
    "id": "math9-9-sec4-strategy",
    "order": 4,
    "heading_hi": "4. अध्याय 9 के सिद्ध करने वाले प्रश्न हल करने की 4-चरण रणनीति",
    "heading_en": "4. 4-Step Proof Strategy for Area Problems in Chapter 9",
    "analogy_hi": "अध्याय 9 के सिद्ध करने वाले सवाल बिल्कुल एक **पहेली के टुकड़े जोड़ने या हटाने** जैसे हैं! दो बड़े त्रिभुजों का क्षेत्रफल बराबर दिखाइए, फिर दोनों तरफ से बीच का छोटा उभयनिष्ठ त्रिभुज **घटा (या जोड़)** दीजिए — बचे हुए दोनों हिस्से अपने-आप बराबर सिद्ध हो जाते हैं!",
    "analogy_en": "Proofs in Chapter 9 work like **adding or removing a shared puzzle piece**: equate two larger triangles using same base & parallels, then subtract (or add) their overlapping region — the remaining areas match automatically!",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "क्षेत्रफल प्रमेय सिद्ध करने का 4-चरण मास्टर फ़्लोचार्ट",
      "title_en": "4-Step Master Flowchart for Area Proofs",
      "direction": "TB",
      "steps": [
        {
          "id": "m9s1",
          "label_hi": "चरण 1: उभयनिष्ठ आधार और समांतर रेखाएँ पहचानें",
          "label_en": "Step 1: Spot Common Base & Parallel Lines",
          "detail_hi": "चित्र में देखें कि कौन-से दो त्रिभुज या समांतर चतुर्भुज एक ही आधार व समांतर युग्म के बीच हैं।",
          "detail_en": "Identify which triangles or parallelograms share a base and lie between parallel lines.",
          "accent": "indigo"
        },
        {
          "id": "m9s2",
          "label_hi": "चरण 2: उपयुक्त प्रमेय (9.1, 9.2 या माध्यिका गुण) लागू करें",
          "label_en": "Step 2: Apply Theorem 9.1, 9.2, or Median Property",
          "detail_hi": "समान क्षेत्रफल का समीकरण लिखें और कारण कोष्ठक में स्पष्ट दर्ज करें।",
          "detail_en": "Write the area equation and state the theorem reason clearly in brackets.",
          "accent": "emerald"
        },
        {
          "id": "m9s3",
          "label_hi": "चरण 3: उभयनिष्ठ भाग जोड़ें या घटाएँ (Add / Subtract Common Part)",
          "label_en": "Step 3: Add or Subtract Common Overlapping Region",
          "detail_hi": "जैसे समलंब ABCD में △ABC = △DBC से दोनों ओर △BOC घटाकर △AOB = △DOC सिद्ध करें!",
          "detail_en": "E.g. in trapezium ABCD, subtract △BOC from △ABC = △DBC to prove △AOB = △DOC!",
          "accent": "amber"
        },
        {
          "id": "m9s4",
          "label_hi": "चरण 4: यदि समांतर सिद्ध करना हो तो प्रमेय 9.3 (विलोम) लिखें",
          "label_en": "Step 4: Apply Theorem 9.3 Converse to Prove Parallelism",
          "detail_hi": "बराबर क्षेत्रफल + एक ही आधार + एक ही ओर ⇒ विपरीत शीर्षों की रेखा आधार के समांतर!",
          "detail_en": "Equal area + same base + same side ⇒ lines are parallel!",
          "accent": "slate"
        }
      ],
      "edges": [
        {
          "from": "m9s1",
          "to": "m9s2"
        },
        {
          "from": "m9s2",
          "to": "m9s3"
        },
        {
          "from": "m9s3",
          "to": "m9s4"
        }
      ]
    },
    "concept_md_hi": "### समलंब चतुर्भुज का स्वर्ण प्रश्न (Ex 9.3 Q10 — हर वर्ष परीक्षा में!)\nएक समलंब $ABCD$ जिसमें $AB \\parallel DC$ है, के विकर्ण $AC$ और $BD$ परस्पर $O$ पर प्रतिच्छेद करते हैं। दर्शाइए कि $\\operatorname{ar}(\\triangle AOD) = \\operatorname{ar}(\\triangle BOC)$।\n- **हल:** $\\triangle ABD$ और $\\triangle ABC$ एक ही आधार $AB$ तथा एक ही समांतर रेखाओं $AB \\parallel DC$ के बीच स्थित हैं।\n- अतः प्रमेय 9.2 से: $\\operatorname{ar}(\\triangle ABD) = \\operatorname{ar}(\\triangle ABC)$।\n- दोनों पक्षों से उभयनिष्ठ $\\operatorname{ar}(\\triangle AOB)$ घटाने पर:\n  $$\\operatorname{ar}(\\triangle ABD) - \\operatorname{ar}(\\triangle AOB) = \\operatorname{ar}(\\triangle ABC) - \\operatorname{ar}(\\triangle AOB)$$\n  $$\\implies \\operatorname{ar}(\\triangle AOD) = \\operatorname{ar}(\\triangle BOC)$$ (इति सिद्धम्)",
    "concept_md_en": "### Signature Trapezium Proof (Ex 9.3 Q10)\nDiagonals $AC$ and $BD$ of trapezium $ABCD$ ($AB \\parallel DC$) intersect at $O$. Prove $\\operatorname{ar}(\\triangle AOD) = \\operatorname{ar}(\\triangle BOC)$.\n- $\\triangle ABD$ and $\\triangle ABC$ share base $AB$ and lie between parallels $AB \\parallel DC \\implies \\operatorname{ar}(\\triangle ABD) = \\operatorname{ar}(\\triangle ABC)$.\n- Subtracting $\\operatorname{ar}(\\triangle AOB)$ from both sides immediately gives $\\operatorname{ar}(\\triangle AOD) = \\operatorname{ar}(\\triangle BOC)$.",
    "exam_tip_hi": "रचना (Construction) वाले प्रश्नों जैसे Ex 9.2 Q4 में बिंदु $P$ से भुजा के समांतर रेखा खींचने पर सवाल मात्र 4 पंक्तियों में हल हो जाता है!",
    "exam_tip_en": "In Ex 9.2 Q4, drawing one line through $P$ parallel to $AB$ cuts the proof down to 4 crystal-clear lines!",
    "glossary_terms": [
      {
        "term_hi": "समलंब चतुर्भुज (Trapezium)",
        "term_en": "Trapezium",
        "pronunciation_hi": "सम-लंब च-तुर्-भुज",
        "definition_hi": "वह चतुर्भुज जिसकी सम्मुख भुजाओं का ठीक एक युग्म समांतर होता है।",
        "definition_en": "A quadrilateral with at least one pair of opposite parallel sides."
      },
      {
        "term_hi": "विकर्ण (Diagonal)",
        "term_en": "Diagonal",
        "pronunciation_hi": "वि-कर्-ण",
        "definition_hi": "किसी बहुभुज के दो असमासन (non-adjacent) शीर्षों को मिलाने वाला रेखाखंड।",
        "definition_en": "Line segment joining two non-adjacent vertices of a polygon."
      }
    ],
    "quick_check": {
      "q_hi": "समलंब $ABCD$ ($AB \\parallel DC$) के विकर्ण $O$ पर मिलते हैं। यदि $\\operatorname{ar}(\\triangle AOD) = 18\\text{ cm}^2$, तो $\\operatorname{ar}(\\triangle BOC)$ क्या होगा?",
      "q_en": "Diagonals of trapezium $ABCD$ ($AB \\parallel DC$) meet at $O$. If $\\operatorname{ar}(\\triangle AOD) = 18\\text{ cm}^2$, find $\\operatorname{ar}(\\triangle BOC)$.",
      "answer_hi": "$\\operatorname{ar}(\\triangle BOC) = \\operatorname{ar}(\\triangle AOD) = 18\\text{ cm}^2$।",
      "answer_en": "$\\operatorname{ar}(\\triangle BOC) = \\operatorname{ar}(\\triangle AOD) = 18\\text{ cm}^2$."
    }
  },
  {
    "id": "math9-9-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (NCERT/SCERT बिहार) के संपूर्ण अभ्यास हल एवं मुख्य उदाहरण",
    "heading_en": "5. Complete NCERT/SCERT Bihar Textbook Exercise Solutions & Key Examples",
    "analogy_hi": "NCERT कक्षा 9 गणित की प्रश्नावली 9.1, 9.2 और 9.3 से वार्षिक परीक्षा में सीधे प्रश्न पूछे जाते हैं। नीचे हर महत्त्वपूर्ण अभ्यास प्रश्न का सटीक और चरणबद्ध हल दिया गया है।",
    "analogy_en": "Annual Class 9 exams draw directly from NCERT Exercises 9.1, 9.2, and 9.3. Every essential textbook exercise and example is solved below.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "NCERT/SCERT बिहार अध्याय 9 (Ex 9.1, 9.2, 9.3) संपूर्ण अभ्यास हल तालिका",
      "title_en": "NCERT/SCERT Bihar Ch 9 (Ex 9.1–9.3) Complete Exercise Solutions",
      "headers_hi": [
        "प्रश्नावली / प्रश्न",
        "मुख्य तथ्य व सूत्र",
        "सटीक अंतिम उत्तर / निष्कर्ष"
      ],
      "headers_en": [
        "Exercise / Question",
        "Key Method & Property",
        "Exact Final Answer / Result"
      ],
      "rows": [
        {
          "cells_hi": [
            "Ex 9.1 Q1 (i),(iii),(v)",
            "उभयनिष्ठ आधार व विपरीत शीर्ष समांतर रेखा पर",
            "हाँ: (i) आधार DC, DC||AB; (iii) आधार QR, QR||PS; (v) आधार AD, AD||BQ"
          ],
          "cells_en": [
            "Ex 9.1 Q1 (i),(iii),(v)",
            "Common base & opposite vertices on parallel line",
            "Yes: (i) base DC; (iii) base QR; (v) base AD"
          ]
        },
        {
          "cells_hi": [
            "Ex 9.2 Q1 (AD निकालें)",
            "AB = 16, AE = 8, CF = 10; AD × CF = AB × AE",
            "AD = (16 × 8) / 10 = 12.8 cm"
          ],
          "cells_en": [
            "Ex 9.2 Q1 (Find AD)",
            "AB = 16, AE = 8, CF = 10; AD × CF = AB × AE",
            "AD = (16 × 8) / 10 = 12.8 cm"
          ]
        },
        {
          "cells_hi": [
            "Ex 9.2 Q2 (मध्य-बिंदु E,F,G,H)",
            "HF खींचकर दोनों अर्ध-समांतर चतुर्भुजों में त्रिभुज नियम",
            "ar(EFGH) = (1/2) ar(ABCD)"
          ],
          "cells_en": [
            "Ex 9.2 Q2 (Midpoints E,F,G,H)",
            "Join HF; apply triangle = half parallelogram twice",
            "ar(EFGH) = (1/2) ar(ABCD)"
          ]
        },
        {
          "cells_hi": [
            "Ex 9.2 Q3 (भुजाओं पर बिंदु P, Q)",
            "△APB व △BQC दोनों ABCD के साथ समान आधार पर",
            "ar(△APB) = ar(△BQC) = (1/2) ar(ABCD)"
          ],
          "cells_en": [
            "Ex 9.2 Q3 (Points P, Q on sides)",
            "Both △APB & △BQC equal (1/2) ar(ABCD)",
            "ar(△APB) = ar(△BQC)"
          ]
        },
        {
          "cells_hi": [
            "Ex 9.2 Q5 (PQRS व ABRS)",
            "दोनों समांतर चतुर्भुज आधार SR व समांतर रेखाओं के बीच",
            "(i) ar(PQRS) = ar(ABRS); (ii) ar(△AXS) = (1/2) ar(PQRS)"
          ],
          "cells_en": [
            "Ex 9.2 Q5 (PQRS & ABRS)",
            "Same base SR & between same parallels",
            "(i) ar(PQRS) = ar(ABRS); (ii) ar(△AXS) = (1/2) ar(PQRS)"
          ]
        },
        {
          "cells_hi": [
            "Ex 9.3 Q1 & Q2 (माध्यिका गुण)",
            "AD माध्यिका है और E उसका मध्य-बिंदु है",
            "ar(△ABE) = ar(△ACE) तथा ar(△BED) = (1/4) ar(△ABC)"
          ],
          "cells_en": [
            "Ex 9.3 Q1 & Q2 (Median rules)",
            "AD is median and E is midpoint of AD",
            "ar(△ABE) = ar(△ACE) and ar(△BED) = (1/4) ar(△ABC)"
          ]
        },
        {
          "cells_hi": [
            "Ex 9.3 Q3 (विकर्णों के 4 त्रिभुज)",
            "समांतर चतुर्भुज के विकर्ण परस्पर समद्विभाजित करते हैं",
            "चारों त्रिभुज △AOB, △BOC, △COD, △DOA बराबर क्षेत्रफल के"
          ],
          "cells_en": [
            "Ex 9.3 Q3 (4 Diagonal Triangles)",
            "Diagonals bisect each other creating medians",
            "All 4 triangles have equal area = (1/4) ar(ABCD)"
          ]
        },
        {
          "cells_hi": [
            "Ex 9.3 Q10 (समलंब विकर्ण)",
            "ar(△ABD) = ar(△ABC) से ar(△AOB) घटाएँ",
            "ar(△AOD) = ar(△BOC)"
          ],
          "cells_en": [
            "Ex 9.3 Q10 (Trapezium Diagonals)",
            "Subtract ar(△AOB) from ar(△ABD) = ar(△ABC)",
            "ar(△AOD) = ar(△BOC)"
          ]
        }
      ]
    },
    "concept_md_hi": "### NCERT मुख्य उदाहरण और Ex 9.2 Q6 (किसान का खेत)\n- **Ex 9.2 Q6 (किसान के खेत का विभाजन):** एक किसान के पास समांतर चतुर्भुज $PQRS$ के रूप का खेत है। उसने $RS$ पर कोई बिंदु $A$ लेकर $P$ व $Q$ से मिलाया। खेत **3 त्रिभुजाकार भागों** ($\\triangle PSA$, $\\triangle PAQ$, $\\triangle QRA$) में बँट गया। चूँकि $\\triangle PAQ$ और समांतर चतुर्भुज $PQRS$ एक ही आधार $PQ$ व समांतर रेखाओं $PQ \\parallel RS$ के बीच हैं, इसलिए $\\operatorname{ar}(\\triangle PAQ) = \\frac{1}{2}\\operatorname{ar}(PQRS)$, और शेष दोनों भागों का योग $\\operatorname{ar}(\\triangle PSA) + \\operatorname{ar}(\\triangle QRA) = \\frac{1}{2}\\operatorname{ar}(PQRS)$। अतः वह गेहूँ बीच वाले $\\triangle PAQ$ में और दालें शेष दोनों त्रिभुजों में बराबर क्षेत्रफल में बो सकती है!\n- **Ex 9.3 Q5:** यदि $D, E, F$ क्रमशः $BC, CA, AB$ के मध्य-बिंदु हैं, तो मध्य-बिंदु प्रमेय से बने चारों छोटे त्रिभुज बराबर होते हैं: $\\operatorname{ar}(\\triangle DEF) = \\frac{1}{4}\\operatorname{ar}(\\triangle ABC)$ और $\\operatorname{ar}(BDEF) = \\frac{1}{2}\\operatorname{ar}(\\triangle ABC)$।",
    "concept_md_en": "### Key NCERT Exercises: Ex 9.2 Q6 & Ex 9.3 Q5\n- **Ex 9.2 Q6 (Farmer’s Field):** Joining point $A$ on $RS$ to $P$ and $Q$ splits parallelogram $PQRS$ into 3 triangles with $\\operatorname{ar}(\\triangle PAQ) = \\operatorname{ar}(\\triangle PSA) + \\operatorname{ar}(\\triangle QRA) = \\frac{1}{2}\\operatorname{ar}(PQRS)$ — equal halves for wheat and pulses!\n- **Ex 9.3 Q5 (Midpoint Triangle):** Joining midpoints $D, E, F$ of $\\triangle ABC$ creates 4 congruent triangles, so $\\operatorname{ar}(\\triangle DEF) = \\frac{1}{4}\\operatorname{ar}(\\triangle ABC)$ and $\\operatorname{ar}(BDEF) = \\frac{1}{2}\\operatorname{ar}(\\triangle ABC)$.",
    "exam_tip_hi": "Ex 9.2 Q6 (गेहूँ व दाल वाला खेत) और Ex 9.3 Q5 ($\\triangle DEF = \\frac{1}{4}\\triangle ABC$) बिहार बोर्ड कक्षा 9 की वार्षिक परीक्षा के पसंदीदा 5-अंकीय सवाल हैं!",
    "exam_tip_en": "Ex 9.2 Q6 (farmer’s field) and Ex 9.3 Q5 ($\\triangle DEF = \\frac{1}{4}\\triangle ABC$) are perennial 5-mark annual exam favourites!",
    "glossary_terms": [
      {
        "term_hi": "मध्य-बिंदु प्रमेय",
        "term_en": "Mid-point Theorem",
        "pronunciation_hi": "मध्-य-बिं-दु प्र-मेय",
        "definition_hi": "त्रिभुज की दो भुजाओं के मध्य-बिंदुओं को मिलाने वाला रेखाखंड तीसरी भुजा के समांतर व आधा होता है।",
        "definition_en": "The segment joining midpoints of two sides of a triangle is parallel to and half the third side."
      },
      {
        "term_hi": "समांतर चतुर्भुज",
        "term_en": "Parallelogram",
        "pronunciation_hi": "स-मां-तर च-तुर्-भुज",
        "definition_hi": "वह चतुर्भुज जिसकी सम्मुख भुजाओं के दोनों युग्म समांतर और बराबर होते हैं।",
        "definition_en": "A quadrilateral whose both pairs of opposite sides are parallel and equal."
      }
    ],
    "quick_check": {
      "q_hi": "यदि $\\triangle ABC$ की भुजाओं के मध्य-बिंदु $D, E, F$ हैं और $\\operatorname{ar}(\\triangle ABC) = 32\\text{ cm}^2$, तो $\\operatorname{ar}(\\triangle DEF)$ कितना होगा?",
      "q_en": "If $D, E, F$ are midpoints of sides of $\\triangle ABC$ and $\\operatorname{ar}(\\triangle ABC) = 32\\text{ cm}^2$, find $\\operatorname{ar}(\\triangle DEF)$.",
      "answer_hi": "$\\operatorname{ar}(\\triangle DEF) = \\frac{1}{4} \\times 32 = 8\\text{ cm}^2$।",
      "answer_en": "$\\operatorname{ar}(\\triangle DEF) = \\frac{1}{4} \\times 32 = 8\\text{ cm}^2$."
    }
  },
  {
    "id": "math9-9-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड कक्षा 9 वार्षिक परीक्षा प्रश्न बैंक एवं मॉडल प्रश्नोत्तर",
    "heading_en": "6. BSEB Class 9 Annual Exam Question Bank & Model Q&A",
    "analogy_hi": "कक्षा 9 की वार्षिक परीक्षा में अध्याय 9 से वस्तुनिष्ठ (OMR), 2-अंकीय संख्यात्मक प्रश्न और 5-अंकीय प्रमेय/उपपत्ति पूछे जाते हैं। नीचे मॉडल प्रश्न बैंक दिया गया है।",
    "analogy_en": "BSEB Class 9 annual exams test Chapter 9 via OMR MCQs, 2-mark numericals, and 5-mark proofs. Practice this targeted model bank below.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB कक्षा 9 वार्षिक परीक्षा — अध्याय 9 प्रश्न बैंक (अंक व उत्तर सहित)",
      "title_en": "BSEB Class 9 Annual Exam — Chapter 9 Model Question Bank",
      "headers_hi": [
        "मॉडल प्रश्न (अंक)",
        "प्रयुक्त सूत्र / प्रमेय",
        "त्वरित उत्तर"
      ],
      "headers_en": [
        "Model Question (Marks)",
        "Formula / Theorem Used",
        "Quick Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "एक ही आधार व समांतर रेखाओं के बीच △ और समांतर चतुर्भुज का अनुपात (1M)",
            "ar(△) = (1/2) ar(समांतर चतुर्भुज)",
            "1 : 2"
          ],
          "cells_en": [
            "Ratio of triangle to parallelogram on same base & parallels (1M)",
            "ar(△) = (1/2) ar(parallelogram)",
            "1 : 2"
          ]
        },
        {
          "cells_hi": [
            "समचतुर्भुज के विकर्ण 12 cm व 16 cm हों तो क्षेत्रफल (1M)",
            "Area = (1/2) × d1 × d2",
            "(1/2) × 12 × 16 = 96 cm²"
          ],
          "cells_en": [
            "Area of rhombus with diagonals 12 cm & 16 cm (1M)",
            "Area = (1/2) × d1 × d2",
            "(1/2) × 12 × 16 = 96 cm²"
          ]
        },
        {
          "cells_hi": [
            "समांतर चतुर्भुज ABCD का क्षेत्रफल 50 cm² हो तो △ABC का क्षेत्रफल (1M)",
            "विकर्ण बराबर दो भागों में बाँटता है",
            "25 cm²"
          ],
          "cells_en": [
            "If ar(parallelogram ABCD) = 50 cm², find ar(△ABC) (1M)",
            "Diagonal bisects area into 2 equal triangles",
            "25 cm²"
          ]
        },
        {
          "cells_hi": [
            "समलंब की समांतर भुजाएँ 8 cm व 12 cm तथा ऊँचाई 5 cm (2M)",
            "Area = (1/2)(a + b)h",
            "(1/2)(20)(5) = 50 cm²"
          ],
          "cells_en": [
            "Trapezium with parallel sides 8 cm, 12 cm & height 5 cm (2M)",
            "Area = (1/2)(a + b)h",
            "(1/2)(20)(5) = 50 cm²"
          ]
        },
        {
          "cells_hi": [
            "प्रमेय 9.1 या Ex 9.3 Q10 (समलंब विकर्ण) सिद्ध करें (5M)",
            "AAS सर्वांगसमता / उभयनिष्ठ त्रिभुज घटाना",
            "स्पष्ट चित्र + 4 चरण = पूर्ण 5 अंक"
          ],
          "cells_en": [
            "Prove Theorem 9.1 or Ex 9.3 Q10 (5M)",
            "AAS congruence / subtract common triangle",
            "Neat diagram + 4 steps = full 5 marks"
          ]
        }
      ]
    },
    "concept_md_hi": "### मॉडल 2-अंकीय व 5-अंकीय उत्तर-लेखन प्रारूप\n1. **मॉडल प्रश्न (2M):** यदि $\\triangle ABC$ की भुजा $BC = 14\\text{ cm}$ और शीर्षलंब $AD = 9\\text{ cm}$ है, तथा $AE$ माध्यिका है, तो $\\operatorname{ar}(\\triangle ABE)$ ज्ञात करें।\n   - **हल:** $\\operatorname{ar}(\\triangle ABC) = \\frac{1}{2} \\times 14 \\times 9 = 63\\text{ cm}^2$। चूँकि माध्यिका क्षेत्रफल को समद्विभाजित करती है, $\\operatorname{ar}(\\triangle ABE) = \\frac{63}{2} = \\mathbf{31.5\\text{ cm}^2}$।\n2. **मॉडल प्रश्न (5M):** सिद्ध कीजिए कि एक ही आधार और एक ही समांतर रेखाओं के बीच स्थित दो त्रिभुज क्षेत्रफल में बराबर होते हैं (प्रमेय 9.2) — दिया है, सिद्ध करना है, रचना ($AB \\parallel CP$, $BD \\parallel CQ$), और 3 पंक्ति की उपपत्ति लिखें।",
    "concept_md_en": "### Model 2M & 5M Presentation\n1. **Model 2M:** For $\\triangle ABC$ with base $14\\text{ cm}$, height $9\\text{ cm}$, and median $AE$: $\\operatorname{ar}(\\triangle ABC) = \\frac{1}{2}(14)(9) = 63\\text{ cm}^2 \\implies \\operatorname{ar}(\\triangle ABE) = \\mathbf{31.5\\text{ cm}^2}$.\n2. **Model 5M:** Theorem 9.2 proof — write Given, To Prove, Construction, Proof with reasons in brackets, and neat labelled figure.",
    "exam_tip_hi": "सिद्ध करने वाले हर प्रश्न में चित्र पेंसिल व पटरी से साफ बनाएँ और हर समीकरण के आगे कोष्ठक में कारण (जैसे \"[प्रमेय 9.2 से]\") अवश्य लिखें।",
    "exam_tip_en": "Draw clean ruler-and-pencil figures and put every theorem citation in brackets for full 5/5 marks.",
    "glossary_terms": [
      {
        "term_hi": "क्षेत्रफल मात्रक",
        "term_en": "Unit of Area",
        "pronunciation_hi": "क्षे-त्र-फल मा-त्रक",
        "definition_hi": "क्षेत्रफल सदा वर्ग मात्रक ($\\text{cm}^2$, $\\text{m}^2$) में लिखा जाता है।",
        "definition_en": "Area is always expressed in square units such as $\\text{cm}^2$ or $\\text{m}^2$."
      },
      {
        "term_hi": "इति सिद्धम्",
        "term_en": "Hence Proved (Q.E.D.)",
        "pronunciation_hi": "इ-ति सिद्-धम्",
        "definition_hi": "ज्यामितीय उपपत्ति के पूर्ण होने पर अंत में लिखा जाने वाला मानक निष्कर्ष।",
        "definition_en": "Standard concluding phrase marking completion of a geometric proof."
      }
    ],
    "quick_check": {
      "q_hi": "एक समांतर चतुर्भुज और एक त्रिभुज एक ही आधार तथा एक ही समांतर रेखाओं के बीच हैं। यदि त्रिभुज का क्षेत्रफल $18\\text{ cm}^2$ हो, तो समांतर चतुर्भुज का क्षेत्रफल कितना होगा?",
      "q_en": "A triangle and parallelogram share a base and lie between the same parallels. If triangle area is $18\\text{ cm}^2$, find the parallelogram’s area.",
      "answer_hi": "$2 \\times 18 = 36\\text{ cm}^2$।",
      "answer_en": "$2 \\times 18 = 36\\text{ cm}^2$."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [
    {
      "latex": "\\operatorname{ar}(\\text{Parallelogram}) = b \\times h",
      "label_hi": "समांतर चतुर्भुज का क्षेत्रफल",
      "label_en": "Area of a Parallelogram",
      "when_to_use_hi": "जब आधार और उस पर लंबवत ऊँचाई ज्ञात हो।",
      "when_to_use_en": "When base and corresponding perpendicular altitude are given."
    },
    {
      "latex": "\\operatorname{ar}(\\triangle PBC) = \\frac{1}{2}\\operatorname{ar}(ABCD)",
      "label_hi": "त्रिभुज–समांतर चतुर्भुज अर्ध-क्षेत्रफल नियम",
      "label_en": "Triangle–Parallelogram Half-Area Rule",
      "when_to_use_hi": "जब दोनों एक ही आधार व एक ही समांतर रेखाओं के बीच हों।",
      "when_to_use_en": "When both share the same base and lie between the same parallels."
    },
    {
      "latex": "\\operatorname{ar}(\\triangle ABD) = \\operatorname{ar}(\\triangle ACD) = \\frac{1}{2}\\operatorname{ar}(\\triangle ABC)",
      "label_hi": "माध्यिका क्षेत्रफल समद्विभाजन नियम",
      "label_en": "Median Area-Bisection Rule",
      "when_to_use_hi": "जब AD त्रिभुज ABC की माध्यिका हो।",
      "when_to_use_en": "Whenever AD is a median of triangle ABC."
    },
    {
      "latex": "\\operatorname{ar}(\\text{Trapezium}) = \\frac{1}{2}(a+b)h, \\quad \\operatorname{ar}(\\text{Rhombus}) = \\frac{1}{2}d_1 d_2",
      "label_hi": "समलंब व समचतुर्भुज का क्षेत्रफल",
      "label_en": "Area of Trapezium & Rhombus",
      "when_to_use_hi": "OMR एवं 2-अंकीय क्षेत्रफल गणना में।",
      "when_to_use_en": "For quick OMR and 2-mark quadrilateral area problems."
    }
  ],
  "key_dates_or_facts": [
    {
      "tag": "अनुपात 1 : 2",
      "fact_hi": "एक ही आधार व समांतर रेखाओं के बीच त्रिभुज और समांतर चतुर्भुज के क्षेत्रफलों का अनुपात सदा 1 : 2 होता है।",
      "fact_en": "Ratio of areas of a triangle and parallelogram on same base & parallels is always 1 : 2."
    },
    {
      "tag": "सर्वांगसमता",
      "fact_hi": "सभी सर्वांगसम आकृतियाँ बराबर क्षेत्रफल की होती हैं, परंतु बराबर क्षेत्रफल वाली सभी आकृतियाँ सर्वांगसम नहीं होतीं।",
      "fact_en": "Congruent figures always have equal areas, but equal-area figures need not be congruent."
    },
    {
      "tag": "मध्य-बिंदु 1/4",
      "fact_hi": "त्रिभुज की तीनों भुजाओं के मध्य-बिंदु मिलाने से बने मध्य-त्रिभुज का क्षेत्रफल मूल त्रिभुज का 1/4 होता है।",
      "fact_en": "The triangle formed by joining midpoints of sides has 1/4 the area of the original triangle."
    },
    {
      "tag": "समलंब विकर्ण",
      "fact_hi": "समलंब ABCD (AB || DC) के विकर्ण O पर कटें तो असमांतर भुजाओं पर बने त्रिभुज बराबर क्षेत्रफल (△AOD = △BOC) के होते हैं।",
      "fact_en": "In trapezium ABCD (AB || DC), diagonals intersecting at O form equal areas △AOD = △BOC."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "समांतर चतुर्भुज का क्षेत्रफल = दो संलग्न भुजाओं का गुणनफल (a × b) लिख देना।",
      "mistake_en": "Computing parallelogram area as product of two adjacent sides (a × b).",
      "fix_hi": "सदा आधार × संगत लंबवत ऊँचाई (b × h) प्रयोग करें; a × b केवल आयत में सही है।",
      "fix_en": "Always use base × perpendicular height (b × h); a × b holds only for rectangles."
    },
    {
      "mistake_hi": "अलग-अलग आधार वाली आकृतियों पर भी प्रमेय 9.1 या 9.2 लगा देना।",
      "mistake_en": "Applying Theorem 9.1 or 9.2 when bases are unequal or not shared.",
      "fix_hi": "पहले जाँचें कि आधार समान (या बराबर लंबाई का) है और विपरीत शीर्ष एक ही समांतर रेखा पर हैं।",
      "fix_en": "Verify equal/common base AND opposite vertices lying on the exact same parallel line."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "प्रमेय 9.1 व 9.2 (समान आधार एवं समांतर रेखाओं के बीच क्षेत्रफल)",
      "topic_en": "Theorems 9.1 & 9.2 (Same Base & Parallels Area Proofs)",
      "years": [
        "2021",
        "2022",
        "2024",
        "2025"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "माध्यिका क्षेत्रफल समद्विभाजन एवं समलंब विकर्ण (Ex 9.3 Q1, Q2, Q10)",
      "topic_en": "Median Area Bisection & Trapezium Diagonals (Ex 9.3)",
      "years": [
        "2020",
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
  'bseb-9-math-ch9',
  3,
  'छात्र एक ही आधार व समांतर रेखाओं की शर्त पहचान सकेंगे, प्रमेय 9.1 व 9.2 सिद्ध कर सकेंगे तथा माध्यिका व समांतर चतुर्भुज के क्षेत्रफल प्रश्न हल कर सकेंगे।',
  'Students will identify figures on the same base & parallels, prove Theorems 9.1 & 9.2, and solve median and parallelogram area numericals.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "एक ही आधार व समांतर रेखाएँ तथा प्रमेय 9.1 का प्रत्यक्ष प्रदर्शन",
    "phase_en": "Visual Demo of Same Base & Parallels and Theorem 9.1",
    "teacher_action_hi": "मेज़ पर किताबों की गड्डी को सीधा (आयत) और तिरछा (समांतर चतुर्भुज) करके क्षेत्रफल संरक्षण दिखाएँ। ब्लैकबोर्ड पर प्रमेय 9.1 की AAS उपपत्ति कराएँ।",
    "teacher_action_en": "Tilt a neat stack of notebooks to show area invariance from rectangle to parallelogram, then prove Theorem 9.1 by AAS on the blackboard.",
    "student_check_hi": "ब्लैकबोर्ड पर 4 चित्र बनाकर छात्रों से पूछें कि किनमें दोनों आकृतियाँ एक ही आधार व समांतर रेखाओं के बीच हैं।",
    "student_check_en": "Sketch 4 Ex 9.1 figures on the board and cold-call students to classify Yes/No with reasons."
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "त्रिभुज–समांतर चतुर्भुज नियम, प्रमेय 9.2 व माध्यिका गुण",
    "phase_en": "Triangle Half-Area Rule, Theorem 9.2 & Median Bisection",
    "teacher_action_hi": "कागज़ के समांतर चतुर्भुज को विकर्ण से काटकर दो बराबर त्रिभुज दिखाएँ। Ex 9.2 Q1 (AD ज्ञात करना) और Ex 9.3 Q1–Q2 (माध्यिका गुण) हल कराएँ।",
    "teacher_action_en": "Cut a paper parallelogram along a diagonal to prove the half-area rule; work through Ex 9.2 Q1 and Ex 9.3 Q1–Q2.",
    "student_check_hi": "छात्रों से 60 cm² क्षेत्रफल वाले त्रिभुज की माध्यिका से बने दोनों भागों का क्षेत्रफल तुरंत पूछें।",
    "student_check_en": "Ask students to compute the sub-triangle areas formed by a median of a 60 cm² triangle."
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "Ex 9.2 Q6 (किसान का खेत), Ex 9.3 Q10 (समलंब) व PYQ अभ्यास",
    "phase_en": "Ex 9.2 Q6, Ex 9.3 Q10 & Annual Exam Drill",
    "teacher_action_hi": "उभयनिष्ठ भाग जोड़ने/घटाने की रणनीति से Ex 9.3 Q10 और Q5 सिद्ध कराएँ तथा 5-अंकीय अंक-योजना समझाएँ।",
    "teacher_action_en": "Demonstrate the add/subtract common region technique on Ex 9.3 Q10 and Q5 with 5-mark rubric breakdown.",
    "student_check_hi": "कक्षा में जोड़ी बनाकर 5 त्वरित OMR प्रश्न हल करवाएँ।",
    "student_check_en": "Run a 5-question pair OMR sprint on ratios and rhombus/trapezium areas."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड सूत्र बॉक्स — अध्याय 9 (क्षेत्रफल प्रमेय)",
    "heading_en": "Blackboard Formula Box — Chapter 9",
    "points_hi": [
      "समांतर चतुर्भुज का क्षेत्रफल = आधार × संगत शीर्षलंब (b₁h₁ = b₂h₂)",
      "समान आधार व समांतर रेखाएँ: ar(△) = (1/2) ar(समांतर चतुर्भुज)",
      "माध्यिका: ar(△ABD) = ar(△ACD) = (1/2) ar(△ABC)",
      "समलंब = (1/2)(a+b)h | समचतुर्भुज = (1/2) d₁ d₂"
    ],
    "points_en": [
      "Parallelogram Area = base × altitude (b₁h₁ = b₂h₂)",
      "Same base & parallels: ar(△) = (1/2) ar(parallelogram)",
      "Median: ar(△ABD) = ar(△ACD) = (1/2) ar(△ABC)",
      "Trapezium = (1/2)(a+b)h | Rhombus = (1/2) d₁ d₂"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "कागज़ काटकर समांतर चतुर्भुज को आयत में बदलें",
    "title_en": "Paper-Cut Parallelogram to Rectangle Transformation",
    "materials_hi": "कॉपी का एक पन्ना, पटरी और कैंची या हाथ से मोड़ने की विधि।",
    "materials_en": "One notebook sheet, ruler, and scissors (or clean fold-and-tear).",
    "steps_hi": "छात्र कागज़ से एक समांतर चतुर्भुज काटें, एक कोने से लंब काटकर दूसरी ओर चिपकाएँ — वह ठीक आयत बन जाएगा, जिससे क्षेत्रफल = b × h आँखों के सामने सिद्ध होगा!",
    "steps_en": "Students cut a parallelogram, slice off one right triangle along an altitude, and slide it to the opposite end to form an exact rectangle of area b × h!"
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "NCERT Ex 9.1 Q1 तथा Ex 9.2 Q1 साफ चित्र सहित हल करें।",
    "task_en": "Solve NCERT Ex 9.1 Q1 and Ex 9.2 Q1 with neat labelled diagrams."
  },
  {
    "level": "BOARD",
    "task_hi": "प्रमेय 9.1 की संपूर्ण उपपत्ति तथा Ex 9.3 Q2 व Q10 कॉपी में लिखें।",
    "task_en": "Write complete proofs of Theorem 9.1, Ex 9.3 Q2, and Ex 9.3 Q10."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "Ex 9.2 Q4 (अंदर बिंदु P) और Ex 9.3 Q5 (मध्य-बिंदु त्रिभुज DEF) सिद्ध करें।",
    "task_en": "Prove Ex 9.2 Q4 (interior point P) and Ex 9.3 Q5 (midpoint triangle DEF)."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र मानते हैं कि बराबर क्षेत्रफल वाले दो त्रिभुज हमेशा सर्वांगसम होते हैं।",
    "misconception_en": "Students assume two equal-area triangles must always be congruent.",
    "correction_hi": "एक ही आधार 6 cm व ऊँचाई 4 cm वाले समकोण और अधिककोण त्रिभुज बोर्ड पर दिखाएँ — क्षेत्रफल 12 cm² बराबर पर आकार अलग!",
    "correction_en": "Draw a right triangle and obtuse triangle with base 6 cm & height 4 cm — both have area 12 cm² yet different shapes!"
  },
  {
    "misconception_hi": "समांतर चतुर्भुज के क्षेत्रफल में तिरछी भुजा को ही ऊँचाई मान लेना।",
    "misconception_en": "Using the slanted side length as the height of a parallelogram.",
    "correction_hi": "स्पष्ट करें कि ऊँचाई हमेशा आधार पर 90° का लंब (शीर्षलंब) होती है, तिरछी भुजा नहीं।",
    "correction_en": "Emphasize that height must meet the base at 90°, never along the slanted edge."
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
    '10000028-0009-4000-8000-000000000001', 'bseb-9-math', 'bseb-9-math-ch9', 'प्रमेय 9.1 फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2024',
    'प्रमेय 9.1 और त्रिभुज–समांतर चतुर्भुज के अर्ध-क्षेत्रफल नियम को दोहराएँ।',
    'Recall Theorem 9.1 and the triangle–parallelogram half-area rule.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "एक ही आधार व एक ही समांतर रेखाओं के बीच स्थित (1) दो समांतर चतुर्भुजों तथा (2) एक त्रिभुज व समांतर चतुर्भुज के क्षेत्रफलों में क्या संबंध होता है?",
  "front_en": "What is the area relation between (1) two parallelograms and (2) a triangle and parallelogram on the same base & between same parallels?",
  "back_hi": "(1) दोनों समांतर चतुर्भुजों के क्षेत्रफल बराबर होते हैं। (2) त्रिभुज का क्षेत्रफल समांतर चतुर्भुज के क्षेत्रफल का ठीक आधा होता है (अनुपात 1 : 2)।",
  "back_en": "(1) Both parallelograms have equal area. (2) The triangle has exactly half the area of the parallelogram (ratio 1 : 2).",
  "pronunciation_hi": "स-मां-तर च-तुर्-भुज · अर्-ध-क्षे-त्र-फल नि-यम",
  "mnemonic_hi": "ट्रिक: समान आधार + समान ऊँचाई ⇒ समांतर चतुर्भुज = bh, त्रिभुज = (1/2)bh!",
  "mnemonic_en": "Tip: Same base & height ⇒ Parallelogram = bh, Triangle = (1/2)bh!",
  "formula_latex": "\\operatorname{ar}(\\triangle PBC) = \\frac{1}{2}\\operatorname{ar}(ABCD)"
}$json$::jsonb,
    true
  ),
  (
    '10000028-0009-4000-8000-000000000002', 'bseb-9-math', 'bseb-9-math-ch9', 'माध्यिका क्षेत्रफल फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2023',
    'त्रिभुज की माध्यिका और मध्य-बिंदु त्रिभुज के क्षेत्रफल गुण याद करें।',
    'Recall the area properties of a median and a midpoint triangle.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "त्रिभुज की माध्यिका क्षेत्रफल को कैसे बाँटती है? तीनों भुजाओं के मध्य-बिंदु मिलाने पर बने त्रिभुज का क्षेत्रफल कितना होता है?",
  "front_en": "How does a median split a triangle’s area? What fraction is the area of the midpoint triangle?",
  "back_hi": "माध्यिका त्रिभुज को दो बराबर क्षेत्रफलों (प्रत्येक 1/2) में बाँटती है। तीनों मध्य-बिंदुओं को मिलाने से बना मध्य-त्रिभुज मूल त्रिभुज के क्षेत्रफल का 1/4 होता है।",
  "back_en": "A median divides the triangle into 2 equal areas (1/2 each). Joining all 3 side midpoints yields a triangle of area 1/4 of the original.",
  "pronunciation_hi": "माध्-यि-का · मध्-य-बिं-दु त्रि-भुज",
  "mnemonic_hi": "याद रखें: 1 माध्यिका → 1/2 भाग; 3 मध्य-बिंदु → 4 बराबर त्रिभुज (प्रत्येक 1/4)!",
  "mnemonic_en": "Remember: 1 median → 1/2; 3 midpoints → 4 equal parts (each 1/4)!",
  "formula_latex": "\\operatorname{ar}(\\triangle ABD) = \\frac{1}{2}\\operatorname{ar}(\\triangle ABC), \\quad \\operatorname{ar}(\\triangle DEF) = \\frac{1}{4}\\operatorname{ar}(\\triangle ABC)"
}$json$::jsonb,
    true
  ),
  (
    '10000028-0009-4000-8000-000000000003', 'bseb-9-math', 'bseb-9-math-ch9', 'क्षेत्रफल सूत्र मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2024',
    'ज्यामितीय आकृति / गुण (स्तंभ A) को उसके सही क्षेत्रफल सूत्र (स्तंभ B) से मिलाएँ:',
    'Match each geometric figure or property (Column A) with its exact area formula (Column B):',
    NULL, NULL,
    'समांतर चतुर्भुज, समचतुर्भुज, समलंब और माध्यिका के मानक सूत्र याद करें।', 'Recall standard area formulas for parallelogram, rhombus, trapezium, and median.',
    'समांतर चतुर्भुज = b×h; समचतुर्भुज = (1/2)d₁d₂; समलंब = (1/2)(a+b)h; माध्यिका से बना भाग = (1/2)ar(△ABC)।', 'Parallelogram = bh; Rhombus = (1/2)d₁d₂; Trapezium = (1/2)(a+b)h; Median split = (1/2)ar(△ABC).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "प्रत्येक आकृति को उसके सही क्षेत्रफल सूत्र से जोड़ें",
  "instruction_en": "Match each figure with its exact area expression",
  "pairs": [
    {
      "id": "m9-9-mp1",
      "left_hi": "समांतर चतुर्भुज का क्षेत्रफल",
      "left_en": "Area of a parallelogram",
      "right_hi": "आधार × संगत शीर्षलंब (b × h)",
      "right_en": "Base × corresponding altitude (b × h)"
    },
    {
      "id": "m9-9-mp2",
      "left_hi": "समचतुर्भुज का क्षेत्रफल",
      "left_en": "Area of a rhombus",
      "right_hi": "(1/2) × विकर्ण₁ × विकर्ण₂",
      "right_en": "(1/2) × diagonal₁ × diagonal₂"
    },
    {
      "id": "m9-9-mp3",
      "left_hi": "समलंब चतुर्भुज का क्षेत्रफल",
      "left_en": "Area of a trapezium",
      "right_hi": "(1/2) × (समांतर भुजाओं का योग) × ऊँचाई",
      "right_en": "(1/2) × (sum of parallel sides) × height"
    },
    {
      "id": "m9-9-mp4",
      "left_hi": "माध्यिका AD से बना △ABD",
      "left_en": "△ABD formed by median AD",
      "right_hi": "(1/2) × ar(△ABC)",
      "right_en": "(1/2) × ar(△ABC)"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000028-0009-4000-8000-000000000004', 'bseb-9-math', 'bseb-9-math-ch9', 'आधार-ऊँचाई चित्र नामांकन लैब', 'PRACTICE', 'DIAGRAM_LABEL', 'FOUNDATION', 'BSEB 2024',
    'समांतर चतुर्भुज ABCD और त्रिभुज PBC के चित्र में (1), (2) और (3) को सही नाम से पहचानें:',
    'Identify parts (1), (2), and (3) in the parallelogram ABCD and triangle PBC figure:',
    NULL, NULL,
    'नीचे की साझा भुजा उभयनिष्ठ आधार, 90° वाली खड़ी रेखा शीर्षलंब और अंदर बना त्रिभुज आधा क्षेत्रफल है।', 'Shared bottom edge is common base, 90° vertical segment is altitude, and inscribed triangle has half the area.',
    '(1) उभयनिष्ठ आधार BC, (2) संगत शीर्षलंब h, (3) अर्ध-क्षेत्रफल त्रिभुज △PBC।', '(1) Common base BC, (2) Corresponding altitude h, (3) Half-area triangle △PBC.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "DIAGRAM_LABEL",
  "instruction_hi": "चित्र के चिह्नित भागों (1), (2) और (3) के सटीक नाम चुनें",
  "instruction_en": "Select the exact names for marked parts (1), (2), and (3)",
  "diagram": {
    "type": "SVG_DIAGRAM",
    "title_hi": "समांतर चतुर्भुज ABCD एवं त्रिभुज PBC के अंग पहचानें",
    "title_en": "Identify Parts of Parallelogram ABCD & Triangle PBC",
    "caption_hi": "दोनों आकृतियाँ BC पर और समांतर रेखाओं AD || BC के बीच हैं।",
    "caption_en": "Both figures share BC and lie between AD || BC.",
    "viewBox": "0 0 560 240",
    "elements": [
      {
        "kind": "polygon",
        "points": "100,195 400,195 460,55 160,55",
        "fill": "#DBEAFE",
        "stroke": "#1E3A8A",
        "strokeWidth": 2.5
      },
      {
        "kind": "polygon",
        "points": "100,195 400,195 290,55",
        "fill": "#FEF3C7",
        "stroke": "#B45309",
        "strokeWidth": 2.5
      },
      {
        "kind": "line",
        "x1": 290,
        "y1": 55,
        "x2": 290,
        "y2": 195,
        "stroke": "#DC2626",
        "strokeWidth": 2,
        "dashed": true
      },
      {
        "kind": "rect",
        "x": 290,
        "y": 181,
        "width": 14,
        "height": 14,
        "fill": "none",
        "stroke": "#DC2626",
        "strokeWidth": 1.8
      },
      {
        "kind": "label",
        "x": 154,
        "y": 44,
        "text_hi": "A",
        "text_en": "A",
        "fill": "#1E3A8A",
        "fontSize": 13,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "label",
        "x": 290,
        "y": 44,
        "text_hi": "P",
        "text_en": "P",
        "fill": "#B45309",
        "fontSize": 13,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "label",
        "x": 466,
        "y": 44,
        "text_hi": "D",
        "text_en": "D",
        "fill": "#1E3A8A",
        "fontSize": 13,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "label",
        "x": 92,
        "y": 215,
        "text_hi": "B",
        "text_en": "B",
        "fill": "#1E3A8A",
        "fontSize": 13,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "label",
        "x": 408,
        "y": 215,
        "text_hi": "C",
        "text_en": "C",
        "fill": "#1E3A8A",
        "fontSize": 13,
        "anchor": "middle",
        "bold": true
      }
    ]
  },
  "hotspots": [
    {
      "id": "m9-9-h1",
      "x": 250,
      "y": 195,
      "label_code": "1",
      "answer_hi": "उभयनिष्ठ आधार BC",
      "answer_en": "Common Base BC",
      "options_hi": [
        "उभयनिष्ठ आधार BC",
        "संगत शीर्षलंब h",
        "विकर्ण AC"
      ],
      "options_en": [
        "Common Base BC",
        "Corresponding Altitude h",
        "Diagonal AC"
      ]
    },
    {
      "id": "m9-9-h2",
      "x": 290,
      "y": 125,
      "label_code": "2",
      "answer_hi": "संगत शीर्षलंब (ऊँचाई h)",
      "answer_en": "Corresponding Altitude (Height h)",
      "options_hi": [
        "उभयनिष्ठ आधार BC",
        "संगत शीर्षलंब (ऊँचाई h)",
        "तिर्यक भुजा AB"
      ],
      "options_en": [
        "Common Base BC",
        "Corresponding Altitude (Height h)",
        "Slanted Side AB"
      ]
    },
    {
      "id": "m9-9-h3",
      "x": 220,
      "y": 145,
      "label_code": "3",
      "answer_hi": "अर्ध-क्षेत्रफल त्रिभुज (△PBC)",
      "answer_en": "Half-Area Triangle (△PBC)",
      "options_hi": [
        "अर्ध-क्षेत्रफल त्रिभुज (△PBC)",
        "पूर्ण समांतर चतुर्भुज",
        "समलंब चतुर्भुज"
      ],
      "options_en": [
        "Half-Area Triangle (△PBC)",
        "Full Parallelogram",
        "Trapezium"
      ]
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000028-0009-4000-8000-000000000005', 'bseb-9-math', 'bseb-9-math-ch9', 'माध्यिका नियम वाक्य निर्माण', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB 2023',
    'त्रिभुज की माध्यिका के क्षेत्रफल नियम को सही क्रम में व्यवस्थित करें:',
    'Arrange the median area-bisection property in exact order:',
    NULL, NULL,
    '"त्रिभुज की" से आरंभ करें और "बाँटती है" पर समाप्त करें।', 'Start with "त्रिभुज की" and conclude with "बाँटती है".',
    'सही कथन: "त्रिभुज की माध्यिका उसे बराबर क्षेत्रफल वाले दो त्रिभुजों में बाँटती है"।', 'Exact rule: "त्रिभुज की माध्यिका उसे बराबर क्षेत्रफल वाले दो त्रिभुजों में बाँटती है".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "माध्यिका का समान-क्षेत्रफल विभाजन नियम बनाएँ",
  "prompt_en": "Construct the median equal-area division theorem",
  "grammar_formula": "विषय (त्रिभुज की माध्यिका) + कर्म (बराबर क्षेत्रफल वाले दो त्रिभुजों में) + क्रिया",
  "tokens": [
    "त्रिभुज",
    "की",
    "माध्यिका",
    "उसे",
    "बराबर",
    "क्षेत्रफल",
    "वाले",
    "दो",
    "त्रिभुजों",
    "में",
    "बाँटती",
    "है"
  ],
  "distractors": [
    "असमान",
    "तीन"
  ],
  "correct_sentence": "त्रिभुज की माध्यिका उसे बराबर क्षेत्रफल वाले दो त्रिभुजों में बाँटती है",
  "pronunciation_hi": "त्रि-भुज की माध्-यि-का उ-से ब-रा-बर क्षे-त्र-फल वा-ले दो त्रि-भु-जों में बाँ-ट-ती है"
}$json$::jsonb,
    true
  ),
  (
    '10000028-0009-4000-8000-000000000006', 'bseb-9-math', 'bseb-9-math-ch9', 'समांतर चतुर्भुज ऊँचाई जाँच लैब', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2025',
    'समांतर चतुर्भुज ABCD में AB = 16 cm, AE ⊥ DC = 8 cm और CF ⊥ AD = 10 cm दिया है। चार छात्रों ने AD निकाला। 100% सही विधि चुनें:',
    'In parallelogram ABCD, AB = 16 cm, AE ⊥ DC = 8 cm, and CF ⊥ AD = 10 cm. Four students solved for AD. Pick the 100% correct solution:',
    NULL, NULL,
    'एक ही समांतर चतुर्भुज का क्षेत्रफल दोनों भुजा-शीर्षलंब युग्मों से बराबर होता है।', 'Area of the same parallelogram is identical from both base–altitude pairs.',
    'CD × AE = AD × CF ⇒ 16 × 8 = AD × 10 ⇒ AD = 128 / 10 = 12.8 cm।', 'CD × AE = AD × CF ⇒ 16 × 8 = AD × 10 ⇒ AD = 128 / 10 = 12.8 cm.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "कक्षा 9 जाँच लैब: समांतर चतुर्भुज की अज्ञात भुजा AD",
  "scene_title_en": "Class 9 Audit Lab: Unknown Side AD of a Parallelogram",
  "prompt_hi": "किस छात्र ने क्षेत्रफल समीकरण सही लगाकर AD निकाला?",
  "prompt_en": "Which student applied the area equation accurately to find AD?",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "Sigma",
      "label_hi": "दोनों ओर से क्षेत्रफल बराबर रखा: 16 × 8 = AD × 10 ⇒ AD = 128/10 = 12.8 cm।",
      "label_en": "Equated both area pairs: 16 × 8 = AD × 10 ⇒ AD = 128/10 = 12.8 cm."
    },
    {
      "id": "c2",
      "icon": "PenTool",
      "label_hi": "आधा सूत्र लगाकर (1/2) × 16 × 8 = AD × 10 ⇒ AD = 6.4 cm निकाला।",
      "label_en": "Used half formula (1/2) × 16 × 8 = AD × 10 ⇒ AD = 6.4 cm."
    },
    {
      "id": "c3",
      "icon": "FileText",
      "label_hi": "AD = (16 × 10) / 8 = 20 cm उलटे अनुपात से निकाल दिया।",
      "label_en": "Swapped altitudes to get AD = (16 × 10) / 8 = 20 cm."
    },
    {
      "id": "c4",
      "icon": "List",
      "label_hi": "AD + 10 = 16 + 8 मानकर AD = 14 cm लिख दिया।",
      "label_en": "Equated sums AD + 10 = 16 + 8 to write AD = 14 cm."
    }
  ],
  "correct_choice_id": "c1"
}$json$::jsonb,
    true
  ),
  (
    '10000028-0009-4000-8000-000000000007', 'bseb-9-math', 'bseb-9-math-ch9', 'त्रिभुज व समांतर चतुर्भुज अनुपात', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'एक ही आधार और एक ही समांतर रेखाओं के बीच स्थित एक त्रिभुज और एक समांतर चतुर्भुज के क्षेत्रफलों का अनुपात होता है:',
    'The ratio of the area of a triangle to that of a parallelogram on the same base and between the same parallels is:',
    $json$[{"key":"A","text_hi":"$1 : 2$","text_en":"$1 : 2$"},{"key":"B","text_hi":"$2 : 1$","text_en":"$2 : 1$"},{"key":"C","text_hi":"$1 : 1$","text_en":"$1 : 1$"},{"key":"D","text_hi":"$1 : 4$","text_en":"$1 : 4$"}]$json$::jsonb, 'A',
    'त्रिभुज का क्षेत्रफल समांतर चतुर्भुज का आधा होता है।', 'Triangle area is half the parallelogram area.',
    '$\operatorname{ar}(\triangle) = \frac{1}{2}\operatorname{ar}(\text{Parallelogram}) \implies$ अनुपात $= 1 : 2$।', '$\operatorname{ar}(\triangle) : \operatorname{ar}(\text{Parallelogram}) = 1 : 2$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000028-0009-4000-8000-000000000008', 'bseb-9-math', 'bseb-9-math-ch9', 'समांतर चतुर्भुज का क्षेत्रफल', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    'एक समांतर चतुर्भुज का आधार $15\text{ cm}$ और संगत शीर्षलंब $8\text{ cm}$ है। इसका क्षेत्रफल क्या होगा?',
    'A parallelogram has base $15\text{ cm}$ and corresponding altitude $8\text{ cm}$. Its area is:',
    $json$[{"key":"A","text_hi":"$60\\text{ cm}^2$","text_en":"$60\\text{ cm}^2$"},{"key":"B","text_hi":"$120\\text{ cm}^2$","text_en":"$120\\text{ cm}^2$"},{"key":"C","text_hi":"$46\\text{ cm}^2$","text_en":"$46\\text{ cm}^2$"},{"key":"D","text_hi":"$240\\text{ cm}^2$","text_en":"$240\\text{ cm}^2$"}]$json$::jsonb, 'B',
    'आधार $\times$ संगत शीर्षलंब गुणा करें।', 'Multiply base by corresponding altitude.',
    'क्षेत्रफल $= 15 \times 8 = 120\text{ cm}^2$।', 'Area $= 15 \times 8 = 120\text{ cm}^2$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000028-0009-4000-8000-000000000009', 'bseb-9-math', 'bseb-9-math-ch9', 'माध्यिका द्वारा क्षेत्रफल विभाजन', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    '$\triangle ABC$ की माध्यिका $AD$ है। यदि $\operatorname{ar}(\triangle ABC) = 44\text{ cm}^2$, तो $\operatorname{ar}(\triangle ABD)$ कितना होगा?',
    '$AD$ is a median of $\triangle ABC$. If $\operatorname{ar}(\triangle ABC) = 44\text{ cm}^2$, then $\operatorname{ar}(\triangle ABD)$ equals:',
    $json$[{"key":"A","text_hi":"$11\\text{ cm}^2$","text_en":"$11\\text{ cm}^2$"},{"key":"B","text_hi":"$88\\text{ cm}^2$","text_en":"$88\\text{ cm}^2$"},{"key":"C","text_hi":"$22\\text{ cm}^2$","text_en":"$22\\text{ cm}^2$"},{"key":"D","text_hi":"$44\\text{ cm}^2$","text_en":"$44\\text{ cm}^2$"}]$json$::jsonb, 'C',
    'माध्यिका त्रिभुज के क्षेत्रफल को ठीक दो बराबर भागों में बाँटती है।', 'A median splits the triangle’s area into two equal halves.',
    '$\operatorname{ar}(\triangle ABD) = \frac{1}{2} \times 44 = 22\text{ cm}^2$।', '$\operatorname{ar}(\triangle ABD) = \frac{1}{2} \times 44 = 22\text{ cm}^2$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000028-0009-4000-8000-000000000010', 'bseb-9-math', 'bseb-9-math-ch9', 'समचतुर्भुज का क्षेत्रफल', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2022',
    'यदि एक समचतुर्भुज के विकर्ण $10\text{ cm}$ और $14\text{ cm}$ हैं, तो उसका क्षेत्रफल होगा:',
    'If the diagonals of a rhombus are $10\text{ cm}$ and $14\text{ cm}$, its area is:',
    $json$[{"key":"A","text_hi":"$140\\text{ cm}^2$","text_en":"$140\\text{ cm}^2$"},{"key":"B","text_hi":"$48\\text{ cm}^2$","text_en":"$48\\text{ cm}^2$"},{"key":"C","text_hi":"$35\\text{ cm}^2$","text_en":"$35\\text{ cm}^2$"},{"key":"D","text_hi":"$70\\text{ cm}^2$","text_en":"$70\\text{ cm}^2$"}]$json$::jsonb, 'D',
    'सूत्र $\frac{1}{2} d_1 d_2$ लगाएँ।', 'Use $\frac{1}{2} d_1 d_2$.',
    'क्षेत्रफल $= \frac{1}{2} \times 10 \times 14 = 70\text{ cm}^2$।', 'Area $= \frac{1}{2} \times 10 \times 14 = 70\text{ cm}^2$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000028-0009-4000-8000-000000000011', 'bseb-9-math', 'bseb-9-math-ch9', 'मध्य-बिंदु त्रिभुज का क्षेत्रफल', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2023',
    '$\triangle ABC$ की भुजाओं के मध्य-बिंदु $D, E, F$ हैं। यदि $\operatorname{ar}(\triangle ABC) = 60\text{ cm}^2$, तो $\operatorname{ar}(\triangle DEF)$ होगा:',
    '$D, E, F$ are midpoints of sides of $\triangle ABC$. If $\operatorname{ar}(\triangle ABC) = 60\text{ cm}^2$, then $\operatorname{ar}(\triangle DEF)$ is:',
    $json$[{"key":"A","text_hi":"$15\\text{ cm}^2$","text_en":"$15\\text{ cm}^2$"},{"key":"B","text_hi":"$30\\text{ cm}^2$","text_en":"$30\\text{ cm}^2$"},{"key":"C","text_hi":"$20\\text{ cm}^2$","text_en":"$20\\text{ cm}^2$"},{"key":"D","text_hi":"$12\\text{ cm}^2$","text_en":"$12\\text{ cm}^2$"}]$json$::jsonb, 'A',
    'मध्य-बिंदुओं से त्रिभुज $4$ बराबर त्रिभुजों में बँट जाता है।', 'Midpoints divide the triangle into $4$ equal-area triangles.',
    '$\operatorname{ar}(\triangle DEF) = \frac{1}{4} \times 60 = 15\text{ cm}^2$।', '$\operatorname{ar}(\triangle DEF) = \frac{1}{4} \times 60 = 15\text{ cm}^2$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000028-0009-4000-8000-000000000012', 'bseb-9-math', 'bseb-9-math-ch9', 'समलंब का क्षेत्रफल', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2021',
    'एक समलंब चतुर्भुज की समांतर भुजाएँ $12\text{ cm}$ और $18\text{ cm}$ हैं तथा उनके बीच की दूरी $6\text{ cm}$ है। समलंब का क्षेत्रफल क्या होगा?',
    'The parallel sides of a trapezium are $12\text{ cm}$ and $18\text{ cm}$ with distance $6\text{ cm}$ between them. Find its area:',
    $json$[{"key":"A","text_hi":"$180\\text{ cm}^2$","text_en":"$180\\text{ cm}^2$"},{"key":"B","text_hi":"$90\\text{ cm}^2$","text_en":"$90\\text{ cm}^2$"},{"key":"C","text_hi":"$72\\text{ cm}^2$","text_en":"$72\\text{ cm}^2$"},{"key":"D","text_hi":"$108\\text{ cm}^2$","text_en":"$108\\text{ cm}^2$"}]$json$::jsonb, 'B',
    'सूत्र $\frac{1}{2}(a + b) \times h$ लगाएँ।', 'Apply $\frac{1}{2}(a + b) \times h$.',
    'क्षेत्रफल $= \frac{1}{2}(12 + 18) \times 6 = \frac{1}{2} \times 30 \times 6 = 90\text{ cm}^2$।', 'Area $= \frac{1}{2}(30)(6) = 90\text{ cm}^2$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000028-0009-4000-8000-000000000013', 'bseb-9-math', 'bseb-9-math-ch9', 'माध्यिका का मध्य-बिंदु (Ex 9.3 Q2)', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2024',
    '$\triangle ABC$ में $E$, माध्यिका $AD$ का मध्य-बिंदु है। यदि $\operatorname{ar}(\triangle BED) = 9\text{ cm}^2$, तो $\operatorname{ar}(\triangle ABC)$ होगा:',
    'In $\triangle ABC$, $E$ is the midpoint of median $AD$. If $\operatorname{ar}(\triangle BED) = 9\text{ cm}^2$, then $\operatorname{ar}(\triangle ABC)$ equals:',
    $json$[{"key":"A","text_hi":"$18\\text{ cm}^2$","text_en":"$18\\text{ cm}^2$"},{"key":"B","text_hi":"$27\\text{ cm}^2$","text_en":"$27\\text{ cm}^2$"},{"key":"C","text_hi":"$36\\text{ cm}^2$","text_en":"$36\\text{ cm}^2$"},{"key":"D","text_hi":"$45\\text{ cm}^2$","text_en":"$45\\text{ cm}^2$"}]$json$::jsonb, 'C',
    '$\operatorname{ar}(\triangle BED) = \frac{1}{4}\operatorname{ar}(\triangle ABC)$ होता है।', 'Recall $\operatorname{ar}(\triangle BED) = \frac{1}{4}\operatorname{ar}(\triangle ABC)$.',
    '$\operatorname{ar}(\triangle ABC) = 4 \times 9 = 36\text{ cm}^2$।', '$\operatorname{ar}(\triangle ABC) = 4 \times 9 = 36\text{ cm}^2$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000028-0009-4000-8000-000000000014', 'bseb-9-math', 'bseb-9-math-ch9', 'समांतर चतुर्भुज मध्य-बिंदु चतुर्भुज', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2025',
    'यदि समांतर चतुर्भुज $ABCD$ की भुजाओं के मध्य-बिंदु $E, F, G, H$ हैं और $\operatorname{ar}(EFGH) = 26\text{ cm}^2$, तो $\operatorname{ar}(ABCD)$ कितना होगा?',
    'If $E, F, G, H$ are midpoints of sides of parallelogram $ABCD$ and $\operatorname{ar}(EFGH) = 26\text{ cm}^2$, find $\operatorname{ar}(ABCD)$:',
    $json$[{"key":"A","text_hi":"$13\\text{ cm}^2$","text_en":"$13\\text{ cm}^2$"},{"key":"B","text_hi":"$39\\text{ cm}^2$","text_en":"$39\\text{ cm}^2$"},{"key":"C","text_hi":"$78\\text{ cm}^2$","text_en":"$78\\text{ cm}^2$"},{"key":"D","text_hi":"$52\\text{ cm}^2$","text_en":"$52\\text{ cm}^2$"}]$json$::jsonb, 'D',
    'Ex 9.2 Q2 के अनुसार $\operatorname{ar}(EFGH) = \frac{1}{2}\operatorname{ar}(ABCD)$।', 'By Ex 9.2 Q2, $\operatorname{ar}(EFGH) = \frac{1}{2}\operatorname{ar}(ABCD)$.',
    '$\operatorname{ar}(ABCD) = 2 \times 26 = 52\text{ cm}^2$।', '$\operatorname{ar}(ABCD) = 2 \times 26 = 52\text{ cm}^2$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000028-0009-4000-8000-000000000015', 'bseb-9-math', 'bseb-9-math-ch9', 'Exam Pool: समांतर चतुर्भुज के विकर्णों के 4 त्रिभुज', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2024',
    'समांतर चतुर्भुज $ABCD$ के विकर्ण $AC$ और $BD$ बिंदु $O$ पर प्रतिच्छेद करते हैं। यदि $\operatorname{ar}(ABCD) = 64\text{ cm}^2$, तो $\operatorname{ar}(\triangle AOB)$ होगा:',
    'Diagonals $AC$ and $BD$ of parallelogram $ABCD$ intersect at $O$. If $\operatorname{ar}(ABCD) = 64\text{ cm}^2$, find $\operatorname{ar}(\triangle AOB)$:',
    $json$[{"key":"A","text_hi":"$16\\text{ cm}^2$","text_en":"$16\\text{ cm}^2$"},{"key":"B","text_hi":"$32\\text{ cm}^2$","text_en":"$32\\text{ cm}^2$"},{"key":"C","text_hi":"$8\\text{ cm}^2$","text_en":"$8\\text{ cm}^2$"},{"key":"D","text_hi":"$24\\text{ cm}^2$","text_en":"$24\\text{ cm}^2$"}]$json$::jsonb, 'A',
    'दोनों विकर्ण समांतर चतुर्भुज को $4$ बराबर क्षेत्रफल के त्रिभुजों में बाँटते हैं।', 'Both diagonals divide a parallelogram into $4$ equal-area triangles.',
    '$\operatorname{ar}(\triangle AOB) = \frac{64}{4} = 16\text{ cm}^2$।', '$\operatorname{ar}(\triangle AOB) = \frac{64}{4} = 16\text{ cm}^2$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000028-0009-4000-8000-000000000016', 'bseb-9-math', 'bseb-9-math-ch9', 'Exam Pool: समान आधार पर दो समांतर चतुर्भुज', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2023',
    'दो समांतर चतुर्भुज एक ही आधार और एक ही समांतर रेखाओं के बीच स्थित हैं। उनके क्षेत्रफलों का अनुपात क्या होगा?',
    'Two parallelograms are on the same base and between the same parallels. The ratio of their areas is:',
    $json$[{"key":"A","text_hi":"$1 : 2$","text_en":"$1 : 2$"},{"key":"B","text_hi":"$1 : 1$","text_en":"$1 : 1$"},{"key":"C","text_hi":"$2 : 1$","text_en":"$2 : 1$"},{"key":"D","text_hi":"$1 : 4$","text_en":"$1 : 4$"}]$json$::jsonb, 'B',
    'प्रमेय 9.1 के अनुसार दोनों क्षेत्रफल बराबर होते हैं।', 'By Theorem 9.1, both parallelograms have equal areas.',
    'बराबर क्षेत्रफल होने के कारण अनुपात $1 : 1$ होता है।', 'Equal areas yield a ratio of $1 : 1$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000028-0009-4000-8000-000000000017', 'bseb-9-math', 'bseb-9-math-ch9', 'Exam Pool: समलंब के विकर्ण क्षेत्रफल', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2025',
    'समलंब $ABCD$ ($AB \parallel DC$) के विकर्ण $O$ पर मिलते हैं। यदि $\operatorname{ar}(\triangle ABD) = 30\text{ cm}^2$ और $\operatorname{ar}(\triangle AOB) = 11\text{ cm}^2$, तो $\operatorname{ar}(\triangle BOC)$ है:',
    'Diagonals of trapezium $ABCD$ ($AB \parallel DC$) meet at $O$. If $\operatorname{ar}(\triangle ABD) = 30\text{ cm}^2$ and $\operatorname{ar}(\triangle AOB) = 11\text{ cm}^2$, find $\operatorname{ar}(\triangle BOC)$:',
    $json$[{"key":"A","text_hi":"$41\\text{ cm}^2$","text_en":"$41\\text{ cm}^2$"},{"key":"B","text_hi":"$15\\text{ cm}^2$","text_en":"$15\\text{ cm}^2$"},{"key":"C","text_hi":"$19\\text{ cm}^2$","text_en":"$19\\text{ cm}^2$"},{"key":"D","text_hi":"$22\\text{ cm}^2$","text_en":"$22\\text{ cm}^2$"}]$json$::jsonb, 'C',
    '$\operatorname{ar}(\triangle ABC) = \operatorname{ar}(\triangle ABD) = 30\text{ cm}^2$ से $\operatorname{ar}(\triangle AOB)$ घटाएँ।', 'Subtract $\operatorname{ar}(\triangle AOB)$ from $\operatorname{ar}(\triangle ABC) = \operatorname{ar}(\triangle ABD)$.',
    '$\operatorname{ar}(\triangle BOC) = 30 - 11 = 19\text{ cm}^2$।', '$\operatorname{ar}(\triangle BOC) = 30 - 11 = 19\text{ cm}^2$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000028-0009-4000-8000-000000000018', 'bseb-9-math', 'bseb-9-math-ch9', 'Exam Pool: समांतर चतुर्भुज के अंदर बिंदु P', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2022',
    'समांतर चतुर्भुज $ABCD$ के अभ्यंतर में कोई बिंदु $P$ है। यदि $\operatorname{ar}(\triangle APB) = 17\text{ cm}^2$ और $\operatorname{ar}(\triangle PCD) = 23\text{ cm}^2$, तो $\operatorname{ar}(ABCD)$ है:',
    '$P$ is a point inside parallelogram $ABCD$. If $\operatorname{ar}(\triangle APB) = 17\text{ cm}^2$ and $\operatorname{ar}(\triangle PCD) = 23\text{ cm}^2$, then $\operatorname{ar}(ABCD)$ is:',
    $json$[{"key":"A","text_hi":"$40\\text{ cm}^2$","text_en":"$40\\text{ cm}^2$"},{"key":"B","text_hi":"$60\\text{ cm}^2$","text_en":"$60\\text{ cm}^2$"},{"key":"C","text_hi":"$70\\text{ cm}^2$","text_en":"$70\\text{ cm}^2$"},{"key":"D","text_hi":"$80\\text{ cm}^2$","text_en":"$80\\text{ cm}^2$"}]$json$::jsonb, 'D',
    '$\operatorname{ar}(\triangle APB) + \operatorname{ar}(\triangle PCD) = \frac{1}{2}\operatorname{ar}(ABCD)$।', 'Sum of opposite interior triangles equals half the parallelogram.',
    '$\frac{1}{2}\operatorname{ar}(ABCD) = 17 + 23 = 40 \implies \operatorname{ar}(ABCD) = 80\text{ cm}^2$।', '$\operatorname{ar}(ABCD) = 2(17 + 23) = 80\text{ cm}^2$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000028-0009-4000-8000-000000000019', 'bseb-9-math', 'bseb-9-math-ch9', 'लघु उत्तरीय (2 अंक): समांतर चतुर्भुज भुजा AD (Ex 9.2 Q1)', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2024',
    'समांतर चतुर्भुज $ABCD$ में $AE \perp DC$ और $CF \perp AD$ है। यदि $AB = 16\text{ cm}$, $AE = 8\text{ cm}$ और $CF = 10\text{ cm}$ है, तो $AD$ का मान ज्ञात कीजिए।',
    'In parallelogram $ABCD$, $AE \perp DC$ and $CF \perp AD$. If $AB = 16\text{ cm}$, $AE = 8\text{ cm}$, and $CF = 10\text{ cm}$, find $AD$.',
    NULL, NULL,
    'दोनों आधार-ऊँचाई युग्मों से क्षेत्रफल बराबर रखें: $DC \times AE = AD \times CF$।', 'Equate area from both pairs: $DC \times AE = AD \times CF$.',
    NULL, NULL,
    '1. **समांतर चतुर्भुज का क्षेत्रफल (आधार $DC$ से):** चूँकि सम्मुख भुजाएँ बराबर हैं, $DC = AB = 16\text{ cm}$।
   $$\operatorname{ar}(ABCD) = DC \times AE = 16 \times 8 = 128\text{ cm}^2$$
2. **आधार $AD$ से क्षेत्रफल बराबर रखने पर:**
   $$AD \times CF = 128 \implies AD \times 10 = 128 \implies AD = \frac{128}{10} = \mathbf{12.8\text{ cm}}$$', '1. **Area using base $DC$:** Since $DC = AB = 16\text{ cm}$, $\operatorname{ar}(ABCD) = 16 \times 8 = 128\text{ cm}^2$.
2. **Equating with base $AD$:** $AD \times 10 = 128 \implies AD = \mathbf{12.8\text{ cm}}$.',
    $json$[{"cue_hi":"DC = AB = 16 cm; क्षेत्रफल = 16 × 8 = 128 cm²","cue_en":"DC = AB = 16 cm; Area = 128 cm²"},{"cue_hi":"AD = 128 / 10 = 12.8 cm","cue_en":"AD = 128 / 10 = 12.8 cm"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"DC = AB = 16 cm लिखकर ar(ABCD) = 128 cm² ज्ञात करना","criterion_en":"Stating DC = AB = 16 cm and finding area = 128 cm²"},{"step_no":2,"marks":1,"criterion_hi":"AD × CF = 128 से AD = 12.8 cm सटीक मात्रक सहित निकालना","criterion_en":"Solving AD × 10 = 128 to obtain AD = 12.8 cm with unit"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000028-0009-4000-8000-000000000020', 'bseb-9-math', 'bseb-9-math-ch9', 'दीर्घ उत्तरीय (5 अंक): प्रमेय 9.1 की उपपत्ति', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2025',
    'सिद्ध कीजिए कि एक ही आधार और एक ही समांतर रेखाओं के बीच स्थित समांतर चतुर्भुज क्षेत्रफल में बराबर होते हैं (प्रमेय 9.1)।',
    'Prove that parallelograms on the same base and between the same parallels are equal in area (Theorem 9.1).',
    NULL, NULL,
    'दो किनारों के त्रिभुजों $\triangle ADE$ और $\triangle BCF$ को AAS नियम से सर्वांगसम सिद्ध करें और बीच का उभयनिष्ठ चतुर्भुज $EDCB$ जोड़ दें।', 'Prove end triangles $\triangle ADE$ and $\triangle BCF$ congruent by AAS, then add the common region $EDCB$ to both sides.',
    NULL, NULL,
    '1. **दिया है:** दो समांतर चतुर्भुज $ABCD$ और $EFCD$ एक ही आधार $DC$ तथा एक ही समांतर रेखाओं $AF \parallel DC$ के बीच स्थित हैं।
2. **सिद्ध करना है:** $\operatorname{ar}(ABCD) = \operatorname{ar}(EFCD)$।
3. **उपपत्ति ($\triangle ADE$ तथा $\triangle BCF$ की सर्वांगसमता):**
   - $\angle DAE = \angle CBF$ (संगत कोण, चूँकि $AD \parallel BC$ तथा तिर्यक रेखा $AF$ है)
   - $\angle AED = \angle BFC$ (संगत कोण, चूँकि $ED \parallel FC$ तथा तिर्यक रेखा $AF$ है)
   - $AD = BC$ (समांतर चतुर्भुज $ABCD$ की सम्मुख भुजाएँ)
   अतः **AAS सर्वांगसमता नियम** से $\triangle ADE \cong \triangle BCF$।
   इसलिए $\operatorname{ar}(\triangle ADE) = \operatorname{ar}(\triangle BCF)$ (सर्वांगसम आकृतियों के क्षेत्रफल बराबर होते हैं)।
4. **अंतिम निष्कर्ष:** दोनों पक्षों में उभयनिष्ठ क्षेत्र $\operatorname{ar}(EDCB)$ जोड़ने पर:
   $$\operatorname{ar}(\triangle ADE) + \operatorname{ar}(EDCB) = \operatorname{ar}(\triangle BCF) + \operatorname{ar}(EDCB)$$
   $$\implies \operatorname{ar}(ABCD) = \operatorname{ar}(EFCD)$$ (इति सिद्धम्)', '1. **Given:** Parallelograms $ABCD$ and $EFCD$ share base $DC$ and lie between parallels $AF \parallel DC$.
2. **To Prove:** $\operatorname{ar}(ABCD) = \operatorname{ar}(EFCD)$.
3. **Congruence of $\triangle ADE$ and $\triangle BCF$:** $\angle DAE = \angle CBF$ (corresponding angles, $AD \parallel BC$), $\angle AED = \angle BFC$ ($ED \parallel FC$), and $AD = BC$ (opposite sides of parallelogram). Hence by **AAS**, $\triangle ADE \cong \triangle BCF \implies \operatorname{ar}(\triangle ADE) = \operatorname{ar}(\triangle BCF)$.
4. **Conclusion:** Adding $\operatorname{ar}(EDCB)$ to both sides gives $\operatorname{ar}(ABCD) = \operatorname{ar}(EFCD)$ (Hence Proved).',
    $json$[{"cue_hi":"दिया है: ABCD व EFCD एक ही आधार DC और AF || DC के बीच","cue_en":"Given: ABCD & EFCD on base DC between AF || DC"},{"cue_hi":"दो संगत कोण + AD = BC ⇒ △ADE ≅ △BCF (AAS)","cue_en":"Two corresponding angles + AD = BC ⇒ AAS congruence"},{"cue_hi":"दोनों ओर उभयनिष्ठ ar(EDCB) जोड़ने पर ar(ABCD) = ar(EFCD)","cue_en":"Add common ar(EDCB) to both sides ⇒ equal areas"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"स्वच्छ नामांकित चित्र, दिया है तथा सिद्ध करना है लिखना","criterion_en":"Neat labelled diagram with Given and To Prove"},{"step_no":2,"marks":1.5,"criterion_hi":"△ADE व △BCF में संगत कोणों और सम्मुख भुजा की समानता कारण सहित लिखना","criterion_en":"Establishing equal corresponding angles and opposite sides with reasons"},{"step_no":3,"marks":1.5,"criterion_hi":"AAS सर्वांगसमता से ar(△ADE) = ar(△BCF) सिद्ध करना","criterion_en":"Proving AAS congruence and equal triangle areas"},{"step_no":4,"marks":1,"criterion_hi":"दोनों ओर ar(EDCB) जोड़कर ar(ABCD) = ar(EFCD) निष्कर्ष निकालना","criterion_en":"Adding common ar(EDCB) to conclude ar(ABCD) = ar(EFCD)"}]$json$::jsonb,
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
-- CHAPTER 10: BSEB-9-MATH-CH10 — Circles
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-9-math-ch10',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: वृत्त (कक्षा 9 — प्रमेय 10.1 से 10.12)",
  "title_en": "30-Second Mindmap: Circles (Class 9 — Theorems 10.1 to 10.12)",
  "read_time_seconds": 30,
  "central_node": {
    "id": "m9-10-root",
    "label_hi": "वृत्त के महा-प्रमेय (अध्याय 10)",
    "label_en": "Circle Theorems (Ch 10)",
    "subtitle_hi": "जीवा पर लंब · केंद्र कोण = 2 × परिधि कोण · चक्रीय चतुर्भुज = 180°!",
    "subtitle_en": "Perpendicular Bisects Chord · Central = 2 × Inscribed · Cyclic = 180°!"
  },
  "branches": [
    {
      "id": "m9-10-b1",
      "label_hi": "1. जीवा और केंद्र से लंब (10.1–10.7)",
      "label_en": "1. Chords & Perpendicular (10.1–10.7)",
      "color": "#1E3A8A",
      "formula_latex": "r^2 = d^2 + \\left(\\frac{L}{2}\\right)^2",
      "children": [
        {
          "id": "m9-10-b1a",
          "label_hi": "केंद्र से जीवा पर डाला लंब जीवा को समद्विभाजित करता है (10.3)",
          "label_en": "Perpendicular from centre bisects the chord (Thm 10.3)"
        },
        {
          "id": "m9-10-b1b",
          "label_hi": "समान जीवाएँ केंद्र पर बराबर कोण व केंद्र से बराबर दूरी रखती हैं",
          "label_en": "Equal chords subtend equal centre angles & are equidistant from centre"
        }
      ]
    },
    {
      "id": "m9-10-b2",
      "label_hi": "2. केंद्र पर कोण = 2 × परिधि कोण (10.8)",
      "label_en": "2. Central Angle = 2 × Inscribed (10.8)",
      "color": "#047857",
      "formula_latex": "\\angle AOB = 2\\,\\angle APB",
      "children": [
        {
          "id": "m9-10-b2a",
          "label_hi": "एक ही चाप द्वारा केंद्र का कोण शेष परिधि के कोण का दुगुना होता है",
          "label_en": "Angle at centre is double the angle at remaining circumference"
        },
        {
          "id": "m9-10-b2b",
          "label_hi": "सबसे लंबी जीवा = व्यास (2r); 3 असंरेख बिंदुओं से ठीक 1 वृत्त",
          "label_en": "Longest chord = diameter (2r); exactly 1 circle through 3 non-collinear points"
        }
      ]
    },
    {
      "id": "m9-10-b3",
      "label_hi": "3. वृत्तखंड व अर्धवृत्त का कोण (10.9)",
      "label_en": "3. Same Segment & Semicircle (10.9)",
      "color": "#B45309",
      "formula_latex": "\\angle APB = \\angle AQB, \\qquad \\angle_{\\text{semicircle}} = 90^\\circ",
      "children": [
        {
          "id": "m9-10-b3a",
          "label_hi": "एक ही वृत्तखंड के सभी कोण आपस में बराबर होते हैं (प्रमेय 10.9)",
          "label_en": "Angles in the same segment of a circle are equal (Thm 10.9)"
        },
        {
          "id": "m9-10-b3b",
          "label_hi": "अर्धवृत्त का कोण सदा समकोण (90°) होता है!",
          "label_en": "Angle subtended by a diameter in a semicircle is always 90°!"
        }
      ]
    },
    {
      "id": "m9-10-b4",
      "label_hi": "4. चक्रीय चतुर्भुज (10.11–10.12)",
      "label_en": "4. Cyclic Quadrilateral (10.11–10.12)",
      "color": "#7C3AED",
      "formula_latex": "\\angle A + \\angle C = 180^\\circ, \\qquad \\angle B + \\angle D = 180^\\circ",
      "children": [
        {
          "id": "m9-10-b4a",
          "label_hi": "चक्रीय चतुर्भुज के सम्मुख कोणों के प्रत्येक युग्म का योग 180° होता है",
          "label_en": "Opposite angles of a cyclic quadrilateral are supplementary (180°)"
        },
        {
          "id": "m9-10-b4b",
          "label_hi": "बहिष्कोण = अंतःसम्मुख कोण; चक्रीय समांतर चतुर्भुज = आयत!",
          "label_en": "Exterior angle = interior opposite angle; cyclic parallelogram = rectangle!"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "math9-10-sec1-chords",
    "order": 1,
    "heading_hi": "1. वृत्त की जीवा और केंद्र से लंब समद्विभाजन (प्रमेय 10.1 से 10.4)",
    "heading_en": "1. Chords of a Circle & Perpendicular from Centre (Theorems 10.1–10.4)",
    "analogy_hi": "बिहार के गाँव के **गोल कुएँ** या **पटना गोलघर** के गोलाकार आधार की कल्पना कीजिए। यदि कुएँ के एक किनारे से दूसरे किनारे तक एक सीधा बाँस $AB$ रखा जाए, तो वह बाँस **जीवा (Chord)** है। जो बाँस ठीक केंद्र $O$ से होकर जाए वह सबसे लंबी जीवा यानी **व्यास (Diameter)** है। यदि आप केंद्र $O$ से बाँस $AB$ पर ठीक $90^circ$ का लंब $OM$ डालें, तो वह बाँस को ठीक **आधे-आधे** ($AM = MB$) बाँट देगा — और वहाँ एक समकोण त्रिभुज $\\triangle OMA$ बन जाएगा जिसमें पाइथागोरस नियम $r^2 = d^2 + (L/2)^2$ तुरंत लागू होता है!",
    "analogy_en": "Picture a circular village well in Bihar. Lay a straight bamboo pole $AB$ across its rim — that pole is a **chord**; if it passes through the centre $O$, it is the longest chord, the **diameter**. Drop a perpendicular $OM$ from centre $O$ to the bamboo $AB$: it cuts the bamboo into two **exact halves** ($AM = MB$), forming right triangle $\\triangle OMA$ where Pythagoras $r^2 = d^2 + (L/2)^2$ solves every chord length problem in seconds!",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "प्रमेय 10.3: केंद्र O से जीवा AB पर लंब OM जीवा को समद्विभाजित करता है",
      "title_en": "Theorem 10.3: Perpendicular OM from Centre O Bisects Chord AB",
      "caption_hi": "समकोण त्रिभुज OMA में कर्ण OA = त्रिज्या r, लंब OM = केंद्र से दूरी d तथा आधार AM = L/2 ⇒ r² = d² + (L/2)²।",
      "caption_en": "In right triangle OMA: hypotenuse OA = radius r, perpendicular OM = distance d, and base AM = L/2 ⇒ r² = d² + (L/2)².",
      "viewBox": "0 0 640 270",
      "elements": [
        {
          "kind": "circle",
          "cx": 320,
          "cy": 135,
          "r": 105,
          "fill": "#EFF6FF",
          "stroke": "#1E3A8A",
          "strokeWidth": 2.5
        },
        {
          "kind": "line",
          "x1": 236,
          "y1": 198,
          "x2": 404,
          "y2": 198,
          "stroke": "#047857",
          "strokeWidth": 3
        },
        {
          "kind": "line",
          "x1": 320,
          "y1": 135,
          "x2": 320,
          "y2": 198,
          "stroke": "#DC2626",
          "strokeWidth": 2.5,
          "dashed": true
        },
        {
          "kind": "line",
          "x1": 320,
          "y1": 135,
          "x2": 236,
          "y2": 198,
          "stroke": "#B45309",
          "strokeWidth": 2.5
        },
        {
          "kind": "line",
          "x1": 320,
          "y1": 135,
          "x2": 404,
          "y2": 198,
          "stroke": "#B45309",
          "strokeWidth": 2.5
        },
        {
          "kind": "rect",
          "x": 320,
          "y": 184,
          "width": 14,
          "height": 14,
          "fill": "none",
          "stroke": "#DC2626",
          "strokeWidth": 1.8
        },
        {
          "kind": "circle",
          "cx": 320,
          "cy": 135,
          "r": 4,
          "fill": "#1E3A8A"
        },
        {
          "kind": "label",
          "x": 320,
          "y": 120,
          "text_hi": "O (केंद्र)",
          "text_en": "O (Centre)",
          "fill": "#1E3A8A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 222,
          "y": 205,
          "text_hi": "A",
          "text_en": "A",
          "fill": "#047857",
          "fontSize": 14,
          "anchor": "end",
          "bold": true
        },
        {
          "kind": "label",
          "x": 418,
          "y": 205,
          "text_hi": "B",
          "text_en": "B",
          "fill": "#047857",
          "fontSize": 14,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "label",
          "x": 320,
          "y": 220,
          "text_hi": "M (AM = MB = L/2)",
          "text_en": "M (AM = MB = L/2)",
          "fill": "#047857",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 266,
          "y": 158,
          "text_hi": "त्रिज्या r",
          "text_en": "Radius r",
          "fill": "#B45309",
          "fontSize": 12,
          "anchor": "end",
          "bold": true
        },
        {
          "kind": "label",
          "x": 332,
          "y": 168,
          "text_hi": "दूरी d",
          "text_en": "Dist d",
          "fill": "#DC2626",
          "fontSize": 12,
          "anchor": "start",
          "bold": true
        }
      ]
    },
    "concept_md_hi": "### जीवा से जुड़े 4 मुख्य प्रमेय (10.1 से 10.4)\n- **प्रमेय 10.1:** वृत्त की बराबर जीवाएँ केंद्र पर बराबर कोण अंतरित करती हैं ($AB = CD \\implies \\angle AOB = \\angle COD$, SSS सर्वांगसमता से)।\n- **प्रमेय 10.2 (विलोम):** यदि जीवाओं द्वारा केंद्र पर अंतरित कोण बराबर हों, तो वे जीवाएँ बराबर होती हैं (SAS से)।\n- **प्रमेय 10.3:** एक वृत्त के केंद्र से एक जीवा पर डाला गया लंब जीवा को **समद्विभाजित** करता है ($OM \\perp AB \\implies AM = MB$, RHS सर्वांगसमता से)।\n- **प्रमेय 10.4 (विलोम):** केंद्र और जीवा के मध्य-बिंदु को मिलाने वाली रेखा जीवा पर **लंब** होती है।\n\n### पाइथागोरस त्रिक से 5-सेकंड जीवा गणना\n- यदि त्रिज्या $r = 5\\text{ cm}$ और जीवा की केंद्र से दूरी $d = 3\\text{ cm}$, तो आधी जीवा $= \\sqrt{5^2 - 3^2} = 4\\text{ cm} \\implies$ पूरी जीवा $L = 2 \\times 4 = \\mathbf{8\\text{ cm}}$!\n- यदि त्रिज्या $r = 13\\text{ cm}$ और जीवा $L = 24\\text{ cm}$ (आधी $= 12$), तो केंद्र से दूरी $d = \\sqrt{13^2 - 12^2} = \\mathbf{5\\text{ cm}}$!",
    "concept_md_en": "### Four Core Chord Theorems (10.1–10.4)\n- **Thm 10.1 & 10.2:** Equal chords subtend equal angles at the centre, and conversely (SSS / SAS).\n- **Thm 10.3 & 10.4:** The perpendicular from centre to a chord bisects it, and the line joining centre to the chord’s midpoint is perpendicular to the chord (RHS).\n- **Pythagorean Shortcut:** $r^2 = d^2 + (L/2)^2$. For $r = 5, d = 3 \\implies L/2 = 4 \\implies L = 8\\text{ cm}$; for $r = 13, L = 24 \\implies d = 5\\text{ cm}$.",
    "exam_tip_hi": "जीवा निकालते समय छात्र अक्सर आधी जीवा $AM = 4\\text{ cm}$ पर रुक जाते हैं — याद रखें पूरी जीवा $AB = 2 \\times AM = 8\\text{ cm}$ होती है!",
    "exam_tip_en": "Never stop at half-chord $AM$! Always double it to get full chord length $AB = 2 \\times AM$!",
    "glossary_terms": [
      {
        "term_hi": "जीवा (Chord)",
        "term_en": "Chord",
        "pronunciation_hi": "जी-वा",
        "definition_hi": "वृत्त के किन्हीं दो बिंदुओं को मिलाने वाला रेखाखंड; सबसे लंबी जीवा व्यास कहलाती है।",
        "definition_en": "Line segment joining any two points on a circle; the diameter is the longest chord."
      },
      {
        "term_hi": "वृत्तखंड (Segment)",
        "term_en": "Segment of a Circle",
        "pronunciation_hi": "वृत्-त-खंड",
        "definition_hi": "एक जीवा और उसके संगत चाप के बीच घिरा हुआ वृत्तीय क्षेत्र।",
        "definition_en": "Region enclosed between a chord and its corresponding arc."
      }
    ],
    "quick_check": {
      "q_hi": "$10\\text{ cm}$ त्रिज्या वाले वृत्त की एक जीवा केंद्र से $6\\text{ cm}$ दूर है। जीवा की लंबाई ज्ञात करें।",
      "q_en": "A chord of a circle of radius $10\\text{ cm}$ is $6\\text{ cm}$ from the centre. Find the chord length.",
      "answer_hi": "आधी जीवा $= \\sqrt{10^2 - 6^2} = 8\\text{ cm} \\implies$ जीवा $= 2 \\times 8 = 16\\text{ cm}$।",
      "answer_en": "Half-chord $= \\sqrt{100 - 36} = 8\\text{ cm} \\implies \\text{Chord} = 16\\text{ cm}$."
    }
  },
  {
    "id": "math9-10-sec2-equidistant",
    "order": 2,
    "heading_hi": "2. तीन असंरेख बिंदुओं से वृत्त और समान जीवाओं की केंद्र से दूरी (प्रमेय 10.5–10.7)",
    "heading_en": "2. Circle Through 3 Points & Equidistant Equal Chords (Theorems 10.5–10.7)",
    "analogy_hi": "मान लीजिए गाँव में तीन अलग-अलग जगहों पर तीन स्कूल $A, B, C$ एक सीधी रेखा में नहीं (असंरेख) बने हैं और एक साझा पानी की टंकी ऐसी जगह लगानी है जहाँ से तीनों स्कूल ठीक बराबर दूरी पर हों। टंकी ठीक उस **अद्वितीय वृत्त के केंद्र** पर लगेगी जो $A, B, C$ से होकर जाता है — जिसे $AB$ और $BC$ के लंब समद्विभाजकों के प्रतिच्छेद बिंदु से खोजा जाता है!",
    "analogy_en": "Imagine three non-collinear village landmarks $A, B, C$ needing one common water tower equidistant from all three. There is **exactly one spot** — the centre of the unique circle passing through $A, B, C$, found where the perpendicular bisectors of $AB$ and $BC$ intersect!",
    "visual_diagram": {
      "type": "FORMULA_CARD",
      "title_hi": "वृत्त के जीवा, दूरी व कोण संबंधी 4 महासूत्र",
      "title_en": "4 Essential Circle Formulas (Chords, Distance & Angles)",
      "formulas": [
        {
          "latex": "L = 2\\sqrt{r^2 - d^2}, \\qquad d = \\sqrt{r^2 - \\left(\\frac{L}{2}\\right)^2}",
          "meaning_hi": "जीवा की लंबाई L और केंद्र से उसकी लंबवत दूरी d निकालने का सूत्र",
          "meaning_en": "Exact formulas connecting chord length L, radius r, and distance d from centre",
          "example_hi": "r = 5 cm, d = 3 cm ⇒ L = 2 × 4 = 8 cm",
          "example_en": "r = 5 cm, d = 3 cm ⇒ L = 2 × 4 = 8 cm"
        },
        {
          "latex": "AB = CD \\iff OM = ON",
          "meaning_hi": "प्रमेय 10.6 व 10.7: बराबर जीवाएँ केंद्र से समदूरस्थ होती हैं और विलोम भी सत्य है",
          "meaning_en": "Theorems 10.6 & 10.7: Equal chords are equidistant from the centre and vice versa",
          "example_hi": "बड़ी जीवा केंद्र के अधिक पास होती है (व्यास पर d = 0)!",
          "example_en": "Longer chords lie closer to the centre (diameter has d = 0)!"
        },
        {
          "latex": "\\angle AOB = 2\\,\\angle APB",
          "meaning_hi": "प्रमेय 10.8: एक चाप द्वारा केंद्र पर अंतरित कोण, शेष परिधि पर अंतरित कोण का दुगुना होता है",
          "meaning_en": "Theorem 10.8: Angle subtended by an arc at centre is twice the angle at remaining circle",
          "example_hi": "यदि ∠AOB = 80° ⇒ ∠APB = 40°; यदि ∠APB = 55° ⇒ ∠AOB = 110°",
          "example_en": "If ∠AOB = 80° ⇒ ∠APB = 40°; if ∠APB = 55° ⇒ ∠AOB = 110°"
        },
        {
          "latex": "\\angle A + \\angle C = 180^\\circ, \\qquad \\angle B + \\angle D = 180^\\circ",
          "meaning_hi": "प्रमेय 10.11: चक्रीय चतुर्भुज के सम्मुख कोणों के प्रत्येक युग्म का योग 180° होता है",
          "meaning_en": "Theorem 10.11: Opposite angles of a cyclic quadrilateral sum to 180°",
          "example_hi": "यदि ∠A = 75° ⇒ सम्मुख कोण ∠C = 180° − 75° = 105°",
          "example_en": "If ∠A = 75° ⇒ opposite angle ∠C = 180° − 75° = 105°"
        }
      ]
    },
    "concept_md_hi": "### प्रमेय 10.5, 10.6 और 10.7 के मुख्य परीक्षा बिंदु\n1. **प्रमेय 10.5:** तीन दिए गए **असंरेख (Non-collinear)** बिंदुओं से होकर जाने वाला **केवल और केवल एक** वृत्त होता है। *(तीन संरेख बिंदुओं से कोई वृत्त नहीं गुजर सकता!)*\n2. **प्रमेय 10.6 व 10.7:** एक वृत्त की बराबर जीवाएँ केंद्र से समान दूरी पर होती हैं, और केंद्र से समदूरस्थ जीवाएँ लंबाई में बराबर होती हैं।\n3. **संकेंद्रित वृत्त प्रश्न (Ex 10.4 Q4):** यदि एक रेखा दो संकेंद्रित वृत्तों को $A, B, C, D$ पर काटे, तो केंद्र $O$ से लंब $OM$ डालने पर $AM = MD$ और $BM = MC$। घटाने पर तुरंत **$AB = CD$** सिद्ध होता है!\n4. **दो प्रतिच्छेदी वृत्त (Ex 10.4 Q1):** $5\\text{ cm}$ और $3\\text{ cm}$ त्रिज्याओं के दो वृत्तों के केंद्रों की दूरी $4\\text{ cm}$ है। चूँकि $3^2 + 4^2 = 5^2$, बड़ा समकोण त्रिभुज छोटे केंद्र पर बनता है और उभयनिष्ठ जीवा की लंबाई $= 2 \\times 3 = \\mathbf{6\\text{ cm}}$ (छोटे वृत्त का व्यास)!",
    "concept_md_en": "### Key Exam Points from Theorems 10.5–10.7\n1. **Thm 10.5:** Exactly **one** circle passes through three non-collinear points (zero circles through 3 collinear points).\n2. **Thm 10.6–10.7:** Equal chords are equidistant from the centre and conversely.\n3. **Concentric Circles (Ex 10.4 Q4):** Dropping $OM \\perp AD$ gives $AM = MD$ and $BM = MC$; subtracting immediately proves $AB = CD$.\n4. **Intersecting Circles (Ex 10.4 Q1):** Radii $5\\text{ cm}$ & $3\\text{ cm}$ with centre distance $4\\text{ cm}$ satisfy $3^2 + 4^2 = 5^2$, so the common chord is the diameter of the smaller circle $= \\mathbf{6\\text{ cm}}$.",
    "exam_tip_hi": "OMR में बहुत बार पूछा जाता है: \"तीन असंरेख बिंदुओं से कितने वृत्त खींचे जा सकते हैं?\" — उत्तर हमेशा **केवल एक (1)**!",
    "exam_tip_en": "Frequent OMR hit: How many circles pass through 3 non-collinear points? Always **exactly 1**!",
    "glossary_terms": [
      {
        "term_hi": "असंरेख बिंदु",
        "term_en": "Non-collinear Points",
        "pronunciation_hi": "अ-सं-रेख बिं-दु",
        "definition_hi": "वे तीन या अधिक बिंदु जो एक ही सीधी रेखा पर स्थित न हों।",
        "definition_en": "Three or more points that do not lie on a single straight line."
      },
      {
        "term_hi": "संकेंद्रित वृत्त",
        "term_en": "Concentric Circles",
        "pronunciation_hi": "सं-कें-द्रित वृत्-त",
        "definition_hi": "एक ही केंद्र परंतु अलग-अलग त्रिज्याओं वाले दो या अधिक वृत्त।",
        "definition_en": "Two or more circles sharing the exact same centre with different radii."
      }
    ],
    "quick_check": {
      "q_hi": "दो संकेंद्रित वृत्तों की त्रिज्याएँ $5\\text{ cm}$ और $3\\text{ cm}$ हैं। बड़े वृत्त की उस जीवा की लंबाई क्या होगी जो छोटे वृत्त को स्पर्श करती है?",
      "q_en": "Two concentric circles have radii $5\\text{ cm}$ and $3\\text{ cm}$. Find the length of the chord of the larger circle touching the smaller circle.",
      "answer_hi": "आधी जीवा $= \\sqrt{5^2 - 3^2} = 4\\text{ cm} \\implies$ पूरी जीवा $= 8\\text{ cm}$।",
      "answer_en": "Half-chord $= \\sqrt{25 - 9} = 4\\text{ cm} \\implies \\text{Chord} = 8\\text{ cm}$."
    }
  },
  {
    "id": "math9-10-sec3-thm108",
    "order": 3,
    "heading_hi": "3. प्रमेय 10.8 (केंद्र का कोण = 2 × परिधि कोण), समान वृत्तखंड व अर्धवृत्त का कोण",
    "heading_en": "3. Theorem 10.8 (Centre Angle = 2 × Circumference Angle) & Semicircle Angle",
    "analogy_hi": "एक गोल स्टेडियम (या गोल मेले के मैदान) के मंच $AB$ को सोचिए। जो दर्शक ठीक **मैदान के केंद्र $O$** पर बैठा है, उसे मंच बहुत चौड़ा दिखता है — ठीक **दुगुने कोण** पर! जबकि जो दर्शक पीछे की गोल बाउंड्री (परिधि) पर कहीं भी बैठे ($P$ या $Q$), उन सबको मंच ठीक **आधे और बराबर कोण** पर दिखता है! और यदि मंच पूरा व्यास बन जाए ($180^circ$ का केंद्र कोण), तो परिधि पर हर दर्शक के लिए कोण $180^circ / 2 = \\mathbf{90^circ}$ (अर्धवृत्त का समकोण) बन जाता है!",
    "analogy_en": "Picture a circular stadium with stage $AB$. A viewer seated at the **exact centre $O$** sees the stage at **double the angle** of any viewer seated along the circular boundary ($P$ or $Q$)! And if stage $AB$ is a full diameter ($180^circ$ at centre), every boundary viewer sees it at exactly $180^circ / 2 = \\mathbf{90^circ}$ (angle in a semicircle)!",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "प्रमेय 10.8 एवं 10.9: केंद्र पर कोण 2θ = 2 × परिधि कोण θ तथा ∠APB = ∠AQB",
      "title_en": "Theorems 10.8 & 10.9: Central Angle 2θ = 2 × Inscribed Angle θ",
      "caption_hi": "एक ही चाप AB द्वारा केंद्र O पर बना कोण ∠AOB = 2θ, शेष परिधि के बिंदुओं P व Q पर बने कोणों θ का ठीक दुगुना है।",
      "caption_en": "Arc AB subtends central angle ∠AOB = 2θ, exactly twice the equal inscribed angles ∠APB = ∠AQB = θ.",
      "viewBox": "0 0 640 270",
      "elements": [
        {
          "kind": "circle",
          "cx": 320,
          "cy": 140,
          "r": 105,
          "fill": "#F8FAFC",
          "stroke": "#1E3A8A",
          "strokeWidth": 2.5
        },
        {
          "kind": "line",
          "x1": 245,
          "y1": 214,
          "x2": 320,
          "y2": 140,
          "stroke": "#DC2626",
          "strokeWidth": 2.5
        },
        {
          "kind": "line",
          "x1": 395,
          "y1": 214,
          "x2": 320,
          "y2": 140,
          "stroke": "#DC2626",
          "strokeWidth": 2.5
        },
        {
          "kind": "line",
          "x1": 245,
          "y1": 214,
          "x2": 270,
          "y2": 47,
          "stroke": "#047857",
          "strokeWidth": 2.2
        },
        {
          "kind": "line",
          "x1": 395,
          "y1": 214,
          "x2": 270,
          "y2": 47,
          "stroke": "#047857",
          "strokeWidth": 2.2
        },
        {
          "kind": "line",
          "x1": 245,
          "y1": 214,
          "x2": 385,
          "y2": 58,
          "stroke": "#7C3AED",
          "strokeWidth": 2,
          "dashed": true
        },
        {
          "kind": "line",
          "x1": 395,
          "y1": 214,
          "x2": 385,
          "y2": 58,
          "stroke": "#7C3AED",
          "strokeWidth": 2,
          "dashed": true
        },
        {
          "kind": "circle",
          "cx": 320,
          "cy": 140,
          "r": 4,
          "fill": "#DC2626"
        },
        {
          "kind": "label",
          "x": 320,
          "y": 126,
          "text_hi": "O",
          "text_en": "O",
          "fill": "#DC2626",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 320,
          "y": 174,
          "text_hi": "2θ",
          "text_en": "2θ",
          "fill": "#DC2626",
          "fontSize": 14,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 268,
          "y": 34,
          "text_hi": "P (θ)",
          "text_en": "P (θ)",
          "fill": "#047857",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 394,
          "y": 46,
          "text_hi": "Q (θ)",
          "text_en": "Q (θ)",
          "fill": "#7C3AED",
          "fontSize": 13,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "label",
          "x": 232,
          "y": 228,
          "text_hi": "A",
          "text_en": "A",
          "fill": "#1E3A8A",
          "fontSize": 14,
          "anchor": "end",
          "bold": true
        },
        {
          "kind": "label",
          "x": 408,
          "y": 228,
          "text_hi": "B",
          "text_en": "B",
          "fill": "#1E3A8A",
          "fontSize": 14,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "label",
          "x": 320,
          "y": 262,
          "text_hi": "∠AOB = 2∠APB तथा ∠APB = ∠AQB",
          "text_en": "∠AOB = 2∠APB and ∠APB = ∠AQB",
          "fill": "#1E3A8A",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        }
      ]
    },
    "concept_md_hi": "### प्रमेय 10.8 की उपपत्ति (कक्षा 9 की सबसे महत्त्वपूर्ण 5-अंकीय प्रमेय!)\n- **रचना:** $P$ को $O$ से मिलाकर आगे $M$ तक बढ़ाएँ।\n- **उपपत्ति:** $\\triangle OAP$ में $OA = OP$ (एक ही वृत्त की त्रिज्याएँ) $\\implies \\angle OAP = \\angle OPA$।\n- बहिष्कोण प्रमेय से: $\\angle AOM = \\angle OAP + \\angle OPA = 2\\angle OPA$।\n- इसी प्रकार $\\triangle OBP$ में: $\\angle BOM = 2\\angle OPB$।\n- दोनों को जोड़ने पर:\n  $$\\angle AOM + \\angle BOM = 2(\\angle OPA + \\angle OPB) \\implies \\angle AOB = 2\\angle APB$$ (इति सिद्धम्)\n\n### प्रमेय 10.8 के 2 तुरंत परिणाम\n1. **प्रमेय 10.9 (समान वृत्तखंड के कोण):** एक ही चाप से बने सभी परिधि कोण $\\frac{1}{2}\\angle AOB$ के बराबर होते हैं $\\implies \\angle APB = \\angle AQB$।\n2. **अर्धवृत्त का कोण:** व्यास केंद्र पर $180^circ$ कोण बनाता है $\\implies$ अर्धवृत्त में बना कोण $= \\frac{180^circ}{2} = \\mathbf{90^circ}$!",
    "concept_md_en": "### Proof of Theorem 10.8 (Signature 5-Mark Proof)\n- Join $PO$ and produce to $M$.\n- In $\\triangle OAP$, $OA = OP$ (radii) $\\implies \\angle OAP = \\angle OPA$. By exterior angle theorem, $\\angle AOM = 2\\angle OPA$.\n- Similarly in $\\triangle OBP$, $\\angle BOM = 2\\angle OPB$.\n- Adding both gives $\\angle AOB = 2\\angle APB$.\n- **Corollaries:** (1) Angles in the same segment are equal ($\\angle APB = \\angle AQB$). (2) Angle in a semicircle $= 180^\\circ/2 = 90^\\circ$.",
    "exam_tip_hi": "सावधान (Ex 10.5 Q3 का जाल)! जब कोण दीर्घ चाप की ओर न होकर **लघु चाप** में बना हो ($\\angle PQR = 100^circ$), तो प्रतिवर्ती केंद्र कोण (Reflex $\\angle POR$) $= 200^circ$ होता है और अंदर का कोण $\\angle POR = 360^circ - 200^circ = 160^circ$!",
    "exam_tip_en": "Watch the Ex 10.5 Q3 trap! When $\\angle PQR = 100^circ$ lies in the minor arc, **reflex** $\\angle POR = 200^circ$, so interior $\\angle POR = 360^circ - 200^circ = 160^circ$!",
    "glossary_terms": [
      {
        "term_hi": "अंतरित कोण",
        "term_en": "Subtended Angle",
        "pronunciation_hi": "अं-त-रित को-ण",
        "definition_hi": "किसी जीवा या चाप के दोनों सिरों को किसी बिंदु (केंद्र या परिधि) से मिलाने पर बना कोण।",
        "definition_en": "Angle formed at a point by joining it to the two endpoints of a chord or arc."
      },
      {
        "term_hi": "प्रतिवर्ती कोण (Reflex Angle)",
        "term_en": "Reflex Angle",
        "pronunciation_hi": "प्र-ति-वर्-ती को-ण",
        "definition_hi": "$180^circ$ से बड़ा और $360^circ$ से छोटा कोण (जैसे $360^circ - \\theta$)।",
        "definition_en": "An angle strictly greater than $180^circ$ and less than $360^circ$."
      }
    ],
    "quick_check": {
      "q_hi": "यदि वृत्त के केंद्र $O$ पर चाप $AB$ द्वारा बना कोण $\\angle AOB = 130^circ$ है, तो शेष परिधि पर बिंदु $C$ पर बना कोण $\\angle ACB$ क्या होगा?",
      "q_en": "If arc $AB$ subtends $\\angle AOB = 130^circ$ at centre $O$, find inscribed angle $\\angle ACB$ on the remaining circle.",
      "answer_hi": "$\\angle ACB = \\frac{130^circ}{2} = 65^circ$।",
      "answer_en": "$\\angle ACB = \\frac{130^circ}{2} = 65^circ$."
    }
  },
  {
    "id": "math9-10-sec4-cyclic",
    "order": 4,
    "heading_hi": "4. चक्रीय चतुर्भुज के गुण (प्रमेय 10.11–10.12) और कोण निकालने की विधि",
    "heading_en": "4. Cyclic Quadrilaterals (Theorems 10.11–10.12) & Angle-Chasing Method",
    "analogy_hi": "यदि एक गोल मेज़ के किनारे ठीक चार दोस्त $A, B, C, D$ बैठे हों और उन्हें मिलाकर एक चतुर्भुज बनाया जाए, तो वह **चक्रीय चतुर्भुज (Cyclic Quadrilateral)** है! इसकी सबसे खास पहचान यह है कि **आमने-सामने बैठे दोस्तों के कोणों का जोड़ हमेशा ठीक $180^circ$** होता है ($\\angle A + \\angle C = 180^circ$)!",
    "analogy_en": "If four vertices $A, B, C, D$ of a quadrilateral all touch a single circle, it is a **Cyclic Quadrilateral**. Its hallmark rule: every pair of **opposite angles sums to exactly $180^circ$** ($\\angle A + \\angle C = 180^circ$, $\\angle B + \\angle D = 180^circ$)!",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "वृत्त के कोण-गणना प्रश्न (Ex 10.5) हल करने के 4 सटीक चरण",
      "title_en": "4-Step Angle-Chasing Strategy for Ex 10.5 Problems",
      "direction": "TB",
      "steps": [
        {
          "id": "m10s1",
          "label_hi": "चरण 1: व्यास या समद्विबाहु त्रिज्या त्रिभुज (OA = OB) खोजें",
          "label_en": "Step 1: Spot Diameter (90°) or Isosceles Radii Triangle (OA = OB)",
          "detail_hi": "व्यास दिखे तो तुरंत 90° लिखें; दो त्रिज्याएँ दिखें तो आधार के दोनों कोण बराबर लिखें।",
          "detail_en": "Spot any diameter for 90°, or equal radii OA = OB for equal base angles.",
          "accent": "indigo"
        },
        {
          "id": "m10s2",
          "label_hi": "चरण 2: केंद्र-परिधि संबंध (प्रमेय 10.8) जाँचें",
          "label_en": "Step 2: Apply Centre = 2 × Circumference (Thm 10.8)",
          "detail_hi": "एक ही चाप से केंद्र और परिधि पर कोण हों तो दुगुना/आधा नियम लगाएँ।",
          "detail_en": "Halve central angle or double inscribed angle subtended by the same arc.",
          "accent": "emerald"
        },
        {
          "id": "m10s3",
          "label_hi": "चरण 3: समान वृत्तखंड (प्रमेय 10.9) से कोण स्थानांतरित करें",
          "label_en": "Step 3: Transfer Angles in the Same Segment (Thm 10.9)",
          "detail_hi": "यदि दो कोण एक ही जीवा पर एक ही ओर बने हों, तो उन्हें बराबर रखें (जैसे Ex 10.5 Q4–Q5)।",
          "detail_en": "Equate angles standing on the same chord on the same side (Ex 10.5 Q4–Q5).",
          "accent": "amber"
        },
        {
          "id": "m10s4",
          "label_hi": "चरण 4: चारों शीर्ष वृत्त पर हों तो चक्रीय नियम (180°) लगाएँ",
          "label_en": "Step 4: Apply Cyclic Opposite-Angle Sum = 180° (Thm 10.11)",
          "detail_hi": "सम्मुख कोण = 180° − दिया कोण; या बहिष्कोण = अंतःसम्मुख कोण।",
          "detail_en": "Opposite angle = 180° − given angle; exterior angle = interior opposite angle.",
          "accent": "slate"
        }
      ],
      "edges": [
        {
          "from": "m10s1",
          "to": "m10s2"
        },
        {
          "from": "m10s2",
          "to": "m10s3"
        },
        {
          "from": "m10s3",
          "to": "m10s4"
        }
      ]
    },
    "concept_md_hi": "### चक्रीय चतुर्भुज के 3 गोल्डन बोर्ड नियम\n1. **प्रमेय 10.11:** चक्रीय चतुर्भुज के सम्मुख कोणों के प्रत्येक युग्म का योग $180^circ$ होता है ($\\angle A + \\angle C = 180^circ$)।\n2. **बहिष्कोण गुण:** यदि चक्रीय चतुर्भुज $ABCD$ की भुजा $AB$ को $E$ तक बढ़ाएँ, तो बहिष्कोण $\\angle CBE = \\angle ADC$ (अंतःसम्मुख कोण के बराबर)।\n3. **Ex 10.5 Q12 (अति-महत्त्वपूर्ण):** सिद्ध कीजिए कि एक **चक्रीय समांतर चतुर्भुज आयत** होता है।\n   - *हल:* समांतर चतुर्भुज के सम्मुख कोण बराबर ($\\angle A = \\angle C$), और चक्रीय होने से $\\angle A + \\angle C = 180^circ \\implies 2\\angle A = 180^circ \\implies \\angle A = 90^circ$। अतः $ABCD$ एक **आयत** है!",
    "concept_md_en": "### 3 Golden Cyclic Quadrilateral Rules\n1. **Thm 10.11:** Opposite angles sum to $180^circ$ ($\\angle A + \\angle C = 180^\\circ$).\n2. **Exterior Angle Property:** Exterior angle of a cyclic quadrilateral equals its interior opposite angle.\n3. **Ex 10.5 Q12:** A cyclic parallelogram has $\\angle A = \\angle C$ AND $\\angle A + \\angle C = 180^\\circ \\implies \\angle A = 90^\\circ$, so it is always a **rectangle**!",
    "exam_tip_hi": "वार्षिक परीक्षा में बहुत लोकप्रिय 2-अंकीय सवाल: \"सिद्ध करें कि चक्रीय समांतर चतुर्भुज एक आयत होता है\" — मात्र 3 पंक्तियाँ लिखने पर पूरे 2 अंक पक्के!",
    "exam_tip_en": "Top 2-mark favourite: \"Prove a cyclic parallelogram is a rectangle\" — takes just 3 lines for full 2/2 marks!",
    "glossary_terms": [
      {
        "term_hi": "चक्रीय चतुर्भुज",
        "term_en": "Cyclic Quadrilateral",
        "pronunciation_hi": "चक्-रीय च-तुर्-भुज",
        "definition_hi": "वह चतुर्भुज जिसके चारों शीर्ष एक ही वृत्त की परिधि पर स्थित हों।",
        "definition_en": "A quadrilateral whose all four vertices lie on a single circle."
      },
      {
        "term_hi": "संपूरक कोण",
        "term_en": "Supplementary Angles",
        "pronunciation_hi": "सं-पू-रक को-ण",
        "definition_hi": "ऐसे दो कोण जिनका योगफल ठीक $180^circ$ होता है।",
        "definition_en": "Two angles whose sum is exactly $180^circ$."
      }
    ],
    "quick_check": {
      "q_hi": "चक्रीय चतुर्भुज $ABCD$ में यदि $\\angle A = 3x$ और $\\angle C = 2x$ है, तो $x$ और $\\angle A$ का मान निकालें।",
      "q_en": "In cyclic quadrilateral $ABCD$, if $\\angle A = 3x$ and $\\angle C = 2x$, find $x$ and $\\angle A$.",
      "answer_hi": "$3x + 2x = 180^circ \\implies 5x = 180^circ \\implies x = 36^circ$, अतः $\\angle A = 108^circ$।",
      "answer_en": "$5x = 180^circ \\implies x = 36^circ$, so $\\angle A = 108^circ$."
    }
  },
  {
    "id": "math9-10-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (NCERT/SCERT बिहार) के संपूर्ण अभ्यास हल एवं मुख्य उदाहरण",
    "heading_en": "5. Complete NCERT/SCERT Bihar Textbook Exercise Solutions & Key Examples",
    "analogy_hi": "NCERT कक्षा 9 की प्रश्नावली 10.1 से 10.5 के हर प्रमुख संख्यात्मक व सिद्ध करने वाले प्रश्न का सटीक सारांश और अंतिम उत्तर नीचे दिया गया है।",
    "analogy_en": "Every key question from NCERT Class 9 Exercises 10.1 to 10.5 is summarized with exact methods and answers below.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "NCERT/SCERT बिहार अध्याय 10 (Ex 10.1–10.5) संपूर्ण अभ्यास हल तालिका",
      "title_en": "NCERT/SCERT Bihar Ch 10 (Ex 10.1–10.5) Complete Exercise Solutions",
      "headers_hi": [
        "प्रश्नावली / प्रश्न",
        "मुख्य सूत्र / प्रमेय",
        "सटीक अंतिम उत्तर"
      ],
      "headers_en": [
        "Exercise / Question",
        "Formula / Theorem Applied",
        "Exact Final Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "Ex 10.1 Q1 (रिक्त स्थान)",
            "केंद्र = अभ्यंतर; सबसे लंबी जीवा = व्यास; वृत्त तल को 3 भागों में बाँटता है",
            "अभ्यंतर, बहिर्भाग, व्यास, अर्धवृत्त, चाप, 3 भाग"
          ],
          "cells_en": [
            "Ex 10.1 Q1 (Fill in blanks)",
            "Centre in interior; longest chord = diameter; 3 plane parts",
            "Interior, exterior, diameter, semicircle, arc, 3 parts"
          ]
        },
        {
          "cells_hi": [
            "Ex 10.4 Q1 (5 cm व 3 cm वृत्त)",
            "केंद्र दूरी 4 cm; 3² + 4² = 5² (समकोण)",
            "उभयनिष्ठ जीवा की लंबाई = 6 cm"
          ],
          "cells_en": [
            "Ex 10.4 Q1 (5 cm & 3 cm circles)",
            "Centre distance 4 cm; 3² + 4² = 5²",
            "Common chord length = 6 cm"
          ]
        },
        {
          "cells_hi": [
            "Ex 10.4 Q5 (रेशमा, सलमा, मंदीप)",
            "r = 5 m, RS = SM = 6 m; त्रिभुज क्षेत्रफल से लंब",
            "रेशमा और मंदीप के बीच दूरी RM = 9.6 m"
          ],
          "cells_en": [
            "Ex 10.4 Q5 (Reshma, Salma, Mandip)",
            "r = 5 m, RS = SM = 6 m; area equality",
            "Distance RM = 9.6 m"
          ]
        },
        {
          "cells_hi": [
            "Ex 10.4 Q6 (अंकुर, सैयद, डेविड)",
            "r = 20 m समबाहु त्रिभुज; केंद्रक 2:1 अनुपात",
            "प्रत्येक डोरी की लंबाई = 20√3 m"
          ],
          "cells_en": [
            "Ex 10.4 Q6 (Ankur, Syed, David)",
            "Equilateral triangle in r = 20 m circle",
            "String length = 20√3 m"
          ]
        },
        {
          "cells_hi": [
            "Ex 10.5 Q1 (∠BOC = 30°, ∠AOB = 60°)",
            "∠AOC = 90° ⇒ ∠ADC = (1/2)∠AOC",
            "∠ADC = 45°"
          ],
          "cells_en": [
            "Ex 10.5 Q1 (∠BOC = 30°, ∠AOB = 60°)",
            "∠AOC = 90° ⇒ ∠ADC = (1/2)∠AOC",
            "∠ADC = 45°"
          ]
        },
        {
          "cells_hi": [
            "Ex 10.5 Q2 (जीवा = त्रिज्या)",
            "केंद्र कोण = 60° (समबाहु △); दीर्घ चाप कोण = 30°",
            "दीर्घ चाप पर 30°; लघु चाप पर 150°"
          ],
          "cells_en": [
            "Ex 10.5 Q2 (Chord = Radius)",
            "Central angle = 60° (equilateral △)",
            "30° on major arc; 150° on minor arc"
          ]
        },
        {
          "cells_hi": [
            "Ex 10.5 Q3 (∠PQR = 100°)",
            "प्रतिवर्ती ∠POR = 200° ⇒ अंदर ∠POR = 160°",
            "∠OPR = (180° − 160°)/2 = 10°"
          ],
          "cells_en": [
            "Ex 10.5 Q3 (∠PQR = 100°)",
            "Reflex ∠POR = 200° ⇒ interior ∠POR = 160°",
            "∠OPR = 10°"
          ]
        },
        {
          "cells_hi": [
            "Ex 10.5 Q4 (∠ABC = 69°, ∠ACB = 31°)",
            "△ABC से ∠BAC = 80°; समान वृत्तखंड प्रमेय 10.9",
            "∠BDC = ∠BAC = 80°"
          ],
          "cells_en": [
            "Ex 10.5 Q4 (∠ABC = 69°, ∠ACB = 31°)",
            "∠BAC = 80°; same-segment Theorem 10.9",
            "∠BDC = 80°"
          ]
        },
        {
          "cells_hi": [
            "Ex 10.5 Q5 (∠BEC = 130°, ∠ECD = 20°)",
            "बहिष्कोण 130° = ∠EDC + 20° ⇒ ∠EDC = 110°",
            "∠BAC = ∠BDC = 110°"
          ],
          "cells_en": [
            "Ex 10.5 Q5 (∠BEC = 130°, ∠ECD = 20°)",
            "Exterior angle ⇒ ∠EDC = 110°; Thm 10.9",
            "∠BAC = 110°"
          ]
        },
        {
          "cells_hi": [
            "Ex 10.5 Q6 (∠DBC = 70°, ∠BAC = 30°)",
            "∠BDC = 30° ⇒ △BCD में ∠BCD = 80°; AB=BC पर ∠ECD = 50°",
            "∠BCD = 80° तथा यदि AB = BC तो ∠ECD = 50°"
          ],
          "cells_en": [
            "Ex 10.5 Q6 (∠DBC = 70°, ∠BAC = 30°)",
            "∠BDC = 30° ⇒ ∠BCD = 80°; if AB = BC then 50°",
            "∠BCD = 80°; ∠ECD = 50°"
          ]
        }
      ]
    },
    "concept_md_hi": "### Ex 10.5 Q2 व Q3 का विस्तृत चरणबद्ध हल\n- **Ex 10.5 Q2 (जीवा = त्रिज्या):** मान लें जीवा $AB = OA = OB = r$। अतः $\\triangle OAB$ एक **समबाहु त्रिभुज** है $\\implies \\angle AOB = 60^circ$। दीर्घ चाप के किसी बिंदु $P$ पर कोण $\\angle APB = \\frac{60^circ}{2} = \\mathbf{30^circ}$। अब चक्रीय चतुर्भुज $APBQ$ में लघु चाप के बिंदु $Q$ पर कोण $\\angle AQB = 180^circ - 30^circ = \\mathbf{150^circ}$।\n- **Ex 10.5 Q3 ($\\angle PQR = 100^circ$):** केंद्र पर प्रतिवर्ती $\\angle POR = 2 \\times 100^circ = 200^circ$। अतः अंदर का $\\angle POR = 360^circ - 200^circ = 160^circ$। समद्विबाहु $\\triangle OPR$ ($OP = OR$) में $\\angle OPR = \\frac{180^circ - 160^circ}{2} = \\mathbf{10^circ}$।",
    "concept_md_en": "### Detailed Solutions: Ex 10.5 Q2 & Q3\n- **Ex 10.5 Q2:** Chord $AB = r \\implies \\triangle OAB$ is equilateral $\\implies \\angle AOB = 60^\\circ$. Major-arc angle $= 30^\\circ$; minor-arc angle $= 180^\\circ - 30^\\circ = 150^\\circ$.\n- **Ex 10.5 Q3:** Reflex $\\angle POR = 200^\\circ \\implies$ interior $\\angle POR = 160^\\circ$. In isosceles $\\triangle OPR$, $\\angle OPR = \\frac{180^\\circ - 160^\\circ}{2} = 10^\\circ$.",
    "exam_tip_hi": "Ex 10.5 Q2 (जीवा = त्रिज्या ⇒ 30° व 150°) और Q3 ($\\angle OPR = 10^circ$) दोनों ही BSEB कक्षा 9 के सर्वाधिक दोहराए गए प्रश्न हैं!",
    "exam_tip_en": "Ex 10.5 Q2 ($30^\\circ, 150^\\circ$) and Q3 ($\\angle OPR = 10^\\circ$) are among the most repeated BSEB Class 9 exam questions!",
    "glossary_terms": [
      {
        "term_hi": "दीर्घ व लघु चाप",
        "term_en": "Major & Minor Arc",
        "pronunciation_hi": "दीर्-घ व ल-घु चा-प",
        "definition_hi": "अर्धवृत्त से बड़ा चाप दीर्घ चाप और अर्धवृत्त से छोटा चाप लघु चाप कहलाता है।",
        "definition_en": "An arc longer than a semicircle is a major arc; shorter is a minor arc."
      },
      {
        "term_hi": "समद्विबाहु त्रिभुज",
        "term_en": "Isosceles Triangle",
        "pronunciation_hi": "सम-द्वि-बा-हु त्रि-भुज",
        "definition_hi": "वृत्त के केंद्र से दो त्रिज्याएँ और एक जीवा मिलकर सदा समद्विबाहु त्रिभुज बनाती हैं।",
        "definition_en": "Two radii and a chord always form an isosceles triangle with equal base angles."
      }
    ],
    "quick_check": {
      "q_hi": "यदि किसी वृत्त की जीवा उसकी त्रिज्या के बराबर हो, तो लघु चाप के किसी बिंदु पर उस जीवा द्वारा अंतरित कोण कितना होगा?",
      "q_en": "If a chord equals the circle’s radius, what angle does it subtend at a point on the minor arc?",
      "answer_hi": "केंद्र पर $60^circ$, दीर्घ चाप पर $30^circ$, अतः लघु चाप पर $180^circ - 30^circ = 150^circ$।",
      "answer_en": "Central angle $60^\\circ$, major arc $30^\\circ$, hence minor arc $180^\\circ - 30^\\circ = 150^\\circ$."
    }
  },
  {
    "id": "math9-10-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड कक्षा 9 वार्षिक परीक्षा प्रश्न बैंक एवं मॉडल प्रश्नोत्तर",
    "heading_en": "6. BSEB Class 9 Annual Exam Question Bank & Model Q&A",
    "analogy_hi": "अध्याय 10 (वृत्त) से 10 अंकों तक के प्रश्न आते हैं — नीचे वार्षिक परीक्षा के उच्च-संभावना मॉडल प्रश्नों की त्वरित पुनरावृत्ति सूची है।",
    "analogy_en": "Chapter 10 carries up to 10 marks in annual exams. Review these high-yield OMR, 2M, and 5M model questions below.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB कक्षा 9 वार्षिक परीक्षा — अध्याय 10 (वृत्त) प्रश्न बैंक",
      "title_en": "BSEB Class 9 Annual Exam — Chapter 10 Model Question Bank",
      "headers_hi": [
        "मॉडल प्रश्न (अंक)",
        "प्रयुक्त प्रमेय",
        "सटीक उत्तर"
      ],
      "headers_en": [
        "Model Question (Marks)",
        "Theorem Applied",
        "Exact Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "अर्धवृत्त का कोण कितना होता है? (1M)",
            "प्रमेय 10.8 (180° / 2)",
            "90° (समकोण)"
          ],
          "cells_en": [
            "What is the angle in a semicircle? (1M)",
            "Theorem 10.8 (180° / 2)",
            "90° (Right angle)"
          ]
        },
        {
          "cells_hi": [
            "तीन असंरेख बिंदुओं से कितने वृत्त गुजरते हैं? (1M)",
            "प्रमेय 10.5",
            "केवल एक (1) वृत्त"
          ],
          "cells_en": [
            "How many circles pass through 3 non-collinear points? (1M)",
            "Theorem 10.5",
            "Exactly one (1) circle"
          ]
        },
        {
          "cells_hi": [
            "चक्रीय चतुर्भुज के सम्मुख कोणों का योग (1M)",
            "प्रमेय 10.11",
            "180° (संपूरक)"
          ],
          "cells_en": [
            "Sum of opposite angles of a cyclic quadrilateral (1M)",
            "Theorem 10.11",
            "180° (Supplementary)"
          ]
        },
        {
          "cells_hi": [
            "r = 13 cm, जीवा = 10 cm हो तो केंद्र से दूरी (2M)",
            "d = √(r² − (L/2)²) = √(169 − 25)",
            "12 cm"
          ],
          "cells_en": [
            "r = 13 cm, chord = 10 cm; find distance from centre (2M)",
            "d = √(169 − 25)",
            "12 cm"
          ]
        },
        {
          "cells_hi": [
            "प्रमेय 10.8 (∠AOB = 2∠APB) की उपपत्ति (5M)",
            "त्रिज्या समद्विबाहु △ + बहिष्कोण प्रमेय",
            "स्वच्छ चित्र + 3 स्थितियाँ/उपपत्ति = 5 अंक"
          ],
          "cells_en": [
            "Prove Theorem 10.8 (∠AOB = 2∠APB) (5M)",
            "Isosceles radii triangles + exterior angle",
            "Neat diagram + full proof = 5 marks"
          ]
        }
      ]
    },
    "concept_md_hi": "### मॉडल 2-अंकीय व 5-अंकीय अभ्यास प्रश्न\n1. **मॉडल 2M:** यदि वृत्त के एक ही वृत्तखंड में $\\angle APB = 52^circ$ है, तो केंद्र पर कोण $\\angle AOB$ तथा उसी वृत्तखंड में $\\angle AQB$ ज्ञात करें।\n   - **हल:** प्रमेय 10.8 से $\\angle AOB = 2 \\times 52^circ = \\mathbf{104^circ}$; प्रमेय 10.9 से $\\angle AQB = \\angle APB = \\mathbf{52^circ}$।\n2. **मॉडल 5M:** सिद्ध करें कि चक्रीय चतुर्भुज के सम्मुख कोणों के प्रत्येक युग्म का योग $180^circ$ होता है (या प्रमेय 10.8)।",
    "concept_md_en": "### Model 2M & 5M Practice\n1. **Model 2M:** Given $\\angle APB = 52^\\circ$: $\\angle AOB = 2(52^\\circ) = \\mathbf{104^\\circ}$ (Thm 10.8) and $\\angle AQB = \\mathbf{52^\\circ}$ (Thm 10.9).\n2. **Model 5M:** Proof of Theorem 10.8 or Theorem 10.11 with clean compass-drawn circle diagram.",
    "exam_tip_hi": "वृत्त के हर प्रश्न में परकार से गोल चित्र बनाएँ — हाथ से बने टेढ़े वृत्त से कोण की समझ और प्रस्तुति दोनों खराब होती हैं।",
    "exam_tip_en": "Always draw circles with a compass in exams for clean visual accuracy and neat presentation.",
    "glossary_terms": [
      {
        "term_hi": "व्यास (Diameter)",
        "term_en": "Diameter",
        "pronunciation_hi": "व्या-स",
        "definition_hi": "केंद्र से होकर जाने वाली वृत्त की सबसे लंबी जीवा ($d = 2r$)।",
        "definition_en": "The longest chord passing through the centre ($d = 2r$)."
      },
      {
        "term_hi": "बहिष्कोण प्रमेय",
        "term_en": "Exterior Angle Theorem",
        "pronunciation_hi": "ब-हिष्-कोण प्र-मेय",
        "definition_hi": "त्रिभुज का बहिष्कोण उसके दो अंतःअभिमुख कोणों के योग के बराबर होता है।",
        "definition_en": "An exterior angle of a triangle equals the sum of its two interior opposite angles."
      }
    ],
    "quick_check": {
      "q_hi": "यदि चक्रीय चतुर्भुज $ABCD$ की भुजा $AB$ को $E$ तक बढ़ाया जाए और $\\angle CBE = 85^circ$ हो, तो $\\angle ADC$ कितना होगा?",
      "q_en": "Side $AB$ of cyclic quadrilateral $ABCD$ is produced to $E$. If $\\angle CBE = 85^circ$, find $\\angle ADC$.",
      "answer_hi": "चक्रीय चतुर्भुज का बहिष्कोण $=$ अंतःसम्मुख कोण $\\implies \\angle ADC = 85^circ$।",
      "answer_en": "Exterior angle of a cyclic quadrilateral $=$ interior opposite angle $\\implies \\angle ADC = 85^circ$."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [
    {
      "latex": "r^2 = d^2 + \\left(\\frac{L}{2}\\right)^2",
      "label_hi": "जीवा–त्रिज्या–दूरी पाइथागोरस संबंध",
      "label_en": "Chord–Radius–Distance Pythagoras Relation",
      "when_to_use_hi": "जीवा की लंबाई या केंद्र से दूरी निकालने के लिए।",
      "when_to_use_en": "To compute chord length, radius, or distance from centre."
    },
    {
      "latex": "\\angle AOB = 2\\,\\angle APB",
      "label_hi": "प्रमेय 10.8 (केंद्र पर कोण = 2 × परिधि पर कोण)",
      "label_en": "Theorem 10.8 (Central = 2 × Inscribed Angle)",
      "when_to_use_hi": "जब एक ही चाप केंद्र और शेष परिधि पर कोण बनाए।",
      "when_to_use_en": "Whenever the same arc subtends angles at centre and remaining circle."
    },
    {
      "latex": "\\angle A + \\angle C = 180^\\circ, \\qquad \\angle B + \\angle D = 180^\\circ",
      "label_hi": "चक्रीय चतुर्भुज सम्मुख कोण नियम (प्रमेय 10.11)",
      "label_en": "Cyclic Quadrilateral Opposite Angles (Thm 10.11)",
      "when_to_use_hi": "जब चतुर्भुज के चारों शीर्ष एक वृत्त पर स्थित हों।",
      "when_to_use_en": "Whenever all 4 vertices of a quadrilateral lie on a circle."
    },
    {
      "latex": "\\angle_{\\text{semicircle}} = 90^\\circ",
      "label_hi": "अर्धवृत्त में बना कोण समकोण होता है",
      "label_en": "Angle in a Semicircle is 90°",
      "when_to_use_hi": "जब व्यास के सिरों को परिधि के किसी बिंदु से मिलाया जाए।",
      "when_to_use_en": "Whenever a diameter subtends an angle on the circle."
    }
  ],
  "key_dates_or_facts": [
    {
      "tag": "सबसे लंबी जीवा",
      "fact_hi": "व्यास वृत्त की सबसे लंबी जीवा होती है और केंद्र से इसकी दूरी शून्य (0) होती है।",
      "fact_en": "The diameter is the longest chord and lies at distance 0 from the centre."
    },
    {
      "tag": "3 असंरेख बिंदु",
      "fact_hi": "तीन असंरेख बिंदुओं से होकर केवल और केवल एक वृत्त खींचा जा सकता है (प्रमेय 10.5)।",
      "fact_en": "Exactly one unique circle passes through any three non-collinear points."
    },
    {
      "tag": "चक्रीय समांतर",
      "fact_hi": "प्रत्येक चक्रीय समांतर चतुर्भुज एक आयत और प्रत्येक चक्रीय समचतुर्भुज एक वर्ग होता है।",
      "fact_en": "Every cyclic parallelogram is a rectangle, and every cyclic rhombus is a square."
    },
    {
      "tag": "समान वृत्तखंड",
      "fact_hi": "एक ही वृत्तखंड में स्थित सभी कोण आपस में बराबर होते हैं (प्रमेय 10.9)।",
      "fact_en": "All angles in the same segment of a circle are equal (Theorem 10.9)."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "जीवा की गणना में आधी जीवा AM निकालकर 2 से गुणा करना भूल जाना।",
      "mistake_en": "Forgetting to double half-chord AM when asked for full chord length AB.",
      "fix_hi": "अंत में हमेशा जाँचें कि प्रश्न में पूरी जीवा AB पूछी है: AB = 2 × AM लिखें।",
      "fix_en": "Always verify whether full chord AB = 2 × AM is requested."
    },
    {
      "mistake_hi": "लघु चाप के कोण (जैसे 100°) का सीधा दुगुना 200° को अंदर का छोटा कोण समझ लेना।",
      "mistake_en": "Treating 2 × 100° = 200° as the interior angle instead of the reflex angle at centre.",
      "fix_hi": "यदि 2θ > 180°, तो वह प्रतिवर्ती कोण है — अंदर का कोण 360° − 2θ निकालें।",
      "fix_en": "When 2θ > 180°, it is the reflex angle; compute the interior angle as 360° − 2θ."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "प्रमेय 10.8 (केंद्र का कोण = 2 × परिधि कोण) एवं Ex 10.5 कोण प्रश्न",
      "topic_en": "Theorem 10.8 Proof & Ex 10.5 Angle-Chasing Problems",
      "years": [
        "2020",
        "2022",
        "2024",
        "2025"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "प्रमेय 10.3 जीवा–त्रिज्या गणना एवं चक्रीय चतुर्भुज (प्रमेय 10.11)",
      "topic_en": "Chord–Radius Pythagoras & Cyclic Quadrilateral Problems",
      "years": [
        "2021",
        "2023",
        "2024"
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
  'bseb-9-math-ch10',
  3,
  'छात्र जीवा के लंब-समद्विभाजन प्रमेय (10.3) से संख्यात्मक प्रश्न हल कर सकेंगे, प्रमेय 10.8 सिद्ध कर सकेंगे तथा अर्धवृत्त व चक्रीय चतुर्भुज के कोण निकाल सकेंगे।',
  'Students will apply Theorem 10.3 for chord calculations, prove Theorem 10.8, and solve semicircle and cyclic quadrilateral angle problems.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "वृत्त के अंग, जीवा पर लंब (10.3) व पाइथागोरस प्रश्न",
    "phase_en": "Circle Anatomy, Perpendicular Bisector (10.3) & Pythagoras Drills",
    "teacher_action_hi": "कागज़ के गोल वृत्त को मोड़कर दिखाएँ कि केंद्र से जीवा पर लंब उसे ठीक आधा करता है। पाइथागोरस त्रिक (3-4-5, 5-12-13, 6-8-10) पर 4 त्वरित प्रश्न कराएँ।",
    "teacher_action_en": "Fold a paper circle across a chord through the centre to demonstrate Theorem 10.3, then drill 4 chord problems using 3-4-5 and 5-12-13 triples.",
    "student_check_hi": "r = 13 cm, d = 5 cm के लिए पूरी जीवा की लंबाई छात्रों से मौखिक पूछें।",
    "student_check_en": "Cold-call students for full chord length when r = 13 cm and d = 5 cm (Answer: 24 cm)."
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "प्रमेय 10.8 की उपपत्ति, प्रमेय 10.9 और अर्धवृत्त का 90° कोण",
    "phase_en": "Proof of Theorem 10.8, Same Segment & Semicircle 90°",
    "teacher_action_hi": "ब्लैकबोर्ड पर प्रमेय 10.8 की बहिष्कोण उपपत्ति कराएँ। फिर Ex 10.5 Q1, Q2 और Q3 (100° वाला प्रतिवर्ती जाल) हल कराएँ।",
    "teacher_action_en": "Prove Theorem 10.8 using isosceles radii triangles and exterior angles; solve Ex 10.5 Q1, Q2, and the Q3 reflex-angle trap.",
    "student_check_hi": "यदि केंद्र पर कोण 140° हो तो दीर्घ और लघु चाप के कोण छात्रों से निकलवाएँ।",
    "student_check_en": "Ask students to compute both major-arc (70°) and minor-arc (110°) angles for central angle 140°."
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "चक्रीय चतुर्भुज प्रमेय 10.11 व Ex 10.5 के बोर्ड प्रश्न",
    "phase_en": "Cyclic Quadrilateral Theorem 10.11 & Ex 10.5 Drill",
    "teacher_action_hi": "प्रमेय 10.8 से सीधे चक्रीय चतुर्भुज के सम्मुख कोणों का योग 180° सिद्ध कराएँ और Ex 10.5 Q4, Q5, Q6 व Q12 (आयत) हल कराएँ।",
    "teacher_action_en": "Derive ∠A + ∠C = 180° directly from Theorem 10.8 (360°/2) and solve Ex 10.5 Q4–Q6 and Q12.",
    "student_check_hi": "चक्रीय चतुर्भुज में ∠A = 65° व ∠B = 110° देकर ∠C व ∠D तुरंत निकलवाएँ।",
    "student_check_en": "Give ∠A = 65°, ∠B = 110° in a cyclic quadrilateral and check ∠C = 115°, ∠D = 70°."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड सूत्र बॉक्स — अध्याय 10 (वृत्त)",
    "heading_en": "Blackboard Formula Box — Chapter 10 (Circles)",
    "points_hi": [
      "जीवा सूत्र: r² = d² + (L/2)² ⇒ L = 2√(r² − d²)",
      "प्रमेय 10.8: केंद्र पर कोण = 2 × शेष परिधि पर कोण (∠AOB = 2∠APB)",
      "प्रमेय 10.9: एक ही वृत्तखंड के कोण बराबर | अर्धवृत्त का कोण = 90°",
      "चक्रीय चतुर्भुज: ∠A + ∠C = 180°, बहिष्कोण = अंतःसम्मुख कोण"
    ],
    "points_en": [
      "Chord Pythagoras: r² = d² + (L/2)² ⇒ L = 2√(r² − d²)",
      "Thm 10.8: Central angle = 2 × Inscribed angle (∠AOB = 2∠APB)",
      "Thm 10.9: Angles in same segment equal | Angle in semicircle = 90°",
      "Cyclic quadrilateral: ∠A + ∠C = 180°, Exterior = Interior opposite"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "कागज़ के वृत्त व चाँदे से प्रमेय 10.8 सत्यापन",
    "title_en": "Paper-Circle & Protractor Verification of Theorem 10.8",
    "materials_hi": "कम्पास से कटा कागज़ का वृत्त, पेंसिल, पटरी और चाँदा।",
    "materials_en": "Compass-cut paper circle, pencil, ruler, and protractor.",
    "steps_hi": "छात्र वृत्त पर एक चाप AB चुनें, केंद्र O तथा परिधि पर दो बिंदु P व Q पर बने कोण चाँदे से मापें — हर समूह स्वयं पाएगा कि ∠AOB ठीक 2 × ∠APB और ∠APB = ∠AQB है!",
    "steps_en": "Students pick an arc AB, measure central angle ∠AOB and two inscribed angles ∠APB, ∠AQB with a protractor, and verify ∠AOB = 2∠APB and ∠APB = ∠AQB hands-on!"
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "NCERT Ex 10.1 तथा Ex 10.5 Q1, Q4 और Q5 कॉपी में हल करें।",
    "task_en": "Solve NCERT Ex 10.1 and Ex 10.5 Q1, Q4, and Q5 in notebooks."
  },
  {
    "level": "BOARD",
    "task_hi": "प्रमेय 10.8 की उपपत्ति तथा Ex 10.5 Q2, Q3 और Q12 लिखें।",
    "task_en": "Write the complete proof of Theorem 10.8 and solutions of Ex 10.5 Q2, Q3, Q12."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "Ex 10.4 Q1 (दो प्रतिच्छेदी वृत्त) तथा Q5 (रेशमा–मंदीप दूरी 9.6 m) हल करें।",
    "task_en": "Solve Ex 10.4 Q1 (common chord 6 cm) and Q5 (Reshma–Mandip distance 9.6 m)."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र चक्रीय चतुर्भुज के आसन्न कोणों (∠A + ∠B) का योग 180° मान लेते हैं।",
    "misconception_en": "Students assume adjacent angles of a cyclic quadrilateral sum to 180°.",
    "correction_hi": "स्पष्ट करें कि चक्रीय चतुर्भुज में केवल सम्मुख कोणों (∠A + ∠C और ∠B + ∠D) का योग 180° होता है, आसन्न कोणों का नहीं।",
    "correction_en": "Clarify that ONLY opposite angles (∠A + ∠C and ∠B + ∠D) are guaranteed to sum to 180°."
  },
  {
    "misconception_hi": "किसी भी चतुर्भुज के चारों शीर्ष वृत्त पर न हों तब भी चक्रीय नियम लगा देना।",
    "misconception_en": "Applying the cyclic rule when one vertex lies at the centre O instead of on the circle.",
    "correction_hi": "जाँचें कि चारों बिंदु परिधि पर हों; यदि एक बिंदु केंद्र O है तो वह चक्रीय चतुर्भुज नहीं है!",
    "correction_en": "Check all 4 vertices touch the circumference; if one vertex is the centre O, it is NOT cyclic!"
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
    '10000028-0010-4000-8000-000000000001', 'bseb-9-math', 'bseb-9-math-ch10', 'केंद्र-परिधि कोण फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2024',
    'प्रमेय 10.8, प्रमेय 10.9 और अर्धवृत्त के कोण को दोहराएँ।',
    'Recall Theorem 10.8, Theorem 10.9, and the angle in a semicircle.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "एक ही चाप द्वारा केंद्र और शेष परिधि पर बने कोणों में क्या संबंध है? अर्धवृत्त में बना कोण कितने डिग्री का होता है?",
  "front_en": "How are the angles subtended by an arc at the centre and remaining circle related? What is the angle in a semicircle?",
  "back_hi": "केंद्र पर बना कोण शेष परिधि के कोण का ठीक दुगुना होता है (∠AOB = 2∠APB)। अर्धवृत्त का कोण 180°/2 = 90° (समकोण) होता है।",
  "back_en": "Angle at centre is double the angle at remaining circumference (∠AOB = 2∠APB). Angle in a semicircle is 180°/2 = 90°.",
  "pronunciation_hi": "कें-द्र को-ण · प-रि-धि को-ण · अर्-ध-वृत्-त",
  "mnemonic_hi": "ट्रिक: केंद्र (अंदर) = 2× बड़ा; परिधि (किनारे) = आधा! व्यास 180° ⇒ अर्धवृत्त 90°!",
  "mnemonic_en": "Tip: Centre = Double; Boundary = Half! Diameter 180° ⇒ Semicircle 90°!",
  "formula_latex": "\\angle AOB = 2\\,\\angle APB, \\qquad \\angle_{\\text{semicircle}} = 90^\\circ"
}$json$::jsonb,
    true
  ),
  (
    '10000028-0010-4000-8000-000000000002', 'bseb-9-math', 'bseb-9-math-ch10', 'जीवा व चक्रीय चतुर्भुज फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2023',
    'जीवा पर केंद्र से लंब (10.3) और चक्रीय चतुर्भुज नियम (10.11) याद करें।',
    'Recall chord perpendicular bisection (10.3) and cyclic quadrilateral law (10.11).',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "केंद्र से जीवा पर डाला लंब क्या करता है? चक्रीय चतुर्भुज के सम्मुख कोणों का योग कितना होता है?",
  "front_en": "What does a perpendicular from centre to a chord do? What is the sum of opposite angles of a cyclic quadrilateral?",
  "back_hi": "केंद्र से जीवा पर लंब जीवा को दो बराबर भागों में बाँटता है (r² = d² + (L/2)²)। चक्रीय चतुर्भुज के सम्मुख कोणों का योग 180° होता है।",
  "back_en": "Perpendicular from centre bisects the chord (r² = d² + (L/2)²). Opposite angles of a cyclic quadrilateral sum to 180°.",
  "pronunciation_hi": "जी-वा सम-द्वि-भा-जन · चक्-रीय च-तुर्-भुज",
  "mnemonic_hi": "चक्रीय = चारों कोने वृत्त पर ⇒ आमने-सामने का जोड़ 180°!",
  "mnemonic_en": "Cyclic = all 4 corners on circle ⇒ opposite corners sum to 180°!",
  "formula_latex": "r^2 = d^2 + \\left(\\frac{L}{2}\\right)^2, \\qquad \\angle A + \\angle C = 180^\\circ"
}$json$::jsonb,
    true
  ),
  (
    '10000028-0010-4000-8000-000000000003', 'bseb-9-math', 'bseb-9-math-ch10', 'वृत्त प्रमेय मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2024',
    'वृत्त के कथन (स्तंभ A) को सही मान या परिणाम (स्तंभ B) से मिलाएँ:',
    'Match each circle statement (Column A) with its exact value or result (Column B):',
    NULL, NULL,
    'अर्धवृत्त, चक्रीय चतुर्भुज, व्यास और 3 असंरेख बिंदुओं के नियम लगाएँ।', 'Apply semicircle, cyclic quadrilateral, diameter, and 3-point circle theorems.',
    'अर्धवृत्त का कोण = 90°; चक्रीय सम्मुख योग = 180°; सबसे लंबी जीवा = व्यास; 3 असंरेख बिंदुओं से = ठीक 1 वृत्त।', 'Semicircle angle = 90°; cyclic opposite sum = 180°; longest chord = diameter; 3 non-collinear points = 1 unique circle.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "प्रत्येक वृत्त प्रमेय को उसके सटीक परिणाम से जोड़ें",
  "instruction_en": "Match each circle theorem with its exact result",
  "pairs": [
    {
      "id": "m9-10-mp1",
      "left_hi": "अर्धवृत्त में बना कोण",
      "left_en": "Angle in a semicircle",
      "right_hi": "90° (समकोण)",
      "right_en": "90° (Right angle)"
    },
    {
      "id": "m9-10-mp2",
      "left_hi": "चक्रीय चतुर्भुज के सम्मुख कोणों का योग",
      "left_en": "Sum of opposite angles of cyclic quad",
      "right_hi": "180° (संपूरक)",
      "right_en": "180° (Supplementary)"
    },
    {
      "id": "m9-10-mp3",
      "left_hi": "वृत्त की सबसे लंबी जीवा",
      "left_en": "Longest chord of a circle",
      "right_hi": "व्यास (2r)",
      "right_en": "Diameter (2r)"
    },
    {
      "id": "m9-10-mp4",
      "left_hi": "तीन असंरेख बिंदुओं से गुजरने वाले वृत्त",
      "left_en": "Circles through 3 non-collinear points",
      "right_hi": "केवल एक (अद्वितीय)",
      "right_en": "Exactly one (unique)"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000028-0010-4000-8000-000000000004', 'bseb-9-math', 'bseb-9-math-ch10', 'वृत्त कोण चित्र नामांकन लैब', 'PRACTICE', 'DIAGRAM_LABEL', 'FOUNDATION', 'BSEB 2024',
    'दिए गए वृत्त के चित्र में चिह्नित भागों (1), (2) और (3) को सही नाम से पहचानें:',
    'Identify labeled parts (1), (2), and (3) on the circle theorem diagram:',
    NULL, NULL,
    'केंद्र O पर बना कोण दुगुना, परिधि बिंदु P पर बना कोण आधा और नीचे की सीधी रेखा जीवा AB है।', 'Angle at centre O is double, angle at P is half, and bottom segment AB is the chord.',
    '(1) परिधि पर अंतरित कोण ∠APB = θ, (2) केंद्र पर अंतरित कोण ∠AOB = 2θ, (3) जीवा AB।', '(1) Inscribed angle ∠APB = θ, (2) Central angle ∠AOB = 2θ, (3) Chord AB.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "DIAGRAM_LABEL",
  "instruction_hi": "वृत्त में (1), (2) और (3) का सटीक ज्यामितीय नाम चुनें",
  "instruction_en": "Select the exact geometric label for (1), (2), and (3)",
  "diagram": {
    "type": "SVG_DIAGRAM",
    "title_hi": "वृत्त के केंद्र कोण, परिधि कोण व जीवा पहचानें",
    "title_en": "Identify Central Angle, Inscribed Angle & Chord",
    "caption_hi": "प्रमेय 10.8 के चित्र में तीन प्रमुख भाग चिह्नित हैं।",
    "caption_en": "Three key elements of Theorem 10.8 are marked.",
    "viewBox": "0 0 560 250",
    "elements": [
      {
        "kind": "circle",
        "cx": 280,
        "cy": 130,
        "r": 95,
        "fill": "#EFF6FF",
        "stroke": "#1E3A8A",
        "strokeWidth": 2.5
      },
      {
        "kind": "line",
        "x1": 212,
        "y1": 196,
        "x2": 348,
        "y2": 196,
        "stroke": "#047857",
        "strokeWidth": 3
      },
      {
        "kind": "line",
        "x1": 212,
        "y1": 196,
        "x2": 280,
        "y2": 130,
        "stroke": "#DC2626",
        "strokeWidth": 2.5
      },
      {
        "kind": "line",
        "x1": 348,
        "y1": 196,
        "x2": 280,
        "y2": 130,
        "stroke": "#DC2626",
        "strokeWidth": 2.5
      },
      {
        "kind": "line",
        "x1": 212,
        "y1": 196,
        "x2": 280,
        "y2": 35,
        "stroke": "#B45309",
        "strokeWidth": 2.2
      },
      {
        "kind": "line",
        "x1": 348,
        "y1": 196,
        "x2": 280,
        "y2": 35,
        "stroke": "#B45309",
        "strokeWidth": 2.2
      },
      {
        "kind": "circle",
        "cx": 280,
        "cy": 130,
        "r": 4,
        "fill": "#DC2626"
      },
      {
        "kind": "label",
        "x": 202,
        "y": 210,
        "text_hi": "A",
        "text_en": "A",
        "fill": "#047857",
        "fontSize": 13,
        "anchor": "end",
        "bold": true
      },
      {
        "kind": "label",
        "x": 358,
        "y": 210,
        "text_hi": "B",
        "text_en": "B",
        "fill": "#047857",
        "fontSize": 13,
        "anchor": "start",
        "bold": true
      },
      {
        "kind": "label",
        "x": 280,
        "y": 24,
        "text_hi": "P",
        "text_en": "P",
        "fill": "#B45309",
        "fontSize": 13,
        "anchor": "middle",
        "bold": true
      }
    ]
  },
  "hotspots": [
    {
      "id": "m9-10-h1",
      "x": 280,
      "y": 58,
      "label_code": "1",
      "answer_hi": "परिधि कोण (∠APB = θ)",
      "answer_en": "Inscribed Angle (∠APB = θ)",
      "options_hi": [
        "परिधि कोण (∠APB = θ)",
        "केंद्र कोण (∠AOB = 2θ)",
        "जीवा AB"
      ],
      "options_en": [
        "Inscribed Angle (∠APB = θ)",
        "Central Angle (∠AOB = 2θ)",
        "Chord AB"
      ]
    },
    {
      "id": "m9-10-h2",
      "x": 280,
      "y": 152,
      "label_code": "2",
      "answer_hi": "केंद्र कोण (∠AOB = 2θ)",
      "answer_en": "Central Angle (∠AOB = 2θ)",
      "options_hi": [
        "परिधि कोण (∠APB = θ)",
        "केंद्र कोण (∠AOB = 2θ)",
        "व्यास"
      ],
      "options_en": [
        "Inscribed Angle (∠APB = θ)",
        "Central Angle (∠AOB = 2θ)",
        "Diameter"
      ]
    },
    {
      "id": "m9-10-h3",
      "x": 280,
      "y": 196,
      "label_code": "3",
      "answer_hi": "जीवा AB",
      "answer_en": "Chord AB",
      "options_hi": [
        "जीवा AB",
        "त्रिज्या OA",
        "स्पर्श रेखा"
      ],
      "options_en": [
        "Chord AB",
        "Radius OA",
        "Tangent"
      ]
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000028-0010-4000-8000-000000000005', 'bseb-9-math', 'bseb-9-math-ch10', 'चक्रीय चतुर्भुज प्रमेय वाक्य निर्माण', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB 2023',
    'चक्रीय चतुर्भुज के सम्मुख कोणों के नियम को सही क्रम में व्यवस्थित करें:',
    'Assemble the cyclic quadrilateral opposite-angle theorem in exact order:',
    NULL, NULL,
    '"चक्रीय चतुर्भुज के" से शुरू करके "होता है" पर समाप्त करें।', 'Start with "चक्रीय चतुर्भुज के" and finish with "होता है".',
    'सटीक कथन: "चक्रीय चतुर्भुज के सम्मुख कोणों के प्रत्येक युग्म का योग 180 डिग्री होता है"।', 'Exact statement: "चक्रीय चतुर्भुज के सम्मुख कोणों के प्रत्येक युग्म का योग 180 डिग्री होता है".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "चक्रीय चतुर्भुज के सम्मुख कोण नियम का वाक्य बनाएँ",
  "prompt_en": "Build the cyclic quadrilateral opposite-angle law",
  "grammar_formula": "विषय (चक्रीय चतुर्भुज के सम्मुख कोणों) + योग + मान (180 डिग्री होता है)",
  "tokens": [
    "चक्रीय",
    "चतुर्भुज",
    "के",
    "सम्मुख",
    "कोणों",
    "के",
    "प्रत्येक",
    "युग्म",
    "का",
    "योग",
    "180",
    "डिग्री",
    "होता",
    "है"
  ],
  "distractors": [
    "आसन्न",
    "360"
  ],
  "correct_sentence": "चक्रीय चतुर्भुज के सम्मुख कोणों के प्रत्येक युग्म का योग 180 डिग्री होता है",
  "pronunciation_hi": "चक्-रीय च-तुर्-भुज के सम्-मुख को-णों के प्रत्-येक युग्-म का यो-ग एक सौ अस्-सी डिग्-री हो-ता है"
}$json$::jsonb,
    true
  ),
  (
    '10000028-0010-4000-8000-000000000006', 'bseb-9-math', 'bseb-9-math-ch10', 'प्रतिवर्ती केंद्र कोण जाँच लैब', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2025',
    'केंद्र O वाले वृत्त पर P, Q, R तीन बिंदु इस प्रकार हैं कि लघु चाप में ∠PQR = 100° है (Ex 10.5 Q3)। चार छात्रों ने ∠OPR निकाला। 100% सही हल चुनें:',
    'Points P, Q, R lie on a circle with centre O such that ∠PQR = 100° (Ex 10.5 Q3). Four students solved for ∠OPR. Select the 100% accurate solution:',
    NULL, NULL,
    'पहले प्रतिवर्ती ∠POR = 200° निकालें, फिर 360° से घटाकर अंदर का ∠POR = 160° प्राप्त करें।', 'First compute reflex ∠POR = 200°, then interior ∠POR = 360° − 200° = 160°.',
    'प्रतिवर्ती ∠POR = 200° ⇒ अंदर ∠POR = 160°; समद्विबाहु △OPR (OP = OR) में ∠OPR = (180° − 160°)/2 = 10°।', 'Reflex ∠POR = 200° ⇒ interior ∠POR = 160°; isosceles △OPR gives ∠OPR = (180° − 160°)/2 = 10°.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "कक्षा 9 जाँच लैब: Ex 10.5 Q3 में ∠OPR की सटीक गणना",
  "scene_title_en": "Class 9 Audit Lab: Exact Computation of ∠OPR (Ex 10.5 Q3)",
  "prompt_hi": "किस छात्र ने प्रतिवर्ती कोण और समद्विबाहु त्रिभुज दोनों सही लगाए?",
  "prompt_en": "Which student used both reflex angle and isosceles triangle accurately?",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "∠POR = 100°/2 = 50° मानकर ∠OPR = 65° लिख दिया।",
      "label_en": "Halved 100° to get ∠POR = 50° and wrote ∠OPR = 65°."
    },
    {
      "id": "c2",
      "icon": "Sigma",
      "label_hi": "प्रतिवर्ती ∠POR = 200° ⇒ अंदर ∠POR = 360° − 200° = 160° ⇒ ∠OPR = (180° − 160°)/2 = 10° निकाला।",
      "label_en": "Found reflex ∠POR = 200° ⇒ interior ∠POR = 160° ⇒ ∠OPR = (180° − 160°)/2 = 10°."
    },
    {
      "id": "c3",
      "icon": "PenTool",
      "label_hi": "∠POR = 100° मानकर ∠OPR = (180° − 100°)/2 = 40° निकाल दिया।",
      "label_en": "Set ∠POR = 100° and computed ∠OPR = 40°."
    },
    {
      "id": "c4",
      "icon": "List",
      "label_hi": "OPQR को चक्रीय चतुर्भुज मानकर ∠POR = 80° और ∠OPR = 50° लिख दिया।",
      "label_en": "Treated OPQR as cyclic to write ∠POR = 80° and ∠OPR = 50°."
    }
  ],
  "correct_choice_id": "c2"
}$json$::jsonb,
    true
  ),
  (
    '10000028-0010-4000-8000-000000000007', 'bseb-9-math', 'bseb-9-math-ch10', 'अर्धवृत्त का कोण', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'अर्धवृत्त (Semicircle) में बना कोण सदैव कितने अंश का होता है?',
    'The angle subtended in a semicircle is always equal to:',
    $json$[{"key":"A","text_hi":"$90^\\circ$","text_en":"$90^\\circ$"},{"key":"B","text_hi":"$60^\\circ$","text_en":"$60^\\circ$"},{"key":"C","text_hi":"$180^\\circ$","text_en":"$180^\\circ$"},{"key":"D","text_hi":"$45^\\circ$","text_en":"$45^\\circ$"}]$json$::jsonb, 'A',
    'व्यास केंद्र पर $180^\circ$ बनाता है, उसका आधा परिधि पर बनता है।', 'A diameter subtends $180^\circ$ at the centre; halve it.',
    'अर्धवृत्त का कोण $= \frac{180^\circ}{2} = 90^\circ$।', 'Angle in a semicircle $= 180^\circ / 2 = 90^\circ$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000028-0010-4000-8000-000000000008', 'bseb-9-math', 'bseb-9-math-ch10', 'केंद्र से जीवा की लंबाई', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    '$5\text{ cm}$ त्रिज्या वाले वृत्त की एक जीवा केंद्र से $3\text{ cm}$ की दूरी पर है। उस जीवा की लंबाई क्या होगी?',
    'A chord of a circle of radius $5\text{ cm}$ is at a distance of $3\text{ cm}$ from the centre. Its length is:',
    $json$[{"key":"A","text_hi":"$4\\text{ cm}$","text_en":"$4\\text{ cm}$"},{"key":"B","text_hi":"$8\\text{ cm}$","text_en":"$8\\text{ cm}$"},{"key":"C","text_hi":"$6\\text{ cm}$","text_en":"$6\\text{ cm}$"},{"key":"D","text_hi":"$10\\text{ cm}$","text_en":"$10\\text{ cm}$"}]$json$::jsonb, 'B',
    'आधी जीवा $= \sqrt{5^2 - 3^2} = 4\text{ cm}$, फिर दुगुना करें।', 'Half-chord $= \sqrt{5^2 - 3^2} = 4\text{ cm}$, then double it.',
    'पूरी जीवा $= 2 \times \sqrt{25 - 9} = 2 \times 4 = 8\text{ cm}$।', 'Full chord $= 2 \times 4 = 8\text{ cm}$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000028-0010-4000-8000-000000000009', 'bseb-9-math', 'bseb-9-math-ch10', 'प्रमेय 10.8 परिधि कोण', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'यदि एक चाप द्वारा वृत्त के केंद्र पर अंतरित कोण $110^\circ$ है, तो वृत्त के शेष भाग के किसी बिंदु पर अंतरित कोण होगा:',
    'If an arc subtends $110^\circ$ at the centre, the angle subtended by it at any point on the remaining part of the circle is:',
    $json$[{"key":"A","text_hi":"$220^\\circ$","text_en":"$220^\\circ$"},{"key":"B","text_hi":"$70^\\circ$","text_en":"$70^\\circ$"},{"key":"C","text_hi":"$55^\\circ$","text_en":"$55^\\circ$"},{"key":"D","text_hi":"$110^\\circ$","text_en":"$110^\\circ$"}]$json$::jsonb, 'C',
    'परिधि का कोण केंद्र के कोण का आधा होता है।', 'Inscribed angle is half the central angle.',
    '$\angle APB = \frac{110^\circ}{2} = 55^\circ$।', '$\angle APB = 110^\circ / 2 = 55^\circ$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000028-0010-4000-8000-000000000010', 'bseb-9-math', 'bseb-9-math-ch10', 'चक्रीय चतुर्भुज सम्मुख कोण', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2022',
    'एक चक्रीय चतुर्भुज $ABCD$ में यदि $\angle A = 72^\circ$ है, तो $\angle C$ का मान क्या होगा?',
    'In a cyclic quadrilateral $ABCD$, if $\angle A = 72^\circ$, then $\angle C$ equals:',
    $json$[{"key":"A","text_hi":"$72^\\circ$","text_en":"$72^\\circ$"},{"key":"B","text_hi":"$98^\\circ$","text_en":"$98^\\circ$"},{"key":"C","text_hi":"$118^\\circ$","text_en":"$118^\\circ$"},{"key":"D","text_hi":"$108^\\circ$","text_en":"$108^\\circ$"}]$json$::jsonb, 'D',
    '$\angle A + \angle C = 180^\circ$ लगाएँ।', 'Use $\angle A + \angle C = 180^\circ$.',
    '$\angle C = 180^\circ - 72^\circ = 108^\circ$।', '$\angle C = 180^\circ - 72^\circ = 108^\circ$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000028-0010-4000-8000-000000000011', 'bseb-9-math', 'bseb-9-math-ch10', 'तीन असंरेख बिंदुओं से वृत्त', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2023',
    'तीन असंरेख (Non-collinear) बिंदुओं से होकर कितने वृत्त खींचे जा सकते हैं?',
    'How many circles can be drawn passing through three given non-collinear points?',
    $json$[{"key":"A","text_hi":"केवल $1$","text_en":"Only $1$"},{"key":"B","text_hi":"$2$","text_en":"$2$"},{"key":"C","text_hi":"$3$","text_en":"$3$"},{"key":"D","text_hi":"अनंत","text_en":"Infinitely many"}]$json$::jsonb, 'A',
    'प्रमेय 10.5 याद करें।', 'Recall Theorem 10.5.',
    'प्रमेय 10.5 के अनुसार तीन असंरेख बिंदुओं से ठीक $1$ अद्वितीय वृत्त गुजरता है।', 'By Theorem 10.5, exactly $1$ unique circle passes through 3 non-collinear points.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000028-0010-4000-8000-000000000012', 'bseb-9-math', 'bseb-9-math-ch10', 'जीवा की केंद्र से दूरी', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2021',
    '$13\text{ cm}$ त्रिज्या वाले वृत्त में $24\text{ cm}$ लंबी जीवा की केंद्र से लंबवत दूरी कितनी होगी?',
    'In a circle of radius $13\text{ cm}$, the perpendicular distance of a $24\text{ cm}$ chord from the centre is:',
    $json$[{"key":"A","text_hi":"$12\\text{ cm}$","text_en":"$12\\text{ cm}$"},{"key":"B","text_hi":"$5\\text{ cm}$","text_en":"$5\\text{ cm}$"},{"key":"C","text_hi":"$6\\text{ cm}$","text_en":"$6\\text{ cm}$"},{"key":"D","text_hi":"$11\\text{ cm}$","text_en":"$11\\text{ cm}$"}]$json$::jsonb, 'B',
    'आधी जीवा $= 12\text{ cm}$; $\sqrt{13^2 - 12^2}$ निकालें।', 'Half-chord $= 12\text{ cm}$; compute $\sqrt{13^2 - 12^2}$.',
    '$d = \sqrt{169 - 144} = \sqrt{25} = 5\text{ cm}$।', '$d = \sqrt{169 - 144} = 5\text{ cm}$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000028-0010-4000-8000-000000000013', 'bseb-9-math', 'bseb-9-math-ch10', 'जीवा = त्रिज्या (Ex 10.5 Q2)', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2024',
    'एक वृत्त की जीवा उसकी त्रिज्या के बराबर है। इस जीवा द्वारा **लघु चाप** के किसी बिंदु पर अंतरित कोण होगा:',
    'A chord of a circle is equal to its radius. The angle subtended by it at a point on the **minor arc** is:',
    $json$[{"key":"A","text_hi":"$30^\\circ$","text_en":"$30^\\circ$"},{"key":"B","text_hi":"$60^\\circ$","text_en":"$60^\\circ$"},{"key":"C","text_hi":"$150^\\circ$","text_en":"$150^\\circ$"},{"key":"D","text_hi":"$120^\\circ$","text_en":"$120^\\circ$"}]$json$::jsonb, 'C',
    'केंद्र पर $60^\circ \implies$ दीर्घ चाप पर $30^\circ \implies$ लघु चाप पर $180^\circ - 30^\circ$।', 'Central angle $60^\circ \implies$ major arc $30^\circ \implies$ minor arc $180^\circ - 30^\circ$.',
    'समबाहु त्रिभुज से केंद्र कोण $60^\circ$, दीर्घ चाप कोण $30^\circ$ और चक्रीय गुण से लघु चाप कोण $150^\circ$।', 'Central angle $60^\circ$, major arc $30^\circ$, minor arc $180^\circ - 30^\circ = 150^\circ$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000028-0010-4000-8000-000000000014', 'bseb-9-math', 'bseb-9-math-ch10', 'चक्रीय समांतर चतुर्भुज', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2025',
    'एक चक्रीय समांतर चतुर्भुज सदैव एक ________ होता है।',
    'A cyclic parallelogram is always a:',
    $json$[{"key":"A","text_hi":"समचतुर्भुज","text_en":"Rhombus"},{"key":"B","text_hi":"समलंब","text_en":"Trapezium"},{"key":"C","text_hi":"पतंग","text_en":"Kite"},{"key":"D","text_hi":"आयत","text_en":"Rectangle"}]$json$::jsonb, 'D',
    'सम्मुख कोण बराबर भी हैं और उनका योग $180^\circ$ भी है, अतः प्रत्येक कोण $90^\circ$ होगा।', 'Opposite angles are equal and sum to $180^\circ$, making each angle $90^\circ$.',
    '$2\angle A = 180^\circ \implies \angle A = 90^\circ$, अतः चक्रीय समांतर चतुर्भुज सदा आयत होता है।', 'Each angle becomes $90^\circ$, so it is always a rectangle.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000028-0010-4000-8000-000000000015', 'bseb-9-math', 'bseb-9-math-ch10', 'Exam Pool: Ex 10.5 Q4 समान वृत्तखंड कोण', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2024',
    'एक वृत्त में $\triangle ABC$ स्थित है जहाँ $\angle ABC = 69^\circ$ और $\angle ACB = 31^\circ$ है। उसी वृत्तखंड में स्थित बिंदु $D$ के लिए $\angle BDC$ होगा:',
    'In a circle, $\angle ABC = 69^\circ$ and $\angle ACB = 31^\circ$. For point $D$ in the same segment, $\angle BDC$ is:',
    $json$[{"key":"A","text_hi":"$80^\\circ$","text_en":"$80^\\circ$"},{"key":"B","text_hi":"$100^\\circ$","text_en":"$100^\\circ$"},{"key":"C","text_hi":"$40^\\circ$","text_en":"$40^\\circ$"},{"key":"D","text_hi":"$69^\\circ$","text_en":"$69^\\circ$"}]$json$::jsonb, 'A',
    'पहले $\triangle ABC$ में $\angle BAC = 180^\circ - (69^\circ + 31^\circ)$ निकालें।', 'Compute $\angle BAC = 180^\circ - (69^\circ + 31^\circ)$ and apply Theorem 10.9.',
    '$\angle BAC = 180^\circ - 100^\circ = 80^\circ \implies \angle BDC = \angle BAC = 80^\circ$।', '$\angle BDC = \angle BAC = 80^\circ$ (angles in the same segment).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000028-0010-4000-8000-000000000016', 'bseb-9-math', 'bseb-9-math-ch10', 'Exam Pool: चक्रीय बहिष्कोण गुण', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2023',
    'चक्रीय चतुर्भुज $ABCD$ की भुजा $DC$ को $E$ तक बढ़ाया जाता है। यदि $\angle BAD = 95^\circ$, तो बहिष्कोण $\angle BCE$ का मान होगा:',
    'Side $DC$ of cyclic quadrilateral $ABCD$ is produced to $E$. If $\angle BAD = 95^\circ$, then exterior angle $\angle BCE$ is:',
    $json$[{"key":"A","text_hi":"$85^\\circ$","text_en":"$85^\\circ$"},{"key":"B","text_hi":"$95^\\circ$","text_en":"$95^\\circ$"},{"key":"C","text_hi":"$105^\\circ$","text_en":"$105^\\circ$"},{"key":"D","text_hi":"$90^\\circ$","text_en":"$90^\\circ$"}]$json$::jsonb, 'B',
    'चक्रीय चतुर्भुज का बहिष्कोण अंतःसम्मुख कोण के बराबर होता है।', 'Exterior angle of a cyclic quadrilateral equals the interior opposite angle.',
    '$\angle BCE = \angle BAD = 95^\circ$।', '$\angle BCE = \angle BAD = 95^\circ$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000028-0010-4000-8000-000000000017', 'bseb-9-math', 'bseb-9-math-ch10', 'Exam Pool: दो प्रतिच्छेदी वृत्तों की उभयनिष्ठ जीवा', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2022',
    '$5\text{ cm}$ तथा $3\text{ cm}$ त्रिज्या वाले दो वृत्त दो बिंदुओं पर प्रतिच्छेद करते हैं और उनके केंद्रों के बीच की दूरी $4\text{ cm}$ है। उभयनिष्ठ जीवा की लंबाई होगी:',
    'Two circles of radii $5\text{ cm}$ and $3\text{ cm}$ intersect at two points and the distance between their centres is $4\text{ cm}$. The common chord length is:',
    $json$[{"key":"A","text_hi":"$3\\text{ cm}$","text_en":"$3\\text{ cm}$"},{"key":"B","text_hi":"$4\\text{ cm}$","text_en":"$4\\text{ cm}$"},{"key":"C","text_hi":"$6\\text{ cm}$","text_en":"$6\\text{ cm}$"},{"key":"D","text_hi":"$8\\text{ cm}$","text_en":"$8\\text{ cm}$"}]$json$::jsonb, 'C',
    '$3^2 + 4^2 = 5^2$ होने से उभयनिष्ठ जीवा छोटे वृत्त का व्यास बन जाती है।', 'Since $3^2 + 4^2 = 5^2$, the common chord is the diameter of the $3\text{ cm}$ circle.',
    'उभयनिष्ठ जीवा $= 2 \times 3 = 6\text{ cm}$ (Ex 10.4 Q1)।', 'Common chord $= 2 \times 3 = 6\text{ cm}$ (Ex 10.4 Q1).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000028-0010-4000-8000-000000000018', 'bseb-9-math', 'bseb-9-math-ch10', 'Exam Pool: Ex 10.5 Q5 कोण गणना', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2025',
    'एक वृत्त पर चार बिंदु $A, B, C, D$ हैं। $AC$ और $BD$ बिंदु $E$ पर इस प्रकार प्रतिच्छेद करते हैं कि $\angle BEC = 130^\circ$ और $\angle ECD = 20^\circ$ है। $\angle BAC$ का मान होगा:',
    'Points $A, B, C, D$ lie on a circle; $AC$ and $BD$ intersect at $E$ such that $\angle BEC = 130^\circ$ and $\angle ECD = 20^\circ$. Find $\angle BAC$:',
    $json$[{"key":"A","text_hi":"$150^\\circ$","text_en":"$150^\\circ$"},{"key":"B","text_hi":"$70^\\circ$","text_en":"$70^\\circ$"},{"key":"C","text_hi":"$90^\\circ$","text_en":"$90^\\circ$"},{"key":"D","text_hi":"$110^\\circ$","text_en":"$110^\\circ$"}]$json$::jsonb, 'D',
    '$\triangle ECD$ में बहिष्कोण $\angle BEC = \angle EDC + \angle ECD$ लगाएँ।', 'Use exterior angle $\angle BEC = \angle EDC + \angle ECD$ in $\triangle ECD$.',
    '$\angle EDC = 130^\circ - 20^\circ = 110^\circ \implies \angle BAC = \angle BDC = 110^\circ$।', '$\angle BAC = \angle BDC = 130^\circ - 20^\circ = 110^\circ$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000028-0010-4000-8000-000000000019', 'bseb-9-math', 'bseb-9-math-ch10', 'लघु उत्तरीय (2 अंक): चक्रीय समांतर चतुर्भुज आयत है (Ex 10.5 Q12)', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2024',
    'सिद्ध कीजिए कि एक चक्रीय समांतर चतुर्भुज सदैव एक आयत होता है।',
    'Prove that a cyclic parallelogram is always a rectangle.',
    NULL, NULL,
    'समांतर चतुर्भुज के सम्मुख कोण बराबर होते हैं और चक्रीय चतुर्भुज में उनका योग $180^\circ$ होता है।', 'Opposite angles of a parallelogram are equal and in a cyclic quadrilateral sum to $180^\circ$.',
    NULL, NULL,
    '1. **दो गुणों के समीकरण:** मान लीजिए $ABCD$ एक चक्रीय समांतर चतुर्भुज है।
   - चूँकि $ABCD$ समांतर चतुर्भुज है: $\angle A = \angle C$ ... (i)
   - चूँकि $ABCD$ चक्रीय चतुर्भुज है: $\angle A + \angle C = 180^\circ$ ... (ii)
2. **निष्कर्ष:** (i) का मान (ii) में रखने पर:
   $$\angle A + \angle A = 180^\circ \implies 2\angle A = 180^\circ \implies \angle A = 90^\circ$$
   चूँकि समांतर चतुर्भुज का एक कोण समकोण ($90^\circ$) है, अतः $ABCD$ एक **आयत** है (इति सिद्धम्)।', '1. **Two properties:** Let $ABCD$ be a cyclic parallelogram. Opposite angles of a parallelogram are equal ($\angle A = \angle C$), and opposite angles of a cyclic quadrilateral are supplementary ($\angle A + \angle C = 180^\circ$).
2. **Conclusion:** Substituting gives $2\angle A = 180^\circ \implies \angle A = 90^\circ$. A parallelogram with one right angle is a **rectangle** (Hence Proved).',
    $json$[{"cue_hi":"समांतर चतुर्भुज: ∠A = ∠C | चक्रीय: ∠A + ∠C = 180°","cue_en":"Parallelogram: ∠A = ∠C | Cyclic: ∠A + ∠C = 180°"},{"cue_hi":"2∠A = 180° ⇒ ∠A = 90° ⇒ आयत सिद्ध!","cue_en":"2∠A = 180° ⇒ ∠A = 90° ⇒ Rectangle!"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"समांतर चतुर्भुज (∠A = ∠C) और चक्रीय नियम (∠A + ∠C = 180°) लिखना","criterion_en":"Stating ∠A = ∠C and ∠A + ∠C = 180° with reasons"},{"step_no":2,"marks":1,"criterion_hi":"∠A = 90° प्राप्त कर ABCD को आयत सिद्ध करना","criterion_en":"Solving ∠A = 90° and concluding ABCD is a rectangle"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000028-0010-4000-8000-000000000020', 'bseb-9-math', 'bseb-9-math-ch10', 'दीर्घ उत्तरीय (5 अंक): प्रमेय 10.8 की संपूर्ण उपपत्ति', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2025',
    'सिद्ध कीजिए कि एक चाप द्वारा वृत्त के केंद्र पर अंतरित कोण, वृत्त के शेष भाग के किसी बिंदु पर अंतरित कोण का दुगुना होता है (प्रमेय 10.8)।',
    'Prove that the angle subtended by an arc at the centre is double the angle subtended by it at any point on the remaining part of the circle (Theorem 10.8).',
    NULL, NULL,
    'बिंदु $P$ को केंद्र $O$ से मिलाकर आगे $M$ तक बढ़ाएँ तथा $\triangle OAP$ और $\triangle OBP$ में बहिष्कोण प्रमेय लगाएँ।', 'Join $PO$ and produce to $M$; apply isosceles triangle and exterior angle theorem to $\triangle OAP$ and $\triangle OBP$.',
    NULL, NULL,
    '1. **दिया है तथा सिद्ध करना है:** केंद्र $O$ वाले वृत्त में चाप $AB$ केंद्र पर $\angle AOB$ तथा शेष परिधि के बिंदु $P$ पर $\angle APB$ अंतरित करता है। सिद्ध करना है: $\angle AOB = 2\angle APB$।
2. **रचना:** $P$ को $O$ से मिलाकर आगे बिंदु $M$ तक बढ़ाइए।
3. **उपपत्ति ($\triangle OAP$ तथा $\triangle OBP$ में):**
   - $\triangle OAP$ में $OA = OP$ (एक ही वृत्त की त्रिज्याएँ) $\implies \angle OAP = \angle OPA$।
   - बहिष्कोण प्रमेय से: $\angle AOM = \angle OAP + \angle OPA = 2\angle OPA$ ... (i)
   - इसी प्रकार $\triangle OBP$ में $OB = OP \implies \angle OBP = \angle OPB$, तथा बहिष्कोण $\angle BOM = 2\angle OPB$ ... (ii)
4. **निष्कर्ष:** समीकरण (i) व (ii) को जोड़ने पर (तथा अर्धवृत्त व दीर्घ चाप स्थितियों में प्रतिवर्ती कोण सहित):
   $$\angle AOM + \angle BOM = 2(\angle OPA + \angle OPB) \implies \angle AOB = 2\angle APB$$ (इति सिद्धम्)', '1. **Given & To Prove:** Arc $AB$ subtends $\angle AOB$ at centre $O$ and $\angle APB$ at point $P$ on remaining circle. Prove $\angle AOB = 2\angle APB$.
2. **Construction:** Join $PO$ and extend to point $M$.
3. **Proof:** In $\triangle OAP$, $OA = OP$ (radii) $\implies \angle OAP = \angle OPA$. By exterior angle theorem, $\angle AOM = 2\angle OPA$ ... (i). Similarly in $\triangle OBP$, $\angle BOM = 2\angle OPB$ ... (ii).
4. **Conclusion:** Adding (i) and (ii) gives $\angle AOM + \angle BOM = 2(\angle OPA + \angle OPB) \implies \angle AOB = 2\angle APB$ (holding for minor arc, semicircle, and major arc with reflex angle).',
    $json$[{"cue_hi":"रचना: PO को मिलाकर M तक बढ़ाएँ","cue_en":"Construction: Join PO and extend to M"},{"cue_hi":"OA = OP ⇒ बहिष्कोण ∠AOM = 2∠OPA","cue_en":"OA = OP ⇒ exterior ∠AOM = 2∠OPA"},{"cue_hi":"OB = OP ⇒ बहिष्कोण ∠BOM = 2∠OPB; दोनों को जोड़ें ⇒ ∠AOB = 2∠APB","cue_en":"Add both equations ⇒ ∠AOB = 2∠APB"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"परकार से स्वच्छ चित्र, दिया है, सिद्ध करना है व रचना (PO को M तक बढ़ाना)","criterion_en":"Clean compass diagram, Given, To Prove, and Construction (extend PO to M)"},{"step_no":2,"marks":1.5,"criterion_hi":"△OAP में OA = OP तथा बहिष्कोण प्रमेय से ∠AOM = 2∠OPA सिद्ध करना","criterion_en":"Proving ∠AOM = 2∠OPA via isosceles △OAP and exterior angle theorem"},{"step_no":3,"marks":1.5,"criterion_hi":"△OBP में ∠BOM = 2∠OPB प्राप्त करना","criterion_en":"Deriving ∠BOM = 2∠OPB in △OBP"},{"step_no":4,"marks":1,"criterion_hi":"दोनों समीकरण जोड़कर ∠AOB = 2∠APB निष्कर्ष लिखना","criterion_en":"Adding both equations to conclude ∠AOB = 2∠APB"}]$json$::jsonb,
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
-- CHAPTER 11: BSEB-9-MATH-CH11 — Constructions
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-9-math-ch11',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: रचनाएँ (केवल पटरी और परकार — 5 अंक पक्के!)",
  "title_en": "30-Second Mindmap: Constructions (Ruler & Compass Only — 5 Marks!)",
  "read_time_seconds": 30,
  "central_node": {
    "id": "m9-11-root",
    "label_hi": "ज्यामितीय रचनाएँ (अध्याय 11)",
    "label_en": "Constructions (Ch 11)",
    "subtitle_hi": "चाँदा नहीं! केवल पटरी + परकार + लंब समद्विभाजक = पूर्ण 5 अंक!",
    "subtitle_en": "No Protractor! Ruler + Compass + Perpendicular Bisector = Full 5 Marks!"
  },
  "branches": [
    {
      "id": "m9-11-b1",
      "label_hi": "1. दो मूलभूत रचनाएँ (Ex 11.1)",
      "label_en": "1. Two Core Constructions",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "m9-11-b1a",
          "label_hi": "लंब समद्विभाजक: आधे से अधिक त्रिज्या लेकर ऊपर-नीचे चाप काटें",
          "label_en": "Perpendicular bisector: arcs above & below with radius > AB/2"
        },
        {
          "id": "m9-11-b1b",
          "label_hi": "कोण समद्विभाजक: दो भुजाओं के चाप-बिंदुओं से समान चाप काटें",
          "label_en": "Angle bisector: equal arcs from the two arm intersections"
        }
      ]
    },
    {
      "id": "m9-11-b2",
      "label_hi": "2. मानक कोण वृक्ष (15° गुणज)",
      "label_en": "2. Standard Angles Tree",
      "color": "#047857",
      "formula_latex": "60^\\circ \\to 30^\\circ \\to 15^\\circ; \\qquad 90^\\circ \\to 45^\\circ \\to 22.5^\\circ",
      "children": [
        {
          "id": "m9-11-b2a",
          "label_hi": "पहला चाप = 60°, दूसरा = 120°, दोनों का समद्विभाजक = 90°",
          "label_en": "1st arc = 60°, 2nd arc = 120°, bisector of 60° & 120° = 90°"
        },
        {
          "id": "m9-11-b2b",
          "label_hi": "75° = (60°+90°)/2 | 105° = (90°+120°)/2 | 135° = (90°+180°)/2",
          "label_en": "75° = avg(60°,90°) | 105° = avg(90°,120°) | 135° = avg(90°,180°)"
        }
      ]
    },
    {
      "id": "m9-11-b3",
      "label_hi": "3. त्रिभुज रचना: योग व अंतर (Type 1 & 2)",
      "label_en": "3. Triangle: Sum & Difference (Types 1 & 2)",
      "color": "#B45309",
      "formula_latex": "AD = AC \\implies AB + AC = BD; \\qquad |AB - AC| = BD",
      "children": [
        {
          "id": "m9-11-b3a",
          "label_hi": "योग (AB + AC): किरण पर BD = योग काटें → DC का लंब समद्विभाजक खींचें",
          "label_en": "Sum (AB + AC): cut BD = sum on ray → perpendicular bisector of DC"
        },
        {
          "id": "m9-11-b3b",
          "label_hi": "अंतर: AB > AC तो ऊपर किरण पर BD काटें; AC > AB तो नीचे विपरीत किरण पर!",
          "label_en": "Difference: AB > AC cuts BD above; AC > AB cuts BD on opposite ray below!"
        }
      ]
    },
    {
      "id": "m9-11-b4",
      "label_hi": "4. त्रिभुज रचना: परिमाप (Type 3)",
      "label_en": "4. Triangle: Perimeter Type 3",
      "color": "#7C3AED",
      "formula_latex": "\\angle LXY = \\frac{\\angle B}{2}, \\qquad \\angle MYX = \\frac{\\angle C}{2}",
      "children": [
        {
          "id": "m9-11-b4a",
          "label_hi": "XY = परिमाप खींचें, सिरों पर ∠B/2 व ∠C/2 बनाकर शीर्ष A पाएँ",
          "label_en": "Draw XY = perimeter, construct ∠B/2 & ∠C/2 at ends to locate A"
        },
        {
          "id": "m9-11-b4b",
          "label_hi": "AX और AY के लंब समद्विभाजक XY को क्रमशः B व C पर काटेंगे!",
          "label_en": "Perpendicular bisectors of AX and AY intersect XY at B and C!"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "math9-11-sec1-bisectors",
    "order": 1,
    "heading_hi": "1. रेखाखंड का लंब समद्विभाजक और कोण समद्विभाजक (मूलभूत रचनाएँ)",
    "heading_en": "1. Perpendicular Bisector of a Segment & Angle Bisector (Core Tools)",
    "analogy_hi": "बिहार के गाँव में जब **राजमिस्त्री (Mason)** घर की नींव का ठीक $90^circ$ कोना या दीवार का ठीक बीचों-बीच का बिंदु निकालता है, तो उसके पास चाँदा नहीं होता — वह केवल **रस्सी (परकार)** से दोनों कोनों से बराबर दूरी के दो चाप काटकर सीधी रेखा खींच देता है! वही ज्यामिति का **लंब समद्विभाजक (Perpendicular Bisector)** है — और अध्याय 11 की हर बड़ी त्रिभुज रचना इसी एक जादुई औज़ार पर टिकी है!",
    "analogy_en": "When a village mason in Bihar marks an exact $90^circ$ house corner or the exact midpoint of a foundation wall without a protractor, he uses a stretched string (compass) to strike two equal intersecting arcs from both ends! That exact tool — the **Perpendicular Bisector** — powers every single triangle construction in Chapter 11!",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "रेखाखंड AB का लंब समद्विभाजक PQ (त्रिज्या > AB/2 से दोनों ओर चाप)",
      "title_en": "Perpendicular Bisector PQ of Segment AB (Radius > AB/2)",
      "caption_hi": "A और B से AB के आधे से अधिक त्रिज्या लेकर ऊपर (P) और नीचे (Q) चाप काटें। PQ मिलाने पर AM = MB और ∠PMB = 90° बनता है।",
      "caption_en": "With radius > AB/2 from A and B, draw intersecting arcs at P and Q. Line PQ guarantees AM = MB and ∠PMB = 90°.",
      "viewBox": "0 0 640 270",
      "elements": [
        {
          "kind": "line",
          "x1": 140,
          "y1": 135,
          "x2": 500,
          "y2": 135,
          "stroke": "#1E3A8A",
          "strokeWidth": 3
        },
        {
          "kind": "line",
          "x1": 320,
          "y1": 28,
          "x2": 320,
          "y2": 242,
          "stroke": "#DC2626",
          "strokeWidth": 2.5
        },
        {
          "kind": "path",
          "d": "M 270 68 A 200 200 0 0 1 370 68",
          "fill": "none",
          "stroke": "#047857",
          "strokeWidth": 2,
          "dashed": true
        },
        {
          "kind": "path",
          "d": "M 270 202 A 200 200 0 0 0 370 202",
          "fill": "none",
          "stroke": "#047857",
          "strokeWidth": 2,
          "dashed": true
        },
        {
          "kind": "path",
          "d": "M 290 42 A 210 210 0 0 1 350 86",
          "fill": "none",
          "stroke": "#B45309",
          "strokeWidth": 2
        },
        {
          "kind": "path",
          "d": "M 350 42 A 210 210 0 0 0 290 86",
          "fill": "none",
          "stroke": "#B45309",
          "strokeWidth": 2
        },
        {
          "kind": "path",
          "d": "M 290 228 A 210 210 0 0 0 350 184",
          "fill": "none",
          "stroke": "#B45309",
          "strokeWidth": 2
        },
        {
          "kind": "path",
          "d": "M 350 228 A 210 210 0 0 1 290 184",
          "fill": "none",
          "stroke": "#B45309",
          "strokeWidth": 2
        },
        {
          "kind": "rect",
          "x": 320,
          "y": 121,
          "width": 14,
          "height": 14,
          "fill": "none",
          "stroke": "#DC2626",
          "strokeWidth": 2
        },
        {
          "kind": "circle",
          "cx": 140,
          "cy": 135,
          "r": 4,
          "fill": "#1E3A8A"
        },
        {
          "kind": "circle",
          "cx": 500,
          "cy": 135,
          "r": 4,
          "fill": "#1E3A8A"
        },
        {
          "kind": "circle",
          "cx": 320,
          "cy": 135,
          "r": 4,
          "fill": "#DC2626"
        },
        {
          "kind": "label",
          "x": 128,
          "y": 142,
          "text_hi": "A",
          "text_en": "A",
          "fill": "#1E3A8A",
          "fontSize": 14,
          "anchor": "end",
          "bold": true
        },
        {
          "kind": "label",
          "x": 512,
          "y": 142,
          "text_hi": "B",
          "text_en": "B",
          "fill": "#1E3A8A",
          "fontSize": 14,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "label",
          "x": 334,
          "y": 42,
          "text_hi": "P",
          "text_en": "P",
          "fill": "#DC2626",
          "fontSize": 14,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "label",
          "x": 334,
          "y": 238,
          "text_hi": "Q",
          "text_en": "Q",
          "fill": "#DC2626",
          "fontSize": 14,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "label",
          "x": 342,
          "y": 154,
          "text_hi": "M (90°, AM = MB)",
          "text_en": "M (90°, AM = MB)",
          "fill": "#DC2626",
          "fontSize": 12,
          "anchor": "start",
          "bold": true
        }
      ]
    },
    "concept_md_hi": "### 1. रेखाखंड $AB$ का लंब समद्विभाजक खींचने के 3 चरण\n1. $A$ और $B$ को केंद्र मानकर तथा $\\frac{1}{2}AB$ से **अधिक त्रिज्या** लेकर रेखाखंड $AB$ के दोनों ओर चाप लगाएँ जो क्रमशः $P$ और $Q$ पर प्रतिच्छेद करें।\n2. पटरी से $P$ और $Q$ को मिलाएँ; रेखा $PQ$, $AB$ को बिंदु $M$ पर काटती है।\n3. **औचित्य (Justification):** $PA = PB$ और $QA = QB$ तथा $PQ$ उभयनिष्ठ $\\implies \\triangle PAQ \\cong \\triangle PBQ$ (SSS) $\\implies \\angle APM = \\angle BPM \\implies \\triangle PAM \\cong \\triangle PBM$ (SAS) $\\implies AM = MB$ तथा $\\angle PMA = \\angle PMB = 90^\\circ$।\n\n### 2. किसी कोण $\\angle ABC$ का समद्विभाजक खींचने के 3 चरण\n1. $B$ को केंद्र मानकर किसी सुविधाजनक त्रिज्या से चाप लगाएँ जो $BA$ को $E$ पर और $BC$ को $D$ पर काटे।\n2. $D$ व $E$ को केंद्र मानकर $\\frac{1}{2}DE$ से अधिक समान त्रिज्या से अंदर की ओर चाप काटें जो $F$ पर मिलें।\n3. किरण $BF$ खींचें — यही अभीष्ट कोण समद्विभाजक है ($\\triangle BDF \\cong \\triangle BEF$ SSS से)!",
    "concept_md_en": "### 1. Perpendicular Bisector of Segment $AB$\n1. With centres $A$ and $B$ and radius strictly $> \\frac{1}{2}AB$, draw arcs on both sides intersecting at $P$ and $Q$.\n2. Join $PQ$ meeting $AB$ at $M$.\n3. **Justification:** $\\triangle PAQ \\cong \\triangle PBQ$ (SSS) $\\implies \\triangle PAM \\cong \\triangle PBM$ (SAS) $\\implies AM = MB$ and $\\angle PMA = 90^\\circ$.\n\n### 2. Angle Bisector of $\\angle ABC$\n1. Draw an arc from $B$ cutting $BA$ at $E$ and $BC$ at $D$.\n2. Draw equal arcs from $D$ and $E$ (radius $> \\frac{1}{2}DE$) intersecting at $F$.\n3. Ray $BF$ bisects $\\angle ABC$ (by SSS congruence of $\\triangle BDF$ and $\\triangle BEF$).",
    "exam_tip_hi": "लंब समद्विभाजक की सबसे महत्त्वपूर्ण विशेषता: **लंब समद्विभाजक का हर बिंदु रेखाखंड के दोनों सिरों से ठीक बराबर दूरी ($PA = PB$) पर होता है!** यही गुण त्रिभुज रचना के तीनों प्रकारों में काम आता है।",
    "exam_tip_en": "Remember the superpower of a perpendicular bisector: **every point on it is equidistant from both endpoints ($PA = PB$)** — this justifies all 3 triangle constructions!",
    "glossary_terms": [
      {
        "term_hi": "लंब समद्विभाजक",
        "term_en": "Perpendicular Bisector",
        "pronunciation_hi": "लंब सम-द्वि-भा-जक",
        "definition_hi": "वह रेखा जो किसी रेखाखंड के मध्य-बिंदु से $90^\\circ$ का कोण बनाती हुई गुजरती है।",
        "definition_en": "A line passing through the midpoint of a segment at $90^\\circ$ to it."
      },
      {
        "term_hi": "कोण समद्विभाजक",
        "term_en": "Angle Bisector",
        "pronunciation_hi": "को-ण सम-द्वि-भा-जक",
        "definition_hi": "शीर्ष से जाने वाली वह किरण जो दिए गए कोण को दो बराबर कोणों में विभाजित करती है।",
        "definition_en": "A ray from the vertex dividing an angle into two equal halves."
      }
    ],
    "quick_check": {
      "q_hi": "रेखाखंड $AB = 8\\text{ cm}$ का लंब समद्विभाजक खींचने के लिए परकार की त्रिज्या कम-से-कम कितनी से अधिक रखनी चाहिए?",
      "q_en": "To draw the perpendicular bisector of $AB = 8\\text{ cm}$, the compass radius must be strictly greater than what length?",
      "answer_hi": "$\\frac{8}{2} = 4\\text{ cm}$ से अधिक (जैसे $5\\text{ cm}$ या $5.5\\text{ cm}$)।",
      "answer_en": "Strictly greater than $\\frac{8}{2} = 4\\text{ cm}$ (e.g. $5\\text{ cm}$)."
    }
  },
  {
    "id": "math9-11-sec2-angles",
    "order": 2,
    "heading_hi": "2. केवल पटरी व परकार से मानक कोणों (60°, 90°, 45°, 30°, 75°, 105°, 135°) की रचना",
    "heading_en": "2. Ruler & Compass Construction of Standard Angles (60°, 90°, 45°, 30°, 75°, 105°, 135°)",
    "analogy_hi": "परकार से कोण बनाना बिल्कुल **लकड़ी को आधा-आधा काटने** जैसा है! पहले एक ही त्रिज्या के चाप से समबाहु त्रिभुज बनाकर **$60^\\circ$** और **$120^\\circ$** मिलते हैं। फिर आप जिन दो कोणों का समद्विभाजन (औसत) करते हैं, ठीक उनके बीच का नया कोण मिल जाता है — जैसे $60^\\circ$ और $120^\\circ$ के बीच **$90^\\circ$**, और $60^\\circ$ व $90^\\circ$ के बीच **$75^\\circ$**!",
    "analogy_en": "Constructing angles with a compass works like **repeated halving**! One equal-radius arc creates an equilateral triangle giving **$60^\\circ$** and **$120^\\circ$**. Bisecting any two angles gives their exact midpoint: midpoint of $60^\\circ$ and $120^\\circ$ is **$90^\\circ$**, and midpoint of $60^\\circ$ and $90^\\circ$ is **$75^\\circ$**!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "केवल पटरी और परकार से बनने वाले सभी मानक कोणों की रचना-तालिका (Ex 11.1)",
      "title_en": "Complete Ruler-and-Compass Angle Construction Chart (Ex 11.1)",
      "headers_hi": [
        "कोण का मान",
        "रचना का सूत्र (औसत / समद्विभाजन)",
        "रचना के मुख्य चरण"
      ],
      "headers_en": [
        "Target Angle",
        "Bisection Formula",
        "Core Compass Steps"
      ],
      "rows": [
        {
          "cells_hi": [
            "60° (मूल कोण)",
            "समबाहु त्रिभुज का कोण",
            "किरण पर चाप खींचें; उसी त्रिज्या से पहला कट 60° देता है"
          ],
          "cells_en": [
            "60° (Base Angle)",
            "Equilateral triangle angle",
            "Draw arc from vertex; 1st cut with same radius = 60°"
          ]
        },
        {
          "cells_hi": [
            "120°",
            "60° + 60°",
            "60° के बिंदु से उसी त्रिज्या का दूसरा कट 120° देता है"
          ],
          "cells_en": [
            "120°",
            "60° + 60°",
            "2nd equal-radius cut from 60° mark gives 120°"
          ]
        },
        {
          "cells_hi": [
            "90° (समकोण)",
            "(60° + 120°) / 2",
            "60° और 120° के बिंदुओं से ऊपर चाप काटकर मिलाएँ"
          ],
          "cells_en": [
            "90° (Right Angle)",
            "(60° + 120°) / 2",
            "Bisect the gap between 60° and 120° marks"
          ]
        },
        {
          "cells_hi": [
            "30° और 15°",
            "60°/2 = 30°; 30°/2 = 15°",
            "0° व 60° का समद्विभाजन 30°, पुनः समद्विभाजन 15° देता है"
          ],
          "cells_en": [
            "30° and 15°",
            "60°/2 = 30°; 30°/2 = 15°",
            "Bisect 0°–60° for 30°, then bisect 0°–30° for 15°"
          ]
        },
        {
          "cells_hi": [
            "45° और 22.5°",
            "90°/2 = 45°; 45°/2 = 22.5°",
            "पहले 90° बनाएँ, उसका आधा 45° और पुनः आधा 22.5° करें"
          ],
          "cells_en": [
            "45° and 22.5°",
            "90°/2 = 45°; 45°/2 = 22.5°",
            "Construct 90°, bisect for 45°, bisect again for 22.5°"
          ]
        },
        {
          "cells_hi": [
            "75°",
            "(60° + 90°) / 2",
            "60° और 90° के बीच का कोण समद्विभाजित करें"
          ],
          "cells_en": [
            "75°",
            "(60° + 90°) / 2",
            "Bisect the angle between 60° and 90°"
          ]
        },
        {
          "cells_hi": [
            "105°",
            "(90° + 120°) / 2",
            "90° और 120° के बीच का कोण समद्विभाजित करें"
          ],
          "cells_en": [
            "105°",
            "(90° + 120°) / 2",
            "Bisect the angle between 90° and 120°"
          ]
        },
        {
          "cells_hi": [
            "135°",
            "(90° + 180°) / 2",
            "90° और सीधी रेखा के 180° (या 120° व 150°) का समद्विभाजन करें"
          ],
          "cells_en": [
            "135°",
            "(90° + 180°) / 2",
            "Bisect between 90° and 180° (or between 120° and 150°)"
          ]
        }
      ]
    },
    "concept_md_hi": "### OMR का प्रसिद्ध प्रश्न: \"कौन-सा कोण केवल पटरी व परकार से नहीं बन सकता?\"\n- कक्षा 9 स्तर पर हम $15^\\circ$ के गुणज ($15^\\circ, 30^\\circ, 45^\\circ, 60^\\circ, 75^\\circ, 90^\\circ, 105^\\circ, 120^\\circ, 135^\\circ, 150^\\circ$) और उनके आधे ($22.5^\\circ, 37.5^\\circ, 67.5^\\circ$) आसानी से बनाते हैं।\n- परंतु **$20^\\circ, 40^\\circ, 50^\\circ, 70^\\circ, 80^\\circ$** जैसे कोण (जो $15^\\circ$ या उसके आधे से संबंधित नहीं हैं) सामान्य पटरी-परकार रचना से **नहीं** बनाए जाते (क्योंकि $60^\\circ$ का त्रिभाजन केवल पटरी-परकार से असंभव है)!",
    "concept_md_en": "### Classic OMR Question: \"Which Angle Cannot Be Constructed by Ruler & Compass?\"\n- Multiples of $15^\\circ$ ($15^\\circ, 30^\\circ, 45^\\circ, 60^\\circ, 75^\\circ, 90^\\circ, 105^\\circ, 120^\\circ, 135^\\circ$) and their halves ($22.5^\\circ, 37.5^\\circ$) are directly constructible.\n- Angles like **$20^\\circ, 40^\\circ, 50^\\circ, 70^\\circ, 80^\\circ$** are NOT constructible by ruler and compass alone (trisecting $60^\\circ$ is impossible).",
    "exam_tip_hi": "परीक्षा में $75^\\circ$ या $105^\\circ$ बनाते समय $60^\\circ$, $90^\\circ$ और $120^\\circ$ की सहायक रेखाओं को **बिंदुदार (Dotted)** रखें और अंतिम अभीष्ट किरण को गहरी (Dark) खींचें!",
    "exam_tip_en": "Draw helper rays ($60^\\circ, 90^\\circ, 120^\\circ$) as dotted lines and make the final required ray dark and clear!",
    "glossary_terms": [
      {
        "term_hi": "समबाहु त्रिभुज विधि",
        "term_en": "Equilateral Triangle Method",
        "pronunciation_hi": "सम-बा-हु त्रि-भुज वि-धि",
        "definition_hi": "समान त्रिज्या के दो चापों से $60^\\circ$ का कोण बनाने की मूल परकार विधि।",
        "definition_en": "The fundamental compass method creating $60^\\circ$ via three equal radii."
      },
      {
        "term_hi": "रचना के चरण",
        "term_en": "Steps of Construction",
        "pronunciation_hi": "र-च-ना के च-रण",
        "definition_hi": "चित्र बनाने के क्रमिक लिखित निर्देश, जिन पर BSEB परीक्षा में अलग से अंक मिलते हैं।",
        "definition_en": "Ordered written steps describing the drawing, carrying dedicated exam marks."
      }
    ],
    "quick_check": {
      "q_hi": "केवल पटरी और परकार से $105^\\circ$ का कोण किन दो कोणों को समद्विभाजित करके बनाया जाता है?",
      "q_en": "Which two angles are bisected to construct $105^\\circ$ using ruler and compass?",
      "answer_hi": "$90^\\circ$ और $120^\\circ$ का समद्विभाजन ($\\frac{90^\\circ + 120^\\circ}{2} = 105^\\circ$)।",
      "answer_en": "Bisecting $90^\\circ$ and $120^\\circ$ ($\\frac{90^\\circ + 120^\\circ}{2} = 105^\\circ$)."
    }
  },
  {
    "id": "math9-11-sec3-triangles",
    "order": 3,
    "heading_hi": "3. त्रिभुज रचना के तीनों प्रकार (योग, अंतर एवं परिमाप — Ex 11.2)",
    "heading_en": "3. All Three Types of Triangle Constructions (Sum, Difference & Perimeter — Ex 11.2)",
    "analogy_hi": "सोचिए एक त्रिभुजाकार पतंग $\\triangle ABC$ बनानी है, लेकिन आपको अलग-अलग भुजाएँ न देकर **बाँस की कुल लंबाई ($AB + AC$ या $AB + BC + CA$)** दे दी गई है। आप पूरी लंबाई की सीधी छड़ी ($BD$ या $XY$) खींचते हैं और फिर **लंब समद्विभाजक** से ठीक उस जगह मोड़ देते हैं जहाँ दोनों भुजाएँ बराबर होकर त्रिभुज को बंद कर देती हैं!",
    "analogy_en": "Imagine building a triangular kite frame $\\triangle ABC$ when you only know the combined bamboo length ($AB + AC$ or perimeter $AB + BC + CA$). You lay out the full length as a straight segment ($BD$ or $XY$), then fold it at the exact point found by a **perpendicular bisector** so the triangle closes perfectly!",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "NCERT Ex 11.2 — त्रिभुज रचना के तीनों प्रकारों का 4-चरण निर्णय फ़्लोचार्ट",
      "title_en": "NCERT Ex 11.2 — Decision Flowchart for All 3 Triangle Construction Types",
      "direction": "TB",
      "steps": [
        {
          "id": "m11s1",
          "label_hi": "प्रकार 1 (योग दिया है: BC, ∠B और AB + AC)",
          "label_en": "Type 1 (Sum given: BC, ∠B & AB + AC)",
          "detail_hi": "BC खींचें → ∠CBX = ∠B बनाएँ → BX पर BD = AB + AC काटें → DC मिलाएँ → DC का लंब समद्विभाजक BX को A पर काटेगा → AC मिलाएँ!",
          "detail_en": "Draw BC → construct ∠CBX = ∠B → cut BD = AB + AC on BX → join DC → perpendicular bisector of DC cuts BX at A → join AC!",
          "accent": "indigo"
        },
        {
          "id": "m11s2",
          "label_hi": "प्रकार 2A (अंतर AB > AC: BC, ∠B और AB − AC)",
          "label_en": "Type 2A (Difference AB > AC: BC, ∠B & AB − AC)",
          "detail_hi": "BC खींचें → ऊपर किरण BX पर BD = AB − AC काटें → DC मिलाएँ → DC का लंब समद्विभाजक BX को A पर काटेगा!",
          "detail_en": "Draw BC → cut BD = AB − AC on ray BX (above) → join DC → perpendicular bisector of DC meets BX at A!",
          "accent": "emerald"
        },
        {
          "id": "m11s3",
          "label_hi": "प्रकार 2B (अंतर AC > AB: BC, ∠B और AC − AB)",
          "label_en": "Type 2B (Difference AC > AB: BC, ∠B & AC − AB)",
          "detail_hi": "किरण BX को नीचे विपरीत दिशा BX' में बढ़ाएँ → नीचे BD = AC − AB काटें → DC मिलाएँ → DC का लंब समद्विभाजक ऊपर BX को A पर काटेगा!",
          "detail_en": "Extend ray BX downward to opposite ray BX' → cut BD = AC − AB below → join DC → perp. bisector of DC meets BX at A!",
          "accent": "amber"
        },
        {
          "id": "m11s4",
          "label_hi": "प्रकार 3 (परिमाप दिया है: XY = AB+BC+CA, ∠B और ∠C)",
          "label_en": "Type 3 (Perimeter given: XY = AB+BC+CA, ∠B & ∠C)",
          "detail_hi": "XY = परिमाप खींचें → X पर ∠B/2 व Y पर ∠C/2 बनाकर प्रतिच्छेद बिंदु A पाएँ → AX व AY के लंब समद्विभाजक XY को B व C पर काटेंगे!",
          "detail_en": "Draw XY = perimeter → construct ∠B/2 at X and ∠C/2 at Y meeting at A → perp. bisectors of AX & AY cut XY at B & C!",
          "accent": "slate"
        }
      ],
      "edges": [
        {
          "from": "m11s1",
          "to": "m11s2"
        },
        {
          "from": "m11s2",
          "to": "m11s3"
        },
        {
          "from": "m11s3",
          "to": "m11s4"
        }
      ]
    },
    "concept_md_hi": "### प्रकार 2A बनाम प्रकार 2B — परीक्षा का सबसे बड़ा जाल!\nजब अंतर दिया हो, तो तुरंत देखें कि **दी गई आधार कोण $\\angle B$ के बगल वाली भुजा $AB$ बड़ी है या सामने वाली भुजा $AC$ बड़ी है**:\n- यदि **$AB - AC$** दिया है (अर्थात् $AB > AC$, जैसे Ex 11.2 Q2): तो अंतर $BD$ को किरण $BX$ पर **ऊपर (अंदर की ओर)** काटते हैं।\n- यदि **$AC - AB$** दिया है (अर्थात् $AC > AB$, जैसे Ex 11.2 Q3 में $PR - PQ = 2\\text{ cm}$): तो किरण $BX$ को पीछे की ओर बढ़ाकर अंतर $BD$ को **नीचे (विपरीत किरण पर)** काटते हैं!\n- **त्रिभुज अस्तित्व शर्त:** किसी भी त्रिभुज के लिए अन्य दो भुजाओं का योग तीसरी भुजा से बड़ा ($AB + AC > BC$) और अंतर छोटा ($|AB - AC| < BC$) होना अनिवार्य है!",
    "concept_md_en": "### Type 2A vs Type 2B — The #1 Exam Distinction!\nCheck which side is longer relative to the given base angle $\\angle B$:\n- **$AB - AC$ ($AB > AC$, Ex 11.2 Q2):** Cut $BD = AB - AC$ **above** on ray $BX$.\n- **$AC - AB$ ($AC > AB$, Ex 11.2 Q3):** Extend ray $BX$ backward and cut $BD = AC - AB$ **below** on the opposite ray!\n- **Validity Rule:** Triangle exists only if $AB + AC > BC$ and $|AB - AC| < BC$.",
    "exam_tip_hi": "प्रकार 3 (Ex 11.2 Q4: परिमाप $11\\text{ cm}$, $\\angle Y = 30^\\circ, \\angle Z = 90^\\circ$) में याद रखें: सिरों पर $30^\\circ$ और $90^\\circ$ के **आधे कोण ($15^\\circ$ व $45^\\circ$)** बनाने होते हैं — सीधे $30^\\circ$ व $90^\\circ$ नहीं!",
    "exam_tip_en": "In Type 3 (perimeter construction), construct **HALF angles** ($\\frac{\\angle B}{2}$ and $\\frac{\\angle C}{2}$, e.g. $15^\\circ$ and $45^\\circ$) at the endpoints — NEVER the full angles!",
    "glossary_terms": [
      {
        "term_hi": "विपरीत किरण",
        "term_en": "Opposite Ray",
        "pronunciation_hi": "वि-प-रीत कि-रण",
        "definition_hi": "किसी किरण को उसके प्रारंभिक बिंदु से ठीक $180^\\circ$ उलटी दिशा में बढ़ाने पर प्राप्त किरण।",
        "definition_en": "Ray extending in the exact opposite ($180^\\circ$) direction from the same endpoint."
      },
      {
        "term_hi": "परिमाप (Perimeter)",
        "term_en": "Perimeter",
        "pronunciation_hi": "प-रि-मा-प",
        "definition_hi": "त्रिभुज की तीनों भुजाओं की लंबाइयों का कुल योग ($AB + BC + CA$)।",
        "definition_en": "Total sum of lengths of all three sides of a triangle ($AB + BC + CA$)."
      }
    ],
    "quick_check": {
      "q_hi": "यदि $\\triangle XYZ$ का परिमाप $11\\text{ cm}$, $\\angle Y = 30^\\circ$ और $\\angle Z = 90^\\circ$ दिया हो, तो $11\\text{ cm}$ के रेखाखंड के दोनों सिरों पर कौन-कौन से कोण बनाए जाएँगे?",
      "q_en": "Given perimeter $11\\text{ cm}$, $\\angle Y = 30^\\circ$, and $\\angle Z = 90^\\circ$ for $\\triangle XYZ$, what angles are drawn at the endpoints of the $11\\text{ cm}$ segment?",
      "answer_hi": "दोनों कोणों के आधे: $\\frac{30^\\circ}{2} = 15^\\circ$ और $\\frac{90^\\circ}{2} = 45^\\circ$।",
      "answer_en": "Half of each angle: $15^\\circ$ and $45^\\circ$."
    }
  },
  {
    "id": "math9-11-sec4-justification",
    "order": 4,
    "heading_hi": "4. रचना का गणितीय औचित्य (Justification) — पूरे 5 अंक पाने की कुंजी",
    "heading_en": "4. Mathematical Justification of Constructions — Key to Full 5/5 Marks",
    "analogy_hi": "चित्र बनाना तो आधा काम है — परीक्षक यह भी देखना चाहता है कि **आपकी रचना सही क्यों है?** हर रचना का औचित्य मात्र **3 पंक्तियों** का होता है और उसका एक ही मूल मंत्र है: *\"चूँकि बिंदु $A$, $DC$ के लंब समद्विभाजक पर स्थित है, इसलिए $AD = AC$!\"*",
    "analogy_en": "Drawing the figure earns partial credit; writing the **3-line Justification** seals full 5/5 marks! Every justification relies on one golden fact: *\"Since $A$ lies on the perpendicular bisector of $DC$, $AD = AC$!\"*",
    "visual_diagram": {
      "type": "FORMULA_CARD",
      "title_hi": "तीनों त्रिभुज रचनाओं के 3-पंक्ति गणितीय औचित्य सूत्र",
      "title_en": "3-Line Mathematical Justifications for All 3 Triangle Constructions",
      "formulas": [
        {
          "latex": "AD = AC \\implies AB + AC = AB + AD = BD",
          "meaning_hi": "प्रकार 1 (योग) का औचित्य: A, DC के लंब समद्विभाजक पर है ⇒ AD = AC",
          "meaning_en": "Type 1 (Sum) Justification: A lies on perp. bisector of DC ⇒ AD = AC",
          "example_hi": "Ex 11.2 Q1: BC = 7 cm, ∠B = 75°, AB + AC = 13 cm",
          "example_en": "Ex 11.2 Q1: BC = 7 cm, ∠B = 75°, AB + AC = 13 cm"
        },
        {
          "latex": "AD = AC \\implies AB - AC = AB - AD = BD \\quad (AB > AC)",
          "meaning_hi": "प्रकार 2A (AB > AC) का औचित्य: AD = AC रखने पर AB − AC = BD सिद्ध",
          "meaning_en": "Type 2A (AB > AC) Justification: AD = AC gives AB − AC = BD",
          "example_hi": "Ex 11.2 Q2: BC = 8 cm, ∠B = 45°, AB − AC = 3.5 cm",
          "example_en": "Ex 11.2 Q2: BC = 8 cm, ∠B = 45°, AB − AC = 3.5 cm"
        },
        {
          "latex": "AD = AC \\implies AC - AB = AD - AB = BD \\quad (AC > AB)",
          "meaning_hi": "प्रकार 2B (AC > AB) का औचित्य: विपरीत किरण पर D होने से AD − AB = BD",
          "meaning_en": "Type 2B (AC > AB) Justification: D on opposite ray gives AD − AB = BD",
          "example_hi": "Ex 11.2 Q3: QR = 6 cm, ∠Q = 60°, PR − PQ = 2 cm",
          "example_en": "Ex 11.2 Q3: QR = 6 cm, ∠Q = 60°, PR − PQ = 2 cm"
        },
        {
          "latex": "XB = AB,\\; YC = AC \\implies AB + BC + CA = XY",
          "meaning_hi": "प्रकार 3 (परिमाप) का औचित्य: समद्विबाहु △XAB से बहिष्कोण ∠ABC = 2(∠B/2) = ∠B",
          "meaning_en": "Type 3 (Perimeter) Justification: Exterior angle of isosceles △XAB equals 2(∠B/2) = ∠B",
          "example_hi": "Ex 11.2 Q4: परिमाप 11 cm, ∠Y = 30°, ∠Z = 90°",
          "example_en": "Ex 11.2 Q4: Perimeter 11 cm, ∠Y = 30°, ∠Z = 90°"
        }
      ]
    },
    "concept_md_hi": "### प्रकार 3 (परिमाप रचना) का पूर्ण औचित्य समझें\n1. $B$, $AX$ के लंब समद्विभाजक पर है $\\implies XB = AB \\implies \\angle BXA = \\angle BAX = \\frac{\\angle B}{2}$।\n2. बहिष्कोण प्रमेय से: $\\angle ABC = \\angle BXA + \\angle BAX = \\frac{\\angle B}{2} + \\frac{\\angle B}{2} = \\angle B$।\n3. इसी प्रकार $C$, $AY$ के लंब समद्विभाजक पर है $\\implies YC = AC$ और $\\angle ACB = \\angle C$।\n4. अतः परिमाप $= AB + BC + CA = XB + BC + CY = XY$ (दिया गया परिमाप)!",
    "concept_md_en": "### Full Justification for Type 3 (Perimeter Construction)\n1. Since $B$ lies on the perpendicular bisector of $AX$, $XB = AB \\implies \\angle BXA = \\angle BAX = \\frac{\\angle B}{2}$.\n2. By exterior angle theorem, $\\angle ABC = \\frac{\\angle B}{2} + \\frac{\\angle B}{2} = \\angle B$. Similarly $YC = AC$ and $\\angle ACB = \\angle C$.\n3. Hence $AB + BC + CA = XB + BC + CY = XY$!",
    "exam_tip_hi": "बोर्ड कॉपी में रचना के चाप कभी रबर से न मिटाएँ — साफ दिखते हुए हल्के चाप ही यह प्रमाणित करते हैं कि आपने चाँदे से नहीं बल्कि परकार से शुद्ध रचना की है!",
    "exam_tip_en": "Never erase compass arcs on your exam sheet — crisp construction arcs prove ruler-and-compass authenticity!",
    "glossary_terms": [
      {
        "term_hi": "रचना का औचित्य",
        "term_en": "Justification of Construction",
        "pronunciation_hi": "र-च-ना का औ-चित्-य",
        "definition_hi": "यह गणितीय प्रमाण कि रचना से बनी आकृति प्रश्न की सभी शर्तों को सटीक पूरा करती है।",
        "definition_en": "Mathematical proof showing the constructed figure satisfies every given condition."
      },
      {
        "term_hi": "त्रिभुज असमानता",
        "term_en": "Triangle Inequality",
        "pronunciation_hi": "त्रि-भुज अ-स-मा-न-ता",
        "definition_hi": "किसी भी त्रिभुज की दो भुजाओं का योग तीसरी भुजा से सदैव बड़ा होता है ($a + b > c$)।",
        "definition_en": "Sum of any two sides of a triangle is always strictly greater than the third side."
      }
    ],
    "quick_check": {
      "q_hi": "क्या $BC = 9\\text{ cm}$, $\\angle B = 60^\\circ$ और $AB + AC = 8\\text{ cm}$ से कोई त्रिभुज $\\triangle ABC$ बनाया जा सकता है?",
      "q_en": "Can a triangle $\\triangle ABC$ be constructed with $BC = 9\\text{ cm}$, $\\angle B = 60^\\circ$, and $AB + AC = 8\\text{ cm}$?",
      "answer_hi": "नहीं! क्योंकि $AB + AC = 8\\text{ cm} < BC = 9\\text{ cm}$, जो त्रिभुज असमानता का उल्लंघन है।",
      "answer_en": "No! Because $AB + AC = 8\\text{ cm} < BC = 9\\text{ cm}$, violating the triangle inequality."
    }
  },
  {
    "id": "math9-11-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (NCERT/SCERT बिहार) के संपूर्ण अभ्यास हल एवं मुख्य उदाहरण",
    "heading_en": "5. Complete NCERT/SCERT Bihar Textbook Exercise Solutions & Key Examples",
    "analogy_hi": "NCERT कक्षा 9 की प्रश्नावली 11.1 और 11.2 के प्रत्येक प्रश्न का सटीक रचना-प्रकार, मुख्य चरण और औचित्य नीचे तालिका में संकलित है।",
    "analogy_en": "Every exercise from NCERT Class 9 Ex 11.1 and Ex 11.2 is compiled below with exact steps and justifications.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "NCERT/SCERT बिहार अध्याय 11 (Ex 11.1 व 11.2) संपूर्ण अभ्यास हल तालिका",
      "title_en": "NCERT/SCERT Bihar Ch 11 (Ex 11.1 & 11.2) Complete Exercise Solutions",
      "headers_hi": [
        "प्रश्नावली / प्रश्न",
        "रचना का प्रकार / कोण",
        "मुख्य रचना चरण व औचित्य"
      ],
      "headers_en": [
        "Exercise / Question",
        "Construction Type / Angle",
        "Key Steps & Justification"
      ],
      "rows": [
        {
          "cells_hi": [
            "Ex 11.1 Q1 व Q2",
            "90° और 45° कोण की रचना",
            "60° व 120° का समद्विभाजन = 90°; फिर 0° व 90° का समद्विभाजन = 45°"
          ],
          "cells_en": [
            "Ex 11.1 Q1 & Q2",
            "90° and 45° angles",
            "Bisect 60°–120° for 90°; bisect 0°–90° for 45°"
          ]
        },
        {
          "cells_hi": [
            "Ex 11.1 Q3 (i, ii, iii)",
            "30°, 22.5° और 15° कोण",
            "60°/2 = 30°; 45°/2 = 22.5°; 30°/2 = 15° (क्रमिक कोण समद्विभाजन)"
          ],
          "cells_en": [
            "Ex 11.1 Q3 (i, ii, iii)",
            "30°, 22.5°, and 15° angles",
            "Bisect 60° → 30° → 15°; bisect 90° → 45° → 22.5°"
          ]
        },
        {
          "cells_hi": [
            "Ex 11.1 Q4 (i, ii, iii)",
            "75°, 105° और 135° कोण",
            "75° = avg(60°,90°); 105° = avg(90°,120°); 135° = avg(90°,180°)"
          ],
          "cells_en": [
            "Ex 11.1 Q4 (i, ii, iii)",
            "75°, 105°, and 135° angles",
            "75° = avg(60°,90°); 105° = avg(90°,120°); 135° = avg(90°,180°)"
          ]
        },
        {
          "cells_hi": [
            "Ex 11.1 Q5 (समबाहु △)",
            "दिए गए माप a का समबाहु त्रिभुज",
            "AB = a खींचें; A व B से त्रिज्या a के चाप C पर काटें ⇒ AB = BC = CA"
          ],
          "cells_en": [
            "Ex 11.1 Q5 (Equilateral △)",
            "Equilateral triangle of side a",
            "Draw AB = a; arcs of radius a from A and B meet at C"
          ]
        },
        {
          "cells_hi": [
            "Ex 11.2 Q1 (योग प्रकार)",
            "BC = 7 cm, ∠B = 75°, AB + AC = 13 cm",
            "∠CBX = 75° पर BD = 13 cm काटें; DC का लंब समद्विभाजक A देता है"
          ],
          "cells_en": [
            "Ex 11.2 Q1 (Sum Type)",
            "BC = 7 cm, ∠B = 75°, AB + AC = 13 cm",
            "Cut BD = 13 cm on 75° ray; perp. bisector of DC locates A"
          ]
        },
        {
          "cells_hi": [
            "Ex 11.2 Q2 (AB > AC अंतर)",
            "BC = 8 cm, ∠B = 45°, AB − AC = 3.5 cm",
            "45° किरण BX पर ऊपर BD = 3.5 cm काटें; DC का लंब समद्विभाजक BX को A पर काटे"
          ],
          "cells_en": [
            "Ex 11.2 Q2 (AB > AC Diff)",
            "BC = 8 cm, ∠B = 45°, AB − AC = 3.5 cm",
            "Cut BD = 3.5 cm above on 45° ray; perp. bisector of DC meets BX at A"
          ]
        },
        {
          "cells_hi": [
            "Ex 11.2 Q3 (PR > PQ अंतर)",
            "QR = 6 cm, ∠Q = 60°, PR − PQ = 2 cm",
            "60° किरण QX को नीचे बढ़ाकर QD = 2 cm काटें; DR का लंब समद्विभाजक ऊपर QX को P पर काटे"
          ],
          "cells_en": [
            "Ex 11.2 Q3 (PR > PQ Diff)",
            "QR = 6 cm, ∠Q = 60°, PR − PQ = 2 cm",
            "Extend 60° ray below, cut QD = 2 cm; perp. bisector of DR meets QX at P"
          ]
        },
        {
          "cells_hi": [
            "Ex 11.2 Q4 (परिमाप प्रकार)",
            "XY+YZ+ZX = 11 cm, ∠Y = 30°, ∠Z = 90°",
            "PQ = 11 cm पर 15° व 45° से X पाएँ; XP, XQ के लंब समद्विभाजक Y व Z देते हैं"
          ],
          "cells_en": [
            "Ex 11.2 Q4 (Perimeter Type)",
            "Perimeter 11 cm, ∠Y = 30°, ∠Z = 90°",
            "On PQ = 11 cm construct 15° & 45° to get X; perp. bisectors give Y & Z"
          ]
        },
        {
          "cells_hi": [
            "Ex 11.2 Q5 (समकोण △ योग)",
            "आधार 12 cm, कर्ण + अन्य भुजा = 18 cm",
            "यह प्रकार 1 ही है जहाँ ∠B = 90°! 90° किरण पर 18 cm काटें और लंब समद्विभाजक खींचें"
          ],
          "cells_en": [
            "Ex 11.2 Q5 (Right △ Sum)",
            "Base 12 cm, hypotenuse + other side = 18 cm",
            "Simply Type 1 with ∠B = 90°! Cut 18 cm on 90° ray and bisect DC"
          ]
        }
      ]
    },
    "concept_md_hi": "### Ex 11.2 Q5 (समकोण त्रिभुज: आधार $12\\text{ cm}$, कर्ण + अन्य भुजा = $18\\text{ cm}$)\nयह प्रश्न देखने में अलग लगता है पर वास्तव में **प्रकार 1 (योग)** ही है!\n1. $BC = 12\\text{ cm}$ खींचें और $B$ पर परकार से $90^\\circ$ की किरण $BX$ बनाएँ।\n2. $BX$ पर $BD = 18\\text{ cm}$ काटें और $DC$ मिलाएँ।\n3. $DC$ का लंब समद्विभाजक खींचें जो $BD$ को $A$ पर काटे; $AC$ मिलाएँ।\n4. **जाँच:** $AB = 5\\text{ cm}$ और कर्ण $AC = 13\\text{ cm}$ प्राप्त होगा ($5 + 13 = 18\\text{ cm}$ और $5^2 + 12^2 = 13^2$)!",
    "concept_md_en": "### Ex 11.2 Q5 (Right Triangle: Base $12\\text{ cm}$, Hypotenuse + Leg $= 18\\text{ cm}$)\nThis is simply Type 1 with $\\angle B = 90^\\circ$! Draw $BC = 12\\text{ cm}$, erect $90^\\circ$ ray $BX$, cut $BD = 18\\text{ cm}$, bisect $DC$ to locate $A$. Check: $AB = 5\\text{ cm}$, $AC = 13\\text{ cm}$ ($5 + 13 = 18$, $5^2 + 12^2 = 13^2$)!",
    "exam_tip_hi": "Ex 11.2 Q5 के उत्तर की तुरंत जाँच: रचना के बाद पटरी से मापने पर $AB = 5\\text{ cm}$ और $AC = 13\\text{ cm}$ आना चाहिए!",
    "exam_tip_en": "Self-verify Ex 11.2 Q5 with your ruler: your constructed legs must measure $AB = 5\\text{ cm}$ and $AC = 13\\text{ cm}$!",
    "glossary_terms": [
      {
        "term_hi": "समकोण त्रिभुज",
        "term_en": "Right-angled Triangle",
        "pronunciation_hi": "सम-को-ण त्रि-भुज",
        "definition_hi": "वह त्रिभुज जिसका एक कोण ठीक $90^\\circ$ हो और सबसे बड़ी भुजा कर्ण कहलाए।",
        "definition_en": "A triangle with one $90^\\circ$ angle and longest side opposite to it as hypotenuse."
      },
      {
        "term_hi": "पाइथागोरस त्रिक",
        "term_en": "Pythagorean Triple",
        "pronunciation_hi": "पाइ-था-गो-रस त्रि-क",
        "definition_hi": "तीन धनात्मक पूर्णांक जो $a^2 + b^2 = c^2$ को संतुष्ट करें (जैसे $5, 12, 13$)।",
        "definition_en": "Three positive integers satisfying $a^2 + b^2 = c^2$ (e.g. $5, 12, 13$)."
      }
    ],
    "quick_check": {
      "q_hi": "Ex 11.2 Q5 ($BC = 12\\text{ cm}, \\angle B = 90^\\circ, AB + AC = 18\\text{ cm}$) में बने समकोण त्रिभुज की भुजाएँ $AB$ और $AC$ कितनी-कितनी आएँगी?",
      "q_en": "In Ex 11.2 Q5 ($BC = 12\\text{ cm}, \\angle B = 90^\\circ, AB + AC = 18\\text{ cm}$), what are the exact lengths of $AB$ and $AC$?",
      "answer_hi": "$AB = 5\\text{ cm}$ और $AC = 13\\text{ cm}$ (क्योंकि $5^2 + 12^2 = 13^2$ और $5 + 13 = 18$)।",
      "answer_en": "$AB = 5\\text{ cm}$ and $AC = 13\\text{ cm}$ (since $5^2 + 12^2 = 13^2$ and $5 + 13 = 18$)."
    }
  },
  {
    "id": "math9-11-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड कक्षा 9 वार्षिक परीक्षा प्रश्न बैंक एवं मॉडल प्रश्नोत्तर",
    "heading_en": "6. BSEB Class 9 Annual Exam Question Bank & Model Q&A",
    "analogy_hi": "कक्षा 9 की वार्षिक परीक्षा में अध्याय 11 से 1–2 OMR प्रश्न (कोण समद्विभाजन/संभाव्यता) और 1 निश्चित 5-अंकीय रचना प्रश्न आता है।",
    "analogy_en": "Class 9 annual exams regularly ask 1–2 OMR MCQs plus 1 guaranteed 5-mark construction question from Chapter 11.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB कक्षा 9 वार्षिक परीक्षा — अध्याय 11 (रचनाएँ) प्रश्न बैंक",
      "title_en": "BSEB Class 9 Annual Exam — Chapter 11 Model Question Bank",
      "headers_hi": [
        "मॉडल प्रश्न (अंक)",
        "मुख्य नियम",
        "सटीक उत्तर"
      ],
      "headers_en": [
        "Model Question (Marks)",
        "Core Rule",
        "Exact Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "केवल पटरी व परकार से कौन-सा कोण नहीं बन सकता? (1M)",
            "15° के गुणज व उनके आधे ही बनते हैं",
            "40° (या 50°, 70°, 80°) नहीं बन सकता"
          ],
          "cells_en": [
            "Which angle cannot be built by ruler & compass? (1M)",
            "Only multiples of 15° & halves",
            "40° (or 50°, 70°, 80°) cannot be built"
          ]
        },
        {
          "cells_hi": [
            "75° का कोण किन दो कोणों का समद्विभाजक है? (1M)",
            "(60° + 90°) / 2",
            "60° और 90°"
          ],
          "cells_en": [
            "75° is the bisector of which two angles? (1M)",
            "(60° + 90°) / 2",
            "60° and 90°"
          ]
        },
        {
          "cells_hi": [
            "AB = 10 cm का लंब समद्विभाजक खींचने हेतु त्रिज्या (1M)",
            "त्रिज्या > AB / 2",
            "5 cm से अधिक"
          ],
          "cells_en": [
            "Compass radius for perpendicular bisector of AB = 10 cm (1M)",
            "Radius > AB / 2",
            "Greater than 5 cm"
          ]
        },
        {
          "cells_hi": [
            "22.5° कोण की रचना करें और चरण लिखें (2M)",
            "90° → 45° → 22.5°",
            "दो बार कोण समद्विभाजन + स्वच्छ चाप"
          ],
          "cells_en": [
            "Construct 22.5° angle with steps (2M)",
            "90° → 45° → 22.5°",
            "Two successive angle bisections + neat arcs"
          ]
        },
        {
          "cells_hi": [
            "Ex 11.2 Q1 (योग) या Q4 (परिमाप) की रचना व औचित्य (5M)",
            "लंब समद्विभाजक से AD = AC",
            "स्वच्छ चित्र (3M) + रचना चरण (1M) + औचित्य (1M)"
          ],
          "cells_en": [
            "Construct Ex 11.2 Q1 (sum) or Q4 (perimeter) (5M)",
            "Perpendicular bisector ⇒ AD = AC",
            "Neat figure (3M) + steps (1M) + justification (1M)"
          ]
        }
      ]
    },
    "concept_md_hi": "### 5-अंकीय रचना में 5/5 अंक सुनिश्चित करने की चेकलिस्ट\n1. नुकीली पेंसिल (HB) और कसे हुए परकार का उपयोग करें।\n2. हर बिंदु ($A, B, C, D, X, Y$) को साफ अक्षरों में नामांकित करें।\n3. रचना के चाप न मिटाएँ।\n4. नीचे 5–6 संक्षिप्त **रचना के चरण** और 3 पंक्ति का **औचित्य** अवश्य लिखें!",
    "concept_md_en": "### Checklist for Full 5/5 Marks in Constructions\n1. Use a sharp HB pencil and tight compass.\n2. Label every vertex and intersection clearly.\n3. Keep all construction arcs visible.\n4. Always write concise numbered **Steps of Construction** and a 3-line **Justification**.",
    "exam_tip_hi": "यदि प्रश्न में $\\angle B = 75^\\circ$ या $45^\\circ$ दिया हो, तो उसे चाँदे से नहीं बल्कि परकार से बनाएँ — चाँदे से बनाने पर अंक कट जाते हैं!",
    "exam_tip_en": "Always construct standard angles ($45^\\circ, 60^\\circ, 75^\\circ, 90^\\circ$) with a compass, never a protractor!",
    "glossary_terms": [
      {
        "term_hi": "किरण (Ray)",
        "term_en": "Ray",
        "pronunciation_hi": "कि-रण",
        "definition_hi": "रेखा का वह भाग जिसका एक प्रारंभिक बिंदु होता है और दूसरी दिशा में अनंत तक बढ़ती है।",
        "definition_en": "Part of a line starting at one fixed endpoint and extending infinitely in one direction."
      },
      {
        "term_hi": "चाप (Arc)",
        "term_en": "Compass Arc",
        "pronunciation_hi": "चा-प",
        "definition_hi": "परकार की सहायता से खींचा गया वृत्त की परिधि का एक छोटा खंड।",
        "definition_en": "A small curved portion of a circle drawn using a compass."
      }
    ],
    "quick_check": {
      "q_hi": "केवल पटरी और परकार से $135^\\circ$ का कोण बनाने के लिए किन दो कोणों को समद्विभाजित किया जाता है?",
      "q_en": "Which two angles are bisected to construct $135^\\circ$ with ruler and compass?",
      "answer_hi": "$90^\\circ$ और $180^\\circ$ (या $120^\\circ$ और $150^\\circ$) का समद्विभाजन।",
      "answer_en": "Bisecting $90^\\circ$ and $180^\\circ$ (or $120^\\circ$ and $150^\\circ$)."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [
    {
      "latex": "r_{\\text{bisector}} > \\frac{AB}{2}",
      "label_hi": "लंब समद्विभाजक हेतु न्यूनतम परकार त्रिज्या",
      "label_en": "Minimum Compass Radius for Perpendicular Bisector",
      "when_to_use_hi": "किसी भी रेखाखंड AB को समद्विभाजित करते समय।",
      "when_to_use_en": "Whenever bisecting any segment AB."
    },
    {
      "latex": "75^\\circ = \\frac{60^\\circ + 90^\\circ}{2}, \\quad 105^\\circ = \\frac{90^\\circ + 120^\\circ}{2}, \\quad 135^\\circ = \\frac{90^\\circ + 180^\\circ}{2}",
      "label_hi": "मानक कोण समद्विभाजन संबंध",
      "label_en": "Standard Angle Bisection Relations",
      "when_to_use_hi": "परकार से 75°, 105° और 135° कोण बनाते समय।",
      "when_to_use_en": "When constructing 75°, 105°, and 135° with a compass."
    },
    {
      "latex": "AB + AC > BC, \\qquad |AB - AC| < BC",
      "label_hi": "त्रिभुज रचना की अनिवार्य अस्तित्व शर्त",
      "label_en": "Triangle Construction Feasibility Condition",
      "when_to_use_hi": "रचना संभव है या नहीं — यह जाँचने के लिए।",
      "when_to_use_en": "To test whether a triangle can be constructed from given data."
    },
    {
      "latex": "\\angle LXY = \\frac{\\angle B}{2}, \\qquad \\angle MYX = \\frac{\\angle C}{2}",
      "label_hi": "परिमाप त्रिभुज रचना (प्रकार 3) के अंत-कोण",
      "label_en": "Endpoint Angles for Perimeter Triangle Construction",
      "when_to_use_hi": "जब परिमाप और दोनों आधार कोण दिए हों।",
      "when_to_use_en": "When perimeter and both base angles are given."
    }
  ],
  "key_dates_or_facts": [
    {
      "tag": "मूल कोण 60°",
      "fact_hi": "एक ही त्रिज्या से पहला चाप 60°, दूसरा 120° और तीसरा 180° (सरल कोण) देता है।",
      "fact_en": "Successive equal-radius arcs cut off 60°, 120°, and 180° cleanly."
    },
    {
      "tag": "अंतर का संकेत",
      "fact_hi": "AB − AC में चाप ऊपर की किरण पर और AC − AB में चाप नीचे की विपरीत किरण पर काटा जाता है।",
      "fact_en": "Cut difference above for AB − AC and on the opposite ray below for AC − AB."
    },
    {
      "tag": "लंब समद्विभाजक गुण",
      "fact_hi": "लंब समद्विभाजक का प्रत्येक बिंदु रेखाखंड के दोनों सिरों से समदूरस्थ (AD = AC) होता है।",
      "fact_en": "Every point on a perpendicular bisector is equidistant from both endpoints (AD = AC)."
    },
    {
      "tag": "असंभव कोण",
      "fact_hi": "20°, 40°, 50°, 70°, 80° जैसे कोण सामान्य पटरी-परकार से नहीं बनाए जा सकते।",
      "fact_en": "Angles like 20°, 40°, 50°, 70°, 80° cannot be constructed by ruler & compass."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "प्रकार 3 (परिमाप रचना) में परिमाप रेखाखंड XY के सिरों पर ∠B व ∠C के आधे की जगह पूरे कोण बना देना।",
      "mistake_en": "Drawing full base angles ∠B and ∠C instead of half angles ∠B/2 and ∠C/2 on the perimeter segment.",
      "fix_hi": "सदा ∠B/2 और ∠C/2 बनाएँ ताकि लंब समद्विभाजक खींचने के बाद बहिष्कोण ठीक ∠B और ∠C बने।",
      "fix_en": "Always construct ∠B/2 and ∠C/2 so the resulting exterior angles equal ∠B and ∠C."
    },
    {
      "mistake_hi": "AC − AB वाले प्रश्न में भी अंतर BD को ऊपर की किरण पर काट देना।",
      "mistake_en": "Cutting BD on the upper ray even when AC > AB (AC − AB given).",
      "fix_hi": "जब कोण के सामने वाली भुजा बड़ी हो (AC > AB), तो किरण को नीचे विपरीत दिशा में बढ़ाकर BD काटें।",
      "fix_en": "When the side opposite the given base angle is longer (AC > AB), cut BD on the opposite downward ray."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "त्रिभुज रचना प्रकार 1 (योग) व प्रकार 3 (परिमाप) — Ex 11.2 Q1, Q4, Q5",
      "topic_en": "Triangle Constructions: Sum (Type 1) & Perimeter (Type 3)",
      "years": [
        "2020",
        "2022",
        "2024",
        "2025"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "परकार से 22.5°, 75°, 105°, 135° कोण रचना (Ex 11.1)",
      "topic_en": "Compass Angle Constructions (22.5°, 75°, 105°, 135°)",
      "years": [
        "2021",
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
  'bseb-9-math-ch11',
  3,
  'छात्र केवल पटरी और परकार से लंब समद्विभाजक, मानक कोण तथा त्रिभुज रचना के तीनों प्रकार शुद्धता एवं औचित्य सहित बना सकेंगे।',
  'Students will accurately construct perpendicular bisectors, standard angles, and all three triangle types with ruler, compass, and justifications.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "लंब समद्विभाजक, कोण समद्विभाजक व मानक कोण (60°, 90°, 45°, 75°, 105°)",
    "phase_en": "Bisectors & Standard Angles via Wooden Compass Demo",
    "teacher_action_hi": "ब्लैकबोर्ड पर बड़े लकड़ी के परकार से 60°, 120°, 90°, 75° और 105° बनाकर दिखाएँ। समझाएँ कि हर नया कोण दो कोणों के मध्य-बिंदु (समद्विभाजन) से बनता है।",
    "teacher_action_en": "Demonstrate 60°, 120°, 90°, 75°, and 105° on the board using a blackboard compass, emphasizing bisection as averaging two angles.",
    "student_check_hi": "प्रत्येक छात्र से कॉपी में 90° बनाकर उसका समद्विभाजन 45° व 22.5° जाँचें।",
    "student_check_en": "Inspect student notebooks for clean 90° → 45° → 22.5° compass arcs."
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "त्रिभुज रचना प्रकार 1 (योग) व प्रकार 2 (AB − AC तथा AC − AB)",
    "phase_en": "Triangle Constructions: Sum (Type 1) & Both Difference Cases (Type 2)",
    "teacher_action_hi": "Ex 11.2 Q1 (योग 13 cm), Q2 (ऊपर अंतर) और Q3 (नीचे विपरीत किरण अंतर) का तुलनात्मक प्रदर्शन करें और 3-पंक्ति औचित्य लिखवाएँ।",
    "teacher_action_en": "Contrast Ex 11.2 Q1 (sum), Q2 (above-ray difference), and Q3 (below-ray difference) on the board with 3-line justifications.",
    "student_check_hi": "छात्रों से पूछें: PR − PQ = 2 cm में चाप ऊपर कटेगा या नीचे की विपरीत किरण पर?",
    "student_check_en": "Cold-call students: For PR − PQ = 2 cm with ∠Q given, do we cut above or below?"
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "त्रिभुज रचना प्रकार 3 (परिमाप) एवं Ex 11.2 Q5 (समकोण त्रिभुज)",
    "phase_en": "Perimeter Triangle (Type 3) & Right Triangle (Ex 11.2 Q5)",
    "teacher_action_hi": "Ex 11.2 Q4 (परिमाप 11 cm, ∠Y=30°, ∠Z=90°) में सिरों पर 15° व 45° बनाकर दोनों लंब समद्विभाजकों से △XYZ प्राप्त कराएँ।",
    "teacher_action_en": "Guide students step-by-step through Ex 11.2 Q4 (15° and 45° at endpoints of 11 cm) and verify constructed side sum = 11 cm.",
    "student_check_hi": "छात्रों से अपने बने △XYZ की तीनों भुजाएँ पटरी से नापकर योग 11 cm सत्यापित करवाएँ।",
    "student_check_en": "Have students measure all 3 sides of their constructed △XYZ with a ruler to confirm sum ≈ 11 cm."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड रचना मंत्र — अध्याय 11",
    "heading_en": "Blackboard Construction Box — Chapter 11",
    "points_hi": [
      "60° → 30° → 15° | 90° → 45° → 22.5° | 75° = (60°+90°)/2 | 105° = (90°+120°)/2",
      "प्रकार 1 (AB + AC): BD = योग काटें → DC का लंब समद्विभाजक → AD = AC",
      "प्रकार 2 (अंतर): AB > AC तो ऊपर किरण पर; AC > AB तो नीचे विपरीत किरण पर!",
      "प्रकार 3 (परिमाप): XY पर ∠B/2 व ∠C/2 बनाएँ → AX व AY के लंब समद्विभाजक खींचें!"
    ],
    "points_en": [
      "60° → 30° → 15° | 90° → 45° → 22.5° | 75° = avg(60°,90°) | 105° = avg(90°,120°)",
      "Type 1 (Sum): cut BD = sum → perp. bisector of DC → AD = AC",
      "Type 2 (Diff): AB > AC cuts above; AC > AB cuts below on opposite ray!",
      "Type 3 (Perimeter): construct ∠B/2 & ∠C/2 on XY → bisect AX & AY!"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "कागज़ मोड़कर लंब समद्विभाजक और कोण समद्विभाजक जाँचें",
    "title_en": "Origami Fold Verification of Bisectors",
    "materials_hi": "सादा कागज़, पेंसिल और पटरी।",
    "materials_en": "Plain paper sheet, pencil, and ruler.",
    "steps_hi": "छात्र कागज़ पर रेखाखंड AB खींचकर A को B के ठीक ऊपर रखकर मोड़ें — जो सीधी क्रीज़ बनेगी वही ठीक लंब समद्विभाजक है! अब परकार के चाप उस क्रीज़ पर मिलाकर शुद्धता देखें।",
    "steps_en": "Fold segment AB so point A lands exactly on B — the crisp crease is the exact perpendicular bisector! Verify compass intersections lie squarely on the crease."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "केवल पटरी और परकार से 90°, 45°, 60°, 30° और 75° के कोण बनाकर चाँदे से जाँचें।",
    "task_en": "Construct 90°, 45°, 60°, 30°, and 75° with ruler & compass and verify by protractor."
  },
  {
    "level": "BOARD",
    "task_hi": "NCERT Ex 11.2 Q1 (योग) और Q2 (अंतर) को रचना चरण व औचित्य सहित बनाएँ।",
    "task_en": "Complete NCERT Ex 11.2 Q1 and Q2 with full construction steps and justifications."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "Ex 11.2 Q4 (परिमाप 11 cm) और Q5 (समकोण त्रिभुज, 5-12-13) शुद्ध रचना सहित बनाएँ।",
    "task_en": "Construct Ex 11.2 Q4 (perimeter 11 cm) and Q5 (right triangle 5-12-13) cleanly."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र 60° के बाद 75° बनाने के लिए 60° और 120° का समद्विभाजन कर देते हैं।",
    "misconception_en": "Students bisect 60° and 120° expecting 75° (which actually gives 90°).",
    "correction_hi": "औसत नियम सिखाएँ: (60+120)/2 = 90° होता है; 75° के लिए (60+90)/2 करना होगा!",
    "correction_en": "Teach the average check: (60+120)/2 = 90°; for 75°, bisect 60° and 90°!"
  },
  {
    "misconception_hi": "लंब समद्विभाजक खींचते समय चाप काटने के बाद परकार की त्रिज्या बदल देना।",
    "misconception_en": "Changing compass width between arcs from A and B while drawing a perpendicular bisector.",
    "correction_hi": "सख्ती से अभ्यास कराएँ कि दोनों बिंदुओं से त्रिज्या ठीक समान रखनी है ताकि PA = PB सत्य रहे।",
    "correction_en": "Enforce keeping compass radius locked across both endpoints so PA = PB holds strictly."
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
    '10000028-0011-4000-8000-000000000001', 'bseb-9-math', 'bseb-9-math-ch11', 'मानक कोण निर्माण फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2024',
    'परकार से 90°, 75°, 105° और 135° बनाने के समद्विभाजन सूत्र दोहराएँ।',
    'Recall the angle-bisection pairs for constructing 90°, 75°, 105°, and 135°.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "केवल पटरी और परकार से 90°, 75°, 105° और 135° किन-किन दो कोणों के समद्विभाजन से बनते हैं?",
  "front_en": "Which pairs of angles are bisected to construct 90°, 75°, 105°, and 135°?",
  "back_hi": "90° = (60° व 120° का आधा); 75° = (60° व 90° का आधा); 105° = (90° व 120° का आधा); 135° = (90° व 180° का आधा)।",
  "back_en": "90° = avg(60°, 120°); 75° = avg(60°, 90°); 105° = avg(90°, 120°); 135° = avg(90°, 180°).",
  "pronunciation_hi": "को-ण सम-द्वि-भा-जन सू-त्र",
  "mnemonic_hi": "ट्रिक: दोनों कोणों को जोड़कर 2 से भाग दें — यदि अभीष्ट कोण आ जाए तो जोड़ा 100% सही!",
  "mnemonic_en": "Tip: Average the two parent angles — if it equals your target angle, the pair is right!",
  "formula_latex": "75^\\circ = \\frac{60^\\circ+90^\\circ}{2},\\quad 105^\\circ = \\frac{90^\\circ+120^\\circ}{2},\\quad 135^\\circ = \\frac{90^\\circ+180^\\circ}{2}"
}$json$::jsonb,
    true
  ),
  (
    '10000028-0011-4000-8000-000000000002', 'bseb-9-math', 'bseb-9-math-ch11', 'त्रिभुज रचना तीन प्रकार फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2023',
    'त्रिभुज रचना के तीनों प्रकारों (योग, अंतर और परिमाप) के मुख्य अंतर याद करें।',
    'Recall the distinguishing steps of all 3 triangle construction types.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "त्रिभुज रचना में (1) AB + AC, (2) AC − AB और (3) परिमाप दिए होने पर मुख्य पहला कदम क्या होता है?",
  "front_en": "What is the defining first step for (1) AB + AC, (2) AC − AB, and (3) perimeter triangle constructions?",
  "back_hi": "(1) योग में ऊपर किरण पर BD = योग काटते हैं; (2) AC > AB अंतर में नीचे विपरीत किरण पर BD काटते हैं; (3) परिमाप XY के सिरों पर ∠B/2 व ∠C/2 बनाते हैं।",
  "back_en": "(1) Sum cuts BD above on ray; (2) AC > AB cuts BD below on opposite ray; (3) Perimeter constructs ∠B/2 & ∠C/2 at ends of XY.",
  "pronunciation_hi": "त्रि-भुज र-च-ना के ती-न प्र-कार",
  "mnemonic_hi": "तीनों का साझा हीरो = लंब समद्विभाजक (जिससे AD = AC सिद्ध होता है)!",
  "mnemonic_en": "Common hero of all 3 = Perpendicular Bisector (proving AD = AC)!",
  "formula_latex": "AD = AC \\implies AB + AC = BD,\\quad |AB - AC| = BD"
}$json$::jsonb,
    true
  ),
  (
    '10000028-0011-4000-8000-000000000003', 'bseb-9-math', 'bseb-9-math-ch11', 'कोण रचना युग्म मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2024',
    'अभीष्ट कोण (स्तंभ A) को उसके सही समद्विभाजन युग्म (स्तंभ B) से मिलाएँ:',
    'Match each target compass angle (Column A) with its exact bisection pair (Column B):',
    NULL, NULL,
    'प्रत्येक युग्म का औसत निकालकर कोण से मिलाएँ।', 'Average the two angles in Column B to match Column A.',
    '75° = (60°+90°)/2; 105° = (90°+120°)/2; 22.5° = 45°/2; 135° = (90°+180°)/2।', '75° = avg(60°,90°); 105° = avg(90°,120°); 22.5° = 45°/2; 135° = avg(90°,180°).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "प्रत्येक कोण को उसकी सही परकार निर्माण विधि से जोड़ें",
  "instruction_en": "Match each angle with its exact compass bisection method",
  "pairs": [
    {
      "id": "m9-11-mp1",
      "left_hi": "75° का कोण",
      "left_en": "Angle of 75°",
      "right_hi": "60° और 90° का समद्विभाजक",
      "right_en": "Bisector of 60° and 90°"
    },
    {
      "id": "m9-11-mp2",
      "left_hi": "105° का कोण",
      "left_en": "Angle of 105°",
      "right_hi": "90° और 120° का समद्विभाजक",
      "right_en": "Bisector of 90° and 120°"
    },
    {
      "id": "m9-11-mp3",
      "left_hi": "22.5° का कोण",
      "left_en": "Angle of 22.5°",
      "right_hi": "0° और 45° का समद्विभाजक",
      "right_en": "Bisector of 0° and 45°"
    },
    {
      "id": "m9-11-mp4",
      "left_hi": "135° का कोण",
      "left_en": "Angle of 135°",
      "right_hi": "90° और 180° का समद्विभाजक",
      "right_en": "Bisector of 90° and 180°"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000028-0011-4000-8000-000000000004', 'bseb-9-math', 'bseb-9-math-ch11', 'रचना चित्र नामांकन लैब', 'PRACTICE', 'DIAGRAM_LABEL', 'FOUNDATION', 'BSEB 2024',
    'प्रकार 1 (आधार BC, ∠B और AB + AC) की त्रिभुज रचना के चित्र में (1), (2) और (3) को सही पहचानें:',
    'Identify parts (1), (2), and (3) in the Type 1 triangle construction diagram (given BC, ∠B & AB + AC):',
    NULL, NULL,
    'पूरा खड़ा खंड BD योग (AB+AC), बीच की तिरछी बिंदुदार रेखा DC का लंब समद्विभाजक और प्रतिच्छेद बिंदु शीर्ष A है।', 'Full segment BD is the sum AB+AC, dashed line is perpendicular bisector of DC, and intersection on BD is vertex A.',
    '(1) योग रेखाखंड BD = AB + AC, (2) DC का लंब समद्विभाजक, (3) अभीष्ट शीर्ष A (जहाँ AD = AC)।', '(1) Sum segment BD = AB + AC, (2) Perpendicular bisector of DC, (3) Required vertex A (AD = AC).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "DIAGRAM_LABEL",
  "instruction_hi": "त्रिभुज रचना चित्र में (1), (2) और (3) के सटीक नाम चुनें",
  "instruction_en": "Select the exact labels for (1), (2), and (3) in the construction figure",
  "diagram": {
    "type": "SVG_DIAGRAM",
    "title_hi": "प्रकार 1 त्रिभुज रचना (AB + AC दिया है) के भाग पहचानें",
    "title_en": "Identify Parts of Type 1 Triangle Construction (Sum AB + AC)",
    "caption_hi": "BD = AB + AC काटने के बाद DC का लंब समद्विभाजक खींचकर शीर्ष A प्राप्त किया गया है।",
    "caption_en": "After cutting BD = AB + AC, the perpendicular bisector of DC locates vertex A.",
    "viewBox": "0 0 560 250",
    "elements": [
      {
        "kind": "line",
        "x1": 120,
        "y1": 210,
        "x2": 420,
        "y2": 210,
        "stroke": "#1E3A8A",
        "strokeWidth": 3
      },
      {
        "kind": "line",
        "x1": 120,
        "y1": 210,
        "x2": 240,
        "y2": 35,
        "stroke": "#047857",
        "strokeWidth": 2.5
      },
      {
        "kind": "line",
        "x1": 240,
        "y1": 35,
        "x2": 420,
        "y2": 210,
        "stroke": "#64748B",
        "strokeWidth": 2,
        "dashed": true
      },
      {
        "kind": "line",
        "x1": 192,
        "y1": 105,
        "x2": 420,
        "y2": 210,
        "stroke": "#1E3A8A",
        "strokeWidth": 3
      },
      {
        "kind": "line",
        "x1": 160,
        "y1": 138,
        "x2": 390,
        "y2": 52,
        "stroke": "#DC2626",
        "strokeWidth": 2.2,
        "dashed": true
      },
      {
        "kind": "circle",
        "cx": 192,
        "cy": 105,
        "r": 4.5,
        "fill": "#DC2626"
      },
      {
        "kind": "label",
        "x": 110,
        "y": 224,
        "text_hi": "B",
        "text_en": "B",
        "fill": "#1E3A8A",
        "fontSize": 13,
        "anchor": "end",
        "bold": true
      },
      {
        "kind": "label",
        "x": 430,
        "y": 224,
        "text_hi": "C",
        "text_en": "C",
        "fill": "#1E3A8A",
        "fontSize": 13,
        "anchor": "start",
        "bold": true
      },
      {
        "kind": "label",
        "x": 240,
        "y": 24,
        "text_hi": "D",
        "text_en": "D",
        "fill": "#047857",
        "fontSize": 13,
        "anchor": "middle",
        "bold": true
      }
    ]
  },
  "hotspots": [
    {
      "id": "m9-11-h1",
      "x": 158,
      "y": 158,
      "label_code": "1",
      "answer_hi": "योग रेखाखंड BD = AB + AC",
      "answer_en": "Sum Segment BD = AB + AC",
      "options_hi": [
        "योग रेखाखंड BD = AB + AC",
        "आधार BC",
        "कोण समद्विभाजक"
      ],
      "options_en": [
        "Sum Segment BD = AB + AC",
        "Base BC",
        "Angle Bisector"
      ]
    },
    {
      "id": "m9-11-h2",
      "x": 330,
      "y": 78,
      "label_code": "2",
      "answer_hi": "DC का लंब समद्विभाजक",
      "answer_en": "Perpendicular Bisector of DC",
      "options_hi": [
        "DC का लंब समद्विभाजक",
        "BC का लंब समद्विभाजक",
        "माध्यिका"
      ],
      "options_en": [
        "Perpendicular Bisector of DC",
        "Perpendicular Bisector of BC",
        "Median"
      ]
    },
    {
      "id": "m9-11-h3",
      "x": 192,
      "y": 105,
      "label_code": "3",
      "answer_hi": "अभीष्ट शीर्ष A (जहाँ AD = AC)",
      "answer_en": "Required Vertex A (where AD = AC)",
      "options_hi": [
        "अभीष्ट शीर्ष A (जहाँ AD = AC)",
        "मध्य-बिंदु M",
        "वृत्त का केंद्र O"
      ],
      "options_en": [
        "Required Vertex A (where AD = AC)",
        "Midpoint M",
        "Circle Centre O"
      ]
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000028-0011-4000-8000-000000000005', 'bseb-9-math', 'bseb-9-math-ch11', 'लंब समद्विभाजक गुण वाक्य निर्माण', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB 2023',
    'रेखाखंड के लंब समद्विभाजक के समदूरस्थ गुण का कथन सही क्रम में बनाएँ:',
    'Arrange the equidistance property of a perpendicular bisector in exact order:',
    NULL, NULL,
    '"रेखाखंड के" से आरंभ करके "होता है" पर समाप्त करें।', 'Start with "रेखाखंड के" and finish with "होता है".',
    'सटीक नियम: "रेखाखंड के लंब समद्विभाजक का प्रत्येक बिंदु दोनों सिरों से समदूरस्थ होता है"।', 'Exact rule: "रेखाखंड के लंब समद्विभाजक का प्रत्येक बिंदु दोनों सिरों से समदूरस्थ होता है".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "लंब समद्विभाजक का समदूरस्थ नियम वाक्य बनाएँ",
  "prompt_en": "Construct the perpendicular bisector equidistance law",
  "grammar_formula": "विषय (लंब समद्विभाजक का प्रत्येक बिंदु) + गुण (दोनों सिरों से समदूरस्थ) + क्रिया",
  "tokens": [
    "रेखाखंड",
    "के",
    "लंब",
    "समद्विभाजक",
    "का",
    "प्रत्येक",
    "बिंदु",
    "दोनों",
    "सिरों",
    "से",
    "समदूरस्थ",
    "होता",
    "है"
  ],
  "distractors": [
    "असमान",
    "केंद्र"
  ],
  "correct_sentence": "रेखाखंड के लंब समद्विभाजक का प्रत्येक बिंदु दोनों सिरों से समदूरस्थ होता है",
  "pronunciation_hi": "रे-खा-खंड के लंब सम-द्वि-भा-जक का प्रत्-येक बिं-दु दो-नों सि-रों से सम-दू-रस्थ हो-ता है"
}$json$::jsonb,
    true
  ),
  (
    '10000028-0011-4000-8000-000000000006', 'bseb-9-math', 'bseb-9-math-ch11', 'परिमाप त्रिभुज रचना जाँच लैब', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2025',
    'परिमाप 11 cm, ∠Y = 30° और ∠Z = 90° वाला △XYZ बनाना है (Ex 11.2 Q4)। चार छात्रों ने PQ = 11 cm खींचने के बाद अगला चरण लिखा। 100% सही विधि चुनें:',
    'To construct △XYZ with perimeter 11 cm, ∠Y = 30°, and ∠Z = 90° (Ex 11.2 Q4), four students wrote the step after drawing PQ = 11 cm. Pick the 100% correct step:',
    NULL, NULL,
    'परिमाप रेखाखंड के सिरों पर दिए गए आधार कोणों के ठीक आधे कोण (∠Y/2 और ∠Z/2) बनाए जाते हैं।', 'Construct half of the given base angles (∠Y/2 and ∠Z/2) at the endpoints of the perimeter segment.',
    'P पर 30°/2 = 15° और Q पर 90°/2 = 45° बनाकर प्रतिच्छेद बिंदु X पाएँ, फिर XP व XQ के लंब समद्विभाजक से Y व Z प्राप्त करें।', 'Construct 15° at P and 45° at Q to locate X, then draw perpendicular bisectors of XP and XQ to get Y and Z.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "कक्षा 9 जाँच लैब: परिमाप त्रिभुज रचना (Ex 11.2 Q4)",
  "scene_title_en": "Class 9 Audit Lab: Perimeter Triangle Construction (Ex 11.2 Q4)",
  "prompt_hi": "किस छात्र ने प्रकार 3 की रचना का सही चरण चुना?",
  "prompt_en": "Which student selected the exact Type 3 construction step?",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "P पर पूरा 30° और Q पर पूरा 90° बनाकर सीधे त्रिभुज बंद कर देना।",
      "label_en": "Draw full 30° at P and full 90° at Q and stop."
    },
    {
      "id": "c2",
      "icon": "PenTool",
      "label_hi": "PQ = 11 cm का लंब समद्विभाजक खींचकर मध्य-बिंदु को X मान लेना।",
      "label_en": "Bisect PQ = 11 cm and take its midpoint directly as X."
    },
    {
      "id": "c3",
      "icon": "Sigma",
      "label_hi": "P पर 30°/2 = 15° और Q पर 90°/2 = 45° बनाकर प्रतिच्छेद बिंदु X पाएँ, फिर XP व XQ के लंब समद्विभाजक खींचें।",
      "label_en": "Construct 15° at P and 45° at Q meeting at X, then draw perpendicular bisectors of XP & XQ to locate Y & Z."
    },
    {
      "id": "c4",
      "icon": "List",
      "label_hi": "P पर 60° और Q पर 180° (दुगुने कोण) बनाकर X प्राप्त करना।",
      "label_en": "Construct double angles 60° at P and 180° at Q to find X."
    }
  ],
  "correct_choice_id": "c3"
}$json$::jsonb,
    true
  ),
  (
    '10000028-0011-4000-8000-000000000007', 'bseb-9-math', 'bseb-9-math-ch11', 'पटरी-परकार से असंभव कोण', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'निम्नलिखित में से कौन-सा कोण केवल पटरी और परकार की सहायता से **नहीं** बनाया जा सकता?',
    'Which of the following angles CANNOT be constructed using only a ruler and compass?',
    $json$[{"key":"A","text_hi":"$40^\\circ$","text_en":"$40^\\circ$"},{"key":"B","text_hi":"$75^\\circ$","text_en":"$75^\\circ$"},{"key":"C","text_hi":"$22.5^\\circ$","text_en":"$22.5^\\circ$"},{"key":"D","text_hi":"$105^\\circ$","text_en":"$105^\\circ$"}]$json$::jsonb, 'A',
    '$15^\circ$ के गुणज ($75^\circ, 105^\circ$) और उनके आधे ($22.5^\circ$) बन जाते हैं।', 'Multiples of $15^\circ$ and their halves are constructible.',
    '$40^\circ$ केवल पटरी और परकार से नहीं बनाया जा सकता।', '$40^\circ$ is not constructible with ruler and compass alone.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000028-0011-4000-8000-000000000008', 'bseb-9-math', 'bseb-9-math-ch11', 'पहला परकार चाप कोण', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    'किसी किरण के प्रारंभिक बिंदु से चाप खींचकर उसी त्रिज्या से पहला कट लगाने पर कितने अंश का कोण बनता है?',
    'Drawing an arc from a ray’s endpoint and cutting it once with the exact same radius yields an angle of:',
    $json$[{"key":"A","text_hi":"$30^\\circ$","text_en":"$30^\\circ$"},{"key":"B","text_hi":"$60^\\circ$","text_en":"$60^\\circ$"},{"key":"C","text_hi":"$90^\\circ$","text_en":"$90^\\circ$"},{"key":"D","text_hi":"$45^\\circ$","text_en":"$45^\\circ$"}]$json$::jsonb, 'B',
    'समान त्रिज्या से तीनों भुजाएँ बराबर होकर समबाहु त्रिभुज बनता है।', 'Three equal radii form an equilateral triangle.',
    'समबाहु त्रिभुज का प्रत्येक कोण $60^\circ$ होता है।', 'Each angle of an equilateral triangle is $60^\circ$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000028-0011-4000-8000-000000000009', 'bseb-9-math', 'bseb-9-math-ch11', '75° कोण समद्विभाजन', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'परकार से $75^\circ$ का कोण किन दो कोणों को समद्विभाजित करके बनाया जाता है?',
    'With a compass, a $75^\circ$ angle is constructed by bisecting the angle between:',
    $json$[{"key":"A","text_hi":"$60^\\circ$ और $120^\\circ$","text_en":"$60^\\circ$ and $120^\\circ$"},{"key":"B","text_hi":"$45^\\circ$ और $90^\\circ$","text_en":"$45^\\circ$ and $90^\\circ$"},{"key":"C","text_hi":"$60^\\circ$ और $90^\\circ$","text_en":"$60^\\circ$ and $90^\\circ$"},{"key":"D","text_hi":"$30^\\circ$ और $90^\\circ$","text_en":"$30^\\circ$ and $90^\\circ$"}]$json$::jsonb, 'C',
    'किन दो कोणों का औसत $75^\circ$ होता है?', 'Which pair averages to $75^\circ$?',
    '$\frac{60^\circ + 90^\circ}{2} = 75^\circ$।', '$\frac{60^\circ + 90^\circ}{2} = 75^\circ$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000028-0011-4000-8000-000000000010', 'bseb-9-math', 'bseb-9-math-ch11', 'लंब समद्विभाजक त्रिज्या शर्त', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2022',
    'रेखाखंड $PQ = 11.4\text{ cm}$ का लंब समद्विभाजक खींचने के लिए परकार में त्रिज्या कितनी से अधिक होनी चाहिए?',
    'To draw the perpendicular bisector of segment $PQ = 11.4\text{ cm}$, the compass radius must exceed:',
    $json$[{"key":"A","text_hi":"$11.4\\text{ cm}$","text_en":"$11.4\\text{ cm}$"},{"key":"B","text_hi":"$5.2\\text{ cm}$","text_en":"$5.2\\text{ cm}$"},{"key":"C","text_hi":"$2.85\\text{ cm}$","text_en":"$2.85\\text{ cm}$"},{"key":"D","text_hi":"$5.7\\text{ cm}$","text_en":"$5.7\\text{ cm}$"}]$json$::jsonb, 'D',
    'त्रिज्या $> \frac{PQ}{2}$ होनी चाहिए।', 'Radius must be $> \frac{PQ}{2}$.',
    '$\frac{11.4}{2} = 5.7\text{ cm}$ से अधिक त्रिज्या लेने पर ही दोनों चाप प्रतिच्छेद करेंगे।', 'Radius must exceed $\frac{11.4}{2} = 5.7\text{ cm}$ so the arcs intersect.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000028-0011-4000-8000-000000000011', 'bseb-9-math', 'bseb-9-math-ch11', 'त्रिभुज रचना संभाव्यता (योग)', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2023',
    'यदि $BC = 6\text{ cm}$ और $\angle B = 45^\circ$ दिया है, तो $AB + AC$ के किस मान के लिए $\triangle ABC$ की रचना **संभव नहीं** है?',
    'Given $BC = 6\text{ cm}$ and $\angle B = 45^\circ$, for which value of $AB + AC$ is constructing $\triangle ABC$ **impossible**?',
    $json$[{"key":"A","text_hi":"$5.5\\text{ cm}$","text_en":"$5.5\\text{ cm}$"},{"key":"B","text_hi":"$8\\text{ cm}$","text_en":"$8\\text{ cm}$"},{"key":"C","text_hi":"$9.5\\text{ cm}$","text_en":"$9.5\\text{ cm}$"},{"key":"D","text_hi":"$11\\text{ cm}$","text_en":"$11\\text{ cm}$"}]$json$::jsonb, 'A',
    'त्रिभुज की दो भुजाओं का योग सदैव तीसरी भुजा से बड़ा होना चाहिए ($AB + AC > 6\text{ cm}$)।', 'Sum of two sides must strictly exceed $BC = 6\text{ cm}$.',
    '$5.5\text{ cm} < 6\text{ cm}$ होने से त्रिभुज असमानता भंग होती है।', 'Since $5.5 < 6$, the triangle cannot exist.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000028-0011-4000-8000-000000000012', 'bseb-9-math', 'bseb-9-math-ch11', '105° कोण समद्विभाजन', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2021',
    '$90^\circ$ और $120^\circ$ के बीच के कोण का समद्विभाजन करने पर कितने अंश का कोण प्राप्त होता है?',
    'Bisecting the angle between $90^\circ$ and $120^\circ$ produces an angle of:',
    $json$[{"key":"A","text_hi":"$100^\\circ$","text_en":"$100^\\circ$"},{"key":"B","text_hi":"$105^\\circ$","text_en":"$105^\\circ$"},{"key":"C","text_hi":"$110^\\circ$","text_en":"$110^\\circ$"},{"key":"D","text_hi":"$115^\\circ$","text_en":"$115^\\circ$"}]$json$::jsonb, 'B',
    '$\frac{90^\circ + 120^\circ}{2}$ निकालें।', 'Compute $\frac{90^\circ + 120^\circ}{2}$.',
    '$\frac{210^\circ}{2} = 105^\circ$।', '$\frac{90^\circ + 120^\circ}{2} = 105^\circ$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000028-0011-4000-8000-000000000013', 'bseb-9-math', 'bseb-9-math-ch11', 'प्रकार 2B विपरीत किरण अंतर', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2024',
    '$\triangle PQR$ की रचना में $QR = 6\text{ cm}$, $\angle Q = 60^\circ$ और $PR - PQ = 2\text{ cm}$ दिया है। $2\text{ cm}$ का चाप कहाँ काटा जाता है?',
    'To construct $\triangle PQR$ with $QR = 6\text{ cm}$, $\angle Q = 60^\circ$, and $PR - PQ = 2\text{ cm}$, where is the $2\text{ cm}$ arc cut?',
    $json$[{"key":"A","text_hi":"$60^\\circ$ की किरण $QX$ पर ऊपर की ओर","text_en":"Above on the $60^\\circ$ ray $QX$"},{"key":"B","text_hi":"आधार $QR$ के मध्य-बिंदु पर","text_en":"At the midpoint of base $QR$"},{"key":"C","text_hi":"$60^\\circ$ की किरण $QX$ के नीचे विपरीत किरण पर","text_en":"Below on the opposite ray of $QX$"},{"key":"D","text_hi":"बिंदु $R$ पर लंब खींचकर","text_en":"On a perpendicular drawn at $R$"}]$json$::jsonb, 'C',
    'यहाँ $\angle Q$ के सामने की भुजा $PR$ संलग्न भुजा $PQ$ से बड़ी है ($PR > PQ$)।', 'Here $PR > PQ$ (the side opposite $\angle Q$ is longer).',
    'जब $PR > PQ$ हो, तो किरण $QX$ को पीछे विपरीत दिशा में बढ़ाकर नीचे $QD = 2\text{ cm}$ काटते हैं।', 'When $PR > PQ$, cut $QD = 2\text{ cm}$ below on the opposite ray.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000028-0011-4000-8000-000000000014', 'bseb-9-math', 'bseb-9-math-ch11', '22.5° कोण की उत्पत्ति', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2025',
    'कोण $22.5^\circ$ को केवल पटरी व परकार से बनाने के लिए $90^\circ$ का कितनी बार लगातार समद्विभाजन करना पड़ता है?',
    'How many successive angle bisections of $90^\circ$ are needed to construct $22.5^\circ$?',
    $json$[{"key":"A","text_hi":"$1$ बार","text_en":"$1$ time"},{"key":"B","text_hi":"$3$ बार","text_en":"$3$ times"},{"key":"C","text_hi":"$4$ बार","text_en":"$4$ times"},{"key":"D","text_hi":"$2$ बार ($90^\\circ \\to 45^\\circ \\to 22.5^\\circ$)","text_en":"$2$ times ($90^\\circ \\to 45^\\circ \\to 22.5^\\circ$)"}]$json$::jsonb, 'D',
    '$\frac{90^\circ}{2} = 45^\circ$, फिर $\frac{45^\circ}{2} = 22.5^\circ$।', 'Halve $90^\circ$ once to $45^\circ$, then halve again to $22.5^\circ$.',
    '$90^\circ$ को $2$ बार समद्विभाजित करने पर $22.5^\circ$ मिलता है।', 'Two successive bisections of $90^\circ$ yield $22.5^\circ$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000028-0011-4000-8000-000000000015', 'bseb-9-math', 'bseb-9-math-ch11', 'Exam Pool: त्रिभुज रचना अंतर संभाव्यता', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2024',
    'यदि $BC = 5\text{ cm}$ और $\angle B = 60^\circ$ है, तो $AB - AC$ के किस मान से $\triangle ABC$ की रचना संभव **नहीं** होगी?',
    'Given $BC = 5\text{ cm}$ and $\angle B = 60^\circ$, for which value of $AB - AC$ is $\triangle ABC$ **impossible** to construct?',
    $json$[{"key":"A","text_hi":"$5.5\\text{ cm}$","text_en":"$5.5\\text{ cm}$"},{"key":"B","text_hi":"$2\\text{ cm}$","text_en":"$2\\text{ cm}$"},{"key":"C","text_hi":"$3.5\\text{ cm}$","text_en":"$3.5\\text{ cm}$"},{"key":"D","text_hi":"$4\\text{ cm}$","text_en":"$4\\text{ cm}$"}]$json$::jsonb, 'A',
    'दो भुजाओं का अंतर तीसरी भुजा से सदैव छोटा होना चाहिए ($AB - AC < 5\text{ cm}$)।', 'Difference of two sides must be strictly less than $BC = 5\text{ cm}$.',
    '$5.5\text{ cm} > 5\text{ cm}$ असंभव है।', 'Since $5.5 > 5$, construction is impossible.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000028-0011-4000-8000-000000000016', 'bseb-9-math', 'bseb-9-math-ch11', 'Exam Pool: 135° कोण निर्माण', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2023',
    '$135^\circ$ का कोण किन दो कोणों का समद्विभाजक होता है?',
    '$135^\circ$ is the exact bisector of which two angles?',
    $json$[{"key":"A","text_hi":"$60^\\circ$ और $180^\\circ$","text_en":"$60^\\circ$ and $180^\\circ$"},{"key":"B","text_hi":"$90^\\circ$ और $180^\\circ$","text_en":"$90^\\circ$ and $180^\\circ$"},{"key":"C","text_hi":"$120^\\circ$ और $180^\\circ$","text_en":"$120^\\circ$ and $180^\\circ$"},{"key":"D","text_hi":"$75^\\circ$ और $180^\\circ$","text_en":"$75^\\circ$ and $180^\\circ$"}]$json$::jsonb, 'B',
    '$\frac{90^\circ + 180^\circ}{2}$ की गणना करें।', 'Check $\frac{90^\circ + 180^\circ}{2}$.',
    '$\frac{90^\circ + 180^\circ}{2} = 135^\circ$।', '$\frac{90^\circ + 180^\circ}{2} = 135^\circ$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000028-0011-4000-8000-000000000017', 'bseb-9-math', 'bseb-9-math-ch11', 'Exam Pool: परिमाप रचना के अंत-कोण', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2022',
    'परिमाप $12\text{ cm}$, $\angle B = 60^\circ$ और $\angle C = 45^\circ$ वाला $\triangle ABC$ बनाने के लिए $12\text{ cm}$ रेखाखंड के सिरों पर कौन-से कोण बनाएँगे?',
    'To construct $\triangle ABC$ with perimeter $12\text{ cm}$, $\angle B = 60^\circ$, and $\angle C = 45^\circ$, which angles are drawn at the endpoints of the $12\text{ cm}$ segment?',
    $json$[{"key":"A","text_hi":"$60^\\circ$ और $45^\\circ$","text_en":"$60^\\circ$ and $45^\\circ$"},{"key":"B","text_hi":"$120^\\circ$ और $90^\\circ$","text_en":"$120^\\circ$ and $90^\\circ$"},{"key":"C","text_hi":"$30^\\circ$ और $22.5^\\circ$","text_en":"$30^\\circ$ and $22.5^\\circ$"},{"key":"D","text_hi":"$15^\\circ$ और $30^\\circ$","text_en":"$15^\\circ$ and $30^\\circ$"}]$json$::jsonb, 'C',
    'दोनों आधार कोणों के आधे ($\frac{60^\circ}{2}$ व $\frac{45^\circ}{2}$) बनाए जाते हैं।', 'Construct half of each base angle ($\frac{60^\circ}{2}$ and $\frac{45^\circ}{2}$).',
    '$\frac{60^\circ}{2} = 30^\circ$ और $\frac{45^\circ}{2} = 22.5^\circ$।', '$\frac{60^\circ}{2} = 30^\circ$ and $\frac{45^\circ}{2} = 22.5^\circ$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000028-0011-4000-8000-000000000018', 'bseb-9-math', 'bseb-9-math-ch11', 'Exam Pool: Ex 11.2 Q5 समकोण त्रिभुज भुजाएँ', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2025',
    'एक समकोण त्रिभुज का आधार $12\text{ cm}$ तथा कर्ण व अन्य भुजा का योग $18\text{ cm}$ है (Ex 11.2 Q5)। उसके कर्ण की लंबाई कितनी होगी?',
    'A right triangle has base $12\text{ cm}$ and the sum of its hypotenuse and other side is $18\text{ cm}$ (Ex 11.2 Q5). Its hypotenuse is:',
    $json$[{"key":"A","text_hi":"$10\\text{ cm}$","text_en":"$10\\text{ cm}$"},{"key":"B","text_hi":"$15\\text{ cm}$","text_en":"$15\\text{ cm}$"},{"key":"C","text_hi":"$14\\text{ cm}$","text_en":"$14\\text{ cm}$"},{"key":"D","text_hi":"$13\\text{ cm}$","text_en":"$13\\text{ cm}$"}]$json$::jsonb, 'D',
    'मान लें लंब $= x$ और कर्ण $= 18 - x$; पाइथागोरस $x^2 + 12^2 = (18 - x)^2$ हल करें।', 'Solve $x^2 + 12^2 = (18 - x)^2$ to find leg $x$ and hypotenuse $18 - x$.',
    '$144 = 324 - 36x \implies x = 5\text{ cm} \implies$ कर्ण $= 18 - 5 = 13\text{ cm}$।', '$x = 5\text{ cm}$, so hypotenuse $= 18 - 5 = 13\text{ cm}$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000028-0011-4000-8000-000000000019', 'bseb-9-math', 'bseb-9-math-ch11', 'लघु उत्तरीय (2 अंक): केवल पटरी व परकार से 75° कोण की रचना', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2024',
    'केवल पटरी और परकार की सहायता से $75^\circ$ के कोण की रचना कीजिए तथा रचना के प्रमुख चरण लिखिए।',
    'Construct an angle of $75^\circ$ using ruler and compass only, and write the main steps of construction.',
    NULL, NULL,
    'पहले $60^\circ$ और $90^\circ$ बनाएँ, फिर उन दोनों के बीच के $30^\circ$ का समद्विभाजन करें।', 'Construct $60^\circ$ and $90^\circ$ first, then bisect the $30^\circ$ angle between them.',
    NULL, NULL,
    '1. **मूल कोण ($60^\circ, 120^\circ$ व $90^\circ$):** किरण $OA$ खींचें। $O$ को केंद्र मानकर सुविधाजनक त्रिज्या से चाप लगाएँ जो $OA$ को $B$ पर काटे। उसी त्रिज्या से $B$ से पहला कट $C$ ($60^\circ$) और $C$ से दूसरा कट $D$ ($120^\circ$) लगाएँ। $C$ व $D$ से समान चाप काटकर $OE$ ($90^\circ$) खींचें जो मुख्य चाप को $F$ पर काटे।
2. **$75^\circ$ की प्राप्ति:** अब $C$ ($60^\circ$) और $F$ ($90^\circ$) को केंद्र मानकर समान त्रिज्या से चाप काटें जो $G$ पर मिलें। किरण $OG$ खींचें। यही अभीष्ट कोण $\angle AOG = 60^\circ + \frac{30^\circ}{2} = \mathbf{75^\circ}$ है।', '1. **Base Angles ($60^\circ, 120^\circ, 90^\circ$):** Draw ray $OA$ and an arc cutting $OA$ at $B$. Using the same radius, mark $C$ ($60^\circ$) and $D$ ($120^\circ$). Bisect $CD$ to draw dotted ray $OE$ ($90^\circ$) meeting the arc at $F$.
2. **Bisecting $60^\circ$ and $90^\circ$:** With centres $C$ and $F$, draw equal intersecting arcs at $G$. Ray $OG$ gives $\angle AOG = \frac{60^\circ + 90^\circ}{2} = \mathbf{75^\circ}$.',
    $json$[{"cue_hi":"पहला चाप 60°, दूसरा 120°, दोनों का मध्य = 90°","cue_en":"1st arc 60°, 2nd 120°, bisector = 90°"},{"cue_hi":"60° और 90° का समद्विभाजन = 75°","cue_en":"Bisecting 60° and 90° gives 75°"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"परकार से 60°, 120° और 90° के स्वच्छ चाप बनाना","criterion_en":"Drawing neat compass arcs for 60°, 120°, and 90°"},{"step_no":2,"marks":1,"criterion_hi":"60° व 90° का समद्विभाजन कर 75° कोण खींचना व चरण लिखना","criterion_en":"Bisecting 60°–90° to obtain 75° with clear steps"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000028-0011-4000-8000-000000000020', 'bseb-9-math', 'bseb-9-math-ch11', 'दीर्घ उत्तरीय (5 अंक): त्रिभुज रचना (Ex 11.2 Q1 — योग प्रकार)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2025',
    'एक त्रिभुज $ABC$ की रचना कीजिए जिसमें $BC = 7\text{ cm}$, $\angle B = 75^\circ$ और $AB + AC = 13\text{ cm}$ हो। रचना के चरण तथा औचित्य भी लिखिए (Ex 11.2 Q1)।',
    'Construct a triangle $ABC$ in which $BC = 7\text{ cm}$, $\angle B = 75^\circ$, and $AB + AC = 13\text{ cm}$. Write steps of construction and justification (Ex 11.2 Q1).',
    NULL, NULL,
    '$BC = 7\text{ cm}$ खींचकर $B$ पर परकार से $75^\circ$ बनाएँ, किरण पर $BD = 13\text{ cm}$ काटें और $DC$ का लंब समद्विभाजक खींचें।', 'Draw $BC = 7\text{ cm}$, construct $75^\circ$ ray at $B$, cut $BD = 13\text{ cm}$, and bisect $DC$ perpendicularly.',
    NULL, NULL,
    '1. **आधार व कोण रचना:** पटरी से $BC = 7\text{ cm}$ खींचिए। बिंदु $B$ पर केवल परकार से ($60^\circ$ व $90^\circ$ को समद्विभाजित कर) $\angle CBX = 75^\circ$ बनाइए।
2. **योग चाप काटना:** किरण $BX$ पर $B$ को केंद्र मानकर $13\text{ cm}$ त्रिज्या का चाप काटिए, जो बिंदु $D$ देता है ($BD = 13\text{ cm}$)। $D$ को $C$ से मिलाइए।
3. **लंब समद्विभाजक से शीर्ष $A$:** रेखाखंड $DC$ का लंब समद्विभाजक $PQ$ खींचिए जो रेखाखंड $BD$ को बिंदु $A$ पर प्रतिच्छेद करता है। $A$ को $C$ से मिलाइए — $\triangle ABC$ अभीष्ट त्रिभुज है।
4. **औचित्य (Justification):** चूँकि बिंदु $A$ रेखाखंड $DC$ के लंब समद्विभाजक $PQ$ पर स्थित है, इसलिए $AD = AC$। अतः:
   $$AB + AC = AB + AD = BD = 13\text{ cm}$$
   तथा $BC = 7\text{ cm}$ और $\angle ABC = 75^\circ$ (रचना से)। अतः $\triangle ABC$ अभीष्ट त्रिभुज है।', '1. **Base & Angle:** Draw $BC = 7\text{ cm}$ and construct $\angle CBX = 75^\circ$ at $B$ using compass ($60^\circ$ & $90^\circ$ bisector).
2. **Cut Sum Segment:** Cut $BD = 13\text{ cm}$ on ray $BX$ and join $DC$.
3. **Locate Vertex $A$:** Draw the perpendicular bisector $PQ$ of $DC$ intersecting $BD$ at $A$. Join $AC$ to complete $\triangle ABC$.
4. **Justification:** Since $A$ lies on the perpendicular bisector of $DC$, $AD = AC$. Therefore $AB + AC = AB + AD = BD = 13\text{ cm}$, with $BC = 7\text{ cm}$ and $\angle B = 75^\circ$.',
    $json$[{"cue_hi":"BC = 7 cm खींचकर परकार से ∠B = 75° बनाएँ","cue_en":"Draw BC = 7 cm and compass ∠B = 75°"},{"cue_hi":"किरण BX पर BD = 13 cm काटकर DC मिलाएँ","cue_en":"Cut BD = 13 cm on BX and join DC"},{"cue_hi":"DC का लंब समद्विभाजक ⇒ AD = AC ⇒ AB + AC = 13 cm","cue_en":"Perpendicular bisector of DC ⇒ AD = AC ⇒ AB + AC = 13 cm"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1.5,"criterion_hi":"BC = 7 cm तथा परकार से शुद्ध 75° कोण की रचना","criterion_en":"Accurate BC = 7 cm and compass-constructed 75° angle"},{"step_no":2,"marks":1.5,"criterion_hi":"BD = 13 cm काटकर DC का लंब समद्विभाजक खींचना व △ABC पूर्ण करना","criterion_en":"Cutting BD = 13 cm, bisecting DC perpendicularly, and joining AC"},{"step_no":3,"marks":1,"criterion_hi":"रचना के क्रमिक और स्पष्ट चरण लिखना","criterion_en":"Writing clear, sequential steps of construction"},{"step_no":4,"marks":1,"criterion_hi":"AD = AC द्वारा AB + AC = BD = 13 cm का औचित्य सिद्ध करना","criterion_en":"Proving justification AD = AC ⇒ AB + AC = 13 cm"}]$json$::jsonb,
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
-- CHAPTER 12: BSEB-9-MATH-CH12 — Heron's Formula
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-9-math-ch12',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: हीरोन का सूत्र (कक्षा 9 — सबसे आसान 8 अंक!)",
  "title_en": "30-Second Mindmap: Heron's Formula (Guaranteed 8 Marks!)",
  "read_time_seconds": 30,
  "central_node": {
    "id": "m9-12-root",
    "label_hi": "हीरोन का सूत्र (अध्याय 12)",
    "label_en": "Heron's Formula (Ch 12)",
    "subtitle_hi": "बिना ऊँचाई जाने केवल तीनों भुजाओं से किसी भी खेत/त्रिभुज का क्षेत्रफल!",
    "subtitle_en": "Area of Any Triangle or Field Directly from 3 Sides — No Height Needed!"
  },
  "branches": [
    {
      "id": "m9-12-b1",
      "label_hi": "1. अर्धपरिमाप व मुख्य सूत्र",
      "label_en": "1. Semi-Perimeter & Core Formula",
      "color": "#1E3A8A",
      "formula_latex": "s = \\frac{a+b+c}{2}, \\quad \\Delta = \\sqrt{s(s-a)(s-b)(s-c)}",
      "children": [
        {
          "id": "m9-12-b1a",
          "label_hi": "पहले s = (a + b + c)/2 निकालें, फिर (s−a), (s−b), (s−c)",
          "label_en": "Compute s first, then all three differences (s−a), (s−b), (s−c)"
        },
        {
          "id": "m9-12-b1b",
          "label_hi": "अभाज्य गुणनखंड से जोड़े बनाकर वर्गमूल निकालें (बड़ा गुणा न करें!)",
          "label_en": "Factorize into pairs before taking square root (never multiply huge numbers!)"
        }
      ]
    },
    {
      "id": "m9-12-b2",
      "label_hi": "2. विशेष त्रिभुज शॉर्टकट",
      "label_en": "2. Special Triangle Shortcuts",
      "color": "#047857",
      "formula_latex": "\\Delta_{\\text{equilateral}} = \\frac{\\sqrt{3}}{4}a^2, \\quad h = \\frac{\\sqrt{3}}{2}a",
      "children": [
        {
          "id": "m9-12-b2a",
          "label_hi": "समबाहु त्रिभुज (a, a, a): s = 3a/2 ⇒ क्षेत्रफल = (√3 / 4) a²",
          "label_en": "Equilateral (a, a, a): s = 3a/2 ⇒ Area = (√3 / 4) a²"
        },
        {
          "id": "m9-12-b2b",
          "label_hi": "समकोण त्रिभुज (a² + b² = c²): सीधे (1/2) × आधार × लंब लगाएँ",
          "label_en": "Right triangle (a² + b² = c²): directly use (1/2) × base × height"
        }
      ]
    },
    {
      "id": "m9-12-b3",
      "label_hi": "3. अनुपात व बाड़ (Fencing) प्रश्न",
      "label_en": "3. Ratio & Fencing Problems",
      "color": "#B45309",
      "formula_latex": "12x + 17x + 25x = 540 \\implies x = 10",
      "children": [
        {
          "id": "m9-12-b3a",
          "label_hi": "अनुपात a:b:c और परिमाप P दें → ax + bx + cx = P से भुजाएँ निकालें",
          "label_en": "Given ratio & perimeter → solve ax + bx + cx = P for sides"
        },
        {
          "id": "m9-12-b3b",
          "label_hi": "काँटेदार तार की लंबाई = परिमाप − फाटक (Gate) की चौड़ाई!",
          "label_en": "Barbed wire length = Perimeter − Gate width!"
        }
      ]
    },
    {
      "id": "m9-12-b4",
      "label_hi": "4. चतुर्भुज व समलंब क्षेत्रफल (Ex 12.2)",
      "label_en": "4. Quadrilateral & Trapezium (Ex 12.2)",
      "color": "#7C3AED",
      "formula_latex": "\\operatorname{ar}(ABCD) = \\operatorname{ar}(\\triangle ABD) + \\operatorname{ar}(\\triangle BCD)",
      "children": [
        {
          "id": "m9-12-b4a",
          "label_hi": "विकर्ण खींचकर चतुर्भुज को दो त्रिभुजों में बाँटें और क्षेत्रफल जोड़ दें",
          "label_en": "Split quadrilateral along a diagonal into 2 triangles and add areas"
        },
        {
          "id": "m9-12-b4b",
          "label_hi": "समलंब (Ex 12.2 Q9): समांतर रेखा खींचकर समांतर चतुर्भुज + हीरोन त्रिभुज!",
          "label_en": "Trapezium (Ex 12.2 Q9): draw parallel line ⇒ parallelogram + Heron triangle!"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "math9-12-sec1-formula",
    "order": 1,
    "heading_hi": "1. अर्धपरिमाप s और हीरोन का सूत्र — बिना ऊँचाई के खेत का सटीक रकबा",
    "heading_en": "1. Semi-Perimeter s & Heron's Formula — Measuring Any Field Without Height",
    "analogy_hi": "बिहार के गाँव में अमीन (खेत नापने वाला) जब धान या गेहूँ से भरे **तिरछे त्रिभुजाकार खेत** का क्षेत्रफल निकालता है, तो वह खड़ी फसल के बीच घुसकर $90^\\circ$ की ऊँचाई नहीं नाप सकता! वह केवल बाहर की तीनों मेड़ों $a, b, c$ की लंबाई फीते से नापता है, अर्धपरिमाप $s = \\frac{a+b+c}{2}$ निकालता है और **हीरोन के सूत्र** $\\sqrt{s(s-a)(s-b)(s-c)}$ से 1 मिनट में खेत का सटीक क्षेत्रफल निकाल देता है!",
    "analogy_en": "When a village surveyor (Amin) in Bihar measures an irregular triangular paddy field filled with standing crops, dropping an internal perpendicular height is impossible! He simply tapes the three boundary ridges $a, b, c$, finds semi-perimeter $s = \\frac{a+b+c}{2}$, and applies **Heron’s Formula** $\\sqrt{s(s-a)(s-b)(s-c)}$ to get the exact area in one minute!",
    "visual_diagram": {
      "type": "FORMULA_CARD",
      "title_hi": "हीरोन का सूत्र और उससे निगमित 4 प्रमुख क्षेत्रफल सूत्र",
      "title_en": "Heron's Formula & 4 Derived Area Formulas",
      "formulas": [
        {
          "latex": "s = \\frac{a + b + c}{2}",
          "meaning_hi": "त्रिभुज का अर्धपरिमाप (Semi-perimeter = परिमाप का आधा)",
          "meaning_en": "Semi-perimeter of a triangle (half of perimeter)",
          "example_hi": "भुजाएँ 13, 14, 15 cm ⇒ s = (13+14+15)/2 = 21 cm",
          "example_en": "Sides 13, 14, 15 cm ⇒ s = 42/2 = 21 cm"
        },
        {
          "latex": "\\Delta = \\sqrt{s(s - a)(s - b)(s - c)}",
          "meaning_hi": "हीरोन का सूत्र (किसी भी त्रिभुज के लिए, चाहे ऊँचाई ज्ञात हो या न हो)",
          "meaning_en": "Heron's Formula for any triangle given its three sides",
          "example_hi": "a=13, b=14, c=15 ⇒ √(21×8×7×6) = 84 cm²",
          "example_en": "a=13, b=14, c=15 ⇒ √(21×8×7×6) = 84 cm²"
        },
        {
          "latex": "\\Delta_{\\text{equilateral}} = \\frac{\\sqrt{3}}{4}a^2, \\qquad h = \\frac{\\sqrt{3}}{2}a",
          "meaning_hi": "समबाहु त्रिभुज (भुजा a) का क्षेत्रफल और ऊँचाई (हीरोन सूत्र से निगमित)",
          "meaning_en": "Area and altitude of an equilateral triangle of side a",
          "example_hi": "a = 10 cm ⇒ क्षेत्रफल = 25√3 cm²; a = 60 cm ⇒ 900√3 cm²",
          "example_en": "a = 10 cm ⇒ Area = 25√3 cm²; a = 60 cm ⇒ 900√3 cm²"
        },
        {
          "latex": "h = \\frac{2 \\times \\Delta}{\\text{base}}",
          "meaning_hi": "हीरोन से क्षेत्रफल निकालकर किसी भी भुजा पर संगत ऊँचाई h ज्ञात करने का सूत्र",
          "meaning_en": "Finding altitude h to any side once Heron area Δ is known",
          "example_hi": "यदि Δ = 84 cm² और आधार = 14 cm ⇒ h = 168/14 = 12 cm",
          "example_en": "If Δ = 84 cm² and base = 14 cm ⇒ h = 168/14 = 12 cm"
        }
      ]
    },
    "concept_md_hi": "### हीरोन के सूत्र से समबाहु त्रिभुज का क्षेत्रफल निगमन (Ex 12.1 Q1)\nमाना समबाहु त्रिभुज की प्रत्येक भुजा $= a$ है।\n1. अर्धपरिमाप $s = \\frac{a + a + a}{2} = \\frac{3a}{2}$।\n2. प्रत्येक अंतर: $s - a = \\frac{3a}{2} - a = \\frac{a}{2}$।\n3. हीरोन सूत्र में रखने पर:\n   $$\\Delta = \\sqrt{\\frac{3a}{2} \\cdot \\frac{a}{2} \\cdot \\frac{a}{2} \\cdot \\frac{a}{2}} = \\sqrt{\\frac{3 a^4}{16}} = \\mathbf{\\frac{\\sqrt{3}}{4} a^2}$$\n4. यदि परिमाप $180\\text{ cm}$ दिया हो, तो $a = \\frac{180}{3} = 60\\text{ cm} \\implies \\Delta = \\frac{\\sqrt{3}}{4}(60)^2 = \\mathbf{900\\sqrt{3}\\text{ cm}^2}$!\n\n### गणना की स्वर्ण ट्रिक (कैलकुलेशन मिस्टेक से बचें!)\nकभी भी $s(s-a)(s-b)(s-c)$ का पूरा गुणा करके बड़ी संख्या (जैसे $7056$) न बनाएँ! सीधे **छोटे गुणनखंड करके जोड़े बाहर निकालें**:\n- जैसे $\\sqrt{21 \\times 8 \\times 7 \\times 6} = \\sqrt{(3\\times 7)(4\\times 2)(7)(2\\times 3)} = 3 \\times 7 \\times 2 \\times 2 = \\mathbf{84}$!",
    "concept_md_en": "### Deriving Equilateral Triangle Area via Heron (Ex 12.1 Q1)\nWith $a = b = c$: $s = \\frac{3a}{2}$ and $s - a = \\frac{a}{2}$, so:\n$$\\Delta = \\sqrt{\\frac{3a}{2} \\cdot \\frac{a}{2} \\cdot \\frac{a}{2} \\cdot \\frac{a}{2}} = \\frac{\\sqrt{3}}{4}a^2$$\nFor perimeter $180\\text{ cm}$, $a = 60\\text{ cm} \\implies \\Delta = 900\\sqrt{3}\\text{ cm}^2$.\n\n### Smart Square-Root Tip\nNever multiply into giant numbers! Factorize first and pull out pairs: $\\sqrt{21\\times 8\\times 7\\times 6} = \\sqrt{(3\\times 7)(4\\times 2)(7)(2\\times 3)} = 3\\times 7\\times 2\\times 2 = \\mathbf{84}$.",
    "exam_tip_hi": "सदा जाँच करें: $(s - a) + (s - b) + (s - c)$ का योग हमेशा ठीक $s$ के बराबर आता है! यदि न आए तो घटाव में त्रुटि है — तुरंत सुधार लें।",
    "exam_tip_en": "Instant self-check: $(s - a) + (s - b) + (s - c)$ MUST always equal $s$! If not, recheck subtraction immediately.",
    "glossary_terms": [
      {
        "term_hi": "अर्धपरिमाप (Semi-perimeter)",
        "term_en": "Semi-perimeter (s)",
        "pronunciation_hi": "अर्-ध-प-रि-मा-प",
        "definition_hi": "त्रिभुज की तीनों भुजाओं के योग का ठीक आधा: $s = \\frac{a+b+c}{2}$।",
        "definition_en": "Exact half of a triangle’s perimeter: $s = \\frac{a+b+c}{2}$."
      },
      {
        "term_hi": "विषमबाहु त्रिभुज",
        "term_en": "Scalene Triangle",
        "pronunciation_hi": "वि-षम-बा-हु त्रि-भुज",
        "definition_hi": "वह त्रिभुज जिसकी तीनों भुजाएँ असमान लंबाई की हों; इसका क्षेत्रफल हीरोन सूत्र से निकाला जाता है।",
        "definition_en": "A triangle with three unequal sides, best solved using Heron’s formula."
      }
    ],
    "quick_check": {
      "q_hi": "यदि किसी त्रिभुज की भुजाएँ $13\\text{ cm}, 14\\text{ cm}$ और $15\\text{ cm}$ हों, तो अर्धपरिमाप $s$ और क्षेत्रफल कितना होगा?",
      "q_en": "Find the semi-perimeter $s$ and area of a triangle with sides $13\\text{ cm}, 14\\text{ cm}, 15\\text{ cm}$.",
      "answer_hi": "$s = 21\\text{ cm}$; क्षेत्रफल $= \\sqrt{21 \\times 8 \\times 7 \\times 6} = 84\\text{ cm}^2$।",
      "answer_en": "$s = 21\\text{ cm}$; Area $= \\sqrt{21 \\times 8 \\times 7 \\times 6} = 84\\text{ cm}^2$."
    }
  },
  {
    "id": "math9-12-sec2-ratios-fencing",
    "order": 2,
    "heading_hi": "2. भुजा-अनुपात, विज्ञापन किराया (Ex 12.1 Q2) और खेत की बाड़ के प्रश्न",
    "heading_en": "2. Side Ratios, Flyover Wall Rent (Ex 12.1 Q2) & Field Fencing Problems",
    "analogy_hi": "पटना के **गंगा पथ / फ्लाईओवर** की त्रिभुजाकार दीवार ($122\\text{ m}, 22\\text{ m}, 120\\text{ m}$) पर एक कंपनी 3 महीने के लिए विज्ञापन लगाना चाहती है। चूँकि $22^2 + 120^2 = 484 + 14400 = 14884 = 122^2$, यह एक समकोण त्रिभुज भी है जिसका क्षेत्रफल $1320\\text{ m}^2$ आता है — और 3 महीने यानी $\\frac{3}{12} = \\frac{1}{4}$ वर्ष का किराया $1320 \\times 5000 \\times \\frac{1}{4} = \\text{Rs. } 16,50,000$ बनता है!",
    "analogy_en": "The triangular side wall of a flyover ($122\\text{ m}, 22\\text{ m}, 120\\text{ m}$) is rented for advertisements for 3 months at Rs. 5000 per $\\text{m}^2$ per year. Heron’s formula yields area $1320\\text{ m}^2$, and multiplying by $\\frac{3}{12}$ year gives exact rent Rs. $16,50,000$!",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "Ex 12.1 Q5: भुजाओं का अनुपात 12 : 17 : 25 और परिमाप 540 cm से क्षेत्रफल",
      "title_en": "Ex 12.1 Q5: Triangle with Side Ratio 12 : 17 : 25 & Perimeter 540 cm",
      "caption_hi": "12x + 17x + 25x = 540 ⇒ x = 10 ⇒ भुजाएँ 120 cm, 170 cm, 250 cm; s = 270 cm ⇒ क्षेत्रफल = 9000 cm²।",
      "caption_en": "12x + 17x + 25x = 540 ⇒ x = 10 ⇒ sides 120 cm, 170 cm, 250 cm; s = 270 cm ⇒ Area = 9000 cm².",
      "viewBox": "0 0 640 260",
      "elements": [
        {
          "kind": "polygon",
          "points": "110,205 530,205 235,55",
          "fill": "#ECFDF5",
          "stroke": "#047857",
          "strokeWidth": 3
        },
        {
          "kind": "label",
          "x": 96,
          "y": 215,
          "text_hi": "B",
          "text_en": "B",
          "fill": "#1E3A8A",
          "fontSize": 14,
          "anchor": "end",
          "bold": true
        },
        {
          "kind": "label",
          "x": 544,
          "y": 215,
          "text_hi": "C",
          "text_en": "C",
          "fill": "#1E3A8A",
          "fontSize": 14,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "label",
          "x": 235,
          "y": 42,
          "text_hi": "A",
          "text_en": "A",
          "fill": "#1E3A8A",
          "fontSize": 14,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 152,
          "y": 122,
          "text_hi": "a = 120 cm (12x)",
          "text_en": "a = 120 cm (12x)",
          "fill": "#047857",
          "fontSize": 12,
          "anchor": "end",
          "bold": true
        },
        {
          "kind": "label",
          "x": 405,
          "y": 118,
          "text_hi": "b = 170 cm (17x)",
          "text_en": "b = 170 cm (17x)",
          "fill": "#B45309",
          "fontSize": 12,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "label",
          "x": 320,
          "y": 228,
          "text_hi": "c = 250 cm (25x) | परिमाप = 540 cm",
          "text_en": "c = 250 cm (25x) | Perimeter = 540 cm",
          "fill": "#1E3A8A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "rect",
          "x": 220,
          "y": 138,
          "width": 220,
          "height": 42,
          "rx": 8,
          "fill": "#FEF3C7",
          "stroke": "#D97706",
          "strokeWidth": 1.8
        },
        {
          "kind": "label",
          "x": 330,
          "y": 164,
          "text_hi": "s = 270 ⇒ क्षेत्रफल = 9000 cm²",
          "text_en": "s = 270 ⇒ Area = 9000 cm²",
          "fill": "#92400E",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        }
      ]
    },
    "concept_md_hi": "### Ex 12.1 Q5 व Q6 के चरणबद्ध हल (वार्षिक परीक्षा के सितारे!)\n1. **Ex 12.1 Q5 (अनुपात $12:17:25$, परिमाप $540\\text{ cm}$):**\n   - $12x + 17x + 25x = 540 \\implies 54x = 540 \\implies x = 10$।\n   - भुजाएँ: $a = 120\\text{ cm}$, $b = 170\\text{ cm}$, $c = 250\\text{ cm}$; $s = \\frac{540}{2} = 270\\text{ cm}$।\n   - क्षेत्रफल $= \\sqrt{270 \\times 150 \\times 100 \\times 20} = \\sqrt{81 \\times 10^6} = \\mathbf{9000\\text{ cm}^2}$।\n2. **Ex 12.1 Q6 (समद्विबाहु त्रिभुज: परिमाप $30\\text{ cm}$, बराबर भुजाएँ $12\\text{ cm}$):**\n   - तीसरी भुजा $c = 30 - (12 + 12) = 6\\text{ cm}$; $s = 15\\text{ cm}$।\n   - क्षेत्रफल $= \\sqrt{15 \\times 3 \\times 3 \\times 9} = 3 \\times 3\\sqrt{15} = \\mathbf{9\\sqrt{15}\\text{ cm}^2}$।",
    "concept_md_en": "### Worked Board Favourites: Ex 12.1 Q5 & Q6\n1. **Ex 12.1 Q5 (Ratio $12:17:25$, Perimeter $540\\text{ cm}$):** $54x = 540 \\implies x = 10 \\implies$ sides $120, 170, 250\\text{ cm}$, $s = 270 \\implies \\Delta = \\sqrt{270\\times 150\\times 100\\times 20} = \\mathbf{9000\\text{ cm}^2}$.\n2. **Ex 12.1 Q6 (Isosceles, Perimeter $30\\text{ cm}$, equal sides $12\\text{ cm}$):** Third side $= 6\\text{ cm}$, $s = 15 \\implies \\Delta = \\sqrt{15\\times 3\\times 3\\times 9} = \\mathbf{9\\sqrt{15}\\text{ cm}^2}$.",
    "exam_tip_hi": "किराये या मजदूरी वाले प्रश्नों में **समय की इकाई** ध्यान से पढ़ें: दर यदि प्रति **वर्ष** दी हो और किराया **3 महीने** का निकालना हो, तो $\\frac{3}{12}$ से गुणा करना न भूलें!",
    "exam_tip_en": "Always check time units in rent problems: for 3 months at a per-year rate, multiply by $\\frac{3}{12} = \\frac{1}{4}$!",
    "glossary_terms": [
      {
        "term_hi": "समद्विबाहु त्रिभुज",
        "term_en": "Isosceles Triangle",
        "pronunciation_hi": "सम-द्वि-बा-हु त्रि-भुज",
        "definition_hi": "वह त्रिभुज जिसकी दो भुजाएँ बराबर होती हैं ($a, a, b$)।",
        "definition_en": "A triangle with two equal sides ($a, a, b$)."
      },
      {
        "term_hi": "बाड़ की लंबाई",
        "term_en": "Fencing Length",
        "pronunciation_hi": "बा-ड़ की लं-बाई",
        "definition_hi": "खेत की चारों ओर तार लगाने की लंबाई = परिमाप $-$ दरवाज़े/फाटक की चौड़ाई।",
        "definition_en": "Length of barbed wire required = Perimeter minus width of any gate."
      }
    ],
    "quick_check": {
      "q_hi": "यदि किसी त्रिभुज की भुजाओं का अनुपात $3 : 4 : 5$ और परिमाप $36\\text{ cm}$ हो, तो उसका क्षेत्रफल क्या होगा?",
      "q_en": "Find the area of a triangle whose sides are in the ratio $3 : 4 : 5$ with perimeter $36\\text{ cm}$.",
      "answer_hi": "$12x = 36 \\implies x = 3 \\implies$ भुजाएँ $9, 12, 15\\text{ cm}$ (समकोण) $\\implies \\Delta = \\frac{1}{2}\\times 9\\times 12 = 54\\text{ cm}^2$।",
      "answer_en": "Sides are $9, 12, 15\\text{ cm}$ (right triangle) $\\implies \\Delta = \\frac{1}{2}(9)(12) = 54\\text{ cm}^2$."
    }
  },
  {
    "id": "math9-12-sec3-quadrilaterals",
    "order": 3,
    "heading_hi": "3. चतुर्भुजों और समलंब खेतों का क्षेत्रफल — विकर्ण विभाजन विधि (Ex 12.2)",
    "heading_en": "3. Area of Quadrilaterals & Trapezium Fields via Diagonal Splitting (Ex 12.2)",
    "analogy_hi": "मान लीजिए आपके गाँव के **चार कोनों वाले टेढ़े खेत $ABCD$** का क्षेत्रफल निकालना है। केवल एक रस्सी उसके **विकर्ण $BD$** पर खींच दीजिए — चार कोनों वाला खेत तुरंत **दो त्रिभुजों** ($\\triangle ABD$ और $\\triangle BCD$) में बँट जाएगा! दोनों त्रिभुजों का क्षेत्रफल अलग-अलग निकालकर जोड़ते ही पूरे खेत का क्षेत्रफल तैयार!",
    "analogy_en": "Need the area of an irregular four-sided village plot $ABCD$? Stretch a single measuring rope along **diagonal $BD$** — it splits the quadrilateral into **two triangles** ($\\triangle ABD$ and $\\triangle BCD$)! Find each triangle’s area and sum them!",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "Ex 12.2 चतुर्भुज एवं समलंब क्षेत्रफल निकालने का 4-चरण फ़्लोचार्ट",
      "title_en": "4-Step Flowchart for Quadrilateral & Trapezium Areas (Ex 12.2)",
      "direction": "TB",
      "steps": [
        {
          "id": "m12s1",
          "label_hi": "चरण 1: समकोण (90°) वाले कोने के सामने का विकर्ण खींचें",
          "label_en": "Step 1: Draw the Diagonal Opposite Any 90° Corner",
          "detail_hi": "जैसे Ex 12.2 Q1 में ∠C = 90° है ⇒ विकर्ण BD = √(12² + 5²) = 13 m निकालें!",
          "detail_en": "In Ex 12.2 Q1, ∠C = 90° ⇒ diagonal BD = √(12² + 5²) = 13 m!",
          "accent": "indigo"
        },
        {
          "id": "m12s2",
          "label_hi": "चरण 2: समकोण त्रिभुज का क्षेत्रफल (1/2 × आधार × लंब) से निकालें",
          "label_en": "Step 2: Compute Right Triangle Area via (1/2) × base × height",
          "detail_hi": "△BCD का क्षेत्रफल = (1/2) × 12 × 5 = 30 m² (तुरंत!)।",
          "detail_en": "ar(△BCD) = (1/2) × 12 × 5 = 30 m² instantly!",
          "accent": "emerald"
        },
        {
          "id": "m12s3",
          "label_hi": "चरण 3: दूसरे विषमबाहु त्रिभुज पर हीरोन का सूत्र लगाएँ",
          "label_en": "Step 3: Apply Heron’s Formula to the Second Triangle",
          "detail_hi": "△ABD (9, 8, 13 m) ⇒ s = 15 ⇒ √(15×6×7×2) = 6√35 ≈ 35.5 m²।",
          "detail_en": "△ABD (9, 8, 13 m) ⇒ s = 15 ⇒ 6√35 ≈ 35.5 m².",
          "accent": "amber"
        },
        {
          "id": "m12s4",
          "label_hi": "चरण 4: दोनों क्षेत्रफल जोड़ें (या समलंब में h = 2Δ/आधार लगाएँ)",
          "label_en": "Step 4: Sum Both Areas (or Find h = 2Δ/base for Trapezium)",
          "detail_hi": "कुल पार्क क्षेत्रफल = 30 + 35.5 = 65.5 m² (लगभग)!",
          "detail_en": "Total park area = 30 + 35.5 = 65.5 m² (approx.)!",
          "accent": "slate"
        }
      ],
      "edges": [
        {
          "from": "m12s1",
          "to": "m12s2"
        },
        {
          "from": "m12s2",
          "to": "m12s3"
        },
        {
          "from": "m12s3",
          "to": "m12s4"
        }
      ]
    },
    "concept_md_hi": "### Ex 12.2 Q9 (समलंब खेत — कक्षा 9 का सबसे शानदार 5-अंकीय प्रश्न!)\nएक समलंब खेत की समांतर भुजाएँ $25\\text{ m}$ और $10\\text{ m}$ हैं तथा असमांतर भुजाएँ $14\\text{ m}$ और $13\\text{ m}$ हैं। खेत का क्षेत्रफल ज्ञात करें।\n1. **रचना:** एक असमांतर भुजा ($13\\text{ m}$) के समांतर रेखा खींचें — खेत एक समांतर चतुर्भुज (आधार $10\\text{ m}$) और एक त्रिभुज (भुजाएँ $13\\text{ m}, 14\\text{ m}$ तथा $25 - 10 = 15\\text{ m}$) में बँट गया!\n2. **हीरोन से त्रिभुज का क्षेत्रफल:** $s = \\frac{13 + 14 + 15}{2} = 21\\text{ m} \\implies \\Delta = \\sqrt{21 \\times 8 \\times 7 \\times 6} = \\mathbf{84\\text{ m}^2}$।\n3. **समलंब की ऊँचाई $h$:** $\\frac{1}{2} \\times 15 \\times h = 84 \\implies h = \\frac{168}{15} = \\mathbf{11.2\\text{ m}}$।\n4. **समलंब खेत का कुल क्षेत्रफल:** $\\frac{1}{2}(25 + 10) \\times 11.2 = 35 \\times 5.6 = \\mathbf{196\\text{ m}^2}$!",
    "concept_md_en": "### Signature 5-Mark Problem: Ex 12.2 Q9 (Trapezium Field)\nParallel sides $25\\text{ m}, 10\\text{ m}$; non-parallel sides $14\\text{ m}, 13\\text{ m}$.\n1. Draw a line parallel to the $13\\text{ m}$ side to form a parallelogram ($10\\text{ m}$ base) + triangle ($13, 14, 15\\text{ m}$).\n2. Heron area of triangle: $s = 21 \\implies \\Delta = 84\\text{ m}^2$.\n3. Height $h = \\frac{2 \\times 84}{15} = 11.2\\text{ m}$.\n4. Total trapezium area $= \\frac{1}{2}(25 + 10)(11.2) = \\mathbf{196\\text{ m}^2}$!",
    "exam_tip_hi": "Ex 12.2 Q9 में ऊँचाई $h = 11.2\\text{ m}$ निकालने के बाद सीधे $\\frac{1}{2}(a+b)h = 196\\text{ m}^2$ या $84 + 10 \\times 11.2 = 196\\text{ m}^2$ से दोनों विधियों से जाँच कर सकते हैं!",
    "exam_tip_en": "Double-check Ex 12.2 Q9 two ways: $\\frac{1}{2}(35)(11.2) = 196$ AND $84 + 10(11.2) = 196\\text{ m}^2$!",
    "glossary_terms": [
      {
        "term_hi": "समलंब ऊँचाई विधि",
        "term_en": "Trapezium Height Method",
        "pronunciation_hi": "सम-लंब ऊँ-चाई वि-धि",
        "definition_hi": "समलंब में समांतर रेखा खींचकर बने त्रिभुज का क्षेत्रफल हीरोन से निकालकर $h = \\frac{2\\Delta}{b}$ प्राप्त करना।",
        "definition_en": "Finding trapezium altitude via Heron area of the separated triangle: $h = \\frac{2\\Delta}{b}$."
      },
      {
        "term_hi": "समचतुर्भुज घास मैदान",
        "term_en": "Rhombus Grazing Field",
        "pronunciation_hi": "सम-च-तुर्-भुज घा-स मै-दान",
        "definition_hi": "विकर्ण से दो सर्वांगसम त्रिभुजों में बँटकर कुल क्षेत्रफल $= 2 \\times \\Delta$ देता है (Ex 12.2 Q5)।",
        "definition_en": "Diagonal splits a rhombus into two congruent triangles giving total area $= 2\\Delta$ (Ex 12.2 Q5)."
      }
    ],
    "quick_check": {
      "q_hi": "एक समचतुर्भुज की प्रत्येक भुजा $30\\text{ m}$ और बड़ा विकर्ण $48\\text{ m}$ है (Ex 12.2 Q5)। एक त्रिभुज ($30, 30, 48$) का क्षेत्रफल $432\\text{ m}^2$ हो, तो $18$ गायों में प्रत्येक गाय को चरने के लिए कितना क्षेत्रफल मिलेगा?",
      "q_en": "Each half-triangle of a rhombus field has area $432\\text{ m}^2$ (Ex 12.2 Q5). How much grazing area does each of $18$ cows get?",
      "answer_hi": "कुल क्षेत्रफल $= 2 \\times 432 = 864\\text{ m}^2 \\implies$ प्रति गाय $= \\frac{864}{18} = 48\\text{ m}^2$।",
      "answer_en": "Total area $= 864\\text{ m}^2 \\implies$ per cow $= \\frac{864}{18} = 48\\text{ m}^2$."
    }
  },
  {
    "id": "math9-12-sec4-comparison",
    "order": 4,
    "heading_hi": "4. किस त्रिभुज में कौन-सा सूत्र लगाएँ — त्वरित निर्णय तालिका",
    "heading_en": "4. Which Triangle Formula to Choose — Instant Decision Table",
    "analogy_hi": "परीक्षा में समय बचाना टॉपर्स की सबसे बड़ी कला है! यदि त्रिभुज समकोण या समबाहु है तो लंबा हीरोन सूत्र लगाने के बजाय 2-सेकंड का सीधा शॉर्टकट लगाएँ — और यदि तीनों भुजाएँ अलग हैं तो हीरोन सूत्र अपनाएँ।",
    "analogy_en": "Exam toppers save precious minutes by picking the fastest formula: use shortcuts for right or equilateral triangles, and unleash Heron’s formula for scalene triangles!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "विभिन्न त्रिभुजों एवं चतुर्भुजों के क्षेत्रफल सूत्रों की तुलना",
      "title_en": "Comparison of Area Formulas for Triangles & Quadrilaterals",
      "headers_hi": [
        "आकृति का प्रकार",
        "कब पहचानें",
        "सबसे तेज व सटीक सूत्र"
      ],
      "headers_en": [
        "Figure Type",
        "How to Recognize",
        "Fastest Exact Formula"
      ],
      "rows": [
        {
          "cells_hi": [
            "विषमबाहु त्रिभुज (a, b, c)",
            "तीनों भुजाएँ दी हों, ऊँचाई न हो",
            "Δ = √(s(s−a)(s−b)(s−c)), जहाँ s = (a+b+c)/2"
          ],
          "cells_en": [
            "Scalene Triangle (a, b, c)",
            "All 3 sides given, no height",
            "Δ = √(s(s−a)(s−b)(s−c)), s = (a+b+c)/2"
          ]
        },
        {
          "cells_hi": [
            "समबाहु त्रिभुज (भुजा a)",
            "तीनों भुजाएँ बराबर (a, a, a)",
            "Δ = (√3 / 4) a² तथा ऊँचाई h = (√3 / 2) a"
          ],
          "cells_en": [
            "Equilateral Triangle (side a)",
            "All 3 sides equal (a, a, a)",
            "Δ = (√3 / 4) a² and altitude h = (√3 / 2) a"
          ]
        },
        {
          "cells_hi": [
            "समकोण त्रिभुज (a, b, c)",
            "एक कोण 90° या a² + b² = c² (जैसे 3-4-5, 5-12-13)",
            "Δ = (1/2) × आधार × लंब"
          ],
          "cells_en": [
            "Right Triangle (a, b, c)",
            "One 90° angle or a² + b² = c²",
            "Δ = (1/2) × base × height"
          ]
        },
        {
          "cells_hi": [
            "समद्विबाहु त्रिभुज (a, a, b)",
            "दो भुजाएँ बराबर (a) व आधार (b)",
            "हीरोन सूत्र या Δ = (b/4)√(4a² − b²)"
          ],
          "cells_en": [
            "Isosceles Triangle (a, a, b)",
            "Two equal sides a & base b",
            "Heron formula or Δ = (b/4)√(4a² − b²)"
          ]
        },
        {
          "cells_hi": [
            "सामान्य चतुर्भुज (ABCD)",
            "4 भुजाएँ + 1 विकर्ण या 1 समकोण",
            "विकर्ण से दो त्रिभुजों के क्षेत्रफलों का योग"
          ],
          "cells_en": [
            "General Quadrilateral",
            "4 sides + 1 diagonal or 90° corner",
            "Sum of 2 triangles formed by diagonal"
          ]
        }
      ]
    },
    "concept_md_hi": "### दशमलव वर्गमूल के 5 सबसे उपयोगी मान (Ex 12.2 के लिए रट लें!)\n- $\\sqrt{2} \\approx 1.414$, $\\sqrt{3} \\approx 1.732$, $\\sqrt{5} \\approx 2.236$, $\\sqrt{6} \\approx 2.45$, $\\sqrt{35} \\approx 5.916$।\n- *जैसे Ex 12.2 Q1 में:* $6\\sqrt{35} \\approx 6 \\times 5.916 = 35.5\\text{ m}^2$।",
    "concept_md_en": "### 5 Must-Know Square Root Values for Ex 12.2\n- $\\sqrt{2} \\approx 1.414$, $\\sqrt{3} \\approx 1.732$, $\\sqrt{5} \\approx 2.236$, $\\sqrt{6} \\approx 2.45$, $\\sqrt{35} \\approx 5.916$.",
    "exam_tip_hi": "यदि प्रश्न में $\\sqrt{3}$ का दशमलव मान न दिया हो, तो उत्तर को $900\\sqrt{3}\\text{ cm}^2$ या $9\\sqrt{15}\\text{ cm}^2$ के सटीक करणी रूप में ही छोड़ दें!",
    "exam_tip_en": "Leave answers in exact surd form (like $900\\sqrt{3}\\text{ cm}^2$) unless a decimal approximation is explicitly requested.",
    "glossary_terms": [
      {
        "term_hi": "करणी रूप (Surd Form)",
        "term_en": "Exact Surd Form",
        "pronunciation_hi": "कर-णी रू-प",
        "definition_hi": "अपरिमेय वर्गमूल को बिना दशमलव सन्निकटन के सटीक रूप (जैसे $25\\sqrt{3}$) में लिखना।",
        "definition_en": "Writing an irrational square root exactly (such as $25\\sqrt{3}$) without decimal rounding."
      },
      {
        "term_hi": "परिमाप (2s)",
        "term_en": "Perimeter (2s)",
        "pronunciation_hi": "प-रि-मा-प",
        "definition_hi": "तीनों भुजाओं का कुल योग, जो अर्धपरिमाप $s$ का ठीक दुगुना ($2s$) होता है।",
        "definition_en": "Total sum of three sides, equal to twice the semi-perimeter ($2s$)."
      }
    ],
    "quick_check": {
      "q_hi": "यदि किसी समबाहु त्रिभुज का क्षेत्रफल $16\\sqrt{3}\\text{ cm}^2$ है, तो उसकी प्रत्येक भुजा कितनी होगी?",
      "q_en": "If the area of an equilateral triangle is $16\\sqrt{3}\\text{ cm}^2$, find the length of each side.",
      "answer_hi": "$\\frac{\\sqrt{3}}{4}a^2 = 16\\sqrt{3} \\implies a^2 = 64 \\implies a = 8\\text{ cm}$।",
      "answer_en": "$\\frac{\\sqrt{3}}{4}a^2 = 16\\sqrt{3} \\implies a^2 = 64 \\implies a = 8\\text{ cm}$."
    }
  },
  {
    "id": "math9-12-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (NCERT/SCERT बिहार) के संपूर्ण अभ्यास हल एवं मुख्य उदाहरण",
    "heading_en": "5. Complete NCERT/SCERT Bihar Textbook Exercise Solutions & Key Examples",
    "analogy_hi": "NCERT कक्षा 9 की प्रश्नावली 12.1 और 12.2 के सभी महत्त्वपूर्ण प्रश्नों के सटीक सूत्र और अंतिम उत्तर एक स्थान पर नीचे दिए गए हैं।",
    "analogy_en": "Every exercise from NCERT Class 9 Ex 12.1 and Ex 12.2 is summarized with exact answers below.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "NCERT/SCERT बिहार अध्याय 12 (Ex 12.1 व 12.2) संपूर्ण अभ्यास हल तालिका",
      "title_en": "NCERT/SCERT Bihar Ch 12 (Ex 12.1 & 12.2) Complete Exercise Solutions",
      "headers_hi": [
        "प्रश्नावली / प्रश्न",
        "दिए गए मान व विधि",
        "सटीक अंतिम उत्तर"
      ],
      "headers_en": [
        "Exercise / Question",
        "Given Data & Method",
        "Exact Final Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "Ex 12.1 Q1 (यातायात संकेत बोर्ड)",
            "समबाहु △, परिमाप = 180 cm ⇒ a = 60 cm",
            "900√3 cm²"
          ],
          "cells_en": [
            "Ex 12.1 Q1 (Traffic Signal Board)",
            "Equilateral △, perimeter = 180 cm ⇒ a = 60 cm",
            "900√3 cm²"
          ]
        },
        {
          "cells_hi": [
            "Ex 12.1 Q2 (फ्लाईओवर दीवार)",
            "भुजाएँ 122, 22, 120 m; दर 5000/m²/वर्ष, 3 माह",
            "क्षेत्रफल 1320 m²; किराया = Rs. 16,50,000"
          ],
          "cells_en": [
            "Ex 12.1 Q2 (Flyover Wall)",
            "Sides 122, 22, 120 m; Rs. 5000/m²/yr for 3 months",
            "Area 1320 m²; Rent = Rs. 16,50,000"
          ]
        },
        {
          "cells_hi": [
            "Ex 12.1 Q3 (पार्क फिसलपट्टी)",
            "भुजाएँ 15 m, 11 m, 6 m ⇒ s = 16 m",
            "20√2 m²"
          ],
          "cells_en": [
            "Ex 12.1 Q3 (Park Slide Wall)",
            "Sides 15 m, 11 m, 6 m ⇒ s = 16 m",
            "20√2 m²"
          ]
        },
        {
          "cells_hi": [
            "Ex 12.1 Q4 (अज्ञात तीसरी भुजा)",
            "a = 18 cm, b = 10 cm, परिमाप = 42 cm ⇒ c = 14 cm",
            "21√11 cm²"
          ],
          "cells_en": [
            "Ex 12.1 Q4 (Missing 3rd Side)",
            "a = 18, b = 10, perimeter = 42 ⇒ c = 14 cm",
            "21√11 cm²"
          ]
        },
        {
          "cells_hi": [
            "Ex 12.1 Q5 (अनुपात 12:17:25)",
            "परिमाप 540 cm ⇒ भुजाएँ 120, 170, 250 cm",
            "9000 cm²"
          ],
          "cells_en": [
            "Ex 12.1 Q5 (Ratio 12:17:25)",
            "Perimeter 540 cm ⇒ sides 120, 170, 250 cm",
            "9000 cm²"
          ]
        },
        {
          "cells_hi": [
            "Ex 12.1 Q6 (समद्विबाहु △)",
            "परिमाप 30 cm, बराबर भुजाएँ 12 cm ⇒ c = 6 cm",
            "9√15 cm²"
          ],
          "cells_en": [
            "Ex 12.1 Q6 (Isosceles △)",
            "Perimeter 30 cm, equal sides 12 cm ⇒ c = 6 cm",
            "9√15 cm²"
          ]
        },
        {
          "cells_hi": [
            "Ex 12.2 Q1 (चतुर्भुज पार्क)",
            "∠C = 90°, AB=9, BC=12, CD=5, AD=8 m ⇒ BD=13",
            "30 + 6√35 ≈ 65.5 m²"
          ],
          "cells_en": [
            "Ex 12.2 Q1 (Quadrilateral Park)",
            "∠C = 90°, BD = 13 m; sum of 2 triangles",
            "30 + 6√35 ≈ 65.5 m²"
          ]
        },
        {
          "cells_hi": [
            "Ex 12.2 Q2 (चतुर्भुज ABCD)",
            "AB=3, BC=4, CD=4, DA=5, AC=5 cm",
            "6 + 2√21 ≈ 15.2 cm²"
          ],
          "cells_en": [
            "Ex 12.2 Q2 (Quadrilateral ABCD)",
            "△ABC right (3,4,5) + △ACD (5,4,5)",
            "6 + 2√21 ≈ 15.2 cm²"
          ]
        },
        {
          "cells_hi": [
            "Ex 12.2 Q4 (समांतर चतुर्भुज व △)",
            "समान आधार 28 cm; △ भुजाएँ 26, 28, 30 cm ⇒ Δ = 336",
            "समांतर चतुर्भुज की ऊँचाई h = 336/28 = 12 cm"
          ],
          "cells_en": [
            "Ex 12.2 Q4 (Same Area △ & Parallelogram)",
            "Triangle (26, 28, 30) ⇒ Δ = 336 cm²",
            "Parallelogram height h = 336/28 = 12 cm"
          ]
        },
        {
          "cells_hi": [
            "Ex 12.2 Q5 (18 गायों का समचतुर्भुज)",
            "भुजा 30 m, विकर्ण 48 m ⇒ कुल 864 m²",
            "प्रत्येक गाय के लिए 864 / 18 = 48 m²"
          ],
          "cells_en": [
            "Ex 12.2 Q5 (18 Cows Rhombus Field)",
            "Side 30 m, diagonal 48 m ⇒ total 864 m²",
            "Area per cow = 864 / 18 = 48 m²"
          ]
        },
        {
          "cells_hi": [
            "Ex 12.2 Q6 (छाते के 10 टुकड़े)",
            "1 टुकड़ा (50, 50, 20 cm) = 200√6 cm²",
            "प्रत्येक रंग के 5 टुकड़े = 1000√6 cm²"
          ],
          "cells_en": [
            "Ex 12.2 Q6 (10-Piece Umbrella)",
            "1 piece (50, 50, 20 cm) = 200√6 cm²",
            "Each colour (5 pieces) = 1000√6 cm²"
          ]
        },
        {
          "cells_hi": [
            "Ex 12.2 Q9 (समलंब खेत)",
            "समांतर 25 व 10 m, असमांतर 14 व 13 m; h = 11.2 m",
            "कुल क्षेत्रफल = 196 m²"
          ],
          "cells_en": [
            "Ex 12.2 Q9 (Trapezium Field)",
            "Parallel 25 & 10 m, sides 14 & 13 m; h = 11.2 m",
            "Total Area = 196 m²"
          ]
        }
      ]
    },
    "concept_md_hi": "### Ex 12.2 Q8 (16 त्रिभुजाकार टाइलों की पॉलिश का खर्च)\n- एक टाइल की भुजाएँ $9\\text{ cm}, 28\\text{ cm}, 35\\text{ cm}$ हैं $\\implies s = 36\\text{ cm}$।\n- एक टाइल का क्षेत्रफल $= \\sqrt{36 \\times 27 \\times 8 \\times 1} = 36\\sqrt{6} \\approx 88.2\\text{ cm}^2$।\n- $16$ टाइलों का कुल क्षेत्रफल $= 16 \\times 88.2 = 1411.2\\text{ cm}^2$, और $50$ पैसे प्रति $\\text{cm}^2$ से कुल खर्च $= 1411.2 \\times 0.50 = \\mathbf{\\text{Rs. } 705.60}$!",
    "concept_md_en": "### Ex 12.2 Q8 (Polishing 16 Triangular Tiles)\n- One tile ($9, 28, 35\\text{ cm}$): $s = 36 \\implies \\Delta = 36\\sqrt{6} \\approx 88.2\\text{ cm}^2$.\n- 16 tiles total $= 1411.2\\text{ cm}^2$; polishing cost at 50 paise/$\\text{cm}^2 = \\mathbf{\\text{Rs. } 705.60}$.",
    "exam_tip_hi": "पैसे को रुपये में बदलना न भूलें: $50$ पैसे $= \\text{Rs. } 0.50 = \\text{Rs. } \\frac{1}{2}$!",
    "exam_tip_en": "Always convert paise to rupees carefully: $50\\text{ paise} = \\text{Rs. } 0.50$!",
    "glossary_terms": [
      {
        "term_hi": "विकर्ण विभाजन",
        "term_en": "Diagonal Triangulation",
        "pronunciation_hi": "वि-कर्-ण वि-भा-जन",
        "definition_hi": "किसी चतुर्भुज या बहुभुज को विकर्णों से त्रिभुजों में बाँटकर क्षेत्रफल जोड़ना।",
        "definition_en": "Splitting a polygon into triangles along diagonals to compute its total area."
      },
      {
        "term_hi": "समबाहु ऊँचाई",
        "term_en": "Equilateral Altitude",
        "pronunciation_hi": "सम-बा-हु ऊँ-चाई",
        "definition_hi": "भुजा $a$ वाले समबाहु त्रिभुज की ऊँचाई $h = \\frac{\\sqrt{3}}{2}a$ होती है।",
        "definition_en": "Height of an equilateral triangle of side $a$, equal to $\\frac{\\sqrt{3}}{2}a$."
      }
    ],
    "quick_check": {
      "q_hi": "भुजाएँ $6\\text{ m}, 11\\text{ m}, 15\\text{ m}$ वाले त्रिभुज का क्षेत्रफल (Ex 12.1 Q3) कितना होगा?",
      "q_en": "Find the area of the triangle with sides $6\\text{ m}, 11\\text{ m}, 15\\text{ m}$ (Ex 12.1 Q3).",
      "answer_hi": "$s = 16\\text{ m} \\implies \\Delta = \\sqrt{16 \\times 10 \\times 5 \\times 1} = 20\\sqrt{2}\\text{ m}^2$।",
      "answer_en": "$s = 16\\text{ m} \\implies \\Delta = \\sqrt{16 \\times 10 \\times 5 \\times 1} = 20\\sqrt{2}\\text{ m}^2$."
    }
  },
  {
    "id": "math9-12-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड कक्षा 9 वार्षिक परीक्षा प्रश्न बैंक एवं मॉडल प्रश्नोत्तर",
    "heading_en": "6. BSEB Class 9 Annual Exam Question Bank & Model Q&A",
    "analogy_hi": "हीरोन का सूत्र बिहार बोर्ड कक्षा 9 का सबसे अधिक स्कोरिंग अध्याय है — नीचे उच्च-संभावना OMR, 2-अंकीय और 5-अंकीय मॉडल प्रश्न दिए गए हैं।",
    "analogy_en": "Heron’s Formula is one of the highest-scoring BSEB Class 9 chapters. Master these high-frequency OMR, 2M, and 5M items.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB कक्षा 9 वार्षिक परीक्षा — अध्याय 12 (हीरोन का सूत्र) प्रश्न बैंक",
      "title_en": "BSEB Class 9 Annual Exam — Chapter 12 (Heron's Formula) Model Bank",
      "headers_hi": [
        "मॉडल प्रश्न (अंक)",
        "प्रयुक्त सूत्र",
        "त्वरित उत्तर"
      ],
      "headers_en": [
        "Model Question (Marks)",
        "Formula Used",
        "Quick Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "भुजा 2√3 cm वाले समबाहु त्रिभुज का क्षेत्रफल (1M)",
            "(√3/4) × (2√3)² = (√3/4) × 12",
            "3√3 cm²"
          ],
          "cells_en": [
            "Area of equilateral triangle of side 2√3 cm (1M)",
            "(√3/4) × 12",
            "3√3 cm²"
          ]
        },
        {
          "cells_hi": [
            "त्रिभुज की भुजाएँ दोगुनी करने पर क्षेत्रफल कितना बढ़ेगा? (1M)",
            "नया क्षेत्रफल = 4Δ ⇒ वृद्धि = 3Δ",
            "4 गुना हो जाएगा (300% वृद्धि!)"
          ],
          "cells_en": [
            "If each side of a triangle is doubled, % increase in area (1M)",
            "New area = 4Δ ⇒ increase = 3Δ",
            "300% increase (becomes 4 times)"
          ]
        },
        {
          "cells_hi": [
            "भुजाएँ 56, 60, 52 cm वाले △ का क्षेत्रफल (2M)",
            "s = 84; √(84 × 28 × 24 × 32)",
            "1344 cm²"
          ],
          "cells_en": [
            "Area of triangle with sides 56, 60, 52 cm (2M)",
            "s = 84; √(84 × 28 × 24 × 32)",
            "1344 cm²"
          ]
        },
        {
          "cells_hi": [
            "समबाहु त्रिभुज का क्षेत्रफल 36√3 cm² हो तो परिमाप (2M)",
            "(√3/4)a² = 36√3 ⇒ a = 12",
            "परिमाप = 3 × 12 = 36 cm"
          ],
          "cells_en": [
            "Perimeter of equilateral triangle of area 36√3 cm² (2M)",
            "a² = 144 ⇒ a = 12",
            "Perimeter = 36 cm"
          ]
        },
        {
          "cells_hi": [
            "Ex 12.1 Q5 (12:17:25) या Ex 12.2 Q9 (समलंब 196 m²) (5M)",
            "हीरोन सूत्र + समलंब ऊँचाई h",
            "9000 cm² / 196 m² (पूर्ण 5 अंक)"
          ],
          "cells_en": [
            "Ex 12.1 Q5 (12:17:25) or Ex 12.2 Q9 (trapezium) (5M)",
            "Heron + trapezium height h",
            "9000 cm² / 196 m² (Full 5 marks)"
          ]
        }
      ]
    },
    "concept_md_hi": "### टॉपर ट्रिक (OMR में बार-बार आने वाला): भुजाएँ दोगुनी होने पर क्षेत्रफल में प्रतिशत वृद्धि!\n- यदि त्रिभुज की प्रत्येक भुजा $a, b, c$ को दोगुना ($2a, 2b, 2c$) कर दिया जाए, तो नया अर्धपरिमाप $s' = 2s$।\n- नया क्षेत्रफल $\\Delta' = \\sqrt{2s \\cdot 2(s-a) \\cdot 2(s-b) \\cdot 2(s-c)} = \\sqrt{16} \\Delta = 4\\Delta$।\n- **वृद्धि** $= 4\\Delta - \\Delta = 3\\Delta \\implies$ प्रतिशत वृद्धि $= \\frac{3\\Delta}{\\Delta} \\times 100\\% = \\mathbf{300\\%}$! *(जल्दबाज़ी में $200\\%$ या $400\\%$ न टिक करें!)*",
    "concept_md_en": "### Topper OMR Trap: Doubling Each Side of a Triangle\n- Doubling $(a, b, c) \\to (2a, 2b, 2c)$ scales area by $2^2 = 4$ ($\\Delta' = 4\\Delta$).\n- **Increase** $= 4\\Delta - \\Delta = 3\\Delta \\implies$ percentage increase $= \\mathbf{300\\%}$ (NOT $200\\%$ or $400\\%$)!",
    "exam_tip_hi": "अंत में वर्ग मात्रक ($\\text{cm}^2$ या $\\text{m}^2$) अवश्य लिखें — मात्रक छूटने पर $0.5$ अंक कट सकते हैं।",
    "exam_tip_en": "Always attach square units ($\\text{cm}^2$ or $\\text{m}^2$) to final area answers.",
    "glossary_terms": [
      {
        "term_hi": "प्रतिशत वृद्धि",
        "term_en": "Percentage Increase",
        "pronunciation_hi": "प्र-ति-शत वृद्-धि",
        "definition_hi": "नए मान और मूल मान के अंतर का मूल मान के सापेक्ष प्रतिशत: $\\frac{\\text{New} - \\text{Original}}{\\text{Original}} \\times 100\\%$।",
        "definition_en": "Relative increase computed as $\\frac{\\text{New} - \\text{Original}}{\\text{Original}} \\times 100\\%$."
      },
      {
        "term_hi": "समबाहु परिमाप",
        "term_en": "Equilateral Perimeter",
        "pronunciation_hi": "सम-बा-हु प-रि-मा-प",
        "definition_hi": "भुजा $a$ वाले समबाहु त्रिभुज का परिमाप $P = 3a$ होता है।",
        "definition_en": "Perimeter of an equilateral triangle of side $a$, equal to $3a$."
      }
    ],
    "quick_check": {
      "q_hi": "यदि किसी त्रिभुज की प्रत्येक भुजा दोगुनी कर दी जाए, तो उसके क्षेत्रफल में कितने प्रतिशत की वृद्धि होगी?",
      "q_en": "If each side of a triangle is doubled, what is the percentage increase in its area?",
      "answer_hi": "नया क्षेत्रफल $4\\Delta$, वृद्धि $3\\Delta \\implies \\mathbf{300\\%}$ वृद्धि!",
      "answer_en": "New area is $4\\Delta$, increase is $3\\Delta \\implies \\mathbf{300\\%}$ increase!"
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [
    {
      "latex": "s = \\frac{a + b + c}{2}",
      "label_hi": "अर्धपरिमाप सूत्र",
      "label_en": "Semi-perimeter Formula",
      "when_to_use_hi": "हीरोन सूत्र का पहला अनिवार्य चरण।",
      "when_to_use_en": "First step in every Heron’s formula problem."
    },
    {
      "latex": "\\Delta = \\sqrt{s(s - a)(s - b)(s - c)}",
      "label_hi": "हीरोन का क्षेत्रफल सूत्र",
      "label_en": "Heron's Area Formula",
      "when_to_use_hi": "जब त्रिभुज की तीनों भुजाएँ a, b, c ज्ञात हों।",
      "when_to_use_en": "When all three side lengths a, b, c are known."
    },
    {
      "latex": "\\Delta_{\\text{eq}} = \\frac{\\sqrt{3}}{4}a^2, \\qquad h_{\\text{eq}} = \\frac{\\sqrt{3}}{2}a",
      "label_hi": "समबाहु त्रिभुज का क्षेत्रफल व ऊँचाई",
      "label_en": "Equilateral Triangle Area & Altitude",
      "when_to_use_hi": "जब तीनों भुजाएँ बराबर हों (त्वरित गणना हेतु)।",
      "when_to_use_en": "Fast formula when all three sides are equal."
    },
    {
      "latex": "h = \\frac{2\\Delta}{b}",
      "label_hi": "क्षेत्रफल से किसी भुजा पर संगत ऊँचाई",
      "label_en": "Altitude from Area and Base",
      "when_to_use_hi": "समलंब (Ex 12.2 Q9) या सबसे बड़ी/छोटी भुजा पर ऊँचाई निकालने में।",
      "when_to_use_en": "To find height in trapezium (Ex 12.2 Q9) or altitude to any side."
    }
  ],
  "key_dates_or_facts": [
    {
      "tag": "अलेक्ज़ेंड्रिया के हीरोन",
      "fact_hi": "यह सूत्र प्रसिद्ध गणितज्ञ हीरोन (Heron of Alexandria) द्वारा दिया गया था।",
      "fact_en": "Formulated by the ancient mathematician Heron of Alexandria."
    },
    {
      "tag": "दोगुनी भुजा = 300%",
      "fact_hi": "त्रिभुज की प्रत्येक भुजा दोगुनी करने पर क्षेत्रफल 4 गुना हो जाता है, यानी 300% की वृद्धि होती है।",
      "fact_en": "Doubling each side makes area 4 times larger — a 300% increase."
    },
    {
      "tag": "त्रिक पहचानें",
      "fact_hi": "(3,4,5), (5,12,13), (8,15,17), (22,120,122) समकोण त्रिक हैं — सीधे (1/2)ab से तुरंत उत्तर मिलता है!",
      "fact_en": "(3,4,5), (5,12,13), (8,15,17), (22,120,122) are right triples — use (1/2)ab directly!"
    },
    {
      "tag": "त्वरित जाँच",
      "fact_hi": "सदा (s − a) + (s − b) + (s − c) = s होता है — गणना के तुरंत बाद जाँचें!",
      "fact_en": "(s − a) + (s − b) + (s − c) always equals s — instant arithmetic verification!"
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "अर्धपरिमाप s की जगह पूरा परिमाप (a + b + c) सूत्र में रख देना।",
      "mistake_en": "Plugging full perimeter (a + b + c) instead of semi-perimeter s into Heron’s formula.",
      "fix_hi": "हमेशा पहले 2 से भाग देकर s निकालें: s = (a + b + c)/2।",
      "fix_en": "Always divide the perimeter by 2 first to obtain s."
    },
    {
      "mistake_hi": "भुजाएँ दोगुनी करने पर क्षेत्रफल वृद्धि को 200% या 400% लिख देना।",
      "mistake_en": "Writing 200% or 400% as the percentage increase when sides are doubled.",
      "fix_hi": "क्षेत्रफल 4 गुना होता है, वृद्धि = 4Δ − Δ = 3Δ ⇒ 300% वृद्धि।",
      "fix_en": "New area is 4Δ, so increase is 3Δ = 300%."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "अनुपात आधारित त्रिभुज क्षेत्रफल (Ex 12.1 Q5) एवं समद्विबाहु/समबाहु त्रिभुज",
      "topic_en": "Side-Ratio Triangles (Ex 12.1 Q5) & Equilateral/Isosceles Area",
      "years": [
        "2021",
        "2022",
        "2024",
        "2025"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "चतुर्भुज व समलंब खेत का क्षेत्रफल (Ex 12.2 Q1, Q5, Q9)",
      "topic_en": "Quadrilateral & Trapezium Field Areas (Ex 12.2)",
      "years": [
        "2020",
        "2023",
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
  'bseb-9-math-ch12',
  2,
  'छात्र हीरोन के सूत्र से किसी भी त्रिभुज का क्षेत्रफल बिना बड़ी गुणा किए गुणनखंड विधि से निकाल सकेंगे तथा विकर्ण विभाजन से चतुर्भुजों व समलंब खेतों का क्षेत्रफल ज्ञात कर सकेंगे।',
  'Students will apply Heron’s formula using prime-factor pairing and compute areas of quadrilaterals and trapeziums via diagonal splitting.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "हीरोन सूत्र का परिचय, समबाहु निगमन एवं गुणनखंड वर्गमूल ट्रिक",
    "phase_en": "Introduction to Heron's Formula, Equilateral Derivation & Factor Pairing",
    "teacher_action_hi": "गाँव के त्रिभुजाकार खेत के उदाहरण से ऊँचाई की समस्या बताएँ। हीरोन सूत्र से (√3/4)a² निगमित करें और (13, 14, 15) पर गुणनखंड जोड़े बनाकर 84 cm² निकालें।",
    "teacher_action_en": "Use a triangular village field to motivate Heron’s formula, derive (√3/4)a², and demonstrate factor-pairing on (13, 14, 15) to obtain 84 cm² without huge multiplication.",
    "student_check_hi": "छात्रों से (s−a)+(s−b)+(s−c)=s जाँच नियम का प्रयोग कर भुजाएँ 15, 11, 6 m का क्षेत्रफल निकलवाएँ।",
    "student_check_en": "Have students solve sides (15, 11, 6 m) while verifying (s−a)+(s−b)+(s−c) = s."
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "अनुपात प्रश्न (Ex 12.1 Q5), चतुर्भुज पार्क व समलंब खेत (Ex 12.2 Q1, Q9)",
    "phase_en": "Ratio Problems & Quadrilateral/Trapezium Applications (Ex 12.2)",
    "teacher_action_hi": "Ex 12.1 Q5 (12:17:25) तथा Ex 12.2 Q9 (समलंब 196 m²) को ब्लैकबोर्ड पर चरणबद्ध हल कराएँ और 300% वृद्धि वाला OMR प्रश्न समझाएँ।",
    "teacher_action_en": "Solve Ex 12.1 Q5 and Ex 12.2 Q9 step-by-step on the board and explain the 300% doubling-sides OMR trap.",
    "student_check_hi": "समचतुर्भुज के दो बराबर त्रिभुज और Ex 12.2 Q1 में विकर्ण BD = 13 m की जाँच लें।",
    "student_check_en": "Cold-call students to find diagonal BD = 13 m in Ex 12.2 Q1 and per-cow area in Q5."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड सूत्र बॉक्स — अध्याय 12 (हीरोन का सूत्र)",
    "heading_en": "Blackboard Formula Box — Chapter 12 (Heron's Formula)",
    "points_hi": [
      "अर्धपरिमाप s = (a + b + c) / 2 | जाँच: (s−a)+(s−b)+(s−c) = s",
      "हीरोन सूत्र: Δ = √(s(s − a)(s − b)(s − c))",
      "समबाहु △: Δ = (√3 / 4) a² | ऊँचाई h = (√3 / 2) a",
      "चतुर्भुज = △₁ + △₂ | भुजाएँ दोगुनी ⇒ क्षेत्रफल 4 गुना (300% वृद्धि)"
    ],
    "points_en": [
      "Semi-perimeter s = (a + b + c) / 2 | Check: (s−a)+(s−b)+(s−c) = s",
      "Heron's Formula: Δ = √(s(s − a)(s − b)(s − c))",
      "Equilateral △: Δ = (√3 / 4) a² | Height h = (√3 / 2) a",
      "Quadrilateral = △₁ + △₂ | Doubled sides ⇒ 4× area (+300%)"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "स्कूल के आँगन में त्रिभुजाकार खेत का रकबा नापें",
    "title_en": "Measure a Triangular Plot in the School Courtyard",
    "materials_hi": "चॉक और मीटर स्केल या 1 मीटर लंबी रस्सी।",
    "materials_en": "Chalk and a 1-metre string/scale.",
    "steps_hi": "छात्र 4–4 के समूह में ज़मीन पर एक बड़ा विषमबाहु त्रिभुज बनाएँ, केवल तीनों भुजाएँ नापें और हीरोन के सूत्र से क्षेत्रफल निकालें — फिर ऊँचाई नापकर (1/2)bh से उत्तर का मिलान करें!",
    "steps_en": "Groups draw a large scalene triangle on the ground, measure only its 3 sides, compute area via Heron’s formula, then measure the altitude to verify against (1/2)bh!"
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "NCERT Ex 12.1 Q1, Q3 और Q4 कॉपी में गुणनखंड विधि से हल करें।",
    "task_en": "Solve NCERT Ex 12.1 Q1, Q3, and Q4 using prime-factor pairing."
  },
  {
    "level": "BOARD",
    "task_hi": "Ex 12.1 Q5 (अनुपात 12:17:25), Q6 और Ex 12.2 Q1 हल करें।",
    "task_en": "Solve Ex 12.1 Q5, Q6, and Ex 12.2 Q1 cleanly with units."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "Ex 12.2 Q5 (18 गायों वाला समचतुर्भुज) तथा Q9 (समलंब खेत 196 m²) हल करें।",
    "task_en": "Solve Ex 12.2 Q5 (18 cows rhombus) and Q9 (trapezium field 196 m²)."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र s = a + b + c लेकर (बिना 2 से भाग दिए) हीरोन के सूत्र में मान रख देते हैं।",
    "misconception_en": "Using full perimeter a + b + c instead of semi-perimeter s in Heron’s formula.",
    "correction_hi": "नाम याद दिलाएँ: s का अर्थ \"Semi-perimeter (अर्धपरिमाप)\" है — आधा करना पहला कदम है!",
    "correction_en": "Reinforce that \"s\" stands for Semi-perimeter — always divide perimeter by 2 first!"
  },
  {
    "misconception_hi": "छात्र s(s−a)(s−b)(s−c) का बड़ा गुणा करके वर्गमूल निकालने में गलती करते हैं।",
    "misconception_en": "Multiplying all four factors into a giant number and failing the square root.",
    "correction_hi": "सदा छोटे गुणनखंडों में तोड़कर समान संख्याओं के जोड़े बाहर निकालने का अभ्यास कराएँ।",
    "correction_en": "Train students to factor each term first and pull identical pairs outside the root."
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
    '10000028-0012-4000-8000-000000000001', 'bseb-9-math', 'bseb-9-math-ch12', 'हीरोन सूत्र फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2024',
    'अर्धपरिमाप $s$ और हीरोन के क्षेत्रफल सूत्र को दोहराएँ।',
    'Recall semi-perimeter s and Heron''s triangle area formula.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "भुजाओं a, b, c वाले किसी भी त्रिभुज के लिए अर्धपरिमाप s और हीरोन का सूत्र क्या है?",
  "front_en": "State semi-perimeter s and Heron's formula for a triangle with sides a, b, c.",
  "back_hi": "अर्धपरिमाप s = (a + b + c)/2 तथा क्षेत्रफल Δ = √(s(s − a)(s − b)(s − c))। त्वरित जाँच: (s−a) + (s−b) + (s−c) = s।",
  "back_en": "Semi-perimeter s = (a + b + c)/2 and Area Δ = √(s(s − a)(s − b)(s − c)). Self-check: (s−a) + (s−b) + (s−c) = s.",
  "pronunciation_hi": "ही-रो-न का सू-त्र · अर्-ध-प-रि-मा-प",
  "mnemonic_hi": "ट्रिक: पहले आधा (s), फिर तीनों घटाएँ, फिर जोड़े बनाकर रूट से बाहर निकालें!",
  "mnemonic_en": "Tip: Halve perimeter for s, subtract each side, pair factors out of the root!",
  "formula_latex": "s = \\frac{a+b+c}{2}, \\qquad \\Delta = \\sqrt{s(s-a)(s-b)(s-c)}"
}$json$::jsonb,
    true
  ),
  (
    '10000028-0012-4000-8000-000000000002', 'bseb-9-math', 'bseb-9-math-ch12', 'समबाहु व 300% वृद्धि फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2023',
    'समबाहु त्रिभुज का क्षेत्रफल, ऊँचाई और भुजा दोगुनी करने पर क्षेत्रफल वृद्धि नियम याद करें।',
    'Recall equilateral triangle area/height and the doubling-sides area growth rule.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "भुजा a वाले समबाहु त्रिभुज का क्षेत्रफल व ऊँचाई क्या है? किसी त्रिभुज की प्रत्येक भुजा दोगुनी करने पर क्षेत्रफल कितना बढ़ता है?",
  "front_en": "What are the area and height of an equilateral triangle of side a? How much does area increase if every side is doubled?",
  "back_hi": "समबाहु क्षेत्रफल = (√3 / 4)a² और ऊँचाई = (√3 / 2)a। भुजाएँ दोगुनी करने पर क्षेत्रफल 4 गुना हो जाता है अर्थात् 300% वृद्धि होती है!",
  "back_en": "Equilateral area = (√3 / 4)a², height = (√3 / 2)a. Doubling all sides quadruples area — a 300% increase!",
  "pronunciation_hi": "सम-बा-हु त्रि-भुज क्षे-त्र-फल",
  "mnemonic_hi": "दोगुनी भुजा → 2² = 4 गुना क्षेत्रफल → वृद्धि (4 − 1) = 3 गुना = 300%!",
  "mnemonic_en": "Doubled sides → 2² = 4× area → Increase = 3× = 300%!",
  "formula_latex": "\\Delta_{\\text{eq}} = \\frac{\\sqrt{3}}{4}a^2, \\qquad h_{\\text{eq}} = \\frac{\\sqrt{3}}{2}a"
}$json$::jsonb,
    true
  ),
  (
    '10000028-0012-4000-8000-000000000003', 'bseb-9-math', 'bseb-9-math-ch12', 'त्रिभुज भुजा-क्षेत्रफल मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2024',
    'त्रिभुज की भुजाओं (स्तंभ A) को उनके सटीक क्षेत्रफल (स्तंभ B) से मिलाएँ:',
    'Match each triangle’s dimensions (Column A) with its exact area (Column B):',
    NULL, NULL,
    'हीरोन सूत्र या समबाहु/समकोण शॉर्टकट से प्रत्येक क्षेत्रफल निकालें।', 'Use Heron’s formula or equilateral/right-triangle shortcuts.',
    'भुजा 6, 8, 10 ⇒ 24 cm²; समबाहु भुजा 8 ⇒ 16√3 cm²; भुजा 13, 14, 15 ⇒ 84 cm²; समबाहु भुजा 60 ⇒ 900√3 cm²।', '(6,8,10) ⇒ 24 cm²; equilateral side 8 ⇒ 16√3 cm²; (13,14,15) ⇒ 84 cm²; equilateral side 60 ⇒ 900√3 cm².',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "प्रत्येक त्रिभुज को उसके सटीक क्षेत्रफल से जोड़ें",
  "instruction_en": "Match each triangle with its exact area",
  "pairs": [
    {
      "id": "m9-12-mp1",
      "left_hi": "भुजाएँ 6 cm, 8 cm, 10 cm",
      "left_en": "Sides 6 cm, 8 cm, 10 cm",
      "right_hi": "24 cm²",
      "right_en": "24 cm²"
    },
    {
      "id": "m9-12-mp2",
      "left_hi": "समबाहु त्रिभुज (भुजा = 8 cm)",
      "left_en": "Equilateral triangle (side = 8 cm)",
      "right_hi": "16√3 cm²",
      "right_en": "16√3 cm²"
    },
    {
      "id": "m9-12-mp3",
      "left_hi": "भुजाएँ 13 cm, 14 cm, 15 cm",
      "left_en": "Sides 13 cm, 14 cm, 15 cm",
      "right_hi": "84 cm²",
      "right_en": "84 cm²"
    },
    {
      "id": "m9-12-mp4",
      "left_hi": "समबाहु त्रिभुज (परिमाप = 180 cm)",
      "left_en": "Equilateral triangle (perimeter = 180 cm)",
      "right_hi": "900√3 cm²",
      "right_en": "900√3 cm²"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000028-0012-4000-8000-000000000004', 'bseb-9-math', 'bseb-9-math-ch12', 'चतुर्भुज विकर्ण विभाजन चित्र लैब', 'PRACTICE', 'DIAGRAM_LABEL', 'FOUNDATION', 'BSEB 2024',
    'Ex 12.2 Q1 के चतुर्भुज पार्क ABCD (∠C = 90°, BC = 12 m, CD = 5 m, AB = 9 m, AD = 8 m) के चित्र में (1), (2) और (3) पहचानें:',
    'Identify labeled parts (1), (2), and (3) in the quadrilateral park ABCD diagram (Ex 12.2 Q1):',
    NULL, NULL,
    'समकोण △BCD का कर्ण BD = 13 m, उसका क्षेत्रफल 30 m² और ऊपर वाला विषमबाहु त्रिभुज हीरोन से हल होगा।', 'Right triangle BCD has hypotenuse BD = 13 m and area 30 m²; upper scalene △ABD uses Heron.',
    '(1) विकर्ण BD = 13 m, (2) समकोण △BCD (क्षेत्रफल = 30 m²), (3) हीरोन △ABD (भुजाएँ 9, 8, 13 m)।', '(1) Diagonal BD = 13 m, (2) Right △BCD (area = 30 m²), (3) Heron △ABD (sides 9, 8, 13 m).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "DIAGRAM_LABEL",
  "instruction_hi": "चतुर्भुज पार्क ABCD में (1), (2) और (3) का सटीक विवरण चुनें",
  "instruction_en": "Select the exact descriptions for (1), (2), and (3) in park ABCD",
  "diagram": {
    "type": "SVG_DIAGRAM",
    "title_hi": "चतुर्भुज पार्क ABCD का विकर्ण BD द्वारा विभाजन (Ex 12.2 Q1)",
    "title_en": "Quadrilateral Park ABCD Split by Diagonal BD (Ex 12.2 Q1)",
    "caption_hi": "∠C = 90° होने से BD = √(12² + 5²) = 13 m प्राप्त होता है।",
    "caption_en": "With ∠C = 90°, Pythagoras gives BD = √(12² + 5²) = 13 m.",
    "viewBox": "0 0 560 250",
    "elements": [
      {
        "kind": "polygon",
        "points": "120,200 420,200 420,75",
        "fill": "#DBEAFE",
        "stroke": "#1E3A8A",
        "strokeWidth": 2.5
      },
      {
        "kind": "polygon",
        "points": "120,200 420,75 200,55",
        "fill": "#FEF3C7",
        "stroke": "#B45309",
        "strokeWidth": 2.5
      },
      {
        "kind": "line",
        "x1": 120,
        "y1": 200,
        "x2": 420,
        "y2": 75,
        "stroke": "#DC2626",
        "strokeWidth": 3,
        "dashed": true
      },
      {
        "kind": "rect",
        "x": 404,
        "y": 184,
        "width": 16,
        "height": 16,
        "fill": "none",
        "stroke": "#1E3A8A",
        "strokeWidth": 2
      },
      {
        "kind": "label",
        "x": 110,
        "y": 215,
        "text_hi": "B",
        "text_en": "B",
        "fill": "#1E3A8A",
        "fontSize": 13,
        "anchor": "end",
        "bold": true
      },
      {
        "kind": "label",
        "x": 432,
        "y": 215,
        "text_hi": "C (90°)",
        "text_en": "C (90°)",
        "fill": "#1E3A8A",
        "fontSize": 13,
        "anchor": "start",
        "bold": true
      },
      {
        "kind": "label",
        "x": 432,
        "y": 74,
        "text_hi": "D",
        "text_en": "D",
        "fill": "#1E3A8A",
        "fontSize": 13,
        "anchor": "start",
        "bold": true
      },
      {
        "kind": "label",
        "x": 192,
        "y": 45,
        "text_hi": "A",
        "text_en": "A",
        "fill": "#B45309",
        "fontSize": 13,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "label",
        "x": 270,
        "y": 220,
        "text_hi": "12 m",
        "text_en": "12 m",
        "fill": "#1E3A8A",
        "fontSize": 12,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "label",
        "x": 444,
        "y": 140,
        "text_hi": "5 m",
        "text_en": "5 m",
        "fill": "#1E3A8A",
        "fontSize": 12,
        "anchor": "start",
        "bold": true
      }
    ]
  },
  "hotspots": [
    {
      "id": "m9-12-h1",
      "x": 275,
      "y": 136,
      "label_code": "1",
      "answer_hi": "विकर्ण BD = 13 m (पाइथागोरस से)",
      "answer_en": "Diagonal BD = 13 m (by Pythagoras)",
      "options_hi": [
        "विकर्ण BD = 13 m (पाइथागोरस से)",
        "ऊँचाई 12 m",
        "अर्धपरिमाप s = 15 m"
      ],
      "options_en": [
        "Diagonal BD = 13 m (by Pythagoras)",
        "Height 12 m",
        "Semi-perimeter s = 15 m"
      ]
    },
    {
      "id": "m9-12-h2",
      "x": 345,
      "y": 165,
      "label_code": "2",
      "answer_hi": "समकोण △BCD (क्षेत्रफल = 30 m²)",
      "answer_en": "Right △BCD (Area = 30 m²)",
      "options_hi": [
        "समकोण △BCD (क्षेत्रफल = 30 m²)",
        "समबाहु △BCD (क्षेत्रफल = 60 m²)",
        "हीरोन △ABD"
      ],
      "options_en": [
        "Right △BCD (Area = 30 m²)",
        "Equilateral △BCD (Area = 60 m²)",
        "Heron △ABD"
      ]
    },
    {
      "id": "m9-12-h3",
      "x": 230,
      "y": 95,
      "label_code": "3",
      "answer_hi": "हीरोन △ABD (9 m, 8 m, 13 m)",
      "answer_en": "Heron △ABD (9 m, 8 m, 13 m)",
      "options_hi": [
        "हीरोन △ABD (9 m, 8 m, 13 m)",
        "समकोण △BCD",
        "समलंब भाग"
      ],
      "options_en": [
        "Heron △ABD (9 m, 8 m, 13 m)",
        "Right △BCD",
        "Trapezium part"
      ]
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000028-0012-4000-8000-000000000005', 'bseb-9-math', 'bseb-9-math-ch12', 'हीरोन अर्धपरिमाप वाक्य निर्माण', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB 2023',
    'हीरोन के सूत्र में अर्धपरिमाप की परिभाषा सही क्रम में बनाएँ:',
    'Assemble the definition of semi-perimeter in Heron’s formula in exact order:',
    NULL, NULL,
    '"त्रिभुज का" से शुरू करके "होता है" पर समाप्त करें।', 'Start with "त्रिभुज का" and finish with "होता है".',
    'सटीक कथन: "त्रिभुज का अर्धपरिमाप उसकी तीनों भुजाओं के योग का आधा होता है"।', 'Exact definition: "त्रिभुज का अर्धपरिमाप उसकी तीनों भुजाओं के योग का आधा होता है".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "अर्धपरिमाप की सटीक परिभाषा का वाक्य बनाएँ",
  "prompt_en": "Construct the exact definition of semi-perimeter",
  "grammar_formula": "विषय (त्रिभुज का अर्धपरिमाप) + मान (तीनों भुजाओं के योग का आधा) + क्रिया",
  "tokens": [
    "त्रिभुज",
    "का",
    "अर्धपरिमाप",
    "उसकी",
    "तीनों",
    "भुजाओं",
    "के",
    "योग",
    "का",
    "आधा",
    "होता",
    "है"
  ],
  "distractors": [
    "दुगुना",
    "वर्ग"
  ],
  "correct_sentence": "त्रिभुज का अर्धपरिमाप उसकी तीनों भुजाओं के योग का आधा होता है",
  "pronunciation_hi": "त्रि-भुज का अर्-ध-प-रि-मा-प उ-स-की ती-नों भु-जा-ओं के यो-ग का आ-धा हो-ता है"
}$json$::jsonb,
    true
  ),
  (
    '10000028-0012-4000-8000-000000000006', 'bseb-9-math', 'bseb-9-math-ch12', 'भुजा दोगुनी प्रतिशत वृद्धि लैब', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2025',
    'यदि किसी त्रिभुज की प्रत्येक भुजा दोगुनी कर दी जाए, तो क्षेत्रफल में कितने प्रतिशत वृद्धि होगी? चार छात्रों ने तर्क दिया। 100% सही उत्तर चुनें:',
    'If every side of a triangle is doubled, what is the percentage increase in area? Four students gave answers. Choose the 100% accurate reasoning:',
    NULL, NULL,
    'नया क्षेत्रफल Δ'' = 4Δ निकलता है — प्रतिशत वृद्धि = [(Δ'' − Δ)/Δ] × 100%।', 'New area is Δ'' = 4Δ; compute percentage increase as [(4Δ − Δ)/Δ] × 100%.',
    'नया क्षेत्रफल = 4Δ ⇒ वृद्धि = 4Δ − Δ = 3Δ ⇒ प्रतिशत वृद्धि = (3Δ/Δ) × 100% = 300%।', 'New area = 4Δ ⇒ increase = 3Δ ⇒ percentage increase = 300%.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "कक्षा 9 OMR जाँच लैब: भुजाएँ दोगुनी होने पर क्षेत्रफल में प्रतिशत वृद्धि",
  "scene_title_en": "Class 9 OMR Audit Lab: % Increase in Area When Sides Double",
  "prompt_hi": "किस छात्र ने वृद्धि और नए मान का अंतर सही समझा?",
  "prompt_en": "Which student accurately distinguished total new area from percentage increase?",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "भुजा दोगुनी ⇒ क्षेत्रफल भी दोगुना ⇒ 100% वृद्धि लिखना।",
      "label_en": "Assume area also doubles and write 100% increase."
    },
    {
      "id": "c2",
      "icon": "PenTool",
      "label_hi": "भुजा दोगुनी ⇒ 200% वृद्धि सीधे लिख देना।",
      "label_en": "Directly write 200% increase because sides multiplied by 2."
    },
    {
      "id": "c3",
      "icon": "List",
      "label_hi": "नया क्षेत्रफल 4Δ आता है, इसलिए वृद्धि को ही 400% लिख देना।",
      "label_en": "Since new area is 4Δ, write 400% as the increase."
    },
    {
      "id": "c4",
      "icon": "Sigma",
      "label_hi": "नया क्षेत्रफल = √(16)Δ = 4Δ ⇒ वृद्धि = 4Δ − Δ = 3Δ ⇒ 300% वृद्धि सिद्ध करना।",
      "label_en": "Prove new area = 4Δ ⇒ increase = 4Δ − Δ = 3Δ ⇒ 300% increase."
    }
  ],
  "correct_choice_id": "c4"
}$json$::jsonb,
    true
  ),
  (
    '10000028-0012-4000-8000-000000000007', 'bseb-9-math', 'bseb-9-math-ch12', 'हीरोन सूत्र से समबाहु क्षेत्रफल', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'भुजा $10\text{ cm}$ वाले एक समबाहु त्रिभुज का क्षेत्रफल क्या होगा?',
    'What is the area of an equilateral triangle of side $10\text{ cm}$?',
    $json$[{"key":"A","text_hi":"$25\\sqrt{3}\\text{ cm}^2$","text_en":"$25\\sqrt{3}\\text{ cm}^2$"},{"key":"B","text_hi":"$50\\sqrt{3}\\text{ cm}^2$","text_en":"$50\\sqrt{3}\\text{ cm}^2$"},{"key":"C","text_hi":"$100\\sqrt{3}\\text{ cm}^2$","text_en":"$100\\sqrt{3}\\text{ cm}^2$"},{"key":"D","text_hi":"$20\\sqrt{3}\\text{ cm}^2$","text_en":"$20\\sqrt{3}\\text{ cm}^2$"}]$json$::jsonb, 'A',
    'सूत्र $\frac{\sqrt{3}}{4}a^2$ में $a = 10$ रखें।', 'Substitute $a = 10$ into $\frac{\sqrt{3}}{4}a^2$.',
    '$\frac{\sqrt{3}}{4} \times 100 = 25\sqrt{3}\text{ cm}^2$।', '$\frac{\sqrt{3}}{4} \times 100 = 25\sqrt{3}\text{ cm}^2$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000028-0012-4000-8000-000000000008', 'bseb-9-math', 'bseb-9-math-ch12', 'अर्धपरिमाप गणना', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    'यदि किसी त्रिभुज की भुजाएँ $13\text{ cm}$, $14\text{ cm}$ और $15\text{ cm}$ हैं, तो इसका क्षेत्रफल होगा:',
    'If the sides of a triangle are $13\text{ cm}$, $14\text{ cm}$, and $15\text{ cm}$, its area is:',
    $json$[{"key":"A","text_hi":"$42\\text{ cm}^2$","text_en":"$42\\text{ cm}^2$"},{"key":"B","text_hi":"$84\\text{ cm}^2$","text_en":"$84\\text{ cm}^2$"},{"key":"C","text_hi":"$96\\text{ cm}^2$","text_en":"$96\\text{ cm}^2$"},{"key":"D","text_hi":"$78\\text{ cm}^2$","text_en":"$78\\text{ cm}^2$"}]$json$::jsonb, 'B',
    '$s = 21$ निकालकर $\sqrt{21 \times 8 \times 7 \times 6}$ हल करें।', 'Find $s = 21$ and evaluate $\sqrt{21 \times 8 \times 7 \times 6}$.',
    '$\Delta = \sqrt{21 \times 8 \times 7 \times 6} = 84\text{ cm}^2$।', '$\Delta = \sqrt{21 \times 8 \times 7 \times 6} = 84\text{ cm}^2$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000028-0012-4000-8000-000000000009', 'bseb-9-math', 'bseb-9-math-ch12', 'समबाहु त्रिभुज की भुजा ज्ञात करना', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'यदि एक समबाहु त्रिभुज का क्षेत्रफल $16\sqrt{3}\text{ cm}^2$ है, तो इसका परिमाप क्या होगा?',
    'If the area of an equilateral triangle is $16\sqrt{3}\text{ cm}^2$, what is its perimeter?',
    $json$[{"key":"A","text_hi":"$16\\text{ cm}$","text_en":"$16\\text{ cm}$"},{"key":"B","text_hi":"$32\\text{ cm}$","text_en":"$32\\text{ cm}$"},{"key":"C","text_hi":"$24\\text{ cm}$","text_en":"$24\\text{ cm}$"},{"key":"D","text_hi":"$48\\text{ cm}$","text_en":"$48\\text{ cm}$"}]$json$::jsonb, 'C',
    '$\frac{\sqrt{3}}{4}a^2 = 16\sqrt{3}$ से $a = 8\text{ cm}$ निकालें, फिर $3a$ करें।', 'Find $a = 8\text{ cm}$ from $\frac{\sqrt{3}}{4}a^2 = 16\sqrt{3}$, then compute $3a$.',
    '$a^2 = 64 \implies a = 8\text{ cm} \implies$ परिमाप $= 3 \times 8 = 24\text{ cm}$।', '$a = 8\text{ cm} \implies \text{Perimeter} = 3 \times 8 = 24\text{ cm}$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000028-0012-4000-8000-000000000010', 'bseb-9-math', 'bseb-9-math-ch12', 'समद्विबाहु समकोण त्रिभुज', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2022',
    'एक समद्विबाहु समकोण त्रिभुज का क्षेत्रफल $8\text{ cm}^2$ है। इसके कर्ण की लंबाई होगी:',
    'An isosceles right triangle has area $8\text{ cm}^2$. The length of its hypotenuse is:',
    $json$[{"key":"A","text_hi":"$\\sqrt{16}\\text{ cm}$","text_en":"$\\sqrt{16}\\text{ cm}$"},{"key":"B","text_hi":"$\\sqrt{24}\\text{ cm}$","text_en":"$\\sqrt{24}\\text{ cm}$"},{"key":"C","text_hi":"$\\sqrt{48}\\text{ cm}$","text_en":"$\\sqrt{48}\\text{ cm}$"},{"key":"D","text_hi":"$\\sqrt{32}\\text{ cm}$","text_en":"$\\sqrt{32}\\text{ cm}$"}]$json$::jsonb, 'D',
    '$\frac{1}{2}a^2 = 8 \implies a = 4\text{ cm}$; कर्ण $= \sqrt{a^2 + a^2}$।', '$\frac{1}{2}a^2 = 8 \implies a = 4\text{ cm}$; hypotenuse $= \sqrt{4^2 + 4^2}$.',
    'कर्ण $= \sqrt{16 + 16} = \sqrt{32}\text{ cm} = 4\sqrt{2}\text{ cm}$।', 'Hypotenuse $= \sqrt{16 + 16} = \sqrt{32}\text{ cm}$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000028-0012-4000-8000-000000000011', 'bseb-9-math', 'bseb-9-math-ch12', 'Ex 12.1 Q3 फिसलपट्टी क्षेत्रफल', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2023',
    'किसी पार्क की त्रिभुजाकार दीवार की भुजाएँ $15\text{ m}$, $11\text{ m}$ और $6\text{ m}$ हैं। रंग करने योग्य क्षेत्रफल होगा:',
    'A triangular park wall has sides $15\text{ m}$, $11\text{ m}$, and $6\text{ m}$. The area to be painted is:',
    $json$[{"key":"A","text_hi":"$20\\sqrt{2}\\text{ m}^2$","text_en":"$20\\sqrt{2}\\text{ m}^2$"},{"key":"B","text_hi":"$10\\sqrt{2}\\text{ m}^2$","text_en":"$10\\sqrt{2}\\text{ m}^2$"},{"key":"C","text_hi":"$30\\sqrt{2}\\text{ m}^2$","text_en":"$30\\sqrt{2}\\text{ m}^2$"},{"key":"D","text_hi":"$40\\sqrt{2}\\text{ m}^2$","text_en":"$40\\sqrt{2}\\text{ m}^2$"}]$json$::jsonb, 'A',
    '$s = 16\text{ m}$; $\sqrt{16 \times 1 \times 5 \times 10}$ निकालें।', 'With $s = 16\text{ m}$, evaluate $\sqrt{16 \times 1 \times 5 \times 10}$.',
    '$\Delta = \sqrt{16 \times 50} = 4 \times 5\sqrt{2} = 20\sqrt{2}\text{ m}^2$।', '$\Delta = \sqrt{800} = 20\sqrt{2}\text{ m}^2$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000028-0012-4000-8000-000000000012', 'bseb-9-math', 'bseb-9-math-ch12', 'समबाहु त्रिभुज की ऊँचाई', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2021',
    'यदि एक समबाहु त्रिभुज की ऊँचाई $6\text{ cm}$ है, तो उसका क्षेत्रफल कितना होगा?',
    'If the height of an equilateral triangle is $6\text{ cm}$, its area is:',
    $json$[{"key":"A","text_hi":"$6\\sqrt{3}\\text{ cm}^2$","text_en":"$6\\sqrt{3}\\text{ cm}^2$"},{"key":"B","text_hi":"$12\\sqrt{3}\\text{ cm}^2$","text_en":"$12\\sqrt{3}\\text{ cm}^2$"},{"key":"C","text_hi":"$18\\sqrt{3}\\text{ cm}^2$","text_en":"$18\\sqrt{3}\\text{ cm}^2$"},{"key":"D","text_hi":"$36\\sqrt{3}\\text{ cm}^2$","text_en":"$36\\sqrt{3}\\text{ cm}^2$"}]$json$::jsonb, 'B',
    'सूत्र $\Delta = \frac{h^2}{\sqrt{3}}$ या $h = \frac{\sqrt{3}}{2}a$ लगाएँ।', 'Use $\Delta = \frac{h^2}{\sqrt{3}}$ or solve $\frac{\sqrt{3}}{2}a = 6$.',
    '$\Delta = \frac{6^2}{\sqrt{3}} = \frac{36}{\sqrt{3}} = 12\sqrt{3}\text{ cm}^2$।', '$\Delta = \frac{36}{\sqrt{3}} = 12\sqrt{3}\text{ cm}^2$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000028-0012-4000-8000-000000000013', 'bseb-9-math', 'bseb-9-math-ch12', 'भुजाओं का अनुपात 3:5:7', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2024',
    'एक त्रिभुज की भुजाएँ $3 : 5 : 7$ के अनुपात में हैं और उसका परिमाप $300\text{ m}$ है। इसका क्षेत्रफल होगा:',
    'The sides of a triangle are in the ratio $3 : 5 : 7$ and its perimeter is $300\text{ m}$. Its area is:',
    $json$[{"key":"A","text_hi":"$1000\\sqrt{3}\\text{ m}^2$","text_en":"$1000\\sqrt{3}\\text{ m}^2$"},{"key":"B","text_hi":"$2000\\sqrt{3}\\text{ m}^2$","text_en":"$2000\\sqrt{3}\\text{ m}^2$"},{"key":"C","text_hi":"$1500\\sqrt{3}\\text{ m}^2$","text_en":"$1500\\sqrt{3}\\text{ m}^2$"},{"key":"D","text_hi":"$3000\\sqrt{3}\\text{ m}^2$","text_en":"$3000\\sqrt{3}\\text{ m}^2$"}]$json$::jsonb, 'C',
    '$15x = 300 \implies x = 20 \implies$ भुजाएँ $60, 100, 140\text{ m}$, $s = 150$।', '$15x = 300 \implies$ sides $60, 100, 140\text{ m}$ and $s = 150$.',
    '$\Delta = \sqrt{150 \times 90 \times 50 \times 10} = 1500\sqrt{3}\text{ m}^2$।', '$\Delta = \sqrt{150 \times 90 \times 50 \times 10} = 1500\sqrt{3}\text{ m}^2$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000028-0012-4000-8000-000000000014', 'bseb-9-math', 'bseb-9-math-ch12', 'सबसे छोटी भुजा पर संगत ऊँचाई', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2025',
    'एक त्रिभुज की भुजाएँ $35\text{ cm}$, $54\text{ cm}$ और $61\text{ cm}$ हैं। यदि इसका क्षेत्रफल $420\sqrt{5}\text{ cm}^2$ हो, तो सबसे लंबी भुजा ($61\text{ cm}$) नहीं बल्कि सबसे छोटी भुजा ($35\text{ cm}$) पर शीर्षलंब कितना होगा?',
    'A triangle has sides $35\text{ cm}$, $54\text{ cm}$, $61\text{ cm}$ and area $420\sqrt{5}\text{ cm}^2$. Find the altitude corresponding to the shortest side ($35\text{ cm}$):',
    $json$[{"key":"A","text_hi":"$12\\sqrt{5}\\text{ cm}$","text_en":"$12\\sqrt{5}\\text{ cm}$"},{"key":"B","text_hi":"$16\\sqrt{5}\\text{ cm}$","text_en":"$16\\sqrt{5}\\text{ cm}$"},{"key":"C","text_hi":"$20\\sqrt{5}\\text{ cm}$","text_en":"$20\\sqrt{5}\\text{ cm}$"},{"key":"D","text_hi":"$24\\sqrt{5}\\text{ cm}$","text_en":"$24\\sqrt{5}\\text{ cm}$"}]$json$::jsonb, 'D',
    'सूत्र $h = \frac{2\Delta}{35}$ लगाएँ।', 'Apply $h = \frac{2\Delta}{35}$.',
    '$h = \frac{2 \times 420\sqrt{5}}{35} = 2 \times 12\sqrt{5} = 24\sqrt{5}\text{ cm}$।', '$h = \frac{840\sqrt{5}}{35} = 24\sqrt{5}\text{ cm}$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000028-0012-4000-8000-000000000015', 'bseb-9-math', 'bseb-9-math-ch12', 'Exam Pool: Ex 12.1 Q6 समद्विबाहु क्षेत्रफल', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2024',
    'एक समद्विबाहु त्रिभुज का परिमाप $30\text{ cm}$ और उसकी बराबर भुजाएँ $12\text{ cm}$ लंबी हैं। इसका क्षेत्रफल होगा:',
    'An isosceles triangle has perimeter $30\text{ cm}$ and each equal side is $12\text{ cm}$. Its area is:',
    $json$[{"key":"A","text_hi":"$9\\sqrt{15}\\text{ cm}^2$","text_en":"$9\\sqrt{15}\\text{ cm}^2$"},{"key":"B","text_hi":"$18\\sqrt{15}\\text{ cm}^2$","text_en":"$18\\sqrt{15}\\text{ cm}^2$"},{"key":"C","text_hi":"$6\\sqrt{15}\\text{ cm}^2$","text_en":"$6\\sqrt{15}\\text{ cm}^2$"},{"key":"D","text_hi":"$12\\sqrt{15}\\text{ cm}^2$","text_en":"$12\\sqrt{15}\\text{ cm}^2$"}]$json$::jsonb, 'A',
    'तीसरी भुजा $= 6\text{ cm}$, $s = 15\text{ cm}$; $\sqrt{15 \times 3 \times 3 \times 9}$ निकालें।', 'Third side $= 6\text{ cm}$, $s = 15\text{ cm}$; compute $\sqrt{15 \times 3 \times 3 \times 9}$.',
    '$\Delta = 3 \times 3\sqrt{15} = 9\sqrt{15}\text{ cm}^2$।', '$\Delta = 9\sqrt{15}\text{ cm}^2$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000028-0012-4000-8000-000000000016', 'bseb-9-math', 'bseb-9-math-ch12', 'Exam Pool: Ex 12.1 Q1 संकेत बोर्ड', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2023',
    'यदि एक समबाहु त्रिभुज के आकार के संकेत बोर्ड का परिमाप $180\text{ cm}$ है, तो उसका क्षेत्रफल क्या होगा?',
    'If an equilateral triangular signal board has perimeter $180\text{ cm}$, its area is:',
    $json$[{"key":"A","text_hi":"$450\\sqrt{3}\\text{ cm}^2$","text_en":"$450\\sqrt{3}\\text{ cm}^2$"},{"key":"B","text_hi":"$900\\sqrt{3}\\text{ cm}^2$","text_en":"$900\\sqrt{3}\\text{ cm}^2$"},{"key":"C","text_hi":"$1800\\sqrt{3}\\text{ cm}^2$","text_en":"$1800\\sqrt{3}\\text{ cm}^2$"},{"key":"D","text_hi":"$300\\sqrt{3}\\text{ cm}^2$","text_en":"$300\\sqrt{3}\\text{ cm}^2$"}]$json$::jsonb, 'B',
    'भुजा $a = 60\text{ cm}$; $\frac{\sqrt{3}}{4} \times 3600$ करें।', 'Side $a = 60\text{ cm}$; compute $\frac{\sqrt{3}}{4}(60)^2$.',
    '$\Delta = 900\sqrt{3}\text{ cm}^2$।', '$\Delta = 900\sqrt{3}\text{ cm}^2$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000028-0012-4000-8000-000000000017', 'bseb-9-math', 'bseb-9-math-ch12', 'Exam Pool: Ex 12.2 Q4 समांतर चतुर्भुज ऊँचाई', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2022',
    'एक त्रिभुज (भुजाएँ $26\text{ cm}, 28\text{ cm}, 30\text{ cm}$) और एक समांतर चतुर्भुज एक ही आधार $28\text{ cm}$ पर हैं और उनके क्षेत्रफल बराबर हैं। समांतर चतुर्भुज की संगत ऊँचाई होगी:',
    'A triangle ($26, 28, 30\text{ cm}$) and a parallelogram share base $28\text{ cm}$ and have equal area. Find the parallelogram’s altitude:',
    $json$[{"key":"A","text_hi":"$14\\text{ cm}$","text_en":"$14\\text{ cm}$"},{"key":"B","text_hi":"$16\\text{ cm}$","text_en":"$16\\text{ cm}$"},{"key":"C","text_hi":"$12\\text{ cm}$","text_en":"$12\\text{ cm}$"},{"key":"D","text_hi":"$24\\text{ cm}$","text_en":"$24\\text{ cm}$"}]$json$::jsonb, 'C',
    '$s = 42 \implies \Delta = \sqrt{42 \times 16 \times 14 \times 12} = 336\text{ cm}^2$; फिर $336 / 28$ करें।', 'Compute $\Delta = 336\text{ cm}^2$ via Heron, then divide by base $28$.',
    '$h = \frac{336}{28} = 12\text{ cm}$।', '$h = \frac{336}{28} = 12\text{ cm}$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000028-0012-4000-8000-000000000018', 'bseb-9-math', 'bseb-9-math-ch12', 'Exam Pool: Ex 12.2 Q9 समलंब खेत', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2025',
    'एक समलंब खेत की समांतर भुजाएँ $25\text{ m}$ और $10\text{ m}$ तथा असमांतर भुजाएँ $14\text{ m}$ और $13\text{ m}$ हैं। इस खेत का कुल क्षेत्रफल होगा:',
    'A trapezium field has parallel sides $25\text{ m}$ and $10\text{ m}$, and non-parallel sides $14\text{ m}$ and $13\text{ m}$. Its total area is:',
    $json$[{"key":"A","text_hi":"$168\\text{ m}^2$","text_en":"$168\\text{ m}^2$"},{"key":"B","text_hi":"$184\\text{ m}^2$","text_en":"$184\\text{ m}^2$"},{"key":"C","text_hi":"$210\\text{ m}^2$","text_en":"$210\\text{ m}^2$"},{"key":"D","text_hi":"$196\\text{ m}^2$","text_en":"$196\\text{ m}^2$"}]$json$::jsonb, 'D',
    'त्रिभुज $(13, 14, 15)$ का क्षेत्रफल $84\text{ m}^2 \implies h = 11.2\text{ m} \implies \frac{1}{2}(35)(11.2)$।', 'Triangle $(13, 14, 15)$ gives $\Delta = 84$, $h = 11.2\text{ m}$, then $\frac{1}{2}(25+10)(11.2)$.',
    'कुल क्षेत्रफल $= \frac{1}{2} \times 35 \times 11.2 = 196\text{ m}^2$।', 'Total area $= \frac{1}{2}(35)(11.2) = 196\text{ m}^2$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000028-0012-4000-8000-000000000019', 'bseb-9-math', 'bseb-9-math-ch12', 'लघु उत्तरीय (2 अंक): अज्ञात भुजा व क्षेत्रफल (Ex 12.1 Q4)', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2024',
    'उस त्रिभुज का क्षेत्रफल ज्ञात कीजिए जिसकी दो भुजाएँ $18\text{ cm}$ और $10\text{ cm}$ हैं तथा उसका परिमाप $42\text{ cm}$ है (Ex 12.1 Q4)।',
    'Find the area of a triangle two sides of which are $18\text{ cm}$ and $10\text{ cm}$ and the perimeter is $42\text{ cm}$ (Ex 12.1 Q4).',
    NULL, NULL,
    'पहले तीसरी भुजा $c = 42 - (18 + 10)$ और $s = 21\text{ cm}$ निकालें, फिर हीरोन सूत्र लगाएँ।', 'Find third side $c = 42 - 28 = 14\text{ cm}$ and $s = 21\text{ cm}$, then apply Heron’s formula.',
    NULL, NULL,
    '1. **तीसरी भुजा व अर्धपरिमाप:** $a = 18\text{ cm}$, $b = 10\text{ cm}$, परिमाप $= 42\text{ cm}$।
   $$c = 42 - (18 + 10) = 14\text{ cm}, \qquad s = \frac{42}{2} = 21\text{ cm}$$
2. **हीरोन के सूत्र से क्षेत्रफल:**
   $$\Delta = \sqrt{s(s-a)(s-b)(s-c)} = \sqrt{21 \times (21-18) \times (21-10) \times (21-14)}$$
   $$= \sqrt{21 \times 3 \times 11 \times 7} = \sqrt{21 \times 21 \times 11} = \mathbf{21\sqrt{11}\text{ cm}^2}$$', '1. **Third side & semi-perimeter:** $c = 42 - (18 + 10) = 14\text{ cm}$, $s = \frac{42}{2} = 21\text{ cm}$.
2. **Heron’s Formula:** $\Delta = \sqrt{21 \times 3 \times 11 \times 7} = \sqrt{21^2 \times 11} = \mathbf{21\sqrt{11}\text{ cm}^2}$.',
    $json$[{"cue_hi":"तीसरी भुजा c = 42 − 28 = 14 cm; s = 21 cm","cue_en":"c = 14 cm; s = 21 cm"},{"cue_hi":"√(21 × 3 × 11 × 7) = 21√11 cm²","cue_en":"√(21 × 3 × 11 × 7) = 21√11 cm²"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"तीसरी भुजा c = 14 cm और अर्धपरिमाप s = 21 cm ज्ञात करना","criterion_en":"Finding third side c = 14 cm and semi-perimeter s = 21 cm"},{"step_no":2,"marks":1,"criterion_hi":"हीरोन सूत्र से सटीक क्षेत्रफल 21√11 cm² मात्रक सहित निकालना","criterion_en":"Evaluating exact area 21√11 cm² with unit via Heron’s formula"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000028-0012-4000-8000-000000000020', 'bseb-9-math', 'bseb-9-math-ch12', 'दीर्घ उत्तरीय (5 अंक): समलंब खेत का क्षेत्रफल (Ex 12.2 Q9)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2025',
    'एक खेत समलंब के आकार का है जिसकी समांतर भुजाएँ $25\text{ m}$ और $10\text{ m}$ हैं। इसकी असमांतर भुजाएँ $14\text{ m}$ और $13\text{ m}$ हैं। इस खेत का क्षेत्रफल ज्ञात कीजिए (Ex 12.2 Q9)।',
    'A field is in the shape of a trapezium whose parallel sides are $25\text{ m}$ and $10\text{ m}$. The non-parallel sides are $14\text{ m}$ and $13\text{ m}$. Find the area of the field (Ex 12.2 Q9).',
    NULL, NULL,
    'एक असमांतर भुजा के समांतर रेखा खींचकर समांतर चतुर्भुज और त्रिभुज $(13, 14, 15)$ बनाएँ; त्रिभुज से ऊँचाई $h$ निकालें।', 'Draw a line parallel to the $13\text{ m}$ side to form triangle $(13, 14, 15)$, compute its Heron area, then altitude $h$.',
    NULL, NULL,
    '1. **रचना व विभाजन:** मान लें समलंब $ABCD$ में $AB = 25\text{ m}$, $CD = 10\text{ m}$, $AD = 13\text{ m}$ तथा $BC = 14\text{ m}$ है। बिंदु $C$ से $CE \parallel DA$ खींचें जो $AB$ को $E$ पर काटे। अतः $AECD$ समांतर चतुर्भुज है जिसमें $AE = 10\text{ m}$, $CE = 13\text{ m}$ तथा त्रिभुज $\triangle CEB$ की भुजाएँ $CE = 13\text{ m}$, $BC = 14\text{ m}$, $EB = 25 - 10 = 15\text{ m}$ हैं।
2. **हीरोन सूत्र से $\triangle CEB$ का क्षेत्रफल:**
   $$s = \frac{13 + 14 + 15}{2} = 21\text{ m}$$
   $$\operatorname{ar}(\triangle CEB) = \sqrt{21 \times 8 \times 7 \times 6} = \sqrt{7056} = 84\text{ m}^2$$
3. **समलंब की ऊँचाई $h$:** माना $CF \perp EB$ है। तब $\frac{1}{2} \times EB \times h = 84 \implies \frac{1}{2} \times 15 \times h = 84 \implies h = \frac{168}{15} = 11.2\text{ m}$।
4. **समलंब खेत का कुल क्षेत्रफल:**
   $$\operatorname{ar}(ABCD) = \frac{1}{2}(AB + CD) \times h = \frac{1}{2}(25 + 10) \times 11.2 = 35 \times 5.6 = \mathbf{196\text{ m}^2}$$', '1. **Splitting the Trapezium:** In trapezium $ABCD$ ($AB = 25, CD = 10, AD = 13, BC = 14\text{ m}$), draw $CE \parallel DA$ meeting $AB$ at $E$. Then $AECD$ is a parallelogram ($AE = 10, CE = 13$) and $\triangle CEB$ has sides $13, 14, 15\text{ m}$.
2. **Area of $\triangle CEB$:** $s = \frac{13+14+15}{2} = 21\text{ m} \implies \operatorname{ar}(\triangle CEB) = \sqrt{21 \times 8 \times 7 \times 6} = 84\text{ m}^2$.
3. **Height of Trapezium:** $\frac{1}{2}(15)(h) = 84 \implies h = \frac{168}{15} = 11.2\text{ m}$.
4. **Total Area:** $\operatorname{ar}(ABCD) = \frac{1}{2}(25 + 10)(11.2) = 35 \times 5.6 = \mathbf{196\text{ m}^2}$.',
    $json$[{"cue_hi":"CE || DA खींचने पर △CEB की भुजाएँ 13, 14, 15 m","cue_en":"Draw CE || DA ⇒ △CEB has sides 13, 14, 15 m"},{"cue_hi":"हीरोन से ar(△CEB) = 84 m² ⇒ ऊँचाई h = 168/15 = 11.2 m","cue_en":"Heron gives 84 m² ⇒ height h = 11.2 m"},{"cue_hi":"समलंब क्षेत्रफल = (1/2)(25 + 10)(11.2) = 196 m²","cue_en":"Trapezium area = (1/2)(35)(11.2) = 196 m²"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"स्वच्छ चित्र व CE || DA रचना कर △CEB की भुजाएँ 13, 14, 15 m निकालना","criterion_en":"Neat diagram, drawing CE || DA, and finding sides 13, 14, 15 m"},{"step_no":2,"marks":1.5,"criterion_hi":"हीरोन सूत्र से ar(△CEB) = 84 m² ज्ञात करना","criterion_en":"Computing ar(△CEB) = 84 m² using Heron’s formula"},{"step_no":3,"marks":1.5,"criterion_hi":"(1/2) × 15 × h = 84 से समलंब की ऊँचाई h = 11.2 m निकालना","criterion_en":"Calculating trapezium altitude h = 11.2 m"},{"step_no":4,"marks":1,"criterion_hi":"कुल क्षेत्रफल 196 m² सटीक मात्रक सहित प्राप्त करना","criterion_en":"Obtaining total area 196 m² with exact units"}]$json$::jsonb,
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
-- CHAPTER 13: BSEB-9-MATH-CH13 — Surface Areas and Volumes
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-9-math-ch13',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: पृष्ठीय क्षेत्रफल और आयतन (कक्षा 9 — 10 अंक!)",
  "title_en": "30-Second Mindmap: Surface Areas & Volumes (Class 9 — 10 Marks!)",
  "read_time_seconds": 30,
  "central_node": {
    "id": "m9-13-root",
    "label_hi": "ठोस आकृतियाँ (अध्याय 13)",
    "label_en": "3D Solids (Ch 13)",
    "subtitle_hi": "बाहरी पेंट/चादर = पृष्ठीय क्षेत्रफल (m²) | अंदर पानी/हवा = आयतन (m³ / L)!",
    "subtitle_en": "Outer Paint/Sheet = Surface Area (m²) | Inner Water/Capacity = Volume (m³ / L)!"
  },
  "branches": [
    {
      "id": "m9-13-b1",
      "label_hi": "1. घनाभ और घन (Cuboid & Cube)",
      "label_en": "1. Cuboid & Cube",
      "color": "#1E3A8A",
      "formula_latex": "V_{\\text{cuboid}} = lbh, \\quad \\text{LSA} = 2h(l+b), \\quad V_{\\text{cube}} = a^3",
      "children": [
        {
          "id": "m9-13-b1a",
          "label_hi": "घनाभ: 4 दीवारें = 2h(l+b), कुल = 2(lb+bh+hl), विकर्ण = √(l²+b²+h²)",
          "label_en": "Cuboid: 4 walls = 2h(l+b), TSA = 2(lb+bh+hl), diagonal = √(l²+b²+h²)"
        },
        {
          "id": "m9-13-b1b",
          "label_hi": "घन: पार्श्व = 4a², कुल = 6a², आयतन = a³, विकर्ण = a√3",
          "label_en": "Cube: LSA = 4a², TSA = 6a², Volume = a³, diagonal = a√3"
        }
      ]
    },
    {
      "id": "m9-13-b2",
      "label_hi": "2. लंबवृत्तीय बेलन (Cylinder)",
      "label_en": "2. Right Circular Cylinder",
      "color": "#047857",
      "formula_latex": "\\text{CSA} = 2\\pi rh, \\quad \\text{TSA} = 2\\pi r(r+h), \\quad V = \\pi r^2 h",
      "children": [
        {
          "id": "m9-13-b2a",
          "label_hi": "रोलर का 1 चक्कर = वक्र पृष्ठ 2πrh | खंभे पर पेंट = 2πrh",
          "label_en": "1 roller revolution = CSA 2πrh | Pillar paint = 2πrh"
        },
        {
          "id": "m9-13-b2b",
          "label_hi": "खोखला पाइप आयतन = π(R² − r²)h",
          "label_en": "Hollow pipe metal volume = π(R² − r²)h"
        }
      ]
    },
    {
      "id": "m9-13-b3",
      "label_hi": "3. लंबवृत्तीय शंकु (Cone)",
      "label_en": "3. Right Circular Cone",
      "color": "#B45309",
      "formula_latex": "l = \\sqrt{r^2+h^2}, \\quad \\text{CSA} = \\pi rl, \\quad V = \\frac{1}{3}\\pi r^2 h",
      "children": [
        {
          "id": "m9-13-b3a",
          "label_hi": "तंबू का कैनवास = πrl | कुल पृष्ठ = πr(l + r)",
          "label_en": "Tent canvas = πrl | TSA = πr(l + r)"
        },
        {
          "id": "m9-13-b3b",
          "label_hi": "समान r व h पर शंकु का आयतन बेलन का ठीक 1/3 होता है!",
          "label_en": "Cone volume is exactly 1/3 of cylinder volume with same r & h!"
        }
      ]
    },
    {
      "id": "m9-13-b4",
      "label_hi": "4. गोला, अर्धगोला व लीटर रूपांतरण",
      "label_en": "4. Sphere, Hemisphere & Litres",
      "color": "#7C3AED",
      "formula_latex": "V_{\\text{sphere}} = \\frac{4}{3}\\pi r^3, \\quad \\text{TSA}_{\\text{hemi}} = 3\\pi r^2, \\quad 1\\text{ m}^3 = 1000\\text{ L}",
      "children": [
        {
          "id": "m9-13-b4a",
          "label_hi": "गोला: SA = 4πr², V = (4/3)πr³ | अर्धगोला: CSA = 2πr², TSA = 3πr²!",
          "label_en": "Sphere: SA = 4πr², V = (4/3)πr³ | Hemisphere: CSA = 2πr², TSA = 3πr²!"
        },
        {
          "id": "m9-13-b4b",
          "label_hi": "1 m³ = 1000 लीटर तथा 1000 cm³ = 1 लीटर (टंकी/बाल्टी प्रश्न)",
          "label_en": "1 m³ = 1000 L and 1000 cm³ = 1 L (water tank capacity)"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "math9-13-sec1-cuboid-cube",
    "order": 1,
    "heading_hi": "1. घनाभ और घन — कमरे की 4 दीवारों की सफेदी व पानी की टंकी की धारिता",
    "heading_en": "1. Cuboid & Cube — Whitewashing 4 Walls & Water Tank Capacity",
    "analogy_hi": "बिहार के अपने स्कूल के **क्लासरूम** को चारों तरफ से देखिए — वह एक **घनाभ (Cuboid)** है! यदि सिर्फ **चार दीवारों** पर पुताई करनी हो, तो क्षेत्रफल $2h(l + b)$ है; यदि **छत भी** रंगनी हो (फर्श नहीं!), तो $2h(l + b) + lb$ जोड़ दीजिए (Ex 13.1 Q2)! और यदि छत पर बनी **ईंट की पानी की टंकी** में कितने लीटर पानी आएगा निकालना हो, तो पहले आयतन $lbh$ ($\text{m}^3$ में) निकालकर $1000$ से गुणा कर दें (क्योंकि $1\\text{ m}^3 = 1000\\text{ L}$)!",
    "analogy_en": "Look around your school classroom in Bihar — it is a perfect **cuboid**! Whitewashing only the **4 walls** uses LSA $= 2h(l+b)$; including the **ceiling** adds $+ lb$ (Ex 13.1 Q2)! To find how many litres of water a rooftop brick tank holds, compute volume $lbh$ in $\\text{m}^3$ and multiply by $1000$ ($1\\text{ m}^3 = 1000\\text{ L}$)!",
    "visual_diagram": {
      "type": "FORMULA_CARD",
      "title_hi": "घनाभ और घन के 4 अनिवार्य सूत्र (Ex 13.1 व Ex 13.5)",
      "title_en": "4 Essential Formulas for Cuboid & Cube (Ex 13.1 & Ex 13.5)",
      "formulas": [
        {
          "latex": "\\text{LSA}_{\\text{cuboid}} = 2h(l + b), \\qquad \\text{TSA}_{\\text{cuboid}} = 2(lb + bh + hl)",
          "meaning_hi": "कमरे की 4 दीवारों का क्षेत्रफल (LSA) तथा संपूर्ण पृष्ठीय क्षेत्रफल (TSA)",
          "meaning_en": "Area of 4 walls (LSA) and Total Surface Area (TSA) of a cuboid",
          "example_hi": "बिना ढक्कन का डिब्बा / 4 दीवार + छत = 2h(l+b) + lb",
          "example_en": "Open-top box or 4 walls + ceiling = 2h(l+b) + lb"
        },
        {
          "latex": "V_{\\text{cuboid}} = l \\times b \\times h, \\qquad d_{\\text{cuboid}} = \\sqrt{l^2 + b^2 + h^2}",
          "meaning_hi": "घनाभ का आयतन (धारिता) तथा कमरे में रखी जाने वाली सबसे लंबी छड़ (विकर्ण)",
          "meaning_en": "Volume of cuboid and longest rod (space diagonal) that fits inside",
          "example_hi": "10 m × 10 m × 5 m कमरे में सबसे लंबा बाँस = √(100+100+25) = 15 m",
          "example_en": "Longest bamboo in 10×10×5 m room = √225 = 15 m"
        },
        {
          "latex": "\\text{LSA}_{\\text{cube}} = 4a^2, \\quad \\text{TSA}_{\\text{cube}} = 6a^2, \\quad V_{\\text{cube}} = a^3, \\quad d = a\\sqrt{3}",
          "meaning_hi": "भुजा a वाले घन का पार्श्व पृष्ठ, कुल पृष्ठ, आयतन तथा विकर्ण",
          "meaning_en": "LSA, TSA, Volume, and space diagonal of a cube of edge a",
          "example_hi": "a = 10 cm ⇒ LSA = 400 cm², TSA = 600 cm², V = 1000 cm³ = 1 L",
          "example_en": "a = 10 cm ⇒ LSA = 400 cm², TSA = 600 cm², V = 1000 cm³ = 1 L"
        },
        {
          "latex": "1\\text{ m}^3 = 1000\\text{ L}, \\qquad 1000\\text{ cm}^3 = 1\\text{ L}",
          "meaning_hi": "आयतन को लीटर (धारिता) में बदलने के दो स्वर्ण रूपांतरण",
          "meaning_en": "Two golden conversions between volume and litre capacity",
          "example_hi": "6 m × 5 m × 4.5 m टंकी = 135 m³ = 1,35,000 लीटर (Ex 13.5 Q2)",
          "example_en": "6×5×4.5 m tank = 135 m³ = 1,35,000 L (Ex 13.5 Q2)"
        }
      ]
    },
    "concept_md_hi": "### मुख्य हल उदाहरण (Ex 13.5 Q6 — गाँव की पानी की टंकी)\nएक गाँव की जनसंख्या $4000$ है और प्रतिदिन प्रति व्यक्ति $150$ लीटर पानी की आवश्यकता है। गाँव में $20\\text{ m} \\times 15\\text{ m} \\times 6\\text{ m}$ माप की टंकी है। इसका पानी कितने दिन चलेगा?\n- **टंकी की कुल धारिता:** $V = 20 \\times 15 \\times 6 = 1800\\text{ m}^3 = 1800 \\times 1000 = 18,00,000$ लीटर।\n- **गाँव की $1$ दिन की खपत:** $4000 \\times 150 = 6,00,000$ लीटर।\n- **दिनों की संख्या:** $\\frac{18,00,000}{6,00,000} = \\mathbf{3}$ दिन!\n\n### नदी के बहते पानी का सवाल (Ex 13.5 Q9)\n$3\\text{ m}$ गहरी और $40\\text{ m}$ चौड़ी नदी $2\\text{ km/h}$ की चाल से बह रही है। $1$ मिनट में कितना पानी समुद्र में गिरेगा?\n- $1$ मिनट में पानी की लंबाई $l = \\frac{2000\\text{ m}}{60} = \\frac{100}{3}\\text{ m}$।\n- आयतन $= \\frac{100}{3} \\times 40 \\times 3 = \\mathbf{4000\\text{ m}^3}$ ($= 40,00,000$ लीटर)!",
    "concept_md_en": "### Signature Worked Problems: Ex 13.5 Q6 & Q9\n- **Ex 13.5 Q6 (Village Tank):** Capacity $= 20 \\times 15 \\times 6 \\times 1000 = 18,00,000\\text{ L}$; daily use $= 4000 \\times 150 = 6,00,000\\text{ L} \\implies \\mathbf{3\\text{ days}}$.\n- **Ex 13.5 Q9 (Flowing River):** Distance in $1\\text{ min} = \\frac{2000}{60} = \\frac{100}{3}\\text{ m} \\implies V = \\frac{100}{3} \\times 40 \\times 3 = \\mathbf{4000\\text{ m}^3}$.",
    "exam_tip_hi": "Ex 13.1 Q1 (खुला प्लास्टिक डिब्बा) और Q2 (कमरे की 4 दीवारें + छत) में हमेशा $5$ फलकों का क्षेत्रफल $2h(l+b) + lb$ लगाएँ — $6$ फलकों वाला $2(lb+bh+hl)$ नहीं!",
    "exam_tip_en": "For open-top boxes or 4 walls + ceiling, always use the 5-face formula $2h(l+b) + lb$, NOT full TSA!",
    "glossary_terms": [
      {
        "term_hi": "पार्श्व पृष्ठीय क्षेत्रफल",
        "term_en": "Lateral Surface Area (LSA)",
        "pronunciation_hi": "पार्-श्व पृष्-ठीय क्षे-त्र-फल",
        "definition_hi": "ऊपर और नीचे के फलकों को छोड़कर केवल चारों खड़ी दीवारों का क्षेत्रफल ($2h(l+b)$ या $4a^2$)।",
        "definition_en": "Area of the four vertical side faces excluding top and bottom."
      },
      {
        "term_hi": "धारिता (Capacity)",
        "term_en": "Capacity",
        "pronunciation_hi": "धा-रि-ता",
        "definition_hi": "किसी खोखले बर्तन या टंकी के भीतर समा सकने वाले द्रव की मात्रा (प्रायः लीटर में)।",
        "definition_en": "Internal volume of a hollow vessel, usually measured in litres."
      }
    ],
    "quick_check": {
      "q_hi": "एक घनाकार पानी की टंकी की भुजा $2\\text{ m}$ है। इसमें कितने लीटर पानी आएगा?",
      "q_en": "A cubical water tank has edge $2\\text{ m}$. How many litres of water can it hold?",
      "answer_hi": "आयतन $= 2^3 = 8\\text{ m}^3 = 8 \\times 1000 = 8000$ लीटर।",
      "answer_en": "Volume $= 2^3 = 8\\text{ m}^3 = 8000\\text{ L}$."
    }
  },
  {
    "id": "math9-13-sec2-cylinder-cone",
    "order": 2,
    "heading_hi": "2. लंबवृत्तीय बेलन और शंकु — अनाज का ड्रम, सड़क रोलर, तंबू व भुट्टा",
    "heading_en": "2. Right Circular Cylinder & Cone — Grain Drum, Road Roller, Tent & Corn Cob",
    "analogy_hi": "बिहार के घरों में गेहूँ रखने का गोल **स्टील का ड्रम / कोठी** एक **लंबवृत्तीय बेलन (Cylinder)** है, और गाँव के मेले में लगा **शंक्वाकार तंबू (Conical Tent)** या खेत का **भुट्टा (Corn Cob)** एक **शंकु (Cone)** है! यदि एक ही त्रिज्या $r$ और ऊँचाई $h$ का बेलनाकार गिलास और शंक्वाकार कीप लें, तो कीप से **ठीक 3 बार** पानी डालने पर गिलास पूरा भरता है — इसलिए शंकु का आयतन बेलन का ठीक **$\\frac{1}{3}$** होता है!",
    "analogy_en": "A household steel grain drum is a **right circular cylinder**, while a mela tent or corn cob is a **right circular cone**. Filling a cylinder using a cone of the exact same radius $r$ and height $h$ takes **exactly 3 pours** — proving $V_{\\text{cone}} = \\frac{1}{3}\\pi r^2 h$!",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "लंबवृत्तीय बेलन (Cylinder) और शंकु (Cone) के प्रमुख आयाम व संबंध",
      "title_en": "Key Dimensions of Right Circular Cylinder & Cone (r, h, l)",
      "caption_hi": "बेलन: CSA = 2πrh, V = πr²h | शंकु: तिर्यक ऊँचाई l = √(r² + h²), CSA = πrl, V = (1/3)πr²h।",
      "caption_en": "Cylinder: CSA = 2πrh, V = πr²h | Cone: slant height l = √(r² + h²), CSA = πrl, V = (1/3)πr²h.",
      "viewBox": "0 0 640 270",
      "elements": [
        {
          "kind": "ellipse",
          "cx": 165,
          "cy": 65,
          "rx": 65,
          "ry": 20,
          "fill": "#DBEAFE",
          "stroke": "#1E3A8A",
          "strokeWidth": 2.5
        },
        {
          "kind": "line",
          "x1": 100,
          "y1": 65,
          "x2": 100,
          "y2": 205,
          "stroke": "#1E3A8A",
          "strokeWidth": 2.5
        },
        {
          "kind": "line",
          "x1": 230,
          "y1": 65,
          "x2": 230,
          "y2": 205,
          "stroke": "#1E3A8A",
          "strokeWidth": 2.5
        },
        {
          "kind": "ellipse",
          "cx": 165,
          "cy": 205,
          "rx": 65,
          "ry": 20,
          "fill": "#EFF6FF",
          "stroke": "#1E3A8A",
          "strokeWidth": 2.5
        },
        {
          "kind": "line",
          "x1": 165,
          "y1": 65,
          "x2": 165,
          "y2": 205,
          "stroke": "#DC2626",
          "strokeWidth": 2,
          "dashed": true
        },
        {
          "kind": "line",
          "x1": 165,
          "y1": 205,
          "x2": 230,
          "y2": 205,
          "stroke": "#047857",
          "strokeWidth": 2.5
        },
        {
          "kind": "label",
          "x": 165,
          "y": 34,
          "text_hi": "बेलन (V = πr²h)",
          "text_en": "Cylinder (V = πr²h)",
          "fill": "#1E3A8A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 156,
          "y": 140,
          "text_hi": "h",
          "text_en": "h",
          "fill": "#DC2626",
          "fontSize": 13,
          "anchor": "end",
          "bold": true
        },
        {
          "kind": "label",
          "x": 198,
          "y": 198,
          "text_hi": "r",
          "text_en": "r",
          "fill": "#047857",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "ellipse",
          "cx": 465,
          "cy": 205,
          "rx": 72,
          "ry": 20,
          "fill": "#FEF3C7",
          "stroke": "#B45309",
          "strokeWidth": 2.5
        },
        {
          "kind": "line",
          "x1": 465,
          "y1": 50,
          "x2": 393,
          "y2": 205,
          "stroke": "#B45309",
          "strokeWidth": 2.5
        },
        {
          "kind": "line",
          "x1": 465,
          "y1": 50,
          "x2": 537,
          "y2": 205,
          "stroke": "#B45309",
          "strokeWidth": 2.5
        },
        {
          "kind": "line",
          "x1": 465,
          "y1": 50,
          "x2": 465,
          "y2": 205,
          "stroke": "#DC2626",
          "strokeWidth": 2,
          "dashed": true
        },
        {
          "kind": "line",
          "x1": 465,
          "y1": 205,
          "x2": 537,
          "y2": 205,
          "stroke": "#047857",
          "strokeWidth": 2.5
        },
        {
          "kind": "rect",
          "x": 465,
          "y": 191,
          "width": 14,
          "height": 14,
          "fill": "none",
          "stroke": "#DC2626",
          "strokeWidth": 1.8
        },
        {
          "kind": "label",
          "x": 465,
          "y": 34,
          "text_hi": "शंकु (V = 1/3 πr²h)",
          "text_en": "Cone (V = 1/3 πr²h)",
          "fill": "#B45309",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 456,
          "y": 135,
          "text_hi": "h",
          "text_en": "h",
          "fill": "#DC2626",
          "fontSize": 13,
          "anchor": "end",
          "bold": true
        },
        {
          "kind": "label",
          "x": 502,
          "y": 198,
          "text_hi": "r",
          "text_en": "r",
          "fill": "#047857",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 520,
          "y": 122,
          "text_hi": "l = √(r²+h²)",
          "text_en": "l = √(r²+h²)",
          "fill": "#B45309",
          "fontSize": 12,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "label",
          "x": 320,
          "y": 254,
          "text_hi": "बेलन CSA = 2πrh | शंकु CSA = πrl | दोनों का आयतन अनुपात = 3 : 1",
          "text_en": "Cylinder CSA = 2πrh | Cone CSA = πrl | Volume Ratio = 3 : 1",
          "fill": "#1E3A8A",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        }
      ]
    },
    "concept_md_hi": "### बेलन और शंकु के 3 सर्वाधिक पूछे जाने वाले बोर्ड प्रश्न\n1. **सड़क का रोलर (Ex 13.2 Q4):** व्यास $84\\text{ cm}$ ($r = 42\\text{ cm} = 0.42\\text{ m}$), लंबाई $h = 120\\text{ cm} = 1.2\\text{ m}$। $1$ चक्कर में समतल क्षेत्रफल $= 2\\pi r h = 2 \\times \\frac{22}{7} \\times 0.42 \\times 1.2 = 3.168\\text{ m}^2$। $500$ चक्कर में खेल के मैदान का क्षेत्रफल $= 500 \\times 3.168 = \\mathbf{1584\\text{ m}^2}$!\n2. **शंक्वाकार तंबू (Ex 13.3 Q4):** ऊँचाई $h = 10\\text{ m}$, त्रिज्या $r = 24\\text{ m}$। तिर्यक ऊँचाई $l = \\sqrt{24^2 + 10^2} = \\sqrt{676} = \\mathbf{26\\text{ m}}$! कैनवास $= \\pi r l = \\frac{22}{7} \\times 24 \\times 26\\text{ m}^2$, और Rs. $70/\\text{m}^2$ से कुल लागत $= 22 \\times 24 \\times 26 \\times 10 = \\mathbf{\\text{Rs. } 1,37,280}$!\n3. **समकोण त्रिभुज को घुमाने पर बना शंकु (Ex 13.7 Q7 व Q8):** $5, 12, 13\\text{ cm}$ त्रिभुज को $12\\text{ cm}$ के परितः घुमाने पर $h = 12, r = 5 \\implies V_1 = 100\\pi\\text{ cm}^3$; $5\\text{ cm}$ के परितः घुमाने पर $h = 5, r = 12 \\implies V_2 = 240\\pi\\text{ cm}^3$; अनुपात $V_1 : V_2 = \\mathbf{5 : 12}$!",
    "concept_md_en": "### 3 Signature Cylinder & Cone Board Problems\n1. **Road Roller (Ex 13.2 Q4):** $r = 0.42\\text{ m}, h = 1.2\\text{ m} \\implies 1\\text{ rev} = 3.168\\text{ m}^2 \\implies 500\\text{ revs} = \\mathbf{1584\\text{ m}^2}$.\n2. **Conical Tent (Ex 13.3 Q4):** $h = 10\\text{ m}, r = 24\\text{ m} \\implies l = 26\\text{ m}$; canvas cost at Rs. $70/\\text{m}^2 = \\mathbf{\\text{Rs. } 1,37,280}$.\n3. **Revolving Right Triangle (Ex 13.7 Q7–Q8):** Revolving $(5,12,13)$ around $12\\text{ cm}$ gives $100\\pi\\text{ cm}^3$; around $5\\text{ cm}$ gives $240\\pi\\text{ cm}^3$; ratio $= \\mathbf{5 : 12}$.",
    "exam_tip_hi": "शंकु में हमेशा देखें कि प्रश्न में **ऊँचाई $h$** दी है या **तिर्यक ऊँचाई $l$**! वक्र पृष्ठ ($\\pi rl$) के लिए $l$ चाहिए, जबकि आयतन ($\\frac{1}{3}\\pi r^2 h$) के लिए सीधी ऊँचाई $h$ चाहिए!",
    "exam_tip_en": "Never mix up vertical height $h$ and slant height $l$: CSA ($\\pi rl$) needs $l$, whereas Volume ($\\frac{1}{3}\\pi r^2 h$) needs $h$!",
    "glossary_terms": [
      {
        "term_hi": "तिर्यक ऊँचाई (Slant Height)",
        "term_en": "Slant Height (l)",
        "pronunciation_hi": "तिर्-यक ऊँ-चाई",
        "definition_hi": "शंकु के शीर्ष से आधार की परिधि तक की तिरछी लंबाई, जहाँ $l = \\sqrt{r^2 + h^2}$।",
        "definition_en": "Slanted distance from the apex of a cone to its circular base edge, $l = \\sqrt{r^2 + h^2}$."
      },
      {
        "term_hi": "वक्र पृष्ठीय क्षेत्रफल",
        "term_en": "Curved Surface Area (CSA)",
        "pronunciation_hi": "वक्-र पृष्-ठीय क्षे-त्र-फल",
        "definition_hi": "बेलन ($2\\pi rh$) या शंकु ($\\pi rl$) के केवल घुमावदार पृष्ठ का क्षेत्रफल (आधार छोड़कर)।",
        "definition_en": "Area of the curved side surface of a cylinder ($2\\pi rh$) or cone ($\\pi rl$), excluding flat circular ends."
      }
    ],
    "quick_check": {
      "q_hi": "एक शंकु की त्रिज्या $6\\text{ cm}$ और ऊँचाई $8\\text{ cm}$ है। इसकी तिर्यक ऊँचाई $l$ और वक्र पृष्ठ ($\\pi$ के रूप में) ज्ञात करें।",
      "q_en": "A cone has radius $6\\text{ cm}$ and height $8\\text{ cm}$. Find its slant height $l$ and CSA in terms of $\\pi$.",
      "answer_hi": "$l = \\sqrt{6^2 + 8^2} = 10\\text{ cm}$; $\\text{CSA} = \\pi(6)(10) = 60\\pi\\text{ cm}^2$।",
      "answer_en": "$l = 10\\text{ cm}$; $\\text{CSA} = 60\\pi\\text{ cm}^2$."
    }
  },
  {
    "id": "math9-13-sec3-sphere-hemisphere",
    "order": 3,
    "heading_hi": "3. गोला और अर्धगोला — संपूर्ण 6-ठोस महा-सूत्र तुलना तालिका",
    "heading_en": "3. Sphere & Hemisphere — Master 6-Solid Formula Comparison Table",
    "analogy_hi": "एक **क्रिकेट की गेंद** या **लड्डू** पूरा **गोला (Sphere)** है ($\\text{SA} = 4\\pi r^2$), और उसे चाकू से ठीक बीच से काटकर दो आधे टुकड़े कर दें (या मिट्टी का **गोल कटोरा** लें) तो वह **अर्धगोला (Hemisphere)** है! ध्यान दें: कटे हुए ठोस अर्धगोले में बाहर का वक्र पृष्ठ $2\\pi r^2$ है, पर ऊपर एक **नया गोल चपटा वृत्त ($\\pi r^2$)** भी खुल जाता है — इसलिए ठोस अर्धगोले का **कुल पृष्ठीय क्षेत्रफल $2\\pi r^2 + \\pi r^2 = 3\\pi r^2$** होता है!",
    "analogy_en": "A cricket ball is a full **sphere** ($\\text{SA} = 4\\pi r^2$). Slice it in half into a solid **hemisphere**: its curved skin is half ($2\\pi r^2$), PLUS slicing exposes a flat circular face ($\\pi r^2$) on top — making a solid hemisphere’s **Total Surface Area $3\\pi r^2$**!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "कक्षा 9 के सभी 6 ठोसों के पृष्ठीय क्षेत्रफल एवं आयतन महा-तालिका",
      "title_en": "Master Formula Table for All 6 Class 9 3D Solids",
      "headers_hi": [
        "ठोस आकृति",
        "वक्र / पार्श्व पृष्ठ (CSA/LSA)",
        "कुल पृष्ठीय क्षेत्रफल (TSA)",
        "आयतन (Volume)"
      ],
      "headers_en": [
        "3D Solid",
        "CSA / LSA",
        "Total Surface Area (TSA)",
        "Volume"
      ],
      "rows": [
        {
          "cells_hi": [
            "घनाभ (l, b, h)",
            "2h(l + b)",
            "2(lb + bh + hl)",
            "l × b × h"
          ],
          "cells_en": [
            "Cuboid (l, b, h)",
            "2h(l + b)",
            "2(lb + bh + hl)",
            "l × b × h"
          ]
        },
        {
          "cells_hi": [
            "घन (भुजा a)",
            "4a²",
            "6a²",
            "a³"
          ],
          "cells_en": [
            "Cube (edge a)",
            "4a²",
            "6a²",
            "a³"
          ]
        },
        {
          "cells_hi": [
            "बेलन (r, h)",
            "2πrh",
            "2πr(r + h)",
            "πr²h"
          ],
          "cells_en": [
            "Cylinder (r, h)",
            "2πrh",
            "2πr(r + h)",
            "πr²h"
          ]
        },
        {
          "cells_hi": [
            "शंकु (r, h, l)",
            "πrl, जहाँ l = √(r²+h²)",
            "πr(l + r)",
            "(1/3)πr²h"
          ],
          "cells_en": [
            "Cone (r, h, l)",
            "πrl, l = √(r²+h²)",
            "πr(l + r)",
            "(1/3)πr²h"
          ]
        },
        {
          "cells_hi": [
            "गोला (त्रिज्या r)",
            "4πr²",
            "4πr²",
            "(4/3)πr³"
          ],
          "cells_en": [
            "Sphere (radius r)",
            "4πr²",
            "4πr²",
            "(4/3)πr³"
          ]
        },
        {
          "cells_hi": [
            "अर्धगोला (त्रिज्या r)",
            "2πr²",
            "3πr² (ठोस अर्धगोला!)",
            "(2/3)πr³"
          ],
          "cells_en": [
            "Hemisphere (radius r)",
            "2πr²",
            "3πr² (Solid!)",
            "(2/3)πr³"
          ]
        }
      ]
    },
    "concept_md_hi": "### गोला व अर्धगोला के 3 प्रसिद्ध NCERT परिणाम (Ex 13.4 व Ex 13.8)\n1. **पृथ्वी और चंद्रमा अनुपात (Ex 13.4 Q7 व Ex 13.8 Q4):** चंद्रमा का व्यास पृथ्वी के व्यास का लगभग $\\frac{1}{4}$ है $\\implies r_m = \\frac{r_e}{4}$।\n   - पृष्ठीय क्षेत्रफलों का अनुपात $= \\left(\\frac{1}{4}\\right)^2 = \\mathbf{1 : 16}$!\n   - आयतनों का अनुपात $= \\left(\\frac{1}{4}\\right)^3 = \\mathbf{1 : 64}$!\n2. **गोले को घेरे बेलन का अनुपात (Ex 13.4 Q9):** त्रिज्या $r$ वाले गोले को ठीक घेरने वाले बेलन की ऊँचाई $h = 2r$ होती है। बेलन का वक्र पृष्ठ $= 2\\pi r(2r) = 4\\pi r^2 =$ गोले का पृष्ठ $\\implies$ अनुपात **$= 1 : 1$**!\n3. **27 छोटे गोलों को पिघलाकर 1 बड़ा गोला (Ex 13.8 Q9):** $27 \\times \\frac{4}{3}\\pi r^3 = \\frac{4}{3}\\pi R^3 \\implies R = 3r$, और पृष्ठीय क्षेत्रफलों का अनुपात $S : S' = r^2 : (3r)^2 = \\mathbf{1 : 9}$!",
    "concept_md_en": "### 3 Famous Sphere & Hemisphere Results (Ex 13.4 & Ex 13.8)\n1. **Moon vs Earth:** Diameter ratio $1:4 \\implies$ Surface area ratio $1:16$, Volume ratio $1:64$.\n2. **Sphere inscribed in Cylinder (Ex 13.4 Q9):** Cylinder height $h = 2r \\implies$ CSA $= 2\\pi r(2r) = 4\\pi r^2 =$ Sphere SA (ratio $1:1$).\n3. **27 Small Spheres melted into 1 (Ex 13.8 Q9):** $R^3 = 27r^3 \\implies R = 3r$; surface area ratio $S : S' = 1 : 9$.",
    "exam_tip_hi": "अनुपात वाले OMR प्रश्नों में $\\pi$ या $\\frac{4}{3}$ कभी गुणा न करें! सीधे याद रखें: **त्रिज्या का अनुपात $k \\implies$ क्षेत्रफल अनुपात $k^2 \\implies$ आयतन अनुपात $k^3$!**",
    "exam_tip_en": "Never multiply out $\\pi$ in ratio MCQs! Radius ratio $k \\implies$ Area ratio $k^2 \\implies$ Volume ratio $k^3$!",
    "glossary_terms": [
      {
        "term_hi": "अर्धगोले का कुल पृष्ठ",
        "term_en": "TSA of Solid Hemisphere",
        "pronunciation_hi": "अर्-ध-गो-ले का कु-ल पृष्-ठ",
        "definition_hi": "वक्र पृष्ठ $2\\pi r^2$ और चपटे वृत्ताकार आधार $\\pi r^2$ का योग $= 3\\pi r^2$।",
        "definition_en": "Sum of curved surface $2\\pi r^2$ and flat circular top $\\pi r^2$, equal to $3\\pi r^2$."
      },
      {
        "term_hi": "आयतन संरक्षण",
        "term_en": "Volume Conservation",
        "pronunciation_hi": "आ-य-तन सं-र-क्षण",
        "definition_hi": "ठोसों को पिघलाकर नया ठोस बनाने पर कुल आयतन अपरिवर्तित रहता है।",
        "definition_en": "Melting and recasting solids preserves total volume strictly."
      }
    ],
    "quick_check": {
      "q_hi": "$7\\text{ cm}$ त्रिज्या वाले एक ठोस अर्धगोले का कुल पृष्ठीय क्षेत्रफल ($\\pi = \\frac{22}{7}$) ज्ञात करें।",
      "q_en": "Find the total surface area of a solid hemisphere of radius $7\\text{ cm}$ ($\\pi = \\frac{22}{7}$).",
      "answer_hi": "$\\text{TSA} = 3\\pi r^2 = 3 \\times \\frac{22}{7} \\times 7 \\times 7 = 462\\text{ cm}^2$।",
      "answer_en": "$\\text{TSA} = 3 \\times \\frac{22}{7} \\times 49 = 462\\text{ cm}^2$."
    }
  },
  {
    "id": "math9-13-sec4-method",
    "order": 4,
    "heading_hi": "4. मात्रक रूपांतरण व 3D संख्यात्मक प्रश्न हल करने की 4-चरण विधि",
    "heading_en": "4. Unit Conversion & 4-Step Method for 3D Mensuration Numericals",
    "analogy_hi": "क्षेत्रमिति के 80% गलत उत्तर सूत्र भूलने से नहीं, बल्कि **व्यास को त्रिज्या मान लेने** या **cm और m को बिना एक मात्रक में बदले गुणा करने** से होते हैं! नीचे के 4 चरणों की आदत डाल लीजिए — एक भी अंक नहीं कटेगा।",
    "analogy_en": "80% of mensuration mistakes happen by plugging diameter for radius or mixing cm and m! Follow these 4 disciplined steps to score 10/10 every time.",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "अध्याय 13 के किसी भी 3D प्रश्न को त्रुटि-मुक्त हल करने के 4 चरण",
      "title_en": "4-Step Error-Free Workflow for Any Chapter 13 Problem",
      "direction": "TB",
      "steps": [
        {
          "id": "m13s1",
          "label_hi": "चरण 1: व्यास को तुरंत r = d/2 करें और सभी माप एक ही मात्रक (cm या m) में बदलें",
          "label_en": "Step 1: Halve Diameter to r = d/2 & Unify Units (all cm or all m)",
          "detail_hi": "जैसे d = 14 cm ⇒ r = 7 cm; 1 m = 100 cm; 1 m² = 10,000 cm²।",
          "detail_en": "E.g., d = 14 cm ⇒ r = 7 cm; 1 m = 100 cm; 1 m² = 10,000 cm².",
          "accent": "indigo"
        },
        {
          "id": "m13s2",
          "label_hi": "चरण 2: तय करें — CSA, TSA, खुला 5-फलक या Volume निकालना है?",
          "label_en": "Step 2: Identify Exactly What Is Needed — CSA, TSA, Open-Top, or Volume",
          "detail_hi": "तंबू/खंभा/रोलर = CSA; बंद डिब्बा/ठोस अर्धगोला = TSA; पानी/गेहूँ/ईंट = Volume।",
          "detail_en": "Tent/pillar/roller = CSA; closed box/solid hemi = TSA; water/grain = Volume.",
          "accent": "emerald"
        },
        {
          "id": "m13s3",
          "label_hi": "चरण 3: π = 22/7 (या दिया हो तो 3.14) रखकर पहले 7 से काटें, बाद में गुणा करें",
          "label_en": "Step 3: Cancel Factors of 7 with π = 22/7 Before Multiplying",
          "detail_hi": "शंकु में यदि h व r दिए हों और CSA चाहिए, तो पहले l = √(r² + h²) निकालें!",
          "detail_en": "For cone CSA when r & h are given, compute l = √(r² + h²) first!",
          "accent": "amber"
        },
        {
          "id": "m13s4",
          "label_hi": "चरण 4: लीटर/लागत रूपांतरण करें और सही मात्रक (cm², m³, L, Rs.) लिखें",
          "label_en": "Step 4: Convert to Litres or Cost & Attach Exact Final Unit",
          "detail_hi": "1 m³ = 1000 L; 1000 cm³ = 1 L; लागत = क्षेत्रफल × दर।",
          "detail_en": "1 m³ = 1000 L; 1000 cm³ = 1 L; Cost = Area × Rate.",
          "accent": "slate"
        }
      ],
      "edges": [
        {
          "from": "m13s1",
          "to": "m13s2"
        },
        {
          "from": "m13s2",
          "to": "m13s3"
        },
        {
          "from": "m13s3",
          "to": "m13s4"
        }
      ]
    },
    "concept_md_hi": "### Ex 13.6 Q7 (सीसे की पेंसिल — लकड़ी और ग्रेफाइट का आयतन)\n- पेंसिल की लंबाई $h = 14\\text{ cm}$, कुल त्रिज्या $R = 3.5\\text{ mm} = 0.35\\text{ cm}$, ग्रेफाइट त्रिज्या $r = 0.5\\text{ mm} = 0.05\\text{ cm}$।\n- ग्रेफाइट आयतन $= \\pi r^2 h = \\frac{22}{7} \\times 0.05^2 \\times 14 = \\mathbf{0.11\\text{ cm}^3}$।\n- लकड़ी आयतन $= \\pi(R^2 - r^2)h = \\frac{22}{7}(0.1225 - 0.0025)(14) = 44 \\times 0.12 = \\mathbf{5.28\\text{ cm}^3}$!",
    "concept_md_en": "### Ex 13.6 Q7 (Lead Pencil — Wood & Graphite Volumes)\n- $h = 14\\text{ cm}$, $R = 0.35\\text{ cm}$, $r = 0.05\\text{ cm}$.\n- Graphite volume $= 0.11\\text{ cm}^3$; Wood volume $= \\pi(R^2 - r^2)h = \\mathbf{5.28\\text{ cm}^3}$.",
    "exam_tip_hi": "मिलीमीटर (mm) से सेंटीमीटर (cm) में बदलते समय $10$ से भाग दें ($7\\text{ mm} = 0.7\\text{ cm}$)!",
    "exam_tip_en": "Divide millimetres by $10$ to convert cleanly to centimetres ($7\\text{ mm} = 0.7\\text{ cm}$)!",
    "glossary_terms": [
      {
        "term_hi": "खोखला बेलन",
        "term_en": "Hollow Cylinder",
        "pronunciation_hi": "खो-ख-ला बे-लन",
        "definition_hi": "बाह्य त्रिज्या $R$ व आंतरिक त्रिज्या $r$ वाले पाइप की सामग्री का आयतन $= \\pi(R^2 - r^2)h$।",
        "definition_en": "Pipe with outer radius $R$ and inner radius $r$; material volume $= \\pi(R^2 - r^2)h$."
      },
      {
        "term_hi": "लंबवृत्तीय ठोस",
        "term_en": "Right Circular Solid",
        "pronunciation_hi": "लंब-वृत्-तीय ठो-स",
        "definition_hi": "वह बेलन या शंकु जिसका अक्ष उसके वृत्ताकार आधार के ठीक लंबवत ($90^\\circ$) होता है।",
        "definition_en": "Cylinder or cone whose axis stands strictly perpendicular ($90^\\circ$) to its circular base."
      }
    ],
    "quick_check": {
      "q_hi": "यदि किसी गोले की त्रिज्या दोगुनी कर दी जाए, तो उसके आयतन का नए आयतन से अनुपात क्या होगा?",
      "q_en": "If the radius of a sphere is doubled, what is the ratio of original volume to new volume?",
      "answer_hi": "त्रिज्या अनुपात $1 : 2 \\implies$ आयतन अनुपात $1^3 : 2^3 = \\mathbf{1 : 8}$।",
      "answer_en": "Radius ratio $1 : 2 \\implies$ Volume ratio $1^3 : 2^3 = \\mathbf{1 : 8}$."
    }
  },
  {
    "id": "math9-13-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (NCERT/SCERT बिहार) के संपूर्ण अभ्यास हल एवं मुख्य उदाहरण",
    "heading_en": "5. Complete NCERT/SCERT Bihar Textbook Exercise Solutions & Key Examples",
    "analogy_hi": "NCERT कक्षा 9 की प्रश्नावली 13.1 से 13.8 के सभी प्रमुख प्रश्नों के सटीक हल और अंतिम उत्तर नीचे संकलित हैं।",
    "analogy_en": "Key problems from all eight exercises (Ex 13.1–13.8) of NCERT Class 9 Chapter 13 are compiled below.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "NCERT/SCERT बिहार अध्याय 13 (Ex 13.1–13.8) संपूर्ण अभ्यास हल तालिका",
      "title_en": "NCERT/SCERT Bihar Ch 13 (Ex 13.1–13.8) Complete Exercise Solutions",
      "headers_hi": [
        "प्रश्नावली / प्रश्न",
        "मुख्य सूत्र व मान",
        "सटीक अंतिम उत्तर"
      ],
      "headers_en": [
        "Exercise / Question",
        "Formula & Key Values",
        "Exact Final Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "Ex 13.1 Q1 (खुला प्लास्टिक डिब्बा)",
            "l=1.5, b=1.25, h=0.65 m; 5 फलक = 2h(l+b)+lb",
            "क्षेत्रफल = 5.45 m²; लागत = Rs. 109"
          ],
          "cells_en": [
            "Ex 13.1 Q1 (Open plastic box)",
            "l=1.5, b=1.25, h=0.65 m; 5 faces",
            "Area = 5.45 m²; Cost = Rs. 109"
          ]
        },
        {
          "cells_hi": [
            "Ex 13.1 Q2 (कमरे की सफेदी)",
            "l=5, b=4, h=3 m; 4 दीवारें + छत = 74 m²",
            "लागत = 74 × 7.50 = Rs. 555"
          ],
          "cells_en": [
            "Ex 13.1 Q2 (Whitewashing room)",
            "l=5, b=4, h=3 m; 4 walls + ceiling = 74 m²",
            "Cost = Rs. 555"
          ]
        },
        {
          "cells_hi": [
            "Ex 13.2 Q4 (सड़क रोलर)",
            "r = 42 cm, h = 120 cm, 500 चक्कर",
            "मैदान का क्षेत्रफल = 1584 m²"
          ],
          "cells_en": [
            "Ex 13.2 Q4 (Road roller)",
            "r = 42 cm, h = 120 cm, 500 revs",
            "Playground area = 1584 m²"
          ]
        },
        {
          "cells_hi": [
            "Ex 13.3 Q4 (शंक्वाकार तंबू)",
            "h = 10 m, r = 24 m ⇒ l = 26 m; दर Rs. 70/m²",
            "l = 26 m; कैनवास लागत = Rs. 1,37,280"
          ],
          "cells_en": [
            "Ex 13.3 Q4 (Conical tent)",
            "h = 10 m, r = 24 m ⇒ l = 26 m",
            "l = 26 m; Canvas cost = Rs. 1,37,280"
          ]
        },
        {
          "cells_hi": [
            "Ex 13.3 Q7 (10 जोकर टोपियाँ)",
            "r = 7 cm, h = 24 cm ⇒ l = 25 cm; 10 × πrl",
            "गत्ते का क्षेत्रफल = 5500 cm²"
          ],
          "cells_en": [
            "Ex 13.3 Q7 (10 Joker caps)",
            "r = 7 cm, h = 24 cm ⇒ l = 25 cm",
            "Sheet required = 5500 cm²"
          ]
        },
        {
          "cells_hi": [
            "Ex 13.4 Q3 (ठोस अर्धगोला)",
            "r = 10 cm, π = 3.14; TSA = 3πr²",
            "TSA = 942 cm²"
          ],
          "cells_en": [
            "Ex 13.4 Q3 (Solid hemisphere)",
            "r = 10 cm, π = 3.14; TSA = 3πr²",
            "TSA = 942 cm²"
          ]
        },
        {
          "cells_hi": [
            "Ex 13.4 Q7 व Ex 13.8 Q4 (चंद्रमा–पृथ्वी)",
            "व्यास अनुपात 1 : 4",
            "पृष्ठीय अनुपात = 1 : 16; आयतन अनुपात = 1 : 64"
          ],
          "cells_en": [
            "Ex 13.4 Q7 & 13.8 Q4 (Moon–Earth)",
            "Diameter ratio 1 : 4",
            "SA ratio = 1 : 16; Volume ratio = 1 : 64"
          ]
        },
        {
          "cells_hi": [
            "Ex 13.5 Q6 (गाँव की टंकी)",
            "20 × 15 × 6 m³ = 18,00,000 L; 4000 × 150 L/दिन",
            "पानी 3 दिन चलेगा"
          ],
          "cells_en": [
            "Ex 13.5 Q6 (Village tank)",
            "18,00,000 L ÷ 6,00,000 L/day",
            "Lasts 3 days"
          ]
        },
        {
          "cells_hi": [
            "Ex 13.6 Q1 (बेलनाकार बर्तन धारिता)",
            "परिधि 132 cm ⇒ r = 21 cm, h = 25 cm",
            "V = 34,650 cm³ = 34.65 लीटर"
          ],
          "cells_en": [
            "Ex 13.6 Q1 (Cylindrical vessel)",
            "Circumference 132 cm ⇒ r = 21 cm, h = 25 cm",
            "V = 34.65 litres"
          ]
        },
        {
          "cells_hi": [
            "Ex 13.7 Q2 (शंक्वाकार बर्तन धारिता)",
            "(i) r = 7, l = 25 ⇒ h = 24; (ii) h = 12, l = 13 ⇒ r = 5",
            "(i) 1.232 लीटर; (ii) 11/35 ≈ 0.314 लीटर"
          ],
          "cells_en": [
            "Ex 13.7 Q2 (Conical vessel)",
            "(i) r=7, l=25 ⇒ h=24; (ii) h=12, l=13 ⇒ r=5",
            "(i) 1.232 L; (ii) 11/35 L"
          ]
        },
        {
          "cells_hi": [
            "Ex 13.7 Q9 (गेहूँ का शंक्वाकार ढेर)",
            "d = 10.5 m ⇒ r = 5.25 m, h = 3 m",
            "V = 86.625 m³; कैनवास = 99.825 m²"
          ],
          "cells_en": [
            "Ex 13.7 Q9 (Heap of wheat)",
            "r = 5.25 m, h = 3 m; l ≈ 6.05 m",
            "V = 86.625 m³; Canvas ≈ 99.825 m²"
          ]
        },
        {
          "cells_hi": [
            "Ex 13.8 Q5 व Q9 (अर्धगोला कटोरा व 27 गोले)",
            "d = 10.5 cm कटोरा; 27 गोले ⇒ R = 3r",
            "कटोरा = 0.303 L; 27 गोलों का S : S' = 1 : 9"
          ],
          "cells_en": [
            "Ex 13.8 Q5 & Q9 (Bowl & 27 spheres)",
            "d = 10.5 cm bowl; 27 spheres ⇒ R = 3r",
            "Bowl ≈ 0.303 L; Ratio S : S' = 1 : 9"
          ]
        }
      ]
    },
    "concept_md_hi": "### Ex 13.3 Q7 (10 जोकर टोपियाँ — त्वरित 2-अंकीय अभ्यास)\n- प्रत्येक शंक्वाकार टोपी के लिए $r = 7\\text{ cm}$, $h = 24\\text{ cm} \\implies l = \\sqrt{7^2 + 24^2} = \\sqrt{625} = 25\\text{ cm}$।\n- $1$ टोपी का वक्र पृष्ठ $= \\frac{22}{7} \\times 7 \\times 25 = 550\\text{ cm}^2 \\implies 10$ टोपियों का कुल गत्ता $= 10 \\times 550 = \\mathbf{5500\\text{ cm}^2}$!",
    "concept_md_en": "### Ex 13.3 Q7 (10 Conical Joker Caps)\n- $r = 7\\text{ cm}, h = 24\\text{ cm} \\implies l = 25\\text{ cm}$.\n- Area for $10$ caps $= 10 \\times \\frac{22}{7} \\times 7 \\times 25 = \\mathbf{5500\\text{ cm}^2}$.",
    "exam_tip_hi": "पाइथागोरस त्रिक $(7, 24, 25)$, $(5, 12, 13)$, $(6, 8, 10)$ और $(10, 24, 26)$ शंकु के सवालों में बार-बार आते हैं — इन्हें याद रखने से $l$ निकालने का समय आधा रह जाता है!",
    "exam_tip_en": "Memorizing $(7, 24, 25)$, $(5, 12, 13)$, $(6, 8, 10)$, and $(10, 24, 26)$ halves your solving time on cone problems!",
    "glossary_terms": [
      {
        "term_hi": "घनाभ का विकर्ण",
        "term_en": "Space Diagonal of Cuboid",
        "pronunciation_hi": "घ-ना-भ का वि-कर्-ण",
        "definition_hi": "घनाभ के विपरीत कोनों को जोड़ने वाली सबसे लंबी रेखा $= \\sqrt{l^2 + b^2 + h^2}$।",
        "definition_en": "Longest segment connecting opposite corners of a cuboid, $\\sqrt{l^2 + b^2 + h^2}$."
      },
      {
        "term_hi": "गोलाकार कोश",
        "term_en": "Spherical Shell",
        "pronunciation_hi": "गो-ला-कार को-श",
        "definition_hi": "बाह्य त्रिज्या $R$ व आंतरिक त्रिज्या $r$ वाले खोखले गोले का आयतन $= \\frac{4}{3}\\pi(R^3 - r^3)$।",
        "definition_en": "Hollow sphere of outer radius $R$ and inner radius $r$; volume $= \\frac{4}{3}\\pi(R^3 - r^3)$."
      }
    ],
    "quick_check": {
      "q_hi": "$7\\text{ cm}$ त्रिज्या वाले गोले का पृष्ठीय क्षेत्रफल ($\\pi = \\frac{22}{7}$) कितना होगा?",
      "q_en": "Find the surface area of a sphere of radius $7\\text{ cm}$ ($\\pi = \\frac{22}{7}$).",
      "answer_hi": "$4\\pi r^2 = 4 \\times \\frac{22}{7} \\times 7 \\times 7 = 616\\text{ cm}^2$।",
      "answer_en": "$4 \\times \\frac{22}{7} \\times 49 = 616\\text{ cm}^2$."
    }
  },
  {
    "id": "math9-13-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड कक्षा 9 वार्षिक परीक्षा प्रश्न बैंक एवं मॉडल प्रश्नोत्तर",
    "heading_en": "6. BSEB Class 9 Annual Exam Question Bank & Model Q&A",
    "analogy_hi": "अध्याय 13 (पृष्ठीय क्षेत्रफल और आयतन) कक्षा 9 के गणित का सबसे बड़ा स्कोरिंग स्तंभ है (10 अंक)। नीचे वार्षिक परीक्षा प्रश्न बैंक दिया गया है।",
    "analogy_en": "Chapter 13 carries 10 full marks in Class 9 annual exams. Drill this targeted model question bank below.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB कक्षा 9 वार्षिक परीक्षा — अध्याय 13 प्रश्न बैंक (अंक व उत्तर सहित)",
      "title_en": "BSEB Class 9 Annual Exam — Chapter 13 Model Question Bank",
      "headers_hi": [
        "मॉडल प्रश्न (अंक)",
        "प्रयुक्त सूत्र",
        "त्वरित उत्तर"
      ],
      "headers_en": [
        "Model Question (Marks)",
        "Formula Used",
        "Quick Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "ठोस अर्धगोले का कुल पृष्ठीय क्षेत्रफल (1M)",
            "वक्र 2πr² + आधार πr²",
            "3πr²"
          ],
          "cells_en": [
            "TSA of a solid hemisphere of radius r (1M)",
            "CSA 2πr² + base πr²",
            "3πr²"
          ]
        },
        {
          "cells_hi": [
            "समान त्रिज्या व ऊँचाई के बेलन और शंकु के आयतन का अनुपात (1M)",
            "πr²h : (1/3)πr²h",
            "3 : 1"
          ],
          "cells_en": [
            "Ratio of volumes of cylinder & cone with same r and h (1M)",
            "πr²h : (1/3)πr²h",
            "3 : 1"
          ]
        },
        {
          "cells_hi": [
            "घन का कुल पृष्ठीय क्षेत्रफल 96 cm² हो तो आयतन (1M)",
            "6a² = 96 ⇒ a = 4 cm ⇒ a³",
            "64 cm³"
          ],
          "cells_en": [
            "Volume of a cube whose TSA is 96 cm² (1M)",
            "6a² = 96 ⇒ a = 4 ⇒ a³",
            "64 cm³"
          ]
        },
        {
          "cells_hi": [
            "r = 7 cm, h = 24 cm शंकु की तिर्यक ऊँचाई व CSA (2M)",
            "l = 25 cm; CSA = πrl",
            "l = 25 cm; CSA = 550 cm²"
          ],
          "cells_en": [
            "Slant height & CSA of cone (r = 7, h = 24 cm) (2M)",
            "l = 25 cm; CSA = πrl",
            "l = 25 cm; CSA = 550 cm²"
          ]
        },
        {
          "cells_hi": [
            "Ex 13.3 Q4 (तंबू कैनवास लागत) या Ex 13.5 Q6 (गाँव टंकी) (5M)",
            "l = √(r²+h²) + πrl या lbh × 1000",
            "Rs. 1,37,280 / 3 दिन (पूर्ण 5 अंक)"
          ],
          "cells_en": [
            "Ex 13.3 Q4 (Tent cost) or Ex 13.5 Q6 (Village tank) (5M)",
            "l = √(r²+h²) + πrl or lbh × 1000",
            "Rs. 1,37,280 / 3 days (Full 5 marks)"
          ]
        }
      ]
    },
    "concept_md_hi": "### त्वरित सूत्र-जाँच मंत्र\n- क्षेत्रफल में घात सदा **2** ($a^2, r^2, rh, rl$) और मात्रक $\\text{cm}^2 / \\text{m}^2$।\n- आयतन में घात सदा **3** ($a^3, lbh, r^2 h, r^3$) और मात्रक $\\text{cm}^3 / \\text{m}^3 / \\text{L}$।",
    "concept_md_en": "### Dimensional Sanity Check\n- Surface areas are always degree **2** ($\\text{cm}^2 / \\text{m}^2$); volumes are always degree **3** ($\\text{cm}^3 / \\text{m}^3 / \\text{L}$).",
    "exam_tip_hi": "यदि किसी विकल्प में आयतन के लिए $r^2$ या क्षेत्रफल के लिए $r^3$ लिखा हो, तो उसे देखते ही काट दें!",
    "exam_tip_en": "Immediately eliminate any MCQ option giving $r^2$ for volume or $r^3$ for area!",
    "glossary_terms": [
      {
        "term_hi": "घन मात्रक",
        "term_en": "Cubic Unit",
        "pronunciation_hi": "घ-न मा-त्रक",
        "definition_hi": "आयतन का मानक मात्रक जैसे $\\text{cm}^3$ या $\\text{m}^3$।",
        "definition_en": "Standard unit of 3D volume such as $\\text{cm}^3$ or $\\text{m}^3$."
      },
      {
        "term_hi": "अर्धगोलाकार गुंबद",
        "term_en": "Hemispherical Dome",
        "pronunciation_hi": "अर्-ध-गो-ला-कार गुं-बद",
        "definition_hi": "किसी भवन की अर्धगोलाकार छत जिसकी भीतरी सफेदी का क्षेत्रफल $2\\pi r^2$ होता है।",
        "definition_en": "Hemispherical roof whose interior whitewashing surface area is $2\\pi r^2$."
      }
    ],
    "quick_check": {
      "q_hi": "यदि दो गोलों की त्रिज्याओं का अनुपात $2 : 3$ है, तो उनके आयतनों का अनुपात क्या होगा?",
      "q_en": "If the radii of two spheres are in the ratio $2 : 3$, what is the ratio of their volumes?",
      "answer_hi": "$2^3 : 3^3 = \\mathbf{8 : 27}$।",
      "answer_en": "$2^3 : 3^3 = \\mathbf{8 : 27}$."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [
    {
      "latex": "\\text{LSA}_{\\text{cuboid}} = 2h(l+b), \\quad \\text{TSA}_{\\text{cuboid}} = 2(lb+bh+hl), \\quad V = lbh",
      "label_hi": "घनाभ के क्षेत्रफल व आयतन सूत्र",
      "label_en": "Cuboid Area & Volume Formulas",
      "when_to_use_hi": "कमरे की दीवारों, डिब्बे और घनाभाकार टंकी के प्रश्नों में।",
      "when_to_use_en": "For classroom walls, boxes, and cuboid water tanks."
    },
    {
      "latex": "\\text{CSA}_{\\text{cyl}} = 2\\pi rh, \\quad \\text{TSA}_{\\text{cyl}} = 2\\pi r(r+h), \\quad V_{\\text{cyl}} = \\pi r^2 h",
      "label_hi": "लंबवृत्तीय बेलन के सूत्र",
      "label_en": "Right Circular Cylinder Formulas",
      "when_to_use_hi": "रोलर, खंभे, पाइप और बेलनाकार ड्रम/बर्तन में।",
      "when_to_use_en": "For rollers, pillars, pipes, and cylindrical drums."
    },
    {
      "latex": "l = \\sqrt{r^2+h^2}, \\quad \\text{CSA}_{\\text{cone}} = \\pi rl, \\quad V_{\\text{cone}} = \\frac{1}{3}\\pi r^2 h",
      "label_hi": "लंबवृत्तीय शंकु के सूत्र",
      "label_en": "Right Circular Cone Formulas",
      "when_to_use_hi": "तंबू, जोकर टोपी और गेहूँ के शंक्वाकार ढेर में।",
      "when_to_use_en": "For tents, caps, and conical grain heaps."
    },
    {
      "latex": "\\text{SA}_{\\text{sphere}} = 4\\pi r^2, \\quad V_{\\text{sphere}} = \\frac{4}{3}\\pi r^3, \\quad \\text{TSA}_{\\text{hemi}} = 3\\pi r^2, \\quad V_{\\text{hemi}} = \\frac{2}{3}\\pi r^3",
      "label_hi": "गोला और अर्धगोला के सूत्र",
      "label_en": "Sphere & Hemisphere Formulas",
      "when_to_use_hi": "गेंद, कटोरा, गुंबद और गोले पिघलाने के प्रश्नों में।",
      "when_to_use_en": "For balls, bowls, domes, and melting spheres."
    },
    {
      "latex": "1\\text{ m}^3 = 1000\\text{ L}, \\qquad 1000\\text{ cm}^3 = 1\\text{ L}",
      "label_hi": "लीटर धारिता रूपांतरण",
      "label_en": "Litre Capacity Conversions",
      "when_to_use_hi": "जब आयतन को लीटर में बदलने को कहा जाए।",
      "when_to_use_en": "Whenever capacity is requested in litres."
    }
  ],
  "key_dates_or_facts": [
    {
      "tag": "अनुपात 3 : 1",
      "fact_hi": "समान त्रिज्या व समान ऊँचाई वाले बेलन और शंकु के आयतनों का अनुपात सदैव 3 : 1 होता है।",
      "fact_en": "Cylinder and cone of equal radius and height always have volume ratio 3 : 1."
    },
    {
      "tag": "ठोस अर्धगोला = 3πr²",
      "fact_hi": "ठोस अर्धगोले का कुल पृष्ठीय क्षेत्रफल 2πr² नहीं बल्कि 3πr² होता है (ऊपरी वृत्त जुड़ता है)।",
      "fact_en": "Total surface area of a solid hemisphere is 3πr² (including its flat circular face)."
    },
    {
      "tag": "स्केलिंग नियम",
      "fact_hi": "त्रिज्या या भुजा k गुनी करने पर क्षेत्रफल k² गुना तथा आयतन k³ गुना हो जाता है।",
      "fact_en": "Scaling radius or edge by k multiplies surface area by k² and volume by k³."
    },
    {
      "tag": "विकर्ण सूत्र",
      "fact_hi": "कमरे में रखे जा सकने वाले सबसे लंबे बाँस की लंबाई = √(l² + b² + h²); घन के लिए a√3।",
      "fact_en": "Longest rod in a cuboid room is √(l² + b² + h²); for a cube it is a√3."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "ठोस अर्धगोले का कुल पृष्ठीय क्षेत्रफल 2πr² लिख देना।",
      "mistake_en": "Writing 2πr² instead of 3πr² for the TSA of a solid hemisphere.",
      "fix_hi": "वक्र पृष्ठ (जैसे खुला कटोरा/गुंबद) = 2πr², पर ठोस अर्धगोले का कुल पृष्ठ = 3πr²।",
      "fix_en": "Use 2πr² for curved surface/open bowl and 3πr² for TSA of a solid hemisphere."
    },
    {
      "mistake_hi": "शंकु के वक्र पृष्ठ πrl में तिर्यक ऊँचाई l के स्थान पर सीधी ऊँचाई h रख देना।",
      "mistake_en": "Plugging vertical height h directly into πrl instead of slant height l.",
      "fix_hi": "हमेशा पहले l = √(r² + h²) निकालें, तभी πrl में मान रखें।",
      "fix_en": "Always compute l = √(r² + h²) first before using πrl."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "बेलन–शंकु–गोला सूत्र व अनुपात (OMR) तथा अर्धगोले का कुल पृष्ठ",
      "topic_en": "Cylinder, Cone & Sphere Ratios and Hemisphere TSA (OMR)",
      "years": [
        "2020",
        "2022",
        "2024",
        "2025"
      ],
      "expected_marks": 4
    },
    {
      "topic_hi": "शंक्वाकार तंबू (Ex 13.3 Q4), सड़क रोलर (Ex 13.2 Q4) व गाँव टंकी (Ex 13.5 Q6)",
      "topic_en": "Conical Tent, Road Roller & Village Water Tank (5M)",
      "years": [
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
  'bseb-9-math-ch13',
  3,
  'छात्र सभी छह ठोस आकृतियों के CSA, TSA व आयतन सूत्र समझकर बिना मात्रक त्रुटि के तंबू, रोलर, टंकी और कटोरे के व्यावहारिक प्रश्न हल कर सकेंगे।',
  'Students will master CSA, TSA, and Volume formulas for all 6 solids and solve real-world tent, roller, tank, and hemisphere numericals cleanly.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "घनाभ व घन: कमरे की 4 दीवारें, विकर्ण और लीटर धारिता",
    "phase_en": "Cuboid & Cube: 4 Walls, Space Diagonal & Litre Conversion",
    "teacher_action_hi": "कक्षा के कमरे की लंबाई-चौड़ाई-ऊँचाई दिखाकर 2h(l+b) और 5-फलक सूत्र समझाएँ। Ex 13.1 Q2 तथा Ex 13.5 Q6 (गाँव की टंकी) हल कराएँ।",
    "teacher_action_en": "Use the classroom walls to derive 2h(l+b) and the 5-face whitewashing formula; solve Ex 13.1 Q2 and Ex 13.5 Q6.",
    "student_check_hi": "छात्रों से 1 m³ = 1000 L का उपयोग कर 4 m × 3 m × 2 m टंकी की धारिता लीटर में पूछें।",
    "student_check_en": "Ask students for litre capacity of a 4 m × 3 m × 2 m tank (24,000 L)."
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "लंबवृत्तीय बेलन और शंकु: कागज़ मोड़कर 2πrh व πrl का प्रदर्शन",
    "phase_en": "Cylinder & Cone: Rolling Paper Demo for 2πrh & πrl",
    "teacher_action_hi": "आयताकार कागज़ को मोड़कर बेलन बनाएँ ताकि 2πr × h साफ दिखे। शंकु में l, r, h का समकोण त्रिभुज दिखाकर Ex 13.2 Q4 और Ex 13.3 Q4 हल कराएँ।",
    "teacher_action_en": "Roll a rectangular sheet into a cylinder to visualize 2πrh; demonstrate cone slant height l = √(r²+h²) and solve Ex 13.2 Q4 & Ex 13.3 Q4.",
    "student_check_hi": "r = 7 cm, h = 24 cm शंकु की तिर्यक ऊँचाई l और वक्र पृष्ठ तुरंत जाँचें।",
    "student_check_en": "Verify students find l = 25 cm and CSA = 550 cm² for r = 7, h = 24 cm."
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "गोला, अर्धगोला (2πr² बनाम 3πr²) व अनुपात ट्रिक (k, k², k³)",
    "phase_en": "Sphere, Hemisphere & Scaling-Ratio Shortcuts (k, k², k³)",
    "teacher_action_hi": "नींबू या मिट्टी की गेंद को आधा काटकर अर्धगोले का अतिरिक्त चपटा वृत्त πr² दिखाएँ (जिससे TSA = 3πr²)। चंद्रमा–पृथ्वी (1:16, 1:64) व 27 गोलों वाला सवाल कराएँ।",
    "teacher_action_en": "Cut a lemon/clay ball in half to expose the extra πr² face (proving TSA = 3πr²); drill Moon–Earth and 27-sphere ratio questions.",
    "student_check_hi": "सभी 6 ठोसों की महा-तालिका पर 5 त्वरित मौखिक सूत्र-प्रश्न पूछें।",
    "student_check_en": "Conduct a 5-question rapid-fire formula check across all 6 solids."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड 6-ठोस महा-सूत्र बॉक्स — अध्याय 13",
    "heading_en": "Blackboard 6-Solid Master Formula Box — Chapter 13",
    "points_hi": [
      "घनाभ: LSA = 2h(l+b), TSA = 2(lb+bh+hl), V = lbh | घन: 4a², 6a², a³",
      "बेलन: CSA = 2πrh, TSA = 2πr(r+h), V = πr²h",
      "शंकु: l = √(r²+h²), CSA = πrl, TSA = πr(l+r), V = (1/3)πr²h",
      "गोला: 4πr², (4/3)πr³ | अर्धगोला: CSA = 2πr², TSA = 3πr², V = (2/3)πr³ | 1 m³ = 1000 L"
    ],
    "points_en": [
      "Cuboid: 2h(l+b), 2(lb+bh+hl), lbh | Cube: 4a², 6a², a³",
      "Cylinder: 2πrh, 2πr(r+h), πr²h",
      "Cone: l = √(r²+h²), πrl, πr(l+r), (1/3)πr²h",
      "Sphere: 4πr², (4/3)πr³ | Hemisphere: 2πr², 3πr², (2/3)πr³ | 1 m³ = 1000 L"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "आयताकार कागज़ से बेलन व त्रिज्यखंड से शंकु निर्माण",
    "title_en": "Hands-On Paper Cylinder & Cone Workshop",
    "materials_hi": "कॉपी के 2 पन्ने, पटरी, परकार और गोंद/टेप।",
    "materials_en": "2 notebook sheets, ruler, compass, and tape.",
    "steps_hi": "एक समूह 22 cm × 10 cm कागज़ को मोड़कर बेलन बनाए (2πr = 22 ⇒ r = 3.5 cm) और दूसरा समूह अर्धवृत्त को मोड़कर शंकु बनाए — सूत्र सीधे प्रत्यक्ष अनुभव से याद हो जाएँगे!",
    "steps_en": "Group 1 rolls a 22 cm × 10 cm sheet into a cylinder (2πr = 22 ⇒ r = 3.5 cm); Group 2 rolls a semicircle into a cone to verify CSA formulas visually!"
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "सभी 6 ठोसों के CSA, TSA व Volume की सूत्र-तालिका याद करें और Ex 13.1 Q2 व Ex 13.4 Q3 हल करें।",
    "task_en": "Memorize the 6-solid formula table and solve Ex 13.1 Q2 & Ex 13.4 Q3."
  },
  {
    "level": "BOARD",
    "task_hi": "Ex 13.2 Q4 (सड़क रोलर), Ex 13.3 Q4 (तंबू) और Ex 13.5 Q6 (गाँव की टंकी) हल करें।",
    "task_en": "Solve Ex 13.2 Q4 (road roller), Ex 13.3 Q4 (tent), and Ex 13.5 Q6 (village tank)."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "Ex 13.6 Q7 (सीसे की पेंसिल), Ex 13.7 Q9 (गेहूँ का ढेर) और Ex 13.8 Q9 (27 गोले) हल करें।",
    "task_en": "Solve Ex 13.6 Q7 (lead pencil), Ex 13.7 Q9 (wheat heap), and Ex 13.8 Q9 (27 spheres)."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र 1 m³ को 100 लीटर या 1 m² को 100 cm² लिख देते हैं।",
    "misconception_en": "Students write 1 m³ = 100 L or 1 m² = 100 cm².",
    "correction_hi": "याद दिलाएँ: 1 m = 100 cm ⇒ 1 m² = 100×100 = 10,000 cm² तथा 1 m³ = 1000 लीटर!",
    "correction_en": "Reinforce powers of 100: 1 m² = 10,000 cm², and 1 m³ = 1000 litres!"
  },
  {
    "misconception_hi": "अर्धगोले के आयतन में (4/3) की जगह (1/3) लिख देना।",
    "misconception_en": "Writing (1/3)πr³ instead of (2/3)πr³ for hemisphere volume.",
    "correction_hi": "गोला = (4/3)πr³, उसका आधा अर्धगोला = (2/3)πr³ (जबकि (1/3)πr²h शंकु का है)!",
    "correction_en": "Half of (4/3)πr³ is (2/3)πr³; (1/3)πr²h belongs to a cone!"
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
    '10000028-0013-4000-8000-000000000001', 'bseb-9-math', 'bseb-9-math-ch13', 'बेलन व शंकु सूत्र फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2024',
    'लंबवृत्तीय बेलन और शंकु के CSA, TSA व आयतन सूत्र दोहराएँ।',
    'Recall CSA, TSA, and Volume formulas for right circular cylinder and cone.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "त्रिज्या r व ऊँचाई h वाले बेलन और शंकु के वक्र पृष्ठ, कुल पृष्ठ व आयतन सूत्र क्या हैं?",
  "front_en": "State CSA, TSA, and Volume of a cylinder and a cone of radius r and height h.",
  "back_hi": "बेलन: CSA = 2πrh, TSA = 2πr(r+h), V = πr²h। शंकु (l = √(r²+h²)): CSA = πrl, TSA = πr(l+r), V = (1/3)πr²h।",
  "back_en": "Cylinder: CSA = 2πrh, TSA = 2πr(r+h), V = πr²h. Cone (l = √(r²+h²)): CSA = πrl, TSA = πr(l+r), V = (1/3)πr²h.",
  "pronunciation_hi": "बेलन · शंकु · तिर्यक ऊँचाई",
  "mnemonic_hi": "ट्रिक: समान r व h पर बेलन = 3 × शंकु (अनुपात 3 : 1)!",
  "mnemonic_en": "Tip: Equal r & h ⇒ Cylinder = 3 × Cone (ratio 3 : 1)!",
  "formula_latex": "V_{\\text{cyl}} = \\pi r^2 h, \\qquad V_{\\text{cone}} = \\frac{1}{3}\\pi r^2 h, \\qquad l = \\sqrt{r^2 + h^2}"
}$json$::jsonb,
    true
  ),
  (
    '10000028-0013-4000-8000-000000000002', 'bseb-9-math', 'bseb-9-math-ch13', 'गोला, अर्धगोला व लीटर फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2023',
    'गोला, ठोस अर्धगोला और लीटर रूपांतरण के सूत्र याद करें।',
    'Recall sphere, solid hemisphere, and litre capacity conversions.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "गोले और ठोस अर्धगोले के पृष्ठीय क्षेत्रफल व आयतन सूत्र क्या हैं? 1 m³ में कितने लीटर होते हैं?",
  "front_en": "Give surface area and volume formulas for sphere & solid hemisphere, and litres in 1 m³.",
  "back_hi": "गोला: SA = 4πr², V = (4/3)πr³। अर्धगोला: CSA = 2πr², TSA = 3πr², V = (2/3)πr³। 1 m³ = 1000 लीटर तथा 1000 cm³ = 1 लीटर।",
  "back_en": "Sphere: SA = 4πr², V = (4/3)πr³. Hemisphere: CSA = 2πr², TSA = 3πr², V = (2/3)πr³. 1 m³ = 1000 L; 1000 cm³ = 1 L.",
  "pronunciation_hi": "गो-ला · अर्-ध-गो-ला · ली-टर रू-पां-त-रण",
  "mnemonic_hi": "सावधान: ठोस अर्धगोले का कुल पृष्ठ = 2πr² + πr² = 3πr²!",
  "mnemonic_en": "Watch: Solid hemisphere TSA = 2πr² + πr² = 3πr²!",
  "formula_latex": "\\text{TSA}_{\\text{hemi}} = 3\\pi r^2, \\quad V_{\\text{hemi}} = \\frac{2}{3}\\pi r^3, \\quad 1\\text{ m}^3 = 1000\\text{ L}"
}$json$::jsonb,
    true
  ),
  (
    '10000028-0013-4000-8000-000000000003', 'bseb-9-math', 'bseb-9-math-ch13', '3D ठोस सूत्र मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2024',
    '3D ठोस की राशि (स्तंभ A) को उसके सटीक सूत्र (स्तंभ B) से मिलाएँ:',
    'Match each 3D mensuration quantity (Column A) with its exact formula (Column B):',
    NULL, NULL,
    'कमरे की 4 दीवारें, शंकु आयतन, ठोस अर्धगोला कुल पृष्ठ और घन के विकर्ण के सूत्र मिलाएँ।', 'Match 4-wall area, cone volume, solid hemisphere TSA, and cube diagonal.',
    '4 दीवारें = 2h(l+b); शंकु आयतन = (1/3)πr²h; ठोस अर्धगोला TSA = 3πr²; घन विकर्ण = a√3।', '4 walls = 2h(l+b); Cone volume = (1/3)πr²h; Solid hemisphere TSA = 3πr²; Cube diagonal = a√3.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "प्रत्येक 3D राशि को उसके सही सूत्र से जोड़ें",
  "instruction_en": "Match each 3D quantity with its exact formula",
  "pairs": [
    {
      "id": "m9-13-mp1",
      "left_hi": "घनाभाकार कमरे की 4 दीवारों का क्षेत्रफल",
      "left_en": "Area of 4 walls of a cuboid room",
      "right_hi": "2h(l + b)",
      "right_en": "2h(l + b)"
    },
    {
      "id": "m9-13-mp2",
      "left_hi": "लंबवृत्तीय शंकु का आयतन",
      "left_en": "Volume of a right circular cone",
      "right_hi": "(1/3)πr²h",
      "right_en": "(1/3)πr²h"
    },
    {
      "id": "m9-13-mp3",
      "left_hi": "ठोस अर्धगोले का कुल पृष्ठीय क्षेत्रफल",
      "left_en": "Total surface area of a solid hemisphere",
      "right_hi": "3πr²",
      "right_en": "3πr²"
    },
    {
      "id": "m9-13-mp4",
      "left_hi": "भुजा a वाले घन का विकर्ण",
      "left_en": "Space diagonal of a cube of side a",
      "right_hi": "a√3",
      "right_en": "a√3"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000028-0013-4000-8000-000000000004', 'bseb-9-math', 'bseb-9-math-ch13', 'शंकु आयाम चित्र नामांकन लैब', 'PRACTICE', 'DIAGRAM_LABEL', 'FOUNDATION', 'BSEB 2024',
    'लंबवृत्तीय शंकु के दिए गए चित्र में (1), (2) और (3) को सही ज्यामितीय नाम से पहचानें:',
    'Identify labeled parts (1), (2), and (3) on the right circular cone diagram:',
    NULL, NULL,
    'सीधी खड़ी रेखा ऊँचाई h, तिरछी किनारी तिर्यक ऊँचाई l और आधार के केंद्र से परिधि तक त्रिज्या r है।', 'Vertical axis is height h, slanted edge is slant height l, and base segment is radius r.',
    '(1) सीधी ऊँचाई h, (2) तिर्यक ऊँचाई l = √(r²+h²), (3) आधार की त्रिज्या r।', '(1) Vertical height h, (2) Slant height l = √(r²+h²), (3) Base radius r.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "DIAGRAM_LABEL",
  "instruction_hi": "शंकु में चिह्नित भागों (1), (2) और (3) के सटीक नाम चुनें",
  "instruction_en": "Select the exact names for parts (1), (2), and (3) of the cone",
  "diagram": {
    "type": "SVG_DIAGRAM",
    "title_hi": "लंबवृत्तीय शंकु के मुख्य आयाम (h, l, r) पहचानें",
    "title_en": "Identify Key Dimensions (h, l, r) of a Right Circular Cone",
    "caption_hi": "शंकु के भीतर h, r और l एक समकोण त्रिभुज बनाते हैं (l² = r² + h²)।",
    "caption_en": "Inside a cone, h, r, and l form a right triangle (l² = r² + h²).",
    "viewBox": "0 0 560 250",
    "elements": [
      {
        "kind": "ellipse",
        "cx": 280,
        "cy": 200,
        "rx": 100,
        "ry": 24,
        "fill": "#FEF3C7",
        "stroke": "#B45309",
        "strokeWidth": 2.5
      },
      {
        "kind": "line",
        "x1": 280,
        "y1": 35,
        "x2": 180,
        "y2": 200,
        "stroke": "#B45309",
        "strokeWidth": 2.8
      },
      {
        "kind": "line",
        "x1": 280,
        "y1": 35,
        "x2": 380,
        "y2": 200,
        "stroke": "#B45309",
        "strokeWidth": 2.8
      },
      {
        "kind": "line",
        "x1": 280,
        "y1": 35,
        "x2": 280,
        "y2": 200,
        "stroke": "#DC2626",
        "strokeWidth": 2.2,
        "dashed": true
      },
      {
        "kind": "line",
        "x1": 280,
        "y1": 200,
        "x2": 380,
        "y2": 200,
        "stroke": "#047857",
        "strokeWidth": 2.8
      },
      {
        "kind": "rect",
        "x": 280,
        "y": 186,
        "width": 14,
        "height": 14,
        "fill": "none",
        "stroke": "#DC2626",
        "strokeWidth": 1.8
      }
    ]
  },
  "hotspots": [
    {
      "id": "m9-13-h1",
      "x": 280,
      "y": 120,
      "label_code": "1",
      "answer_hi": "ऊर्ध्वाधर ऊँचाई (h)",
      "answer_en": "Vertical Height (h)",
      "options_hi": [
        "ऊर्ध्वाधर ऊँचाई (h)",
        "तिर्यक ऊँचाई (l)",
        "आधार की त्रिज्या (r)"
      ],
      "options_en": [
        "Vertical Height (h)",
        "Slant Height (l)",
        "Base Radius (r)"
      ]
    },
    {
      "id": "m9-13-h2",
      "x": 334,
      "y": 118,
      "label_code": "2",
      "answer_hi": "तिर्यक ऊँचाई l = √(r² + h²)",
      "answer_en": "Slant Height l = √(r² + h²)",
      "options_hi": [
        "ऊर्ध्वाधर ऊँचाई (h)",
        "तिर्यक ऊँचाई l = √(r² + h²)",
        "व्यास (2r)"
      ],
      "options_en": [
        "Vertical Height (h)",
        "Slant Height l = √(r² + h²)",
        "Diameter (2r)"
      ]
    },
    {
      "id": "m9-13-h3",
      "x": 330,
      "y": 200,
      "label_code": "3",
      "answer_hi": "आधार की त्रिज्या (r)",
      "answer_en": "Base Radius (r)",
      "options_hi": [
        "आधार की त्रिज्या (r)",
        "तिर्यक ऊँचाई (l)",
        "परिधि (2πr)"
      ],
      "options_en": [
        "Base Radius (r)",
        "Slant Height (l)",
        "Circumference (2πr)"
      ]
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000028-0013-4000-8000-000000000005', 'bseb-9-math', 'bseb-9-math-ch13', 'शंकु-बेलन आयतन वाक्य निर्माण', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB 2023',
    'समान त्रिज्या और ऊँचाई वाले शंकु तथा बेलन के आयतन का संबंध सही क्रम में बनाएँ:',
    'Assemble the volume relationship between a cone and cylinder of equal radius and height:',
    NULL, NULL,
    '"शंकु का" से शुरू करके "होता है" पर समाप्त करें।', 'Begin with "शंकु का" and finish with "होता है".',
    'सटीक कथन: "शंकु का आयतन समान आधार और ऊँचाई वाले बेलन का एक तिहाई होता है"।', 'Exact rule: "शंकु का आयतन समान आधार और ऊँचाई वाले बेलन का एक तिहाई होता है".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "शंकु और बेलन के आयतन संबंध का वाक्य बनाएँ",
  "prompt_en": "Construct the cone-to-cylinder volume law",
  "grammar_formula": "विषय (शंकु का आयतन) + तुलना (समान आधार और ऊँचाई वाले बेलन का एक तिहाई) + क्रिया",
  "tokens": [
    "शंकु",
    "का",
    "आयतन",
    "समान",
    "आधार",
    "और",
    "ऊँचाई",
    "वाले",
    "बेलन",
    "का",
    "एक",
    "तिहाई",
    "होता",
    "है"
  ],
  "distractors": [
    "दुगुना",
    "आधा"
  ],
  "correct_sentence": "शंकु का आयतन समान आधार और ऊँचाई वाले बेलन का एक तिहाई होता है",
  "pronunciation_hi": "शं-कु का आ-य-तन स-मान आ-धार औ-र ऊँ-चाई वा-ले बे-लन का ए-क ति-हाई हो-ता है"
}$json$::jsonb,
    true
  ),
  (
    '10000028-0013-4000-8000-000000000006', 'bseb-9-math', 'bseb-9-math-ch13', 'ठोस अर्धगोला TSA जाँच लैब', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2025',
    '10 cm त्रिज्या वाले एक ठोस अर्धगोले का कुल पृष्ठीय क्षेत्रफल (π = 3.14) ज्ञात करना है (Ex 13.4 Q3)। चार छात्रों ने हल लिखा। 100% सही हल चुनें:',
    'Find the total surface area of a solid hemisphere of radius 10 cm (π = 3.14, Ex 13.4 Q3). Choose the 100% accurate solution:',
    NULL, NULL,
    'ठोस अर्धगोले के कुल पृष्ठीय क्षेत्रफल में वक्र पृष्ठ 2πr² और ऊपरी चपटा वृत्त πr² दोनों जुड़ते हैं।', 'Solid hemisphere TSA sums curved surface 2πr² plus the flat circular face πr².',
    'TSA = 3πr² = 3 × 3.14 × 10 × 10 = 942 cm²।', 'TSA = 3πr² = 3 × 3.14 × 100 = 942 cm².',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "कक्षा 9 जाँच लैब: ठोस अर्धगोले का कुल पृष्ठीय क्षेत्रफल (Ex 13.4 Q3)",
  "scene_title_en": "Class 9 Audit Lab: TSA of a Solid Hemisphere (Ex 13.4 Q3)",
  "prompt_hi": "किस छात्र ने सही सूत्र और गणना की?",
  "prompt_en": "Which student used the exact formula and calculation?",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "Sigma",
      "label_hi": "वक्र पृष्ठ 2πr² + आधार वृत्त πr² = 3πr² = 3 × 3.14 × 100 = 942 cm² निकाला।",
      "label_en": "Used TSA = 2πr² + πr² = 3πr² = 3 × 3.14 × 100 = 942 cm²."
    },
    {
      "id": "c2",
      "icon": "FileText",
      "label_hi": "केवल 2πr² = 2 × 3.14 × 100 = 628 cm² लिखकर छोड़ दिया।",
      "label_en": "Used only CSA 2πr² = 628 cm² and omitted the flat circle."
    },
    {
      "id": "c3",
      "icon": "PenTool",
      "label_hi": "पूरे गोले का सूत्र 4πr² = 1256 cm² लगा दिया।",
      "label_en": "Applied full sphere surface area 4πr² = 1256 cm²."
    },
    {
      "id": "c4",
      "icon": "List",
      "label_hi": "आयतन सूत्र (2/3)πr³ लगाकर 2093.3 cm² लिख दिया।",
      "label_en": "Applied volume formula (2/3)πr³ and wrote 2093.3 cm²."
    }
  ],
  "correct_choice_id": "c1"
}$json$::jsonb,
    true
  ),
  (
    '10000028-0013-4000-8000-000000000007', 'bseb-9-math', 'bseb-9-math-ch13', 'बेलन व शंकु आयतन अनुपात', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'समान त्रिज्या और समान ऊँचाई वाले एक लंबवृत्तीय बेलन और एक शंकु के आयतनों का अनुपात क्या होता है?',
    'The ratio of the volumes of a right circular cylinder and a cone having equal radii and equal heights is:',
    $json$[{"key":"A","text_hi":"$3 : 1$","text_en":"$3 : 1$"},{"key":"B","text_hi":"$1 : 3$","text_en":"$1 : 3$"},{"key":"C","text_hi":"$2 : 1$","text_en":"$2 : 1$"},{"key":"D","text_hi":"$4 : 3$","text_en":"$4 : 3$"}]$json$::jsonb, 'A',
    '$\pi r^2 h : \frac{1}{3}\pi r^2 h$ निकालें।', 'Compare $\pi r^2 h$ to $\frac{1}{3}\pi r^2 h$.',
    'बेलन का आयतन शंकु का $3$ गुना होता है, अतः अनुपात $3 : 1$।', 'Cylinder volume is $3$ times cone volume $\implies 3 : 1$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000028-0013-4000-8000-000000000008', 'bseb-9-math', 'bseb-9-math-ch13', 'ठोस अर्धगोले का कुल पृष्ठ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    'त्रिज्या $r$ वाले एक ठोस अर्धगोले का कुल पृष्ठीय क्षेत्रफल होता है:',
    'The total surface area of a solid hemisphere of radius $r$ is:',
    $json$[{"key":"A","text_hi":"$2\\pi r^2$","text_en":"$2\\pi r^2$"},{"key":"B","text_hi":"$3\\pi r^2$","text_en":"$3\\pi r^2$"},{"key":"C","text_hi":"$4\\pi r^2$","text_en":"$4\\pi r^2$"},{"key":"D","text_hi":"$\\frac{2}{3}\\pi r^3$","text_en":"$\\frac{2}{3}\\pi r^3$"}]$json$::jsonb, 'B',
    'वक्र पृष्ठ ($2\pi r^2$) + ऊपरी वृत्त ($\pi r^2$) जोड़ें।', 'Add curved surface ($2\pi r^2$) and circular base ($\pi r^2$).',
    'ठोस अर्धगोले का कुल पृष्ठ $= 3\pi r^2$।', 'Solid hemisphere TSA $= 3\pi r^2$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000028-0013-4000-8000-000000000009', 'bseb-9-math', 'bseb-9-math-ch13', '1 घन मीटर में लीटर', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'एक घनाभाकार पानी की टंकी $6\text{ m}$ लंबी, $5\text{ m}$ चौड़ी और $4.5\text{ m}$ गहरी है। इसमें कितने लीटर पानी आ सकता है?',
    'A cuboidal water tank is $6\text{ m}$ long, $5\text{ m}$ wide, and $4.5\text{ m}$ deep. How many litres of water can it hold?',
    $json$[{"key":"A","text_hi":"$13,500$ लीटर","text_en":"$13,500$ L"},{"key":"B","text_hi":"$1,350$ लीटर","text_en":"$1,350$ L"},{"key":"C","text_hi":"$1,35,000$ लीटर","text_en":"$1,35,000$ L"},{"key":"D","text_hi":"$135$ लीटर","text_en":"$135$ L"}]$json$::jsonb, 'C',
    '$V = 6 \times 5 \times 4.5 = 135\text{ m}^3$; फिर $1000$ से गुणा करें।', 'Compute $V = 135\text{ m}^3$ and multiply by $1000$.',
    '$135 \times 1000 = 1,35,000$ लीटर (Ex 13.5 Q2)।', '$135 \times 1000 = 1,35,000\text{ L}$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000028-0013-4000-8000-000000000010', 'bseb-9-math', 'bseb-9-math-ch13', 'घन के कुल पृष्ठ से आयतन', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2022',
    'यदि एक घन का कुल पृष्ठीय क्षेत्रफल $96\text{ cm}^2$ है, तो उस घन का आयतन क्या होगा?',
    'If the total surface area of a cube is $96\text{ cm}^2$, what is its volume?',
    $json$[{"key":"A","text_hi":"$16\\text{ cm}^3$","text_en":"$16\\text{ cm}^3$"},{"key":"B","text_hi":"$27\\text{ cm}^3$","text_en":"$27\\text{ cm}^3$"},{"key":"C","text_hi":"$512\\text{ cm}^3$","text_en":"$512\\text{ cm}^3$"},{"key":"D","text_hi":"$64\\text{ cm}^3$","text_en":"$64\\text{ cm}^3$"}]$json$::jsonb, 'D',
    '$6a^2 = 96 \implies a = 4\text{ cm}$; अब $a^3$ निकालें।', 'Solve $6a^2 = 96$ for $a$, then compute $a^3$.',
    '$a^2 = 16 \implies a = 4\text{ cm} \implies V = 4^3 = 64\text{ cm}^3$।', '$a = 4\text{ cm} \implies V = 64\text{ cm}^3$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000028-0013-4000-8000-000000000011', 'bseb-9-math', 'bseb-9-math-ch13', 'शंकु की तिर्यक ऊँचाई', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2023',
    'एक लंबवृत्तीय शंकु की ऊँचाई $24\text{ cm}$ और आधार की त्रिज्या $7\text{ cm}$ है। इसका वक्र पृष्ठीय क्षेत्रफल ($\pi = \frac{22}{7}$) होगा:',
    'A right circular cone has height $24\text{ cm}$ and base radius $7\text{ cm}$. Its curved surface area ($\pi = \frac{22}{7}$) is:',
    $json$[{"key":"A","text_hi":"$550\\text{ cm}^2$","text_en":"$550\\text{ cm}^2$"},{"key":"B","text_hi":"$528\\text{ cm}^2$","text_en":"$528\\text{ cm}^2$"},{"key":"C","text_hi":"$704\\text{ cm}^2$","text_en":"$704\\text{ cm}^2$"},{"key":"D","text_hi":"$1232\\text{ cm}^2$","text_en":"$1232\\text{ cm}^2$"}]$json$::jsonb, 'A',
    'पहले $l = \sqrt{7^2 + 24^2} = 25\text{ cm}$ निकालें, फिर $\pi r l$ लगाएँ।', 'Compute $l = \sqrt{7^2 + 24^2} = 25\text{ cm}$, then $\pi r l$.',
    '$\text{CSA} = \frac{22}{7} \times 7 \times 25 = 550\text{ cm}^2$।', '$\text{CSA} = \frac{22}{7} \times 7 \times 25 = 550\text{ cm}^2$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000028-0013-4000-8000-000000000012', 'bseb-9-math', 'bseb-9-math-ch13', 'कमरे में सबसे लंबा बाँस (विकर्ण)', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2021',
    '$10\text{ m} \times 10\text{ m} \times 5\text{ m}$ विमाओं वाले एक कमरे में रखे जा सकने वाले सबसे लंबे बाँस की लंबाई क्या होगी?',
    'The length of the longest bamboo pole that can be placed in a room of dimensions $10\text{ m} \times 10\text{ m} \times 5\text{ m}$ is:',
    $json$[{"key":"A","text_hi":"$12\\text{ m}$","text_en":"$12\\text{ m}$"},{"key":"B","text_hi":"$15\\text{ m}$","text_en":"$15\\text{ m}$"},{"key":"C","text_hi":"$16\\text{ m}$","text_en":"$16\\text{ m}$"},{"key":"D","text_hi":"$25\\text{ m}$","text_en":"$25\\text{ m}$"}]$json$::jsonb, 'B',
    'विकर्ण $= \sqrt{l^2 + b^2 + h^2}$ निकालें।', 'Compute space diagonal $\sqrt{l^2 + b^2 + h^2}$.',
    '$d = \sqrt{10^2 + 10^2 + 5^2} = \sqrt{225} = 15\text{ m}$।', '$d = \sqrt{100 + 100 + 25} = 15\text{ m}$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000028-0013-4000-8000-000000000013', 'bseb-9-math', 'bseb-9-math-ch13', 'चंद्रमा व पृथ्वी आयतन अनुपात', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2024',
    'यदि चंद्रमा का व्यास पृथ्वी के व्यास का लगभग $\frac{1}{4}$ है, तो चंद्रमा का आयतन पृथ्वी के आयतन की कौन-सी भिन्न है?',
    'If the diameter of the Moon is approximately $\frac{1}{4}$ that of the Earth, what fraction of Earth’s volume is the Moon’s volume?',
    $json$[{"key":"A","text_hi":"$\\frac{1}{4}$","text_en":"$\\frac{1}{4}$"},{"key":"B","text_hi":"$\\frac{1}{16}$","text_en":"$\\frac{1}{16}$"},{"key":"C","text_hi":"$\\frac{1}{64}$","text_en":"$\\frac{1}{64}$"},{"key":"D","text_hi":"$\\frac{1}{32}$","text_en":"$\\frac{1}{32}$"}]$json$::jsonb, 'C',
    'आयतन त्रिज्या के घन ($r^3$) के समानुपाती होता है।', 'Volume scales as the cube of radius: $(1/4)^3$.',
    '$\left(\frac{1}{4}\right)^3 = \frac{1}{64}$ (Ex 13.8 Q4)।', '$(1/4)^3 = 1/64$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000028-0013-4000-8000-000000000014', 'bseb-9-math', 'bseb-9-math-ch13', 'गोले के चारों ओर बेलन अनुपात', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2025',
    'त्रिज्या $r$ वाले एक गोले को ठीक-ठीक घेरने वाले लंबवृत्तीय बेलन के वक्र पृष्ठीय क्षेत्रफल और गोले के पृष्ठीय क्षेत्रफल का अनुपात होगा:',
    'A right circular cylinder just encloses a sphere of radius $r$. The ratio of the cylinder’s CSA to the sphere’s surface area is:',
    $json$[{"key":"A","text_hi":"$2 : 1$","text_en":"$2 : 1$"},{"key":"B","text_hi":"$1 : 2$","text_en":"$1 : 2$"},{"key":"C","text_hi":"$3 : 2$","text_en":"$3 : 2$"},{"key":"D","text_hi":"$1 : 1$","text_en":"$1 : 1$"}]$json$::jsonb, 'D',
    'बेलन की ऊँचाई $h = 2r$; अतः $\text{CSA} = 2\pi r(2r) = 4\pi r^2$।', 'Cylinder height $h = 2r \implies \text{CSA} = 2\pi r(2r) = 4\pi r^2$.',
    'दोनों का क्षेत्रफल $4\pi r^2$ बराबर है $\implies$ अनुपात $1 : 1$ (Ex 13.4 Q9)।', 'Both equal $4\pi r^2$, so the ratio is $1 : 1$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000028-0013-4000-8000-000000000015', 'bseb-9-math', 'bseb-9-math-ch13', 'Exam Pool: 27 गोलों को पिघलाकर बड़ा गोला', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2024',
    'त्रिज्या $r$ वाले लोहे के $27$ ठोस गोलों को पिघलाकर त्रिज्या $R$ वाला एक बड़ा गोला बनाया जाता है। नए गोले की त्रिज्या $R$ तथा पृष्ठीय क्षेत्रफल अनुपात $S : S''$ क्रमशः होंगे:',
    '$27$ solid iron spheres of radius $r$ are melted to form one sphere of radius $R$. Find $R$ and the surface area ratio $S : S''$:',
    $json$[{"key":"A","text_hi":"$R = 3r$ तथा $1 : 9$","text_en":"$R = 3r$ and $1 : 9$"},{"key":"B","text_hi":"$R = 3r$ तथा $1 : 3$","text_en":"$R = 3r$ and $1 : 3$"},{"key":"C","text_hi":"$R = 9r$ तथा $1 : 27$","text_en":"$R = 9r$ and $1 : 27$"},{"key":"D","text_hi":"$R = 3r$ तथा $1 : 27$","text_en":"$R = 3r$ and $1 : 27$"}]$json$::jsonb, 'A',
    '$R^3 = 27r^3 \implies R = 3r$, और $S : S'' = r^2 : R^2$।', '$R = \sqrt[3]{27}r = 3r$ and $S : S'' = r^2 : (3r)^2$.',
    '$R = 3r$ और $S : S'' = 1 : 9$ (Ex 13.8 Q9)।', '$R = 3r$ and $S : S'' = 1 : 9$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000028-0013-4000-8000-000000000016', 'bseb-9-math', 'bseb-9-math-ch13', 'Exam Pool: दो बेलनों के आयतन का अनुपात', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2023',
    'दो बेलनों की त्रिज्याओं का अनुपात $2 : 3$ और ऊँचाइयों का अनुपात $5 : 3$ है। उनके आयतनों का अनुपात होगा:',
    'Two cylinders have radii in the ratio $2 : 3$ and heights in the ratio $5 : 3$. The ratio of their volumes is:',
    $json$[{"key":"A","text_hi":"$10 : 9$","text_en":"$10 : 9$"},{"key":"B","text_hi":"$20 : 27$","text_en":"$20 : 27$"},{"key":"C","text_hi":"$4 : 9$","text_en":"$4 : 9$"},{"key":"D","text_hi":"$27 : 20$","text_en":"$27 : 20$"}]$json$::jsonb, 'B',
    '$\frac{V_1}{V_2} = \left(\frac{r_1}{r_2}\right)^2 \times \frac{h_1}{h_2}$ निकालें।', 'Compute $(2/3)^2 \times (5/3)$.',
    '$\frac{4}{9} \times \frac{5}{3} = \frac{20}{27} \implies 20 : 27$।', '$(4/9) \times (5/3) = 20 : 27$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000028-0013-4000-8000-000000000017', 'bseb-9-math', 'bseb-9-math-ch13', 'Exam Pool: बेलन की त्रिज्या आधी और ऊँचाई दुगुनी', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2022',
    'यदि किसी बेलन की त्रिज्या आधी ($r/2$) और ऊँचाई दुगुनी ($2h$) कर दी जाए, तो उसका नया आयतन मूल आयतन का कितना होगा?',
    'If a cylinder’s radius is halved ($r/2$) and height is doubled ($2h$), its new volume compared to the original is:',
    $json$[{"key":"A","text_hi":"समान (अपरिवर्तित)","text_en":"Unchanged (same)"},{"key":"B","text_hi":"दुगुना","text_en":"Doubled"},{"key":"C","text_hi":"आधा ($\\frac{1}{2}$)","text_en":"Halved ($\\frac{1}{2}$)"},{"key":"D","text_hi":"एक-चौथाई ($\\frac{1}{4}$)","text_en":"One-fourth ($\\frac{1}{4}$)"}]$json$::jsonb, 'C',
    '$V'' = \pi (r/2)^2 (2h) = \frac{2}{4}\pi r^2 h$।', 'Evaluate $\pi (r/2)^2 (2h)$.',
    '$V'' = \frac{1}{2}\pi r^2 h = \frac{1}{2}V$ (आधा)।', '$V'' = \frac{1}{2}V$ (halved).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000028-0013-4000-8000-000000000018', 'bseb-9-math', 'bseb-9-math-ch13', 'Exam Pool: Ex 13.7 Q7–Q8 समकोण त्रिभुज घूर्णन अनुपात', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2025',
    'भुजाओं $5\text{ cm}, 12\text{ cm}, 13\text{ cm}$ वाले समकोण त्रिभुज को पहले $12\text{ cm}$ भुजा के परितः और फिर $5\text{ cm}$ भुजा के परितः घुमाने पर बने दोनों शंकुओं के आयतनों का अनुपात होगा:',
    'A right triangle ($5, 12, 13\text{ cm}$) is revolved first about its $12\text{ cm}$ side and then about its $5\text{ cm}$ side. The ratio of the two cone volumes is:',
    $json$[{"key":"A","text_hi":"$12 : 5$","text_en":"$12 : 5$"},{"key":"B","text_hi":"$25 : 144$","text_en":"$25 : 144$"},{"key":"C","text_hi":"$5 : 13$","text_en":"$5 : 13$"},{"key":"D","text_hi":"$5 : 12$","text_en":"$5 : 12$"}]$json$::jsonb, 'D',
    '$V_1 = \frac{1}{3}\pi(5^2)(12) = 100\pi$ तथा $V_2 = \frac{1}{3}\pi(12^2)(5) = 240\pi$।', 'Compare $V_1 = 100\pi$ and $V_2 = 240\pi$.',
    '$\frac{100\pi}{240\pi} = \frac{5}{12} \implies 5 : 12$।', '$100\pi : 240\pi = 5 : 12$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000028-0013-4000-8000-000000000019', 'bseb-9-math', 'bseb-9-math-ch13', 'लघु उत्तरीय (2 अंक): 10 जोकर टोपियाँ (Ex 13.3 Q7)', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2024',
    'एक जोकर की टोपी एक शंकु के आकार की है जिसके आधार की त्रिज्या $7\text{ cm}$ और ऊँचाई $24\text{ cm}$ है। इसी प्रकार की $10$ टोपियाँ बनाने के लिए आवश्यक गत्ते का कुल क्षेत्रफल ज्ञात कीजिए (Ex 13.3 Q7)।',
    'A joker’s cap is in the form of a right circular cone of base radius $7\text{ cm}$ and height $24\text{ cm}$. Find the area of sheet required to make $10$ such caps (Ex 13.3 Q7).',
    NULL, NULL,
    'पहले तिर्यक ऊँचाई $l = \sqrt{r^2 + h^2}$ निकालें, फिर $10 \times \pi r l$ ज्ञात करें।', 'Compute slant height $l = \sqrt{r^2 + h^2}$, then multiply CSA by $10$.',
    NULL, NULL,
    '1. **तिर्यक ऊँचाई $l$:** $r = 7\text{ cm}$, $h = 24\text{ cm}$।
   $$l = \sqrt{r^2 + h^2} = \sqrt{7^2 + 24^2} = \sqrt{49 + 576} = \sqrt{625} = 25\text{ cm}$$
2. **$10$ टोपियों का आवश्यक गत्ता ($10 \times \text{CSA}$):**
   1 टोपी का वक्र पृष्ठ: $$\text{CSA}_1 = \pi r l = \frac{22}{7} \times 7 \times 25 = 550\text{ cm}^2$$
   10 टोपियों का कुल गत्ता: $$\text{Total Area} = 10 \times 550 = \mathbf{5500\text{ cm}^2}$$', '1. **Slant height:** $l = \sqrt{7^2 + 24^2} = \sqrt{625} = 25\text{ cm}$.
2. **Sheet for $10$ caps:** CSA of $1$ cap $= \frac{22}{7} \times 7 \times 25 = 550\text{ cm}^2 \implies 10$ caps $= \mathbf{5500\text{ cm}^2}$.',
    $json$[{"cue_hi":"l = √(7² + 24²) = 25 cm","cue_en":"l = √(7² + 24²) = 25 cm"},{"cue_hi":"1 टोपी = 550 cm² ⇒ 10 टोपियाँ = 5500 cm²","cue_en":"1 cap = 550 cm² ⇒ 10 caps = 5500 cm²"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"l = √(7² + 24²) = 25 cm निकालना","criterion_en":"Computing slant height l = 25 cm"},{"step_no":2,"marks":1,"criterion_hi":"CSA = 550 cm² निकालकर 10 टोपियों का क्षेत्रफल 5500 cm² प्राप्त करना","criterion_en":"Finding 1 cap CSA = 550 cm² and total for 10 caps = 5500 cm²"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000028-0013-4000-8000-000000000020', 'bseb-9-math', 'bseb-9-math-ch13', 'दीर्घ उत्तरीय (5 अंक): शंक्वाकार तंबू का कैनवास व लागत (Ex 13.3 Q4)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2025',
    'शंकु के आकार का एक तंबू $10\text{ m}$ ऊँचा है और उसके आधार की त्रिज्या $24\text{ m}$ है। ज्ञात कीजिए: (i) तंबू की तिर्यक ऊँचाई, (ii) तंबू में लगे कैनवास की लागत, यदि $1\text{ m}^2$ कैनवास की लागत Rs. $70$ है (Ex 13.3 Q4)।',
    'A conical tent is $10\text{ m}$ high and the radius of its base is $24\text{ m}$. Find: (i) slant height of the tent, (ii) cost of the canvas required to make the tent, if the cost of $1\text{ m}^2$ canvas is Rs. $70$ (Ex 13.3 Q4).',
    NULL, NULL,
    'पहले $l = \sqrt{r^2 + h^2} = 26\text{ m}$ निकालें, फिर कैनवास क्षेत्रफल $\pi r l$ को $70$ से गुणा करें ($7$ से $70$ कट जाएगा!)।', 'Find $l = \sqrt{24^2 + 10^2} = 26\text{ m}$, then multiply $\pi r l$ by $70$ (cancelling $7$ cleanly).',
    NULL, NULL,
    '1. **दिया है:** शंक्वाकार तंबू की ऊँचाई $h = 10\text{ m}$ तथा आधार की त्रिज्या $r = 24\text{ m}$।
2. **(i) तिर्यक ऊँचाई $l$:**
   $$l = \sqrt{r^2 + h^2} = \sqrt{24^2 + 10^2} = \sqrt{576 + 100} = \sqrt{676} = \mathbf{26\text{ m}}$$
3. **(ii) आवश्यक कैनवास का क्षेत्रफल (वक्र पृष्ठ):**
   $$\text{CSA} = \pi r l = \frac{22}{7} \times 24 \times 26 = \frac{13728}{7}\text{ m}^2$$
4. **कुल लागत (Rs. $70$ प्रति $\text{m}^2$ की दर से):**
   $$\text{Total Cost} = \frac{13728}{7} \times 70 = 13728 \times 10 = \mathbf{\text{Rs. } 1,37,280}$$', '1. **Given:** Height $h = 10\text{ m}$, base radius $r = 24\text{ m}$.
2. **(i) Slant Height:** $l = \sqrt{24^2 + 10^2} = \sqrt{676} = \mathbf{26\text{ m}}$.
3. **(ii) Canvas Area:** $\text{CSA} = \pi r l = \frac{22}{7} \times 24 \times 26 = \frac{13728}{7}\text{ m}^2$.
4. **Total Cost:** $\frac{13728}{7} \times 70 = \mathbf{\text{Rs. } 1,37,280}$.',
    $json$[{"cue_hi":"l = √(24² + 10²) = √676 = 26 m","cue_en":"l = √(576 + 100) = 26 m"},{"cue_hi":"कैनवास = πrl = (22/7) × 24 × 26 m² (दशमलव में न काटें!)","cue_en":"Keep CSA as (22/7) × 24 × 26 m²"},{"cue_hi":"लागत = (13728/7) × 70 = Rs. 1,37,280","cue_en":"Cost = (13728/7) × 70 = Rs. 1,37,280"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"दिया गया डेटा (r = 24 m, h = 10 m) व स्वच्छ शंकु चित्र","criterion_en":"Stating given r, h and sketching a neat cone diagram"},{"step_no":2,"marks":1.5,"criterion_hi":"तिर्यक ऊँचाई l = 26 m सटीक मात्रक सहित निकालना","criterion_en":"Calculating exact slant height l = 26 m"},{"step_no":3,"marks":1.5,"criterion_hi":"वक्र पृष्ठ πrl = 13728/7 m² प्राप्त करना","criterion_en":"Computing canvas CSA = 13728/7 m²"},{"step_no":4,"marks":1,"criterion_hi":"दर Rs. 70/m² से कुल लागत Rs. 1,37,280 निकालना","criterion_en":"Obtaining total canvas cost Rs. 1,37,280 accurately"}]$json$::jsonb,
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
-- CHAPTER 14: BSEB-9-MATH-CH14 — Statistics
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-9-math-ch14',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: सांख्यिकी (कक्षा 9 — सारणी, आलेख, माध्य-माध्यक-बहुलक!)",
  "title_en": "30-Second Mindmap: Statistics (Class 9 — Tables, Graphs, Mean-Median-Mode!)",
  "read_time_seconds": 30,
  "central_node": {
    "id": "m9-14-root",
    "label_hi": "सांख्यिकी (अध्याय 14)",
    "label_en": "Statistics (Ch 14)",
    "subtitle_hi": "आँकड़े → बारंबारता सारणी → आलेख → माध्य, माध्यक व बहुलक!",
    "subtitle_en": "Data → Frequency Table → Graphs → Mean, Median & Mode!"
  },
  "branches": [
    {
      "id": "m9-14-b1",
      "label_hi": "1. आँकड़े, परिसर व वर्ग-चिह्न",
      "label_en": "1. Data, Range & Class Mark",
      "color": "#1E3A8A",
      "formula_latex": "\\text{Range} = \\text{Max} - \\text{Min}, \\qquad x_i = \\frac{L + U}{2}",
      "children": [
        {
          "id": "m9-14-b1a",
          "label_hi": "परिसर = अधिकतम मान − न्यूनतम मान | वर्ग-चिह्न = (निम्न + उच्च)/2",
          "label_en": "Range = Max − Min | Class Mark = (Lower + Upper) / 2"
        },
        {
          "id": "m9-14-b1b",
          "label_hi": "अपवर्जी वर्ग (10–20, 20–30) में उच्च सीमा 20 अगले वर्ग में गिनी जाती है!",
          "label_en": "In exclusive classes (10–20, 20–30), upper limit 20 belongs to next class!"
        }
      ]
    },
    {
      "id": "m9-14-b2",
      "label_hi": "2. तीन प्रमुख आलेख (Ex 14.3)",
      "label_en": "2. Three Core Graphs (Ex 14.3)",
      "color": "#047857",
      "formula_latex": "f_{\\text{adj}} = \\frac{\\text{min width}}{\\text{class width}} \\times f",
      "children": [
        {
          "id": "m9-14-b2a",
          "label_hi": "दंड आलेख (असतत, अंतराल सहित) बनाम आयतचित्र (सतत, सटे हुए आयत)",
          "label_en": "Bar graph (discrete, gaps) vs Histogram (continuous, touching bars)"
        },
        {
          "id": "m9-14-b2b",
          "label_hi": "बारंबारता बहुभुज: वर्ग-चिह्नों को रेखाखंडों से जोड़कर दोनों सिरों पर x-अक्ष से बंद करें",
          "label_en": "Frequency polygon: join class-mark midpoints and close at x-axis on both ends"
        }
      ]
    },
    {
      "id": "m9-14-b3",
      "label_hi": "3. माध्य (Mean — औसत)",
      "label_en": "3. Mean (Average)",
      "color": "#B45309",
      "formula_latex": "\\bar{x} = \\frac{\\sum x_i}{n}, \\qquad \\bar{x} = \\frac{\\sum f_i x_i}{\\sum f_i}",
      "children": [
        {
          "id": "m9-14-b3a",
          "label_hi": "सभी प्रेक्षणों का योग ÷ कुल प्रेक्षणों की संख्या",
          "label_en": "Sum of all observations divided by total count n"
        },
        {
          "id": "m9-14-b3b",
          "label_hi": "हर प्रेक्षण में k जोड़ें ⇒ नया माध्य भी k बढ़ जाता है!",
          "label_en": "Adding k to every observation increases the mean by k!"
        }
      ]
    },
    {
      "id": "m9-14-b4",
      "label_hi": "4. माध्यक (Median) व बहुलक (Mode)",
      "label_en": "4. Median & Mode",
      "color": "#7C3AED",
      "formula_latex": "n\\text{ odd} \\to \\left(\\frac{n+1}{2}\\right)\\text{th}; \\quad n\\text{ even} \\to \\frac{x_{n/2} + x_{n/2+1}}{2}",
      "children": [
        {
          "id": "m9-14-b4a",
          "label_hi": "माध्यक के लिए पहले आरोही (बढ़ते) क्रम में सजाना 100% अनिवार्य है!",
          "label_en": "Sorting in ascending order FIRST is 100% mandatory for Median!"
        },
        {
          "id": "m9-14-b4b",
          "label_hi": "बहुलक (Mode) = सबसे अधिक बार आने वाला प्रेक्षण (अधिकतम बारंबारता)",
          "label_en": "Mode = Observation occurring most frequently (highest frequency)"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "math9-14-sec1-tables",
    "order": 1,
    "heading_hi": "1. आँकड़ों का संग्रह, परिसर, वर्ग-चिह्न और बारंबारता सारणी",
    "heading_en": "1. Data Collection, Range, Class Mark & Frequency Distribution Tables",
    "analogy_hi": "मान लीजिए आपके गाँव में **क्रिकेट टूर्नामेंट** हुआ और 30 बच्चों की उम्र या स्कूल में कक्षा 9 के 30 विद्यार्थियों के गणित के अंक रजिस्टर में लिखे हैं। यदि आपने स्वयं बच्चों से पूछकर अंक लिखे, तो वे **प्राथमिक आँकड़े (Primary Data)** हैं; और यदि प्रधानाध्यापक के पुराने रजिस्टर से उतारे, तो **गौण आँकड़े (Secondary Data)**! सबसे बड़े और सबसे छोटे अंक का अंतर **परिसर (Range)** है, और 5–5 या 10–10 के समूहों में गिनती (मिलान चिह्न / Tally Marks) जमाने पर **वर्गीकृत बारंबारता सारणी** बनती है!",
    "analogy_en": "When you personally survey your classmates’ heights or cricket runs, you collect **Primary Data**; copying records from the school register gives **Secondary Data**. Subtracting minimum from maximum gives the **Range**, and grouping scores into neat intervals with tally marks creates a **Grouped Frequency Distribution Table**!",
    "visual_diagram": {
      "type": "FORMULA_CARD",
      "title_hi": "सांख्यिकी (कक्षा 9) के 4 आधारभूत सूत्र",
      "title_en": "4 Core Formulas of Class 9 Statistics",
      "formulas": [
        {
          "latex": "\\text{Range} = \\text{Maximum Value} - \\text{Minimum Value}",
          "meaning_hi": "आँकड़ों का परिसर (फैलाव)",
          "meaning_en": "Range (spread) of ungrouped data",
          "example_hi": "अंक 25 से 95 के बीच ⇒ परिसर = 95 − 25 = 70",
          "example_en": "Marks from 25 to 95 ⇒ Range = 95 − 25 = 70"
        },
        {
          "latex": "\\text{Class Mark } (x_i) = \\frac{\\text{Lower Limit} + \\text{Upper Limit}}{2}",
          "meaning_hi": "वर्ग अंतराल का मध्य-बिंदु (वर्ग-चिह्न)",
          "meaning_en": "Class Mark (midpoint of a class interval)",
          "example_hi": "वर्ग 10–20 का वर्ग-चिह्न = (10 + 20)/2 = 15",
          "example_en": "Class mark of 10–20 = (10 + 20)/2 = 15"
        },
        {
          "latex": "\\bar{x} = \\frac{\\sum_{i=1}^{n} x_i}{n}, \\qquad \\bar{x} = \\frac{\\sum f_i x_i}{\\sum f_i}",
          "meaning_hi": "अवर्गीकृत तथा बारंबारता सारणी के आँकड़ों का माध्य (Mean)",
          "meaning_en": "Mean for raw data and ungrouped frequency tables",
          "example_hi": "Ex 14.4 Q5: 60 कर्मचारियों का माध्य वेतन = 3,05,000 / 60 = Rs. 5083.33",
          "example_en": "Ex 14.4 Q5: Mean salary of 60 workers = Rs. 5083.33"
        },
        {
          "latex": "\\text{Adjusted Frequency} = \\frac{\\text{Minimum Class Width}}{\\text{Class Width}} \\times f",
          "meaning_hi": "असमान वर्ग चौड़ाई वाले आयतचित्र के लिए आयत की समायोजित ऊँचाई",
          "meaning_en": "Adjusted rectangle height for histograms with unequal class widths",
          "example_hi": "न्यूनतम चौड़ाई 10, वर्ग 50–70 (चौड़ाई 20), f = 8 ⇒ ऊँचाई = (10/20)×8 = 4",
          "example_en": "Min width 10, class 50–70 (width 20), f = 8 ⇒ height = (10/20)×8 = 4"
        }
      ]
    },
    "concept_md_hi": "### अपवर्जी (Exclusive) बनाम समावेशी (Inclusive) वर्ग अंतराल\n- **अपवर्जी (सतत) वर्ग:** जैसे $0$–$10$, $10$–$20$, $20$–$30$। इसमें उच्च सीमा (जैसे $10$) पहले वर्ग में **नहीं**, बल्कि अगले वर्ग ($10$–$20$) में गिनी जाती है! वर्ग-माप $h = 20 - 10 = 10$।\n- **समावेशी (असतत) वर्ग:** जैसे $118$–$126$, $127$–$135$ (Ex 14.3 Q4 पत्तियों की लंबाई)। आयतचित्र बनाने से पहले निचली सीमा से $0.5$ घटाकर और ऊपरी सीमा में $0.5$ जोड़कर इन्हें सतत ($117.5$–$126.5$, $126.5$–$135.5$) बनाना अनिवार्य है!\n- **वर्ग-चिह्न से वर्ग अंतराल निकालना (टॉपर OMR):** यदि वर्ग-चिह्न $m$ और वर्ग-माप $h$ दिया हो, तो वर्ग अंतराल $= \\left(m - \\frac{h}{2}\\right)$ से $\\left(m + \\frac{h}{2}\\right)$!",
    "concept_md_en": "### Exclusive vs Inclusive Class Intervals\n- **Exclusive (Continuous):** $0$–$10, 10$–$20, 20$–$30$; upper limit $10$ goes into $10$–$20$.\n- **Inclusive (Discontinuous, Ex 14.3 Q4):** $118$–$126, 127$–$135$; convert to continuous $117.5$–$126.5, 126.5$–$135.5$ before drawing a histogram!\n- **Class Interval from Class Mark $m$ and Width $h$:** $\\left[m - \\frac{h}{2},\\; m + \\frac{h}{2}\\right]$.",
    "exam_tip_hi": "OMR में अक्सर पूछा जाता है: \"यदि किसी वर्ग का वर्ग-चिह्न $25$ और वर्ग-माप $10$ है, तो वर्ग अंतराल क्या होगा?\" — तुरंत $25 - 5 = 20$ और $25 + 5 = 30 \\implies \\mathbf{20\\text{–}30}$ लिखें!",
    "exam_tip_en": "Frequent OMR: Class mark $25$ and width $10 \\implies 25 \\pm 5 \\implies \\mathbf{20\\text{–}30}$!",
    "glossary_terms": [
      {
        "term_hi": "परिसर (Range)",
        "term_en": "Range",
        "pronunciation_hi": "प-रि-सर",
        "definition_hi": "आँकड़ों के अधिकतम मान और न्यूनतम मान का अंतर ($\\text{Max} - \\text{Min}$)।",
        "definition_en": "Difference between the highest and lowest observations in a dataset."
      },
      {
        "term_hi": "वर्ग-चिह्न (Class Mark)",
        "term_en": "Class Mark",
        "pronunciation_hi": "वर्-ग चिह्-न",
        "definition_hi": "किसी वर्ग अंतराल की निचली और ऊपरी सीमाओं का औसत: $\\frac{\\text{Lower} + \\text{Upper}}{2}$।",
        "definition_en": "Midpoint of a class interval: average of its lower and upper limits."
      }
    ],
    "quick_check": {
      "q_hi": "यदि किसी वर्ग अंतराल का वर्ग-चिह्न $15$ और वर्ग-माप $10$ है, तो वह वर्ग अंतराल क्या होगा?",
      "q_en": "If a class interval has class mark $15$ and class width $10$, find the class interval.",
      "answer_hi": "$15 - \\frac{10}{2} = 10$ से $15 + \\frac{10}{2} = 20 \\implies \\mathbf{10\\text{–}20}$।",
      "answer_en": "$15 - 5 = 10$ to $15 + 5 = 20 \\implies \\mathbf{10\\text{–}20}$."
    }
  },
  {
    "id": "math9-14-sec2-graphs",
    "order": 2,
    "heading_hi": "2. आलेखीय निरूपण — दंड आलेख, आयतचित्र और बारंबारता बहुभुज",
    "heading_en": "2. Graphical Representation — Bar Graph, Histogram & Frequency Polygon",
    "analogy_hi": "जब टीवी पर **भारत बनाम ऑस्ट्रेलिया क्रिकेट मैच** के ओवर-दर-ओवर रन दिखाए जाते हैं, तो अलग-अलग टीमों या खिलाड़ियों के रनों की तुलना के लिए **दंड आलेख (Bar Graph)** (दंडों के बीच बराबर खाली जगह!) और लगातार वर्ग-अंतरालों के लिए **आयतचित्र (Histogram)** (सटे हुए आयत, बीच में शून्य खाली जगह!) का प्रयोग होता है। आयतों के ऊपरी मध्य-बिंदुओं को सीधी रेखाओं से जोड़ते ही **बारंबारता बहुभुज (Frequency Polygon)** बन जाता है!",
    "analogy_en": "Cricket broadcasts use **Bar Graphs** (equal gaps between bars) for discrete categories and **Histograms** (touching rectangles, zero gaps) for continuous intervals! Connecting the top midpoints of every histogram bar and closing both ends on the x-axis creates a **Frequency Polygon**!",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "सतत आयतचित्र (Histogram) एवं उस पर बना बारंबारता बहुभुज (Frequency Polygon)",
      "title_en": "Continuous Histogram Overlaid with Its Frequency Polygon",
      "caption_hi": "आयतचित्र के आयत सटे हुए होते हैं; प्रत्येक आयत के ऊपरी मध्य-बिंदु (वर्ग-चिह्न) को जोड़कर दोनों ओर x-अक्ष पर बंद करने से बारंबारता बहुभुज बनता है।",
      "caption_en": "Histogram rectangles touch with zero gaps; joining top midpoints (class marks) and closing at the x-axis forms the frequency polygon.",
      "viewBox": "0 0 640 270",
      "elements": [
        {
          "kind": "line",
          "x1": 80,
          "y1": 220,
          "x2": 580,
          "y2": 220,
          "stroke": "#1E293B",
          "strokeWidth": 2.5
        },
        {
          "kind": "line",
          "x1": 80,
          "y1": 35,
          "x2": 80,
          "y2": 220,
          "stroke": "#1E293B",
          "strokeWidth": 2.5
        },
        {
          "kind": "rect",
          "x": 150,
          "y": 150,
          "width": 80,
          "height": 70,
          "fill": "#DBEAFE",
          "stroke": "#1E3A8A",
          "strokeWidth": 2
        },
        {
          "kind": "rect",
          "x": 230,
          "y": 95,
          "width": 80,
          "height": 125,
          "fill": "#BFDBFE",
          "stroke": "#1E3A8A",
          "strokeWidth": 2
        },
        {
          "kind": "rect",
          "x": 310,
          "y": 65,
          "width": 80,
          "height": 155,
          "fill": "#93C5FD",
          "stroke": "#1E3A8A",
          "strokeWidth": 2
        },
        {
          "kind": "rect",
          "x": 390,
          "y": 125,
          "width": 80,
          "height": 95,
          "fill": "#DBEAFE",
          "stroke": "#1E3A8A",
          "strokeWidth": 2
        },
        {
          "kind": "line",
          "x1": 110,
          "y1": 220,
          "x2": 190,
          "y2": 150,
          "stroke": "#DC2626",
          "strokeWidth": 2.8
        },
        {
          "kind": "line",
          "x1": 190,
          "y1": 150,
          "x2": 270,
          "y2": 95,
          "stroke": "#DC2626",
          "strokeWidth": 2.8
        },
        {
          "kind": "line",
          "x1": 270,
          "y1": 95,
          "x2": 350,
          "y2": 65,
          "stroke": "#DC2626",
          "strokeWidth": 2.8
        },
        {
          "kind": "line",
          "x1": 350,
          "y1": 65,
          "x2": 430,
          "y2": 125,
          "stroke": "#DC2626",
          "strokeWidth": 2.8
        },
        {
          "kind": "line",
          "x1": 430,
          "y1": 125,
          "x2": 510,
          "y2": 220,
          "stroke": "#DC2626",
          "strokeWidth": 2.8
        },
        {
          "kind": "circle",
          "cx": 110,
          "cy": 220,
          "r": 4,
          "fill": "#DC2626"
        },
        {
          "kind": "circle",
          "cx": 190,
          "cy": 150,
          "r": 4.5,
          "fill": "#DC2626"
        },
        {
          "kind": "circle",
          "cx": 270,
          "cy": 95,
          "r": 4.5,
          "fill": "#DC2626"
        },
        {
          "kind": "circle",
          "cx": 350,
          "cy": 65,
          "r": 4.5,
          "fill": "#DC2626"
        },
        {
          "kind": "circle",
          "cx": 430,
          "cy": 125,
          "r": 4.5,
          "fill": "#DC2626"
        },
        {
          "kind": "circle",
          "cx": 510,
          "cy": 220,
          "r": 4,
          "fill": "#DC2626"
        },
        {
          "kind": "label",
          "x": 150,
          "y": 238,
          "text_hi": "10",
          "text_en": "10",
          "fill": "#334155",
          "fontSize": 12,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 230,
          "y": 238,
          "text_hi": "20",
          "text_en": "20",
          "fill": "#334155",
          "fontSize": 12,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 310,
          "y": 238,
          "text_hi": "30",
          "text_en": "30",
          "fill": "#334155",
          "fontSize": 12,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 390,
          "y": 238,
          "text_hi": "40",
          "text_en": "40",
          "fill": "#334155",
          "fontSize": 12,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 470,
          "y": 238,
          "text_hi": "50",
          "text_en": "50",
          "fill": "#334155",
          "fontSize": 12,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 330,
          "y": 258,
          "text_hi": "वर्ग अंतराल (x-अक्ष)",
          "text_en": "Class Intervals (x-axis)",
          "fill": "#1E3A8A",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 72,
          "y": 50,
          "text_hi": "f (बारंबारता)",
          "text_en": "Frequency (f)",
          "fill": "#1E3A8A",
          "fontSize": 11,
          "anchor": "end",
          "bold": true
        },
        {
          "kind": "label",
          "x": 485,
          "y": 78,
          "text_hi": "लाल रेखा = बारंबारता बहुभुज",
          "text_en": "Red line = Frequency Polygon",
          "fill": "#DC2626",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        }
      ]
    },
    "concept_md_hi": "### आयतचित्र के 2 अति-महत्त्वपूर्ण नियम (Ex 14.3 Q8 व Q9)\n1. **किंक चिह्न (Kink / निकुंच):** जब पहला वर्ग $0$ से शुरू न होकर (जैसे $117.5$ या $300$ से) शुरू हो, तो $x$-अक्ष पर मूल बिंदु $0$ के बाद एक ज़िग-ज़ैग **किंक** बनाया जाता है ताकि अक्ष टूटा हुआ दिखे।\n2. **असमान वर्ग-चौड़ाई (Ex 14.3 Q8 व Q9):** आयतचित्र में प्रत्येक आयत का **क्षेत्रफल** बारंबारता के समानुपाती होता है। इसलिए जब वर्ग चौड़ाइयाँ अलग हों (जैसे $1$–$2$, $2$–$3$, $3$–$5$, $5$–$7$, $7$–$10$), तो सीधी बारंबारता नहीं बल्कि **समायोजित बारंबारता (आयत की लंबाई)** $= \\frac{\\text{min width}}{\\text{class width}} \\times f$ निकालकर खींची जाती है!\n3. **बारंबारता बहुभुज का क्षेत्रफल:** दोनों सिरों पर काल्पनिक वर्गों के मध्य-बिंदुओं से x-अक्ष पर बंद करने के कारण बारंबारता बहुभुज का कुल क्षेत्रफल आयतचित्र के कुल क्षेत्रफल के ठीक **बराबर** होता है!",
    "concept_md_en": "### 2 Vital Histogram Rules (Ex 14.3 Q8 & Q9)\n1. **Kink Mark:** Whenever the first class does not start at $0$, draw a kink on the x-axis.\n2. **Unequal Class Widths:** Because **area** (not just height) is proportional to frequency in a histogram, compute adjusted height $= \\frac{\\text{min width}}{\\text{class width}} \\times f$!\n3. **Equal Area Property:** Closing a frequency polygon at the x-axis using preceding and succeeding class marks ensures its area equals that of the histogram.",
    "exam_tip_hi": "OMR में अक्सर पूछा जाता है: \"आयतचित्र में प्रत्येक आयत का _______ बारंबारता के समानुपाती होता है\" — उत्तर सदा **क्षेत्रफल (Area)** है!",
    "exam_tip_en": "Classic OMR: In a histogram, the **area** of each rectangle is proportional to its class frequency!",
    "glossary_terms": [
      {
        "term_hi": "आयतचित्र (Histogram)",
        "term_en": "Histogram",
        "pronunciation_hi": "आ-यत-चि-त्र",
        "definition_hi": "सतत वर्गीकृत आँकड़ों को सटे हुए आयतों (शून्य अंतराल) द्वारा दर्शाने वाला आलेख।",
        "definition_en": "Graphical display of continuous grouped data using adjacent rectangles with no gaps."
      },
      {
        "term_hi": "बारंबारता बहुभुज",
        "term_en": "Frequency Polygon",
        "pronunciation_hi": "बा-रं-बा-र-ता ब-हु-भुज",
        "definition_hi": "वर्ग-चिह्नों के संगत बारंबारता बिंदुओं को रेखाखंडों से मिलाकर x-अक्ष पर बंद किया गया बहुभुज।",
        "definition_en": "Closed polygon joining (class mark, frequency) points anchored to the x-axis at both ends."
      }
    ],
    "quick_check": {
      "q_hi": "यदि किसी आयतचित्र में न्यूनतम वर्ग चौड़ाई $5$ है और वर्ग $30$–$50$ (चौड़ाई $20$) की बारंबारता $12$ है, तो आयत की समायोजित ऊँचाई कितनी होगी?",
      "q_en": "In a histogram with minimum width $5$, find the adjusted rectangle height for class $30$–$50$ (width $20$) having frequency $12$.",
      "answer_hi": "समायोजित ऊँचाई $= \\frac{5}{20} \\times 12 = \\mathbf{3}$।",
      "answer_en": "Adjusted height $= \\frac{5}{20} \\times 12 = \\mathbf{3}$."
    }
  },
  {
    "id": "math9-14-sec3-central-tendency",
    "order": 3,
    "heading_hi": "3. केंद्रीय प्रवृत्ति के माप — माध्य, माध्यक (विषम व सम n) और बहुलक",
    "heading_en": "3. Measures of Central Tendency — Mean, Median (Odd/Even n) & Mode",
    "analogy_hi": "मान लीजिए आपकी कक्षा के 7 दोस्तों के पास अलग-अलग रुपये हैं — सबके रुपये मिलाकर बराबर 7 हिस्सों में बाँटना **माध्य (Mean)** है; सबको कम से ज़्यादा के क्रम में लाइन में खड़ा कर ठीक बीच वाले दोस्त के रुपये देखना **माध्यक (Median)** है; और जो रकम सबसे अधिक दोस्तों के पास है वह **बहुलक (Mode)** है!",
    "analogy_en": "Pool everyone’s pocket money and split equally — that is the **Mean**! Line everyone up from lowest to highest and check the exact middle person — that is the **Median**! Spot the amount held by the most students — that is the **Mode**!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "माध्य (Mean), माध्यक (Median) और बहुलक (Mode) की पूर्ण तुलना (Ex 14.4)",
      "title_en": "Complete Comparison of Mean, Median & Mode (Ex 14.4)",
      "headers_hi": [
        "माप",
        "सटीक सूत्र / नियम",
        "उदाहरण: 2, 3, 4, 5, 0, 1, 3, 3, 4, 3 (Ex 14.4 Q1)"
      ],
      "headers_en": [
        "Measure",
        "Exact Formula / Rule",
        "Example: 2, 3, 4, 5, 0, 1, 3, 3, 4, 3 (Ex 14.4 Q1)"
      ],
      "rows": [
        {
          "cells_hi": [
            "माध्य (Mean)",
            "सभी प्रेक्षणों का योग / कुल संख्या (n)",
            "योग = 28, n = 10 ⇒ माध्य = 28/10 = 2.8"
          ],
          "cells_en": [
            "Mean",
            "Sum of observations / n",
            "Sum = 28, n = 10 ⇒ Mean = 28/10 = 2.8"
          ]
        },
        {
          "cells_hi": [
            "माध्यक (विषम n)",
            "आरोही क्रम में ((n + 1)/2)वाँ प्रेक्षण",
            "जैसे 5 मानों में (5+1)/2 = 3रा प्रेक्षण"
          ],
          "cells_en": [
            "Median (Odd n)",
            "((n + 1)/2)-th term after sorting",
            "E.g. for n = 5, 3rd sorted observation"
          ]
        },
        {
          "cells_hi": [
            "माध्यक (सम n)",
            "आरोही क्रम में (n/2)वें व (n/2 + 1)वें पद का औसत",
            "क्रम: 0,1,2,3,3,3,3,4,4,5 ⇒ (5वाँ+6ठा)/2 = (3+3)/2 = 3"
          ],
          "cells_en": [
            "Median (Even n)",
            "Average of (n/2)-th & (n/2 + 1)-th sorted terms",
            "Sorted: 0,1,2,3,3,3,3,4,4,5 ⇒ (3+3)/2 = 3"
          ]
        },
        {
          "cells_hi": [
            "बहुलक (Mode)",
            "अधिकतम बारंबारता (सबसे अधिक बार आने वाला) मान",
            "अंक 3 सबसे अधिक 4 बार आया ⇒ बहुलक = 3"
          ],
          "cells_en": [
            "Mode",
            "Most frequent observation",
            "3 occurs 4 times (highest) ⇒ Mode = 3"
          ]
        }
      ]
    },
    "concept_md_hi": "### Ex 14.4 Q3 (माध्यक से अज्ञात $x$ निकालना — हर वर्ष परीक्षा में!)\nआरोही क्रम में व्यवस्थित $10$ प्रेक्षण हैं: $29, 32, 48, 50, x, x+2, 72, 78, 84, 95$। यदि इनका माध्यक $63$ है, तो $x$ का मान ज्ञात करें।\n- यहाँ $n = 10$ (सम) $\\implies$ मध्य के दो पद $5$वाँ ($x$) और $6$ठा ($x + 2$) हैं।\n- माध्यक $= \\frac{x + (x + 2)}{2} = 63 \\implies \\frac{2x + 2}{2} = 63 \\implies x + 1 = 63 \\implies x = \\mathbf{62}$!\n\n### माध्य का त्वरित गुण (OMR शॉर्टकट)\n- यदि $n$ प्रेक्षणों का माध्य $\\bar{x}$ है और हर प्रेक्षण में $k$ जोड़ा जाए, तो नया माध्य $= \\bar{x} + k$; हर प्रेक्षण को $k$ से गुणा करें, तो नया माध्य $= k\\bar{x}$!\n- प्रथम $n$ प्राकृत संख्याओं का माध्य $= \\frac{n + 1}{2}$ (जैसे प्रथम $5$ प्राकृत संख्याओं का माध्य $= 3$)!",
    "concept_md_en": "### Ex 14.4 Q3 (Finding Unknown $x$ from Median)\nGiven $10$ sorted values $29, 32, 48, 50, x, x+2, 72, 78, 84, 95$ with median $63$:\n$$\\frac{x + (x + 2)}{2} = 63 \\implies x + 1 = 63 \\implies x = \\mathbf{62}$$\n- **Mean Shift Property:** Adding $k$ to every value shifts the mean to $\\bar{x} + k$; multiplying every value by $k$ scales the mean to $k\\bar{x}$.",
    "exam_tip_hi": "माध्यक (Median) के प्रश्न में 90% गलतियाँ **बिना आरोही क्रम में सजाए** बीच की संख्या उठा लेने से होती हैं — हमेशा पहले छोटे से बड़े क्रम में लिखें!",
    "exam_tip_en": "90% of median errors come from forgetting to sort first — ALWAYS arrange in ascending order before picking the middle term!",
    "glossary_terms": [
      {
        "term_hi": "माध्यक (Median)",
        "term_en": "Median",
        "pronunciation_hi": "माध्-यक",
        "definition_hi": "आरोही या अवरोही क्रम में सजे आँकड़ों का ठीक मध्य मान।",
        "definition_en": "The exact middle value of an ordered dataset."
      },
      {
        "term_hi": "बहुलक (Mode)",
        "term_en": "Mode",
        "pronunciation_hi": "ब-हु-लक",
        "definition_hi": "आँकड़ों में सबसे अधिक बार पुनरावृत्त होने वाला प्रेक्षण।",
        "definition_en": "The observation occurring with the highest frequency."
      }
    ],
    "quick_check": {
      "q_hi": "आँकड़ों $7, 3, 9, 5, 11$ का माध्यक (Median) क्या होगा?",
      "q_en": "Find the median of the data $7, 3, 9, 5, 11$.",
      "answer_hi": "आरोही क्रम: $3, 5, 7, 9, 11$ ($n = 5$) $\\implies$ तीसरा पद $= \\mathbf{7}$।",
      "answer_en": "Sorted: $3, 5, 7, 9, 11$ $\\implies$ 3rd term $= \\mathbf{7}$."
    }
  },
  {
    "id": "math9-14-sec4-workflow",
    "order": 4,
    "heading_hi": "4. माध्य, माध्यक और बहुलक निकालने की 4-चरण त्रुटि-मुक्त विधि",
    "heading_en": "4. 4-Step Error-Free Workflow for Mean, Median & Mode",
    "analogy_hi": "यदि एक ही प्रश्न में तीनों (माध्य, माध्यक और बहुलक — जैसे Ex 14.4 Q1 व Q2) पूछे जाएँ, तो पहले आँकड़ों को आरोही क्रम में सजा लें! इससे गिनती ($n$), बारंबारता (बहुलक) और मध्य पद (माध्यक) तीनों एक साथ क्रिस्टल-क्लियर दिख जाते हैं!",
    "analogy_en": "When a question asks for all three (Mean, Median, Mode — like Ex 14.4 Q1 & Q2), sort the data FIRST! Sorting immediately reveals count $n$, repeated values (Mode), and the middle position (Median)!",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "केंद्रीय प्रवृत्ति प्रश्न हल करने की 4-चरण स्मार्ट विधि",
      "title_en": "4-Step Smart Workflow for Central Tendency Problems",
      "direction": "TB",
      "steps": [
        {
          "id": "m14s1",
          "label_hi": "चरण 1: सभी प्रेक्षणों को आरोही क्रम में लिखकर कुल संख्या n गिनें",
          "label_en": "Step 1: Sort All Observations in Ascending Order & Count n",
          "detail_hi": "दोबारा गिनकर सुनिश्चित करें कि कोई अंक छूटा या दोहराया तो नहीं गया।",
          "detail_en": "Double-check count n so no value is dropped or duplicated.",
          "accent": "indigo"
        },
        {
          "id": "m14s2",
          "label_hi": "चरण 2: माध्य निकालें — सभी मानों को जोड़कर n से भाग दें",
          "label_en": "Step 2: Compute Mean = (Sum of Values) / n",
          "detail_hi": "सारणी होने पर fᵢ × xᵢ का स्तंभ बनाकर Σfᵢxᵢ / Σfᵢ निकालें (Ex 14.4 Q5)।",
          "detail_en": "For frequency tables, build fᵢxᵢ column and divide Σfᵢxᵢ by Σfᵢ.",
          "accent": "emerald"
        },
        {
          "id": "m14s3",
          "label_hi": "चरण 3: n विषम या सम जाँचकर माध्यक निकालें",
          "label_en": "Step 3: Check Odd vs Even n for Median",
          "detail_hi": "विषम n: ((n+1)/2)वाँ पद | सम n: (n/2)वें व (n/2 + 1)वें पद का औसत।",
          "detail_en": "Odd n: ((n+1)/2)-th term | Even n: average of (n/2)-th & (n/2+1)-th.",
          "accent": "amber"
        },
        {
          "id": "m14s4",
          "label_hi": "चरण 4: सर्वाधिक बार आने वाले मान को बहुलक (Mode) लिखें",
          "label_en": "Step 4: Identify Highest-Frequency Value as Mode",
          "detail_hi": "आरोही क्रम में समान अंक एक साथ दिखते हैं — तुरंत बहुलक पकड़ें!",
          "detail_en": "Identical values sit side-by-side once sorted — spot Mode instantly!",
          "accent": "slate"
        }
      ],
      "edges": [
        {
          "from": "m14s1",
          "to": "m14s2"
        },
        {
          "from": "m14s2",
          "to": "m14s3"
        },
        {
          "from": "m14s3",
          "to": "m14s4"
        }
      ]
    },
    "concept_md_hi": "### Ex 14.4 Q2 (15 छात्रों के गणित अंक — माध्य, माध्यक, बहुलक)\nअंक (आरोही क्रम में, $n = 15$): $39, 40, 40, 41, 42, 46, 48, \\mathbf{52}, 52, 52, 54, 60, 62, 96, 98$।\n- **माध्य:** $\\frac{822}{15} = \\mathbf{54.8}$।\n- **माध्यक ($n = 15$ विषम $\\implies 8$वाँ पद):** $\\mathbf{52}$।\n- **बहुलक ($52$ तीन बार आया):** $\\mathbf{52}$!",
    "concept_md_en": "### Ex 14.4 Q2 (15 Students’ Math Marks)\nSorted ($n = 15$): $39, 40, 40, 41, 42, 46, 48, 52, 52, 52, 54, 60, 62, 96, 98$.\n- **Mean** $= \\frac{822}{15} = 54.8$; **Median** ($8$th term) $= 52$; **Mode** $= 52$.",
    "exam_tip_hi": "बहुलक में संख्या की **पुनरावृत्ति गिनती (Frequency)** नहीं, बल्कि **वह प्रेक्षण मान** लिखें! (जैसे $52$ तीन बार आया है तो बहुलक $= 52$, न कि $3$!)",
    "exam_tip_en": "Mode is the **observation value** (52), NEVER its frequency count (3)!",
    "glossary_terms": [
      {
        "term_hi": "आरोही क्रम",
        "term_en": "Ascending Order",
        "pronunciation_hi": "आ-रो-ही क्र-म",
        "definition_hi": "संख्याओं को सबसे छोटे से सबसे बड़े के क्रम में सजाना (माध्यक हेतु अनिवार्य)।",
        "definition_en": "Arranging numbers from smallest to largest (mandatory before finding Median)."
      },
      {
        "term_hi": "प्रेक्षण (Observation)",
        "term_en": "Observation",
        "pronunciation_hi": "प्रेक्-षण",
        "definition_hi": "आँकड़ों के संग्रह में दर्ज प्रत्येक व्यक्तिगत संख्यात्मक मान।",
        "definition_en": "Each individual numerical entry recorded in a dataset."
      }
    ],
    "quick_check": {
      "q_hi": "आँकड़ों $14, 25, 14, 28, 18, 17, 18, 14, 23, 22, 14, 18$ का बहुलक क्या है (Ex 14.4 Q4)?",
      "q_en": "Find the mode of $14, 25, 14, 28, 18, 17, 18, 14, 23, 22, 14, 18$ (Ex 14.4 Q4).",
      "answer_hi": "अंक $14$ सबसे अधिक $4$ बार आया है $\\implies$ बहुलक $= \\mathbf{14}$।",
      "answer_en": "$14$ occurs $4$ times (highest) $\\implies$ Mode $= \\mathbf{14}$."
    }
  },
  {
    "id": "math9-14-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (NCERT/SCERT बिहार) के संपूर्ण अभ्यास हल एवं मुख्य उदाहरण",
    "heading_en": "5. Complete NCERT/SCERT Bihar Textbook Exercise Solutions & Key Examples",
    "analogy_hi": "NCERT कक्षा 9 की प्रश्नावली 14.1 से 14.4 के सभी प्रमुख प्रश्नों के सटीक हल व अंतिम उत्तर नीचे दिए गए हैं।",
    "analogy_en": "Key solutions from NCERT Class 9 Exercises 14.1–14.4 are summarized below.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "NCERT/SCERT बिहार अध्याय 14 (Ex 14.1–14.4) संपूर्ण अभ्यास हल तालिका",
      "title_en": "NCERT/SCERT Bihar Ch 14 (Ex 14.1–14.4) Complete Exercise Solutions",
      "headers_hi": [
        "प्रश्नावली / प्रश्न",
        "आँकड़ों का प्रकार व विधि",
        "सटीक अंतिम उत्तर"
      ],
      "headers_en": [
        "Exercise / Question",
        "Data Type & Method",
        "Exact Final Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "Ex 14.2 Q1 (30 छात्रों का रक्त समूह)",
            "अवर्गीकृत बारंबारता सारणी: A=9, B=6, O=12, AB=3",
            "सबसे अधिक = O (12); विरलतम = AB (3)"
          ],
          "cells_en": [
            "Ex 14.2 Q1 (30 students blood group)",
            "Frequency table: A=9, B=6, O=12, AB=3",
            "Most common = O; Rarest = AB"
          ]
        },
        {
          "cells_hi": [
            "Ex 14.2 Q2 (40 इंजीनियरों की दूरी)",
            "वर्ग 0–5, 5–10, ..., 30–35 (वर्ग-माप 5)",
            "बारंबारता: 5, 11, 11, 9, 1, 1, 2 (योग = 40)"
          ],
          "cells_en": [
            "Ex 14.2 Q2 (40 engineers distance)",
            "Classes 0–5, 5–10, ..., 30–35 (width 5)",
            "Frequencies: 5, 11, 11, 9, 1, 1, 2 (Sum = 40)"
          ]
        },
        {
          "cells_hi": [
            "Ex 14.3 Q4 (40 पत्तियों की लंबाई)",
            "असतत 118–126 को सतत 117.5–126.5 में बदलें",
            "आयतचित्र खींचें; अधिकतम वर्ग 144.5–153.5 (12 पत्तियाँ)"
          ],
          "cells_en": [
            "Ex 14.3 Q4 (40 leaves length)",
            "Convert inclusive 118–126 to 117.5–126.5",
            "Histogram; peak class 144.5–153.5 (12 leaves)"
          ]
        },
        {
          "cells_hi": [
            "Ex 14.3 Q8 (असमान चौड़ाई पार्क)",
            "न्यूनतम चौड़ाई = 1; समायोजित f = (1/चौड़ाई) × f",
            "आयत ऊँचाइयाँ: 5, 3, 3, 6, 3, 2, 1.33"
          ],
          "cells_en": [
            "Ex 14.3 Q8 (Unequal widths park)",
            "Min width = 1; adjusted height = (1/w) × f",
            "Heights: 5, 3, 3, 6, 3, 2, 1.33"
          ]
        },
        {
          "cells_hi": [
            "Ex 14.4 Q1 (10 मैचों के गोल)",
            "2, 3, 4, 5, 0, 1, 3, 3, 4, 3 (n = 10)",
            "माध्य = 2.8, माध्यक = 3, बहुलक = 3"
          ],
          "cells_en": [
            "Ex 14.4 Q1 (10 match goals)",
            "Sorted: 0, 1, 2, 3, 3, 3, 3, 4, 4, 5",
            "Mean = 2.8, Median = 3, Mode = 3"
          ]
        },
        {
          "cells_hi": [
            "Ex 14.4 Q2 (15 छात्रों के गणित अंक)",
            "योग = 822, n = 15 (विषम ⇒ 8वाँ पद)",
            "माध्य = 54.8, माध्यक = 52, बहुलक = 52"
          ],
          "cells_en": [
            "Ex 14.4 Q2 (15 students marks)",
            "Sum = 822, n = 15 (8th term)",
            "Mean = 54.8, Median = 52, Mode = 52"
          ]
        },
        {
          "cells_hi": [
            "Ex 14.4 Q3 (माध्यक 63 से x निकालें)",
            "n = 10; (x + x + 2)/2 = 63",
            "x = 62"
          ],
          "cells_en": [
            "Ex 14.4 Q3 (Median 63, find x)",
            "n = 10; (x + x + 2)/2 = 63",
            "x = 62"
          ]
        },
        {
          "cells_hi": [
            "Ex 14.4 Q4 (बहुलक ज्ञात करें)",
            "14 चार बार, 18 तीन बार आया",
            "बहुलक (Mode) = 14"
          ],
          "cells_en": [
            "Ex 14.4 Q4 (Find mode)",
            "14 occurs 4 times, 18 occurs 3 times",
            "Mode = 14"
          ]
        },
        {
          "cells_hi": [
            "Ex 14.4 Q5 (60 कर्मचारियों का वेतन)",
            "Σfᵢxᵢ = 3,05,000; Σfᵢ = 60",
            "माध्य वेतन = Rs. 5083.33"
          ],
          "cells_en": [
            "Ex 14.4 Q5 (60 factory workers)",
            "Σfᵢxᵢ = 3,05,000; Σfᵢ = 60",
            "Mean salary = Rs. 5083.33"
          ]
        }
      ]
    },
    "concept_md_hi": "### Ex 14.4 Q5 (फैक्ट्री के 60 कर्मचारियों का माध्य वेतन)\n- $f_i x_i$ के गुणनफल: $16\\times 3000 = 48000$, $12\\times 4000 = 48000$, $10\\times 5000 = 50000$, $8\\times 6000 = 48000$, $6\\times 7000 = 42000$, $4\\times 8000 = 32000$, $3\\times 9000 = 27000$, $1\\times 10000 = 10000$।\n- कुल योग $\\sum f_i x_i = 3,05,000$ तथा $\\sum f_i = 60 \\implies \\bar{x} = \\frac{305000}{60} = \\mathbf{\\text{Rs. } 5083.33}$!",
    "concept_md_en": "### Ex 14.4 Q5 (Mean Salary of 60 Workers)\n- Summing all $f_i x_i$ gives $\\sum f_i x_i = 3,05,000$ over $\\sum f_i = 60 \\implies \\bar{x} = \\mathbf{\\text{Rs. } 5083.33}$.",
    "exam_tip_hi": "Ex 14.4 Q3 (माध्यक $63$ से $x = 62$) और Ex 14.4 Q5 ($\\sum f_i x_i / \\sum f_i$) कक्षा 9 की वार्षिक परीक्षा के सबसे पक्के प्रश्न हैं!",
    "exam_tip_en": "Ex 14.4 Q3 ($x = 62$) and Q5 ($\\sum f_i x_i / \\sum f_i$) are the highest-probability Class 9 exam questions!",
    "glossary_terms": [
      {
        "term_hi": "प्राथमिक व गौण आँकड़े",
        "term_en": "Primary & Secondary Data",
        "pronunciation_hi": "प्रा-थ-मिक व गौ-ण आँ-क-ड़े",
        "definition_hi": "स्वयं एकत्रित आँकड़े प्राथमिक और किसी पहले से प्रकाशित स्रोत से लिए आँकड़े गौण कहलाते हैं।",
        "definition_en": "Data collected first-hand is primary; data taken from an existing source is secondary."
      },
      {
        "term_hi": "मिलान चिह्न (Tally Marks)",
        "term_en": "Tally Marks",
        "pronunciation_hi": "मि-लान चिह्-न",
        "definition_hi": "बारंबारता गिनने हेतु पाँच-पाँच के बंडल में खींची जाने वाली खड़ी और तिरछी रेखाएँ।",
        "definition_en": "Strokes grouped in bundles of 5 used to count frequencies accurately."
      }
    ],
    "quick_check": {
      "q_hi": "प्रथम $5$ अभाज्य संख्याओं ($2, 3, 5, 7, 11$) का माध्य और माध्यक क्या होगा?",
      "q_en": "Find the mean and median of the first $5$ prime numbers ($2, 3, 5, 7, 11$).",
      "answer_hi": "माध्य $= \\frac{28}{5} = 5.6$; माध्यक ($3$रा पद) $= 5$।",
      "answer_en": "Mean $= \\frac{28}{5} = 5.6$; Median ($3$rd term) $= 5$."
    }
  },
  {
    "id": "math9-14-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड कक्षा 9 वार्षिक परीक्षा प्रश्न बैंक एवं मॉडल प्रश्नोत्तर",
    "heading_en": "6. BSEB Class 9 Annual Exam Question Bank & Model Q&A",
    "analogy_hi": "सांख्यिकी से वार्षिक परीक्षा में लगभग 8 अंकों के सीधे और स्कोरिंग प्रश्न पूछे जाते हैं। नीचे मॉडल प्रश्न बैंक दिया गया है।",
    "analogy_en": "Statistics offers ~8 high-scoring marks in Class 9 annual exams. Drill this model bank below.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB कक्षा 9 वार्षिक परीक्षा — अध्याय 14 (सांख्यिकी) प्रश्न बैंक",
      "title_en": "BSEB Class 9 Annual Exam — Chapter 14 Model Question Bank",
      "headers_hi": [
        "मॉडल प्रश्न (अंक)",
        "प्रयुक्त सूत्र / नियम",
        "सटीक उत्तर"
      ],
      "headers_en": [
        "Model Question (Marks)",
        "Formula / Rule",
        "Exact Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "आँकड़ों 12, 25, 15, 18, 17, 20, 6, 11, 16, 30 का परिसर (1M)",
            "अधिकतम − न्यूनतम = 30 − 6",
            "24"
          ],
          "cells_en": [
            "Range of 12, 25, 15, 18, 17, 20, 6, 11, 16, 30 (1M)",
            "Max − Min = 30 − 6",
            "24"
          ]
        },
        {
          "cells_hi": [
            "वर्ग अंतराल 90–120 का वर्ग-चिह्न (1M)",
            "(90 + 120) / 2",
            "105"
          ],
          "cells_en": [
            "Class mark of interval 90–120 (1M)",
            "(90 + 120) / 2",
            "105"
          ]
        },
        {
          "cells_hi": [
            "x, x+2, x+4, x+6, x+8 का माध्य 11 हो तो x (1M)",
            "(5x + 20)/5 = 11 ⇒ x + 4 = 11",
            "x = 7"
          ],
          "cells_en": [
            "If mean of x, x+2, x+4, x+6, x+8 is 11, find x (1M)",
            "x + 4 = 11",
            "x = 7"
          ]
        },
        {
          "cells_hi": [
            "Ex 14.4 Q3: माध्यक 63 से x का मान (2M)",
            "(x + x + 2)/2 = 63",
            "x = 62"
          ],
          "cells_en": [
            "Ex 14.4 Q3: Median 63, find x (2M)",
            "(x + x + 2)/2 = 63",
            "x = 62"
          ]
        },
        {
          "cells_hi": [
            "Ex 14.4 Q5 (60 कर्मचारियों का माध्य वेतन) या आयतचित्र (5M)",
            "Σfᵢxᵢ / Σfᵢ या सतत आयतचित्र",
            "Rs. 5083.33 / स्वच्छ ग्राफ (5 अंक)"
          ],
          "cells_en": [
            "Ex 14.4 Q5 (Mean salary) or Histogram + Polygon (5M)",
            "Σfᵢxᵢ / Σfᵢ or continuous histogram",
            "Rs. 5083.33 / Neat graph (5 marks)"
          ]
        }
      ]
    },
    "concept_md_hi": "### OMR का स्मार्ट ट्रिक: समांतर श्रेणी (AP) के विषम पदों का माध्य = ठीक बीच वाला पद!\n- जैसे $x, x+2, x+4, x+6, x+8$ पाँच समान अंतर वाले पद हैं — इनका माध्य सीधे बीच का पद $x + 4$ होता है! यदि माध्य $= 11$, तो $x + 4 = 11 \\implies x = \\mathbf{7}$ (2 सेकंड में उत्तर)!",
    "concept_md_en": "### 2-Second OMR Trick: Mean of Equally Spaced Odd Terms = Middle Term!\n- For $x, x+2, x+4, x+6, x+8$, the mean is immediately $x + 4$. If mean $= 11$, then $x = 7$ in 2 seconds!",
    "exam_tip_hi": "आलेख (ग्राफ) के प्रश्नों में $x$-अक्ष, $y$-अक्ष, शीर्षक और पैमाना (Scale) अवश्य लिखें — इन्हीं पर $1$ पूरा अंक तय रहता है!",
    "exam_tip_en": "Always label x-axis, y-axis, title, and scale on graphs to secure the full presentation mark!",
    "glossary_terms": [
      {
        "term_hi": "वर्ग-माप (Class Size)",
        "term_en": "Class Size / Width",
        "pronunciation_hi": "वर्-ग मा-प",
        "definition_hi": "किसी सतत वर्ग अंतराल की ऊपरी सीमा और निचली सीमा का अंतर ($U - L$)।",
        "definition_en": "Difference between upper and lower limits of a continuous class interval."
      },
      {
        "term_hi": "किंक चिह्न (Kink)",
        "term_en": "Axis Kink",
        "pronunciation_hi": "किं-क चिह्-न",
        "definition_hi": "ग्राफ अक्ष पर $0$ के बाद लगाया जाने वाला ज़िग-ज़ैग चिह्न जो छोड़े गए अंतराल को दर्शाता है।",
        "definition_en": "Zig-zag mark near the origin indicating a compressed or skipped scale segment."
      }
    ],
    "quick_check": {
      "q_hi": "यदि $5$ संख्याओं का माध्य $18$ है और एक संख्या हटा देने पर शेष $4$ संख्याओं का माध्य $16$ हो जाता है, तो हटाई गई संख्या क्या थी?",
      "q_en": "The mean of $5$ numbers is $18$. If one number is excluded, the mean becomes $16$. Find the excluded number.",
      "answer_hi": "हटाई गई संख्या $= (5 \\times 18) - (4 \\times 16) = 90 - 64 = \\mathbf{26}$।",
      "answer_en": "Excluded number $= 90 - 64 = \\mathbf{26}$."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [
    {
      "latex": "\\text{Range} = \\text{Max} - \\text{Min}, \\qquad x_i = \\frac{L + U}{2}",
      "label_hi": "परिसर और वर्ग-चिह्न सूत्र",
      "label_en": "Range & Class Mark Formulas",
      "when_to_use_hi": "आँकड़ों का फैलाव या वर्ग अंतराल का मध्य-बिंदु निकालने में।",
      "when_to_use_en": "For spread of data and midpoints of class intervals."
    },
    {
      "latex": "\\bar{x} = \\frac{\\sum_{i=1}^{n} x_i}{n}, \\qquad \\bar{x} = \\frac{\\sum f_i x_i}{\\sum f_i}",
      "label_hi": "माध्य (Mean) सूत्र",
      "label_en": "Mean Formulas (Raw & Frequency Table)",
      "when_to_use_hi": "औसत मान और Ex 14.4 Q5 जैसे सारणी प्रश्नों में।",
      "when_to_use_en": "For averages of raw observations or ungrouped frequency tables."
    },
    {
      "latex": "\\text{Median} = \\begin{cases} x_{(n+1)/2} & (n \\text{ odd}) \\\\ \\frac{x_{n/2} + x_{n/2+1}}{2} & (n \\text{ even}) \\end{cases}",
      "label_hi": "माध्यक (विषम व सम n) सूत्र",
      "label_en": "Median Formula (Odd & Even n)",
      "when_to_use_hi": "आँकड़ों को आरोही क्रम में सजाने के बाद मध्य मान निकालने में।",
      "when_to_use_en": "After sorting observations in ascending order."
    },
    {
      "latex": "f_{\\text{adj}} = \\frac{\\text{min width}}{\\text{class width}} \\times f",
      "label_hi": "असमान चौड़ाई आयतचित्र ऊँचाई सूत्र",
      "label_en": "Adjusted Frequency for Unequal Histogram Widths",
      "when_to_use_hi": "जब आयतचित्र के वर्ग अंतराल असमान चौड़ाई के हों (Ex 14.3 Q8–Q9)।",
      "when_to_use_en": "When histogram class intervals have unequal widths."
    }
  ],
  "key_dates_or_facts": [
    {
      "tag": "अपवर्जी नियम",
      "fact_hi": "वर्ग 10–20 और 20–30 में संख्या 20 को हमेशा अगले वर्ग 20–30 में गिना जाता है।",
      "fact_en": "In exclusive classes 10–20 and 20–30, boundary value 20 goes into 20–30."
    },
    {
      "tag": "आयतचित्र क्षेत्रफल",
      "fact_hi": "आयतचित्र में प्रत्येक आयत का क्षेत्रफल उस वर्ग की बारंबारता के समानुपाती होता है।",
      "fact_en": "In a histogram, the area of each bar is proportional to its class frequency."
    },
    {
      "tag": "बहुलक पहचान",
      "fact_hi": "बहुलक सदैव अधिकतम बारंबारता वाला प्रेक्षण मान होता है, न कि उसकी गिनती।",
      "fact_en": "Mode is the most frequent observation value itself, never its frequency count."
    },
    {
      "tag": "माध्य गुण",
      "fact_hi": "यदि प्रत्येक प्रेक्षण में k जोड़ें/घटाएँ या गुणा करें, तो माध्य में भी ठीक वही परिवर्तन होता है।",
      "fact_en": "Adding, subtracting, or multiplying every observation by k applies identically to the mean."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "आँकड़ों को आरोही क्रम में सजाए बिना सीधे बीच की संख्या को माध्यक लिख देना।",
      "mistake_en": "Picking the middle term of unsorted data as the Median.",
      "fix_hi": "माध्यक के हर प्रश्न में सबसे पहला कदम: आँकड़ों को आरोही (छोटे से बड़े) क्रम में लिखें।",
      "fix_en": "Always sort the data in ascending order as Step 1 of every Median problem."
    },
    {
      "mistake_hi": "समावेशी वर्गों (जैसे 118–126, 127–135) को सतत बनाए बिना ही आयतचित्र खींच देना।",
      "mistake_en": "Drawing a histogram directly on discontinuous inclusive intervals like 118–126, 127–135.",
      "fix_hi": "निचली सीमा से 0.5 घटाएँ और ऊपरी सीमा में 0.5 जोड़ें (117.5–126.5, 126.5–135.5)।",
      "fix_en": "Adjust limits by ±0.5 to make intervals continuous (117.5–126.5, 126.5–135.5)."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "परिसर, वर्ग-चिह्न, माध्य, माध्यक व बहुलक (OMR व 2M — Ex 14.4 Q1–Q4)",
      "topic_en": "Range, Class Mark, Mean, Median & Mode (OMR & 2M)",
      "years": [
        "2020",
        "2022",
        "2024",
        "2025"
      ],
      "expected_marks": 4
    },
    {
      "topic_hi": "बारंबारता सारणी माध्य (Ex 14.4 Q5) तथा आयतचित्र/बारंबारता बहुभुज (Ex 14.3)",
      "topic_en": "Frequency Table Mean (Ex 14.4 Q5) & Histogram/Polygon (5M)",
      "years": [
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
  'bseb-9-math-ch14',
  3,
  'छात्र बारंबारता बंटन सारणी बना सकेंगे, दंड आलेख, आयतचित्र (असमान चौड़ाई सहित) व बारंबारता बहुभुज खींच सकेंगे तथा माध्य, माध्यक व बहुलक सटीक निकाल सकेंगे।',
  'Students will build frequency tables, draw bar graphs, histograms (equal & unequal widths), and frequency polygons, and compute Mean, Median, and Mode accurately.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "प्राथमिक/गौण आँकड़े, परिसर, वर्ग-चिह्न व बारंबारता सारणी निर्माण",
    "phase_en": "Primary/Secondary Data, Range, Class Mark & Frequency Tables",
    "teacher_action_hi": "कक्षा के 15 छात्रों की ऊँचाई या जूते का नंबर बोर्ड पर लिखकर टेली-मार्क से बारंबारता सारणी बनवाएँ। अपवर्जी व समावेशी वर्गों का अंतर स्पष्ट करें।",
    "teacher_action_en": "Collect 15 students’ heights or shoe sizes live to build a tally frequency table on the board; contrast exclusive and inclusive classes.",
    "student_check_hi": "वर्ग 10–20 और 20–30 में अंक 20 किस वर्ग में जाएगा — छात्रों से मौखिक पूछें।",
    "student_check_en": "Cold-call students: Which interval receives 20 in 10–20 vs 20–30? (Answer: 20–30)."
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "दंड आलेख, आयतचित्र (समायोजित चौड़ाई सहित) और बारंबारता बहुभुज",
    "phase_en": "Bar Graph, Histogram (Adjusted Widths) & Frequency Polygon",
    "teacher_action_hi": "बोर्ड पर दंड आलेख और आयतचित्र साथ-साथ बनाकर अंतर दिखाएँ। Ex 14.3 Q4 (0.5 समायोजन) और Q8 (असमान चौड़ाई) हल कराएँ।",
    "teacher_action_en": "Sketch a bar graph beside a histogram to contrast gaps vs touching bars; walk through Ex 14.3 Q4 and Q8.",
    "student_check_hi": "आयतचित्र के ऊपर लाल चॉक से मध्य-बिंदु जोड़कर बारंबारता बहुभुज छात्रों से पूर्ण कराएँ।",
    "student_check_en": "Have a student connect histogram midpoints on the board to close the frequency polygon."
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "माध्य, माध्यक (विषम व सम n), बहुलक तथा Ex 14.4 Q3 व Q5",
    "phase_en": "Mean, Median (Odd & Even n), Mode & Ex 14.4 Q3, Q5",
    "teacher_action_hi": "Ex 14.4 Q1 (गोल), Q3 (माध्यक 63 से x = 62) और Q5 (60 कर्मचारियों का माध्य वेतन) हल कराएँ।",
    "teacher_action_en": "Solve Ex 14.4 Q1, Q3 (unknown x = 62), and Q5 (60 workers’ mean salary) step-by-step.",
    "student_check_hi": "एक बिना सजे सेट (9, 2, 7, 4, 5) का माध्यक निकलवाकर आरोही क्रम की आदत जाँचें।",
    "student_check_en": "Give unsorted {9, 2, 7, 4, 5} and verify every student sorts before answering Median = 5."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड सूत्र बॉक्स — अध्याय 14 (सांख्यिकी)",
    "heading_en": "Blackboard Formula Box — Chapter 14 (Statistics)",
    "points_hi": [
      "परिसर = अधिकतम − न्यूनतम | वर्ग-चिह्न = (निम्न + उच्च) / 2",
      "माध्य x̄ = Σxᵢ / n तथा सारणी हेतु x̄ = Σfᵢxᵢ / Σfᵢ",
      "माध्यक (पहले आरोही क्रम!): विषम n ⇒ ((n+1)/2)वाँ; सम n ⇒ (n/2 व n/2 + 1) का औसत",
      "बहुलक = अधिकतम बारंबारता वाला मान | समायोजित f = (न्यूनतम चौड़ाई / वर्ग चौड़ाई) × f"
    ],
    "points_en": [
      "Range = Max − Min | Class Mark = (Lower + Upper) / 2",
      "Mean x̄ = Σxᵢ / n; Frequency table: x̄ = Σfᵢxᵢ / Σfᵢ",
      "Median (Sort FIRST!): Odd n ⇒ ((n+1)/2)th; Even n ⇒ avg of (n/2)th & (n/2+1)th",
      "Mode = most frequent value | Adjusted f = (min width / class width) × f"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "कक्षा क्रिकेट स्कोरबोर्ड से लाइव माध्य, माध्यक व बहुलक",
    "title_en": "Live Classroom Cricket Scoreboard Statistics",
    "materials_hi": "ब्लैकबोर्ड, चॉक और कॉपी।",
    "materials_en": "Blackboard, chalk, and notebooks.",
    "steps_hi": "बिहार के किसी मैच के 10 ओवरों के रन (जैसे 6, 4, 8, 6, 12, 2, 6, 10, 4, 2) लिखें — छात्र समूह में 3 मिनट में परिसर, माध्य (6), माध्यक (6) और बहुलक (6) निकालकर तुलना करें!",
    "steps_en": "Post 10 over-by-over cricket run totals on the board; student teams race in 3 minutes to compute Range, Mean, Median, and Mode!"
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "NCERT Ex 14.4 Q1, Q2 और Q4 आरोही क्रम व स्पष्ट चरण सहित हल करें।",
    "task_en": "Solve NCERT Ex 14.4 Q1, Q2, and Q4 showing ascending sorting clearly."
  },
  {
    "level": "BOARD",
    "task_hi": "Ex 14.4 Q3 (x = 62) और Q5 (60 कर्मचारियों का माध्य वेतन) हल करें।",
    "task_en": "Solve Ex 14.4 Q3 (x = 62) and Q5 (mean salary of 60 workers)."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "ग्राफ पेपर पर Ex 14.3 Q4 (सतत वर्ग बनाकर आयतचित्र) और Q8 (असमान चौड़ाई आयतचित्र) बनाएँ।",
    "task_en": "Draw Ex 14.3 Q4 (adjusted continuous histogram) and Q8 (unequal-width histogram) on graph paper."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "बहुलक पूछने पर सबसे अधिक बार आने वाली संख्या की गिनती (बारंबारता) को उत्तर लिख देना।",
    "misconception_en": "Writing the highest frequency count instead of the observation value as Mode.",
    "correction_hi": "स्पष्ट करें: यदि 14 चार बार आया है, तो बारंबारता 4 है पर बहुलक = 14 है!",
    "correction_en": "Clarify: if 14 appears 4 times, frequency is 4 but Mode is 14!"
  },
  {
    "misconception_hi": "असमान वर्ग चौड़ाई के बावजूद सीधी बारंबारता को ही आयतचित्र की ऊँचाई बना देना।",
    "misconception_en": "Plotting raw frequencies as bar heights even when class widths vary.",
    "correction_hi": "उदाहरण से दिखाएँ कि दुगुनी चौड़ाई वाले वर्ग की ऊँचाई आधी करनी पड़ती है ताकि क्षेत्रफल सही रहे।",
    "correction_en": "Show that a double-width class must have its height halved so rectangle area reflects frequency faithfully."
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
    '10000028-0014-4000-8000-000000000001', 'bseb-9-math', 'bseb-9-math-ch14', 'परिसर व वर्ग-चिह्न फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2024',
    'परिसर, वर्ग-चिह्न और असमान चौड़ाई आयतचित्र की समायोजित ऊँचाई के सूत्र दोहराएँ।',
    'Recall Range, Class Mark, and adjusted histogram height formulas.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "आँकड़ों का परिसर (Range), वर्ग-चिह्न (Class Mark) और वर्ग-चिह्न m व चौड़ाई h से वर्ग अंतराल का सूत्र क्या है?",
  "front_en": "State Range, Class Mark, and how to recover the class interval from class mark m and width h.",
  "back_hi": "परिसर = अधिकतम − न्यूनतम। वर्ग-चिह्न = (निम्न सीमा + उच्च सीमा)/2। वर्ग अंतराल = (m − h/2) से (m + h/2)।",
  "back_en": "Range = Max − Min; Class Mark = (Lower + Upper)/2; Class Interval = [m − h/2, m + h/2].",
  "pronunciation_hi": "प-रि-सर · वर्-ग-चिह्-न · वर्-ग अं-त-राल",
  "mnemonic_hi": "ट्रिक: वर्ग-चिह्न = ठीक मध्य-बिंदु; आधा h घटाएँ तो निचली सीमा, जोड़ें तो ऊपरी सीमा!",
  "mnemonic_en": "Tip: Class mark is exact midpoint; subtract h/2 for lower limit, add h/2 for upper limit!",
  "formula_latex": "\\text{Range} = \\text{Max} - \\text{Min}, \\qquad x_i = \\frac{L + U}{2}"
}$json$::jsonb,
    true
  ),
  (
    '10000028-0014-4000-8000-000000000002', 'bseb-9-math', 'bseb-9-math-ch14', 'माध्य, माध्यक व बहुलक फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2023',
    'माध्य, विषम व सम n के लिए माध्यक तथा बहुलक के नियम याद करें।',
    'Recall Mean, Median (odd & even n), and Mode rules.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "अवर्गीकृत आँकड़ों के लिए माध्य, माध्यक (विषम व सम n दोनों) और बहुलक कैसे निकाले जाते हैं?",
  "front_en": "How are Mean, Median (both odd & even n), and Mode found for ungrouped data?",
  "back_hi": "माध्य = Σxᵢ/n। माध्यक (पहले आरोही क्रम में सजाएँ!): विषम n पर ((n+1)/2)वाँ पद; सम n पर (n/2)वें व (n/2 + 1)वें पद का औसत। बहुलक = सबसे अधिक बार आने वाला मान।",
  "back_en": "Mean = Σxᵢ/n. Median (sort first!): odd n ⇒ ((n+1)/2)-th term; even n ⇒ average of (n/2)-th & (n/2 + 1)-th. Mode = most frequent value.",
  "pronunciation_hi": "माध्-य · माध्-यक · ब-हु-लक",
  "mnemonic_hi": "ट्रिक: माध्य = औसत, माध्यक = बीच का (सजाकर!), बहुलक = सबसे ज़्यादा बार!",
  "mnemonic_en": "Tip: Mean = Average, Median = Middle (Sorted!), Mode = Most Frequent!",
  "formula_latex": "\\bar{x} = \\frac{\\sum x_i}{n}, \\qquad \\text{Median}_{\\text{even}} = \\frac{x_{n/2} + x_{n/2+1}}{2}"
}$json$::jsonb,
    true
  ),
  (
    '10000028-0014-4000-8000-000000000003', 'bseb-9-math', 'bseb-9-math-ch14', 'सांख्यिकी पद-सूत्र मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2024',
    'सांख्यिकीय शब्द / आलेख (स्तंभ A) को उसकी सटीक पहचान (स्तंभ B) से मिलाएँ:',
    'Match each statistical term or graph (Column A) with its exact definition (Column B):',
    NULL, NULL,
    'परिसर, वर्ग-चिह्न, आयतचित्र और बहुलक की मानक परिभाषाएँ मिलाएँ।', 'Match standard definitions of range, class mark, histogram, and mode.',
    'परिसर = अधिकतम − न्यूनतम; वर्ग-चिह्न = (L+U)/2; आयतचित्र = सतत सटे आयत; बहुलक = अधिकतम बारंबारता मान।', 'Range = Max − Min; Class mark = (L+U)/2; Histogram = touching continuous bars; Mode = highest-frequency value.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "प्रत्येक सांख्यिकीय अवधारणा को सही विवरण से जोड़ें",
  "instruction_en": "Match each statistical concept with its exact description",
  "pairs": [
    {
      "id": "m9-14-mp1",
      "left_hi": "परिसर (Range)",
      "left_en": "Range",
      "right_hi": "अधिकतम मान − न्यूनतम मान",
      "right_en": "Maximum value − Minimum value"
    },
    {
      "id": "m9-14-mp2",
      "left_hi": "वर्ग-चिह्न (Class Mark)",
      "left_en": "Class Mark",
      "right_hi": "(निम्न सीमा + उच्च सीमा) / 2",
      "right_en": "(Lower limit + Upper limit) / 2"
    },
    {
      "id": "m9-14-mp3",
      "left_hi": "आयतचित्र (Histogram)",
      "left_en": "Histogram",
      "right_hi": "सतत वर्गों के लिए सटे हुए आयत (बिना खाली जगह)",
      "right_en": "Adjacent touching rectangles for continuous classes"
    },
    {
      "id": "m9-14-mp4",
      "left_hi": "बहुलक (Mode)",
      "left_en": "Mode",
      "right_hi": "सबसे अधिक बारंबारता वाला प्रेक्षण मान",
      "right_en": "Observation with the highest frequency"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000028-0014-4000-8000-000000000004', 'bseb-9-math', 'bseb-9-math-ch14', 'आयतचित्र व बहुभुज चित्र नामांकन लैब', 'PRACTICE', 'DIAGRAM_LABEL', 'FOUNDATION', 'BSEB 2024',
    'दिए गए आयतचित्र एवं बारंबारता बहुभुज के चित्र में (1), (2) और (3) को सही पहचानें:',
    'Identify labeled elements (1), (2), and (3) on the histogram and frequency polygon diagram:',
    NULL, NULL,
    'आयतों के ऊपरी मध्य-बिंदु को जोड़ने वाली लाल रेखा बारंबारता बहुभुज, आयत की ऊँचाई बारंबारता और नीचे का अक्ष वर्ग अंतराल है।', 'Red line joining top midpoints is frequency polygon, vertical axis is frequency, and horizontal axis shows class intervals.',
    '(1) बारंबारता बहुभुज (Frequency Polygon), (2) वर्ग-चिह्न मध्य-बिंदु, (3) सतत वर्ग अंतराल (x-अक्ष)।', '(1) Frequency Polygon, (2) Class-mark midpoint, (3) Continuous class intervals (x-axis).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "DIAGRAM_LABEL",
  "instruction_hi": "ग्राफ में (1), (2) और (3) के सटीक सांख्यिकीय नाम चुनें",
  "instruction_en": "Select the exact statistical labels for (1), (2), and (3)",
  "diagram": {
    "type": "SVG_DIAGRAM",
    "title_hi": "आयतचित्र और बारंबारता बहुभुज के अंग पहचानें",
    "title_en": "Identify Components of Histogram & Frequency Polygon",
    "caption_hi": "सतत आयतचित्र के ऊपर लाल रेखा से बारंबारता बहुभुज बनाया गया है।",
    "caption_en": "Frequency polygon overlaid in red over a continuous histogram.",
    "viewBox": "0 0 560 240",
    "elements": [
      {
        "kind": "line",
        "x1": 70,
        "y1": 195,
        "x2": 500,
        "y2": 195,
        "stroke": "#1E293B",
        "strokeWidth": 2.5
      },
      {
        "kind": "line",
        "x1": 70,
        "y1": 35,
        "x2": 70,
        "y2": 195,
        "stroke": "#1E293B",
        "strokeWidth": 2.5
      },
      {
        "kind": "rect",
        "x": 140,
        "y": 130,
        "width": 80,
        "height": 65,
        "fill": "#DBEAFE",
        "stroke": "#1E3A8A",
        "strokeWidth": 2
      },
      {
        "kind": "rect",
        "x": 220,
        "y": 70,
        "width": 80,
        "height": 125,
        "fill": "#93C5FD",
        "stroke": "#1E3A8A",
        "strokeWidth": 2
      },
      {
        "kind": "rect",
        "x": 300,
        "y": 105,
        "width": 80,
        "height": 90,
        "fill": "#DBEAFE",
        "stroke": "#1E3A8A",
        "strokeWidth": 2
      },
      {
        "kind": "line",
        "x1": 100,
        "y1": 195,
        "x2": 180,
        "y2": 130,
        "stroke": "#DC2626",
        "strokeWidth": 2.8
      },
      {
        "kind": "line",
        "x1": 180,
        "y1": 130,
        "x2": 260,
        "y2": 70,
        "stroke": "#DC2626",
        "strokeWidth": 2.8
      },
      {
        "kind": "line",
        "x1": 260,
        "y1": 70,
        "x2": 340,
        "y2": 105,
        "stroke": "#DC2626",
        "strokeWidth": 2.8
      },
      {
        "kind": "line",
        "x1": 340,
        "y1": 105,
        "x2": 420,
        "y2": 195,
        "stroke": "#DC2626",
        "strokeWidth": 2.8
      },
      {
        "kind": "circle",
        "cx": 260,
        "cy": 70,
        "r": 5,
        "fill": "#DC2626"
      }
    ]
  },
  "hotspots": [
    {
      "id": "m9-14-h1",
      "x": 260,
      "y": 70,
      "label_code": "1",
      "answer_hi": "वर्ग-चिह्न मध्य-बिंदु (Class Mark)",
      "answer_en": "Class-Mark Midpoint",
      "options_hi": [
        "वर्ग-चिह्न मध्य-बिंदु (Class Mark)",
        "किंक चिह्न",
        "परिसर"
      ],
      "options_en": [
        "Class-Mark Midpoint",
        "Axis Kink",
        "Range"
      ]
    },
    {
      "id": "m9-14-h2",
      "x": 380,
      "y": 150,
      "label_code": "2",
      "answer_hi": "बारंबारता बहुभुज (Frequency Polygon)",
      "answer_en": "Frequency Polygon",
      "options_hi": [
        "बारंबारता बहुभुज (Frequency Polygon)",
        "दंड आलेख",
        "माध्य रेखा"
      ],
      "options_en": [
        "Frequency Polygon",
        "Bar Graph",
        "Mean Line"
      ]
    },
    {
      "id": "m9-14-h3",
      "x": 260,
      "y": 195,
      "label_code": "3",
      "answer_hi": "सतत वर्ग अंतराल (x-अक्ष)",
      "answer_en": "Continuous Class Intervals (x-axis)",
      "options_hi": [
        "सतत वर्ग अंतराल (x-अक्ष)",
        "बारंबारता (y-अक्ष)",
        "संचयी बारंबारता"
      ],
      "options_en": [
        "Continuous Class Intervals (x-axis)",
        "Frequency (y-axis)",
        "Cumulative Frequency"
      ]
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000028-0014-4000-8000-000000000005', 'bseb-9-math', 'bseb-9-math-ch14', 'बहुलक परिभाषा वाक्य निर्माण', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB 2023',
    'बहुलक (Mode) की सटीक परिभाषा को सही क्रम में व्यवस्थित करें:',
    'Arrange the exact definition of Mode in proper order:',
    NULL, NULL,
    '"आँकड़ों में" से शुरू करके "कहलाता है" पर समाप्त करें।', 'Start with "आँकड़ों में" and finish with "कहलाता है".',
    'सटीक परिभाषा: "आँकड़ों में सबसे अधिक बार आने वाला प्रेक्षण बहुलक कहलाता है"।', 'Exact definition: "आँकड़ों में सबसे अधिक बार आने वाला प्रेक्षण बहुलक कहलाता है".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "बहुलक की मानक परिभाषा का वाक्य बनाएँ",
  "prompt_en": "Build the standard definition of Mode",
  "grammar_formula": "स्थान (आँकड़ों में) + गुण (सबसे अधिक बार आने वाला प्रेक्षण) + बहुलक कहलाता है",
  "tokens": [
    "आँकड़ों",
    "में",
    "सबसे",
    "अधिक",
    "बार",
    "आने",
    "वाला",
    "प्रेक्षण",
    "बहुलक",
    "कहलाता",
    "है"
  ],
  "distractors": [
    "कम",
    "परिसर"
  ],
  "correct_sentence": "आँकड़ों में सबसे अधिक बार आने वाला प्रेक्षण बहुलक कहलाता है",
  "pronunciation_hi": "आँ-क-ड़ों में सब-से अ-धिक बा-र आ-ने वा-ला प्रेक्-षण ब-हु-लक कह-ला-ता है"
}$json$::jsonb,
    true
  ),
  (
    '10000028-0014-4000-8000-000000000006', 'bseb-9-math', 'bseb-9-math-ch14', 'माध्यक क्रम-सुधार जाँच लैब', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2025',
    'आँकड़ों 12, 5, 19, 8, 15, 10 का माध्यक (Median) निकालना है। चार छात्रों ने अपने हल दिखाए। 100% सही विधि चुनें:',
    'Find the median of 12, 5, 19, 8, 15, 10. Four students presented their methods. Choose the 100% accurate solution:',
    NULL, NULL,
    'पहले आरोही क्रम में सजाएँ: 5, 8, 10, 12, 15, 19 (n = 6 सम) ⇒ 3रे और 4थे पद का औसत निकालें।', 'Sort first into 5, 8, 10, 12, 15, 19 (n = 6 even) ⇒ average the 3rd and 4th terms.',
    'आरोही क्रम: 5, 8, 10, 12, 15, 19 ⇒ माध्यक = (10 + 12)/2 = 11।', 'Sorted: 5, 8, 10, 12, 15, 19 ⇒ Median = (10 + 12)/2 = 11.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "कक्षा 9 जाँच लैब: सम संख्या (n = 6) वाले आँकड़ों का माध्यक",
  "scene_title_en": "Class 9 Audit Lab: Median of Even-Count Unsorted Data (n = 6)",
  "prompt_hi": "किस छात्र ने आरोही क्रम और सम-n सूत्र दोनों सही लगाए?",
  "prompt_en": "Which student sorted first and applied the even-n median rule accurately?",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "बिना सजाए बीच के दो पद (19 + 8)/2 = 13.5 निकाल दिया।",
      "label_en": "Averaged unsorted middle terms (19 + 8)/2 = 13.5."
    },
    {
      "id": "c2",
      "icon": "Sigma",
      "label_hi": "आरोही क्रम 5, 8, 10, 12, 15, 19 सजाकर (10 + 12)/2 = 11 निकाला।",
      "label_en": "Sorted into 5, 8, 10, 12, 15, 19 and computed (10 + 12)/2 = 11."
    },
    {
      "id": "c3",
      "icon": "PenTool",
      "label_hi": "आरोही क्रम सजाकर केवल 3रा पद 10 लिखकर छोड़ दिया।",
      "label_en": "Sorted the list but stopped at the 3rd term 10 only."
    },
    {
      "id": "c4",
      "icon": "List",
      "label_hi": "सभी को जोड़कर 6 से भाग दिया और 11.5 को माध्यक लिख दिया।",
      "label_en": "Computed the mean 69/6 = 11.5 and labelled it as Median."
    }
  ],
  "correct_choice_id": "c2"
}$json$::jsonb,
    true
  ),
  (
    '10000028-0014-4000-8000-000000000007', 'bseb-9-math', 'bseb-9-math-ch14', 'आँकड़ों का परिसर (Range)', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'आँकड़ों $25, 18, 20, 22, 16, 6, 17, 15, 12, 30, 32, 10, 19, 8, 11, 20$ का परिसर (Range) क्या है?',
    'What is the range of the data $25, 18, 20, 22, 16, 6, 17, 15, 12, 30, 32, 10, 19, 8, 11, 20$?',
    $json$[{"key":"A","text_hi":"$26$","text_en":"$26$"},{"key":"B","text_hi":"$24$","text_en":"$24$"},{"key":"C","text_hi":"$22$","text_en":"$22$"},{"key":"D","text_hi":"$18$","text_en":"$18$"}]$json$::jsonb, 'A',
    'अधिकतम मान $32$ और न्यूनतम मान $6$ का अंतर निकालें।', 'Subtract minimum $6$ from maximum $32$.',
    'परिसर $= 32 - 6 = 26$।', 'Range $= 32 - 6 = 26$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000028-0014-4000-8000-000000000008', 'bseb-9-math', 'bseb-9-math-ch14', 'वर्ग-चिह्न गणना', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    'वर्ग अंतराल $90$–$120$ का वर्ग-चिह्न (Class Mark) क्या होगा?',
    'The class mark of the class interval $90$–$120$ is:',
    $json$[{"key":"A","text_hi":"$90$","text_en":"$90$"},{"key":"B","text_hi":"$105$","text_en":"$105$"},{"key":"C","text_hi":"$115$","text_en":"$115$"},{"key":"D","text_hi":"$120$","text_en":"$120$"}]$json$::jsonb, 'B',
    '$\frac{90 + 120}{2}$ निकालें।', 'Compute $\frac{90 + 120}{2}$.',
    'वर्ग-चिह्न $= \frac{210}{2} = 105$।', 'Class mark $= \frac{210}{2} = 105$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000028-0014-4000-8000-000000000009', 'bseb-9-math', 'bseb-9-math-ch14', 'बहुलक (Mode) पहचान', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'आँकड़ों $14, 25, 14, 28, 18, 17, 18, 14, 23, 22, 14, 18$ का बहुलक (Mode) है:',
    'The mode of the data $14, 25, 14, 28, 18, 17, 18, 14, 23, 22, 14, 18$ is:',
    $json$[{"key":"A","text_hi":"$18$","text_en":"$18$"},{"key":"B","text_hi":"$4$","text_en":"$4$"},{"key":"C","text_hi":"$14$","text_en":"$14$"},{"key":"D","text_hi":"$28$","text_en":"$28$"}]$json$::jsonb, 'C',
    'सबसे अधिक बार ($4$ बार) कौन-सा अंक आया है?', 'Which value occurs the highest number of times ($4$ times)?',
    'अंक $14$ सर्वाधिक $4$ बार आया है $\implies$ बहुलक $= 14$ (Ex 14.4 Q4)।', '$14$ appears $4$ times $\implies$ Mode $= 14$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000028-0014-4000-8000-000000000010', 'bseb-9-math', 'bseb-9-math-ch14', 'अपवर्जी वर्ग सीमा नियम', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2022',
    'सतत वर्ग अंतरालों $10$–$20$ और $20$–$30$ में संख्या $20$ किस वर्ग अंतराल में सम्मिलित की जाएगी?',
    'In continuous class intervals $10$–$20$ and $20$–$30$, the number $20$ is included in:',
    $json$[{"key":"A","text_hi":"$10$–$20$ में","text_en":"In $10$–$20$"},{"key":"B","text_hi":"दोनों वर्गों में","text_en":"In both intervals"},{"key":"C","text_hi":"किसी में नहीं","text_en":"In neither interval"},{"key":"D","text_hi":"$20$–$30$ में","text_en":"In $20$–$30$"}]$json$::jsonb, 'D',
    'अपवर्जी विधि में उच्च सीमा को छोड़कर अगले वर्ग में शामिल किया जाता है।', 'In exclusive intervals, the upper limit belongs to the next class.',
    '$20$ को वर्ग $20$–$30$ में गिना जाता है।', '$20$ is included in $20$–$30$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000028-0014-4000-8000-000000000011', 'bseb-9-math', 'bseb-9-math-ch14', 'वर्ग-चिह्न से वर्ग अंतराल', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2023',
    'यदि किसी बारंबारता बंटन में एक वर्ग का वर्ग-चिह्न $10$ और वर्ग-चौड़ाई $6$ है, तो उस वर्ग की निचली सीमा होगी:',
    'In a frequency distribution, the mid-value of a class is $10$ and the width of the class is $6$. Its lower limit is:',
    $json$[{"key":"A","text_hi":"$7$","text_en":"$7$"},{"key":"B","text_hi":"$6$","text_en":"$6$"},{"key":"C","text_hi":"$8$","text_en":"$8$"},{"key":"D","text_hi":"$13$","text_en":"$13$"}]$json$::jsonb, 'A',
    'निचली सीमा $= m - \frac{h}{2} = 10 - \frac{6}{2}$।', 'Lower limit $= m - \frac{h}{2}$.',
    'निचली सीमा $= 10 - 3 = 7$ (वर्ग $7$–$13$)।', 'Lower limit $= 10 - 3 = 7$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000028-0014-4000-8000-000000000012', 'bseb-9-math', 'bseb-9-math-ch14', 'AP प्रेक्षणों के माध्य से x', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2021',
    'यदि प्रेक्षणों $x, x+3, x+5, x+7, x+10$ का माध्य $9$ है, तो अंतिम तीन प्रेक्षणों का माध्य क्या होगा?',
    'If the mean of $x, x+3, x+5, x+7, x+10$ is $9$, then the mean of the last three observations is:',
    $json$[{"key":"A","text_hi":"$10\\frac{1}{3}$","text_en":"$10\\frac{1}{3}$"},{"key":"B","text_hi":"$11\\frac{1}{3}$","text_en":"$11\\frac{1}{3}$"},{"key":"C","text_hi":"$10\\frac{2}{3}$","text_en":"$10\\frac{2}{3}$"},{"key":"D","text_hi":"$11\\frac{2}{3}$","text_en":"$11\\frac{2}{3}$"}]$json$::jsonb, 'B',
    'पहले $\frac{5x + 25}{5} = 9 \implies x = 4$ निकालें, फिर अंतिम तीन $(9, 11, 14)$ का माध्य लें।', 'Find $x = 4$, then average the last three values $9, 11, 14$.',
    '$x + 5 = 9 \implies x = 4$; अंतिम तीन $= 9, 11, 14 \implies \text{Mean} = \frac{34}{3} = 11\frac{1}{3}$।', '$x = 4$; last three are $9, 11, 14 \implies \frac{34}{3} = 11\frac{1}{3}$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000028-0014-4000-8000-000000000013', 'bseb-9-math', 'bseb-9-math-ch14', 'हटाई गई संख्या (माध्य परिवर्तन)', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2024',
    '$5$ संख्याओं का माध्य $30$ है। यदि एक संख्या हटा दी जाए, तो उनका माध्य $28$ हो जाता है। हटाई गई संख्या है:',
    'The mean of $5$ numbers is $30$. If one number is excluded, their mean becomes $28$. The excluded number is:',
    $json$[{"key":"A","text_hi":"$28$","text_en":"$28$"},{"key":"B","text_hi":"$30$","text_en":"$30$"},{"key":"C","text_hi":"$38$","text_en":"$38$"},{"key":"D","text_hi":"$32$","text_en":"$32$"}]$json$::jsonb, 'C',
    '$(5 \times 30) - (4 \times 28)$ घटाएँ।', 'Subtract $(4 \times 28)$ from $(5 \times 30)$.',
    'हटाई गई संख्या $= 150 - 112 = 38$।', 'Excluded number $= 150 - 112 = 38$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000028-0014-4000-8000-000000000014', 'bseb-9-math', 'bseb-9-math-ch14', 'आयतचित्र में असमान चौड़ाई ऊँचाई', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2025',
    'एक आयतचित्र में न्यूनतम वर्ग-चौड़ाई $10$ है। यदि वर्ग $40$–$70$ की बारंबारता $15$ हो, तो उस आयत की समायोजित ऊँचाई कितनी होगी?',
    'In a histogram with minimum class width $10$, a class $40$–$70$ has frequency $15$. Its adjusted rectangle height is:',
    $json$[{"key":"A","text_hi":"$15$","text_en":"$15$"},{"key":"B","text_hi":"$10$","text_en":"$10$"},{"key":"C","text_hi":"$7.5$","text_en":"$7.5$"},{"key":"D","text_hi":"$5$","text_en":"$5$"}]$json$::jsonb, 'D',
    'वर्ग चौड़ाई $= 70 - 40 = 30$; सूत्र $\frac{10}{30} \times 15$ लगाएँ।', 'Class width $= 30$; apply $\frac{10}{30} \times 15$.',
    'समायोजित ऊँचाई $= \frac{10}{30} \times 15 = 5$।', 'Adjusted height $= \frac{10}{30} \times 15 = 5$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000028-0014-4000-8000-000000000015', 'bseb-9-math', 'bseb-9-math-ch14', 'Exam Pool: Ex 14.4 Q3 माध्यक से x', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2024',
    'आरोही क्रम में सजे प्रेक्षणों $29, 32, 48, 50, x, x+2, 72, 78, 84, 95$ का माध्यक $63$ है। $x$ का मान होगा:',
    'The median of the sorted observations $29, 32, 48, 50, x, x+2, 72, 78, 84, 95$ is $63$. Find $x$:',
    $json$[{"key":"A","text_hi":"$62$","text_en":"$62$"},{"key":"B","text_hi":"$61$","text_en":"$61$"},{"key":"C","text_hi":"$63$","text_en":"$63$"},{"key":"D","text_hi":"$64$","text_en":"$64$"}]$json$::jsonb, 'A',
    '$\frac{x + (x + 2)}{2} = 63$ हल करें।', 'Solve $\frac{x + (x + 2)}{2} = 63$.',
    '$x + 1 = 63 \implies x = 62$।', '$x + 1 = 63 \implies x = 62$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000028-0014-4000-8000-000000000016', 'bseb-9-math', 'bseb-9-math-ch14', 'Exam Pool: आयतचित्र क्षेत्रफल गुण', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2023',
    'एक आयतचित्र (Histogram) में प्रत्येक आयत का ________ संगत वर्ग की बारंबारता के समानुपाती होता है।',
    'In a histogram, the ________ of each rectangle is proportional to the corresponding class frequency.',
    $json$[{"key":"A","text_hi":"परिमाप","text_en":"Perimeter"},{"key":"B","text_hi":"क्षेत्रफल","text_en":"Area"},{"key":"C","text_hi":"विकर्ण","text_en":"Diagonal"},{"key":"D","text_hi":"केवल आधार","text_en":"Base only"}]$json$::jsonb, 'B',
    'असमान वर्ग चौड़ाई में आयत की ऊँचाई इसलिए बदली जाती है ताकि क्षेत्रफल बारंबारता के समानुपाती रहे।', 'Heights are adjusted for unequal widths precisely to keep area proportional to frequency.',
    'आयतचित्र में प्रत्येक आयत का क्षेत्रफल बारंबारता के समानुपाती होता है।', 'Area of each bar is proportional to frequency.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000028-0014-4000-8000-000000000017', 'bseb-9-math', 'bseb-9-math-ch14', 'Exam Pool: माध्य में अचर परिवर्तन', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2022',
    'यदि $10$ प्रेक्षणों का माध्य $20$ है और प्रत्येक प्रेक्षण में $5$ जोड़ दिया जाए, तो नया माध्य क्या होगा?',
    'If the mean of $10$ observations is $20$ and $5$ is added to every observation, the new mean is:',
    $json$[{"key":"A","text_hi":"$20$","text_en":"$20$"},{"key":"B","text_hi":"$70$","text_en":"$70$"},{"key":"C","text_hi":"$25$","text_en":"$25$"},{"key":"D","text_hi":"$100$","text_en":"$100$"}]$json$::jsonb, 'C',
    'हर प्रेक्षण में $k$ जोड़ने पर माध्य भी $k$ बढ़ जाता है।', 'Adding $k$ to each observation increases the mean by $k$.',
    'नया माध्य $= 20 + 5 = 25$।', 'New mean $= 20 + 5 = 25$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000028-0014-4000-8000-000000000018', 'bseb-9-math', 'bseb-9-math-ch14', 'Exam Pool: विषम व सम संख्याओं का संयुक्त माध्य', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2025',
    'यदि $n$ संख्याओं का माध्य $\bar{x}$ है, तो $\sum_{i=1}^{n} (x_i - \bar{x})$ का मान सदैव कितना होता है?',
    'If $\bar{x}$ is the mean of $n$ observations $x_1, x_2, \dots, x_n$, then $\sum_{i=1}^{n} (x_i - \bar{x})$ always equals:',
    $json$[{"key":"A","text_hi":"$n$","text_en":"$n$"},{"key":"B","text_hi":"$\\bar{x}$","text_en":"$\\bar{x}$"},{"key":"C","text_hi":"$1$","text_en":"$1$"},{"key":"D","text_hi":"$0$","text_en":"$0$"}]$json$::jsonb, 'D',
    '$\sum x_i = n\bar{x}$ रखने पर $\sum x_i - n\bar{x}$ कितना आएगा?', 'Since $\sum x_i = n\bar{x}$, compute $\sum x_i - n\bar{x}$.',
    'माध्य से सभी विचलनों का बीजीय योगफल सदैव $0$ होता है।', 'The algebraic sum of deviations from the mean is always $0$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000028-0014-4000-8000-000000000019', 'bseb-9-math', 'bseb-9-math-ch14', 'लघु उत्तरीय (2 अंक): Ex 14.4 Q1 माध्य, माध्यक व बहुलक', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2024',
    'एक टीम ने फुटबॉल के $10$ मैचों में निम्नलिखित गोल किए: $2, 3, 4, 5, 0, 1, 3, 3, 4, 3$। इन गोलों के माध्य, माध्यक और बहुलक ज्ञात कीजिए (Ex 14.4 Q1)।',
    'The goals scored by a team in $10$ football matches are: $2, 3, 4, 5, 0, 1, 3, 3, 4, 3$. Find the mean, median, and mode of these scores (Ex 14.4 Q1).',
    NULL, NULL,
    'पहले आरोही क्रम में सजाएँ ($n = 10$ सम), फिर माध्य ($\sum x_i / 10$), माध्यक ($5$वाँ व $6$ठा का औसत) व बहुलक निकालें।', 'Sort ascending ($n = 10$ even), compute Mean $= \text{sum}/10$, Median $= (5\text{th}+6\text{th})/2$, and Mode.',
    NULL, NULL,
    '1. **आरोही क्रम व माध्य:** $0, 1, 2, 3, 3, 3, 3, 4, 4, 5$ ($n = 10$)।
   $$\text{Mean } (\bar{x}) = \frac{0+1+2+3+3+3+3+4+4+5}{10} = \frac{28}{10} = \mathbf{2.8}$$
2. **माध्यक व बहुलक:**
   - चूँकि $n = 10$ (सम), माध्यक $= \frac{5\text{th} + 6\text{th}}{2} = \frac{3 + 3}{2} = \mathbf{3}$।
   - अंक $3$ सबसे अधिक $4$ बार आया है $\implies$ बहुलक $= \mathbf{3}$।', '1. **Sorted Data & Mean:** $0, 1, 2, 3, 3, 3, 3, 4, 4, 5$ ($n = 10$). Mean $= \frac{28}{10} = \mathbf{2.8}$.
2. **Median & Mode:** Median $= \frac{3 + 3}{2} = \mathbf{3}$; Mode $= \mathbf{3}$ (highest frequency $4$).',
    $json$[{"cue_hi":"आरोही क्रम: 0, 1, 2, 3, 3, 3, 3, 4, 4, 5 (योग = 28)","cue_en":"Sorted sum = 28; Mean = 2.8"},{"cue_hi":"माध्यक = (3+3)/2 = 3; बहुलक = 3","cue_en":"Median = 3; Mode = 3"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"आरोही क्रम में व्यवस्थित कर माध्य = 28/10 = 2.8 निकालना","criterion_en":"Sorting data and computing Mean = 2.8"},{"step_no":2,"marks":1,"criterion_hi":"माध्यक = 3 तथा बहुलक = 3 सटीक कारण सहित लिखना","criterion_en":"Finding Median = 3 and Mode = 3 accurately"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000028-0014-4000-8000-000000000020', 'bseb-9-math', 'bseb-9-math-ch14', 'दीर्घ उत्तरीय (5 अंक): 60 कर्मचारियों का माध्य वेतन (Ex 14.4 Q5)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2025',
    'एक फैक्ट्री के $60$ कर्मचारियों के वेतन (रुपयों में) इस प्रकार हैं: Rs. $3000$ ($16$ कर्मचारी), $4000$ ($12$), $5000$ ($10$), $6000$ ($8$), $7000$ ($6$), $8000$ ($4$), $9000$ ($3$), $10000$ ($1$)। बारंबारता सारणी बनाकर इन $60$ कर्मचारियों का माध्य वेतन ज्ञात कीजिए (Ex 14.4 Q5)।',
    'The salaries (in Rs.) of $60$ workers of a factory are: $3000$ ($16$ workers), $4000$ ($12$), $5000$ ($10$), $6000$ ($8$), $7000$ ($6$), $8000$ ($4$), $9000$ ($3$), $10000$ ($1$). Construct the $f_i x_i$ table and find the mean salary (Ex 14.4 Q5).',
    NULL, NULL,
    'प्रत्येक वेतन $x_i$ को कर्मचारियों की संख्या $f_i$ से गुणा कर $\sum f_i x_i = 3,05,000$ निकालें और $60$ से भाग दें।', 'Multiply each salary $x_i$ by worker count $f_i$, sum $\sum f_i x_i = 3,05,000$, and divide by $60$.',
    NULL, NULL,
    '1. **सारणी के $f_i x_i$ गुणनफल:**
   - $3000 \times 16 = 48000$; $4000 \times 12 = 48000$; $5000 \times 10 = 50000$; $6000 \times 8 = 48000$।
   - $7000 \times 6 = 42000$; $8000 \times 4 = 32000$; $9000 \times 3 = 27000$; $10000 \times 1 = 10000$।
2. **कुल बारंबारता ($\sum f_i$):**
   $$\sum f_i = 16 + 12 + 10 + 8 + 6 + 4 + 3 + 1 = 60$$
3. **कुल वेतन योग ($\sum f_i x_i$):**
   $$\sum f_i x_i = 48000 + 48000 + 50000 + 48000 + 42000 + 32000 + 27000 + 10000 = 3,05,000$$
4. **माध्य वेतन की गणना:**
   $$\bar{x} = \frac{\sum f_i x_i}{\sum f_i} = \frac{305000}{60} = \frac{30500}{6} = \mathbf{\text{Rs. } 5083.33}$$', '1. **Products $f_i x_i$:** $48000, 48000, 50000, 48000, 42000, 32000, 27000, 10000$.
2. **Total workers:** $\sum f_i = 60$.
3. **Total salary sum:** $\sum f_i x_i = 3,05,000$.
4. **Mean Salary:** $\bar{x} = \frac{305000}{60} = \mathbf{\text{Rs. } 5083.33}$.',
    $json$[{"cue_hi":"तीन स्तंभ बनाएँ: xᵢ (वेतन), fᵢ (कर्मचारी), fᵢxᵢ (गुणनफल)","cue_en":"3 columns: xᵢ, fᵢ, fᵢxᵢ"},{"cue_hi":"Σfᵢ = 60 तथा Σfᵢxᵢ = 3,05,000","cue_en":"Σfᵢ = 60 and Σfᵢxᵢ = 3,05,000"},{"cue_hi":"माध्य वेतन = 3,05,000 / 60 = Rs. 5083.33","cue_en":"Mean salary = Rs. 5083.33"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"स्वच्छ 3-स्तंभ (xᵢ, fᵢ, fᵢxᵢ) सारणी का प्रारूप बनाना","criterion_en":"Constructing clean 3-column (xᵢ, fᵢ, fᵢxᵢ) table"},{"step_no":2,"marks":1.5,"criterion_hi":"सभी 8 पंक्तियों के fᵢxᵢ गुणनफल सटीक निकालना","criterion_en":"Computing all 8 products fᵢxᵢ accurately"},{"step_no":3,"marks":1.5,"criterion_hi":"Σfᵢ = 60 और Σfᵢxᵢ = 3,05,000 ज्ञात करना","criterion_en":"Summing Σfᵢ = 60 and Σfᵢxᵢ = 3,05,000"},{"step_no":4,"marks":1,"criterion_hi":"सूत्र x̄ = Σfᵢxᵢ / Σfᵢ से माध्य वेतन Rs. 5083.33 प्राप्त करना","criterion_en":"Applying mean formula to get Rs. 5083.33"}]$json$::jsonb,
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
-- CHAPTER 15: BSEB-9-MATH-CH15 — Probability
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-9-math-ch15',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: प्रायिकता (कक्षा 9 — आनुभविक प्रायिकता = 6 अंक पक्के!)",
  "title_en": "30-Second Mindmap: Probability (Class 9 Empirical Probability = 6 Easy Marks!)",
  "read_time_seconds": 30,
  "central_node": {
    "id": "m9-15-root",
    "label_hi": "आनुभविक प्रायिकता (अध्याय 15)",
    "label_en": "Empirical Probability (Ch 15)",
    "subtitle_hi": "P(E) = घटना घटित होने के अभिप्रयोग / कुल अभिप्रयोग · सदा 0 से 1 के बीच!",
    "subtitle_en": "P(E) = Trials Where E Occurred / Total Trials · Always in [0, 1]!"
  },
  "branches": [
    {
      "id": "m9-15-b1",
      "label_hi": "1. मुख्य सूत्र व सीमा (OMR हिट)",
      "label_en": "1. Core Formula & Bounds",
      "color": "#1E3A8A",
      "formula_latex": "P(E) = \\frac{n(E)}{n(S)}, \\qquad 0 \\le P(E) \\le 1",
      "children": [
        {
          "id": "m9-15-b1a",
          "label_hi": "असंभव घटना = 0 | निश्चित घटना = 1 | ऋणात्मक या >1 कभी नहीं!",
          "label_en": "Impossible = 0 | Sure = 1 | Never negative or > 1!"
        },
        {
          "id": "m9-15-b1b",
          "label_hi": "पूरक नियम: P(E) + P(E नहीं) = 1 | सभी घटनाओं का योग = 1",
          "label_en": "Complement: P(E) + P(not E) = 1 | Sum of all outcomes = 1"
        }
      ]
    },
    {
      "id": "m9-15-b2",
      "label_hi": "2. सिक्का व पासा प्रयोग",
      "label_en": "2. Coin & Die Experiments",
      "color": "#047857",
      "formula_latex": "P(H) + P(T) = 1, \\qquad \\sum_{i=1}^{6} P(i) = 1",
      "children": [
        {
          "id": "m9-15-b2a",
          "label_hi": "अभिप्रयोग (n) बहुत बड़ा होने पर आनुभविक प्रायिकता 1/2 या 1/6 के पास आती है",
          "label_en": "As trials n grow large, empirical probability nears 1/2 or 1/6"
        },
        {
          "id": "m9-15-b2b",
          "label_hi": "2 सिक्के 500 बार: P(2 चित) + P(1 चित) + P(0 चित) = 1",
          "label_en": "2 coins tossed 500 times: P(2H) + P(1H) + P(0H) = 1"
        }
      ]
    },
    {
      "id": "m9-15-b3",
      "label_hi": "3. ताश के 52 पत्ते व गेंदें",
      "label_en": "3. 52 Playing Cards & Balls",
      "color": "#B45309",
      "formula_latex": "52 = 26\\text{ Red} + 26\\text{ Black}; \\quad \\text{Face} = 12,\\; \\text{Ace} = 4",
      "children": [
        {
          "id": "m9-15-b3a",
          "label_hi": "4 सूट (13 प्रत्येक): पान, ईंट (लाल) | हुकुम, चिड़ी (काले)",
          "label_en": "4 suits (13 each): Hearts, Diamonds (Red) | Spades, Clubs (Black)"
        },
        {
          "id": "m9-15-b3b",
          "label_hi": "फेस कार्ड = 12 (J, Q, K); इक्का फेस कार्ड नहीं है!",
          "label_en": "Face cards = 12 (J, Q, K); Ace is NOT a face card!"
        }
      ]
    },
    {
      "id": "m9-15-b4",
      "label_hi": "4. दैनिक जीवन (Ex 15.1 सारणी)",
      "label_en": "4. Everyday Tables (Ex 15.1)",
      "color": "#7C3AED",
      "children": [
        {
          "id": "m9-15-b4a",
          "label_hi": "क्रिकेट (30 गेंद, 6 चौके ⇒ चौका न मारने की P = 24/30 = 4/5)",
          "label_en": "Cricket (30 balls, 6 fours ⇒ not hitting four = 24/30 = 4/5)"
        },
        {
          "id": "m9-15-b4b",
          "label_hi": "1500 परिवार, 11 आटे की थैलियाँ, 30 विद्यार्थियों का रक्त समूह (AB = 3/30 = 1/10)",
          "label_en": "1500 families, 11 flour bags, 30 students’ blood groups (AB = 3/30 = 1/10)"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "math9-15-sec1-empirical",
    "order": 1,
    "heading_hi": "1. आनुभविक (प्रायोगिक) प्रायिकता का सूत्र और स्वर्ण नियम",
    "heading_en": "1. Empirical (Experimental) Probability Formula & Golden Rules",
    "analogy_hi": "बिहार के गाँव के मैदान में जब **क्रिकेट मैच** चलता है और हमारी बल्लेबाज $30$ गेंदों में $6$ बार चौका मारती है, तो हम पिछले प्रदर्शन (प्रयोग) को देखकर अनुमान लगाते हैं कि अगली गेंद पर चौका लगने की **प्रायोगिक प्रायिकता** $\\frac{6}{30} = \\frac{1}{5} = 0.2$ और चौका **न** लगने की प्रायिकता $\\frac{24}{30} = \\frac{4}{5} = 0.8$ है! इसी प्रकार मौसम विभाग पिछले कई वर्षों के आँकड़ों से कहता है कि \"आज पटना में बारिश होने की संभावना $70\\%$ ($0.7$) है\" — यही **आनुभविक प्रायिकता (Empirical Probability)** है!",
    "analogy_en": "When a village cricket batter hits $6$ boundaries out of $30$ balls faced, her observed data gives an **empirical probability** of $\\frac{6}{30} = \\frac{1}{5}$ for hitting a boundary and $\\frac{24}{30} = \\frac{4}{5}$ for not hitting one! Weather forecasts stating \"$70\\%$ chance of rain in Patna today\" also come straight from empirical probability!",
    "visual_diagram": {
      "type": "FORMULA_CARD",
      "title_hi": "प्रायिकता के 4 मूलभूत नियम (अध्याय 15 — कक्षा 9)",
      "title_en": "4 Fundamental Laws of Empirical Probability (Class 9)",
      "formulas": [
        {
          "latex": "P(E) = \\frac{\\text{Number of trials in which } E \\text{ happened}}{\\text{Total number of trials}} = \\frac{n(E)}{n(S)}",
          "meaning_hi": "आनुभविक (प्रायोगिक) प्रायिकता का मुख्य सूत्र",
          "meaning_en": "Core Empirical (Experimental) Probability Formula",
          "example_hi": "30 गेंदों में 6 चौके ⇒ P(चौका) = 6/30 = 1/5",
          "example_en": "6 boundaries in 30 balls ⇒ P(boundary) = 6/30 = 1/5"
        },
        {
          "latex": "0 \\le P(E) \\le 1",
          "meaning_hi": "प्रायिकता का मान सदा 0 से 1 के बीच (0 और 1 सहित) होता है",
          "meaning_en": "Probability always lies between 0 and 1 inclusive",
          "example_hi": "-0.3, 1.4, 5/4, 120% कभी प्रायिकता नहीं हो सकते!",
          "example_en": "-0.3, 1.4, 5/4, 120% can NEVER be probabilities!"
        },
        {
          "latex": "P(E) + P(\\bar{E}) = 1 \\iff P(\\bar{E}) = 1 - P(E)",
          "meaning_hi": "घटना होने और घटना न होने (पूरक घटना) की प्रायिकताओं का योग = 1",
          "meaning_en": "Sum of probability of event E and its complement (not E) = 1",
          "example_hi": "P(चौका नहीं) = 1 − 1/5 = 4/5 = 0.8",
          "example_en": "P(no boundary) = 1 − 1/5 = 4/5 = 0.8"
        },
        {
          "latex": "P(E_1) + P(E_2) + \\dots + P(E_k) = 1",
          "meaning_hi": "किसी प्रयोग के सभी परस्पर अपवर्जी परिणामों की प्रायिकताओं का योग सदा 1 होता है",
          "meaning_en": "Sum of probabilities of all mutually exclusive outcomes equals 1",
          "example_hi": "2 सिक्कों में P(2H) + P(1H) + P(0H) = 1",
          "example_en": "For 2 coins: P(2H) + P(1H) + P(0H) = 1"
        }
      ]
    },
    "concept_md_hi": "### अभिप्रयोग (Trial) और घटना (Event) में अंतर\n- **अभिप्रयोग (Trial):** वह क्रिया जिसके एक या अधिक परिणाम प्राप्त हों (जैसे एक सिक्का $1000$ बार उछालना = $1000$ अभिप्रयोग)।\n- **घटना (Event):** प्रयोग के कुछ विशेष परिणामों का संग्रह (जैसे \"चित आना\" या \"पासे पर सम संख्या आना\")।\n- **असंभव व निश्चित घटना:**\n  - जो कभी न घटे (जैसे एक सामान्य पासे पर $7$ आना, या $50$ अंक की परीक्षा में $55$ अंक पाना) $\\implies P = \\mathbf{0}$ (असंभव घटना)।\n  - जिसका होना $100\\%$ तय हो (जैसे $50$ अंक की परीक्षा में $50$ या उससे कम अंक पाना) $\\implies P = \\mathbf{1}$ (निश्चित घटना)।",
    "concept_md_en": "### Trial vs Event & Extreme Probabilities\n- **Trial:** An action resulting in one or several outcomes (e.g., tossing a coin $1000$ times).\n- **Event:** Collection of favourable outcomes of an experiment.\n- **Impossible Event ($P = 0$):** Rolling a $7$ on a standard die. **Sure Event ($P = 1$):** Rolling a number $\\le 6$ on a standard die.",
    "exam_tip_hi": "परीक्षा में हर वर्ष OMR में आता है: \"निम्नलिखित में कौन किसी घटना की प्रायिकता नहीं हो सकती?\" — तुरंत ऋणात्मक मान (जैसे $-0.5$), $1$ से बड़ा मान ($1.2$, $\\frac{4}{3}$), या $100\\%$ से बड़ा प्रतिशत ($110\\%$) चुनें!",
    "exam_tip_en": "Guaranteed OMR question: \"Which cannot be a probability?\" — immediately spot any negative number, value $> 1$, or percentage $> 100\\%$!",
    "glossary_terms": [
      {
        "term_hi": "आनुभविक प्रायिकता",
        "term_en": "Empirical Probability",
        "pronunciation_hi": "आ-नु-भ-विक प्रा-यिक-ता",
        "definition_hi": "वास्तविक किए गए प्रयोगों (अभिप्रयोगों) के आँकड़ों से प्राप्त प्रायिकता: $P(E) = \\frac{n(E)}{n(S)}$।",
        "definition_en": "Probability determined from actual experimental observations: $P(E) = \\frac{n(E)}{n(S)}$."
      },
      {
        "term_hi": "अभिप्रयोग (Trial)",
        "term_en": "Trial",
        "pronunciation_hi": "अ-भि-प्र-योग",
        "definition_hi": "ऐसी क्रिया जिसका परिणाम पहले से निश्चित न हो, जैसे सिक्का उछालना या पासा फेंकना।",
        "definition_en": "A single execution of a random experiment such as one coin toss or one die roll."
      }
    ],
    "quick_check": {
      "q_hi": "यदि किसी घटना के घटित होने की प्रायिकता $0.37$ है, तो उसके घटित **न** होने की प्रायिकता क्या होगी?",
      "q_en": "If the probability of an event occurring is $0.37$, what is the probability of it NOT occurring?",
      "answer_hi": "$P(\\bar{E}) = 1 - 0.37 = 0.63$।",
      "answer_en": "$P(\\bar{E}) = 1 - 0.37 = 0.63$."
    }
  },
  {
    "id": "math9-15-sec2-coins-dice-cards",
    "order": 2,
    "heading_hi": "2. सिक्का, पासा और ताश के 52 पत्तों का संपूर्ण प्रायिकता मानचित्र",
    "heading_en": "2. Complete Probability Map for Coins, Dice & 52 Playing Cards",
    "analogy_hi": "यदि आप एक सिक्का $10$ बार उछालें तो शायद $7$ चित और $3$ पट आएँ ($0.7$), लेकिन यदि वही सिक्का $1000$ या $10,000$ बार उछाला जाए (जैसे प्रसिद्ध गणितज्ञ बफ़न और कार्ल पियर्सन ने किया था!), तो चित की आनुभविक प्रायिकता ठीक **$0.5$ ($\\frac{1}{2}$)** के बेहद करीब पहुँच जाती है!",
    "analogy_en": "Tossing a coin $10$ times might give $7$ heads ($0.7$), yet when mathematicians Buffon ($4040$ tosses) and Karl Pearson ($24,000$ tosses) repeated the trial thousands of times, the empirical probability settled right next to **$0.500$ ($\\frac{1}{2}$)**!",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "प्रायिकता का 0 से 1 पैमाना तथा सिक्का–पासा–ताश के प्रमुख मान",
      "title_en": "Probability Scale [0, 1] & Key Benchmark Values (Coins, Dice, Cards)",
      "caption_hi": "प्रत्येक घटना की प्रायिकता 0 (असंभव) और 1 (निश्चित) के बीच स्थित होती है; सिक्के पर चित = 1/2, पासे पर 6 = 1/6, फेस कार्ड = 3/13।",
      "caption_en": "Every probability lies on [0, 1]: impossible = 0, die rolling 6 = 1/6, face card = 3/13, coin head = 1/2, sure = 1.",
      "viewBox": "0 0 640 240",
      "elements": [
        {
          "kind": "line",
          "x1": 60,
          "y1": 120,
          "x2": 580,
          "y2": 120,
          "stroke": "#1E3A8A",
          "strokeWidth": 4
        },
        {
          "kind": "circle",
          "cx": 60,
          "cy": 120,
          "r": 7,
          "fill": "#DC2626"
        },
        {
          "kind": "circle",
          "cx": 147,
          "cy": 120,
          "r": 6,
          "fill": "#B45309"
        },
        {
          "kind": "circle",
          "cx": 180,
          "cy": 120,
          "r": 6,
          "fill": "#7C3AED"
        },
        {
          "kind": "circle",
          "cx": 320,
          "cy": 120,
          "r": 7,
          "fill": "#047857"
        },
        {
          "kind": "circle",
          "cx": 450,
          "cy": 120,
          "r": 6,
          "fill": "#2563EB"
        },
        {
          "kind": "circle",
          "cx": 580,
          "cy": 120,
          "r": 7,
          "fill": "#047857"
        },
        {
          "kind": "label",
          "x": 60,
          "y": 150,
          "text_hi": "0 (असंभव)",
          "text_en": "0 (Impossible)",
          "fill": "#DC2626",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 60,
          "y": 92,
          "text_hi": "पासे पर 7",
          "text_en": "7 on a die",
          "fill": "#DC2626",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 147,
          "y": 150,
          "text_hi": "1/6",
          "text_en": "1/6",
          "fill": "#B45309",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 147,
          "y": 92,
          "text_hi": "पासे पर 6",
          "text_en": "6 on a die",
          "fill": "#B45309",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 196,
          "y": 174,
          "text_hi": "3/13 (फेस कार्ड)",
          "text_en": "3/13 (Face Card)",
          "fill": "#7C3AED",
          "fontSize": 11,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 320,
          "y": 150,
          "text_hi": "1/2 = 0.5 (समसंभावी)",
          "text_en": "1/2 = 0.5 (Even Chance)",
          "fill": "#047857",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 320,
          "y": 92,
          "text_hi": "सिक्के पर चित / पासे पर सम",
          "text_en": "Coin Head / Even on Die",
          "fill": "#047857",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 450,
          "y": 150,
          "text_hi": "3/4 = 0.75",
          "text_en": "3/4 = 0.75",
          "fill": "#2563EB",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 450,
          "y": 92,
          "text_hi": "2 सिक्के: ≥1 चित",
          "text_en": "2 coins: ≥1 Head",
          "fill": "#2563EB",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 580,
          "y": 150,
          "text_hi": "1 (निश्चित)",
          "text_en": "1 (Sure)",
          "fill": "#047857",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 580,
          "y": 92,
          "text_hi": "पासे पर ≤ 6",
          "text_en": "≤ 6 on a die",
          "fill": "#047857",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 120,
          "y": 194,
          "width": 400,
          "height": 32,
          "rx": 6,
          "fill": "#FEF3C7",
          "stroke": "#D97706",
          "strokeWidth": 1.5
        },
        {
          "kind": "label",
          "x": 320,
          "y": 215,
          "text_hi": "याद रखें: P(E) + P(E नहीं) = 1 | कभी 0 से कम या 1 से अधिक नहीं!",
          "text_en": "Rule: P(E) + P(not E) = 1 | Never below 0 or above 1!",
          "fill": "#92400E",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        }
      ]
    },
    "concept_md_hi": "### सिक्का, पासा और ताश के मानक परिणाम (त्वरित OMR शीट)\n1. **एक सिक्का ($1000$ बार उछालने का NCERT उदाहरण 1):** $455$ चित, $545$ पट $\\implies P(H) = 0.455$, $P(T) = 0.545$ (योग $= 1.000$)।\n2. **दो सिक्के ($500$ बार — NCERT उदाहरण 2):** $2$ चित $= 105$, $1$ चित $= 275$, कोई चित नहीं $= 120 \\implies P(2H) = 0.21$, $P(1H) = 0.55$, $P(0H) = 0.24$ (योग $= 0.21 + 0.55 + 0.24 = 1$)।\n3. **एक निष्पक्ष पासा:** कुल परिणाम $6$ ($1,2,3,4,5,6$) — सम $= \\frac{3}{6} = \\frac{1}{2}$, विषम $= \\frac{1}{2}$, अभाज्य ($2,3,5$) $= \\frac{1}{2}$।\n4. **ताश के 52 पत्ते:** $26$ लाल ($13$ पान + $13$ ईंट), $26$ काले ($13$ हुकुम + $13$ चिड़ी), $4$ इक्के ($\\frac{1}{13}$), $12$ तस्वीर वाले पत्ते ($\\frac{12}{52} = \\frac{3}{13}$)।",
    "concept_md_en": "### Standard Outcomes for Coins, Dice & Cards\n1. **1 Coin (1000 tosses, NCERT Ex 1):** $455$ Heads ($0.455$), $545$ Tails ($0.545$); sum $= 1$.\n2. **2 Coins (500 tosses, NCERT Ex 2):** $P(2H)=0.21$, $P(1H)=0.55$, $P(0H)=0.24$; sum $= 1$.\n3. **1 Fair Die:** Even $= \\frac{1}{2}$, Odd $= \\frac{1}{2}$, Prime ($2,3,5$) $= \\frac{3}{6} = \\frac{1}{2}$.\n4. **52 Playing Cards:** $26$ Red, $26$ Black, $4$ Aces ($\\frac{1}{13}$), $12$ Face cards ($\\frac{3}{13}$).",
    "exam_tip_hi": "पासे की अभाज्य संख्याओं में **$1$ को कभी न गिनें!** अभाज्य संख्याएँ केवल $2, 3, 5$ होती हैं (कुल $3$), अतः $P(\\text{Prime}) = \\frac{3}{6} = \\frac{1}{2}$।",
    "exam_tip_en": "Never count $1$ as prime! Primes on a die are only $2, 3, 5$, giving $P(\\text{Prime}) = \\frac{3}{6} = \\frac{1}{2}$.",
    "glossary_terms": [
      {
        "term_hi": "निश्चित व असंभव घटना",
        "term_en": "Sure & Impossible Event",
        "pronunciation_hi": "निश्-चित व अ-सं-भव घ-ट-ना",
        "definition_hi": "असंभव घटना की प्रायिकता $0$ और निश्चित घटना की प्रायिकता $1$ होती है।",
        "definition_en": "An impossible event has probability $0$; a sure event has probability $1$."
      },
      {
        "term_hi": "तस्वीर वाला पत्ता",
        "term_en": "Face Card",
        "pronunciation_hi": "तस्-वीर वा-ला पत्-ता",
        "definition_hi": "ताश के गुलाम (J), बेगम (Q) व बादशाह (K) — कुल $12$ पत्ते ($6$ लाल, $6$ काले)।",
        "definition_en": "Jack, Queen, and King cards — $12$ in total ($6$ red, $6$ black) in a 52-card deck."
      }
    ],
    "quick_check": {
      "q_hi": "52 ताश के पत्तों में से एक पत्ता निकालने पर (i) एक इक्का तथा (ii) एक लाल पत्ता आने की प्रायिकता क्या होगी?",
      "q_en": "From a 52-card deck, find the probability of drawing (i) an Ace and (ii) a Red card.",
      "answer_hi": "(i) $P(\\text{Ace}) = \\frac{4}{52} = \\frac{1}{13}$; (ii) $P(\\text{Red}) = \\frac{26}{52} = \\frac{1}{2}$।",
      "answer_en": "(i) $P(\\text{Ace}) = \\frac{1}{13}$; (ii) $P(\\text{Red}) = \\frac{1}{2}$."
    }
  },
  {
    "id": "math9-15-sec3-daily-life",
    "order": 3,
    "heading_hi": "3. दैनिक जीवन के आँकड़ों से प्रायिकता — क्रिकेट, परिवार, बीज अंकुरण व रक्त समूह",
    "heading_en": "3. Everyday Life Probability — Cricket, Families, Seeds & Blood Groups",
    "analogy_hi": "कक्षा 9 की प्रायिकता केवल सिक्कों तक सीमित नहीं है — बिहार के कृषि अनुसंधान केंद्र में **धान या सरसों के $5$ थैलों के बीजों का अंकुरण** जाँचना हो, या **गेहूँ के आटे की $11$ थैलियों** में $5\\text{ kg}$ से अधिक वजन वाली थैलियों की प्रायिकता निकालनी हो (Ex 15.1 Q11), सबका सूत्र एक ही है: **अनुकूल संख्या / कुल संख्या**!",
    "analogy_en": "Class 9 probability applies straight to real life: checking seed germination across $5$ bags in a Bihar farm, testing $11$ wheat flour bags labelled $5\\text{ kg}$ (Ex 15.1 Q11), or finding blood-group probabilities in a class of $30$ students!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "दैनिक जीवन के 5 प्रसिद्ध NCERT कक्षा 9 प्रायोगिक प्रायिकता प्रश्न",
      "title_en": "5 Classic Real-Life Empirical Probability Scenarios (NCERT Class 9)",
      "headers_hi": [
        "दैनिक जीवन का प्रयोग",
        "कुल अभिप्रयोग n(S)",
        "अनुकूल गिनती व प्रायिकता P(E)"
      ],
      "headers_en": [
        "Real-Life Experiment",
        "Total Trials n(S)",
        "Favourable Count & Probability P(E)"
      ],
      "rows": [
        {
          "cells_hi": [
            "क्रिकेट मैच (Ex 15.1 Q1)",
            "30 गेंदें खेलीं, 6 चौके मारे",
            "चौका न मारने की P = (30 − 6)/30 = 24/30 = 4/5 = 0.8"
          ],
          "cells_en": [
            "Cricket match (Ex 15.1 Q1)",
            "30 balls played, 6 fours hit",
            "P(not hitting four) = 24/30 = 4/5 = 0.8"
          ]
        },
        {
          "cells_hi": [
            "2 बच्चों वाले परिवार (Ex 15.1 Q2)",
            "1500 परिवार (2 लड़की: 475, 1 लड़की: 814, 0 लड़की: 211)",
            "P(2 लड़की) = 19/60; P(1 लड़की) = 407/750; P(0 लड़की) = 211/1500"
          ],
          "cells_en": [
            "Families with 2 children (Q2)",
            "1500 families (475, 814, 211)",
            "P(2 girls) = 19/60; P(1 girl) = 407/750; P(0) = 211/1500"
          ]
        },
        {
          "cells_hi": [
            "आटे की 11 थैलियाँ (Ex 15.1 Q11)",
            "11 थैलियाँ (5.00 kg से अधिक वजन वाली = 7 थैलियाँ)",
            "P(वजन > 5 kg) = 7/11 (ध्यान दें: ठीक 5.00 kg शामिल नहीं!)"
          ],
          "cells_en": [
            "11 Wheat flour bags (Q11)",
            "11 bags (strictly > 5.00 kg = 7 bags)",
            "P(weight > 5 kg) = 7/11 (note: exact 5.00 kg excluded!)"
          ]
        },
        {
          "cells_hi": [
            "30 छात्रों का रक्त समूह (Q13)",
            "30 विद्यार्थी (AB रक्त समूह वाले = 3 विद्यार्थी)",
            "P(रक्त समूह AB) = 3/30 = 1/10 = 0.1"
          ],
          "cells_en": [
            "Blood group of 30 students (Q13)",
            "30 students (blood group AB = 3)",
            "P(blood group AB) = 3/30 = 1/10 = 0.1"
          ]
        },
        {
          "cells_hi": [
            "बीज अंकुरण (Ex 15.1 Q8/उदा. 8)",
            "5 थैले (40 से अधिक बीज: 3 थैले; 49 बीज: 0 थैले; >35 बीज: 5 थैले)",
            "P(>40) = 3/5; P(49) = 0/5 = 0; P(>35) = 5/5 = 1"
          ],
          "cells_en": [
            "Seed germination (5 bags)",
            "5 bags (>40: 3 bags; 49: 0; >35: 5)",
            "P(>40) = 3/5; P(49) = 0; P(>35) = 5/5 = 1"
          ]
        }
      ]
    },
    "concept_md_hi": "### ध्यान देने योग्य 2 बारीक शब्द: \"से अधिक ($>$)\" बनाम \"कम-से-कम ($\\ge$)\"\n- **Ex 15.1 Q11 (आटे की 11 थैलियाँ):** वजन हैं $4.97, 5.05, 5.08, 5.03, 5.00, 5.06, 5.08, 4.98, 5.04, 5.07, 5.00\\text{ kg}$।\n  - प्रश्न पूछता है: **$5\\text{ kg}$ से अधिक** ($> 5.00$) आटा होने की प्रायिकता।\n  - यहाँ ठीक $5.00\\text{ kg}$ वाली दोनों थैलियाँ **शामिल नहीं** होंगी! केवल $7$ थैलियाँ ($5.05, 5.08, 5.03, 5.06, 5.08, 5.04, 5.07$) $5\\text{ kg}$ से अधिक हैं $\\implies P = \\mathbf{\\frac{7}{11}}$!\n- जबकि **\"कम-से-कम $5\\text{ kg}$ ($\\ge 5.00$)\"** पूछा जाता तो $5.00$ वाली दोनों थैलियाँ जुड़कर $\\frac{9}{11}$ बनता!",
    "concept_md_en": "### Watch Strict Inequality: \"More Than ($>$)\" vs \"At Least ($\\ge$)\"\n- In Ex 15.1 Q11 ($11$ flour bags), **more than $5\\text{ kg}$** strictly excludes exact $5.00\\text{ kg}$ bags, leaving $7$ bags $\\implies P = \\mathbf{\\frac{7}{11}}$.",
    "exam_tip_hi": "अंत में हमेशा अपने सभी परस्पर अपवर्जी उत्तरों को जोड़कर जाँचें: यदि उनका योग ठीक **$1$** आ रहा है (जैसे Q2 में $\\frac{475 + 814 + 211}{1500} = 1$), तो आपकी गणना 100% सटीक है!",
    "exam_tip_en": "Sum all mutually exclusive probabilities in a multi-part table question — if they add to exactly $1$, your work is 100% error-free!",
    "glossary_terms": [
      {
        "term_hi": "अनुकूल परिणाम",
        "term_en": "Favourable Outcomes",
        "pronunciation_hi": "अ-नु-कूल प-रि-णाम",
        "definition_hi": "वे अभिप्रयोग जिनमें वांछित घटना $E$ वास्तव में घटित हुई हो।",
        "definition_en": "Those trials or outcomes in which the desired event $E$ actually occurs."
      },
      {
        "term_hi": "सरलतम भिन्न",
        "term_en": "Lowest Form Fraction",
        "pronunciation_hi": "स-रल-तम भिन्-न",
        "definition_hi": "अंश व हर को उनके म.स.प. (HCF) से भाग देकर प्राप्त संक्षिप्त रूप (जैसे $\\frac{24}{30} = \\frac{4}{5}$)।",
        "definition_en": "Reduced fraction obtained by dividing numerator and denominator by their HCF."
      }
    ],
    "quick_check": {
      "q_hi": "एक क्रिकेट मैच में एक महिला बल्लेबाज खेली गई $30$ गेंदों में $6$ बार चौका मारती है। चौका **न** मारे जाने की प्रायिकता क्या होगी?",
      "q_en": "A batter hits $6$ boundaries in $30$ balls. Find the probability that she did NOT hit a boundary.",
      "answer_hi": "चौका न लगने की गेंदें $= 30 - 6 = 24 \\implies P = \\frac{24}{30} = \\frac{4}{5} = 0.8$।",
      "answer_en": "Non-boundary balls $= 24 \\implies P = \\frac{24}{30} = \\frac{4}{5} = 0.8$."
    }
  },
  {
    "id": "math9-15-sec4-method",
    "order": 4,
    "heading_hi": "4. सारणी आधारित प्रायिकता प्रश्न हल करने की 3-चरण त्रुटि-मुक्त विधि",
    "heading_en": "4. 3-Step Error-Free Method for Frequency-Table Probability Problems",
    "analogy_hi": "सारणी वाले बड़े प्रश्नों (जैसे $2400$ परिवारों की आय व वाहनों की सारणी — Ex 15.1 Q5) को देखकर घबराएँ नहीं! केवल सही पंक्ति (Row) और सही स्तंभ (Column) का **प्रतिच्छेद अंक** उठाएँ और कुल संख्या $2400$ से भाग दे दें!",
    "analogy_en": "Never get intimidated by big survey tables (like $2400$ families in Ex 15.1 Q5)! Simply locate the intersecting cell of the right row and column, divide by total $2400$, and reduce to lowest terms!",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "सारणी आधारित प्रायिकता प्रश्न हल करने के 3 सटीक चरण",
      "title_en": "3-Step Strategy for Table-Based Probability Problems",
      "direction": "TB",
      "steps": [
        {
          "id": "m15s1",
          "label_hi": "चरण 1: कुल अभिप्रयोग n(S) स्पष्ट लिखें",
          "label_en": "Step 1: State Total Trials n(S) Clearly",
          "detail_hi": "जैसे कुल गेंदें = 30, कुल परिवार = 1500 या 2400, कुल विद्यार्थी = 90 या 30।",
          "detail_en": "E.g. total balls = 30, total families = 1500 or 2400, total students = 90 or 30.",
          "accent": "indigo"
        },
        {
          "id": "m15s2",
          "label_hi": "चरण 2: प्रश्न के शब्दों (\"कम-से-कम\", \"अधिक-से-अधिक\", \"ठीक\") से n(E) गिनें",
          "label_en": "Step 2: Count n(E) Carefully (\"at least\", \"at most\", \"exactly\")",
          "detail_hi": "अधिक-से-अधिक 1 वाहन = (0 वाहन + 1 वाहन) के परिवारों को जोड़ें!",
          "detail_en": "\"At most 1 vehicle\" means sum of (0 vehicle + 1 vehicle) counts!",
          "accent": "emerald"
        },
        {
          "id": "m15s3",
          "label_hi": "चरण 3: P(E) = n(E)/n(S) लिखें, सरलतम भिन्न करें व सीमा 0 ≤ P ≤ 1 जाँचें",
          "label_en": "Step 3: Compute P(E) = n(E)/n(S), Simplify & Check 0 ≤ P ≤ 1",
          "detail_hi": "उत्तर कभी 1 से बड़ा न हो; संभव हो तो सरलतम भिन्न व दशमलव दोनों लिखें।",
          "detail_en": "Confirm result is in [0, 1] and simplified cleanly.",
          "accent": "amber"
        }
      ],
      "edges": [
        {
          "from": "m15s1",
          "to": "m15s2"
        },
        {
          "from": "m15s2",
          "to": "m15s3"
        }
      ]
    },
    "concept_md_hi": "### Ex 15.1 Q7 (200 विद्यार्थियों का सांख्यिकी मत सर्वेक्षण)\n- $200$ विद्यार्थियों में से $135$ सांख्यिकी पसंद करते हैं और $65$ पसंद नहीं करते।\n- (i) पसंद करने की प्रायिकता $= \\frac{135}{200} = \\mathbf{\\frac{27}{40}} = 0.675$।\n- (ii) पसंद न करने की प्रायिकता $= \\frac{65}{200} = \\mathbf{\\frac{13}{40}} = 0.325$।\n- **जाँच:** $\\frac{27}{40} + \\frac{13}{40} = \\frac{40}{40} = 1$!",
    "concept_md_en": "### Ex 15.1 Q7 (Survey of 200 Students on Statistics)\n- $135$ like Statistics ($P = \\frac{135}{200} = \\frac{27}{40}$) and $65$ dislike it ($P = \\frac{65}{200} = \\frac{13}{40}$). Sum $= 1$!",
    "exam_tip_hi": "हमेशा याद रखें: \"अधिक-से-अधिक $1$\" का अर्थ $0$ और $1$ दोनों होता है, तथा \"कम-से-कम $1$\" का अर्थ $1, 2, 3, \\dots$ सब होता है!",
    "exam_tip_en": "Always distinguish: \"at most $1$\" includes $0$ and $1$; \"at least $1$\" includes $1$ and everything above!",
    "glossary_terms": [
      {
        "term_hi": "परस्पर अपवर्जी घटनाएँ",
        "term_en": "Mutually Exclusive Events",
        "pronunciation_hi": "प-रस्-पर अ-प-वर्-जी घ-ट-ना-एँ",
        "definition_hi": "ऐसी घटनाएँ जो एक ही अभिप्रयोग में एक साथ घटित न हो सकें (जैसे सिक्के पर चित और पट)।",
        "definition_en": "Events that cannot happen simultaneously in the same trial (e.g. Head and Tail)."
      },
      {
        "term_hi": "कम-से-कम व अधिक-से-अधिक",
        "term_en": "At Least & At Most",
        "pronunciation_hi": "कम-से-कम व अ-धिक-से-अ-धिक",
        "definition_hi": "\"कम-से-कम $k$\" अर्थात् $\\ge k$, तथा \"अधिक-से-अधिक $k$\" अर्थात् $\\le k$।",
        "definition_en": "\"At least $k$\" means $\\ge k$; \"at most $k$\" means $\\le k$."
      }
    ],
    "quick_check": {
      "q_hi": "तीन सिक्कों को एक साथ $200$ बार उछालने पर $2$ चित $72$ बार आते हैं (Ex 15.1 Q4)। $2$ चित आने की प्रायिकता ज्ञात करें।",
      "q_en": "Three coins are tossed $200$ times and $2$ heads occur $72$ times (Ex 15.1 Q4). Find the probability of getting $2$ heads.",
      "answer_hi": "$P(\\text{2 Heads}) = \\frac{72}{200} = \\frac{9}{25} = 0.36$।",
      "answer_en": "$P(\\text{2 Heads}) = \\frac{72}{200} = \\frac{9}{25} = 0.36$."
    }
  },
  {
    "id": "math9-15-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (NCERT/SCERT बिहार) के संपूर्ण अभ्यास हल एवं मुख्य उदाहरण",
    "heading_en": "5. Complete NCERT/SCERT Bihar Textbook Exercise Solutions & Key Examples",
    "analogy_hi": "NCERT कक्षा 9 की प्रश्नावली 15.1 के सभी मुख्य प्रश्नों (Q1 से Q13) और प्रमुख उदाहरणों के सटीक हल नीचे तालिका में दिए गए हैं।",
    "analogy_en": "All major NCERT Class 9 Exercise 15.1 problems (Q1–Q13) and key textbook examples are compiled below.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "NCERT/SCERT बिहार अध्याय 15 (Ex 15.1) संपूर्ण अभ्यास हल तालिका",
      "title_en": "NCERT/SCERT Bihar Ch 15 (Ex 15.1) Complete Exercise Solutions",
      "headers_hi": [
        "प्रश्नावली / प्रश्न",
        "प्रयोग व मुख्य आँकड़े",
        "सटीक अंतिम उत्तर"
      ],
      "headers_en": [
        "Exercise / Question",
        "Experiment & Key Data",
        "Exact Final Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "Ex 15.1 Q1 (क्रिकेट चौका)",
            "30 गेंदों में 6 चौके ⇒ 24 में चौका नहीं",
            "P(चौका नहीं) = 24/30 = 4/5 = 0.8"
          ],
          "cells_en": [
            "Ex 15.1 Q1 (Cricket boundary)",
            "6 fours in 30 balls ⇒ 24 non-fours",
            "P(no boundary) = 24/30 = 4/5 = 0.8"
          ]
        },
        {
          "cells_hi": [
            "Ex 15.1 Q2 (1500 परिवार)",
            "2 लड़कियाँ: 475; 1 लड़की: 814; 0 लड़की: 211",
            "(i) 19/60, (ii) 407/750, (iii) 211/1500; योग = 1"
          ],
          "cells_en": [
            "Ex 15.1 Q2 (1500 families)",
            "2 girls: 475; 1 girl: 814; 0 girls: 211",
            "(i) 19/60, (ii) 407/750, (iii) 211/1500; sum = 1"
          ]
        },
        {
          "cells_hi": [
            "Ex 15.1 Q3 (अगस्त जन्ममाह)",
            "40 विद्यार्थियों में अगस्त में जन्मे = 6",
            "P(अगस्त) = 6/40 = 3/20 = 0.15"
          ],
          "cells_en": [
            "Ex 15.1 Q3 (August birth)",
            "6 out of 40 students born in August",
            "P(August) = 6/40 = 3/20 = 0.15"
          ]
        },
        {
          "cells_hi": [
            "Ex 15.1 Q4 (3 सिक्के 200 बार)",
            "2 चित आने की बारंबारता = 72",
            "P(2 चित) = 72/200 = 9/25 = 0.36"
          ],
          "cells_en": [
            "Ex 15.1 Q4 (3 coins 200 times)",
            "2 heads occurred 72 times",
            "P(2 heads) = 72/200 = 9/25 = 0.36"
          ]
        },
        {
          "cells_hi": [
            "Ex 15.1 Q5 (2400 परिवार वाहन)",
            "आय 10000–13000 व ठीक 2 वाहन: 29; ≥16000 व 1 वाहन: 579",
            "(i) 29/2400; (ii) 579/2400 = 193/800; (iii) 1/240; (iv) 1/96; (v) 1031/1200"
          ],
          "cells_en": [
            "Ex 15.1 Q5 (2400 families)",
            "Income-vehicle 2-way survey table",
            "(i) 29/2400; (ii) 193/800; (iii) 1/240; (iv) 1/96; (v) 1031/1200"
          ]
        },
        {
          "cells_hi": [
            "Ex 15.1 Q6 (90 विद्यार्थी अंक)",
            "<20% अंक: 7 विद्यार्थी; ≥60% अंक: 15 + 8 = 23",
            "(i) 7/90; (ii) 23/90"
          ],
          "cells_en": [
            "Ex 15.1 Q6 (90 students marks)",
            "<20% marks: 7; ≥60% marks: 15 + 8 = 23",
            "(i) 7/90; (ii) 23/90"
          ]
        },
        {
          "cells_hi": [
            "Ex 15.1 Q7 (सांख्यिकी मत)",
            "200 छात्र: पसंद = 135, नापसंद = 65",
            "(i) 27/40; (ii) 13/40"
          ],
          "cells_en": [
            "Ex 15.1 Q7 (Statistics opinion)",
            "200 students: 135 like, 65 dislike",
            "(i) 27/40; (ii) 13/40"
          ]
        },
        {
          "cells_hi": [
            "Ex 15.1 Q8 (40 इंजीनियर दूरी)",
            "<7 km: 9; ≥7 km: 31; ≤0.5 km: 0",
            "(i) 9/40; (ii) 31/40; (iii) 0/40 = 0"
          ],
          "cells_en": [
            "Ex 15.1 Q8 (40 engineers)",
            "<7 km: 9; ≥7 km: 31; ≤0.5 km: 0",
            "(i) 9/40; (ii) 31/40; (iii) 0"
          ]
        },
        {
          "cells_hi": [
            "Ex 15.1 Q11 (11 आटा थैलियाँ)",
            "5.00 kg से अधिक वजन वाली = 7 थैलियाँ",
            "P(वजन > 5 kg) = 7/11"
          ],
          "cells_en": [
            "Ex 15.1 Q11 (11 flour bags)",
            "Strictly > 5.00 kg = 7 bags",
            "P(weight > 5 kg) = 7/11"
          ]
        },
        {
          "cells_hi": [
            "Ex 15.1 Q12 (SO2 सांद्रता)",
            "30 दिनों में 0.12–0.16 अंतराल में = 2 दिन",
            "P = 2/30 = 1/15"
          ],
          "cells_en": [
            "Ex 15.1 Q12 (SO2 concentration)",
            "2 out of 30 days in 0.12–0.16",
            "P = 2/30 = 1/15"
          ]
        },
        {
          "cells_hi": [
            "Ex 15.1 Q13 (रक्त समूह AB)",
            "30 छात्रों में AB समूह = 3 छात्र",
            "P(AB) = 3/30 = 1/10 = 0.1"
          ],
          "cells_en": [
            "Ex 15.1 Q13 (Blood group AB)",
            "3 out of 30 students have AB",
            "P(AB) = 3/30 = 1/10 = 0.1"
          ]
        }
      ]
    },
    "concept_md_hi": "### NCERT उदाहरण 4 (टेलिफोन निर्देशिका के 200 नंबर — इकाई अंक)\n- यदि $200$ टेलिफोन नंबरों के इकाई अंक की सारणी में अंक $6$ की बारंबारता $14$ हो, तो $P(\\text{unit digit } 6) = \\frac{14}{200} = 0.07$।\n- **NCERT उदाहरण 5 (मौसम पूर्वानुमान):** $250$ दिनों में से $175$ दिन पूर्वानुमान सही रहा $\\implies P(\\text{Correct}) = \\frac{175}{250} = 0.7$ और $P(\\text{Incorrect}) = 1 - 0.7 = 0.3$!",
    "concept_md_en": "### Key NCERT Examples: Telephone Directory & Weather Forecast\n- **Example 4:** Digit $6$ appearing $14$ times in $200$ numbers gives $P = \\frac{14}{200} = 0.07$.\n- **Example 5:** Weather forecast accurate on $175$ of $250$ days gives $P(\\text{correct}) = 0.7$ and $P(\\text{incorrect}) = 0.3$.",
    "exam_tip_hi": "Ex 15.1 Q1 (क्रिकेट), Q2 (1500 परिवार), Q4 (3 सिक्के 200 बार) और Q11 (11 आटा थैलियाँ) बिहार बोर्ड कक्षा 9 की वार्षिक परीक्षा के सबसे लोकप्रिय सवाल हैं!",
    "exam_tip_en": "Ex 15.1 Q1, Q2, Q4, and Q11 are top annual-exam favourites in BSEB Class 9!",
    "glossary_terms": [
      {
        "term_hi": "बारंबारता सारणी",
        "term_en": "Frequency Table",
        "pronunciation_hi": "बा-रं-बा-र-ता सा-र-णी",
        "definition_hi": "किसी प्रयोग के प्रत्येक परिणाम के घटित होने की संख्या दर्शाने वाली तालिका।",
        "definition_en": "Table listing how many times each outcome occurred during an experiment."
      },
      {
        "term_hi": "यादृच्छिक चयन",
        "term_en": "Random Selection",
        "pronunciation_hi": "या-दृच्-छिक च-यन",
        "definition_hi": "बिना किसी पक्षपात के आँख बंद कर कोई एक वस्तु या व्यक्ति चुनना।",
        "definition_en": "Picking an item or individual without bias so every choice has an equal chance."
      }
    ],
    "quick_check": {
      "q_hi": "एक मौसम केंद्र के $250$ लगातार दिनों के पूर्वानुमानों में से $175$ बार पूर्वानुमान सही रहे। किसी दिन पूर्वानुमान **सही न होने** की प्रायिकता क्या होगी?",
      "q_en": "Out of $250$ consecutive weather forecasts, $175$ were correct. Find the probability that a forecast was NOT correct.",
      "answer_hi": "गलत दिन $= 250 - 175 = 75 \\implies P = \\frac{75}{250} = \\frac{3}{10} = 0.3$।",
      "answer_en": "Incorrect days $= 75 \\implies P = \\frac{75}{250} = 0.3$."
    }
  },
  {
    "id": "math9-15-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड कक्षा 9 वार्षिक परीक्षा प्रश्न बैंक एवं मॉडल प्रश्नोत्तर",
    "heading_en": "6. BSEB Class 9 Annual Exam Question Bank & Model Q&A",
    "analogy_hi": "प्रायिकता में पूरे 6/6 अंक लाना सबसे आसान है — नीचे वार्षिक परीक्षा में बार-बार आने वाले वस्तुनिष्ठ व लघु/दीर्घ प्रश्नों का प्रश्न बैंक है।",
    "analogy_en": "Probability offers the easiest full marks in Class 9 Math. Revise this annual-exam model bank below.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB कक्षा 9 वार्षिक परीक्षा — अध्याय 15 (प्रायिकता) प्रश्न बैंक",
      "title_en": "BSEB Class 9 Annual Exam — Chapter 15 Model Question Bank",
      "headers_hi": [
        "मॉडल प्रश्न (अंक)",
        "मुख्य नियम / गणना",
        "सटीक उत्तर"
      ],
      "headers_en": [
        "Model Question (Marks)",
        "Rule / Calculation",
        "Exact Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "निश्चित घटना व असंभव घटना की प्रायिकता (1M)",
            "मानक नियम: 0 ≤ P(E) ≤ 1",
            "निश्चित = 1; असंभव = 0"
          ],
          "cells_en": [
            "Probability of sure & impossible events (1M)",
            "Standard bounds: 0 ≤ P(E) ≤ 1",
            "Sure = 1; Impossible = 0"
          ]
        },
        {
          "cells_hi": [
            "यदि P(E) = 0.08 हो तो P(E नहीं) (1M)",
            "1 − 0.08",
            "0.92"
          ],
          "cells_en": [
            "If P(E) = 0.08, find P(not E) (1M)",
            "1 − 0.08",
            "0.92"
          ]
        },
        {
          "cells_hi": [
            "एक पासे को फेंकने पर सम संख्या की प्रायिकता (1M)",
            "अनुकूल {2, 4, 6} = 3; कुल = 6",
            "3/6 = 1/2"
          ],
          "cells_en": [
            "Probability of an even number on a die (1M)",
            "Favourable {2, 4, 6} = 3; total = 6",
            "3/6 = 1/2"
          ]
        },
        {
          "cells_hi": [
            "30 गेंदों में 6 चौके ⇒ चौका न लगने की प्रायिकता (2M)",
            "(30 − 6)/30 = 24/30",
            "4/5 = 0.8"
          ],
          "cells_en": [
            "6 boundaries in 30 balls ⇒ P(no boundary) (2M)",
            "24/30",
            "4/5 = 0.8"
          ]
        },
        {
          "cells_hi": [
            "1500 परिवार (Ex 15.1 Q2) की तीनों प्रायिकताएँ व योग = 1 जाँच (5M)",
            "475/1500, 814/1500, 211/1500",
            "19/60, 407/750, 211/1500 (योग = 1)"
          ],
          "cells_en": [
            "1500 families (Ex 15.1 Q2) probabilities & sum check (5M)",
            "475/1500, 814/1500, 211/1500",
            "19/60, 407/750, 211/1500 (Sum = 1)"
          ]
        }
      ]
    },
    "concept_md_hi": "### त्वरित अंतिम पुनरावृत्ति सूत्र\n- $P(E) = \\frac{n(E)}{n(S)}$, $0 \\le P(E) \\le 1$, $P(E) + P(\\bar{E}) = 1$।\n- कभी भी प्रायिकता ऋणात्मक, $1$ से बड़ी, या $100\\%$ से अधिक नहीं हो सकती!",
    "concept_md_en": "### Rapid Exam-Morning Recap\n- $P(E) = \\frac{n(E)}{n(S)}$, $0 \\le P(E) \\le 1$, $P(E) + P(\\bar{E}) = 1$ — never negative or greater than $1$!",
    "exam_tip_hi": "दशमलव घटाव ध्यान से करें: $1 - 0.08 = 0.92$ (गलती से $0.2$ या $0.092$ न लिखें)!",
    "exam_tip_en": "Watch decimal subtraction: $1 - 0.08 = 0.92$ (not $0.2$ or $0.092$)!",
    "glossary_terms": [
      {
        "term_hi": "पूरक घटना नियम",
        "term_en": "Complementary Event Law",
        "pronunciation_hi": "पू-रक घ-ट-ना नि-यम",
        "definition_hi": "$P(E) + P(\\bar{E}) = 1$, जहाँ $\\bar{E}$ घटना $E$ का न घटित होना दर्शाता है।",
        "definition_en": "$P(E) + P(\\bar{E}) = 1$, where $\\bar{E}$ denotes \"not $E$\"."
      },
      {
        "term_hi": "प्रायोगिक बारंबारता",
        "term_en": "Experimental Frequency",
        "pronunciation_hi": "प्रा-यो-गिक बा-रं-बा-र-ता",
        "definition_hi": "दिए गए कुल अभिप्रयोगों में किसी घटना के घटित होने की वास्तविक संख्या।",
        "definition_en": "Actual number of times an event occurred across total trials performed."
      }
    ],
    "quick_check": {
      "q_hi": "एक थैले में $4$ लाल और $6$ नीली गेंदें हैं। एक गेंद यादृच्छया निकालने पर नीली गेंद आने की प्रायिकता क्या होगी?",
      "q_en": "A bag has $4$ red and $6$ blue balls. Find the probability of randomly drawing a blue ball.",
      "answer_hi": "कुल गेंदें $= 10 \\implies P(\\text{Blue}) = \\frac{6}{10} = \\frac{3}{5} = 0.6$।",
      "answer_en": "Total $= 10 \\implies P(\\text{Blue}) = \\frac{6}{10} = \\frac{3}{5} = 0.6$."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [
    {
      "latex": "P(E) = \\frac{n(E)}{n(S)}",
      "label_hi": "आनुभविक / प्रायोगिक प्रायिकता सूत्र",
      "label_en": "Empirical Probability Formula",
      "when_to_use_hi": "प्रत्येक प्रायिकता प्रश्न में अनुकूल अभिप्रयोग / कुल अभिप्रयोग।",
      "when_to_use_en": "Core ratio for every probability problem."
    },
    {
      "latex": "0 \\le P(E) \\le 1",
      "label_hi": "प्रायिकता की वैध सीमा",
      "label_en": "Valid Probability Range",
      "when_to_use_hi": "अमान्य प्रायिकता (ऋणात्मक या >1) पहचानने के लिए।",
      "when_to_use_en": "To identify impossible probability values in OMR MCQs."
    },
    {
      "latex": "P(E) + P(\\bar{E}) = 1",
      "label_hi": "पूरक घटना नियम",
      "label_en": "Complementary Event Law",
      "when_to_use_hi": "\"घटना न होने\" की प्रायिकता $1 - P(E)$ से निकालने हेतु।",
      "when_to_use_en": "To compute P(not E) = 1 − P(E) instantly."
    },
    {
      "latex": "P(\\text{Impossible}) = 0, \\qquad P(\\text{Sure}) = 1",
      "label_hi": "असंभव और निश्चित घटना की प्रायिकता",
      "label_en": "Impossible & Sure Event Probabilities",
      "when_to_use_hi": "OMR वस्तुनिष्ठ प्रश्नों में।",
      "when_to_use_en": "For direct OMR concept questions."
    }
  ],
  "key_dates_or_facts": [
    {
      "tag": "सभी घटनाओं का योग",
      "fact_hi": "किसी प्रयोग के सभी परस्पर अपवर्जी परिणामों की प्रायिकताओं का योग सदा 1 होता है।",
      "fact_en": "The sum of probabilities of all mutually exclusive outcomes of an experiment is always 1."
    },
    {
      "tag": "बड़े अभिप्रयोग नियम",
      "fact_hi": "जैसे-जैसे अभिप्रयोगों की संख्या बढ़ती है, आनुभविक प्रायिकता सैद्धांतिक मान (जैसे सिक्के हेतु 0.5) के समीप आती है।",
      "fact_en": "As trial count grows large, empirical probability converges toward theoretical probability (e.g. 0.5)."
    },
    {
      "tag": "ताश के 52 पत्ते",
      "fact_hi": "52 = 26 लाल (13 पान + 13 ईंट) + 26 काले (13 हुकुम + 13 चिड़ी); कुल फेस कार्ड = 12, इक्के = 4।",
      "fact_en": "52 = 26 Red + 26 Black; 12 face cards (J, Q, K), 4 Aces (not face cards)."
    },
    {
      "tag": "अधिक बनाम कम-से-कम",
      "fact_hi": "\"> 5 kg\" में ठीक 5.00 kg शामिल नहीं होता, जबकि \"≥ 5 kg\" में 5.00 kg शामिल होता है।",
      "fact_en": "\"> 5 kg\" excludes exact 5.00 kg whereas \"≥ 5 kg\" includes it."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "1 − 0.05 को गलती से 0.5 या 0.095 लिख देना।",
      "mistake_en": "Miscomputing 1 − 0.05 as 0.5 or 0.095.",
      "fix_hi": "1 को 1.00 लिखकर नीचे 0.05 जमाएँ और घटाएँ ⇒ 0.95।",
      "fix_en": "Align decimals vertically: 1.00 − 0.05 = 0.95."
    },
    {
      "mistake_hi": "Ex 15.1 Q11 (आटे की थैलियाँ) में ठीक 5.00 kg वाली थैलियों को भी \"> 5 kg\" में गिन लेना।",
      "mistake_en": "Counting exact 5.00 kg bags when asked for bags containing \"more than 5 kg\".",
      "fix_hi": "केवल 5.00 से सचमुच बड़े मान गिनें (7 थैलियाँ ⇒ 7/11)।",
      "fix_en": "Count strictly greater weights only (7 out of 11 bags ⇒ 7/11)."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "प्रायिकता सीमा, पूरक घटना, सिक्का, पासा व ताश (OMR)",
      "topic_en": "Bounds, Complement, Coins, Dice & Cards (OMR)",
      "years": [
        "2020",
        "2022",
        "2024",
        "2025"
      ],
      "expected_marks": 3
    },
    {
      "topic_hi": "NCERT Ex 15.1 के सारणी आधारित प्रश्न (क्रिकेट, 1500 परिवार, 2400 परिवार, 11 थैलियाँ)",
      "topic_en": "Frequency-Table Empirical Probability (Ex 15.1)",
      "years": [
        "2021",
        "2023",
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
  'bseb-9-math-ch15',
  2,
  'छात्र आनुभविक प्रायिकता का सूत्र समझेंगे, कक्षा में सिक्का/पासा प्रयोग कर आँकड़े एकत्र करेंगे तथा NCERT Ex 15.1 के सारणी आधारित प्रश्न हल कर सकेंगे।',
  'Students will perform live coin/die trials to compute empirical probability and solve all NCERT Ex 15.1 frequency-table problems accurately.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "कक्षा में जीवंत सिक्का-उछाल प्रयोग और प्रायिकता के स्वर्ण नियम",
    "phase_en": "Live Classroom Coin-Toss Experiment & Core Rules",
    "teacher_action_hi": "10 छात्रों से 5–5 बार सिक्का उछलवाकर कुल 50 उछालों में चित और पट की संख्या बोर्ड पर लिखें। P(H) और P(T) निकालकर दिखाएँ कि उनका योग ठीक 1 है और दोनों 0 से 1 के बीच हैं।",
    "teacher_action_en": "Have 10 students toss a coin 5 times each (50 trials), record Heads/Tails on the board, compute empirical P(H) and P(T), and verify P(H) + P(T) = 1.",
    "student_check_hi": "छात्रों से 4 मान (−0.4, 0.75, 5/4, 0) में से अमान्य प्रायिकताएँ तुरंत पहचानवाएँ।",
    "student_check_en": "Cold-call students to reject invalid probabilities from {−0.4, 0.75, 5/4, 0}."
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "Ex 15.1 के प्रमुख प्रश्न (क्रिकेट, 1500 परिवार, आटे की थैलियाँ व ताश)",
    "phase_en": "Solving Ex 15.1 (Cricket, 1500 Families, Flour Bags & Cards)",
    "teacher_action_hi": "Ex 15.1 Q1, Q2 (1500 परिवार), Q4 (3 सिक्के 200 बार) और Q11 (11 आटा थैलियाँ — > 5 kg का सूक्ष्म अंतर) बोर्ड पर हल कराएँ।",
    "teacher_action_en": "Solve Ex 15.1 Q1, Q2, Q4, and Q11 on the board, spotlighting strict inequality \"> 5 kg\" and lowest-term fraction reduction.",
    "student_check_hi": "कक्षा के 30 विद्यार्थियों के जन्ममाह या रक्त समूह से 1 त्वरित प्रायिकता प्रश्न हल करवाएँ।",
    "student_check_en": "Ask students to compute empirical probability of students born in the current month."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड सूत्र बॉक्स — अध्याय 15 (प्रायिकता)",
    "heading_en": "Blackboard Formula Box — Chapter 15 (Probability)",
    "points_hi": [
      "आनुभविक प्रायिकता P(E) = अनुकूल अभिप्रयोग / कुल अभिप्रयोग = n(E) / n(S)",
      "सीमा: 0 ≤ P(E) ≤ 1 | असंभव = 0 | निश्चित = 1",
      "पूरक नियम: P(E) + P(E नहीं) = 1 ⇒ P(E नहीं) = 1 − P(E)",
      "सभी परस्पर अपवर्जी घटनाओं की प्रायिकताओं का योग = 1"
    ],
    "points_en": [
      "Empirical Probability P(E) = Favourable trials / Total trials = n(E) / n(S)",
      "Bounds: 0 ≤ P(E) ≤ 1 | Impossible = 0 | Sure = 1",
      "Complement: P(E) + P(not E) = 1 ⇒ P(not E) = 1 − P(E)",
      "Sum of probabilities of all mutually exclusive outcomes = 1"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "100-उछाल सिक्का और लूडो पासा प्रयोगशाला",
    "title_en": "100-Trial Coin & Ludo Die Classroom Lab",
    "materials_hi": "₹1 या ₹5 का सिक्का, एक लूडो पासा और कॉपी में टेली-मार्क सारणी।",
    "materials_en": "One coin, one ludo die, and a notebook tally table.",
    "steps_hi": "जोड़ी में छात्र 50 बार सिक्का उछालकर और 60 बार पासा फेंककर बारंबारता लिखें, फिर पूरी कक्षा के आँकड़े जोड़कर देखें कि P(H) कैसे 0.50 और P(सम) कैसे 0.50 के एकदम पास पहुँच जाता है!",
    "steps_en": "Pairs perform 50 coin tosses and 60 die rolls, pool class tallies on the board, and watch empirical P(H) and P(Even) converge sharply toward 0.50!"
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "NCERT Ex 15.1 Q1, Q3, Q4 और Q7 साफ सरलतम भिन्न सहित हल करें।",
    "task_en": "Solve NCERT Ex 15.1 Q1, Q3, Q4, and Q7 reduced to lowest terms."
  },
  {
    "level": "BOARD",
    "task_hi": "Ex 15.1 Q2 (1500 परिवार — योग = 1 की जाँच सहित) और Q11 (11 आटा थैलियाँ) हल करें।",
    "task_en": "Solve Ex 15.1 Q2 (including sum = 1 check) and Q11 (11 flour bags)."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "Ex 15.1 Q5 (2400 परिवारों की द्वि-आयामी सारणी) के पाँचों भाग हल करें।",
    "task_en": "Solve all 5 sub-parts of Ex 15.1 Q5 (2400 families survey table)."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र सोचते हैं कि यदि लगातार 3 बार चित आया तो चौथी बार पट आना पक्का (100%) है।",
    "misconception_en": "Students think 3 consecutive Heads guarantee a Tail on the 4th toss.",
    "correction_hi": "स्पष्ट करें कि सिक्के की कोई याददाश्त नहीं होती — हर नया उछाल स्वतंत्र है और चित/पट की संभावना 50–50 रहती है।",
    "correction_en": "Explain that a fair coin has no memory — every toss remains independent with equal 50–50 chance."
  },
  {
    "misconception_hi": "ताश के 52 पत्तों में इक्के (Ace) को भी फेस कार्ड (तस्वीर वाला पत्ता) गिनकर 16 फेस कार्ड लिख देना।",
    "misconception_en": "Counting 4 Aces as face cards to get 16 instead of 12 face cards.",
    "correction_hi": "याद दिलाएँ: केवल गुलाम (J), बेगम (Q) और बादशाह (K) पर चेहरा बना होता है — कुल 4 × 3 = 12 फेस कार्ड।",
    "correction_en": "Remind students only Jack, Queen, and King depict portraits — strictly 12 face cards total."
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
    '10000028-0015-4000-8000-000000000001', 'bseb-9-math', 'bseb-9-math-ch15', 'आनुभविक प्रायिकता सूत्र फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2024',
    'आनुभविक प्रायिकता का सूत्र, उसकी सीमा और पूरक नियम दोहराएँ।',
    'Recall the empirical probability formula, valid range, and complement rule.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "आनुभविक प्रायिकता P(E) का सूत्र, न्यूनतम-अधिकतम मान और पूरक घटना नियम क्या हैं?",
  "front_en": "State the empirical probability formula, its bounds, and the complementary event law.",
  "back_hi": "P(E) = अनुकूल अभिप्रयोग / कुल अभिप्रयोग = n(E)/n(S)। सीमा: 0 ≤ P(E) ≤ 1 (असंभव = 0, निश्चित = 1)। पूरक नियम: P(E) + P(E नहीं) = 1।",
  "back_en": "P(E) = favourable trials / total trials = n(E)/n(S); 0 ≤ P(E) ≤ 1 (impossible = 0, sure = 1); P(E) + P(not E) = 1.",
  "pronunciation_hi": "आ-नु-भ-विक प्रा-यिक-ता · पू-रक घ-ट-ना",
  "mnemonic_hi": "ट्रिक: ऊपर अनुकूल, नीचे कुल — मान सदा 0 से 1 के भीतर!",
  "mnemonic_en": "Tip: Favourable over Total — always stays inside [0, 1]!",
  "formula_latex": "P(E) = \\frac{n(E)}{n(S)}, \\quad 0 \\le P(E) \\le 1, \\quad P(E) + P(\\bar{E}) = 1"
}$json$::jsonb,
    true
  ),
  (
    '10000028-0015-4000-8000-000000000002', 'bseb-9-math', 'bseb-9-math-ch15', 'ताश व पासा मान फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2023',
    'एक पासे और 52 ताश के पत्तों की मुख्य प्रायिकताएँ याद करें।',
    'Recall key probabilities for a single die and a 52-card deck.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "एक पासे पर अभाज्य संख्या, तथा 52 पत्तों में (1) इक्का, (2) तस्वीर वाला पत्ता (Face Card) की प्रायिकता बताएँ।",
  "front_en": "Give probabilities of (a) a prime on a die, (b) an Ace, and (c) a Face Card from 52 cards.",
  "back_hi": "पासे पर अभाज्य {2,3,5} ⇒ 3/6 = 1/2। 52 पत्तों में इक्का = 4/52 = 1/13; फेस कार्ड (J,Q,K) = 12/52 = 3/13।",
  "back_en": "Prime on die {2,3,5} ⇒ 3/6 = 1/2. From 52 cards: Ace = 4/52 = 1/13; Face card = 12/52 = 3/13.",
  "pronunciation_hi": "अ-भाज्-य संख्-या · तस्-वीर वा-ले पत्-ते",
  "mnemonic_hi": "1 अभाज्य नहीं है और इक्का फेस कार्ड नहीं है — दो सबसे बड़े OMR जाल!",
  "mnemonic_en": "1 is NOT prime and Ace is NOT a face card — two biggest OMR traps!",
  "formula_latex": "P(\\text{Prime}) = \\frac{1}{2}, \\quad P(\\text{Ace}) = \\frac{1}{13}, \\quad P(\\text{Face}) = \\frac{3}{13}"
}$json$::jsonb,
    true
  ),
  (
    '10000028-0015-4000-8000-000000000003', 'bseb-9-math', 'bseb-9-math-ch15', 'प्रायिकता घटना-मान मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2024',
    'दैनिक व मानक घटना (स्तंभ A) को उसकी सटीक प्रायिकता (स्तंभ B) से मिलाएँ:',
    'Match each event (Column A) with its exact probability (Column B):',
    NULL, NULL,
    'NCERT Ex 15.1 और मानक घटना नियमों का उपयोग करें।', 'Apply NCERT Ex 15.1 and standard probability rules.',
    'असंभव = 0; 30 गेंदों में 6 चौके न मारना = 4/5; 30 छात्रों में 3 AB = 1/10; 11 थैलियों में 7 (>5 kg) = 7/11।', 'Impossible = 0; no boundary = 4/5; blood group AB = 1/10; flour > 5 kg = 7/11.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "प्रत्येक घटना को उसके सही प्रायिकता मान से जोड़ें",
  "instruction_en": "Match each event with its exact probability",
  "pairs": [
    {
      "id": "m9-15-mp1",
      "left_hi": "पासे पर अंक 7 आना (असंभव घटना)",
      "left_en": "Rolling a 7 on a standard die",
      "right_hi": "0",
      "right_en": "0"
    },
    {
      "id": "m9-15-mp2",
      "left_hi": "30 गेंदों में 6 चौके ⇒ चौका न लगना",
      "left_en": "6 fours in 30 balls ⇒ no boundary",
      "right_hi": "24/30 = 4/5",
      "right_en": "24/30 = 4/5"
    },
    {
      "id": "m9-15-mp3",
      "left_hi": "30 छात्रों में 3 का रक्त समूह AB",
      "left_en": "3 of 30 students having blood group AB",
      "right_hi": "3/30 = 1/10",
      "right_en": "3/30 = 1/10"
    },
    {
      "id": "m9-15-mp4",
      "left_hi": "11 आटा थैलियों में 7 का वजन > 5 kg",
      "left_en": "7 of 11 flour bags weighing > 5 kg",
      "right_hi": "7/11",
      "right_en": "7/11"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000028-0015-4000-8000-000000000004', 'bseb-9-math', 'bseb-9-math-ch15', 'प्रायिकता पैमाना चित्र नामांकन लैब', 'PRACTICE', 'DIAGRAM_LABEL', 'FOUNDATION', 'BSEB 2024',
    'प्रायिकता के 0 से 1 संख्या-रेखा पैमाने पर बिंदु (1), (2) और (3) को सही घटना प्रकार से पहचानें:',
    'Identify points (1), (2), and (3) on the probability scale from 0 to 1:',
    NULL, NULL,
    'बायाँ सिरा 0 (असंभव), ठीक मध्य 0.5 (समसंभावी) और दायाँ सिरा 1 (निश्चित घटना) है।', 'Left end is 0 (impossible), midpoint is 0.5 (equally likely), and right end is 1 (sure event).',
    '(1) असंभव घटना (P = 0), (2) समसंभावी घटना (P = 0.5), (3) निश्चित घटना (P = 1)।', '(1) Impossible event (P = 0), (2) Equally likely event (P = 0.5), (3) Sure event (P = 1).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "DIAGRAM_LABEL",
  "instruction_hi": "संख्या-रेखा के तीनों प्रमुख प्रायिकता बिंदुओं (1), (2), (3) का नाम चुनें",
  "instruction_en": "Select the exact event types for points (1), (2), and (3)",
  "diagram": {
    "type": "SVG_DIAGRAM",
    "title_hi": "प्रायिकता का [0, 1] पैमाना पहचानें",
    "title_en": "Identify the [0, 1] Probability Scale",
    "caption_hi": "किसी भी घटना की प्रायिकता इन तीनों मुख्य बिंदुओं के बीच स्थित होती है।",
    "caption_en": "Every probability sits along this 0 to 1 benchmark line.",
    "viewBox": "0 0 560 200",
    "elements": [
      {
        "kind": "line",
        "x1": 70,
        "y1": 105,
        "x2": 490,
        "y2": 105,
        "stroke": "#1E3A8A",
        "strokeWidth": 4
      },
      {
        "kind": "circle",
        "cx": 70,
        "cy": 105,
        "r": 8,
        "fill": "#DC2626"
      },
      {
        "kind": "circle",
        "cx": 280,
        "cy": 105,
        "r": 8,
        "fill": "#D97706"
      },
      {
        "kind": "circle",
        "cx": 490,
        "cy": 105,
        "r": 8,
        "fill": "#047857"
      },
      {
        "kind": "label",
        "x": 70,
        "y": 140,
        "text_hi": "P = 0",
        "text_en": "P = 0",
        "fill": "#DC2626",
        "fontSize": 13,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "label",
        "x": 280,
        "y": 140,
        "text_hi": "P = 1/2 (0.5)",
        "text_en": "P = 1/2 (0.5)",
        "fill": "#D97706",
        "fontSize": 13,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "label",
        "x": 490,
        "y": 140,
        "text_hi": "P = 1",
        "text_en": "P = 1",
        "fill": "#047857",
        "fontSize": 13,
        "anchor": "middle",
        "bold": true
      }
    ]
  },
  "hotspots": [
    {
      "id": "m9-15-h1",
      "x": 70,
      "y": 105,
      "label_code": "1",
      "answer_hi": "असंभव घटना (Impossible Event)",
      "answer_en": "Impossible Event",
      "options_hi": [
        "असंभव घटना (Impossible Event)",
        "समसंभावी घटना",
        "निश्चित घटना (Sure Event)"
      ],
      "options_en": [
        "Impossible Event",
        "Equally Likely Event",
        "Sure Event"
      ]
    },
    {
      "id": "m9-15-h2",
      "x": 280,
      "y": 105,
      "label_code": "2",
      "answer_hi": "समसंभावी घटना (50-50 Chance)",
      "answer_en": "Equally Likely Event (50-50)",
      "options_hi": [
        "असंभव घटना (Impossible Event)",
        "समसंभावी घटना (50-50 Chance)",
        "निश्चित घटना (Sure Event)"
      ],
      "options_en": [
        "Impossible Event",
        "Equally Likely Event (50-50)",
        "Sure Event"
      ]
    },
    {
      "id": "m9-15-h3",
      "x": 490,
      "y": 105,
      "label_code": "3",
      "answer_hi": "निश्चित घटना (Sure Event)",
      "answer_en": "Sure Event",
      "options_hi": [
        "असंभव घटना (Impossible Event)",
        "समसंभावी घटना",
        "निश्चित घटना (Sure Event)"
      ],
      "options_en": [
        "Impossible Event",
        "Equally Likely Event",
        "Sure Event"
      ]
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000028-0015-4000-8000-000000000005', 'bseb-9-math', 'bseb-9-math-ch15', 'प्रायिकता सीमा वाक्य निर्माण', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB 2023',
    'आनुभविक प्रायिकता की सीमा के नियम को सही क्रम में सजाएँ:',
    'Arrange the range rule of empirical probability in exact order:',
    NULL, NULL,
    '"किसी घटना की" से शुरू करके "होती है" पर समाप्त करें।', 'Start with "किसी घटना की" and finish with "होती है".',
    'सटीक कथन: "किसी घटना की प्रायिकता शून्य और एक के बीच होती है"।', 'Exact rule: "किसी घटना की प्रायिकता शून्य और एक के बीच होती है".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "प्रायिकता की सीमा का सिद्धांत वाक्य बनाएँ",
  "prompt_en": "Construct the probability range law",
  "grammar_formula": "विषय (किसी घटना की प्रायिकता) + सीमा (शून्य और एक के बीच) + क्रिया",
  "tokens": [
    "किसी",
    "घटना",
    "की",
    "प्रायिकता",
    "शून्य",
    "और",
    "एक",
    "के",
    "बीच",
    "होती",
    "है"
  ],
  "distractors": [
    "ऋणात्मक",
    "दस"
  ],
  "correct_sentence": "किसी घटना की प्रायिकता शून्य और एक के बीच होती है",
  "pronunciation_hi": "कि-सी घ-ट-ना की प्रा-यिक-ता शून्-य औ-र ए-क के बी-च हो-ती है"
}$json$::jsonb,
    true
  ),
  (
    '10000028-0015-4000-8000-000000000006', 'bseb-9-math', 'bseb-9-math-ch15', 'आटा थैली सख्त असमानता जाँच लैब', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2025',
    'आटे की 11 थैलियों पर 5 kg अंकित है और वास्तविक वजन (kg में) हैं: 4.97, 5.05, 5.08, 5.03, 5.00, 5.06, 5.08, 4.98, 5.04, 5.07, 5.00 (Ex 15.1 Q11)। "5 kg से अधिक" आटा होने की प्रायिकता पर चार छात्रों के हल में से 100% सही चुनें:',
    'Eleven flour bags labelled 5 kg weigh (in kg): 4.97, 5.05, 5.08, 5.03, 5.00, 5.06, 5.08, 4.98, 5.04, 5.07, 5.00 (Ex 15.1 Q11). Select the 100% correct probability for "more than 5 kg":',
    NULL, NULL,
    '"5 kg से अधिक" का अर्थ > 5.00 kg है — ठीक 5.00 kg वाली दोनों थैलियाँ नहीं गिनी जाएँगी।', '"More than 5 kg" means strictly > 5.00 kg — exclude exact 5.00 kg bags.',
    '5.00 kg से अधिक वजन वाली केवल 7 थैलियाँ (5.05, 5.08, 5.03, 5.06, 5.08, 5.04, 5.07) हैं ⇒ P = 7/11।', 'Exactly 7 bags exceed 5.00 kg ⇒ P = 7/11.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "कक्षा 9 जाँच लैब: आटे की 11 थैलियों में \"> 5 kg\" की प्रायिकता (Ex 15.1 Q11)",
  "scene_title_en": "Class 9 Audit Lab: Probability of \"> 5 kg\" Flour Bag (Ex 15.1 Q11)",
  "prompt_hi": "किस छात्र ने \"5 kg से अधिक\" की सही गिनती की?",
  "prompt_en": "Which student counted \"strictly more than 5 kg\" accurately?",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "5.00 kg वाली दोनों थैलियों को भी जोड़कर 9/11 लिख दिया।",
      "label_en": "Included both 5.00 kg bags to write 9/11."
    },
    {
      "id": "c2",
      "icon": "PenTool",
      "label_hi": "केवल 4.97 व 4.98 गिनकर 2/11 लिख दिया।",
      "label_en": "Counted underweight bags only and wrote 2/11."
    },
    {
      "id": "c3",
      "icon": "Sigma",
      "label_hi": "ठीक 5.00 kg को छोड़कर 5.00 से बड़ी 7 थैलियाँ गिनीं ⇒ P = 7/11 प्राप्त किया।",
      "label_en": "Excluded exact 5.00 kg and counted 7 bags strictly above 5.00 kg ⇒ P = 7/11."
    },
    {
      "id": "c4",
      "icon": "List",
      "label_hi": "अलग-अलग मान 5.08 को एक ही बार गिनकर 6/11 लिख दिया।",
      "label_en": "Counted repeated weight 5.08 only once to write 6/11."
    }
  ],
  "correct_choice_id": "c3"
}$json$::jsonb,
    true
  ),
  (
    '10000028-0015-4000-8000-000000000007', 'bseb-9-math', 'bseb-9-math-ch15', 'असंभव घटना की प्रायिकता', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'किसी असंभव (Impossible) घटना की प्रायिकता कितनी होती है?',
    'What is the probability of an impossible event?',
    $json$[{"key":"A","text_hi":"$0$","text_en":"$0$"},{"key":"B","text_hi":"$1$","text_en":"$1$"},{"key":"C","text_hi":"$-1$","text_en":"$-1$"},{"key":"D","text_hi":"$0.5$","text_en":"$0.5$"}]$json$::jsonb, 'A',
    'असंभव घटना एक बार भी घटित नहीं होती ($n(E) = 0$)।', 'An impossible event occurs in $0$ trials.',
    'असंभव घटना के लिए $P(E) = \frac{0}{n} = 0$।', 'For an impossible event, $P(E) = 0$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000028-0015-4000-8000-000000000008', 'bseb-9-math', 'bseb-9-math-ch15', 'अमान्य प्रायिकता पहचान', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2025',
    'निम्नलिखित में से कौन-सी संख्या किसी घटना की प्रायिकता **नहीं** हो सकती?',
    'Which of the following numbers CANNOT be the probability of an event?',
    $json$[{"key":"A","text_hi":"$\\frac{3}{5}$","text_en":"$\\frac{3}{5}$"},{"key":"B","text_hi":"$1.4$","text_en":"$1.4$"},{"key":"C","text_hi":"$25\\%$","text_en":"$25\\%$"},{"key":"D","text_hi":"$0.01$","text_en":"$0.01$"}]$json$::jsonb, 'B',
    'प्रायिकता का मान कभी $1$ से बड़ा नहीं हो सकता।', 'Probability can never exceed $1$.',
    'चूँकि $0 \le P(E) \le 1$, अतः $1.4 > 1$ किसी घटना की प्रायिकता नहीं हो सकता।', 'Since $1.4 > 1$, it cannot be a probability.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000028-0015-4000-8000-000000000009', 'bseb-9-math', 'bseb-9-math-ch15', 'पूरक घटना गणना', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    'यदि किसी खेल में आपके जीतने की प्रायिकता $0.73$ है, तो हारने की प्रायिकता क्या होगी?',
    'If your probability of winning a game is $0.73$, what is your probability of losing?',
    $json$[{"key":"A","text_hi":"$0.37$","text_en":"$0.37$"},{"key":"B","text_hi":"$0.17$","text_en":"$0.17$"},{"key":"C","text_hi":"$0.27$","text_en":"$0.27$"},{"key":"D","text_hi":"$0.33$","text_en":"$0.33$"}]$json$::jsonb, 'C',
    '$1 - 0.73$ घटाएँ।', 'Compute $1 - 0.73$.',
    '$P(\text{Lose}) = 1 - 0.73 = 0.27$।', '$P(\text{Lose}) = 1 - 0.73 = 0.27$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000028-0015-4000-8000-000000000010', 'bseb-9-math', 'bseb-9-math-ch15', 'Ex 15.1 Q1 क्रिकेट चौका न मारना', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    'एक क्रिकेट मैच में एक बल्लेबाज $30$ गेंदों में $6$ बार चौका मारती है। चौका **न** मारे जाने की प्रायिकता क्या होगी?',
    'In a cricket match, a batter hits a boundary $6$ times out of $30$ balls. The probability she did NOT hit a boundary is:',
    $json$[{"key":"A","text_hi":"$\\frac{1}{5}$","text_en":"$\\frac{1}{5}$"},{"key":"B","text_hi":"$\\frac{3}{5}$","text_en":"$\\frac{3}{5}$"},{"key":"C","text_hi":"$\\frac{2}{5}$","text_en":"$\\frac{2}{5}$"},{"key":"D","text_hi":"$\\frac{4}{5}$","text_en":"$\\frac{4}{5}$"}]$json$::jsonb, 'D',
    '$30 - 6 = 24$ गेंदों पर चौका नहीं लगा; $\frac{24}{30}$ को सरल करें।', 'Simplify $\frac{30 - 6}{30} = \frac{24}{30}$.',
    '$P = \frac{24}{30} = \frac{4}{5}$।', '$P = \frac{24}{30} = \frac{4}{5}$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000028-0015-4000-8000-000000000011', 'bseb-9-math', 'bseb-9-math-ch15', 'Ex 15.1 Q4 तीन सिक्के 200 बार', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2022',
    'तीन सिक्कों को एक साथ $200$ बार उछाला गया और ठीक $2$ चित $72$ बार आए। $2$ चित आने की प्रायिकता है:',
    'Three coins were tossed $200$ times simultaneously and $2$ heads came up $72$ times. The probability of $2$ heads is:',
    $json$[{"key":"A","text_hi":"$\\frac{9}{25}$","text_en":"$\\frac{9}{25}$"},{"key":"B","text_hi":"$\\frac{7}{25}$","text_en":"$\\frac{7}{25}$"},{"key":"C","text_hi":"$\\frac{18}{25}$","text_en":"$\\frac{18}{25}$"},{"key":"D","text_hi":"$\\frac{11}{25}$","text_en":"$\\frac{11}{25}$"}]$json$::jsonb, 'A',
    '$\frac{72}{200}$ के अंश व हर को $8$ से भाग दें।', 'Divide numerator and denominator of $\frac{72}{200}$ by $8$.',
    '$P = \frac{72}{200} = \frac{9}{25} = 0.36$।', '$P = \frac{72}{200} = \frac{9}{25}$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000028-0015-4000-8000-000000000012', 'bseb-9-math', 'bseb-9-math-ch15', 'एक पासे पर अभाज्य संख्या', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2023',
    'एक निष्पक्ष पासे को एक बार फेंकने पर एक अभाज्य संख्या आने की प्रायिकता होगी:',
    'On throwing a fair die once, the probability of getting a prime number is:',
    $json$[{"key":"A","text_hi":"$\\frac{1}{3}$","text_en":"$\\frac{1}{3}$"},{"key":"B","text_hi":"$\\frac{1}{2}$","text_en":"$\\frac{1}{2}$"},{"key":"C","text_hi":"$\\frac{2}{3}$","text_en":"$\\frac{2}{3}$"},{"key":"D","text_hi":"$\\frac{1}{6}$","text_en":"$\\frac{1}{6}$"}]$json$::jsonb, 'B',
    'पासे पर अभाज्य संख्याएँ केवल $2, 3, 5$ हैं ($1$ अभाज्य नहीं है)।', 'Primes on a die are $2, 3, 5$ ($3$ out of $6$).',
    '$P(\text{Prime}) = \frac{3}{6} = \frac{1}{2}$।', '$P(\text{Prime}) = \frac{3}{6} = \frac{1}{2}$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000028-0015-4000-8000-000000000013', 'bseb-9-math', 'bseb-9-math-ch15', '52 पत्तों में तस्वीर वाला पत्ता', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2024',
    '52 ताश के पत्तों की अच्छी तरह फेंटी गई गड्डी से एक पत्ता निकालने पर एक तस्वीर वाला पत्ता (Face Card) प्राप्त होने की प्रायिकता है:',
    'From a well-shuffled deck of 52 cards, the probability of drawing a face card is:',
    $json$[{"key":"A","text_hi":"$\\frac{1}{13}$","text_en":"$\\frac{1}{13}$"},{"key":"B","text_hi":"$\\frac{4}{13}$","text_en":"$\\frac{4}{13}$"},{"key":"C","text_hi":"$\\frac{3}{13}$","text_en":"$\\frac{3}{13}$"},{"key":"D","text_hi":"$\\frac{3}{26}$","text_en":"$\\frac{3}{26}$"}]$json$::jsonb, 'C',
    'कुल $12$ फेस कार्ड (J, Q, K) होते हैं; $\frac{12}{52}$ को सरल करें।', 'There are $12$ face cards; simplify $\frac{12}{52}$.',
    '$P = \frac{12}{52} = \frac{3}{13}$।', '$P = \frac{12}{52} = \frac{3}{13}$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000028-0015-4000-8000-000000000014', 'bseb-9-math', 'bseb-9-math-ch15', 'प्रायोगिक सिक्का उछाल (500 बार)', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2025',
    'दो सिक्कों को $500$ बार उछालने पर $2$ चित $105$ बार और $1$ चित $275$ बार आते हैं। कोई भी चित **न** आने की प्रायिकता क्या होगी?',
    'Two coins are tossed $500$ times: $2$ heads occur $105$ times and $1$ head $275$ times. Find the probability of getting NO head:',
    $json$[{"key":"A","text_hi":"$0.21$","text_en":"$0.21$"},{"key":"B","text_hi":"$0.55$","text_en":"$0.55$"},{"key":"C","text_hi":"$0.76$","text_en":"$0.76$"},{"key":"D","text_hi":"$0.24$","text_en":"$0.24$"}]$json$::jsonb, 'D',
    'शेष अभिप्रयोग $= 500 - (105 + 275) = 120$; $\frac{120}{500}$ निकालें।', 'Remaining trials $= 500 - 380 = 120$; compute $\frac{120}{500}$.',
    '$P(\text{0 Heads}) = \frac{120}{500} = 0.24$।', '$P(\text{0 Heads}) = \frac{120}{500} = 0.24$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000028-0015-4000-8000-000000000015', 'bseb-9-math', 'bseb-9-math-ch15', 'Exam Pool: Ex 15.1 Q13 रक्त समूह AB', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2024',
    'कक्षा 9 के $30$ विद्यार्थियों में से $3$ विद्यार्थियों का रक्त समूह $AB$ है। यादृच्छया चुने गए विद्यार्थी का रक्त समूह $AB$ होने की प्रायिकता होगी:',
    'In a class of $30$ students, $3$ have blood group $AB$. The probability that a randomly selected student has blood group $AB$ is:',
    $json$[{"key":"A","text_hi":"$\\frac{1}{10}$","text_en":"$\\frac{1}{10}$"},{"key":"B","text_hi":"$\\frac{3}{10}$","text_en":"$\\frac{3}{10}$"},{"key":"C","text_hi":"$\\frac{1}{3}$","text_en":"$\\frac{1}{3}$"},{"key":"D","text_hi":"$\\frac{9}{10}$","text_en":"$\\frac{9}{10}$"}]$json$::jsonb, 'A',
    '$\frac{3}{30}$ को सरलतम भिन्न में लिखें।', 'Simplify $\frac{3}{30}$.',
    '$P(AB) = \frac{3}{30} = \frac{1}{10} = 0.1$।', '$P(AB) = \frac{3}{30} = \frac{1}{10}$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000028-0015-4000-8000-000000000016', 'bseb-9-math', 'bseb-9-math-ch15', 'Exam Pool: Ex 15.1 Q7 सांख्यिकी सर्वेक्षण', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2023',
    '$200$ विद्यार्थियों के सर्वेक्षण में $135$ सांख्यिकी पसंद करते हैं और $65$ नहीं करते। सांख्यिकी पसंद करने वाले विद्यार्थी के चुने जाने की प्रायिकता है:',
    'In a survey of $200$ students, $135$ like Statistics and $65$ dislike it. Probability that a chosen student likes Statistics is:',
    $json$[{"key":"A","text_hi":"$\\frac{13}{40}$","text_en":"$\\frac{13}{40}$"},{"key":"B","text_hi":"$\\frac{27}{40}$","text_en":"$\\frac{27}{40}$"},{"key":"C","text_hi":"$\\frac{23}{40}$","text_en":"$\\frac{23}{40}$"},{"key":"D","text_hi":"$\\frac{3}{4}$","text_en":"$\\frac{3}{4}$"}]$json$::jsonb, 'B',
    '$\frac{135}{200}$ को $5$ से काटें।', 'Divide numerator and denominator of $\frac{135}{200}$ by $5$.',
    '$P = \frac{135}{200} = \frac{27}{40}$।', '$P = \frac{135}{200} = \frac{27}{40}$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000028-0015-4000-8000-000000000017', 'bseb-9-math', 'bseb-9-math-ch15', 'Exam Pool: Ex 15.1 Q6 अंक तालिका', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2022',
    '$90$ विद्यार्थियों की गणित परीक्षा में $15$ छात्रों ने $60$–$70$ अंक और $8$ छात्रों ने $70$ या अधिक अंक पाए। किसी छात्र के $60$ या उससे अधिक अंक पाने की प्रायिकता होगी:',
    'Among $90$ students, $15$ scored $60$–$70$ and $8$ scored $70$ or above. Find the probability of scoring $60$ or above:',
    $json$[{"key":"A","text_hi":"$\\frac{15}{90}$","text_en":"$\\frac{15}{90}$"},{"key":"B","text_hi":"$\\frac{8}{90}$","text_en":"$\\frac{8}{90}$"},{"key":"C","text_hi":"$\\frac{23}{90}$","text_en":"$\\frac{23}{90}$"},{"key":"D","text_hi":"$\\frac{67}{90}$","text_en":"$\\frac{67}{90}$"}]$json$::jsonb, 'C',
    '$60$ या अधिक में दोनों वर्ग ($15 + 8$) जुड़ेंगे।', 'Add both upper intervals: $15 + 8 = 23$ out of $90$.',
    '$P = \frac{15 + 8}{90} = \frac{23}{90}$।', '$P = \frac{23}{90}$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000028-0015-4000-8000-000000000018', 'bseb-9-math', 'bseb-9-math-ch15', 'Exam Pool: सभी प्रारंभिक घटनाओं का योग', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2025',
    'यदि किसी प्रयोग की तीन परस्पर अपवर्जी व संपूर्ण घटनाओं की प्रायिकताएँ $0.28$, $0.47$ और $p$ हैं, तो $p$ का मान क्या होगा?',
    'If the probabilities of all three mutually exclusive and exhaustive outcomes of an experiment are $0.28$, $0.47$, and $p$, find $p$:',
    $json$[{"key":"A","text_hi":"$0.75$","text_en":"$0.75$"},{"key":"B","text_hi":"$0.35$","text_en":"$0.35$"},{"key":"C","text_hi":"$0.15$","text_en":"$0.15$"},{"key":"D","text_hi":"$0.25$","text_en":"$0.25$"}]$json$::jsonb, 'D',
    'तीनों प्रायिकताओं का योग $1$ होता है: $0.28 + 0.47 + p = 1$।', 'Sum all three to $1$: $0.28 + 0.47 + p = 1$.',
    '$p = 1 - 0.75 = 0.25$।', '$p = 1 - 0.75 = 0.25$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000028-0015-4000-8000-000000000019', 'bseb-9-math', 'bseb-9-math-ch15', 'लघु उत्तरीय (2 अंक): Ex 15.1 Q1 व Q4 प्रायोगिक प्रायिकता', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2024',
    'एक मौसम केंद्र के रिकार्ड के अनुसार पिछले $250$ लगातार दिनों में किए गए मौसम पूर्वानुमानों में से $175$ बार उसके पूर्वानुमान सही रहे हैं। (i) किसी दिए हुए दिन पर पूर्वानुमान के सही होने तथा (ii) सही न होने की प्रायिकता ज्ञात कीजिए।',
    'Out of $250$ consecutive weather forecasts by a meteorological station, $175$ were correct. Find the probability that on a given day the forecast was (i) correct and (ii) not correct.',
    NULL, NULL,
    'कुल दिन $= 250$; सही $= 175$; गलत $= 250 - 175 = 75$।', 'Total days $= 250$; correct $= 175$; incorrect $= 75$.',
    NULL, NULL,
    '1. **कुल अभिप्रयोग:** $n(S) = 250$ दिन। सही पूर्वानुमान वाले दिन $= 175$।
   $$P(\text{Correct}) = \frac{175}{250} = \frac{7}{10} = \mathbf{0.7}$$
2. **सही न होने की प्रायिकता (पूरक नियम से):**
   $$P(\text{Not Correct}) = 1 - 0.7 = \mathbf{0.3} \quad \left(\frac{75}{250} = \frac{3}{10}\right)$$', '1. **Correct forecast:** $P(\text{Correct}) = \frac{175}{250} = \frac{7}{10} = \mathbf{0.7}$.
2. **Incorrect forecast:** $P(\text{Not Correct}) = 1 - 0.7 = \mathbf{0.3}$ (or $\frac{75}{250} = \frac{3}{10}$).',
    $json$[{"cue_hi":"P(सही) = 175/250 = 7/10 = 0.7","cue_en":"P(correct) = 175/250 = 0.7"},{"cue_hi":"P(गलत) = 1 − 0.7 = 0.3 (योग = 1)","cue_en":"P(incorrect) = 1 − 0.7 = 0.3"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"सूत्र लिखकर P(सही) = 175/250 = 0.7 निकालना","criterion_en":"Writing formula and computing P(correct) = 175/250 = 0.7"},{"step_no":2,"marks":1,"criterion_hi":"पूरक नियम या 75/250 से P(गलत) = 0.3 प्राप्त करना","criterion_en":"Obtaining P(not correct) = 0.3 cleanly"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000028-0015-4000-8000-000000000020', 'bseb-9-math', 'bseb-9-math-ch15', 'दीर्घ उत्तरीय (5 अंक): 1500 परिवारों का सर्वेक्षण (Ex 15.1 Q2)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2025',
    'दो बच्चों वाले $1500$ परिवारों का यादृच्छया चयन किया गया जिनमें $475$ परिवारों में $2$ लड़कियाँ, $814$ परिवारों में $1$ लड़की और $211$ परिवारों में कोई लड़की नहीं है। यादृच्छया चुने गए परिवार में (i) $2$ लड़कियाँ, (ii) $1$ लड़की, (iii) कोई लड़की न होने की प्रायिकता ज्ञात कीजिए तथा जाँच कीजिए कि इन प्रायिकताओं का योग $1$ है (Ex 15.1 Q2)।',
    '$1500$ families with $2$ children were selected randomly: $475$ have $2$ girls, $814$ have $1$ girl, and $211$ have $0$ girls. Find the probability of a randomly chosen family having (i) $2$ girls, (ii) $1$ girl, (iii) no girl, and verify that the sum of these probabilities is $1$ (Ex 15.1 Q2).',
    NULL, NULL,
    'प्रत्येक संख्या को कुल $1500$ से भाग देकर सरलतम भिन्न बनाएँ और अंत में तीनों को जोड़कर $1$ सिद्ध करें।', 'Divide each frequency by $1500$, simplify each fraction, and verify their sum equals $1$.',
    NULL, NULL,
    '1. **कुल अभिप्रयोग:** चुने गए कुल परिवारों की संख्या $n(S) = 1500$।
2. **(i) $2$ लड़कियाँ होने की प्रायिकता ($E_1$):** ($25$ से भाग देने पर)
   $$P(E_1) = \frac{475}{1500} = \frac{19}{60}$$
3. **(ii) $1$ लड़की होने की प्रायिकता ($E_2$) तथा (iii) कोई लड़की न होने की प्रायिकता ($E_3$):**
   $$P(E_2) = \frac{814}{1500} = \frac{407}{750}, \qquad P(E_3) = \frac{211}{1500}$$
4. **तीनों प्रायिकताओं के योगफल की जाँच:**
   $$P(E_1) + P(E_2) + P(E_3) = \frac{475}{1500} + \frac{814}{1500} + \frac{211}{1500} = \frac{475 + 814 + 211}{1500} = \frac{1500}{1500} = \mathbf{1}$$ (सत्यापित)', '1. **Total families:** $n(S) = 1500$.
2. **(i) 2 girls:** $P(E_1) = \frac{475}{1500} = \frac{19}{60}$.
3. **(ii) 1 girl & (iii) no girl:** $P(E_2) = \frac{814}{1500} = \frac{407}{750}$, $P(E_3) = \frac{211}{1500}$.
4. **Sum Verification:** $\frac{475 + 814 + 211}{1500} = \frac{1500}{1500} = \mathbf{1}$ (Verified).',
    $json$[{"cue_hi":"कुल परिवार = 1500; P(2 लड़की) = 475/1500 = 19/60","cue_en":"P(2 girls) = 475/1500 = 19/60"},{"cue_hi":"P(1 लड़की) = 814/1500 = 407/750; P(0 लड़की) = 211/1500","cue_en":"P(1 girl) = 407/750; P(0) = 211/1500"},{"cue_hi":"तीनों का योग = (475 + 814 + 211)/1500 = 1500/1500 = 1","cue_en":"Sum = 1500/1500 = 1 (Verified)"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"कुल परिवार n(S) = 1500 तथा प्रायिकता का सूत्र लिखना","criterion_en":"Stating total n(S) = 1500 and the probability formula"},{"step_no":2,"marks":1.5,"criterion_hi":"P(2 लड़कियाँ) = 19/60 तथा P(1 लड़की) = 407/750 सरलतम भिन्न में निकालना","criterion_en":"Computing simplified fractions P(2 girls) = 19/60 & P(1 girl) = 407/750"},{"step_no":3,"marks":1,"criterion_hi":"P(कोई लड़की नहीं) = 211/1500 ज्ञात करना","criterion_en":"Computing P(no girl) = 211/1500"},{"step_no":4,"marks":1.5,"criterion_hi":"तीनों प्रायिकताओं का योग 1500/1500 = 1 सत्यापित करना","criterion_en":"Verifying the sum equals 1500/1500 = 1"}]$json$::jsonb,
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
