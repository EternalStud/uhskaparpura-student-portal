-- =============================================================================
-- Students of Bihar (9-12) — BSEB Class 10 Mathematics (Code 110) — Part 2 (Ch 9–15)
-- Subject ID: bseb-10-math (BSEB Code 110)
-- Covers: Ch 9 Some Applications of Trigonometry, Ch 10 Circles, Ch 11 Constructions (NEW),
--         Ch 12 Areas Related to Circles, Ch 13 Surface Areas and Volumes, Ch 14 Statistics,
--         Ch 15 Probability (7 Chapters, 7 Notes x 6 Sections, 7 Lesson Plans, 140 Questions)
-- Deterministic UUID Namespace: 10000021-0009..0015-4000-8000-0000000000XX
-- 100% Idempotent (ON CONFLICT DO UPDATE) · Verified against QUALITY_CHECKLIST.md
-- =============================================================================

-- -----------------------------------------------------------------------------
-- 1. CHAPTERS CATALOG UPSERT
-- -----------------------------------------------------------------------------

INSERT INTO public.chapters (
  id, subject_id, chapter_no, title_en, title_hi, summary_en, summary_hi, bseb_weightage_marks, estimated_mins, is_published
) VALUES
  ('bseb-10-math-ch9', 'bseb-10-math', 9, 'Some Applications of Trigonometry', 'त्रिकोणमिति के कुछ अनुप्रयोग', 'Heights and distances using line of sight, angles of elevation and depression, standard angles (30°, 45°, 60°), and two-triangle 5-mark BSEB board problems.', 'दृष्टि रेखा, उन्नयन एवं अवनमन कोण, मानक कोण (30°, 45°, 60°) तथा मीनार, पुल, पेड़ व भवन की ऊँचाई एवं दूरी पर आधारित 5-अंकीय BSEB प्रश्न।', 8, 22, true),
  ('bseb-10-math-ch10', 'bseb-10-math', 10, 'Circles', 'वृत्त', 'Tangent and secant to a circle, Theorem 10.1 (radius perpendicular to tangent at point of contact), Theorem 10.2 (equal tangents from an external point), and cyclic/circumscribed proofs.', 'वृत्त की स्पर्श रेखा एवं छेदक रेखा, प्रमेय 10.1 (त्रिज्या स्पर्श रेखा पर लंब होती है), प्रमेय 10.2 (बाह्य बिंदु से स्पर्श रेखाओं की लंबाई बराबर होती है) एवं संकेंद्रित वृत्त व चतुर्भुज प्रमेय।', 6, 20, true),
  ('bseb-10-math-ch11', 'bseb-10-math', 11, 'Constructions', 'रचनाएँ', 'Geometrical constructions using ruler and compass only: dividing a line segment in ratio m:n, constructing a similar triangle for scale factors <1 and >1, and drawing pairs of tangents from an external point or at a given inclination.', 'केवल पटरी और परकार से ज्यामितीय रचनाएँ — रेखाखंड का m:n अनुपात में विभाजन, समरूप त्रिभुज की रचना (स्केल गुणक <1 व >1), तथा बाह्य बिंदु व दिए गए कोण पर वृत्त की स्पर्श रेखा युग्म की रचना (BSEB 5 अंक पक्का!)।', 5, 22, true),
  ('bseb-10-math-ch12', 'bseb-10-math', 12, 'Areas Related to Circles', 'वृत्तों से संबंधित क्षेत्रफल', 'Circumference and area of a circle, semicircle perimeter, circular ring, wheel revolutions, arc length, sector and quadrant area, clock-hand sectors, minor/major segments, and shaded regions.', 'वृत्त की परिधि व क्षेत्रफल, अर्धवृत्त की परिमिति, वलय (Ring), पहिए के चक्कर, चाप की लंबाई, त्रिज्यखंड, चतुर्थांश, घड़ी की सुई, लघु/दीर्घ वृत्तखंड तथा छायांकित भाग का क्षेत्रफल।', 6, 22, true),
  ('bseb-10-math-ch13', 'bseb-10-math', 13, 'Surface Areas and Volumes', 'पृष्ठीय क्षेत्रफल और आयतन', 'Surface areas and volumes of cube, cuboid, cylinder, cone, sphere, hemisphere, combinations of solids (capsule, tent, toy), conversion of solids by melting/recasting, and frustum of a cone (bucket/glass).', 'घन, घनाभ, बेलन, शंकु, गोला व अर्धगोला के पृष्ठीय क्षेत्रफल और आयतन, ठोसों का संयोजन (कैप्सूल, तंबू, खिलौना), पिघलाकर रूपांतरण (आयतन संरक्षण) तथा शंकु का छिन्नक (बाल्टी/गिलास — 5-अंकीय BSEB प्रश्न)।', 8, 26, true),
  ('bseb-10-math-ch14', 'bseb-10-math', 14, 'Statistics', 'सांख्यिकी', 'Mean of grouped data (Direct, Assumed Mean, Step-Deviation methods), Mode, Median (including missing frequencies), empirical relation 3 Median = Mode + 2 Mean, and cumulative frequency curves (Ogives).', 'वर्गीकृत आँकड़ों का माध्य (प्रत्यक्ष, कल्पित माध्य व पग-विचलन विधियाँ), बहुलक, माध्यक (अज्ञात बारंबारता x, y सहित), अनुभवजन्य संबंध 3 माध्यक = बहुलक + 2 माध्य तथा संचयी बारंबारता वक्र (तोरण / Ogive)।', 10, 24, true),
  ('bseb-10-math-ch15', 'bseb-10-math', 15, 'Probability', 'प्रायिकता', 'Classical probability P(E), range 0 <= P(E) <= 1, complementary events P(E) + P(not E) = 1, sure and impossible events, coins, single and double dice, 52 playing cards (suits and 12 face cards), and bags of coloured balls.', 'सैद्धांतिक प्रायिकता P(E), सीमा 0 <= P(E) <= 1, पूरक घटना P(E) + P(E-bar) = 1, निश्चित व असंभव घटनाएँ, सिक्के (1, 2, 3), पासे (1 व 2), ताश की 52 पत्ती गड्डी (रंग, सूट व 12 तस्वीर वाले पत्ते) तथा थैले से गेंद निकालना।', 6, 18, true)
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
-- CHAPTER 9: BSEB-10-MATH-CH9 — Some Applications of Trigonometry
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-math-ch9',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: त्रिकोणमिति के कुछ अनुप्रयोग (ऊँचाई एवं दूरी)",
  "title_en": "30-Second Mindmap: Some Applications of Trigonometry (Heights & Distances)",
  "read_time_seconds": 30,
  "central_node": {
    "id": "m9-root",
    "label_hi": "ऊँचाई एवं दूरी (Heights & Distances)",
    "label_en": "Heights & Distances",
    "subtitle_hi": "समकोण त्रिभुज + tan 30°, 45°, 60° = 5 अंक पक्के!",
    "subtitle_en": "Right Triangle + tan 30°, 45°, 60° = Guaranteed 5 Marks!"
  },
  "branches": [
    {
      "id": "m9-b1",
      "label_hi": "1. दृष्टि रेखा व दो मुख्य कोण",
      "label_en": "1. Line of Sight & Two Angles",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "m9-b1a",
          "label_hi": "उन्नयन कोण (Elevation): ऊपर देखने पर क्षैतिज के ऊपर",
          "label_en": "Angle of Elevation: Looking UP above horizontal"
        },
        {
          "id": "m9-b1b",
          "label_hi": "अवनमन कोण (Depression): नीचे देखने पर क्षैतिज के नीचे",
          "label_en": "Angle of Depression: Looking DOWN below horizontal"
        },
        {
          "id": "m9-b1c",
          "label_hi": "एकांतर अंतःकोण नियम: अवनमन कोण = उन्नयन कोण",
          "label_en": "Alternate interior angles: Depression = Elevation"
        }
      ]
    },
    {
      "id": "m9-b2",
      "label_hi": "2. तीन जादुई अनुपात (Master Ratios)",
      "label_en": "2. Three Master Ratios",
      "color": "#047857",
      "formula_latex": "\\tan 30^\\circ = \\frac{1}{\\sqrt{3}},\\quad \\tan 45^\\circ = 1,\\quad \\tan 60^\\circ = \\sqrt{3}",
      "children": [
        {
          "id": "m9-b2a",
          "label_hi": "लंब व आधार हों → tan θ (90% प्रश्नों में!)",
          "label_en": "Height & base given → use tan θ (90% problems!)"
        },
        {
          "id": "m9-b2b",
          "label_hi": "सीढ़ी/पतंग की डोर (कर्ण) हो → sin θ या cos θ",
          "label_en": "Ladder/kite string (hypotenuse) → use sin θ or cos θ"
        }
      ]
    },
    {
      "id": "m9-b3",
      "label_hi": "3. विशेष BSEB शॉर्टकट नियम",
      "label_en": "3. High-Speed BSEB Shortcuts",
      "color": "#B45309",
      "formula_latex": "\\theta = 45^\\circ \\implies h = x; \\quad \\alpha + \\beta = 90^\\circ \\implies h = \\sqrt{ab}",
      "children": [
        {
          "id": "m9-b3a",
          "label_hi": "45° पर मीनार की ऊँचाई = छाया की लंबाई (h = x)",
          "label_en": "At 45°, tower height equals shadow length (h = x)"
        },
        {
          "id": "m9-b3b",
          "label_hi": "पूरक कोण (α + β = 90°) पर ऊँचाई h = √(ab)",
          "label_en": "Complementary angles (α + β = 90°) → h = √(ab)"
        }
      ]
    },
    {
      "id": "m9-b4",
      "label_hi": "4. 5-अंकीय चित्र-निर्माण सूत्र",
      "label_en": "4. 5-Mark Diagram Strategy",
      "color": "#7C3AED",
      "children": [
        {
          "id": "m9-b4a",
          "label_hi": "दो-त्रिभुज प्रश्न: दोनों समकोण त्रिभुजों से 2 समीकरण बनाएँ",
          "label_en": "Two-triangle problem: write 2 right-triangle equations"
        },
        {
          "id": "m9-b4b",
          "label_hi": "पेड़ टूटने का सवाल: कुल ऊँचाई = खड़ा भाग + टूटा कर्ण (h + l)",
          "label_en": "Broken tree: total height = standing + bent hypotenuse (h + l)"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "math9-sec1-angles",
    "order": 1,
    "heading_hi": "1. दृष्टि रेखा, उन्नयन कोण और अवनमन कोण को बिहार के जीवन से समझें",
    "heading_en": "1. Understand Line of Sight, Elevation & Depression from Everyday Bihar",
    "analogy_hi": "मान लीजिए आप पटना के **गाँधी मैदान** में खड़े होकर दूर बने **पटना गोलघर** के शिखर को देख रहे हैं। आपकी आँख से सीधे सामने जाने वाली काल्पनिक रेखा **क्षैतिज स्तर (Horizontal Level)** है, और आँख से गोलघर की चोटी तक जाने वाली सीधी रेखा **दृष्टि रेखा (Line of Sight)** है। आपको सिर **ऊपर** उठाना पड़ा — इसलिए जो कोण बना, वह **उन्नयन कोण (Angle of Elevation)** है! अब उल्टा सोचिए: यदि आप गोलघर की छत पर चढ़कर नीचे गाँधी मैदान में खड़ी अपनी साइकिल को देखें, तो सिर **नीचे** झुकाना पड़ेगा — क्षैतिज स्तर से नीचे बना यही कोण **अवनमन कोण (Angle of Depression)** कहलाता है!",
    "analogy_en": "Imagine standing in **Gandhi Maidan, Patna** and looking up at the top of **Patna Golghar**. The imaginary level ray straight ahead from your eyes is the **Horizontal Level**, and the ray from your eye to the dome peak is the **Line of Sight**. Raising your head forms the **Angle of Elevation**. Now climb to the top of Golghar and look down at your bicycle below — lowering your gaze below the horizontal forms the **Angle of Depression**!",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "उन्नयन कोण (Elevation) एवं अवनमन कोण (Depression) का एकांतर संबंध",
      "title_en": "Angle of Elevation & Angle of Depression — Alternate Interior Equality",
      "caption_hi": "ऊपर की क्षैतिज रेखा और भूमि (क्षैतिज) समांतर हैं, इसलिए एकांतर अंतःकोण नियम से अवनमन कोण θ = उन्नयन कोण θ होता है।",
      "caption_en": "Because the upper horizontal line and the ground are parallel, alternate interior angles guarantee Angle of Depression θ = Angle of Elevation θ.",
      "viewBox": "0 0 640 280",
      "elements": [
        {
          "kind": "line",
          "x1": 60,
          "y1": 230,
          "x2": 580,
          "y2": 230,
          "stroke": "#334155",
          "strokeWidth": 2.5
        },
        {
          "kind": "rect",
          "x": 470,
          "y": 60,
          "width": 42,
          "height": 170,
          "fill": "#E2E8F0",
          "stroke": "#1E3A8A",
          "strokeWidth": 2.5
        },
        {
          "kind": "line",
          "x1": 240,
          "y1": 60,
          "x2": 512,
          "y2": 60,
          "stroke": "#D97706",
          "strokeWidth": 2,
          "dashed": true
        },
        {
          "kind": "line",
          "x1": 120,
          "y1": 230,
          "x2": 470,
          "y2": 60,
          "stroke": "#059669",
          "strokeWidth": 3
        },
        {
          "kind": "rect",
          "x": 454,
          "y": 214,
          "width": 16,
          "height": 16,
          "fill": "none",
          "stroke": "#1E3A8A",
          "strokeWidth": 2
        },
        {
          "kind": "path",
          "d": "M 178 230 A 58 58 0 0 0 172 204",
          "fill": "none",
          "stroke": "#1E3A8A",
          "strokeWidth": 2.5
        },
        {
          "kind": "path",
          "d": "M 412 60 A 58 58 0 0 0 418 86",
          "fill": "none",
          "stroke": "#D97706",
          "strokeWidth": 2.5
        },
        {
          "kind": "circle",
          "cx": 120,
          "cy": 230,
          "r": 5,
          "fill": "#DC2626"
        },
        {
          "kind": "circle",
          "cx": 470,
          "cy": 60,
          "r": 5,
          "fill": "#1E3A8A"
        },
        {
          "kind": "label",
          "x": 120,
          "y": 254,
          "text_hi": "A (प्रेक्षक)",
          "text_en": "A (Observer)",
          "fill": "#DC2626",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 492,
          "y": 254,
          "text_hi": "B (पाद)",
          "text_en": "B (Foot)",
          "fill": "#1E3A8A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 492,
          "y": 46,
          "text_hi": "C (मीनार शिखर)",
          "text_en": "C (Tower Top)",
          "fill": "#1E3A8A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 265,
          "y": 126,
          "text_hi": "दृष्टि रेखा (कर्ण)",
          "text_en": "Line of Sight (Hypotenuse)",
          "fill": "#059669",
          "fontSize": 13,
          "anchor": "end",
          "bold": true
        },
        {
          "kind": "label",
          "x": 222,
          "y": 218,
          "text_hi": "उन्नयन कोण θ",
          "text_en": "Elevation θ",
          "fill": "#1E3A8A",
          "fontSize": 13,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "label",
          "x": 356,
          "y": 80,
          "text_hi": "अवनमन कोण θ",
          "text_en": "Depression θ",
          "fill": "#D97706",
          "fontSize": 13,
          "anchor": "end",
          "bold": true
        },
        {
          "kind": "label",
          "x": 545,
          "y": 150,
          "text_hi": "ऊँचाई h",
          "text_en": "Height h",
          "fill": "#1E3A8A",
          "fontSize": 13,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "label",
          "x": 300,
          "y": 252,
          "text_hi": "क्षैतिज दूरी x (आधार)",
          "text_en": "Horizontal Distance x (Base)",
          "fill": "#334155",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        }
      ]
    },
    "concept_md_hi": "### ऊँचाई एवं दूरी के 4 आधारभूत सिद्धांत\n1. **क्षैतिज स्तर (Horizontal Level):** प्रेक्षक की आँख से भूमि के समांतर खींची गई सीधी रेखा।\n2. **दृष्टि रेखा (Line of Sight):** प्रेक्षक की आँख को देखी जाने वाली वस्तु के बिंदु से मिलाने वाली रेखा।\n3. **उन्नयन कोण ($\\theta$):** जब वस्तु क्षैतिज स्तर से **ऊपर** हो, तो दृष्टि रेखा और क्षैतिज रेखा के बीच का कोण।\n4. **अवनमन कोण ($\\theta$):** जब वस्तु क्षैतिज स्तर से **नीचे** हो, तो क्षैतिज रेखा से नीचे दृष्टि रेखा तक बना कोण।\n\n**स्वर्ण नियम (Z-आकार एकांतर कोण):** क्योंकि ऊपर की क्षैतिज रेखा भूमि के समांतर होती है, इसलिए किसी बिंदु $C$ से $A$ का अवनमन कोण ठीक उतना ही होता है जितना $A$ से $C$ का उन्नयन कोण:\n$$\\angle XCA = \\angle CAB = \\theta$$\n\n**प्रेक्षक की ऊँचाई का ध्यान:** यदि प्रश्न में प्रेक्षक की लंबाई दी हो (जैसे $1.5\\text{ m}$ लंबा लड़का), तो मीनार की प्रभावी ऊँचाई $= H - 1.5\\text{ m}$ लेकर गणना करें और अंत में $1.5\\text{ m}$ जोड़ें!",
    "concept_md_en": "### 4 Core Principles of Heights & Distances\n1. **Horizontal Level:** A line drawn from the observer’s eye parallel to the ground.\n2. **Line of Sight:** The straight ray joining the observer’s eye to the point being viewed.\n3. **Angle of Elevation ($\\theta$):** Angle formed above the horizontal when viewing an object higher than eye level.\n4. **Angle of Depression ($\\theta$):** Angle formed below the horizontal when viewing an object lower than eye level.\n\n**Golden Z-Rule (Alternate Interior Angles):** Since the top horizontal ray is parallel to the ground, the angle of depression from $C$ to $A$ equals the angle of elevation from $A$ to $C$:\n$$\\angle XCA = \\angle CAB = \\theta$$\n\n**Observer Height Rule:** Whenever an observer’s height (say $1.5\\text{ m}$) is specified, work with the reduced vertical height $H - 1.5\\text{ m}$ in the right triangle, then add $1.5\\text{ m}$ at the end.",
    "exam_tip_hi": "BSEB कॉपी जाँच ट्रिक: अवनमन कोण वाले हर सवाल में शिखर से **डॉटेड क्षैतिज रेखा** खींचकर ऊपर $\\theta$ ज़रूर दिखाएँ — केवल नीचे कोण बनाने पर 0.5 अंक कट सकते हैं!",
    "exam_tip_en": "BSEB Examiner Tip: In every angle-of-depression problem, draw the **dashed upper horizontal ray** and mark $\\theta$ at the top as well as the alternate angle at the base to protect full diagram marks!",
    "glossary_terms": [
      {
        "term_hi": "दृष्टि रेखा",
        "term_en": "Line of Sight",
        "pronunciation_hi": "दृष्-टि रे-खा",
        "definition_hi": "प्रेक्षक की आँख से देखी जाने वाली वस्तु को मिलाने वाली सीधी रेखा।",
        "definition_en": "Straight line drawn from the observer’s eye to the viewed object."
      },
      {
        "term_hi": "उन्नयन कोण",
        "term_en": "Angle of Elevation",
        "pronunciation_hi": "उन्-न-यन को-ण",
        "definition_hi": "क्षैतिज स्तर के ऊपर स्थित वस्तु को देखने पर क्षैतिज व दृष्टि रेखा के बीच बना कोण।",
        "definition_en": "Angle above the horizontal line when looking upward at an object."
      },
      {
        "term_hi": "अवनमन कोण",
        "term_en": "Angle of Depression",
        "pronunciation_hi": "अ-व-न-मन को-ण",
        "definition_hi": "क्षैतिज स्तर के नीचे स्थित वस्तु को देखने पर क्षैतिज व दृष्टि रेखा के बीच बना कोण।",
        "definition_en": "Angle below the horizontal line when looking downward at an object."
      }
    ],
    "quick_check": {
      "q_hi": "एक $1.5\\text{ m}$ लंबा छात्र मीनार के शिखर को देखता है। यदि मीनार की कुल ऊँचाई $30\\text{ m}$ है, तो समकोण त्रिभुज का लंब कितना होगा?",
      "q_en": "A $1.5\\text{ m}$ tall student looks at the top of a $30\\text{ m}$ tower. What is the perpendicular side of the right triangle?",
      "answer_hi": "लंब $= 30 - 1.5 = 28.5\\text{ m}$।",
      "answer_en": "Perpendicular $= 30 - 1.5 = 28.5\\text{ m}$."
    }
  },
  {
    "id": "math9-sec2-ratios",
    "order": 2,
    "heading_hi": "2. सही त्रिकोणमितीय अनुपात चुनने का जादुई कार्ड (sin, cos, tan)",
    "heading_en": "2. Choosing the Right Ratio in 3 Seconds (sin, cos, tan)",
    "analogy_hi": "सोचिए आपके पास तीन चाबियाँ हैं: **$\\tan$** (लंब और आधार के लिए — मीनार व छाया), **$\\sin$** (लंब और कर्ण के लिए — पतंग की डोर या सर्कस का रस्सा), और **$\\cos$** (आधार और कर्ण के लिए — दीवार से टिकी सीढ़ी का निचला सिरा)। सवाल में जो **दिया है** और जो **निकालना है**, बस उन्हीं दो भुजाओं वाली चाबी उठाइए!",
    "analogy_en": "Imagine holding three keys: **$\\tan$** (Height & Base — towers and shadows), **$\\sin$** (Height & Hypotenuse — kite strings and circus ropes), and **$\\cos$** (Base & Hypotenuse — foot of a ladder). Look at which side is **given** and which side is **asked**, and pick the matching key!",
    "visual_diagram": {
      "type": "FORMULA_CARD",
      "title_hi": "ऊँचाई एवं दूरी के मास्टर सूत्र और मानक मान",
      "title_en": "Master Formulas & Standard Values for Heights and Distances",
      "formulas": [
        {
          "latex": "\\tan\\theta = \\frac{P}{B} \\quad (\\tan 30^\\circ = \\frac{1}{\\sqrt{3}},\\; \\tan 45^\\circ = 1,\\; \\tan 60^\\circ = \\sqrt{3})",
          "meaning_hi": "ऊँचाई (लंब P) और क्षैतिज दूरी / छाया (आधार B) का संबंध",
          "meaning_en": "Relates vertical height (P) and horizontal distance/shadow (B)",
          "example_hi": "यदि छाया 10 m और कोण 60°, तो ऊँचाई = 10√3 m",
          "example_en": "If shadow is 10 m and angle 60°, height = 10√3 m"
        },
        {
          "latex": "\\sin\\theta = \\frac{P}{H} \\quad (\\sin 30^\\circ = \\frac{1}{2},\\; \\sin 45^\\circ = \\frac{1}{\\sqrt{2}},\\; \\sin 60^\\circ = \\frac{\\sqrt{3}}{2})",
          "meaning_hi": "ऊँचाई (P) और तिरछी डोर / रस्सी / सीढ़ी (कर्ण H) का संबंध",
          "meaning_en": "Relates height (P) and slanted rope/kite string/ladder (H)",
          "example_hi": "20 m रस्सी 30° पर हो, तो खंभे की ऊँचाई = 20 × (1/2) = 10 m",
          "example_en": "20 m rope at 30° gives pole height = 20 × (1/2) = 10 m"
        },
        {
          "latex": "\\cos\\theta = \\frac{B}{H} \\quad (\\cos 30^\\circ = \\frac{\\sqrt{3}}{2},\\; \\cos 45^\\circ = \\frac{1}{\\sqrt{2}},\\; \\cos 60^\\circ = \\frac{1}{2})",
          "meaning_hi": "क्षैतिज दूरी (B) और कर्ण (H) का संबंध (टूटे पेड़ का आधार)",
          "meaning_en": "Relates horizontal base (B) and hypotenuse (H)",
          "example_hi": "यदि B = 8 m और कोण 30°, तो टूटा भाग H = 16/√3 m",
          "example_en": "If B = 8 m and angle 30°, bent top H = 16/√3 m"
        },
        {
          "latex": "\\sqrt{2} \\approx 1.414, \\qquad \\sqrt{3} \\approx 1.732",
          "meaning_hi": "दशमलव उत्तर के लिए दो अनिवार्य वर्गमूल मान",
          "meaning_en": "Two essential square-root values for decimal answers",
          "example_hi": "10(√3 - 1) = 10 × 0.732 = 7.32 m",
          "example_en": "10(√3 - 1) = 10 × 0.732 = 7.32 m"
        }
      ]
    },
    "concept_md_hi": "### हर में करणी (Denominator Rationalisation) का नियम\nबोर्ड परीक्षा में कभी भी उत्तर के हर (Denominator) में $\\sqrt{3}$ या $\\sqrt{2}$ न छोड़ें। हमेशा परिमेयीकरण करें:\n$$\\frac{24}{\\sqrt{3}} = \\frac{24 \\times \\sqrt{3}}{\\sqrt{3} \\times \\sqrt{3}} = \\frac{24\\sqrt{3}}{3} = 8\\sqrt{3}$$\n\n### छाया और सूर्य के उन्नयन कोण का सीधा रिश्ता (OMR सुपर ट्रिक)\n- जब सूर्य का उन्नयन कोण $= 45^\\circ \\implies$ छाया की लंबाई **बराबर** खंभे की ऊँचाई ($B = P$)।\n- जब छाया ऊँचाई की $\\sqrt{3}$ गुनी हो ($B = \\sqrt{3}P$) $\\implies \\tan\\theta = \\frac{1}{\\sqrt{3}} \\implies \\theta = 30^\\circ$।\n- जब ऊँचाई छाया की $\\sqrt{3}$ गुनी हो ($P = \\sqrt{3}B$) $\\implies \\tan\\theta = \\sqrt{3} \\implies \\theta = 60^\\circ$।\n- **कोण बढ़ेगा $\\Rightarrow$ छाया छोटी होगी!** (दोपहर में छाया सबसे छोटी होती है।)",
    "concept_md_en": "### Always Rationalise the Denominator\nNever leave $\\sqrt{3}$ or $\\sqrt{2}$ in the denominator of your final BSEB answer:\n$$\\frac{24}{\\sqrt{3}} = \\frac{24\\sqrt{3}}{3} = 8\\sqrt{3}$$\n\n### Sun’s Altitude vs. Shadow Length (OMR Super Shortcut)\n- Sun’s altitude $= 45^\\circ \\implies$ Shadow length $=$ Pole height ($B = P$).\n- Shadow $= \\sqrt{3} \\times$ Height $\\implies \\tan\\theta = \\frac{1}{\\sqrt{3}} \\implies \\theta = 30^\\circ$.\n- Height $= \\sqrt{3} \\times$ Shadow $\\implies \\tan\\theta = \\sqrt{3} \\implies \\theta = 60^\\circ$.\n- **Larger angle $\\Rightarrow$ Shorter shadow!**",
    "exam_tip_hi": "यदि सवाल में $\\sqrt{3} = 1.732$ दिया न हो, तो उत्तर को $8\\sqrt{3}\\text{ m}$ के रूप में छोड़ना पूर्णतः मान्य है; पर यदि मान दिया हो तो दशमलव तक गुणा अवश्य करें!",
    "exam_tip_en": "Leave answers in exact radical form like $8\\sqrt{3}\\text{ m}$ unless the question explicitly instructs you to substitute $\\sqrt{3} = 1.732$.",
    "glossary_terms": [
      {
        "term_hi": "हर का परिमेयीकरण",
        "term_en": "Rationalisation of Denominator",
        "pronunciation_hi": "ह-र का प-रि-मे-यी-क-रण",
        "definition_hi": "भिन्न के हर से वर्गमूल ($\\sqrt{2}, \\sqrt{3}$) हटाने के लिए अंश व हर में उसी करणी से गुणा करना।",
        "definition_en": "Eliminating a surd from a denominator by multiplying numerator and denominator by the radical."
      },
      {
        "term_hi": "सूर्य का उन्नतांश",
        "term_en": "Altitude of the Sun",
        "pronunciation_hi": "सूर्-य का उन्-न-तांश",
        "definition_hi": "किसी वस्तु की छाया के सिरे से सूर्य की किरण द्वारा भूमि के साथ बनाया गया उन्नयन कोण।",
        "definition_en": "Angle of elevation of the sun measured from the tip of an object’s shadow."
      }
    ],
    "quick_check": {
      "q_hi": "यदि किसी ऊर्ध्वाधर खंभे की छाया उसकी ऊँचाई की $\\sqrt{3}$ गुनी है, तो सूर्य का उन्नयन कोण क्या होगा?",
      "q_en": "If a vertical pole’s shadow is $\\sqrt{3}$ times its height, what is the sun’s angle of elevation?",
      "answer_hi": "$\\tan\\theta = \\frac{h}{\\sqrt{3}h} = \\frac{1}{\\sqrt{3}} \\implies \\theta = 30^\\circ$।",
      "answer_en": "$\\tan\\theta = \\frac{h}{\\sqrt{3}h} = \\frac{1}{\\sqrt{3}} \\implies \\theta = 30^\\circ$."
    }
  },
  {
    "id": "math9-sec3-two-triangles",
    "order": 3,
    "heading_hi": "3. दो-त्रिभुज वाले 5-अंकीय बोर्ड प्रश्नों की अचूक रणनीति",
    "heading_en": "3. Unbeatable 4-Step Strategy for Two-Triangle 5-Mark Problems",
    "analogy_hi": "सोचिए आप गाँव के किनारे खड़े हैं और सामने मंदिर का ऊँचा शिखर है। पहले आप दूर खड़े थे तो उन्नयन कोण $30^\\circ$ था। फिर आप $20\\text{ m}$ मंदिर की ओर चले आए, तो सिर ज़्यादा ऊपर उठाना पड़ा और कोण $60^\\circ$ हो गया! यहाँ **एक ही मीनार के दो समकोण त्रिभुज** बनते हैं — दोनों त्रिभुजों में मीनार की ऊँचाई $h$ **साझा (Common)** है। बस दोनों से $h$ या $x$ का मान निकालकर बराबर कर दें!",
    "analogy_en": "Imagine looking at a village temple spire from afar at $30^\\circ$. Walk $20\\text{ m}$ closer and you tilt your head higher to $60^\\circ$. Notice that **two right triangles share the same vertical height $h$**! Write one $\\tan$ equation for each triangle and eliminate the unknown.",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "5-अंकीय ऊँचाई-दूरी प्रश्न हल करने के 4 निश्चित चरण",
      "title_en": "4 Guaranteed Steps to Solve Any 5-Mark Height & Distance Problem",
      "direction": "TB",
      "steps": [
        {
          "id": "m9s1",
          "label_hi": "चरण 1: नामांकित समकोण चित्र बनाएँ (1 अंक)",
          "label_en": "Step 1: Draw a Clean Labelled Right-Triangle Diagram (1 Mark)",
          "detail_hi": "मीनार/पेड़ को AB, दूरी को x, ऊँचाई को h तथा सभी कोण (30°, 45°, 60°) स्पष्ट दिखाएँ।",
          "detail_en": "Label tower AB, unknowns h and x, and mark every given angle cleanly.",
          "accent": "indigo"
        },
        {
          "id": "m9s2",
          "label_hi": "चरण 2: छोटे समकोण त्रिभुज से समीकरण (1) बनाएँ (1.5 अंक)",
          "label_en": "Step 2: Form Equation (1) from the Smaller Right Triangle (1.5 Marks)",
          "detail_hi": "उदाहरण: बड़े कोण 60° या 45° वाले त्रिभुज में tan θ लगाएँ ताकि x और h का सरल रिश्ता मिले।",
          "detail_en": "Apply tan θ in the steeper triangle (60° or 45°) to express x in terms of h.",
          "accent": "amber"
        },
        {
          "id": "m9s3",
          "label_hi": "चरण 3: बड़े समकोण त्रिभुज से समीकरण (2) बनाएँ (1.5 अंक)",
          "label_en": "Step 3: Form Equation (2) from the Larger Right Triangle (1.5 Marks)",
          "detail_hi": "छोटे कोण (30°) वाले त्रिभुज में पूरा आधार (x + d) लेकर समीकरण बनाएँ।",
          "detail_en": "Use the full base (x + d) in the smaller-angle (30°) triangle.",
          "accent": "emerald"
        },
        {
          "id": "m9s4",
          "label_hi": "चरण 4: मान रखकर हल करें + परिमेयीकरण + मात्रक लिखें (1 अंक)",
          "label_en": "Step 4: Substitute, Rationalise & State Answer with Units (1 Mark)",
          "detail_hi": "समीकरण (1) को (2) में रखें, हर से √3 हटाएँ और अंत में m / cm मात्रक अवश्य लिखें।",
          "detail_en": "Substitute eq (1) into (2), rationalise radicals, and include m/cm units.",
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
    "concept_md_hi": "### प्रसिद्ध हल किया गया 5-अंकीय उदाहरण (पूरक कोण प्रमेय — NCERT Ex 9.1 Q16)\n**प्रश्न:** मीनार के आधार से एक सरल रेखा में $4\\text{ m}$ और $9\\text{ m}$ की दूरी पर स्थित दो बिंदुओं से मीनार के शिखर के उन्नयन कोण **पूरक कोण** हैं। सिद्ध करें कि मीनार की ऊँचाई $6\\text{ m}$ है।\n\n**हल:**\n- माना मीनार $AB = h$, $BC = 4\\text{ m}$, $BD = 9\\text{ m}$।\n- माना $\\angle ACB = \\theta$, तो पूरक होने से $\\angle ADB = 90^\\circ - \\theta$।\n- समकोण $\\triangle ABC$ में:\n$$\\tan\\theta = \\frac{h}{4} \\quad \\cdots (1)$$\n- समकोण $\\triangle ABD$ में:\n$$\\tan(90^\\circ - \\theta) = \\frac{h}{9} \\implies \\cot\\theta = \\frac{h}{9} \\quad \\cdots (2)$$\n- समीकरण $(1)$ और $(2)$ का गुणा करने पर ($\\tan\\theta \\cdot \\cot\\theta = 1$):\n$$1 = \\frac{h}{4} \\times \\frac{h}{9} = \\frac{h^2}{36} \\implies h^2 = 36 \\implies h = 6\\text{ m} \\quad (\\text{Proved})$$",
    "concept_md_en": "### Classic Solved 5-Mark Proof (Complementary Angles — NCERT Ex 9.1 Q16)\n**Problem:** The angles of elevation of the top of a tower from two points at distances $4\\text{ m}$ and $9\\text{ m}$ from the base in the same straight line are **complementary**. Prove that the tower’s height is $6\\text{ m}$.\n\n**Solution:**\n- Let tower $AB = h$, $BC = 4\\text{ m}$, $BD = 9\\text{ m}$, $\\angle ACB = \\theta$, and $\\angle ADB = 90^\\circ - \\theta$.\n- In right $\\triangle ABC$: $\\tan\\theta = \\frac{h}{4} \\quad \\cdots (1)$\n- In right $\\triangle ABD$: $\\tan(90^\\circ - \\theta) = \\frac{h}{9} \\implies \\cot\\theta = \\frac{h}{9} \\quad \\cdots (2)$\n- Multiplying $(1)$ and $(2)$ using $\\tan\\theta \\cdot \\cot\\theta = 1$:\n$$1 = \\frac{h^2}{36} \\implies h^2 = 36 \\implies h = 6\\text{ m}$$",
    "exam_tip_hi": "ध्यान रखें: जो बिंदु मीनार के **पास** होगा, उसका कोण **बड़ा** ($60^\\circ$) होगा और जो **दूर** होगा, उसका कोण **छोटा** ($30^\\circ$) होगा! उल्टा लिखने पर पूरा सवाल गलत हो जाएगा।",
    "exam_tip_en": "Always place the **larger angle ($60^\\circ$)** closer to the tower and the **smaller angle ($30^\\circ$)** farther away!",
    "glossary_terms": [
      {
        "term_hi": "पूरक कोण",
        "term_en": "Complementary Angles",
        "pronunciation_hi": "पू-रक को-ण",
        "definition_hi": "ऐसे दो कोण जिनका योग $90^\\circ$ हो (जैसे $\\theta$ और $90^\\circ - \\theta$)।",
        "definition_en": "Two angles whose sum is $90^\\circ$ (such as $\\theta$ and $90^\\circ - \\theta$)."
      },
      {
        "term_hi": "उभयनिष्ठ भुजा",
        "term_en": "Common Side",
        "pronunciation_hi": "उ-भय-निष्-ठ भु-जा",
        "definition_hi": "वह भुजा जो दो समकोण त्रिभुजों में समान होती है और दोनों समीकरणों को जोड़ती है।",
        "definition_en": "The shared side linking two right triangles into a solvable pair of equations."
      }
    ],
    "quick_check": {
      "q_hi": "यदि मीनार के आधार से $a = 9\\text{ m}$ और $b = 16\\text{ m}$ दूरी पर उन्नयन कोण पूरक हैं, तो मीनार की ऊँचाई क्या होगी?",
      "q_en": "If angles of elevation from $a = 9\\text{ m}$ and $b = 16\\text{ m}$ are complementary, find the tower height.",
      "answer_hi": "$h = \\sqrt{ab} = \\sqrt{9 \\times 16} = \\sqrt{144} = 12\\text{ m}$।",
      "answer_en": "$h = \\sqrt{ab} = \\sqrt{9 \\times 16} = \\sqrt{144} = 12\\text{ m}$."
    }
  },
  {
    "id": "math9-sec4-classic-models",
    "order": 4,
    "heading_hi": "4. BSEB के 4 सबसे लोकप्रिय मॉडल: टूटा पेड़, नदी का पुल, समान खंभे व ध्वजदंड",
    "heading_en": "4. 4 Signature BSEB Models: Broken Tree, River Bridge, Equal Poles & Flagstaff",
    "analogy_hi": "बिहार में आँधी आने पर जब कोई ताड़ या आम का पेड़ बीच से टूटकर ज़मीन छूता है, तो उसकी कुल असली ऊँचाई केवल खड़े तने तक नहीं होती — बल्कि **खड़ा भाग ($P$) + झुका हुआ टूटा भाग ($H$)** दोनों को जोड़कर मिलती है! इसी तरह सड़क के दोनों ओर खड़े दो बराबर बिजली के खंभे हों, तो सड़क की चौड़ाई $W = x + (W - x)$ लेकर हल किया जाता है।",
    "analogy_en": "When a storm snaps a mango tree so its top touches the ground, its original height is NOT just the standing stump — it is **standing height ($P$) + slanted broken top ($H$)**! Likewise, for two equal electric poles across a road of width $W$, split the road into $x$ and $W - x$.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "4 प्रमुख BSEB प्रश्न-मॉडल और उनका त्वरित समीकरण सेटअप",
      "title_en": "4 Signature BSEB Problem Models & Quick Equation Setup",
      "headers_hi": [
        "मॉडल का नाम",
        "दिया गया डेटा",
        "सही समीकरण सेटअप",
        "अंतिम सावधानी"
      ],
      "headers_en": [
        "Problem Model",
        "Typical Given Data",
        "Exact Equation Setup",
        "Final Caution"
      ],
      "rows": [
        {
          "cells_hi": [
            "1. आँधी से टूटा पेड़",
            "पाद से शीर्ष की दूरी B = 8 m, कोण 30°",
            "tan 30° = P/8 तथा cos 30° = 8/H",
            "कुल ऊँचाई = P + H (दोनों जोड़ें!)"
          ],
          "cells_en": [
            "1. Storm-Broken Tree",
            "Base B = 8 m, angle 30°",
            "tan 30° = P/8 and cos 30° = 8/H",
            "Total height = P + H (add both!)"
          ]
        },
        {
          "cells_hi": [
            "2. सड़क के दो बराबर खंभे",
            "सड़क चौड़ाई 80 m, कोण 60° व 30°",
            "h = x√3 तथा h = (80 - x)/√3",
            "x = 20 m, दूसरा 60 m, h = 20√3 m"
          ],
          "cells_en": [
            "2. Two Equal Road Poles",
            "Road width 80 m, angles 60° & 30°",
            "h = x√3 and h = (80 - x)/√3",
            "x = 20 m, other 60 m, h = 20√3 m"
          ]
        },
        {
          "cells_hi": [
            "3. भवन पर संचार मीनार / ध्वजदंड",
            "भवन = 20 m, तल 45° व शिखर 60°",
            "tan 45° = 20/x ⇒ x = 20; tan 60° = (20+h)/20",
            "केवल मीनार h = 20(√3 - 1) m"
          ],
          "cells_en": [
            "3. Tower / Flagstaff on Building",
            "Building 20 m, base 45°, top 60°",
            "tan 45° = 20/x ⇒ x = 20; tan 60° = (20+h)/20",
            "Tower alone h = 20(√3 - 1) m"
          ]
        },
        {
          "cells_hi": [
            "4. नदी का पुल (दोनों किनारे)",
            "पुल ऊँचाई 3 m, अवनमन 30° व 45°",
            "x = 3√3 तथा y = 3",
            "नदी की चौड़ाई = 3(√3 + 1) m"
          ],
          "cells_en": [
            "4. River Bridge (Both Banks)",
            "Bridge height 3 m, depression 30° & 45°",
            "x = 3√3 and y = 3",
            "River width = 3(√3 + 1) m"
          ]
        }
      ]
    },
    "concept_md_hi": "### टूटे पेड़ का संपूर्ण हल (NCERT Ex 9.1 Q2 — BSEB का अति-पसंदीदा प्रश्न)\n**प्रश्न:** आँधी आने से एक पेड़ टूट जाता है और टूटा हुआ भाग इस तरह मुड़ जाता है कि पेड़ का शिखर ज़मीन को छूने लगता है और इसके साथ $30^\\circ$ का कोण बनाता है। पेड़ के पाद-बिंदु की दूरी, जहाँ पेड़ का शिखर ज़मीन को छूता है, $8\\text{ m}$ है। पेड़ की ऊँचाई ज्ञात करें।\n\n**हल:**\n- माना खड़ा भाग $= AB$ और टूटा हुआ झुका भाग $= AC$ तथा भूमि पर $BC = 8\\text{ m}$, $\\angle ACB = 30^\\circ$।\n- समकोण $\\triangle ABC$ में:\n$$\\tan 30^\\circ = \\frac{AB}{8} \\implies \\frac{1}{\\sqrt{3}} = \\frac{AB}{8} \\implies AB = \\frac{8}{\\sqrt{3}}\\text{ m}$$\n$$\\cos 30^\\circ = \\frac{8}{AC} \\implies \\frac{\\sqrt{3}}{2} = \\frac{8}{AC} \\implies AC = \\frac{16}{\\sqrt{3}}\\text{ m}$$\n- पेड़ की कुल ऊँचाई:\n$$AB + AC = \\frac{8}{\\sqrt{3}} + \\frac{16}{\\sqrt{3}} = \\frac{24}{\\sqrt{3}} = \\frac{24\\sqrt{3}}{3} = 8\\sqrt{3}\\text{ m}$$",
    "concept_md_en": "### Complete Worked Solution: Storm-Broken Tree (NCERT Ex 9.1 Q2)\n**Problem:** A tree breaks due to a storm and the broken part bends so that the top touches the ground making an angle of $30^\\circ$ with it. The distance between the foot of the tree and the point where the top touches the ground is $8\\text{ m}$. Find the height of the tree.\n\n**Solution:**\n- Let standing part $= AB$, broken hypotenuse $= AC$, base $BC = 8\\text{ m}$, $\\angle ACB = 30^\\circ$.\n- In right $\\triangle ABC$:\n$$AB = 8\\tan 30^\\circ = \\frac{8}{\\sqrt{3}}\\text{ m}, \\qquad AC = \\frac{8}{\\cos 30^\\circ} = \\frac{16}{\\sqrt{3}}\\text{ m}$$\n- Total original height of the tree:\n$$AB + AC = \\frac{24}{\\sqrt{3}} = 8\\sqrt{3}\\text{ m}$$",
    "exam_tip_hi": "सड़क के दो खंभों वाले प्रश्न में उत्तर में **तीनों मान** लिखें: खंभों की ऊँचाई ($20\\sqrt{3}\\text{ m}$) तथा बिंदु की दोनों खंभों से दूरी ($20\\text{ m}$ और $60\\text{ m}$)।",
    "exam_tip_en": "In the two-poles problem, explicitly write all three outputs: height ($20\\sqrt{3}\\text{ m}$) and both distances ($20\\text{ m}$ and $60\\text{ m}$).",
    "glossary_terms": [
      {
        "term_hi": "ध्वजदंड",
        "term_en": "Flagstaff",
        "pronunciation_hi": "ध्व-ज-दंड",
        "definition_hi": "किसी भवन की छत के ऊपर खड़ा किया गया झंडे का ऊर्ध्वाधर स्तंभ।",
        "definition_en": "A vertical pole mounted on top of a building roof."
      },
      {
        "term_hi": "पेडस्टल",
        "term_en": "Pedestal",
        "pronunciation_hi": "पे-डस्-टल",
        "definition_hi": "मूर्ति को रखने के लिए बनाया गया ऊर्ध्वाधर आधार स्तंभ।",
        "definition_en": "An upright supporting base on which a statue stands."
      }
    ],
    "quick_check": {
      "q_hi": "यदि आँधी से टूटे पेड़ का खड़ा भाग $5\\text{ m}$ और टूटा झुका भाग $10\\text{ m}$ है, तो पेड़ की मूल ऊँचाई कितनी थी?",
      "q_en": "If a broken tree has a standing height of $5\\text{ m}$ and broken slanted part of $10\\text{ m}$, what was its original height?",
      "answer_hi": "कुल मूल ऊँचाई $= 5 + 10 = 15\\text{ m}$।",
      "answer_en": "Total original height $= 5 + 10 = 15\\text{ m}$."
    }
  },
  {
    "id": "math9-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (NCERT/SCERT बिहार) प्रश्नावली 9.1 के संपूर्ण अभ्यास हल",
    "heading_en": "5. Complete NCERT/SCERT Bihar Exercise 9.1 Worked Solutions",
    "analogy_hi": "प्रश्नावली 9.1 में कुल 16 प्रश्न हैं और बिहार बोर्ड लगभग हर साल इन्हीं में से एक 5-अंकीय प्रश्न सीधे पूछता है। नीचे हर प्रमुख प्रश्न का सटीक समीकरण और अंतिम उत्तर संकलित है!",
    "analogy_en": "Exercise 9.1 has 16 questions and BSEB picks a 5-mark board question directly from this set almost every year. Here is your complete solution bank!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "NCERT प्रश्नावली 9.1 — संपूर्ण अभ्यास त्वरित संदर्भ तालिका",
      "title_en": "NCERT Exercise 9.1 — Complete Worked Reference Table",
      "headers_hi": [
        "प्र. सं.",
        "प्रश्न का सारांश",
        "मुख्य समीकरण",
        "सटीक अंतिम उत्तर"
      ],
      "headers_en": [
        "Q. No.",
        "Problem Summary",
        "Key Equation",
        "Exact Final Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "Ex 9.1 Q1",
            "20 m रस्सी 30° पर तनी है; खंभे की ऊँचाई",
            "sin 30° = h / 20",
            "h = 10 m"
          ],
          "cells_en": [
            "Ex 9.1 Q1",
            "20 m circus rope at 30°; pole height",
            "sin 30° = h / 20",
            "h = 10 m"
          ]
        },
        {
          "cells_hi": [
            "Ex 9.1 Q2",
            "टूटा पेड़: आधार 8 m, कोण 30°",
            "h = 8/√3 + 16/√3 = 24/√3",
            "8√3 m"
          ],
          "cells_en": [
            "Ex 9.1 Q2",
            "Broken tree: base 8 m, angle 30°",
            "h = 8/√3 + 16/√3 = 24/√3",
            "8√3 m"
          ]
        },
        {
          "cells_hi": [
            "Ex 9.1 Q4",
            "मीनार के पाद से 30 m दूर उन्नयन कोण 30°",
            "tan 30° = h / 30",
            "h = 10√3 m"
          ],
          "cells_en": [
            "Ex 9.1 Q4",
            "30 m from tower foot, elevation 30°",
            "tan 30° = h / 30",
            "h = 10√3 m"
          ]
        },
        {
          "cells_hi": [
            "Ex 9.1 Q5",
            "60 m ऊँची पतंग, डोर का कोण 60°",
            "sin 60° = 60 / l",
            "l = 40√3 m"
          ],
          "cells_en": [
            "Ex 9.1 Q5",
            "Kite at 60 m height, angle 60°",
            "sin 60° = 60 / l",
            "l = 40√3 m"
          ]
        },
        {
          "cells_hi": [
            "Ex 9.1 Q7",
            "20 m भवन पर संचार मीनार (45° व 60°)",
            "x = 20; 20 + h = 20√3",
            "h = 20(√3 - 1) m"
          ],
          "cells_en": [
            "Ex 9.1 Q7",
            "Tower on 20 m building (45° & 60°)",
            "x = 20; 20 + h = 20√3",
            "h = 20(√3 - 1) m"
          ]
        },
        {
          "cells_hi": [
            "Ex 9.1 Q8",
            "1.6 m मूर्ति पेडस्टल पर (60° व 45°)",
            "h√3 = h + 1.6 ⇒ h(√3 - 1) = 1.6",
            "h = 0.8(√3 + 1) m"
          ],
          "cells_en": [
            "Ex 9.1 Q8",
            "1.6 m statue on pedestal (60° & 45°)",
            "h√3 = h + 1.6 ⇒ h(√3 - 1) = 1.6",
            "h = 0.8(√3 + 1) m"
          ]
        },
        {
          "cells_hi": [
            "Ex 9.1 Q10",
            "80 m सड़क के दोनों ओर समान खंभे (60°, 30°)",
            "x√3 = (80 - x)/√3 ⇒ 4x = 80",
            "h = 20√3 m; दूरियाँ 20 m, 60 m"
          ],
          "cells_en": [
            "Ex 9.1 Q10",
            "Equal poles on 80 m road (60°, 30°)",
            "x√3 = (80 - x)/√3 ⇒ 4x = 80",
            "h = 20√3 m; 20 m & 60 m"
          ]
        },
        {
          "cells_hi": [
            "Ex 9.1 Q12",
            "7 m भवन से केबल टावर (60° उन्नयन, 45° अवनमन)",
            "x = 7; ऊपरी भाग = 7√3",
            "H = 7(√3 + 1) m"
          ],
          "cells_en": [
            "Ex 9.1 Q12",
            "7 m building to cable tower (60° up, 45° down)",
            "x = 7; upper = 7√3",
            "H = 7(√3 + 1) m"
          ]
        },
        {
          "cells_hi": [
            "Ex 9.1 Q13",
            "75 m लाइटहाउस से दो जहाज (30° व 45°)",
            "x = 75; x + d = 75√3",
            "d = 75(√3 - 1) m"
          ],
          "cells_en": [
            "Ex 9.1 Q13",
            "75 m lighthouse to two ships (30° & 45°)",
            "x = 75; x + d = 75√3",
            "d = 75(√3 - 1) m"
          ]
        },
        {
          "cells_hi": [
            "Ex 9.1 Q15",
            "राजमार्ग कार: 30° से 60° में 6 सेकंड",
            "d = 2x ⇒ x तय करने का समय = 6/2",
            "3 सेकंड"
          ],
          "cells_en": [
            "Ex 9.1 Q15",
            "Highway car: 30° to 60° in 6 sec",
            "d = 2x ⇒ remaining time = 6/2",
            "3 seconds"
          ]
        }
      ]
    },
    "concept_md_hi": "### संपूर्ण हल: NCERT Ex 9.1 Q8 (पेडस्टल की ऊँचाई — परिमेयीकरण का श्रेष्ठ उदाहरण)\n**प्रश्न:** एक पेडस्टल के शिखर पर एक $1.6\\text{ m}$ ऊँची मूर्ति लगी है। भूमि के एक बिंदु से मूर्ति के शिखर का उन्नयन कोण $60^\\circ$ है और उसी बिंदु से पेडस्टल के शिखर का उन्नयन कोण $45^\\circ$ है। पेडस्टल की ऊँचाई ज्ञात कीजिए।\n\n**हल:**\n1. माना पेडस्टल की ऊँचाई $BC = h$ तथा भूमि पर बिंदु की दूरी $CD = x$।\n2. समकोण $\\triangle BCD$ में:\n$$\\tan 45^\\circ = \\frac{h}{x} \\implies 1 = \\frac{h}{x} \\implies x = h$$\n3. समकोण $\\triangle ACD$ में (कुल ऊँचाई $= h + 1.6$):\n$$\\tan 60^\\circ = \\frac{h + 1.6}{x} \\implies \\sqrt{3} = \\frac{h + 1.6}{h}$$\n4. वज्र-गुणन करने पर:\n$$h\\sqrt{3} = h + 1.6 \\implies h(\\sqrt{3} - 1) = 1.6$$\n5. हर का परिमेयीकरण करने पर:\n$$h = \\frac{1.6}{\\sqrt{3} - 1} \\times \\frac{\\sqrt{3} + 1}{\\sqrt{3} + 1} = \\frac{1.6(\\sqrt{3} + 1)}{3 - 1} = \\frac{1.6(\\sqrt{3} + 1)}{2} = 0.8(\\sqrt{3} + 1)\\text{ m}$$",
    "concept_md_en": "### Full Worked Solution: NCERT Ex 9.1 Q8 (Pedestal Height & Conjugate Rationalisation)\n**Problem:** A $1.6\\text{ m}$ tall statue stands on top of a pedestal. From a point on the ground, the angle of elevation of the top of the statue is $60^\\circ$ and that of the top of the pedestal is $45^\\circ$. Find the height of the pedestal.\n\n**Solution:**\n1. Let pedestal height $BC = h$ and ground distance $CD = x$.\n2. In right $\\triangle BCD$: $\\tan 45^\\circ = \\frac{h}{x} \\implies x = h$.\n3. In right $\\triangle ACD$: $\\tan 60^\\circ = \\frac{h + 1.6}{h} \\implies h\\sqrt{3} = h + 1.6 \\implies h(\\sqrt{3} - 1) = 1.6$.\n4. Multiply numerator and denominator by $(\\sqrt{3} + 1)$:\n$$h = \\frac{1.6(\\sqrt{3} + 1)}{3 - 1} = 0.8(\\sqrt{3} + 1)\\text{ m}$$",
    "exam_tip_hi": "जब भी हर में $(\\sqrt{3} - 1)$ आए, तो संयुग्मी $(\\sqrt{3} + 1)$ से गुणा करें ताकि हर $(3 - 1) = 2$ बन जाए!",
    "exam_tip_en": "Whenever $(\\sqrt{3} - 1)$ appears in the denominator, multiply top and bottom by $(\\sqrt{3} + 1)$ so the denominator simplifies cleanly to $3 - 1 = 2$!",
    "glossary_terms": [
      {
        "term_hi": "संयुग्मी करणी",
        "term_en": "Conjugate Surd",
        "pronunciation_hi": "सं-युग्-मी कर-णी",
        "definition_hi": "$(\\sqrt{3} - 1)$ का संयुग्मी $(\\sqrt{3} + 1)$ है जिसका गुणनफल परिमेय संख्या $2$ होता है।",
        "definition_en": "The conjugate of $(\\sqrt{3} - 1)$ is $(\\sqrt{3} + 1)$, yielding the rational product $2$."
      },
      {
        "term_hi": "प्रकाश-स्तंभ",
        "term_en": "Lighthouse",
        "pronunciation_hi": "प्र-काश-स्तं-भ",
        "definition_hi": "समुद्र तट पर स्थित ऊँची मीनार जहाँ से जहाजों के अवनमन कोण मापे जाते हैं।",
        "definition_en": "A coastal tower from whose top angles of depression to ships are observed."
      }
    ],
    "quick_check": {
      "q_hi": "एक कार सीधी सड़क पर मीनार की ओर जा रही है। $30^\\circ$ से $60^\\circ$ अवनमन कोण होने में $6$ सेकंड लगते हैं। मीनार के पाद तक पहुँचने में और कितना समय लगेगा?",
      "q_en": "A car approaches a tower uniformly. Its angle of depression changes from $30^\\circ$ to $60^\\circ$ in $6$ seconds. How much more time will it take to reach the foot?",
      "answer_hi": "ठीक आधा समय $= \\frac{6}{2} = 3$ सेकंड! (क्योंकि $30^\\circ$ से $60^\\circ$ की दूरी $= 2x$, जबकि शेष दूरी $= x$)।",
      "answer_en": "Exactly half the time $= \\frac{6}{2} = 3$ seconds (since the first segment is $2x$ and remaining distance is $x$)."
    }
  },
  {
    "id": "math9-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड विगत वर्षों के प्रश्न (BSEB PYQ 2018–2025 मास्टर बैंक)",
    "heading_en": "6. Bihar Board Previous Years Questions (BSEB PYQ 2018–2025 Master Bank)",
    "analogy_hi": "बिहार बोर्ड में अध्याय 9 से हर साल **2–3 वस्तुनिष्ठ (OMR)** प्रश्न तथा **1 दीर्घ उत्तरीय (5 अंक)** प्रश्न लगभग तय रहता है। नीचे 2018 से 2025 तक बार-बार पूछे गए वास्तविक बोर्ड प्रश्नों का संकलन है।",
    "analogy_en": "In BSEB Annual Exams, Chapter 9 reliably delivers **2–3 OMR MCQs** and **one 5-mark Long Answer** every single year. Here is the 2018–2025 board archive.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB मैट्रिक परीक्षा (2018–2025) — अध्याय 9 PYQ मास्टर बैंक",
      "title_en": "BSEB Class 10 Board Exam (2018–2025) — Chapter 9 PYQ Archive",
      "headers_hi": [
        "वर्ष व प्रकार",
        "बोर्ड में पूछा गया प्रश्न",
        "तुरंत हल / उत्तर"
      ],
      "headers_en": [
        "Year & Type",
        "Actual Board Question",
        "Quick Solution / Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "2019, 2022, 2024 (OMR)",
            "यदि एक उदग्र खंभे की ऊँचाई तथा छाया की लंबाई बराबर हो, तो सूर्य का उन्नयन कोण क्या होगा?",
            "tan θ = h/h = 1 ⇒ θ = 45°"
          ],
          "cells_en": [
            "2019, 2022, 2024 (OMR)",
            "If a vertical pole’s height equals its shadow length, find the sun’s angle of elevation.",
            "tan θ = h/h = 1 ⇒ θ = 45°"
          ]
        },
        {
          "cells_hi": [
            "2020, 2023, 2025 (OMR)",
            "6 m ऊँचे खंभे की छाया 2√3 m है, तो सूर्य का उन्नयन कोण बताएँ।",
            "tan θ = 6 / (2√3) = √3 ⇒ θ = 60°"
          ],
          "cells_en": [
            "2020, 2023, 2025 (OMR)",
            "A 6 m pole casts a 2√3 m shadow. Find the sun’s elevation angle.",
            "tan θ = 6 / (2√3) = √3 ⇒ θ = 60°"
          ]
        },
        {
          "cells_hi": [
            "2021, 2024 (OMR)",
            "12 m ऊँचे खंभे की ज़मीन पर छाया 4√3 m है। सूर्य का उन्नयन कोण क्या होगा?",
            "tan θ = 12 / (4√3) = √3 ⇒ θ = 60°"
          ],
          "cells_en": [
            "2021, 2024 (OMR)",
            "A 12 m pole casts a 4√3 m shadow on the ground. Find elevation.",
            "tan θ = 12 / (4√3) = √3 ⇒ θ = 60°"
          ]
        },
        {
          "cells_hi": [
            "2018, 2021, 2023 (2M)",
            "भूमि के एक बिंदु से जो मीनार के पाद से 30 m दूर है, शिखर का उन्नयन कोण 30° है। मीनार की ऊँचाई निकालें।",
            "h = 30 × tan 30° = 30/√3 = 10√3 m"
          ],
          "cells_en": [
            "2018, 2021, 2023 (2M)",
            "From a point 30 m from a tower’s foot, elevation is 30°. Find height.",
            "h = 30 × tan 30° = 30/√3 = 10√3 m"
          ]
        },
        {
          "cells_hi": [
            "2019, 2022, 2025 (5M)",
            "आँधी से टूटा पेड़ ज़मीन पर 30° कोण और 8 m दूरी पर छूता है। पेड़ की कुल ऊँचाई ज्ञात करें।",
            "AB = 8/√3, AC = 16/√3 ⇒ कुल = 8√3 m"
          ],
          "cells_en": [
            "2019, 2022, 2025 (5M)",
            "Broken tree touches ground at 30°, 8 m from foot. Find total height.",
            "AB = 8/√3, AC = 16/√3 ⇒ Total = 8√3 m"
          ]
        },
        {
          "cells_hi": [
            "2020, 2024 (5M)",
            "एक मीनार के पाद से एक भवन के शिखर का उन्नयन कोण 30° और भवन के पाद से मीनार के शिखर का 60° है। यदि मीनार 50 m ऊँची हो तो भवन की ऊँचाई निकालें।",
            "x = 50/√3; h = x/√3 = 50/3 = 16.67 m"
          ],
          "cells_en": [
            "2020, 2024 (5M)",
            "Elevation of building top from 50 m tower foot is 30° and tower top from building foot is 60°. Find building height.",
            "x = 50/√3; h = 50/3 = 16⅔ m"
          ]
        }
      ]
    },
    "concept_md_hi": "### BSEB 2024 (5-अंकीय) उच्च-आवृत्ति हल: मीनार और भवन (Ex 9.1 Q9)\n**प्रश्न:** एक मीनार के पाद-बिंदु से एक भवन के शिखर का उन्नयन कोण $30^\\circ$ है और भवन के पाद-बिंदु से मीनार के शिखर का उन्नयन कोण $60^\\circ$ है। यदि मीनार $50\\text{ m}$ ऊँची हो, तो भवन की ऊँचाई ज्ञात कीजिए।\n\n**हल:**\n1. माना मीनार $CD = 50\\text{ m}$, भवन $AB = h$, और दोनों के बीच की क्षैतिज दूरी $BD = x$।\n2. समकोण $\\triangle CDB$ में ($\\angle CBD = 60^\\circ$):\n$$\\tan 60^\\circ = \\frac{50}{x} \\implies \\sqrt{3} = \\frac{50}{x} \\implies x = \\frac{50}{\\sqrt{3}}\\text{ m}$$\n3. समकोण $\\triangle ABD$ में ($\\angle ADB = 30^\\circ$):\n$$\\tan 30^\\circ = \\frac{h}{x} \\implies \\frac{1}{\\sqrt{3}} = \\frac{h}{x} \\implies h = \\frac{x}{\\sqrt{3}}$$\n4. $x$ का मान रखने पर:\n$$h = \\frac{50}{\\sqrt{3} \\times \\sqrt{3}} = \\frac{50}{3} = 16\\frac{2}{3}\\text{ m}$$",
    "concept_md_en": "### BSEB 2024 (5-Mark) Worked Solution: Tower & Building (Ex 9.1 Q9)\n**Problem:** The angle of elevation of the top of a building from the foot of a tower is $30^\\circ$ and the angle of elevation of the top of the tower from the foot of the building is $60^\\circ$. If the tower is $50\\text{ m}$ high, find the height of the building.\n\n**Solution:**\n1. Let tower $CD = 50\\text{ m}$, building $AB = h$, base $BD = x$.\n2. In right $\\triangle CDB$: $\\tan 60^\\circ = \\frac{50}{x} \\implies x = \\frac{50}{\\sqrt{3}}\\text{ m}$.\n3. In right $\\triangle ABD$: $\\tan 30^\\circ = \\frac{h}{x} \\implies h = \\frac{x}{\\sqrt{3}} = \\frac{50}{3} = 16\\frac{2}{3}\\text{ m}$.",
    "exam_tip_hi": "5-अंकीय सवालों में यदि उत्तर भिन्न में आए जैसे $\\frac{50}{3}\\text{ m}$, तो उसे मिश्रित भिन्न $16\\frac{2}{3}\\text{ m}$ या $16.67\\text{ m}$ के रूप में स्पष्ट बॉक्स में लिखें!",
    "exam_tip_en": "Express fractional final heights cleanly as $16\\frac{2}{3}\\text{ m}$ (or $16.67\\text{ m}$) inside a neat final box.",
    "glossary_terms": [
      {
        "term_hi": "उदग्र स्तंभ",
        "term_en": "Vertical Pillar",
        "pronunciation_hi": "उ-दग्-र स्तं-भ",
        "definition_hi": "भूमि के साथ ठीक $90^\\circ$ का कोण बनाकर सीधा खड़ा खंभा या मीनार।",
        "definition_en": "A pole or tower standing perpendicular ($90^\\circ$) to the level ground."
      },
      {
        "term_hi": "पाद-बिंदु",
        "term_en": "Foot of Tower",
        "pronunciation_hi": "पा-द-बिं-दु",
        "definition_hi": "मीनार या भवन का वह सबसे निचला बिंदु जहाँ वह भूमि से जुड़ता है।",
        "definition_en": "The base point where a vertical tower or building meets the ground."
      }
    ],
    "quick_check": {
      "q_hi": "यदि मीनार $60\\text{ m}$ ऊँची हो और ऊपर वाले प्रश्न की तरह कोण $60^\\circ$ व $30^\\circ$ हों, तो भवन की ऊँचाई क्या होगी?",
      "q_en": "In the same tower-and-building setup with angles $60^\\circ$ and $30^\\circ$, if the tower is $60\\text{ m}$ tall, find the building height.",
      "answer_hi": "भवन की ऊँचाई $= \\frac{60}{3} = 20\\text{ m}$।",
      "answer_en": "Building height $= \\frac{60}{3} = 20\\text{ m}$."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [
    {
      "latex": "\\tan\\theta = \\frac{P}{B}, \\quad \\sin\\theta = \\frac{P}{H}, \\quad \\cos\\theta = \\frac{B}{H}",
      "label_hi": "समकोण त्रिभुज के तीन मुख्य अनुपात",
      "label_en": "Three Core Right-Triangle Ratios",
      "when_to_use_hi": "ऊँचाई-दूरी में tan, रस्सी/सीढ़ी में sin या cos लगाएँ।",
      "when_to_use_en": "Use tan for height-base, sin/cos for slanted rope/ladder."
    },
    {
      "latex": "\\tan 30^\\circ = \\frac{1}{\\sqrt{3}}, \\quad \\tan 45^\\circ = 1, \\quad \\tan 60^\\circ = \\sqrt{3}",
      "label_hi": "मानक tan कोण मान",
      "label_en": "Standard Tangent Values",
      "when_to_use_hi": "90% बोर्ड प्रश्नों में सीधे प्रयुक्त होते हैं।",
      "when_to_use_en": "Used directly in 90% of board numericals."
    },
    {
      "latex": "h = \\sqrt{ab} \\quad (\\text{when } \\alpha + \\beta = 90^\\circ)",
      "label_hi": "पूरक कोण ऊँचाई सूत्र",
      "label_en": "Complementary Angle Tower Height",
      "when_to_use_hi": "जब एक ही रेखा पर दूरी a व b से उन्नयन कोण पूरक हों।",
      "when_to_use_en": "When angles of elevation from distances a and b are complementary."
    },
    {
      "latex": "d = h\\left(\\cot\\theta_1 - \\cot\\theta_2\\right) \\quad (\\theta_1 < \\theta_2)",
      "label_hi": "दो बिंदुओं के बीच की दूरी का त्वरित सूत्र",
      "label_en": "Distance Between Two Observation Points",
      "when_to_use_hi": "OMR में जहाजों/कार की चली दूरी सेकंडों में निकालने के लिए।",
      "when_to_use_en": "Fast OMR check for distance between two ships or positions."
    }
  ],
  "key_dates_or_facts": [
    {
      "tag": "45° नियम",
      "fact_hi": "उन्नयन कोण 45° होने पर वस्तु की ऊँचाई और छाया की लंबाई ठीक बराबर होती है।",
      "fact_en": "At 45° elevation, vertical height exactly equals horizontal shadow length."
    },
    {
      "tag": "एकांतर कोण",
      "fact_hi": "अवनमन कोण हमेशा एकांतर अंतःकोण के कारण आधार पर बने उन्नयन कोण के बराबर होता है।",
      "fact_en": "Angle of depression always equals the alternate interior angle of elevation."
    },
    {
      "tag": "टूटा पेड़",
      "fact_hi": "आँधी से टूटे पेड़ की मूल ऊँचाई = खड़ा भाग (P) + टूटा हुआ झुका भाग (H)।",
      "fact_en": "Original height of a broken tree = standing part (P) + bent hypotenuse (H)."
    },
    {
      "tag": "मान याद रखें",
      "fact_hi": "√2 ≈ 1.414 तथा √3 ≈ 1.732 (दशमलव गणना हेतु अनिवार्य)।",
      "fact_en": "√2 ≈ 1.414 and √3 ≈ 1.732 for decimal rounding."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "दो कोणों वाले चित्र में 30° को मीनार के पास और 60° को दूर लिख देना।",
      "mistake_en": "Placing 30° closer to the tower and 60° farther away.",
      "fix_hi": "हमेशा बड़ा कोण (60°) मीनार के पास और छोटा कोण (30°) दूर होता है।",
      "fix_en": "Always put the steeper angle (60°) closer to the tower and 30° farther."
    },
    {
      "mistake_hi": "टूटे पेड़ वाले सवाल में केवल खड़ा भाग AB निकालकर छोड़ देना।",
      "mistake_en": "Stopping after finding only the standing stump AB of a broken tree.",
      "fix_hi": "अंत में खड़ा भाग AB और झुका कर्ण AC दोनों जोड़कर कुल ऊँचाई लिखें।",
      "fix_en": "Always sum standing part AB and slanted broken top AC for total height."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "सूर्य का उन्नयन कोण और खंभे की छाया (OMR)",
      "topic_en": "Sun’s Elevation & Pole Shadow (OMR)",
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
      "topic_hi": "दो-त्रिभुज ऊँचाई एवं दूरी के 5-अंकीय प्रश्न (पेड़, मीनार, सड़क के खंभे)",
      "topic_en": "Two-Triangle 5-Mark Problems (Broken Tree, Tower, Equal Poles)",
      "years": [
        "2018",
        "2020",
        "2022",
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
  'bseb-10-math-ch9',
  3,
  'छात्र दृष्टि रेखा, उन्नयन कोण व अवनमन कोण में अंतर स्पष्ट कर सकेंगे, सटीक समकोण चित्र बना सकेंगे तथा एक और दो त्रिभुजों वाले 5-अंकीय ऊँचाई-दूरी प्रश्न हल कर सकेंगे।',
  'Students will distinguish line of sight, angle of elevation, and angle of depression, sketch accurate right-triangle diagrams, and solve 1- and 2-triangle 5-mark board problems.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "दृष्टि रेखा, उन्नयन व अवनमन कोण की व्यावहारिक समझ",
    "phase_en": "Visual Introduction to Elevation & Depression",
    "teacher_action_hi": "कक्षा में छात्रों से छत के पंखे (ऊपर) और फर्श पर रखे चॉक बॉक्स (नीचे) को देखने को कहें। ब्लैकबोर्ड पर क्षैतिज स्तर और Z-आकार एकांतर कोण बनाकर सिद्ध करें कि अवनमन कोण = उन्नयन कोण।",
    "teacher_action_en": "Ask students to look up at the ceiling fan and down at a chalk box. Draw the horizontal level and Z-shaped alternate angles on the board to prove depression = elevation.",
    "student_check_hi": "3 छात्रों से ब्लैकबोर्ड पर 45° और 60° की छाया-ऊँचाई का त्वरित मान निकलवाएँ।",
    "student_check_en": "Cold-call 3 students to compute height/shadow ratios at 45° and 60° on the board."
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "एक-त्रिभुज प्रश्न: पतंग, सीढ़ी और आँधी से टूटा पेड़",
    "phase_en": "Single-Triangle Models: Kite, Ladder & Broken Tree",
    "teacher_action_hi": "NCERT Ex 9.1 Q1, Q2 (टूटा पेड़) और Q5 (पतंग) को चरणबद्ध हल कराएँ। विशेष बल दें कि कब sin, कब cos और कब tan चुनना है तथा हर से √3 कैसे हटाना है।",
    "teacher_action_en": "Walk through NCERT Ex 9.1 Q1, Q2 (broken tree), and Q5 (kite). Emphasize selecting sin/cos/tan cleanly and rationalising denominators.",
    "student_check_hi": "प्रत्येक छात्र की कॉपी में 24/√3 का परिमेयीकरण (8√3) जाँचें।",
    "student_check_en": "Check every student’s notebook for clean rationalisation of 24/√3 into 8√3."
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "दो-त्रिभुज 5-अंकीय बोर्ड प्रश्न एवं PYQ अभ्यास",
    "phase_en": "Two-Triangle 5-Mark Problems & BSEB PYQ Drill",
    "teacher_action_hi": "Ex 9.1 Q8 (पेडस्टल), Q10 (सड़क के दो खंभे) और Q16 (पूरक कोण) हल कराएँ। छात्रों को 4-चरण अंक वितरण समझाएँ (चित्र 1M + समीकरण 3M + अंतिम मात्रक 1M)।",
    "teacher_action_en": "Solve Ex 9.1 Q8 (pedestal), Q10 (two poles), and Q16 (complementary angles), detailing the 5-mark rubric (diagram 1M + two equations 3M + final unit 1M).",
    "student_check_hi": "बोर्ड पर दो कोण (30° और 60°) वाले चित्र में गलत क्रम देकर छात्रों से त्रुटि पकड़वाएँ।",
    "student_check_en": "Draw an intentionally swapped 30°/60° diagram and let students spot and fix the error."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड सूत्र बॉक्स — अध्याय 9 (ऊँचाई एवं दूरी)",
    "heading_en": "Blackboard Formula Box — Chapter 9",
    "points_hi": [
      "tan 30° = 1/√3 | tan 45° = 1 | tan 60° = √3",
      "sin 30° = 1/2 | sin 60° = √3/2 | cos 30° = √3/2",
      "अवनमन कोण = उन्नयन कोण (एकांतर अंतःकोण)",
      "पूरक कोण (α + β = 90°) होने पर मीनार की ऊँचाई h = √(ab)"
    ],
    "points_en": [
      "tan 30° = 1/√3 | tan 45° = 1 | tan 60° = √3",
      "sin 30° = 1/2 | sin 60° = √3/2 | cos 30° = √3/2",
      "Angle of Depression = Angle of Elevation (Alternate interior)",
      "Complementary angles (α + β = 90°) ⇒ Tower height h = √(ab)"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "चाँदा और स्ट्रॉ से अपना क्लिनोमीटर (Clinometer) बनाएँ",
    "title_en": "Zero-Cost Protractor & Straw Clinometer",
    "materials_hi": "ज्योमेट्री बॉक्स का चाँदा, एक कागज़ की नली (स्ट्रॉ), धागा और एक छोटा रबर/पत्थर।",
    "materials_en": "Geometry protractor, rolled paper straw, thread, and a small eraser weight.",
    "steps_hi": "छात्र स्कूल के झंडे के खंभे के शिखर को स्ट्रॉ से देखें, चाँदे पर कोण पढ़ें और कदमों से खंभे तक दूरी मापकर h = x tan θ से खंभे की ऊँचाई निकालें!",
    "steps_en": "Sight the school flagpole top through the paper straw, read the elevation angle, pace the horizontal distance, and calculate flagpole height using h = x tan θ."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "NCERT Ex 9.1 के प्रश्न 1, 4 और 5 को साफ चित्र सहित कॉपी में हल करें।",
    "task_en": "Solve NCERT Ex 9.1 Q1, Q4, and Q5 with neat labelled diagrams."
  },
  {
    "level": "BOARD",
    "task_hi": "टूटा पेड़ (Q2) और भवन पर संचार मीनार (Q7) के 5-अंकीय बोर्ड उत्तर लिखें।",
    "task_en": "Write full 5-mark solutions for Broken Tree (Q2) and Tower on Building (Q7)."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "सिद्ध करें कि पूरक कोणों के लिए मीनार की ऊँचाई h = √(ab) होती है, और a = 4 m, b = 16 m के लिए h निकालें।",
    "task_en": "Prove h = √(ab) for complementary angles and evaluate h for a = 4 m, b = 16 m."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र अवनमन कोण को ऊर्ध्वाधर दीवार और दृष्टि रेखा के बीच बना कोण मान लेते हैं।",
    "misconception_en": "Students measure the angle of depression against the vertical wall instead of the horizontal line.",
    "correction_hi": "बार-बार स्पष्ट करें कि उन्नयन और अवनमन दोनों कोण हमेशा क्षैतिज रेखा (Horizontal) से ही मापे जाते हैं।",
    "correction_en": "Reinforce that BOTH elevation and depression are strictly measured from the horizontal line."
  },
  {
    "misconception_hi": "दो कोणों (30° और 60°) वाले प्रश्न में मीनार के पास 30° लिख देना।",
    "misconception_en": "Putting 30° near the tower and 60° farther away.",
    "correction_hi": "दीवार के पास खड़े होकर छत देखने का उदाहरण दें — पास जाने पर गर्दन ज़्यादा उठती है, यानी कोण बड़ा (60°) होता है।",
    "correction_en": "Demonstrate walking toward the wall: closer means tilting your head higher, so the angle is larger (60°)."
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
    '10000021-0009-4000-8000-000000000001', 'bseb-10-math', 'bseb-10-math-ch9', 'उन्नयन व अवनमन फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2024',
    'उन्नयन कोण, अवनमन कोण और उनके एकांतर संबंध को दोहराएँ।',
    'Recall angle of elevation, angle of depression, and their alternate equality.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "उन्नयन कोण और अवनमन कोण में क्या अंतर है? दोनों बराबर क्यों होते हैं?",
  "front_en": "Distinguish angle of elevation from angle of depression. Why are they equal?",
  "back_hi": "ऊपर देखने पर क्षैतिज के ऊपर = उन्नयन कोण; नीचे देखने पर क्षैतिज के नीचे = अवनमन कोण। दोनों क्षैतिज समांतर होने से एकांतर अंतःकोण बराबर होते हैं।",
  "back_en": "Looking up above horizontal = elevation; looking down below horizontal = depression. Parallel horizontals make them equal alternate interior angles.",
  "pronunciation_hi": "उन्-न-यन को-ण · अ-व-न-मन को-ण",
  "mnemonic_hi": "ट्रिक: \"उ\" से ऊपर (उन्नयन), \"अ\" से अधो/नीचे (अवनमन) — दोनों क्षैतिज से!",
  "mnemonic_en": "Tip: Elevation = Elevate (Up), Depression = Down — both from Horizontal!",
  "formula_latex": "\\angle_{\\text{elevation}} = \\angle_{\\text{depression}}"
}$json$::jsonb,
    true
  ),
  (
    '10000021-0009-4000-8000-000000000002', 'bseb-10-math', 'bseb-10-math-ch9', 'पूरक कोण शॉर्टकट फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2023',
    'मानक tan मान और पूरक कोण पर मीनार की ऊँचाई का सूत्र याद करें।',
    'Recall standard tan values and the complementary-angle tower height formula.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "tan 30°, tan 45°, tan 60° के मान तथा पूरक कोण (α + β = 90°) पर मीनार की ऊँचाई सूत्र बताएँ।",
  "front_en": "State tan 30°, tan 45°, tan 60° and the complementary-angle tower height formula.",
  "back_hi": "tan 30° = 1/√3, tan 45° = 1, tan 60° = √3। यदि दूरी a व b पर कोण पूरक हों, तो h = √(ab) (जैसे a = 4, b = 9 ⇒ h = 6 m)।",
  "back_en": "tan 30° = 1/√3, tan 45° = 1, tan 60° = √3. For complementary angles at distances a and b, h = √(ab).",
  "pronunciation_hi": "टै-न ती-स · टै-न पैं-ता-लीस · टै-न सा-ठ",
  "mnemonic_hi": "याद रखें: tan 30° (1/√3) → ×√3 → tan 45° (1) → ×√3 → tan 60° (√3)!",
  "mnemonic_en": "Multiply by √3 each step: 1/√3 → 1 → √3!",
  "formula_latex": "h = \\sqrt{ab}, \\quad \\tan 30^\\circ = \\frac{1}{\\sqrt{3}},\\; \\tan 45^\\circ = 1,\\; \\tan 60^\\circ = \\sqrt{3}"
}$json$::jsonb,
    true
  ),
  (
    '10000021-0009-4000-8000-000000000003', 'bseb-10-math', 'bseb-10-math-ch9', 'ऊँचाई-दूरी सूत्र मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2024',
    'ऊँचाई एवं दूरी की स्थिति (स्तंभ A) को सही परिणाम (स्तंभ B) से मिलाएँ:',
    'Match each height-and-distance condition (Column A) with its exact result (Column B):',
    NULL, NULL,
    'लंब/आधार = tan θ और पूरक कोण नियम h = √(ab) का प्रयोग करें।', 'Use P/B = tan θ and the complementary-angle rule h = √(ab).',
    'छाया = ऊँचाई पर 45°, ऊँचाई = √3 × छाया पर 60°, छाया = √3 × ऊँचाई पर 30°, और a=4, b=9 पर h = 6 m।', 'Height = shadow gives 45°, height = √3 × shadow gives 60°, shadow = √3 × height gives 30°, and a=4, b=9 gives h = 6 m.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "सही त्रिकोणमितीय जोड़े मिलाएँ",
  "instruction_en": "Match the right-triangle relationships accurately",
  "pairs": [
    {
      "id": "m9-mp1",
      "left_hi": "ऊँचाई = छाया की लंबाई",
      "left_en": "Height = Shadow length",
      "right_hi": "सूर्य का उन्नयन कोण = 45°",
      "right_en": "Sun’s elevation = 45°"
    },
    {
      "id": "m9-mp2",
      "left_hi": "ऊँचाई = √3 × छाया",
      "left_en": "Height = √3 × Shadow",
      "right_hi": "सूर्य का उन्नयन कोण = 60°",
      "right_en": "Sun’s elevation = 60°"
    },
    {
      "id": "m9-mp3",
      "left_hi": "छाया = √3 × ऊँचाई",
      "left_en": "Shadow = √3 × Height",
      "right_hi": "सूर्य का उन्नयन कोण = 30°",
      "right_en": "Sun’s elevation = 30°"
    },
    {
      "id": "m9-mp4",
      "left_hi": "दूरी 4 m व 9 m पर पूरक कोण",
      "left_en": "Complementary angles at 4 m & 9 m",
      "right_hi": "मीनार की ऊँचाई = 6 m",
      "right_en": "Tower height = 6 m"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000021-0009-4000-8000-000000000004', 'bseb-10-math', 'bseb-10-math-ch9', 'ऊँचाई-दूरी चित्र नामांकन लैब', 'PRACTICE', 'DIAGRAM_LABEL', 'FOUNDATION', 'BSEB 2024',
    'मीनार के ऊँचाई-दूरी चित्र में बिंदु (1), (2) और (3) को सही नाम से पहचानें:',
    'Identify labeled parts (1), (2), and (3) on the height-and-distance triangle diagram:',
    NULL, NULL,
    'ऊपर क्षैतिज से नीचे बना कोण अवनमन, तिरछी रेखा दृष्टि रेखा और नीचे बना कोण उन्नयन कोण है।', 'Angle below top horizontal is depression, slanted line is line of sight, and ground angle is elevation.',
    '(1) दृष्टि रेखा (Line of Sight), (2) उन्नयन कोण (Angle of Elevation), (3) अवनमन कोण (Angle of Depression)।', '(1) Line of Sight, (2) Angle of Elevation, (3) Angle of Depression.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "DIAGRAM_LABEL",
  "instruction_hi": "चित्र में (1), (2) और (3) का सटीक ज्यामितीय नाम चुनें",
  "instruction_en": "Select the exact geometric label for (1), (2), and (3)",
  "diagram": {
    "type": "SVG_DIAGRAM",
    "title_hi": "ऊँचाई एवं दूरी चित्र पहचानें",
    "title_en": "Identify Height & Distance Diagram Parts",
    "caption_hi": "समकोण त्रिभुज ABC में तीन मुख्य अवयव चिह्नित हैं।",
    "caption_en": "Three key elements are marked on right triangle ABC.",
    "viewBox": "0 0 560 250",
    "elements": [
      {
        "kind": "line",
        "x1": 60,
        "y1": 210,
        "x2": 500,
        "y2": 210,
        "stroke": "#334155",
        "strokeWidth": 2.5
      },
      {
        "kind": "line",
        "x1": 430,
        "y1": 50,
        "x2": 430,
        "y2": 210,
        "stroke": "#1E3A8A",
        "strokeWidth": 3.5
      },
      {
        "kind": "line",
        "x1": 230,
        "y1": 50,
        "x2": 430,
        "y2": 50,
        "stroke": "#D97706",
        "strokeWidth": 2,
        "dashed": true
      },
      {
        "kind": "line",
        "x1": 110,
        "y1": 210,
        "x2": 430,
        "y2": 50,
        "stroke": "#059669",
        "strokeWidth": 3
      },
      {
        "kind": "rect",
        "x": 414,
        "y": 194,
        "width": 16,
        "height": 16,
        "fill": "none",
        "stroke": "#1E3A8A",
        "strokeWidth": 2
      },
      {
        "kind": "label",
        "x": 455,
        "y": 135,
        "text_hi": "मीनार (h)",
        "text_en": "Tower (h)",
        "fill": "#1E3A8A",
        "fontSize": 13,
        "anchor": "start",
        "bold": true
      },
      {
        "kind": "label",
        "x": 270,
        "y": 232,
        "text_hi": "क्षैतिज आधार",
        "text_en": "Horizontal Base",
        "fill": "#334155",
        "fontSize": 12,
        "anchor": "middle",
        "bold": true
      }
    ]
  },
  "hotspots": [
    {
      "id": "m9-h1",
      "x": 270,
      "y": 130,
      "label_code": "1",
      "answer_hi": "दृष्टि रेखा (Line of Sight)",
      "answer_en": "Line of Sight",
      "options_hi": [
        "दृष्टि रेखा (Line of Sight)",
        "उन्नयन कोण",
        "अवनमन कोण"
      ],
      "options_en": [
        "Line of Sight",
        "Angle of Elevation",
        "Angle of Depression"
      ]
    },
    {
      "id": "m9-h2",
      "x": 165,
      "y": 194,
      "label_code": "2",
      "answer_hi": "उन्नयन कोण (Angle of Elevation)",
      "answer_en": "Angle of Elevation",
      "options_hi": [
        "दृष्टि रेखा (Line of Sight)",
        "उन्नयन कोण (Angle of Elevation)",
        "अवनमन कोण (Angle of Depression)"
      ],
      "options_en": [
        "Line of Sight",
        "Angle of Elevation",
        "Angle of Depression"
      ]
    },
    {
      "id": "m9-h3",
      "x": 350,
      "y": 66,
      "label_code": "3",
      "answer_hi": "अवनमन कोण (Angle of Depression)",
      "answer_en": "Angle of Depression",
      "options_hi": [
        "दृष्टि रेखा (Line of Sight)",
        "उन्नयन कोण (Angle of Elevation)",
        "अवनमन कोण (Angle of Depression)"
      ],
      "options_en": [
        "Line of Sight",
        "Angle of Elevation",
        "Angle of Depression"
      ]
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000021-0009-4000-8000-000000000005', 'bseb-10-math', 'bseb-10-math-ch9', 'प्रमेय वाक्य निर्माण', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB 2023',
    'अवनमन कोण और उन्नयन कोण के बराबर होने का नियम सही क्रम में सजाएँ:',
    'Arrange the rule equating angle of depression and angle of elevation in exact order:',
    NULL, NULL,
    '"एकांतर अंतःकोण के" से आरंभ करें और "होता है" पर समाप्त करें।', 'Start with "एकांतर अंतःकोण के" and finish with "होता है".',
    'सही नियम: "एकांतर अंतःकोण के कारण अवनमन कोण उन्नयन कोण के बराबर होता है"।', 'Exact rule: "एकांतर अंतःकोण के कारण अवनमन कोण उन्नयन कोण के बराबर होता है".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "अवनमन और उन्नयन कोण की समानता का कथन बनाएँ",
  "prompt_en": "Build the statement explaining why depression equals elevation",
  "grammar_formula": "कारण (एकांतर अंतःकोण) + अवनमन कोण + संबंध (उन्नयन कोण के बराबर होता है)",
  "tokens": [
    "एकांतर",
    "अंतःकोण",
    "के",
    "कारण",
    "अवनमन",
    "कोण",
    "उन्नयन",
    "कोण",
    "के",
    "बराबर",
    "होता",
    "है"
  ],
  "distractors": [
    "दुगुना",
    "विपरीत"
  ],
  "correct_sentence": "एकांतर अंतःकोण के कारण अवनमन कोण उन्नयन कोण के बराबर होता है",
  "pronunciation_hi": "ए-कां-तर अं-तः-कोण के का-रण अ-व-न-मन को-ण उन्-न-यन को-ण के ब-रा-बर हो-ता है"
}$json$::jsonb,
    true
  ),
  (
    '10000021-0009-4000-8000-000000000006', 'bseb-10-math', 'bseb-10-math-ch9', 'त्रुटि जाँच परिदृश्य लैब', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2025',
    'आँधी से टूटा एक पेड़ ज़मीन को पाद से $8\text{ m}$ दूरी पर $30^\circ$ के कोण पर छूता है। किस छात्र का हल पूरे 5/5 अंक पाएगा?',
    'A broken tree touches the ground $8\text{ m}$ from its foot at $30^\circ$. Which student approach wins full 5/5 marks?',
    NULL, NULL,
    'पेड़ की कुल ऊँचाई में खड़ा भाग AB और टूटा झुका भाग AC दोनों का योग व परिमेयीकरण होना चाहिए।', 'Total height must sum standing height AB and slanted hypotenuse AC, then rationalise.',
    'tan 30° से AB = 8/√3 m और cos 30° से AC = 16/√3 m निकालकर जोड़ने पर 24/√3 = 8√3 m प्राप्त होता है।', 'Computing AB = 8/√3 m via tan 30° and AC = 16/√3 m via cos 30° sums to 24/√3 = 8√3 m.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "BSEB 5-अंकीय हल जाँच: आँधी से टूटा पेड़",
  "scene_title_en": "BSEB 5-Mark Rubric Check: Storm-Broken Tree",
  "prompt_hi": "परीक्षक किस छात्र के हल को पूरे 5/5 अंक देंगे?",
  "prompt_en": "Which student solution earns full 5/5 marks?",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "Sigma",
      "label_hi": "AB = 8 tan 30° = 8/√3 m तथा AC = 8 / cos 30° = 16/√3 m निकालकर कुल ऊँचाई = 24/√3 = 8√3 m लिखना।",
      "label_en": "Find AB = 8/√3 m and AC = 16/√3 m, then sum AB + AC = 24/√3 = 8√3 m."
    },
    {
      "id": "c2",
      "icon": "FileText",
      "label_hi": "केवल खड़ा भाग AB = 8/√3 m निकालकर उसे ही पेड़ की कुल ऊँचाई मान लेना।",
      "label_en": "Find only the standing part AB = 8/√3 m and stop."
    },
    {
      "id": "c3",
      "icon": "PenTool",
      "label_hi": "केवल टूटा भाग AC = 16/√3 m निकालकर कुल ऊँचाई घोषित कर देना।",
      "label_en": "Find only the broken slanted part AC = 16/√3 m as total height."
    },
    {
      "id": "c4",
      "icon": "List",
      "label_hi": "tan 30° = √3 रखकर AB = 8√3 m लिख देना।",
      "label_en": "Substitute tan 30° = √3 to write AB = 8√3 m."
    }
  ],
  "correct_choice_id": "c1"
}$json$::jsonb,
    true
  ),
  (
    '10000021-0009-4000-8000-000000000007', 'bseb-10-math', 'bseb-10-math-ch9', 'सूर्य का उन्नयन कोण (45°)', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'यदि किसी ऊर्ध्वाधर खंभे की ऊँचाई और उसकी भूमि पर छाया की लंबाई बराबर है, तो सूर्य का उन्नयन कोण क्या होगा?',
    'If the height of a vertical pole equals the length of its shadow on the ground, what is the sun’s angle of elevation?',
    $json$[{"key":"A","text_hi":"$30^\\circ$","text_en":"$30^\\circ$"},{"key":"B","text_hi":"$45^\\circ$","text_en":"$45^\\circ$"},{"key":"C","text_hi":"$60^\\circ$","text_en":"$60^\\circ$"},{"key":"D","text_hi":"$90^\\circ$","text_en":"$90^\\circ$"}]$json$::jsonb, 'B',
    '$\tan\theta = \frac{h}{h} = 1$ किस कोण पर होता है?', 'At which angle does $\tan\theta = \frac{h}{h} = 1$?',
    '$\tan\theta = \frac{\text{height}}{\text{shadow}} = \frac{h}{h} = 1 = \tan 45^\circ \implies \theta = 45^\circ$।', '$\tan\theta = \frac{h}{h} = 1 = \tan 45^\circ \implies \theta = 45^\circ$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000021-0009-4000-8000-000000000008', 'bseb-10-math', 'bseb-10-math-ch9', 'सूर्य का उन्नयन कोण (60°)', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2025',
    'एक $6\text{ m}$ ऊँचे खंभे की पृथ्वी पर छाया $2\sqrt{3}\text{ m}$ लंबी है, तो सूर्य का उन्नयन कोण है:',
    'A $6\text{ m}$ tall pole casts a $2\sqrt{3}\text{ m}$ shadow on the ground. The sun’s angle of elevation is:',
    $json$[{"key":"A","text_hi":"$60^\\circ$","text_en":"$60^\\circ$"},{"key":"B","text_hi":"$45^\\circ$","text_en":"$45^\\circ$"},{"key":"C","text_hi":"$30^\\circ$","text_en":"$30^\\circ$"},{"key":"D","text_hi":"$15^\\circ$","text_en":"$15^\\circ$"}]$json$::jsonb, 'A',
    '$\tan\theta = \frac{6}{2\sqrt{3}}$ को सरल करें।', 'Simplify $\tan\theta = \frac{6}{2\sqrt{3}}$.',
    '$\tan\theta = \frac{6}{2\sqrt{3}} = \frac{3}{\sqrt{3}} = \sqrt{3} = \tan 60^\circ \implies \theta = 60^\circ$।', '$\tan\theta = \frac{6}{2\sqrt{3}} = \sqrt{3} = \tan 60^\circ \implies \theta = 60^\circ$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000021-0009-4000-8000-000000000009', 'bseb-10-math', 'bseb-10-math-ch9', 'मीनार की ऊँचाई गणना', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2023',
    'भूमि के एक बिंदु से जो मीनार के पाद से $30\text{ m}$ की दूरी पर है, मीनार के शिखर का उन्नयन कोण $30^\circ$ है। मीनार की ऊँचाई होगी:',
    'From a point $30\text{ m}$ away from a tower’s foot, the elevation of its top is $30^\circ$. The tower’s height is:',
    $json$[{"key":"A","text_hi":"$30\\sqrt{3}\\text{ m}$","text_en":"$30\\sqrt{3}\\text{ m}$"},{"key":"B","text_hi":"$15\\text{ m}$","text_en":"$15\\text{ m}$"},{"key":"C","text_hi":"$10\\sqrt{3}\\text{ m}$","text_en":"$10\\sqrt{3}\\text{ m}$"},{"key":"D","text_hi":"$20\\sqrt{3}\\text{ m}$","text_en":"$20\\sqrt{3}\\text{ m}$"}]$json$::jsonb, 'C',
    '$h = 30 \tan 30^\circ$ निकालें और परिमेयीकरण करें।', 'Compute $h = 30\tan 30^\circ$ and rationalise.',
    '$h = \frac{30}{\sqrt{3}} = \frac{30\sqrt{3}}{3} = 10\sqrt{3}\text{ m}$।', '$h = \frac{30}{\sqrt{3}} = 10\sqrt{3}\text{ m}$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000021-0009-4000-8000-000000000010', 'bseb-10-math', 'bseb-10-math-ch9', 'पतंग की डोर (sin θ)', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2022',
    'भूमि से $60\text{ m}$ की ऊँचाई पर एक पतंग उड़ रही है। यदि डोर भूमि के साथ $60^\circ$ का कोण बनाती है, तो तनी हुई डोर की लंबाई होगी:',
    'A kite flies at a height of $60\text{ m}$ above the ground. If its taut string makes $60^\circ$ with the ground, the string length is:',
    $json$[{"key":"A","text_hi":"$30\\sqrt{3}\\text{ m}$","text_en":"$30\\sqrt{3}\\text{ m}$"},{"key":"B","text_hi":"$60\\sqrt{3}\\text{ m}$","text_en":"$60\\sqrt{3}\\text{ m}$"},{"key":"C","text_hi":"$20\\sqrt{3}\\text{ m}$","text_en":"$20\\sqrt{3}\\text{ m}$"},{"key":"D","text_hi":"$40\\sqrt{3}\\text{ m}$","text_en":"$40\\sqrt{3}\\text{ m}$"}]$json$::jsonb, 'D',
    '$\sin 60^\circ = \frac{60}{l}$ में $\sin 60^\circ = \frac{\sqrt{3}}{2}$ रखें।', 'Use $\sin 60^\circ = \frac{60}{l}$ with $\sin 60^\circ = \frac{\sqrt{3}}{2}$.',
    '$l = \frac{120}{\sqrt{3}} = \frac{120\sqrt{3}}{3} = 40\sqrt{3}\text{ m}$।', '$l = \frac{120}{\sqrt{3}} = 40\sqrt{3}\text{ m}$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000021-0009-4000-8000-000000000011', 'bseb-10-math', 'bseb-10-math-ch9', 'सर्कस की रस्सी (sin 30°)', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2021',
    'सर्कस का एक कलाकार $20\text{ m}$ लंबी डोर पर चढ़ रहा है जो भूमि से $30^\circ$ का कोण बनाती है। खंभे की ऊँचाई क्या है?',
    'A circus artist climbs a $20\text{ m}$ rope inclined at $30^\circ$ to the ground. What is the pole’s height?',
    $json$[{"key":"A","text_hi":"$10\\text{ m}$","text_en":"$10\\text{ m}$"},{"key":"B","text_hi":"$10\\sqrt{3}\\text{ m}$","text_en":"$10\\sqrt{3}\\text{ m}$"},{"key":"C","text_hi":"$20\\sqrt{3}\\text{ m}$","text_en":"$20\\sqrt{3}\\text{ m}$"},{"key":"D","text_hi":"$40\\text{ m}$","text_en":"$40\\text{ m}$"}]$json$::jsonb, 'A',
    '$h = 20 \sin 30^\circ$ निकालें।', 'Evaluate $h = 20\sin 30^\circ$.',
    '$h = 20 \times \frac{1}{2} = 10\text{ m}$।', '$h = 20 \times \frac{1}{2} = 10\text{ m}$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000021-0009-4000-8000-000000000012', 'bseb-10-math', 'bseb-10-math-ch9', 'छाया और कोण अनुपात (30°)', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    'यदि किसी मीनार की छाया की लंबाई उसकी ऊँचाई की $\sqrt{3}$ गुनी है, तो सूर्य का उन्नयन कोण क्या होगा?',
    'If the shadow of a tower is $\sqrt{3}$ times its height, what is the sun’s angle of elevation?',
    $json$[{"key":"A","text_hi":"$60^\\circ$","text_en":"$60^\\circ$"},{"key":"B","text_hi":"$30^\\circ$","text_en":"$30^\\circ$"},{"key":"C","text_hi":"$45^\\circ$","text_en":"$45^\\circ$"},{"key":"D","text_hi":"$75^\\circ$","text_en":"$75^\\circ$"}]$json$::jsonb, 'B',
    '$\tan\theta = \frac{h}{\sqrt{3}h} = \frac{1}{\sqrt{3}}$।', 'Evaluate $\tan\theta = \frac{h}{\sqrt{3}h} = \frac{1}{\sqrt{3}}$.',
    '$\tan\theta = \frac{1}{\sqrt{3}} = \tan 30^\circ \implies \theta = 30^\circ$।', '$\tan\theta = \frac{1}{\sqrt{3}} = \tan 30^\circ \implies \theta = 30^\circ$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000021-0009-4000-8000-000000000013', 'bseb-10-math', 'bseb-10-math-ch9', 'पूरक कोण मीनार ऊँचाई', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2023',
    'मीनार के आधार से एक सरल रेखा में $9\text{ m}$ और $16\text{ m}$ दूरी पर स्थित दो बिंदुओं से शिखर के उन्नयन कोण पूरक हैं। मीनार की ऊँचाई होगी:',
    'Angles of elevation of a tower top from points $9\text{ m}$ and $16\text{ m}$ from its base in a line are complementary. The tower’s height is:',
    $json$[{"key":"A","text_hi":"$12.5\\text{ m}$","text_en":"$12.5\\text{ m}$"},{"key":"B","text_hi":"$10\\text{ m}$","text_en":"$10\\text{ m}$"},{"key":"C","text_hi":"$12\\text{ m}$","text_en":"$12\\text{ m}$"},{"key":"D","text_hi":"$15\\text{ m}$","text_en":"$15\\text{ m}$"}]$json$::jsonb, 'C',
    'पूरक कोण सूत्र $h = \sqrt{ab}$ लगाएँ।', 'Apply the complementary-angle formula $h = \sqrt{ab}$.',
    '$h = \sqrt{9 \times 16} = \sqrt{144} = 12\text{ m}$।', '$h = \sqrt{9 \times 16} = \sqrt{144} = 12\text{ m}$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000021-0009-4000-8000-000000000014', 'bseb-10-math', 'bseb-10-math-ch9', 'दो जहाजों के बीच दूरी', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2025',
    '$75\text{ m}$ ऊँचे प्रकाश-स्तंभ के शिखर से समुद्र में एक ही ओर दो जहाजों के अवनमन कोण $30^\circ$ और $45^\circ$ हैं। दोनों जहाजों के बीच की दूरी है:',
    'From a $75\text{ m}$ lighthouse, angles of depression of two ships on the same side are $30^\circ$ and $45^\circ$. The distance between the ships is:',
    $json$[{"key":"A","text_hi":"$75\\sqrt{3}\\text{ m}$","text_en":"$75\\sqrt{3}\\text{ m}$"},{"key":"B","text_hi":"$75(\\sqrt{3} + 1)\\text{ m}$","text_en":"$75(\\sqrt{3} + 1)\\text{ m}$"},{"key":"C","text_hi":"$150\\text{ m}$","text_en":"$150\\text{ m}$"},{"key":"D","text_hi":"$75(\\sqrt{3} - 1)\\text{ m}$","text_en":"$75(\\sqrt{3} - 1)\\text{ m}$"}]$json$::jsonb, 'D',
    'निकट जहाज $75\text{ m}$ पर और दूर जहाज $75\sqrt{3}\text{ m}$ पर है — दोनों का अंतर निकालें।', 'Subtract the closer ship distance $75\text{ m}$ from the farther distance $75\sqrt{3}\text{ m}$.',
    'दूरी $d = 75\sqrt{3} - 75 = 75(\sqrt{3} - 1)\text{ m}$।', 'Distance $d = 75\sqrt{3} - 75 = 75(\sqrt{3} - 1)\text{ m}$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000021-0009-4000-8000-000000000015', 'bseb-10-math', 'bseb-10-math-ch9', 'Exam Pool: 12 m खंभा और छाया', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2024',
    '$12\text{ m}$ ऊँचे खंभे की ज़मीन पर पड़ रही छाया की लंबाई $4\sqrt{3}\text{ m}$ है। सूर्य का उन्नयन कोण क्या होगा?',
    'A $12\text{ m}$ high pole casts a $4\sqrt{3}\text{ m}$ shadow on the ground. What is the sun’s angle of elevation?',
    $json$[{"key":"A","text_hi":"$60^\\circ$","text_en":"$60^\\circ$"},{"key":"B","text_hi":"$45^\\circ$","text_en":"$45^\\circ$"},{"key":"C","text_hi":"$30^\\circ$","text_en":"$30^\\circ$"},{"key":"D","text_hi":"$90^\\circ$","text_en":"$90^\\circ$"}]$json$::jsonb, 'A',
    '$\tan\theta = \frac{12}{4\sqrt{3}}$ निकालें।', 'Compute $\tan\theta = \frac{12}{4\sqrt{3}}$.',
    '$\tan\theta = \frac{3}{\sqrt{3}} = \sqrt{3} \implies \theta = 60^\circ$।', '$\tan\theta = \frac{3}{\sqrt{3}} = \sqrt{3} \implies \theta = 60^\circ$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000021-0009-4000-8000-000000000016', 'bseb-10-math', 'bseb-10-math-ch9', 'Exam Pool: सीढ़ी की लंबाई', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2023',
    'एक सीढ़ी दीवार के सहारे $60^\circ$ के कोण पर टिकी है और इसका निचला सिरा दीवार से $4.5\text{ m}$ दूर है। सीढ़ी की लंबाई क्या है?',
    'A ladder leans against a wall at $60^\circ$ to the ground with its foot $4.5\text{ m}$ from the wall. What is the ladder’s length?',
    $json$[{"key":"A","text_hi":"$4.5\\sqrt{3}\\text{ m}$","text_en":"$4.5\\sqrt{3}\\text{ m}$"},{"key":"B","text_hi":"$9\\text{ m}$","text_en":"$9\\text{ m}$"},{"key":"C","text_hi":"$6\\text{ m}$","text_en":"$6\\text{ m}$"},{"key":"D","text_hi":"$9\\sqrt{2}\\text{ m}$","text_en":"$9\\sqrt{2}\\text{ m}$"}]$json$::jsonb, 'B',
    '$\cos 60^\circ = \frac{4.5}{l}$ प्रयोग करें।', 'Apply $\cos 60^\circ = \frac{4.5}{l}$.',
    '$\frac{1}{2} = \frac{4.5}{l} \implies l = 9\text{ m}$।', '$\frac{1}{2} = \frac{4.5}{l} \implies l = 9\text{ m}$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000021-0009-4000-8000-000000000017', 'bseb-10-math', 'bseb-10-math-ch9', 'Exam Pool: दो समान खंभों की ऊँचाई', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2022',
    '$80\text{ m}$ चौड़ी सड़क के दोनों ओर दो समान ऊँचाई के खंभे हैं। बीच के एक बिंदु से उनके उन्नयन कोण $60^\circ$ और $30^\circ$ हैं। खंभों की ऊँचाई होगी:',
    'Two equal poles stand opposite each other across an $80\text{ m}$ road. From a point between them, elevations are $60^\circ$ and $30^\circ$. Each pole’s height is:',
    $json$[{"key":"A","text_hi":"$40\\sqrt{3}\\text{ m}$","text_en":"$40\\sqrt{3}\\text{ m}$"},{"key":"B","text_hi":"$20\\text{ m}$","text_en":"$20\\text{ m}$"},{"key":"C","text_hi":"$20\\sqrt{3}\\text{ m}$","text_en":"$20\\sqrt{3}\\text{ m}$"},{"key":"D","text_hi":"$10\\sqrt{3}\\text{ m}$","text_en":"$10\\sqrt{3}\\text{ m}$"}]$json$::jsonb, 'C',
    '$x\sqrt{3} = \frac{80 - x}{\sqrt{3}}$ से $x$ निकालें, फिर $h = x\sqrt{3}$।', 'Solve $x\sqrt{3} = \frac{80 - x}{\sqrt{3}}$ for $x$, then compute $h = x\sqrt{3}$.',
    '$3x = 80 - x \implies 4x = 80 \implies x = 20\text{ m} \implies h = 20\sqrt{3}\text{ m}$।', '$4x = 80 \implies x = 20\text{ m} \implies h = 20\sqrt{3}\text{ m}$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000021-0009-4000-8000-000000000018', 'bseb-10-math', 'bseb-10-math-ch9', 'Exam Pool: नदी के पुल की चौड़ाई', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2025',
    'नदी के ऊपर $3\text{ m}$ ऊँचे पुल से दोनों किनारों के अवनमन कोण $30^\circ$ और $45^\circ$ हैं। नदी की चौड़ाई होगी:',
    'From a bridge $3\text{ m}$ above a river, angles of depression of opposite banks are $30^\circ$ and $45^\circ$. The river’s width is:',
    $json$[{"key":"A","text_hi":"$3(\\sqrt{3} - 1)\\text{ m}$","text_en":"$3(\\sqrt{3} - 1)\\text{ m}$"},{"key":"B","text_hi":"$3\\sqrt{3}\\text{ m}$","text_en":"$3\\sqrt{3}\\text{ m}$"},{"key":"C","text_hi":"$6\\text{ m}$","text_en":"$6\\text{ m}$"},{"key":"D","text_hi":"$3(\\sqrt{3} + 1)\\text{ m}$","text_en":"$3(\\sqrt{3} + 1)\\text{ m}$"}]$json$::jsonb, 'D',
    'एक किनारा $3\sqrt{3}\text{ m}$ और दूसरा किनारा $3\text{ m}$ पर है — दोनों को जोड़ें।', 'Sum the two bank distances: $3\sqrt{3}\text{ m}$ and $3\text{ m}$.',
    'नदी की चौड़ाई $= 3\sqrt{3} + 3 = 3(\sqrt{3} + 1)\text{ m}$।', 'River width $= 3\sqrt{3} + 3 = 3(\sqrt{3} + 1)\text{ m}$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000021-0009-4000-8000-000000000019', 'bseb-10-math', 'bseb-10-math-ch9', 'लघु उत्तरीय (2 अंक): मीनार की ऊँचाई', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2024',
    'भूमि के एक बिंदु से जो मीनार के पाद-बिंदु से $30\text{ m}$ की दूरी पर है, मीनार के शिखर का उन्नयन कोण $30^\circ$ है। मीनार की ऊँचाई ज्ञात कीजिए।',
    'The angle of elevation of the top of a tower from a point on the ground $30\text{ m}$ away from its foot is $30^\circ$. Find the height of the tower.',
    NULL, NULL,
    'समकोण त्रिभुज बनाकर $\tan 30^\circ = \frac{h}{30}$ लगाएँ और हर का परिमेयीकरण करें।', 'Apply $\tan 30^\circ = \frac{h}{30}$ in the right triangle and rationalise the denominator.',
    NULL, NULL,
    '1. **चित्र एवं माना:** माना मीनार की ऊँचाई $AB = h$ तथा पाद से बिंदु $C$ की दूरी $BC = 30\text{ m}$ है। उन्नयन कोण $\angle ACB = 30^\circ$।
2. **गणना:** समकोण $\triangle ABC$ में:
$$\tan 30^\circ = \frac{AB}{BC} \implies \frac{1}{\sqrt{3}} = \frac{h}{30}$$
$$h = \frac{30}{\sqrt{3}} = \frac{30 \times \sqrt{3}}{\sqrt{3} \times \sqrt{3}} = \frac{30\sqrt{3}}{3} = 10\sqrt{3}\text{ m}$$
अतः मीनार की ऊँचाई **$10\sqrt{3}\text{ m}$** है।', '1. **Setup:** Let tower height $AB = h$, distance $BC = 30\text{ m}$, and $\angle ACB = 30^\circ$.
2. **Calculation:** In right $\triangle ABC$:
$$\tan 30^\circ = \frac{h}{30} \implies \frac{1}{\sqrt{3}} = \frac{h}{30} \implies h = \frac{30}{\sqrt{3}} = 10\sqrt{3}\text{ m}$$
Hence, the height of the tower is **$10\sqrt{3}\text{ m}$**.',
    $json$[{"cue_hi":"लंब/आधार = tan 30° = 1/√3","cue_en":"P/B = tan 30° = 1/√3"},{"cue_hi":"30/√3 का परिमेयीकरण = 10√3 m","cue_en":"Rationalise 30/√3 = 10√3 m"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"सही समकोण त्रिभुज सेटअप व tan 30° = h/30 समीकरण लिखना","criterion_en":"Setting up the right triangle and writing tan 30° = h/30"},{"step_no":2,"marks":1,"criterion_hi":"हर का परिमेयीकरण कर सटीक उत्तर 10√3 m मात्रक सहित प्राप्त करना","criterion_en":"Rationalising and obtaining exact height 10√3 m with units"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000021-0009-4000-8000-000000000020', 'bseb-10-math', 'bseb-10-math-ch9', 'दीर्घ उत्तरीय (5 अंक): दो समान खंभे (Ex 9.1 Q10)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2025',
    'एक $80\text{ m}$ चौड़ी सड़क के दोनों ओर आमने-सामने समान लंबाई वाले दो खंभे लगे हुए हैं। इन दोनों खंभों के बीच सड़क के एक बिंदु से खंभों के शिखर के उन्नयन कोण क्रमशः $60^\circ$ और $30^\circ$ हैं। खंभों की ऊँचाई और खंभों से बिंदु की दूरी ज्ञात कीजिए।',
    'Two poles of equal heights stand opposite each other on either side of an $80\text{ m}$ wide road. From a point between them on the road, the angles of elevation of the tops are $60^\circ$ and $30^\circ$ respectively. Find the height of the poles and the distances of the point from the poles.',
    NULL, NULL,
    'सड़क की चौड़ाई $80\text{ m}$ को $x$ और $(80 - x)$ में बाँटें तथा दोनों समकोण त्रिभुजों से $h$ बराबर करें।', 'Split the $80\text{ m}$ road into $x$ and $(80 - x)$, then equate $h$ from both right triangles.',
    NULL, NULL,
    '1. **चित्र एवं मान:** माना $AB = CD = h$ दो समान खंभे हैं और सड़क की चौड़ाई $BD = 80\text{ m}$ है। माना सड़क पर बिंदु $P$ पहले खंभे $B$ से $BP = x\text{ m}$ दूरी पर है, तो दूसरे खंभे से दूरी $PD = (80 - x)\text{ m}$ होगी। दिया है $\angle APB = 60^\circ$ तथा $\angle CPD = 30^\circ$।
2. **प्रथम समकोण $\triangle ABP$ में:**
$$\tan 60^\circ = \frac{h}{x} \implies \sqrt{3} = \frac{h}{x} \implies h = x\sqrt{3} \quad \cdots (1)$$
3. **द्वितीय समकोण $\triangle CDP$ में:**
$$\tan 30^\circ = \frac{h}{80 - x} \implies \frac{1}{\sqrt{3}} = \frac{h}{80 - x} \implies h\sqrt{3} = 80 - x \quad \cdots (2)$$
4. **हल एवं अंतिम निष्कर्ष:** समीकरण $(1)$ से $h = x\sqrt{3}$ को समीकरण $(2)$ में रखने पर:
$$(x\sqrt{3})\sqrt{3} = 80 - x \implies 3x = 80 - x \implies 4x = 80 \implies x = 20\text{ m}$$
अतः दूसरे खंभे से दूरी $= 80 - 20 = 60\text{ m}$ तथा प्रत्येक खंभे की ऊँचाई:
$$h = 20\sqrt{3}\text{ m}$$
**उत्तर:** खंभों की ऊँचाई $= 20\sqrt{3}\text{ m}$ तथा बिंदु की दोनों खंभों से दूरियाँ क्रमशः $20\text{ m}$ और $60\text{ m}$ हैं।', '1. **Setup:** Let $AB = CD = h$ be the two equal poles across road $BD = 80\text{ m}$. Let point $P$ lie at distance $BP = x\text{ m}$ from pole $AB$, so $PD = (80 - x)\text{ m}$, with $\angle APB = 60^\circ$ and $\angle CPD = 30^\circ$.
2. **In right $\triangle ABP$:**
$$\tan 60^\circ = \frac{h}{x} \implies h = x\sqrt{3} \quad \cdots (1)$$
3. **In right $\triangle CDP$:**
$$\tan 30^\circ = \frac{h}{80 - x} \implies h\sqrt{3} = 80 - x \quad \cdots (2)$$
4. **Solve:** Substituting $(1)$ into $(2)$:
$$3x = 80 - x \implies 4x = 80 \implies x = 20\text{ m}$$
Hence $PD = 80 - 20 = 60\text{ m}$ and $h = 20\sqrt{3}\text{ m}$.
**Answer:** Height of each pole $= 20\sqrt{3}\text{ m}$; distances from the poles are $20\text{ m}$ and $60\text{ m}$.',
    $json$[{"cue_hi":"सड़क विभाजन: x और (80 - x)","cue_en":"Split road into x and (80 - x)"},{"cue_hi":"समीकरण (1): h = x√3 (60° वाला त्रिभुज)","cue_en":"Eq (1): h = x√3 from 60° triangle"},{"cue_hi":"समीकरण (2): h√3 = 80 - x ⇒ 4x = 80 ⇒ x = 20","cue_en":"Eq (2): h√3 = 80 - x ⇒ 4x = 80 ⇒ x = 20"},{"cue_hi":"अंतिम तीनों उत्तर: h = 20√3 m, 20 m व 60 m","cue_en":"State all 3 values: 20√3 m, 20 m, 60 m"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"सही नामांकित चित्र व x, (80 - x) की कल्पना","criterion_en":"Neat labelled diagram defining x and (80 - x)"},{"step_no":2,"marks":1.5,"criterion_hi":"दोनों समकोण त्रिभुजों से समीकरण h = x√3 तथा h√3 = 80 - x बनाना","criterion_en":"Deriving both equations h = x√3 and h√3 = 80 - x"},{"step_no":3,"marks":1.5,"criterion_hi":"प्रतिस्थापन द्वारा x = 20 m और 80 - x = 60 m ज्ञात करना","criterion_en":"Solving via substitution for x = 20 m and 60 m"},{"step_no":4,"marks":1,"criterion_hi":"खंभे की ऊँचाई h = 20√3 m मात्रक सहित स्पष्ट लिखना","criterion_en":"Computing pole height h = 20√3 m with proper units"}]$json$::jsonb,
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
-- CHAPTER 10: BSEB-10-MATH-CH10 — Circles
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-math-ch10',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: वृत्त (Circles — स्पर्श रेखा के दो महाप्रमेय)",
  "title_en": "30-Second Mindmap: Circles (Two Master Tangent Theorems)",
  "read_time_seconds": 30,
  "central_node": {
    "id": "m10-root",
    "label_hi": "वृत्त और स्पर्श रेखा (Circles & Tangents)",
    "label_en": "Circles & Tangents",
    "subtitle_hi": "प्रमेय 10.1 (90°) + प्रमेय 10.2 (PA = PB) = पूरा अध्याय!",
    "subtitle_en": "Theorem 10.1 (90°) + Theorem 10.2 (PA = PB) = Whole Chapter!"
  },
  "branches": [
    {
      "id": "m10-b1",
      "label_hi": "1. रेखा और वृत्त के 3 संबंध",
      "label_en": "1. 3 Line-Circle Relations",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "m10-b1a",
          "label_hi": "अप्रतिच्छेदी रेखा: 0 उभयनिष्ठ बिंदु",
          "label_en": "Non-intersecting line: 0 common points"
        },
        {
          "id": "m10-b1b",
          "label_hi": "स्पर्श रेखा (Tangent): केवल 1 स्पर्श बिंदु",
          "label_en": "Tangent: exactly 1 point of contact"
        },
        {
          "id": "m10-b1c",
          "label_hi": "छेदक रेखा (Secant): ठीक 2 प्रतिच्छेद बिंदु",
          "label_en": "Secant: intersects at exactly 2 points"
        }
      ]
    },
    {
      "id": "m10-b2",
      "label_hi": "2. प्रमेय 10.1 (90° लंब नियम)",
      "label_en": "2. Theorem 10.1 (90° Perpendicular)",
      "color": "#047857",
      "formula_latex": "OP \\perp XY \\implies OP^2 + PT^2 = OT^2",
      "children": [
        {
          "id": "m10-b2a",
          "label_hi": "स्पर्श बिंदु से जाने वाली त्रिज्या स्पर्श रेखा पर लंब (90°)",
          "label_en": "Radius through contact point is perpendicular to tangent"
        },
        {
          "id": "m10-b2b",
          "label_hi": "पाइथागोरस: PT = √(OT² − r²)",
          "label_en": "Pythagoras: PT = √(OT² − r²)"
        }
      ]
    },
    {
      "id": "m10-b3",
      "label_hi": "3. प्रमेय 10.2 (समान स्पर्श रेखाएँ)",
      "label_en": "3. Theorem 10.2 (Equal Tangents)",
      "color": "#B45309",
      "formula_latex": "PA = PB, \\quad \\angle APB + \\angle AOB = 180^\\circ",
      "children": [
        {
          "id": "m10-b3a",
          "label_hi": "बाह्य बिंदु P से खींची गई दोनों स्पर्श रेखाएँ बराबर (PA = PB)",
          "label_en": "Tangents from external point P are equal (PA = PB)"
        },
        {
          "id": "m10-b3b",
          "label_hi": "केंद्र कोण और बाह्य कोण संपूरक (योग = 180°)",
          "label_en": "Central angle + external angle = 180° (supplementary)"
        }
      ]
    },
    {
      "id": "m10-b4",
      "label_hi": "4. स्पर्श रेखाओं की संख्या (OMR हिट)",
      "label_en": "4. Number of Tangents (OMR Hits)",
      "color": "#7C3AED",
      "children": [
        {
          "id": "m10-b4a",
          "label_hi": "अंदर के बिंदु से: 0 | वृत्त पर स्थित बिंदु से: 1 | बाह्य बिंदु से: 2",
          "label_en": "Inside: 0 | On circle: 1 | Outside: 2 tangents"
        },
        {
          "id": "m10-b4b",
          "label_hi": "एक वृत्त पर अधिकतम 2 समांतर स्पर्श रेखाएँ व अनंत कुल स्पर्श रेखाएँ",
          "label_en": "At most 2 parallel tangents; infinitely many total tangents"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "math10-sec1-tangent-basics",
    "order": 1,
    "heading_hi": "1. स्पर्श रेखा क्या है? साइकिल के पहिए और सड़क का जीवंत उदाहरण",
    "heading_en": "1. What Is a Tangent? The Bicycle Wheel & Road Analogy",
    "analogy_hi": "जब आप स्कूल जाते समय बिहार की सीधी पक्की सड़क पर **साइकिल** चलाते हैं, तो ज़रा पहिए को ध्यान से देखिए! पूरा गोल पहिया (वृत्त) समतल सड़क (सरल रेखा) को एक समय पर **ठीक एक ही बिंदु** पर छूता है — वही सड़क उस पहिए की **स्पर्श रेखा (Tangent)** है! और उस स्पर्श बिंदु से पहिए के केंद्र (धुरी) तक जाने वाली सीधी **तीली (Spoke / त्रिज्या)** सड़क के साथ ठीक **$90^\\circ$ का समकोण** बनाती है! यही है आपका **प्रमेय 10.1**!",
    "analogy_en": "Watch your **bicycle wheel** rolling along a flat road to school! At any instant, the circular rim touches the straight road at **exactly one single point** — the road is a **Tangent** to the wheel! And the straight **spoke (radius)** running from the hub down to that contact point stands at an exact **$90^\\circ$ right angle** to the road — that is **Theorem 10.1** in real life!",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "प्रमेय 10.1 (OP ⊥ XY) एवं प्रमेय 10.2 (PA = PB) एक ही चित्र में",
      "title_en": "Theorem 10.1 (OA ⊥ PA) & Theorem 10.2 (PA = PB) in One Visual",
      "caption_hi": "बाह्य बिंदु P से दो स्पर्श रेखाएँ PA और PB खींची गई हैं। OA ⊥ PA, OB ⊥ PB, PA = PB तथा ∠APB + ∠AOB = 180°।",
      "caption_en": "From external point P, tangents PA and PB touch the circle at A and B: OA ⊥ PA, OB ⊥ PB, PA = PB, and ∠APB + ∠AOB = 180°.",
      "viewBox": "0 0 620 280",
      "elements": [
        {
          "kind": "circle",
          "cx": 210,
          "cy": 140,
          "r": 90,
          "fill": "#EFF6FF",
          "stroke": "#1E3A8A",
          "strokeWidth": 3
        },
        {
          "kind": "line",
          "x1": 210,
          "y1": 140,
          "x2": 264,
          "y2": 68,
          "stroke": "#059669",
          "strokeWidth": 2.5
        },
        {
          "kind": "line",
          "x1": 210,
          "y1": 140,
          "x2": 264,
          "y2": 212,
          "stroke": "#059669",
          "strokeWidth": 2.5
        },
        {
          "kind": "line",
          "x1": 210,
          "y1": 140,
          "x2": 520,
          "y2": 140,
          "stroke": "#94A3B8",
          "strokeWidth": 2,
          "dashed": true
        },
        {
          "kind": "line",
          "x1": 520,
          "y1": 140,
          "x2": 264,
          "y2": 68,
          "stroke": "#D97706",
          "strokeWidth": 3
        },
        {
          "kind": "line",
          "x1": 520,
          "y1": 140,
          "x2": 264,
          "y2": 212,
          "stroke": "#D97706",
          "strokeWidth": 3
        },
        {
          "kind": "circle",
          "cx": 210,
          "cy": 140,
          "r": 5,
          "fill": "#1E3A8A"
        },
        {
          "kind": "circle",
          "cx": 264,
          "cy": 68,
          "r": 5,
          "fill": "#DC2626"
        },
        {
          "kind": "circle",
          "cx": 264,
          "cy": 212,
          "r": 5,
          "fill": "#DC2626"
        },
        {
          "kind": "circle",
          "cx": 520,
          "cy": 140,
          "r": 5,
          "fill": "#D97706"
        },
        {
          "kind": "label",
          "x": 194,
          "y": 145,
          "text_hi": "O",
          "text_en": "O",
          "fill": "#1E3A8A",
          "fontSize": 15,
          "anchor": "end",
          "bold": true
        },
        {
          "kind": "label",
          "x": 264,
          "y": 52,
          "text_hi": "A (90°)",
          "text_en": "A (90°)",
          "fill": "#DC2626",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 264,
          "y": 235,
          "text_hi": "B (90°)",
          "text_en": "B (90°)",
          "fill": "#DC2626",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 536,
          "y": 145,
          "text_hi": "P (बाह्य बिंदु)",
          "text_en": "P (External)",
          "fill": "#D97706",
          "fontSize": 13,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "label",
          "x": 224,
          "y": 98,
          "text_hi": "r",
          "text_en": "r",
          "fill": "#059669",
          "fontSize": 14,
          "anchor": "end",
          "bold": true
        },
        {
          "kind": "label",
          "x": 400,
          "y": 88,
          "text_hi": "स्पर्श रेखा PA",
          "text_en": "Tangent PA",
          "fill": "#D97706",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 400,
          "y": 205,
          "text_hi": "स्पर्श रेखा PB = PA",
          "text_en": "Tangent PB = PA",
          "fill": "#D97706",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        }
      ]
    },
    "concept_md_hi": "### स्पर्श रेखा के 5 अनिवार्य तथ्य (हर साल 2–3 OMR प्रश्न पक्के!)\n1. **स्पर्श रेखा (Tangent):** वह रेखा जो वृत्त को केवल **एक ही बिंदु** (स्पर्श बिंदु) पर प्रतिच्छेद करती है।\n2. **छेदक रेखा (Secant):** वह रेखा जो वृत्त को **दो भिन्न बिंदुओं** पर काटती है। (स्पर्श रेखा, छेदक रेखा की एक विशेष दशा है जब दोनों सिरे संपाती हो जाएँ।)\n3. **स्पर्श रेखाओं की गिनती:**\n   - वृत्त के **अंदर** स्थित बिंदु से: **$0$ स्पर्श रेखाएँ**।\n   - वृत्त **पर** स्थित बिंदु से: **ठीक $1$ स्पर्श रेखा**।\n   - वृत्त के **बाहर** स्थित बिंदु से: **ठीक $2$ स्पर्श रेखाएँ**।\n   - एक वृत्त पर कुल स्पर्श रेखाएँ: **अपरिमित रूप से अनेक (Infinite)**।\n   - एक वृत्त पर समांतर स्पर्श रेखाएँ: **अधिकतम $2$** (व्यास के दोनों सिरों पर)।\n4. **प्रमेय 10.1:** वृत्त के किसी बिंदु पर स्पर्श रेखा, स्पर्श बिंदु से जाने वाली त्रिज्या पर **लंब ($90^\\circ$)** होती है:\n$$OP \\perp XY \\implies \\angle OPY = 90^\\circ$$\n5. **पाइथागोरस सूत्र:** यदि त्रिज्या $= r$ और केंद्र से बाह्य बिंदु की दूरी $= d$, तो स्पर्श रेखा की लंबाई:\n$$l = \\sqrt{d^2 - r^2}$$",
    "concept_md_en": "### 5 Essential Circle-Tangent Facts (Guaranteed 2–3 OMR Marks!)\n1. **Tangent:** A line intersecting a circle at **exactly one point** (point of contact).\n2. **Secant:** A line intersecting a circle at **two distinct points**.\n3. **Tangent Count Rules:**\n   - From a point **inside** the circle: **$0$ tangents**.\n   - From a point **on** the circle: **exactly $1$ tangent**.\n   - From a point **outside** the circle: **exactly $2$ tangents**.\n   - Total tangents to a circle: **infinitely many**; maximum **parallel tangents**: **$2$**.\n4. **Theorem 10.1:** The tangent at any point of a circle is **perpendicular ($90^\\circ$)** to the radius through the point of contact:\n$$OP \\perp XY \\implies \\angle OPY = 90^\\circ$$\n5. **Pythagoras Length Formula:** With radius $r$ and centre-to-external-point distance $d$, tangent length is:\n$$l = \\sqrt{d^2 - r^2}$$",
    "exam_tip_hi": "OMR जाल से बचें: \"वृत्त की कितनी स्पर्श रेखाएँ हो सकती हैं?\" $\\Rightarrow$ **अनंत**, पर \"वृत्त की कितनी **समांतर** स्पर्श रेखाएँ हो सकती हैं?\" $\\Rightarrow$ **2**! शब्द \"समांतर\" ध्यान से पढ़ें!",
    "exam_tip_en": "Watch the OMR trap: \"How many tangents can a circle have?\" $\\Rightarrow$ **Infinite**; \"How many **parallel** tangents can a circle have?\" $\\Rightarrow$ **2**!",
    "glossary_terms": [
      {
        "term_hi": "स्पर्श रेखा",
        "term_en": "Tangent",
        "pronunciation_hi": "स्पर्-श रे-खा",
        "definition_hi": "वृत्त को ठीक एक बिंदु पर छूकर जाने वाली सरल रेखा।",
        "definition_en": "A straight line that touches a circle at exactly one point."
      },
      {
        "term_hi": "छेदक रेखा",
        "term_en": "Secant",
        "pronunciation_hi": "छे-दक रे-खा",
        "definition_hi": "वृत्त को दो अलग-अलग बिंदुओं पर प्रतिच्छेद करने वाली रेखा।",
        "definition_en": "A line that cuts a circle at two distinct points."
      },
      {
        "term_hi": "स्पर्श बिंदु",
        "term_en": "Point of Contact",
        "pronunciation_hi": "स्पर्-श बिं-दु",
        "definition_hi": "वृत्त तथा उसकी स्पर्श रेखा का एकमात्र उभयनिष्ठ बिंदु।",
        "definition_en": "The unique common point shared by a circle and its tangent."
      }
    ],
    "quick_check": {
      "q_hi": "$5\\text{ cm}$ त्रिज्या वाले वृत्त के केंद्र से $13\\text{ cm}$ दूर स्थित बाह्य बिंदु $Q$ से खींची गई स्पर्श रेखा की लंबाई ज्ञात करें।",
      "q_en": "Find the length of a tangent from point $Q$ at distance $13\\text{ cm}$ from the centre of a circle of radius $5\\text{ cm}$.",
      "answer_hi": "$l = \\sqrt{13^2 - 5^2} = \\sqrt{169 - 25} = \\sqrt{144} = 12\\text{ cm}$।",
      "answer_en": "$l = \\sqrt{13^2 - 5^2} = \\sqrt{144} = 12\\text{ cm}$."
    }
  },
  {
    "id": "math10-sec2-theorem-10-2",
    "order": 2,
    "heading_hi": "2. प्रमेय 10.2 की पूर्ण उपपत्ति (बाह्य बिंदु से स्पर्श रेखाएँ बराबर होती हैं)",
    "heading_en": "2. Complete Proof of Theorem 10.2 (Equal Tangents from External Point)",
    "analogy_hi": "सोचिए एक गोल कुएँ के बाहर खड़े होकर आपने दोनों हाथों से कुएँ के बाएँ और दाएँ किनारों को छूती हुई दो रस्सियाँ तान दीं। सममिति (Symmetry) के कारण दोनों रस्सियों की लंबाई **बिल्कुल बराबर** होगी! गणित में हम इसे **RHS सर्वांगसमता** से मात्र 4 पंक्तियों में सिद्ध करते हैं — और यह प्रमेय BSEB में बार-बार 5 अंकों में पूछा जाता है!",
    "analogy_en": "Imagine standing outside a round village well and stretching two taut ropes grazing its left and right edges. By symmetry, both ropes have the **exact same length**! Mathematically, **RHS Congruence** proves this in 4 crisp steps — a favourite 5-mark BSEB theorem!",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "प्रमेय 10.2 (PA = PB) सिद्ध करने के 4 चरण (BSEB 5-अंक मानक)",
      "title_en": "4-Step Proof of Theorem 10.2 (PA = PB) — Full 5-Mark Format",
      "direction": "TB",
      "steps": [
        {
          "id": "m10s1",
          "label_hi": "चरण 1: दिया है व सिद्ध करना है लिखें",
          "label_en": "Step 1: State Given & To Prove",
          "detail_hi": "दिया है: केंद्र O का वृत्त व बाह्य बिंदु P से दो स्पर्श रेखाएँ PA, PB। सिद्ध करना है: PA = PB।",
          "detail_en": "Given: Circle with centre O and tangents PA, PB from P. To Prove: PA = PB.",
          "accent": "indigo"
        },
        {
          "id": "m10s2",
          "label_hi": "चरण 2: रचना — OA, OB और OP को मिलाएँ",
          "label_en": "Step 2: Construction — Join OA, OB, and OP",
          "detail_hi": "इससे दो समकोण त्रिभुज △OAP तथा △OBP बनते हैं (प्रमेय 10.1 से ∠A = ∠B = 90°)।",
          "detail_en": "Forms two right triangles △OAP and △OBP (∠A = ∠B = 90° by Theorem 10.1).",
          "accent": "amber"
        },
        {
          "id": "m10s3",
          "label_hi": "चरण 3: RHS सर्वांगसमता लागू करें",
          "label_en": "Step 3: Apply RHS Congruence Criterion",
          "detail_hi": "∠OAP = ∠OBP = 90° (R), कर्ण OP = OP उभयनिष्ठ (H), त्रिज्या OA = OB (S)।",
          "detail_en": "∠OAP = ∠OBP = 90° (R), hypotenuse OP = OP common (H), radii OA = OB (S).",
          "accent": "emerald"
        },
        {
          "id": "m10s4",
          "label_hi": "चरण 4: CPCT निष्कर्ष — PA = PB (इति सिद्धम्)",
          "label_en": "Step 4: Conclude PA = PB by CPCT (Q.E.D.)",
          "detail_hi": "△OAP ≅ △OBP (RHS) ⇒ PA = PB तथा ∠APO = ∠BPO (OP कोण-समद्विभाजक भी है!)।",
          "detail_en": "△OAP ≅ △OBP (RHS) ⇒ PA = PB and ∠APO = ∠BPO (OP bisects ∠APB!).",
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
    "concept_md_hi": "### प्रमेय 10.2 से निकलने वाले 3 शक्तिशाली उप-परिणाम (Corollaries)\nचूँकि $\\triangle OAP \\cong \\triangle OBP$ (RHS सर्वांगसमता), अतः CPCT से:\n1. **बराबर लंबाई:** $PA = PB$।\n2. **कोण समद्विभाजक:** रेखा $OP$, कोण $\\angle APB$ और केंद्र कोण $\\angle AOB$ दोनों को दो बराबर भागों में बाँटती है ($\\angle APO = \\angle BPO$ तथा $\\angle AOP = \\angle BOP$)।\n3. **संपूरक कोण संबंध (सबसे अधिक पूछा जाने वाला OMR नियम):** चतुर्भुज $OAPB$ में $\\angle A = 90^\\circ$ और $\\angle B = 90^\\circ$, इसलिए:\n$$\\angle APB + \\angle AOB = 360^\\circ - 180^\\circ = 180^\\circ$$\n**उदाहरण:** यदि $\\angle APB = 80^\\circ$, तो $\\angle AOB = 180^\\circ - 80^\\circ = 100^\\circ$, और $\\angle POA = \\frac{100^\\circ}{2} = 50^\\circ$!",
    "concept_md_en": "### 3 Powerful Corollaries of Theorem 10.2\nSince $\\triangle OAP \\cong \\triangle OBP$ (by RHS), CPCT immediately yields:\n1. **Equal Tangents:** $PA = PB$.\n2. **Angle Bisector:** $OP$ bisects both $\\angle APB$ and $\\angle AOB$ ($\\angle APO = \\angle BPO$, $\\angle AOP = \\angle BOP$).\n3. **Supplementary Angle Relation (Top OMR Rule):** In quadrilateral $OAPB$, $\\angle A = \\angle B = 90^\\circ$, so:\n$$\\angle APB + \\angle AOB = 180^\\circ$$\n**Quick Example:** If $\\angle APB = 80^\\circ$, then $\\angle AOB = 100^\\circ$ and $\\angle POA = 50^\\circ$!",
    "exam_tip_hi": "BSEB 2023/2024 का सबसे बड़ा ट्रिक प्रश्न: यदि $\\angle APB = 80^\\circ$ हो और प्रश्न **$\\angle POA$** पूछे (न कि $\\angle AOB$), तो पहले $180^\\circ - 80^\\circ = 100^\\circ$ निकालें, फिर आधा करें: **$\\angle POA = 50^\\circ$**!",
    "exam_tip_en": "Watch this classic BSEB trick: if $\\angle APB = 80^\\circ$ and they ask for **$\\angle POA$** (not $\\angle AOB$), subtract from $180^\\circ$ ($100^\\circ$) and halve it to get **$50^\\circ$**!",
    "glossary_terms": [
      {
        "term_hi": "RHS सर्वांगसमता",
        "term_en": "RHS Congruence",
        "pronunciation_hi": "आ-र-ए-च-ए-स सर-वांग-सम-ता",
        "definition_hi": "दो समकोण त्रिभुजों में समकोण (R), कर्ण (H) और एक भुजा (S) बराबर होने पर वे सर्वांगसम होते हैं।",
        "definition_en": "Two right triangles with equal hypotenuse and one corresponding side are congruent."
      },
      {
        "term_hi": "संपूरक कोण",
        "term_en": "Supplementary Angles",
        "pronunciation_hi": "सं-पू-रक को-ण",
        "definition_hi": "ऐसे दो कोण जिनका योगफल $180^\\circ$ होता है (जैसे $\\angle APB + \\angle AOB = 180^\\circ$)।",
        "definition_en": "Two angles whose measures add up to $180^\\circ$."
      }
    ],
    "quick_check": {
      "q_hi": "यदि केंद्र $O$ वाले वृत्त पर दो स्पर्श रेखाएँ $TP$ और $TQ$ इस प्रकार हैं कि $\\angle POQ = 110^\\circ$, तो $\\angle PTQ$ कितना होगा?",
      "q_en": "If tangents $TP$ and $TQ$ to a circle with centre $O$ satisfy $\\angle POQ = 110^\\circ$, find $\\angle PTQ$.",
      "answer_hi": "$\\angle PTQ = 180^\\circ - 110^\\circ = 70^\\circ$।",
      "answer_en": "$\\angle PTQ = 180^\\circ - 110^\\circ = 70^\\circ$."
    }
  },
  {
    "id": "math10-sec3-concentric-quad",
    "order": 3,
    "heading_hi": "3. संकेंद्रित वृत्तों की जीवा और परिगत चतुर्भुज (AB + CD = AD + BC)",
    "heading_en": "3. Concentric Circle Chords & Circumscribed Quadrilaterals",
    "analogy_hi": "बैलगाड़ी के पहिए या लक्ष्य-बोर्ड (Target Board) में एक ही केंद्र के दो गोल छल्ले होते हैं — इन्हें **संकेंद्रित वृत्त (Concentric Circles)** कहते हैं। यदि बड़े वृत्त की कोई जीवा छोटे वृत्त को छूकर निकले, तो स्पर्श बिंदु पर छोटे वृत्त की त्रिज्या उस जीवा को ठीक बीच से **दो बराबर भागों में काटती है**! और यदि एक वृत्त किसी चतुर्भुज $ABCD$ के चारों भुजाओं को अंदर से छूता है, तो आमने-सामने की भुजाओं का जोड़ हमेशा बराबर होता है: $AB + CD = AD + BC$!",
    "analogy_en": "Think of a bullseye target with two rings sharing the same centre — **Concentric Circles**. A chord of the larger circle that touches the smaller circle is **bisected** at the point of contact! And if a circle is inscribed inside a quadrilateral $ABCD$, opposite sides always sum equally: $AB + CD = AD + BC$!",
    "visual_diagram": {
      "type": "FORMULA_CARD",
      "title_hi": "वृत्त (अध्याय 10) के 4 उच्च-अंक परिणाम सूत्र",
      "title_en": "4 High-Scoring Result Formulas of Chapter 10 (Circles)",
      "formulas": [
        {
          "latex": "l = \\sqrt{d^2 - r^2}",
          "meaning_hi": "बाह्य बिंदु से स्पर्श रेखा की लंबाई (जहाँ d = केंद्र से दूरी, r = त्रिज्या)",
          "meaning_en": "Length of tangent from external point at distance d from centre",
          "example_hi": "d = 25 cm, r = 7 cm ⇒ l = √(625 - 49) = 24 cm",
          "example_en": "d = 25 cm, r = 7 cm ⇒ l = 24 cm"
        },
        {
          "latex": "\\text{Chord} = 2\\sqrt{R^2 - r^2}",
          "meaning_hi": "संकेंद्रित वृत्तों (त्रिज्या R > r) में छोटे वृत्त को स्पर्श करने वाली बड़े वृत्त की जीवा",
          "meaning_en": "Chord of larger concentric circle (R) tangent to inner circle (r)",
          "example_hi": "R = 5 cm, r = 3 cm ⇒ जीवा = 2√(25 - 9) = 8 cm",
          "example_en": "R = 5 cm, r = 3 cm ⇒ Chord = 2√16 = 8 cm"
        },
        {
          "latex": "AB + CD = AD + BC",
          "meaning_hi": "वृत्त के परिगत (Circumscribed) चतुर्भुज ABCD में सम्मुख भुजाओं का योग बराबर होता है",
          "meaning_en": "Opposite sides of a quadrilateral circumscribing a circle sum equally",
          "example_hi": "यदि AB=6, BC=7, CD=4 ⇒ AD = 6 + 4 - 7 = 3 cm",
          "example_en": "If AB=6, BC=7, CD=4 ⇒ AD = 3 cm"
        },
        {
          "latex": "\\angle PTQ = 2\\angle OPQ",
          "meaning_hi": "बाह्य बिंदु T से स्पर्श रेखाओं के बीच का कोण = जीवा PQ और त्रिज्या OP के बीच के कोण का दुगुना",
          "meaning_en": "Angle between tangents TP, TQ equals twice ∠OPQ",
          "example_hi": "यदि ∠OPQ = 25°, तो ∠PTQ = 50°",
          "example_en": "If ∠OPQ = 25°, then ∠PTQ = 50°"
        }
      ]
    },
    "concept_md_hi": "### प्रसिद्ध 2-अंकीय व 5-अंकीय सिद्ध करना: $AB + CD = AD + BC$ (Ex 10.2 Q8)\n**कथन:** एक वृत्त के परिगत एक चतुर्भुज $ABCD$ खींचा गया है जो भुजाओं $AB, BC, CD, DA$ को क्रमशः $P, Q, R, S$ पर स्पर्श करता है। सिद्ध कीजिए कि $AB + CD = AD + BC$।\n\n**सिद्ध (4 पंक्तियों का जादू — प्रमेय 10.2 से):**\n- बिंदु $A$ से: $AP = AS \\quad \\cdots (1)$\n- बिंदु $B$ से: $BP = BQ \\quad \\cdots (2)$\n- बिंदु $C$ से: $CR = CQ \\quad \\cdots (3)$\n- बिंदु $D$ से: $DR = DS \\quad \\cdots (4)$\n\nचारों समीकरणों को जोड़ने पर:\n$$(AP + BP) + (CR + DR) = (AS + DS) + (BQ + CQ)$$\n$$AB + CD = AD + BC \\quad (\\text{Proved})$$\n\n**इसी से तुरंत सिद्ध होता है (Ex 10.2 Q11):** वृत्त के परिगत **समांतर चतुर्भुज** में $AB = CD$ और $AD = BC$, अतः $2AB = 2BC \\implies AB = BC$ — इसलिए वह **समचतुर्भुज (Rhombus)** होता है!",
    "concept_md_en": "### Classic Proof: $AB + CD = AD + BC$ (NCERT Ex 10.2 Q8)\nLet a circle touch sides $AB, BC, CD, DA$ of quadrilateral $ABCD$ at $P, Q, R, S$. By Theorem 10.2:\n- $AP = AS$, $BP = BQ$, $CR = CQ$, $DR = DS$.\nAdding all four equalities:\n$$(AP + BP) + (CR + DR) = (AS + DS) + (BQ + CQ) \\implies AB + CD = AD + BC$$\n**Immediate Corollary (Ex 10.2 Q11):** If $ABCD$ is a parallelogram ($AB = CD, AD = BC$), then $2AB = 2BC \\implies AB = BC$, proving that a **parallelogram circumscribing a circle is a Rhombus**!",
    "exam_tip_hi": "ध्यान से जोड़ते समय $AP$ के साथ $BP$ और $CR$ के साथ $DR$ को बाईं ओर ही रखें — तभी बाईं ओर $AB + CD$ और दाईं ओर $AD + BC$ सीधा बनेगा!",
    "exam_tip_en": "Keep $AP, BP, CR, DR$ on the left side when writing your 4 tangent equalities so adding them forms $AB + CD$ immediately!",
    "glossary_terms": [
      {
        "term_hi": "संकेंद्रित वृत्त",
        "term_en": "Concentric Circles",
        "pronunciation_hi": "सं-कें-द्रित वृ-त्त",
        "definition_hi": "एक ही केंद्र परंतु अलग-अलग त्रिज्याओं वाले दो या अधिक वृत्त।",
        "definition_en": "Two or more circles sharing the exact same centre with different radii."
      },
      {
        "term_hi": "परिगत चतुर्भुज",
        "term_en": "Circumscribed Quadrilateral",
        "pronunciation_hi": "प-रि-गत च-तुर्-भुज",
        "definition_hi": "वह चतुर्भुज जिसकी चारों भुजाएँ एक वृत्त को बाहर से स्पर्श करती हैं।",
        "definition_en": "A quadrilateral whose four sides are all tangent to an inscribed circle."
      }
    ],
    "quick_check": {
      "q_hi": "दो संकेंद्रित वृत्तों की त्रिज्याएँ $5\\text{ cm}$ और $3\\text{ cm}$ हैं। बड़े वृत्त की उस जीवा की लंबाई क्या होगी जो छोटे वृत्त को स्पर्श करती है?",
      "q_en": "Two concentric circles have radii $5\\text{ cm}$ and $3\\text{ cm}$. Find the length of the chord of the larger circle touching the smaller circle.",
      "answer_hi": "जीवा $= 2\\sqrt{5^2 - 3^2} = 2\\sqrt{16} = 2 \\times 4 = 8\\text{ cm}$।",
      "answer_en": "Chord $= 2\\sqrt{5^2 - 3^2} = 2 \\times 4 = 8\\text{ cm}$."
    }
  },
  {
    "id": "math10-sec4-advanced-proofs",
    "order": 4,
    "heading_hi": "4. BSEB के 3 उच्च-अंकीय प्रमेय: ∠PTQ = 2∠OPQ, ∠AOB = 90° व परिगत त्रिभुज",
    "heading_en": "4. 3 High-Mark BSEB Proofs: ∠PTQ = 2∠OPQ, ∠AOB = 90° & Circumscribed Triangle",
    "analogy_hi": "जैसे एक ही चाबी से घर के तीन कमरे खुल जाते हैं, वैसे ही **प्रमेय 10.1 ($90^\\circ$)** और **प्रमेय 10.2 ($PA = PB$)** मिलकर अध्याय 10 के हर कठिन सिद्ध-करने वाले प्रश्न (उदाहरण 2, Ex 10.2 Q9, Q12, Q13) को मक्खन की तरह आसान बना देते हैं!",
    "analogy_en": "Like one master key unlocking three doors, **Theorem 10.1 ($90^\\circ$)** and **Theorem 10.2 ($PA = PB$)** unlock every tough proof in Chapter 10 (Example 2, Ex 10.2 Q9, Q12, Q13)!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "अध्याय 10 के 4 प्रसिद्ध प्रमेय-आधारित सिद्ध करने वाले प्रश्न",
      "title_en": "4 Famous Proof Problems in Chapter 10 (Circles)",
      "headers_hi": [
        "प्रमेय / प्रश्न",
        "सिद्ध करना है",
        "मुख्य युक्ति (Key Proof Idea)"
      ],
      "headers_en": [
        "Theorem / Question",
        "To Prove",
        "Core Proof Technique"
      ],
      "rows": [
        {
          "cells_hi": [
            "NCERT उदाहरण 2",
            "∠PTQ = 2∠OPQ",
            "TP = TQ ⇒ समद्विबाहु △TPQ; ∠TPQ = 90° − θ/2; ∠OPQ = 90° − ∠TPQ = θ/2"
          ],
          "cells_en": [
            "NCERT Example 2",
            "∠PTQ = 2∠OPQ",
            "TP = TQ ⇒ isosceles △TPQ; ∠TPQ = 90° − θ/2; ∠OPQ = 90° − ∠TPQ = θ/2"
          ]
        },
        {
          "cells_hi": [
            "Ex 10.2 Q9",
            "समांतर स्पर्श रेखाओं के बीच ∠AOB = 90°",
            "△OPA ≅ △OCA व △OQB ≅ △OCB (RHS) ⇒ 2(∠2 + ∠3) = 180° ⇒ ∠AOB = 90°"
          ],
          "cells_en": [
            "Ex 10.2 Q9",
            "∠AOB = 90° between parallel tangents",
            "△OPA ≅ △OCA and △OQB ≅ △OCB ⇒ 2(∠2 + ∠3) = 180° ⇒ ∠AOB = 90°"
          ]
        },
        {
          "cells_hi": [
            "Ex 10.2 Q11",
            "वृत्त के परिगत समांतर चतुर्भुज = समचतुर्भुज",
            "AB + CD = AD + BC में AB = CD व AD = BC ⇒ 2AB = 2BC ⇒ चारों भुजाएँ बराबर"
          ],
          "cells_en": [
            "Ex 10.2 Q11",
            "Parallelogram circumscribing circle is a rhombus",
            "AB + CD = AD + BC with AB = CD, AD = BC ⇒ AB = BC ⇒ all sides equal"
          ]
        },
        {
          "cells_hi": [
            "Ex 10.2 Q13",
            "परिगत चतुर्भुज की सम्मुख भुजाएँ केंद्र पर संपूरक कोण बनाती हैं",
            "केंद्र पर 8 कोणों के बराबर जोड़े: 2(∠1+∠2+∠5+∠6) = 360° ⇒ ∠AOB + ∠COD = 180°"
          ],
          "cells_en": [
            "Ex 10.2 Q13",
            "Opposite sides subtend supplementary angles at centre",
            "Equal adjacent angle pairs sum to 360° ⇒ ∠AOB + ∠COD = 180°"
          ]
        }
      ]
    },
    "concept_md_hi": "### NCERT उदाहरण 2 की सटीक उपपत्ति ($\\angle PTQ = 2\\angle OPQ$)\n- माना $\\angle PTQ = \\theta$।\n- प्रमेय 10.2 से $TP = TQ$, अतः $\\triangle TPQ$ समद्विबाहु है:\n$$\\angle TPQ = \\angle TQP = \\frac{180^\\circ - \\theta}{2} = 90^\\circ - \\frac{\\theta}{2}$$\n- प्रमेय 10.1 से $OP \\perp PT$, अतः $\\angle OPT = 90^\\circ$।\n- इसलिए:\n$$\\angle OPQ = \\angle OPT - \\angle TPQ = 90^\\circ - \\left(90^\\circ - \\frac{\\theta}{2}\\right) = \\frac{\\theta}{2} = \\frac{1}{2}\\angle PTQ$$\n$$\\implies \\angle PTQ = 2\\angle OPQ \\quad (\\text{Proved})$$",
    "concept_md_en": "### Exact Proof of NCERT Example 2 ($\\angle PTQ = 2\\angle OPQ$)\n- Let $\\angle PTQ = \\theta$. By Theorem 10.2, $TP = TQ$, so $\\triangle TPQ$ is isosceles:\n$$\\angle TPQ = \\frac{180^\\circ - \\theta}{2} = 90^\\circ - \\frac{\\theta}{2}$$\n- By Theorem 10.1, $\\angle OPT = 90^\\circ$, hence:\n$$\\angle OPQ = 90^\\circ - \\left(90^\\circ - \\frac{\\theta}{2}\\right) = \\frac{\\theta}{2} \\implies \\angle PTQ = 2\\angle OPQ$$",
    "exam_tip_hi": "उदाहरण 3 (जीवा $PQ = 8\\text{ cm}$, त्रिज्या $5\\text{ cm}$, $TP$ ज्ञात करें) का उत्तर **$TP = \\frac{20}{3}\\text{ cm}$** होता है — इसे समरूप त्रिभुज ($\\triangle TPR \\sim \\triangle POR$) से 3 पंक्तियों में निकाला जाता है!",
    "exam_tip_en": "In NCERT Example 3 (chord $PQ = 8\\text{ cm}$, radius $5\\text{ cm}$), similarity $\\triangle TPR \\sim \\triangle POR$ immediately gives $TP = \\frac{20}{3}\\text{ cm}$!",
    "glossary_terms": [
      {
        "term_hi": "समद्विबाहु त्रिभुज",
        "term_en": "Isosceles Triangle",
        "pronunciation_hi": "सम-द्वि-बा-हु त्रि-भुज",
        "definition_hi": "वह त्रिभुज जिसकी दो भुजाएँ बराबर हों (जैसे $TP = TQ$) और उनके सम्मुख कोण भी बराबर हों।",
        "definition_en": "A triangle with two equal sides ($TP = TQ$) and equal base angles."
      },
      {
        "term_hi": "समचतुर्भुज",
        "term_en": "Rhombus",
        "pronunciation_hi": "सम-च-तुर्-भुज",
        "definition_hi": "वह समांतर चतुर्भुज जिसकी चारों भुजाएँ लंबाई में बराबर होती हैं।",
        "definition_en": "A parallelogram with all four sides equal in length."
      }
    ],
    "quick_check": {
      "q_hi": "यदि केंद्र $O$ वाले वृत्त की जीवा $PQ$ और स्पर्श रेखा $PT$ के लिए $\\angle OPQ = 32^\\circ$, तो $\\angle PTQ$ कितना होगा?",
      "q_en": "If $\\angle OPQ = 32^\\circ$ for tangent $PT$ and chord $PQ$, find $\\angle PTQ$.",
      "answer_hi": "$\\angle PTQ = 2 \\times 32^\\circ = 64^\\circ$।",
      "answer_en": "$\\angle PTQ = 2 \\times 32^\\circ = 64^\\circ$."
    }
  },
  {
    "id": "math10-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (NCERT/SCERT बिहार) प्रश्नावली 10.1 एवं 10.2 के संपूर्ण हल",
    "heading_en": "5. Complete NCERT/SCERT Bihar Exercises 10.1 & 10.2 Worked Solutions",
    "analogy_hi": "अध्याय 10 की दोनों प्रश्नावलियाँ (10.1 और 10.2) छोटी, सुंदर और बहुत अधिक अंक दिलाने वाली हैं। नीचे सभी प्रमुख अभ्यास प्रश्नों के सटीक हल दिए गए हैं।",
    "analogy_en": "Both exercises (10.1 and 10.2) in Chapter 10 are concise and ultra-high-scoring. Here is your complete solution reference.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "NCERT प्रश्नावली 10.1 व 10.2 — संपूर्ण अभ्यास उत्तर तालिका",
      "title_en": "NCERT Exercises 10.1 & 10.2 — Complete Worked Answers",
      "headers_hi": [
        "प्रश्नावली व प्र.",
        "प्रश्न का मुख्य भाग",
        "हल की विधि",
        "सटीक उत्तर"
      ],
      "headers_en": [
        "Exercise & Q.",
        "Problem Core",
        "Method Used",
        "Exact Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "Ex 10.1 Q1",
            "एक वृत्त की कितनी स्पर्श रेखाएँ हो सकती हैं?",
            "वृत्त पर अनंत बिंदु होते हैं",
            "अपरिमित रूप से अनेक (अनंत)"
          ],
          "cells_en": [
            "Ex 10.1 Q1",
            "How many tangents can a circle have?",
            "Circle has infinitely many points",
            "Infinitely many"
          ]
        },
        {
          "cells_hi": [
            "Ex 10.1 Q3",
            "r = 5 cm, OQ = 12 cm; स्पर्श रेखा PQ की लंबाई",
            "PQ = √(OQ² − OP²) = √(144 − 25)",
            "√119 cm"
          ],
          "cells_en": [
            "Ex 10.1 Q3",
            "r = 5 cm, OQ = 12 cm; find tangent PQ",
            "PQ = √(144 − 25)",
            "√119 cm"
          ]
        },
        {
          "cells_hi": [
            "Ex 10.2 Q1",
            "Q से स्पर्श रेखा 24 cm, OQ = 25 cm; त्रिज्या ज्ञात करें",
            "r = √(25² − 24²) = √(625 − 576)",
            "7 cm"
          ],
          "cells_en": [
            "Ex 10.2 Q1",
            "Tangent = 24 cm, OQ = 25 cm; find radius",
            "r = √(625 − 576)",
            "7 cm"
          ]
        },
        {
          "cells_hi": [
            "Ex 10.2 Q2",
            "∠POQ = 110° हो तो ∠PTQ ज्ञात करें",
            "∠PTQ = 180° − 110°",
            "70°"
          ],
          "cells_en": [
            "Ex 10.2 Q2",
            "If ∠POQ = 110°, find ∠PTQ",
            "∠PTQ = 180° − 110°",
            "70°"
          ]
        },
        {
          "cells_hi": [
            "Ex 10.2 Q3",
            "PA, PB के बीच कोण 80° हो तो ∠POA बराबर है",
            "∠AOB = 100° ⇒ ∠POA = 100°/2",
            "50°"
          ],
          "cells_en": [
            "Ex 10.2 Q3",
            "If PA, PB inclined at 80°, find ∠POA",
            "∠AOB = 100° ⇒ ∠POA = 100°/2",
            "50°"
          ]
        },
        {
          "cells_hi": [
            "Ex 10.2 Q6",
            "केंद्र से 5 cm दूर बिंदु A से स्पर्श रेखा 4 cm; त्रिज्या?",
            "r = √(5² − 4²) = √9",
            "3 cm"
          ],
          "cells_en": [
            "Ex 10.2 Q6",
            "Distance 5 cm, tangent 4 cm; find radius",
            "r = √(25 − 16)",
            "3 cm"
          ]
        },
        {
          "cells_hi": [
            "Ex 10.2 Q7",
            "संकेंद्रित वृत्त r = 3 cm, R = 5 cm; जीवा की लंबाई",
            "जीवा = 2√(5² − 3²) = 2 × 4",
            "8 cm"
          ],
          "cells_en": [
            "Ex 10.2 Q7",
            "Concentric circles 3 cm, 5 cm; chord length",
            "Chord = 2√(25 − 9) = 2 × 4",
            "8 cm"
          ]
        },
        {
          "cells_hi": [
            "Ex 10.2 Q12",
            "त्रिज्या 4 cm वृत्त के परिगत △ABC (BD=8, DC=6)",
            "हेरॉन क्षेत्रफल = ½ r (परिमाप) ⇒ x = 7",
            "AB = 15 cm, AC = 13 cm"
          ],
          "cells_en": [
            "Ex 10.2 Q12",
            "Triangle circumscribing r=4 cm circle (BD=8, DC=6)",
            "Heron area = ½ r (perimeter) ⇒ x = 7",
            "AB = 15 cm, AC = 13 cm"
          ]
        }
      ]
    },
    "concept_md_hi": "### Ex 10.2 Q12 का पूर्ण हल (BSEB Topper 5-अंकीय प्रश्न)\n**प्रश्न:** $4\\text{ cm}$ त्रिज्या वाले वृत्त के परिगत एक त्रिभुज $ABC$ इस प्रकार खींचा गया है कि रेखाखंड $BD = 8\\text{ cm}$ और $DC = 6\\text{ cm}$। भुजाएँ $AB$ और $AC$ ज्ञात कीजिए।\n\n**हल:**\n1. प्रमेय 10.2 से: $BF = BD = 8\\text{ cm}$, $CE = CD = 6\\text{ cm}$, तथा माना $AF = AE = x\\text{ cm}$।\n2. भुजाएँ: $a = 14$, $b = x + 6$, $c = x + 8$; अर्धपरिमाप $s = \\frac{28 + 2x}{2} = x + 14$।\n3. हेरॉन सूत्र से क्षेत्रफल:\n$$\\text{Area} = \\sqrt{(x + 14)(x)(8)(6)} = \\sqrt{48x(x + 14)}$$\n4. तीन त्रिभुजों ($\\triangle OBC, \\triangle OCA, \\triangle OAB$) के योग से क्षेत्रफल $= r \\cdot s = 4(x + 14)$।\n5. दोनों को बराबर कर वर्ग करने पर:\n$$48x(x + 14) = 16(x + 14)^2 \\implies 3x = x + 14 \\implies 2x = 14 \\implies x = 7\\text{ cm}$$\nअतः $AB = 7 + 8 = 15\\text{ cm}$ तथा $AC = 7 + 6 = 13\\text{ cm}$।",
    "concept_md_en": "### Complete Solution: NCERT Ex 10.2 Q12 (Topper 5-Mark Problem)\n1. By Theorem 10.2: $BF = 8$, $CE = 6$, and let $AF = AE = x$. Sides are $14$, $x + 6$, $x + 8$; semi-perimeter $s = x + 14$.\n2. Heron’s Area $= \\sqrt{48x(x + 14)}$; Area by inradius $= r \\cdot s = 4(x + 14)$.\n3. Equating and squaring: $48x(x + 14) = 16(x + 14)^2 \\implies 3x = x + 14 \\implies x = 7\\text{ cm}$.\n4. Hence $AB = 15\\text{ cm}$ and $AC = 13\\text{ cm}$.",
    "exam_tip_hi": "Ex 10.1 Q3 में $OQ = 12\\text{ cm}$ (कर्ण) और $OP = 5\\text{ cm}$ (त्रिज्या) है, इसलिए उत्तर **$13\\text{ cm}$ नहीं बल्कि $\\sqrt{119}\\text{ cm}$** है! कर्ण कौन है, यह ज़रूर जाँचें!",
    "exam_tip_en": "In Ex 10.1 Q3, $OQ = 12\\text{ cm}$ is the hypotenuse and $OP = 5\\text{ cm}$ is the radius — so $PQ = \\sqrt{144 - 25} = \\sqrt{119}\\text{ cm}$ (NOT $13\\text{ cm}$)!",
    "glossary_terms": [
      {
        "term_hi": "अंतःवृत्त त्रिज्या",
        "term_en": "Inradius",
        "pronunciation_hi": "अं-तः-वृ-त्त त्रिज्-या",
        "definition_hi": "त्रिभुज के भीतर तीनों भुजाओं को स्पर्श करने वाले वृत्त की त्रिज्या ($r = \\text{Area}/s$)।",
        "definition_en": "Radius of the circle inscribed inside a triangle touching all three sides ($r = \\text{Area}/s$)."
      },
      {
        "term_hi": "व्यास के सिरे",
        "term_en": "Ends of a Diameter",
        "pronunciation_hi": "व्या-स के सि-रे",
        "definition_hi": "वृत्त के व्यास के दोनों सिरों पर खींची गई स्पर्श रेखाएँ सदा एक-दूसरे के समांतर होती हैं।",
        "definition_en": "Tangents drawn at the two endpoints of a diameter are always parallel."
      }
    ],
    "quick_check": {
      "q_hi": "यदि किसी वृत्त के परिगत चतुर्भुज $ABCD$ में $AB = 6\\text{ cm}, BC = 7\\text{ cm}, CD = 4\\text{ cm}$ हो, तो $AD$ का मान क्या होगा?",
      "q_en": "In a quadrilateral $ABCD$ circumscribing a circle, if $AB = 6\\text{ cm}, BC = 7\\text{ cm}, CD = 4\\text{ cm}$, find $AD$.",
      "answer_hi": "$AD = AB + CD - BC = 6 + 4 - 7 = 3\\text{ cm}$।",
      "answer_en": "$AD = AB + CD - BC = 6 + 4 - 7 = 3\\text{ cm}$."
    }
  },
  {
    "id": "math10-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड विगत वर्षों के प्रश्न (BSEB PYQ 2018–2025 मास्टर बैंक)",
    "heading_en": "6. Bihar Board Previous Years Questions (BSEB PYQ 2018–2025 Master Bank)",
    "analogy_hi": "बिहार बोर्ड में अध्याय 10 से हर वर्ष **3–4 OMR प्रश्न** तथा **एक प्रमेय या 2-अंकीय सिद्ध करने वाला प्रश्न** निश्चित रूप से आता है।",
    "analogy_en": "Chapter 10 reliably supplies **3–4 OMR MCQs** plus a **2-mark or 5-mark proof** in every BSEB board paper.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB मैट्रिक परीक्षा (2018–2025) — अध्याय 10 (वृत्त) PYQ बैंक",
      "title_en": "BSEB Class 10 Board Exam (2018–2025) — Chapter 10 PYQ Archive",
      "headers_hi": [
        "वर्ष व प्रकार",
        "बोर्ड प्रश्न",
        "सटीक उत्तर / प्रमेय"
      ],
      "headers_en": [
        "Year & Type",
        "Board Question",
        "Exact Answer / Proof"
      ],
      "rows": [
        {
          "cells_hi": [
            "2019, 2021, 2024 (OMR)",
            "बाह्य बिंदु से वृत्त पर कितनी स्पर्श रेखाएँ खींची जा सकती हैं?",
            "ठीक 2 स्पर्श रेखाएँ (और दोनों बराबर होती हैं)"
          ],
          "cells_en": [
            "2019, 2021, 2024 (OMR)",
            "How many tangents can be drawn from an external point?",
            "Exactly 2 equal tangents"
          ]
        },
        {
          "cells_hi": [
            "2020, 2023, 2025 (OMR)",
            "वृत्त के केंद्र पर बना कोण क्या होता है जब स्पर्श रेखाएँ 80° पर झुकी हों?",
            "∠AOB = 180° − 80° = 100° (और ∠POA = 50°)"
          ],
          "cells_en": [
            "2020, 2023, 2025 (OMR)",
            "Central angle when tangents are inclined at 80°?",
            "∠AOB = 100° (and ∠POA = 50°)"
          ]
        },
        {
          "cells_hi": [
            "2021, 2024 (OMR)",
            "अर्धवृत्त का कोण कितना होता है और स्पर्श बिंदु पर त्रिज्या-स्पर्श रेखा कोण?",
            "दोनों का उत्तर = 90° (समकोण)"
          ],
          "cells_en": [
            "2021, 2024 (OMR)",
            "Angle in a semicircle and radius-tangent angle?",
            "Both equal 90° (right angle)"
          ]
        },
        {
          "cells_hi": [
            "2019, 2022, 2024 (2M)",
            "दो संकेंद्रित वृत्तों की त्रिज्याएँ 5 cm व 3 cm हैं। बड़े वृत्त की जीवा ज्ञात करें जो छोटे को स्पर्श करे।",
            "2√(5² − 3²) = 8 cm"
          ],
          "cells_en": [
            "2019, 2022, 2024 (2M)",
            "Radii of concentric circles are 5 cm and 3 cm. Find chord touching inner circle.",
            "2√(5² − 3²) = 8 cm"
          ]
        },
        {
          "cells_hi": [
            "2018, 2021, 2023, 2025 (5M)",
            "सिद्ध करें कि बाह्य बिंदु से वृत्त पर खींची गई स्पर्श रेखाओं की लंबाइयाँ बराबर होती हैं।",
            "प्रमेय 10.2 — △OAP ≅ △OBP (RHS) ⇒ PA = PB"
          ],
          "cells_en": [
            "2018, 2021, 2023, 2025 (5M)",
            "Prove that lengths of tangents drawn from an external point to a circle are equal.",
            "Theorem 10.2 — △OAP ≅ △OBP (RHS) ⇒ PA = PB"
          ]
        }
      ]
    },
    "concept_md_hi": "### BSEB 2024 (2-अंकीय) उच्च-आवृत्ति हल: बाह्य बिंदु से स्पर्श रेखाओं का योग\n**प्रश्न:** किसी वृत्त पर बाह्य बिंदु $P$ से दो स्पर्श रेखाएँ $PA$ और $PB$ खींची गई हैं। यदि $PA = 8\\text{ cm}$, तो $PB$ की लंबाई और $\\triangle PAB$ का परिमाप (यदि $\\angle APB = 60^\\circ$) ज्ञात करें।\n\n**हल:**\n1. प्रमेय 10.2 से $PB = PA = 8\\text{ cm}$।\n2. $\\triangle PAB$ में $PA = PB$ और $\\angle APB = 60^\\circ$, अतः शेष दोनों कोण भी $\\frac{180^\\circ - 60^\\circ}{2} = 60^\\circ$ होंगे — अर्थात् $\\triangle PAB$ **समबाहु त्रिभुज** है!\n3. इसलिए $AB = 8\\text{ cm}$ और परिमाप $= 8 + 8 + 8 = 24\\text{ cm}$।",
    "concept_md_en": "### BSEB 2024 (2-Mark) Worked Solution: Equilateral Tangent Triangle\nIf $PA = 8\\text{ cm}$ and $\\angle APB = 60^\\circ$: by Theorem 10.2, $PB = PA = 8\\text{ cm}$. Since the base angles of isosceles $\\triangle PAB$ are also $60^\\circ$, $\\triangle PAB$ is **equilateral**, giving $AB = 8\\text{ cm}$ and perimeter $= 24\\text{ cm}$.",
    "exam_tip_hi": "बाह्य स्पर्श करने वाले दो वृत्तों की उभयनिष्ठ स्पर्श रेखाएँ = **3**; अंतः स्पर्श करने पर = **1**; और अलग-अलग दूर स्थित दो वृत्तों की उभयनिष्ठ स्पर्श रेखाएँ = **4**! यह OMR में बार-बार आता है!",
    "exam_tip_en": "Common tangents to two circles: externally touching = **3**, internally touching = **1**, disjoint = **4** — a favourite BSEB OMR fact!",
    "glossary_terms": [
      {
        "term_hi": "उभयनिष्ठ स्पर्श रेखा",
        "term_en": "Common Tangent",
        "pronunciation_hi": "उ-भय-निष्-ठ स्पर्-श रे-खा",
        "definition_hi": "वह सरल रेखा जो एक साथ दो वृत्तों को स्पर्श करती है।",
        "definition_en": "A single straight line tangent to two circles simultaneously."
      },
      {
        "term_hi": "अर्धवृत्त का कोण",
        "term_en": "Angle in a Semicircle",
        "pronunciation_hi": "अर्ध-वृ-त्त का को-ण",
        "definition_hi": "व्यास द्वारा वृत्त की परिधि पर बनाया गया कोण हमेशा $90^\\circ$ होता है।",
        "definition_en": "The angle subtended by a diameter at any point on the circle is always $90^\\circ$."
      }
    ],
    "quick_check": {
      "q_hi": "बाह्य रूप से स्पर्श करने वाले दो वृत्तों की अधिकतम कितनी उभयनिष्ठ स्पर्श रेखाएँ खींची जा सकती हैं?",
      "q_en": "How many common tangents can be drawn to two circles touching each other externally?",
      "answer_hi": "**3** उभयनिष्ठ स्पर्श रेखाएँ (2 सीधी बाहरी और 1 स्पर्श बिंदु से गुजरती तिर्यक)।",
      "answer_en": "**3** common tangents (2 direct external + 1 transverse through the contact point)."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [
    {
      "latex": "OP \\perp XY \\implies \\angle OPY = 90^\\circ",
      "label_hi": "प्रमेय 10.1 (त्रिज्या ⊥ स्पर्श रेखा)",
      "label_en": "Theorem 10.1 (Radius ⊥ Tangent)",
      "when_to_use_hi": "स्पर्श बिंदु पर समकोण त्रिभुज बनाने के लिए।",
      "when_to_use_en": "To form a right triangle at the point of contact."
    },
    {
      "latex": "PA = PB, \\qquad l = \\sqrt{d^2 - r^2}",
      "label_hi": "प्रमेय 10.2 व स्पर्श रेखा की लंबाई",
      "label_en": "Theorem 10.2 & Tangent Length",
      "when_to_use_hi": "बाह्य बिंदु से स्पर्श रेखा की लंबाई निकालने में।",
      "when_to_use_en": "To find tangent length from distance d and radius r."
    },
    {
      "latex": "\\angle APB + \\angle AOB = 180^\\circ",
      "label_hi": "संपूरक कोण संबंध",
      "label_en": "Supplementary Angle Identity",
      "when_to_use_hi": "केंद्र कोण से बाह्य कोण या बाह्य से केंद्र कोण निकालने में।",
      "when_to_use_en": "Instant conversion between external tangent angle and central angle."
    },
    {
      "latex": "\\text{Chord} = 2\\sqrt{R^2 - r^2}, \\qquad AB + CD = AD + BC",
      "label_hi": "संकेंद्रित जीवा एवं परिगत चतुर्भुज सूत्र",
      "label_en": "Concentric Chord & Circumscribed Quad",
      "when_to_use_hi": "दो संकेंद्रित वृत्तों और परिगत चतुर्भुज प्रश्नों में।",
      "when_to_use_en": "For concentric-circle chords and circumscribed quadrilaterals."
    }
  ],
  "key_dates_or_facts": [
    {
      "tag": "स्पर्श गिनती",
      "fact_hi": "अंदर = 0, वृत्त पर = 1, बाहर = 2, समांतर अधिकतम = 2, कुल = अनंत।",
      "fact_en": "Inside = 0, On = 1, Outside = 2, Max parallel = 2, Total = infinite."
    },
    {
      "tag": "उभयनिष्ठ स्पर्श",
      "fact_hi": "बाह्य स्पर्श वृत्त = 3, अंतः स्पर्श = 1, प्रतिच्छेदी = 2, दूर-दूर = 4।",
      "fact_en": "Externally touching = 3, Internally = 1, Intersecting = 2, Disjoint = 4."
    },
    {
      "tag": "समांतर चतुर्भुज",
      "fact_hi": "वृत्त के परिगत कोई भी समांतर चतुर्भुज हमेशा एक समचतुर्भुज (Rhombus) होता है।",
      "fact_en": "Any parallelogram circumscribing a circle is always a rhombus."
    },
    {
      "tag": "कोण द्विगुणा",
      "fact_hi": "∠PTQ = 2∠OPQ — स्पर्श रेखाओं के बीच का कोण ∠OPQ का दुगुना होता है।",
      "fact_en": "∠PTQ = 2∠OPQ — tangent angle is double the radius-chord angle."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "समकोण को स्पर्श बिंदु P के बजाय केंद्र O पर मान लेना और गलत पाइथागोरस लगाना।",
      "mistake_en": "Assuming the 90° angle is at centre O instead of contact point P.",
      "fix_hi": "90° हमेशा स्पर्श बिंदु (A या P) पर होता है; इसलिए केंद्र से बाह्य बिंदु की रेखा OP सबसे बड़ी (कर्ण) होती है।",
      "fix_en": "The 90° angle is ALWAYS at the point of contact; OP (centre to external point) is always the hypotenuse."
    },
    {
      "mistake_hi": "∠POA पूछने पर पूरा ∠AOB (100°) लिख देना और 2 से भाग न देना।",
      "mistake_en": "Writing full ∠AOB (100°) when the question asks for half-angle ∠POA (50°).",
      "fix_hi": "OP कोण ∠AOB को समद्विभाजित करता है — ∠POA = ∠AOB / 2 ज़रूर जाँचें।",
      "fix_en": "OP bisects ∠AOB — always check whether the question asks for ∠AOB or ∠POA."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "प्रमेय 10.2 की उपपत्ति (PA = PB)",
      "topic_en": "Proof of Theorem 10.2 (PA = PB)",
      "years": [
        "2018",
        "2021",
        "2023",
        "2025"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "पाइथागोरस आधारित स्पर्श रेखा व संकेंद्रित जीवा गणना",
      "topic_en": "Pythagoras Tangent & Concentric Chord Calculations",
      "years": [
        "2019",
        "2022",
        "2024",
        "2025"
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
  'bseb-10-math-ch10',
  2,
  'छात्र स्पर्श रेखा व छेदक रेखा में अंतर कर सकेंगे, प्रमेय 10.1 व प्रमेय 10.2 सिद्ध कर सकेंगे तथा पाइथागोरस व परिगत चतुर्भुज के बोर्ड प्रश्न हल कर सकेंगे।',
  'Students will distinguish tangents and secants, prove Theorems 10.1 and 10.2, and solve Pythagoras tangent and circumscribed quadrilateral problems.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "स्पर्श रेखा परिचय, प्रमेय 10.1 एवं पाइथागोरस अनुप्रयोग",
    "phase_en": "Tangent Basics, Theorem 10.1 & Pythagoras Applications",
    "teacher_action_hi": "चूड़ी (कंगन) और सीधी स्केल की मदद से 0, 1 और 2 प्रतिच्छेद बिंदु दिखाएँ। प्रमेय 10.1 (न्यूनतम दूरी = लंब) समझाकर Ex 10.1 Q3 और Ex 10.2 Q1, Q7 (संकेंद्रित जीवा) हल कराएँ।",
    "teacher_action_en": "Use a bangle and ruler to show 0, 1, and 2 intersection points. Explain Theorem 10.1 and solve Ex 10.1 Q3, Ex 10.2 Q1, and Q7 (concentric chord).",
    "student_check_hi": "छात्रों से पूछें: यदि त्रिज्या 7 cm और केंद्र से दूरी 25 cm है, तो कर्ण कौन है और स्पर्श रेखा कितनी होगी?",
    "student_check_en": "Ask students: with radius 7 cm and distance 25 cm, which side is the hypotenuse and what is the tangent length?"
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "प्रमेय 10.2 की उपपत्ति व परिगत चतुर्भुज प्रश्न",
    "phase_en": "Theorem 10.2 Proof & Circumscribed Quadrilateral Problems",
    "teacher_action_hi": "ब्लैकबोर्ड पर RHS सर्वांगसमता से प्रमेय 10.2 (PA = PB) सिद्ध करें। इसके बाद ∠APB + ∠AOB = 180°, AB + CD = AD + BC और समचतुर्भुज प्रमेय हल कराएँ।",
    "teacher_action_en": "Prove Theorem 10.2 via RHS congruence on the board, then derive ∠APB + ∠AOB = 180° and AB + CD = AD + BC.",
    "student_check_hi": "कक्षा में तुरंत मौखिक जाँच करें: यदि ∠APB = 70°, तो ∠AOB और ∠POA कितने होंगे?",
    "student_check_en": "Quick oral check: if ∠APB = 70°, find ∠AOB (110°) and ∠POA (55°)."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड मास्टर बॉक्स — अध्याय 10 (वृत्त)",
    "heading_en": "Blackboard Master Box — Chapter 10 (Circles)",
    "points_hi": [
      "प्रमेय 10.1: त्रिज्या ⊥ स्पर्श रेखा (स्पर्श बिंदु पर 90°)",
      "प्रमेय 10.2: बाह्य बिंदु P से PA = PB (RHS सर्वांगसमता से)",
      "संपूरक नियम: ∠APB + ∠AOB = 180° | ∠POA = ∠AOB / 2",
      "संकेंद्रित जीवा = 2√(R² − r²) | परिगत चतुर्भुज: AB + CD = AD + BC"
    ],
    "points_en": [
      "Theorem 10.1: Radius ⊥ Tangent (90° at contact point)",
      "Theorem 10.2: From external P, PA = PB (by RHS congruence)",
      "Supplementary Rule: ∠APB + ∠AOB = 180° | ∠POA = ∠AOB / 2",
      "Concentric Chord = 2√(R² − r²) | Circumscribed Quad: AB + CD = AD + BC"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "कागज़ मोड़कर (Paper Folding) PA = PB सत्यापन",
    "title_en": "Paper-Folding Verification of PA = PB",
    "materials_hi": "एक सादा कागज़, परकार और पेंसिल।",
    "materials_en": "One sheet of paper, compass, and pencil.",
    "steps_hi": "कागज़ पर वृत्त व बाह्य बिंदु P से दो स्पर्श रेखाएँ PA, PB बनाएँ। अब कागज़ को रेखा OP के अनुदिश मोड़ें — छात्र स्वयं देखेंगे कि PA ठीक PB के ऊपर आ जाता है और कोण ∠APO = ∠BPO बराबर हैं!",
    "steps_en": "Draw a circle and two tangents PA, PB from P. Fold the paper along OP — students directly see PA overlap PB and ∠APO match ∠BPO!"
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "प्रमेय 10.1 और प्रमेय 10.2 के कथन तथा Ex 10.1 के सभी रिक्त स्थान कॉपी में लिखें।",
    "task_en": "Write statements of Theorems 10.1 & 10.2 and complete all blanks in Ex 10.1."
  },
  {
    "level": "BOARD",
    "task_hi": "प्रमेय 10.2 की पूर्ण उपपत्ति और Ex 10.2 Q1, Q2, Q3, Q7, Q8 हल करें।",
    "task_en": "Write full proof of Theorem 10.2 and solve Ex 10.2 Q1, Q2, Q3, Q7, Q8."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "सिद्ध करें कि वृत्त के परिगत समांतर चतुर्भुज एक समचतुर्भुज होता है (Ex 10.2 Q11) तथा उदाहरण 2 हल करें।",
    "task_en": "Prove Ex 10.2 Q11 (parallelogram → rhombus) and NCERT Example 2 (∠PTQ = 2∠OPQ)."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र स्पर्श रेखा और जीवा को एक ही समझ बैठते हैं।",
    "misconception_en": "Students confuse a tangent with a chord or secant.",
    "correction_hi": "स्पष्ट अंतर दिखाएँ: जीवा वृत्त के अंदर दो बिंदुओं को जोड़ती है, छेदक आर-पार काटती है, जबकि स्पर्श रेखा केवल 1 बिंदु पर बाहर से छूती है।",
    "correction_en": "Contrast clearly: chord lies inside between 2 points, secant cuts through 2 points, tangent touches externally at 1 point."
  },
  {
    "misconception_hi": "एक वृत्त में अनंत समांतर स्पर्श रेखाएँ मान लेना।",
    "misconception_en": "Thinking a circle can have infinitely many parallel tangents.",
    "correction_hi": "वृत्त पर एक व्यास खींचकर दिखाएँ कि किसी निश्चित दिशा में समांतर स्पर्श रेखाएँ अधिकतम 2 ही हो सकती हैं।",
    "correction_en": "Draw a diameter to show that in any given direction, at most 2 tangents can be parallel."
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
    '10000021-0010-4000-8000-000000000001', 'bseb-10-math', 'bseb-10-math-ch10', 'प्रमेय 10.1 व 10.2 फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2024',
    'वृत्त के दोनों मुख्य प्रमेयों (10.1 और 10.2) को याद करें।',
    'Recall both fundamental circle tangent theorems (10.1 and 10.2).',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "प्रमेय 10.1 तथा प्रमेय 10.2 क्या कहते हैं? और किस सर्वांगसमता से 10.2 सिद्ध होता है?",
  "front_en": "State Theorems 10.1 and 10.2, and name the congruence rule proving 10.2.",
  "back_hi": "प्रमेय 10.1: स्पर्श बिंदु से जाने वाली त्रिज्या स्पर्श रेखा पर लंब (90°) होती है। प्रमेय 10.2: बाह्य बिंदु से खींची गई दोनों स्पर्श रेखाएँ बराबर होती हैं (RHS सर्वांगसमता से सिद्ध)।",
  "back_en": "Theorem 10.1: Radius at contact point ⊥ tangent (90°). Theorem 10.2: Tangents from an external point are equal (proved by RHS congruence).",
  "pronunciation_hi": "स्पर्-श रे-खा · आ-र-ए-च-ए-स सर-वांग-सम-ता",
  "mnemonic_hi": "ट्रिक: 10.1 = 90° का कोण; 10.2 = 2 बराबर रेखाएँ (PA = PB)!",
  "mnemonic_en": "Tip: 10.1 = 1 right angle (90°); 10.2 = 2 equal tangents!",
  "formula_latex": "OA \\perp PA, \\qquad PA = PB"
}$json$::jsonb,
    true
  ),
  (
    '10000021-0010-4000-8000-000000000002', 'bseb-10-math', 'bseb-10-math-ch10', 'कोण व चतुर्भुज फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2025',
    'संपूरक कोण संबंध, संकेंद्रित जीवा और परिगत चतुर्भुज सूत्र दोहराएँ।',
    'Recall supplementary angle rule, concentric chord formula, and circumscribed quad rule.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "∠APB + ∠AOB का योग, संकेंद्रित वृत्तों की जीवा सूत्र और परिगत चतुर्भुज नियम बताएँ।",
  "front_en": "State ∠APB + ∠AOB, the concentric chord formula, and circumscribed quad relation.",
  "back_hi": "∠APB + ∠AOB = 180° | संकेंद्रित जीवा = 2√(R² − r²) | परिगत चतुर्भुज: AB + CD = AD + BC।",
  "back_en": "∠APB + ∠AOB = 180° | Concentric chord = 2√(R² − r²) | Circumscribed quad: AB + CD = AD + BC.",
  "pronunciation_hi": "सं-कें-द्रित जी-वा · प-रि-गत च-तुर्-भुज",
  "mnemonic_hi": "याद रखें: आमने-सामने के कोण = 180° और आमने-सामने की भुजाओं का योग बराबर!",
  "mnemonic_en": "Opposite angles sum to 180°; opposite sides sum equally!",
  "formula_latex": "\\angle APB + \\angle AOB = 180^\\circ,\\quad AB + CD = AD + BC"
}$json$::jsonb,
    true
  ),
  (
    '10000021-0010-4000-8000-000000000003', 'bseb-10-math', 'bseb-10-math-ch10', 'स्पर्श रेखा संख्या मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2023',
    'वृत्त की स्थिति (स्तंभ A) को स्पर्श रेखाओं की सटीक संख्या (स्तंभ B) से मिलाएँ:',
    'Match each circle condition (Column A) with the exact number of tangents (Column B):',
    NULL, NULL,
    'बिंदु की स्थिति (अंदर, पर, बाहर) और समांतर स्पर्श रेखाओं की सीमा याद रखें।', 'Recall point positions (inside, on, outside) and parallel tangent limit.',
    'अंदर के बिंदु से 0, वृत्त पर बिंदु से 1, बाह्य बिंदु से 2, और बाह्य स्पर्श करने वाले दो वृत्तों की 3 उभयनिष्ठ स्पर्श रेखाएँ होती हैं।', 'Inside: 0, On circle: 1, External point: 2, Externally touching circles: 3 common tangents.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "स्पर्श रेखाओं की सही संख्या मिलाएँ",
  "instruction_en": "Match the exact tangent counts",
  "pairs": [
    {
      "id": "m10-mp1",
      "left_hi": "वृत्त के अंदर स्थित बिंदु से",
      "left_en": "From a point inside a circle",
      "right_hi": "0 स्पर्श रेखाएँ",
      "right_en": "0 tangents"
    },
    {
      "id": "m10-mp2",
      "left_hi": "वृत्त की परिधि पर स्थित बिंदु से",
      "left_en": "From a point on the circle",
      "right_hi": "ठीक 1 स्पर्श रेखा",
      "right_en": "Exactly 1 tangent"
    },
    {
      "id": "m10-mp3",
      "left_hi": "वृत्त के बाह्य बिंदु से",
      "left_en": "From an external point",
      "right_hi": "ठीक 2 बराबर स्पर्श रेखाएँ",
      "right_en": "Exactly 2 equal tangents"
    },
    {
      "id": "m10-mp4",
      "left_hi": "बाह्य स्पर्श करते दो वृत्तों की उभयनिष्ठ",
      "left_en": "Common tangents to externally touching circles",
      "right_hi": "3 उभयनिष्ठ स्पर्श रेखाएँ",
      "right_en": "3 common tangents"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000021-0010-4000-8000-000000000004', 'bseb-10-math', 'bseb-10-math-ch10', 'वृत्त व स्पर्श रेखा चित्र नामांकन', 'PRACTICE', 'DIAGRAM_LABEL', 'FOUNDATION', 'BSEB 2024',
    'वृत्त चित्र में चिह्नित भागों (1), (2) और (3) को पहचानें:',
    'Identify labeled elements (1), (2), and (3) in the circle-and-tangent diagram:',
    NULL, NULL,
    'केंद्र से परिधि = त्रिज्या, 1 बिंदु पर छूती रेखा = स्पर्श रेखा, और 2 बिंदुओं पर काटती रेखा = छेदक रेखा।', 'Centre to rim = radius, touching at 1 point = tangent, cutting at 2 points = secant.',
    '(1) त्रिज्या (Radius), (2) स्पर्श रेखा (Tangent), (3) छेदक रेखा (Secant)।', '(1) Radius, (2) Tangent, (3) Secant.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "DIAGRAM_LABEL",
  "instruction_hi": "वृत्त के तीनों ज्यामितीय भाग (1), (2), (3) पहचानें",
  "instruction_en": "Select the exact names for parts (1), (2), and (3)",
  "diagram": {
    "type": "SVG_DIAGRAM",
    "title_hi": "वृत्त की त्रिज्या, स्पर्श रेखा एवं छेदक रेखा",
    "title_en": "Radius, Tangent & Secant of a Circle",
    "caption_hi": "केंद्र O वाले वृत्त से जुड़ी तीन प्रमुख रेखाएँ।",
    "caption_en": "Three key lines associated with circle of centre O.",
    "viewBox": "0 0 560 260",
    "elements": [
      {
        "kind": "circle",
        "cx": 240,
        "cy": 130,
        "r": 85,
        "fill": "#EFF6FF",
        "stroke": "#1E3A8A",
        "strokeWidth": 3
      },
      {
        "kind": "line",
        "x1": 240,
        "y1": 130,
        "x2": 325,
        "y2": 130,
        "stroke": "#059669",
        "strokeWidth": 3
      },
      {
        "kind": "line",
        "x1": 325,
        "y1": 20,
        "x2": 325,
        "y2": 240,
        "stroke": "#D97706",
        "strokeWidth": 3
      },
      {
        "kind": "line",
        "x1": 120,
        "y1": 60,
        "x2": 430,
        "y2": 200,
        "stroke": "#DC2626",
        "strokeWidth": 2.5
      },
      {
        "kind": "rect",
        "x": 311,
        "y": 116,
        "width": 14,
        "height": 14,
        "fill": "none",
        "stroke": "#059669",
        "strokeWidth": 2
      },
      {
        "kind": "circle",
        "cx": 240,
        "cy": 130,
        "r": 5,
        "fill": "#1E3A8A"
      },
      {
        "kind": "label",
        "x": 226,
        "y": 135,
        "text_hi": "O",
        "text_en": "O",
        "fill": "#1E3A8A",
        "fontSize": 14,
        "anchor": "end",
        "bold": true
      }
    ]
  },
  "hotspots": [
    {
      "id": "m10-h1",
      "x": 282,
      "y": 130,
      "label_code": "1",
      "answer_hi": "त्रिज्या (Radius)",
      "answer_en": "Radius",
      "options_hi": [
        "त्रिज्या (Radius)",
        "स्पर्श रेखा (Tangent)",
        "छेदक रेखा (Secant)"
      ],
      "options_en": [
        "Radius",
        "Tangent",
        "Secant"
      ]
    },
    {
      "id": "m10-h2",
      "x": 325,
      "y": 55,
      "label_code": "2",
      "answer_hi": "स्पर्श रेखा (Tangent)",
      "answer_en": "Tangent",
      "options_hi": [
        "त्रिज्या (Radius)",
        "स्पर्श रेखा (Tangent)",
        "छेदक रेखा (Secant)"
      ],
      "options_en": [
        "Radius",
        "Tangent",
        "Secant"
      ]
    },
    {
      "id": "m10-h3",
      "x": 385,
      "y": 180,
      "label_code": "3",
      "answer_hi": "छेदक रेखा (Secant)",
      "answer_en": "Secant",
      "options_hi": [
        "त्रिज्या (Radius)",
        "स्पर्श रेखा (Tangent)",
        "छेदक रेखा (Secant)"
      ],
      "options_en": [
        "Radius",
        "Tangent",
        "Secant"
      ]
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000021-0010-4000-8000-000000000005', 'bseb-10-math', 'bseb-10-math-ch10', 'प्रमेय 10.2 वाक्य निर्माण', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB 2023',
    'प्रमेय 10.2 का सटीक कथन सही क्रम में सजाएँ:',
    'Assemble the exact statement of Theorem 10.2 in order:',
    NULL, NULL,
    '"बाह्य बिंदु से" से शुरू करके "बराबर होती है" पर समाप्त करें।', 'Begin with "बाह्य बिंदु से" and end with "बराबर होती है".',
    'सटीक कथन: "बाह्य बिंदु से वृत्त पर खींची गई स्पर्श रेखाओं की लंबाई बराबर होती है"।', 'Exact statement: "बाह्य बिंदु से वृत्त पर खींची गई स्पर्श रेखाओं की लंबाई बराबर होती है".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "प्रमेय 10.2 का आधिकारिक कथन तैयार करें",
  "prompt_en": "Construct the official statement of Theorem 10.2",
  "grammar_formula": "स्थान (बाह्य बिंदु से) + क्रियापद (वृत्त पर खींची गई स्पर्श रेखाओं की लंबाई) + निष्कर्ष (बराबर होती है)",
  "tokens": [
    "बाह्य",
    "बिंदु",
    "से",
    "वृत्त",
    "पर",
    "खींची",
    "गई",
    "स्पर्श",
    "रेखाओं",
    "की",
    "लंबाई",
    "बराबर",
    "होती",
    "है"
  ],
  "distractors": [
    "असमान",
    "आधी"
  ],
  "correct_sentence": "बाह्य बिंदु से वृत्त पर खींची गई स्पर्श रेखाओं की लंबाई बराबर होती है",
  "pronunciation_hi": "बाह्-य बिं-दु से वृ-त्त पर खीं-ची गई स्पर्-श रे-खा-ओं की लं-बाई ब-रा-बर हो-ती है"
}$json$::jsonb,
    true
  ),
  (
    '10000021-0010-4000-8000-000000000006', 'bseb-10-math', 'bseb-10-math-ch10', 'समकोण पहचान परिदृश्य लैब', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2024',
    'एक छात्र को $5\text{ cm}$ त्रिज्या वाले वृत्त के केंद्र $O$ से $12\text{ cm}$ दूर बिंदु $Q$ पर स्पर्श रेखा $PQ$ की लंबाई निकालनी है। सही समीकरण चुनें:',
    'A student must find tangent $PQ$ where radius $OP = 5\text{ cm}$ and $OQ = 12\text{ cm}$. Pick the exact right-triangle setup:',
    NULL, NULL,
    'समकोण $90^\circ$ स्पर्श बिंदु $P$ पर होता है, इसलिए $OQ$ कर्ण है।', 'The right angle is at contact point $P$, making $OQ$ the hypotenuse.',
    '∠OPQ = 90° होने से OQ² = OP² + PQ² ⇒ PQ = √(12² − 5²) = √119 cm।', 'Since ∠OPQ = 90°, OQ² = OP² + PQ² ⇒ PQ = √(144 − 25) = √119 cm.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "BSEB कॉपी जाँच: प्रमेय 10.1 में कर्ण की पहचान",
  "scene_title_en": "BSEB Rubric Check: Identifying Hypotenuse in Theorem 10.1",
  "prompt_hi": "निम्न में से कौन-सी गणना 100% शुद्ध है?",
  "prompt_en": "Which calculation is 100% mathematically correct?",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "∠POQ = 90° मानकर PQ = √(12² + 5²) = 13 cm निकालना।",
      "label_en": "Assume ∠POQ = 90° and compute PQ = √(12² + 5²) = 13 cm."
    },
    {
      "id": "c2",
      "icon": "Sigma",
      "label_hi": "प्रमेय 10.1 से ∠OPQ = 90° मानकर OQ को कर्ण लेना और PQ = √(12² − 5²) = √119 cm निकालना।",
      "label_en": "Use Theorem 10.1 (∠OPQ = 90°), treat OQ as hypotenuse, and get PQ = √(144 − 25) = √119 cm."
    },
    {
      "id": "c3",
      "icon": "PenTool",
      "label_hi": "PQ = 12 − 5 = 7 cm सीधे घटाकर लिख देना।",
      "label_en": "Subtract directly: PQ = 12 − 5 = 7 cm."
    },
    {
      "id": "c4",
      "icon": "List",
      "label_hi": "PQ = 12 + 5 = 17 cm जोड़कर लिख देना।",
      "label_en": "Add directly: PQ = 12 + 5 = 17 cm."
    }
  ],
  "correct_choice_id": "c2"
}$json$::jsonb,
    true
  ),
  (
    '10000021-0010-4000-8000-000000000007', 'bseb-10-math', 'bseb-10-math-ch10', 'बाह्य बिंदु से स्पर्श रेखाएँ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'किसी वृत्त के बाह्य बिंदु $P$ से वृत्त पर अधिकतम कितनी स्पर्श रेखाएँ खींची जा सकती हैं?',
    'How many tangents can be drawn to a circle from an external point $P$?',
    $json$[{"key":"A","text_hi":"$1$","text_en":"$1$"},{"key":"B","text_hi":"$2$","text_en":"$2$"},{"key":"C","text_hi":"$3$","text_en":"$3$"},{"key":"D","text_hi":"अनंत","text_en":"Infinite"}]$json$::jsonb, 'B',
    'प्रमेय 10.2 में बाह्य बिंदु $P$ से $PA$ और $PB$ खींची जाती हैं।', 'In Theorem 10.2, tangents $PA$ and $PB$ are drawn from $P$.',
    'बाह्य बिंदु से वृत्त पर ठीक $2$ बराबर स्पर्श रेखाएँ खींची जा सकती हैं।', 'Exactly $2$ equal tangents can be drawn from an external point.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000021-0010-4000-8000-000000000008', 'bseb-10-math', 'bseb-10-math-ch10', 'केंद्र कोण और बाह्य कोण', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2025',
    'यदि $TP$ और $TQ$ केंद्र $O$ वाले वृत्त की दो स्पर्श रेखाएँ हैं तथा $\angle POQ = 110^\circ$, तो $\angle PTQ$ बराबर होगा:',
    'If $TP$ and $TQ$ are two tangents to a circle with centre $O$ such that $\angle POQ = 110^\circ$, then $\angle PTQ$ equals:',
    $json$[{"key":"A","text_hi":"$70^\\circ$","text_en":"$70^\\circ$"},{"key":"B","text_hi":"$60^\\circ$","text_en":"$60^\\circ$"},{"key":"C","text_hi":"$80^\\circ$","text_en":"$80^\\circ$"},{"key":"D","text_hi":"$90^\\circ$","text_en":"$90^\\circ$"}]$json$::jsonb, 'A',
    '$\angle PTQ + \angle POQ = 180^\circ$।', 'Use $\angle PTQ + \angle POQ = 180^\circ$.',
    '$\angle PTQ = 180^\circ - 110^\circ = 70^\circ$।', '$\angle PTQ = 180^\circ - 110^\circ = 70^\circ$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000021-0010-4000-8000-000000000009', 'bseb-10-math', 'bseb-10-math-ch10', 'त्रिज्या गणना (7-24-25 त्रिक)', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2023',
    'एक बिंदु $Q$ से वृत्त पर स्पर्श रेखा की लंबाई $24\text{ cm}$ तथा $Q$ की केंद्र से दूरी $25\text{ cm}$ है। वृत्त की त्रिज्या होगी:',
    'From a point $Q$, the tangent length is $24\text{ cm}$ and its distance from the centre is $25\text{ cm}$. The radius is:',
    $json$[{"key":"A","text_hi":"$12\\text{ cm}$","text_en":"$12\\text{ cm}$"},{"key":"B","text_hi":"$15\\text{ cm}$","text_en":"$15\\text{ cm}$"},{"key":"C","text_hi":"$7\\text{ cm}$","text_en":"$7\\text{ cm}$"},{"key":"D","text_hi":"$24.5\\text{ cm}$","text_en":"$24.5\\text{ cm}$"}]$json$::jsonb, 'C',
    '$r = \sqrt{25^2 - 24^2}$ निकालें।', 'Compute $r = \sqrt{25^2 - 24^2}$.',
    '$r = \sqrt{625 - 576} = \sqrt{49} = 7\text{ cm}$।', '$r = \sqrt{625 - 576} = \sqrt{49} = 7\text{ cm}$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000021-0010-4000-8000-000000000010', 'bseb-10-math', 'bseb-10-math-ch10', 'अर्ध-केंद्र कोण ∠POA', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    'यदि एक बिंदु $P$ से केंद्र $O$ वाले वृत्त पर $PA, PB$ स्पर्श रेखाएँ परस्पर $80^\circ$ के कोण पर झुकी हैं, तो $\angle POA$ बराबर है:',
    'If tangents $PA$ and $PB$ from $P$ to a circle with centre $O$ are inclined at $80^\circ$, then $\angle POA$ equals:',
    $json$[{"key":"A","text_hi":"$80^\\circ$","text_en":"$80^\\circ$"},{"key":"B","text_hi":"$60^\\circ$","text_en":"$60^\\circ$"},{"key":"C","text_hi":"$70^\\circ$","text_en":"$70^\\circ$"},{"key":"D","text_hi":"$50^\\circ$","text_en":"$50^\\circ$"}]$json$::jsonb, 'D',
    'पहले $\angle AOB = 180^\circ - 80^\circ$ निकालें, फिर आधा करें।', 'Find $\angle AOB = 180^\circ - 80^\circ$, then divide by $2$.',
    '$\angle AOB = 100^\circ$ और $OP$ कोण समद्विभाजक है, अतः $\angle POA = \frac{100^\circ}{2} = 50^\circ$।', '$\angle AOB = 100^\circ$, and $OP$ bisects it, so $\angle POA = 50^\circ$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000021-0010-4000-8000-000000000011', 'bseb-10-math', 'bseb-10-math-ch10', 'समांतर स्पर्श रेखाओं की संख्या', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2022',
    'एक वृत्त की अधिकतम कितनी समांतर स्पर्श रेखाएँ हो सकती हैं?',
    'At most how many parallel tangents can a circle have?',
    $json$[{"key":"A","text_hi":"$2$","text_en":"$2$"},{"key":"B","text_hi":"$1$","text_en":"$1$"},{"key":"C","text_hi":"$4$","text_en":"$4$"},{"key":"D","text_hi":"अनंत","text_en":"Infinite"}]$json$::jsonb, 'A',
    'व्यास के केवल दो विपरीत सिरे होते हैं।', 'A diameter has exactly two opposite endpoints.',
    'किसी भी निश्चित दिशा के समांतर वृत्त पर अधिकतम $2$ ही स्पर्श रेखाएँ खींची जा सकती हैं।', 'A circle can have at most $2$ parallel tangents in any direction.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000021-0010-4000-8000-000000000012', 'bseb-10-math', 'bseb-10-math-ch10', 'संकेंद्रित वृत्त जीवा', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2021',
    'दो संकेंद्रित वृत्तों की त्रिज्याएँ $5\text{ cm}$ और $3\text{ cm}$ हैं। बड़े वृत्त की उस जीवा की लंबाई जो छोटे वृत्त को स्पर्श करती है, होगी:',
    'Radii of two concentric circles are $5\text{ cm}$ and $3\text{ cm}$. The chord of the larger circle touching the smaller circle has length:',
    $json$[{"key":"A","text_hi":"$4\\text{ cm}$","text_en":"$4\\text{ cm}$"},{"key":"B","text_hi":"$8\\text{ cm}$","text_en":"$8\\text{ cm}$"},{"key":"C","text_hi":"$6\\text{ cm}$","text_en":"$6\\text{ cm}$"},{"key":"D","text_hi":"$10\\text{ cm}$","text_en":"$10\\text{ cm}$"}]$json$::jsonb, 'B',
    'सूत्र $2\sqrt{R^2 - r^2}$ लगाएँ।', 'Apply $2\sqrt{R^2 - r^2}$.',
    'जीवा $= 2\sqrt{5^2 - 3^2} = 2 \times 4 = 8\text{ cm}$।', 'Chord $= 2\sqrt{25 - 9} = 2 \times 4 = 8\text{ cm}$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000021-0010-4000-8000-000000000013', 'bseb-10-math', 'bseb-10-math-ch10', 'परिगत चतुर्भुज भुजा गणना', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2023',
    'यदि वृत्त के परिगत चतुर्भुज $ABCD$ में $AB = 6\text{ cm}$, $BC = 7\text{ cm}$ और $CD = 4\text{ cm}$ है, तो $AD$ का मान होगा:',
    'In a quadrilateral $ABCD$ circumscribing a circle, $AB = 6\text{ cm}$, $BC = 7\text{ cm}$, and $CD = 4\text{ cm}$. Then $AD$ equals:',
    $json$[{"key":"A","text_hi":"$5\\text{ cm}$","text_en":"$5\\text{ cm}$"},{"key":"B","text_hi":"$4\\text{ cm}$","text_en":"$4\\text{ cm}$"},{"key":"C","text_hi":"$3\\text{ cm}$","text_en":"$3\\text{ cm}$"},{"key":"D","text_hi":"$6\\text{ cm}$","text_en":"$6\\text{ cm}$"}]$json$::jsonb, 'C',
    'परिगत चतुर्भुज नियम $AB + CD = AD + BC$ लगाएँ।', 'Apply $AB + CD = AD + BC$.',
    '$6 + 4 = AD + 7 \implies AD = 10 - 7 = 3\text{ cm}$।', '$6 + 4 = AD + 7 \implies AD = 3\text{ cm}$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000021-0010-4000-8000-000000000014', 'bseb-10-math', 'bseb-10-math-ch10', 'बाह्य स्पर्श वृत्त उभयनिष्ठ स्पर्श', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2025',
    'यदि दो वृत्त एक-दूसरे को बाह्य रूप से स्पर्श करते हैं, तो उनकी उभयनिष्ठ स्पर्श रेखाओं की संख्या होती है:',
    'If two circles touch each other externally, the number of their common tangents is:',
    $json$[{"key":"A","text_hi":"$1$","text_en":"$1$"},{"key":"B","text_hi":"$2$","text_en":"$2$"},{"key":"C","text_hi":"$4$","text_en":"$4$"},{"key":"D","text_hi":"$3$","text_en":"$3$"}]$json$::jsonb, 'D',
    'दो सीधी बाहरी स्पर्श रेखाएँ + स्पर्श बिंदु से गुजरने वाली एक उभयनिष्ठ रेखा गिनें।', 'Count two direct external tangents plus one transverse tangent at the contact point.',
    'बाह्य स्पर्श करने वाले दो वृत्तों की कुल $3$ उभयनिष्ठ स्पर्श रेखाएँ होती हैं।', 'Two externally touching circles have exactly $3$ common tangents.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000021-0010-4000-8000-000000000015', 'bseb-10-math', 'bseb-10-math-ch10', 'Exam Pool: समांतर स्पर्श रेखाओं के बीच दूरी', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2024',
    '$7\text{ cm}$ त्रिज्या वाले वृत्त की दो समांतर स्पर्श रेखाओं के बीच की दूरी क्या होगी?',
    'What is the distance between two parallel tangents to a circle of radius $7\text{ cm}$?',
    $json$[{"key":"A","text_hi":"$14\\text{ cm}$","text_en":"$14\\text{ cm}$"},{"key":"B","text_hi":"$7\\text{ cm}$","text_en":"$7\\text{ cm}$"},{"key":"C","text_hi":"$21\\text{ cm}$","text_en":"$21\\text{ cm}$"},{"key":"D","text_hi":"$3.5\\text{ cm}$","text_en":"$3.5\\text{ cm}$"}]$json$::jsonb, 'A',
    'दो समांतर स्पर्श रेखाओं के बीच की दूरी वृत्त के व्यास ($2r$) के बराबर होती है।', 'Distance between two parallel tangents equals the diameter ($2r$).',
    'दूरी $= 2r = 2 \times 7 = 14\text{ cm}$।', 'Distance $= 2r = 14\text{ cm}$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000021-0010-4000-8000-000000000016', 'bseb-10-math', 'bseb-10-math-ch10', 'Exam Pool: ∠PTQ = 2∠OPQ अनुप्रयोग', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2023',
    'बाह्य बिंदु $T$ से केंद्र $O$ वाले वृत्त पर स्पर्श रेखाएँ $TP$ और $TQ$ खींची गई हैं। यदि $\angle OPQ = 25^\circ$, तो $\angle PTQ$ का मान है:',
    'Tangents $TP$ and $TQ$ are drawn from $T$ to a circle with centre $O$. If $\angle OPQ = 25^\circ$, then $\angle PTQ$ equals:',
    $json$[{"key":"A","text_hi":"$25^\\circ$","text_en":"$25^\\circ$"},{"key":"B","text_hi":"$50^\\circ$","text_en":"$50^\\circ$"},{"key":"C","text_hi":"$65^\\circ$","text_en":"$65^\\circ$"},{"key":"D","text_hi":"$130^\\circ$","text_en":"$130^\\circ$"}]$json$::jsonb, 'B',
    'NCERT उदाहरण 2 का संबंध $\angle PTQ = 2\angle OPQ$ लगाएँ।', 'Apply $\angle PTQ = 2\angle OPQ$.',
    '$\angle PTQ = 2 \times 25^\circ = 50^\circ$।', '$\angle PTQ = 2 \times 25^\circ = 50^\circ$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000021-0010-4000-8000-000000000017', 'bseb-10-math', 'bseb-10-math-ch10', 'Exam Pool: परिगत समांतर चतुर्भुज', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2022',
    'किसी वृत्त के परिगत खींचा गया समांतर चतुर्भुज हमेशा क्या होता है?',
    'A parallelogram circumscribing a circle is always a:',
    $json$[{"key":"A","text_hi":"आयत","text_en":"Rectangle"},{"key":"B","text_hi":"समलंब चतुर्भुज","text_en":"Trapezium"},{"key":"C","text_hi":"समचतुर्भुज","text_en":"Rhombus"},{"key":"D","text_hi":"पतंग","text_en":"Kite"}]$json$::jsonb, 'C',
    '$AB + CD = AD + BC$ में $AB = CD$ और $AD = BC$ रखकर देखें।', 'Substitute $AB = CD$ and $AD = BC$ into $AB + CD = AD + BC$.',
    'इससे $2AB = 2BC \implies AB = BC = CD = DA$, अतः वह समचतुर्भुज (Rhombus) होता है।', 'This gives $AB = BC = CD = DA$, so it is a Rhombus.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000021-0010-4000-8000-000000000018', 'bseb-10-math', 'bseb-10-math-ch10', 'Exam Pool: स्पर्श रेखा √119 cm', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2025',
    '$5\text{ cm}$ त्रिज्या वाले वृत्त के बिंदु $P$ पर स्पर्श रेखा $PQ$ केंद्र $O$ से जाने वाली रेखा से $Q$ पर इस प्रकार मिलती है कि $OQ = 12\text{ cm}$। $PQ$ की लंबाई है:',
    'A tangent $PQ$ at point $P$ of a circle of radius $5\text{ cm}$ meets a line through centre $O$ at $Q$ so that $OQ = 12\text{ cm}$. Length $PQ$ is:',
    $json$[{"key":"A","text_hi":"$12\\text{ cm}$","text_en":"$12\\text{ cm}$"},{"key":"B","text_hi":"$13\\text{ cm}$","text_en":"$13\\text{ cm}$"},{"key":"C","text_hi":"$8.5\\text{ cm}$","text_en":"$8.5\\text{ cm}$"},{"key":"D","text_hi":"$\\sqrt{119}\\text{ cm}$","text_en":"$\\sqrt{119}\\text{ cm}$"}]$json$::jsonb, 'D',
    'समकोण $P$ पर है, अतः $PQ = \sqrt{OQ^2 - OP^2}$।', 'Right angle is at $P$, so $PQ = \sqrt{OQ^2 - OP^2}$.',
    '$PQ = \sqrt{12^2 - 5^2} = \sqrt{144 - 25} = \sqrt{119}\text{ cm}$।', '$PQ = \sqrt{144 - 25} = \sqrt{119}\text{ cm}$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000021-0010-4000-8000-000000000019', 'bseb-10-math', 'bseb-10-math-ch10', 'लघु उत्तरीय (2 अंक): संकेंद्रित वृत्त जीवा', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2024',
    'दो संकेंद्रित वृत्तों की त्रिज्याएँ $5\text{ cm}$ तथा $3\text{ cm}$ हैं। बड़े वृत्त की उस जीवा की लंबाई ज्ञात कीजिए जो छोटे वृत्त को स्पर्श करती है।',
    'Two concentric circles are of radii $5\text{ cm}$ and $3\text{ cm}$. Find the length of the chord of the larger circle which touches the smaller circle.',
    NULL, NULL,
    'प्रमेय 10.1 से $OP \perp AB$ होगा और केंद्र से जीवा पर लंब जीवा को समद्विभाजित करता है।', 'By Theorem 10.1, $OP \perp AB$, and the perpendicular from the centre bisects the chord.',
    NULL, NULL,
    '1. **चित्र एवं सिद्धांत:** माना दोनों संकेंद्रित वृत्तों का केंद्र $O$ है तथा बड़े वृत्त की जीवा $AB$ छोटे वृत्त को बिंदु $P$ पर स्पर्श करती है। दिया है $OA = 5\text{ cm}$ और $OP = 3\text{ cm}$। प्रमेय 10.1 से $OP \perp AB$ तथा केंद्र से जीवा पर लंब जीवा को समद्विभाजित करता है ($AP = PB$)।
2. **पाइथागोरस प्रमेय द्वारा गणना:** समकोण $\triangle OPA$ में:
$$AP = \sqrt{OA^2 - OP^2} = \sqrt{5^2 - 3^2} = \sqrt{25 - 9} = \sqrt{16} = 4\text{ cm}$$
अतः जीवा की कुल लंबाई $AB = 2 \times AP = 2 \times 4 = 8\text{ cm}$।', '1. **Setup:** Let common centre be $O$ and chord $AB$ touch the inner circle at $P$. Given $OA = 5\text{ cm}$, $OP = 3\text{ cm}$. By Theorem 10.1, $OP \perp AB$, and perpendicular from centre bisects the chord ($AB = 2AP$).
2. **Pythagoras:** In right $\triangle OPA$:
$$AP = \sqrt{5^2 - 3^2} = \sqrt{16} = 4\text{ cm} \implies AB = 2 \times 4 = 8\text{ cm}$$',
    $json$[{"cue_hi":"OP ⊥ AB ⇒ AP = √(5² − 3²) = 4 cm","cue_en":"OP ⊥ AB ⇒ AP = √(25 − 9) = 4 cm"},{"cue_hi":"पूरी जीवा AB = 2 × AP = 8 cm","cue_en":"Full chord AB = 2 × AP = 8 cm"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"OP ⊥ AB और जीवा समद्विभाजन (AB = 2AP) का स्पष्ट उल्लेख","criterion_en":"Stating OP ⊥ AB and chord bisection AB = 2AP"},{"step_no":2,"marks":1,"criterion_hi":"पाइथागोरस से AP = 4 cm और AB = 8 cm सही मात्रक सहित निकालना","criterion_en":"Computing AP = 4 cm and final chord AB = 8 cm with units"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000021-0010-4000-8000-000000000020', 'bseb-10-math', 'bseb-10-math-ch10', 'दीर्घ उत्तरीय (5 अंक): प्रमेय 10.2 की पूर्ण उपपत्ति', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2025',
    'सिद्ध कीजिए कि बाह्य बिंदु से वृत्त पर खींची गई स्पर्श रेखाओं की लंबाइयाँ बराबर होती हैं। (प्रमेय 10.2)',
    'Prove that the lengths of tangents drawn from an external point to a circle are equal. (Theorem 10.2)',
    NULL, NULL,
    'दिया है, सिद्ध करना है, रचना (OA, OB, OP मिलाना) और RHS सर्वांगसमता के 4 चरण स्पष्ट लिखें।', 'Write all 4 formal proof stages: Given, To Prove, Construction (join OA, OB, OP), and RHS Congruence.',
    NULL, NULL,
    '1. **दिया है:** केंद्र $O$ वाला एक वृत्त तथा इसके बाहर स्थित बिंदु $P$ से वृत्त पर दो स्पर्श रेखाएँ $PA$ और $PB$ खींची गई हैं जो वृत्त को क्रमशः $A$ और $B$ पर स्पर्श करती हैं।
2. **सिद्ध करना है:** $PA = PB$।
3. **रचना:** केंद्र $O$ को बिंदुओं $A$, $B$ तथा $P$ से मिलाया ($OA$, $OB$ और $OP$ खींचे)।
4. **उपपत्ति:** प्रमेय 10.1 से, स्पर्श बिंदु से जाने वाली त्रिज्या स्पर्श रेखा पर लंब होती है। अतः:
$$\angle OAP = 90^\circ, \qquad \angle OBP = 90^\circ$$
अब समकोण $\triangle OAP$ और समकोण $\triangle OBP$ में:
- $\angle OAP = \angle OBP = 90^\circ$ (प्रत्येक समकोण — **R**)
- $OP = OP$ (उभयनिष्ठ कर्ण — **H**)
- $OA = OB$ (एक ही वृत्त की त्रिज्याएँ — **S**)
अतः **RHS सर्वांगसमता कसौटी** से:
$$\triangle OAP \cong \triangle OBP$$
इसलिए सर्वांगसम त्रिभुजों के संगत भाग बराबर होते हैं (CPCT):
$$PA = PB \quad (\text{Proved})$$', '1. **Given:** A circle with centre $O$ and two tangents $PA$ and $PB$ drawn from an external point $P$ touching the circle at $A$ and $B$.
2. **To Prove:** $PA = PB$.
3. **Construction:** Join $OA$, $OB$, and $OP$.
4. **Proof:** By Theorem 10.1, radius at point of contact is perpendicular to tangent, so $\angle OAP = \angle OBP = 90^\circ$.
In right $\triangle OAP$ and right $\triangle OBP$:
- $\angle OAP = \angle OBP = 90^\circ$ (**R**)
- $OP = OP$ (Common hypotenuse — **H**)
- $OA = OB$ (Radii of the same circle — **S**)
Hence by **RHS Congruence**, $\triangle OAP \cong \triangle OBP$.
By CPCT, $PA = PB$. (Proved)',
    $json$[{"cue_hi":"दिया है + सिद्ध करना है (PA = PB)","cue_en":"Given + To Prove (PA = PB)"},{"cue_hi":"रचना: OA, OB, OP मिलाएँ","cue_en":"Construction: join OA, OB, OP"},{"cue_hi":"प्रमेय 10.1 से ∠OAP = ∠OBP = 90°","cue_en":"Theorem 10.1 gives ∠OAP = ∠OBP = 90°"},{"cue_hi":"RHS सर्वांगसमता ⇒ △OAP ≅ △OBP ⇒ PA = PB (CPCT)","cue_en":"RHS congruence ⇒ PA = PB by CPCT"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"सही नामांकित चित्र बनाना तथा \"दिया है\" व \"सिद्ध करना है\" लिखना","criterion_en":"Neat diagram with Given and To Prove clearly stated"},{"step_no":2,"marks":1,"criterion_hi":"रचना (OA, OB, OP मिलाना) तथा प्रमेय 10.1 से 90° कोण दर्शाना","criterion_en":"Construction (joining OA, OB, OP) and citing Theorem 10.1 for 90°"},{"step_no":3,"marks":2,"criterion_hi":"△OAP और △OBP में R, H, S तीनों शर्तें लिखकर RHS सर्वांगसमता सिद्ध करना","criterion_en":"Establishing all 3 RHS conditions and △OAP ≅ △OBP"},{"step_no":4,"marks":1,"criterion_hi":"CPCT द्वारा PA = PB (इति सिद्धम्) निष्कर्ष लिखना","criterion_en":"Concluding PA = PB via CPCT"}]$json$::jsonb,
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
-- CHAPTER 11: BSEB-10-MATH-CH11 — Constructions
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-math-ch11',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: रचनाएँ (Constructions — BSEB 5 अंक अनिवार्य)",
  "title_en": "30-Second Mindmap: Constructions (Guaranteed 5 Marks in BSEB)",
  "read_time_seconds": 30,
  "central_node": {
    "id": "m11-root",
    "label_hi": "ज्यामितीय रचनाएँ (Constructions)",
    "label_en": "Geometrical Constructions",
    "subtitle_hi": "केवल पटरी (Ruler) व परकार (Compass) · 3 मुख्य रचना प्रकार",
    "subtitle_en": "Ruler & Compass Only · 3 Core Construction Types"
  },
  "branches": [
    {
      "id": "m11-b1",
      "label_hi": "1. रेखाखंड का m : n विभाजन",
      "label_en": "1. Line Segment Division (m : n)",
      "color": "#1E3A8A",
      "formula_latex": "\\text{Total equal arcs on ray } AX = m + n",
      "children": [
        {
          "id": "m11-b1a",
          "label_hi": "न्यूनकोण किरण AX पर (m + n) बराबर चाप काटें",
          "label_en": "Mark (m + n) equal arcs on acute ray AX"
        },
        {
          "id": "m11-b1b",
          "label_hi": "अंतिम बिंदु A(m+n) को B से मिलाएँ; Am से समांतर रेखा खींचें (थेल्स प्रमेय)",
          "label_en": "Join A(m+n) to B; draw parallel through Am (BPT)"
        }
      ]
    },
    {
      "id": "m11-b2",
      "label_hi": "2. समरूप त्रिभुज (स्केल गुणक p/q)",
      "label_en": "2. Similar Triangle (Scale Factor p/q)",
      "color": "#047857",
      "formula_latex": "\\text{Arcs on ray } BX = \\max(p, q)",
      "children": [
        {
          "id": "m11-b2a",
          "label_hi": "हमेशा हर (q) वाले बिंदु Bq को C से मिलाएँ!",
          "label_en": "ALWAYS join denominator point Bq to C!"
        },
        {
          "id": "m11-b2b",
          "label_hi": "p < q ⇒ छोटा त्रिभुज (अंदर); p > q ⇒ बड़ा त्रिभुज (बाहर)",
          "label_en": "p < q ⇒ smaller inside; p > q ⇒ larger outside"
        }
      ]
    },
    {
      "id": "m11-b3",
      "label_hi": "3. बाह्य बिंदु P से स्पर्श रेखा युग्म",
      "label_en": "3. Tangent Pair from External Point P",
      "color": "#B45309",
      "formula_latex": "OM = MP, \\quad \\angle OQP = 90^\\circ",
      "children": [
        {
          "id": "m11-b3a",
          "label_hi": "OP का लंब समद्विभाजक खींचकर मध्यबिंदु M निकालें",
          "label_en": "Draw perpendicular bisector of OP to locate midpoint M"
        },
        {
          "id": "m11-b3b",
          "label_hi": "M को केंद्र व MO त्रिज्या से सहायक वृत्त → कटान Q, R से PQ, PR मिलाएँ",
          "label_en": "Circle with centre M, radius MO cuts at Q, R → join PQ, PR"
        }
      ]
    },
    {
      "id": "m11-b4",
      "label_hi": "4. दिए गए कोण θ पर स्पर्श रेखाएँ",
      "label_en": "4. Tangents Inclined at Angle θ",
      "color": "#7C3AED",
      "formula_latex": "\\angle AOB = 180^\\circ - \\theta",
      "children": [
        {
          "id": "m11-b4a",
          "label_hi": "केंद्र पर कोण (180° − θ) बनाएँ (जैसे 60° के लिए केंद्र पर 120°)",
          "label_en": "Draw central angle (180° − θ) (e.g., 120° for 60° tangents)"
        },
        {
          "id": "m11-b4b",
          "label_hi": "दोनों त्रिज्याओं के सिरों A, B पर 90° बनाकर बढ़ाएँ → P पर मिलेंगी",
          "label_en": "Draw 90° at A and B and extend to meet at P"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "math11-sec1-line-division",
    "order": 1,
    "heading_hi": "1. रेखाखंड को m : n अनुपात में बाँटना (बिना दशमलव माप के सटीक विधि)",
    "heading_en": "1. Dividing a Line Segment in Ratio m : n Without Decimal Rounding",
    "analogy_hi": "सोचिए आपके पास $7.6\\text{ cm}$ लंबी एक लकड़ी की छड़ी है और उसे ठीक **$5 : 8$** के अनुपात में बाँटना है। यदि आप स्केल से $7.6 \\times \\frac{5}{13} = 2.92307...\\text{ cm}$ मापने की कोशिश करेंगे, तो स्केल में इतना बारीक निशान होता ही नहीं! लेकिन **थेल्स प्रमेय (BPT)** और परकार से आप बिना एक भी दशमलव गुणा किए **100% सटीक विभाजन बिंदु $C$** पा सकते हैं — यही ज्यामितीय रचना की खूबसूरती है!",
    "analogy_en": "Suppose a carpenter must cut a $7.6\\text{ cm}$ wooden strip in the exact ratio **$5 : 8$**. Using a ruler, $\\frac{5}{13} \\times 7.6 = 2.92307...\\text{ cm}$ is impossible to measure accurately! Yet using **Thales’ Basic Proportionality Theorem (BPT)** and a compass, you locate the exact division point $C$ with zero rounding error!",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "रेखाखंड AB का 3 : 2 अनुपात में विभाजन (कुल 3 + 2 = 5 बराबर चाप)",
      "title_en": "Dividing Line Segment AB in Ratio 3 : 2 (Total 3 + 2 = 5 Equal Arcs)",
      "caption_hi": "न्यूनकोण किरण AX पर 5 बराबर चाप A1..A5 काटें। A5 को B से मिलाएँ और A3 से A5B के समांतर A3C खींचें ⇒ AC : CB = 3 : 2।",
      "caption_en": "Mark 5 equal arcs A1..A5 on acute ray AX. Join A5 to B and draw A3C parallel to A5B ⇒ AC : CB = 3 : 2.",
      "viewBox": "0 0 600 260",
      "elements": [
        {
          "kind": "line",
          "x1": 70,
          "y1": 60,
          "x2": 520,
          "y2": 60,
          "stroke": "#1E3A8A",
          "strokeWidth": 3.5
        },
        {
          "kind": "arrow",
          "x1": 70,
          "y1": 60,
          "x2": 470,
          "y2": 235,
          "stroke": "#334155",
          "strokeWidth": 2
        },
        {
          "kind": "line",
          "x1": 420,
          "y1": 213,
          "x2": 520,
          "y2": 60,
          "stroke": "#059669",
          "strokeWidth": 2.5
        },
        {
          "kind": "line",
          "x1": 280,
          "y1": 152,
          "x2": 340,
          "y2": 60,
          "stroke": "#D97706",
          "strokeWidth": 3
        },
        {
          "kind": "circle",
          "cx": 70,
          "cy": 60,
          "r": 4.5,
          "fill": "#1E3A8A"
        },
        {
          "kind": "circle",
          "cx": 520,
          "cy": 60,
          "r": 4.5,
          "fill": "#1E3A8A"
        },
        {
          "kind": "circle",
          "cx": 340,
          "cy": 60,
          "r": 5.5,
          "fill": "#DC2626"
        },
        {
          "kind": "circle",
          "cx": 140,
          "cy": 90,
          "r": 4,
          "fill": "#334155"
        },
        {
          "kind": "circle",
          "cx": 210,
          "cy": 121,
          "r": 4,
          "fill": "#334155"
        },
        {
          "kind": "circle",
          "cx": 280,
          "cy": 152,
          "r": 5,
          "fill": "#D97706"
        },
        {
          "kind": "circle",
          "cx": 350,
          "cy": 182,
          "r": 4,
          "fill": "#334155"
        },
        {
          "kind": "circle",
          "cx": 420,
          "cy": 213,
          "r": 5,
          "fill": "#059669"
        },
        {
          "kind": "label",
          "x": 64,
          "y": 46,
          "text_hi": "A",
          "text_en": "A",
          "fill": "#1E3A8A",
          "fontSize": 15,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 526,
          "y": 46,
          "text_hi": "B",
          "text_en": "B",
          "fill": "#1E3A8A",
          "fontSize": 15,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 340,
          "y": 44,
          "text_hi": "C (AC : CB = 3 : 2)",
          "text_en": "C (AC : CB = 3 : 2)",
          "fill": "#DC2626",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 126,
          "y": 108,
          "text_hi": "A1",
          "text_en": "A1",
          "fill": "#334155",
          "fontSize": 12,
          "anchor": "end"
        },
        {
          "kind": "label",
          "x": 196,
          "y": 139,
          "text_hi": "A2",
          "text_en": "A2",
          "fill": "#334155",
          "fontSize": 12,
          "anchor": "end"
        },
        {
          "kind": "label",
          "x": 264,
          "y": 170,
          "text_hi": "A3",
          "text_en": "A3",
          "fill": "#D97706",
          "fontSize": 13,
          "anchor": "end",
          "bold": true
        },
        {
          "kind": "label",
          "x": 336,
          "y": 200,
          "text_hi": "A4",
          "text_en": "A4",
          "fill": "#334155",
          "fontSize": 12,
          "anchor": "end"
        },
        {
          "kind": "label",
          "x": 406,
          "y": 232,
          "text_hi": "A5",
          "text_en": "A5",
          "fill": "#059669",
          "fontSize": 13,
          "anchor": "end",
          "bold": true
        },
        {
          "kind": "label",
          "x": 482,
          "y": 242,
          "text_hi": "किरण X",
          "text_en": "Ray X",
          "fill": "#334155",
          "fontSize": 13,
          "anchor": "start",
          "bold": true
        }
      ]
    },
    "concept_md_hi": "### रेखाखंड $AB$ को $m : n$ अनुपात में विभाजित करने के 5 चरण (Ex 11.1 Q1)\n1. पटरी से दिया गया रेखाखंड $AB$ खींचें (जैसे $AB = 7.6\\text{ cm}$)।\n2. बिंदु $A$ से नीचे की ओर कोई न्यूनकोण ($< 90^\\circ$) बनाती हुई एक किरण $AX$ खींचें।\n3. परकार में कोई सुविधाजनक छोटी त्रिज्या लेकर किरण $AX$ पर कुल **$(m + n)$ बराबर चाप** काटें ($A_1, A_2, \\dots, A_{m+n}$)। (उदाहरण: $5 : 8$ के लिए $5 + 8 = 13$ बराबर बिंदु $A_1$ से $A_{13}$ तक।)\n4. अंतिम बिंदु $A_{m+n}$ को $B$ से मिलाएँ।\n5. बिंदु $A_m$ (जैसे $A_5$) से समान संगत कोण बनाते हुए $A_{m+n}B$ के **समांतर रेखा** $A_m C$ खींचें जो $AB$ को बिंदु $C$ पर काटती है।\n\n**औचित्य (Justification — थेल्स प्रमेय से):** चूँकि $A_m C \\parallel A_{m+n}B$, अतः $\\triangle ABA_{m+n}$ में:\n$$\\frac{AC}{CB} = \\frac{AA_m}{A_m A_{m+n}} = \\frac{m}{n}$$",
    "concept_md_en": "### 5 Steps to Divide Segment $AB$ in Ratio $m : n$ (Ex 11.1 Q1)\n1. Draw given line segment $AB$ (e.g., $7.6\\text{ cm}$).\n2. Draw any ray $AX$ making an acute angle with $AB$.\n3. Locate **$(m + n)$ equidistant points** $A_1, A_2, \\dots, A_{m+n}$ along ray $AX$ (for $5 : 8$, mark $13$ points).\n4. Join the last point $A_{m+n}$ to $B$.\n5. Through $A_m$, draw a line parallel to $A_{m+n}B$ (by copying the corresponding angle) intersecting $AB$ at $C$.\n\n**Justification (by BPT):** Since $A_m C \\parallel A_{m+n}B$,\n$$\\frac{AC}{CB} = \\frac{AA_m}{A_m A_{m+n}} = \\frac{m}{n}$$",
    "exam_tip_hi": "बिहार बोर्ड के 5-अंकीय रचना प्रश्न में **केवल चित्र बनाकर न छोड़ें** — **रचना के चरण (4–5 बुलेट)** भी अवश्य लिखें, अन्यथा 1.5–2 अंक कट जाते हैं!",
    "exam_tip_en": "In BSEB 5-mark construction questions, ALWAYS write 4–5 crisp **Steps of Construction** below your neat pencil diagram — missing steps cost 1.5–2 marks!",
    "glossary_terms": [
      {
        "term_hi": "न्यूनकोण किरण",
        "term_en": "Acute-Angle Ray",
        "pronunciation_hi": "न्यू-न-कोण कि-रण",
        "definition_hi": "दिए गए रेखाखंड के एक सिरे से $90^\\circ$ से कम कोण बनाती हुई खींची गई सहायक किरण।",
        "definition_en": "An auxiliary ray drawn at an angle less than $90^\\circ$ from one endpoint of a segment."
      },
      {
        "term_hi": "संगत कोण विधि",
        "term_en": "Corresponding-Angle Method",
        "pronunciation_hi": "सं-गत को-ण वि-धि",
        "definition_hi": "परकार से बराबर चाप व जीवा काटकर किसी दी गई रेखा के बिल्कुल समांतर दूसरी रेखा खींचने की विधि।",
        "definition_en": "Using a compass to copy an angle so the new line is strictly parallel to the reference line."
      }
    ],
    "quick_check": {
      "q_hi": "किसी रेखाखंड $AB$ को $5 : 7$ के अनुपात में बाँटने के लिए न्यूनकोण किरण $AX$ पर कम-से-कम कितने बराबर चाप काटने होंगे?",
      "q_en": "To divide line segment $AB$ in ratio $5 : 7$, what is the minimum number of equal arcs needed on acute ray $AX$?",
      "answer_hi": "कुल बराबर चाप $= 5 + 7 = 12$ (और बिंदु $A_{12}$ को $B$ से मिलाया जाएगा)।",
      "answer_en": "Minimum equal arcs $= 5 + 7 = 12$ (joining $A_{12}$ to $B$)."
    }
  },
  {
    "id": "math11-sec2-similar-triangle",
    "order": 2,
    "heading_hi": "2. दिए गए स्केल गुणक p/q पर समरूप त्रिभुज की रचना (अंदर बनाम बाहर)",
    "heading_en": "2. Constructing a Similar Triangle for Scale Factor p/q (Inside vs Outside)",
    "analogy_hi": "फ़ोटोकॉपी मशीन में जब आप किसी नक्शे को **Zoom Out ($\\frac{3}{4}$ गुना)** करते हैं, तो नया नक्शा मूल नक्शे से **छोटा (अंदर)** बनता है। और जब आप **Zoom In ($\\frac{5}{3}$ गुना)** करते हैं, तो नया नक्शा मूल से **बड़ा (बाहर)** बनता है! बस एक ही गोल्डन मंत्र याद रखें: **हर ($q$) को हमेशा $C$ से मिलाएँ, और अंश ($p$) से समांतर रेखा खींचें!**",
    "analogy_en": "Think of a photocopier zoom button: scale factor **$\\frac{3}{4} < 1$** zooms OUT (new triangle lies **inside** the original), while **$\\frac{5}{3} > 1$** zooms IN (new triangle extends **outside**). Memorize one golden rule: **ALWAYS join denominator $B_q$ to $C$, then draw parallel from numerator $B_p$!**",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "समरूप त्रिभुज रचना: स्केल गुणक p/q < 1 बनाम p/q > 1 (100% स्पष्ट अंतर)",
      "title_en": "Similar Triangle Construction: Scale Factor p/q < 1 vs p/q > 1",
      "headers_hi": [
        "तुलना का आधार",
        "स्थिति 1: p/q < 1 (जैसे 2/3, 3/4)",
        "स्थिति 2: p/q > 1 (जैसे 7/5, 5/3, 4/3)"
      ],
      "headers_en": [
        "Comparison Point",
        "Case 1: p/q < 1 (e.g. 2/3, 3/4)",
        "Case 2: p/q > 1 (e.g. 7/5, 5/3, 4/3)"
      ],
      "rows": [
        {
          "cells_hi": [
            "किरण BX पर कुल चाप",
            "max(p, q) = q (जैसे 2/3 में 3 चाप)",
            "max(p, q) = p (जैसे 7/5 में 7 चाप)"
          ],
          "cells_en": [
            "Total arcs on ray BX",
            "max(p, q) = q (e.g. 3 arcs for 2/3)",
            "max(p, q) = p (e.g. 7 arcs for 7/5)"
          ]
        },
        {
          "cells_hi": [
            "शीर्ष C से किसे मिलाएँ?",
            "हमेशा हर Bq को C से (जैसे B3 को C से)",
            "हमेशा हर Bq को C से (जैसे B5 को C से)"
          ],
          "cells_en": [
            "Which point joins C?",
            "Always denominator Bq to C (e.g. B3 to C)",
            "Always denominator Bq to C (e.g. B5 to C)"
          ]
        },
        {
          "cells_hi": [
            "समांतर रेखा कहाँ से खींचें?",
            "अंश Bp (B2) से B3C के समांतर",
            "अंश Bp (B7) से B5C के समांतर"
          ],
          "cells_en": [
            "Parallel line drawn from?",
            "Numerator Bp (B2) parallel to B3C",
            "Numerator Bp (B7) parallel to B5C"
          ]
        },
        {
          "cells_hi": [
            "नए त्रिभुज की स्थिति",
            "मूल △ABC के अंदर (छोटा)",
            "मूल △ABC के बाहर (BC व BA को बढ़ाकर, बड़ा)"
          ],
          "cells_en": [
            "Position of new triangle",
            "Inside original △ABC (smaller)",
            "Outside original △ABC (extend BC & BA, larger)"
          ]
        }
      ]
    },
    "concept_md_hi": "### समरूप त्रिभुज की रचना के 5 चरण (उदाहरण: स्केल गुणक $\\frac{7}{5}$ — Ex 11.1 Q3)\n1. दी गई भुजाओं ($5\\text{ cm}, 6\\text{ cm}, 7\\text{ cm}$) से मूल $\\triangle ABC$ बनाएँ (आधार $BC = 7\\text{ cm}$)।\n2. $B$ से नीचे की ओर न्यूनकोण बनाती किरण $BX$ खींचें और $\\max(7, 5) = 7$ बराबर चाप $B_1, B_2, \\dots, B_7$ काटें।\n3. **हर (Denominator) नियम:** बिंदु $B_5$ को $C$ से मिलाएँ।\n4. **अंश (Numerator) नियम:** बिंदु $B_7$ से $B_5 C$ के समांतर रेखा खींचें जो बढ़ी हुई $BC$ को $C'$ पर काटती है।\n5. अब बिंदु $C'$ से $CA$ के समांतर रेखा खींचें जो बढ़ी हुई $BA$ को $A'$ पर काटती है। अभीष्ट त्रिभुज $\\triangle A'BC' \\sim \\triangle ABC$ है जिसकी प्रत्येक भुजा मूल भुजा की $\\frac{7}{5}$ गुनी है।\n\n**ध्यान दें:** यदि $1\\frac{1}{2}$ लिखा हो, तो पहले मिश्रित भिन्न को $\\frac{3}{2}$ लिख लें ($p = 3, q = 2 \\implies 3$ चाप, $B_2$ को $C$ से मिलाएँ)!",
    "concept_md_en": "### 5 Steps for Scale Factor $\\frac{7}{5}$ (NCERT Ex 11.1 Q3)\n1. Construct base $\\triangle ABC$ with sides $5\\text{ cm}, 6\\text{ cm}, 7\\text{ cm}$.\n2. Draw acute ray $BX$ below $BC$ and mark $\\max(7, 5) = 7$ equal arcs $B_1, \\dots, B_7$.\n3. **Denominator rule:** Join $B_5$ to $C$.\n4. **Numerator rule:** Draw a line through $B_7$ parallel to $B_5 C$ meeting extended $BC$ at $C'$.\n5. Draw $C'A' \\parallel CA$ meeting extended $BA$ at $A'$. Then $\\triangle A'BC' \\sim \\triangle ABC$ with ratio $\\frac{7}{5}$.",
    "exam_tip_hi": "सुपर शॉर्टकट: \"नीचे वाले ($q$) को $C$ से मिलाओ, ऊपर वाले ($p$) से समांतर चलाओ!\" — यह नियम $\\frac{2}{3}, \\frac{3}{4}, \\frac{5}{3}, \\frac{7}{5}$ सब पर 100% काम करता है!",
    "exam_tip_en": "Unforgettable rule: \"Join bottom ($q$) to $C$, draw parallel from top ($p$)!\" Works for every single scale factor!",
    "glossary_terms": [
      {
        "term_hi": "स्केल गुणक",
        "term_en": "Scale Factor",
        "pronunciation_hi": "स्के-ल गु-णक",
        "definition_hi": "नए समरूप त्रिभुज की भुजा और मूल त्रिभुज की संगत भुजा का अनुपात ($p/q$)।",
        "definition_en": "Ratio ($p/q$) of each side of the constructed triangle to the corresponding side of the original triangle."
      },
      {
        "term_hi": "बढ़ी हुई भुजा",
        "term_en": "Extended Side",
        "pronunciation_hi": "ब-ढ़ी हु-ई भु-जा",
        "definition_hi": "जब स्केल गुणक $p/q > 1$ हो, तो $BC$ और $BA$ को आगे बढ़ाना पड़ता है ताकि नया बड़ा त्रिभुज बन सके।",
        "definition_en": "Prolongation of sides $BC$ and $BA$ required whenever the scale factor exceeds $1$."
      }
    ],
    "quick_check": {
      "q_hi": "एक त्रिभुज के समरूप $\\frac{5}{3}$ स्केल गुणक का त्रिभुज बनाने के लिए किरण $BX$ पर कितने बराबर चाप काटेंगे और किस बिंदु को $C$ से मिलाएँगे?",
      "q_en": "For a similar triangle with scale factor $\\frac{5}{3}$, how many equal arcs are marked on ray $BX$ and which point is joined to $C$?",
      "answer_hi": "कुल **5 बराबर चाप** ($\\max(5, 3) = 5$) काटेंगे और हर वाले बिंदु **$B_3$** को $C$ से मिलाएँगे।",
      "answer_en": "Mark **5 equal arcs** ($\\max(5, 3) = 5$) and join denominator point **$B_3$** to $C$."
    }
  },
  {
    "id": "math11-sec3-tangents",
    "order": 3,
    "heading_hi": "3. बाह्य बिंदु से वृत्त पर स्पर्श रेखा युग्म की रचना (BSEB सबसे प्रिय 5-अंक प्रश्न!)",
    "heading_en": "3. Constructing a Pair of Tangents from an External Point (BSEB #1 5-Mark Question!)",
    "analogy_hi": "अध्याय 10 में हमने सीखा कि त्रिज्या और स्पर्श रेखा के बीच $90^\\circ$ होना चाहिए। अब सोचिए: बाह्य बिंदु $P$ से हमें वृत्त पर ठीक वे बिंदु $Q$ और $R$ कैसे मिलेंगे जहाँ $\\angle OQP = 90^\\circ$ हो? इसका जादू है **अर्धवृत्त का कोण = $90^\\circ$**! हम $OP$ को व्यास मानकर एक नया सहायक वृत्त खींचते हैं — वह जहाँ हमारे मूल वृत्त को काटता है, वहाँ अपने-आप $\\angle OQP = 90^\\circ$ बन जाता है!",
    "analogy_en": "How do we pinpoint exact contact points $Q$ and $R$ where $\\angle OQP = 90^\\circ$? The secret is **Angle in a Semicircle = $90^\\circ$**! Treating $OP$ as a diameter, draw an auxiliary circle with midpoint $M$ as centre. Wherever it intersects the given circle, $\\angle OQP$ is automatically $90^circ$!",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "बाह्य बिंदु P से स्पर्श रेखा युग्म PQ व PR की रचना (सहायक वृत्त विधि)",
      "title_en": "Constructing Tangent Pair PQ & PR from External Point P (Auxiliary Circle)",
      "caption_hi": "OP का लंब समद्विभाजक मध्यबिंदु M देता है। केंद्र M व त्रिज्या MO का डॉटेड वृत्त मूल वृत्त को Q व R पर काटता है ⇒ PQ, PR अभीष्ट स्पर्श रेखाएँ हैं।",
      "caption_en": "Perpendicular bisector of OP gives midpoint M. The dashed circle (centre M, radius MO) cuts the original circle at Q and R ⇒ PQ, PR are the tangents.",
      "viewBox": "0 0 620 280",
      "elements": [
        {
          "kind": "circle",
          "cx": 190,
          "cy": 140,
          "r": 80,
          "fill": "#EFF6FF",
          "stroke": "#1E3A8A",
          "strokeWidth": 3
        },
        {
          "kind": "path",
          "d": "M 190 140 A 160 160 0 1 0 510 140 A 160 160 0 1 0 190 140",
          "fill": "none",
          "stroke": "#7C3AED",
          "strokeWidth": 2,
          "dashed": true
        },
        {
          "kind": "line",
          "x1": 190,
          "y1": 140,
          "x2": 510,
          "y2": 140,
          "stroke": "#334155",
          "strokeWidth": 2.2
        },
        {
          "kind": "line",
          "x1": 350,
          "y1": 30,
          "x2": 350,
          "y2": 250,
          "stroke": "#94A3B8",
          "strokeWidth": 1.8,
          "dashed": true
        },
        {
          "kind": "line",
          "x1": 510,
          "y1": 140,
          "x2": 210,
          "y2": 63,
          "stroke": "#D97706",
          "strokeWidth": 3
        },
        {
          "kind": "line",
          "x1": 510,
          "y1": 140,
          "x2": 210,
          "y2": 217,
          "stroke": "#D97706",
          "strokeWidth": 3
        },
        {
          "kind": "line",
          "x1": 190,
          "y1": 140,
          "x2": 210,
          "y2": 63,
          "stroke": "#059669",
          "strokeWidth": 2,
          "dashed": true
        },
        {
          "kind": "circle",
          "cx": 190,
          "cy": 140,
          "r": 5,
          "fill": "#1E3A8A"
        },
        {
          "kind": "circle",
          "cx": 350,
          "cy": 140,
          "r": 5,
          "fill": "#7C3AED"
        },
        {
          "kind": "circle",
          "cx": 510,
          "cy": 140,
          "r": 5,
          "fill": "#DC2626"
        },
        {
          "kind": "circle",
          "cx": 210,
          "cy": 63,
          "r": 5,
          "fill": "#D97706"
        },
        {
          "kind": "circle",
          "cx": 210,
          "cy": 217,
          "r": 5,
          "fill": "#D97706"
        },
        {
          "kind": "label",
          "x": 176,
          "y": 145,
          "text_hi": "O",
          "text_en": "O",
          "fill": "#1E3A8A",
          "fontSize": 15,
          "anchor": "end",
          "bold": true
        },
        {
          "kind": "label",
          "x": 360,
          "y": 158,
          "text_hi": "M (मध्यबिंदु)",
          "text_en": "M (Midpoint)",
          "fill": "#7C3AED",
          "fontSize": 12,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "label",
          "x": 522,
          "y": 145,
          "text_hi": "P",
          "text_en": "P",
          "fill": "#DC2626",
          "fontSize": 15,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "label",
          "x": 210,
          "y": 48,
          "text_hi": "Q (90°)",
          "text_en": "Q (90°)",
          "fill": "#D97706",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 210,
          "y": 238,
          "text_hi": "R (90°)",
          "text_en": "R (90°)",
          "fill": "#D97706",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 350,
          "y": 22,
          "text_hi": "OP का लंब समद्विभाजक",
          "text_en": "Perpendicular Bisector of OP",
          "fill": "#64748B",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        }
      ]
    },
    "concept_md_hi": "### Ex 11.2 Q1: $6\\text{ cm}$ त्रिज्या के वृत्त के केंद्र से $10\\text{ cm}$ दूर बिंदु से स्पर्श रेखा युग्म की रचना\n1. केंद्र $O$ लेकर $r = 6\\text{ cm}$ त्रिज्या का वृत्त खींचें।\n2. केंद्र $O$ से $10\\text{ cm}$ दूरी पर बाह्य बिंदु $P$ अंकित करें और $OP$ को मिलाएँ।\n3. $OP$ का **लंब समद्विभाजक** खींचें (आधे से अधिक त्रिज्या लेकर $O$ और $P$ से ऊपर-नीचे चाप काटकर मिलाएँ), जो $OP$ को मध्यबिंदु $M$ पर काटता है।\n4. $M$ को केंद्र और $MO$ ($= 5\\text{ cm}$) त्रिज्या लेकर एक डॉटेड (सहायक) वृत्त खींचें, जो मूल वृत्त को $Q$ और $R$ पर काटता है।\n5. $PQ$ तथा $PR$ को मिलाएँ — यही दो अभीष्ट स्पर्श रेखाएँ हैं।\n\n**सत्यापन (पाइथागोरस से लंबाई जाँच):**\n$$PQ = PR = \\sqrt{OP^2 - OQ^2} = \\sqrt{10^2 - 6^2} = \\sqrt{100 - 36} = \\sqrt{64} = 8\\text{ cm}$$",
    "concept_md_en": "### Ex 11.2 Q1: Tangents to a $6\\text{ cm}$ Circle from a Point $10\\text{ cm}$ Away\n1. Draw a circle of radius $r = 6\\text{ cm}$ with centre $O$.\n2. Mark external point $P$ with $OP = 10\\text{ cm}$.\n3. Draw the **perpendicular bisector** of $OP$ to locate midpoint $M$.\n4. With centre $M$ and radius $MO = 5\\text{ cm}$, draw a dashed circle intersecting the original circle at $Q$ and $R$.\n5. Join $PQ$ and $PR$ — the required tangents.\n\n**Verification:** $PQ = PR = \\sqrt{10^2 - 6^2} = \\sqrt{64} = 8\\text{ cm}$.",
    "exam_tip_hi": "सत्यापन के लिए पटरी से मापी गई लंबाई को पाइथागोरस सूत्र $\\sqrt{d^2 - r^2}$ से अवश्य मिलाएँ — $6\\text{ cm}$ व $10\\text{ cm}$ वाले सवाल में $PQ = PR = 8\\text{ cm}$ ही आना चाहिए!",
    "exam_tip_en": "Always cross-check your ruler measurement against $\\sqrt{d^2 - r^2}$ — for $r = 6\\text{ cm}, d = 10\\text{ cm}$, your tangents MUST measure $8\\text{ cm}$!",
    "glossary_terms": [
      {
        "term_hi": "लंब समद्विभाजक",
        "term_en": "Perpendicular Bisector",
        "pronunciation_hi": "लं-ब सम-द्वि-भा-जक",
        "definition_hi": "वह रेखा जो किसी रेखाखंड को $90^\\circ$ पर दो बराबर भागों में विभाजित करती है।",
        "definition_en": "A line that divides a segment into two equal halves at a $90^\\circ$ right angle."
      },
      {
        "term_hi": "सहायक वृत्त",
        "term_en": "Auxiliary Circle",
        "pronunciation_hi": "स-हा-यक वृ-त्त",
        "definition_hi": "मध्यबिंदु $M$ को केंद्र और $MO$ त्रिज्या मानकर खींचा गया वृत्त जो स्पर्श बिंदु $Q, R$ खोजता है।",
        "definition_en": "The helper circle on diameter $OP$ whose intersections with the original circle locate tangent points $Q, R$."
      }
    ],
    "quick_check": {
      "q_hi": "$6\\text{ cm}$ त्रिज्या वाले वृत्त के केंद्र से $10\\text{ cm}$ दूर स्थित बिंदु से खींची गई स्पर्श रेखा की लंबाई क्या होगी?",
      "q_en": "What is the length of each tangent drawn from a point $10\\text{ cm}$ away from the centre of a $6\\text{ cm}$ circle?",
      "answer_hi": "$\\sqrt{10^2 - 6^2} = \\sqrt{64} = 8\\text{ cm}$।",
      "answer_en": "$\\sqrt{10^2 - 6^2} = \\sqrt{64} = 8\\text{ cm}$."
    }
  },
  {
    "id": "math11-sec4-angle-tangents",
    "order": 4,
    "heading_hi": "4. दिए गए कोण (जैसे 60°) पर झुकी हुई दो स्पर्श रेखाओं की रचना (Ex 11.2 Q4)",
    "heading_en": "4. Constructing Tangents Inclined at a Given Angle (e.g., 60° — Ex 11.2 Q4)",
    "analogy_hi": "यदि आपसे कहा जाए कि $5\\text{ cm}$ त्रिज्या के वृत्त पर दो ऐसी स्पर्श रेखाएँ खींचो जो आपस में **$60^\\circ$** पर मिलें, तो बाह्य बिंदु $P$ की दूरी तो दी ही नहीं है! तब कहाँ से शुरू करें? **केंद्र से!** चूँकि $\\angle AOB + \\angle APB = 180^\\circ$, इसलिए केंद्र पर बस **$180^\\circ - 60^\\circ = 120^\\circ$** का कोण बनाकर दोनों त्रिज्याओं के सिरों पर $90^\\circ$ खींच दें — दोनों रेखाएँ अपने-आप ठीक $60^\\circ$ पर मिलेंगी!",
    "analogy_en": "When asked to draw two tangents inclined at **$60^\\circ$** with no distance $OP$ given, start from the **centre**! Since $\\angle AOB + \\angle APB = 180^\\circ$, simply construct **$120^\\circ$** at the centre between two radii $OA, OB$, draw $90^\\circ$ at $A$ and $B$, and they automatically intersect at exactly $60^\\circ$!",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "60° कोण पर झुकी स्पर्श रेखाओं की रचना के 4 सरल चरण (Ex 11.2 Q4)",
      "title_en": "4 Simple Steps to Draw Tangents Inclined at 60° (Ex 11.2 Q4)",
      "direction": "TB",
      "steps": [
        {
          "id": "m11s1",
          "label_hi": "चरण 1: r = 5 cm का वृत्त व एक त्रिज्या OA खींचें",
          "label_en": "Step 1: Draw Circle (r = 5 cm) & One Radius OA",
          "detail_hi": "केंद्र O से परिधि तक कोई भी सीधी त्रिज्या OA खींचें।",
          "detail_en": "Draw any straight radius OA from centre O to the circle.",
          "accent": "indigo"
        },
        {
          "id": "m11s2",
          "label_hi": "चरण 2: केंद्र O पर ∠AOB = 180° − 60° = 120° बनाएँ",
          "label_en": "Step 2: Construct Central Angle ∠AOB = 180° − 60° = 120°",
          "detail_hi": "परकार से OA पर दो 60° चाप काटकर 120° बनाएँ और दूसरी त्रिज्या OB खींचें।",
          "detail_en": "Using compass arcs (60° + 60° = 120°), draw second radius OB.",
          "accent": "amber"
        },
        {
          "id": "m11s3",
          "label_hi": "चरण 3: बिंदु A और B दोनों पर 90° का समकोण बनाएँ",
          "label_en": "Step 3: Construct 90° Right Angles at Both A and B",
          "detail_hi": "परकार से ∠OAX = 90° तथा ∠OBY = 90° की किरणें खींचें।",
          "detail_en": "Draw perpendicular rays AX ⊥ OA and BY ⊥ OB using compass.",
          "accent": "emerald"
        },
        {
          "id": "m11s4",
          "label_hi": "चरण 4: दोनों किरणों का कटान बिंदु P — ∠APB = 60° तैयार!",
          "label_en": "Step 4: Intersection Point P Automatically Gives ∠APB = 60°!",
          "detail_hi": "चतुर्भुज OAPB में 360° − (90° + 90° + 120°) = 60°।",
          "detail_en": "In quad OAPB: 360° − (90° + 90° + 120°) = 60°.",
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
    "concept_md_hi": "### परकार से मुख्य कोण बनाने की त्वरित विधि (बिना चाँदे के!)\nबिहार बोर्ड में $60^\\circ, 120^\\circ, 90^\\circ$ परकार से बनाने पर पूरे अंक मिलते हैं:\n- **$60^\\circ$:** एक अर्धवृत्त चाप खींचें और उसी त्रिज्या से पहला कट लगाएँ।\n- **$120^\\circ$:** उसी त्रिज्या से दूसरा कट लगाएँ ($60^\\circ + 60^\\circ = 120^\\circ$)।\n- **$90^\\circ$:** $60^\\circ$ और $120^\\circ$ के दोनों कटान बिंदुओं का कोण-समद्विभाजक खींचें।\n- **$45^\\circ$:** $90^\\circ$ और $0^\\circ$ का समद्विभाजक; **$30^\\circ$:** $60^\\circ$ का आधा।\n\n**केंद्र कोण नियम:** यदि स्पर्श रेखाओं के बीच अभीष्ट कोण $\\theta$ हो, तो केंद्र पर कोण:\n$$\\angle AOB = 180^\\circ - \\theta$$",
    "concept_md_en": "### Compass-Only Standard Angles (Zero Protractor Needed!)\n- **$60^\\circ$:** First arc cut of equal radius.\n- **$120^\\circ$:** Second arc cut of equal radius.\n- **$90^\\circ$:** Angle bisector between $60^\\circ$ and $120^\\circ$.\n- **Central Angle Formula:** For tangents inclined at $\\theta$, construct $\\angle AOB = 180^\\circ - \\theta$ at the centre.",
    "exam_tip_hi": "यदि प्रश्न में स्पर्श रेखाओं के बीच कोण **$70^\\circ$** या **$50^\\circ$** पूछे, तो केंद्र पर क्रमशः **$110^\\circ$** या **$130^\\circ$** का कोण बनाएँ!",
    "exam_tip_en": "For tangents inclined at $70^\\circ$ or $50^\\circ$, construct $110^\\circ$ or $130^\\circ$ at the centre respectively!",
    "glossary_terms": [
      {
        "term_hi": "कोण समद्विभाजक",
        "term_en": "Angle Bisector",
        "pronunciation_hi": "को-ण सम-द्वि-भा-जक",
        "definition_hi": "वह किरण जो किसी कोण को दो बराबर कोणों में विभाजित करती है।",
        "definition_en": "A ray that splits an angle into two equal halves."
      },
      {
        "term_hi": "औचित्य",
        "term_en": "Justification",
        "pronunciation_hi": "औ-चित्-य",
        "definition_hi": "ज्यामितीय प्रमेय (थेल्स या अर्धवृत्त समकोण) द्वारा यह सिद्ध करना कि की गई रचना गणितीय रूप से शुद्ध है।",
        "definition_en": "Geometric proof verifying that a construction satisfies the required mathematical condition."
      }
    ],
    "quick_check": {
      "q_hi": "किसी वृत्त पर दो ऐसी स्पर्श रेखाएँ खींचने के लिए जिनके बीच का कोण $60^\\circ$ हो, केंद्र पर दोनों त्रिज्याओं के बीच कितना कोण बनाना होगा?",
      "q_en": "To construct two tangents inclined at $60^\\circ$, what central angle must be constructed between the two radii?",
      "answer_hi": "$180^\\circ - 60^\\circ = 120^\\circ$।",
      "answer_en": "$180^\\circ - 60^\\circ = 120^\\circ$."
    }
  },
  {
    "id": "math11-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (NCERT/SCERT बिहार) प्रश्नावली 11.1 व 11.2 के संपूर्ण रचना हल",
    "heading_en": "5. Complete NCERT/SCERT Bihar Exercises 11.1 & 11.2 Constructions Guide",
    "analogy_hi": "अध्याय 11 में केवल दो प्रश्नावलियाँ (11.1 और 11.2) हैं, और इन्हीं के 14 प्रश्नों में से हर साल BSEB का एक पक्का 5-अंकीय सवाल आता है!",
    "analogy_en": "Chapter 11 has just two concise exercises (11.1 and 11.2), and every year BSEB draws a guaranteed 5-mark board question directly from these 14 problems!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "NCERT प्रश्नावली 11.1 व 11.2 — संपूर्ण मास्टर रचना तालिका",
      "title_en": "NCERT Exercises 11.1 & 11.2 — Complete Construction Master Table",
      "headers_hi": [
        "प्र. सं.",
        "रचना कार्य",
        "मुख्य चाप / कोण सेटअप",
        "सत्यापन माप"
      ],
      "headers_en": [
        "Q. No.",
        "Construction Task",
        "Key Arcs / Angle Setup",
        "Verification Check"
      ],
      "rows": [
        {
          "cells_hi": [
            "Ex 11.1 Q1",
            "7.6 cm रेखाखंड को 5 : 8 अनुपात में बाँटना",
            "किरण AX पर 5 + 8 = 13 चाप; A13B के समांतर A5C",
            "AC ≈ 2.9 cm, CB ≈ 4.7 cm"
          ],
          "cells_en": [
            "Ex 11.1 Q1",
            "Divide 7.6 cm segment in 5 : 8",
            "13 equal arcs; A5C ∥ A13B",
            "AC ≈ 2.9 cm, CB ≈ 4.7 cm"
          ]
        },
        {
          "cells_hi": [
            "Ex 11.1 Q2",
            "4, 5, 6 cm भुजाओं वाले त्रिभुज का 2/3 समरूप",
            "किरण BX पर 3 चाप; B3 को C से मिलाएँ; B2 से समांतर",
            "नया त्रिभुज अंदर (छोटा)"
          ],
          "cells_en": [
            "Ex 11.1 Q2",
            "Similar triangle (2/3) to 4, 5, 6 cm",
            "3 arcs on BX; join B3C; parallel from B2",
            "New triangle inside (smaller)"
          ]
        },
        {
          "cells_hi": [
            "Ex 11.1 Q3",
            "5, 6, 7 cm त्रिभुज का 7/5 समरूप",
            "किरण BX पर 7 चाप; B5 को C से; B7 से समांतर",
            "नया त्रिभुज बाहर (बड़ा)"
          ],
          "cells_en": [
            "Ex 11.1 Q3",
            "Similar triangle (7/5) to 5, 6, 7 cm",
            "7 arcs on BX; join B5C; parallel from B7",
            "New triangle outside (larger)"
          ]
        },
        {
          "cells_hi": [
            "Ex 11.1 Q4",
            "आधार 8 cm, ऊँचाई 4 cm समद्विबाहु का 1½ (= 3/2)",
            "3 चाप; B2 को C से; B3 से समांतर",
            "आधार 12 cm, ऊँचाई 6 cm"
          ],
          "cells_en": [
            "Ex 11.1 Q4",
            "Isosceles (base 8, alt 4) scale 3/2",
            "3 arcs; join B2C; parallel from B3",
            "New base 12 cm, alt 6 cm"
          ]
        },
        {
          "cells_hi": [
            "Ex 11.2 Q1",
            "r = 6 cm वृत्त, OP = 10 cm से स्पर्श रेखा युग्म",
            "OP का लंब समद्विभाजक M; केंद्र M त्रिज्या 5 cm वृत्त",
            "PQ = PR = √(10² − 6²) = 8 cm"
          ],
          "cells_en": [
            "Ex 11.2 Q1",
            "Tangents to r = 6 cm from OP = 10 cm",
            "Bisect OP at M; auxiliary circle r = 5 cm",
            "PQ = PR = 8 cm"
          ]
        },
        {
          "cells_hi": [
            "Ex 11.2 Q2",
            "4 cm व 6 cm संकेंद्रित वृत्त: बड़े से छोटे पर स्पर्श",
            "OP = 6 cm का मध्यबिंदु M (3 cm); सहायक वृत्त",
            "PQ = √(36 − 16) = √20 ≈ 4.5 cm"
          ],
          "cells_en": [
            "Ex 11.2 Q2",
            "Concentric 4 cm & 6 cm: tangent from outer to inner",
            "Bisect OP = 6 cm at M; auxiliary circle",
            "PQ = √20 ≈ 4.47 cm"
          ]
        },
        {
          "cells_hi": [
            "Ex 11.2 Q4",
            "r = 5 cm वृत्त पर 60° कोण पर झुकी स्पर्श रेखाएँ",
            "केंद्र पर ∠AOB = 120°; A व B पर 90°",
            "∠APB = 60°, PA = PB = 5√3 ≈ 8.7 cm"
          ],
          "cells_en": [
            "Ex 11.2 Q4",
            "Tangents inclined at 60° to r = 5 cm circle",
            "Central ∠AOB = 120°; 90° at A and B",
            "∠APB = 60°, PA = 5√3 ≈ 8.7 cm"
          ]
        },
        {
          "cells_hi": [
            "Ex 11.2 Q7",
            "चूड़ी से वृत्त खींचकर बिना केंद्र दिए स्पर्श रेखाएँ",
            "दो असमांतर जीवाओं के लंब समद्विभाजकों का कटान = केंद्र O",
            "केंद्र O मिलने पर सामान्य OP विधि"
          ],
          "cells_en": [
            "Ex 11.2 Q7",
            "Bangle circle (unknown centre) tangents",
            "Perpendicular bisectors of 2 non-parallel chords locate O",
            "Then apply standard OP bisector method"
          ]
        }
      ]
    },
    "concept_md_hi": "### चूड़ी से बने वृत्त का केंद्र कैसे खोजें? (Ex 11.2 Q7 — स्मार्ट BSEB प्रश्न)\nयदि वृत्त किसी चूड़ी (Bangle) से खींचा गया हो और उसका केंद्र $O$ ज्ञात न हो:\n1. वृत्त पर कोई दो असमांतर जीवाएँ $AB$ और $CD$ खींचें।\n2. दोनों जीवाओं के **लंब समद्विभाजक** खींचें — वे जिस बिंदु पर एक-दूसरे को काटते हैं, वही वृत्त का सटीक **केंद्र $O$** है!\n3. केंद्र $O$ मिल जाने के बाद, बाह्य बिंदु $P$ को $O$ से मिलाकर $OP$ का लंब समद्विभाजक खींचें और सामान्य विधि से स्पर्श रेखाएँ $PQ$ व $PR$ बना लें।",
    "concept_md_en": "### Finding an Unknown Circle Centre (Bangle Problem — Ex 11.2 Q7)\n1. Draw any two non-parallel chords $AB$ and $CD$ of the circle.\n2. Construct the **perpendicular bisectors** of both chords — their intersection is the exact **centre $O$**!\n3. Join $OP$, bisect it at $M$, and draw the auxiliary circle to obtain tangents $PQ$ and $PR$.",
    "exam_tip_hi": "पेंसिल की नोक तेज़ रखें! रचना की मुख्य रेखाएँ (मूल त्रिभुज, नया त्रिभुज या स्पर्श रेखाएँ) गाढ़ी और सहायक चाप/सहायक वृत्त हल्के (डॉटेड) बनाएँ।",
    "exam_tip_en": "Keep your pencil sharp: make final triangles/tangents crisp and bold, and keep auxiliary arcs/circles light and dashed!",
    "glossary_terms": [
      {
        "term_hi": "असमांतर जीवाएँ",
        "term_en": "Non-Parallel Chords",
        "pronunciation_hi": "अ-स-मां-तर जी-वा-एँ",
        "definition_hi": "वृत्त की दो ऐसी जीवाएँ जो समांतर न हों, ताकि उनके लंब समद्विभाजक केंद्र $O$ पर अवश्य काटें।",
        "definition_en": "Two chords that are not parallel so their perpendicular bisectors intersect uniquely at centre $O$."
      },
      {
        "term_hi": "संकेंद्रित रचना",
        "term_en": "Concentric Construction",
        "pronunciation_hi": "सं-कें-द्रित र-च-ना",
        "definition_hi": "एक ही केंद्र से $4\\text{ cm}$ और $6\\text{ cm}$ के दो वृत्त खींचकर बड़े वृत्त के बिंदु से छोटे पर स्पर्श रेखा बनाना।",
        "definition_en": "Drawing two circles from one centre and constructing tangents from the outer rim to the inner circle."
      }
    ],
    "quick_check": {
      "q_hi": "यदि किसी वृत्त का केंद्र ज्ञात न हो, तो केंद्र पता करने के लिए क्या खींचना पड़ता है?",
      "q_en": "If a circle’s centre is unknown, what must you construct to locate the centre?",
      "answer_hi": "किन्हीं दो असमांतर जीवाओं के **लंब समद्विभाजक** — उनका प्रतिच्छेद बिंदु ही केंद्र $O$ होता है।",
      "answer_en": "The **perpendicular bisectors** of any two non-parallel chords — their intersection is the centre $O$."
    }
  },
  {
    "id": "math11-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड विगत वर्षों के प्रश्न (BSEB PYQ 2018–2025 मास्टर बैंक)",
    "heading_en": "6. Bihar Board Previous Years Questions (BSEB PYQ 2018–2025 Master Bank)",
    "analogy_hi": "बिहार बोर्ड में खंड B (दीर्घ उत्तरीय 5-अंकीय प्रश्न) में **एक रचना का प्रश्न लगभग हर वर्ष 100% निश्चित** आता है! इसे ठीक से तैयार कर लेने से 5 अंक पक्के हो जाते हैं।",
    "analogy_en": "In BSEB Section B (5-Mark Long Answers), **one Construction question appears virtually every single year** — mastering these 3 models guarantees an effortless 5/5!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB मैट्रिक परीक्षा (2018–2025) — अध्याय 11 (रचनाएँ) PYQ बैंक",
      "title_en": "BSEB Class 10 Board Exam (2018–2025) — Chapter 11 PYQ Archive",
      "headers_hi": [
        "वर्ष व अंक",
        "बोर्ड में पूछा गया रचना प्रश्न",
        "तुरंत जाँच बिंदु"
      ],
      "headers_en": [
        "Year & Marks",
        "Actual Board Construction Question",
        "Quick Verification Check"
      ],
      "rows": [
        {
          "cells_hi": [
            "2019, 2022, 2025 (5M)",
            "5 cm त्रिज्या के एक वृत्त पर ऐसी दो स्पर्श रेखाएँ खींचिए जो परस्पर 60° के कोण पर झुकी हों।",
            "केंद्र पर 120° बनाएँ; दोनों त्रिज्या सिरों पर 90° खींचें"
          ],
          "cells_en": [
            "2019, 2022, 2025 (5M)",
            "Draw a pair of tangents to a 5 cm circle inclined at 60°.",
            "Central angle 120°; 90° at both radius endpoints"
          ]
        },
        {
          "cells_hi": [
            "2018, 2021, 2024 (5M)",
            "6 cm त्रिज्या का वृत्त खींचिए। केंद्र से 10 cm दूर एक बिंदु से स्पर्श रेखा युग्म की रचना करें व लंबाई मापें।",
            "OP का मध्यबिंदु M (5 cm); PQ = PR = 8 cm"
          ],
          "cells_en": [
            "2018, 2021, 2024 (5M)",
            "Draw tangents to a 6 cm circle from a point 10 cm from centre and measure.",
            "Midpoint M at 5 cm; verified PQ = PR = 8 cm"
          ]
        },
        {
          "cells_hi": [
            "2020, 2023, 2025 (5M)",
            "4 cm, 5 cm और 6 cm भुजाओं वाले त्रिभुज की रचना कर इसके समरूप 2/3 गुनी भुजा वाला त्रिभुज बनाएँ।",
            "BX पर 3 चाप; B3 को C से; B2 से समांतर (अंदर बनेगा)"
          ],
          "cells_en": [
            "2020, 2023, 2025 (5M)",
            "Construct triangle (4, 5, 6 cm) and a similar triangle of scale 2/3.",
            "3 arcs on BX; join B3C; parallel from B2 (inside)"
          ]
        },
        {
          "cells_hi": [
            "2019, 2023 (5M)",
            "5 cm, 6 cm और 7 cm भुजाओं के त्रिभुज के समरूप 7/5 गुनी भुजा वाले त्रिभुज की रचना करें।",
            "BX पर 7 चाप; B5 को C से; B7 से समांतर (बाहर बनेगा)"
          ],
          "cells_en": [
            "2019, 2023 (5M)",
            "Construct triangle (5, 6, 7 cm) and a similar triangle of scale 7/5.",
            "7 arcs on BX; join B5C; parallel from B7 (outside)"
          ]
        },
        {
          "cells_hi": [
            "2021, 2024 (OMR)",
            "रेखाखंड AB को 3 : 5 के अनुपात में बाँटने हेतु न्यूनकोण किरण AX पर न्यूनतम कितने बिंदु अंकित करेंगे?",
            "3 + 5 = 8 बराबर बिंदु"
          ],
          "cells_en": [
            "2021, 2024 (OMR)",
            "Minimum equidistant points on ray AX to divide AB in 3 : 5?",
            "3 + 5 = 8 equal points"
          ]
        }
      ]
    },
    "concept_md_hi": "### BSEB परीक्षक की 5-अंकीय रचना मूल्यांकन योजना\nबिहार बोर्ड परीक्षक रचना के 5 अंक निम्न 4 बिंदुओं पर बाँटते हैं:\n1. **मूल आकृति की शुद्धता ($1.5$ अंक):** दिए गए माप का सटीक वृत्त या $\\triangle ABC$।\n2. **सहायक रचना ($1.5$ अंक):** लंब समद्विभाजक / न्यूनकोण किरण पर बराबर चाप / $120^\\circ$ व $90^\\circ$ के स्पष्ट चाप।\n3. **अंतिम अभीष्ट आकृति ($1$ अंक):** सही स्पर्श रेखाएँ $PQ, PR$ या समरूप $\\triangle A'BC'$ स्पष्ट नामांकन सहित।\n4. **रचना के चरण एवं मापन ($1$ अंक):** संक्षिप्त व क्रमबद्ध 4–5 चरण + पूछे जाने पर लंबाई की जाँच।",
    "concept_md_en": "### BSEB 5-Mark Examiner Marking Rubric for Constructions\n1. **Base figure accuracy ($1.5$ marks):** Exact initial circle or $\\triangle ABC$.\n2. **Auxiliary arcs ($1.5$ marks):** Clean compass arcs for perpendicular bisector, equal divisions, or $120^\\circ / 90^\\circ$.\n3. **Final required figure ($1$ mark):** Sharp labelled tangents or similar triangle.\n4. **Steps & verification ($1$ mark):** 4–5 concise construction steps plus measured length if requested.",
    "exam_tip_hi": "रचना के चाप (Compass Arcs) कभी रबर से न मिटाएँ — परीक्षक चाप देखकर ही सुनिश्चित करते हैं कि आपने परकार का उपयोग किया है, चाँदे का नहीं!",
    "exam_tip_en": "NEVER erase your compass construction arcs — examiners check those arcs to verify genuine compass construction!",
    "glossary_terms": [
      {
        "term_hi": "चाप",
        "term_en": "Compass Arc",
        "pronunciation_hi": "चा-प",
        "definition_hi": "परकार की नोक रखकर खींचा गया वृत्त का छोटा वक्र भाग जो बिंदु और कोण निर्धारित करता है।",
        "definition_en": "A small curved mark drawn with a compass to locate points, bisectors, or angles."
      },
      {
        "term_hi": "रचना के चरण",
        "term_en": "Steps of Construction",
        "pronunciation_hi": "र-च-ना के च-रण",
        "definition_hi": "आकृति बनाने की क्रमबद्ध लिखित प्रक्रिया जिसे 5-अंकीय प्रश्न में चित्र के नीचे लिखा जाता है।",
        "definition_en": "Numbered sequential description of how a geometric figure was constructed."
      }
    ],
    "quick_check": {
      "q_hi": "एक वृत्त की त्रिज्या $5\\text{ cm}$ है और उस पर $60^\\circ$ कोण पर झुकी दो स्पर्श रेखाएँ $PA, PB$ खींची गई हैं। त्रिकोणमिति से प्रत्येक स्पर्श रेखा की लंबाई क्या होगी?",
      "q_en": "Two tangents $PA, PB$ inclined at $60^\\circ$ are drawn to a circle of radius $5\\text{ cm}$. Using trigonometry, find each tangent’s length.",
      "answer_hi": "$\\angle APO = 30^\\circ \\implies \\tan 30^\\circ = \\frac{5}{PA} \\implies PA = 5\\sqrt{3} \\approx 8.66\\text{ cm}$।",
      "answer_en": "$\\angle APO = 30^\\circ \\implies \\tan 30^\\circ = \\frac{5}{PA} \\implies PA = 5\\sqrt{3} \\approx 8.66\\text{ cm}$."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [
    {
      "latex": "N_{\\text{arcs}}(m:n) = m + n",
      "label_hi": "रेखाखंड विभाजन हेतु कुल चाप",
      "label_en": "Minimum Arcs for Segment Division",
      "when_to_use_hi": "रेखाखंड को m : n अनुपात में बाँटते समय।",
      "when_to_use_en": "When dividing a line segment internally in ratio m : n."
    },
    {
      "latex": "N_{\\text{arcs}}(p/q) = \\max(p, q)",
      "label_hi": "समरूप त्रिभुज हेतु कुल चाप",
      "label_en": "Minimum Arcs for Similar Triangle",
      "when_to_use_hi": "स्केल गुणक p/q के लिए; हमेशा Bq को C से मिलाएँ।",
      "when_to_use_en": "For scale factor p/q; always join denominator Bq to C."
    },
    {
      "latex": "\\angle AOB = 180^\\circ - \\theta",
      "label_hi": "कोण θ पर स्पर्श रेखा हेतु केंद्र कोण",
      "label_en": "Central Angle for Tangents at Angle θ",
      "when_to_use_hi": "जब स्पर्श रेखाओं के बीच झुकाव कोण θ दिया हो।",
      "when_to_use_en": "When the angle of inclination θ between tangents is given."
    },
    {
      "latex": "PQ = PR = \\sqrt{OP^2 - r^2}",
      "label_hi": "रचित स्पर्श रेखा की लंबाई जाँच",
      "label_en": "Constructed Tangent Length Verification",
      "when_to_use_hi": "बाह्य बिंदु रचना के बाद पटरी माप सत्यापित करने हेतु।",
      "when_to_use_en": "To verify ruler measurement after external-point construction."
    }
  ],
  "key_dates_or_facts": [
    {
      "tag": "अनुपात नियम",
      "fact_hi": "m : n विभाजन में (m + n) बराबर चाप; Am से समांतर रेखा खींची जाती है।",
      "fact_en": "For m : n division, mark (m + n) arcs and draw parallel from Am."
    },
    {
      "tag": "समरूप मंत्र",
      "fact_hi": "स्केल गुणक p/q में हमेशा हर Bq को C से मिलाएँ और अंश Bp से समांतर रेखा खींचें।",
      "fact_en": "For scale factor p/q, always join Bq to C and draw parallel through Bp."
    },
    {
      "tag": "अर्धवृत्त 90°",
      "fact_hi": "OP को व्यास मानकर खींचा सहायक वृत्त स्पर्श बिंदु पर स्वतः 90° बनाता है।",
      "fact_en": "Auxiliary circle on diameter OP automatically creates 90° at contact points."
    },
    {
      "tag": "अज्ञात केंद्र",
      "fact_hi": "दो असमांतर जीवाओं के लंब समद्विभाजकों का कटान बिंदु वृत्त का केंद्र होता है।",
      "fact_en": "Intersection of perpendicular bisectors of two non-parallel chords gives the centre."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "समरूप त्रिभुज (जैसे 7/5) में B5 के बजाय B7 को C से मिला देना।",
      "mistake_en": "Joining B7 instead of denominator B5 to C for scale factor 7/5.",
      "fix_hi": "हमेशा हर (नीचे की संख्या q) को मूल शीर्ष C से मिलाएँ — 7/5 में B5 को C से मिलाएँ।",
      "fix_en": "Always join the denominator point (B5 in 7/5) to original vertex C."
    },
    {
      "mistake_hi": "60° कोण पर स्पर्श रेखा बनाने के लिए केंद्र पर ही 60° बना देना।",
      "mistake_en": "Constructing 60° at the centre instead of 120° for tangents inclined at 60°.",
      "fix_hi": "केंद्र कोण = 180° − 60° = 120° बनाएँ ताकि बाहर ∠APB = 60° बने।",
      "fix_en": "Construct central angle 180° − 60° = 120° so exterior angle ∠APB = 60°."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "बाह्य बिंदु से या 60° कोण पर स्पर्श रेखा युग्म की रचना",
      "topic_en": "Tangent Pair from External Point or at 60°",
      "years": [
        "2018",
        "2019",
        "2021",
        "2022",
        "2024",
        "2025"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "स्केल गुणक 2/3, 3/4 या 7/5 पर समरूप त्रिभुज की रचना",
      "topic_en": "Similar Triangle Construction (2/3, 3/4, 7/5)",
      "years": [
        "2019",
        "2020",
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
  'bseb-10-math-ch11',
  3,
  'छात्र केवल पटरी व परकार से रेखाखंड को m:n में विभाजित कर सकेंगे, किसी भी स्केल गुणक पर समरूप त्रिभुज बना सकेंगे तथा वृत्त पर स्पर्श रेखा युग्म की सटीक रचना कर सकेंगे।',
  'Students will use ruler and compass to divide segments in ratio m:n, construct similar triangles for any scale factor, and draw tangent pairs accurately.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "रेखाखंड विभाजन व समांतर रेखा (संगत कोण विधि)",
    "phase_en": "Line Segment Division & Parallel Line via Compass",
    "teacher_action_hi": "बड़े बोर्ड परकार से 7.6 cm रेखाखंड को 5 : 8 में विभाजित कर दिखाएँ। छात्रों को संगत कोण बराबर करके समांतर रेखा खींचने का अभ्यास कराएँ।",
    "teacher_action_en": "Demonstrate dividing a segment in 5 : 8 using a board compass and drill copying corresponding angles to draw parallel lines.",
    "student_check_hi": "पूछें: 3 : 4 अनुपात के लिए किरण AX पर कितने बराबर चाप और कौन-से दो बिंदु जुड़ेंगे?",
    "student_check_en": "Ask: For 3 : 4 division, how many arcs on AX and which point connects to B?"
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "समरूप त्रिभुज की रचना (2/3 बनाम 7/5)",
    "phase_en": "Similar Triangle Construction (Scale <1 vs >1)",
    "teacher_action_hi": "ब्लैकबोर्ड के दो भागों में एक तरफ 2/3 (अंदर) और दूसरी तरफ 7/5 (बाहर) की रचना एक साथ दिखाकर \"हर को C से मिलाओ\" नियम पक्का कराएँ।",
    "teacher_action_en": "Split the board to construct scale 2/3 (inside) and 7/5 (outside) side by side, reinforcing the \"join denominator to C\" rule.",
    "student_check_hi": "हर छात्र की कॉपी में परकार के समांतर कोण चाप की जाँच करें।",
    "student_check_en": "Inspect every student’s notebook for visible parallel-line compass arcs."
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "स्पर्श रेखा युग्म (OP विधि व 60° कोण विधि)",
    "phase_en": "Tangent Pairs (OP Bisector Method & 60° Inclination Method)",
    "teacher_action_hi": "Ex 11.2 Q1 (r = 6 cm, OP = 10 cm) और Q4 (r = 5 cm, 60° कोण) की पूर्ण रचना कराकर पाइथागोरस व कोण योग से सत्यापन कराएँ।",
    "teacher_action_en": "Construct Ex 11.2 Q1 (r = 6, OP = 10) and Q4 (r = 5, 60° angle), verifying lengths by Pythagoras and angles by quadrilateral sum.",
    "student_check_hi": "छात्रों से अपनी कॉपी में PQ और PR की लंबाई स्केल से मापकर 8 cm से मिलवाएँ।",
    "student_check_en": "Have students measure PQ and PR with a ruler and confirm both equal 8 cm."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड रचना मंत्र — अध्याय 11 (5 अंक पक्का)",
    "heading_en": "Blackboard Construction Rules — Chapter 11",
    "points_hi": [
      "रेखाखंड m : n विभाजन ⇒ कुल चाप = m + n; अंतिम को B से मिलाएँ",
      "समरूप त्रिभुज p/q ⇒ कुल चाप = max(p, q); हर Bq को C से, अंश Bp से समांतर",
      "बाह्य बिंदु P से स्पर्श ⇒ OP का लंब समद्विभाजक M ⇒ केंद्र M त्रिज्या MO का वृत्त",
      "θ कोण पर स्पर्श ⇒ केंद्र पर (180° − θ) बनाएँ व दोनों सिरों पर 90° खींचें"
    ],
    "points_en": [
      "Segment m : n ⇒ Total arcs = m + n; join last to B",
      "Similar triangle p/q ⇒ Arcs = max(p, q); join Bq to C, parallel from Bp",
      "Tangents from P ⇒ Bisect OP at M ⇒ Auxiliary circle (centre M, radius MO)",
      "Tangents at θ ⇒ Central angle (180° − θ) + 90° at both radius ends"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "चूड़ी का केंद्र खोजो चुनौती (3-मिनट गतिविधि)",
    "title_en": "Find the Bangle’s Hidden Centre Challenge",
    "materials_hi": "एक गोल ढक्कन या चूड़ी, सादा कागज़, पेंसिल और परकार।",
    "materials_en": "A circular lid or bangle, plain sheet, pencil, and compass.",
    "steps_hi": "छात्र चूड़ी से वृत्त खींचें। अब बिना अनुमान लगाए केवल दो असमांतर जीवाओं के लंब समद्विभाजक खींचकर सटीक केंद्र O खोजें और परकार से वृत्त घुमाकर शुद्धता जाँचें!",
    "steps_en": "Trace a circle using a lid/bangle. Construct perpendicular bisectors of two non-parallel chords to pinpoint centre O, then test accuracy with a compass!"
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "7.6 cm रेखाखंड को 5 : 8 अनुपात में विभाजित कर दोनों भागों की लंबाई मापकर लिखें।",
    "task_en": "Divide a 7.6 cm line segment in ratio 5 : 8 and measure both parts."
  },
  {
    "level": "BOARD",
    "task_hi": "Ex 11.2 Q1 (r = 6 cm, OP = 10 cm) और Q4 (r = 5 cm, 60° कोण) की रचना चरणों सहित करें।",
    "task_en": "Construct Ex 11.2 Q1 and Q4 with complete numbered steps."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "समकोण त्रिभुज (भुजाएँ 4 cm व 3 cm) के समरूप 5/3 गुनी भुजा वाले त्रिभुज की रचना करें (Ex 11.1 Q7)।",
    "task_en": "Construct a similar triangle of scale 5/3 to a right triangle with legs 4 cm and 3 cm (Ex 11.1 Q7)."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र रचना करते समय परकार के बजाय चाँदे से 60° व 90° बनाकर चाप नहीं दिखाते।",
    "misconception_en": "Using a protractor instead of compass arcs for 60°, 120°, and 90°.",
    "correction_hi": "स्पष्ट बताएँ कि 60°, 90°, 120° परकार से बनाना बहुत सरल है और बोर्ड में चाप दिखने पर ही पूर्ण 5 अंक मिलते हैं।",
    "correction_en": "Show how effortless compass 60°/90°/120° are and stress that visible arcs secure full board marks."
  },
  {
    "misconception_hi": "सहायक वृत्त खींचते समय केंद्र M के बजाय O पर परकार रख देना।",
    "misconception_en": "Centering the auxiliary circle at O instead of midpoint M of OP.",
    "correction_hi": "याद दिलाएँ कि सहायक वृत्त का व्यास OP है, इसलिए केंद्र हमेशा OP का मध्यबिंदु M और त्रिज्या MO = MP होगी।",
    "correction_en": "Remind students OP is the diameter of the auxiliary circle, so its centre MUST be midpoint M with radius MO."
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
    '10000021-0011-4000-8000-000000000001', 'bseb-10-math', 'bseb-10-math-ch11', 'रेखाखंड व समरूप चाप फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2024',
    'रेखाखंड विभाजन (m:n) और समरूप त्रिभुज (p/q) में चापों की संख्या का नियम दोहराएँ।',
    'Recall the arc-count rules for segment division (m:n) and similar triangles (p/q).',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "m : n विभाजन में कितने चाप लगते हैं? और p/q समरूप त्रिभुज में किस बिंदु को C से मिलाते हैं?",
  "front_en": "How many arcs for m : n division? For scale p/q, which point joins C?",
  "back_hi": "m : n विभाजन में कुल (m + n) बराबर चाप। p/q समरूप त्रिभुज में max(p, q) चाप और हमेशा हर (Denominator) बिंदु Bq को C से मिलाया जाता है।",
  "back_en": "m : n division needs (m + n) arcs. Scale p/q needs max(p, q) arcs and ALWAYS joins denominator point Bq to C.",
  "pronunciation_hi": "स्के-ल गु-णक · न्-यून-कोण कि-रण",
  "mnemonic_hi": "मंत्र: विभाजन में जोड़ (m+n); समरूप में बड़ा मान max(p,q) और नीचे वाला (q) जुड़ता है C से!",
  "mnemonic_en": "Tip: Division adds (m+n); Similar triangle takes max(p,q) and joins denominator q to C!",
  "formula_latex": "N_{\\text{div}} = m + n, \\qquad N_{\\text{sim}} = \\max(p, q)"
}$json$::jsonb,
    true
  ),
  (
    '10000021-0011-4000-8000-000000000002', 'bseb-10-math', 'bseb-10-math-ch11', 'स्पर्श रेखा रचना फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2025',
    'बाह्य बिंदु से स्पर्श रेखा रचना और θ कोण पर स्पर्श रेखा रचना के सिद्धांत याद करें।',
    'Recall the principles behind external-point and fixed-angle tangent constructions.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "बाह्य बिंदु P से स्पर्श रेखा रचना में सहायक वृत्त का केंद्र व त्रिज्या क्या है? और 60° स्पर्श रेखाओं हेतु केंद्र कोण कितना होगा?",
  "front_en": "What are centre & radius of the auxiliary circle? What central angle gives 60° tangents?",
  "back_hi": "सहायक वृत्त का केंद्र = OP का मध्यबिंदु M, त्रिज्या = MO (= MP)। 60° पर झुकी स्पर्श रेखाओं हेतु केंद्र पर कोण = 180° − 60° = 120°।",
  "back_en": "Auxiliary circle: centre = midpoint M of OP, radius = MO. For 60° tangents, central angle = 180° − 60° = 120°.",
  "pronunciation_hi": "लं-ब सम-द्वि-भा-जक · स-हा-यक वृ-त्त",
  "mnemonic_hi": "याद रखें: OP आधा करो → M से वृत्त घुमाओ; और θ कोण के लिए केंद्र पर (180° − θ) बनाओ!",
  "mnemonic_en": "Bisect OP → circle at M; for angle θ, build (180° − θ) at centre!",
  "formula_latex": "\\angle AOB = 180^\\circ - \\theta, \\qquad r_{\\text{aux}} = \\frac{OP}{2}"
}$json$::jsonb,
    true
  ),
  (
    '10000021-0011-4000-8000-000000000003', 'bseb-10-math', 'bseb-10-math-ch11', 'रचना विधि मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2023',
    'रचना लक्ष्य (स्तंभ A) को सही ज्यामितीय चरण (स्तंभ B) से मिलाएँ:',
    'Match each construction goal (Column A) with its key geometric step (Column B):',
    NULL, NULL,
    'चाप गिनती, केंद्र कोण नियम और अज्ञात केंद्र खोजने की विधि का मिलान करें।', 'Match arc counts, central angle rule, and unknown-centre method.',
    '5:8 विभाजन = 13 चाप, 7/5 समरूप = B5 को C से मिलाना, 60° स्पर्श = केंद्र पर 120°, अज्ञात केंद्र = दो जीवाओं के लंब समद्विभाजक।', '5:8 needs 13 arcs, 7/5 joins B5 to C, 60° tangents need 120° at centre, unknown centre uses 2 chord bisectors.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "रचना के सही जोड़े मिलाएँ",
  "instruction_en": "Match each construction task with its key step",
  "pairs": [
    {
      "id": "m11-mp1",
      "left_hi": "रेखाखंड को 5 : 8 में बाँटना",
      "left_en": "Divide segment in 5 : 8",
      "right_hi": "न्यूनकोण किरण पर 13 बराबर चाप",
      "right_en": "13 equal arcs on acute ray"
    },
    {
      "id": "m11-mp2",
      "left_hi": "स्केल गुणक 7/5 का समरूप त्रिभुज",
      "left_en": "Similar triangle of scale 7/5",
      "right_hi": "7 चाप काटकर B5 को C से मिलाना",
      "right_en": "7 arcs; join B5 to C"
    },
    {
      "id": "m11-mp3",
      "left_hi": "60° पर झुकी दो स्पर्श रेखाएँ",
      "left_en": "Two tangents inclined at 60°",
      "right_hi": "केंद्र पर 120° और सिरों पर 90°",
      "right_en": "120° at centre and 90° at ends"
    },
    {
      "id": "m11-mp4",
      "left_hi": "चूड़ी से बने वृत्त का केंद्र खोजना",
      "left_en": "Find centre of a bangle circle",
      "right_hi": "दो असमांतर जीवाओं के लंब समद्विभाजक",
      "right_en": "Perpendicular bisectors of 2 chords"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000021-0011-4000-8000-000000000004', 'bseb-10-math', 'bseb-10-math-ch11', 'स्पर्श रेखा रचना चित्र नामांकन', 'PRACTICE', 'DIAGRAM_LABEL', 'FOUNDATION', 'BSEB 2024',
    'बाह्य बिंदु $P$ से स्पर्श रेखा रचना के चित्र में चिह्नित भागों (1), (2) और (3) को पहचानें:',
    'Identify labeled parts (1), (2), and (3) in the tangent-pair construction diagram:',
    NULL, NULL,
    'ऊर्ध्वाधर डॉटेड रेखा लंब समद्विभाजक है, मध्यबिंदु M है और डॉटेड वृत्त सहायक वृत्त है।', 'Vertical dashed line is perpendicular bisector, midpoint is M, dashed circle is auxiliary circle.',
    '(1) OP का मध्यबिंदु M, (2) लंब समद्विभाजक, (3) सहायक वृत्त (व्यास OP पर)।', '(1) Midpoint M of OP, (2) Perpendicular bisector, (3) Auxiliary circle on diameter OP.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "DIAGRAM_LABEL",
  "instruction_hi": "रचना के मुख्य अवयव (1), (2) और (3) चुनें",
  "instruction_en": "Select exact names for construction components (1), (2), and (3)",
  "diagram": {
    "type": "SVG_DIAGRAM",
    "title_hi": "स्पर्श रेखा युग्म रचना के मुख्य भाग",
    "title_en": "Key Parts of Tangent-Pair Construction",
    "caption_hi": "केंद्र O वाले वृत्त पर बाह्य बिंदु P से स्पर्श रेखाएँ खींचने की प्रक्रिया।",
    "caption_en": "Process of drawing tangents from P to circle with centre O.",
    "viewBox": "0 0 580 260",
    "elements": [
      {
        "kind": "circle",
        "cx": 180,
        "cy": 130,
        "r": 72,
        "fill": "#EFF6FF",
        "stroke": "#1E3A8A",
        "strokeWidth": 3
      },
      {
        "kind": "path",
        "d": "M 180 130 A 150 150 0 1 0 480 130 A 150 150 0 1 0 180 130",
        "fill": "none",
        "stroke": "#7C3AED",
        "strokeWidth": 2,
        "dashed": true
      },
      {
        "kind": "line",
        "x1": 180,
        "y1": 130,
        "x2": 480,
        "y2": 130,
        "stroke": "#334155",
        "strokeWidth": 2.2
      },
      {
        "kind": "line",
        "x1": 330,
        "y1": 25,
        "x2": 330,
        "y2": 235,
        "stroke": "#059669",
        "strokeWidth": 2,
        "dashed": true
      },
      {
        "kind": "line",
        "x1": 480,
        "y1": 130,
        "x2": 197,
        "y2": 60,
        "stroke": "#D97706",
        "strokeWidth": 3
      },
      {
        "kind": "line",
        "x1": 480,
        "y1": 130,
        "x2": 197,
        "y2": 200,
        "stroke": "#D97706",
        "strokeWidth": 3
      },
      {
        "kind": "circle",
        "cx": 180,
        "cy": 130,
        "r": 4.5,
        "fill": "#1E3A8A"
      },
      {
        "kind": "circle",
        "cx": 480,
        "cy": 130,
        "r": 4.5,
        "fill": "#DC2626"
      },
      {
        "kind": "label",
        "x": 165,
        "y": 135,
        "text_hi": "O",
        "text_en": "O",
        "fill": "#1E3A8A",
        "fontSize": 14,
        "anchor": "end",
        "bold": true
      },
      {
        "kind": "label",
        "x": 495,
        "y": 135,
        "text_hi": "P",
        "text_en": "P",
        "fill": "#DC2626",
        "fontSize": 14,
        "anchor": "start",
        "bold": true
      }
    ]
  },
  "hotspots": [
    {
      "id": "m11-h1",
      "x": 330,
      "y": 130,
      "label_code": "1",
      "answer_hi": "OP का मध्यबिंदु (M)",
      "answer_en": "Midpoint (M) of OP",
      "options_hi": [
        "OP का मध्यबिंदु (M)",
        "लंब समद्विभाजक",
        "सहायक वृत्त"
      ],
      "options_en": [
        "Midpoint (M) of OP",
        "Perpendicular Bisector",
        "Auxiliary Circle"
      ]
    },
    {
      "id": "m11-h2",
      "x": 330,
      "y": 50,
      "label_code": "2",
      "answer_hi": "लंब समद्विभाजक",
      "answer_en": "Perpendicular Bisector",
      "options_hi": [
        "OP का मध्यबिंदु (M)",
        "लंब समद्विभाजक",
        "सहायक वृत्त"
      ],
      "options_en": [
        "Midpoint (M) of OP",
        "Perpendicular Bisector",
        "Auxiliary Circle"
      ]
    },
    {
      "id": "m11-h3",
      "x": 435,
      "y": 42,
      "label_code": "3",
      "answer_hi": "सहायक वृत्त",
      "answer_en": "Auxiliary Circle",
      "options_hi": [
        "OP का मध्यबिंदु (M)",
        "लंब समद्विभाजक",
        "सहायक वृत्त"
      ],
      "options_en": [
        "Midpoint (M) of OP",
        "Perpendicular Bisector",
        "Auxiliary Circle"
      ]
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000021-0011-4000-8000-000000000005', 'bseb-10-math', 'bseb-10-math-ch11', 'अर्धवृत्त समकोण औचित्य वाक्य', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB 2023',
    'स्पर्श रेखा रचना के औचित्य का मुख्य वाक्य सही क्रम में बनाएँ:',
    'Assemble the geometric justification sentence for tangent construction:',
    NULL, NULL,
    '"अर्धवृत्त में" से प्रारंभ करके "होती है" पर समाप्त करें।', 'Begin with "अर्धवृत्त में" and end with "होती है".',
    'सटीक वाक्य: "अर्धवृत्त में बना कोण समकोण होता है इसलिए PQ स्पर्श रेखा होती है"।', 'Exact sentence: "अर्धवृत्त में बना कोण समकोण होता है इसलिए PQ स्पर्श रेखा होती है".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "स्पर्श रेखा रचना के औचित्य का कथन सजाएँ",
  "prompt_en": "Arrange the tangent construction justification statement",
  "grammar_formula": "प्रमेय (अर्धवृत्त में बना कोण समकोण होता है) + परिणाम (इसलिए PQ स्पर्श रेखा होती है)",
  "tokens": [
    "अर्धवृत्त",
    "में",
    "बना",
    "कोण",
    "समकोण",
    "होता",
    "है",
    "इसलिए",
    "PQ",
    "स्पर्श",
    "रेखा",
    "होती",
    "है"
  ],
  "distractors": [
    "अधिककोण",
    "जीवा"
  ],
  "correct_sentence": "अर्धवृत्त में बना कोण समकोण होता है इसलिए PQ स्पर्श रेखा होती है",
  "pronunciation_hi": "अर्ध-वृ-त्त में ब-ना को-ण सम-कोण हो-ता है इस-लि-ए पी-क्यू स्पर्-श रे-खा हो-ती है"
}$json$::jsonb,
    true
  ),
  (
    '10000021-0011-4000-8000-000000000006', 'bseb-10-math', 'bseb-10-math-ch11', 'समरूप रचना निर्णय लैब', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2025',
    'परीक्षा में $\triangle ABC$ के समरूप $\frac{7}{5}$ स्केल गुणक वाला त्रिभुज बनाना है। किस छात्र का चरण-क्रम 100% सही है?',
    'You must construct a triangle similar to $\triangle ABC$ with scale factor $\frac{7}{5}$. Which student’s construction sequence is 100% right?',
    NULL, NULL,
    'चाप हमेशा max(7, 5) = 7 होंगे और हर (5) वाला बिंदु B5 शीर्ष C से जुड़ेगा।', 'Mark max(7, 5) = 7 arcs and join denominator B5 to C.',
    '7 बराबर चाप काटकर हर B5 को C से मिलाएँ, फिर B7 से B5C के समांतर रेखा खींचें जो बढ़ी हुई BC को काटे।', 'Mark 7 equal arcs, join denominator B5 to C, and draw parallel through B7 meeting extended BC.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "BSEB रचना जाँच: स्केल गुणक 7/5 की सटीक विधि",
  "scene_title_en": "BSEB Construction Audit: Scale Factor 7/5",
  "prompt_hi": "कौन-सा चरण-क्रम पूरे 5/5 अंक दिलाएगा?",
  "prompt_en": "Which construction sequence earns full 5/5 marks?",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "किरण BX पर 5 + 7 = 12 चाप काटकर B12 को C से मिलाना।",
      "label_en": "Mark 5 + 7 = 12 arcs on BX and join B12 to C."
    },
    {
      "id": "c2",
      "icon": "PenTool",
      "label_hi": "किरण BX पर 7 चाप काटकर B7 को C से मिलाना और B5 से समांतर रेखा खींचना।",
      "label_en": "Mark 7 arcs, join B7 to C, and draw parallel from B5."
    },
    {
      "id": "c3",
      "icon": "Sigma",
      "label_hi": "किरण BX पर 7 चाप काटकर हर B5 को C से मिलाना और अंश B7 से B5C के समांतर रेखा खींचना।",
      "label_en": "Mark 7 equal arcs, join denominator B5 to C, and draw parallel from B7 to meet extended BC."
    },
    {
      "id": "c4",
      "icon": "List",
      "label_hi": "किरण BX पर केवल 5 चाप काटकर B5 को C से मिला देना।",
      "label_en": "Mark only 5 arcs on BX and join B5 to C."
    }
  ],
  "correct_choice_id": "c3"
}$json$::jsonb,
    true
  ),
  (
    '10000021-0011-4000-8000-000000000007', 'bseb-10-math', 'bseb-10-math-ch11', 'रेखाखंड विभाजन चाप संख्या', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'एक रेखाखंड $AB$ को $5 : 7$ के अनुपात में विभाजित करने के लिए न्यूनकोण किरण $AX$ पर न्यूनतम कितने समान दूरी के बिंदु अंकित किए जाएँगे?',
    'To divide line segment $AB$ in the ratio $5 : 7$, what is the minimum number of equidistant points marked on acute ray $AX$?',
    $json$[{"key":"A","text_hi":"$7$","text_en":"$7$"},{"key":"B","text_hi":"$12$","text_en":"$12$"},{"key":"C","text_hi":"$5$","text_en":"$5$"},{"key":"D","text_hi":"$35$","text_en":"$35$"}]$json$::jsonb, 'B',
    'अनुपात के दोनों पदों का योग $m + n$ निकालें।', 'Add the ratio parts $m + n$.',
    'न्यूनतम बराबर बिंदु $= m + n = 5 + 7 = 12$।', 'Minimum equidistant points $= 5 + 7 = 12$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000021-0011-4000-8000-000000000008', 'bseb-10-math', 'bseb-10-math-ch11', '60° स्पर्श रेखा हेतु केंद्र कोण', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2025',
    'किसी वृत्त पर $60^\circ$ के कोण पर झुकी दो स्पर्श रेखाएँ खींचने के लिए, उन दो त्रिज्याओं के बीच केंद्र पर कितना कोण बनाना होगा?',
    'To draw two tangents to a circle inclined at $60^\circ$, what angle must be constructed between the two radii at the centre?',
    $json$[{"key":"A","text_hi":"$120^\\circ$","text_en":"$120^\\circ$"},{"key":"B","text_hi":"$60^\\circ$","text_en":"$60^\\circ$"},{"key":"C","text_hi":"$90^\\circ$","text_en":"$90^\\circ$"},{"key":"D","text_hi":"$150^\\circ$","text_en":"$150^\\circ$"}]$json$::jsonb, 'A',
    'केंद्र कोण $= 180^\circ - \theta$ लगाएँ।', 'Use central angle $= 180^\circ - \theta$.',
    '$\angle AOB = 180^\circ - 60^\circ = 120^\circ$।', '$\angle AOB = 180^\circ - 60^\circ = 120^\circ$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000021-0011-4000-8000-000000000009', 'bseb-10-math', 'bseb-10-math-ch11', 'समरूप त्रिभुज चाप संख्या (3/7)', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2023',
    'एक त्रिभुज $ABC$ के समरूप $\frac{3}{7}$ स्केल गुणक का त्रिभुज बनाने के लिए किरण $BX$ पर न्यूनतम कितने बराबर बिंदु अंकित करेंगे?',
    'To construct a triangle similar to $\triangle ABC$ with scale factor $\frac{3}{7}$, how many equidistant points are marked on ray $BX$?',
    $json$[{"key":"A","text_hi":"$3$","text_en":"$3$"},{"key":"B","text_hi":"$10$","text_en":"$10$"},{"key":"C","text_hi":"$7$","text_en":"$7$"},{"key":"D","text_hi":"$4$","text_en":"$4$"}]$json$::jsonb, 'C',
    'समरूप त्रिभुज में $\max(p, q)$ चाप लेते हैं, न कि $p + q$।', 'Similar triangle construction uses $\max(p, q)$, not $p + q$.',
    '$\max(3, 7) = 7$ बराबर बिंदु अंकित किए जाते हैं।', '$\max(3, 7) = 7$ equidistant points are marked.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000021-0011-4000-8000-000000000010', 'bseb-10-math', 'bseb-10-math-ch11', 'स्केल गुणक 8/5 में C से जुड़ने वाला बिंदु', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2022',
    '$\triangle ABC$ के समरूप $\frac{8}{5}$ स्केल गुणक का त्रिभुज बनाने हेतु किरण $BX$ के किस बिंदु को शीर्ष $C$ से मिलाया जाएगा?',
    'To construct a similar triangle of scale factor $\frac{8}{5}$ to $\triangle ABC$, which point on ray $BX$ is joined to vertex $C$?',
    $json$[{"key":"A","text_hi":"$B_8$","text_en":"$B_8$"},{"key":"B","text_hi":"$B_3$","text_en":"$B_3$"},{"key":"C","text_hi":"$B_{13}$","text_en":"$B_{13}$"},{"key":"D","text_hi":"$B_5$","text_en":"$B_5$"}]$json$::jsonb, 'D',
    'हमेशा हर (Denominator) वाले बिंदु को $C$ से मिलाया जाता है।', 'Always join the denominator point to $C$.',
    '$\frac{8}{5}$ में हर $5$ है, इसलिए $B_5$ को $C$ से मिलाया जाता है और $B_8$ से समांतर रेखा खींची जाती है।', 'In $\frac{8}{5}$, denominator is $5$, so $B_5$ is joined to $C$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000021-0011-4000-8000-000000000011', 'bseb-10-math', 'bseb-10-math-ch11', 'बाह्य बिंदु से स्पर्श रेखा लंबाई', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    '$6\text{ cm}$ त्रिज्या वाले वृत्त के केंद्र से $10\text{ cm}$ दूर स्थित बिंदु से रचित प्रत्येक स्पर्श रेखा की लंबाई होगी:',
    'Each tangent constructed to a $6\text{ cm}$ circle from a point $10\text{ cm}$ from the centre has length:',
    $json$[{"key":"A","text_hi":"$8\\text{ cm}$","text_en":"$8\\text{ cm}$"},{"key":"B","text_hi":"$4\\text{ cm}$","text_en":"$4\\text{ cm}$"},{"key":"C","text_hi":"$16\\text{ cm}$","text_en":"$16\\text{ cm}$"},{"key":"D","text_hi":"$6\\text{ cm}$","text_en":"$6\\text{ cm}$"}]$json$::jsonb, 'A',
    '$\sqrt{10^2 - 6^2}$ की गणना करें।', 'Evaluate $\sqrt{10^2 - 6^2}$.',
    '$\sqrt{100 - 36} = \sqrt{64} = 8\text{ cm}$।', '$\sqrt{100 - 36} = \sqrt{64} = 8\text{ cm}$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000021-0011-4000-8000-000000000012', 'bseb-10-math', 'bseb-10-math-ch11', 'अज्ञात केंद्र खोजने की विधि', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2021',
    'चूड़ी की सहायता से खींचे गए वृत्त का केंद्र ज्ञात करने के लिए किन्हीं दो असमांतर जीवाओं का क्या खींचा जाता है?',
    'To locate the centre of a circle traced using a bangle, what is drawn for any two non-parallel chords?',
    $json$[{"key":"A","text_hi":"कोण समद्विभाजक","text_en":"Angle bisectors"},{"key":"B","text_hi":"लंब समद्विभाजक","text_en":"Perpendicular bisectors"},{"key":"C","text_hi":"समांतर रेखाएँ","text_en":"Parallel lines"},{"key":"D","text_hi":"स्पर्श रेखाएँ","text_en":"Tangents"}]$json$::jsonb, 'B',
    'जीवा का लंब समद्विभाजक हमेशा वृत्त के केंद्र से होकर गुजरता है।', 'The perpendicular bisector of any chord always passes through the centre.',
    'दो असमांतर जीवाओं के लंब समद्विभाजकों का कटान बिंदु ही वृत्त का केंद्र होता है।', 'Perpendicular bisectors of two non-parallel chords intersect at the circle’s centre.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000021-0011-4000-8000-000000000013', 'bseb-10-math', 'bseb-10-math-ch11', 'रेखाखंड विभाजन का ज्यामितीय आधार', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2023',
    'रेखाखंड $AB$ को $m : n$ अनुपात में बाँटने की रचना का औचित्य किस ज्यामितीय प्रमेय पर आधारित है?',
    'Which geometric theorem justifies the construction for dividing a line segment in ratio $m : n$?',
    $json$[{"key":"A","text_hi":"पाइथागोरस प्रमेय","text_en":"Pythagoras Theorem"},{"key":"B","text_hi":"मध्यबिंदु प्रमेय","text_en":"Midpoint Theorem"},{"key":"C","text_hi":"आधारभूत आनुपातिकता प्रमेय (थेल्स प्रमेय)","text_en":"Basic Proportionality Theorem (Thales Theorem)"},{"key":"D","text_hi":"कोसाइन नियम","text_en":"Cosine Rule"}]$json$::jsonb, 'C',
    'त्रिभुज की एक भुजा के समांतर खींची रेखा अन्य दो भुजाओं को समान अनुपात में बाँटती है।', 'A line parallel to one side of a triangle divides the other two sides proportionally.',
    'चूँकि $A_m C \parallel A_{m+n}B$, अतः थेल्स प्रमेय (BPT) से $\frac{AC}{CB} = \frac{m}{n}$ सिद्ध होता है।', 'Since $A_m C \parallel A_{m+n}B$, Thales’ BPT proves $\frac{AC}{CB} = \frac{m}{n}$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000021-0011-4000-8000-000000000014', 'bseb-10-math', 'bseb-10-math-ch11', 'बाह्य बिंदु दूरी और त्रिज्या शर्त', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2025',
    '$r$ त्रिज्या के वृत्त पर बिंदु $P$ से दो स्पर्श रेखाएँ खींचना तभी संभव है जब केंद्र $O$ से दूरी $OP$ हो:',
    'Constructing a pair of tangents from point $P$ to a circle of radius $r$ is possible only when distance $OP$ satisfies:',
    $json$[{"key":"A","text_hi":"$OP < r$","text_en":"$OP < r$"},{"key":"B","text_hi":"$OP = r$","text_en":"$OP = r$"},{"key":"C","text_hi":"$OP = 0$","text_en":"$OP = 0$"},{"key":"D","text_hi":"$OP > r$","text_en":"$OP > r$"}]$json$::jsonb, 'D',
    'बिंदु $P$ वृत्त के बाहर स्थित होना चाहिए।', 'Point $P$ must lie strictly outside the circle.',
    'बाह्य बिंदु के लिए केंद्र से दूरी त्रिज्या से बड़ी ($OP > r$) होनी चाहिए।', 'For an external point, $OP$ must strictly exceed radius $r$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000021-0011-4000-8000-000000000015', 'bseb-10-math', 'bseb-10-math-ch11', 'Exam Pool: 45° स्पर्श रेखा केंद्र कोण', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2024',
    'यदि किसी वृत्त पर दो स्पर्श रेखाएँ $45^\circ$ के कोण पर झुकी हुई बनानी हों, तो केंद्र पर दोनों त्रिज्याओं के बीच कोण होगा:',
    'To construct two tangents inclined at $45^\circ$, the central angle between the two radii must be:',
    $json$[{"key":"A","text_hi":"$135^\\circ$","text_en":"$135^\\circ$"},{"key":"B","text_hi":"$45^\\circ$","text_en":"$45^\\circ$"},{"key":"C","text_hi":"$90^\\circ$","text_en":"$90^\\circ$"},{"key":"D","text_hi":"$125^\\circ$","text_en":"$125^\\circ$"}]$json$::jsonb, 'A',
    '$180^\circ - 45^\circ$ घटाएँ।', 'Compute $180^\circ - 45^\circ$.',
    'केंद्र कोण $= 180^\circ - 45^\circ = 135^\circ$।', 'Central angle $= 180^\circ - 45^\circ = 135^\circ$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000021-0011-4000-8000-000000000016', 'bseb-10-math', 'bseb-10-math-ch11', 'Exam Pool: 3/4 स्केल गुणक स्थिति', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2023',
    'यदि किसी समरूप त्रिभुज की रचना में स्केल गुणक $\frac{3}{4}$ है, तो नया त्रिभुज मूल त्रिभुज के सापेक्ष कहाँ बनेगा?',
    'When constructing a similar triangle with scale factor $\frac{3}{4}$, where does the new triangle lie relative to the original?',
    $json$[{"key":"A","text_hi":"मूल त्रिभुज के बाहर (बड़ा)","text_en":"Outside the original (larger)"},{"key":"B","text_hi":"मूल त्रिभुज के अंदर (छोटा)","text_en":"Inside the original (smaller)"},{"key":"C","text_hi":"ठीक बराबर आकार का","text_en":"Identical size"},{"key":"D","text_hi":"निर्धारित नहीं किया जा सकता","text_en":"Cannot be determined"}]$json$::jsonb, 'B',
    '$\frac{3}{4} < 1$ है।', 'Note that $\frac{3}{4} < 1$.',
    'स्केल गुणक $< 1$ होने पर नया समरूप त्रिभुज मूल त्रिभुज के अंदर (छोटा) बनता है।', 'Since $\frac{3}{4} < 1$, the constructed triangle is smaller and lies inside.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000021-0011-4000-8000-000000000017', 'bseb-10-math', 'bseb-10-math-ch11', 'Exam Pool: संकेंद्रित वृत्त स्पर्श लंबाई', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2022',
    '$4\text{ cm}$ और $6\text{ cm}$ त्रिज्या के दो संकेंद्रित वृत्तों में बड़े वृत्त के किसी बिंदु से छोटे वृत्त पर खींची स्पर्श रेखा की सटीक लंबाई है:',
    'In two concentric circles of radii $4\text{ cm}$ and $6\text{ cm}$, the exact length of a tangent from a point on the outer circle to the inner circle is:',
    $json$[{"key":"A","text_hi":"$2\\text{ cm}$","text_en":"$2\\text{ cm}$"},{"key":"B","text_hi":"$5\\text{ cm}$","text_en":"$5\\text{ cm}$"},{"key":"C","text_hi":"$2\\sqrt{5}\\text{ cm}$","text_en":"$2\\sqrt{5}\\text{ cm}$"},{"key":"D","text_hi":"$\\sqrt{52}\\text{ cm}$","text_en":"$\\sqrt{52}\\text{ cm}$"}]$json$::jsonb, 'C',
    '$\sqrt{6^2 - 4^2} = \sqrt{36 - 16} = \sqrt{20}$ को सरल करें।', 'Simplify $\sqrt{6^2 - 4^2} = \sqrt{20}$.',
    '$PQ = \sqrt{36 - 16} = \sqrt{20} = 2\sqrt{5}\text{ cm}$ (लगभग $4.47\text{ cm}$)।', '$PQ = \sqrt{20} = 2\sqrt{5}\text{ cm}$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000021-0011-4000-8000-000000000018', 'bseb-10-math', 'bseb-10-math-ch11', 'Exam Pool: सहायक वृत्त की त्रिज्या', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2025',
    '$3\text{ cm}$ त्रिज्या के वृत्त के केंद्र से $7\text{ cm}$ दूर स्थित बिंदु $P$ से स्पर्श रेखाएँ खींचते समय, मध्यबिंदु $M$ से खींचे जाने वाले सहायक वृत्त की त्रिज्या कितनी होगी?',
    'While constructing tangents to a $3\text{ cm}$ circle from point $P$ at $OP = 7\text{ cm}$, what is the radius of the auxiliary circle centred at midpoint $M$?',
    $json$[{"key":"A","text_hi":"$3\\text{ cm}$","text_en":"$3\\text{ cm}$"},{"key":"B","text_hi":"$7\\text{ cm}$","text_en":"$7\\text{ cm}$"},{"key":"C","text_hi":"$4\\text{ cm}$","text_en":"$4\\text{ cm}$"},{"key":"D","text_hi":"$3.5\\text{ cm}$","text_en":"$3.5\\text{ cm}$"}]$json$::jsonb, 'D',
    'सहायक वृत्त का व्यास $OP = 7\text{ cm}$ होता है।', 'The auxiliary circle has diameter $OP = 7\text{ cm}$.',
    'सहायक वृत्त की त्रिज्या $= \frac{OP}{2} = \frac{7}{2} = 3.5\text{ cm}$।', 'Auxiliary circle radius $= \frac{7}{2} = 3.5\text{ cm}$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000021-0011-4000-8000-000000000019', 'bseb-10-math', 'bseb-10-math-ch11', 'लघु उत्तरीय (2 अंक): रेखाखंड विभाजन चरण व सत्यापन', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2024',
    '$7.6\text{ cm}$ लंबा एक रेखाखंड $AB$ खींचिए और इसे $5 : 8$ के अनुपात में विभाजित करने के मुख्य चरण तथा दोनों भागों के लगभग माप लिखिए।',
    'Write the key construction steps to divide a $7.6\text{ cm}$ line segment $AB$ in the ratio $5 : 8$, and state the approximate lengths of the two parts.',
    NULL, NULL,
    'किरण $AX$ पर $5 + 8 = 13$ चाप, $A_{13}B$ के समांतर $A_5 C$, और अनुपात गणना लिखें।', 'Mark $13$ arcs on ray $AX$, draw $A_5 C \parallel A_{13}B$, and compute both segment lengths.',
    NULL, NULL,
    '1. **रचना के मुख्य चरण:** (i) $AB = 7.6\text{ cm}$ खींचें तथा $A$ से न्यूनकोण बनाती किरण $AX$ खींचें। (ii) $AX$ पर $5 + 8 = 13$ बराबर दूरी के बिंदु $A_1, A_2, \dots, A_{13}$ अंकित करें। (iii) $A_{13}$ को $B$ से मिलाएँ और बिंदु $A_5$ से $A_{13}B$ के समांतर रेखा $A_5 C$ खींचें जो $AB$ को $C$ पर काटे।
2. **दोनों भागों की माप (सत्यापन):**
$$AC = \frac{5}{13} \times 7.6 \approx 2.92\text{ cm}, \qquad CB = \frac{8}{13} \times 7.6 \approx 4.68\text{ cm}$$', '1. **Key Steps:** (i) Draw $AB = 7.6\text{ cm}$ and acute ray $AX$. (ii) Mark $5 + 8 = 13$ equidistant points $A_1, \dots, A_{13}$ on $AX$. (iii) Join $A_{13}B$ and draw $A_5 C \parallel A_{13}B$ meeting $AB$ at $C$.
2. **Lengths:** $AC = \frac{5}{13} \times 7.6 \approx 2.92\text{ cm}$ and $CB = \frac{8}{13} \times 7.6 \approx 4.68\text{ cm}$.',
    $json$[{"cue_hi":"5 + 8 = 13 चाप; A5C ∥ A13B","cue_en":"13 equal arcs; A5C ∥ A13B"},{"cue_hi":"AC ≈ 2.9 cm, CB ≈ 4.7 cm (योग 7.6 cm)","cue_en":"AC ≈ 2.9 cm, CB ≈ 4.7 cm"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"13 बराबर चाप और A5C ∥ A13B खींचने के सटीक चरण लिखना","criterion_en":"Stating 13 equal arcs and parallel line A5C ∥ A13B"},{"step_no":2,"marks":1,"criterion_hi":"दोनों भागों AC ≈ 2.9 cm व CB ≈ 4.7 cm की शुद्ध गणना","criterion_en":"Accurate verification of AC ≈ 2.92 cm and CB ≈ 4.68 cm"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000021-0011-4000-8000-000000000020', 'bseb-10-math', 'bseb-10-math-ch11', 'दीर्घ उत्तरीय (5 अंक): स्पर्श रेखा युग्म रचना व औचित्य (Ex 11.2 Q1)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2025',
    '$6\text{ cm}$ त्रिज्या का एक वृत्त खींचिए। केंद्र से $10\text{ cm}$ दूर स्थित एक बिंदु से वृत्त पर स्पर्श रेखा युग्म की रचना कीजिए, रचना के चरण लिखिए और उनकी लंबाइयाँ परिकलन से सत्यापित कीजिए।',
    'Draw a circle of radius $6\text{ cm}$. From a point $10\text{ cm}$ away from its centre, construct the pair of tangents to the circle, write the steps of construction, and verify their lengths by calculation.',
    NULL, NULL,
    'वृत्त ($6\text{ cm}$), दूरी $OP = 10\text{ cm}$, लंब समद्विभाजक $M$, सहायक वृत्त, स्पर्श रेखाएँ $PQ, PR$ और पाइथागोरस सत्यापन ($8\text{ cm}$) लिखें।', 'Include base circle ($6\text{ cm}$), $OP = 10\text{ cm}$, perpendicular bisector $M$, auxiliary circle, tangents $PQ, PR$, and Pythagoras verification ($8\text{ cm}$).',
    NULL, NULL,
    '1. **मूल आकृति:** परकार से केंद्र $O$ और त्रिज्या $r = 6\text{ cm}$ का एक वृत्त खींचा। पटरी से केंद्र $O$ से $10\text{ cm}$ दूर बाह्य बिंदु $P$ अंकित कर रेखाखंड $OP = 10\text{ cm}$ मिलाया।
2. **लंब समद्विभाजक एवं मध्यबिंदु:** $OP$ के आधे से अधिक त्रिज्या लेकर $O$ तथा $P$ से ऊपर-नीचे चाप काटकर $OP$ का लंब समद्विभाजक खींचा, जिसने $OP$ को मध्यबिंदु $M$ पर काटा ($OM = MP = 5\text{ cm}$)।
3. **सहायक वृत्त एवं स्पर्श रेखाएँ:** $M$ को केंद्र और $MO$ त्रिज्या मानकर एक सहायक (डॉटेड) वृत्त खींचा, जिसने दिए गए वृत्त को बिंदुओं $Q$ और $R$ पर प्रतिच्छेद किया। $PQ$ और $PR$ को मिलाया — यही दो अभीष्ट स्पर्श रेखाएँ हैं।
4. **औचित्य एवं परिकलन सत्यापन:** $OQ$ को मिलाने पर $\angle OQP$ अर्धवृत्त का कोण है, अतः $\angle OQP = 90^\circ$ (इसलिए $PQ$ स्पर्श रेखा है)। समकोण $\triangle OQP$ में पाइथागोरस प्रमेय से:
$$PQ = \sqrt{OP^2 - OQ^2} = \sqrt{10^2 - 6^2} = \sqrt{100 - 36} = \sqrt{64} = 8\text{ cm}$$
प्रमेय 10.2 से $PR = PQ = 8\text{ cm}$ (जो पटरी से मापने पर भी ठीक $8\text{ cm}$ आता है)।', '1. **Base Circle:** Draw a circle of centre $O$ and radius $r = 6\text{ cm}$. Mark external point $P$ at $OP = 10\text{ cm}$ and join $OP$.
2. **Perpendicular Bisector:** Construct the perpendicular bisector of $OP$ using compass arcs from $O$ and $P$ to locate midpoint $M$ ($OM = MP = 5\text{ cm}$).
3. **Auxiliary Circle & Tangents:** With centre $M$ and radius $MO$, draw a dashed auxiliary circle intersecting the given circle at $Q$ and $R$. Join $PQ$ and $PR$ — the required pair of tangents.
4. **Justification & Verification:** Joining $OQ$, $\angle OQP = 90^\circ$ (angle in a semicircle), proving $PQ$ is a tangent. In right $\triangle OQP$:
$$PQ = PR = \sqrt{10^2 - 6^2} = \sqrt{64} = 8\text{ cm}$$',
    $json$[{"cue_hi":"वृत्त r = 6 cm और OP = 10 cm","cue_en":"Circle r = 6 cm and OP = 10 cm"},{"cue_hi":"OP का लंब समद्विभाजक ⇒ मध्यबिंदु M (5 cm)","cue_en":"Bisect OP at midpoint M (5 cm)"},{"cue_hi":"केंद्र M, त्रिज्या MO का सहायक वृत्त ⇒ कटान Q, R","cue_en":"Auxiliary circle (M, MO) cuts at Q, R"},{"cue_hi":"अर्धवृत्त कोण 90° + सत्यापन PQ = PR = 8 cm","cue_en":"Semicircle 90° + verification PQ = PR = 8 cm"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"r = 6 cm का शुद्ध वृत्त व OP = 10 cm खींचना","criterion_en":"Accurate circle of r = 6 cm and segment OP = 10 cm"},{"step_no":2,"marks":1.5,"criterion_hi":"OP का लंब समद्विभाजक खींचकर मध्यबिंदु M व सहायक वृत्त बनाना","criterion_en":"Constructing perpendicular bisector, midpoint M, and auxiliary circle"},{"step_no":3,"marks":1.5,"criterion_hi":"स्पर्श रेखाएँ PQ, PR खींचना व क्रमबद्ध रचना के चरण लिखना","criterion_en":"Drawing tangents PQ, PR and writing sequential construction steps"},{"step_no":4,"marks":1,"criterion_hi":"अर्धवृत्त 90° औचित्य व पाइथागोरस द्वारा PQ = PR = 8 cm सत्यापित करना","criterion_en":"Justification via semicircle 90° and verifying PQ = PR = 8 cm"}]$json$::jsonb,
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
-- CHAPTER 12: BSEB-10-MATH-CH12 — Areas Related to Circles
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-math-ch12',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: वृत्तों से संबंधित क्षेत्रफल",
  "title_en": "30-Second Mindmap: Areas Related to Circles",
  "read_time_seconds": 30,
  "central_node": {
    "id": "m12-root",
    "label_hi": "वृत्तों के क्षेत्रफल (Areas of Circles)",
    "label_en": "Areas Related to Circles",
    "subtitle_hi": "परिधि, चाप, त्रिज्यखंड (Pizza Slice) व वृत्तखंड!",
    "subtitle_en": "Circumference, Arc, Sector (Pizza Slice) & Segment!"
  },
  "branches": [
    {
      "id": "m12-b1",
      "label_hi": "1. वृत्त, अर्धवृत्त व वलय",
      "label_en": "1. Circle, Semicircle & Ring",
      "color": "#1E3A8A",
      "formula_latex": "C = 2\\pi r, \\quad A = \\pi r^2, \\quad P_{\\text{semi}} = (\\pi + 2)r",
      "children": [
        {
          "id": "m12-b1a",
          "label_hi": "वलय (Ring) क्षेत्रफल = π(R² − r²) = π(R + r)(R − r)",
          "label_en": "Ring area = π(R² − r²) = π(R + r)(R − r)"
        },
        {
          "id": "m12-b1b",
          "label_hi": "चक्करों की संख्या = कुल दूरी / (2πr)",
          "label_en": "Wheel revolutions = Total distance / (2πr)"
        }
      ]
    },
    {
      "id": "m12-b2",
      "label_hi": "2. चाप व त्रिज्यखंड (Sector)",
      "label_en": "2. Arc Length & Sector Area",
      "color": "#047857",
      "formula_latex": "l = \\frac{\\theta}{360^\\circ}\\cdot 2\\pi r, \\quad A_{\\text{sec}} = \\frac{\\theta}{360^\\circ}\\pi r^2 = \\frac{1}{2}lr",
      "children": [
        {
          "id": "m12-b2a",
          "label_hi": "चतुर्थांश (Quadrant, θ = 90°) = ¼ πr²",
          "label_en": "Quadrant (θ = 90°) = ¼ πr²"
        },
        {
          "id": "m12-b2b",
          "label_hi": "घड़ी की मिनट सुई: 1 मिनट = 6° | 5 मिनट = 30°",
          "label_en": "Clock minute hand: 1 min = 6° | 5 min = 30°"
        }
      ]
    },
    {
      "id": "m12-b3",
      "label_hi": "3. वृत्तखंड (Segment)",
      "label_en": "3. Minor & Major Segment",
      "color": "#B45309",
      "formula_latex": "A_{\\text{seg}} = \\frac{\\theta}{360^\\circ}\\pi r^2 - \\frac{1}{2}r^2\\sin\\theta",
      "children": [
        {
          "id": "m12-b3a",
          "label_hi": "लघु वृत्तखंड = त्रिज्यखंड − △OAB का क्षेत्रफल",
          "label_en": "Minor segment = Sector − Area of △OAB"
        },
        {
          "id": "m12-b3b",
          "label_hi": "दीर्घ वृत्तखंड = वृत्त का क्षेत्रफल − लघु वृत्तखंड",
          "label_en": "Major segment = Circle area − Minor segment"
        }
      ]
    },
    {
      "id": "m12-b4",
      "label_hi": "4. छायांकित भाग व अनुपात ट्रिक",
      "label_en": "4. Shaded Regions & Ratio Trick",
      "color": "#7C3AED",
      "formula_latex": "\\frac{A_1}{A_2} = \\left(\\frac{r_1}{r_2}\\right)^2 = \\left(\\frac{C_1}{C_2}\\right)^2",
      "children": [
        {
          "id": "m12-b4a",
          "label_hi": "त्रिज्या अनुपात a : b ⇒ परिधि a : b, क्षेत्रफल a² : b²",
          "label_en": "Radius ratio a : b ⇒ C is a : b, Area is a² : b²"
        },
        {
          "id": "m12-b4b",
          "label_hi": "छायांकित भाग = बाहरी आकृति − अंदर की खाली आकृति",
          "label_en": "Shaded area = Outer shape − Unshaded inner shapes"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "math12-sec1-circle-ring",
    "order": 1,
    "heading_hi": "1. परिधि, अर्धवृत्त, वलय और साइकिल के पहिए के चक्कर",
    "heading_en": "1. Circumference, Semicircle, Circular Ring & Bicycle Wheel Revolutions",
    "analogy_hi": "बिहार के खेतों की मेड़ पर जब आपकी **साइकिल का पहिया** एक पूरा चक्कर घूमता है, तो वह ठीक अपनी **परिधि ($2\\pi r$)** के बराबर आगे बढ़ता है! और सोचिए एक **गोल रोटी** को बीच से आधा काट दें — उसके आधे टुकड़े (अर्धवृत्त) के किनारे पर हाथ फेरने में आधा गोल किनारा ($\\pi r$) **और सीधा व्यास ($2r$)** दोनों आते हैं! इसीलिए अर्धवृत्त की परिमिति केवल $\\pi r$ नहीं, बल्कि **$\\pi r + 2r = (\\pi + 2)r$** होती है — यह BSEB OMR का सबसे प्रसिद्ध जाल है!",
    "analogy_en": "Each full turn of your **bicycle wheel** advances you by one exact **circumference ($2\\pi r$)**. Now slice a round roti in half: tracing around the semicircle covers the curved half-rim ($\\pi r$) **PLUS the straight cut diameter ($2r$)**! That is why semicircle perimeter is **$\\pi r + 2r = (\\pi + 2)r$** — the #1 BSEB OMR trap!",
    "visual_diagram": {
      "type": "FORMULA_CARD",
      "title_hi": "वृत्त, अर्धवृत्त, चतुर्थांश व वलय के अनिवार्य सूत्र",
      "title_en": "Essential Formulas: Circle, Semicircle, Quadrant & Ring",
      "formulas": [
        {
          "latex": "C = 2\\pi r = \\pi d, \\qquad A = \\pi r^2",
          "meaning_hi": "वृत्त की परिधि (C) एवं क्षेत्रफल (A); जहाँ π = 22/7 या 3.14",
          "meaning_en": "Circumference (C) and Area (A) of a circle (π = 22/7 or 3.14)",
          "example_hi": "r = 7 cm ⇒ C = 44 cm, A = 154 cm² (सुपर शॉर्टकट!)",
          "example_en": "r = 7 cm ⇒ C = 44 cm, A = 154 cm² (Golden pair!)"
        },
        {
          "latex": "P_{\\text{semi}} = \\pi r + 2r = r(\\pi + 2) = \\frac{36}{7}r",
          "meaning_hi": "अर्धवृत्त की परिमिति (चाप + व्यास दोनों शामिल!)",
          "meaning_en": "Perimeter of a semicircle (curved arc + straight diameter)",
          "example_hi": "r = 7 cm ⇒ P = 22 + 14 = 36 cm",
          "example_en": "r = 7 cm ⇒ P = 22 + 14 = 36 cm"
        },
        {
          "latex": "A_{\\text{ring}} = \\pi(R^2 - r^2) = \\pi(R + r)(R - r)",
          "meaning_hi": "दो संकेंद्रित वृत्तों के बीच वलय (Ring / रास्ता) का क्षेत्रफल",
          "meaning_en": "Area of circular ring (annulus) between radii R and r",
          "example_hi": "R = 10, r = 7 ⇒ (22/7)(17)(3) = 160.29 cm²",
          "example_en": "R = 10, r = 7 ⇒ (22/7)(17)(3) ≈ 160.29 cm²"
        },
        {
          "latex": "N = \\frac{\\text{Total Distance}}{2\\pi r}",
          "meaning_hi": "पहिए द्वारा लगाए गए पूर्ण चक्करों की संख्या (मात्रक समान रखें!)",
          "meaning_en": "Number of complete wheel revolutions (keep units identical!)",
          "example_hi": "परिधि 2 m और दूरी 100 m ⇒ 50 चक्कर",
          "example_en": "Circumference 2 m, distance 100 m ⇒ 50 turns"
        }
      ]
    },
    "concept_md_hi": "### 7 का जादुई चार्ट (OMR में 2 सेकंड में उत्तर!)\nक्योंकि $\\pi = \\frac{22}{7}$, इसलिए जब भी $r$ संख्या $7$ का गुणज हो:\n- $r = 7\\text{ cm} \\implies C = 44\\text{ cm}, \\; A = 154\\text{ cm}^2$\n- $r = 14\\text{ cm} \\implies C = 88\\text{ cm}, \\; A = 616\\text{ cm}^2$\n- $r = 3.5\\text{ cm} \\implies C = 22\\text{ cm}, \\; A = 38.5\\text{ cm}^2$\n\n### दो वृत्तों का संयोजन (Ex 12.1 Q1 व Q2 — हर वर्ष आता है!)\n- यदि नए वृत्त की **परिधि** दो वृत्तों ($r_1, r_2$) की परिधियों के योग के बराबर हो:\n$$2\\pi R = 2\\pi r_1 + 2\\pi r_2 \\implies R = r_1 + r_2$$\n- यदि नए वृत्त का **क्षेत्रफल** दो वृत्तों ($r_1, r_2$) के क्षेत्रफलों के योग के बराबर हो:\n$$\\pi R^2 = \\pi r_1^2 + \\pi r_2^2 \\implies R = \\sqrt{r_1^2 + r_2^2}$$\n(जैसे $r_1 = 8\\text{ cm}, r_2 = 6\\text{ cm} \\implies R = \\sqrt{64 + 36} = 10\\text{ cm}$!)",
    "concept_md_en": "### The Magic Table of 7 (2-Second OMR Speed!)\n- $r = 7\\text{ cm} \\implies C = 44\\text{ cm}, \\; A = 154\\text{ cm}^2$\n- $r = 14\\text{ cm} \\implies C = 88\\text{ cm}, \\; A = 616\\text{ cm}^2$\n\n### Combining Two Circles (NCERT Ex 12.1 Q1 & Q2)\n- Sum of circumferences $\\implies R = r_1 + r_2$.\n- Sum of areas $\\implies R = \\sqrt{r_1^2 + r_2^2}$ (e.g., $8\\text{ cm}$ and $6\\text{ cm}$ give $R = 10\\text{ cm}$!).",
    "exam_tip_hi": "OMR सुपर प्रश्न: \"यदि वृत्त की परिधि और क्षेत्रफल संख्यात्मक रूप से बराबर हों, तो त्रिज्या क्या होगी?\" $2\\pi r = \\pi r^2 \\implies r = 2$ मात्रक (व्यास $= 4$ मात्रक)!",
    "exam_tip_en": "Classic OMR favorite: If perimeter and area of a circle are numerically equal, $2\\pi r = \\pi r^2 \\implies r = 2$ units (diameter $= 4$ units)!",
    "glossary_terms": [
      {
        "term_hi": "वलय",
        "term_en": "Circular Ring (Annulus)",
        "pronunciation_hi": "व-लय",
        "definition_hi": "दो संकेंद्रित वृत्तों की परिधियों के बीच घिरा हुआ छल्ले जैसा क्षेत्रफल $\\pi(R^2 - r^2)$।",
        "definition_en": "Ring-shaped region bounded between two concentric circles of area $\\pi(R^2 - r^2)$."
      },
      {
        "term_hi": "चतुर्थांश",
        "term_en": "Quadrant of a Circle",
        "pronunciation_hi": "च-तुर्-थां-श",
        "definition_hi": "वृत्त का ठीक एक-चौथाई भाग ($\\theta = 90^\\circ$) जिसका क्षेत्रफल $\\frac{1}{4}\\pi r^2$ होता है।",
        "definition_en": "One-fourth of a circle ($\\theta = 90^\\circ$) with area $\\frac{1}{4}\\pi r^2$."
      }
    ],
    "quick_check": {
      "q_hi": "यदि दो वृत्तों की त्रिज्याओं का अनुपात $3 : 4$ है, तो उनके क्षेत्रफलों का अनुपात क्या होगा?",
      "q_en": "If the radii of two circles are in ratio $3 : 4$, what is the ratio of their areas?",
      "answer_hi": "क्षेत्रफलों का अनुपात $= 3^2 : 4^2 = 9 : 16$।",
      "answer_en": "Ratio of areas $= 3^2 : 4^2 = 9 : 16$."
    }
  },
  {
    "id": "math12-sec2-sector-segment",
    "order": 2,
    "heading_hi": "2. चाप, त्रिज्यखंड (Sector) और वृत्तखंड (Segment) का अंतर चित्र से समझें",
    "heading_en": "2. Visually Master Arc, Sector & Segment of a Circle",
    "analogy_hi": "एक गोल **केक या पिज़्ज़ा** की कल्पना कीजिए! जब आप केंद्र से दो सीधे कट लगाकर तिकोना टुकड़ा निकालते हैं, तो वह **त्रिज्यखंड (Sector)** है (दो त्रिज्याओं + एक चाप से घिरा)। लेकिन यदि आप एक ही सीधी चाकू (जीवा) से किनारे की थोड़ी-सी कतरन काट लें, तो वह **वृत्तखंड (Segment)** है! इसलिए **लघु वृत्तखंड = त्रिज्यखंड − त्रिभुज ($\\triangle OAB$)**!",
    "analogy_en": "Picture a round **cake or pizza**: a triangular slice cut from the centre bounded by two radii and an arc is a **Sector**. Slicing off just a crust edge with one straight chord cut gives a **Segment**! Hence **Minor Segment = Sector − Triangle $\\triangle OAB$**!",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "वृत्त का त्रिज्यखंड (Sector OAPB), जीवा AB एवं लघु वृत्तखंड (Segment)",
      "title_en": "Sector OAPB, Chord AB & Minor Segment of a Circle",
      "caption_hi": "छायांकित नीला भाग लघु वृत्तखंड है (= त्रिज्यखंड OAPB − त्रिभुज △OAB)। बाहरी वक्र APB चाप की लंबाई l है।",
      "caption_en": "The shaded lower region is the Minor Segment (= Sector OAPB − △OAB). The outer curve APB is arc length l.",
      "viewBox": "0 0 600 280",
      "elements": [
        {
          "kind": "circle",
          "cx": 290,
          "cy": 135,
          "r": 105,
          "fill": "#F8FAFC",
          "stroke": "#1E3A8A",
          "strokeWidth": 3
        },
        {
          "kind": "path",
          "d": "M 290 135 L 216 209 A 105 105 0 0 0 364 209 Z",
          "fill": "#FEF3C7",
          "stroke": "#D97706",
          "strokeWidth": 2.5
        },
        {
          "kind": "path",
          "d": "M 216 209 A 105 105 0 0 0 364 209 Z",
          "fill": "#BFDBFE",
          "stroke": "#1E3A8A",
          "strokeWidth": 2.5
        },
        {
          "kind": "line",
          "x1": 216,
          "y1": 209,
          "x2": 364,
          "y2": 209,
          "stroke": "#DC2626",
          "strokeWidth": 3
        },
        {
          "kind": "circle",
          "cx": 290,
          "cy": 135,
          "r": 5,
          "fill": "#1E3A8A"
        },
        {
          "kind": "label",
          "x": 290,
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
          "x": 290,
          "y": 165,
          "text_hi": "θ",
          "text_en": "θ",
          "fill": "#D97706",
          "fontSize": 15,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 235,
          "y": 170,
          "text_hi": "r",
          "text_en": "r",
          "fill": "#D97706",
          "fontSize": 14,
          "anchor": "end",
          "bold": true
        },
        {
          "kind": "label",
          "x": 200,
          "y": 216,
          "text_hi": "A",
          "text_en": "A",
          "fill": "#DC2626",
          "fontSize": 14,
          "anchor": "end",
          "bold": true
        },
        {
          "kind": "label",
          "x": 380,
          "y": 216,
          "text_hi": "B",
          "text_en": "B",
          "fill": "#DC2626",
          "fontSize": 14,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "label",
          "x": 290,
          "y": 229,
          "text_hi": "लघु वृत्तखंड",
          "text_en": "Minor Segment",
          "fill": "#1E3A8A",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 290,
          "y": 262,
          "text_hi": "चाप APB (लंबाई l)",
          "text_en": "Minor Arc APB (length l)",
          "fill": "#059669",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 470,
          "y": 90,
          "text_hi": "दीर्घ त्रिज्यखंड (360° − θ)",
          "text_en": "Major Sector (360° − θ)",
          "fill": "#475569",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        }
      ]
    },
    "concept_md_hi": "### चाप, त्रिज्यखंड और वृत्तखंड के सभी मानक सूत्र\n1. **चाप की लंबाई ($l$):**\n$$l = \\frac{\\theta}{360^\\circ} \\times 2\\pi r$$\n2. **त्रिज्यखंड का क्षेत्रफल ($A_{\\text{sector}}$):**\n$$A_{\\text{sector}} = \\frac{\\theta}{360^\\circ} \\times \\pi r^2 = \\frac{1}{2} \\times l \\times r$$\n3. **दीर्घ त्रिज्यखंड का क्षेत्रफल:**\n$$A_{\\text{major}} = \\pi r^2 - A_{\\text{minor}} = \\frac{360^\\circ - \\theta}{360^\\circ} \\times \\pi r^2$$\n4. **लघु वृत्तखंड का क्षेत्रफल (सार्वभौमिक सूत्र):**\n$$A_{\\text{segment}} = \\frac{\\theta}{360^\\circ}\\pi r^2 - \\frac{1}{2}r^2\\sin\\theta$$\n- जब $\\theta = 90^\\circ$: $\\triangle OAB = \\frac{1}{2}r^2$ ($\\sin 90^\\circ = 1$)\n- जब $\\theta = 60^\\circ$: $\\triangle OAB = \\frac{\\sqrt{3}}{4}r^2$ (समबाहु त्रिभुज!)\n- जब $\\theta = 120^\\circ$: $\\triangle OAB = \\frac{\\sqrt{3}}{4}r^2$ (क्योंकि $\\sin 120^\\circ = \\frac{\\sqrt{3}}{2}$!)",
    "concept_md_en": "### Complete Formulas for Arc, Sector & Segment\n1. **Arc Length:** $l = \\frac{\\theta}{360^\\circ} \\times 2\\pi r$\n2. **Sector Area:** $A_{\\text{sector}} = \\frac{\\theta}{360^\\circ}\\pi r^2 = \\frac{1}{2}lr$\n3. **Major Sector Area:** $\\frac{360^\\circ - \\theta}{360^\\circ}\\pi r^2$\n4. **Minor Segment Area (Universal Formula):**\n$$A_{\\text{segment}} = \\frac{\\theta}{360^\\circ}\\pi r^2 - \\frac{1}{2}r^2\\sin\\theta$$\n- For $\\theta = 90^\\circ$: triangle area $= \\frac{1}{2}r^2$.\n- For $\\theta = 60^\\circ$ or $120^\\circ$: triangle area $= \\frac{\\sqrt{3}}{4}r^2$!",
    "exam_tip_hi": "टॉपर रहस्य: $\\sin 60^\\circ = \\sin 120^\\circ = \\frac{\\sqrt{3}}{2}$, इसलिए $60^\\circ$ और $120^\\circ$ **दोनों** में $\\triangle OAB$ का क्षेत्रफल एक समान **$\\frac{\\sqrt{3}}{4}r^2$** होता है!",
    "exam_tip_en": "Topper shortcut: Because $\\sin 60^\\circ = \\sin 120^\\circ = \\frac{\\sqrt{3}}{2}$, the triangle area is **$\\frac{\\sqrt{3}}{4}r^2$** for BOTH $60^\\circ$ and $120^\\circ$!",
    "glossary_terms": [
      {
        "term_hi": "त्रिज्यखंड",
        "term_en": "Sector of a Circle",
        "pronunciation_hi": "त्रिज्-य-खं-ड",
        "definition_hi": "दो त्रिज्याओं और उनके बीच के चाप से घिरा वृत्तीय क्षेत्र।",
        "definition_en": "Circular region enclosed by two radii and the intercepted arc."
      },
      {
        "term_hi": "वृत्तखंड",
        "term_en": "Segment of a Circle",
        "pronunciation_hi": "वृ-त्त-खं-ड",
        "definition_hi": "एक जीवा और उसके संगत चाप के बीच घिरा वृत्तीय क्षेत्र।",
        "definition_en": "Region enclosed between a chord and its corresponding arc."
      }
    ],
    "quick_check": {
      "q_hi": "एक वृत्त के त्रिज्यखंड के चाप की लंबाई $l = 10\\text{ cm}$ और त्रिज्या $r = 6\\text{ cm}$ है। त्रिज्यखंड का क्षेत्रफल क्या होगा?",
      "q_en": "A sector has arc length $l = 10\\text{ cm}$ and radius $r = 6\\text{ cm}$. Find its area.",
      "answer_hi": "$A = \\frac{1}{2}lr = \\frac{1}{2} \\times 10 \\times 6 = 30\\text{ cm}^2$।",
      "answer_en": "$A = \\frac{1}{2}lr = \\frac{1}{2} \\times 10 \\times 6 = 30\\text{ cm}^2$."
    }
  },
  {
    "id": "math12-sec3-clock-horse",
    "order": 3,
    "heading_hi": "3. घड़ी की सुई, रस्सी से बँधा घोड़ा और वाइपर के वास्तविक प्रश्न",
    "heading_en": "3. Real-Life Sector Problems: Clock Hand, Grazing Horse & Car Wiper",
    "analogy_hi": "घर की दीवार पर लगी **घड़ी** को देखिए! मिनट की सुई 60 मिनट में पूरा $360^\\circ$ घूमती है, यानी **हर 1 मिनट में ठीक $6^\\circ$** घूमती है (तो 5 मिनट में $30^\\circ$ और 15 मिनट में $90^\\circ$)! इसी तरह वर्गाकार खेत के कोने पर खूँटे से बँधा घोड़ा केवल $90^\\circ$ का **चतुर्थांश** ही चर सकता है!",
    "analogy_en": "Look at your classroom wall clock! The minute hand sweeps $360^\\circ$ in $60$ minutes — that is exactly **$6^\\circ$ per minute** (so $30^\\circ$ in 5 minutes)! Similarly, a horse tethered at the corner of a square field can graze only a **$90^\\circ$ quadrant**!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "दैनिक जीवन के 4 प्रमुख त्रिज्यखंड मॉडल (BSEB 2M व 5M)",
      "title_en": "4 Real-Life Sector Models Asked in BSEB Exams",
      "headers_hi": [
        "व्यावहारिक मॉडल",
        "केंद्रीय कोण θ कैसे निकालें?",
        "प्रमुख NCERT उदाहरण व उत्तर"
      ],
      "headers_en": [
        "Real-Life Model",
        "How to Get Angle θ?",
        "Key NCERT Example & Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "1. घड़ी की मिनट सुई",
            "θ = (मिनट की संख्या) × 6°",
            "r = 14 cm, 5 मिनट (30°) ⇒ A = 154/3 = 51.33 cm²"
          ],
          "cells_en": [
            "1. Clock Minute Hand",
            "θ = (number of minutes) × 6°",
            "r = 14 cm, 5 min (30°) ⇒ A = 154/3 cm²"
          ]
        },
        {
          "cells_hi": [
            "2. वर्गाकार खेत के कोने पर घोड़ा",
            "वर्ग का कोना = 90° (चतुर्थांश)",
            "रस्सी 5 m ⇒ 19.625 m²; 10 m पर वृद्धि = 58.875 m²"
          ],
          "cells_en": [
            "2. Horse at Square Corner",
            "Corner angle = 90° (quadrant)",
            "Rope 5 m ⇒ 19.625 m²; increase to 10 m = 58.875 m²"
          ]
        },
        {
          "cells_hi": [
            "3. छतरी की 8 बराबर तानें (Ribs)",
            "θ = 360° / 8 = 45°",
            "r = 45 cm ⇒ क्षेत्रफल = (1/8)π(45)² = 22275/28 cm²"
          ],
          "cells_en": [
            "3. Umbrella with 8 Ribs",
            "θ = 360° / 8 = 45°",
            "r = 45 cm ⇒ Area = 22275/28 cm²"
          ]
        },
        {
          "cells_hi": [
            "4. कार के 2 वाइपर ब्लेड",
            "कुल क्षेत्रफल = 2 × (θ/360°)πr²",
            "r = 25 cm, θ = 115° ⇒ 2 वाइपर = 158125/126 cm²"
          ],
          "cells_en": [
            "4. Two Car Wiper Blades",
            "Total = 2 × (θ/360°)πr²",
            "r = 25 cm, θ = 115° ⇒ Total = 158125/126 cm²"
          ]
        }
      ]
    },
    "concept_md_hi": "### हल किया गया बोर्ड प्रश्न (Ex 12.2 Q3 — घड़ी की मिनट सुई)\n**प्रश्न:** एक घड़ी की मिनट की सुई जिसकी लंबाई $14\\text{ cm}$ है। इस सुई द्वारा $5$ मिनट में रचित क्षेत्रफल ज्ञात कीजिए।\n\n**हल:**\n1. त्रिज्या $r = 14\\text{ cm}$।\n2. $60$ मिनट में कोण $= 360^\\circ \\implies 1$ मिनट में $= 6^\\circ \\implies 5$ मिनट में कोण:\n$$\\theta = 5 \\times 6^\\circ = 30^\\circ$$\n3. रचित त्रिज्यखंड का क्षेत्रफल:\n$$A = \\frac{30^\\circ}{360^\\circ} \\times \\frac{22}{7} \\times 14 \\times 14 = \\frac{1}{12} \\times 22 \\times 2 \\times 14 = \\frac{154}{3}\\text{ cm}^2 \\approx 51.33\\text{ cm}^2$$",
    "concept_md_en": "### Worked Board Problem (Ex 12.2 Q3 — Clock Minute Hand)\n- Radius $r = 14\\text{ cm}$; angle in $5$ minutes $= 5 \\times 6^\\circ = 30^\\circ$.\n- Area swept:\n$$A = \\frac{30}{360} \\times \\frac{22}{7} \\times 14 \\times 14 = \\frac{154}{3}\\text{ cm}^2 \\approx 51.33\\text{ cm}^2$$",
    "exam_tip_hi": "घड़ी के सवाल में घंटे की सुई पूछे तो **1 घंटा = $30^\\circ$** ($0.5^\\circ$/मिनट), और मिनट की सुई पूछे तो **1 मिनट = $6^\\circ$**!",
    "exam_tip_en": "Minute hand sweeps **$6^\\circ$/min**; hour hand sweeps **$30^\\circ$/hour** ($0.5^\\circ$/min)!",
    "glossary_terms": [
      {
        "term_hi": "केंद्रीय कोण",
        "term_en": "Central Angle",
        "pronunciation_hi": "कें-द्री-य को-ण",
        "definition_hi": "वृत्त के केंद्र पर किसी चाप या दो त्रिज्याओं द्वारा अंतरित कोण $\\theta$।",
        "definition_en": "Angle $\\theta$ subtended at the centre of a circle by an arc or two radii."
      },
      {
        "term_hi": "दीर्घ वृत्तखंड",
        "term_en": "Major Segment",
        "pronunciation_hi": "दीर्-घ वृ-त्त-खं-ड",
        "definition_hi": "जीवा द्वारा बने दो वृत्तखंडों में बड़ा भाग ($= \\pi r^2 - A_{\\text{minor segment}}$)।",
        "definition_en": "The larger region formed by a chord ($= \\pi r^2 - A_{\\text{minor segment}}$)."
      }
    ],
    "quick_check": {
      "q_hi": "घड़ी की मिनट की सुई $10$ मिनट में केंद्र पर कितने डिग्री का कोण बनाती है?",
      "q_en": "How many degrees does a clock’s minute hand sweep in $10$ minutes?",
      "answer_hi": "$10 \\times 6^\\circ = 60^\\circ$।",
      "answer_en": "$10 \\times 6^\\circ = 60^\\circ$."
    }
  },
  {
    "id": "math12-sec4-shaded-regions",
    "order": 4,
    "heading_hi": "4. छायांकित भागों का क्षेत्रफल — तोड़कर जोड़ने की स्मार्ट रणनीति",
    "heading_en": "4. Area of Shaded Regions — Smart Decompose & Subtract Strategy",
    "analogy_hi": "जब आप कागज़ से रंगोली या झालर काटते हैं, तो बचा हुआ रंगीन कागज़ कैसे निकलता है? **पूरे चौकोर कागज़ का क्षेत्रफल − काटे गए गोल टुकड़ों का क्षेत्रफल!** अध्याय 12.3 के हर छायांकित प्रश्न में यही नियम है: पहचानें कि बाहर कौन-सी आकृति है (वर्ग, आयत, अर्धवृत्त, समबाहु त्रिभुज) और अंदर कौन-सी आकृतियाँ घटानी हैं!",
    "analogy_en": "Like cutting paper decorations, shaded area is simply **Outer Shape Area − Cutout Areas**! Identify the outer figure (square, triangle, semicircle) and subtract or combine exact circles/quadrants cleanly.",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "छायांकित भाग का क्षेत्रफल निकालने के 4 अचूक चरण",
      "title_en": "4-Step Strategy for Shaded Region Problems",
      "direction": "TB",
      "steps": [
        {
          "id": "m12s1",
          "label_hi": "चरण 1: मूल ज्यामितीय आकृतियों में तोड़ें",
          "label_en": "Step 1: Break Figure into Basic Shapes",
          "detail_hi": "वर्ग (a²), समकोण त्रिभुज (½bh), समबाहु त्रिभुज (√3/4 a²), चतुर्थांश (¼πr²) पहचानें।",
          "detail_en": "Identify squares, triangles, semicircles, and quadrants.",
          "accent": "indigo"
        },
        {
          "id": "m12s2",
          "label_hi": "चरण 2: छिपी हुई त्रिज्या (r) या व्यास निकालें",
          "label_en": "Step 2: Find Hidden Radius (r) or Diameter",
          "detail_hi": "उदाहरण: 14 cm वर्ग के अंदर 4 वृत्त ⇒ प्रत्येक का व्यास = 7 cm ⇒ r = 3.5 cm; अर्धवृत्त में व्यास = कर्ण!",
          "detail_en": "E.g. 4 circles in a 14 cm square ⇒ r = 3.5 cm; semicircle on right triangle ⇒ diameter = hypotenuse!",
          "accent": "amber"
        },
        {
          "id": "m12s3",
          "label_hi": "चरण 3: कॉमन फैक्टर निकालकर गणना आसान बनाएँ",
          "label_en": "Step 3: Factor Out Common Terms Before Multiplying",
          "detail_hi": "4 चतुर्थांश = 1 पूरा वृत्त (πr²) — अलग-अलग चार बार गुणा करने की गलती न करें!",
          "detail_en": "4 equal quadrants = 1 full circle (πr²) — combine before plugging in π!",
          "accent": "emerald"
        },
        {
          "id": "m12s4",
          "label_hi": "चरण 4: अंत में π = 22/7 (या 3.14) रखकर cm² / m² लिखें",
          "label_en": "Step 4: Substitute π at the End & Write Units (cm²/m²)",
          "detail_hi": "प्रश्न में जो π मान दिया हो वही प्रयोग करें।",
          "detail_en": "Use the exact π value specified in the problem.",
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
    "concept_md_hi": "### प्रसिद्ध हल किया गया उदाहरण (Ex 12.3 Q3 — $14\\text{ cm}$ वर्ग में 2 अर्धवृत्त)\n**प्रश्न:** भुजा $14\\text{ cm}$ वाले वर्ग $ABCD$ के भीतर दो अर्धवृत्त $APD$ और $BPC$ बने हैं। शेष छायांकित भाग का क्षेत्रफल ज्ञात करें।\n\n**हल (सिर्फ 3 पंक्तियों में!):**\n- वर्ग का क्षेत्रफल $= 14 \\times 14 = 196\\text{ cm}^2$।\n- प्रत्येक अर्धवृत्त का व्यास $= 14\\text{ cm} \\implies r = 7\\text{ cm}$।\n- दोनों अर्धवृत्तों का कुल क्षेत्रफल $= 2 \\times \\frac{1}{2}\\pi r^2 = \\pi r^2 = \\frac{22}{7} \\times 7 \\times 7 = 154\\text{ cm}^2$।\n- अतः छायांकित भाग का क्षेत्रफल:\n$$A_{\\text{shaded}} = 196 - 154 = 42\\text{ cm}^2$$",
    "concept_md_en": "### Classic Example (Ex 12.3 Q3 — Two Semicircles Inside a $14\\text{ cm}$ Square)\n- Square area $= 14^2 = 196\\text{ cm}^2$.\n- Two semicircles of diameter $14\\text{ cm}$ ($r = 7\\text{ cm}$) form $1$ complete circle: $\\pi r^2 = \\frac{22}{7} \\times 49 = 154\\text{ cm}^2$.\n- Shaded area $= 196 - 154 = 42\\text{ cm}^2$.",
    "exam_tip_hi": "शॉर्टकट याद रखें: $14\\text{ cm}$ वर्ग में से 1 पूरा वृत्त (या 2 अर्धवृत्त, या 4 चतुर्थांश) घटाने पर हमेशा **$196 - 154 = 42\\text{ cm}^2$** बचता है!",
    "exam_tip_en": "Golden shortcut: Subtracting $1$ full circle (or $2$ semicircles, or $4$ quadrants) of $r = 7\\text{ cm}$ from a $14\\text{ cm}$ square ALWAYS leaves **$42\\text{ cm}^2$**!",
    "glossary_terms": [
      {
        "term_hi": "छायांकित क्षेत्र",
        "term_en": "Shaded Region",
        "pronunciation_hi": "छा-यां-कित क्षे-त्र",
        "definition_hi": "दो या अधिक ज्यामितीय आकृतियों के संयोजन या अंतर से प्राप्त अभीष्ट क्षेत्रफल।",
        "definition_en": "Target region formed by combining or subtracting elementary geometric figures."
      },
      {
        "term_hi": "अंतर्गत वर्ग",
        "term_en": "Inscribed Square",
        "pronunciation_hi": "अं-तर्-गत वर्-ग",
        "definition_hi": "वृत्त के भीतर बना वह वर्ग जिसका विकर्ण वृत्त के व्यास ($d = a\\sqrt{2}$) के बराबर होता है।",
        "definition_en": "A square inside a circle whose diagonal equals the circle’s diameter ($d = a\\sqrt{2}$)."
      }
    ],
    "quick_check": {
      "q_hi": "यदि $14\\text{ cm}$ भुजा वाले वर्ग के चारों कोनों पर $7\\text{ cm}$ त्रिज्या के चार चतुर्थांश काट लिए जाएँ, तो शेष क्षेत्रफल कितना बचेगा?",
      "q_en": "If four quadrants of radius $7\\text{ cm}$ are cut from the corners of a $14\\text{ cm}$ square, what area remains?",
      "answer_hi": "4 चतुर्थांश = 1 वृत्त ($154\\text{ cm}^2$); शेष $= 196 - 154 = 42\\text{ cm}^2$।",
      "answer_en": "4 quadrants = 1 circle ($154\\text{ cm}^2$); remaining $= 196 - 154 = 42\\text{ cm}^2$."
    }
  },
  {
    "id": "math12-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (NCERT/SCERT बिहार) प्रश्नावली 12.1, 12.2 व 12.3 के संपूर्ण हल",
    "heading_en": "5. Complete NCERT/SCERT Bihar Exercises 12.1, 12.2 & 12.3 Worked Solutions",
    "analogy_hi": "तीनों प्रश्नावलियों के सर्वाधिक पूछे जाने वाले संख्यात्मक प्रश्नों के सूत्र और सटीक उत्तर एक ही तालिका में तैयार हैं।",
    "analogy_en": "Here is your complete worked answer reference spanning Exercises 12.1, 12.2, and 12.3.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "NCERT प्रश्नावली 12.1–12.3 — प्रमुख अभ्यास हल तालिका",
      "title_en": "NCERT Exercises 12.1–12.3 — Key Worked Solutions",
      "headers_hi": [
        "प्र. सं.",
        "प्रश्न सारांश",
        "मुख्य गणना",
        "सटीक अंतिम उत्तर"
      ],
      "headers_en": [
        "Q. No.",
        "Problem Summary",
        "Key Step",
        "Exact Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "Ex 12.1 Q1",
            "r1 = 19 cm, r2 = 9 cm; परिधियों के योग वाला वृत्त",
            "R = 19 + 9",
            "28 cm"
          ],
          "cells_en": [
            "Ex 12.1 Q1",
            "r1 = 19 cm, r2 = 9 cm; sum of circumferences",
            "R = 19 + 9",
            "28 cm"
          ]
        },
        {
          "cells_hi": [
            "Ex 12.1 Q2",
            "r1 = 8 cm, r2 = 6 cm; क्षेत्रफलों के योग वाला वृत्त",
            "R = √(8² + 6²) = √100",
            "10 cm"
          ],
          "cells_en": [
            "Ex 12.1 Q2",
            "r1 = 8 cm, r2 = 6 cm; sum of areas",
            "R = √(64 + 36)",
            "10 cm"
          ]
        },
        {
          "cells_hi": [
            "Ex 12.1 Q4",
            "पहिया व्यास 80 cm, चाल 66 km/h, 10 मिनट में चक्कर",
            "दूरी = 1100000 cm; C = 1760/7 cm",
            "4375 चक्कर"
          ],
          "cells_en": [
            "Ex 12.1 Q4",
            "Wheel d = 80 cm, speed 66 km/h, 10 min turns",
            "Dist = 1100000 cm; C = 1760/7 cm",
            "4375 revolutions"
          ]
        },
        {
          "cells_hi": [
            "Ex 12.2 Q1",
            "r = 6 cm, θ = 60° त्रिज्यखंड का क्षेत्रफल",
            "(60/360) × (22/7) × 36",
            "132/7 cm² (≈ 18.86 cm²)"
          ],
          "cells_en": [
            "Ex 12.2 Q1",
            "Sector area for r = 6 cm, θ = 60°",
            "(1/6) × (22/7) × 36",
            "132/7 cm²"
          ]
        },
        {
          "cells_hi": [
            "Ex 12.2 Q2",
            "परिधि 22 cm वाले वृत्त के चतुर्थांश का क्षेत्रफल",
            "2πr = 22 ⇒ r = 7/2; A = ¼π(7/2)²",
            "77/8 cm² (9.625 cm²)"
          ],
          "cells_en": [
            "Ex 12.2 Q2",
            "Quadrant area when circumference = 22 cm",
            "r = 7/2 cm; ¼πr²",
            "77/8 cm² (9.625 cm²)"
          ]
        },
        {
          "cells_hi": [
            "Ex 12.2 Q4",
            "r = 10 cm, θ = 90° (π = 3.14): लघु वृत्तखंड व दीर्घ त्रिज्यखंड",
            "लघु = 78.5 − 50; दीर्घ = (3/4)(314)",
            "28.5 cm² तथा 235.5 cm²"
          ],
          "cells_en": [
            "Ex 12.2 Q4",
            "r = 10 cm, θ = 90° (π = 3.14): minor seg & major sec",
            "78.5 − 50; (3/4)(314)",
            "28.5 cm² and 235.5 cm²"
          ]
        },
        {
          "cells_hi": [
            "Ex 12.2 Q5",
            "r = 21 cm, θ = 60°: चाप, त्रिज्यखंड व वृत्तखंड",
            "l = 22; A = 231; △ = 441√3/4",
            "22 cm, 231 cm², (231 − 441√3/4) cm²"
          ],
          "cells_en": [
            "Ex 12.2 Q5",
            "r = 21 cm, θ = 60°: arc, sector & segment",
            "l = 22; A = 231; △ = 441√3/4",
            "22 cm, 231 cm², (231 − 441√3/4) cm²"
          ]
        },
        {
          "cells_hi": [
            "Ex 12.3 Q2",
            "R = 14 cm, r = 7 cm, θ = 40° छायांकित वलय खंड",
            "(40/360) × (22/7) × (196 − 49)",
            "154/3 cm² (51.33 cm²)"
          ],
          "cells_en": [
            "Ex 12.3 Q2",
            "Annular sector R = 14, r = 7, θ = 40°",
            "(1/9) × (22/7) × 147",
            "154/3 cm²"
          ]
        }
      ]
    },
    "concept_md_hi": "### संपूर्ण हल: NCERT Ex 12.2 Q2 (चतुर्थांश का क्षेत्रफल — BSEB 2-अंकीय सुपरहिट)\n**प्रश्न:** एक वृत्त के चतुर्थांश (Quadrant) का क्षेत्रफल ज्ञात कीजिए, जिसकी परिधि $22\\text{ cm}$ है।\n\n**हल:**\n1. दिया है: परिधि $2\\pi r = 22\\text{ cm}$।\n$$2 \\times \\frac{22}{7} \\times r = 22 \\implies r = \\frac{7}{2}\\text{ cm}$$\n2. चतुर्थांश का क्षेत्रफल ($\\theta = 90^\\circ$):\n$$A = \\frac{1}{4}\\pi r^2 = \\frac{1}{4} \\times \\frac{22}{7} \\times \\frac{7}{2} \\times \\frac{7}{2} = \\frac{77}{8}\\text{ cm}^2 = 9.625\\text{ cm}^2$$",
    "concept_md_en": "### Complete Solution: NCERT Ex 12.2 Q2 (Quadrant Area)\n- Given $2\\pi r = 22 \\implies r = \\frac{7}{2}\\text{ cm}$.\n- Quadrant area $= \\frac{1}{4} \\times \\frac{22}{7} \\times \\frac{7}{2} \\times \\frac{7}{2} = \\frac{77}{8}\\text{ cm}^2 = 9.625\\text{ cm}^2$.",
    "exam_tip_hi": "Ex 12.1 Q4 (कार के पहिए के चक्कर) में $66\\text{ km/h}$ को cm/min में बदलें: $66 \\times 100000 / 60 = 110000\\text{ cm/min}$, फिर 10 मिनट की दूरी $= 11,00,000\\text{ cm}$!",
    "exam_tip_en": "In Ex 12.1 Q4, convert $66\\text{ km/h}$ cleanly into $110000\\text{ cm/min}$, so 10-minute distance $= 1100000\\text{ cm}$ giving exact $4375$ revolutions!",
    "glossary_terms": [
      {
        "term_hi": "वलय खंड",
        "term_en": "Annular Sector",
        "pronunciation_hi": "व-लय खं-ड",
        "definition_hi": "दो संकेंद्रित वृत्तों के समान केंद्रीय कोण $\\theta$ के बीच का क्षेत्रफल $\\frac{\\theta}{360^\\circ}\\pi(R^2 - r^2)$।",
        "definition_en": "Region between two concentric arcs of central angle $\\theta$: $\\frac{\\theta}{360^\\circ}\\pi(R^2 - r^2)$."
      },
      {
        "term_hi": "दीर्घ चाप",
        "term_en": "Major Arc",
        "pronunciation_hi": "दीर्-घ चा-प",
        "definition_hi": "अर्धवृत्त से बड़ा चाप जिसकी लंबाई $\\frac{360^\\circ - \\theta}{360^\\circ} \\times 2\\pi r$ होती है।",
        "definition_en": "Arc longer than a semicircle with length $\\frac{360^\\circ - \\theta}{360^\\circ} \\times 2\\pi r$."
      }
    ],
    "quick_check": {
      "q_hi": "यदि किसी वृत्त की परिधि $44\\text{ cm}$ है, तो उसके चतुर्थांश का क्षेत्रफल कितना होगा?",
      "q_en": "If a circle’s circumference is $44\\text{ cm}$, what is the area of its quadrant?",
      "answer_hi": "$r = 7\\text{ cm} \\implies$ चतुर्थांश $= \\frac{154}{4} = 38.5\\text{ cm}^2$।",
      "answer_en": "$r = 7\\text{ cm} \\implies$ Quadrant area $= \\frac{154}{4} = 38.5\\text{ cm}^2$."
    }
  },
  {
    "id": "math12-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड विगत वर्षों के प्रश्न (BSEB PYQ 2018–2025 मास्टर बैंक)",
    "heading_en": "6. Bihar Board Previous Years Questions (BSEB PYQ 2018–2025 Master Bank)",
    "analogy_hi": "अध्याय 12 बिहार बोर्ड के वस्तुनिष्ठ (OMR) खंड का खजाना है — हर वर्ष **4 से 5 OMR प्रश्न** और **1 से 2 लघु उत्तरीय प्रश्न** सीधे यहीं से पूछे जाते हैं!",
    "analogy_en": "Chapter 12 is an OMR goldmine in BSEB — expect **4–5 direct OMR MCQs** and **1–2 Short Answers** every year!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB मैट्रिक परीक्षा (2018–2025) — अध्याय 12 PYQ मास्टर बैंक",
      "title_en": "BSEB Class 10 Board Exam (2018–2025) — Chapter 12 PYQ Archive",
      "headers_hi": [
        "वर्ष व प्रकार",
        "बोर्ड में पूछा गया प्रश्न",
        "तुरंत उत्तर"
      ],
      "headers_en": [
        "Year & Type",
        "Actual Board Question",
        "Quick Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "2019, 2022, 2024 (OMR)",
            "दो वृत्तों के क्षेत्रफलों का अनुपात 4 : 9 है, तो उनकी त्रिज्याओं का अनुपात होगा:",
            "√4 : √9 = 2 : 3"
          ],
          "cells_en": [
            "2019, 2022, 2024 (OMR)",
            "Areas of two circles are in ratio 4 : 9; ratio of radii is:",
            "√4 : √9 = 2 : 3"
          ]
        },
        {
          "cells_hi": [
            "2020, 2023, 2025 (OMR)",
            "यदि अर्धवृत्त का व्यास 14 cm है, तो अर्धवृत्त की परिधि (परिमिति) होगी:",
            "r = 7 ⇒ (22/7 × 7) + 14 = 36 cm"
          ],
          "cells_en": [
            "2020, 2023, 2025 (OMR)",
            "If diameter of a semicircle is 14 cm, its perimeter is:",
            "r = 7 ⇒ 22 + 14 = 36 cm"
          ]
        },
        {
          "cells_hi": [
            "2021, 2024 (OMR)",
            "कोण p° वाले त्रिज्यखंड का क्षेत्रफल (त्रिज्या R):",
            "(p / 360) × πR² या (p / 720) × 2πR²"
          ],
          "cells_en": [
            "2021, 2024 (OMR)",
            "Area of sector with angle p° and radius R:",
            "(p / 360) × πR² = (p / 720) × 2πR²"
          ]
        },
        {
          "cells_hi": [
            "2019, 2023 (OMR)",
            "यदि वृत्त की परिधि और क्षेत्रफल बराबर हों, तो वृत्त की त्रिज्या है:",
            "2πr = πr² ⇒ r = 2 मात्रक"
          ],
          "cells_en": [
            "2019, 2023 (OMR)",
            "If perimeter and area of a circle are numerically equal, radius is:",
            "r = 2 units"
          ]
        },
        {
          "cells_hi": [
            "2020, 2022, 2025 (2M)",
            "एक घड़ी की मिनट सुई 14 cm लंबी है। 5 मिनट में रचित क्षेत्रफल निकालें।",
            "(30/360) × (22/7) × 196 = 154/3 cm²"
          ],
          "cells_en": [
            "2020, 2022, 2025 (2M)",
            "A 14 cm minute hand sweeps for 5 minutes. Find area swept.",
            "154/3 cm² (≈ 51.33 cm²)"
          ]
        }
      ]
    },
    "concept_md_hi": "### BSEB OMR सुपर ट्रिक: $\\frac{p}{720} \\times 2\\pi R^2$ वाला प्रश्न (NCERT Ex 12.2 Q14)\nपरीक्षा में कई बार $\\frac{p}{360} \\times \\pi R^2$ विकल्प में सीधे न देकर **$2$ से ऊपर-नीचे गुणा** करके लिखा होता है:\n$$\\frac{p}{360} \\times \\pi R^2 = \\frac{p}{720} \\times 2\\pi R^2$$\nइसलिए विकल्पों में $2$ काटकर जरूर जाँचें — यही कारण है कि Ex 12.2 Q14 बार-बार BSEB OMR में पूछा जाता है!",
    "concept_md_en": "### BSEB OMR Trap: $\\frac{p}{720} \\times 2\\pi R^2$ (NCERT Ex 12.2 Q14)\nOften $\\frac{p}{360}\\pi R^2$ is disguised by multiplying numerator and denominator by $2$:\n$$\\frac{p}{720} \\times 2\\pi R^2 = \\frac{p}{360} \\times \\pi R^2$$\nAlways simplify options by cancelling common factors before choosing!",
    "exam_tip_hi": "अर्धवृत्त के प्रश्न में \"परिमिति\" शब्द देखें तो तुरंत $r(\\pi + 2) = \\frac{36}{7}r$ लगाएँ — $r = 7$ पर उत्तर $22\\text{ cm}$ नहीं, बल्कि **$36\\text{ cm}$** होगा!",
    "exam_tip_en": "Whenever \"perimeter of semicircle\" appears, immediately apply $\\frac{36}{7}r$ — for $r = 7\\text{ cm}$, it is **$36\\text{ cm}$**, NOT $22\\text{ cm}$!",
    "glossary_terms": [
      {
        "term_hi": "अर्धवृत्त परिमिति",
        "term_en": "Semicircle Perimeter",
        "pronunciation_hi": "अर्ध-वृ-त्त प-रि-मि-ति",
        "definition_hi": "अर्धवृत्ताकार चाप ($\\pi r$) और व्यास ($2r$) का योगफल $= (\\pi + 2)r$।",
        "definition_en": "Sum of semicircular arc ($\\pi r$) and diameter ($2r$), equal to $(\\pi + 2)r$."
      },
      {
        "term_hi": "समबाहु त्रिज्यखंड त्रिभुज",
        "term_en": "Equilateral Sector Triangle",
        "pronunciation_hi": "सम-बा-हु त्रिज्-य-खं-ड त्रि-भुज",
        "definition_hi": "जब केंद्रीय कोण $\\theta = 60^\\circ$ हो, तो $\\triangle OAB$ समबाहु बनता है जिसका क्षेत्रफल $\\frac{\\sqrt{3}}{4}r^2$ है।",
        "definition_en": "At $\\theta = 60^\\circ$, $\\triangle OAB$ is equilateral with area $\\frac{\\sqrt{3}}{4}r^2$."
      }
    ],
    "quick_check": {
      "q_hi": "यदि किसी अर्धवृत्ताकार खेत की त्रिज्या $7\\text{ m}$ है, तो उसके चारों ओर तार लगाने के लिए कितनी लंबी तार चाहिए?",
      "q_en": "What length of fencing is required around a semicircular field of radius $7\\text{ m}$?",
      "answer_hi": "परिमिति $= \\frac{22}{7} \\times 7 + 2(7) = 22 + 14 = 36\\text{ m}$।",
      "answer_en": "Perimeter $= 22 + 14 = 36\\text{ m}$."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [
    {
      "latex": "C = 2\\pi r, \\qquad A = \\pi r^2, \\qquad P_{\\text{semi}} = (\\pi + 2)r",
      "label_hi": "वृत्त व अर्धवृत्त के आधार सूत्र",
      "label_en": "Core Circle & Semicircle Formulas",
      "when_to_use_hi": "परिधि, क्षेत्रफल व अर्धवृत्त परिमिति निकालने में।",
      "when_to_use_en": "For circumference, area, and semicircle perimeter."
    },
    {
      "latex": "l = \\frac{\\theta}{360^\\circ}\\cdot 2\\pi r, \\qquad A_{\\text{sector}} = \\frac{\\theta}{360^\\circ}\\pi r^2 = \\frac{1}{2}lr",
      "label_hi": "चाप की लंबाई व त्रिज्यखंड क्षेत्रफल",
      "label_en": "Arc Length & Sector Area",
      "when_to_use_hi": "घड़ी की सुई, वाइपर, छतरी और त्रिज्यखंड प्रश्नों में।",
      "when_to_use_en": "For clock hand, wipers, umbrella ribs, and sectors."
    },
    {
      "latex": "A_{\\text{segment}} = \\frac{\\theta}{360^\\circ}\\pi r^2 - \\frac{1}{2}r^2\\sin\\theta",
      "label_hi": "लघु वृत्तखंड का क्षेत्रफल",
      "label_en": "Area of Minor Segment",
      "when_to_use_hi": "60°, 90° या 120° जीवा द्वारा बने वृत्तखंड में।",
      "when_to_use_en": "For circular segments with 60°, 90°, or 120° chords."
    },
    {
      "latex": "A_{\\text{ring}} = \\pi(R^2 - r^2), \\qquad A_{\\text{quadrant}} = \\frac{1}{4}\\pi r^2",
      "label_hi": "वलय (Ring) व चतुर्थांश का क्षेत्रफल",
      "label_en": "Ring & Quadrant Area",
      "when_to_use_hi": "संकेंद्रित पथ और 90° चतुर्थांश प्रश्नों में।",
      "when_to_use_en": "For concentric circular paths and 90° quadrants."
    }
  ],
  "key_dates_or_facts": [
    {
      "tag": "अर्धवृत्त जाल",
      "fact_hi": "अर्धवृत्त की परिमिति = πr + 2r = (36/7)r (केवल πr न लिखें!)।",
      "fact_en": "Semicircle perimeter = πr + 2r = (36/7)r (never forget +2r!)."
    },
    {
      "tag": "घड़ी नियम",
      "fact_hi": "मिनट की सुई 1 मिनट में 6° और 5 मिनट में 30° घूमती है।",
      "fact_en": "Minute hand sweeps 6° per minute and 30° in 5 minutes."
    },
    {
      "tag": "अनुपात नियम",
      "fact_hi": "त्रिज्याओं का अनुपात a : b ⇒ परिधि a : b, क्षेत्रफल a² : b²।",
      "fact_en": "Radius ratio a : b ⇒ Circumference a : b, Area a² : b²."
    },
    {
      "tag": "60° व 120°",
      "fact_hi": "दोनों कोणों के लिए △OAB का क्षेत्रफल = (√3 / 4) r² होता है।",
      "fact_en": "For both 60° and 120°, area of △OAB equals (√3 / 4) r²."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "अर्धवृत्त की परिमिति में व्यास 2r जोड़ना भूलकर केवल πr लिख देना।",
      "mistake_en": "Forgetting to add diameter 2r when computing semicircle perimeter.",
      "fix_hi": "हमेशा P = πr + 2r = r(π + 2) लगाएँ।",
      "fix_en": "Always include the straight diameter: P = πr + 2r."
    },
    {
      "mistake_hi": "क्षेत्रफलों के अनुपात से त्रिज्याओं का अनुपात निकालते समय वर्गमूल न निकालना।",
      "mistake_en": "Forgetting to take square roots when going from area ratio to radius ratio.",
      "fix_hi": "यदि क्षेत्रफल 4 : 9 हैं, तो त्रिज्या अनुपात = √4 : √9 = 2 : 3।",
      "fix_en": "If area ratio is 4 : 9, radius ratio = √4 : √9 = 2 : 3."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "त्रिज्या-क्षेत्रफल अनुपात, अर्धवृत्त परिमिति व चतुर्थांश (OMR)",
      "topic_en": "Radius-Area Ratios, Semicircle Perimeter & Quadrant (OMR)",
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
      "topic_hi": "त्रिज्यखंड, लघु/दीर्घ वृत्तखंड व छायांकित क्षेत्र (2M/5M)",
      "topic_en": "Sector, Minor/Major Segment & Shaded Area (2M/5M)",
      "years": [
        "2020",
        "2022",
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
  'bseb-10-math-ch12',
  3,
  'छात्र वृत्त, अर्धवृत्त व वलय की परिधि-क्षेत्रफल निकाल सकेंगे, चाप-त्रिज्यखंड-वृत्तखंड में अंतर कर सकेंगे तथा घड़ी व छायांकित भागों के प्रश्न हल कर सकेंगे।',
  'Students will compute circle, semicircle, ring, arc, sector, and segment areas and solve clock-hand and shaded-region board problems.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "परिधि, अर्धवृत्त परिमिति, वलय और पहिए के चक्कर",
    "phase_en": "Circumference, Semicircle Perimeter, Ring & Wheel Turns",
    "teacher_action_hi": "कागज़ के गोल वृत्त को आधा मोड़कर दिखाएँ कि अर्धवृत्त के चारों ओर व्यास 2r भी शामिल होता है। 7 के गुणज (r=7 ⇒ C=44, A=154) का जादुई चार्ट व Ex 12.1 Q1, Q2, Q4 हल कराएँ।",
    "teacher_action_en": "Fold a paper circle in half to visually prove P = πr + 2r. Teach the r=7 shortcut (C=44, A=154) and solve Ex 12.1 Q1, Q2, Q4.",
    "student_check_hi": "तुरंत पूछें: r = 7 cm वाले अर्धवृत्त की परिमिति कितनी होगी? (36 cm)",
    "student_check_en": "Quick check: Perimeter of semicircle with r = 7 cm? (36 cm)"
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "चाप, त्रिज्यखंड (Sector) और वृत्तखंड (Segment)",
    "phase_en": "Arc Length, Sector Area & Segment Area",
    "teacher_action_hi": "ब्लैकबोर्ड पर पिज़्ज़ा स्लाइस (त्रिज्यखंड) और जीवा के नीचे कतरन (वृत्तखंड) का रंगीन अंतर दिखाएँ। घड़ी की सुई (Ex 12.2 Q3) और 90°/60° वृत्तखंड (Q4, Q5) हल कराएँ।",
    "teacher_action_en": "Contrast pizza-slice sector vs chord-cut segment on the board. Solve clock-hand (Ex 12.2 Q3) and 90°/60° segment problems (Q4, Q5).",
    "student_check_hi": "छात्रों से 12 मिनट में मिनट सुई द्वारा बना कोण (72°) निकलवाएँ।",
    "student_check_en": "Have students compute the angle swept by a minute hand in 12 minutes (72°)."
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "छायांकित भागों के क्षेत्रफल (Ex 12.3) एवं PYQ ड्रिल",
    "phase_en": "Shaded Regions (Ex 12.3) & BSEB PYQ Drill",
    "teacher_action_hi": "वर्ग में दो अर्धवृत्त, चार चतुर्थांश और वलय खंड के छायांकित प्रश्न हल कराएँ। कॉमन फैक्टर निकालकर गणना का समय बचाने की कला सिखाएँ।",
    "teacher_action_en": "Solve shaded-region problems (square with 2 semicircles / 4 quadrants, annular sector) showing how factoring simplifies arithmetic.",
    "student_check_hi": "22 cm परिधि वाले वृत्त के चतुर्थांश का क्षेत्रफल (77/8 cm²) कॉपी में जाँचें।",
    "student_check_en": "Verify students’ notebook calculation of quadrant area for circumference 22 cm (77/8 cm²)."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड सूत्र बॉक्स — अध्याय 12 (वृत्त क्षेत्रफल)",
    "heading_en": "Blackboard Formula Box — Chapter 12",
    "points_hi": [
      "r = 7 ⇒ C = 44, A = 154 | अर्धवृत्त परिमिति = (π + 2)r = (36/7)r",
      "चाप l = (θ/360°)×2πr | त्रिज्यखंड = (θ/360°)πr² = ½ lr",
      "लघु वृत्तखंड = (θ/360°)πr² − ½ r² sin θ | 60° व 120° पर △ = (√3/4)r²",
      "घड़ी की मिनट सुई: 1 मिनट = 6° | क्षेत्रफल अनुपात = (त्रिज्या अनुपात)²"
    ],
    "points_en": [
      "r = 7 ⇒ C = 44, A = 154 | Semicircle Perimeter = (π + 2)r = (36/7)r",
      "Arc l = (θ/360°)×2πr | Sector = (θ/360°)πr² = ½ lr",
      "Minor Segment = (θ/360°)πr² − ½ r² sin θ | At 60°/120°, △ = (√3/4)r²",
      "Clock minute hand: 1 min = 6° | Area ratio = (Radius ratio)²"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "कागज़ के वृत्त से 4 चतुर्थांश जोड़ो गतिविधि",
    "title_en": "Paper-Circle 4-Quadrant Assembly Activity",
    "materials_hi": "कागज़ से कटा एक 14 cm × 14 cm वर्ग और चार 7 cm त्रिज्या के चतुर्थांश।",
    "materials_en": "One 14 cm × 14 cm paper square and four 7 cm paper quadrants.",
    "steps_hi": "छात्र चारों कोनों के चतुर्थांशों को हटाकर बीच में आपस में जोड़ें — तुरंत एक पूरा गोल वृत्त बन जाता है! इससे हर छात्र समझ जाता है कि 4 चतुर्थांश = 1 वृत्त (πr²)।",
    "steps_en": "Slide the 4 corner quadrants together in the middle to assemble 1 complete circle — proving visually that 4 quadrants = πr²!"
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "Ex 12.1 Q1, Q2 तथा Ex 12.2 Q1, Q2, Q3 कॉपी में हल करें।",
    "task_en": "Solve Ex 12.1 Q1, Q2 and Ex 12.2 Q1, Q2, Q3."
  },
  {
    "level": "BOARD",
    "task_hi": "Ex 12.2 Q4 (90° वृत्तखंड) और Ex 12.2 Q5 (r = 21 cm, 60°) के पूर्ण हल लिखें।",
    "task_en": "Write full solutions for Ex 12.2 Q4 and Q5."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "Ex 12.2 Q8 (खेत के कोने पर घोड़ा: 5 m से 10 m रस्सी) तथा Ex 12.3 Q3 हल करें।",
    "task_en": "Solve Ex 12.2 Q8 (grazing horse) and Ex 12.3 Q3."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र त्रिज्यखंड (Sector) और वृत्तखंड (Segment) के सूत्र आपस में बदल देते हैं।",
    "misconception_en": "Confusing Sector area formula with Segment area formula.",
    "correction_hi": "सिखाएँ: \"त्रिज्यखंड\" में दो त्रिज्याएँ (पूरा पिज़्ज़ा टुकड़ा = θ/360 × πr²), और \"वृत्तखंड\" में से त्रिभुज घटाना पड़ता है।",
    "correction_en": "Clarify: Sector is the full pizza slice; Segment subtracts the central triangle from the sector."
  },
  {
    "misconception_hi": "पहिए के चक्कर वाले सवाल में km और cm मात्रक एक किए बिना भाग दे देना।",
    "misconception_en": "Dividing km distance directly by cm circumference in wheel problems.",
    "correction_hi": "नियम लिखवाएँ: 1 km = 1,00,000 cm — हमेशा दूरी और परिधि को एक ही मात्रक (cm या m) में बदलें।",
    "correction_en": "Drill unit conversion (1 km = 100,000 cm) before dividing distance by circumference."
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
    '10000021-0012-4000-8000-000000000001', 'bseb-10-math', 'bseb-10-math-ch12', 'त्रिज्यखंड व चाप फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2024',
    'चाप की लंबाई, त्रिज्यखंड का क्षेत्रफल और अर्धवृत्त की परिमिति के सूत्र दोहराएँ।',
    'Recall arc length, sector area, and semicircle perimeter formulas.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "चाप की लंबाई (l), त्रिज्यखंड का क्षेत्रफल और अर्धवृत्त की परिमिति के सूत्र बताएँ।",
  "front_en": "State formulas for arc length (l), sector area, and semicircle perimeter.",
  "back_hi": "चाप l = (θ/360°)×2πr | त्रिज्यखंड A = (θ/360°)πr² = ½ lr | अर्धवृत्त परिमिति = πr + 2r = r(π + 2)।",
  "back_en": "Arc l = (θ/360°)×2πr | Sector A = (θ/360°)πr² = ½ lr | Semicircle perimeter = πr + 2r.",
  "pronunciation_hi": "त्रिज्-य-खं-ड · अर्ध-वृ-त्त प-रि-मि-ति",
  "mnemonic_hi": "ट्रिक: त्रिज्यखंड और चाप का रिश्ता बिल्कुल त्रिभुज जैसा है: A = ½ × चाप × त्रिज्या!",
  "mnemonic_en": "Tip: Sector area works like a triangle: A = ½ × arc × radius!",
  "formula_latex": "l = \\frac{\\theta}{360^\\circ}2\\pi r, \\quad A = \\frac{1}{2}lr, \\quad P_{\\text{semi}} = (\\pi + 2)r"
}$json$::jsonb,
    true
  ),
  (
    '10000021-0012-4000-8000-000000000002', 'bseb-10-math', 'bseb-10-math-ch12', 'वृत्तखंड व घड़ी फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2025',
    'लघु वृत्तखंड का सूत्र, वलय का क्षेत्रफल और घड़ी की मिनट सुई का कोण याद करें।',
    'Recall minor segment area, circular ring area, and clock minute-hand angle.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "लघु वृत्तखंड का क्षेत्रफल, वलय क्षेत्रफल और घड़ी की मिनट सुई का 1 मिनट का कोण बताएँ।",
  "front_en": "State minor segment area, ring area, and angle swept per minute by minute hand.",
  "back_hi": "लघु वृत्तखंड = (θ/360°)πr² − ½ r² sin θ | वलय = π(R² − r²) | मिनट सुई: 1 मिनट = 6° (5 मिनट = 30°)।",
  "back_en": "Minor segment = (θ/360°)πr² − ½ r² sin θ | Ring = π(R² − r²) | Minute hand: 6°/min.",
  "pronunciation_hi": "ल-घु वृ-त्त-खं-ड · व-लय क्षे-त्र-फल",
  "mnemonic_hi": "याद रखें: 60 मिनट = 360° ⇒ 1 मिनट = 6°!",
  "mnemonic_en": "Remember: 360° / 60 min = 6° per minute!",
  "formula_latex": "A_{\\text{seg}} = \\frac{\\theta}{360^\\circ}\\pi r^2 - \\frac{1}{2}r^2\\sin\\theta, \\quad A_{\\text{ring}} = \\pi(R^2 - r^2)"
}$json$::jsonb,
    true
  ),
  (
    '10000021-0012-4000-8000-000000000003', 'bseb-10-math', 'bseb-10-math-ch12', 'वृत्त सूत्र मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2023',
    'आकृति / राशि (स्तंभ A) को सही सूत्र या मान (स्तंभ B) से मिलाएँ:',
    'Match each circular region (Column A) with its exact formula or value (Column B):',
    NULL, NULL,
    'अर्धवृत्त परिमिति, चतुर्थांश, वलय और 15 मिनट सुई कोण का मिलान करें।', 'Match semicircle perimeter, quadrant, ring, and 15-minute hand angle.',
    'अर्धवृत्त परिमिति = (π + 2)r, चतुर्थांश = ¼ πr², वलय = π(R² − r²), और 15 मिनट = 90°।', 'Semicircle perimeter = (π + 2)r, quadrant = ¼ πr², ring = π(R² − r²), 15 min = 90°.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "वृत्त के सूत्रों का सटीक मिलान करें",
  "instruction_en": "Match each circular shape with its formula",
  "pairs": [
    {
      "id": "m12-mp1",
      "left_hi": "अर्धवृत्त की परिमिति",
      "left_en": "Perimeter of a semicircle",
      "right_hi": "r(π + 2)",
      "right_en": "r(π + 2)"
    },
    {
      "id": "m12-mp2",
      "left_hi": "वृत्त के चतुर्थांश का क्षेत्रफल",
      "left_en": "Area of a quadrant",
      "right_hi": "(1/4) πr²",
      "right_en": "(1/4) πr²"
    },
    {
      "id": "m12-mp3",
      "left_hi": "संकेंद्रित वलय (Ring) का क्षेत्रफल",
      "left_en": "Area of a circular ring",
      "right_hi": "π(R² − r²)",
      "right_en": "π(R² − r²)"
    },
    {
      "id": "m12-mp4",
      "left_hi": "घड़ी की मिनट सुई द्वारा 15 मिनट में कोण",
      "left_en": "Angle by minute hand in 15 min",
      "right_hi": "90° (समकोण)",
      "right_en": "90° (Right angle)"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000021-0012-4000-8000-000000000004', 'bseb-10-math', 'bseb-10-math-ch12', 'त्रिज्यखंड व वृत्तखंड चित्र नामांकन', 'PRACTICE', 'DIAGRAM_LABEL', 'FOUNDATION', 'BSEB 2024',
    'वृत्त के चित्र में भाग (1), (2) और (3) को सही नाम से पहचानें:',
    'Identify labeled regions (1), (2), and (3) on the circle diagram:',
    NULL, NULL,
    'केंद्र से जीवा तक का त्रिभुज, जीवा के नीचे का छायांकित भाग और बाहरी वक्र को पहचानें।', 'Identify the central triangle, the shaded segment below the chord, and the outer arc.',
    '(1) त्रिज्यखंड का त्रिभुज △OAB, (2) लघु वृत्तखंड (Minor Segment), (3) लघु चाप (Minor Arc)।', '(1) Central Triangle △OAB, (2) Minor Segment, (3) Minor Arc.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "DIAGRAM_LABEL",
  "instruction_hi": "चित्र में (1), (2) और (3) के सटीक नाम चुनें",
  "instruction_en": "Choose exact geometric names for (1), (2), and (3)",
  "diagram": {
    "type": "SVG_DIAGRAM",
    "title_hi": "वृत्त के त्रिज्यखंड, वृत्तखंड एवं चाप की पहचान",
    "title_en": "Identify Triangle, Minor Segment & Minor Arc",
    "caption_hi": "केंद्र O, जीवा AB और चाप APB से बने तीन भाग।",
    "caption_en": "Three parts formed by centre O, chord AB, and arc APB.",
    "viewBox": "0 0 560 260",
    "elements": [
      {
        "kind": "circle",
        "cx": 280,
        "cy": 125,
        "r": 95,
        "fill": "#F8FAFC",
        "stroke": "#1E3A8A",
        "strokeWidth": 3
      },
      {
        "kind": "path",
        "d": "M 280 125 L 213 192 A 95 95 0 0 0 347 192 Z",
        "fill": "#FEF3C7",
        "stroke": "#D97706",
        "strokeWidth": 2.5
      },
      {
        "kind": "path",
        "d": "M 213 192 A 95 95 0 0 0 347 192 Z",
        "fill": "#BFDBFE",
        "stroke": "#1E3A8A",
        "strokeWidth": 2.5
      },
      {
        "kind": "line",
        "x1": 213,
        "y1": 192,
        "x2": 347,
        "y2": 192,
        "stroke": "#DC2626",
        "strokeWidth": 3
      },
      {
        "kind": "circle",
        "cx": 280,
        "cy": 125,
        "r": 4.5,
        "fill": "#1E3A8A"
      },
      {
        "kind": "label",
        "x": 280,
        "y": 112,
        "text_hi": "O",
        "text_en": "O",
        "fill": "#1E3A8A",
        "fontSize": 14,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "label",
        "x": 198,
        "y": 196,
        "text_hi": "A",
        "text_en": "A",
        "fill": "#DC2626",
        "fontSize": 13,
        "anchor": "end",
        "bold": true
      },
      {
        "kind": "label",
        "x": 362,
        "y": 196,
        "text_hi": "B",
        "text_en": "B",
        "fill": "#DC2626",
        "fontSize": 13,
        "anchor": "start",
        "bold": true
      }
    ]
  },
  "hotspots": [
    {
      "id": "m12-h1",
      "x": 280,
      "y": 162,
      "label_code": "1",
      "answer_hi": "केंद्रीय त्रिभुज (△OAB)",
      "answer_en": "Central Triangle (△OAB)",
      "options_hi": [
        "केंद्रीय त्रिभुज (△OAB)",
        "लघु वृत्तखंड (Minor Segment)",
        "लघु चाप (Minor Arc)"
      ],
      "options_en": [
        "Central Triangle (△OAB)",
        "Minor Segment",
        "Minor Arc"
      ]
    },
    {
      "id": "m12-h2",
      "x": 280,
      "y": 207,
      "label_code": "2",
      "answer_hi": "लघु वृत्तखंड (Minor Segment)",
      "answer_en": "Minor Segment",
      "options_hi": [
        "केंद्रीय त्रिभुज (△OAB)",
        "लघु वृत्तखंड (Minor Segment)",
        "लघु चाप (Minor Arc)"
      ],
      "options_en": [
        "Central Triangle (△OAB)",
        "Minor Segment",
        "Minor Arc"
      ]
    },
    {
      "id": "m12-h3",
      "x": 332,
      "y": 214,
      "label_code": "3",
      "answer_hi": "लघु चाप (Minor Arc)",
      "answer_en": "Minor Arc",
      "options_hi": [
        "केंद्रीय त्रिभुज (△OAB)",
        "लघु वृत्तखंड (Minor Segment)",
        "लघु चाप (Minor Arc)"
      ],
      "options_en": [
        "Central Triangle (△OAB)",
        "Minor Segment",
        "Minor Arc"
      ]
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000021-0012-4000-8000-000000000005', 'bseb-10-math', 'bseb-10-math-ch12', 'वृत्तखंड सूत्र वाक्य निर्माण', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB 2023',
    'लघु वृत्तखंड का क्षेत्रफल निकालने का नियम सही क्रम में सजाएँ:',
    'Arrange the verbal formula for minor segment area in exact order:',
    NULL, NULL,
    '"लघु वृत्तखंड का" से प्रारंभ करें और "प्राप्त होता है" पर समाप्त करें।', 'Start with "लघु वृत्तखंड का" and finish with "प्राप्त होता है".',
    'सटीक कथन: "लघु वृत्तखंड का क्षेत्रफल त्रिज्यखंड में से त्रिभुज घटाकर प्राप्त होता है"।', 'Exact rule: "लघु वृत्तखंड का क्षेत्रफल त्रिज्यखंड में से त्रिभुज घटाकर प्राप्त होता है".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "लघु वृत्तखंड ज्ञात करने का नियम वाक्य बनाएँ",
  "prompt_en": "Build the rule for computing minor segment area",
  "grammar_formula": "विषय (लघु वृत्तखंड का क्षेत्रफल) + विधि (त्रिज्यखंड में से त्रिभुज घटाकर) + क्रिया",
  "tokens": [
    "लघु",
    "वृत्तखंड",
    "का",
    "क्षेत्रफल",
    "त्रिज्यखंड",
    "में",
    "से",
    "त्रिभुज",
    "घटाकर",
    "प्राप्त",
    "होता",
    "है"
  ],
  "distractors": [
    "जोड़कर",
    "परिधि"
  ],
  "correct_sentence": "लघु वृत्तखंड का क्षेत्रफल त्रिज्यखंड में से त्रिभुज घटाकर प्राप्त होता है",
  "pronunciation_hi": "ल-घु वृ-त्त-खं-ड का क्षे-त्र-फल त्रिज्-य-खं-ड में से त्रि-भुज घ-टा-कर प्राप्-त हो-ता है"
}$json$::jsonb,
    true
  ),
  (
    '10000021-0012-4000-8000-000000000006', 'bseb-10-math', 'bseb-10-math-ch12', 'अर्धवृत्त परिमिति जाँच लैब', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2024',
    'चार छात्रों ने $14\text{ cm}$ व्यास वाले अर्धवृत्त की परिमिति निकाली। किस छात्र का उत्तर 100% शुद्ध है?',
    'Four students calculated the perimeter of a semicircle of diameter $14\text{ cm}$. Whose answer is 100% correct?',
    NULL, NULL,
    'अर्धवृत्त की परिमिति में वक्र भाग $\pi r$ और सीधा व्यास $2r$ दोनों जुड़ते हैं।', 'Semicircle perimeter adds curved half-circumference $\pi r$ AND straight diameter $2r$.',
    'त्रिज्या r = 7 cm ⇒ परिमिति = πr + 2r = (22/7 × 7) + 14 = 22 + 14 = 36 cm।', 'Radius r = 7 cm ⇒ Perimeter = 22 + 14 = 36 cm.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "BSEB OMR जाल जाँच: अर्धवृत्त की परिमिति (व्यास = 14 cm)",
  "scene_title_en": "BSEB OMR Trap Check: Semicircle Perimeter (d = 14 cm)",
  "prompt_hi": "किस छात्र ने व्यास को जोड़कर सही उत्तर निकाला?",
  "prompt_en": "Which student computed the exact perimeter?",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "केवल πr = (22/7) × 7 = 22 cm लिख देना।",
      "label_en": "Compute only πr = 22 cm."
    },
    {
      "id": "c2",
      "icon": "PenTool",
      "label_hi": "पूरे वृत्त की परिधि 2πr = 44 cm लिख देना।",
      "label_en": "Write full circumference 2πr = 44 cm."
    },
    {
      "id": "c3",
      "icon": "List",
      "label_hi": "r = 14 रखकर π(14) + 28 = 72 cm लिख देना।",
      "label_en": "Use r = 14 instead of 7 to get 72 cm."
    },
    {
      "id": "c4",
      "icon": "Sigma",
      "label_hi": "त्रिज्या r = 7 cm निकालकर परिमिति = πr + 2r = 22 + 14 = 36 cm प्राप्त करना।",
      "label_en": "Find r = 7 cm and compute Perimeter = πr + 2r = 22 + 14 = 36 cm."
    }
  ],
  "correct_choice_id": "c4"
}$json$::jsonb,
    true
  ),
  (
    '10000021-0012-4000-8000-000000000007', 'bseb-10-math', 'bseb-10-math-ch12', 'क्षेत्रफल से त्रिज्या अनुपात', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'दो वृत्तों के क्षेत्रफलों का अनुपात $4 : 9$ है, तो उनकी त्रिज्याओं का अनुपात क्या होगा?',
    'If the areas of two circles are in the ratio $4 : 9$, what is the ratio of their radii?',
    $json$[{"key":"A","text_hi":"$4 : 9$","text_en":"$4 : 9$"},{"key":"B","text_hi":"$2 : 3$","text_en":"$2 : 3$"},{"key":"C","text_hi":"$16 : 81$","text_en":"$16 : 81$"},{"key":"D","text_hi":"$3 : 2$","text_en":"$3 : 2$"}]$json$::jsonb, 'B',
    '$\frac{r_1}{r_2} = \sqrt{\frac{A_1}{A_2}}$ निकालें।', 'Take square root: $\frac{r_1}{r_2} = \sqrt{\frac{A_1}{A_2}}$.',
    '$\frac{r_1}{r_2} = \sqrt{\frac{4}{9}} = \frac{2}{3} = 2 : 3$।', '$\frac{r_1}{r_2} = \sqrt{\frac{4}{9}} = 2 : 3$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000021-0012-4000-8000-000000000008', 'bseb-10-math', 'bseb-10-math-ch12', 'परिधि व क्षेत्रफल बराबर', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2025',
    'यदि एक वृत्त का परिमाप और क्षेत्रफल संख्यात्मक रूप से बराबर हैं, तो उस वृत्त की त्रिज्या है:',
    'If the perimeter and area of a circle are numerically equal, the radius of the circle is:',
    $json$[{"key":"A","text_hi":"$2$ मात्रक","text_en":"$2$ units"},{"key":"B","text_hi":"$\\pi$ मात्रक","text_en":"$\\pi$ units"},{"key":"C","text_hi":"$4$ मात्रक","text_en":"$4$ units"},{"key":"D","text_hi":"$7$ मात्रक","text_en":"$7$ units"}]$json$::jsonb, 'A',
    '$2\pi r = \pi r^2$ हल करें।', 'Solve $2\pi r = \pi r^2$.',
    '$\pi r$ दोनों ओर से काटने पर $r = 2$ मात्रक।', 'Dividing both sides by $\pi r$ gives $r = 2$ units.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000021-0012-4000-8000-000000000009', 'bseb-10-math', 'bseb-10-math-ch12', 'दो वृत्तों के क्षेत्रफलों का योग', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2023',
    'दो वृत्तों की त्रिज्याएँ क्रमशः $8\text{ cm}$ और $6\text{ cm}$ हैं। उस वृत्त की त्रिज्या क्या होगी जिसका क्षेत्रफल इन दोनों के क्षेत्रफलों के योग के बराबर है?',
    'The radii of two circles are $8\text{ cm}$ and $6\text{ cm}$. The radius of a circle whose area equals the sum of their areas is:',
    $json$[{"key":"A","text_hi":"$14\\text{ cm}$","text_en":"$14\\text{ cm}$"},{"key":"B","text_hi":"$7\\text{ cm}$","text_en":"$7\\text{ cm}$"},{"key":"C","text_hi":"$10\\text{ cm}$","text_en":"$10\\text{ cm}$"},{"key":"D","text_hi":"$12\\text{ cm}$","text_en":"$12\\text{ cm}$"}]$json$::jsonb, 'C',
    '$R = \sqrt{r_1^2 + r_2^2}$ निकालें।', 'Compute $R = \sqrt{r_1^2 + r_2^2}$.',
    '$R = \sqrt{8^2 + 6^2} = \sqrt{64 + 36} = \sqrt{100} = 10\text{ cm}$।', '$R = \sqrt{64 + 36} = 10\text{ cm}$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000021-0012-4000-8000-000000000010', 'bseb-10-math', 'bseb-10-math-ch12', 'त्रिज्यखंड क्षेत्रफल सूत्र (Ex 12.2 Q14)', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    'त्रिज्या $R$ वाले वृत्त के उस त्रिज्यखंड का क्षेत्रफल जिसका कोण $p^\circ$ है, निम्नलिखित है:',
    'Area of a sector of angle $p^\circ$ of a circle with radius $R$ is:',
    $json$[{"key":"A","text_hi":"$\\frac{p}{180} \\times 2\\pi R$","text_en":"$\\frac{p}{180} \\times 2\\pi R$"},{"key":"B","text_hi":"$\\frac{p}{180} \\times \\pi R^2$","text_en":"$\\frac{p}{180} \\times \\pi R^2$"},{"key":"C","text_hi":"$\\frac{p}{360} \\times 2\\pi R$","text_en":"$\\frac{p}{360} \\times 2\\pi R$"},{"key":"D","text_hi":"$\\frac{p}{720} \\times 2\\pi R^2$","text_en":"$\\frac{p}{720} \\times 2\\pi R^2$"}]$json$::jsonb, 'D',
    '$\frac{p}{360}\pi R^2$ के अंश व हर में $2$ से गुणा करके देखें।', 'Multiply numerator and denominator of $\frac{p}{360}\pi R^2$ by $2$.',
    '$\frac{p}{720} \times 2\pi R^2 = \frac{p}{360} \times \pi R^2$।', '$\frac{p}{720} \times 2\pi R^2$ simplifies exactly to $\frac{p}{360}\pi R^2$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000021-0012-4000-8000-000000000011', 'bseb-10-math', 'bseb-10-math-ch12', 'घड़ी की मिनट सुई कोण', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2022',
    'एक घड़ी की मिनट की सुई द्वारा $10$ मिनट में केंद्र पर बनाया गया कोण कितना होगा?',
    'What central angle is swept by a clock’s minute hand in $10$ minutes?',
    $json$[{"key":"A","text_hi":"$60^\\circ$","text_en":"$60^\\circ$"},{"key":"B","text_hi":"$30^\\circ$","text_en":"$30^\\circ$"},{"key":"C","text_hi":"$45^\\circ$","text_en":"$45^\\circ$"},{"key":"D","text_hi":"$90^\\circ$","text_en":"$90^\\circ$"}]$json$::jsonb, 'A',
    '1 मिनट में मिनट सुई $6^\circ$ घूमती है।', 'The minute hand turns $6^\circ$ per minute.',
    '$10 \times 6^\circ = 60^\circ$।', '$10 \times 6^\circ = 60^\circ$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000021-0012-4000-8000-000000000012', 'bseb-10-math', 'bseb-10-math-ch12', 'अर्धवृत्त परिमिति गणना', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2021',
    'यदि किसी अर्धवृत्ताकार चाँदे (Protractor) का व्यास $14\text{ cm}$ है, तो इसकी परिमिति होगी:',
    'If the diameter of a semicircular protractor is $14\text{ cm}$, its perimeter is:',
    $json$[{"key":"A","text_hi":"$22\\text{ cm}$","text_en":"$22\\text{ cm}$"},{"key":"B","text_hi":"$36\\text{ cm}$","text_en":"$36\\text{ cm}$"},{"key":"C","text_hi":"$44\\text{ cm}$","text_en":"$44\\text{ cm}$"},{"key":"D","text_hi":"$28\\text{ cm}$","text_en":"$28\\text{ cm}$"}]$json$::jsonb, 'B',
    '$r = 7\text{ cm}$ और परिमिति $= \pi r + 2r$।', 'Use $r = 7\text{ cm}$ in $\pi r + 2r$.',
    '$P = \frac{22}{7} \times 7 + 14 = 22 + 14 = 36\text{ cm}$।', '$P = 22 + 14 = 36\text{ cm}$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000021-0012-4000-8000-000000000013', 'bseb-10-math', 'bseb-10-math-ch12', 'चाप की लंबाई (r=21, 60°)', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2023',
    '$21\text{ cm}$ त्रिज्या वाले वृत्त का एक चाप केंद्र पर $60^\circ$ का कोण अंतरित करता है। चाप की लंबाई होगी:',
    'An arc of a circle of radius $21\text{ cm}$ subtends $60^\circ$ at the centre. The arc length is:',
    $json$[{"key":"A","text_hi":"$11\\text{ cm}$","text_en":"$11\\text{ cm}$"},{"key":"B","text_hi":"$44\\text{ cm}$","text_en":"$44\\text{ cm}$"},{"key":"C","text_hi":"$22\\text{ cm}$","text_en":"$22\\text{ cm}$"},{"key":"D","text_hi":"$33\\text{ cm}$","text_en":"$33\\text{ cm}$"}]$json$::jsonb, 'C',
    '$l = \frac{60}{360} \times 2 \times \frac{22}{7} \times 21$ निकालें।', 'Compute $l = \frac{1}{6} \times 2 \times \frac{22}{7} \times 21$.',
    '$l = \frac{1}{6} \times 2 \times 22 \times 3 = 22\text{ cm}$।', '$l = \frac{1}{6} \times 132 = 22\text{ cm}$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000021-0012-4000-8000-000000000014', 'bseb-10-math', 'bseb-10-math-ch12', 'वर्ग में छायांकित भाग', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2025',
    '$14\text{ cm}$ भुजा वाले वर्ग के अंदर अधिकतम क्षेत्रफल का एक वृत्त खींचा गया है। वर्ग के शेष बचे छायांकित भाग का क्षेत्रफल होगा:',
    'The largest possible circle is inscribed in a square of side $14\text{ cm}$. The remaining shaded area outside the circle is:',
    $json$[{"key":"A","text_hi":"$154\\text{ cm}^2$","text_en":"$154\\text{ cm}^2$"},{"key":"B","text_hi":"$196\\text{ cm}^2$","text_en":"$196\\text{ cm}^2$"},{"key":"C","text_hi":"$28\\text{ cm}^2$","text_en":"$28\\text{ cm}^2$"},{"key":"D","text_hi":"$42\\text{ cm}^2$","text_en":"$42\\text{ cm}^2$"}]$json$::jsonb, 'D',
    'वर्ग का क्षेत्रफल $14^2$ में से $r = 7\text{ cm}$ वाले वृत्त का क्षेत्रफल घटाएँ।', 'Subtract circle area ($r = 7\text{ cm}$) from square area $14^2$.',
    '$196 - 154 = 42\text{ cm}^2$।', '$196 - 154 = 42\text{ cm}^2$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000021-0012-4000-8000-000000000015', 'bseb-10-math', 'bseb-10-math-ch12', 'Exam Pool: परिधि से क्षेत्रफल', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2024',
    'यदि किसी वृत्त की परिधि $44\text{ cm}$ है, तो उसका क्षेत्रफल क्या होगा?',
    'If the circumference of a circle is $44\text{ cm}$, what is its area?',
    $json$[{"key":"A","text_hi":"$154\\text{ cm}^2$","text_en":"$154\\text{ cm}^2$"},{"key":"B","text_hi":"$77\\text{ cm}^2$","text_en":"$77\\text{ cm}^2$"},{"key":"C","text_hi":"$308\\text{ cm}^2$","text_en":"$308\\text{ cm}^2$"},{"key":"D","text_hi":"$49\\text{ cm}^2$","text_en":"$49\\text{ cm}^2$"}]$json$::jsonb, 'A',
    '$C = 44 \implies r = 7\text{ cm}$।', '$C = 44 \implies r = 7\text{ cm}$.',
    '$A = \frac{22}{7} \times 7 \times 7 = 154\text{ cm}^2$।', '$A = \pi r^2 = 154\text{ cm}^2$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000021-0012-4000-8000-000000000016', 'bseb-10-math', 'bseb-10-math-ch12', 'Exam Pool: दो वृत्तों की परिधियों का योग', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2023',
    'दो वृत्तों की त्रिज्याएँ $19\text{ cm}$ और $9\text{ cm}$ हैं। उस वृत्त की त्रिज्या जिसकी परिधि इन दोनों की परिधियों के योग के बराबर है, होगी:',
    'Radii of two circles are $19\text{ cm}$ and $9\text{ cm}$. The radius of the circle whose circumference equals the sum of theirs is:',
    $json$[{"key":"A","text_hi":"$10\\text{ cm}$","text_en":"$10\\text{ cm}$"},{"key":"B","text_hi":"$28\\text{ cm}$","text_en":"$28\\text{ cm}$"},{"key":"C","text_hi":"$14\\text{ cm}$","text_en":"$14\\text{ cm}$"},{"key":"D","text_hi":"$56\\text{ cm}$","text_en":"$56\\text{ cm}$"}]$json$::jsonb, 'B',
    'परिधि योग के लिए $R = r_1 + r_2$।', 'For circumference sum, $R = r_1 + r_2$.',
    '$R = 19 + 9 = 28\text{ cm}$।', '$R = 19 + 9 = 28\text{ cm}$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000021-0012-4000-8000-000000000017', 'bseb-10-math', 'bseb-10-math-ch12', 'Exam Pool: लघु वृत्तखंड (90°)', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2022',
    '$10\text{ cm}$ त्रिज्या वाले वृत्त की कोई जीवा केंद्र पर समकोण ($90^\circ$) अंतरित करती है ($\pi = 3.14$)। लघु वृत्तखंड का क्षेत्रफल होगा:',
    'A chord of a circle of radius $10\text{ cm}$ subtends a right angle ($90^\circ$) at the centre ($\pi = 3.14$). The minor segment area is:',
    $json$[{"key":"A","text_hi":"$78.5\\text{ cm}^2$","text_en":"$78.5\\text{ cm}^2$"},{"key":"B","text_hi":"$50\\text{ cm}^2$","text_en":"$50\\text{ cm}^2$"},{"key":"C","text_hi":"$28.5\\text{ cm}^2$","text_en":"$28.5\\text{ cm}^2$"},{"key":"D","text_hi":"$128.5\\text{ cm}^2$","text_en":"$128.5\\text{ cm}^2$"}]$json$::jsonb, 'C',
    'चतुर्थांश $\frac{1}{4}(3.14)(100)$ में से समकोण त्रिभुज $\frac{1}{2}(10)(10)$ घटाएँ।', 'Subtract right triangle area $50$ from quadrant area $78.5$.',
    'लघु वृत्तखंड $= 78.5 - 50 = 28.5\text{ cm}^2$।', 'Minor segment $= 78.5 - 50 = 28.5\text{ cm}^2$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000021-0012-4000-8000-000000000018', 'bseb-10-math', 'bseb-10-math-ch12', 'Exam Pool: वलय (Ring) का क्षेत्रफल', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2025',
    'यदि दो संकेंद्रित वृत्तों की त्रिज्याएँ $14\text{ cm}$ और $7\text{ cm}$ हैं, तो उनके बीच बने वलय (Ring) का क्षेत्रफल है:',
    'If two concentric circles have radii $14\text{ cm}$ and $7\text{ cm}$, the area of the circular ring between them is:',
    $json$[{"key":"A","text_hi":"$154\\text{ cm}^2$","text_en":"$154\\text{ cm}^2$"},{"key":"B","text_hi":"$308\\text{ cm}^2$","text_en":"$308\\text{ cm}^2$"},{"key":"C","text_hi":"$616\\text{ cm}^2$","text_en":"$616\\text{ cm}^2$"},{"key":"D","text_hi":"$462\\text{ cm}^2$","text_en":"$462\\text{ cm}^2$"}]$json$::jsonb, 'D',
    '$\pi(14^2 - 7^2) = 616 - 154$ निकालें।', 'Compute $616 - 154 = \pi(14^2 - 7^2)$.',
    'वलय $= \frac{22}{7}(196 - 49) = \frac{22}{7} \times 147 = 462\text{ cm}^2$।', 'Ring area $= 616 - 154 = 462\text{ cm}^2$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000021-0012-4000-8000-000000000019', 'bseb-10-math', 'bseb-10-math-ch12', 'लघु उत्तरीय (2 अंक): वृत्त के चतुर्थांश का क्षेत्रफल', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2024',
    'एक वृत्त के चतुर्थांश (Quadrant) का क्षेत्रफल ज्ञात कीजिए, जिसकी परिधि $22\text{ cm}$ है।',
    'Find the area of a quadrant of a circle whose circumference is $22\text{ cm}$.',
    NULL, NULL,
    'पहले $2\pi r = 22$ से त्रिज्या $r$ निकालें, फिर $\frac{1}{4}\pi r^2$ लगाएँ।', 'First find $r$ from $2\pi r = 22$, then apply $\frac{1}{4}\pi r^2$.',
    NULL, NULL,
    '1. **त्रिज्या ज्ञात करना:** दिया है, वृत्त की परिधि $2\pi r = 22\text{ cm}$।
$$2 \times \frac{22}{7} \times r = 22 \implies r = \frac{7}{2}\text{ cm}$$
2. **चतुर्थांश का क्षेत्रफल ($\theta = 90^\circ$):**
$$A = \frac{1}{4}\pi r^2 = \frac{1}{4} \times \frac{22}{7} \times \frac{7}{2} \times \frac{7}{2} = \frac{77}{8}\text{ cm}^2 = 9.625\text{ cm}^2$$', '1. **Find radius:** $2\pi r = 22 \implies 2 \times \frac{22}{7} \times r = 22 \implies r = \frac{7}{2}\text{ cm}$.
2. **Quadrant Area:**
$$A = \frac{1}{4} \times \frac{22}{7} \times \frac{7}{2} \times \frac{7}{2} = \frac{77}{8}\text{ cm}^2 = 9.625\text{ cm}^2$$',
    $json$[{"cue_hi":"2πr = 22 ⇒ r = 7/2 cm","cue_en":"2πr = 22 ⇒ r = 7/2 cm"},{"cue_hi":"चतुर्थांश = ¼ πr² = 77/8 cm²","cue_en":"Quadrant = ¼ πr² = 77/8 cm²"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"परिधि सूत्र से सटीक त्रिज्या r = 7/2 cm निकालना","criterion_en":"Solving circumference equation for r = 7/2 cm"},{"step_no":2,"marks":1,"criterion_hi":"चतुर्थांश सूत्र द्वारा 77/8 cm² (= 9.625 cm²) प्राप्त करना","criterion_en":"Computing exact quadrant area 77/8 cm² with units"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000021-0012-4000-8000-000000000020', 'bseb-10-math', 'bseb-10-math-ch12', 'दीर्घ उत्तरीय (5 अंक): चाप, त्रिज्यखंड एवं वृत्तखंड (Ex 12.2 Q5)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2025',
    'त्रिज्या $21\text{ cm}$ वाले वृत्त का एक चाप केंद्र पर $60^\circ$ का कोण अंतरित करता है। ज्ञात कीजिए: (i) चाप की लंबाई, (ii) चाप द्वारा बनाए गए त्रिज्यखंड का क्षेत्रफल, (iii) संगत जीवा द्वारा बनाए गए वृत्तखंड का क्षेत्रफल।',
    'In a circle of radius $21\text{ cm}$, an arc subtends an angle of $60^\circ$ at the centre. Find: (i) the length of the arc, (ii) area of the sector formed by the arc, (iii) area of the segment formed by the corresponding chord.',
    NULL, NULL,
    '$r = 21\text{ cm}, \theta = 60^\circ$ के साथ $l$, त्रिज्यखंड और समबाहु त्रिभुज $\frac{\sqrt{3}}{4}r^2$ का प्रयोग करें।', 'Use $r = 21\text{ cm}, \theta = 60^\circ$ for arc length, sector area, and equilateral triangle $\frac{\sqrt{3}}{4}r^2$.',
    NULL, NULL,
    'दिया है: वृत्त की त्रिज्या $r = 21\text{ cm}$ तथा केंद्रीय कोण $\theta = 60^\circ$।

1. **(i) चाप की लंबाई ($l$):**
$$l = \frac{\theta}{360^\circ} \times 2\pi r = \frac{60}{360} \times 2 \times \frac{22}{7} \times 21 = \frac{1}{6} \times 132 = 22\text{ cm}$$
2. **(ii) त्रिज्यखंड का क्षेत्रफल ($A_{\text{sector}}$):**
$$A_{\text{sector}} = \frac{\theta}{360^\circ} \times \pi r^2 = \frac{60}{360} \times \frac{22}{7} \times 21 \times 21 = \frac{1}{6} \times 1386 = 231\text{ cm}^2$$
3. **संगत त्रिभुज $\triangle OAB$ का क्षेत्रफल:** चूँकि $OA = OB = 21\text{ cm}$ तथा $\angle AOB = 60^\circ$, अतः $\triangle OAB$ एक **समबाहु त्रिभुज** है:
$$A(\triangle OAB) = \frac{\sqrt{3}}{4}r^2 = \frac{\sqrt{3}}{4} \times 21 \times 21 = \frac{441\sqrt{3}}{4}\text{ cm}^2 \approx 190.95\text{ cm}^2$$
4. **(iii) लघु वृत्तखंड का क्षेत्रफल:**
$$A_{\text{segment}} = A_{\text{sector}} - A(\triangle OAB) = \left(231 - \frac{441\sqrt{3}}{4}\right)\text{ cm}^2 \approx 40.05\text{ cm}^2$$', 'Given: $r = 21\text{ cm}$ and $\theta = 60^\circ$.
1. **(i) Arc length:**
$$l = \frac{60}{360} \times 2 \times \frac{22}{7} \times 21 = 22\text{ cm}$$
2. **(ii) Sector area:**
$$A_{\text{sector}} = \frac{60}{360} \times \frac{22}{7} \times 21 \times 21 = 231\text{ cm}^2$$
3. **Triangle $\triangle OAB$ area:** Since $OA = OB = 21\text{ cm}$ and $\angle AOB = 60^\circ$, $\triangle OAB$ is **equilateral**:
$$A(\triangle OAB) = \frac{\sqrt{3}}{4}(21)^2 = \frac{441\sqrt{3}}{4}\text{ cm}^2 \approx 190.95\text{ cm}^2$$
4. **(iii) Minor segment area:**
$$A_{\text{segment}} = \left(231 - \frac{441\sqrt{3}}{4}\right)\text{ cm}^2 \approx 40.05\text{ cm}^2$$',
    $json$[{"cue_hi":"चाप l = (1/6) × 2π(21) = 22 cm","cue_en":"Arc l = 22 cm"},{"cue_hi":"त्रिज्यखंड = (1/6) × π(21)² = 231 cm²","cue_en":"Sector area = 231 cm²"},{"cue_hi":"60° ⇒ समबाहु △OAB = (√3/4)(441) cm²","cue_en":"60° ⇒ equilateral △OAB = (441√3)/4 cm²"},{"cue_hi":"वृत्तखंड = 231 − (441√3)/4 ≈ 40.05 cm²","cue_en":"Segment = 231 − (441√3)/4 ≈ 40.05 cm²"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"सही सूत्र से चाप की लंबाई l = 22 cm निकालना","criterion_en":"Computing exact arc length l = 22 cm"},{"step_no":2,"marks":1.5,"criterion_hi":"त्रिज्यखंड का क्षेत्रफल 231 cm² प्राप्त करना","criterion_en":"Computing exact sector area 231 cm²"},{"step_no":3,"marks":1.5,"criterion_hi":"△OAB को समबाहु सिद्ध कर उसका क्षेत्रफल 441√3/4 cm² निकालना","criterion_en":"Identifying equilateral △OAB and finding area 441√3/4 cm²"},{"step_no":4,"marks":1,"criterion_hi":"वृत्तखंड का क्षेत्रफल (231 − 441√3/4) cm² मात्रक सहित लिखना","criterion_en":"Writing final segment area with correct units"}]$json$::jsonb,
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
-- CHAPTER 13: BSEB-10-MATH-CH13 — Surface Areas and Volumes
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-math-ch13',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: पृष्ठीय क्षेत्रफल और आयतन (ठोस व छिन्नक)",
  "title_en": "30-Second Mindmap: Surface Areas & Volumes (Solids & Frustum)",
  "read_time_seconds": 30,
  "central_node": {
    "id": "m13-root",
    "label_hi": "ठोस आकृतियाँ (3D Solids)",
    "label_en": "3D Solids & Frustum",
    "subtitle_hi": "पृष्ठीय क्षेत्रफल (रंगना) · आयतन (भरना) · छिन्नक (बाल्टी)",
    "subtitle_en": "Surface Area (Painting) · Volume (Filling) · Frustum (Bucket)"
  },
  "branches": [
    {
      "id": "m13-b1",
      "label_hi": "1. मूल 3D ठोस (CSA, TSA, V)",
      "label_en": "1. Core 3D Solids",
      "color": "#1E3A8A",
      "formula_latex": "V_{\\text{cyl}} = \\pi r^2 h, \\quad V_{\\text{cone}} = \\frac{1}{3}\\pi r^2 h, \\quad V_{\\text{sph}} = \\frac{4}{3}\\pi r^3",
      "children": [
        {
          "id": "m13-b1a",
          "label_hi": "समान r, h वाले बेलन व शंकु के आयतन का अनुपात = 3 : 1",
          "label_en": "Cylinder : Cone volume (same r, h) = 3 : 1"
        },
        {
          "id": "m13-b1b",
          "label_hi": "गोला: TSA = 4πr² | अर्धगोला: CSA = 2πr², TSA = 3πr²",
          "label_en": "Sphere TSA = 4πr² | Hemisphere CSA = 2πr², TSA = 3πr²"
        }
      ]
    },
    {
      "id": "m13-b2",
      "label_hi": "2. ठोसों का संयोजन (Combination)",
      "label_en": "2. Combination of Solids",
      "color": "#047857",
      "children": [
        {
          "id": "m13-b2a",
          "label_hi": "पृष्ठीय क्षेत्रफल = केवल बाहर से दिखने वाले (छूने योग्य) पृष्ठों का योग!",
          "label_en": "Surface Area = Sum of ONLY exposed outer surfaces!"
        },
        {
          "id": "m13-b2b",
          "label_hi": "कुल आयतन = दोनों ठोसों के आयतनों का सीधा योग (V1 + V2)",
          "label_en": "Total Volume = Direct sum of individual volumes (V1 + V2)"
        }
      ]
    },
    {
      "id": "m13-b3",
      "label_hi": "3. ठोसों का रूपांतरण (Conversion)",
      "label_en": "3. Melting & Recasting",
      "color": "#B45309",
      "formula_latex": "V_{\\text{old}} = V_{\\text{new}} \\implies N = \\frac{V_{\\text{large}}}{V_{\\text{small}}}",
      "children": [
        {
          "id": "m13-b3a",
          "label_hi": "पिघलाकर नया आकार बनाने पर आयतन कभी नहीं बदलता!",
          "label_en": "Volume stays strictly conserved during melting/recasting!"
        },
        {
          "id": "m13-b3b",
          "label_hi": "कुएँ से निकली मिट्टी का आयतन = चबूतरे का आयतन (πr²h = L×B×H)",
          "label_en": "Earth dug from well = Platform volume (πr²h = L×B×H)"
        }
      ]
    },
    {
      "id": "m13-b4",
      "label_hi": "4. शंकु का छिन्नक (Frustum / बाल्टी)",
      "label_en": "4. Frustum of a Cone (Bucket)",
      "color": "#7C3AED",
      "formula_latex": "V = \\frac{1}{3}\\pi h(r_1^2 + r_2^2 + r_1 r_2), \\quad l = \\sqrt{h^2 + (r_1 - r_2)^2}",
      "children": [
        {
          "id": "m13-b4a",
          "label_hi": "वक्र पृष्ठ CSA = πl(r1 + r2)",
          "label_en": "Curved Surface Area CSA = πl(r1 + r2)"
        },
        {
          "id": "m13-b4b",
          "label_hi": "खुली बाल्टी का क्षेत्रफल = πl(r1 + r2) + πr2² (केवल निचली पेंदी!)",
          "label_en": "Open bucket area = πl(r1 + r2) + πr2² (bottom base only!)"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "math13-sec1-master-solids",
    "order": 1,
    "heading_hi": "1. छह मुख्य ठोस आकृतियाँ — पटना गोलघर से गाँव के कुएँ तक सूत्र याद करें",
    "heading_en": "1. Six Master 3D Solids — From Patna Golghar Dome to Village Wells",
    "analogy_hi": "गणित को अपने चारों ओर देखिए: **चॉक का डिब्बा** घनाभ है, **पासा (Ludo Dice)** घन है, **गाँव का कुआँ या बिजली का खंभा** बेलन है, **जन्मदिन की टोपी** शंकु है, **क्रिकेट की गेंद** गोला है, और **पटना गोलघर का विशाल गुंबद (या कटोरा)** अर्धगोला है! बस एक बात हमेशा याद रखें: **पृष्ठीय क्षेत्रफल (cm²)** का मतलब है \"बाहर से रंगने/पेंट करने का खर्च\", और **आयतन (cm³)** का मतलब है \"अंदर कितना पानी या अनाज भरेगा\"!",
    "analogy_en": "See 3D geometry all around Bihar: a **chalk box** is a cuboid, a **ludo die** is a cube, a **village well** is a cylinder, a **birthday cap** is a cone, a **cricket ball** is a sphere, and **Patna Golghar’s dome** is a hemisphere! Always remember: **Surface Area (cm²)** = outer paint; **Volume (cm³)** = inner water capacity!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "सभी 6 ठोस आकृतियों की मास्टर सूत्र तालिका (BSEB 100% अनिवार्य)",
      "title_en": "Master Formula Table for All 6 3D Solids (BSEB Essential)",
      "headers_hi": [
        "ठोस आकृति",
        "वक्र / पार्श्व पृष्ठ (CSA)",
        "संपूर्ण पृष्ठ (TSA)",
        "आयतन (Volume)"
      ],
      "headers_en": [
        "3D Solid",
        "Curved / Lateral SA",
        "Total Surface Area",
        "Volume"
      ],
      "rows": [
        {
          "cells_hi": [
            "घन (Cube, भुजा a)",
            "4a²",
            "6a² (विकर्ण = a√3)",
            "a³"
          ],
          "cells_en": [
            "Cube (edge a)",
            "4a²",
            "6a² (diagonal: a√3)",
            "a³"
          ]
        },
        {
          "cells_hi": [
            "घनाभ (Cuboid: l, b, h)",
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
            "लंबवृत्तीय बेलन (Cylinder: r, h)",
            "2πrh",
            "2πr(h + r)",
            "πr²h"
          ],
          "cells_en": [
            "Right Cylinder (r, h)",
            "2πrh",
            "2πr(h + r)",
            "πr²h"
          ]
        },
        {
          "cells_hi": [
            "शंकु (Cone: r, h, l = √(r²+h²))",
            "πrl",
            "πr(l + r)",
            "(1/3)πr²h"
          ],
          "cells_en": [
            "Cone (r, h, l = √(r²+h²))",
            "πrl",
            "πr(l + r)",
            "(1/3)πr²h"
          ]
        },
        {
          "cells_hi": [
            "गोला (Sphere, त्रिज्या r)",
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
            "अर्धगोला (Hemisphere, r)",
            "2πr²",
            "3πr² (ऊपरी वृत्त सहित!)",
            "(2/3)πr³"
          ],
          "cells_en": [
            "Hemisphere (radius r)",
            "2πr²",
            "3πr² (includes flat top!)",
            "(2/3)πr³"
          ]
        }
      ]
    },
    "concept_md_hi": "### BSEB OMR के 3 सबसे अधिक पूछे जाने वाले संबंध\n1. **अर्धगोले का TSA = $3\\pi r^2$:** आधा गोला काटने पर बाहरी गोल भाग $= 2\\pi r^2$, और ऊपर का नया गोल सपाट वृत्त $= \\pi r^2$, इसलिए कुल पृष्ठ $= 3\\pi r^2$!\n2. **शंकु की तिर्यक ऊँचाई ($l$):** पाइथागोरस से:\n$$l = \\sqrt{r^2 + h^2}$$\n3. **बेलन, अर्धगोला और शंकु का अनुपात:** यदि तीनों की त्रिज्या $r$ और ऊँचाई $h = r$ समान हो, तो उनके आयतनों का अनुपात:\n$$\\pi r^3 : \\frac{2}{3}\\pi r^3 : \\frac{1}{3}\\pi r^3 = 3 : 2 : 1$$\n(याद रखें: 3 शंकु भरकर डालने से 1 बेलन पूरा भर जाता है!)",
    "concept_md_en": "### 3 Highest-Yield BSEB OMR Relations\n1. **Hemisphere TSA = $3\\pi r^2$:** Curved dome ($2\\pi r^2$) + flat circular face ($\\pi r^2$).\n2. **Cone Slant Height:** $l = \\sqrt{r^2 + h^2}$.\n3. **Cylinder : Hemisphere : Cone Volume Ratio** (equal radius $r$ and height $h = r$):\n$$3 : 2 : 1$$",
    "exam_tip_hi": "OMR में \"अर्धगोले का संपूर्ण पृष्ठीय क्षेत्रफल\" देखते ही **$3\\pi r^2$** चुनें, और \"वक्र पृष्ठीय क्षेत्रफल\" देखते ही **$2\\pi r^2$** चुनें!",
    "exam_tip_en": "In OMR: Total Surface Area of solid hemisphere is **$3\\pi r^2$**; Curved Surface Area is **$2\\pi r^2$**!",
    "glossary_terms": [
      {
        "term_hi": "तिर्यक ऊँचाई",
        "term_en": "Slant Height",
        "pronunciation_hi": "तिर्-यक ऊँ-चाई",
        "definition_hi": "शंकु के शीर्ष से आधार की परिधि तक की तिरछी दूरी $l = \\sqrt{r^2 + h^2}$।",
        "definition_en": "Slanted distance from a cone’s apex to its circular rim: $l = \\sqrt{r^2 + h^2}$."
      },
      {
        "term_hi": "वक्र पृष्ठीय क्षेत्रफल",
        "term_en": "Curved Surface Area (CSA)",
        "pronunciation_hi": "व-क्र पृष्-ठीय क्षे-त्र-फल",
        "definition_hi": "बेलन, शंकु या अर्धगोले के केवल घुमावदार बाहरी पृष्ठ का क्षेत्रफल (चपटे सिरों को छोड़कर)।",
        "definition_en": "Area of only the curved lateral outer surface, excluding flat circular ends."
      }
    ],
    "quick_check": {
      "q_hi": "यदि किसी अर्धगोले की त्रिज्या $7\\text{ cm}$ है, तो उसका संपूर्ण पृष्ठीय क्षेत्रफल क्या होगा?",
      "q_en": "Find the total surface area of a solid hemisphere of radius $7\\text{ cm}$.",
      "answer_hi": "$\\text{TSA} = 3\\pi r^2 = 3 \\times \\frac{22}{7} \\times 7 \\times 7 = 462\\text{ cm}^2$।",
      "answer_en": "$\\text{TSA} = 3 \\times \\frac{22}{7} \\times 49 = 462\\text{ cm}^2$."
    }
  },
  {
    "id": "math13-sec2-combination",
    "order": 2,
    "heading_hi": "2. ठोसों का संयोजन — दवा का कैप्सूल, लट्टू खिलौना और सर्कस का तंबू",
    "heading_en": "2. Combination of Solids — Medicine Capsule, Toy & Circus Tent",
    "analogy_hi": "जब दो $64\\text{ cm}^3$ के घनों (भुजा $4\\text{ cm}$) को सटाकर जोड़ा जाता है, तो जहाँ वे दोनों आपस में चिपकते हैं, वे **दोनों भीतरी दीवारें छिप जाती हैं**! इसलिए नए घनाभ की लंबाई $l = 4 + 4 = 8\\text{ cm}$ हो जाती है, जबकि $b = 4\\text{ cm}$ और $h = 4\\text{ cm}$ वही रहते हैं! इसी तरह **दवा के कैप्सूल** में बीच का बेलन + दोनों सिरों के अर्धगोले जुड़कर केवल वक्र पृष्ठ ($2\\pi rh + 4\\pi r^2$) बनाते हैं!",
    "analogy_en": "Glue two $4\\text{ cm}$ cubes face-to-face: the two touching inner faces vanish! You get a cuboid of $8 \\times 4 \\times 4\\text{ cm}$. Similarly, for a **medicine capsule** (cylinder + two hemispheres), total surface area counts ONLY the exposed curved parts ($2\\pi rh + 4\\pi r^2$)!",
    "visual_diagram": {
      "type": "FORMULA_CARD",
      "title_hi": "संयोजित ठोसों के 4 प्रसिद्ध NCERT मॉडल सूत्र",
      "title_en": "4 Classic Combined-Solid NCERT Models",
      "formulas": [
        {
          "latex": "\\text{Capsule SA} = 2\\pi r h_{\\text{cyl}} + 2(2\\pi r^2) = 2\\pi r(h_{\\text{cyl}} + 2r)",
          "meaning_hi": "दवा का कैप्सूल (बेलन + 2 अर्धगोले); बेलन की लंबाई = कुल लंबाई − 2r",
          "meaning_en": "Medicine capsule (cylinder + 2 hemispheres); cylinder length = L − 2r",
          "example_hi": "Ex 13.1 Q6: L = 14 mm, d = 5 mm ⇒ SA = 220 mm²",
          "example_en": "Ex 13.1 Q6: L = 14 mm, d = 5 mm ⇒ SA = 220 mm²"
        },
        {
          "latex": "\\text{Toy SA} = \\pi r l + 2\\pi r^2 = \\pi r(l + 2r)",
          "meaning_hi": "अर्धगोले पर रखा शंकु (खिलौना / आइसक्रीम कोन); शंकु ऊँचाई = H − r",
          "meaning_en": "Cone mounted on a hemisphere (toy); cone height = H − r",
          "example_hi": "Ex 13.1 Q3: r = 3.5, H = 15.5 ⇒ h = 12, l = 12.5 ⇒ SA = 214.5 cm²",
          "example_en": "Ex 13.1 Q3: r = 3.5, H = 15.5 ⇒ SA = 214.5 cm²"
        },
        {
          "latex": "\\text{Tent Canvas} = 2\\pi r h + \\pi r l = \\pi r(2h + l)",
          "meaning_hi": "बेलनाकार आधार पर शंक्वाकार तंबू (फर्श पर कैनवास नहीं लगता!)",
          "meaning_en": "Conical top on cylindrical tent (no canvas on ground!)",
          "example_hi": "Ex 13.1 Q7: r = 2 m, h = 2.1 m, l = 2.8 m ⇒ Canvas = 44 m²",
          "example_en": "Ex 13.1 Q7: Canvas = 44 m², cost @ Rs 500/m² = Rs 22,000"
        },
        {
          "latex": "\\text{Scooped Cube SA} = 6a^2 - \\pi r^2 + 2\\pi r^2 = 6a^2 + \\pi r^2",
          "meaning_hi": "घन पर अर्धगोला रखने या खोदकर निकालने पर हमेशा +πr² जुड़ता है!",
          "meaning_en": "Adding OR scooping a hemisphere on a cube BOTH add +πr²!",
          "example_hi": "Ex 13.1 Q4: a = 7, r = 3.5 ⇒ 294 + 38.5 = 332.5 cm²",
          "example_en": "Ex 13.1 Q4: a = 7, r = 3.5 ⇒ 332.5 cm²"
        }
      ]
    },
    "concept_md_hi": "### प्रसिद्ध हल: NCERT Ex 13.1 Q1 (दो घनों को जोड़कर बना घनाभ — हर 2 साल में BSEB 2M!)\n**प्रश्न:** दो घनों, जिनमें से प्रत्येक का आयतन $64\\text{ cm}^3$ है, के संलग्न फलकों को मिलाकर एक घनाभ बनाया जाता है। इससे प्राप्त घनाभ का पृष्ठीय क्षेत्रफल ज्ञात कीजिए।\n\n**हल:**\n1. प्रत्येक घन का आयतन $a^3 = 64 \\implies a = 4\\text{ cm}$।\n2. दोनों घनों को सटाकर रखने पर नए घनाभ की विमाएँ: $l = 4 + 4 = 8\\text{ cm}$, $b = 4\\text{ cm}$, $h = 4\\text{ cm}$।\n3. घनाभ का संपूर्ण पृष्ठीय क्षेत्रफल:\n$$\\text{TSA} = 2(lb + bh + hl) = 2(8 \\times 4 + 4 \\times 4 + 4 \\times 8) = 2(32 + 16 + 32) = 2(80) = 160\\text{ cm}^2$$",
    "concept_md_en": "### Classic Solution: NCERT Ex 13.1 Q1 (Two Joined Cubes)\n- Each cube has $a^3 = 64 \\implies a = 4\\text{ cm}$.\n- Joined cuboid dimensions: $l = 8\\text{ cm}, b = 4\\text{ cm}, h = 4\\text{ cm}$.\n- $\\text{TSA} = 2(32 + 16 + 32) = 160\\text{ cm}^2$.",
    "exam_tip_hi": "बड़ा रहस्य: जब किसी लकड़ी के घन में से अर्धगोला **खोदकर निकाला** जाता है, तो आयतन घटता है ($a^3 - \\frac{2}{3}\\pi r^3$) लेकिन **पृष्ठीय क्षेत्रफल बढ़ता है ($6a^2 + \\pi r^2$)** क्योंकि भीतर एक नया कटोरा पृष्ठ खुल जाता है!",
    "exam_tip_en": "Big insight: Scooping a hemisphere out of a wooden cube reduces volume ($a^3 - \\frac{2}{3}\\pi r^3$) but **increases surface area ($6a^2 + \\pi r^2$)** because the hollow inner dome is exposed!",
    "glossary_terms": [
      {
        "term_hi": "ठोसों का संयोजन",
        "term_en": "Combination of Solids",
        "pronunciation_hi": "ठो-सों का सं-यो-जन",
        "definition_hi": "दो या अधिक मूल 3D आकृतियों को जोड़कर बनी नई वस्तु (जैसे कैप्सूल, गुलाब जामुन, रॉकेट)।",
        "definition_en": "Composite 3D object built by joining elementary solids (capsule, gulab jamun, rocket)."
      },
      {
        "term_hi": "संलग्न फलक",
        "term_en": "Adjacent Joining Face",
        "pronunciation_hi": "सं-लग्-न फ-लक",
        "definition_hi": "दो ठोसों को जोड़ने पर भीतर छिप जाने वाली उभयनिष्ठ सतह जिसे पृष्ठीय क्षेत्रफल में नहीं जोड़ा जाता।",
        "definition_en": "Shared face hidden inside when two solids are joined, excluded from outer surface area."
      }
    ],
    "quick_check": {
      "q_hi": "यदि $27\\text{ cm}^3$ आयतन वाले दो घनों को आपस में जोड़कर एक घनाभ बनाया जाए, तो घनाभ का पृष्ठीय क्षेत्रफल क्या होगा?",
      "q_en": "Two cubes each of volume $27\\text{ cm}^3$ are joined end-to-end. Find the surface area of the resulting cuboid.",
      "answer_hi": "$a = 3\\text{ cm} \\implies l = 6, b = 3, h = 3 \\implies 2(18 + 9 + 18) = 90\\text{ cm}^2$।",
      "answer_en": "$a = 3\\text{ cm} \\implies l = 6, b = 3, h = 3 \\implies 2(45) = 90\\text{ cm}^2$."
    }
  },
  {
    "id": "math13-sec3-conversion",
    "order": 3,
    "heading_hi": "3. ठोसों का रूपांतरण (पिघलाना और कुआँ खोदना — आयतन संरक्षण का नियम)",
    "heading_en": "3. Conversion of Solids (Melting & Digging Wells — Volume Conservation)",
    "analogy_hi": "सोचिए आपके हाथ में **मिट्टी या गुँथे हुए आटे की एक गोल लोई** है। आप उसे बेलकर लंबा **बेलन (रोटी की बत्ती)** बनाएँ या छोटी-छोटी **10 गोलियाँ** बनाएँ — आटे की कुल मात्रा (**आयतन**) रत्ती भर भी नहीं बदलती! इसी तरह गाँव में जब **कुआँ** खोदा जाता है, तो कुएँ से निकली बेलनाकार मिट्टी ($\\pi r^2 h$) से बना आयताकार चबूतरा ($L \\times B \\times H$) ठीक बराबर आयतन का होता है!",
    "analogy_en": "Roll a lump of clay from a sphere into a long wire or 10 tiny balls — the amount of clay (**Volume**) never changes! Similarly, earth dug from a cylindrical village well ($\\pi r^2 h$) exactly equals the volume of the rectangular platform ($L \\times B \\times H$) built from it!",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "रूपांतरण (Conversion) प्रश्न 10 सेकंड में हल करने का तरीका",
      "title_en": "Fast Workflow for Any Solid-Conversion Problem",
      "direction": "TB",
      "steps": [
        {
          "id": "m13s1",
          "label_hi": "चरण 1: पुराने और नए ठोस के आयतन बराबर रखें",
          "label_en": "Step 1: Equate Old Volume = New Volume",
          "detail_hi": "पिघलाना / खोदना / भरना ⇒ V(पुराना) = V(नया) या N × V(छोटा)।",
          "detail_en": "Melting/digging/recasting ⇒ V(old) = V(new) or N × V(small).",
          "accent": "indigo"
        },
        {
          "id": "m13s2",
          "label_hi": "चरण 2: दोनों तरफ से π को सीधे काट दें!",
          "label_en": "Step 2: Cancel π from Both Sides First!",
          "detail_hi": "π = 22/7 कभी पहले न रखें — दोनों तरफ से π कटने पर गणना 10 गुना आसान हो जाती है!",
          "detail_en": "Never plug in 22/7 early — cancelling π first saves massive arithmetic!",
          "accent": "amber"
        },
        {
          "id": "m13s3",
          "label_hi": "चरण 3: अज्ञात विमा (h, r या संख्या N) निकालें",
          "label_en": "Step 3: Solve for Unknown Height h, Radius r, or Count N",
          "detail_hi": "उदाहरण: (4/3)π(4.2)³ = π(6)²h ⇒ h = 2.74 cm।",
          "detail_en": "Example: (4/3)π(4.2)³ = π(6)²h ⇒ h = 2.74 cm.",
          "accent": "emerald"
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
        }
      ]
    },
    "concept_md_hi": "### प्रसिद्ध हल: NCERT Ex 13.3 Q2 (तीन गोलों को पिघलाकर 1 बड़ा गोला बनाना)\n**प्रश्न:** क्रमशः $6\\text{ cm}$, $8\\text{ cm}$ और $10\\text{ cm}$ त्रिज्याओं वाले धातु के तीन ठोस गोलों को पिघलाकर एक बड़ा ठोस गोला बनाया जाता है। बड़े गोले की त्रिज्या ज्ञात कीजिए।\n\n**हल:**\n$$\\frac{4}{3}\\pi R^3 = \\frac{4}{3}\\pi (6^3 + 8^3 + 10^3)$$\nदोनों ओर से $\\frac{4}{3}\\pi$ काटने पर:\n$$R^3 = 216 + 512 + 1000 = 1728 = 12^3 \\implies R = 12\\text{ cm}$$\n(याद रखें: $6^3 + 8^3 + 10^3 = 12^3$ बिहार बोर्ड का सबसे प्रसिद्ध OMR प्रश्न है!)",
    "concept_md_en": "### Classic Solution: NCERT Ex 13.3 Q2 (Melting 3 Spheres into 1)\n$$\\frac{4}{3}\\pi R^3 = \\frac{4}{3}\\pi(6^3 + 8^3 + 10^3) \\implies R^3 = 216 + 512 + 1000 = 1728 \\implies R = 12\\text{ cm}$$",
    "exam_tip_hi": "यदि एक गोले की त्रिज्या को $2$ गुना कर दें, तो पृष्ठ क्षेत्रफल $2^2 = 4$ गुना और आयतन $2^3 = 8$ गुना हो जाता है!",
    "exam_tip_en": "Scaling radius by $k$ multiplies surface area by $k^2$ and volume by $k^3$ (e.g., doubling $r$ makes volume $8\\times$)!",
    "glossary_terms": [
      {
        "term_hi": "आयतन संरक्षण",
        "term_en": "Volume Conservation",
        "pronunciation_hi": "आ-य-तन सं-रक्-षण",
        "definition_hi": "किसी ठोस को पिघलाकर दूसरे आकार में ढालने पर उसका कुल आयतन अपरिवर्तित रहना।",
        "definition_en": "Invariance of total volume when a solid is melted and recast into another shape."
      },
      {
        "term_hi": "वलयाकार चबूतरा",
        "term_en": "Circular Embankment",
        "pronunciation_hi": "व-लया-कार च-बू-त-रा",
        "definition_hi": "कुएँ के चारों ओर फैलाकर बनाया गया खोखले बेलन जैसा बाँध जिसका आयतन $\\pi(R^2 - r^2)H$ होता है।",
        "definition_en": "Hollow cylindrical ring embankment around a well with volume $\\pi(R^2 - r^2)H$."
      }
    ],
    "quick_check": {
      "q_hi": "$6\\text{ cm}, 8\\text{ cm}, 10\\text{ cm}$ त्रिज्या के तीन गोलों को पिघलाकर बने बड़े गोले की त्रिज्या क्या होगी?",
      "q_en": "Three spheres of radii $6\\text{ cm}, 8\\text{ cm}, 10\\text{ cm}$ are melted into one sphere. Find its radius.",
      "answer_hi": "$R = \\sqrt[3]{216 + 512 + 1000} = \\sqrt[3]{1728} = 12\\text{ cm}$।",
      "answer_en": "$R = \\sqrt[3]{1728} = 12\\text{ cm}$."
    }
  },
  {
    "id": "math13-sec4-frustum",
    "order": 4,
    "heading_hi": "4. शंकु का छिन्नक (Frustum — पानी का गिलास व बाल्टी) — 5-अंकीय BSEB ब्रह्मास्त्र!",
    "heading_en": "4. Frustum of a Cone (Bucket & Drinking Glass) — 5-Mark BSEB Powerhouse!",
    "analogy_hi": "अपने घर की **प्लास्टिक की बाल्टी** या **स्टील का पानी पीने का गिलास** हाथ में लीजिए! यदि एक पूरे शंकु (आइसक्रीम कोन) की नोक को आधार के समांतर काटकर हटा दें, तो जो नीचे का बचा हुआ भाग (ऊपर चौड़ा वृत्त $r_1$, नीचे सँकरा वृत्त $r_2$) मिलता है — वही **शंकु का छिन्नक (Frustum of a Cone)** है! ध्यान रहे: गिलास या बाल्टी ऊपर से **खुली** होती है, इसलिए उसमें चादर का क्षेत्रफल निकालते समय केवल **नीचे की पेंदी ($\\pi r_2^2$)** जोड़ते हैं, ऊपरी ढक्कन नहीं!",
    "analogy_en": "Pick up a **drinking glass or household bucket**! Slice off the pointed tip of a cone parallel to its base — the remaining lower part (wide rim radius $r_1$, narrow base radius $r_2$) is a **Frustum of a Cone**! Remember: an open bucket needs metal sheet for the curved wall plus ONLY the **bottom base ($\\pi r_2^2$)**!",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "शंकु का छिन्नक (बाल्टी / गिलास) — r1, r2, h एवं तिर्यक ऊँचाई l",
      "title_en": "Frustum of a Cone (Bucket) — Upper Radius r1, Lower r2, Height h, Slant l",
      "caption_hi": "लंबवत ऊँचाई h और त्रिज्याओं के अंतर (r1 − r2) से समकोण त्रिभुज बनता है ⇒ l = √(h² + (r1 − r2)²)।",
      "caption_en": "Vertical height h and radius difference (r1 − r2) form a right triangle ⇒ l = √(h² + (r1 − r2)²).",
      "viewBox": "0 0 600 280",
      "elements": [
        {
          "kind": "ellipse",
          "cx": 290,
          "cy": 65,
          "rx": 120,
          "ry": 22,
          "fill": "#DBEAFE",
          "stroke": "#1E3A8A",
          "strokeWidth": 2.5
        },
        {
          "kind": "ellipse",
          "cx": 290,
          "cy": 220,
          "rx": 70,
          "ry": 15,
          "fill": "#EFF6FF",
          "stroke": "#1E3A8A",
          "strokeWidth": 2.5
        },
        {
          "kind": "line",
          "x1": 170,
          "y1": 65,
          "x2": 220,
          "y2": 220,
          "stroke": "#1E3A8A",
          "strokeWidth": 3
        },
        {
          "kind": "line",
          "x1": 410,
          "y1": 65,
          "x2": 360,
          "y2": 220,
          "stroke": "#1E3A8A",
          "strokeWidth": 3
        },
        {
          "kind": "line",
          "x1": 290,
          "y1": 65,
          "x2": 410,
          "y2": 65,
          "stroke": "#D97706",
          "strokeWidth": 2.5
        },
        {
          "kind": "line",
          "x1": 290,
          "y1": 220,
          "x2": 360,
          "y2": 220,
          "stroke": "#059669",
          "strokeWidth": 2.5
        },
        {
          "kind": "line",
          "x1": 290,
          "y1": 65,
          "x2": 290,
          "y2": 220,
          "stroke": "#DC2626",
          "strokeWidth": 2.2,
          "dashed": true
        },
        {
          "kind": "line",
          "x1": 360,
          "y1": 65,
          "x2": 360,
          "y2": 220,
          "stroke": "#7C3AED",
          "strokeWidth": 2,
          "dashed": true
        },
        {
          "kind": "label",
          "x": 350,
          "y": 54,
          "text_hi": "ऊपरी त्रिज्या r1",
          "text_en": "Top Radius r1",
          "fill": "#D97706",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 325,
          "y": 248,
          "text_hi": "निचली त्रिज्या r2",
          "text_en": "Bottom Radius r2",
          "fill": "#059669",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 278,
          "y": 148,
          "text_hi": "ऊँचाई h",
          "text_en": "Height h",
          "fill": "#DC2626",
          "fontSize": 13,
          "anchor": "end",
          "bold": true
        },
        {
          "kind": "label",
          "x": 405,
          "y": 148,
          "text_hi": "तिर्यक ऊँचाई l",
          "text_en": "Slant Height l",
          "fill": "#1E3A8A",
          "fontSize": 13,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "label",
          "x": 386,
          "y": 83,
          "text_hi": "r1 − r2",
          "text_en": "r1 − r2",
          "fill": "#7C3AED",
          "fontSize": 11,
          "anchor": "middle",
          "bold": true
        }
      ]
    },
    "concept_md_hi": "### शंकु के छिन्नक के चारों अनिवार्य सूत्र (अध्याय 13.4)\n1. **तिर्यक ऊँचाई ($l$):**\n$$l = \\sqrt{h^2 + (r_1 - r_2)^2}$$\n2. **छिन्नक का आयतन (धारिता / Capacity):**\n$$V = \\frac{1}{3}\\pi h\\left(r_1^2 + r_2^2 + r_1 r_2\\right)$$\n3. **वक्र पृष्ठीय क्षेत्रफल (CSA):**\n$$\\text{CSA} = \\pi l(r_1 + r_2)$$\n4. **संपूर्ण पृष्ठीय क्षेत्रफल (बंद छिन्नक):**\n$$\\text{TSA} = \\pi l(r_1 + r_2) + \\pi r_1^2 + \\pi r_2^2$$\n*(नोट: यदि बाल्टी ऊपर से खुली हो, तो क्षेत्रफल $= \\pi l(r_1 + r_2) + \\pi r_2^2$। और $1\\text{ litre} = 1000\\text{ cm}^3$!)*",
    "concept_md_en": "### All 4 Essential Formulas of a Frustum (Ex 13.4)\n1. **Slant height:** $l = \\sqrt{h^2 + (r_1 - r_2)^2}$\n2. **Volume:** $V = \\frac{1}{3}\\pi h(r_1^2 + r_2^2 + r_1 r_2)$\n3. **CSA:** $\\pi l(r_1 + r_2)$\n4. **TSA (Closed):** $\\pi l(r_1 + r_2) + \\pi r_1^2 + \\pi r_2^2$ (For an open bucket, include only bottom base $\\pi r_2^2$; remember $1\\text{ litre} = 1000\\text{ cm}^3$!)",
    "exam_tip_hi": "शंकु और छिन्नक की तुलना से सूत्र कभी नहीं भूलेंगे: जहाँ शंकु में $r^2$ था वहाँ छिन्नक में $(r_1^2 + r_2^2 + r_1 r_2)$, और जहाँ $r$ था वहाँ $(r_1 + r_2)$ आता है!",
    "exam_tip_en": "Memory bridge from cone to frustum: replace $r^2$ with $(r_1^2 + r_2^2 + r_1 r_2)$ in Volume, and $r$ with $(r_1 + r_2)$ in CSA!",
    "glossary_terms": [
      {
        "term_hi": "शंकु का छिन्नक",
        "term_en": "Frustum of a Cone",
        "pronunciation_hi": "शं-कु का छिन्-नक",
        "definition_hi": "शंकु के आधार के समांतर तल से ऊपरी छोटा शंकु काटने पर बचा हुआ बाल्टी जैसा भाग।",
        "definition_en": "Bucket-shaped lower portion remaining after slicing the top of a cone parallel to its base."
      },
      {
        "term_hi": "धारिता",
        "term_en": "Capacity (Litres)",
        "pronunciation_hi": "धा-रि-ता",
        "definition_hi": "किसी बर्तन या बाल्टी में समाने वाले द्रव (दूध/पानी) का आयतन ($1\\text{ litre} = 1000\\text{ cm}^3$)।",
        "definition_en": "Liquid volume held by a container ($1\\text{ litre} = 1000\\text{ cm}^3$)."
      }
    ],
    "quick_check": {
      "q_hi": "एक पानी के गिलास (छिन्नक) की ऊँचाई $14\\text{ cm}$ और दोनों सिरों के व्यास $4\\text{ cm}$ व $2\\text{ cm}$ हैं। इसकी धारिता ($\\text{cm}^3$ में) ज्ञात करें।",
      "q_en": "A drinking glass (frustum) has height $14\\text{ cm}$ and end diameters $4\\text{ cm}$ and $2\\text{ cm}$. Find its capacity in $\\text{cm}^3$.",
      "answer_hi": "$r_1 = 2, r_2 = 1 \\implies V = \\frac{1}{3} \\times \\frac{22}{7} \\times 14 (4 + 1 + 2) = \\frac{44}{3} \\times 7 = \\frac{308}{3} = 102\\frac{2}{3}\\text{ cm}^3$।",
      "answer_en": "$V = \\frac{1}{3} \\times \\frac{22}{7} \\times 14 \\times 7 = \\frac{308}{3} = 102\\frac{2}{3}\\text{ cm}^3$."
    }
  },
  {
    "id": "math13-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (NCERT/SCERT बिहार) प्रश्नावली 13.1–13.4 के संपूर्ण हल",
    "heading_en": "5. Complete NCERT/SCERT Bihar Exercises 13.1–13.4 Worked Reference",
    "analogy_hi": "अध्याय 13 की चारों प्रश्नावलियों (संयोजन, आयतन, रूपांतरण व छिन्नक) के सबसे महत्त्वपूर्ण बोर्ड प्रश्नों का सटीक समाधान नीचे दिया गया है।",
    "analogy_en": "Complete reference bank of high-frequency NCERT numericals across Exercises 13.1 through 13.4.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "NCERT प्रश्नावली 13.1–13.4 — संपूर्ण संख्यात्मक उत्तर तालिका",
      "title_en": "NCERT Exercises 13.1–13.4 — Master Worked Answers",
      "headers_hi": [
        "प्र. सं.",
        "प्रश्न सारांश",
        "मुख्य सूत्र / चरण",
        "सटीक अंतिम उत्तर"
      ],
      "headers_en": [
        "Q. No.",
        "Problem Summary",
        "Key Formula / Step",
        "Exact Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "Ex 13.1 Q1",
            "64 cm³ के 2 घन सटाकर बना घनाभ",
            "a = 4 ⇒ l=8, b=4, h=4; 2(lb+bh+hl)",
            "160 cm²"
          ],
          "cells_en": [
            "Ex 13.1 Q1",
            "Two 64 cm³ cubes joined into cuboid",
            "l=8, b=4, h=4; 2(32+16+32)",
            "160 cm²"
          ]
        },
        {
          "cells_hi": [
            "Ex 13.1 Q2",
            "अर्धगोले (d=14) पर खोखला बेलन (कुल H=13)",
            "r=7, h=6; 2πr(h + r) = 44 × 13",
            "572 cm²"
          ],
          "cells_en": [
            "Ex 13.1 Q2",
            "Hollow cylinder on hemisphere (d=14, H=13)",
            "r=7, h=6; 2πr(h+r)",
            "572 cm²"
          ]
        },
        {
          "cells_hi": [
            "Ex 13.1 Q6",
            "दवा का कैप्सूल (L=14 mm, d=5 mm)",
            "r=2.5, h=9; 2πr(9 + 5) = 220",
            "220 mm²"
          ],
          "cells_en": [
            "Ex 13.1 Q6",
            "Medicine capsule (L=14 mm, d=5 mm)",
            "r=2.5, h=9; 2πr(14)",
            "220 mm²"
          ]
        },
        {
          "cells_hi": [
            "Ex 13.2 Q1",
            "अर्धगोले (r=1) पर शंकु (h=1) का आयतन",
            "(2/3)π(1)³ + (1/3)π(1)²(1)",
            "π cm³"
          ],
          "cells_en": [
            "Ex 13.2 Q1",
            "Cone (h=1) on hemisphere (r=1) volume",
            "(2/3)π + (1/3)π",
            "π cm³"
          ]
        },
        {
          "cells_hi": [
            "Ex 13.2 Q3",
            "45 गुलाब जामुन में 30% चाशनी (L=5, d=2.8)",
            "1 का V = 25.05 cm³; 45 × 0.30",
            "338 cm³ (लगभग)"
          ],
          "cells_en": [
            "Ex 13.2 Q3",
            "Syrup (30%) in 45 gulab jamuns",
            "Each V = 25.05 cm³ × 45 × 0.3",
            "338 cm³ (approx)"
          ]
        },
        {
          "cells_hi": [
            "Ex 13.3 Q2",
            "6, 8, 10 cm गोलों से बना 1 बड़ा गोला",
            "R³ = 216 + 512 + 1000 = 1728",
            "R = 12 cm"
          ],
          "cells_en": [
            "Ex 13.3 Q2",
            "3 spheres (6, 8, 10 cm) melted into 1",
            "R³ = 1728",
            "R = 12 cm"
          ]
        },
        {
          "cells_hi": [
            "Ex 13.3 Q3",
            "20 m गहरा, 7 m व्यास कुआँ ⇒ 22×14 चबूतरा",
            "π(3.5)²(20) = 22 × 14 × H",
            "H = 2.5 m"
          ],
          "cells_en": [
            "Ex 13.3 Q3",
            "Well (d=7, h=20 m) → 22×14 m platform",
            "770 = 308 H",
            "H = 2.5 m"
          ]
        },
        {
          "cells_hi": [
            "Ex 13.4 Q1",
            "गिलास छिन्नक (h=14, d1=4, d2=2)",
            "(1/3)(22/7)(14)(4 + 1 + 2)",
            "308/3 = 102⅔ cm³"
          ],
          "cells_en": [
            "Ex 13.4 Q1",
            "Glass frustum (h=14, d1=4, d2=2)",
            "(1/3)(22/7)(14)(7)",
            "102⅔ cm³"
          ]
        },
        {
          "cells_hi": [
            "Ex 13.4 Q2",
            "छिन्नक l=4 cm, परिधियाँ 18 व 6 cm ⇒ CSA",
            "CSA = ½(C1 + C2) × l = ½(24)(4)",
            "48 cm²"
          ],
          "cells_en": [
            "Ex 13.4 Q2",
            "Frustum l=4 cm, perimeters 18 & 6 cm ⇒ CSA",
            "½(18 + 6) × 4",
            "48 cm²"
          ]
        },
        {
          "cells_hi": [
            "Ex 13.4 Q4",
            "दूध की बाल्टी (h=16, r1=20, r2=8, π=3.14)",
            "V = 10.45 L (रु 209); चादर = 1959.36 cm²",
            "दूध रु 209; चादर रु 156.75"
          ],
          "cells_en": [
            "Ex 13.4 Q4",
            "Milk bucket frustum (h=16, r1=20, r2=8)",
            "V = 10.45 L; Sheet = 1959.36 cm²",
            "Milk Rs 209; Sheet Rs 156.75"
          ]
        }
      ]
    },
    "concept_md_hi": "### संपूर्ण हल: NCERT Ex 13.4 Q2 (परिधियों से छिन्नक का वक्र पृष्ठ — 2M सुपरहिट)\n**प्रश्न:** एक शंकु के छिन्नक की तिर्यक ऊँचाई $4\\text{ cm}$ है तथा इसके वृत्तीय सिरों की परिधियाँ $18\\text{ cm}$ और $6\\text{ cm}$ हैं। इस छिन्नक का वक्र पृष्ठीय क्षेत्रफल ज्ञात कीजिए।\n\n**हल:**\n- दिया है: $2\\pi r_1 = 18 \\implies \\pi r_1 = 9\\text{ cm}$ तथा $2\\pi r_2 = 6 \\implies \\pi r_2 = 3\\text{ cm}$।\n- छिन्नक का वक्र पृष्ठीय क्षेत्रफल:\n$$\\text{CSA} = \\pi(r_1 + r_2)l = (\\pi r_1 + \\pi r_2)l = (9 + 3) \\times 4 = 12 \\times 4 = 48\\text{ cm}^2$$\n(यहाँ $\\pi$ का मान रखने की भी ज़रूरत नहीं पड़ी!)",
    "concept_md_en": "### Complete Solution: NCERT Ex 13.4 Q2 (Circumference Shortcut)\n- Given $2\\pi r_1 = 18 \\implies \\pi r_1 = 9$ and $2\\pi r_2 = 6 \\implies \\pi r_2 = 3$.\n- $\\text{CSA} = (\\pi r_1 + \\pi r_2)l = (9 + 3) \\times 4 = 48\\text{ cm}^2$.",
    "exam_tip_hi": "Ex 13.3 Q3 (कुआँ और चबूतरा) में व्यास $7\\text{ m}$ से त्रिज्या $r = \\frac{7}{2}\\text{ m}$ लें — $7$ सीधे न रखें! इससे $\\pi r^2 h = \\frac{22}{7} \\times \\frac{7}{2} \\times \\frac{7}{2} \\times 20 = 770\\text{ m}^3$ और $H = \\frac{770}{308} = 2.5\\text{ m}$ चुटकी में आ जाता है!",
    "exam_tip_en": "In the well-to-platform problem (Ex 13.3 Q3), convert diameter $7\\text{ m}$ to radius $r = 3.5\\text{ m}$ cleanly so $V = 770\\text{ m}^3$ and $H = \\frac{770}{308} = 2.5\\text{ m}$!",
    "glossary_terms": [
      {
        "term_hi": "बेलनाकार पाइप प्रवाह",
        "term_en": "Cylindrical Pipe Water Flow",
        "pronunciation_hi": "बे-ल-ना-कार पा-इप प्र-वाह",
        "definition_hi": "पाइप से बहते पानी की चाल $v$ को समय $t$ से गुणा करने पर बेलनाकार जल-स्तंभ की लंबाई $h = v \\times t$ मिलती है।",
        "definition_en": "Water flowing at speed $v$ for time $t$ forms a cylinder of length $h = v \\times t$."
      },
      {
        "term_hi": "घन का विकर्ण",
        "term_en": "Diagonal of a Cube",
        "pronunciation_hi": "घ-न का वि-कर्-ण",
        "definition_hi": "भुजा $a$ वाले घन के अंदर रखी जा सकने वाली सबसे लंबी छड़ की लंबाई $= a\\sqrt{3}$।",
        "definition_en": "Longest rod fitting inside a cube of edge $a$, equal to $a\\sqrt{3}$."
      }
    ],
    "quick_check": {
      "q_hi": "एक शंकु के छिन्नक की तिर्यक ऊँचाई $5\\text{ cm}$ और वृत्तीय सिरों की परिधियाँ $20\\text{ cm}$ व $8\\text{ cm}$ हैं। इसका वक्र पृष्ठीय क्षेत्रफल क्या होगा?",
      "q_en": "A frustum has slant height $5\\text{ cm}$ and circular end perimeters $20\\text{ cm}$ and $8\\text{ cm}$. Find its CSA.",
      "answer_hi": "$\\text{CSA} = \\frac{20 + 8}{2} \\times 5 = 14 \\times 5 = 70\\text{ cm}^2$।",
      "answer_en": "$\\text{CSA} = \\frac{20 + 8}{2} \\times 5 = 70\\text{ cm}^2$."
    }
  },
  {
    "id": "math13-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड विगत वर्षों के प्रश्न (BSEB PYQ 2018–2025 मास्टर बैंक)",
    "heading_en": "6. Bihar Board Previous Years Questions (BSEB PYQ 2018–2025 Master Bank)",
    "analogy_hi": "बिहार बोर्ड में अध्याय 13 सबसे भारी-भरकम क्षेत्रमिति अध्याय है — हर साल **5–6 OMR प्रश्न** + **1–2 लघु उत्तरीय (2M)** + **1 दीर्घ उत्तरीय (5M छिन्नक/संयोजन)** प्रश्न निश्चित आते हैं!",
    "analogy_en": "Chapter 13 is the mensuration heavyweight in BSEB — expect **5–6 OMR MCQs**, **1–2 Short 2M**, and **1 Long 5M (Frustum/Combination)** every year!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB मैट्रिक परीक्षा (2018–2025) — अध्याय 13 PYQ मास्टर बैंक",
      "title_en": "BSEB Class 10 Board Exam (2018–2025) — Chapter 13 PYQ Archive",
      "headers_hi": [
        "वर्ष व प्रकार",
        "बोर्ड में पूछा गया प्रश्न",
        "त्वरित हल / उत्तर"
      ],
      "headers_en": [
        "Year & Type",
        "Actual Board Question",
        "Quick Solution / Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "2019, 2022, 2024 (OMR)",
            "दो गोलों के आयतनों का अनुपात 8 : 27 है। उनके पृष्ठीय क्षेत्रफलों का अनुपात होगा:",
            "r अनुपात = 2 : 3 ⇒ क्षेत्रफल = 2² : 3² = 4 : 9"
          ],
          "cells_en": [
            "2019, 2022, 2024 (OMR)",
            "Volumes of two spheres are in ratio 8 : 27. Surface area ratio is:",
            "Radii 2 : 3 ⇒ Area ratio = 4 : 9"
          ]
        },
        {
          "cells_hi": [
            "2020, 2023, 2025 (OMR)",
            "अर्धगोले का संपूर्ण पृष्ठीय क्षेत्रफल क्या होता है?",
            "3πr²"
          ],
          "cells_en": [
            "2020, 2023, 2025 (OMR)",
            "Total surface area of a solid hemisphere is:",
            "3πr²"
          ]
        },
        {
          "cells_hi": [
            "2021, 2024 (OMR)",
            "समान आधार व समान ऊँचाई वाले बेलन तथा शंकु के आयतनों का अनुपात:",
            "πr²h : (1/3)πr²h = 3 : 1"
          ],
          "cells_en": [
            "2021, 2024 (OMR)",
            "Volume ratio of cylinder to cone of equal base and height:",
            "3 : 1"
          ]
        },
        {
          "cells_hi": [
            "2019, 2023 (OMR)",
            "शंकु के छिन्नक का आयतन सूत्र (त्रिज्याएँ R, r व ऊँचाई h):",
            "(1/3)πh(R² + r² + Rr)"
          ],
          "cells_en": [
            "2019, 2023 (OMR)",
            "Volume formula for frustum of a cone (radii R, r, height h):",
            "(1/3)πh(R² + r² + Rr)"
          ]
        },
        {
          "cells_hi": [
            "2018, 2021, 2025 (5M)",
            "ऊँचाई 16 cm, त्रिज्याएँ 20 cm व 8 cm वाली दूध की बाल्टी में 20 रु/लीटर से दूध का मूल्य निकालें।",
            "V = 10449.92 cm³ ≈ 10.45 L ⇒ मूल्य = रु 209"
          ],
          "cells_en": [
            "2018, 2021, 2025 (5M)",
            "Bucket frustum (h=16, r1=20, r2=8): cost of milk at Rs 20/litre.",
            "V ≈ 10.45 L ⇒ Cost = Rs 209"
          ]
        }
      ]
    },
    "concept_md_hi": "### BSEB OMR सुपर ट्रिक: 3D अनुपात का 3-स्तरीय नियम\nदो समरूप ठोसों (जैसे दो गोले या दो घन) के लिए:\n- **भुजा / त्रिज्या अनुपात:** $a : b$\n- **पृष्ठीय क्षेत्रफल अनुपात:** $a^2 : b^2$\n- **आयतन अनुपात:** $a^3 : b^3$\n\n**उदाहरण:** यदि दो गोलों के आयतनों का अनुपात $64 : 27$ है, तो घनमूल लेकर त्रिज्या $= 4 : 3$, और वर्ग करके पृष्ठीय क्षेत्रफल $= 16 : 9$ — बस 5 सेकंड में सटीक उत्तर!",
    "concept_md_en": "### BSEB OMR Super Shortcut: 3-Level 3D Ratio Rule\nFor two similar solids (spheres or cubes): Length $= a : b \\implies$ Surface Area $= a^2 : b^2 \\implies$ Volume $= a^3 : b^3$. E.g., Volume $64 : 27 \\implies$ Radii $4 : 3 \\implies$ Surface Area $16 : 9$!",
    "exam_tip_hi": "आयतन से क्षेत्रफल अनुपात निकालते समय पहले **घनमूल** (त्रिज्या अनुपात) निकालें, फिर उसका **वर्ग** करें!",
    "exam_tip_en": "To convert Volume ratio to Surface Area ratio: take the **cube root** first, then **square** it!",
    "glossary_terms": [
      {
        "term_hi": "समरूप ठोस",
        "term_en": "Similar Solids",
        "pronunciation_hi": "सम-रूप ठो-स",
        "definition_hi": "एक ही आकार के दो 3D ठोस (जैसे सभी गोले या सभी घन) जिनके क्षेत्रफल $k^2$ और आयतन $k^3$ अनुपात में होते हैं।",
        "definition_en": "Two 3D shapes of identical form (all spheres, all cubes) whose areas scale as $k^2$ and volumes as $k^3$."
      },
      {
        "term_hi": "खोखला बेलन",
        "term_en": "Hollow Cylinder",
        "pronunciation_hi": "खो-ख-ला बे-लन",
        "definition_hi": "बाहरी त्रिज्या $R$ व भीतरी त्रिज्या $r$ वाला पाइप जिसका धातु आयतन $\\pi(R^2 - r^2)h$ होता है।",
        "definition_en": "Pipe of outer radius $R$ and inner radius $r$ with material volume $\\pi(R^2 - r^2)h$."
      }
    ],
    "quick_check": {
      "q_hi": "यदि दो गोलों के पृष्ठीय क्षेत्रफलों का अनुपात $9 : 16$ है, तो उनके आयतनों का अनुपात क्या होगा?",
      "q_en": "If the surface areas of two spheres are in ratio $9 : 16$, what is the ratio of their volumes?",
      "answer_hi": "त्रिज्या अनुपात $= 3 : 4 \\implies$ आयतन अनुपात $= 3^3 : 4^3 = 27 : 64$।",
      "answer_en": "Radii $= 3 : 4 \\implies$ Volume ratio $= 27 : 64$."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [
    {
      "latex": "V_{\\text{cyl}} = \\pi r^2 h, \\quad V_{\\text{cone}} = \\frac{1}{3}\\pi r^2 h, \\quad V_{\\text{sphere}} = \\frac{4}{3}\\pi r^3",
      "label_hi": "बेलन, शंकु व गोले का आयतन",
      "label_en": "Volumes of Cylinder, Cone & Sphere",
      "when_to_use_hi": "ठोसों के संयोजन व रूपांतरण में।",
      "when_to_use_en": "For solid combinations and melting conversions."
    },
    {
      "latex": "\\text{CSA}_{\\text{hemi}} = 2\\pi r^2, \\quad \\text{TSA}_{\\text{hemi}} = 3\\pi r^2, \\quad l = \\sqrt{r^2 + h^2}",
      "label_hi": "अर्धगोला पृष्ठ व शंकु तिर्यक ऊँचाई",
      "label_en": "Hemisphere SA & Cone Slant Height",
      "when_to_use_hi": "खिलौना, कैप्सूल व कटोरा प्रश्नों में।",
      "when_to_use_en": "For toys, capsules, and hemispherical bowls."
    },
    {
      "latex": "V_{\\text{frustum}} = \\frac{1}{3}\\pi h(r_1^2 + r_2^2 + r_1 r_2)",
      "label_hi": "शंकु के छिन्नक का आयतन",
      "label_en": "Volume of Frustum of a Cone",
      "when_to_use_hi": "बाल्टी, गिलास व कटे शंकु की धारिता में।",
      "when_to_use_en": "For capacity of buckets and drinking glasses."
    },
    {
      "latex": "\\text{CSA}_{\\text{frustum}} = \\pi l(r_1 + r_2), \\quad l = \\sqrt{h^2 + (r_1 - r_2)^2}",
      "label_hi": "छिन्नक का वक्र पृष्ठ व तिर्यक ऊँचाई",
      "label_en": "Frustum CSA & Slant Height",
      "when_to_use_hi": "बाल्टी या तुर्की टोपी की धातु/कपड़ा गणना में।",
      "when_to_use_en": "For sheet metal or cloth needed for frustum objects."
    }
  ],
  "key_dates_or_facts": [
    {
      "tag": "लीटर नियम",
      "fact_hi": "1 लीटर = 1000 cm³ तथा 1 m³ = 1000 लीटर।",
      "fact_en": "1 litre = 1000 cm³ and 1 m³ = 1000 litres."
    },
    {
      "tag": "3 : 2 : 1",
      "fact_hi": "समान त्रिज्या r व ऊँचाई r वाले बेलन : अर्धगोला : शंकु का आयतन = 3 : 2 : 1।",
      "fact_en": "Equal r and h=r volumes — Cylinder : Hemisphere : Cone = 3 : 2 : 1."
    },
    {
      "tag": "खुली बाल्टी",
      "fact_hi": "खुली बाल्टी का धातु क्षेत्रफल = πl(r1 + r2) + πr2² (ऊपरी खुला मुँह न जोड़ें)।",
      "fact_en": "Open bucket metal area = πl(r1 + r2) + πr2² (exclude open top)."
    },
    {
      "tag": "गोलों का योग",
      "fact_hi": "6 cm, 8 cm, 10 cm के तीन गोले पिघलाने पर R = 12 cm का एक गोला बनता है।",
      "fact_en": "Melting 6, 8, 10 cm spheres yields a single 12 cm sphere."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "संयोजित ठोस (जैसे अर्धगोले पर शंकु) का क्षेत्रफल निकालते समय दोनों का TSA जोड़ देना।",
      "mistake_en": "Adding full TSAs of both solids in a composite figure.",
      "fix_hi": "भीतरी छिपी हुई आधार सतहें न जोड़ें — केवल बाहरी वक्र पृष्ठ (πrl + 2πr²) जोड़ें।",
      "fix_en": "Sum ONLY exposed outer surfaces (e.g., πrl + 2πr²), never hidden joint bases."
    },
    {
      "mistake_hi": "छिन्नक के आयतन सूत्र में r1r2 के बजाय 2r1r2 लिख देना।",
      "mistake_en": "Writing (r1 + r2)² = r1² + r2² + 2r1r2 inside the frustum volume formula.",
      "fix_hi": "सही पद (r1² + r2² + r1r2) है — इसमें 2 नहीं होता!",
      "fix_en": "Frustum volume uses (r1² + r2² + r1r2) with coefficient 1, NOT 2!"
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "शंकु के छिन्नक (बाल्टी / गिलास) का आयतन व धातु चादर (5M)",
      "topic_en": "Frustum Bucket Capacity & Metal Sheet Cost (5M)",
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
      "topic_hi": "गोला/बेलन/शंकु आयतन-क्षेत्रफल अनुपात व रूपांतरण (OMR/2M)",
      "topic_en": "Sphere/Cylinder/Cone Ratios & Melting Conversions (OMR/2M)",
      "years": [
        "2019",
        "2021",
        "2023",
        "2024",
        "2025"
      ],
      "expected_marks": 4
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
  'bseb-10-math-ch13',
  3,
  'छात्र सभी 6 मूल ठोसों के सूत्र याद कर सकेंगे, संयोजित ठोसों का पृष्ठीय क्षेत्रफल व आयतन निकाल सकेंगे, रूपांतरण में आयतन संरक्षण लागू करेंगे तथा शंकु के छिन्नक के 5-अंकीय प्रश्न हल करेंगे।',
  'Students will recall all 6 solid formulas, solve composite-solid and melting-conversion problems, and compute frustum volume and surface area.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "6 मूल ठोस व ठोसों का संयोजन (कैप्सूल, खिलौना, तंबू)",
    "phase_en": "6 Core Solids & Combinations (Capsule, Toy, Tent)",
    "teacher_action_hi": "कक्षा में चॉक बॉक्स, पानी की बोतल और कागज़ के शंकु से CSA बनाम TSA समझाएँ। Ex 13.1 Q1 (दो घन) और Q3 (खिलौना) हल कराएँ।",
    "teacher_action_en": "Use a chalk box, bottle, and paper cone to show CSA vs TSA. Solve Ex 13.1 Q1 (two cubes) and Q3 (cone-on-hemisphere toy).",
    "student_check_hi": "पूछें: यदि दो 5 cm के घन जोड़े जाएँ, तो नए घनाभ की l, b, h क्या होंगी? (10, 5, 5 cm)",
    "student_check_en": "Ask: Dimensions of cuboid from joining two 5 cm cubes? (10, 5, 5 cm)"
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "ठोसों का रूपांतरण (पिघलाना व कुआँ खोदना)",
    "phase_en": "Conversion of Solids (Melting & Digging Wells)",
    "teacher_action_hi": "दिखाएँ कि कैसे दोनों तरफ से π काटने से गणना सरल हो जाती है। Ex 13.3 Q2 (6, 8, 10 cm गोले) और Q3 (कुआँ से चबूतरा) हल कराएँ।",
    "teacher_action_en": "Show π-cancellation technique while solving Ex 13.3 Q2 (three spheres) and Q3 (well to platform).",
    "student_check_hi": "छात्रों से 6³ + 8³ + 10³ = 1728 = 12³ कॉपी में सत्यापित कराएँ।",
    "student_check_en": "Have students verify 6³ + 8³ + 10³ = 1728 = 12³ in notebooks."
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "शंकु का छिन्नक (गिलास व बाल्टी) — 5-अंकीय मॉडल हल",
    "phase_en": "Frustum of a Cone (Glass & Bucket) — 5-Mark Mastery",
    "teacher_action_hi": "कागज़ के शंकु की नोक कैंची से काटकर छिन्नक (बाल्टी) दिखाएँ। चारों सूत्र लिखवाकर Ex 13.4 Q1, Q2 और Q4 (दूध की बाल्टी) हल कराएँ।",
    "teacher_action_en": "Snip the tip of a paper cone to demonstrate a frustum. Derive all 4 formulas and solve Ex 13.4 Q1, Q2, and Q4.",
    "student_check_hi": "जाँचें कि क्या हर छात्र l = √(h² + (r1 − r2)²) में अंतर (r1 − r2) सही निकाल पा रहा है।",
    "student_check_en": "Verify students correctly compute (r1 − r2) inside l = √(h² + (r1 − r2)²)."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड महा-सूत्र बॉक्स — अध्याय 13",
    "heading_en": "Blackboard Master Formula Box — Chapter 13",
    "points_hi": [
      "बेलन: CSA=2πrh, V=πr²h | शंकु: CSA=πrl, V=(1/3)πr²h",
      "गोला: SA=4πr², V=(4/3)πr³ | अर्धगोला: CSA=2πr², TSA=3πr², V=(2/3)πr³",
      "छिन्नक: l = √(h²+(r1−r2)²), CSA = πl(r1+r2), V = (1/3)πh(r1²+r2²+r1r2)",
      "रूपांतरण नियम: V(पुराना) = V(नया) | 1 लीटर = 1000 cm³"
    ],
    "points_en": [
      "Cylinder: CSA=2πrh, V=πr²h | Cone: CSA=πrl, V=(1/3)πr²h",
      "Sphere: SA=4πr², V=(4/3)πr³ | Hemisphere: CSA=2πr², TSA=3πr², V=(2/3)πr³",
      "Frustum: l = √(h²+(r1−r2)²), CSA = πl(r1+r2), V = (1/3)πh(r1²+r2²+r1r2)",
      "Conversion: V(old) = V(new) | 1 litre = 1000 cm³"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "कागज़ के शंकु से छिन्नक बनाओ प्रयोग",
    "title_en": "Paper-Cone-to-Frustum Scissors Demo",
    "materials_hi": "एक पुराना अख़बार या कागज़ और कैंची।",
    "materials_en": "One sheet of scrap paper and scissors.",
    "steps_hi": "कागज़ मोड़कर शंकु (चना-मुरमुरा का ठोंगा) बनाएँ। अब आधार के समांतर ऊपरी नोक काट दें और उल्टा रख दें — तुरंत पानी का गिलास (छिन्नक) तैयार! छात्र r1, r2, h और l को छूकर पहचानें।",
    "steps_en": "Roll a paper cone, cut off its tip parallel to the base, and invert it into a cup — students touch and identify r1, r2, h, and l directly!"
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "सभी 6 ठोसों व छिन्नक की सूत्र-सारणी कॉपी में बनाएँ और Ex 13.1 Q1 व Ex 13.4 Q1 हल करें।",
    "task_en": "Create the complete 3D formula sheet and solve Ex 13.1 Q1 & Ex 13.4 Q1."
  },
  {
    "level": "BOARD",
    "task_hi": "Ex 13.1 Q6 (कैप्सूल), Ex 13.3 Q2 (3 गोले) और Ex 13.4 Q2 हल करें।",
    "task_en": "Solve Ex 13.1 Q6 (capsule), Ex 13.3 Q2 (3 spheres), and Ex 13.4 Q2."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "Ex 13.4 Q4 (दूध की बाल्टी में दूध व धातु चादर का कुल खर्च) का 5-अंकीय हल लिखें।",
    "task_en": "Write the full 5-mark solution for Ex 13.4 Q4 (milk bucket & sheet metal cost)."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र छिन्नक की तिर्यक ऊँचाई में (r1 − r2)² की जगह (r1 + r2)² रख देते हैं।",
    "misconception_en": "Writing (r1 + r2)² instead of (r1 − r2)² in frustum slant height.",
    "correction_hi": "बाल्टी के किनारे पर लंब गिराकर समकोण त्रिभुज का आधार (r1 − r2) स्पष्ट चित्र से दिखाएँ।",
    "correction_en": "Drop a vertical altitude inside the frustum to visually prove the right-triangle base is (r1 − r2)."
  },
  {
    "misconception_hi": "अर्धगोले के संपूर्ण पृष्ठीय क्षेत्रफल को गोले का आधा (2πr²) मान लेना।",
    "misconception_en": "Thinking TSA of a solid hemisphere is half of a sphere (2πr²).",
    "correction_hi": "आधा नींबू काटने का उदाहरण दें — बाहर की छिलका 2πr² है और कटा हुआ गोल चेहरा πr², तो कुल 3πr²!",
    "correction_en": "Use a sliced lemon: outer peel is 2πr² plus newly exposed flat circle πr² equals 3πr²!"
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
    '10000021-0013-4000-8000-000000000001', 'bseb-10-math', 'bseb-10-math-ch13', 'छिन्नक सूत्र फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2024',
    'शंकु के छिन्नक की तिर्यक ऊँचाई, वक्र पृष्ठ और आयतन के सूत्र दोहराएँ।',
    'Recall slant height, CSA, and volume formulas for the frustum of a cone.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "त्रिज्याओं r1, r2 और ऊँचाई h वाले शंकु के छिन्नक का l, CSA और आयतन V बताएँ।",
  "front_en": "State l, CSA, and Volume V for a frustum with radii r1, r2 and height h.",
  "back_hi": "l = √(h² + (r1 − r2)²) | CSA = πl(r1 + r2) | V = (1/3)πh(r1² + r2² + r1r2)। खुली बाल्टी = CSA + πr2²।",
  "back_en": "l = √(h² + (r1 − r2)²) | CSA = πl(r1 + r2) | V = (1/3)πh(r1² + r2² + r1r2). Open bucket = CSA + πr2².",
  "pronunciation_hi": "शं-कु का छिन्-नक · तिर्-यक ऊँ-चाई",
  "mnemonic_hi": "ट्रिक: l में घटाव (r1 − r2), CSA में जोड़ (r1 + r2), और आयतन में तीनों (r1² + r2² + r1r2)!",
  "mnemonic_en": "Tip: Minus in l, Plus in CSA, and (r1² + r2² + r1r2) in Volume!",
  "formula_latex": "V = \\frac{1}{3}\\pi h(r_1^2 + r_2^2 + r_1 r_2), \\quad l = \\sqrt{h^2 + (r_1 - r_2)^2}"
}$json$::jsonb,
    true
  ),
  (
    '10000021-0013-4000-8000-000000000002', 'bseb-10-math', 'bseb-10-math-ch13', 'गोला व अर्धगोला फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2025',
    'गोला, अर्धगोला और समान आधार-ऊँचाई के बेलन-शंकु अनुपात याद करें।',
    'Recall sphere, hemisphere, and cylinder-to-cone volume ratios.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "अर्धगोले का CSA, TSA और आयतन बताएँ तथा समान r, h वाले बेलन व शंकु के आयतन का अनुपात बताएँ।",
  "front_en": "State CSA, TSA, and volume of a hemisphere, plus cylinder : cone volume ratio.",
  "back_hi": "अर्धगोला: CSA = 2πr², TSA = 3πr², V = (2/3)πr³। समान r व h वाले बेलन : शंकु का आयतन अनुपात = 3 : 1।",
  "back_en": "Hemisphere: CSA = 2πr², TSA = 3πr², V = (2/3)πr³. Cylinder : Cone volume ratio = 3 : 1.",
  "pronunciation_hi": "अर्ध-गो-ला · आ-य-तन अ-नु-पात",
  "mnemonic_hi": "नींबू ट्रिक: कटा आधा नींबू = बाहरी 2πr² + कटा चेहरा πr² = कुल 3πr²!",
  "mnemonic_en": "Half-lemon rule: peel 2πr² + flat cut πr² = 3πr²!",
  "formula_latex": "\\text{CSA} = 2\\pi r^2, \\quad \\text{TSA} = 3\\pi r^2, \\quad V = \\frac{2}{3}\\pi r^3"
}$json$::jsonb,
    true
  ),
  (
    '10000021-0013-4000-8000-000000000003', 'bseb-10-math', 'bseb-10-math-ch13', '3D सूत्र मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2023',
    'प्रत्येक ठोस आकृति (स्तंभ A) को उसके सही सूत्र (स्तंभ B) से मिलाएँ:',
    'Match each 3D solid measurement (Column A) with its exact formula (Column B):',
    NULL, NULL,
    'अर्धगोला TSA, शंकु आयतन, छिन्नक CSA और घन विकर्ण का मिलान करें।', 'Match hemisphere TSA, cone volume, frustum CSA, and cube diagonal.',
    'अर्धगोला TSA = 3πr², शंकु आयतन = (1/3)πr²h, छिन्नक CSA = πl(r1 + r2), घन विकर्ण = a√3।', 'Hemisphere TSA = 3πr², cone V = (1/3)πr²h, frustum CSA = πl(r1 + r2), cube diagonal = a√3.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "ठोस आकृतियों के सही सूत्र मिलाएँ",
  "instruction_en": "Match each 3D formula accurately",
  "pairs": [
    {
      "id": "m13-mp1",
      "left_hi": "अर्धगोले का संपूर्ण पृष्ठीय क्षेत्रफल",
      "left_en": "Total surface area of hemisphere",
      "right_hi": "3πr²",
      "right_en": "3πr²"
    },
    {
      "id": "m13-mp2",
      "left_hi": "लंबवृत्तीय शंकु का आयतन",
      "left_en": "Volume of a right circular cone",
      "right_hi": "(1/3)πr²h",
      "right_en": "(1/3)πr²h"
    },
    {
      "id": "m13-mp3",
      "left_hi": "शंकु के छिन्नक का वक्र पृष्ठ",
      "left_en": "CSA of frustum of a cone",
      "right_hi": "πl(r1 + r2)",
      "right_en": "πl(r1 + r2)"
    },
    {
      "id": "m13-mp4",
      "left_hi": "भुजा a वाले घन का विकर्ण",
      "left_en": "Diagonal of a cube of edge a",
      "right_hi": "a√3",
      "right_en": "a√3"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000021-0013-4000-8000-000000000004', 'bseb-10-math', 'bseb-10-math-ch13', 'छिन्नक (बाल्टी) चित्र नामांकन', 'PRACTICE', 'DIAGRAM_LABEL', 'FOUNDATION', 'BSEB 2024',
    'शंकु के छिन्नक (बाल्टी) के चित्र में भाग (1), (2) और (3) को पहचानें:',
    'Identify labeled dimensions (1), (2), and (3) on the frustum (bucket) diagram:',
    NULL, NULL,
    'ऊपरी चौड़े सिरे की त्रिज्या, बीच की सीधी ऊँचाई और तिरछी किनारे की लंबाई को पहचानें।', 'Identify upper radius, vertical height, and slanted side.',
    '(1) ऊपरी त्रिज्या (r1), (2) लंबवत ऊँचाई (h), (3) तिर्यक ऊँचाई (l)।', '(1) Upper Radius (r1), (2) Vertical Height (h), (3) Slant Height (l).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "DIAGRAM_LABEL",
  "instruction_hi": "छिन्नक के तीनों माप (1), (2) और (3) का सही नाम चुनें",
  "instruction_en": "Select exact names for frustum measurements (1), (2), and (3)",
  "diagram": {
    "type": "SVG_DIAGRAM",
    "title_hi": "शंकु का छिन्नक (बाल्टी) के मुख्य अवयव",
    "title_en": "Key Dimensions of a Frustum (Bucket)",
    "caption_hi": "बाल्टी रूपी छिन्नक के तीन प्रमुख माप चिह्नित हैं।",
    "caption_en": "Three key dimensions marked on a bucket-shaped frustum.",
    "viewBox": "0 0 560 260",
    "elements": [
      {
        "kind": "ellipse",
        "cx": 280,
        "cy": 60,
        "rx": 110,
        "ry": 20,
        "fill": "#DBEAFE",
        "stroke": "#1E3A8A",
        "strokeWidth": 2.5
      },
      {
        "kind": "ellipse",
        "cx": 280,
        "cy": 210,
        "rx": 65,
        "ry": 14,
        "fill": "#EFF6FF",
        "stroke": "#1E3A8A",
        "strokeWidth": 2.5
      },
      {
        "kind": "line",
        "x1": 170,
        "y1": 60,
        "x2": 215,
        "y2": 210,
        "stroke": "#1E3A8A",
        "strokeWidth": 3
      },
      {
        "kind": "line",
        "x1": 390,
        "y1": 60,
        "x2": 345,
        "y2": 210,
        "stroke": "#1E3A8A",
        "strokeWidth": 3
      },
      {
        "kind": "line",
        "x1": 280,
        "y1": 60,
        "x2": 390,
        "y2": 60,
        "stroke": "#D97706",
        "strokeWidth": 2.5
      },
      {
        "kind": "line",
        "x1": 280,
        "y1": 60,
        "x2": 280,
        "y2": 210,
        "stroke": "#DC2626",
        "strokeWidth": 2.2,
        "dashed": true
      },
      {
        "kind": "label",
        "x": 280,
        "y": 242,
        "text_hi": "निचली त्रिज्या r2",
        "text_en": "Lower Radius r2",
        "fill": "#059669",
        "fontSize": 12,
        "anchor": "middle",
        "bold": true
      }
    ]
  },
  "hotspots": [
    {
      "id": "m13-h1",
      "x": 335,
      "y": 60,
      "label_code": "1",
      "answer_hi": "ऊपरी त्रिज्या (r1)",
      "answer_en": "Upper Radius (r1)",
      "options_hi": [
        "ऊपरी त्रिज्या (r1)",
        "लंबवत ऊँचाई (h)",
        "तिर्यक ऊँचाई (l)"
      ],
      "options_en": [
        "Upper Radius (r1)",
        "Vertical Height (h)",
        "Slant Height (l)"
      ]
    },
    {
      "id": "m13-h2",
      "x": 280,
      "y": 135,
      "label_code": "2",
      "answer_hi": "लंबवत ऊँचाई (h)",
      "answer_en": "Vertical Height (h)",
      "options_hi": [
        "ऊपरी त्रिज्या (r1)",
        "लंबवत ऊँचाई (h)",
        "तिर्यक ऊँचाई (l)"
      ],
      "options_en": [
        "Upper Radius (r1)",
        "Vertical Height (h)",
        "Slant Height (l)"
      ]
    },
    {
      "id": "m13-h3",
      "x": 368,
      "y": 135,
      "label_code": "3",
      "answer_hi": "तिर्यक ऊँचाई (l)",
      "answer_en": "Slant Height (l)",
      "options_hi": [
        "ऊपरी त्रिज्या (r1)",
        "लंबवत ऊँचाई (h)",
        "तिर्यक ऊँचाई (l)"
      ],
      "options_en": [
        "Upper Radius (r1)",
        "Vertical Height (h)",
        "Slant Height (l)"
      ]
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000021-0013-4000-8000-000000000005', 'bseb-10-math', 'bseb-10-math-ch13', 'आयतन संरक्षण वाक्य निर्माण', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB 2023',
    'ठोसों के रूपांतरण का मुख्य सिद्धांत सही क्रम में सजाएँ:',
    'Arrange the fundamental conservation rule of solid recasting in exact order:',
    NULL, NULL,
    '"किसी ठोस को" से शुरू कर "समान रहता है" पर समाप्त करें।', 'Begin with "किसी ठोस को" and end with "समान रहता है".',
    'सटीक कथन: "किसी ठोस को पिघलाकर नया आकार देने पर कुल आयतन समान रहता है"।', 'Exact statement: "किसी ठोस को पिघलाकर नया आकार देने पर कुल आयतन समान रहता है".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "ठोस रूपांतरण में आयतन संरक्षण का नियम बनाएँ",
  "prompt_en": "Build the volume conservation rule during solid conversion",
  "grammar_formula": "क्रिया (पिघलाकर नया आकार देने पर) + परिणाम (कुल आयतन समान रहता है)",
  "tokens": [
    "किसी",
    "ठोस",
    "को",
    "पिघलाकर",
    "नया",
    "आकार",
    "देने",
    "पर",
    "कुल",
    "आयतन",
    "समान",
    "रहता",
    "है"
  ],
  "distractors": [
    "पृष्ठ",
    "बदल"
  ],
  "correct_sentence": "किसी ठोस को पिघलाकर नया आकार देने पर कुल आयतन समान रहता है",
  "pronunciation_hi": "कि-सी ठो-स को पि-घ-ला-कर न-या आ-कार दे-ने पर कुल आ-य-तन स-मान र-ह-ता है"
}$json$::jsonb,
    true
  ),
  (
    '10000021-0013-4000-8000-000000000006', 'bseb-10-math', 'bseb-10-math-ch13', 'खुली बाल्टी चादर जाँच लैब', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2025',
    'ऊपर से खुली धातु की बाल्टी (त्रिज्याएँ $r_1 > r_2$, तिर्यक ऊँचाई $l$) बनाने में लगी धातु की चादर का सही सूत्र चुनें:',
    'Choose the exact formula for metal sheet needed to build an open-top bucket frustum ($r_1 > r_2$, slant height $l$):',
    NULL, NULL,
    'ऊपरी बड़ा मुँह खुला है, इसलिए केवल वक्र पृष्ठ और निचली छोटी पेंदी ($\pi r_2^2$) जुड़ेंगी।', 'The wide top is open, so add ONLY the curved surface area plus bottom base $\pi r_2^2$.',
    'खुली बाल्टी की चादर = वक्र पृष्ठ πl(r1 + r2) + निचली पेंदी πr2²।', 'Open bucket metal sheet = CSA πl(r1 + r2) + bottom base πr2².',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "BSEB 5-अंकीय जाँच: ऊपर से खुली बाल्टी की धातु चादर",
  "scene_title_en": "BSEB 5-Mark Audit: Open-Top Bucket Metal Sheet",
  "prompt_hi": "कौन-सा सूत्र खुली बाल्टी के लिए 100% सटीक है?",
  "prompt_en": "Which formula is 100% accurate for an open-top bucket?",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "Sigma",
      "label_hi": "चादर का क्षेत्रफल = πl(r1 + r2) + πr2² (वक्र पृष्ठ + केवल निचली पेंदी)।",
      "label_en": "Sheet area = πl(r1 + r2) + πr2² (curved wall + closed bottom base only)."
    },
    {
      "id": "c2",
      "icon": "FileText",
      "label_hi": "चादर का क्षेत्रफल = πl(r1 + r2) + πr1² + πr2² (दोनों सिरे बंद मानकर)।",
      "label_en": "Sheet area = πl(r1 + r2) + πr1² + πr2² (closing both top and bottom)."
    },
    {
      "id": "c3",
      "icon": "PenTool",
      "label_hi": "केवल वक्र पृष्ठ πl(r1 + r2) (पेंदी को छोड़ देना)।",
      "label_en": "Only curved wall πl(r1 + r2) (leaving the bottom open too)."
    },
    {
      "id": "c4",
      "icon": "List",
      "label_hi": "आयतन सूत्र (1/3)πh(r1² + r2² + r1r2) से चादर का खर्च निकालना।",
      "label_en": "Compute sheet cost using volume formula (1/3)πh(r1² + r2² + r1r2)."
    }
  ],
  "correct_choice_id": "c1"
}$json$::jsonb,
    true
  ),
  (
    '10000021-0013-4000-8000-000000000007', 'bseb-10-math', 'bseb-10-math-ch13', 'अर्धगोले का संपूर्ण पृष्ठ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'त्रिज्या $r$ वाले ठोस अर्धगोले का संपूर्ण पृष्ठीय क्षेत्रफल होता है:',
    'The total surface area of a solid hemisphere of radius $r$ is:',
    $json$[{"key":"A","text_hi":"$2\\pi r^2$","text_en":"$2\\pi r^2$"},{"key":"B","text_hi":"$3\\pi r^2$","text_en":"$3\\pi r^2$"},{"key":"C","text_hi":"$4\\pi r^2$","text_en":"$4\\pi r^2$"},{"key":"D","text_hi":"$\\frac{2}{3}\\pi r^3$","text_en":"$\\frac{2}{3}\\pi r^3$"}]$json$::jsonb, 'B',
    'बाहरी अर्धगोलीय पृष्ठ ($2\pi r^2$) + ऊपरी वृत्तीय सिरा ($\pi r^2$) जोड़ें।', 'Add curved dome ($2\pi r^2$) and flat circular face ($\pi r^2$).',
    '$\text{TSA} = 2\pi r^2 + \pi r^2 = 3\pi r^2$।', '$\text{TSA} = 2\pi r^2 + \pi r^2 = 3\pi r^2$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000021-0013-4000-8000-000000000008', 'bseb-10-math', 'bseb-10-math-ch13', 'बेलन व शंकु आयतन अनुपात', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2025',
    'समान त्रिज्या और समान ऊँचाई वाले एक बेलन तथा एक शंकु के आयतनों का अनुपात क्या होता है?',
    'What is the ratio of the volumes of a cylinder and a cone having equal radius and equal height?',
    $json$[{"key":"A","text_hi":"$3 : 1$","text_en":"$3 : 1$"},{"key":"B","text_hi":"$1 : 3$","text_en":"$1 : 3$"},{"key":"C","text_hi":"$2 : 1$","text_en":"$2 : 1$"},{"key":"D","text_hi":"$3 : 2$","text_en":"$3 : 2$"}]$json$::jsonb, 'A',
    '$\pi r^2 h : \frac{1}{3}\pi r^2 h$ निकालें।', 'Simplify $\pi r^2 h : \frac{1}{3}\pi r^2 h$.',
    'बेलन : शंकु $= 1 : \frac{1}{3} = 3 : 1$।', 'Cylinder : Cone $= 3 : 1$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000021-0013-4000-8000-000000000009', 'bseb-10-math', 'bseb-10-math-ch13', 'तीन गोलों से एक बड़ा गोला', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2023',
    '$6\text{ cm}$, $8\text{ cm}$ और $10\text{ cm}$ त्रिज्या वाले तीन ठोस गोलों को पिघलाकर एक बड़ा ठोस गोला बनाया जाता है। बड़े गोले की त्रिज्या होगी:',
    'Three solid spheres of radii $6\text{ cm}$, $8\text{ cm}$, and $10\text{ cm}$ are melted into a single sphere. Its radius is:',
    $json$[{"key":"A","text_hi":"$14\\text{ cm}$","text_en":"$14\\text{ cm}$"},{"key":"B","text_hi":"$24\\text{ cm}$","text_en":"$24\\text{ cm}$"},{"key":"C","text_hi":"$12\\text{ cm}$","text_en":"$12\\text{ cm}$"},{"key":"D","text_hi":"$16\\text{ cm}$","text_en":"$16\\text{ cm}$"}]$json$::jsonb, 'C',
    '$R^3 = 6^3 + 8^3 + 10^3 = 1728$ का घनमूल निकालें।', 'Take the cube root of $6^3 + 8^3 + 10^3 = 1728$.',
    '$R^3 = 216 + 512 + 1000 = 1728 = 12^3 \implies R = 12\text{ cm}$।', '$R = \sqrt[3]{1728} = 12\text{ cm}$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000021-0013-4000-8000-000000000010', 'bseb-10-math', 'bseb-10-math-ch13', 'गोलों के आयतन से क्षेत्रफल अनुपात', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    'दो गोलों के आयतनों का अनुपात $8 : 27$ है। उनके पृष्ठीय क्षेत्रफलों का अनुपात क्या होगा?',
    'The volumes of two spheres are in the ratio $8 : 27$. The ratio of their surface areas is:',
    $json$[{"key":"A","text_hi":"$2 : 3$","text_en":"$2 : 3$"},{"key":"B","text_hi":"$8 : 27$","text_en":"$8 : 27$"},{"key":"C","text_hi":"$9 : 4$","text_en":"$9 : 4$"},{"key":"D","text_hi":"$4 : 9$","text_en":"$4 : 9$"}]$json$::jsonb, 'D',
    'पहले घनमूल ($2 : 3$) निकालें, फिर वर्ग करें।', 'Take cube root ($2 : 3$), then square it.',
    'त्रिज्या अनुपात $= 2 : 3 \implies$ क्षेत्रफल अनुपात $= 2^2 : 3^2 = 4 : 9$।', 'Radii $= 2 : 3 \implies$ Surface area ratio $= 4 : 9$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000021-0013-4000-8000-000000000011', 'bseb-10-math', 'bseb-10-math-ch13', 'दो घन जोड़कर घनाभ TSA', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2022',
    '$64\text{ cm}^3$ आयतन वाले दो घनों के संलग्न फलकों को मिलाकर एक घनाभ बनाया गया। घनाभ का पृष्ठीय क्षेत्रफल है:',
    'Two cubes each of volume $64\text{ cm}^3$ are joined end-to-end. The surface area of the resulting cuboid is:',
    $json$[{"key":"A","text_hi":"$160\\text{ cm}^2$","text_en":"$160\\text{ cm}^2$"},{"key":"B","text_hi":"$192\\text{ cm}^2$","text_en":"$192\\text{ cm}^2$"},{"key":"C","text_hi":"$128\\text{ cm}^2$","text_en":"$128\\text{ cm}^2$"},{"key":"D","text_hi":"$144\\text{ cm}^2$","text_en":"$144\\text{ cm}^2$"}]$json$::jsonb, 'A',
    '$a = 4 \implies l = 8, b = 4, h = 4$ के लिए $2(lb + bh + hl)$ निकालें।', 'Use $l = 8, b = 4, h = 4$ in $2(lb + bh + hl)$.',
    '$2(32 + 16 + 32) = 160\text{ cm}^2$।', '$2(32 + 16 + 32) = 160\text{ cm}^2$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000021-0013-4000-8000-000000000012', 'bseb-10-math', 'bseb-10-math-ch13', 'छिन्नक का आयतन सूत्र', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2021',
    'ऊँचाई $h$ तथा सिरों की त्रिज्याओं $r_1$ और $r_2$ वाले शंकु के छिन्नक का आयतन होता है:',
    'The volume of a frustum of a cone with height $h$ and end radii $r_1, r_2$ is:',
    $json$[{"key":"A","text_hi":"$\\frac{1}{3}\\pi h(r_1^2 + r_2^2)$","text_en":"$\\frac{1}{3}\\pi h(r_1^2 + r_2^2)$"},{"key":"B","text_hi":"$\\frac{1}{3}\\pi h(r_1^2 + r_2^2 + r_1 r_2)$","text_en":"$\\frac{1}{3}\\pi h(r_1^2 + r_2^2 + r_1 r_2)$"},{"key":"C","text_hi":"$\\pi h(r_1^2 + r_2^2 + r_1 r_2)$","text_en":"$\\pi h(r_1^2 + r_2^2 + r_1 r_2)$"},{"key":"D","text_hi":"$\\frac{1}{3}\\pi h(r_1^2 + r_2^2 - r_1 r_2)$","text_en":"$\\frac{1}{3}\\pi h(r_1^2 + r_2^2 - r_1 r_2)$"}]$json$::jsonb, 'B',
    'गुणक $\frac{1}{3}\pi h$ के साथ तीनों धनात्मक पद होते हैं।', 'Includes factor $\frac{1}{3}\pi h$ and all three positive terms.',
    'छिन्नक का आयतन $= \frac{1}{3}\pi h(r_1^2 + r_2^2 + r_1 r_2)$।', 'Volume of frustum $= \frac{1}{3}\pi h(r_1^2 + r_2^2 + r_1 r_2)$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000021-0013-4000-8000-000000000013', 'bseb-10-math', 'bseb-10-math-ch13', 'शंकु की तिर्यक ऊँचाई व CSA', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2023',
    'एक शंकु के आधार की त्रिज्या $7\text{ cm}$ और ऊँचाई $24\text{ cm}$ है। इसका वक्र पृष्ठीय क्षेत्रफल क्या होगा?',
    'A cone has base radius $7\text{ cm}$ and vertical height $24\text{ cm}$. What is its curved surface area?',
    $json$[{"key":"A","text_hi":"$528\\text{ cm}^2$","text_en":"$528\\text{ cm}^2$"},{"key":"B","text_hi":"$704\\text{ cm}^2$","text_en":"$704\\text{ cm}^2$"},{"key":"C","text_hi":"$550\\text{ cm}^2$","text_en":"$550\\text{ cm}^2$"},{"key":"D","text_hi":"$1232\\text{ cm}^2$","text_en":"$1232\\text{ cm}^2$"}]$json$::jsonb, 'C',
    'पहले $l = \sqrt{7^2 + 24^2} = 25\text{ cm}$ निकालें, फिर $\pi r l$ लगाएँ।', 'Compute $l = \sqrt{7^2 + 24^2} = 25\text{ cm}$, then apply $\pi rl$.',
    '$\text{CSA} = \frac{22}{7} \times 7 \times 25 = 550\text{ cm}^2$।', '$\text{CSA} = \frac{22}{7} \times 7 \times 25 = 550\text{ cm}^2$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000021-0013-4000-8000-000000000014', 'bseb-10-math', 'bseb-10-math-ch13', 'गिलास छिन्नक धारिता', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2025',
    'एक शंकु के छिन्नक की तिर्यक ऊँचाई $4\text{ cm}$ है तथा वृत्तीय सिरों की परिधियाँ $18\text{ cm}$ और $6\text{ cm}$ हैं। इसका वक्र पृष्ठीय क्षेत्रफल है:',
    'The slant height of a frustum is $4\text{ cm}$ and the perimeters of its circular ends are $18\text{ cm}$ and $6\text{ cm}$. Its CSA is:',
    $json$[{"key":"A","text_hi":"$96\\text{ cm}^2$","text_en":"$96\\text{ cm}^2$"},{"key":"B","text_hi":"$24\\text{ cm}^2$","text_en":"$24\\text{ cm}^2$"},{"key":"C","text_hi":"$36\\text{ cm}^2$","text_en":"$36\\text{ cm}^2$"},{"key":"D","text_hi":"$48\\text{ cm}^2$","text_en":"$48\\text{ cm}^2$"}]$json$::jsonb, 'D',
    '$\text{CSA} = \frac{1}{2}(C_1 + C_2) \times l$ लगाएँ।', 'Use $\text{CSA} = \frac{1}{2}(C_1 + C_2)l$.',
    '$\text{CSA} = \frac{1}{2}(18 + 6) \times 4 = 12 \times 4 = 48\text{ cm}^2$।', '$\text{CSA} = 12 \times 4 = 48\text{ cm}^2$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000021-0013-4000-8000-000000000015', 'bseb-10-math', 'bseb-10-math-ch13', 'Exam Pool: गोले की त्रिज्या दुगुनी करने पर आयतन', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2024',
    'यदि किसी गोले की त्रिज्या को दुगुना ($2r$) कर दिया जाए, तो उसका आयतन मूल आयतन का कितना गुना हो जाएगा?',
    'If the radius of a sphere is doubled ($2r$), its volume becomes how many times the original volume?',
    $json$[{"key":"A","text_hi":"$8$ गुना","text_en":"$8$ times"},{"key":"B","text_hi":"$4$ गुना","text_en":"$4$ times"},{"key":"C","text_hi":"$2$ गुना","text_en":"$2$ times"},{"key":"D","text_hi":"$6$ गुना","text_en":"$6$ times"}]$json$::jsonb, 'A',
    'आयतन $r^3$ के समानुपाती होता है।', 'Volume is proportional to $r^3$.',
    '$(2r)^3 = 8r^3$, अतः आयतन $8$ गुना हो जाता है।', '$(2r)^3 = 8r^3$, so volume increases $8$ times.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000021-0013-4000-8000-000000000016', 'bseb-10-math', 'bseb-10-math-ch13', 'Exam Pool: बेलन से बने शंकु की ऊँचाई', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2023',
    '$5\text{ cm}$ त्रिज्या व $12\text{ cm}$ ऊँचाई के एक ठोस बेलन को पिघलाकर उसी त्रिज्या का एक शंकु बनाया गया। शंकु की ऊँचाई होगी:',
    'A solid cylinder of radius $5\text{ cm}$ and height $12\text{ cm}$ is melted into a cone of the same radius. The cone’s height is:',
    $json$[{"key":"A","text_hi":"$4\\text{ cm}$","text_en":"$4\\text{ cm}$"},{"key":"B","text_hi":"$36\\text{ cm}$","text_en":"$36\\text{ cm}$"},{"key":"C","text_hi":"$12\\text{ cm}$","text_en":"$12\\text{ cm}$"},{"key":"D","text_hi":"$24\\text{ cm}$","text_en":"$24\\text{ cm}$"}]$json$::jsonb, 'B',
    '$\pi r^2 (12) = \frac{1}{3}\pi r^2 H$ हल करें।', 'Solve $\pi r^2(12) = \frac{1}{3}\pi r^2 H$.',
    '$H = 3 \times 12 = 36\text{ cm}$।', '$H = 3 \times 12 = 36\text{ cm}$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000021-0013-4000-8000-000000000017', 'bseb-10-math', 'bseb-10-math-ch13', 'Exam Pool: अर्धगोले पर शंकु आयतन', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2022',
    'एक ठोस अर्धगोले पर खड़े एक शंकु के आकार का है जिनकी त्रिज्याएँ $1\text{ cm}$ हैं और शंकु की ऊँचाई उसकी त्रिज्या के बराबर है। ठोस का आयतन $\pi$ के पदों में है:',
    'A solid is a cone standing on a hemisphere, both with radius $1\text{ cm}$, and the cone’s height equals its radius. Its volume in terms of $\pi$ is:',
    $json$[{"key":"A","text_hi":"$2\\pi\\text{ cm}^3$","text_en":"$2\\pi\\text{ cm}^3$"},{"key":"B","text_hi":"$\\frac{2}{3}\\pi\\text{ cm}^3$","text_en":"$\\frac{2}{3}\\pi\\text{ cm}^3$"},{"key":"C","text_hi":"$\\pi\\text{ cm}^3$","text_en":"$\\pi\\text{ cm}^3$"},{"key":"D","text_hi":"$\\frac{4}{3}\\pi\\text{ cm}^3$","text_en":"$\\frac{4}{3}\\pi\\text{ cm}^3$"}]$json$::jsonb, 'C',
    '$\frac{2}{3}\pi(1)^3 + \frac{1}{3}\pi(1)^2(1)$ जोड़ें।', 'Add $\frac{2}{3}\pi(1)^3 + \frac{1}{3}\pi(1)^2(1)$.',
    '$\frac{2}{3}\pi + \frac{1}{3}\pi = \pi\text{ cm}^3$।', '$\frac{2}{3}\pi + \frac{1}{3}\pi = \pi\text{ cm}^3$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000021-0013-4000-8000-000000000018', 'bseb-10-math', 'bseb-10-math-ch13', 'Exam Pool: खोखले घन का विकर्ण', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2025',
    'यदि किसी घन का कुल पृष्ठीय क्षेत्रफल $216\text{ cm}^2$ है, तो घन का आयतन क्या होगा?',
    'If the total surface area of a cube is $216\text{ cm}^2$, what is its volume?',
    $json$[{"key":"A","text_hi":"$36\\text{ cm}^3$","text_en":"$36\\text{ cm}^3$"},{"key":"B","text_hi":"$125\\text{ cm}^3$","text_en":"$125\\text{ cm}^3$"},{"key":"C","text_hi":"$512\\text{ cm}^3$","text_en":"$512\\text{ cm}^3$"},{"key":"D","text_hi":"$216\\text{ cm}^3$","text_en":"$216\\text{ cm}^3$"}]$json$::jsonb, 'D',
    '$6a^2 = 216$ से $a$ निकालकर $a^3$ ज्ञात करें।', 'Find $a$ from $6a^2 = 216$, then compute $a^3$.',
    '$a^2 = 36 \implies a = 6\text{ cm} \implies V = 6^3 = 216\text{ cm}^3$।', '$a = 6\text{ cm} \implies V = 6^3 = 216\text{ cm}^3$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000021-0013-4000-8000-000000000019', 'bseb-10-math', 'bseb-10-math-ch13', 'लघु उत्तरीय (2 अंक): तीन गोलों का रूपांतरण (Ex 13.3 Q2)', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2024',
    'क्रमशः $6\text{ cm}$, $8\text{ cm}$ और $10\text{ cm}$ त्रिज्याओं वाले धातु के तीन ठोस गोलों को पिघलाकर एक बड़ा ठोस गोला बनाया जाता है। इस नए गोले की त्रिज्या ज्ञात कीजिए।',
    'Metallic spheres of radii $6\text{ cm}$, $8\text{ cm}$, and $10\text{ cm}$ respectively are melted to form a single solid sphere. Find the radius of the resulting sphere.',
    NULL, NULL,
    'बड़े गोले का आयतन = तीनों छोटे गोलों के आयतनों का योग लिखकर $\frac{4}{3}\pi$ काट दें।', 'Equate volume of the large sphere to the sum of the three small spheres and cancel $\frac{4}{3}\pi$.',
    NULL, NULL,
    '1. **आयतन संरक्षण समीकरण:** माना बड़े गोले की त्रिज्या $R\text{ cm}$ है। पिघलाने पर कुल आयतन अपरिवर्तित रहता है:
$$\frac{4}{3}\pi R^3 = \frac{4}{3}\pi r_1^3 + \frac{4}{3}\pi r_2^3 + \frac{4}{3}\pi r_3^3$$
2. **गणना:** दोनों ओर से $\frac{4}{3}\pi$ काटने पर:
$$R^3 = 6^3 + 8^3 + 10^3 = 216 + 512 + 1000 = 1728$$
$$R = \sqrt[3]{1728} = 12\text{ cm}$$
अतः नए बड़े गोले की त्रिज्या **$12\text{ cm}$** है।', '1. **Volume conservation:** Let radius of the new sphere be $R\text{ cm}$.
$$\frac{4}{3}\pi R^3 = \frac{4}{3}\pi(6^3 + 8^3 + 10^3)$$
2. **Solve:** Cancelling $\frac{4}{3}\pi$:
$$R^3 = 216 + 512 + 1000 = 1728 \implies R = 12\text{ cm}$$',
    $json$[{"cue_hi":"R³ = 6³ + 8³ + 10³ (4/3 π कटता है)","cue_en":"R³ = 6³ + 8³ + 10³"},{"cue_hi":"216 + 512 + 1000 = 1728 ⇒ R = 12 cm","cue_en":"1728 = 12³ ⇒ R = 12 cm"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"आयतन संरक्षण समीकरण लिखकर R³ = 6³ + 8³ + 10³ प्राप्त करना","criterion_en":"Setting up volume conservation and reducing to R³ = 6³ + 8³ + 10³"},{"step_no":2,"marks":1,"criterion_hi":"1728 का घनमूल निकालकर सही उत्तर R = 12 cm लिखना","criterion_en":"Computing cube root of 1728 to obtain R = 12 cm"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000021-0013-4000-8000-000000000020', 'bseb-10-math', 'bseb-10-math-ch13', 'दीर्घ उत्तरीय (5 अंक): दूध की बाल्टी छिन्नक (Ex 13.4 Q4)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2025',
    'धातु की चादर से बना और ऊपर से खुला एक बर्तन शंकु के छिन्नक के आकार का है, जिसकी ऊँचाई $16\text{ cm}$ है तथा निचले और ऊपरी सिरों की त्रिज्याएँ क्रमशः $8\text{ cm}$ और $20\text{ cm}$ हैं। $20$ रुपये प्रति लीटर की दर से इस बर्तन को पूरा भर सकने वाले दूध का मूल्य ज्ञात कीजिए। साथ ही, $8$ रुपये प्रति $100\text{ cm}^2$ की दर से इस बर्तन को बनाने में प्रयुक्त धातु की चादर का मूल्य ज्ञात कीजिए। ($\pi = 3.14$ लीजिए)',
    'A container, opened from the top and made up of a metal sheet, is in the form of a frustum of a cone of height $16\text{ cm}$ with radii of its lower and upper ends as $8\text{ cm}$ and $20\text{ cm}$ respectively. Find the cost of milk which can completely fill the container at Rs $20$ per litre, and the cost of metal sheet used to make it at Rs $8$ per $100\text{ cm}^2$. (Use $\pi = 3.14$)',
    NULL, NULL,
    'पहले आयतन ($\text{cm}^3 \to$ लीटर) व दूध का खर्च निकालें, फिर $l = \sqrt{16^2 + 12^2} = 20\text{ cm}$ से खुली बाल्टी की चादर ($\text{CSA} + \pi r_2^2$) निकालें।', 'Compute frustum volume in litres and milk cost first; then find $l = 20\text{ cm}$ and open-bucket area ($\text{CSA} + \pi r_2^2$).',
    NULL, NULL,
    'दिया है: $h = 16\text{ cm}$, ऊपरी त्रिज्या $r_1 = 20\text{ cm}$, निचली त्रिज्या $r_2 = 8\text{ cm}$, $\pi = 3.14$।

1. **बाल्टी (छिन्नक) का आयतन:**
$$V = \frac{1}{3}\pi h(r_1^2 + r_2^2 + r_1 r_2) = \frac{1}{3} \times 3.14 \times 16 \times (20^2 + 8^2 + 20 \times 8)$$
$$V = \frac{3.14 \times 16}{3} \times (400 + 64 + 160) = \frac{3.14 \times 16 \times 624}{3} = 3.14 \times 16 \times 208 = 10449.92\text{ cm}^3$$
2. **लीटर में धारिता एवं दूध का मूल्य ($1000\text{ cm}^3 = 1\text{ litre}$):**
$$V = \frac{10449.92}{1000} = 10.45\text{ litres}$$
दूध का कुल मूल्य $= 10.45 \times 20 = 209$ रुपये।
3. **तिर्यक ऊँचाई ($l$) एवं प्रयुक्त धातु की चादर का क्षेत्रफल:**
$$l = \sqrt{h^2 + (r_1 - r_2)^2} = \sqrt{16^2 + (20 - 8)^2} = \sqrt{256 + 144} = \sqrt{400} = 20\text{ cm}$$
चूँकि बाल्टी ऊपर से खुली है, धातु की चादर का क्षेत्रफल $= \pi l(r_1 + r_2) + \pi r_2^2$:
$$A = 3.14 \times 20 \times (20 + 8) + 3.14 \times 8^2 = 3.14(560 + 64) = 3.14 \times 624 = 1959.36\text{ cm}^2$$
4. **धातु की चादर का मूल्य ($8$ रुपये प्रति $100\text{ cm}^2$):**
$$\text{Cost} = \frac{1959.36}{100} \times 8 = 156.75\text{ Rs}$$', 'Given: $h = 16\text{ cm}$, $r_1 = 20\text{ cm}$, $r_2 = 8\text{ cm}$, $\pi = 3.14$.
1. **Volume:**
$$V = \frac{1}{3}(3.14)(16)(400 + 64 + 160) = 3.14 \times 16 \times 208 = 10449.92\text{ cm}^3 = 10.45\text{ litres}$$
2. **Cost of Milk:** $10.45 \times 20 = \text{Rs } 209$.
3. **Slant height & Metal Sheet Area:**
$$l = \sqrt{16^2 + 12^2} = \sqrt{400} = 20\text{ cm}$$
$$A = \pi l(r_1 + r_2) + \pi r_2^2 = 3.14(20 \times 28 + 64) = 3.14 \times 624 = 1959.36\text{ cm}^2$$
4. **Cost of Metal Sheet:** $\frac{1959.36}{100} \times 8 = \text{Rs } 156.75$.',
    $json$[{"cue_hi":"r1²+r2²+r1r2 = 400+64+160 = 624 (3 से कटकर 208)","cue_en":"r1²+r2²+r1r2 = 624 (divides by 3 to 208)"},{"cue_hi":"V = 10449.92 cm³ = 10.45 L ⇒ दूध = रु 209","cue_en":"V = 10.45 L ⇒ Milk = Rs 209"},{"cue_hi":"l = √(16² + 12²) = 20 cm","cue_en":"l = √(256 + 144) = 20 cm"},{"cue_hi":"खुली चादर = 3.14 × 624 = 1959.36 cm² ⇒ रु 156.75","cue_en":"Open sheet = 1959.36 cm² ⇒ Rs 156.75"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1.5,"criterion_hi":"छिन्नक आयतन सूत्र से V = 10449.92 cm³ निकालना","criterion_en":"Computing exact frustum volume 10449.92 cm³"},{"step_no":2,"marks":1,"criterion_hi":"लीटर में बदलकर (10.45 L) दूध का मूल्य रु 209 प्राप्त करना","criterion_en":"Converting to 10.45 litres and finding milk cost Rs 209"},{"step_no":3,"marks":1.5,"criterion_hi":"तिर्यक ऊँचाई l = 20 cm और खुली बाल्टी की चादर 1959.36 cm² निकालना","criterion_en":"Finding l = 20 cm and open-bucket sheet area 1959.36 cm²"},{"step_no":4,"marks":1,"criterion_hi":"चादर का अंतिम मूल्य रु 156.75 शुद्ध गणना सहित लिखना","criterion_en":"Computing final metal sheet cost Rs 156.75"}]$json$::jsonb,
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
-- CHAPTER 14: BSEB-10-MATH-CH14 — Statistics
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-math-ch14',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: सांख्यिकी (Statistics — 10 अंकों का सीधा खजाना!)",
  "title_en": "30-Second Mindmap: Statistics (10 Guaranteed Marks!)",
  "read_time_seconds": 30,
  "central_node": {
    "id": "m14-root",
    "label_hi": "केंद्रीय प्रवृत्ति के माप (Statistics)",
    "label_en": "Measures of Central Tendency",
    "subtitle_hi": "माध्य (Mean) · बहुलक (Mode) · माध्यक (Median) · तोरण (Ogive)",
    "subtitle_en": "Mean · Mode · Median · Ogive Curve"
  },
  "branches": [
    {
      "id": "m14-b1",
      "label_hi": "1. माध्य की 3 विधियाँ (Mean)",
      "label_en": "1. Three Methods for Mean",
      "color": "#1E3A8A",
      "formula_latex": "\\bar{x} = \\frac{\\sum f_i x_i}{\\sum f_i} = a + \\frac{\\sum f_i d_i}{\\sum f_i} = a + h\\frac{\\sum f_i u_i}{\\sum f_i}",
      "children": [
        {
          "id": "m14-b1a",
          "label_hi": "वर्ग-चिह्न xi = (ऊपरी सीमा + निचली सीमा) / 2",
          "label_en": "Class mark xi = (Upper + Lower limit) / 2"
        },
        {
          "id": "m14-b1b",
          "label_hi": "di = xi − a तथा ui = (xi − a) / h (जहाँ a = कल्पित माध्य)",
          "label_en": "di = xi − a and ui = (xi − a) / h (a = assumed mean)"
        }
      ]
    },
    {
      "id": "m14-b2",
      "label_hi": "2. बहुलक (Mode — सबसे अधिक f)",
      "label_en": "2. Mode (Highest Frequency)",
      "color": "#047857",
      "formula_latex": "\\text{Mode} = l + \\left(\\frac{f_1 - f_0}{2f_1 - f_0 - f_2}\\right) \\times h",
      "children": [
        {
          "id": "m14-b2a",
          "label_hi": "f1 = अधिकतम बारंबारता (बहुलक वर्ग), f0 = ठीक पहले, f2 = ठीक बाद",
          "label_en": "f1 = max frequency (modal class), f0 = preceding, f2 = succeeding"
        },
        {
          "id": "m14-b2b",
          "label_hi": "अवर्गीकृत आँकड़ों में सबसे अधिक बार आने वाला मान ही बहुलक है",
          "label_en": "In raw data, the most frequent observation is the Mode"
        }
      ]
    },
    {
      "id": "m14-b3",
      "label_hi": "3. माध्यक (Median — ठीक बीच का मान)",
      "label_en": "3. Median (Exact Middle Value)",
      "color": "#B45309",
      "formula_latex": "\\text{Median} = l + \\left(\\frac{\\frac{n}{2} - cf}{f}\\right) \\times h",
      "children": [
        {
          "id": "m14-b3a",
          "label_hi": "संचयी बारंबारता (cf) बनाएँ; n/2 से ठीक बड़ी cf वाला वर्ग = माध्यक वर्ग",
          "label_en": "Build cf column; class with cf just > n/2 is the median class"
        },
        {
          "id": "m14-b3b",
          "label_hi": "सूत्र में cf = माध्यक वर्ग से ठीक पहले वाले वर्ग की संचयी बारंबारता!",
          "label_en": "Formula cf = cumulative frequency of class PRECEDING median class!"
        }
      ]
    },
    {
      "id": "m14-b4",
      "label_hi": "4. अनुभवजन्य संबंध व तोरण (Ogive)",
      "label_en": "4. Empirical Relation & Ogive",
      "color": "#7C3AED",
      "formula_latex": "3\\,\\text{Median} = \\text{Mode} + 2\\,\\text{Mean}",
      "children": [
        {
          "id": "m14-b4a",
          "label_hi": "बहुलक = 3 माध्यक − 2 माध्य (हर साल BSEB OMR में आता है!)",
          "label_en": "Mode = 3 Median − 2 Mean (annual BSEB OMR staple!)"
        },
        {
          "id": "m14-b4b",
          "label_hi": "कम-प्रकार व अधिक-प्रकार तोरणों के कटान बिंदु का x-निर्देशांक = माध्यक",
          "label_en": "x-coordinate of intersection of less-than & more-than ogives = Median"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "math14-sec1-mean",
    "order": 1,
    "heading_hi": "1. वर्गीकृत आँकड़ों का माध्य (Mean) — 3 विधियाँ और स्मार्ट चयन",
    "heading_en": "1. Mean of Grouped Data — Direct, Assumed Mean & Step-Deviation",
    "analogy_hi": "मान लीजिए आपके गाँव के स्कूल में कक्षा 10 के 40 छात्रों के गणित के अंक वर्गों (0–10, 10–20, ..., 40–50) में लिखे हैं। हर वर्ग का प्रतिनिधि उसका **मध्य-बिंदु यानी वर्ग-चिह्न ($x_i$)** होता है! यदि संख्याएँ छोटी हों तो सीधे गुणा करें (**प्रत्यक्ष विधि**); यदि संख्याएँ बड़ी हों (जैसे 105, 115, 125) तो बीच की संख्या $a$ घटा दें (**कल्पित माध्य**), और यदि सभी अंतर वर्ग-माप $h$ से कटें तो $h$ से भाग देकर $-2, -1, 0, 1, 2$ बना लें (**पग-विचलन विधि**) — तीनों से उत्तर **बिल्कुल एक समान** आता है!",
    "analogy_en": "When exam marks of 40 students are grouped into intervals (0–10, 10–20, ...), each interval is represented by its midpoint **class mark ($x_i$)**. For small numbers use the **Direct Method**; for large numbers shift by an **Assumed Mean ($a$)**; and if class widths $h$ are uniform, scale down to tiny integers $u_i = -2, -1, 0, 1, 2$ (**Step-Deviation Method**) — all three give the **exact same Mean**!",
    "visual_diagram": {
      "type": "FORMULA_CARD",
      "title_hi": "माध्य (Mean) की तीनों विधियाँ एवं वर्ग-चिह्न सूत्र",
      "title_en": "All 3 Grouped-Mean Formulas & Class Mark",
      "formulas": [
        {
          "latex": "x_i = \\frac{\\text{Lower Limit} + \\text{Upper Limit}}{2}",
          "meaning_hi": "वर्ग-चिह्न (Class Mark) — हर वर्ग अंतराल का मध्य-बिंदु",
          "meaning_en": "Class Mark — exact midpoint of each class interval",
          "example_hi": "वर्ग 10–25 का वर्ग-चिह्न = (10 + 25)/2 = 17.5",
          "example_en": "Class mark of 10–25 = (10 + 25)/2 = 17.5"
        },
        {
          "latex": "\\bar{x} = \\frac{\\sum f_i x_i}{\\sum f_i}",
          "meaning_hi": "1. प्रत्यक्ष विधि (Direct Method) — छोटे मानों व अज्ञात बारंबारता f हेतु श्रेष्ठ",
          "meaning_en": "1. Direct Method — best for small numbers & missing frequency f",
          "example_hi": "यदि Σfixi = 162, Σfi = 20 ⇒ माध्य = 8.1",
          "example_en": "If Σfixi = 162, Σfi = 20 ⇒ Mean = 8.1"
        },
        {
          "latex": "\\bar{x} = a + \\frac{\\sum f_i d_i}{\\sum f_i}, \\qquad d_i = x_i - a",
          "meaning_hi": "2. कल्पित माध्य विधि (Assumed Mean) — जब xi बड़े हों",
          "meaning_en": "2. Assumed Mean Method — shrinks large xi values by subtracting a",
          "example_hi": "बीच वाला xi चुनकर di = xi − a निकालें",
          "example_en": "Pick middle xi as a and compute di = xi − a"
        },
        {
          "latex": "\\bar{x} = a + \\left(\\frac{\\sum f_i u_i}{\\sum f_i}\\right) \\times h, \\qquad u_i = \\frac{x_i - a}{h}",
          "meaning_hi": "3. पग-विचलन विधि (Step-Deviation) — सबसे तेज़ जब वर्ग-माप h समान हो!",
          "meaning_en": "3. Step-Deviation Method — fastest when class width h is uniform!",
          "example_hi": "ui हमेशा ..., -2, -1, 0, 1, 2, ... आता है",
          "example_en": "ui always simplifies cleanly to ..., -2, -1, 0, 1, 2, ..."
        }
      ]
    },
    "concept_md_hi": "### अज्ञात बारंबारता $f$ ज्ञात करना (NCERT Ex 14.1 Q3 — BSEB का अति-पसंदीदा 5M प्रश्न)\nयदि दैनिक जेबखर्च का माध्य $\\bar{x} = 18$ रुपये दिया हो और एक वर्ग ($19\\text{–}21$) की बारंबारता $f$ अज्ञात हो:\n1. सारणी बनाकर $\\sum f_i = 44 + f$ तथा $\\sum f_i x_i = 752 + 20f$ निकालें।\n2. प्रत्यक्ष विधि के सूत्र में रखें:\n$$18 = \\frac{752 + 20f}{44 + f} \\implies 18(44 + f) = 752 + 20f$$\n$$792 + 18f = 752 + 20f \\implies 2f = 40 \\implies f = 20$$\n**अवर्गीकृत आँकड़ों का माध्य (OMR):** यदि संख्याएँ $x_1, x_2, \\dots, x_n$ हों, तो $\\bar{x} = \\frac{x_1 + x_2 + \\dots + x_n}{n}$। प्रथम $n$ प्राकृत संख्याओं का माध्य $= \\frac{n + 1}{2}$!",
    "concept_md_en": "### Finding Missing Frequency $f$ (NCERT Ex 14.1 Q3 — High-Yield 5M)\nWith $\\bar{x} = 18$, $\\sum f_i = 44 + f$, and $\\sum f_i x_i = 752 + 20f$:\n$$18(44 + f) = 752 + 20f \\implies 792 - 752 = 2f \\implies f = 20$$\n**Raw Data Shortcut:** Mean of first $n$ natural numbers $= \\frac{n + 1}{2}$.",
    "exam_tip_hi": "अज्ञात बारंबारता $f$ वाले प्रश्न में हमेशा **प्रत्यक्ष विधि (या $a = 20$ कल्पित माध्य)** चुनें — यदि आप उस अज्ञात $f$ वाले वर्ग के $x_i$ को $a$ मान लें तो $d_i = 0$ हो जाता है और गणना आधी रह जाती है!",
    "exam_tip_en": "Pro Tip: In missing-frequency mean problems, picking $a$ as the class mark of the missing-$f$ row makes $f \\cdot d_i = 0$ and cuts calculation time in half!",
    "glossary_terms": [
      {
        "term_hi": "वर्ग-चिह्न",
        "term_en": "Class Mark",
        "pronunciation_hi": "वर्-ग चिह्-न",
        "definition_hi": "किसी वर्ग अंतराल की ऊपरी व निचली सीमाओं का औसत $= \\frac{L + U}{2}$।",
        "definition_en": "Midpoint of a class interval computed as the average of its upper and lower limits."
      },
      {
        "term_hi": "परिसर",
        "term_en": "Range",
        "pronunciation_hi": "प-रि-सर",
        "definition_hi": "दिए गए आँकड़ों के अधिकतम मान और न्यूनतम मान का अंतर ($\\text{Range} = \\text{Max} - \\text{Min}$)।",
        "definition_en": "Difference between the highest and lowest observations ($\\text{Max} - \\text{Min}$)."
      }
    ],
    "quick_check": {
      "q_hi": "यदि आँकड़ों $6, 8, 9, x, 13$ का माध्य $10$ है, तो $x$ का मान क्या होगा?",
      "q_en": "If the mean of observations $6, 8, 9, x, 13$ is $10$, find $x$.",
      "answer_hi": "$\\frac{36 + x}{5} = 10 \\implies 36 + x = 50 \\implies x = 14$।",
      "answer_en": "$\\frac{36 + x}{5} = 10 \\implies x = 14$."
    }
  },
  {
    "id": "math14-sec2-mode-median",
    "order": 2,
    "heading_hi": "2. बहुलक (Mode) और माध्यक (Median) — दो महासूत्र, एक भी गलती नहीं!",
    "heading_en": "2. Mode & Median of Grouped Data — Zero-Mistake Mastery",
    "analogy_hi": "पटना के एक जूते की दुकानदार को सबसे अधिक कौन-सा साइज मँगवाना चाहिए? जो साइज **सबसे ज़्यादा बिकता है** — वही **बहुलक (Mode)** है (अधिकतम बारंबारता $f_1$)! और यदि कक्षा के सभी छात्रों को लंबाई के बढ़ते क्रम में कतार में खड़ा कर दिया जाए, तो **ठीक बीच में खड़ा छात्र** ही **माध्यक (Median)** है!",
    "analogy_en": "A shoe shopkeeper stocks the size that sells **most frequently** — that is the **Mode** (highest frequency $f_1$)! Line up all students from shortest to tallest — the student standing **right in the exact middle** is the **Median**!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "माध्य (Mean), बहुलक (Mode) और माध्यक (Median) की सटीक तुलना",
      "title_en": "Side-by-Side Mastery: Mean vs. Mode vs. Median",
      "headers_hi": [
        "तुलना बिंदु",
        "बहुलक (Mode)",
        "माध्यक (Median)"
      ],
      "headers_en": [
        "Feature",
        "Mode (बहुलक)",
        "Median (माध्यक)"
      ],
      "rows": [
        {
          "cells_hi": [
            "लक्ष्य वर्ग की पहचान",
            "अधिकतम बारंबारता f1 वाला वर्ग = बहुलक वर्ग",
            "n/2 से ठीक बड़ी संचयी बारंबारता (cf) वाला वर्ग = माध्यक वर्ग"
          ],
          "cells_en": [
            "Target Class",
            "Class with maximum frequency f1 (Modal Class)",
            "Class with cf just greater than n/2 (Median Class)"
          ]
        },
        {
          "cells_hi": [
            "अतिरिक्त कॉलम",
            "कोई नया कॉलम नहीं चाहिए (सबसे आसान!)",
            "संचयी बारंबारता (cf) का कॉलम अनिवार्य है"
          ],
          "cells_en": [
            "Extra Table Column",
            "No extra column needed (fastest!)",
            "Cumulative frequency (cf) column is mandatory"
          ]
        },
        {
          "cells_hi": [
            "वर्गीकृत सूत्र",
            "l + [(f1 − f0) / (2f1 − f0 − f2)] × h",
            "l + [(n/2 − cf) / f] × h"
          ],
          "cells_en": [
            "Grouped Formula",
            "l + [(f1 − f0) / (2f1 − f0 − f2)] × h",
            "l + [(n/2 − cf) / f] × h"
          ]
        },
        {
          "cells_hi": [
            "सबसे बड़ी सावधानी",
            "f0 = पहले का, f1 = बहुलक वर्ग का, f2 = बाद का (क्रम 0-1-2!)",
            "cf हमेशा माध्यक वर्ग से ठीक ऊपर वाले वर्ग का लेना है!"
          ],
          "cells_en": [
            "Critical Caution",
            "Keep order f0 (before), f1 (modal), f2 (after)",
            "Always take cf of the class ABOVE the median class!"
          ]
        },
        {
          "cells_hi": [
            "असतत वर्ग (जैसे 118–126, 127–135)",
            "पहले सतत बनाएँ: निचली से 0.5 घटाएँ, ऊपरी में 0.5 जोड़ें",
            "सतत सीमाएँ (117.5–126.5, 126.5–135.5) बनाकर ही l व h लें!"
          ],
          "cells_en": [
            "Inclusive classes (118–126, 127–135)",
            "Make continuous first: lower − 0.5, upper + 0.5",
            "Always use continuous boundaries (117.5–126.5) for l and h!"
          ]
        }
      ]
    },
    "concept_md_hi": "### BSEB 2-अंकीय / 5-अंकीय उदाहरण: बहुलक की गणना (Ex 14.2 Q1)\nयदि आयु-वर्ग $35\\text{–}45$ की बारंबारता सबसे अधिक $f_1 = 23$ है, इससे ठीक पहले $f_0 = 21$ तथा ठीक बाद $f_2 = 14$ है (वर्ग-माप $h = 10$, निचली सीमा $l = 35$):\n$$\\text{Mode} = 35 + \\left(\\frac{23 - 21}{2(23) - 21 - 14}\\right) \\times 10 = 35 + \\frac{2}{46 - 35} \\times 10 = 35 + \\frac{20}{11} = 35 + 1.82 = 36.82$$\n\n### अवर्गीकृत आँकड़ों का माध्यक (OMR में हर साल आता है!)\n1. पहले आँकड़ों को **बढ़ते क्रम (Ascending Order)** में सजाएँ — यह कदम कभी न भूलें!\n2. यदि पदों की संख्या $n$ **विषम (Odd)** हो: माध्यक $= \\left(\\frac{n + 1}{2}\\right)$वाँ पद।\n3. यदि $n$ **सम (Even)** हो: माध्यक $= \\frac{x_{n/2} + x_{n/2 + 1}}{2}$ (अर्थात् बीच के दोनों पदों का औसत)।",
    "concept_md_en": "### Worked Example: Mode (Ex 14.2 Q1)\nWith $l = 35, h = 10, f_0 = 21, f_1 = 23, f_2 = 14$:\n$$\\text{Mode} = 35 + \\frac{23 - 21}{46 - 35} \\times 10 = 35 + \\frac{20}{11} \\approx 36.82$$\n**Raw Data Median:** Always sort in ascending order first! For odd $n$, pick the $\\frac{n+1}{2}$-th value; for even $n$, average the two middle values.",
    "exam_tip_hi": "बहुलक में 0–1–2 ट्रिक: ऊपर $f_1 - f_0$ (केवल पहले वाला घटाएँ) और नीचे $2f_1 - f_0 - f_2$ (दोनों घटाएँ)! उत्तर हमेशा बहुलक वर्ग $[l, l+h]$ के बीच ही आना चाहिए!",
    "exam_tip_en": "Built-in error check: Your final Mode MUST fall inside the modal class $[l, l+h]$, and your final Median MUST fall inside the median class!",
    "glossary_terms": [
      {
        "term_hi": "संचयी बारंबारता",
        "term_en": "Cumulative Frequency (cf)",
        "pronunciation_hi": "सं-च-यी बा-रं-बा-र-ता",
        "definition_hi": "प्रथम वर्ग से लेकर किसी दिए गए वर्ग तक की सभी बारंबारताओं का क्रमिक योगफल।",
        "definition_en": "Running total of frequencies added sequentially from the first class up to the current class."
      },
      {
        "term_hi": "बहुलक वर्ग",
        "term_en": "Modal Class",
        "pronunciation_hi": "ब-हु-लक वर्-ग",
        "definition_hi": "वर्गीकृत बारंबारता सारणी में सबसे अधिक बारंबारता ($f_1$) वाला वर्ग अंतराल।",
        "definition_en": "The class interval having the highest frequency ($f_1$) in a grouped distribution."
      }
    ],
    "quick_check": {
      "q_hi": "आँकड़ों $7, 3, 5, 8, 6, 10, 9, 12$ का माध्यक (Median) ज्ञात करें।",
      "q_en": "Find the median of the observations $7, 3, 5, 8, 6, 10, 9, 12$.",
      "answer_hi": "बढ़ता क्रम: $3, 5, 6, 7, 8, 9, 10, 12$ ($n = 8$) $\\implies$ माध्यक $= \\frac{7 + 8}{2} = 7.5$।",
      "answer_en": "Sorted: $3, 5, 6, 7, 8, 9, 10, 12$ ($n = 8$) $\\implies \\text{Median} = \\frac{7 + 8}{2} = 7.5$."
    }
  },
  {
    "id": "math14-sec3-empirical-ogive",
    "order": 3,
    "heading_hi": "3. अनुभवजन्य संबंध (3 Median = Mode + 2 Mean) और तोरण (Ogive Curve)",
    "heading_en": "3. Empirical Relation (3 Median = Mode + 2 Mean) & Ogive Curves",
    "analogy_hi": "यदि किसी सवाल में माध्य, माध्यक और बहुलक में से कोई **दो मान** दिए हों और तीसरा निकालना हो, तो पूरी सारणी बनाने की ज़रूरत नहीं — बस जादुई समीकरण **$3\\,\\text{Median} = \\text{Mode} + 2\\,\\text{Mean}$** लगाइए! और जब संचयी बारंबारता ($cf$) को ग्राफ़ पेपर पर बिंदु लगाकर चिकने वक्र से जोड़ा जाता है, तो उसे **तोरण (Ogive)** कहते हैं — \"कम प्रकार\" (चढ़ता वक्र) और \"अधिक प्रकार\" (उतरता वक्र) जहाँ काटते हैं, उसके ठीक नीचे X-अक्ष पर **माध्यक** मिल जाता है!",
    "analogy_en": "Given any two of Mean, Median, and Mode, find the third instantly using **$3\\,\\text{Median} = \\text{Mode} + 2\\,\\text{Mean}$**! And when cumulative frequency ($cf$) is plotted as a smooth curve, you get an **Ogive** — the x-coordinate where the rising \"Less-than\" ogive meets the falling \"More-than\" ogive is the exact **Median**!",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "कम-प्रकार एवं अधिक-प्रकार तोरण (Ogive) के कटान बिंदु से माध्यक की प्राप्ति",
      "title_en": "Locating the Median from Less-Than & More-Than Ogive Intersection",
      "caption_hi": "दोनों तोरणों के प्रतिच्छेद बिंदु P से X-अक्ष पर डाला गया लंब माध्यक (Median) देता है, और Y-अक्ष पर n/2 होता है।",
      "caption_en": "Dropping a perpendicular from intersection P to the X-axis gives the exact Median, while its Y-coordinate equals n/2.",
      "viewBox": "0 0 600 280",
      "elements": [
        {
          "kind": "arrow",
          "x1": 80,
          "y1": 230,
          "x2": 550,
          "y2": 230,
          "stroke": "#334155",
          "strokeWidth": 2.2
        },
        {
          "kind": "arrow",
          "x1": 80,
          "y1": 230,
          "x2": 80,
          "y2": 25,
          "stroke": "#334155",
          "strokeWidth": 2.2
        },
        {
          "kind": "path",
          "d": "M 110 220 Q 220 195 310 130 T 500 45",
          "fill": "none",
          "stroke": "#1E3A8A",
          "strokeWidth": 3.2
        },
        {
          "kind": "path",
          "d": "M 110 45 Q 220 70 310 130 T 500 220",
          "fill": "none",
          "stroke": "#D97706",
          "strokeWidth": 3.2
        },
        {
          "kind": "line",
          "x1": 310,
          "y1": 130,
          "x2": 310,
          "y2": 230,
          "stroke": "#059669",
          "strokeWidth": 2.2,
          "dashed": true
        },
        {
          "kind": "line",
          "x1": 80,
          "y1": 130,
          "x2": 310,
          "y2": 130,
          "stroke": "#059669",
          "strokeWidth": 2,
          "dashed": true
        },
        {
          "kind": "circle",
          "cx": 310,
          "cy": 130,
          "r": 6,
          "fill": "#DC2626"
        },
        {
          "kind": "label",
          "x": 540,
          "y": 250,
          "text_hi": "वर्ग सीमाएँ (X-अक्ष)",
          "text_en": "Class Limits (X-axis)",
          "fill": "#334155",
          "fontSize": 12,
          "anchor": "end",
          "bold": true
        },
        {
          "kind": "label",
          "x": 88,
          "y": 38,
          "text_hi": "संचयी बारंबारता (cf)",
          "text_en": "Cumulative Freq (cf)",
          "fill": "#334155",
          "fontSize": 12,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "label",
          "x": 70,
          "y": 134,
          "text_hi": "n/2",
          "text_en": "n/2",
          "fill": "#059669",
          "fontSize": 13,
          "anchor": "end",
          "bold": true
        },
        {
          "kind": "label",
          "x": 310,
          "y": 252,
          "text_hi": "माध्यक (Median)",
          "text_en": "Median",
          "fill": "#059669",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 325,
          "y": 122,
          "text_hi": "P (कटान बिंदु)",
          "text_en": "P (Intersection)",
          "fill": "#DC2626",
          "fontSize": 12,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "label",
          "x": 470,
          "y": 38,
          "text_hi": "कम प्रकार तोरण (चढ़ता)",
          "text_en": "Less-Than Ogive (Rising)",
          "fill": "#1E3A8A",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 455,
          "y": 210,
          "text_hi": "अधिक प्रकार तोरण (उतरता)",
          "text_en": "More-Than Ogive (Falling)",
          "fill": "#D97706",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        }
      ]
    },
    "concept_md_hi": "### अनुभवजन्य संबंध (Empirical Formula — BSEB में हर वर्ष 1–2 OMR पक्के!)\n$$3\\,\\text{Median} = \\text{Mode} + 2\\,\\text{Mean}$$\nइसके तीनों रूप याद रखें:\n1. $\\text{Mode} = 3\\,\\text{Median} - 2\\,\\text{Mean}$\n2. $\\text{Mean} = \\frac{3\\,\\text{Median} - \\text{Mode}}{2}$\n3. $\\text{Median} = \\frac{\\text{Mode} + 2\\,\\text{Mean}}{3}$\n\n### तोरण (Ogive) के दो नियम (Ex 14.4)\n- **से कम प्रकार का तोरण (Less-Than Ogive):** X-अक्ष पर **ऊपरी सीमाएँ (Upper Limits)** और Y-अक्ष पर संचयी बारंबारता लेते हैं। वक्र ऊपर की ओर चढ़ता है।\n- **से अधिक प्रकार का तोरण (More-Than Ogive):** X-अक्ष पर **निचली सीमाएँ (Lower Limits)** और Y-अक्ष पर नीचे से जुड़ी संचयी बारंबारता लेते हैं। वक्र नीचे की ओर उतरता है।\n- **माध्यक केवल आलेख (तोरण) द्वारा निकाला जा सकता है;** बहुलक आयतचित्र (Histogram) से निकलता है!",
    "concept_md_en": "### Empirical Formula (Guaranteed Annual BSEB OMR!)\n$$3\\,\\text{Median} = \\text{Mode} + 2\\,\\text{Mean} \\iff \\text{Mode} = 3\\,\\text{Median} - 2\\,\\text{Mean}$$\n### Two Ogive Rules (Ex 14.4)\n- **Less-than Ogive:** Plot (Upper Limits, $cf$) — rises upward.\n- **More-than Ogive:** Plot (Lower Limits, reverse $cf$) — slopes downward.\n- The **x-coordinate** of their intersection equals the exact **Median**!",
    "exam_tip_hi": "याद करने की अचूक ट्रिक: **3 माध्यक = 1 बहुलक + 2 माध्य** ($3 = 1 + 2$)! कभी 2 और 3 आपस में न बदलें!",
    "exam_tip_en": "Never mix up coefficients: **$3$ Median = $1$ Mode + $2$ Mean** (notice $3 = 1 + 2$)!",
    "glossary_terms": [
      {
        "term_hi": "तोरण",
        "term_en": "Ogive (Cumulative Frequency Curve)",
        "pronunciation_hi": "तो-रण",
        "definition_hi": "वर्ग सीमाओं और संचयी बारंबारता को ग्राफ़ पर खींचकर बनाया गया चिकना वक्र जिससे माध्यक ज्ञात होता है।",
        "definition_en": "Smooth graph of cumulative frequency versus class limits used to locate the median graphically."
      },
      {
        "term_hi": "अनुभवजन्य संबंध",
        "term_en": "Empirical Relationship",
        "pronunciation_hi": "अ-नु-भव-जन्-य सं-बं-ध",
        "definition_hi": "माध्य, माध्यक और बहुलक को जोड़ने वाला सूत्र: $3\\,\\text{Median} = \\text{Mode} + 2\\,\\text{Mean}$।",
        "definition_en": "Approximate statistical link among averages: $3\\,\\text{Median} = \\text{Mode} + 2\\,\\text{Mean}$."
      }
    ],
    "quick_check": {
      "q_hi": "यदि किसी बंटन का माध्य $8.9$ और माध्यक $9$ है, तो बहुलक (Mode) क्या होगा?",
      "q_en": "If a distribution has Mean $= 8.9$ and Median $= 9$, find the Mode.",
      "answer_hi": "$\\text{Mode} = 3(9) - 2(8.9) = 27 - 17.8 = 9.2$।",
      "answer_en": "$\\text{Mode} = 3(9) - 2(8.9) = 27 - 17.8 = 9.2$."
    }
  },
  {
    "id": "math14-sec4-missing-xy",
    "order": 4,
    "heading_hi": "4. अज्ञात बारंबारताएँ x और y निकालना (Ex 14.3 Q2 — BSEB 5-अंकीय सुपरहिट)",
    "heading_en": "4. Solving Missing Frequencies x & y in Median Problems (Ex 14.3 Q2)",
    "analogy_hi": "जब माध्यक की सारणी में दो अज्ञात बारंबारताएँ $x$ और $y$ छिपी हों, तो घबराएँ नहीं! प्रश्न आपको हमेशा **दो सुराग** देता है: (1) कुल योग $n$ (जैसे $n = 60$) जिससे पहला समीकरण $x + y = \\text{const}$ बनता है, और (2) **माध्यक का मान** (जैसे $28.5$) जो सीधे बता देता है कि माध्यक वर्ग कौन-सा है ($20\\text{–}30$)! बस माध्यक सूत्र से तुरंत $x$ और फिर $y$ निकल आता है!",
    "analogy_en": "When two frequencies $x$ and $y$ are missing in a median table, the problem ALWAYS hands you two clues: (1) total $n$ gives $x + y = \\text{const}$, and (2) the given Median (e.g., $28.5$) immediately pinpoints the median class ($20\\text{–}30$)! Plug into the Median formula to unlock $x$, then $y$!",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "अज्ञात बारंबारता x, y ज्ञात करने के 4 चरण (Ex 14.3 Q2)",
      "title_en": "4 Steps to Find Missing Frequencies x and y (Ex 14.3 Q2)",
      "direction": "TB",
      "steps": [
        {
          "id": "m14s1",
          "label_hi": "चरण 1: संचयी बारंबारता (cf) कॉलम x व y के पदों में बनाएँ",
          "label_en": "Step 1: Build cf Column in Terms of x and y",
          "detail_hi": "अंतिम cf को कुल योग n (= 60) के बराबर रखें ⇒ 45 + x + y = 60 ⇒ x + y = 15।",
          "detail_en": "Equate last cf to n (= 60) ⇒ 45 + x + y = 60 ⇒ x + y = 15.",
          "accent": "indigo"
        },
        {
          "id": "m14s2",
          "label_hi": "चरण 2: दिए गए माध्यक (28.5) से माध्यक वर्ग पहचानें",
          "label_en": "Step 2: Locate Median Class Directly from Given Median (28.5)",
          "detail_hi": "चूँकि 28.5 अंतराल 20–30 के बीच है, अतः माध्यक वर्ग = 20–30 (l = 20, f = 20, h = 10)।",
          "detail_en": "Since 28.5 lies in 20–30, median class = 20–30 (l = 20, f = 20, h = 10).",
          "accent": "amber"
        },
        {
          "id": "m14s3",
          "label_hi": "चरण 3: माध्यक सूत्र में cf = (5 + x) रखकर x निकालें",
          "label_en": "Step 3: Substitute cf = (5 + x) into Median Formula for x",
          "detail_hi": "28.5 = 20 + [(30 − 5 − x)/20] × 10 ⇒ 8.5 = (25 − x)/2 ⇒ 17 = 25 − x ⇒ x = 8।",
          "detail_en": "28.5 = 20 + [(25 − x)/2] ⇒ 17 = 25 − x ⇒ x = 8.",
          "accent": "emerald"
        },
        {
          "id": "m14s4",
          "label_hi": "चरण 4: समीकरण (1) से y का मान प्राप्त करें",
          "label_en": "Step 4: Find y from Equation (1)",
          "detail_hi": "x + y = 15 में x = 8 रखने पर y = 15 − 8 = 7।",
          "detail_en": "Put x = 8 into x + y = 15 ⇒ y = 7.",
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
    "concept_md_hi": "### असतत (Inclusive) वर्ग को सतत (Exclusive) कैसे बनाएँ? (Ex 14.3 Q4 — पत्तियों की लंबाई)\nयदि वर्ग $118\\text{–}126$, $127\\text{–}135$, $136\\text{–}144$ दिए हों (जहाँ $126$ और $127$ के बीच $1$ का अंतर है):\n- अंतर का आधा $= \\frac{1}{2} = 0.5$।\n- हर **निचली सीमा से $0.5$ घटाएँ** और हर **ऊपरी सीमा में $0.5$ जोड़ें**:\n$$117.5\\text{–}126.5, \\quad 126.5\\text{–}135.5, \\quad 135.5\\text{–}144.5$$\n- अब वर्ग-माप $h = 126.5 - 117.5 = 9$ (ध्यान दें: $126 - 118 = 8$ नहीं बल्कि **$h = 9$** है!)।",
    "concept_md_en": "### Converting Inclusive to Continuous Classes (Ex 14.3 Q4)\nFor gaps like $118\\text{–}126$, $127\\text{–}135$: subtract $0.5$ from lower limits and add $0.5$ to upper limits to get $117.5\\text{–}126.5$, $126.5\\text{–}135.5$. Crucially, class width $h = 126.5 - 117.5 = 9$ (NOT $8$)!",
    "exam_tip_hi": "अज्ञात बारंबारता वाले सवाल में `-(5 + x)` खोलते समय कोष्ठक का ध्यान रखें: `30 - (5 + x) = 25 - x` (न कि `25 + x`)!",
    "exam_tip_en": "Watch the minus sign when expanding brackets: $30 - (5 + x) = 25 - x$, NOT $25 + x$!",
    "glossary_terms": [
      {
        "term_hi": "सतत वर्ग अंतराल",
        "term_en": "Continuous (Exclusive) Class Interval",
        "pronunciation_hi": "स-तत वर्-ग अं-त-राल",
        "definition_hi": "जहाँ एक वर्ग की ऊपरी सीमा अगले वर्ग की निचली सीमा के ठीक बराबर होती है (जैसे 10–20, 20–30)।",
        "definition_en": "Class intervals where each upper limit equals the next lower limit (e.g., 10–20, 20–30)."
      },
      {
        "term_hi": "वर्ग-माप",
        "term_en": "Class Size (h)",
        "pronunciation_hi": "वर्-ग मा-प",
        "definition_hi": "सतत वर्ग की ऊपरी सीमा और निचली सीमा का अंतर ($h = U - L$)।",
        "definition_en": "Difference between upper and lower limits of a continuous class ($h = U - L$)."
      }
    ],
    "quick_check": {
      "q_hi": "असतत वर्ग अंतराल $118\\text{–}126, 127\\text{–}135, 136\\text{–}144$ को सतत बनाने पर वास्तविक वर्ग-माप $h$ कितना होगा?",
      "q_en": "After converting inclusive classes $118\\text{–}126, 127\\text{–}135$ to continuous classes, what is the true class size $h$?",
      "answer_hi": "$126.5 - 117.5 = 9$।",
      "answer_en": "$126.5 - 117.5 = 9$."
    }
  },
  {
    "id": "math14-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (NCERT/SCERT बिहार) प्रश्नावली 14.1–14.4 के संपूर्ण हल",
    "heading_en": "5. Complete NCERT/SCERT Bihar Exercises 14.1–14.4 Worked Reference",
    "analogy_hi": "प्रश्नावली 14.1 (माध्य), 14.2 (बहुलक), 14.3 (माध्यक) और 14.4 (तोरण) के प्रमुख प्रश्नों के सटीक उत्तर नीचे संकलित हैं।",
    "analogy_en": "Master answer key across Exercises 14.1 (Mean), 14.2 (Mode), 14.3 (Median), and 14.4 (Ogives).",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "NCERT प्रश्नावली 14.1–14.4 — संपूर्ण संख्यात्मक उत्तर तालिका",
      "title_en": "NCERT Exercises 14.1–14.4 — Worked Solutions Reference",
      "headers_hi": [
        "प्र. सं.",
        "प्रश्न सारांश",
        "मुख्य विधि / मान",
        "सटीक अंतिम उत्तर"
      ],
      "headers_en": [
        "Q. No.",
        "Problem Summary",
        "Method / Key Values",
        "Exact Final Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "Ex 14.1 Q1",
            "20 घरों में पौधों की संख्या का माध्य",
            "प्रत्यक्ष विधि: Σfixi = 162, Σfi = 20",
            "8.1 पौधे"
          ],
          "cells_en": [
            "Ex 14.1 Q1",
            "Mean plants across 20 houses",
            "Direct: 162 / 20",
            "8.1 plants"
          ]
        },
        {
          "cells_hi": [
            "Ex 14.1 Q3",
            "दैनिक जेबखर्च माध्य = 18; अज्ञात बारंबारता f",
            "18 = (752 + 20f)/(44 + f)",
            "f = 20"
          ],
          "cells_en": [
            "Ex 14.1 Q3",
            "Pocket allowance mean = 18; find missing f",
            "18(44+f) = 752 + 20f",
            "f = 20"
          ]
        },
        {
          "cells_hi": [
            "Ex 14.2 Q1",
            "रोगियों की आयु का बहुलक और माध्य",
            "बहुलक वर्ग 35–45 (f1=23, f0=21, f2=14)",
            "बहुलक = 36.8 वर्ष, माध्य = 35.37 वर्ष"
          ],
          "cells_en": [
            "Ex 14.2 Q1",
            "Mode & Mean of patient ages",
            "Modal 35–45 (f1=23, f0=21, f2=14)",
            "Mode = 36.8 yrs, Mean = 35.37 yrs"
          ]
        },
        {
          "cells_hi": [
            "Ex 14.2 Q2",
            "225 बिजली उपकरणों का बहुलक जीवनकाल",
            "बहुलक वर्ग 60–80 (f1=61, f0=52, f2=38)",
            "65.625 घंटे"
          ],
          "cells_en": [
            "Ex 14.2 Q2",
            "Modal lifetime of 225 electrical units",
            "Modal 60–80 (f1=61, f0=52, f2=38)",
            "65.625 hours"
          ]
        },
        {
          "cells_hi": [
            "Ex 14.3 Q1",
            "68 उपभोक्ताओं की बिजली खपत: माध्यक, माध्य, बहुलक",
            "माध्यक वर्ग 125–145 (n/2=34, cf=22, f=20)",
            "माध्यक = 137, माध्य = 137.05, बहुलक = 135.76"
          ],
          "cells_en": [
            "Ex 14.3 Q1",
            "68 consumers electricity: Median, Mean, Mode",
            "Median 125–145 (n/2=34, cf=22, f=20)",
            "Median=137, Mean=137.05, Mode=135.76"
          ]
        },
        {
          "cells_hi": [
            "Ex 14.3 Q2",
            "माध्यक = 28.5, n = 60; अज्ञात x व y ज्ञात करें",
            "x + y = 15; 28.5 = 20 + (25 − x)/2",
            "x = 8, y = 7"
          ],
          "cells_en": [
            "Ex 14.3 Q2",
            "Median = 28.5, n = 60; find x and y",
            "x + y = 15; 17 = 25 − x",
            "x = 8, y = 7"
          ]
        },
        {
          "cells_hi": [
            "Ex 14.3 Q4",
            "40 पत्तियों की माध्यक लंबाई (सतत वर्ग h = 9)",
            "वर्ग 144.5–153.5 (n/2=20, cf=17, f=12)",
            "146.75 mm"
          ],
          "cells_en": [
            "Ex 14.3 Q4",
            "Median length of 40 leaves (continuous h=9)",
            "Class 144.5–153.5 (cf=17, f=12)",
            "146.75 mm"
          ]
        },
        {
          "cells_hi": [
            "Ex 14.4 Q2",
            "35 छात्रों के भार का कम-प्रकार तोरण से माध्यक",
            "ऊपरी सीमाएँ (38, 40, ..., 52) बनाम cf; n/2 = 17.5",
            "46.5 kg"
          ],
          "cells_en": [
            "Ex 14.4 Q2",
            "Less-than ogive median weight of 35 students",
            "Upper limits vs cf; n/2 = 17.5",
            "46.5 kg"
          ]
        }
      ]
    },
    "concept_md_hi": "### संपूर्ण हल: NCERT Ex 14.3 Q1 (माध्यक निकालना — BSEB का गोल्डन प्रश्न)\n**दिया है:** कुल उपभोक्ता $n = 68 \\implies \\frac{n}{2} = 34$।\n- संचयी बारंबारताएँ: $4, 9, 22, 42, 56, 64, 68$।\n- $34$ से ठीक बड़ी संचयी बारंबारता $42$ है, जो वर्ग **$125\\text{–}145$** की है।\n- अतः $l = 125$, $cf = 22$ (ठीक पहले वाला!), $f = 20$, $h = 20$।\n$$\\text{Median} = 125 + \\left(\\frac{34 - 22}{20}\\right) \\times 20 = 125 + 12 = 137\\text{ units}$$",
    "concept_md_en": "### Complete Solution: NCERT Ex 14.3 Q1 (Median)\n- $n = 68 \\implies \\frac{n}{2} = 34$; cf just above $34$ is $42$ (class $125\\text{–}145$).\n- With $l = 125, cf = 22, f = 20, h = 20$:\n$$\\text{Median} = 125 + \\frac{34 - 22}{20} \\times 20 = 137\\text{ units}$$",
    "exam_tip_hi": "माध्यक व बहुलक के 5-अंकीय सवालों में हर पद ($l, h, n/2, cf, f$ या $f_0, f_1, f_2$) को सारणी के नीचे अलग से सूचीबद्ध कर दें — इससे 1.5 अंक सीधे सुरक्षित हो जाते हैं!",
    "exam_tip_en": "Always list every parameter ($l, h, n/2, cf, f$ or $f_0, f_1, f_2$) explicitly below your table before substituting!",
    "glossary_terms": [
      {
        "term_hi": "माध्यक वर्ग",
        "term_en": "Median Class",
        "pronunciation_hi": "माध्-यक वर्-ग",
        "definition_hi": "वह वर्ग अंतराल जिसकी संचयी बारंबारता $\\frac{n}{2}$ से ठीक बड़ी (या बराबर) होती है।",
        "definition_en": "Class interval whose cumulative frequency is just greater than or equal to $n/2$."
      },
      {
        "term_hi": "पग-विचलन",
        "term_en": "Step Deviation (ui)",
        "pronunciation_hi": "प-ग वि-च-लन",
        "definition_hi": "विचलन $(x_i - a)$ को वर्ग-माप $h$ से भाग देने पर प्राप्त छोटा पूर्णांक $u_i = \\frac{x_i - a}{h}$।",
        "definition_en": "Scaled deviation $u_i = (x_i - a)/h$ that reduces large class marks to small integers."
      }
    ],
    "quick_check": {
      "q_hi": "यदि किसी बारंबारता बंटन में माध्यक वर्ग $20\\text{–}30$ है, $n = 50$, $cf = 15$, $f = 20$ और $h = 10$, तो माध्यक क्या होगा?",
      "q_en": "If median class is $20\\text{–}30$ with $n = 50, cf = 15, f = 20, h = 10$, compute the Median.",
      "answer_hi": "$20 + \\frac{25 - 15}{20} \\times 10 = 20 + 5 = 25$।",
      "answer_en": "$20 + \\frac{10}{20} \\times 10 = 25$."
    }
  },
  {
    "id": "math14-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड विगत वर्षों के प्रश्न (BSEB PYQ 2018–2025 मास्टर बैंक)",
    "heading_en": "6. Bihar Board Previous Years Questions (BSEB PYQ 2018–2025 Master Bank)",
    "analogy_hi": "बिहार बोर्ड में सांख्यिकी (अध्याय 14) सबसे ज़्यादा अंक देने वाला अध्याय है — हर साल **5–6 OMR प्रश्न** + **1–2 लघु उत्तरीय (2M)** + **1 पक्का 5-अंकीय प्रश्न** आता है!",
    "analogy_en": "Statistics is the single most scoring 10-mark powerhouse in BSEB — reliably bringing **5–6 OMR MCQs**, **1–2 Short 2M**, and **1 guaranteed 5M question**!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB मैट्रिक परीक्षा (2018–2025) — अध्याय 14 (सांख्यिकी) PYQ बैंक",
      "title_en": "BSEB Class 10 Board Exam (2018–2025) — Chapter 14 PYQ Archive",
      "headers_hi": [
        "वर्ष व प्रकार",
        "बोर्ड में पूछा गया प्रश्न",
        "त्वरित उत्तर"
      ],
      "headers_en": [
        "Year & Type",
        "Actual Board Question",
        "Quick Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "2019, 2021, 2024 (OMR)",
            "आँकड़ों 12, 17, 81, 26, 38, 42, 57, 62 का परिसर (Range) क्या है?",
            "Max − Min = 81 − 12 = 69"
          ],
          "cells_en": [
            "2019, 2021, 2024 (OMR)",
            "Find the Range of 12, 17, 81, 26, 38, 42, 57, 62.",
            "81 − 12 = 69"
          ]
        },
        {
          "cells_hi": [
            "2020, 2023, 2025 (OMR)",
            "संचयी बारंबारता वक्र कहलाती है:",
            "तोरण (Ogive)"
          ],
          "cells_en": [
            "2020, 2023, 2025 (OMR)",
            "A cumulative frequency curve is called:",
            "Ogive"
          ]
        },
        {
          "cells_hi": [
            "2018, 2022, 2024 (OMR)",
            "माध्य, माध्यक और बहुलक के बीच सही संबंध है:",
            "बहुलक = 3 माध्यक − 2 माध्य"
          ],
          "cells_en": [
            "2018, 2022, 2024 (OMR)",
            "Correct relation among Mean, Median, and Mode:",
            "Mode = 3 Median − 2 Mean"
          ]
        },
        {
          "cells_hi": [
            "2021, 2023, 2025 (OMR)",
            "प्रथम पाँच पूर्ण संख्याओं (0, 1, 2, 3, 4) का माध्य क्या होगा?",
            "(0+1+2+3+4)/5 = 10/5 = 2"
          ],
          "cells_en": [
            "2021, 2023, 2025 (OMR)",
            "Mean of the first five whole numbers (0, 1, 2, 3, 4):",
            "10 / 5 = 2"
          ]
        },
        {
          "cells_hi": [
            "2019, 2022, 2025 (5M)",
            "वर्गीकृत बारंबारता सारणी से माध्यक = 28.5, n = 60 के लिए x और y निकालें।",
            "x = 8, y = 7 (Ex 14.3 Q2)"
          ],
          "cells_en": [
            "2019, 2022, 2025 (5M)",
            "Find missing x and y when Median = 28.5 and n = 60.",
            "x = 8, y = 7 (Ex 14.3 Q2)"
          ]
        }
      ]
    },
    "concept_md_hi": "### OMR जाल सावधानी: प्रथम 5 \"प्राकृत\" बनाम \"पूर्ण\" बनाम \"अभाज्य\" संख्याओं का माध्य!\n- प्रथम 5 **प्राकृत संख्याएँ** ($1, 2, 3, 4, 5$) $\\implies$ माध्य $= 3$।\n- प्रथम 5 **पूर्ण संख्याएँ** ($0, 1, 2, 3, 4$) $\\implies$ माध्य $= 2$।\n- प्रथम 5 **अभाज्य संख्याएँ** ($2, 3, 5, 7, 11$) $\\implies$ माध्य $= \\frac{28}{5} = 5.6$ (और माध्यक $= 5$)।\n- प्रथम 5 **विषम संख्याएँ** ($1, 3, 5, 7, 9$) $\\implies$ माध्य $= 5$।",
    "concept_md_en": "### OMR Trap Alert: Natural vs. Whole vs. Prime Means\n- First 5 Natural ($1,2,3,4,5$) $\\implies$ Mean $= 3$.\n- First 5 Whole ($0,1,2,3,4$) $\\implies$ Mean $= 2$.\n- First 5 Prime ($2,3,5,7,11$) $\\implies$ Mean $= 5.6$, Median $= 5$.",
    "exam_tip_hi": "\"केंद्रीय प्रवृत्ति की सबसे उपयुक्त माप कौन-सी है?\" $\\Rightarrow$ **माध्य (Mean)**! और \"कौन-सा आलेख से नहीं निकाला जा सकता?\" $\\Rightarrow$ **माध्य** (बहुलक आयतचित्र से और माध्यक तोरण से निकलता है)!",
    "exam_tip_en": "Classic OMR theory: Most standard measure of central tendency = **Mean**; measure NOT directly read from a graph = **Mean** (Mode uses histogram, Median uses ogive)!",
    "glossary_terms": [
      {
        "term_hi": "आयतचित्र",
        "term_en": "Histogram",
        "pronunciation_hi": "आ-यत-चि-त्र",
        "definition_hi": "वर्गीकृत बारंबारता बंटन का स्तंभ-आलेख जिससे बहुलक (Mode) आलेखीय विधि से निकाला जाता है।",
        "definition_en": "Adjacent bar graph of grouped frequencies used to estimate Mode graphically."
      },
      {
        "term_hi": "बहुलक मान",
        "term_en": "Modal Value",
        "pronunciation_hi": "ब-हु-लक मा-न",
        "definition_hi": "दिए गए प्रेक्षणों में सबसे अधिक बार (अधिकतम बारंबारता से) आने वाला प्रेक्षण।",
        "definition_en": "The observation occurring with the maximum frequency in a dataset."
      }
    ],
    "quick_check": {
      "q_hi": "यदि आँकड़ों $2, 3, 5, 7, 11$ (प्रथम 5 अभाज्य संख्याएँ) का माध्य और माध्यक पूछा जाए, तो वे क्या होंगे?",
      "q_en": "Find the mean and median of the first 5 prime numbers ($2, 3, 5, 7, 11$).",
      "answer_hi": "माध्य $= \\frac{28}{5} = 5.6$ तथा माध्यक $= 5$।",
      "answer_en": "Mean $= 5.6$ and Median $= 5$."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [
    {
      "latex": "\\bar{x} = \\frac{\\sum f_i x_i}{\\sum f_i} = a + h\\frac{\\sum f_i u_i}{\\sum f_i}",
      "label_hi": "वर्गीकृत माध्य (प्रत्यक्ष व पग-विचलन)",
      "label_en": "Grouped Mean (Direct & Step-Deviation)",
      "when_to_use_hi": "वर्गीकृत आँकड़ों का माध्य निकालने में।",
      "when_to_use_en": "To compute mean of grouped frequency tables."
    },
    {
      "latex": "\\text{Mode} = l + \\left(\\frac{f_1 - f_0}{2f_1 - f_0 - f_2}\\right)h",
      "label_hi": "वर्गीकृत आँकड़ों का बहुलक",
      "label_en": "Mode of Grouped Data",
      "when_to_use_hi": "अधिकतम बारंबारता f1 वाला वर्ग चुनकर।",
      "when_to_use_en": "Pick modal class with highest frequency f1."
    },
    {
      "latex": "\\text{Median} = l + \\left(\\frac{\\frac{n}{2} - cf}{f}\\right)h",
      "label_hi": "वर्गीकृत आँकड़ों का माध्यक",
      "label_en": "Median of Grouped Data",
      "when_to_use_hi": "cf पिछले वर्ग की लेकर माध्यक या x, y निकालने में।",
      "when_to_use_en": "Use preceding class cf to compute median or missing x, y."
    },
    {
      "latex": "3\\,\\text{Median} = \\text{Mode} + 2\\,\\text{Mean}",
      "label_hi": "अनुभवजन्य संबंध (Empirical Formula)",
      "label_en": "Empirical Relationship",
      "when_to_use_hi": "कोई दो औसत दिए हों तो तीसरा तुरंत निकालने में।",
      "when_to_use_en": "Find the third average instantly from any two."
    }
  ],
  "key_dates_or_facts": [
    {
      "tag": "परिसर (Range)",
      "fact_hi": "परिसर = अधिकतम मान − न्यूनतम मान।",
      "fact_en": "Range = Maximum observation − Minimum observation."
    },
    {
      "tag": "वर्ग-चिह्न",
      "fact_hi": "वर्ग-चिह्न = (ऊपरी सीमा + निचली सीमा) / 2।",
      "fact_en": "Class mark = (Upper limit + Lower limit) / 2."
    },
    {
      "tag": "तोरण (Ogive)",
      "fact_hi": "संचयी बारंबारता वक्र = तोरण; दोनों तोरणों का कटान x-निर्देशांक = माध्यक।",
      "fact_en": "Cumulative frequency curve = Ogive; intersection x-value = Median."
    },
    {
      "tag": "पूर्ण संख्याएँ",
      "fact_hi": "प्रथम 5 पूर्ण संख्याएँ (0–4) का माध्य = 2; प्राकृत (1–5) का माध्य = 3।",
      "fact_en": "Mean of first 5 whole numbers = 2; first 5 natural numbers = 3."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "माध्यक सूत्र में cf के स्थान पर माध्यक वर्ग की ही संचयी बारंबारता रख देना।",
      "mistake_en": "Plugging the median class’s own cf into the Median formula.",
      "fix_hi": "सूत्र का cf हमेशा माध्यक वर्ग से ठीक पहले (ऊपर) वाले वर्ग की संचयी बारंबारता होती है।",
      "fix_en": "Always take cf of the class immediately PRECEDING the median class."
    },
    {
      "mistake_hi": "अवर्गीकृत आँकड़ों का माध्यक बिना बढ़ते क्रम में सजाए सीधे बीच वाला अंक चुन लेना।",
      "mistake_en": "Picking the middle number without sorting raw data in ascending order.",
      "fix_hi": "सबसे पहले आँकड़ों को छोटे से बड़े क्रम में सजाएँ, तभी माध्यक चुनें।",
      "fix_en": "ALWAYS sort raw observations in ascending order before picking the median."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "अनुभवजन्य संबंध, परिसर, वर्ग-चिह्न व अवर्गीकृत माध्य/माध्यक/बहुलक (OMR)",
      "topic_en": "Empirical Relation, Range, Class Mark & Raw Averages (OMR)",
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
      "topic_hi": "वर्गीकृत माध्य, बहुलक, माध्यक व अज्ञात x, y (5M)",
      "topic_en": "Grouped Mean, Mode, Median & Missing x, y (5M)",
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
  'bseb-10-math-ch14',
  3,
  'छात्र वर्गीकृत आँकड़ों का माध्य (तीनों विधियों से), बहुलक और माध्यक निकाल सकेंगे, अनुभवजन्य संबंध लागू कर सकेंगे तथा तोरण से माध्यक पढ़ सकेंगे।',
  'Students will compute grouped Mean, Mode, and Median, apply the empirical formula, solve missing frequencies, and read the Median from an Ogive.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "वर्ग-चिह्न एवं माध्य की तीनों विधियाँ",
    "phase_en": "Class Mark & Three Grouped-Mean Methods",
    "teacher_action_hi": "एक ही छोटी सारणी को तीनों विधियों (प्रत्यक्ष, कल्पित माध्य, पग-विचलन) से हल करके दिखाएँ कि उत्तर समान आता है। फिर Ex 14.1 Q3 (अज्ञात f = 20) कराएँ।",
    "teacher_action_en": "Solve one dataset via all three methods to show identical results, then solve missing frequency f (Ex 14.1 Q3).",
    "student_check_hi": "छात्रों से 15–35 वर्ग का वर्ग-चिह्न (25) और 6, 8, 9, x, 13 (माध्य 10) में x निकलवाएँ।",
    "student_check_en": "Cold-call class mark of 15–35 (25) and missing x in raw mean."
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "बहुलक (0-1-2 नियम) एवं माध्यक (cf निर्माण)",
    "phase_en": "Mode (0-1-2 Rule) & Median (cf Column)",
    "teacher_action_hi": "बहुलक वर्ग पहचानने और f0, f1, f2 अंकित करने की 0-1-2 ट्रिक सिखाएँ। फिर माध्यक सारणी में cf बनाकर Ex 14.3 Q1 व Q2 (x=8, y=7) हल कराएँ।",
    "teacher_action_en": "Teach the 0-1-2 pattern for Mode and cf-column construction for Median, solving Ex 14.3 Q1 and Q2.",
    "student_check_hi": "बोर्ड सारणी पर माध्यक वर्ग चुनने के बाद पूछें कि सूत्र में किस पंक्ति का cf जाएगा।",
    "student_check_en": "Verify students pick the cf of the row ABOVE the median class."
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "अनुभवजन्य संबंध, असतत वर्ग व तोरण (Ogive)",
    "phase_en": "Empirical Relation, Continuous Limits & Ogive",
    "teacher_action_hi": "3 Median = Mode + 2 Mean पर 5 त्वरित OMR अभ्यास कराएँ। ग्राफ़ बोर्ड पर कम-प्रकार व अधिक-प्रकार तोरण बनाकर कटान बिंदु से माध्यक दिखाएँ।",
    "teacher_action_en": "Drill 5 fast OMR problems on 3 Median = Mode + 2 Mean and plot less-than & more-than ogives intersecting at the Median.",
    "student_check_hi": "पूछें: यदि माध्य = 10 और माध्यक = 11, तो बहुलक क्या होगा? (13)",
    "student_check_en": "Quick check: Mean = 10, Median = 11 ⇒ Mode = ? (13)"
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड सूत्र बॉक्स — अध्याय 14 (सांख्यिकी)",
    "heading_en": "Blackboard Formula Box — Chapter 14 (Statistics)",
    "points_hi": [
      "माध्य: प्रत्यक्ष = Σfixi / Σfi | पग-विचलन = a + h(Σfiui / Σfi)",
      "बहुलक = l + [(f1 − f0) / (2f1 − f0 − f2)] × h",
      "माध्यक = l + [(n/2 − cf) / f] × h (cf ठीक पहले वर्ग की!)",
      "अनुभवजन्य सूत्र: 3 माध्यक = बहुलक + 2 माध्य | परिसर = Max − Min"
    ],
    "points_en": [
      "Mean: Direct = Σfixi / Σfi | Step-Dev = a + h(Σfiui / Σfi)",
      "Mode = l + [(f1 − f0) / (2f1 − f0 − f2)] × h",
      "Median = l + [(n/2 − cf) / f] × h (cf of preceding class!)",
      "Empirical: 3 Median = Mode + 2 Mean | Range = Max − Min"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "कक्षा के 9 छात्रों की ऊँचाई कतार (माध्यक-बहुलक लाइव)",
    "title_en": "Live Height-Queue Median & Mode Activity",
    "materials_hi": "कोई सामग्री नहीं — केवल कक्षा के 9 छात्र व चॉक।",
    "materials_en": "Zero cost — 9 volunteer students and chalk.",
    "steps_hi": "9 छात्रों को ऊँचाई के बढ़ते क्रम में सामने खड़ा करें। 5वाँ (बीच का) छात्र तुरंत माध्यक बन जाता है! फिर सभी के जूते का नंबर बोर्ड पर लिखकर सबसे ज़्यादा आने वाला नंबर (बहुलक) खोजें।",
    "steps_en": "Line up 9 students from shortest to tallest — the 5th student is literally the Median! Then list shoe sizes on the board to spot the Mode."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "Ex 14.1 Q1 (माध्य), Ex 14.2 Q1 (बहुलक) और 10 अवर्गीकृत OMR प्रश्न हल करें।",
    "task_en": "Solve Ex 14.1 Q1 (Mean), Ex 14.2 Q1 (Mode), and 10 raw-data OMR drills."
  },
  {
    "level": "BOARD",
    "task_hi": "Ex 14.1 Q3 (अज्ञात f = 20) और Ex 14.3 Q1 (माध्यक = 137) हल करें।",
    "task_en": "Solve Ex 14.1 Q3 (missing f = 20) and Ex 14.3 Q1 (Median = 137)."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "Ex 14.3 Q2 (अज्ञात x = 8, y = 7) तथा Ex 14.4 Q2 का कम-प्रकार तोरण ग्राफ़ पेपर पर बनाएँ।",
    "task_en": "Solve Ex 14.3 Q2 (x = 8, y = 7) and plot the less-than ogive of Ex 14.4 Q2."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र बहुलक और माध्यक में असतत वर्ग (118–126) का वर्ग-माप 126 − 118 = 8 ले लेते हैं।",
    "misconception_en": "Computing class width of 118–126 as 8 instead of 9.",
    "correction_hi": "गिनकर दिखाएँ: 118, 119, 120, 121, 122, 123, 124, 125, 126 कुल 9 मान हैं; सतत सीमा 117.5–126.5 से h = 9 आता है।",
    "correction_en": "Show continuous boundaries 117.5–126.5 directly yield h = 9."
  },
  {
    "misconception_hi": "अनुभवजन्य सूत्र में 3 और 2 उल्टा लिखकर 3 Mean = Mode + 2 Median बना देना।",
    "misconception_en": "Swapping coefficients to write 3 Mean = Mode + 2 Median.",
    "correction_hi": "याद कराएँ: बहुलक = 3 माध्यक − 2 माध्य (अंग्रेजी वर्णमाला क्रम: Mean, Median, Mode — सबसे बड़ा गुणक 3 हमेशा बीच वाले Median के साथ!)।",
    "correction_en": "Remember: Mode = 3 Median − 2 Mean — coefficient 3 ALWAYS stays with Median!"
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
    '10000021-0014-4000-8000-000000000001', 'bseb-10-math', 'bseb-10-math-ch14', 'बहुलक व माध्यक फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2024',
    'वर्गीकृत आँकड़ों के बहुलक और माध्यक के सूत्र दोहराएँ।',
    'Recall the grouped-data formulas for Mode and Median.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "वर्गीकृत आँकड़ों के बहुलक (Mode) तथा माध्यक (Median) के सटीक सूत्र लिखें।",
  "front_en": "State exact grouped-data formulas for Mode and Median.",
  "back_hi": "बहुलक = l + [(f1 − f0)/(2f1 − f0 − f2)] × h | माध्यक = l + [(n/2 − cf)/f] × h (जहाँ cf ठीक पहले वर्ग की संचयी बारंबारता है)।",
  "back_en": "Mode = l + [(f1 − f0)/(2f1 − f0 − f2)]h | Median = l + [(n/2 − cf)/f]h (cf of preceding class).",
  "pronunciation_hi": "ब-हु-लक · माध्-यक · सं-च-यी बा-रं-बा-र-ता",
  "mnemonic_hi": "ट्रिक: बहुलक में 0-1-2 की गिनती; माध्यक में आधा n/2 घटाव पिछला cf!",
  "mnemonic_en": "Mode uses 0-1-2; Median uses half-n minus preceding cf!",
  "formula_latex": "\\text{Mode} = l + \\frac{f_1 - f_0}{2f_1 - f_0 - f_2}h, \\quad \\text{Median} = l + \\frac{\\frac{n}{2} - cf}{f}h"
}$json$::jsonb,
    true
  ),
  (
    '10000021-0014-4000-8000-000000000002', 'bseb-10-math', 'bseb-10-math-ch14', 'अनुभवजन्य सूत्र व तोरण फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2025',
    'अनुभवजन्य संबंध, परिसर, वर्ग-चिह्न और तोरण के नियम याद करें।',
    'Recall empirical relation, range, class mark, and ogive rules.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "माध्य-माध्यक-बहुलक का अनुभवजन्य संबंध, परिसर (Range) और तोरण के कटान बिंदु का अर्थ बताएँ।",
  "front_en": "State the empirical relation, Range formula, and meaning of Ogive intersection.",
  "back_hi": "3 माध्यक = बहुलक + 2 माध्य (अर्थात् बहुलक = 3 माध्यक − 2 माध्य) | परिसर = Max − Min | दोनों तोरणों के कटान का x-निर्देशांक = माध्यक।",
  "back_en": "3 Median = Mode + 2 Mean | Range = Max − Min | x-coordinate of ogive intersection = Median.",
  "pronunciation_hi": "अ-नु-भव-जन्-य सं-बं-ध · तो-रण व-क्र",
  "mnemonic_hi": "याद रखें: 3M(edian) = Mode + 2M(ean) — 3 हमेशा माध्यक के साथ!",
  "mnemonic_en": "3 always stays with Median: 3 Median = Mode + 2 Mean!",
  "formula_latex": "3\\,\\text{Median} = \\text{Mode} + 2\\,\\text{Mean}"
}$json$::jsonb,
    true
  ),
  (
    '10000021-0014-4000-8000-000000000003', 'bseb-10-math', 'bseb-10-math-ch14', 'सांख्यिकी सूत्र मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2023',
    'सांख्यिकी पद (स्तंभ A) को सही परिभाषा / सूत्र (स्तंभ B) से मिलाएँ:',
    'Match each statistical concept (Column A) with its exact formula or graph (Column B):',
    NULL, NULL,
    'वर्ग-चिह्न, परिसर, तोरण और अनुभवजन्य सूत्र का मिलान करें।', 'Match class mark, range, ogive, and empirical formula.',
    'वर्ग-चिह्न = (L+U)/2, परिसर = Max − Min, संचयी बारंबारता वक्र = तोरण, बहुलक = 3 माध्यक − 2 माध्य।', 'Class mark = (L+U)/2, Range = Max − Min, cf curve = Ogive, Mode = 3 Median − 2 Mean.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "सांख्यिकी पदों के सही जोड़े मिलाएँ",
  "instruction_en": "Match each statistical term accurately",
  "pairs": [
    {
      "id": "m14-mp1",
      "left_hi": "वर्ग-चिह्न (Class Mark)",
      "left_en": "Class Mark",
      "right_hi": "(ऊपरी सीमा + निचली सीमा) / 2",
      "right_en": "(Upper limit + Lower limit) / 2"
    },
    {
      "id": "m14-mp2",
      "left_hi": "परिसर (Range)",
      "left_en": "Range",
      "right_hi": "अधिकतम मान − न्यूनतम मान",
      "right_en": "Maximum − Minimum value"
    },
    {
      "id": "m14-mp3",
      "left_hi": "संचयी बारंबारता वक्र",
      "left_en": "Cumulative frequency curve",
      "right_hi": "तोरण (Ogive — माध्यक हेतु)",
      "right_en": "Ogive (locates Median)"
    },
    {
      "id": "m14-mp4",
      "left_hi": "अनुभवजन्य बहुलक सूत्र",
      "left_en": "Empirical Mode formula",
      "right_hi": "3 माध्यक − 2 माध्य",
      "right_en": "3 Median − 2 Mean"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000021-0014-4000-8000-000000000004', 'bseb-10-math', 'bseb-10-math-ch14', 'तोरण (Ogive) चित्र नामांकन', 'PRACTICE', 'DIAGRAM_LABEL', 'FOUNDATION', 'BSEB 2024',
    'तोरण (Ogive) आलेख में चिह्नित भागों (1), (2) और (3) को पहचानें:',
    'Identify labeled parts (1), (2), and (3) on the Ogive graph:',
    NULL, NULL,
    'ऊपर चढ़ता वक्र कम-प्रकार, नीचे उतरता वक्र अधिक-प्रकार, और कटान के नीचे X-अक्ष पर माध्यक होता है।', 'Rising curve is less-than ogive, falling curve is more-than ogive, and X-foot of intersection is Median.',
    '(1) कम-प्रकार तोरण, (2) अधिक-प्रकार तोरण, (3) माध्यक (Median)।', '(1) Less-than Ogive, (2) More-than Ogive, (3) Median.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "DIAGRAM_LABEL",
  "instruction_hi": "तोरण ग्राफ़ के तीनों भाग (1), (2) और (3) पहचानें",
  "instruction_en": "Select the exact names for Ogive features (1), (2), and (3)",
  "diagram": {
    "type": "SVG_DIAGRAM",
    "title_hi": "तोरण (Ogive) वक्र द्वारा माध्यक ज्ञात करना",
    "title_en": "Finding Median Using Ogive Curves",
    "caption_hi": "कम-प्रकार और अधिक-प्रकार संचयी बारंबारता वक्रों का प्रतिच्छेद।",
    "caption_en": "Intersection of less-than and more-than cumulative frequency curves.",
    "viewBox": "0 0 560 250",
    "elements": [
      {
        "kind": "arrow",
        "x1": 70,
        "y1": 210,
        "x2": 510,
        "y2": 210,
        "stroke": "#334155",
        "strokeWidth": 2
      },
      {
        "kind": "arrow",
        "x1": 70,
        "y1": 210,
        "x2": 70,
        "y2": 25,
        "stroke": "#334155",
        "strokeWidth": 2
      },
      {
        "kind": "path",
        "d": "M 100 200 Q 200 175 290 120 T 470 40",
        "fill": "none",
        "stroke": "#1E3A8A",
        "strokeWidth": 3
      },
      {
        "kind": "path",
        "d": "M 100 40 Q 200 65 290 120 T 470 200",
        "fill": "none",
        "stroke": "#D97706",
        "strokeWidth": 3
      },
      {
        "kind": "line",
        "x1": 290,
        "y1": 120,
        "x2": 290,
        "y2": 210,
        "stroke": "#059669",
        "strokeWidth": 2,
        "dashed": true
      },
      {
        "kind": "circle",
        "cx": 290,
        "cy": 120,
        "r": 5.5,
        "fill": "#DC2626"
      },
      {
        "kind": "label",
        "x": 58,
        "y": 124,
        "text_hi": "n/2",
        "text_en": "n/2",
        "fill": "#059669",
        "fontSize": 12,
        "anchor": "end",
        "bold": true
      }
    ]
  },
  "hotspots": [
    {
      "id": "m14-h1",
      "x": 420,
      "y": 62,
      "label_code": "1",
      "answer_hi": "कम-प्रकार तोरण (Less-Than Ogive)",
      "answer_en": "Less-Than Ogive",
      "options_hi": [
        "कम-प्रकार तोरण (Less-Than Ogive)",
        "अधिक-प्रकार तोरण (More-Than Ogive)",
        "माध्यक (Median)"
      ],
      "options_en": [
        "Less-Than Ogive",
        "More-Than Ogive",
        "Median"
      ]
    },
    {
      "id": "m14-h2",
      "x": 420,
      "y": 178,
      "label_code": "2",
      "answer_hi": "अधिक-प्रकार तोरण (More-Than Ogive)",
      "answer_en": "More-Than Ogive",
      "options_hi": [
        "कम-प्रकार तोरण (Less-Than Ogive)",
        "अधिक-प्रकार तोरण (More-Than Ogive)",
        "माध्यक (Median)"
      ],
      "options_en": [
        "Less-Than Ogive",
        "More-Than Ogive",
        "Median"
      ]
    },
    {
      "id": "m14-h3",
      "x": 290,
      "y": 210,
      "label_code": "3",
      "answer_hi": "माध्यक (Median)",
      "answer_en": "Median",
      "options_hi": [
        "कम-प्रकार तोरण (Less-Than Ogive)",
        "अधिक-प्रकार तोरण (More-Than Ogive)",
        "माध्यक (Median)"
      ],
      "options_en": [
        "Less-Than Ogive",
        "More-Than Ogive",
        "Median"
      ]
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000021-0014-4000-8000-000000000005', 'bseb-10-math', 'bseb-10-math-ch14', 'अनुभवजन्य संबंध वाक्य निर्माण', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB 2023',
    'माध्य, माध्यक और बहुलक के बीच का अनुभवजन्य संबंध सही क्रम में बनाएँ:',
    'Assemble the empirical relationship among Mean, Median, and Mode:',
    NULL, NULL,
    '"तीन माध्यक" से प्रारंभ करके "होता है" पर समाप्त करें।', 'Start with "तीन माध्यक" and end with "होता है".',
    'सही कथन: "तीन माध्यक बराबर बहुलक धन दो माध्य होता है"।', 'Exact statement: "तीन माध्यक बराबर बहुलक धन दो माध्य होता है".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "सांख्यिकी का अनुभवजन्य संबंध वाक्य सजाएँ",
  "prompt_en": "Arrange the empirical relation sentence accurately",
  "grammar_formula": "बायाँ पक्ष (तीन माध्यक) + बराबर + दायाँ पक्ष (बहुलक धन दो माध्य)",
  "tokens": [
    "तीन",
    "माध्यक",
    "बराबर",
    "बहुलक",
    "धन",
    "दो",
    "माध्य",
    "होता",
    "है"
  ],
  "distractors": [
    "चार",
    "परिसर"
  ],
  "correct_sentence": "तीन माध्यक बराबर बहुलक धन दो माध्य होता है",
  "pronunciation_hi": "तीन माध्-यक ब-रा-बर ब-हु-लक धन दो माध्-य हो-ता है"
}$json$::jsonb,
    true
  ),
  (
    '10000021-0014-4000-8000-000000000006', 'bseb-10-math', 'bseb-10-math-ch14', 'माध्यक cf चयन परिदृश्य लैब', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2024',
    'एक सारणी में $n = 68$ ($n/2 = 34$) है। वर्ग $105\text{–}125$ की $cf = 22$ है और अगले वर्ग $125\text{–}145$ की बारंबारता $f = 20$ व $cf = 42$ है। माध्यक सूत्र में सही मान चुनें:',
    'In a table with $n = 68$ ($n/2 = 34$), class $105\text{–}125$ has $cf = 22$ and class $125\text{–}145$ has $f = 20, cf = 42$. Choose the exact Median substitution:',
    NULL, NULL,
    'माध्यक वर्ग $125\text{–}145$ है, पर सूत्र में $cf$ उससे ठीक पहले वाले वर्ग ($22$) की ली जाती है!', 'Median class is $125\text{–}145$, so $l = 125, f = 20$, and formula $cf$ is the preceding value $22$!',
    'l = 125, n/2 = 34, cf = 22 (पिछला वर्ग!), f = 20, h = 20 ⇒ Median = 125 + [(34 − 22)/20] × 20 = 137।', 'Using preceding cf = 22 gives Median = 125 + [(34 − 22)/20] × 20 = 137.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "BSEB 5-अंकीय जाँच: माध्यक सूत्र में सही cf का चुनाव",
  "scene_title_en": "BSEB 5-Mark Audit: Picking the Right cf in Median Formula",
  "prompt_hi": "किस छात्र ने माध्यक का मान 100% शुद्ध निकाला?",
  "prompt_en": "Which student substituted into the Median formula correctly?",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "cf = 42 रखकर 125 + [(34 − 42)/20] × 20 = 117 निकालना।",
      "label_en": "Use cf = 42 to get 125 + [(34 − 42)/20] × 20 = 117."
    },
    {
      "id": "c2",
      "icon": "Sigma",
      "label_hi": "माध्यक वर्ग 125–145 से l = 125, f = 20 और ठीक पहले वर्ग की cf = 22 रखकर 125 + 12 = 137 निकालना।",
      "label_en": "Take l = 125, f = 20 from 125–145 and preceding cf = 22 to get 125 + [(34 − 22)/20] × 20 = 137."
    },
    {
      "id": "c3",
      "icon": "PenTool",
      "label_hi": "l = 105 और cf = 22 रखकर 105 + 12 = 117 निकालना।",
      "label_en": "Take l = 105 from the previous class and get 117."
    },
    {
      "id": "c4",
      "icon": "List",
      "label_hi": "n = 68 को सीधा सूत्र में रखकर 125 + [(68 − 22)/20] × 20 निकालना।",
      "label_en": "Plug full n = 68 instead of n/2 = 34 into the formula."
    }
  ],
  "correct_choice_id": "c2"
}$json$::jsonb,
    true
  ),
  (
    '10000021-0014-4000-8000-000000000007', 'bseb-10-math', 'bseb-10-math-ch14', 'संचयी बारंबारता वक्र (तोरण)', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'संचयी बारंबारता वक्र (Cumulative Frequency Curve) को क्या कहते हैं?',
    'What is a cumulative frequency curve called?',
    $json$[{"key":"A","text_hi":"आयतचित्र","text_en":"Histogram"},{"key":"B","text_hi":"तोरण (Ogive)","text_en":"Ogive"},{"key":"C","text_hi":"दंड आलेख","text_en":"Bar graph"},{"key":"D","text_hi":"बारंबारता बहुभुज","text_en":"Frequency polygon"}]$json$::jsonb, 'B',
    'इसके कटान बिंदु के x-निर्देशांक से माध्यक प्राप्त होता है।', 'The x-coordinate of its intersection yields the Median.',
    'संचयी बारंबारता वक्र को तोरण (Ogive) कहा जाता है।', 'A cumulative frequency curve is known as an Ogive.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000021-0014-4000-8000-000000000008', 'bseb-10-math', 'bseb-10-math-ch14', 'परिसर (Range) गणना', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2025',
    'आँकड़ों $12, 17, 81, 26, 38, 42, 57, 62$ का परिसर (Range) क्या होगा?',
    'What is the Range of the data $12, 17, 81, 26, 38, 42, 57, 62$?',
    $json$[{"key":"A","text_hi":"$69$","text_en":"$69$"},{"key":"B","text_hi":"$50$","text_en":"$50$"},{"key":"C","text_hi":"$64$","text_en":"$64$"},{"key":"D","text_hi":"$93$","text_en":"$93$"}]$json$::jsonb, 'A',
    'सबसे बड़े मान ($81$) में से सबसे छोटा मान ($12$) घटाएँ।', 'Subtract the minimum ($12$) from the maximum ($81$).',
    'परिसर $= 81 - 12 = 69$।', 'Range $= 81 - 12 = 69$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000021-0014-4000-8000-000000000009', 'bseb-10-math', 'bseb-10-math-ch14', 'अनुभवजन्य संबंध सूत्र', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2023',
    'यदि किसी बारंबारता बंटन का माध्य $8.9$ तथा माध्यक $9$ हो, तो उसका बहुलक होगा:',
    'If the Mean of a distribution is $8.9$ and its Median is $9$, then its Mode is:',
    $json$[{"key":"A","text_hi":"$8.8$","text_en":"$8.8$"},{"key":"B","text_hi":"$9.1$","text_en":"$9.1$"},{"key":"C","text_hi":"$9.2$","text_en":"$9.2$"},{"key":"D","text_hi":"$9.5$","text_en":"$9.5$"}]$json$::jsonb, 'C',
    '$\text{Mode} = 3\,\text{Median} - 2\,\text{Mean}$ लगाएँ।', 'Apply $\text{Mode} = 3\,\text{Median} - 2\,\text{Mean}$.',
    '$\text{Mode} = 3(9) - 2(8.9) = 27 - 17.8 = 9.2$।', '$\text{Mode} = 27 - 17.8 = 9.2$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000021-0014-4000-8000-000000000010', 'bseb-10-math', 'bseb-10-math-ch14', 'प्रथम पाँच पूर्ण संख्याओं का माध्य', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'प्रथम पाँच पूर्ण संख्याओं (Whole Numbers) का माध्य कौन होगा?',
    'What is the mean of the first five whole numbers?',
    $json$[{"key":"A","text_hi":"$3$","text_en":"$3$"},{"key":"B","text_hi":"$2.5$","text_en":"$2.5$"},{"key":"C","text_hi":"$4$","text_en":"$4$"},{"key":"D","text_hi":"$2$","text_en":"$2$"}]$json$::jsonb, 'D',
    'पूर्ण संख्याएँ $0$ से शुरू होती हैं: $0, 1, 2, 3, 4$।', 'Whole numbers start at $0$: $0, 1, 2, 3, 4$.',
    'माध्य $= \frac{0 + 1 + 2 + 3 + 4}{5} = \frac{10}{5} = 2$।', 'Mean $= \frac{10}{5} = 2$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000021-0014-4000-8000-000000000011', 'bseb-10-math', 'bseb-10-math-ch14', 'बहुलक पहचान (अवर्गीकृत)', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2022',
    'प्रेक्षणों $3, 4, 7, 2, 7, 6, 7, 9$ का बहुलक (Mode) क्या होगा?',
    'What is the Mode of the observations $3, 4, 7, 2, 7, 6, 7, 9$?',
    $json$[{"key":"A","text_hi":"$7$","text_en":"$7$"},{"key":"B","text_hi":"$3$","text_en":"$3$"},{"key":"C","text_hi":"$6$","text_en":"$6$"},{"key":"D","text_hi":"$9$","text_en":"$9$"}]$json$::jsonb, 'A',
    'जो संख्या सबसे अधिक बार आई है उसे गिनें।', 'Count which number appears the maximum number of times.',
    'यहाँ $7$ सर्वाधिक $3$ बार आया है, अतः बहुलक $= 7$।', '$7$ appears $3$ times (most frequent), so Mode $= 7$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000021-0014-4000-8000-000000000012', 'bseb-10-math', 'bseb-10-math-ch14', 'अवर्गीकृत माध्यक गणना', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2021',
    'आँकड़ों $8, 12, 7, 14, 6, 13, 15$ का माध्यक (Median) क्या होगा?',
    'What is the Median of the data $8, 12, 7, 14, 6, 13, 15$?',
    $json$[{"key":"A","text_hi":"$14$","text_en":"$14$"},{"key":"B","text_hi":"$12$","text_en":"$12$"},{"key":"C","text_hi":"$8$","text_en":"$8$"},{"key":"D","text_hi":"$13$","text_en":"$13$"}]$json$::jsonb, 'B',
    'पहले बढ़ते क्रम में सजाकर ठीक चौथा पद चुनें।', 'Sort in ascending order first and pick the 4th value.',
    'बढ़ता क्रम: $6, 7, 8, 12, 13, 14, 15 \implies$ चौथा पद $= 12$।', 'Sorted: $6, 7, 8, 12, 13, 14, 15 \implies$ middle value $= 12$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000021-0014-4000-8000-000000000013', 'bseb-10-math', 'bseb-10-math-ch14', 'अज्ञात मान x (माध्य से)', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2023',
    'यदि $6, 8, 9, x$ और $13$ का माध्य $10$ है, तो $x$ का मान होगा:',
    'If the mean of $6, 8, 9, x$, and $13$ is $10$, then $x$ equals:',
    $json$[{"key":"A","text_hi":"$12$","text_en":"$12$"},{"key":"B","text_hi":"$16$","text_en":"$16$"},{"key":"C","text_hi":"$14$","text_en":"$14$"},{"key":"D","text_hi":"$15$","text_en":"$15$"}]$json$::jsonb, 'C',
    'पाँचों का कुल योग $5 \times 10 = 50$ होना चाहिए।', 'The sum of all five numbers must equal $5 \times 10 = 50$.',
    '$36 + x = 50 \implies x = 14$।', '$36 + x = 50 \implies x = 14$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000021-0014-4000-8000-000000000014', 'bseb-10-math', 'bseb-10-math-ch14', 'तोरण कटान बिंदु का निर्देशांक', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2025',
    'यदि किसी बंटन के कम-प्रकार और अधिक-प्रकार तोरणों का प्रतिच्छेद बिंदु $(20.5, 35)$ है, तो उस बंटन का माध्यक (Median) क्या होगा?',
    'If the less-than and more-than ogives of a distribution intersect at $(20.5, 35)$, what is the Median?',
    $json$[{"key":"A","text_hi":"$35$","text_en":"$35$"},{"key":"B","text_hi":"$70$","text_en":"$70$"},{"key":"C","text_hi":"$55.5$","text_en":"$55.5$"},{"key":"D","text_hi":"$20.5$","text_en":"$20.5$"}]$json$::jsonb, 'D',
    'कटान बिंदु $(x, y)$ में $x$-निर्देशांक माध्यक और $y$-निर्देशांक $\frac{n}{2}$ होता है।', 'In intersection $(x, y)$, the $x$-coordinate is Median and $y$-coordinate is $n/2$.',
    'प्रतिच्छेद बिंदु का $x$-निर्देशांक $= 20.5$ ही अभीष्ट माध्यक है।', 'The $x$-coordinate $20.5$ is the exact Median.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000021-0014-4000-8000-000000000015', 'bseb-10-math', 'bseb-10-math-ch14', 'Exam Pool: वर्ग-चिह्न गणना', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2024',
    'वर्ग अंतराल $130\text{–}150$ का वर्ग-चिह्न (Class Mark) क्या होगा?',
    'What is the Class Mark of the interval $130\text{–}150$?',
    $json$[{"key":"A","text_hi":"$140$","text_en":"$140$"},{"key":"B","text_hi":"$135$","text_en":"$135$"},{"key":"C","text_hi":"$145$","text_en":"$145$"},{"key":"D","text_hi":"$20$","text_en":"$20$"}]$json$::jsonb, 'A',
    '$\frac{130 + 150}{2}$ निकालें।', 'Compute $\frac{130 + 150}{2}$.',
    'वर्ग-चिह्न $= \frac{280}{2} = 140$।', 'Class mark $= \frac{280}{2} = 140$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000021-0014-4000-8000-000000000016', 'bseb-10-math', 'bseb-10-math-ch14', 'Exam Pool: आलेखीय विधि से नहीं निकलने वाला माप', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2023',
    'निम्नलिखित में से केंद्रीय प्रवृत्ति का कौन-सा माप आलेखीय विधि (Graph) से सीधे ज्ञात नहीं किया जा सकता?',
    'Which measure of central tendency CANNOT be determined directly from a graph?',
    $json$[{"key":"A","text_hi":"माध्यक (Median)","text_en":"Median"},{"key":"B","text_hi":"माध्य (Mean)","text_en":"Mean"},{"key":"C","text_hi":"बहुलक (Mode)","text_en":"Mode"},{"key":"D","text_hi":"उपर्युक्त सभी","text_en":"All of the above"}]$json$::jsonb, 'B',
    'बहुलक आयतचित्र से और माध्यक तोरण से निकलता है।', 'Mode comes from histogram and Median from ogive.',
    'माध्य (Mean) केवल गणना से निकलता है, इसे सीधे आलेख से नहीं पढ़ा जाता।', 'Mean cannot be read directly from a graph.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000021-0014-4000-8000-000000000017', 'bseb-10-math', 'bseb-10-math-ch14', 'Exam Pool: सतत वर्ग अंतराल का वर्ग-माप', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2022',
    'असतत वर्गों $11\text{–}15, 16\text{–}20, 21\text{–}25$ को सतत बनाने पर प्रत्येक वर्ग की लंबाई (वर्ग-माप $h$) कितनी होगी?',
    'After converting inclusive classes $11\text{–}15, 16\text{–}20, 21\text{–}25$ to continuous classes, what is the class size $h$?',
    $json$[{"key":"A","text_hi":"$4$","text_en":"$4$"},{"key":"B","text_hi":"$4.5$","text_en":"$4.5$"},{"key":"C","text_hi":"$5$","text_en":"$5$"},{"key":"D","text_hi":"$6$","text_en":"$6$"}]$json$::jsonb, 'C',
    'सतत सीमाएँ $10.5\text{–}15.5$ का अंतर निकालें।', 'Subtract limits of continuous class $10.5\text{–}15.5$.',
    '$h = 15.5 - 10.5 = 5$।', '$h = 15.5 - 10.5 = 5$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000021-0014-4000-8000-000000000018', 'bseb-10-math', 'bseb-10-math-ch14', 'Exam Pool: अनुभवजन्य से माध्य ज्ञात करना', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2025',
    'यदि किसी बंटन का माध्यक $24$ और बहुलक $20$ है, तो इसका माध्य (Mean) होगा:',
    'If a distribution has Median $= 24$ and Mode $= 20$, then its Mean is:',
    $json$[{"key":"A","text_hi":"$22$","text_en":"$22$"},{"key":"B","text_hi":"$24$","text_en":"$24$"},{"key":"C","text_hi":"$28$","text_en":"$28$"},{"key":"D","text_hi":"$26$","text_en":"$26$"}]$json$::jsonb, 'D',
    '$2\,\text{Mean} = 3\,\text{Median} - \text{Mode}$ हल करें।', 'Solve $2\,\text{Mean} = 3(24) - 20$.',
    '$2\,\text{Mean} = 72 - 20 = 52 \implies \text{Mean} = 26$।', '$2\,\text{Mean} = 52 \implies \text{Mean} = 26$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000021-0014-4000-8000-000000000019', 'bseb-10-math', 'bseb-10-math-ch14', 'लघु उत्तरीय (2 अंक): वर्गीकृत बहुलक की गणना', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2024',
    'निम्नलिखित बारंबारता बंटन का बहुलक (Mode) ज्ञात कीजिए: वर्ग $0\text{–}20, 20\text{–}40, 40\text{–}60, 60\text{–}80, 80\text{–}100$ तथा बारंबारताएँ क्रमशः $10, 35, 52, 61, 38$ हैं।',
    'Find the Mode of the frequency distribution with classes $0\text{–}20, 20\text{–}40, 40\text{–}60, 60\text{–}80, 80\text{–}100$ and frequencies $10, 35, 52, 61, 38$ respectively.',
    NULL, NULL,
    'अधिकतम बारंबारता $61$ वर्ग $60\text{–}80$ में है; अतः $l = 60, f_1 = 61, f_0 = 52, f_2 = 38, h = 20$ रखें।', 'Maximum frequency is $61$ in class $60\text{–}80$, so use $l = 60, f_1 = 61, f_0 = 52, f_2 = 38, h = 20$.',
    NULL, NULL,
    '1. **बहुलक वर्ग की पहचान:** सर्वाधिक बारंबारता $61$ है, जिसका संगत वर्ग **$60\text{–}80$** है। अतः $l = 60$, $h = 20$, $f_1 = 61$, $f_0 = 52$, $f_2 = 38$।
2. **सूत्र एवं गणना:**
$$\text{Mode} = l + \left(\frac{f_1 - f_0}{2f_1 - f_0 - f_2}\right) \times h = 60 + \left(\frac{61 - 52}{122 - 52 - 38}\right) \times 20$$
$$\text{Mode} = 60 + \frac{9}{32} \times 20 = 60 + \frac{45}{8} = 60 + 5.625 = 65.625$$', '1. **Modal Class:** Highest frequency is $61$ in class **$60\text{–}80$**, giving $l = 60, h = 20, f_1 = 61, f_0 = 52, f_2 = 38$.
2. **Calculation:**
$$\text{Mode} = 60 + \left(\frac{61 - 52}{122 - 52 - 38}\right) \times 20 = 60 + \frac{180}{32} = 60 + 5.625 = 65.625$$',
    $json$[{"cue_hi":"बहुलक वर्ग 60–80: f0=52, f1=61, f2=38, h=20","cue_en":"Modal class 60–80: f0=52, f1=61, f2=38, h=20"},{"cue_hi":"60 + (9/32) × 20 = 65.625","cue_en":"60 + 5.625 = 65.625"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"सही बहुलक वर्ग 60–80 व l, h, f0, f1, f2 के मान लिखना","criterion_en":"Identifying modal class 60–80 and listing l, h, f0, f1, f2"},{"step_no":2,"marks":1,"criterion_hi":"सही सूत्र में मान रखकर 65.625 प्राप्त करना","criterion_en":"Substituting cleanly to get exact Mode 65.625"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000021-0014-4000-8000-000000000020', 'bseb-10-math', 'bseb-10-math-ch14', 'दीर्घ उत्तरीय (5 अंक): अज्ञात बारंबारताएँ x और y (Ex 14.3 Q2)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2025',
    'यदि नीचे दिए हुए बंटन का माध्यक $28.5$ हो तथा कुल बारंबारता $n = 60$ हो, तो $x$ और $y$ के मान ज्ञात कीजिए: वर्ग $0\text{–}10, 10\text{–}20, 20\text{–}30, 30\text{–}40, 40\text{–}50, 50\text{–}60$ की बारंबारताएँ क्रमशः $5, x, 20, 15, y, 5$ हैं।',
    'If the median of the distribution given below is $28.5$ and total frequency $n = 60$, find the values of $x$ and $y$: classes $0\text{–}10, 10\text{–}20, 20\text{–}30, 30\text{–}40, 40\text{–}50, 50\text{–}60$ have frequencies $5, x, 20, 15, y, 5$ respectively.',
    NULL, NULL,
    'संचयी बारंबारता सारणी से $x + y = 15$ बनाएँ, फिर माध्यक $28.5$ के आधार पर माध्यक वर्ग $20\text{–}30$ चुनकर $x = 8$ और $y = 7$ निकालें।', 'Build the cf table to get $x + y = 15$, select median class $20\text{–}30$ from $28.5$, and solve for $x = 8, y = 7$.',
    NULL, NULL,
    '1. **संचयी बारंबारता (cf) सारणी:**
- $0\text{–}10$: $f = 5$, $cf = 5$
- $10\text{–}20$: $f = x$, $cf = 5 + x$
- $20\text{–}30$: $f = 20$, $cf = 25 + x$
- $30\text{–}40$: $f = 15$, $cf = 40 + x$
- $40\text{–}50$: $f = y$, $cf = 40 + x + y$
- $50\text{–}60$: $f = 5$, $cf = 45 + x + y$

2. **प्रथम समीकरण:** दिया है $n = 60$, अतः:
$$45 + x + y = 60 \implies x + y = 15 \quad \cdots (1)$$
3. **माध्यक वर्ग एवं $x$ का मान:** चूँकि दिया गया माध्यक $28.5$ वर्ग अंतराल **$20\text{–}30$** में स्थित है, अतः माध्यक वर्ग $= 20\text{–}30$। यहाँ $l = 20$, $\frac{n}{2} = 30$, $cf = 5 + x$ (ठीक पहले वर्ग की), $f = 20$, $h = 10$।
$$\text{Median} = l + \left(\frac{\frac{n}{2} - cf}{f}\right) \times h$$
$$28.5 = 20 + \left(\frac{30 - (5 + x)}{20}\right) \times 10 \implies 8.5 = \frac{25 - x}{2}$$
$$17 = 25 - x \implies x = 25 - 17 = 8$$
4. **$y$ का मान:** समीकरण $(1)$ में $x = 8$ रखने पर:
$$8 + y = 15 \implies y = 7$$
**अतः अभीष्ट मान $x = 8$ तथा $y = 7$ हैं।**', '1. **Cumulative Frequencies:** $5$, $5+x$, $25+x$, $40+x$, $40+x+y$, $45+x+y$.
2. **Equation (1):** Since $n = 60$, $45 + x + y = 60 \implies x + y = 15$.
3. **Median Class & Solving for $x$:** Since Median $= 28.5 \in [20, 30]$, median class is $20\text{–}30$ with $l = 20, \frac{n}{2} = 30, cf = 5 + x, f = 20, h = 10$:
$$28.5 = 20 + \frac{30 - 5 - x}{20} \times 10 \implies 8.5 = \frac{25 - x}{2} \implies 17 = 25 - x \implies x = 8$$
4. **Solving for $y$:** $y = 15 - 8 = 7$. Hence **$x = 8$ and $y = 7$**.',
    $json$[{"cue_hi":"अंतिम cf: 45 + x + y = 60 ⇒ x + y = 15","cue_en":"45 + x + y = 60 ⇒ x + y = 15"},{"cue_hi":"28.5 ⇒ माध्यक वर्ग 20–30 (l=20, f=20, cf=5+x)","cue_en":"28.5 ⇒ median class 20–30 (cf = 5+x)"},{"cue_hi":"8.5 = (25 − x)/2 ⇒ x = 8","cue_en":"17 = 25 − x ⇒ x = 8"},{"cue_hi":"y = 15 − 8 = 7","cue_en":"y = 15 − 8 = 7"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1.5,"criterion_hi":"सही संचयी बारंबारता (cf) सारणी बनाकर समीकरण x + y = 15 प्राप्त करना","criterion_en":"Correct cf table and deriving x + y = 15"},{"step_no":2,"marks":1,"criterion_hi":"माध्यक वर्ग 20–30 तथा l, n/2, cf = 5+x, f, h के सही मान लिखना","criterion_en":"Identifying median class 20–30 and listing l, n/2, cf, f, h"},{"step_no":3,"marks":1.5,"criterion_hi":"माध्यक सूत्र में मान रखकर शुद्ध हल से x = 8 निकालना","criterion_en":"Solving the Median equation accurately for x = 8"},{"step_no":4,"marks":1,"criterion_hi":"x + y = 15 से y = 7 निकालकर दोनों अंतिम उत्तर स्पष्ट लिखना","criterion_en":"Substituting x = 8 to get y = 7 and stating final answer"}]$json$::jsonb,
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
-- CHAPTER 15: BSEB-10-MATH-CH15 — Probability
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-math-ch15',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: प्रायिकता (Probability — सबसे आसान 6–8 अंक!)",
  "title_en": "30-Second Mindmap: Probability (Easiest 6–8 Guaranteed Marks!)",
  "read_time_seconds": 30,
  "central_node": {
    "id": "m15-root",
    "label_hi": "प्रायिकता (Probability)",
    "label_en": "Classical Probability",
    "subtitle_hi": "P(E) = अनुकूल परिणाम / कुल संभव परिणाम · हमेशा 0 से 1 के बीच!",
    "subtitle_en": "P(E) = Favourable / Total Outcomes · Always Between 0 & 1!"
  },
  "branches": [
    {
      "id": "m15-b1",
      "label_hi": "1. आधारभूत नियम (OMR हिट)",
      "label_en": "1. Core Rules (OMR Hits)",
      "color": "#1E3A8A",
      "formula_latex": "0 \\le P(E) \\le 1, \\qquad P(E) + P(\\bar{E}) = 1",
      "children": [
        {
          "id": "m15-b1a",
          "label_hi": "निश्चित घटना = 1 | असंभव घटना = 0 | ऋणात्मक या >1 कभी नहीं!",
          "label_en": "Sure event = 1 | Impossible = 0 | Never <0 or >1!"
        },
        {
          "id": "m15-b1b",
          "label_hi": "सभी प्रारंभिक घटनाओं की प्रायिकताओं का योग = 1",
          "label_en": "Sum of probabilities of all elementary events = 1"
        }
      ]
    },
    {
      "id": "m15-b2",
      "label_hi": "2. सिक्का व पासा (Coins & Dice)",
      "label_en": "2. Coins & Dice Sample Space",
      "color": "#047857",
      "formula_latex": "n(\\text{coins}) = 2^k, \\qquad n(\\text{dice}) = 6^k",
      "children": [
        {
          "id": "m15-b2a",
          "label_hi": "1 सिक्का = 2 | 2 सिक्के = 4 (HH, HT, TH, TT) | 3 सिक्के = 8",
          "label_en": "1 coin = 2 | 2 coins = 4 | 3 coins = 8 outcomes"
        },
        {
          "id": "m15-b2b",
          "label_hi": "1 पासा = 6 (अभाज्य: 2, 3, 5 ⇒ 3/6 = 1/2) | 2 पासे = 36",
          "label_en": "1 die = 6 (primes 2, 3, 5 ⇒ 1/2) | 2 dice = 36 outcomes"
        }
      ]
    },
    {
      "id": "m15-b3",
      "label_hi": "3. ताश के 52 पत्ते (Playing Cards)",
      "label_en": "3. 52 Playing Cards Tree",
      "color": "#B45309",
      "formula_latex": "52 = 26\\text{ Red} + 26\\text{ Black}; \\quad \\text{Face Cards} = 12",
      "children": [
        {
          "id": "m15-b3a",
          "label_hi": "4 सूट (प्रत्येक 13): पान (लाल), ईंट (लाल), हुकुम (काला), चिड़ी (काला)",
          "label_en": "4 suits (13 each): Heart & Diamond (Red), Spade & Club (Black)"
        },
        {
          "id": "m15-b3b",
          "label_hi": "तस्वीर वाले पत्ते (Face Cards) = 12 (4J + 4Q + 4K; इक्का शामिल नहीं!)",
          "label_en": "Face cards = 12 (4J + 4Q + 4K; Ace is NOT a face card!)"
        }
      ]
    },
    {
      "id": "m15-b4",
      "label_hi": "4. थैले की गेंदें व लीप वर्ष",
      "label_en": "4. Bag of Balls & Leap Year",
      "color": "#7C3AED",
      "formula_latex": "P(\\text{53 Sun, Leap}) = \\frac{2}{7}, \\quad P(\\text{53 Sun, Non-Leap}) = \\frac{1}{7}",
      "children": [
        {
          "id": "m15-b4a",
          "label_hi": "थैले में कुल गेंदें जोड़ें: P(रंग नहीं) = 1 − P(वह रंग)",
          "label_en": "Sum total balls: P(not colour) = 1 − P(that colour)"
        },
        {
          "id": "m15-b4b",
          "label_hi": "समान जन्मदिन + अलग जन्मदिन = 1 (365 दिनों के वर्ष में)",
          "label_en": "Same birthday + different birthday = 1 (in 365-day year)"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "math15-sec1-basics",
    "order": 1,
    "heading_hi": "1. प्रायिकता के स्वर्ण नियम: 0 से 1 की सीमा और पूरक घटना P(E) + P(not E) = 1",
    "heading_en": "1. Golden Rules of Probability: Range [0, 1] & Complementary Events",
    "analogy_hi": "क्रिकेट मैच शुरू होने से पहले जब कप्तान **सिक्का उछालता** है, तो चित (Head) या पट (Tail) आने की संभावना ठीक आधी-आधी ($\\frac{1}{2} = 50\\%$) होती है! अब सोचिए: क्या कल सूरज पूरब से उगेगा? **100% पक्का = निश्चित घटना ($P = 1$)**! क्या लूडो के एक पासे पर $7$ आ सकता है? **कभी नहीं = असंभव घटना ($P = 0$)**! इसलिए किसी भी घटना की प्रायिकता कभी ऋणात्मक ($-0.5$) या $1$ से बड़ी ($1.5$ या $105\\%$) **हो ही नहीं सकती**!",
    "analogy_en": "Before a cricket match starts, a fair coin toss gives equal $50\\%$ ($\\frac{1}{2}$) chance to Heads or Tails! The sun rising in the east is a **Sure Event ($P = 1$)**; rolling a $7$ on a standard ludo die is an **Impossible Event ($P = 0$)**. Every probability lives strictly between $0$ and $1$ — never negative and never above $1$ (or $100\\%$) !",
    "visual_diagram": {
      "type": "FORMULA_CARD",
      "title_hi": "प्रायिकता के 4 आधारभूत महासूत्र (अध्याय 15)",
      "title_en": "4 Fundamental Laws of Classical Probability",
      "formulas": [
        {
          "latex": "P(E) = \\frac{n(E)}{n(S)}",
          "meaning_hi": "घटना E के अनुकूल परिणामों की संख्या / प्रयोग के सभी संभव परिणामों की संख्या",
          "meaning_en": "Number of favourable outcomes / Total number of equally likely outcomes",
          "example_hi": "पासे पर सम संख्या (2, 4, 6) ⇒ P = 3/6 = 1/2",
          "example_en": "Even number on a die (2, 4, 6) ⇒ P = 3/6 = 1/2"
        },
        {
          "latex": "0 \\le P(E) \\le 1",
          "meaning_hi": "प्रायिकता का न्यूनतम मान 0 (असंभव) और अधिकतम मान 1 (निश्चित) होता है",
          "meaning_en": "Minimum probability is 0 (impossible); maximum is 1 (certain)",
          "example_hi": "-0.2, 1.5, 7/5, 115% कभी प्रायिकता नहीं हो सकते!",
          "example_en": "-0.2, 1.5, 7/5, 115% can NEVER be probabilities!"
        },
        {
          "latex": "P(E) + P(\\bar{E}) = 1 \\iff P(\\bar{E}) = 1 - P(E)",
          "meaning_hi": "घटना E होने और घटना E न होने (पूरक घटना) की प्रायिकताओं का योग सदा 1 होता है",
          "meaning_en": "Probability of event E plus probability of \"not E\" always equals 1",
          "example_hi": "यदि P(E) = 0.05 ⇒ P(E-bar) = 1 − 0.05 = 0.95",
          "example_en": "If P(E) = 0.05 ⇒ P(not E) = 1 − 0.05 = 0.95"
        },
        {
          "latex": "P(E_1) + P(E_2) + \\dots + P(E_k) = 1",
          "meaning_hi": "किसी प्रयोग की सभी प्रारंभिक घटनाओं (Elementary Events) की प्रायिकताओं का योग = 1",
          "meaning_en": "Sum of probabilities of all elementary events of an experiment = 1",
          "example_hi": "पासे के लिए 1/6 + 1/6 + 1/6 + 1/6 + 1/6 + 1/6 = 1",
          "example_en": "For a die: 6 × (1/6) = 1"
        }
      ]
    },
    "concept_md_hi": "### BSEB OMR में हर वर्ष पूछा जाने वाला प्रश्न: \"निम्न में कौन प्रायिकता नहीं हो सकती?\"\nपरीक्षा में 4 विकल्प दिए रहते हैं — तुरंत इन **3 लाल झंडों (Red Flags)** को पहचानें:\n1. **ऋणात्मक संख्या:** जैसे $-1.5$, $-0.5$, $-15\\%$ $\\Rightarrow$ **असंभव!**\n2. **$1$ से बड़ी संख्या / विषम भिन्न (अंश $>$ हर):** जैसे $1.5$, $1.01$, $\\frac{4}{3}$, $\\frac{7}{5}$ $\\Rightarrow$ **असंभव!**\n3. **$100\\%$ से बड़ा प्रतिशत:** जैसे $110\\%$, $125\\%$ $\\Rightarrow$ **असंभव!**\n*(नोट: $0$, $1$, $0.7$, $15\\%$, $\\frac{2}{3}$ सभी वैध प्रायिकताएँ हैं!)*",
    "concept_md_en": "### Guaranteed Annual BSEB OMR: \"Which Cannot Be a Probability?\"\nSpot these **3 Red Flags** immediately:\n1. Any **negative number** ($-1.5$, $-0.4$).\n2. Any number **greater than $1$** or improper fraction where numerator $>$ denominator ($1.5$, $\\frac{4}{3}$).\n3. Any percentage **over $100\\%$** ($115\\%$).",
    "exam_tip_hi": "ध्यान से घटाएँ: यदि $P(E) = 0.05$, तो $1 - 0.05 = \\mathbf{0.95}$ (गलती से $0.5$ या $0.095$ न लिखें)! और यदि $P(E) = 0.005$, तो $P(\\bar{E}) = 0.995$!",
    "exam_tip_en": "Watch decimal subtraction: $1 - 0.05 = 0.95$ (NOT $0.5$!), and $1 - 0.005 = 0.995$!",
    "glossary_terms": [
      {
        "term_hi": "पूरक घटना",
        "term_en": "Complementary Event",
        "pronunciation_hi": "पू-रक घ-ट-ना",
        "definition_hi": "घटना $E$ के घटित न होने की घटना $\\bar{E}$, जहाँ $P(E) + P(\\bar{E}) = 1$।",
        "definition_en": "The event \"not $E$\" denoted $\\bar{E}$, satisfying $P(E) + P(\\bar{E}) = 1$."
      },
      {
        "term_hi": "निश्चित व असंभव घटना",
        "term_en": "Sure & Impossible Event",
        "pronunciation_hi": "निश्-चित व अ-सं-भव घ-ट-ना",
        "definition_hi": "जिसका घटित होना तय है उसकी प्रायिकता $1$ (निश्चित) और जो कभी न घटे उसकी प्रायिकता $0$ (असंभव) होती है।",
        "definition_en": "An event guaranteed to occur has $P = 1$ (sure); one that can never occur has $P = 0$ (impossible)."
      }
    ],
    "quick_check": {
      "q_hi": "यदि किसी खेल में रेणु के जीतने की प्रायिकता $0.62$ है, तो उसके हारने की प्रायिकता क्या होगी?",
      "q_en": "If Renu’s probability of winning a match is $0.62$, what is the probability of her losing?",
      "answer_hi": "$1 - 0.62 = 0.38$।",
      "answer_en": "$1 - 0.62 = 0.38$."
    }
  },
  {
    "id": "math15-sec2-cards",
    "order": 2,
    "heading_hi": "2. ताश के 52 पत्तों का संपूर्ण ट्री-डायग्राम (1 मिनट में जीवन भर याद!)",
    "heading_en": "2. Complete 52 Playing Cards Tree Diagram (Master Forever in 1 Minute!)",
    "analogy_hi": "ताश के सवालों से ज़्यादातर छात्र सिर्फ इसलिए डरते हैं क्योंकि उन्हें 52 पत्तों का बंटवारा नहीं पता होता! नीचे का रंगीन ट्री-डायग्राम एक बार देख लीजिए: **52 पत्ते = 26 लाल + 26 काले**। लाल के दो परिवार (**13 पान + 13 ईंट**) और काले के दो परिवार (**13 हुकुम + 13 चिड़ी**)। हर परिवार में 3 तस्वीर वाले पत्ते (**गुलाम J, बेगम Q, बादशाह K**) होते हैं, इसलिए कुल **तस्वीर वाले पत्ते (Face Cards) = $4 \\times 3 = 12$** (ध्यान रहे: **इक्का / Ace में तस्वीर नहीं होती**)!",
    "analogy_en": "Once you see the 52-card family tree, card probability becomes effortless! **52 cards = 26 Red (13 Hearts + 13 Diamonds) + 26 Black (13 Spades + 13 Clubs)**. Every suit has 3 **Face Cards (Jack J, Queen Q, King K)**, giving **$4 \\times 3 = 12$ Face Cards** in total (**Ace is NOT a face card!**).",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "ताश की गड्डी के 52 पत्तों का संपूर्ण वर्गीकरण (रंग, सूट व तस्वीर वाले पत्ते)",
      "title_en": "Complete Classification of a Standard 52-Card Deck",
      "caption_hi": "52 पत्ते = 26 लाल (13 पान + 13 ईंट) + 26 काले (13 हुकुम + 13 चिड़ी)। प्रत्येक सूट में 3 फेस कार्ड ⇒ कुल 12 फेस कार्ड (6 लाल, 6 काले)।",
      "caption_en": "52 cards = 26 Red (13 Hearts + 13 Diamonds) + 26 Black (13 Spades + 13 Clubs). 3 Face cards per suit ⇒ 12 Face cards total (6 Red, 6 Black).",
      "viewBox": "0 0 640 280",
      "elements": [
        {
          "kind": "rect",
          "x": 240,
          "y": 12,
          "width": 160,
          "height": 38,
          "rx": 8,
          "fill": "#1E3A8A",
          "stroke": "#1E3A8A",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 320,
          "y": 36,
          "text_hi": "कुल 52 ताश के पत्ते",
          "text_en": "Total 52 Playing Cards",
          "fill": "#FFFFFF",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "line",
          "x1": 280,
          "y1": 50,
          "x2": 170,
          "y2": 88,
          "stroke": "#DC2626",
          "strokeWidth": 2.5
        },
        {
          "kind": "line",
          "x1": 360,
          "y1": 50,
          "x2": 470,
          "y2": 88,
          "stroke": "#1E293B",
          "strokeWidth": 2.5
        },
        {
          "kind": "rect",
          "x": 90,
          "y": 88,
          "width": 160,
          "height": 36,
          "rx": 8,
          "fill": "#FEE2E2",
          "stroke": "#DC2626",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 170,
          "y": 111,
          "text_hi": "26 लाल पत्ते (Red)",
          "text_en": "26 Red Cards",
          "fill": "#B91C1C",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "rect",
          "x": 390,
          "y": 88,
          "width": 160,
          "height": 36,
          "rx": 8,
          "fill": "#E2E8F0",
          "stroke": "#1E293B",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 470,
          "y": 111,
          "text_hi": "26 काले पत्ते (Black)",
          "text_en": "26 Black Cards",
          "fill": "#0F172A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "line",
          "x1": 140,
          "y1": 124,
          "x2": 85,
          "y2": 165,
          "stroke": "#DC2626",
          "strokeWidth": 2
        },
        {
          "kind": "line",
          "x1": 200,
          "y1": 124,
          "x2": 240,
          "y2": 165,
          "stroke": "#DC2626",
          "strokeWidth": 2
        },
        {
          "kind": "line",
          "x1": 440,
          "y1": 124,
          "x2": 400,
          "y2": 165,
          "stroke": "#1E293B",
          "strokeWidth": 2
        },
        {
          "kind": "line",
          "x1": 500,
          "y1": 124,
          "x2": 555,
          "y2": 165,
          "stroke": "#1E293B",
          "strokeWidth": 2
        },
        {
          "kind": "rect",
          "x": 20,
          "y": 165,
          "width": 130,
          "height": 42,
          "rx": 6,
          "fill": "#FFF1F2",
          "stroke": "#DC2626",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 85,
          "y": 184,
          "text_hi": "13 पान (Heart)",
          "text_en": "13 Hearts",
          "fill": "#B91C1C",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 85,
          "y": 200,
          "text_hi": "3 फेस (J, Q, K)",
          "text_en": "3 Face (J, Q, K)",
          "fill": "#64748B",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 175,
          "y": 165,
          "width": 130,
          "height": 42,
          "rx": 6,
          "fill": "#FFF1F2",
          "stroke": "#DC2626",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 240,
          "y": 184,
          "text_hi": "13 ईंट (Diamond)",
          "text_en": "13 Diamonds",
          "fill": "#B91C1C",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 240,
          "y": 200,
          "text_hi": "3 फेस (J, Q, K)",
          "text_en": "3 Face (J, Q, K)",
          "fill": "#64748B",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 335,
          "y": 165,
          "width": 130,
          "height": 42,
          "rx": 6,
          "fill": "#F1F5F9",
          "stroke": "#1E293B",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 400,
          "y": 184,
          "text_hi": "13 हुकुम (Spade)",
          "text_en": "13 Spades",
          "fill": "#0F172A",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 400,
          "y": 200,
          "text_hi": "3 फेस (J, Q, K)",
          "text_en": "3 Face (J, Q, K)",
          "fill": "#64748B",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 490,
          "y": 165,
          "width": 130,
          "height": 42,
          "rx": 6,
          "fill": "#F1F5F9",
          "stroke": "#1E293B",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 555,
          "y": 184,
          "text_hi": "13 चिड़ी (Club)",
          "text_en": "13 Clubs",
          "fill": "#0F172A",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 555,
          "y": 200,
          "text_hi": "3 फेस (J, Q, K)",
          "text_en": "3 Face (J, Q, K)",
          "fill": "#64748B",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 85,
          "y": 228,
          "width": 470,
          "height": 38,
          "rx": 8,
          "fill": "#FEF3C7",
          "stroke": "#D97706",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 320,
          "y": 252,
          "text_hi": "कुल फेस कार्ड = 12 (6 लाल + 6 काले) | कुल इक्के = 4 (इक्का फेस कार्ड नहीं है!)",
          "text_en": "Total Face Cards = 12 (6 Red + 6 Black) | Total Aces = 4 (Ace is NOT a face card!)",
          "fill": "#92400E",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        }
      ]
    },
    "concept_md_hi": "### ताश के 52 पत्तों के 6 सबसे अधिक पूछे जाने वाले बोर्ड परिणाम (NCERT Ex 15.1 Q14)\n1. **लाल रंग का बादशाह (King of Red Colour):** $2$ पत्ते (पान व ईंट का बादशाह) $\\implies P = \\frac{2}{52} = \\frac{1}{26}$।\n2. **एक तस्वीर वाला पत्ता (Face Card):** $12$ पत्ते $\\implies P = \\frac{12}{52} = \\frac{3}{13}$।\n3. **लाल रंग का तस्वीर वाला पत्ता:** $6$ पत्ते $\\implies P = \\frac{6}{52} = \\frac{3}{26}$।\n4. **पान का गुलाम (Jack of Hearts):** केवल $1$ पत्ता $\\implies P = \\frac{1}{52}$।\n5. **हुकुम का पत्ता (Spade):** $13$ पत्ते $\\implies P = \\frac{13}{52} = \\frac{1}{4}$।\n6. **ईंट की बेगम (Queen of Diamonds):** केवल $1$ पत्ता $\\implies P = \\frac{1}{52}$।\n7. **इक्का नहीं होने की प्रायिकता:** $1 - \\frac{4}{52} = \\frac{48}{52} = \\frac{12}{13}$।",
    "concept_md_en": "### 6 Signature 52-Card Board Probabilities (NCERT Ex 15.1 Q14)\n1. **King of red colour:** $\\frac{2}{52} = \\frac{1}{26}$.\n2. **A face card:** $\\frac{12}{52} = \\frac{3}{13}$.\n3. **A red face card:** $\\frac{6}{52} = \\frac{3}{26}$.\n4. **Jack of hearts:** $\\frac{1}{52}$.\n5. **A spade:** $\\frac{13}{52} = \\frac{1}{4}$.\n6. **Not an ace:** $\\frac{48}{52} = \\frac{12}{13}$.",
    "exam_tip_hi": "ताश के हर उत्तर को हमेशा **सरलतम भिन्न (Lowest Form)** में काटकर लिखें: $\\frac{12}{52}$ को $\\frac{3}{13}$ और $\\frac{4}{52}$ को $\\frac{1}{13}$ लिखें!",
    "exam_tip_en": "Always reduce fractions to lowest terms: write $\\frac{12}{52}$ as $\\frac{3}{13}$ and $\\frac{4}{52}$ as $\\frac{1}{13}$!",
    "glossary_terms": [
      {
        "term_hi": "तस्वीर वाला पत्ता",
        "term_en": "Face Card",
        "pronunciation_hi": "तस्-वीर वा-ला पत्-ता",
        "definition_hi": "गुलाम (J), बेगम (Q) और बादशाह (K) जिन पर चेहरा बना होता है — 52 पत्तों में कुल $12$।",
        "definition_en": "Jack (J), Queen (Q), and King (K) bearing portraits — exactly $12$ cards in a 52-card deck."
      },
      {
        "term_hi": "सूट (समूह)",
        "term_en": "Suit of Cards",
        "pronunciation_hi": "सू-ट",
        "definition_hi": "ताश के 4 चिह्न-समूह: पान (Heart), ईंट (Diamond), हुकुम (Spade) और चिड़ी (Club), प्रत्येक में $13$ पत्ते।",
        "definition_en": "One of the 4 card families (Heart, Diamond, Spade, Club), each containing $13$ cards."
      }
    ],
    "quick_check": {
      "q_hi": "52 ताश के पत्तों की अच्छी तरह फेंटी गई गड्डी से एक पत्ता निकाला जाता है। काले रंग की बेगम आने की प्रायिकता क्या होगी?",
      "q_en": "One card is drawn from a well-shuffled 52-card deck. Find the probability of drawing a black Queen.",
      "answer_hi": "काली बेगम = $2$ (हुकुम व चिड़ी) $\\implies P = \\frac{2}{52} = \\frac{1}{26}$।",
      "answer_en": "Black Queens $= 2$ (Spade & Club) $\\implies P = \\frac{2}{52} = \\frac{1}{26}$."
    }
  },
  {
    "id": "math15-sec3-coins-dice",
    "order": 3,
    "heading_hi": "3. सिक्के (1, 2, 3) और लूडो के पासे (1 व 2) — प्रतिदर्श समष्टि मास्टर तालिका",
    "heading_en": "3. Coins (1, 2, 3) & Ludo Dice (1 & 2) — Sample Space Master Table",
    "analogy_hi": "जब आप दो सिक्के एक साथ उछालते हैं, तो कुल 4 परिणाम $(HH, HT, TH, TT)$ बनते हैं। परीक्षा में सबसे ज़्यादा छात्र दो शब्दों में फँसते हैं: **\"कम-से-कम एक चित (At least 1 Head)\"** में 1 या 2 दोनों चित गिने जाते हैं ($HH, HT, TH \\implies \\frac{3}{4}$), जबकि **\"अधिक-से-अधिक एक चित (At most 1 Head)\"** में 0 या 1 चित गिने जाते हैं ($HT, TH, TT \\implies \\frac{3}{4}$)! और दो लूडो पासे उछालने पर कुल $6 \\times 6 = 36$ जोड़े बनते हैं!",
    "analogy_en": "Tossing 2 coins produces 4 outcomes $(HH, HT, TH, TT)$. Master two tricky phrases: **\"At least 1 Head\"** allows 1 or 2 heads ($HH, HT, TH \\implies \\frac{3}{4}$), whereas **\"At most 1 Head\"** allows 0 or 1 head ($HT, TH, TT \\implies \\frac{3}{4}$)! And rolling 2 ludo dice produces $6 \\times 6 = 36$ ordered pairs!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "सिक्के और पासे की संपूर्ण प्रतिदर्श समष्टि (Sample Space) एवं मुख्य प्रायिकताएँ",
      "title_en": "Complete Coins & Dice Sample Spaces & Key Probabilities",
      "headers_hi": [
        "प्रयोग (Experiment)",
        "कुल संभव परिणाम n(S)",
        "अति-महत्त्वपूर्ण बोर्ड घटनाएँ व प्रायिकता"
      ],
      "headers_en": [
        "Experiment",
        "Total Outcomes n(S)",
        "High-Yield Board Events & Probabilities"
      ],
      "rows": [
        {
          "cells_hi": [
            "1 सिक्का उछालना",
            "2: {H, T}",
            "P(चित H) = 1/2 | P(पट T) = 1/2"
          ],
          "cells_en": [
            "Tossing 1 Coin",
            "2: {H, T}",
            "P(Head) = 1/2 | P(Tail) = 1/2"
          ]
        },
        {
          "cells_hi": [
            "2 सिक्के एक साथ",
            "4: {HH, HT, TH, TT}",
            "दोनों चित = 1/4 | कम-से-कम 1 चित = 3/4 | ठीक 1 चित = 2/4 = 1/2"
          ],
          "cells_en": [
            "Tossing 2 Coins",
            "4: {HH, HT, TH, TT}",
            "Both Heads = 1/4 | At least 1 H = 3/4 | Exactly 1 H = 1/2"
          ]
        },
        {
          "cells_hi": [
            "3 सिक्के एक साथ",
            "8: {HHH, HHT, HTH, THH, HTT, THT, TTH, TTT}",
            "तीनों समान (HHH, TTT) = 2/8 = 1/4 | कम-से-कम 2 चित = 4/8 = 1/2"
          ],
          "cells_en": [
            "Tossing 3 Coins",
            "8 outcomes (2³)",
            "All same = 2/8 = 1/4 | At least 2 Heads = 4/8 = 1/2"
          ]
        },
        {
          "cells_hi": [
            "1 पासा फेंकना",
            "6: {1, 2, 3, 4, 5, 6}",
            "सम (2,4,6) = 1/2 | विषम (1,3,5) = 1/2 | अभाज्य (2,3,5) = 3/6 = 1/2"
          ],
          "cells_en": [
            "Rolling 1 Die",
            "6: {1, 2, 3, 4, 5, 6}",
            "Even = 1/2 | Odd = 1/2 | Prime (2,3,5) = 3/6 = 1/2"
          ]
        },
        {
          "cells_hi": [
            "2 पासे एक साथ",
            "36 जोड़े (1,1) से (6,6)",
            "द्विक (1,1..6,6) = 6/36 = 1/6 | योग 8 = 5/36 | योग 9 = 4/36 = 1/9 | योग 13 = 0"
          ],
          "cells_en": [
            "Rolling 2 Dice",
            "36 pairs (1,1) to (6,6)",
            "Doublets = 6/36 = 1/6 | Sum 8 = 5/36 | Sum 9 = 1/9 | Sum 13 = 0"
          ]
        }
      ]
    },
    "concept_md_hi": "### दो पासों के योग का जादुई पिरामिड (2 सेकंड में कोई भी योग निकालें!)\nदो पासे फेंकने पर योग $2$ से $12$ तक आता है। अनुकूल जोड़ों की संख्या इस सममित पिरामिड से याद करें:\n- योग $2$ या $12$: **$1$ जोड़ा** ($\\frac{1}{36}$)\n- योग $3$ या $11$: **$2$ जोड़े** ($\\frac{2}{36}$)\n- योग $4$ या $10$: **$3$ जोड़े** ($\\frac{3}{36}$)\n- योग $5$ या $9$: **$4$ जोड़े** ($\\frac{4}{36}$)\n- योग $6$ या $8$: **$5$ जोड़े** ($\\frac{5}{36}$)\n- योग $7$ (सबसे अधिक!): **$6$ जोड़े** ($\\frac{6}{36} = \\frac{1}{6}$)\n- योग $13$ या उससे बड़ा: **$0$ जोड़े (असंभव घटना)**; योग $\\le 12$: **$\\frac{36}{36} = 1$ (निश्चित घटना)**!",
    "concept_md_en": "### Magic Two-Dice Sum Pyramid (2-Second OMR Lookup!)\nFavourable pairs out of $36$: Sum $2$ or $12 \\to 1$; Sum $3$ or $11 \\to 2$; Sum $4$ or $10 \\to 3$; Sum $5$ or $9 \\to 4$; Sum $6$ or $8 \\to 5$; Sum $7 \\to 6$ (maximum!). Sum $13 \\to 0$ (impossible); Sum $\\le 12 \\to 1$ (sure)!",
    "exam_tip_hi": "पासे के प्रश्न में **1 अभाज्य संख्या नहीं है!** पासे पर अभाज्य संख्याएँ केवल **$2, 3, 5$** (कुल 3) होती हैं, इसलिए $P(\\text{Prime}) = \\frac{3}{6} = \\frac{1}{2}$!",
    "exam_tip_en": "Remember: **$1$ is NOT prime!** The primes on a die are **$2, 3, 5$** ($3$ outcomes), giving $P(\\text{Prime}) = \\frac{3}{6} = \\frac{1}{2}$!",
    "glossary_terms": [
      {
        "term_hi": "प्रतिदर्श समष्टि",
        "term_en": "Sample Space (S)",
        "pronunciation_hi": "प्र-ति-दर्-श स-मष्-टि",
        "definition_hi": "किसी यादृच्छिक प्रयोग के सभी संभावित परिणामों का पूरा समुच्चय (जैसे पासे हेतु $\\{1,2,3,4,5,6\\}$)।",
        "definition_en": "Complete set of all possible outcomes of a random experiment."
      },
      {
        "term_hi": "समप्रायिक परिणाम",
        "term_en": "Equally Likely Outcomes",
        "pronunciation_hi": "सम-प्रा-यिक प-रि-णाम",
        "definition_hi": "वे परिणाम जिनके घटित होने की संभावना बिल्कुल बराबर होती है (जैसे निष्पक्ष सिक्का या पासा)।",
        "definition_en": "Outcomes that each have the exact same chance of occurring."
      }
    ],
    "quick_check": {
      "q_hi": "दो पासों को एक साथ फेंकने पर दोनों पर समान अंक (द्विक / Doublet) आने की प्रायिकता क्या होगी?",
      "q_en": "Two dice are thrown together. What is the probability of getting the same number on both dice (a doublet)?",
      "answer_hi": "अनुकूल परिणाम: $(1,1), (2,2), (3,3), (4,4), (5,5), (6,6)$ — कुल $6$ $\\implies P = \\frac{6}{36} = \\frac{1}{6}$।",
      "answer_en": "6 doublets out of 36 $\\implies P = \\frac{6}{36} = \\frac{1}{6}$."
    }
  },
  {
    "id": "math15-sec4-balls-leap",
    "order": 4,
    "heading_hi": "4. थैले की गेंदें, खराब बल्ब और लीप वर्ष में 53 रविवार के विशेष प्रश्न",
    "heading_en": "4. Bags of Balls, Defective Bulbs & 53 Sundays in a Leap Year",
    "analogy_hi": "मान लीजिए एक थैले में $3$ लाल और $5$ काली गेंदें हैं (कुल $8$) — आँख बंद कर एक गेंद निकालने पर लाल की प्रायिकता $\\frac{3}{8}$ और \"लाल नहीं\" की $\\frac{5}{8}$! अब सोचिए **लीप वर्ष (Leap Year)** में $366$ दिन $= 52$ पूर्ण सप्ताह $+ 2$ अतिरिक्त दिन होते हैं। वे $2$ लगातार दिन $7$ जोड़ों (रवि-सोम, सोम-मंगल, ..., शनि-रवि) में से कोई हो सकते हैं — इनमें **2 जोड़ों** में रविवार आता है, इसलिए $P(\\text{53 Sundays in Leap Year}) = \\frac{2}{7}$!",
    "analogy_en": "A **Leap Year** has $366$ days $= 52$ complete weeks $+ 2$ extra consecutive days. Out of the $7$ equally likely adjacent day pairs (Sun-Mon, Mon-Tue, ..., Sat-Sun), **2 pairs** contain a Sunday, so $P(\\text{53 Sundays}) = \\frac{2}{7}$! For a non-leap year ($365$ days $= 52$ weeks $+ 1$ day), it is simply $\\frac{1}{7}$!",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "थैले की गेंदें / खराब बल्ब / संख्या-डिस्क प्रश्न हल करने के 3 चरण",
      "title_en": "3-Step Method for Balls, Bulbs & Numbered-Disc Problems",
      "direction": "TB",
      "steps": [
        {
          "id": "m15s1",
          "label_hi": "चरण 1: कुल संभव परिणाम n(S) ध्यान से गिनें",
          "label_en": "Step 1: Count Total Outcomes n(S) Carefully",
          "detail_hi": "जैसे 3 लाल + 5 काली = 8 गेंदें; या 1 से 90 तक कुल 90 डिस्क; या 20 बल्बों में 4 खराब।",
          "detail_en": "E.g., 3 red + 5 black = 8 balls; discs 1 to 90 = 90 total; 20 bulbs with 4 defective.",
          "accent": "indigo"
        },
        {
          "id": "m15s2",
          "label_hi": "चरण 2: अनुकूल परिणाम n(E) सूचीबद्ध करें (जल्दबाजी न करें!)",
          "label_en": "Step 2: List Exact Favourable Outcomes n(E)",
          "detail_hi": "जैसे 1 से 90 में दो-अंकीय संख्याएँ = 10 से 90 = 81 (न कि 80!); पूर्ण वर्ग = 1,4,9,16,25,36,49,64,81 (9)।",
          "detail_en": "E.g., two-digit numbers in 1..90 = 81 (10 to 90); perfect squares = 9.",
          "accent": "amber"
        },
        {
          "id": "m15s3",
          "label_hi": "चरण 3: P(E) = n(E)/n(S) लिखकर सरलतम भिन्न में काटें",
          "label_en": "Step 3: Compute P(E) = n(E)/n(S) & Reduce to Lowest Terms",
          "detail_hi": "यदि \"नहीं\" पूछा हो, तो 1 − P(E) से तुरंत सत्यापन करें।",
          "detail_en": "If \"not E\" is asked, cross-check via 1 − P(E).",
          "accent": "emerald"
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
    "concept_md_hi": "### प्रसिद्ध बोर्ड प्रश्न: $1$ से $90$ तक अंकित डिस्क (NCERT Ex 15.1 Q18)\nएक पेटी में $90$ डिस्क हैं जिन पर $1$ से $90$ तक संख्याएँ अंकित हैं। एक डिस्क यादृच्छया निकालने पर:\n1. **दो अंकों की एक संख्या:** $10$ से $90$ तक $= 90 - 9 = 81$ संख्याएँ $\\implies P = \\frac{81}{90} = \\frac{9}{10}$।\n2. **एक पूर्ण वर्ग संख्या:** $1, 4, 9, 16, 25, 36, 49, 64, 81$ (कुल $9$) $\\implies P = \\frac{9}{90} = \\frac{1}{10}$।\n3. **$5$ से विभाज्य संख्या:** $5, 10, 15, \\dots, 90$ ($\\frac{90}{5} = 18$) $\\implies P = \\frac{18}{90} = \\frac{1}{5}$।",
    "concept_md_en": "### Classic Board Problem: Discs Numbered $1$ to $90$ (NCERT Ex 15.1 Q18)\n1. **Two-digit number ($10..90$):** $81$ discs $\\implies P = \\frac{81}{90} = \\frac{9}{10}$.\n2. **Perfect square ($1^2..9^2$):** $9$ discs $\\implies P = \\frac{9}{90} = \\frac{1}{10}$.\n3. **Divisible by $5$:** $18$ discs $\\implies P = \\frac{18}{90} = \\frac{1}{5}$.",
    "exam_tip_hi": "बिना वापस रखे (Without Replacement — Ex 15.1 Q17(ii)) वाले खराब बल्ब के सवाल में ध्यान दें: यदि 20 में से 1 अच्छा बल्ब बाहर रख दिया गया, तो अब कुल बचे **$19$ बल्ब** और अच्छे बचे **$15$ बल्ब** $\\implies P = \\frac{15}{19}$!",
    "exam_tip_en": "In Ex 15.1 Q17(ii), once $1$ non-defective bulb is drawn and NOT replaced, $19$ bulbs remain ($15$ good) $\\implies P = \\frac{15}{19}$!",
    "glossary_terms": [
      {
        "term_hi": "यादृच्छिक चयन",
        "term_en": "Random Selection",
        "pronunciation_hi": "या-दृच्-छिक च-यन",
        "definition_hi": "बिना देखे या किसी पक्षपात के किसी वस्तु/गेंद/पत्ते को चुनना।",
        "definition_en": "Choosing an item without looking or bias so every item has an equal chance."
      },
      {
        "term_hi": "लीप वर्ष",
        "term_en": "Leap Year",
        "pronunciation_hi": "ली-प वर्-ष",
        "definition_hi": "$366$ दिनों का वर्ष ($52$ सप्ताह $+ 2$ अतिरिक्त दिन) जिसमें 53 रविवार आने की प्रायिकता $\\frac{2}{7}$ होती है।",
        "definition_en": "A $366$-day year ($52$ weeks $+ 2$ days) having probability $\\frac{2}{7}$ of containing 53 Sundays."
      }
    ],
    "quick_check": {
      "q_hi": "एक सामान्य (गैर-लीप) वर्ष में $53$ रविवार होने की प्रायिकता क्या होगी?",
      "q_en": "What is the probability of having $53$ Sundays in a non-leap year?",
      "answer_hi": "$365$ दिन $= 52$ सप्ताह $+ 1$ दिन $\\implies P = \\frac{1}{7}$।",
      "answer_en": "$365$ days $= 52$ weeks $+ 1$ extra day $\\implies P = \\frac{1}{7}$."
    }
  },
  {
    "id": "math15-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (NCERT/SCERT बिहार) प्रश्नावली 15.1 के संपूर्ण अभ्यास हल",
    "heading_en": "5. Complete NCERT/SCERT Bihar Exercise 15.1 Worked Solutions",
    "analogy_hi": "अध्याय 15 में केवल एक मुख्य प्रश्नावली 15.1 है, और इसके हर सवाल से बिहार बोर्ड में सीधे प्रश्न बनते हैं!",
    "analogy_en": "Chapter 15 has one comprehensive Exercise 15.1 — master this master key and every BSEB probability question becomes effortless!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "NCERT प्रश्नावली 15.1 — संपूर्ण अभ्यास उत्तर तालिका",
      "title_en": "NCERT Exercise 15.1 — Complete Worked Answers",
      "headers_hi": [
        "प्र. सं.",
        "प्रश्न सारांश",
        "मुख्य गणना",
        "सटीक अंतिम उत्तर"
      ],
      "headers_en": [
        "Q. No.",
        "Problem Summary",
        "Key Step",
        "Exact Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "Ex 15.1 Q4",
            "कौन किसी घटना की प्रायिकता नहीं हो सकती? (2/3, -1.5, 15%, 0.7)",
            "प्रायिकता कभी ऋणात्मक नहीं होती",
            "-1.5"
          ],
          "cells_en": [
            "Ex 15.1 Q4",
            "Which cannot be a probability? (2/3, -1.5, 15%, 0.7)",
            "Probability is never negative",
            "-1.5"
          ]
        },
        {
          "cells_hi": [
            "Ex 15.1 Q5",
            "यदि P(E) = 0.05 है, तो \"E नहीं\" की प्रायिकता",
            "1 − 0.05",
            "0.95"
          ],
          "cells_en": [
            "Ex 15.1 Q5",
            "If P(E) = 0.05, find P(not E)",
            "1 − 0.05",
            "0.95"
          ]
        },
        {
          "cells_hi": [
            "Ex 15.1 Q7",
            "दो छात्रों का जन्मदिन समान न होने की P = 0.992; समान होने की?",
            "1 − 0.992",
            "0.008"
          ],
          "cells_en": [
            "Ex 15.1 Q7",
            "P(different birthdays) = 0.992; find P(same)",
            "1 − 0.992",
            "0.008"
          ]
        },
        {
          "cells_hi": [
            "Ex 15.1 Q8",
            "थैले में 3 लाल, 5 काली गेंदें: (i) लाल (ii) लाल नहीं",
            "कुल = 8; P(लाल) = 3/8",
            "(i) 3/8, (ii) 5/8"
          ],
          "cells_en": [
            "Ex 15.1 Q8",
            "Bag with 3 red, 5 black balls: (i) red (ii) not red",
            "Total = 8",
            "(i) 3/8, (ii) 5/8"
          ]
        },
        {
          "cells_hi": [
            "Ex 15.1 Q9",
            "डिब्बे में 5 लाल, 8 सफेद, 4 हरे कंचे: लाल / सफेद / हरा नहीं",
            "कुल = 17; हरा नहीं = 13",
            "5/17, 8/17, 13/17"
          ],
          "cells_en": [
            "Ex 15.1 Q9",
            "Box with 5 red, 8 white, 4 green marbles",
            "Total = 17; not green = 13",
            "5/17, 8/17, 13/17"
          ]
        },
        {
          "cells_hi": [
            "Ex 15.1 Q13",
            "एक पासा फेंकना: (i) अभाज्य (ii) 2 व 6 के बीच (iii) विषम",
            "(2,3,5)=3; (3,4,5)=3; (1,3,5)=3",
            "तीनों का उत्तर = 1/2"
          ],
          "cells_en": [
            "Ex 15.1 Q13",
            "Single die: (i) prime (ii) between 2 & 6 (iii) odd",
            "Each has 3 outcomes out of 6",
            "All three = 1/2"
          ]
        },
        {
          "cells_hi": [
            "Ex 15.1 Q14",
            "52 ताश के पत्ते: लाल बादशाह, फेस कार्ड, लाल फेस, पान गुलाम, हुकुम, ईंट बेगम",
            "2/52, 12/52, 6/52, 1/52, 13/52, 1/52",
            "1/26, 3/13, 3/26, 1/52, 1/4, 1/52"
          ],
          "cells_en": [
            "Ex 15.1 Q14",
            "52 cards: red king, face, red face, jack of hearts, spade, queen of diamonds",
            "Reduce out of 52",
            "1/26, 3/13, 3/26, 1/52, 1/4, 1/52"
          ]
        },
        {
          "cells_hi": [
            "Ex 15.1 Q16",
            "132 अच्छे पेनों में 12 खराब पेन मिल गए; अच्छा पेन निकालने की P",
            "कुल = 144; अच्छे = 132",
            "132/144 = 11/12"
          ],
          "cells_en": [
            "Ex 15.1 Q16",
            "12 defective pens mixed with 132 good ones; P(good)",
            "132 / 144",
            "11/12"
          ]
        },
        {
          "cells_hi": [
            "Ex 15.1 Q18",
            "1 से 90 डिस्क: दो अंकों की / पूर्ण वर्ग / 5 से विभाज्य",
            "81/90, 9/90, 18/90",
            "9/10, 1/10, 1/5"
          ],
          "cells_en": [
            "Ex 15.1 Q18",
            "Discs 1..90: two-digit / perfect square / multiple of 5",
            "81/90, 9/90, 18/90",
            "9/10, 1/10, 1/5"
          ]
        },
        {
          "cells_hi": [
            "Ex 15.1 Q24",
            "एक पासा दो बार फेंकना: (i) 5 किसी बार न आए (ii) कम-से-कम एक बार 5 आए",
            "5 वाले जोड़े = 11; बिना 5 = 25",
            "(i) 25/36, (ii) 11/36"
          ],
          "cells_en": [
            "Ex 15.1 Q24",
            "Die rolled twice: (i) 5 never comes up (ii) 5 comes up at least once",
            "11 pairs have 5; 25 do not",
            "(i) 25/36, (ii) 11/36"
          ]
        }
      ]
    },
    "concept_md_hi": "### संपूर्ण हल: NCERT Ex 15.1 Q24 (पासे को दो बार फेंकने पर \"5 आना बनाम 5 न आना\")\n- कुल संभव परिणाम $= 6 \\times 6 = 36$।\n- वे परिणाम जिनमें **कम-से-कम एक बार $5$** आए: $(5,1), (5,2), (5,3), (5,4), (5,5), (5,6), (1,5), (2,5), (3,5), (4,5), (6,5)$ — कुल **$11$ परिणाम** (ध्यान दें: $(5,5)$ को दो बार न गिनें!)।\n- अतः $P(\\text{at least one } 5) = \\frac{11}{36}$, तथा $P(\\text{no } 5) = 1 - \\frac{11}{36} = \\frac{25}{36}$।",
    "concept_md_en": "### Complete Solution: NCERT Ex 15.1 Q24 (Rolling a Die Twice)\n- Total outcomes $= 36$. Pairs containing at least one $5$: $6 + 6 - 1 = 11$ (do not double-count $(5,5)$!).\n- Thus $P(\\text{at least one } 5) = \\frac{11}{36}$ and $P(\\text{no } 5) = \\frac{25}{36}$.",
    "exam_tip_hi": "Ex 15.1 Q24 में छात्र अक्सर $6 + 6 = 12$ लिखकर $\\frac{12}{36}$ की गलती करते हैं — याद रखें $(5,5)$ केवल एक ही बार गिना जाता है, इसलिए सही संख्या **$11$** है!",
    "exam_tip_en": "Never double-count $(5,5)$: there are **$11$** outcomes with at least one $5$ (NOT $12$), giving $\\frac{11}{36}$ and $\\frac{25}{36}$!",
    "glossary_terms": [
      {
        "term_hi": "द्विक परिणाम",
        "term_en": "Doublet",
        "pronunciation_hi": "द्वि-क प-रि-णाम",
        "definition_hi": "दो पासे फेंकने पर दोनों पासों पर एक ही अंक आना: $(1,1), (2,2), (3,3), (4,4), (5,5), (6,6)$।",
        "definition_en": "Getting the exact same number on both dice: $(1,1)$ through $(6,6)$."
      },
      {
        "term_hi": "कम-से-कम एक",
        "term_en": "At Least One",
        "pronunciation_hi": "कम-से-कम ए-क",
        "definition_hi": "एक बार या एक से अधिक बार घटित होना — जिसकी प्रायिकता $1 - P(\\text{none})$ से तुरंत निकलती है।",
        "definition_en": "Occurring once or more — easily computed as $1 - P(\\text{none})$. "
      }
    ],
    "quick_check": {
      "q_hi": "दो पासे एक साथ फेंकने पर कम-से-कम एक पासे पर $6$ आने की प्रायिकता क्या होगी?",
      "q_en": "Two dice are thrown together. What is the probability that $6$ appears on at least one die?",
      "answer_hi": "कुल $11$ अनुकूल जोड़े $\\implies P = \\frac{11}{36}$।",
      "answer_en": "Exactly $11$ favourable pairs $\\implies P = \\frac{11}{36}$."
    }
  },
  {
    "id": "math15-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड विगत वर्षों के प्रश्न (BSEB PYQ 2018–2025 मास्टर बैंक)",
    "heading_en": "6. Bihar Board Previous Years Questions (BSEB PYQ 2018–2025 Master Bank)",
    "analogy_hi": "बिहार बोर्ड में प्रायिकता (अध्याय 15) छात्रों का सबसे बड़ा बोनस अध्याय है — हर वर्ष **4 से 5 बेहद आसान OMR प्रश्न** तथा **1 लघु उत्तरीय (2M)** प्रश्न सीधे यहीं से आते हैं!",
    "analogy_en": "Probability is Bihar Board’s easiest bonus chapter — expect **4–5 rapid OMR MCQs** and **1 Short 2M** problem every year!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB मैट्रिक परीक्षा (2018–2025) — अध्याय 15 (प्रायिकता) PYQ बैंक",
      "title_en": "BSEB Class 10 Board Exam (2018–2025) — Chapter 15 PYQ Archive",
      "headers_hi": [
        "वर्ष व प्रकार",
        "बोर्ड में पूछा गया प्रश्न",
        "तुरंत उत्तर"
      ],
      "headers_en": [
        "Year & Type",
        "Actual Board Question",
        "Quick Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "2018, 2020, 2022, 2024 (OMR)",
            "निश्चित घटना की प्रायिकता तथा असंभव घटना की प्रायिकता क्या होती है?",
            "निश्चित = 1 | असंभव = 0"
          ],
          "cells_en": [
            "2018, 2020, 2022, 2024 (OMR)",
            "Probability of a sure event and an impossible event?",
            "Sure = 1 | Impossible = 0"
          ]
        },
        {
          "cells_hi": [
            "2019, 2021, 2023, 2025 (OMR)",
            "निम्न में कौन किसी घटना की प्रायिकता नहीं हो सकती? (0.5, -0.5, 0, 1)",
            "-0.5 (कभी ऋणात्मक नहीं)"
          ],
          "cells_en": [
            "2019, 2021, 2023, 2025 (OMR)",
            "Which cannot be a probability? (0.5, -0.5, 0, 1)",
            "-0.5 (never negative)"
          ]
        },
        {
          "cells_hi": [
            "2020, 2023, 2025 (OMR)",
            "एक पासा फेंकने पर एक अभाज्य संख्या आने की प्रायिकता:",
            "अभाज्य (2, 3, 5) = 3/6 = 1/2"
          ],
          "cells_en": [
            "2020, 2023, 2025 (OMR)",
            "Probability of getting a prime number on rolling a die:",
            "3/6 = 1/2"
          ]
        },
        {
          "cells_hi": [
            "2021, 2024 (OMR)",
            "52 ताश के पत्तों में से एक तस्वीर वाला पत्ता (Face Card) आने की प्रायिकता:",
            "12/52 = 3/13"
          ],
          "cells_en": [
            "2021, 2024 (OMR)",
            "Probability of drawing a face card from 52 playing cards:",
            "12/52 = 3/13"
          ]
        },
        {
          "cells_hi": [
            "2019, 2022, 2025 (2M)",
            "दो सिक्कों को एक साथ उछालने पर कम-से-कम एक चित आने की प्रायिकता ज्ञात करें।",
            "{HH, HT, TH} / 4 = 3/4"
          ],
          "cells_en": [
            "2019, 2022, 2025 (2M)",
            "Two coins tossed simultaneously: find P(at least one head).",
            "3/4"
          ]
        }
      ]
    },
    "concept_md_hi": "### BSEB 2024 (2-अंकीय) उच्च-आवृत्ति हल: तीन सिक्के एक साथ उछालना\n**प्रश्न:** तीन निष्पक्ष सिक्कों को एक साथ उछाला जाता है। (i) ठीक दो चित तथा (ii) कम-से-कम दो चित आने की प्रायिकता ज्ञात करें।\n\n**हल:**\n- कुल संभव परिणाम $S = \\{HHH, HHT, HTH, THH, HTT, THT, TTH, TTT\\}$, अर्थात् $n(S) = 8$।\n- (i) ठीक दो चित: $\\{HHT, HTH, THH\\}$ ($3$ परिणाम) $\\implies P = \\frac{3}{8}$।\n- (ii) कम-से-कम दो चित (2 या 3 चित): $\\{HHT, HTH, THH, HHH\\}$ ($4$ परिणाम) $\\implies P = \\frac{4}{8} = \\frac{1}{2}$।",
    "concept_md_en": "### BSEB 2024 (2-Mark) Worked Solution: Tossing 3 Coins\n- $n(S) = 8$: $\\{HHH, HHT, HTH, THH, HTT, THT, TTH, TTT\\}$.\n- (i) Exactly 2 heads $= \\frac{3}{8}$; (ii) At least 2 heads $= \\frac{4}{8} = \\frac{1}{2}$.",
    "exam_tip_hi": "2-अंकीय सवालों में पहले **प्रतिदर्श समष्टि $S$ के सभी परिणाम** कोष्ठक में लिखकर $n(S)$ दिखाएँ, तभी $P(E) = \\frac{n(E)}{n(S)}$ लगाएँ — इससे पूरे 2/2 अंक पक्के होते हैं!",
    "exam_tip_en": "Always write out the Sample Space $S$ and $n(S)$ explicitly before applying $P(E) = \\frac{n(E)}{n(S)}$!",
    "glossary_terms": [
      {
        "term_hi": "प्रारंभिक घटना",
        "term_en": "Elementary Event",
        "pronunciation_hi": "प्रा-रं-भिक घ-ट-ना",
        "definition_hi": "वह घटना जिसका केवल एक ही संभव परिणाम होता है; सभी प्रारंभिक घटनाओं की प्रायिकताओं का योग $1$ होता है।",
        "definition_en": "An event having only a single outcome; probabilities of all elementary events sum to $1$."
      },
      {
        "term_hi": "चित और पट",
        "term_en": "Head and Tail",
        "pronunciation_hi": "चि-त औ-र प-ट",
        "definition_hi": "सिक्के के दो फलक — अशोक स्तंभ वाला भाग चित (Head, H) और मूल्य वाला भाग पट (Tail, T)।",
        "definition_en": "The two faces of a coin — Head (H) and Tail (T)."
      }
    ],
    "quick_check": {
      "q_hi": "यदि तीन सिक्के एक साथ उछाले जाएँ, तो तीनों पर एक जैसा परिणाम ($HHH$ या $TTT$) आने की प्रायिकता क्या होगी?",
      "q_en": "If three fair coins are tossed together, what is the probability of getting all three identical ($HHH$ or $TTT$)?",
      "answer_hi": "अनुकूल $= 2$, कुल $= 8 \\implies P = \\frac{2}{8} = \\frac{1}{4}$।",
      "answer_en": "$P = \\frac{2}{8} = \\frac{1}{4}$."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [
    {
      "latex": "P(E) = \\frac{n(E)}{n(S)}, \\qquad 0 \\le P(E) \\le 1",
      "label_hi": "सैद्धांतिक प्रायिकता व सीमा",
      "label_en": "Classical Probability & Bounds",
      "when_to_use_hi": "हर प्रायिकता प्रश्न का आधारभूत सूत्र।",
      "when_to_use_en": "Core formula for every probability calculation."
    },
    {
      "latex": "P(E) + P(\\bar{E}) = 1 \\implies P(\\bar{E}) = 1 - P(E)",
      "label_hi": "पूरक घटना संबंध",
      "label_en": "Complementary Event Identity",
      "when_to_use_hi": "\"घटना न होने\" या \"हारने\" की प्रायिकता निकालने में।",
      "when_to_use_en": "To compute probability of \"not E\" or losing."
    },
    {
      "latex": "n(\\text{coins}) = 2^k, \\quad n(\\text{dice}) = 6^k, \\quad n(\\text{cards}) = 52",
      "label_hi": "सिक्का, पासा व ताश के कुल परिणाम",
      "label_en": "Sample Space Sizes for Coins, Dice & Cards",
      "when_to_use_hi": "हर (denominator) n(S) तुरंत तय करने हेतु।",
      "when_to_use_en": "To determine denominator n(S) instantly."
    },
    {
      "latex": "P(\\text{Face Card}) = \\frac{12}{52} = \\frac{3}{13}, \\quad P(\\text{Red Face}) = \\frac{6}{52} = \\frac{3}{26}",
      "label_hi": "ताश के तस्वीर वाले पत्ते",
      "label_en": "Face Card Probabilities",
      "when_to_use_hi": "52 पत्तों के त्वरित OMR व 2M प्रश्नों में।",
      "when_to_use_en": "For fast OMR and 2-mark playing-card questions."
    }
  ],
  "key_dates_or_facts": [
    {
      "tag": "निश्चित व असंभव",
      "fact_hi": "निश्चित घटना की प्रायिकता = 1; असंभव घटना की प्रायिकता = 0।",
      "fact_en": "Sure event P = 1; Impossible event P = 0."
    },
    {
      "tag": "अमान्य मान",
      "fact_hi": "कोई भी ऋणात्मक मान, 1 से बड़ा मान, या 100% से अधिक मान प्रायिकता नहीं हो सकता।",
      "fact_en": "No negative number, value > 1, or percentage > 100% can be a probability."
    },
    {
      "tag": "12 फेस कार्ड",
      "fact_hi": "52 पत्तों में 12 तस्वीर वाले पत्ते (4J, 4Q, 4K) होते हैं; इक्का (Ace) फेस कार्ड नहीं है।",
      "fact_en": "52 cards contain 12 face cards (4J, 4Q, 4K); Ace is NOT a face card."
    },
    {
      "tag": "लीप वर्ष",
      "fact_hi": "लीप वर्ष में 53 रविवार = 2/7; सामान्य वर्ष में 53 रविवार = 1/7।",
      "fact_en": "53 Sundays: Leap year = 2/7; Non-leap year = 1/7."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "ताश के इक्के (Ace) को तस्वीर वाला पत्ता गिनकर 16/52 लिख देना।",
      "mistake_en": "Counting Aces as face cards and writing 16/52 instead of 12/52.",
      "fix_hi": "केवल J (गुलाम), Q (बेगम) और K (बादशाह) ही तस्वीर वाले पत्ते हैं — कुल 12 (P = 3/13)!",
      "fix_en": "Only J, Q, K are face cards — total 12 out of 52 (P = 3/13)!"
    },
    {
      "mistake_hi": "पासे पर 1 को अभाज्य संख्या मानकर P(अभाज्य) = 4/6 लिख देना।",
      "mistake_en": "Counting 1 as a prime number on a die and writing 4/6.",
      "fix_hi": "1 न अभाज्य है न भाज्य; पासे पर अभाज्य केवल 2, 3, 5 (कुल 3 ⇒ P = 1/2) हैं।",
      "fix_en": "1 is neither prime nor composite; primes on a die are 2, 3, 5 (P = 3/6 = 1/2)."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "0 <= P(E) <= 1, पूरक घटना, निश्चित/असंभव व पासा/सिक्का (OMR)",
      "topic_en": "Probability Range, Complementary Events, Coins & Dice (OMR)",
      "years": [
        "2018",
        "2020",
        "2022",
        "2024",
        "2025"
      ],
      "expected_marks": 4
    },
    {
      "topic_hi": "ताश के 52 पत्ते, थैले की गेंदें व दो पासे (2M/5M)",
      "topic_en": "52 Playing Cards, Bag of Balls & Two Dice (2M/5M)",
      "years": [
        "2019",
        "2021",
        "2023",
        "2024",
        "2025"
      ],
      "expected_marks": 4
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
  'bseb-10-math-ch15',
  2,
  'छात्र प्रायिकता की सीमा व पूरक घटना नियम समझ सकेंगे, सिक्के व पासे की प्रतिदर्श समष्टि बना सकेंगे तथा ताश के 52 पत्तों व गेंदों के सभी बोर्ड प्रश्न हल कर सकेंगे।',
  'Students will master probability bounds, complementary events, coin/dice sample spaces, the 52-card hierarchy, and bag-of-balls board problems.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "प्रायिकता के आधार नियम, सिक्के (1, 2, 3) व पासे (1, 2)",
    "phase_en": "Core Probability Laws, Coins & Dice Experiments",
    "teacher_action_hi": "कक्षा में एक सिक्का और लूडो पासा उछालकर समप्रायिक परिणाम समझाएँ। ब्लैकबोर्ड पर 2 सिक्कों (4), 3 सिक्कों (8) और 2 पासों के 36 जोड़ों का योग पिरामिड लिखवाएँ।",
    "teacher_action_en": "Toss a coin and roll a ludo die live to explain equally likely outcomes. Build the 2/3-coin sample spaces and the two-dice sum pyramid on the board.",
    "student_check_hi": "छात्रों से तुरंत पूछें: (i) पासे पर अभाज्य की P? (1/2) (ii) दो पासों का योग 7 आने की P? (1/6)",
    "student_check_en": "Quick oral quiz: P(prime on 1 die) = 1/2; P(sum 7 on 2 dice) = 1/6."
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "ताश के 52 पत्तों का ट्री-चार्ट, थैले की गेंदें व लीप वर्ष",
    "phase_en": "52-Card Deck Tree, Bag of Balls & Leap Year Problems",
    "teacher_action_hi": "ब्लैकबोर्ड पर 52 → 26 लाल/26 काले → 4 सूट (13×4) → 12 फेस कार्ड का ट्री बनाएँ। Ex 15.1 Q14 (ताश), Q8 (गेंदें), Q18 (1–90 डिस्क) और लीप वर्ष हल कराएँ।",
    "teacher_action_en": "Draw the 52-card family tree on the board highlighting 12 face cards (excluding Aces). Solve Ex 15.1 Q14, Q8, Q18, and leap-year Sundays.",
    "student_check_hi": "3 छात्रों से लाल बादशाह (1/26), लाल फेस कार्ड (3/26) और इक्का नहीं (12/13) की प्रायिकता पूछें।",
    "student_check_en": "Cold-call 3 students for P(red king) = 1/26, P(red face) = 3/26, P(not ace) = 12/13."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड महा-बॉक्स — अध्याय 15 (प्रायिकता)",
    "heading_en": "Blackboard Master Box — Chapter 15 (Probability)",
    "points_hi": [
      "P(E) = n(E) / n(S) | 0 ≤ P(E) ≤ 1 | P(E) + P(E-bar) = 1",
      "निश्चित घटना = 1 | असंभव घटना = 0 | ऋणात्मक या >1 कभी नहीं!",
      "ताश (52) = 26 लाल (पान, ईंट) + 26 काले (हुकुम, चिड़ी) | फेस कार्ड = 12 (J, Q, K)",
      "दो पासे (36): द्विक = 6/36 = 1/6 | लीप वर्ष 53 रविवार = 2/7 | सामान्य वर्ष = 1/7"
    ],
    "points_en": [
      "P(E) = n(E) / n(S) | 0 ≤ P(E) ≤ 1 | P(E) + P(not E) = 1",
      "Sure = 1 | Impossible = 0 | Never negative or > 1",
      "52 Cards = 26 Red + 26 Black | 4 Suits × 13 | 12 Face Cards (J, Q, K)",
      "2 Dice (36): Doublets = 1/6 | 53 Sundays: Leap = 2/7, Non-leap = 1/7"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "रंगीन चॉक का जादुई थैला प्रयोग (5-मिनट लैब)",
    "title_en": "Coloured Chalk Bag Live Experiment",
    "materials_hi": "एक कपड़ा/कागज़ की थैली, 3 सफेद चॉक, 4 पीले चॉक और 3 नीले चॉक (कुल 10)।",
    "materials_en": "An opaque pouch with 3 white, 4 yellow, and 3 blue chalks (10 total).",
    "steps_hi": "छात्र पहले सैद्धांतिक प्रायिकता निकालें (पीला = 4/10, पीला नहीं = 6/10)। फिर 20 बार आँख बंद कर चॉक निकालें (वापस रखकर) और प्रायोगिक व सैद्धांतिक मान की तुलना करें!",
    "steps_en": "Compute theoretical probabilities first (yellow = 4/10, not yellow = 6/10), then perform 20 blind draws with replacement and compare!"
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "52 ताश के पत्तों का रंगीन ट्री-डायग्राम कॉपी में बनाएँ और Ex 15.1 Q1 से Q9 हल करें।",
    "task_en": "Draw the 52-card tree diagram and solve Ex 15.1 Q1–Q9."
  },
  {
    "level": "BOARD",
    "task_hi": "Ex 15.1 Q13 (पासा), Q14 (ताश के 6 भाग) और Q18 (1–90 डिस्क) के संपूर्ण हल लिखें।",
    "task_en": "Write complete solutions for Ex 15.1 Q13, Q14, and Q18."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "दो पासे फेंकने पर सभी 36 परिणामों की सारणी बनाकर योग 2 से 12 तक प्रत्येक की प्रायिकता निकालें (Ex 15.1 Q22)।",
    "task_en": "Build the full 36-outcome table for two dice and compute probabilities for sums 2 through 12 (Ex 15.1 Q22)."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र सोचते हैं कि ताश का इक्का (Ace) भी तस्वीर वाला पत्ता (Face Card) होता है।",
    "misconception_en": "Students assume Ace is a face card.",
    "correction_hi": "स्पष्ट बताएँ कि केवल गुलाम (J), बेगम (Q) और बादशाह (K) पर चेहरा बना होता है — अतः कुल फेस कार्ड 12 ही हैं।",
    "correction_en": "Clarify only J, Q, K have faces printed — strictly 12 face cards in 52."
  },
  {
    "misconception_hi": "\"कम-से-कम एक चित\" और \"ठीक एक चित\" को एक समान समझ लेना।",
    "misconception_en": "Treating \"at least one head\" and \"exactly one head\" as identical.",
    "correction_hi": "2 सिक्कों में {HH, HT, TH, TT} लिखकर दिखाएँ: ठीक 1 चित = {HT, TH} (2/4 = 1/2), जबकि कम-से-कम 1 चित = {HH, HT, TH} (3/4)।",
    "correction_en": "Contrast {HT, TH} = 2/4 (exactly 1 head) vs {HH, HT, TH} = 3/4 (at least 1 head)."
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
    '10000021-0015-4000-8000-000000000001', 'bseb-10-math', 'bseb-10-math-ch15', 'प्रायिकता सीमा व पूरक फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2024',
    'प्रायिकता की सीमा, निश्चित/असंभव घटनाएँ और पूरक घटना सूत्र दोहराएँ।',
    'Recall probability bounds, sure/impossible events, and complementary formula.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "निश्चित घटना, असंभव घटना की प्रायिकता क्या है? और P(E) + P(E-bar) किसके बराबर होता है?",
  "front_en": "State probabilities of sure & impossible events, and the value of P(E) + P(not E).",
  "back_hi": "निश्चित घटना = 1 | असंभव घटना = 0 | किसी भी घटना के लिए 0 ≤ P(E) ≤ 1 तथा P(E) + P(E-bar) = 1।",
  "back_en": "Sure event = 1 | Impossible event = 0 | Always 0 ≤ P(E) ≤ 1 and P(E) + P(not E) = 1.",
  "pronunciation_hi": "निश्-चित घ-ट-ना · अ-सं-भव घ-ट-ना · पू-रक घ-ट-ना",
  "mnemonic_hi": "ट्रिक: 0 से कम (माइनस) और 1 से ज्यादा कभी नहीं — बीच में सब सही!",
  "mnemonic_en": "Rule: Never below 0, never above 1 — always in [0, 1]!",
  "formula_latex": "0 \\le P(E) \\le 1, \\qquad P(E) + P(\\bar{E}) = 1"
}$json$::jsonb,
    true
  ),
  (
    '10000021-0015-4000-8000-000000000002', 'bseb-10-math', 'bseb-10-math-ch15', '52 ताश के पत्ते फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2025',
    'ताश के 52 पत्तों के रंग, 4 सूट और 12 फेस कार्डों का पूरा विभाजन याद करें।',
    'Recall the complete 52-card breakdown by colour, suit, and face cards.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "52 ताश के पत्तों में कितने लाल, कितने काले, कितने सूट और कितने तस्वीर वाले पत्ते (Face Cards) होते हैं?",
  "front_en": "In a 52-card deck, how many red, black, suits, and face cards exist?",
  "back_hi": "26 लाल (13 पान + 13 ईंट) + 26 काले (13 हुकुम + 13 चिड़ी) | कुल 12 फेस कार्ड (4J, 4Q, 4K — 6 लाल, 6 काले; इक्का फेस कार्ड नहीं है!)।",
  "back_en": "26 Red (13 Hearts, 13 Diamonds) + 26 Black (13 Spades, 13 Clubs) | 12 Face Cards (4J, 4Q, 4K; Ace excluded!).",
  "pronunciation_hi": "पान · ईंट · हु-कुम · चि-ड़ी · फे-स कार्-ड",
  "mnemonic_hi": "ट्रिक: 13 × 4 = 52 पत्ते; 3 × 4 = 12 चेहरे (J-Q-K)!",
  "mnemonic_en": "4 suits × 13 = 52; 4 suits × 3 (J, Q, K) = 12 face cards!",
  "formula_latex": "P(\\text{Face}) = \\frac{12}{52} = \\frac{3}{13}, \\quad P(\\text{Red King}) = \\frac{2}{52} = \\frac{1}{26}"
}$json$::jsonb,
    true
  ),
  (
    '10000021-0015-4000-8000-000000000003', 'bseb-10-math', 'bseb-10-math-ch15', 'प्रायिकता मान मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2023',
    'घटना (स्तंभ A) को उसकी सटीक प्रायिकता (स्तंभ B) से मिलाएँ:',
    'Match each random event (Column A) with its exact probability (Column B):',
    NULL, NULL,
    'पासा, ताश, दो सिक्के और लीप वर्ष के मानक परिणाम मिलाएँ।', 'Match standard probabilities for die, cards, two coins, and leap year.',
    'पासे पर अभाज्य = 1/2, ताश का फेस कार्ड = 3/13, 2 सिक्कों में कम-से-कम 1 चित = 3/4, लीप वर्ष में 53 रविवार = 2/7।', 'Prime on die = 1/2, face card = 3/13, at least 1 head on 2 coins = 3/4, 53 Sundays in leap year = 2/7.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "प्रत्येक घटना की सही प्रायिकता मिलाएँ",
  "instruction_en": "Match each event with its exact probability",
  "pairs": [
    {
      "id": "m15-mp1",
      "left_hi": "1 पासे पर अभाज्य संख्या (2, 3, 5)",
      "left_en": "Prime number on a single die",
      "right_hi": "3/6 = 1/2",
      "right_en": "3/6 = 1/2"
    },
    {
      "id": "m15-mp2",
      "left_hi": "52 पत्तों से 1 तस्वीर वाला पत्ता",
      "left_en": "A face card from 52 cards",
      "right_hi": "12/52 = 3/13",
      "right_en": "12/52 = 3/13"
    },
    {
      "id": "m15-mp3",
      "left_hi": "2 सिक्कों में कम-से-कम 1 चित",
      "left_en": "At least 1 head in 2 coin tosses",
      "right_hi": "3/4",
      "right_en": "3/4"
    },
    {
      "id": "m15-mp4",
      "left_hi": "लीप वर्ष में 53 रविवार आना",
      "left_en": "53 Sundays in a leap year",
      "right_hi": "2/7",
      "right_en": "2/7"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000021-0015-4000-8000-000000000004', 'bseb-10-math', 'bseb-10-math-ch15', 'प्रायिकता सीमा वाक्य निर्माण', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB 2024',
    'किसी घटना की प्रायिकता की सीमा का नियम सही क्रम में सजाएँ:',
    'Assemble the range theorem of probability in exact order:',
    NULL, NULL,
    '"किसी घटना की" से शुरू करके "होती है" पर समाप्त करें।', 'Start with "किसी घटना की" and finish with "होती है".',
    'सटीक कथन: "किसी घटना की प्रायिकता शून्य और एक के बीच होती है"।', 'Exact statement: "किसी घटना की प्रायिकता शून्य और एक के बीच होती है".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "प्रायिकता की सीमा वाला नियम वाक्य बनाएँ",
  "prompt_en": "Build the statement on the bounds of probability",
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
    "दो"
  ],
  "correct_sentence": "किसी घटना की प्रायिकता शून्य और एक के बीच होती है",
  "pronunciation_hi": "कि-सी घ-ट-ना की प्रा-यिक-ता शून्-य औ-र ए-क के बी-च हो-ती है"
}$json$::jsonb,
    true
  ),
  (
    '10000021-0015-4000-8000-000000000005', 'bseb-10-math', 'bseb-10-math-ch15', 'पूरक घटना नियम वाक्य निर्माण', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB 2023',
    'प्रारंभिक घटनाओं की प्रायिकताओं के योग का नियम सही क्रम में बनाएँ:',
    'Arrange the law for the sum of all elementary event probabilities:',
    NULL, NULL,
    '"किसी प्रयोग की" से शुरू करके "एक होता है" पर समाप्त करें।', 'Begin with "किसी प्रयोग की" and end with "एक होता है".',
    'सटीक नियम: "किसी प्रयोग की सभी प्रारंभिक घटनाओं की प्रायिकताओं का योग एक होता है"।', 'Exact rule: "किसी प्रयोग की सभी प्रारंभिक घटनाओं की प्रायिकताओं का योग एक होता है".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "प्रारंभिक घटनाओं के योगफल का सिद्धांत बनाएँ",
  "prompt_en": "Construct the sum of elementary probabilities law",
  "grammar_formula": "विषय (सभी प्रारंभिक घटनाओं की प्रायिकताओं का योग) + मान (एक होता है)",
  "tokens": [
    "किसी",
    "प्रयोग",
    "की",
    "सभी",
    "प्रारंभिक",
    "घटनाओं",
    "की",
    "प्रायिकताओं",
    "का",
    "योग",
    "एक",
    "होता",
    "है"
  ],
  "distractors": [
    "शून्य",
    "अनंत"
  ],
  "correct_sentence": "किसी प्रयोग की सभी प्रारंभिक घटनाओं की प्रायिकताओं का योग एक होता है",
  "pronunciation_hi": "कि-सी प्र-योग की स-भी प्रा-रं-भिक घ-ट-ना-ओं की प्रा-यिक-ता-ओं का यो-ग ए-क हो-ता है"
}$json$::jsonb,
    true
  ),
  (
    '10000021-0015-4000-8000-000000000006', 'bseb-10-math', 'bseb-10-math-ch15', 'फेस कार्ड त्रुटि जाँच लैब', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2025',
    '52 ताश के पत्तों की गड्डी से एक पत्ता निकाला जाता है। चार छात्रों ने "लाल रंग का तस्वीर वाला पत्ता (Red Face Card)" आने की प्रायिकता निकाली। सही हल चुनें:',
    'One card is drawn from 52 playing cards. Four students computed P(Red Face Card). Choose the 100% accurate solution:',
    NULL, NULL,
    'लाल रंग के केवल दो सूट (पान और ईंट) हैं और प्रत्येक में 3 फेस कार्ड (J, Q, K) होते हैं।', 'Only Hearts and Diamonds are red, each holding 3 face cards (J, Q, K).',
    'लाल फेस कार्ड = 3 (पान) + 3 (ईंट) = 6 ⇒ P = 6/52 = 3/26।', 'Red face cards = 3 (Hearts) + 3 (Diamonds) = 6 ⇒ P = 6/52 = 3/26.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "BSEB OMR जाँच: लाल रंग के तस्वीर वाले पत्ते की प्रायिकता",
  "scene_title_en": "BSEB OMR Audit: Probability of a Red Face Card",
  "prompt_hi": "किस छात्र ने सही गिनती और सरलतम भिन्न निकाली?",
  "prompt_en": "Which student counted and reduced the probability accurately?",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "कुल 12 फेस कार्ड मानकर P = 12/52 = 3/13 लिख देना।",
      "label_en": "Count all 12 face cards (both colours) and write 3/13."
    },
    {
      "id": "c2",
      "icon": "PenTool",
      "label_hi": "इक्के (Ace) को भी फेस कार्ड गिनकर 8/52 = 2/13 लिख देना।",
      "label_en": "Include 2 red Aces to count 8/52 = 2/13."
    },
    {
      "id": "c3",
      "icon": "Sigma",
      "label_hi": "पान के 3 (J, Q, K) + ईंट के 3 (J, Q, K) = 6 लाल फेस कार्ड ⇒ P = 6/52 = 3/26 निकालना।",
      "label_en": "Count 3 Hearts + 3 Diamonds = 6 red face cards ⇒ P = 6/52 = 3/26."
    },
    {
      "id": "c4",
      "icon": "List",
      "label_hi": "26 लाल पत्ते मानकर P = 26/52 = 1/2 लिख देना।",
      "label_en": "Use all 26 red cards and write 1/2."
    }
  ],
  "correct_choice_id": "c3"
}$json$::jsonb,
    true
  ),
  (
    '10000021-0015-4000-8000-000000000007', 'bseb-10-math', 'bseb-10-math-ch15', 'निश्चित घटना की प्रायिकता', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'किसी निश्चित (Sure) घटना की प्रायिकता कितनी होती है?',
    'What is the probability of a sure (certain) event?',
    $json$[{"key":"A","text_hi":"$0$","text_en":"$0$"},{"key":"B","text_hi":"$1$","text_en":"$1$"},{"key":"C","text_hi":"$-1$","text_en":"$-1$"},{"key":"D","text_hi":"$\\frac{1}{2}$","text_en":"$\\frac{1}{2}$"}]$json$::jsonb, 'B',
    'निश्चित घटना के सभी परिणाम अनुकूल होते हैं ($n(E) = n(S)$)।', 'For a certain event, $n(E) = n(S)$.',
    'निश्चित घटना की प्रायिकता सदा $1$ और असंभव घटना की $0$ होती है।', 'A sure event always has probability $1$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000021-0015-4000-8000-000000000008', 'bseb-10-math', 'bseb-10-math-ch15', 'अमान्य प्रायिकता पहचान', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2025',
    'निम्नलिखित में से कौन-सी संख्या किसी घटना की प्रायिकता **नहीं** हो सकती?',
    'Which of the following numbers CANNOT be the probability of an event?',
    $json$[{"key":"A","text_hi":"$-1.5$","text_en":"$-1.5$"},{"key":"B","text_hi":"$\\frac{2}{3}$","text_en":"$\\frac{2}{3}$"},{"key":"C","text_hi":"$15\\%$","text_en":"$15\\%$"},{"key":"D","text_hi":"$0.7$","text_en":"$0.7$"}]$json$::jsonb, 'A',
    'प्रायिकता कभी $0$ से छोटी (ऋणात्मक) नहीं होती।', 'Probability can never be negative.',
    'चूँकि $0 \le P(E) \le 1$, अतः ऋणात्मक मान $-1.5$ प्रायिकता नहीं हो सकता।', 'Since $0 \le P(E) \le 1$, negative $-1.5$ is impossible.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000021-0015-4000-8000-000000000009', 'bseb-10-math', 'bseb-10-math-ch15', 'पूरक घटना गणना (0.05)', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    'यदि $P(E) = 0.05$ है, तो "E नहीं" ($P(\bar{E})$) की प्रायिकता क्या होगी?',
    'If $P(E) = 0.05$, what is the probability of "not E" ($P(\bar{E})$)?',
    $json$[{"key":"A","text_hi":"$0.5$","text_en":"$0.5$"},{"key":"B","text_hi":"$0.095$","text_en":"$0.095$"},{"key":"C","text_hi":"$0.95$","text_en":"$0.95$"},{"key":"D","text_hi":"$0.90$","text_en":"$0.90$"}]$json$::jsonb, 'C',
    '$1.00 - 0.05$ घटाएँ।', 'Subtract $1.00 - 0.05$.',
    '$P(\bar{E}) = 1 - 0.05 = 0.95$।', '$P(\bar{E}) = 1 - 0.05 = 0.95$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000021-0015-4000-8000-000000000010', 'bseb-10-math', 'bseb-10-math-ch15', 'एक पासे पर अभाज्य संख्या', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    'एक पासे को एक बार फेंकने पर एक अभाज्य संख्या (Prime Number) प्राप्त होने की प्रायिकता है:',
    'A fair die is thrown once. The probability of getting a prime number is:',
    $json$[{"key":"A","text_hi":"$\\frac{1}{3}$","text_en":"$\\frac{1}{3}$"},{"key":"B","text_hi":"$\\frac{2}{3}$","text_en":"$\\frac{2}{3}$"},{"key":"C","text_hi":"$\\frac{1}{6}$","text_en":"$\\frac{1}{6}$"},{"key":"D","text_hi":"$\\frac{1}{2}$","text_en":"$\\frac{1}{2}$"}]$json$::jsonb, 'D',
    'पासे पर अभाज्य संख्याएँ $2, 3, 5$ हैं ($1$ अभाज्य नहीं है)।', 'Primes on a die are $2, 3, 5$ ($1$ is not prime).',
    '$P(\text{Prime}) = \frac{3}{6} = \frac{1}{2}$।', '$P(\text{Prime}) = \frac{3}{6} = \frac{1}{2}$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000021-0015-4000-8000-000000000011', 'bseb-10-math', 'bseb-10-math-ch15', '52 पत्तों से फेस कार्ड', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2022',
    '52 पत्तों की अच्छी तरह फेंटी गई ताश की गड्डी से एक पत्ता निकालने पर तस्वीर वाला पत्ता (Face Card) आने की प्रायिकता होगी:',
    'One card is drawn from a well-shuffled deck of 52 cards. The probability of getting a face card is:',
    $json$[{"key":"A","text_hi":"$\\frac{3}{13}$","text_en":"$\\frac{3}{13}$"},{"key":"B","text_hi":"$\\frac{4}{13}$","text_en":"$\\frac{4}{13}$"},{"key":"C","text_hi":"$\\frac{1}{13}$","text_en":"$\\frac{1}{13}$"},{"key":"D","text_hi":"$\\frac{3}{26}$","text_en":"$\\frac{3}{26}$"}]$json$::jsonb, 'A',
    'कुल $12$ फेस कार्ड (J, Q, K) होते हैं — $\frac{12}{52}$ को $4$ से काटें।', 'Reduce $\frac{12}{52}$ by dividing top and bottom by $4$.',
    '$P = \frac{12}{52} = \frac{3}{13}$।', '$P = \frac{12}{52} = \frac{3}{13}$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000021-0015-4000-8000-000000000012', 'bseb-10-math', 'bseb-10-math-ch15', 'दो सिक्कों में कम-से-कम एक चित', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2021',
    'दो सिक्कों को एक साथ उछालने पर कम-से-कम एक चित (At least one Head) आने की प्रायिकता है:',
    'Two coins are tossed simultaneously. The probability of getting at least one head is:',
    $json$[{"key":"A","text_hi":"$\\frac{1}{4}$","text_en":"$\\frac{1}{4}$"},{"key":"B","text_hi":"$\\frac{3}{4}$","text_en":"$\\frac{3}{4}$"},{"key":"C","text_hi":"$\\frac{1}{2}$","text_en":"$\\frac{1}{2}$"},{"key":"D","text_hi":"$1$","text_en":"$1$"}]$json$::jsonb, 'B',
    '$\{HH, HT, TH, TT\}$ में कितने परिणामों में कम-से-कम एक $H$ है?', 'Count outcomes in $\{HH, HT, TH, TT\}$ containing at least one $H$.',
    'अनुकूल $= \{HH, HT, TH\}$ ($3$ परिणाम) $\implies P = \frac{3}{4}$।', '3 out of 4 outcomes contain at least one head $\implies P = \frac{3}{4}$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000021-0015-4000-8000-000000000013', 'bseb-10-math', 'bseb-10-math-ch15', 'लीप वर्ष में 53 रविवार', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2023',
    'एक लीप वर्ष (Leap Year — 366 दिन) में $53$ रविवार होने की प्रायिकता क्या होगी?',
    'What is the probability that a randomly selected leap year ($366$ days) has $53$ Sundays?',
    $json$[{"key":"A","text_hi":"$\\frac{1}{7}$","text_en":"$\\frac{1}{7}$"},{"key":"B","text_hi":"$\\frac{3}{7}$","text_en":"$\\frac{3}{7}$"},{"key":"C","text_hi":"$\\frac{2}{7}$","text_en":"$\\frac{2}{7}$"},{"key":"D","text_hi":"$\\frac{5}{7}$","text_en":"$\\frac{5}{7}$"}]$json$::jsonb, 'C',
    '366 दिन = 52 सप्ताह + 2 अतिरिक्त दिन।', '$366$ days $= 52$ weeks $+ 2$ extra days.',
    '2 अतिरिक्त दिनों के $7$ जोड़ों में से $2$ जोड़ों (शनि-रवि, रवि-सोम) में रविवार आता है $\implies P = \frac{2}{7}$।', '2 of the 7 adjacent day-pairs include Sunday $\implies P = \frac{2}{7}$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000021-0015-4000-8000-000000000014', 'bseb-10-math', 'bseb-10-math-ch15', 'दो पासे और योग 8 की प्रायिकता', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2025',
    'दो पासों को एक साथ फेंकने पर दोनों पर आए अंकों का योगफल $8$ होने की प्रायिकता है:',
    'Two dice are rolled simultaneously. The probability that the sum of the two numbers is $8$ is:',
    $json$[{"key":"A","text_hi":"$\\frac{1}{6}$","text_en":"$\\frac{1}{6}$"},{"key":"B","text_hi":"$\\frac{1}{9}$","text_en":"$\\frac{1}{9}$"},{"key":"C","text_hi":"$\\frac{1}{12}$","text_en":"$\\frac{1}{12}$"},{"key":"D","text_hi":"$\\frac{5}{36}$","text_en":"$\\frac{5}{36}$"}]$json$::jsonb, 'D',
    'योग $8$ वाले जोड़े गिनें: $(2,6), (3,5), (4,4), (5,3), (6,2)$।', 'Count pairs summing to $8$: $(2,6), (3,5), (4,4), (5,3), (6,2)$.',
    'कुल $5$ अनुकूल जोड़े, कुल परिणाम $36 \implies P = \frac{5}{36}$।', '5 favourable pairs out of $36 \implies P = \frac{5}{36}$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000021-0015-4000-8000-000000000015', 'bseb-10-math', 'bseb-10-math-ch15', 'Exam Pool: थैले से लाल नहीं गेंद', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2024',
    'एक थैले में $3$ लाल और $5$ काली गेंदें हैं। यादृच्छया एक गेंद निकालने पर वह **लाल नहीं** होने की प्रायिकता क्या होगी?',
    'A bag contains $3$ red and $5$ black balls. A ball is drawn at random. What is the probability that it is **not red**?',
    $json$[{"key":"A","text_hi":"$\\frac{5}{8}$","text_en":"$\\frac{5}{8}$"},{"key":"B","text_hi":"$\\frac{3}{8}$","text_en":"$\\frac{3}{8}$"},{"key":"C","text_hi":"$\\frac{3}{5}$","text_en":"$\\frac{3}{5}$"},{"key":"D","text_hi":"$\\frac{1}{8}$","text_en":"$\\frac{1}{8}$"}]$json$::jsonb, 'A',
    'कुल $8$ गेंदों में $5$ काली (लाल नहीं) हैं।', '$5$ out of $8$ balls are black (not red).',
    '$P(\text{not red}) = \frac{5}{8}$।', '$P(\text{not red}) = \frac{5}{8}$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000021-0015-4000-8000-000000000016', 'bseb-10-math', 'bseb-10-math-ch15', 'Exam Pool: ताश से लाल बादशाह', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2023',
    '52 पत्तों की ताश की गड्डी से एक पत्ता निकालने पर **लाल रंग का बादशाह** आने की प्रायिकता होगी:',
    'From a standard 52-card deck, the probability of drawing a **king of red colour** is:',
    $json$[{"key":"A","text_hi":"$\\frac{1}{13}$","text_en":"$\\frac{1}{13}$"},{"key":"B","text_hi":"$\\frac{1}{26}$","text_en":"$\\frac{1}{26}$"},{"key":"C","text_hi":"$\\frac{1}{52}$","text_en":"$\\frac{1}{52}$"},{"key":"D","text_hi":"$\\frac{1}{4}$","text_en":"$\\frac{1}{4}$"}]$json$::jsonb, 'B',
    'गड्डी में $2$ लाल बादशाह (पान व ईंट के) होते हैं।', 'There are $2$ red kings (Hearts & Diamonds) in $52$ cards.',
    '$P = \frac{2}{52} = \frac{1}{26}$।', '$P = \frac{2}{52} = \frac{1}{26}$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000021-0015-4000-8000-000000000017', 'bseb-10-math', 'bseb-10-math-ch15', 'Exam Pool: 1 से 90 डिस्क पूर्ण वर्ग', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2022',
    'एक पेटी में $1$ से $90$ तक अंकित $90$ डिस्क हैं। एक डिस्क निकालने पर उस पर **पूर्ण वर्ग संख्या** अंकित होने की प्रायिकता होगी:',
    'A box contains $90$ discs numbered $1$ to $90$. The probability of drawing a **perfect square number** is:',
    $json$[{"key":"A","text_hi":"$\\frac{1}{9}$","text_en":"$\\frac{1}{9}$"},{"key":"B","text_hi":"$\\frac{1}{5}$","text_en":"$\\frac{1}{5}$"},{"key":"C","text_hi":"$\\frac{1}{10}$","text_en":"$\\frac{1}{10}$"},{"key":"D","text_hi":"$\\frac{9}{10}$","text_en":"$\\frac{9}{10}$"}]$json$::jsonb, 'C',
    '$1^2$ से $9^2$ ($81$) तक कुल $9$ पूर्ण वर्ग संख्याएँ हैं।', 'There are $9$ perfect squares from $1^2$ to $9^2 = 81$.',
    '$P = \frac{9}{90} = \frac{1}{10}$।', '$P = \frac{9}{90} = \frac{1}{10}$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000021-0015-4000-8000-000000000018', 'bseb-10-math', 'bseb-10-math-ch15', 'Exam Pool: दो पासों में 5 एक बार भी नहीं', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2025',
    'एक पासे को दो बार फेंका जाता है। किसी भी बार $5$ **नहीं** आने की प्रायिकता क्या होगी?',
    'A die is thrown twice. What is the probability that $5$ will **not** come up either time?',
    $json$[{"key":"A","text_hi":"$\\frac{11}{36}$","text_en":"$\\frac{11}{36}$"},{"key":"B","text_hi":"$\\frac{5}{6}$","text_en":"$\\frac{5}{6}$"},{"key":"C","text_hi":"$\\frac{2}{3}$","text_en":"$\\frac{2}{3}$"},{"key":"D","text_hi":"$\\frac{25}{36}$","text_en":"$\\frac{25}{36}$"}]$json$::jsonb, 'D',
    'कुल $36$ में से $11$ परिणामों में $5$ आता है; शेष $36 - 11$ में नहीं आता।', '$11$ of $36$ outcomes contain at least one $5$, leaving $25$ without $5$.',
    '$P(\text{no } 5) = \frac{36 - 11}{36} = \frac{25}{36}$।', '$P(\text{no } 5) = \frac{25}{36}$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000021-0015-4000-8000-000000000019', 'bseb-10-math', 'bseb-10-math-ch15', 'लघु उत्तरीय (2 अंक): थैले से कंचे (Ex 15.1 Q9)', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2024',
    'एक डिब्बे में $5$ लाल कंचे, $8$ सफेद कंचे और $4$ हरे कंचे हैं। इस डिब्बे में से एक कंचा यादृच्छया निकाला जाता है। इसकी क्या प्रायिकता है कि निकाला गया कंचा (i) लाल है, (ii) हरा नहीं है?',
    'A box contains $5$ red marbles, $8$ white marbles, and $4$ green marbles. One marble is drawn at random. Find the probability that it is (i) red, (ii) not green.',
    NULL, NULL,
    'कुल कंचे $5 + 8 + 4 = 17$ गिनकर दोनों भागों के लिए $\frac{n(E)}{n(S)}$ लगाएँ।', 'Sum total marbles $5 + 8 + 4 = 17$ and apply $P = \frac{n(E)}{n(S)}$ to both parts.',
    NULL, NULL,
    '1. **कुल संभव परिणाम:** डिब्बे में कुल कंचों की संख्या $n(S) = 5 + 8 + 4 = 17$।
2. **दोनों घटनाओं की प्रायिकता:**
- (i) लाल कंचे $= 5 \implies P(\text{Red}) = \frac{5}{17}$।
- (ii) हरा नहीं (अर्थात् लाल या सफेद) $= 5 + 8 = 13 \implies P(\text{Not Green}) = 1 - \frac{4}{17} = \frac{13}{17}$।', '1. **Total outcomes:** $n(S) = 5 + 8 + 4 = 17$.
2. **Probabilities:** (i) $P(\text{Red}) = \frac{5}{17}$; (ii) $P(\text{Not Green}) = 1 - \frac{4}{17} = \frac{13}{17}$.',
    $json$[{"cue_hi":"कुल कंचे = 5 + 8 + 4 = 17","cue_en":"Total marbles = 17"},{"cue_hi":"P(लाल) = 5/17; P(हरा नहीं) = 13/17","cue_en":"P(red) = 5/17; P(not green) = 13/17"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"कुल कंचे n(S) = 17 निकालकर P(लाल) = 5/17 प्राप्त करना","criterion_en":"Finding n(S) = 17 and P(red) = 5/17"},{"step_no":2,"marks":1,"criterion_hi":"पूरक नियम या सीधी गिनती से P(हरा नहीं) = 13/17 निकालना","criterion_en":"Computing P(not green) = 13/17 cleanly"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000021-0015-4000-8000-000000000020', 'bseb-10-math', 'bseb-10-math-ch15', 'दीर्घ उत्तरीय (5 अंक): ताश के 52 पत्तों के 5 प्रश्न (Ex 15.1 Q14)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2025',
    '52 पत्तों की अच्छी प्रकार से फेंटी गई एक गड्डी में से एक पत्ता निकाला जाता है। निम्नलिखित को प्राप्त करने की प्रायिकता ज्ञात कीजिए: (i) लाल रंग का बादशाह, (ii) एक फेस कार्ड (तस्वीर वाला पत्ता), (iii) लाल रंग का तस्वीर वाला पत्ता, (iv) हुकुम का पत्ता, (v) इक्का नहीं होने की प्रायिकता।',
    'One card is drawn from a well-shuffled deck of 52 cards. Find the probability of getting: (i) a king of red colour, (ii) a face card, (iii) a red face card, (iv) a spade, (v) not an ace.',
    NULL, NULL,
    'कुल परिणाम $n(S) = 52$ लिखकर पाँचों भागों के अनुकूल पत्तों की संख्या लिखें और सरलतम भिन्न निकालें।', 'State $n(S) = 52$, count favourable cards for all 5 parts, and reduce every fraction to lowest terms.',
    NULL, NULL,
    'दिया है: ताश की गड्डी में कुल पत्तों की संख्या $n(S) = 52$। सूत्र: $P(E) = \frac{n(E)}{n(S)}$।

1. **(i) लाल रंग का बादशाह:** गड्डी में $2$ लाल बादशाह (पान व ईंट का बादशाह) होते हैं:
$$P(E_1) = \frac{2}{52} = \frac{1}{26}$$
2. **(ii) एक फेस कार्ड (तस्वीर वाला पत्ता):** प्रत्येक सूट में $3$ (गुलाम, बेगम, बादशाह) $\implies$ कुल $4 \times 3 = 12$ फेस कार्ड:
$$P(E_2) = \frac{12}{52} = \frac{3}{13}$$
3. **(iii) लाल रंग का तस्वीर वाला पत्ता:** केवल पान ($3$) और ईंट ($3$) $\implies$ कुल $6$ पत्ते:
$$P(E_3) = \frac{6}{52} = \frac{3}{26}$$
4. **(iv) हुकुम का पत्ता तथा (v) इक्का नहीं:**
- हुकुम (Spade) के कुल $13$ पत्ते होते हैं:
$$P(E_4) = \frac{13}{52} = \frac{1}{4}$$
- गड्डी में कुल $4$ इक्के होते हैं, अतः इक्का नहीं होने के अनुकूल पत्ते $= 52 - 4 = 48$:
$$P(E_5) = \frac{48}{52} = \frac{12}{13}$$', 'Total outcomes $n(S) = 52$, using $P(E) = \frac{n(E)}{n(S)}$:
1. **(i) King of red colour:** $2$ red kings $\implies P = \frac{2}{52} = \frac{1}{26}$.
2. **(ii) Face card:** $12$ face cards ($4J, 4Q, 4K$) $\implies P = \frac{12}{52} = \frac{3}{13}$.
3. **(iii) Red face card:** $6$ cards ($3$ Hearts $+ 3$ Diamonds) $\implies P = \frac{6}{52} = \frac{3}{26}$.
4. **(iv) Spade:** $13$ spades $\implies P = \frac{13}{52} = \frac{1}{4}$.
5. **(v) Not an Ace:** $52 - 4 = 48$ cards $\implies P = \frac{48}{52} = \frac{12}{13}$.',
    $json$[{"cue_hi":"लाल बादशाह = 2/52 = 1/26","cue_en":"Red King = 2/52 = 1/26"},{"cue_hi":"कुल फेस कार्ड = 12/52 = 3/13; लाल फेस = 6/52 = 3/26","cue_en":"Face = 3/13; Red face = 3/26"},{"cue_hi":"हुकुम = 13/52 = 1/4","cue_en":"Spade = 13/52 = 1/4"},{"cue_hi":"इक्का नहीं = 48/52 = 12/13","cue_en":"Not Ace = 48/52 = 12/13"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"कुल परिणाम n(S) = 52 व लाल बादशाह P = 1/26 निकालना","criterion_en":"Stating n(S) = 52 and computing P(red king) = 1/26"},{"step_no":2,"marks":1,"criterion_hi":"12 फेस कार्ड गिनकर P = 3/13 प्राप्त करना","criterion_en":"Counting 12 face cards to get P = 3/13"},{"step_no":3,"marks":1,"criterion_hi":"6 लाल फेस कार्ड गिनकर P = 3/26 प्राप्त करना","criterion_en":"Counting 6 red face cards to get P = 3/26"},{"step_no":4,"marks":2,"criterion_hi":"हुकुम (1/4) तथा इक्का नहीं (12/13) दोनों के सरलतम भिन्न निकालना","criterion_en":"Computing reduced fractions for spade (1/4) and not-ace (12/13)"}]$json$::jsonb,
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
