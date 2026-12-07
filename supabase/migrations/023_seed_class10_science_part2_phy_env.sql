-- =============================================================================
-- Students of Bihar (9-12) — BSEB Class 10 Science — Part 2: Physics, Energy & Environment
-- Subject ID: bseb-10-sci (BSEB Code 112)
-- Covers: Ch 10 (Light — UPGRADE preserving 003 UUIDs), Ch 11 (Human Eye),
--         Ch 12 (Electricity), Ch 13 (Magnetic Effects), Ch 14 (Sources of Energy),
--         Ch 15 (Our Environment), Ch 16 (NEW — Sustainable Management of Natural Resources)
-- Total: 7 Chapters (6 Visual Sections each = 42 sections), 7 Teacher Lesson Plans,
--        140 Questions (112 PRACTICE + 28 EXAM_ONLY; 84 MCQs = 21A/21B/21C/21D)
-- Deterministic UUID Namespace: 10000000-0010-* (11 preserved) + 10000023-0010..0016-* (129 new)
-- 100% Idempotent (ON CONFLICT DO UPDATE) · Verified against QUALITY_CHECKLIST.md
-- =============================================================================

-- -----------------------------------------------------------------------------
-- 1. CHAPTERS CATALOG UPSERT (Upgrades Ch 10–15 + Adds NEW Ch 16)
-- -----------------------------------------------------------------------------

INSERT INTO public.chapters (
  id, subject_id, chapter_no, title_en, title_hi, summary_en, summary_hi, bseb_weightage_marks, estimated_mins, is_published
) VALUES
  ('bseb-10-sci-ch10', 'bseb-10-sci', 10, 'Light — Reflection and Refraction', 'प्रकाश — परावर्तन तथा अपवर्तन', 'Laws of reflection, spherical mirrors (concave & convex), all 6 ray diagrams, Cartesian sign convention, mirror formula, refraction, Snell law, refractive index, lens formula, magnification, and power of a lens in dioptres.', 'परावर्तन के नियम, गोलीय दर्पण (अवतल व उत्तल), सभी 6 किरण आरेख, नई कार्तीय चिह्न परिपाटी, दर्पण सूत्र, अपवर्तन, स्नेल का नियम, अपवर्तनांक, लेंस सूत्र, आवर्धन तथा डायोप्टर में लेंस की क्षमता।', 12, 25, true),
  ('bseb-10-sci-ch11', 'bseb-10-sci', 11, 'The Human Eye and the Colourful World', 'मानव नेत्र तथा रंगबिरंगा संसार', 'Structure of the human eye, power of accommodation, near/far points (25 cm to infinity), myopia, hypermetropia, presbyopia & corrective lenses, refraction and dispersion through a glass prism, rainbow formation, atmospheric refraction (twinkling of stars), and Tyndall scattering (blue sky, red sunset).', 'मानव नेत्र की संरचना, समंजन क्षमता, निकट व दूर बिंदु (25 cm से अनंत), निकट-दृष्टि/दीर्घ-दृष्टि/जरा-दूरदृष्टिता व लेंस निवारण, प्रिज्म द्वारा वर्ण विक्षेपण, इंद्रधनुष, वायुमंडलीय अपवर्तन (तारों का टिमटिमाना) तथा टिंडल प्रभाव व आकाश का नीला रंग।', 7, 18, true),
  ('bseb-10-sci-ch12', 'bseb-10-sci', 12, 'Electricity', 'विद्युत', 'Electric charge and current (I = Q/t), potential difference (V = W/Q), Ohm law (V = IR), resistance & resistivity (R = rho l / A), resistors in series and parallel, Joule law of heating (H = I^2 R t), electric power (P = VI), and commercial unit of energy (1 kWh = 3.6 x 10^6 J).', 'विद्युत आवेश व धारा (I = Q/t), विभवांतर (V = W/Q), ओम का नियम (V = IR), प्रतिरोध व प्रतिरोधकता, श्रेणी व पार्श्वक्रम संयोजन, जूल का तापन नियम (H = I^2 Rt), विद्युत शक्ति (P = VI) तथा व्यावसायिक मात्रक किलोवाट-घंटा (kWh)।', 10, 22, true),
  ('bseb-10-sci-ch13', 'bseb-10-sci', 13, 'Magnetic Effects of Electric Current', 'विद्युत धारा के चुंबकीय प्रभाव', 'Magnetic field and field lines, Oersted discovery, Maxwell right-hand thumb rule, solenoid and electromagnet, force on current-carrying conductor, Fleming left-hand rule & electric motor, electromagnetic induction, Fleming right-hand rule & AC/DC generator (dynamo), and domestic electric circuits (live, neutral, earth, fuse, overloading, short-circuit).', 'चुंबकीय क्षेत्र व क्षेत्र रेखाएँ, ऑर्स्टेड प्रयोग, दक्षिण-हस्त अंगुष्ठ नियम, परिनालिका व विद्युत चुंबक, फ्लेमिंग का वाम-हस्त व दक्षिण-हस्त नियम, विद्युत मोटर, विद्युत चुंबकीय प्रेरण, विद्युत जनित्र (डायनेमो — AC/DC) तथा घरेलू विद्युत परिपथ (विद्युन्मय/उदासीन/भू-संपर्क तार, फ्यूज़, अतिभारण व लघुपथन)।', 7, 18, true),
  ('bseb-10-sci-ch14', 'bseb-10-sci', 14, 'Sources of Energy', 'ऊर्जा के स्रोत', 'Characteristics of a good source of energy, conventional sources (fossil fuels, thermal & hydropower plants, biomass & biogas/gobar gas plant, wind energy), non-conventional sources (solar cooker, silicon solar cell, ocean tidal/wave/OTEC, geothermal energy, nuclear fission & fusion), and environmental consequences.', 'उत्तम ऊर्जा स्रोत के गुण, पारंपरिक स्रोत (जीवाश्म ईंधन, तापीय व जलविद्युत संयंत्र, जैव-मात्रा व बायोगैस/गोबर गैस संयंत्र, पवन ऊर्जा), गैर-पारंपरिक स्रोत (सौर कुकर, सिलिकॉन सौर सेल, महासागरीय ज्वारीय/तरंग/OTEC, भूतापीय ऊर्जा, नाभिकीय विखंडन व संलयन) तथा पर्यावरणीय प्रभाव।', 4, 14, true),
  ('bseb-10-sci-ch15', 'bseb-10-sci', 15, 'Our Environment', 'हमारा पर्यावरण', 'Ecosystem and its biotic/abiotic components (producers, consumers, decomposers), food chains and food webs, trophic levels, Lindeman 10% energy transfer law, unidirectional energy flow, biological magnification, ozone layer (O3) formation and CFC depletion (UNEP 1987), and biodegradable vs non-biodegradable waste management.', 'पारितंत्र व इसके जैव-अजैव घटक (उत्पादक, उपभोक्ता, अपमार्जक), आहार श्रृंखला व आहार जाल, पोषी स्तर, लिंडमान का 10% ऊर्जा नियम, ऊर्जा का एकदिशीय प्रवाह, जैव आवर्धन, ओजोन परत (O3) निर्माण व CFC अपक्षय (UNEP 1987) तथा जैव निम्नीकरणीय व अजैव निम्नीकरणीय कचरा प्रबंधन।', 4, 12, true),
  ('bseb-10-sci-ch16', 'bseb-10-sci', 16, 'Sustainable Management of Natural Resources', 'प्राकृतिक संसाधनों का संपोषित प्रबंधन', 'The 5R principle (Refuse, Reduce, Reuse, Repurpose, Recycle), Ganga Action Plan (1985) and Coliform bacteria pollution indicator, forests & wildlife stakeholders, Chipko Movement (1970s Reni, Garhwal), Amrita Devi Bishnoi (1731 Khejri trees), Arabari Sal forest (A.K. Banerjee), large dams vs traditional water harvesting (Bihar Ahar-Pyne, Rajasthan Khadin, Himachal Kulh), and coal & petroleum conservation.', 'पर्यावरण संरक्षण का 5R सिद्धांत, गंगा कार्य योजना (1985) व कोलिफॉर्म जीवाणु सूचक, वन व वन्यजीव दावेदार, चिपको आंदोलन (रेणी, गढ़वाल), अमृता देवी बिश्नोई (1731 खेजरी वृक्ष), अराबाड़ी साल वन (ए.के. बनर्जी), बड़े बाँध बनाम पारंपरिक जल संचयन (बिहार में आहर-पइन, राजस्थान में खादिन, हिमाचल में कुल्ह) तथा कोयला-पेट्रोलियम संरक्षण।', 4, 14, true)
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
-- CHAPTER 10: BSEB-10-SCI-CH10 — Light — Reflection and Refraction
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-sci-ch10',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: प्रकाश — परावर्तन तथा अपवर्तन",
  "title_en": "30-Second Mindmap: Light — Reflection and Refraction",
  "read_time_seconds": 30,
  "central_node": {
    "id": "sci10-root",
    "label_hi": "प्रकाश (Light)",
    "label_en": "Light",
    "subtitle_hi": "सरल रेखा में गमन · निर्वात में चाल c = 3 × 10⁸ m/s · BSEB 12 अंक",
    "subtitle_en": "Rectilinear propagation · Vacuum speed c = 3 × 10⁸ m/s · BSEB 12 Marks"
  },
  "branches": [
    {
      "id": "sci10-b1",
      "label_hi": "1. परावर्तन व गोलीय दर्पण",
      "label_en": "1. Reflection & Spherical Mirrors",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "sci10-b1a",
          "label_hi": "परावर्तन के नियम: ∠i = ∠r तथा एक ही तल",
          "label_en": "Laws of reflection: ∠i = ∠r and coplanarity",
          "detail_hi": "समतल, अवतल और उत्तल तीनों दर्पणों पर समान रूप से लागू।",
          "detail_en": "Valid identically for plane, concave, and convex mirrors."
        },
        {
          "id": "sci10-b1b",
          "label_hi": "अवतल दर्पण (अभिसारी) बनाम उत्तल दर्पण (अपसारी)",
          "label_en": "Concave (Converging) vs Convex (Diverging) Mirror",
          "detail_hi": "अवतल: हेडलाइट, दंत चिकित्सक, सौर भट्टी; उत्तल: वाहन का साइड मिरर।",
          "detail_en": "Concave: headlight, dentist, solar furnace; Convex: vehicle rear-view mirror."
        }
      ]
    },
    {
      "id": "sci10-b2",
      "label_hi": "2. दर्पण सूत्र, चिह्न व आवर्धन",
      "label_en": "2. Mirror Formula, Signs & Magnification",
      "color": "#059669",
      "formula_latex": "\\frac{1}{v} + \\frac{1}{u} = \\frac{1}{f},\\quad m = -\\frac{v}{u}",
      "children": [
        {
          "id": "sci10-b2a",
          "label_hi": "फोकस दूरी संबंध: f = R / 2 (R = 2f)",
          "label_en": "Focal length relation: f = R / 2 (R = 2f)"
        },
        {
          "id": "sci10-b2b",
          "label_hi": "चिह्न परिपाटी: u सदैव (−); अवतल f (−), उत्तल f (+)",
          "label_en": "Sign rule: u always (−); concave f (−), convex f (+)"
        }
      ]
    },
    {
      "id": "sci10-b3",
      "label_hi": "3. अपवर्तन व स्नेल का नियम",
      "label_en": "3. Refraction & Snell Law",
      "color": "#D97706",
      "formula_latex": "\\frac{\\sin i}{\\sin r} = n_{21} = \\frac{v_1}{v_2},\\quad n = \\frac{c}{v}",
      "children": [
        {
          "id": "sci10-b3a",
          "label_hi": "विरल से सघन: अभिलंब की ओर मुड़ाव; सघन से विरल: दूर हटना",
          "label_en": "Rarer to denser: bends toward normal; denser to rarer: bends away"
        },
        {
          "id": "sci10-b3b",
          "label_hi": "हीरे का अपवर्तनांक सर्वाधिक (n = 2.42); काँच n = 1.50; जल n = 1.33",
          "label_en": "Highest refractive index: Diamond (2.42); Glass 1.50; Water 1.33"
        }
      ]
    },
    {
      "id": "sci10-b4",
      "label_hi": "4. लेंस सूत्र व लेंस की क्षमता",
      "label_en": "4. Lens Formula & Power (Dioptre)",
      "color": "#7C3AED",
      "formula_latex": "\\frac{1}{v} - \\frac{1}{u} = \\frac{1}{f},\\quad P = \\frac{1}{f(\\text{m})} = \\frac{100}{f(\\text{cm})}",
      "children": [
        {
          "id": "sci10-b4a",
          "label_hi": "उत्तल लेंस (+f, +P अभिसारी) बनाम अवतल लेंस (−f, −P अपसारी)",
          "label_en": "Convex lens (+f, +P converging) vs Concave lens (−f, −P diverging)"
        },
        {
          "id": "sci10-b4b",
          "label_hi": "लेंस की क्षमता का SI मात्रक = डायोप्टर (D = m⁻¹)",
          "label_en": "SI unit of lens power = Dioptre (D = m⁻¹)"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "sci10-sec1",
    "order": 1,
    "heading_hi": "1. प्रकाश का परावर्तन और गोलीय दर्पण (स्टील चम्मच से समझें)",
    "heading_en": "1. Reflection of Light & Spherical Mirrors (Steel Spoon Analogy)",
    "analogy_hi": "अपनी रसोई का एक चमकता नया स्टील का चम्मच उठाइए। चम्मच का अंदर की ओर धँसा हुआ चमकदार भाग **अवतल दर्पण (Concave Mirror)** है — पास लाने पर आपका चेहरा बड़ा और सीधा दिखता है, दूर ले जाने पर उल्टा! चम्मच का बाहर की ओर उभरा पिछला भाग **उत्तल दर्पण (Convex Mirror)** है — इसमें चेहरा छोटा पर पीछे का पूरा आँगन एक साथ दिखता है।",
    "analogy_en": "Pick up a new shiny steel spoon from your kitchen. Its inward-hollow shiny side acts as a **Concave Mirror** — close up your face looks magnified and erect, farther away it flips upside down! The outward-bulging back acts as a **Convex Mirror** — your face looks smaller, yet the entire courtyard behind you fits in view.",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "अवतल दर्पण द्वारा प्रतिबिंब निर्माण (वस्तु C के परे)",
      "title_en": "Image Formation by a Concave Mirror (Object beyond C)",
      "caption_hi": "किरण 1 मुख्य अक्ष के समांतर चलकर फोकस (F) से लौटती है। किरण 2 वक्रता केंद्र (C) से जाकर उसी पथ पर वापस आती है। कटान बिंदु पर वास्तविक, उल्टा और छोटा प्रतिबिंब A'B' बनता है।",
      "caption_en": "Ray 1 travels parallel to the principal axis and reflects through Focus (F). Ray 2 passes through Centre of Curvature (C) and retraces its path. They intersect between F and C forming a real, inverted, diminished image.",
      "viewBox": "0 0 640 280",
      "elements": [
        {
          "kind": "line",
          "x1": 30,
          "y1": 160,
          "x2": 590,
          "y2": 160,
          "stroke": "#64748B",
          "strokeWidth": 1.5,
          "dashed": true
        },
        {
          "kind": "path",
          "d": "M 510 50 Q 560 160 510 270",
          "fill": "none",
          "stroke": "#1E3A8A",
          "strokeWidth": 4
        },
        {
          "kind": "line",
          "x1": 524,
          "y1": 65,
          "x2": 536,
          "y2": 58,
          "stroke": "#94A3B8",
          "strokeWidth": 1.5
        },
        {
          "kind": "line",
          "x1": 536,
          "y1": 115,
          "x2": 548,
          "y2": 108,
          "stroke": "#94A3B8",
          "strokeWidth": 1.5
        },
        {
          "kind": "line",
          "x1": 540,
          "y1": 160,
          "x2": 554,
          "y2": 154,
          "stroke": "#94A3B8",
          "strokeWidth": 1.5
        },
        {
          "kind": "line",
          "x1": 536,
          "y1": 205,
          "x2": 548,
          "y2": 200,
          "stroke": "#94A3B8",
          "strokeWidth": 1.5
        },
        {
          "kind": "line",
          "x1": 524,
          "y1": 250,
          "x2": 536,
          "y2": 244,
          "stroke": "#94A3B8",
          "strokeWidth": 1.5
        },
        {
          "kind": "circle",
          "cx": 535,
          "cy": 160,
          "r": 4,
          "fill": "#1E3A8A"
        },
        {
          "kind": "circle",
          "cx": 415,
          "cy": 160,
          "r": 4,
          "fill": "#D97706"
        },
        {
          "kind": "circle",
          "cx": 295,
          "cy": 160,
          "r": 4,
          "fill": "#059669"
        },
        {
          "kind": "arrow",
          "x1": 160,
          "y1": 160,
          "x2": 160,
          "y2": 80,
          "stroke": "#0F172A",
          "strokeWidth": 3
        },
        {
          "kind": "arrow",
          "x1": 160,
          "y1": 80,
          "x2": 522,
          "y2": 80,
          "stroke": "#2563EB",
          "strokeWidth": 2.2
        },
        {
          "kind": "arrow",
          "x1": 522,
          "y1": 80,
          "x2": 325,
          "y2": 227,
          "stroke": "#2563EB",
          "strokeWidth": 2.2
        },
        {
          "kind": "arrow",
          "x1": 160,
          "y1": 80,
          "x2": 518,
          "y2": 248,
          "stroke": "#059669",
          "strokeWidth": 2
        },
        {
          "kind": "arrow",
          "x1": 368,
          "y1": 160,
          "x2": 368,
          "y2": 195,
          "stroke": "#DC2626",
          "strokeWidth": 3
        },
        {
          "kind": "label",
          "x": 160,
          "y": 66,
          "text_hi": "वस्तु (AB)",
          "text_en": "Object (AB)",
          "fill": "#0F172A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 295,
          "y": 144,
          "text_hi": "C (वक्रता केंद्र)",
          "text_en": "C (Centre)",
          "fill": "#059669",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 415,
          "y": 144,
          "text_hi": "F (फोकस)",
          "text_en": "F (Focus)",
          "fill": "#D97706",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 552,
          "y": 178,
          "text_hi": "P (ध्रुव)",
          "text_en": "P (Pole)",
          "fill": "#1E3A8A",
          "fontSize": 12,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "label",
          "x": 368,
          "y": 218,
          "text_hi": "प्रतिबिंब (A'B')",
          "text_en": "Image (A'B')",
          "fill": "#DC2626",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 515,
          "y": 34,
          "text_hi": "अवतल दर्पण",
          "text_en": "Concave Mirror",
          "fill": "#1E3A8A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        }
      ]
    },
    "concept_md_hi": "### प्रकाश के परावर्तन के दो नियम\n1. आपतन कोण ($\\angle i$) सदैव परावर्तन कोण ($\\angle r$) के बराबर होता है: $\\angle i = \\angle r$।\n2. आपतित किरण, दर्पण के आपतन बिंदु पर अभिलंब तथा परावर्तित किरण — तीनों एक ही तल में होते हैं।\n\n### गोलीय दर्पण के 4 प्रमुख पद\n- **ध्रुव (Pole, $P$):** दर्पण के परावर्तक पृष्ठ का मध्य-बिंदु।\n- **वक्रता केंद्र (Centre of Curvature, $C$):** दर्पण जिस खोखले गोले का भाग है, उसका केंद्र।\n- **मुख्य फोकस (Principal Focus, $F$):** मुख्य अक्ष के समांतर किरणें परावर्तन के बाद जिस बिंदु पर मिलती हैं (अवतल) या मिलती हुई प्रतीत होती हैं (उत्तल)।\n- **फोकस दूरी ($f$) व वक्रता त्रिज्या ($R$) का संबंध:**\n$$f = \\frac{R}{2}, \\quad R = 2f$$\n\n**समतल दर्पण के गुण:** प्रतिबिंब सदैव आभासी, सीधा, वस्तु के समान आकार ($m = +1$), दर्पण के पीछे समान दूरी पर तथा पार्श्व-परिवर्तित (Laterally Inverted) होता है।",
    "concept_md_en": "### Two Laws of Reflection of Light\n1. The angle of incidence ($\\angle i$) is always equal to the angle of reflection ($\\angle r$): $\\angle i = \\angle r$.\n2. The incident ray, the normal at the point of incidence, and the reflected ray all lie in the same plane.\n\n### 4 Key Terms of a Spherical Mirror\n- **Pole ($P$):** The geometric midpoint of the reflecting surface.\n- **Centre of Curvature ($C$):** The centre of the hollow glass sphere of which the mirror is a part.\n- **Principal Focus ($F$):** The point on the principal axis where parallel rays actually converge (concave) or appear to diverge from (convex).\n- **Relation between Focal Length ($f$) and Radius of Curvature ($R$):**\n$$f = \\frac{R}{2}, \\quad R = 2f$$\n\n**Plane Mirror Image Properties:** Always virtual, erect, same size ($m = +1$), equidistant behind the mirror, and laterally inverted.",
    "exam_tip_hi": "BSEB शॉर्टकट: यदि प्रश्न में वक्रता त्रिज्या $R = 32\\text{ cm}$ दी हो, तो तुरंत 2 से भाग दें: $f = 32/2 = 16\\text{ cm}$। अवतल के लिए $-16\\text{ cm}$ और उत्तल के लिए $+16\\text{ cm}$ लिखें।",
    "exam_tip_en": "BSEB Shortcut: When radius of curvature $R = 32\\text{ cm}$ is given, divide by 2 instantly to get $f = 16\\text{ cm}$ (put $-16\\text{ cm}$ for concave, $+16\\text{ cm}$ for convex).",
    "glossary_terms": [
      {
        "term_hi": "वास्तविक प्रतिबिंब",
        "term_en": "Real Image",
        "pronunciation_hi": "रीयल इमेज",
        "definition_hi": "प्रकाश किरणों के वास्तविक कटान से बना प्रतिबिंब जिसे पर्दे पर प्राप्त किया जा सकता है; यह सदैव उल्टा होता है।",
        "definition_en": "Image formed by actual intersection of rays that can be caught on a screen; always inverted."
      },
      {
        "term_hi": "आभासी प्रतिबिंब",
        "term_en": "Virtual Image",
        "pronunciation_hi": "वर्चुअल इमेज",
        "definition_hi": "किरणों के पीछे बढ़ाने पर आभासित प्रतिबिंब जिसे पर्दे पर प्राप्त नहीं किया जा सकता; यह सदैव सीधा होता है।",
        "definition_en": "Image formed where rays appear to diverge from; cannot be caught on a screen and is always erect."
      },
      {
        "term_hi": "द्वारक",
        "term_en": "Aperture",
        "pronunciation_hi": "अपर्चर",
        "definition_hi": "गोलीय दर्पण के परावर्तक पृष्ठ की वृत्ताकार सीमा रेखा का व्यास।",
        "definition_en": "The diameter of the circular reflecting boundary of a spherical mirror."
      }
    ],
    "quick_check": {
      "q_hi": "एक उत्तल दर्पण की वक्रता त्रिज्या $32\\text{ cm}$ है। इसकी फोकस दूरी चिह्न सहित बताएँ।",
      "q_en": "The radius of curvature of a convex mirror is $32\\text{ cm}$. State its focal length with sign.",
      "answer_hi": "उत्तल दर्पण की फोकस दूरी धनात्मक होती है: $f = +R/2 = +32/2 = +16\\text{ cm}$।",
      "answer_en": "Convex mirror has positive focal length: $f = +R/2 = +32/2 = +16\\text{ cm}$."
    }
  },
  {
    "id": "sci10-sec2",
    "order": 2,
    "heading_hi": "2. अवतल दर्पण की सभी 6 स्थितियाँ, चिह्न परिपाटी व दर्पण सूत्र",
    "heading_en": "2. All 6 Concave Mirror Cases, Sign Convention & Mirror Formula",
    "analogy_hi": "इसे मेले के झूले (See-Saw) की तरह समझें: जैसे-जैसे वस्तु दूर (अनंत) से दर्पण की ओर आती है, प्रतिबिंब $F$ से बाहर की ओर भागता है और **बड़ा होता जाता है**। केवल आख़िरी स्थिति ($P$ और $F$ के बीच) में प्रतिबिंब दर्पण के पीछे सीधा और बड़ा बनता है — यही कारण है कि हजामती (दाढ़ी बनाने वाले) और दंत चिकित्सक अवतल दर्पण उपयोग करते हैं।",
    "analogy_en": "Visualise a playground see-saw: as the object walks closer from infinity toward the concave mirror, the image moves outward from $F$ and **grows bigger**. Only in the final zone (between $P$ and $F$) does it turn erect, virtual, and magnified — which is why dentists and shaving mirrors rely on concave mirrors.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "अवतल दर्पण द्वारा प्रतिबिंब की सभी 6 स्थितियाँ (BSEB मास्टर तालिका)",
      "title_en": "All 6 Cases of Image Formation by a Concave Mirror (BSEB Master Table)",
      "caption_hi": "स्थिति 1-5 वास्तविक व उल्टा प्रतिबिंब देती हैं; केवल स्थिति 6 आभासी व सीधा प्रतिबिंब देती है।",
      "caption_en": "Cases 1-5 yield real and inverted images; only Case 6 gives a virtual and erect image.",
      "headers_hi": [
        "वस्तु की स्थिति",
        "प्रतिबिंब की स्थिति",
        "आकार",
        "प्रकृति"
      ],
      "headers_en": [
        "Object Position",
        "Image Position",
        "Size",
        "Nature"
      ],
      "rows": [
        {
          "cells_hi": [
            "1. अनंत पर",
            "फोकस F पर",
            "अत्यधिक छोटा (बिंदुवत)",
            "वास्तविक एवं उल्टा"
          ],
          "cells_en": [
            "1. At infinity",
            "At focus F",
            "Highly diminished (point-sized)",
            "Real and inverted"
          ]
        },
        {
          "cells_hi": [
            "2. C से परे",
            "F और C के बीच",
            "वस्तु से छोटा",
            "वास्तविक एवं उल्टा"
          ],
          "cells_en": [
            "2. Beyond C",
            "Between F and C",
            "Diminished",
            "Real and inverted"
          ]
        },
        {
          "cells_hi": [
            "3. C पर",
            "C पर ही",
            "वस्तु के समान आकार",
            "वास्तविक एवं उल्टा"
          ],
          "cells_en": [
            "3. At C",
            "At C",
            "Same size as object",
            "Real and inverted"
          ]
        },
        {
          "cells_hi": [
            "4. C और F के बीच",
            "C से परे",
            "वस्तु से बड़ा (आवर्धित)",
            "वास्तविक एवं उल्टा"
          ],
          "cells_en": [
            "4. Between C and F",
            "Beyond C",
            "Enlarged",
            "Real and inverted"
          ]
        },
        {
          "cells_hi": [
            "5. फोकस F पर",
            "अनंत पर",
            "अत्यधिक बड़ा",
            "वास्तविक एवं उल्टा"
          ],
          "cells_en": [
            "5. At focus F",
            "At infinity",
            "Highly enlarged",
            "Real and inverted"
          ]
        },
        {
          "cells_hi": [
            "6. P और F के बीच (विशेष)",
            "दर्पण के पीछे",
            "आवर्धित (बड़ा)",
            "आभासी एवं सीधा"
          ],
          "cells_en": [
            "6. Between P and F (Special)",
            "Behind the mirror",
            "Magnified",
            "Virtual and erect"
          ]
        }
      ]
    },
    "concept_md_hi": "### नई कार्तीय चिह्न परिपाटी (New Cartesian Sign Convention)\nध्रुव $P$ को मूलबिंदु $(0,0)$ मानकर वस्तु को सदैव **बाईं ओर** रखें:\n- वस्तु की दूरी $u$: **सदैव ऋणात्मक ($-$)**।\n- अवतल दर्पण की फोकस दूरी $f$: **ऋणात्मक ($-$)**; उत्तल दर्पण की $f$: **धनात्मक ($+$)**।\n- वास्तविक प्रतिबिंब के लिए $v$ **ऋणात्मक**; आभासी प्रतिबिंब के लिए $v$ **धनात्मक**।\n\n### दर्पण सूत्र व आवर्धन\n$$\\frac{1}{v} + \\frac{1}{u} = \\frac{1}{f}, \\qquad m = \\frac{h'}{h} = -\\frac{v}{u}$$\n- यदि $m$ ऋणात्मक ($-$) है $\\Rightarrow$ प्रतिबिंब **वास्तविक व उल्टा** है।\n- यदि $m$ धनात्मक ($+$) है $\\Rightarrow$ प्रतिबिंब **आभासी व सीधा** है।\n\n### हल उदाहरण (BSEB मानक)\nएक उत्तल दर्पण की वक्रता त्रिज्या $R = +3.0\\text{ m}$ है। यदि कोई बस $u = -5.0\\text{ m}$ दूरी पर है, तो $f = +1.5\\text{ m}$।\n$$\\frac{1}{v} = \\frac{1}{1.5} - \\frac{1}{-5.0} = \\frac{2}{3} + \\frac{1}{5} = \\frac{13}{15} \\implies v = +1.15\\text{ m}$$\nआवर्धन $m = -\\frac{1.15}{-5.0} = +0.23$ (आभासी, सीधा तथा छोटा प्रतिबिंब)।",
    "concept_md_en": "### New Cartesian Sign Convention\nPlace pole $P$ at origin $(0,0)$ and always place the object on the **left**:\n- Object distance $u$: **Always negative ($-$)**.\n- Concave mirror focal length $f$: **Negative ($-$)**; Convex mirror $f$: **Positive ($+$)**.\n- Real image distance $v$: **Negative**; Virtual image distance $v$: **Positive**.\n\n### Mirror Formula & Magnification\n$$\\frac{1}{v} + \\frac{1}{u} = \\frac{1}{f}, \\qquad m = \\frac{h'}{h} = -\\frac{v}{u}$$\n- Negative $m$ $\\Rightarrow$ **Real and inverted** image.\n- Positive $m$ $\\Rightarrow$ **Virtual and erect** image.\n\n### Worked Example (BSEB Standard)\nA convex rear-view mirror has $R = +3.0\\text{ m}$ ($f = +1.5\\text{ m}$). A bus is at $u = -5.0\\text{ m}$:\n$$\\frac{1}{v} = \\frac{1}{1.5} - \\frac{1}{-5.0} = \\frac{2}{3} + \\frac{1}{5} = \\frac{13}{15} \\implies v = +1.15\\text{ m}$$\nMagnification $m = -\\frac{1.15}{-5.0} = +0.23$ (virtual, erect, and diminished image behind the mirror).",
    "exam_tip_hi": "बिहार बोर्ड का फेवरेट 2-अंकीय प्रश्न: \"मोटरगाड़ी के साइड मिरर में उत्तल दर्पण क्यों?\" उत्तर में दोनों बिंदु लिखें — (1) हमेशा सीधा व छोटा प्रतिबिंब, (2) अत्यंत विस्तृत दृष्टि-क्षेत्र (Wide Field of View)।",
    "exam_tip_en": "High-frequency 2M BSEB question: \"Why convex mirror as rear-view mirror?\" Always write both reasons: (1) Always erect & diminished image, (2) Much wider field of view.",
    "glossary_terms": [
      {
        "term_hi": "आवर्धन",
        "term_en": "Magnification",
        "pronunciation_hi": "मैग्निफिकेशन",
        "definition_hi": "प्रतिबिंब की ऊँचाई और वस्तु की ऊँचाई का मात्रकहीन अनुपात ($m = h'/h$)।",
        "definition_en": "Dimensionless ratio of height of image to height of object ($m = h'/h$)."
      },
      {
        "term_hi": "दृष्टि-क्षेत्र",
        "term_en": "Field of View",
        "pronunciation_hi": "फील्ड ऑफ व्यू",
        "definition_hi": "किसी दर्पण में एक साथ दिखाई देने वाला पीछे का संपूर्ण क्षेत्र; उत्तल दर्पण में यह सर्वाधिक होता है।",
        "definition_en": "Total area behind the observer visible in a mirror at once; widest for convex mirrors."
      }
    ],
    "quick_check": {
      "q_hi": "यदि किसी दर्पण का आवर्धन $m = -1$ है, तो प्रतिबिंब कैसा है और दर्पण कौन-सा है?",
      "q_en": "If magnification of a mirror is $m = -1$, what is the image nature and mirror type?",
      "answer_hi": "ऋणात्मक चिह्न से वास्तविक व उल्टा, मान 1 से समान आकार — यह अवतल दर्पण है जब वस्तु $C$ पर हो।",
      "answer_en": "Minus sign means real & inverted, magnitude 1 means same size — Concave mirror with object at $C$."
    }
  },
  {
    "id": "sci10-sec3",
    "order": 3,
    "heading_hi": "3. प्रकाश का अपवर्तन, स्नेल का नियम और काँच की सिल्ली",
    "heading_en": "3. Refraction of Light, Snell Law & Rectangular Glass Slab",
    "analogy_hi": "गंगा किनारे साफ पानी की बाल्टी में सिक्का डालने पर वह ऊपर उठा हुआ दिखता है और पानी के गिलास में पेंसिल टूटी हुई प्रतीत होती है। जैसे साइकिल पक्की सड़क (विरल माध्यम) से अचानक रेत या कीचड़ (सघन माध्यम) में जाती है तो चाल घटने से पहिया मुड़ जाता है, वैसे ही प्रकाश की चाल बदलने पर किरण मुड़ती है — यही **अपवर्तन** है!",
    "analogy_en": "A coin dropped in a clean bucket of water looks raised, and a pencil dipped in a glass of water appears bent. Just like a bicycle slows down and steers when entering mud (denser) from a paved road (rarer), light bends because its speed changes across transparent media — that is **Refraction**!",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "आयताकार काँच की सिल्ली से प्रकाश का अपवर्तन",
      "title_en": "Refraction of Light Through a Rectangular Glass Slab",
      "caption_hi": "हवा (विरल) से काँच (सघन) में किरण अभिलंब की ओर मुड़ती है (∠r < ∠i)। बाहर निकलने पर अभिलंब से दूर हटती है और आपतित किरण के समांतर निकलती है (∠e = ∠i)।",
      "caption_en": "Entering glass (denser) from air (rarer), light bends toward normal (∠r < ∠i). Exiting back into air, it bends away, emerging parallel to the incident direction (∠e = ∠i).",
      "viewBox": "0 0 640 280",
      "elements": [
        {
          "kind": "rect",
          "x": 110,
          "y": 90,
          "width": 420,
          "height": 100,
          "rx": 6,
          "fill": "#DBEAFE",
          "stroke": "#1E3A8A",
          "strokeWidth": 2.5
        },
        {
          "kind": "line",
          "x1": 240,
          "y1": 30,
          "x2": 240,
          "y2": 155,
          "stroke": "#64748B",
          "strokeWidth": 1.5,
          "dashed": true
        },
        {
          "kind": "line",
          "x1": 300,
          "y1": 125,
          "x2": 300,
          "y2": 250,
          "stroke": "#64748B",
          "strokeWidth": 1.5,
          "dashed": true
        },
        {
          "kind": "arrow",
          "x1": 150,
          "y1": 25,
          "x2": 240,
          "y2": 90,
          "stroke": "#D97706",
          "strokeWidth": 3
        },
        {
          "kind": "arrow",
          "x1": 240,
          "y1": 90,
          "x2": 300,
          "y2": 190,
          "stroke": "#1E3A8A",
          "strokeWidth": 3
        },
        {
          "kind": "arrow",
          "x1": 300,
          "y1": 190,
          "x2": 390,
          "y2": 255,
          "stroke": "#059669",
          "strokeWidth": 3
        },
        {
          "kind": "line",
          "x1": 240,
          "y1": 90,
          "x2": 450,
          "y2": 242,
          "stroke": "#D97706",
          "strokeWidth": 1.5,
          "dashed": true
        },
        {
          "kind": "label",
          "x": 75,
          "y": 55,
          "text_hi": "हवा (विरल)",
          "text_en": "Air (Rarer)",
          "fill": "#475569",
          "fontSize": 13,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "label",
          "x": 455,
          "y": 145,
          "text_hi": "काँच की सिल्ली (सघन)",
          "text_en": "Glass Slab (Denser)",
          "fill": "#1E3A8A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 224,
          "y": 64,
          "text_hi": "∠i",
          "text_en": "∠i",
          "fill": "#D97706",
          "fontSize": 14,
          "anchor": "end",
          "bold": true
        },
        {
          "kind": "label",
          "x": 256,
          "y": 140,
          "text_hi": "∠r",
          "text_en": "∠r",
          "fill": "#1E3A8A",
          "fontSize": 14,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "label",
          "x": 318,
          "y": 230,
          "text_hi": "∠e (= ∠i)",
          "text_en": "∠e (= ∠i)",
          "fill": "#059669",
          "fontSize": 13,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "label",
          "x": 148,
          "y": 18,
          "text_hi": "आपतित किरण",
          "text_en": "Incident Ray",
          "fill": "#D97706",
          "fontSize": 12,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "label",
          "x": 412,
          "y": 266,
          "text_hi": "निर्गत किरण (समांतर)",
          "text_en": "Emergent Ray",
          "fill": "#059669",
          "fontSize": 12,
          "anchor": "start",
          "bold": true
        }
      ]
    },
    "concept_md_hi": "### अपवर्तन के दो नियम (स्नेल का नियम)\n1. आपतित किरण, अपवर्तित किरण तथा आपतन बिंदु पर अभिलंब तीनों एक ही तल में होते हैं।\n2. किन्हीं दो माध्यमों तथा एक निश्चित वर्ण के प्रकाश के लिए आपतन कोण की ज्या ($\\sin i$) और अपवर्तन कोण की ज्या ($\\sin r$) का अनुपात एक स्थिरांक होता है (**स्नेल का नियम**):\n$$\\frac{\\sin i}{\\sin r} = n_{21} = \\frac{v_1}{v_2}$$\n\n### निरपेक्ष अपवर्तनांक (Absolute Refractive Index)\n$$n = \\frac{c}{v}, \\quad \\text{where } c = 3 \\times 10^8\\text{ m/s}$$\n- जल का अपवर्तनांक $= 1.33$, क्राउन काँच $= 1.52$, किरोसिन $= 1.44$, **हीरा $= 2.42$ (सर्वाधिक)**।\n- अपवर्तनांक जितना अधिक होगा, उस माध्यम में प्रकाश की चाल उतनी ही कम होगी (हीरे में $v = 3\\times 10^8 / 2.42 \\approx 1.24\\times 10^8\\text{ m/s}$)।\n- काँच की सिल्ली में निर्गत किरण आपतित किरण के समांतर निकलती है; दोनों के बीच की लंबवत दूरी को **पार्श्विक विस्थापन (Lateral Displacement)** कहते हैं।",
    "concept_md_en": "### Two Laws of Refraction (Snell Law)\n1. The incident ray, refracted ray, and normal to the interface at the point of incidence all lie in the same plane.\n2. For a given pair of media and colour of light, the ratio of sine of angle of incidence to sine of angle of refraction is constant (**Snell Law**):\n$$\\frac{\\sin i}{\\sin r} = n_{21} = \\frac{v_1}{v_2}$$\n\n### Absolute Refractive Index\n$$n = \\frac{c}{v}, \\quad \\text{where } c = 3 \\times 10^8\\text{ m/s}$$\n- Water $= 1.33$, Kerosene $= 1.44$, Crown Glass $= 1.52$, **Diamond $= 2.42$ (highest)**.\n- Higher refractive index means slower speed of light inside that medium.\n- Through a glass slab, the emergent ray is parallel to the incident ray; the perpendicular shift is called **Lateral Displacement**.",
    "exam_tip_hi": "ध्यान दें: जब प्रकाश किरण किसी सतह पर लंबवत ($\\angle i = 0^\\circ$) गिरती है, तो वह बिना मुड़े सीधी निकल जाती है ($\\angle r = 0^\\circ$), किंतु उसकी चाल फिर भी बदलती है।",
    "exam_tip_en": "Watch out: A ray hitting a boundary normally ($\\angle i = 0^\\circ$) passes straight undeviated ($\\angle r = 0^\\circ$), yet its speed still changes.",
    "glossary_terms": [
      {
        "term_hi": "अपवर्तनांक",
        "term_en": "Refractive Index",
        "pronunciation_hi": "रिफ्रैक्टिव इंडेक्स",
        "definition_hi": "निर्वात में प्रकाश की चाल और किसी माध्यम में प्रकाश की चाल का मात्रकहीन अनुपात ($n = c/v$)।",
        "definition_en": "Dimensionless ratio of speed of light in vacuum to speed of light in a medium ($n = c/v$)."
      },
      {
        "term_hi": "पार्श्विक विस्थापन",
        "term_en": "Lateral Displacement",
        "pronunciation_hi": "लैटरल डिस्प्लेसमेंट",
        "definition_hi": "काँच की सिल्ली से निकलने वाली निर्गत किरण और मूल आपतित किरण की दिशा के बीच लंबवत दूरी।",
        "definition_en": "Perpendicular shift between the emergent ray and the extended incident ray in a glass slab."
      }
    ],
    "quick_check": {
      "q_hi": "हीरे का अपवर्तनांक $2.42$ है। इस कथन का क्या अभिप्राय है?",
      "q_en": "The refractive index of diamond is $2.42$. What does this statement mean?",
      "answer_hi": "इसका अर्थ है कि निर्वात में प्रकाश की चाल, हीरे में प्रकाश की चाल की $2.42$ गुनी है ($v = c / 2.42$)।",
      "answer_en": "It means the speed of light in vacuum is $2.42$ times the speed of light inside diamond ($v = c / 2.42$)."
    }
  },
  {
    "id": "sci10-sec4",
    "order": 4,
    "heading_hi": "4. गोलीय लेंस, लेंस सूत्र और लेंस की क्षमता (संपूर्ण सूत्र कार्ड)",
    "heading_en": "4. Spherical Lenses, Lens Formula & Power of a Lens (Master Formula Card)",
    "analogy_hi": "दर्पण और लेंस के सूत्र जुड़वाँ भाई हैं — बस बीच के एक चिह्न ($+$ बनाम $-$) का अंतर याद रखिए! चश्मे की दुकान पर जब डॉक्टर $+2.0\\text{ D}$ या $-1.5\\text{ D}$ नंबर लिखते हैं, तो वही **लेंस की क्षमता (Power)** है। धन ($+$) यानी उत्तल लेंस, ऋण ($-$) यानी अवतल लेंस।",
    "analogy_en": "Mirror and lens formulas are twins separated by a single sign flip ($+$ vs $-$)! When an optician writes $+2.0\\text{ D}$ or $-1.5\\text{ D}$ on a spectacle prescription, that is literally the **Power of the Lens**: plus means convex, minus means concave.",
    "visual_diagram": {
      "type": "FORMULA_CARD",
      "title_hi": "अध्याय 10 के सभी महा-सूत्र (परीक्षा-हॉल रिवीजन कार्ड)",
      "title_en": "All Master Formulas of Chapter 10 (Exam-Hall Revision Card)",
      "formulas": [
        {
          "latex": "f = \\frac{R}{2}",
          "meaning_hi": "फोकस दूरी = वक्रता त्रिज्या का आधा",
          "meaning_en": "Focal length equals half the radius of curvature",
          "unit": "cm or m"
        },
        {
          "latex": "\\frac{1}{v} + \\frac{1}{u} = \\frac{1}{f}",
          "meaning_hi": "दर्पण सूत्र (बीच में धनात्मक + चिह्न)",
          "meaning_en": "Mirror Formula (plus sign between 1/v and 1/u)"
        },
        {
          "latex": "\\frac{1}{v} - \\frac{1}{u} = \\frac{1}{f}",
          "meaning_hi": "लेंस सूत्र (बीच में ऋणात्मक − चिह्न)",
          "meaning_en": "Lens Formula (minus sign between 1/v and 1/u)"
        },
        {
          "latex": "m_{\\text{mirror}} = -\\frac{v}{u},\\quad m_{\\text{lens}} = +\\frac{v}{u}",
          "meaning_hi": "आवर्धन (दर्पण में ऋण, लेंस में धन)",
          "meaning_en": "Magnification (negative sign for mirror, positive for lens)",
          "unit": "Unitless"
        },
        {
          "latex": "n = \\frac{c}{v} = \\frac{\\sin i}{\\sin r}",
          "meaning_hi": "निरपेक्ष अपवर्तनांक व स्नेल नियम",
          "meaning_en": "Absolute refractive index and Snell law",
          "unit": "Unitless"
        },
        {
          "latex": "P = \\frac{1}{f(\\text{m})} = \\frac{100}{f(\\text{cm})}",
          "meaning_hi": "लेंस की क्षमता (डायोप्टर में)",
          "meaning_en": "Power of a lens in Dioptres",
          "unit": "D (m^-1)",
          "example_hi": "f = +50 cm => P = +2 D (उत्तल लेंस)",
          "example_en": "f = +50 cm => P = +2 D (Convex lens)"
        }
      ]
    },
    "concept_md_hi": "### उत्तल बनाम अवतल लेंस\n- **उत्तल लेंस (Convex Lens):** बीच में मोटा, किनारों पर पतला; किरणों को एक बिंदु पर केंद्रित करता है (**अभिसारी लेंस**)। इसकी फोकस दूरी $f$ व क्षमता $P$ **धनात्मक ($+$)** होती है।\n- **अवतल लेंस (Concave Lens):** बीच में पतला, किनारों पर मोटा; किरणों को फैलाता है (**अपसारी लेंस**)। यह सदैव आभासी, सीधा व छोटा प्रतिबिंब बनाता है। इसकी $f$ व $P$ **ऋणात्मक ($-$)** होती है।\n\n### हल उदाहरण (लेंस सूत्र)\nएक अवतल लेंस की फोकस दूरी $f = -15\\text{ cm}$ है। वस्तु को लेंस से कितनी दूरी पर रखें कि प्रतिबिंब $v = -10\\text{ cm}$ पर बने?\n$$\\frac{1}{v} - \\frac{1}{u} = \\frac{1}{f} \\implies \\frac{1}{u} = \\frac{1}{v} - \\frac{1}{f} = \\frac{1}{-10} - \\frac{1}{-15} = \\frac{-3 + 2}{30} = -\\frac{1}{30}$$\nअतः $u = -30\\text{ cm}$ तथा आवर्धन $m = \\frac{v}{u} = \\frac{-10}{-30} = +\\frac{1}{3}$ (आभासी, सीधा, एक-तिहाई आकार)।",
    "concept_md_en": "### Convex vs Concave Lens\n- **Convex Lens:** Thicker in the middle, thinner at edges; converges parallel rays (**Converging Lens**). Both $f$ and $P$ are **positive ($+$)**.\n- **Concave Lens:** Thinner in the middle, thicker at edges; diverges parallel rays (**Diverging Lens**). Always forms a virtual, erect, diminished image. Both $f$ and $P$ are **negative ($-$)**.\n\n### Worked Example (Lens Formula)\nA concave lens has $f = -15\\text{ cm}$. At what distance should an object be placed so the image forms at $v = -10\\text{ cm}$?\n$$\\frac{1}{u} = \\frac{1}{v} - \\frac{1}{f} = \\frac{1}{-10} - \\frac{1}{-15} = \\frac{-3 + 2}{30} = -\\frac{1}{30} \\implies u = -30\\text{ cm}$$\nMagnification $m = \\frac{v}{u} = \\frac{-10}{-30} = +\\frac{1}{3}$ (virtual, erect, one-third size).",
    "exam_tip_hi": "लेंसों के संयोजन की कुल क्षमता बीजगणितीय योग होती है: $P = P_1 + P_2$। यदि $+2\\text{ D}$ और $-1.5\\text{ D}$ के दो लेंस सटाकर रखे जाएँ तो $P = +0.5\\text{ D}$ (उत्तल लेंस जैसा व्यवहार)।",
    "exam_tip_en": "Net power of lenses in contact is their algebraic sum: $P = P_1 + P_2$. Combining $+2\\text{ D}$ and $-1.5\\text{ D}$ yields $P = +0.5\\text{ D}$ (behaves as convex).",
    "glossary_terms": [
      {
        "term_hi": "1 डायोप्टर",
        "term_en": "1 Dioptre",
        "pronunciation_hi": "वन डायोप्टर",
        "definition_hi": "1 मीटर फोकस दूरी वाले लेंस की क्षमता 1 डायोप्टर ($1\\text{ D} = 1\\text{ m}^{-1}$) कहलाती है।",
        "definition_en": "Power of a lens whose focal length is 1 metre ($1\\text{ D} = 1\\text{ m}^{-1}$)."
      },
      {
        "term_hi": "प्रकाशिक केंद्र",
        "term_en": "Optical Centre",
        "pronunciation_hi": "ऑप्टिकल सेंटर",
        "definition_hi": "लेंस के भीतर वह केंद्रीय बिंदु जिससे गुजरने वाली प्रकाश किरण बिना विचलन के सीधी निकल जाती है।",
        "definition_en": "Central point inside a lens through which a light ray passes completely undeviated."
      }
    ],
    "quick_check": {
      "q_hi": "यदि किसी चश्मे के लेंस की क्षमता $-2.0\\text{ D}$ है, तो इसकी फोकस दूरी और प्रकृति क्या होगी?",
      "q_en": "A spectacle lens has power $-2.0\\text{ D}$. Find its focal length and type.",
      "answer_hi": "$f = 100 / (-2.0) = -50\\text{ cm} = -0.5\\text{ m}$। ऋणात्मक चिह्न के कारण यह **अवतल (अपसारी) लेंस** है।",
      "answer_en": "$f = 100 / (-2.0) = -50\\text{ cm} = -0.5\\text{ m}$. Negative sign confirms it is a **Concave (diverging) lens**."
    }
  },
  {
    "id": "sci10-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (NCERT/SCERT बिहार) के संपूर्ण अभ्यास प्रश्नोत्तर एवं संख्यात्मक हल",
    "heading_en": "5. Complete Textbook (NCERT/SCERT Bihar) Exercise Solutions & Numericals",
    "analogy_hi": "बिहार बोर्ड में 80% संख्यात्मक प्रश्न सीधे पाठ्यपुस्तक के अभ्यास (Q1 से Q17) से या उनकी संख्या बदलकर पूछे जाते हैं। नीचे हर अभ्यास प्रश्न का सटीक हल एक स्थान पर दिया गया है!",
    "analogy_en": "Over 80% of BSEB Optics numericals come directly from textbook exercises (Q1 to Q17) with minor number tweaks. Master every textbook question and numerical right here!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "पाठ्यपुस्तक अभ्यास — प्रमुख प्रश्नों का त्वरित उत्तर सारणी",
      "title_en": "Textbook Exercise — Quick Solution Reference Table",
      "headers_hi": [
        "अभ्यास प्रश्न",
        "मुख्य अवधारणा / सूत्र",
        "सटीक उत्तर व कारण"
      ],
      "headers_en": [
        "Exercise Q.",
        "Core Concept / Formula",
        "Exact Answer & Reason"
      ],
      "rows": [
        {
          "cells_hi": [
            "Q1: लेंस बनाने में कौन-सा पदार्थ प्रयुक्त नहीं हो सकता?",
            "पारदर्शिता (Transparency)",
            "मिट्टी (Clay) — क्योंकि यह अपारदर्शी है (जल, काँच, प्लास्टिक पारदर्शी हैं)।"
          ],
          "cells_en": [
            "Q1: Material not usable for making a lens?",
            "Transparency",
            "Clay — because it is opaque (water, glass, plastic are transparent)."
          ]
        },
        {
          "cells_hi": [
            "Q2: अवतल दर्पण में आभासी, सीधा व बड़ा प्रतिबिंब कब?",
            "अवतल दर्पण स्थिति 6",
            "जब वस्तु ध्रुव (P) और मुख्य फोकस (F) के बीच रखी हो।"
          ],
          "cells_en": [
            "Q2: Concave mirror virtual, erect, larger image?",
            "Concave Mirror Case 6",
            "When the object is placed between Pole (P) and Focus (F)."
          ]
        },
        {
          "cells_hi": [
            "Q3: उत्तल लेंस से वास्तविक व समान आकार का प्रतिबिंब?",
            "उत्तल लेंस स्थिति 3",
            "जब वस्तु फोकस दूरी की दोगुनी दूरी (2F1) पर रखी हो।"
          ],
          "cells_en": [
            "Q3: Convex lens real image of exact same size?",
            "Convex Lens Case 3",
            "When the object is placed at twice the focal length (2F1)."
          ]
        },
        {
          "cells_hi": [
            "Q4: गोलीय दर्पण व पतले लेंस दोनों की f = -15 cm",
            "चिह्न परिपाटी",
            "दोनों अवतल हैं (अवतल दर्पण तथा अवतल लेंस दोनों की f ऋणात्मक)।"
          ],
          "cells_en": [
            "Q4: Both mirror and thin lens have f = -15 cm",
            "Sign Convention",
            "Both are concave (concave mirror and concave lens both have -f)."
          ]
        },
        {
          "cells_hi": [
            "Q6: शब्दकोश के छोटे अक्षर पढ़ने के लिए कौन-सा लेंस?",
            "आवर्धक क्षमता P = 100/f",
            "5 cm फोकस दूरी वाला उत्तल लेंस (कम f = अधिक आवर्धन)।"
          ],
          "cells_en": [
            "Q6: Best lens to read small letters in a dictionary?",
            "Magnifying power P = 100/f",
            "Convex lens of focal length 5 cm (smaller f gives higher magnification)."
          ]
        },
        {
          "cells_hi": [
            "Q10–Q15: प्रमुख संख्यात्मक (दर्पण व लेंस सूत्र)",
            "1/v ± 1/u = 1/f",
            "नीचे चरणबद्ध पूर्ण हल दिए गए हैं (चिह्न परिपाटी सहित)।"
          ],
          "cells_en": [
            "Q10-Q15: Key Numericals (Mirror & Lens)",
            "1/v +/- 1/u = 1/f",
            "Complete step-by-step worked solutions are shown below."
          ]
        }
      ]
    },
    "concept_md_hi": "### प्रमुख पाठ्यपुस्तक संख्यात्मक प्रश्नों के चरणबद्ध हल\n\n**प्रश्न 10:** $5\\text{ cm}$ लंबा कोई बिंब $10\\text{ cm}$ फोकस दूरी के किसी अभिसारी (उत्तल) लेंस से $25\\text{ cm}$ दूरी पर रखा है। प्रतिबिंब की स्थिति, आकार व प्रकृति ज्ञात करें।\n- **दिया है:** $h = +5\\text{ cm},\\ u = -25\\text{ cm},\\ f = +10\\text{ cm}$।\n- **लेंस सूत्र से:** $\\frac{1}{v} = \\frac{1}{f} + \\frac{1}{u} = \\frac{1}{10} + \\frac{1}{-25} = \\frac{5 - 2}{50} = \\frac{3}{50} \\implies v = +16.67\\text{ cm}$।\n- **ऊँचाई:** $h' = h \\times \\frac{v}{u} = 5 \\times \\frac{50/3}{-25} = -3.33\\text{ cm}$।\n- **निष्कर्ष:** प्रतिबिंब लेंस के दूसरी ओर $16.67\\text{ cm}$ पर, **वास्तविक, उल्टा** तथा $3.33\\text{ cm}$ ऊँचा (छोटा) बनता है।\n\n**प्रश्न 12:** $15\\text{ cm}$ फोकस दूरी के किसी उत्तल दर्पण से कोई बिंब $10\\text{ cm}$ दूरी पर रखा है। प्रतिबिंब की स्थिति व प्रकृति ज्ञात करें।\n- **दिया है:** $u = -10\\text{ cm},\\ f = +15\\text{ cm}$।\n- **दर्पण सूत्र से:** $\\frac{1}{v} = \\frac{1}{15} - \\frac{1}{-10} = \\frac{2 + 3}{30} = \\frac{5}{30} = \\frac{1}{6} \\implies v = +6\\text{ cm}$।\n- **निष्कर्ष:** प्रतिबिंब दर्पण के पीछे $6\\text{ cm}$ दूरी पर, **आभासी तथा सीधा** बनेगा।\n\n**प्रश्न 16:** उस लेंस की फोकस दूरी ज्ञात करें जिसकी क्षमता $-2.0\\text{ D}$ है। यह किस प्रकार का लेंस है?\n- $f = \\frac{1}{P} = \\frac{1}{-2.0} = -0.5\\text{ m} = -50\\text{ cm}$। यह **अवतल (अपसारी) लेंस** है।\n\n**प्रश्न 17:** डॉक्टर $+1.5\\text{ D}$ क्षमता का संशोधक लेंस निर्धारित करता है। लेंस की फोकस दूरी ज्ञात करें।\n- $f = \\frac{1}{+1.5} = +0.667\\text{ m} = +66.7\\text{ cm}$। धनात्मक होने से यह **अभिसारी (उत्तल) लेंस** है।",
    "concept_md_en": "### Step-by-Step Worked Textbook Numericals\n\n**Q10:** An object $5\\text{ cm}$ tall is held $25\\text{ cm}$ from a converging (convex) lens of $f = +10\\text{ cm}$. Find position, size, and nature of image.\n- **Given:** $h = +5\\text{ cm},\\ u = -25\\text{ cm},\\ f = +10\\text{ cm}$.\n- **Lens formula:** $\\frac{1}{v} = \\frac{1}{10} + \\frac{1}{-25} = \\frac{5 - 2}{50} = \\frac{3}{50} \\implies v = +16.67\\text{ cm}$.\n- **Image height:** $h' = 5 \\times \\frac{50/3}{-25} = -3.33\\text{ cm}$.\n- **Result:** Image forms $16.67\\text{ cm}$ on the other side; it is **real, inverted**, and $3.33\\text{ cm}$ tall (diminished).\n\n**Q12:** An object is placed $10\\text{ cm}$ from a convex mirror of $f = +15\\text{ cm}$. Find image position and nature.\n- **Given:** $u = -10\\text{ cm},\\ f = +15\\text{ cm}$.\n- **Mirror formula:** $\\frac{1}{v} = \\frac{1}{15} - \\frac{1}{-10} = \\frac{2 + 3}{30} = \\frac{1}{6} \\implies v = +6\\text{ cm}$.\n- **Result:** Image forms $6\\text{ cm}$ behind the mirror; it is **virtual and erect**.\n\n**Q16:** Find focal length of a lens of power $-2.0\\text{ D}$.\n- $f = 1/(-2.0) = -0.5\\text{ m} = -50\\text{ cm}$ (**Concave / diverging lens**).\n\n**Q17:** Doctor prescribes a lens of power $+1.5\\text{ D}$. Find focal length.\n- $f = 1/(+1.5) = +0.667\\text{ m} = +66.7\\text{ cm}$ (**Convex / converging lens**).",
    "exam_tip_hi": "अभ्यास प्रश्न 15 ($h=7\\text{ cm}, u=-27\\text{ cm}, f=-18\\text{ cm}$) में $v = -54\\text{ cm}$ और $h' = -14\\text{ cm}$ आता है — यह 5-अंकीय दीर्घ उत्तरीय में सबसे अधिक दोहराया जाने वाला प्रश्न है।",
    "exam_tip_en": "Textbook Q15 ($h=7\\text{ cm}, u=-27\\text{ cm}, f=-18\\text{ cm}$) gives $v = -54\\text{ cm}$ and $h' = -14\\text{ cm}$ — the most frequently repeated 5-mark numerical in BSEB!",
    "glossary_terms": [
      {
        "term_hi": "अभिसारी लेंस",
        "term_en": "Converging Lens",
        "pronunciation_hi": "कन्वर्जिंग लेंस",
        "definition_hi": "उत्तल लेंस जो समांतर प्रकाश किरणों को एक बिंदु (फोकस) पर एकत्रित करता है।",
        "definition_en": "A convex lens that brings parallel light rays together at its principal focus."
      },
      {
        "term_hi": "अपसारी लेंस",
        "term_en": "Diverging Lens",
        "pronunciation_hi": "डाइवर्जिंग लेंस",
        "definition_hi": "अवतल लेंस जो समांतर प्रकाश किरणों को बाहर की ओर फैला देता है।",
        "definition_en": "A concave lens that spreads parallel light rays outward."
      }
    ],
    "quick_check": {
      "q_hi": "यदि किसी उत्तल लेंस का आधा भाग काले कागज़ से ढक दिया जाए, तो क्या वस्तु का पूरा प्रतिबिंब बनेगा?",
      "q_en": "If half of a convex lens is covered with black paper, will it still form a complete image?",
      "answer_hi": "हाँ! पूरा प्रतिबिंब बनेगा, केवल उसकी **चमक (तीव्रता)** कम हो जाएगी क्योंकि आधे भाग से कम किरणें गुजरती हैं।",
      "answer_en": "Yes! A complete image still forms, only its **brightness (intensity)** decreases since fewer rays pass through."
    }
  },
  {
    "id": "sci10-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड विगत वर्षों के प्रश्न (BSEB PYQ 2018–2025 मास्टर बैंक)",
    "heading_en": "6. Bihar Board Previous Years Questions (BSEB PYQ 2018–2025 Master Bank)",
    "analogy_hi": "अध्याय 10 अकेले बिहार बोर्ड मैट्रिक विज्ञान में 10 से 12 अंक दिलाता है। पिछले 8 वर्षों (2018–2025) के प्रश्न-पत्रों का पैटर्न देखिए — वही 7 मुख्य विषय हर साल घूम-फिरकर आते हैं!",
    "analogy_en": "Chapter 10 alone contributes 10 to 12 marks in BSEB Matric Science. Look at the 8-year pattern (2018–2025) — the same 7 high-yield concepts repeat every single year!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB 2018–2025 महा-दोहराए गए प्रश्न (PYQ मास्टर बैंक)",
      "title_en": "BSEB 2018–2025 Most Repeated Questions (PYQ Master Bank)",
      "headers_hi": [
        "वर्ष व प्रकार",
        "पूछा गया प्रश्न",
        "सटीक उत्तर / मुख्य सूत्र"
      ],
      "headers_en": [
        "Year & Type",
        "Asked Question",
        "Exact Answer / Key Formula"
      ],
      "rows": [
        {
          "cells_hi": [
            "2019, 2021, 2023 (MCQ)",
            "प्रकाश के परावर्तन के कितने नियम हैं?",
            "2 नियम (∠i = ∠r तथा एक ही तल का नियम)।"
          ],
          "cells_en": [
            "2019, 2021, 2023 (MCQ)",
            "How many laws of reflection of light exist?",
            "2 laws (∠i = ∠r and coplanarity law)."
          ]
        },
        {
          "cells_hi": [
            "2020, 2022, 2024 (MCQ)",
            "लेंस की क्षमता का SI मात्रक क्या है?",
            "डायोप्टर (D या m⁻¹), सूत्र P = 1/f(m)।"
          ],
          "cells_en": [
            "2020, 2022, 2024 (MCQ)",
            "SI unit of Power of a Lens?",
            "Dioptre (D or m^-1), formula P = 1/f(m)."
          ]
        },
        {
          "cells_hi": [
            "2018, 2021, 2024 (MCQ)",
            "किस पदार्थ का अपवर्तनांक सर्वाधिक होता है?",
            "हीरा (Diamond), n = 2.42।"
          ],
          "cells_en": [
            "2018, 2021, 2024 (MCQ)",
            "Which material has the highest refractive index?",
            "Diamond, n = 2.42."
          ]
        },
        {
          "cells_hi": [
            "2019, 2023, 2025 (2M)",
            "उत्तल दर्पण को साइड मिरर के रूप में क्यों चुनते हैं?",
            "सीधा व छोटा प्रतिबिंब + विस्तृत दृष्टि-क्षेत्र।"
          ],
          "cells_en": [
            "2019, 2023, 2025 (2M)",
            "Why convex mirror as vehicle side mirror?",
            "Always erect & diminished image + wide field of view."
          ]
        },
        {
          "cells_hi": [
            "2020, 2022, 2024 (2M)",
            "अवतल दर्पण के दो उपयोग लिखें।",
            "टॉर्च/हेडलाइट परावर्तक, दंत चिकित्सक, हजामती दर्पण, सौर भट्टी।"
          ],
          "cells_en": [
            "2020, 2022, 2024 (2M)",
            "State two uses of a concave mirror.",
            "Torch/headlight reflector, dentist mirror, shaving mirror, solar furnace."
          ]
        },
        {
          "cells_hi": [
            "2021, 2023, 2025 (5M)",
            "अवतल दर्पण में किरण आरेख व दर्पण सूत्र न्यूमेरिकल (f, u से v व h' निकालना)",
            "Given चिह्न सहित + 1/v + 1/u = 1/f + m = -v/u + किरण आरेख।"
          ],
          "cells_en": [
            "2021, 2023, 2025 (5M)",
            "Concave mirror ray diagram & numerical (find v and h')",
            "Given with signs + 1/v + 1/u = 1/f + m = -v/u + neat ray diagram."
          ]
        }
      ]
    },
    "concept_md_hi": "### बिहार बोर्ड में 12/12 अंक पक्के करने की रणनीति\n1. **OMR ऑब्जेक्टिव (6–7 अंक):** फोकस दूरी $f = R/2$, लेंस क्षमता $P = 100/f$, दर्पण उपयोग (हजामती = अवतल, साइड मिरर = उत्तल), हीरे का अपवर्तनांक ($2.42$), तथा समतल दर्पण का आवर्धन ($+1$) — इन 5 से हर वर्ष प्रश्न आते हैं।\n2. **लघु उत्तरीय (2 अंक):** स्नेल का नियम लिखते समय सूत्र $\\frac{\\sin i}{\\sin r} = n$ अवश्य बॉक्स में बंद करें। उत्तल बनाम अवतल दर्पण में अंतर सारणी बनाकर लिखें।\n3. **दीर्घ उत्तरीय (5 अंक):** किरण आरेख में पेंसिल व स्केल से किरणों पर **तीर का निशान (Arrow)** जरूर लगाएँ; बिना तीर के 1 अंक कट सकता है।",
    "concept_md_en": "### Strategy to Score 12/12 in BSEB Optics\n1. **OMR Objectives (6–7 Marks):** Expect guaranteed MCQs on $f = R/2$, $P = 100/f$, mirror uses (shaving = concave, rear-view = convex), diamond $n = 2.42$, and plane mirror $m = +1$.\n2. **Short Answer (2 Marks):** Always box the equation $\\frac{\\sin i}{\\sin r} = n$ when stating Snell law, and write concave vs convex comparisons in a neat 2-column table.\n3. **Long Answer (5 Marks):** Always draw **arrowheads on every light ray** using ruler and pencil — missing arrows cost 1 mark in board evaluation.",
    "exam_tip_hi": "याद रखें: दर्पण में परावर्तन होता है (एक सतह पॉलिश), लेंस में अपवर्तन होता है (दोनों सतह पारदर्शी)। परीक्षा में \"दर्पण\" और \"लेंस\" शब्द ध्यान से पढ़ें!",
    "exam_tip_en": "Careful in the exam hall: Mirrors reflect (one side silvered), lenses refract (both sides transparent). Always underline the word \"mirror\" or \"lens\" before choosing the formula!",
    "glossary_terms": [
      {
        "term_hi": "मुख्य अक्ष",
        "term_en": "Principal Axis",
        "pronunciation_hi": "प्रिंसिपल एक्सिस",
        "definition_hi": "गोलीय दर्पण के ध्रुव (P) और वक्रता केंद्र (C) से होकर गुजरने वाली सीधी काल्पनिक रेखा।",
        "definition_en": "Straight imaginary line passing through Pole (P) and Centre of Curvature (C) of a mirror."
      },
      {
        "term_hi": "स्नेल का नियम",
        "term_en": "Snell Law",
        "pronunciation_hi": "स्नेल्स लॉ",
        "definition_hi": "अपवर्तन का दूसरा नियम जिसके अनुसार $\\sin i / \\sin r$ किसी युग्म माध्यम के लिए नियत होता है।",
        "definition_en": "Second law of refraction stating that $\\sin i / \\sin r$ is constant for a given pair of media."
      }
    ],
    "quick_check": {
      "q_hi": "सौर भट्टी (Solar Furnace) में सूर्य की ऊष्मा को केंद्रित करने के लिए किस दर्पण का उपयोग किया जाता है?",
      "q_en": "Which mirror is used in a solar furnace to concentrate sunlight?",
      "answer_hi": "बड़े **अवतल दर्पण (Concave Mirror)** का, क्योंकि यह समांतर सूर्य किरणों को मुख्य फोकस पर केंद्रित कर अत्यधिक ताप उत्पन्न करता है।",
      "answer_en": "A large **Concave Mirror**, because it converges parallel sun rays to its focus producing intense heat."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [
    {
      "latex": "f = \\frac{R}{2}",
      "label_hi": "फोकस दूरी व वक्रता त्रिज्या संबंध",
      "label_en": "Focal length & Radius relation",
      "when_to_use_hi": "जब वक्रता त्रिज्या R से फोकस दूरी f निकालनी हो",
      "when_to_use_en": "When finding focal length f from radius of curvature R"
    },
    {
      "latex": "\\frac{1}{v} + \\frac{1}{u} = \\frac{1}{f}",
      "label_hi": "दर्पण सूत्र (Mirror Formula)",
      "label_en": "Mirror Formula",
      "when_to_use_hi": "गोलीय दर्पण में u, v, f में से कोई एक अज्ञात निकालने हेतु",
      "when_to_use_en": "To find any unknown among u, v, f for spherical mirrors"
    },
    {
      "latex": "\\frac{1}{v} - \\frac{1}{u} = \\frac{1}{f}",
      "label_hi": "लेंस सूत्र (Lens Formula)",
      "label_en": "Lens Formula",
      "when_to_use_hi": "उत्तल या अवतल लेंस के संख्यात्मक प्रश्नों में",
      "when_to_use_en": "For convex or concave lens numericals"
    },
    {
      "latex": "P = \\frac{1}{f(\\text{m})} = \\frac{100}{f(\\text{cm})}",
      "label_hi": "लेंस की क्षमता (डायोप्टर में)",
      "label_en": "Power of Lens (in Dioptre)",
      "when_to_use_hi": "फोकस दूरी से क्षमता D निकालने या क्षमता से f निकालने में",
      "when_to_use_en": "Converting between focal length and lens power in Dioptres"
    },
    {
      "latex": "n = \\frac{c}{v} = \\frac{\\sin i}{\\sin r}",
      "label_hi": "अपवर्तनांक व स्नेल नियम",
      "label_en": "Refractive Index & Snell Law",
      "when_to_use_hi": "माध्यम में प्रकाश की चाल या अपवर्तन कोण निकालने में",
      "when_to_use_en": "Finding speed of light in a medium or angle of refraction"
    }
  ],
  "key_dates_or_facts": [
    {
      "tag": "c",
      "fact_hi": "निर्वात में प्रकाश की चाल = 3 × 10⁸ m/s (सर्वाधिक)।",
      "fact_en": "Speed of light in vacuum = 3 × 10⁸ m/s (maximum)."
    },
    {
      "tag": "n = 2.42",
      "fact_hi": "हीरे का अपवर्तनांक सर्वाधिक (2.42) होता है।",
      "fact_en": "Diamond has the highest refractive index (2.42)."
    },
    {
      "tag": "m = +1",
      "fact_hi": "समतल दर्पण का आवर्धन सदैव +1 (सीधा एवं समान आकार) होता है।",
      "fact_en": "Magnification of a plane mirror is always +1 (erect and same size)."
    },
    {
      "tag": "1 D",
      "fact_hi": "लेंस की क्षमता का SI मात्रक डायोप्टर (1 D = 1 m⁻¹) है।",
      "fact_en": "SI unit of lens power is Dioptre (1 D = 1 m^-1)."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "अवतल दर्पण या अवतल लेंस की फोकस दूरी f को धनात्मक (+) रख देना।",
      "mistake_en": "Substituting positive (+) focal length for a concave mirror or concave lens.",
      "fix_hi": "अवतल (दोनों) में f सदैव ऋणात्मक (−) और उत्तल (दोनों) में f सदैव धनात्मक (+) रखें।",
      "fix_en": "Both concave mirror & concave lens ALWAYS take negative f; both convex take positive f."
    },
    {
      "mistake_hi": "लेंस की क्षमता P = 1/f में f को सेंटीमीटर में रख देना।",
      "mistake_en": "Plugging f in centimetres directly into P = 1/f.",
      "fix_hi": "यदि f सेमी में हो तो हमेशा P = 100 / f का उपयोग करें।",
      "fix_en": "Always use P = 100 / f whenever f is given in centimetres."
    },
    {
      "mistake_hi": "दर्पण सूत्र (1/v + 1/u) और लेंस सूत्र (1/v − 1/u) के चिह्न आपस में बदल देना।",
      "mistake_en": "Swapping + and - between mirror formula and lens formula.",
      "fix_hi": "याद रखें: दर्पण में (+), लेंस में (−); और आवर्धन में इसका ठीक उल्टा!",
      "fix_en": "Remember: Mirror has (+), Lens has (−); and magnification uses the opposite sign!"
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "अवतल व उत्तल दर्पण के दैनिक उपयोग",
      "topic_en": "Uses of Concave & Convex Mirrors",
      "years": [
        "2019",
        "2021",
        "2023",
        "2025"
      ],
      "expected_marks": 2
    },
    {
      "topic_hi": "किरण आरेख तथा दर्पण/लेंस सूत्र संख्यात्मक",
      "topic_en": "Ray Diagrams & Mirror/Lens Numericals",
      "years": [
        "2021",
        "2022",
        "2023",
        "2024",
        "2025"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "स्नेल का नियम, अपवर्तनांक व लेंस क्षमता (D)",
      "topic_en": "Snell Law, Refractive Index & Power (D)",
      "years": [
        "2020",
        "2022",
        "2024"
      ],
      "expected_marks": 3
    }
  ]
}$json$::jsonb,
  $json${
  "hindi_reviewed": true,
  "english_reviewed": true,
  "visuals_count": 6,
  "analogy_count": 6,
  "bseb_pyq_mapped": true,
  "syllabus_year": "2026-27"
}$json$::jsonb,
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
  'bseb-10-sci-ch10',
  3,
  'विद्यार्थी अवतल व उत्तल दर्पण की पहचान कर सकेंगे, बिना रटे सभी 6 किरण आरेख बना सकेंगे, स्नेल का नियम व अपवर्तनांक समझ सकेंगे तथा नई कार्तीय चिह्न परिपाटी से दर्पण व लेंस के संख्यात्मक हल कर सकेंगे।',
  'Students will identify concave and convex mirrors, draw all 6 ray diagrams logically without rote memorisation, explain Snell law and refractive index, and solve mirror/lens numericals using Cartesian sign conventions.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "परावर्तन, गोलीय दर्पण और 6 किरण आरेख (सी-सॉ विधि)",
    "phase_en": "Reflection, Spherical Mirrors & 6 Ray Diagrams (See-Saw Method)",
    "teacher_action_hi": "कक्षा में चमकदार स्टील का चम्मच दिखाकर अवतल व उत्तल पृष्ठ समझाएँ। बोर्ड पर परकार से चाप बनाकर P, F, C (PF = FC) दर्शाएँ और युग्म विधि (1↔5, 2↔4, 3↔3) से सभी 6 स्थितियाँ सिखाएँ।",
    "teacher_action_en": "Use a shiny steel spoon to demonstrate concave vs convex surfaces. Draw a compass arc on the board with PF = FC and teach symmetry pairs (1↔5, 2↔4, 3↔3) for all 6 cases.",
    "student_check_hi": "दो छात्रों से पूछें: यदि वस्तु C पर हो तो प्रतिबिंब कहाँ और कैसा बनेगा? चम्मच के किस भाग में सीधा बड़ा चेहरा दिखता है?",
    "student_check_en": "Cold-call two students: Where does the image form when the object is at C? Which side of the spoon shows an upright magnified face?"
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "नई कार्तीय चिह्न परिपाटी व दर्पण सूत्र न्यूमेरिकल",
    "phase_en": "Cartesian Sign Convention & Mirror Formula Numericals",
    "teacher_action_hi": "ध्रुव P पर X-Y अक्ष खींचकर प्रमाणित करें कि u सदैव (−), अवतल f (−) और उत्तल f (+) क्यों होता है। बोर्ड पर 2 BSEB-स्तरीय संख्यात्मक प्रश्न चरणबद्ध हल करें।",
    "teacher_action_en": "Overlay X-Y axes on Pole P to prove why u is always (−), concave f is (−), and convex f is (+). Solve 2 BSEB-standard numericals step-by-step.",
    "student_check_hi": "कक्षा में घूमकर जाँचें कि हर छात्र ने Given में u के आगे ऋण (−) चिह्न लिखा है या नहीं।",
    "student_check_en": "Walk the aisles to verify every student wrote a minus sign for u in the Given section."
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "अपवर्तन, स्नेल नियम, लेंस सूत्र व क्षमता (डायोप्टर)",
    "phase_en": "Refraction, Snell Law, Lens Formula & Power (Dioptre)",
    "teacher_action_hi": "पारदर्शी गिलास में पानी और पेंसिल डालकर अपवर्तन दिखाएँ। स्नेल नियम व हीरे के अपवर्तनांक (2.42) पर चर्चा करें और चश्मे के नंबर (+2D / -1.5D) से लेंस क्षमता जोड़ें।",
    "teacher_action_en": "Perform the live pencil-in-water refraction demo. Explain Snell law, diamond n = 2.42, and link spectacle prescriptions (+2D / -1.5D) to lens power.",
    "student_check_hi": "छात्रों से तुरंत P = -2.5 D वाले लेंस की फोकस दूरी (cm में) और लेंस का प्रकार निकलवाएँ।",
    "student_check_en": "Have students immediately compute focal length (in cm) and lens type for P = -2.5 D."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड सूत्र बॉक्स: दर्पण बनाम लेंस",
    "heading_en": "Blackboard Formula Box: Mirror vs Lens",
    "points_hi": [
      "दर्पण सूत्र: 1/v + 1/u = 1/f  |  लेंस सूत्र: 1/v - 1/u = 1/f",
      "दर्पण आवर्धन: m = -v/u  |  लेंस आवर्धन: m = +v/u",
      "अवतल (दोनों) -> f ऋणात्मक (-)  |  उत्तल (दोनों) -> f धनात्मक (+)",
      "लेंस क्षमता: P = 100 / f (cm में), SI मात्रक = डायोप्टर (D)",
      "स्नेल नियम: sin i / sin r = n21  |  निरपेक्ष अपवर्तनांक: n = c / v"
    ],
    "points_en": [
      "Mirror: 1/v + 1/u = 1/f  |  Lens: 1/v - 1/u = 1/f",
      "Mirror m = -v/u  |  Lens m = +v/u",
      "Concave (both) -> f is (-)  |  Convex (both) -> f is (+)",
      "Power: P = 100 / f (in cm), SI unit = Dioptre (D)",
      "Snell Law: sin i / sin r = n21  |  Refractive Index: n = c / v"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "धूप में अवतल दर्पण से कागज़ पर फोकस खोजना (शून्य-लागत प्रयोग)",
    "title_en": "Finding Focal Length in Sunlight (Zero-Cost Demo)",
    "materials_hi": "एक अवतल दर्पण (या चमकदार बड़ी कटोरी), सफेद कागज़, 30 सेमी स्केल",
    "materials_en": "One concave mirror, white sheet of paper, 30 cm scale",
    "steps_hi": "विद्यालय प्रांगण में धूप की किरणों को कागज़ पर सबसे छोटे व चमकीले बिंदु पर केंद्रित करें। दर्पण और कागज़ के बीच की दूरी नापें — यही फोकस दूरी f है! (चेतावनी: सूर्य को सीधे दर्पण में न देखें।)",
    "steps_en": "In the school courtyard, focus sunlight onto the sharpest bright spot on paper. Measure the distance between mirror and paper — that is focal length f! (Safety: never look directly at the Sun.)"
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "अवतल और उत्तल दर्पण के 3-3 दैनिक उपयोग अपनी कॉपी में चित्र या तालिका बनाकर लिखें।",
    "task_en": "Write 3 everyday uses each of concave and convex mirrors in a neat table."
  },
  {
    "level": "BOARD",
    "task_hi": "15 cm फोकस दूरी वाले अवतल दर्पण के सामने 30 cm पर रखी वस्तु का प्रतिबिंब कहाँ और कैसा बनेगा? किरण आरेख सहित हल करें।",
    "task_en": "Find image position and nature for an object placed 30 cm in front of a concave mirror of f = 15 cm, with a ray diagram."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "एक लेंस की क्षमता -2.5 D है। इसकी फोकस दूरी, प्रकृति तथा 40 cm दूर रखी वस्तु का प्रतिबिंब व आवर्धन ज्ञात करें।",
    "task_en": "A lens has power -2.5 D. Find its focal length, type, and the image distance & magnification for an object at 40 cm."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र मानते हैं कि अवतल दर्पण केवल उल्टा प्रतिबिंब ही बनाता है।",
    "misconception_en": "Students think concave mirrors can ONLY form inverted images.",
    "correction_hi": "स्टील का चम्मच नाक के एकदम पास लाकर दिखाएँ कि P और F के बीच सीधा व बड़ा प्रतिबिंब बनता है।",
    "correction_en": "Bring a steel spoon close to the face to prove that between P and F it forms an erect magnified image."
  },
  {
    "misconception_hi": "छात्र सोचते हैं कि प्रकाश सघन माध्यम में तेज़ चलता है।",
    "misconception_en": "Students assume light travels faster in optically denser media.",
    "correction_hi": "कीचड़ में साइकिल की चाल का उदाहरण दें: सघन माध्यम में चाल घटती है ($v = c/n$), इसलिए किरण अभिलंब की ओर मुड़ती है।",
    "correction_en": "Use the bicycle-in-mud analogy: speed drops in denser media ($v = c/n$), causing light to bend toward the normal."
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
    '10000000-0010-4000-8000-000000000001', 'bseb-10-sci', 'bseb-10-sci-ch10', 'Sign Convention', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', NULL,
    'अवतल व उत्तल दर्पण/लेंस की फोकस दूरी का चिह्न क्या होता है?',
    'What is the sign of focal length for concave vs convex mirrors and lenses?',
    NULL, NULL,
    NULL,
    NULL,
    NULL,
    NULL,
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "अवतल (Concave) और उत्तल (Convex) की फोकस दूरी (f) का चिह्न क्या होता है?",
  "front_en": "What is the sign of focal length (f) for Concave vs Convex mirrors & lenses?",
  "back_hi": "अवतल दर्पण व अवतल लेंस दोनों में f सदैव ऋणात्मक (−) होता है। उत्तल दर्पण व उत्तल लेंस दोनों में f सदैव धनात्मक (+) होता है।",
  "back_en": "Both concave mirror and concave lens ALWAYS have negative (−) focal length f. Both convex mirror and convex lens ALWAYS have positive (+) focal length f.",
  "mnemonic_hi": "याद रखें: अवतल = ऋण (−), उत्तल = धन (+)",
  "mnemonic_en": "Memory hook: conCAVE = Negative (−), conVEX = Positive (+)"
}$json$::jsonb,
    true
  ),
  (
    '10000000-0010-4000-8000-000000000002', 'bseb-10-sci', 'bseb-10-sci-ch10', 'Power of Lens', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2024',
    'लेंस की क्षमता (Power) का सूत्र व SI मात्रक क्या है?',
    'What is the formula and SI unit of Power of a Lens?',
    NULL, NULL,
    NULL,
    NULL,
    NULL,
    NULL,
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "लेंस की क्षमता (P) का सूत्र और SI मात्रक बताएँ।",
  "front_en": "State the formula and SI unit of Power of a Lens (P).",
  "back_hi": "P = 1 / f (मीटर में) = 100 / f (सेमी में)। SI मात्रक = डायोप्टर (D या m⁻¹)।",
  "back_en": "P = 1 / f (in metres) = 100 / f (in cm). SI unit = Dioptre (D or m^-1).",
  "formula_latex": "P = \\frac{1}{f(\\text{m})} = \\frac{100}{f(\\text{cm})}"
}$json$::jsonb,
    true
  ),
  (
    '10000000-0010-4000-8000-000000000003', 'bseb-10-sci', 'bseb-10-sci-ch10', 'Mirror & Lens Uses', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2023',
    'स्तंभ A के प्रकाशिक यंत्रों को स्तंभ B के सही उपयोग से मिलाएँ:',
    'Match the optical devices in Column A with their exact everyday use in Column B:',
    NULL, NULL,
    'सोचिए किसमें बड़ा प्रतिबिंब चाहिए और किसमें पीछे की पूरी सड़क देखनी है!',
    'Think about where you need magnification vs a wide rear road view!',
    'अवतल दर्पण किरणों को केंद्रित या बड़ा करता है (हेडलाइट/दाँत), जबकि उत्तल दर्पण व्यापक दृष्टि-क्षेत्र देता है (साइड मिरर)।',
    'Concave mirrors focus beams or magnify close objects (headlight/dentist), while convex mirrors provide a wide rear view.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "सही जोड़े मिलाएँ",
  "instruction_en": "Match each optical device with its correct use",
  "pairs": [
    {
      "id": "p1",
      "left_hi": "अवतल दर्पण (Concave Mirror)",
      "left_en": "Concave Mirror",
      "right_hi": "मोटरसाइकिल की हेडलाइट व दंत चिकित्सक",
      "right_en": "Bike headlight & dentist mirror"
    },
    {
      "id": "p2",
      "left_hi": "उत्तल दर्पण (Convex Mirror)",
      "left_en": "Convex Mirror",
      "right_hi": "वाहन का पश्च-दृश्य (Side Mirror)",
      "right_en": "Vehicle rear-view side mirror"
    },
    {
      "id": "p3",
      "left_hi": "उत्तल लेंस (Convex Lens)",
      "left_en": "Convex Lens",
      "right_hi": "आवर्धक शीशा व दूर-दृष्टि का चश्मा",
      "right_en": "Magnifying glass & hypermetropia spectacles"
    },
    {
      "id": "p4",
      "left_hi": "अवतल लेंस (Concave Lens)",
      "left_en": "Concave Lens",
      "right_hi": "निकट-दृष्टि दोष (Myopia) का निवारण",
      "right_en": "Correction of short-sightedness (Myopia)"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000000-0010-4000-8000-000000000004', 'bseb-10-sci', 'bseb-10-sci-ch10', 'Spherical Mirror Anatomy', 'PRACTICE', 'DIAGRAM_LABEL', 'FOUNDATION', NULL,
    'अवतल दर्पण के चित्र में अंकित बिंदु (1), (2) और (3) को सही नाम से पहचानें:',
    'Identify the labeled points (1), (2), and (3) on the concave mirror diagram:',
    NULL, NULL,
    'ध्रुव दर्पण की सतह पर होता है और फोकस हमेशा ध्रुव व वक्रता केंद्र के ठीक बीच में होता है।',
    'Pole lies on the mirror surface, and Focus sits midway between Pole and Centre of Curvature.',
    'ध्रुव (P) दर्पण के केंद्र पर, मुख्य फोकस (F) बीच में (PF = f), और वक्रता केंद्र (C) दूरी 2f पर होता है।',
    'Pole (P) is on the mirror surface, Focus (F) is at distance f, and Centre of Curvature (C) is at distance R = 2f.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    $json${
  "kind": "DIAGRAM_LABEL",
  "instruction_hi": "चित्र में 1, 2 और 3 के सही नाम चुनें",
  "instruction_en": "Select the correct label for points 1, 2, and 3",
  "diagram": {
    "type": "SVG_DIAGRAM",
    "title_hi": "अवतल दर्पण के मुख्य बिंदु पहचानें",
    "title_en": "Identify Key Points of a Concave Mirror",
    "caption_hi": "मुख्य अक्ष पर तीन प्रमुख बिंदु चिह्नित हैं।",
    "caption_en": "Three key points are marked along the principal axis.",
    "viewBox": "0 0 560 220",
    "elements": [
      {
        "kind": "line",
        "x1": 40,
        "y1": 110,
        "x2": 510,
        "y2": 110,
        "stroke": "#64748B",
        "strokeWidth": 2,
        "dashed": true
      },
      {
        "kind": "path",
        "d": "M 430 25 Q 485 110 430 195",
        "fill": "none",
        "stroke": "#1E3A8A",
        "strokeWidth": 4
      },
      {
        "kind": "circle",
        "cx": 458,
        "cy": 110,
        "r": 7,
        "fill": "#1E3A8A"
      },
      {
        "kind": "circle",
        "cx": 330,
        "cy": 110,
        "r": 7,
        "fill": "#D97706"
      },
      {
        "kind": "circle",
        "cx": 202,
        "cy": 110,
        "r": 7,
        "fill": "#059669"
      },
      {
        "kind": "label",
        "x": 458,
        "y": 92,
        "text_hi": "(1)",
        "text_en": "(1)",
        "fill": "#1E3A8A",
        "fontSize": 15,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "label",
        "x": 330,
        "y": 92,
        "text_hi": "(2)",
        "text_en": "(2)",
        "fill": "#D97706",
        "fontSize": 15,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "label",
        "x": 202,
        "y": 92,
        "text_hi": "(3)",
        "text_en": "(3)",
        "fill": "#059669",
        "fontSize": 15,
        "anchor": "middle",
        "bold": true
      }
    ]
  },
  "hotspots": [
    {
      "id": "h1",
      "x": 458,
      "y": 110,
      "label_code": "1",
      "answer_hi": "ध्रुव (Pole, P)",
      "answer_en": "Pole (P)",
      "options_hi": [
        "ध्रुव (Pole, P)",
        "मुख्य फोकस (F)",
        "वक्रता केंद्र (C)"
      ],
      "options_en": [
        "Pole (P)",
        "Principal Focus (F)",
        "Centre of Curvature (C)"
      ]
    },
    {
      "id": "h2",
      "x": 330,
      "y": 110,
      "label_code": "2",
      "answer_hi": "मुख्य फोकस (F)",
      "answer_en": "Principal Focus (F)",
      "options_hi": [
        "ध्रुव (Pole, P)",
        "मुख्य फोकस (F)",
        "वक्रता केंद्र (C)"
      ],
      "options_en": [
        "Pole (P)",
        "Principal Focus (F)",
        "Centre of Curvature (C)"
      ]
    },
    {
      "id": "h3",
      "x": 202,
      "y": 110,
      "label_code": "3",
      "answer_hi": "वक्रता केंद्र (C)",
      "answer_en": "Centre of Curvature (C)",
      "options_hi": [
        "ध्रुव (Pole, P)",
        "मुख्य फोकस (F)",
        "वक्रता केंद्र (C)"
      ],
      "options_en": [
        "Pole (P)",
        "Principal Focus (F)",
        "Centre of Curvature (C)"
      ]
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000023-0010-4000-8000-000000000012', 'bseb-10-sci', 'bseb-10-sci-ch10', 'Refraction Bending Rule', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB 2022',
    'विरल से सघन माध्यम में प्रकाश के अपवर्तन का सही वैज्ञानिक कथन बनाएँ:',
    'Assemble the exact scientific rule for light entering a denser medium from a rarer medium:',
    NULL, NULL,
    'सघन माध्यम में चाल घटती है, इसलिए किरण किस ओर मुड़ती है?',
    'Light slows down in a denser medium — which way does it bend?',
    'विरल माध्यम (जैसे हवा) से सघन माध्यम (जैसे काँच) में जाने पर प्रकाश की चाल कम हो जाती है और किरण अभिलंब की ओर झुक जाती है।',
    'When light enters an optically denser medium from a rarer medium, its speed decreases and it bends toward the normal.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "शब्दों को सही क्रम में जोड़कर अपवर्तन का नियम पूरा करें:",
  "prompt_en": "Arrange the tokens in order to complete the law of refraction:",
  "grammar_formula": "Rarer -> Denser = Slows down + Bends toward normal",
  "tokens": [
    "विरल",
    "से",
    "सघन",
    "माध्यम",
    "में",
    "जाने",
    "पर",
    "प्रकाश",
    "किरण",
    "अभिलंब",
    "की",
    "ओर",
    "मुड़ती",
    "है"
  ],
  "distractors": [
    "दूर",
    "समान",
    "सीधी"
  ],
  "correct_sentence": "विरल से सघन माध्यम में जाने पर प्रकाश किरण अभिलंब की ओर मुड़ती है",
  "pronunciation_hi": "विरल से सघन माध्यम में जाने पर प्रकाश किरण अभिलंब की ओर मुड़ती है"
}$json$::jsonb,
    true
  ),
  (
    '10000023-0010-4000-8000-000000000013', 'bseb-10-sci', 'bseb-10-sci-ch10', 'Practical Mirror Selection', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2024',
    'प्रयोगशाला परिदृश्य: पटना के एक दंत चिकित्सक को मरीज के दाँत का सीधा और बड़ा प्रतिबिंब देखना है। वे कौन-सा दर्पण और किस स्थिति में उपयोग करेंगे?',
    'Lab Scenario: A dentist in Patna needs an erect, magnified view of a patient tooth. Which mirror and object position should they use?',
    NULL, NULL,
    'कौन-सा दर्पण वस्तु को बहुत पास (P और F के बीच) रखने पर सीधा और आवर्धित प्रतिबिंब बनाता है?',
    'Which mirror creates an erect magnified image when the object is held very close (between P and F)?',
    'अवतल दर्पण जब दाँत को अपने ध्रुव (P) और फोकस (F) के बीच रखता है, तो दाँत का स्पष्ट, सीधा और बड़ा आभासी प्रतिबिंब दिखाई देता है।',
    'A concave mirror held close so the tooth lies between P and F forms a clear, erect, magnified virtual image.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "RIBBON_DETECTIVE",
  "scene_title_hi": "दंत चिकित्सक का दर्पण चयन",
  "scene_title_en": "Dentist Mirror Selection Challenge",
  "prompt_hi": "मरीज के दाँत की सटीक जाँच के लिए सर्वोत्तम विकल्प चुनें:",
  "prompt_en": "Choose the best optical setup to inspect the patient tooth clearly:",
  "choices": [
    {
      "id": "c1",
      "icon": "Search",
      "label_hi": "अवतल दर्पण — दाँत को P और F के बीच रखकर",
      "label_en": "Concave mirror — tooth placed between P and F"
    },
    {
      "id": "c2",
      "icon": "FileText",
      "label_hi": "उत्तल दर्पण — दाँत को अनंत दूरी पर रखकर",
      "label_en": "Convex mirror — tooth placed far away"
    },
    {
      "id": "c3",
      "icon": "Sparkles",
      "label_hi": "समतल दर्पण — क्योंकि यह प्रतिबिंब को दोगुना बड़ा करता है",
      "label_en": "Plane mirror — because it doubles the image size"
    },
    {
      "id": "c4",
      "icon": "List",
      "label_hi": "अवतल दर्पण — दाँत को वक्रता केंद्र C से परे रखकर",
      "label_en": "Concave mirror — tooth placed beyond C"
    }
  ],
  "correct_choice_id": "c1"
}$json$::jsonb,
    true
  ),
  (
    '10000000-0010-4000-8000-000000000005', 'bseb-10-sci', 'bseb-10-sci-ch10', 'Reflection Basics', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    'प्रकाश के परावर्तन के कितने नियम हैं?',
    'How many laws of reflection of light are there?',
    $json$[{"key":"A","text_hi":"2","text_en":"2"},{"key":"B","text_hi":"1","text_en":"1"},{"key":"C","text_hi":"3","text_en":"3"},{"key":"D","text_hi":"4","text_en":"4"}]$json$::jsonb, 'A',
    'एक नियम कोण ($\angle i = \angle r$) का है और दूसरा एक ही तल का।',
    'One law equates angles ($\angle i = \angle r$) and the second states coplanarity.',
    'प्रकाश के परावर्तन के 2 नियम हैं: (1) $\angle i = \angle r$, तथा (2) आपतित किरण, परावर्तित किरण और अभिलंब एक ही तल में होते हैं।',
    'There are 2 laws of reflection: (1) $\angle i = \angle r$, and (2) incident ray, reflected ray, and normal lie in the same plane.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000000-0010-4000-8000-000000000006', 'bseb-10-sci', 'bseb-10-sci-ch10', 'Concave Mirror Image', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    'अवतल दर्पण में किसी वस्तु का वास्तविक तथा वस्तु के बराबर आकार का प्रतिबिंब प्राप्त करने के लिए वस्तु को कहाँ रखना चाहिए?',
    'Where should an object be placed in front of a concave mirror to obtain a real image of the exact same size?',
    $json$[{"key":"A","text_hi":"फोकस (F) पर","text_en":"At focus (F)"},{"key":"B","text_hi":"वक्रता केंद्र (C) पर","text_en":"At centre of curvature (C)"},{"key":"C","text_hi":"ध्रुव (P) और फोकस (F) के बीच","text_en":"Between pole (P) and focus (F)"},{"key":"D","text_hi":"अनंत पर","text_en":"At infinity"}]$json$::jsonb, 'B',
    'अवतल दर्पण तालिका की सममित मध्य स्थिति (स्थिति 3) याद करें!',
    'Recall the symmetric middle case (Case 3) of the concave mirror table!',
    'जब वस्तु वक्रता केंद्र (C) पर होती है, तो प्रतिबिंब C पर ही वास्तविक, उल्टा और ठीक वस्तु के समान आकार का बनता है।',
    'When the object is placed at C, the image forms at C itself — real, inverted, and of the exact same size.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000000-0010-4000-8000-000000000007', 'bseb-10-sci', 'bseb-10-sci-ch10', 'Power of Lens', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2022',
    'यदि किसी उत्तल लेंस की फोकस दूरी $50\text{ cm}$ है, तो उसकी क्षमता (Power) क्या होगी?',
    'If the focal length of a convex lens is $50\text{ cm}$, what is its power?',
    $json$[{"key":"A","text_hi":"+5 D","text_en":"+5 D"},{"key":"B","text_hi":"-5 D","text_en":"-5 D"},{"key":"C","text_hi":"+2 D","text_en":"+2 D"},{"key":"D","text_hi":"-2 D","text_en":"-2 D"}]$json$::jsonb, 'C',
    'सूत्र $P = 100 / f$ (cm में) लगाएँ और उत्तल लेंस का धनात्मक चिह्न ध्यान रखें।',
    'Apply $P = 100 / f$ (in cm) and remember convex lenses have positive focal length.',
    'उत्तल लेंस के लिए $f = +50\text{ cm}$। अतः $P = \frac{100}{+50} = +2\text{ D}$।',
    'For a convex lens, $f = +50\text{ cm}$. Hence $P = \frac{100}{+50} = +2\text{ D}$.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000023-0010-4000-8000-000000000014', 'bseb-10-sci', 'bseb-10-sci-ch10', 'Mirror Uses', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2021',
    'दाढ़ी बनाने (हजामती दर्पण) में किस प्रकार के दर्पण का उपयोग किया जाता है?',
    'Which type of mirror is used as a shaving mirror?',
    $json$[{"key":"A","text_hi":"समतल दर्पण","text_en":"Plane mirror"},{"key":"B","text_hi":"उत्तल दर्पण","text_en":"Convex mirror"},{"key":"C","text_hi":"बेलनाकार दर्पण","text_en":"Cylindrical mirror"},{"key":"D","text_hi":"अवतल दर्पण","text_en":"Concave mirror"}]$json$::jsonb, 'D',
    'कौन-सा दर्पण पास रखने पर चेहरे का सीधा और बड़ा प्रतिबिंब दिखाता है?',
    'Which mirror produces an upright, magnified image of a close face?',
    'चेहरे को ध्रुव P और फोकस F के बीच रखने पर अवतल दर्पण सीधा और बड़ा आभासी प्रतिबिंब बनाता है।',
    'When the face lies between Pole P and Focus F, a concave mirror creates an erect magnified virtual image.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000023-0010-4000-8000-000000000015', 'bseb-10-sci', 'bseb-10-sci-ch10', 'Focal Length Formula', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2020',
    'किसी गोलीय दर्पण की वक्रता त्रिज्या $32\text{ cm}$ है। इसकी फोकस दूरी कितनी होगी?',
    'The radius of curvature of a spherical mirror is $32\text{ cm}$. What is its focal length?',
    $json$[{"key":"A","text_hi":"16 cm","text_en":"16 cm"},{"key":"B","text_hi":"64 cm","text_en":"64 cm"},{"key":"C","text_hi":"8 cm","text_en":"8 cm"},{"key":"D","text_hi":"32 cm","text_en":"32 cm"}]$json$::jsonb, 'A',
    'फोकस दूरी वक्रता त्रिज्या की आधी होती है ($f = R/2$)।',
    'Focal length is half of the radius of curvature ($f = R/2$).',
    'सूत्र $f = R/2 = 32/2 = 16\text{ cm}$।',
    'Using $f = R/2 = 32/2 = 16\text{ cm}$.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000023-0010-4000-8000-000000000016', 'bseb-10-sci', 'bseb-10-sci-ch10', 'Refractive Index', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2023',
    'निम्नलिखित में किस पदार्थ का अपवर्तनांक सर्वाधिक होता है?',
    'Which of the following materials has the highest refractive index?',
    $json$[{"key":"A","text_hi":"जल (1.33)","text_en":"Water (1.33)"},{"key":"B","text_hi":"हीरा (2.42)","text_en":"Diamond (2.42)"},{"key":"C","text_hi":"क्राउन काँच (1.52)","text_en":"Crown glass (1.52)"},{"key":"D","text_hi":"बर्फ (1.31)","text_en":"Ice (1.31)"}]$json$::jsonb, 'B',
    'जिस पदार्थ में प्रकाश की चाल सबसे कम होती है और जो सबसे अधिक चमकता है!',
    'The sparkling substance in which light travels the slowest!',
    'हीरे का निरपेक्ष अपवर्तनांक सर्वाधिक ($n = 2.42$) होता है, जिससे इसमें प्रकाश की चाल न्यूनतम होती है।',
    'Diamond has the highest absolute refractive index ($n = 2.42$), slowing light down the most.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000023-0010-4000-8000-000000000017', 'bseb-10-sci', 'bseb-10-sci-ch10', 'Plane Mirror Magnification', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2024',
    'समतल दर्पण द्वारा उत्पन्न आवर्धन ($m$) का मान सदैव होता है:',
    'The magnification ($m$) produced by a plane mirror is always:',
    $json$[{"key":"A","text_hi":"-1","text_en":"-1"},{"key":"B","text_hi":"0","text_en":"0"},{"key":"C","text_hi":"+1","text_en":"+1"},{"key":"D","text_hi":"+2","text_en":"+2"}]$json$::jsonb, 'C',
    'समतल दर्पण सीधा (धनात्मक) तथा ठीक वस्तु के समान आकार (1) का प्रतिबिंब बनाता है।',
    'A plane mirror forms an erect (positive) image of the exact same size (1).',
    'समतल दर्पण में $h'' = h$ तथा प्रतिबिंब सीधा (आभासी) होता है, अतः $m = +h''/h = +1$।',
    'In a plane mirror $h'' = h$ and the image is virtual & erect, so $m = +1$.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000023-0010-4000-8000-000000000018', 'bseb-10-sci', 'bseb-10-sci-ch10', 'Lens Formula Numerical', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2025',
    '$20\text{ cm}$ फोकस दूरी के उत्तल लेंस के सामने $30\text{ cm}$ दूरी पर रखी वस्तु का प्रतिबिंब लेंस से कितनी दूरी पर बनेगा?',
    'An object is placed $30\text{ cm}$ in front of a convex lens of focal length $20\text{ cm}$. At what distance $v$ does the image form?',
    $json$[{"key":"A","text_hi":"-60 cm","text_en":"-60 cm"},{"key":"B","text_hi":"+12 cm","text_en":"+12 cm"},{"key":"C","text_hi":"+30 cm","text_en":"+30 cm"},{"key":"D","text_hi":"+60 cm","text_en":"+60 cm"}]$json$::jsonb, 'D',
    'लेंस सूत्र $\frac{1}{v} = \frac{1}{f} + \frac{1}{u}$ में $f = +20$ और $u = -30$ रखें।',
    'Substitute $f = +20$ and $u = -30$ in $\frac{1}{v} = \frac{1}{f} + \frac{1}{u}$.',
    '$\frac{1}{v} = \frac{1}{20} + \frac{1}{-30} = \frac{3 - 2}{60} = \frac{1}{60} \implies v = +60\text{ cm}$ (वास्तविक व उल्टा प्रतिबिंब)।',
    '$\frac{1}{v} = \frac{1}{20} - \frac{1}{30} = \frac{1}{60} \implies v = +60\text{ cm}$ (real and inverted image).',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000000-0010-4000-8000-000000000008', 'bseb-10-sci', 'bseb-10-sci-ch10', 'Mirror Formula Numerical', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2024',
    'एक अवतल दर्पण की फोकस दूरी $10\text{ cm}$ है। यदि वस्तु को दर्पण के सामने $20\text{ cm}$ पर रखा जाए, तो प्रतिबिंब की दूरी $v$ क्या होगी?',
    'The focal length of a concave mirror is $10\text{ cm}$. If an object is placed $20\text{ cm}$ in front of it, what is the image distance $v$?',
    $json$[{"key":"A","text_hi":"-10 cm","text_en":"-10 cm"},{"key":"B","text_hi":"+20 cm","text_en":"+20 cm"},{"key":"C","text_hi":"-30 cm","text_en":"-30 cm"},{"key":"D","text_hi":"-20 cm","text_en":"-20 cm"}]$json$::jsonb, 'D',
    'ध्यान दें कि $20\text{ cm} = 2f = R$ है, अर्थात् वस्तु वक्रता केंद्र $C$ पर है।',
    'Notice $20\text{ cm} = 2f = R$, meaning the object sits right at C.',
    '$f = -10\text{ cm},\ u = -20\text{ cm}$। सूत्र $\frac{1}{v} = \frac{1}{f} - \frac{1}{u} = \frac{1}{-10} - \frac{1}{-20} = -\frac{1}{20} \implies v = -20\text{ cm}$।',
    '$f = -10\text{ cm},\ u = -20\text{ cm}$. Using $\frac{1}{v} = -\frac{1}{10} + \frac{1}{20} = -\frac{1}{20} \implies v = -20\text{ cm}$.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000000-0010-4000-8000-000000000009', 'bseb-10-sci', 'bseb-10-sci-ch10', 'Refractive Index Speed', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2023',
    'प्रकाश हवा से काँच ($n = 1.50$) में प्रवेश करता है। काँच में प्रकाश की चाल कितनी होगी? ($c = 3 \times 10^8\text{ m/s}$)',
    'Light enters from air into glass ($n = 1.50$). What is the speed of light in glass? ($c = 3 \times 10^8\text{ m/s}$)',
    $json$[{"key":"A","text_hi":"2.0 × 10⁸ m/s","text_en":"2.0 × 10⁸ m/s"},{"key":"B","text_hi":"1.5 × 10⁸ m/s","text_en":"1.5 × 10⁸ m/s"},{"key":"C","text_hi":"3.0 × 10⁸ m/s","text_en":"3.0 × 10⁸ m/s"},{"key":"D","text_hi":"4.5 × 10⁸ m/s","text_en":"4.5 × 10⁸ m/s"}]$json$::jsonb, 'A',
    'सूत्र $v = c / n$ का उपयोग करें।',
    'Use the formula $v = c / n$.',
    '$v = \frac{c}{n} = \frac{3 \times 10^8}{1.50} = 2.0 \times 10^8\text{ m/s}$।',
    '$v = \frac{c}{n} = \frac{3 \times 10^8}{1.50} = 2.0 \times 10^8\text{ m/s}$.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000023-0010-4000-8000-000000000019', 'bseb-10-sci', 'bseb-10-sci-ch10', 'Power of Concave Lens', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2022',
    'एक लेंस की क्षमता $-2.5\text{ D}$ है। इसकी फोकस दूरी और प्रकृति क्या होगी?',
    'A lens has power $-2.5\text{ D}$. What are its focal length and nature?',
    $json$[{"key":"A","text_hi":"+40 cm, उत्तल लेंस","text_en":"+40 cm, Convex lens"},{"key":"B","text_hi":"-40 cm, अवतल लेंस","text_en":"-40 cm, Concave lens"},{"key":"C","text_hi":"-25 cm, अवतल लेंस","text_en":"-25 cm, Concave lens"},{"key":"D","text_hi":"+25 cm, उत्तल लेंस","text_en":"+25 cm, Convex lens"}]$json$::jsonb, 'B',
    '$f = 100 / P$ (cm में) निकालें और ऋणात्मक चिह्न से लेंस पहचानें।',
    'Compute $f = 100 / P$ (in cm) and identify the lens from its minus sign.',
    '$f = \frac{100}{-2.5} = -40\text{ cm}$। ऋणात्मक फोकस दूरी के कारण यह अवतल लेंस है।',
    '$f = \frac{100}{-2.5} = -40\text{ cm}$. Negative focal length confirms a concave lens.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000023-0010-4000-8000-000000000020', 'bseb-10-sci', 'bseb-10-sci-ch10', 'Convex Mirror Nature', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2025',
    'वस्तु की किसी भी स्थिति के लिए उत्तल दर्पण द्वारा बना प्रतिबिंब सदैव होता है:',
    'For any position of an object, the image formed by a convex mirror is always:',
    $json$[{"key":"A","text_hi":"वास्तविक, उल्टा और छोटा","text_en":"Real, inverted and diminished"},{"key":"B","text_hi":"आभासी, सीधा और वस्तु से बड़ा","text_en":"Virtual, erect and magnified"},{"key":"C","text_hi":"आभासी, सीधा और वस्तु से छोटा","text_en":"Virtual, erect and diminished"},{"key":"D","text_hi":"वास्तविक, सीधा और समान आकार","text_en":"Real, erect and same size"}]$json$::jsonb, 'C',
    'मोटरसाइकिल के साइड मिरर में पीछे के ट्रक कैसे दिखते हैं?',
    'How do trucks behind look in a motorcycle side mirror?',
    'उत्तल दर्पण अपसारी प्रकृति का होता है; यह वस्तु की हर स्थिति के लिए ध्रुव और फोकस के बीच आभासी, सीधा और छोटा प्रतिबिंब बनाता है।',
    'A convex mirror diverges rays and always forms a virtual, erect, and diminished image between P and F behind the mirror.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000000-0010-4000-8000-000000000010', 'bseb-10-sci', 'bseb-10-sci-ch10', 'Uses of Convex Mirror', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2023',
    'हम वाहनों में उत्तल दर्पण को पश्च-दृश्य (Side Mirror) दर्पण के रूप में वरीयता क्यों देते हैं?',
    'Why do we prefer a convex mirror as a rear-view mirror in vehicles?',
    NULL, NULL,
    'दो मुख्य कारण लिखें: प्रतिबिंब की प्रकृति और दृष्टि-क्षेत्र।',
    'State two crisp reasons: nature of the image and field of view.',
    NULL,
    NULL,
    'वाहनों में उत्तल दर्पण को पश्च-दृश्य दर्पण के रूप में निम्नलिखित दो कारणों से वरीयता दी जाती है:
1. यह वस्तु की हर स्थिति के लिए सदैव **सीधा (Erect)** तथा वस्तु से **छोटा (Diminished)** प्रतिबिंब बनाता है।
2. बाहर की ओर वक्रित होने के कारण इसका **दृष्टि-क्षेत्र (Field of View) बहुत विस्तृत** होता है, जिससे चालक पीछे की पूरी सड़क और दूर से आते वाहनों को सुरक्षित रूप से देख पाता है।',
    'A convex mirror is preferred as a rear-view mirror in vehicles for two reasons:
1. It always forms an **erect** and **diminished** image of traffic behind.
2. Being curved outward, it offers a **much wider field of view**, allowing the driver to monitor a large area of the road safely.',
    $json$[{"cue_hi":"सदैव सीधा और छोटा प्रतिबिंब","cue_en":"Always erect & diminished image"},{"cue_hi":"विस्तृत दृष्टि-क्षेत्र (Wide field of view)","cue_en":"Much wider field of view"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"सदैव सीधा व छोटा प्रतिबिंब बनने का उल्लेख","criterion_en":"Mentions always erect and diminished image"},{"step_no":2,"marks":1,"criterion_hi":"बाहर वक्रित होने के कारण विस्तृत दृष्टि-क्षेत्र का उल्लेख","criterion_en":"Mentions wider field of view due to outward curvature"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000000-0010-4000-8000-000000000011', 'bseb-10-sci', 'bseb-10-sci-ch10', 'Mirror Formula 5M Numerical', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2024',
    '$4.0\text{ cm}$ ऊँचाई की कोई वस्तु $15.0\text{ cm}$ फोकस दूरी वाले अवतल दर्पण से $25.0\text{ cm}$ की दूरी पर रखी है। दर्पण से कितनी दूरी पर पर्दा रखा जाए कि स्पष्ट प्रतिबिंब बने? प्रतिबिंब की प्रकृति तथा ऊँचाई ज्ञात करें।',
    'An object $4.0\text{ cm}$ in size is placed $25.0\text{ cm}$ in front of a concave mirror of focal length $15.0\text{ cm}$. At what distance should a screen be placed to get a sharp image? Find the nature and height of the image.',
    NULL, NULL,
    'पहले चिह्न परिपाटी सहित $h, u, f$ लिखें, फिर दर्पण सूत्र से $v$ और आवर्धन सूत्र से $h''$ निकालें।',
    'List $h, u, f$ with signs first, then compute $v$ via mirror formula and $h''$ via magnification.',
    NULL,
    NULL,
    '**चरण 1: दिया है (नई कार्तीय चिह्न परिपाटी सहित)**
- वस्तु की ऊँचाई $h = +4.0\text{ cm}$
- वस्तु की दूरी $u = -25.0\text{ cm}$
- अवतल दर्पण की फोकस दूरी $f = -15.0\text{ cm}$

**चरण 2: दर्पण सूत्र से प्रतिबिंब की दूरी $v$ की गणना**
$$\frac{1}{v} + \frac{1}{u} = \frac{1}{f} \implies \frac{1}{v} = \frac{1}{f} - \frac{1}{u}$$
$$\frac{1}{v} = \frac{1}{-15} - \frac{1}{-25} = -\frac{1}{15} + \frac{1}{25} = \frac{-5 + 3}{75} = -\frac{2}{75}$$
$$v = -37.5\text{ cm}$$
अतः स्पष्ट प्रतिबिंब के लिए पर्दे को दर्पण के सामने **$37.5\text{ cm}$** की दूरी पर रखना चाहिए।

**चरण 3: आवर्धन सूत्र से प्रतिबिंब की ऊँचाई $h''$**
$$m = \frac{h''}{h} = -\frac{v}{u} \implies h'' = -\frac{v \cdot h}{u} = -\frac{(-37.5)(+4.0)}{-25.0} = -6.0\text{ cm}$$

**चरण 4: प्रकृति व किरण आरेख निष्कर्ष**
चूँकि $v$ और $h''$ दोनों ऋणात्मक हैं तथा $|h''| > h$, अतः प्रतिबिंब **वास्तविक, उल्टा** तथा **$6.0\text{ cm}$** ऊँचा (आवर्धित) दर्पण के सामने $C$ के परे बनेगा।',
    '**Step 1: Given (with Cartesian Sign Convention)**
- Object height $h = +4.0\text{ cm}$
- Object distance $u = -25.0\text{ cm}$
- Focal length of concave mirror $f = -15.0\text{ cm}$

**Step 2: Calculate image distance $v$ using Mirror Formula**
$$\frac{1}{v} + \frac{1}{u} = \frac{1}{f} \implies \frac{1}{v} = \frac{1}{-15} - \frac{1}{-25} = \frac{-5 + 3}{75} = -\frac{2}{75} \implies v = -37.5\text{ cm}$$
Thus, the screen must be placed **$37.5\text{ cm}$ in front** of the mirror.

**Step 3: Calculate image height $h''$ using Magnification Formula**
$$m = \frac{h''}{h} = -\frac{v}{u} \implies h'' = -\frac{(-37.5)(+4.0)}{-25.0} = -6.0\text{ cm}$$

**Step 4: Nature & Ray Diagram Conclusion**
Both $v$ and $h''$ are negative and $|h''| > h$, so the image is **real, inverted**, and **enlarged ($6.0\text{ cm}$ tall)** formed beyond $C$ in front of the mirror.',
    $json$[{"cue_hi":"Given में u = -25, f = -15 (दोनों ऋण)","cue_en":"Write u = -25, f = -15 (both negative)"},{"cue_hi":"15 और 25 का LCM = 75 -> v = -37.5 cm","cue_en":"LCM of 15 and 25 is 75 -> v = -37.5 cm"},{"cue_hi":"h' = -6.0 cm -> वास्तविक, उल्टा व बड़ा","cue_en":"h' = -6.0 cm -> real, inverted & enlarged"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"सही चिह्न परिपाटी सहित Given मान (h, u, f) लिखना","criterion_en":"Lists Given values (h, u, f) with accurate Cartesian signs"},{"step_no":2,"marks":1.5,"criterion_hi":"दर्पण सूत्र लिखकर v = -37.5 cm की सटीक गणना","criterion_en":"States mirror formula and computes v = -37.5 cm accurately"},{"step_no":3,"marks":1.5,"criterion_hi":"आवर्धन सूत्र से h' = -6.0 cm निकालना","criterion_en":"Computes image height h' = -6.0 cm using magnification formula"},{"step_no":4,"marks":1,"criterion_hi":"पर्दे की स्थिति व प्रतिबिंब की प्रकृति (वास्तविक, उल्टा, आवर्धित) स्पष्ट लिखना","criterion_en":"States screen position and real, inverted, enlarged image nature"}]$json$::jsonb,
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
-- CHAPTER 11: BSEB-10-SCI-CH11 — The Human Eye and the Colourful World
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-sci-ch11',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: मानव नेत्र तथा रंगबिरंगा संसार",
  "title_en": "30-Second Mindmap: The Human Eye and the Colourful World",
  "read_time_seconds": 30,
  "central_node": {
    "id": "sci11-root",
    "label_hi": "मानव नेत्र व प्रकाशिक घटनाएँ",
    "label_en": "Human Eye & Optical Phenomena",
    "subtitle_hi": "निकट बिंदु = 25 cm · दूर बिंदु = अनंत · BSEB 7 अंक",
    "subtitle_en": "Near point = 25 cm · Far point = Infinity · BSEB 7 Marks"
  },
  "branches": [
    {
      "id": "sci11-b1",
      "label_hi": "1. मानव नेत्र की संरचना",
      "label_en": "1. Human Eye Anatomy",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "sci11-b1a",
          "label_hi": "कॉर्निया, परितारिका (Iris), पुतली (Pupil) व क्रिस्टलीय उत्तल लेंस",
          "label_en": "Cornea, Iris, Pupil & Crystalline Convex Lens"
        },
        {
          "id": "sci11-b1b",
          "label_hi": "रेटिना (दृष्टिपटल): वास्तविक व उल्टा प्रतिबिंब; पक्ष्माभी पेशियाँ (समंजन)",
          "label_en": "Retina: real & inverted image; Ciliary muscles (accommodation)"
        }
      ]
    },
    {
      "id": "sci11-b2",
      "label_hi": "2. दृष्टि दोष व लेंस निवारण",
      "label_en": "2. Vision Defects & Lenses",
      "color": "#059669",
      "formula_latex": "P = \\frac{1}{f(\\text{m})} = \\frac{100}{f(\\text{cm})}",
      "children": [
        {
          "id": "sci11-b2a",
          "label_hi": "निकट-दृष्टि दोष (Myopia) -> अवतल लेंस (−P)",
          "label_en": "Myopia (Near-sightedness) -> Concave lens (−P)"
        },
        {
          "id": "sci11-b2b",
          "label_hi": "दीर्घ-दृष्टि दोष (Hypermetropia) -> उत्तल लेंस (+P); जरा -> द्विफोकसी",
          "label_en": "Hypermetropia -> Convex lens (+P); Presbyopia -> Bifocal lens"
        }
      ]
    },
    {
      "id": "sci11-b3",
      "label_hi": "3. प्रिज्म व वर्ण विक्षेपण",
      "label_en": "3. Prism & Dispersion",
      "color": "#D97706",
      "children": [
        {
          "id": "sci11-b3a",
          "label_hi": "श्वेत प्रकाश -> 7 रंग (VIBGYOR / बैजानीहपीनाला)",
          "label_en": "White light -> 7 colours (VIBGYOR spectrum)"
        },
        {
          "id": "sci11-b3b",
          "label_hi": "लाल: सर्वाधिक तरंगदैर्घ्य, न्यूनतम विचलन; बैंगनी: सर्वाधिक विचलन",
          "label_en": "Red: longest wavelength, least deviation; Violet: maximum deviation"
        }
      ]
    },
    {
      "id": "sci11-b4",
      "label_hi": "4. वायुमंडलीय अपवर्तन व प्रकीर्णन",
      "label_en": "4. Atmospheric Refraction & Scattering",
      "color": "#7C3AED",
      "children": [
        {
          "id": "sci11-b4a",
          "label_hi": "अपवर्तन: तारों का टिमटिमाना, अग्रिम सूर्योदय (+2 min) व विलंबित सूर्यास्त (+2 min)",
          "label_en": "Refraction: twinkling of stars, 2 min early sunrise & 2 min delayed sunset"
        },
        {
          "id": "sci11-b4b",
          "label_hi": "प्रकीर्णन (टिंडल प्रभाव): आकाश का नीला रंग, सूर्योदय/सूर्यास्त पर लाल सूर्य",
          "label_en": "Scattering (Tyndall): blue sky, reddish sun at sunrise/sunset"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "sci11-sec1",
    "order": 1,
    "heading_hi": "1. मानव नेत्र की संरचना और समंजन क्षमता (कैमरे से तुलना)",
    "heading_en": "1. Structure of the Human Eye & Power of Accommodation",
    "analogy_hi": "आपकी आँख दुनिया का सबसे उन्नत ऑटो-फोकस स्मार्टफोन कैमरा है! जैसे कैमरे में **शटर** रोशनी नियंत्रित करता है, आँख में **परितारिका (Iris)** पुतली को छोटा-बड़ा करती है। कैमरे के सेंसर की जगह आँख में **रेटिना (दृष्टिपटल)** है, और **पक्ष्माभी पेशियाँ (Ciliary Muscles)** बिना किसी बटन के 1 सेकंड से कम समय में लेंस की फोकस दूरी बदल लेती हैं!",
    "analogy_en": "Your eye is the world most advanced auto-focus smartphone camera! Just as a camera aperture controls light, the **Iris** adjusts the **Pupil** size. Instead of an electronic sensor, the eye has a **Retina**, and **Ciliary Muscles** adjust the lens focal length automatically in fractions of a second!",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "मानव नेत्र की आंतरिक संरचना (BSEB 5-अंकीय नामांकित चित्र)",
      "title_en": "Internal Structure of the Human Eye (BSEB 5-Mark Diagram)",
      "caption_hi": "प्रकाश कॉर्निया और पुतली से होकर क्रिस्टलीय उत्तल लेंस से अपवर्तित होता है तथा रेटिना पर वास्तविक व उल्टा प्रतिबिंब बनाता है।",
      "caption_en": "Light enters through the cornea and pupil, refracts via the crystalline convex lens, and forms a real, inverted image on the retina.",
      "viewBox": "0 0 640 280",
      "elements": [
        {
          "kind": "circle",
          "cx": 310,
          "cy": 140,
          "r": 105,
          "fill": "#EFF6FF",
          "stroke": "#1E3A8A",
          "strokeWidth": 3
        },
        {
          "kind": "path",
          "d": "M 218 85 Q 175 140 218 195",
          "fill": "#DBEAFE",
          "stroke": "#2563EB",
          "strokeWidth": 3.5
        },
        {
          "kind": "line",
          "x1": 230,
          "y1": 86,
          "x2": 230,
          "y2": 118,
          "stroke": "#92400E",
          "strokeWidth": 6
        },
        {
          "kind": "line",
          "x1": 230,
          "y1": 162,
          "x2": 230,
          "y2": 194,
          "stroke": "#92400E",
          "strokeWidth": 6
        },
        {
          "kind": "ellipse",
          "cx": 256,
          "cy": 140,
          "rx": 14,
          "ry": 34,
          "fill": "#BFDBFE",
          "stroke": "#1D4ED8",
          "strokeWidth": 2.5
        },
        {
          "kind": "path",
          "d": "M 395 75 Q 420 140 395 205",
          "fill": "none",
          "stroke": "#DC2626",
          "strokeWidth": 4
        },
        {
          "kind": "rect",
          "x": 410,
          "y": 126,
          "width": 75,
          "height": 28,
          "rx": 6,
          "fill": "#FDE68A",
          "stroke": "#D97706",
          "strokeWidth": 2
        },
        {
          "kind": "arrow",
          "x1": 95,
          "y1": 120,
          "x2": 245,
          "y2": 124,
          "stroke": "#059669",
          "strokeWidth": 2
        },
        {
          "kind": "arrow",
          "x1": 266,
          "y1": 124,
          "x2": 405,
          "y2": 140,
          "stroke": "#059669",
          "strokeWidth": 2
        },
        {
          "kind": "arrow",
          "x1": 95,
          "y1": 160,
          "x2": 245,
          "y2": 156,
          "stroke": "#059669",
          "strokeWidth": 2
        },
        {
          "kind": "arrow",
          "x1": 266,
          "y1": 156,
          "x2": 405,
          "y2": 140,
          "stroke": "#059669",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 155,
          "y": 65,
          "text_hi": "कॉर्निया (स्वच्छ मंडल)",
          "text_en": "Cornea",
          "fill": "#2563EB",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 165,
          "y": 222,
          "text_hi": "परितारिका व पुतली",
          "text_en": "Iris & Pupil",
          "fill": "#92400E",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 265,
          "y": 26,
          "text_hi": "क्रिस्टलीय लेंस व पक्ष्माभी पेशियाँ",
          "text_en": "Crystalline Lens & Ciliary Muscles",
          "fill": "#1D4ED8",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 468,
          "y": 68,
          "text_hi": "रेटिना (दृष्टिपटल)",
          "text_en": "Retina",
          "fill": "#DC2626",
          "fontSize": 13,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "label",
          "x": 495,
          "y": 145,
          "text_hi": "दृक् तंत्रिका (Optic Nerve)",
          "text_en": "Optic Nerve",
          "fill": "#B45309",
          "fontSize": 12,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "label",
          "x": 325,
          "y": 264,
          "text_hi": "नेत्र गोलक व्यास ≈ 2.3 cm",
          "text_en": "Eyeball diameter ≈ 2.3 cm",
          "fill": "#334155",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        }
      ]
    },
    "concept_md_hi": "### मानव नेत्र के प्रमुख भाग व कार्य\n1. **कॉर्निया (स्वच्छ मंडल):** आँख का सबसे बाहरी पारदर्शी उभरा भाग; प्रकाश किरणों का अधिकांश अपवर्तन यहीं होता है।\n2. **परितारिका (Iris) व पुतली (Pupil):** परितारिका पुतली के आकार को नियंत्रित करती है। तेज धूप में पुतली सिकुड़ती है और अँधेरे कमरे में फैलती है।\n3. **अभिनेत्र (क्रिस्टलीय) लेंस:** रेशेदार जेली जैसा उत्तल लेंस जो रेटिना पर **वास्तविक एवं उल्टा** प्रतिबिंब बनाता है।\n4. **रेटिना (दृष्टिपटल):** प्रकाश-सुग्राही कोशिकाओं (शंकु = रंग पहचान, शलाका = मंद प्रकाश) वाला पर्दा जो विद्युत सिग्नल दृक् तंत्रिका से मस्तिष्क तक भेजता है।\n5. **पक्ष्माभी पेशियाँ (Ciliary Muscles):** लेंस की वक्रता बदलकर फोकस दूरी समायोजित करती हैं।\n\n### समंजन क्षमता व दृष्टि परास\n- **समंजन क्षमता (Power of Accommodation):** अभिनेत्र लेंस की वह क्षमता जिसके द्वारा वह अपनी फोकस दूरी को समायोजित कर दूर व पास दोनों की वस्तुएँ स्पष्ट देख सकता है।\n- सामान्य स्वस्थ आँख का **स्पष्ट दर्शन की न्यूनतम दूरी (निकट बिंदु)** $= 25\\text{ cm}$ तथा **दूर बिंदु** $= \\infty$ (अनंत) होता है।",
    "concept_md_en": "### Key Parts of the Human Eye & Their Functions\n1. **Cornea:** Transparent front bulge where most refraction of incoming light occurs.\n2. **Iris & Pupil:** The iris regulates pupil diameter — contracting in bright sunlight and dilating in dim light.\n3. **Crystalline Lens:** Flexible jelly-like convex lens that focuses a **real and inverted** image on the retina.\n4. **Retina:** Light-sensitive screen containing cones (colour vision) and rods (dim light) that sends electrical impulses via the optic nerve to the brain.\n5. **Ciliary Muscles:** Modify lens curvature to change focal length.\n\n### Power of Accommodation & Range of Vision\n- **Power of Accommodation:** Ability of the eye lens to adjust its focal length so both distant and nearby objects stay in sharp focus.\n- For a normal young adult eye, the **least distance of distinct vision (near point)** is $25\\text{ cm}$ and the **far point** is infinity ($\\infty$).",
    "exam_tip_hi": "BSEB का हर साल आने वाला MCQ: \"सामान्य नेत्र के लिए स्पष्ट दर्शन की न्यूनतम दूरी कितनी होती है?\" → **25 cm** (ध्यान रखें: 25 m नहीं, 25 cm टिक करें!)।",
    "exam_tip_en": "Guaranteed BSEB MCQ: \"Least distance of distinct vision for a normal eye?\" -> **25 cm** (watch out for the 25 m distractor trap!).",
    "glossary_terms": [
      {
        "term_hi": "समंजन क्षमता",
        "term_en": "Power of Accommodation",
        "pronunciation_hi": "पावर ऑफ अकोमोडेशन",
        "definition_hi": "अभिनेत्र लेंस द्वारा अपनी फोकस दूरी को स्वतः समायोजित करने की क्षमता।",
        "definition_en": "Ability of the eye lens to adjust its focal length automatically for near and far objects."
      },
      {
        "term_hi": "दृष्टिपटल (रेटिना)",
        "term_en": "Retina",
        "pronunciation_hi": "रेटिना",
        "definition_hi": "नेत्र का आंतरिक प्रकाश-सुग्राही पर्दा जिस पर वस्तु का वास्तविक व उल्टा प्रतिबिंब बनता है।",
        "definition_en": "Light-sensitive inner membrane of the eye where the real, inverted image is formed."
      }
    ],
    "quick_check": {
      "q_hi": "मानव नेत्र के किस भाग पर किसी वस्तु का प्रतिबिंब बनता है और उसकी प्रकृति कैसी होती है?",
      "q_en": "On which part of the human eye is an image formed, and what is its nature?",
      "answer_hi": "प्रतिबिंब **रेटिना (दृष्टिपटल)** पर बनता है और यह **वास्तविक एवं उल्टा** होता है (मस्तिष्क इसे सीधा अनुभव करता है)।",
      "answer_en": "The image forms on the **Retina** and is **real and inverted** (the brain interprets it upright)."
    }
  },
  {
    "id": "sci11-sec2",
    "order": 2,
    "heading_hi": "2. दृष्टि दोष (निकट, दीर्घ व जरा-दूरदृष्टिता) तथा लेंस निवारण",
    "heading_en": "2. Defects of Vision (Myopia, Hypermetropia, Presbyopia) & Correction",
    "analogy_hi": "कक्षा की पिछली बेंच पर बैठा छात्र यदि ब्लैकबोर्ड साफ नहीं पढ़ पाता पर अपनी कॉपी साफ पढ़ता है, तो उसे **निकट-दृष्टि दोष (Myopia)** है — नाम में उल्टा भ्रम न रखें! \"निकट-दृष्टि\" मतलब निकट का साफ दिखता है, दूर का धुँधला। दादाजी को अखबार दूर करके पढ़ना पड़ता है — वह **दीर्घ-दृष्टि दोष** या **जरा-दूरदृष्टिता** है।",
    "analogy_en": "A back-bench student who reads their notebook easily but sees the blackboard blurry has **Myopia (Near-sightedness)** — never confuse the name! \"Near-sighted\" means near objects are clear while distant objects are blurry. A grandfather holding the newspaper far away has **Hypermetropia** or **Presbyopia**.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "तीनों प्रमुख दृष्टि दोष — कारण, प्रतिबिंब स्थिति और निवारण लेंस",
      "title_en": "Three Major Vision Defects — Causes, Image Position & Corrective Lens",
      "headers_hi": [
        "दृष्टि दोष",
        "क्या दिखता / नहीं दिखता",
        "मुख्य कारण व प्रतिबिंब स्थिति",
        "निवारण (चश्मा लेंस)"
      ],
      "headers_en": [
        "Vision Defect",
        "Symptom",
        "Cause & Image Position",
        "Correction Lens"
      ],
      "rows": [
        {
          "cells_hi": [
            "निकट-दृष्टि दोष (Myopia)",
            "निकट स्पष्ट, दूर धुँधला",
            "लेंस की वक्रता बढ़ना या नेत्र गोलक लंबा होना; प्रतिबिंब रेटिना से पहले बनता है",
            "उपयुक्त क्षमता का अवतल लेंस (−P)"
          ],
          "cells_en": [
            "Myopia (Near-sightedness)",
            "Near clear, far blurry",
            "Excessive lens curvature or elongated eyeball; image forms in front of retina",
            "Concave lens of suitable power (−P)"
          ]
        },
        {
          "cells_hi": [
            "दीर्घ-दृष्टि दोष (Hypermetropia)",
            "दूर स्पष्ट, निकट (25 cm) धुँधला",
            "लेंस की फोकस दूरी अधिक या नेत्र गोलक छोटा; प्रतिबिंब रेटिना के पीछे बनता है",
            "उपयुक्त क्षमता का उत्तल लेंस (+P)"
          ],
          "cells_en": [
            "Hypermetropia (Far-sightedness)",
            "Far clear, near (25 cm) blurry",
            "Long focal length or short eyeball; image forms behind the retina",
            "Convex lens of suitable power (+P)"
          ]
        },
        {
          "cells_hi": [
            "जरा-दूरदृष्टिता (Presbyopia)",
            "बुढ़ापे में दूर व पास दोनों में कठिनाई",
            "पक्ष्माभी पेशियों का दुर्बल होना व लेंस का लचीलापन कम होना",
            "द्विफोकसी लेंस (ऊपर अवतल, नीचे उत्तल)"
          ],
          "cells_en": [
            "Presbyopia",
            "Difficulty seeing near (and often far) in old age",
            "Weakening of ciliary muscles and reduced lens flexibility",
            "Bifocal lens (upper concave, lower convex)"
          ]
        },
        {
          "cells_hi": [
            "मोतियाबिंद (Cataract)",
            "दृष्टि दूधिया व धुँधली होना",
            "अधिक आयु में क्रिस्टलीय लेंस पर दूधिया परत जमना",
            "शल्य चिकित्सा (Surgery) द्वारा उपचार"
          ],
          "cells_en": [
            "Cataract",
            "Cloudy, milky vision",
            "Crystalline lens becomes milky and cloudy in old age",
            "Cataract eye surgery"
          ]
        }
      ]
    },
    "concept_md_hi": "### दृष्टि दोष पर आधारित BSEB संख्यात्मक हल करने की अचूक ट्रिक\n\n**1. निकट-दृष्टि दोष (Myopia) न्यूमेरिकल:**\nयदि किसी व्यक्ति का दूर बिंदु $80\\text{ cm}$ है, तो अनंत ($u = -\\infty$) की वस्तु देखने के लिए प्रतिबिंब $v = -80\\text{ cm}$ पर बनना चाहिए:\n$$\\frac{1}{f} = \\frac{1}{v} - \\frac{1}{u} = \\frac{1}{-80} - \\frac{1}{-\\infty} = -\\frac{1}{80} \\implies f = -80\\text{ cm} = -0.8\\text{ m}$$\n$$P = \\frac{1}{f} = \\frac{1}{-0.8} = -1.25\\text{ D} \\quad (\\text{Concave Lens})$$\n\n**2. दीर्घ-दृष्टि दोष (Hypermetropia) न्यूमेरिकल:**\nयदि किसी व्यक्ति का निकट बिंदु $1\\text{ m} = 100\\text{ cm}$ है, तो $u = -25\\text{ cm}$ की पुस्तक पढ़ने के लिए प्रतिबिंब $v = -100\\text{ cm}$ पर बनना चाहिए:\n$$\\frac{1}{f} = \\frac{1}{-100} - \\frac{1}{-25} = \\frac{-1 + 4}{100} = \\frac{3}{100} \\implies f = +\\frac{100}{3}\\text{ cm} = +\\frac{1}{3}\\text{ m}$$\n$$P = \\frac{1}{f} = +3.0\\text{ D} \\quad (\\text{Convex Lens})$$",
    "concept_md_en": "### Foolproof Method for Vision Defect Numericals\n\n**1. Myopia Numerical:**\nFar point is $80\\text{ cm}$. To see objects at infinity ($u = -\\infty$), the lens must form a virtual image at $v = -80\\text{ cm}$:\n$$\\frac{1}{f} = \\frac{1}{-80} - \\frac{1}{-\\infty} = -\\frac{1}{80} \\implies f = -80\\text{ cm} = -0.8\\text{ m}$$\n$$P = \\frac{1}{-0.8} = -1.25\\text{ D} \\quad (\\text{Concave Lens})$$\n\n**2. Hypermetropia Numerical:**\nNear point is $1\\text{ m} = 100\\text{ cm}$. To read a book at $u = -25\\text{ cm}$, the image must form at $v = -100\\text{ cm}$:\n$$\\frac{1}{f} = \\frac{1}{-100} - \\frac{1}{-25} = \\frac{-1 + 4}{100} = \\frac{3}{100} \\implies f = +\\frac{1}{3}\\text{ m}$$\n$$P = +3.0\\text{ D} \\quad (\\text{Convex Lens})$$",
    "exam_tip_hi": "याद रखने की धांसू ट्रिक: **नि-अ** (निकट-दृष्टि = अवतल लेंस, 3 अक्षर = 4 अक्षर) और **दी-उ** (दीर्घ-दृष्टि = उत्तल लेंस, 2 अक्षर = 3 अक्षर)! कभी उल्टा नहीं होगा।",
    "exam_tip_en": "Easy mnemonic: **Myopia** is fixed by **Concave** (negative power); **Hypermetropia** is fixed by **Convex** (positive power).",
    "glossary_terms": [
      {
        "term_hi": "निकट-दृष्टि दोष",
        "term_en": "Myopia",
        "pronunciation_hi": "मायोपिया",
        "definition_hi": "वह दोष जिसमें पास की वस्तु स्पष्ट पर दूर की वस्तु धुँधली दिखती है; अवतल लेंस से ठीक होता है।",
        "definition_en": "Defect where nearby objects are clear but distant objects look blurred; corrected by concave lens."
      },
      {
        "term_hi": "द्विफोकसी लेंस",
        "term_en": "Bifocal Lens",
        "pronunciation_hi": "बाईफोकल लेंस",
        "definition_hi": "जरा-दूरदृष्टिता के लिए प्रयुक्त चश्मा जिसमें ऊपरी भाग अवतल (दूर के लिए) और निचला भाग उत्तल (पढ़ने के लिए) होता है।",
        "definition_en": "Spectacle lens for presbyopia combining an upper concave part (distance) and lower convex part (reading)."
      }
    ],
    "quick_check": {
      "q_hi": "एक छात्र को अंतिम पंक्ति से श्यामपट्ट पढ़ने में कठिनाई होती है। उसे कौन-सा दोष है और किस लेंस से ठीक होगा?",
      "q_en": "A student sitting in the last row cannot read the blackboard clearly. Name the defect and corrective lens.",
      "answer_hi": "उसे **निकट-दृष्टि दोष (Myopia)** है, जिसका निवारण **अवतल लेंस** के चश्मे से किया जाएगा।",
      "answer_en": "The student has **Myopia (near-sightedness)**, corrected using a **concave lens**."
    }
  },
  {
    "id": "sci11-sec3",
    "order": 3,
    "heading_hi": "3. काँच के प्रिज्म से प्रकाश का अपवर्तन, वर्ण विक्षेपण व इंद्रधनुष",
    "heading_en": "3. Refraction & Dispersion Through a Glass Prism & Rainbow Formation",
    "analogy_hi": "बरसात के बाद शाम को जब सूरज आपकी पीठ के पीछे होता है और सामने हल्की फुहारें होती हैं, तो आसमान में सतरंगी **इंद्रधनुष (Rainbow)** चमक उठता है! बारिश की हर नन्ही बूँद एक छोटे काँच के **प्रिज्म** जैसा काम करके सफेद धूप को 7 रंगों में बाँट देती है।",
    "analogy_en": "After a monsoon shower in Bihar, when the Sun is behind your back and fine raindrops float ahead, a vivid 7-colour **Rainbow** arches across the sky! Every tiny water droplet acts like a microscopic **glass prism** splitting white sunlight into 7 colours.",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "काँच के प्रिज्म द्वारा श्वेत प्रकाश का वर्ण विक्षेपण (VIBGYOR)",
      "title_en": "Dispersion of White Light by a Glass Prism (VIBGYOR)",
      "caption_hi": "लाल रंग (Red) सबसे कम मुड़ता है क्योंकि इसकी तरंगदैर्घ्य सर्वाधिक होती है। बैंगनी रंग (Violet) सबसे अधिक मुड़ता है।",
      "caption_en": "Red light bends the least because it has the longest wavelength. Violet light bends the most because it has the shortest wavelength.",
      "viewBox": "0 0 640 270",
      "elements": [
        {
          "kind": "polygon",
          "points": "290,45 190,225 390,225",
          "fill": "#EFF6FF",
          "stroke": "#1E3A8A",
          "strokeWidth": 3
        },
        {
          "kind": "arrow",
          "x1": 55,
          "y1": 165,
          "x2": 230,
          "y2": 145,
          "stroke": "#475569",
          "strokeWidth": 3.5
        },
        {
          "kind": "line",
          "x1": 230,
          "y1": 145,
          "x2": 342,
          "y2": 138,
          "stroke": "#DC2626",
          "strokeWidth": 2.5
        },
        {
          "kind": "line",
          "x1": 230,
          "y1": 145,
          "x2": 350,
          "y2": 152,
          "stroke": "#D97706",
          "strokeWidth": 2
        },
        {
          "kind": "line",
          "x1": 230,
          "y1": 145,
          "x2": 358,
          "y2": 166,
          "stroke": "#059669",
          "strokeWidth": 2
        },
        {
          "kind": "line",
          "x1": 230,
          "y1": 145,
          "x2": 368,
          "y2": 185,
          "stroke": "#7C3AED",
          "strokeWidth": 2.5
        },
        {
          "kind": "arrow",
          "x1": 342,
          "y1": 138,
          "x2": 520,
          "y2": 115,
          "stroke": "#DC2626",
          "strokeWidth": 2.8
        },
        {
          "kind": "arrow",
          "x1": 350,
          "y1": 152,
          "x2": 520,
          "y2": 148,
          "stroke": "#D97706",
          "strokeWidth": 2.2
        },
        {
          "kind": "arrow",
          "x1": 358,
          "y1": 166,
          "x2": 520,
          "y2": 180,
          "stroke": "#059669",
          "strokeWidth": 2.2
        },
        {
          "kind": "arrow",
          "x1": 368,
          "y1": 185,
          "x2": 520,
          "y2": 222,
          "stroke": "#7C3AED",
          "strokeWidth": 2.8
        },
        {
          "kind": "rect",
          "x": 526,
          "y": 102,
          "width": 12,
          "height": 130,
          "rx": 3,
          "fill": "#F1F5F9",
          "stroke": "#334155",
          "strokeWidth": 1.5
        },
        {
          "kind": "label",
          "x": 118,
          "y": 136,
          "text_hi": "श्वेत प्रकाश",
          "text_en": "White Light",
          "fill": "#0F172A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 290,
          "y": 34,
          "text_hi": "काँच का प्रिज्म",
          "text_en": "Glass Prism",
          "fill": "#1E3A8A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 550,
          "y": 118,
          "text_hi": "R - लाल (कम विचलन)",
          "text_en": "R - Red (Least bend)",
          "fill": "#DC2626",
          "fontSize": 12,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "label",
          "x": 550,
          "y": 166,
          "text_hi": "O, Y, G, B, I",
          "text_en": "O, Y, G, B, I",
          "fill": "#059669",
          "fontSize": 12,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "label",
          "x": 550,
          "y": 226,
          "text_hi": "V - बैंगनी (अधिक विचलन)",
          "text_en": "V - Violet (Most bend)",
          "fill": "#7C3AED",
          "fontSize": 12,
          "anchor": "start",
          "bold": true
        }
      ]
    },
    "concept_md_hi": "### प्रिज्म व वर्ण विक्षेपण (Dispersion of Light)\n- **प्रिज्म:** काँच का पारदर्शी पिंड जिसमें 2 त्रिभुजाकार आधार तथा 3 आयताकार पार्श्व पृष्ठ (कुल **5 सतहें**) होती हैं।\n- **वर्ण विक्षेपण:** श्वेत प्रकाश का प्रिज्म से गुजरने पर अपने 7 अवयवी रंगों की पट्टी (**स्पेक्ट्रम — VIBGYOR / बैजानीहपीनाला**) में विभाजित होना।\n- **कारण:** काँच में विभिन्न रंगों के प्रकाश की चाल भिन्न-भिन्न होती है — **लाल रंग** की चाल सर्वाधिक (तरंगदैर्घ्य अधिक) होने से वह **सबसे कम मुड़ता** है, जबकि **बैंगनी रंग** सबसे अधिक मुड़ता है।\n- **न्यूटन का पुनर्योजन प्रयोग:** यदि एक दूसरे समान प्रिज्म को पहले प्रिज्म के सामने उल्टा रख दिया जाए, तो सातों रंग पुनः मिलकर **श्वेत प्रकाश** बना देते हैं।\n\n### इंद्रधनुष (Rainbow) कैसे बनता है?\nइंद्रधनुष सदैव सूर्य की विपरीत दिशा में बनता है। जल की सूक्ष्म बूँदें सूर्य के प्रकाश का: (1) **अपवर्तन व वर्ण विक्षेपण**, (2) **आंतरिक परावर्तन**, तथा (3) पुनः **अपवर्तन** करती हैं।",
    "concept_md_en": "### Glass Prism & Dispersion of Light\n- **Triangular Prism:** Transparent glass block with 2 triangular bases and 3 rectangular lateral faces (**5 surfaces** total).\n- **Dispersion:** Splitting of white light into its band of 7 component colours (**Spectrum — VIBGYOR**) on passing through a prism.\n- **Cause:** Different colours travel at different speeds in glass — **Red** has the longest wavelength and bends the **least**, while **Violet** has the shortest wavelength and bends the **most**.\n- **Newton Recombination:** Placing an identical inverted second prism recombines the 7 colours back into **white light**.\n\n### Formation of a Rainbow\nA rainbow always forms opposite the Sun. Tiny water droplets perform: (1) **Refraction & Dispersion**, (2) **Internal Reflection**, and (3) **Refraction** again.",
    "exam_tip_hi": "BSEB बार-बार पूछता है: \"प्रिज्म कितने सतहों से घिरा होता है?\" → **5 सतहों** से! और \"स्पेक्ट्रम में किस रंग का झुकाव सबसे अधिक होता है?\" → **बैंगनी (Violet)**, सबसे कम → **लाल (Red)**।",
    "exam_tip_en": "Repeated BSEB MCQs: \"How many surfaces bound a glass prism?\" -> **5 surfaces**! \"Which colour bends most in a spectrum?\" -> **Violet**, least -> **Red**.",
    "glossary_terms": [
      {
        "term_hi": "वर्ण विक्षेपण",
        "term_en": "Dispersion of Light",
        "pronunciation_hi": "डिस्पर्शन ऑफ लाइट",
        "definition_hi": "श्वेत प्रकाश का प्रिज्म से गुजरकर सात रंगों (VIBGYOR) में बँटने की घटना।",
        "definition_en": "Splitting of white light into seven constituent colours (VIBGYOR) by a prism."
      },
      {
        "term_hi": "विचलन कोण",
        "term_en": "Angle of Deviation",
        "pronunciation_hi": "ऐंगल ऑफ डेविएशन",
        "definition_hi": "प्रिज्म पर आपतित किरण की दिशा और निर्गत किरण की दिशा के बीच बना कोण ($\\angle D$)।",
        "definition_en": "Angle between the direction of the incident ray and the emergent ray through a prism."
      }
    ],
    "quick_check": {
      "q_hi": "प्रिज्म से बने स्पेक्ट्रम में किस रंग की तरंगदैर्घ्य सबसे अधिक होती है और किसका विचलन सबसे अधिक होता है?",
      "q_en": "In a prism spectrum, which colour has the longest wavelength and which deviates the most?",
      "answer_hi": "**लाल (Red)** रंग की तरंगदैर्घ्य सर्वाधिक होती है, और **बैंगनी (Violet)** रंग का विचलन सर्वाधिक होता है।",
      "answer_en": "**Red** has the longest wavelength, while **Violet** suffers the maximum deviation."
    }
  },
  {
    "id": "sci11-sec4",
    "order": 4,
    "heading_hi": "4. वायुमंडलीय अपवर्तन और प्रकाश का प्रकीर्णन (टिंडल प्रभाव)",
    "heading_en": "4. Atmospheric Refraction & Scattering of Light (Tyndall Effect)",
    "analogy_hi": "सर्दियों की सुबह जब झोपड़ी के रोशनदान से धूप की किरण धूल भरे कमरे में आती है तो पूरा प्रकाश-पथ चमकता दिखता है — यही **टिंडल प्रभाव** है! और रेलवे ट्रैक पर लाल सिग्नल क्यों लगाते हैं? क्योंकि लाल रंग का प्रकीर्णन सबसे कम होता है और यह कोहरे व धुएँ में भी दूर से साफ दिखता है।",
    "analogy_en": "When a beam of morning sunlight enters a dusty village room through a skylight, the path of light glows visibly — that is the **Tyndall Effect**! And why are railway danger signals red? Because red light scatters the least and stays visible from far away even in fog and smoke.",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "वायुमंडलीय प्रकाशिक घटनाओं का कारण-प्रभाव मानचित्र",
      "title_en": "Cause-Effect Map of Atmospheric Optical Phenomena",
      "direction": "LR",
      "steps": [
        {
          "id": "atm1",
          "label_hi": "वायुमंडलीय अपवर्तन",
          "label_en": "Atmospheric Refraction",
          "detail_hi": "हवा की परतों का बदलता अपवर्तनांक",
          "detail_en": "Varying refractive index of air layers",
          "accent": "indigo"
        },
        {
          "id": "atm2",
          "label_hi": "तारों का टिमटिमाना व 4 मिनट लंबा दिन",
          "label_en": "Twinkling Stars & +4 Min Day",
          "detail_hi": "अग्रिम सूर्योदय (+2 min) + विलंबित सूर्यास्त (+2 min); ग्रह नहीं टिमटिमाते",
          "detail_en": "Early sunrise (+2 min) + late sunset (+2 min); planets do not twinkle",
          "accent": "emerald"
        },
        {
          "id": "scat1",
          "label_hi": "प्रकाश का प्रकीर्णन (टिंडल)",
          "label_en": "Scattering of Light (Tyndall)",
          "detail_hi": "सूक्ष्म कण नीला फैलाते हैं; लाल कम प्रकीर्णित",
          "detail_en": "Fine particles scatter blue strongly; red scatters least",
          "accent": "amber"
        },
        {
          "id": "scat2",
          "label_hi": "नीला आकाश व लाल सूर्योदय",
          "label_en": "Blue Sky & Red Sunrise",
          "detail_hi": "अंतरिक्ष यात्री को आकाश काला दिखता है (वायुमंडल नहीं)",
          "detail_en": "Astronauts see black sky (no atmosphere to scatter light)",
          "accent": "slate"
        }
      ],
      "edges": [
        {
          "from": "atm1",
          "to": "atm2",
          "label_hi": "प्रभाव",
          "label_en": "Causes"
        },
        {
          "from": "scat1",
          "to": "scat2",
          "label_hi": "प्रभाव",
          "label_en": "Causes"
        }
      ]
    },
    "concept_md_hi": "### वायुमंडलीय अपवर्तन के 3 प्रमुख उदाहरण\n1. **तारों का टिमटिमाना:** तारे अत्यंत दूर होने से बिंदु-स्रोत जैसे हैं। वायुमंडल की बदलती परतों से तारों का प्रकाश लगातार अपवर्तित होता रहता है, जिससे आँख में आने वाली चमक घटती-बढ़ती है और तारे टिमटिमाते हैं।\n2. **ग्रह क्यों नहीं टिमटिमाते?** ग्रह पृथ्वी के काफी निकट हैं और विस्तृत स्रोत (अनेक बिंदु-स्रोतों का समूह) माने जाते हैं; सभी बिंदुओं से प्रकाश का कुल परिवर्तन औसतन शून्य हो जाता है।\n3. **अग्रिम सूर्योदय व विलंबित सूर्यास्त:** वायुमंडलीय अपवर्तन के कारण सूर्य वास्तविक सूर्योदय से **2 मिनट पहले** और वास्तविक सूर्यास्त के **2 मिनट बाद** तक दिखता है (दिन कुल 4 मिनट लंबा)।\n\n### प्रकाश का प्रकीर्णन (Scattering of Light)\n- **टिंडल प्रभाव (Tyndall Effect):** कोलाइडी कणों द्वारा प्रकाश के प्रकीर्णन से प्रकाश-पथ का दृश्यमान होना।\n- **आकाश का रंग नीला क्यों?** वायुमंडल के सूक्ष्म अणु लंबी तरंगदैर्घ्य वाले लाल प्रकाश की अपेक्षा छोटी तरंगदैर्घ्य वाले **नीले प्रकाश का प्रकीर्णन बहुत अधिक** करते हैं।\n- **अंतरिक्ष यात्री को आकाश काला क्यों दिखता है?** अत्यधिक ऊँचाई पर वायुमंडल नहीं होता, अतः प्रकाश का कोई प्रकीर्णन नहीं होता।\n- **खतरे का संकेत लाल क्यों?** लाल रंग की तरंगदैर्घ्य सर्वाधिक होने से कोहरे या धुएँ में इसका प्रकीर्णन सबसे कम होता है।",
    "concept_md_en": "### 3 Key Phenomena of Atmospheric Refraction\n1. **Twinkling of Stars:** Stars are so distant they act as point sources. Continuously shifting atmospheric layers bend starlight irregularly, making their apparent brightness flicker.\n2. **Why Planets Do Not Twinkle:** Planets are much closer and behave as extended collections of many point sources; individual fluctuations average out to zero.\n3. **Advance Sunrise & Delayed Sunset:** Due to atmospheric refraction, the Sun appears **2 minutes before** actual sunrise and remains visible **2 minutes after** actual sunset (day lengthens by 4 minutes).\n\n### Scattering of Light\n- **Tyndall Effect:** Visibility of a light beam path due to scattering by colloidal particles.\n- **Why the Sky Looks Blue:** Fine atmospheric molecules scatter shorter-wavelength **blue light** far more strongly than longer-wavelength red light.\n- **Why Sky Looks Dark to Astronauts:** There is no atmosphere in space, so no scattering occurs.\n- **Why Danger Signals Are Red:** Red has the longest wavelength, so it scatters the least through fog and smoke.",
    "exam_tip_hi": "याद रखें: \"आकाश का नीला रंग = प्रकीर्णन\", \"तारों का टिमटिमाना = वायुमंडलीय अपवर्तन\", \"इंद्रधनुष = वर्ण विक्षेपण + आंतरिक परावर्तन + अपवर्तन\"। इन तीनों को कभी आपस में न मिलाएँ!",
    "exam_tip_en": "Keep them distinct: Blue sky = Scattering; Twinkling of stars = Atmospheric Refraction; Rainbow = Dispersion + Internal Reflection + Refraction.",
    "glossary_terms": [
      {
        "term_hi": "टिंडल प्रभाव",
        "term_en": "Tyndall Effect",
        "pronunciation_hi": "टिंडल इफेक्ट",
        "definition_hi": "कोलाइडी विलयन या धूल-धुएँ के सूक्ष्म कणों द्वारा प्रकाश के प्रकीर्णन की घटना।",
        "definition_en": "Scattering of a beam of light by colloidal particles or fine atmospheric dust/smoke."
      },
      {
        "term_hi": "वायुमंडलीय अपवर्तन",
        "term_en": "Atmospheric Refraction",
        "pronunciation_hi": "एटमॉस्फेरिक रिफ्रैक्शन",
        "definition_hi": "पृथ्वी के वायुमंडल की भिन्न घनत्व वाली परतों से गुजरते समय प्रकाश किरण का मुड़ना।",
        "definition_en": "Bending of light rays passing through Earth atmospheric layers of differing optical densities."
      }
    ],
    "quick_check": {
      "q_hi": "अंतरिक्ष यात्री को आकाश नीले की अपेक्षा काला क्यों प्रतीत होता है?",
      "q_en": "Why does the sky appear dark instead of blue to an astronaut?",
      "answer_hi": "क्योंकि अंतरिक्ष में वायुमंडल नहीं है, इसलिए वहाँ सूर्य के प्रकाश का **प्रकीर्णन (Scattering)** नहीं होता।",
      "answer_en": "Because there is no atmosphere in space, so no **scattering** of sunlight takes place."
    }
  },
  {
    "id": "sci11-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (NCERT/SCERT बिहार) के संपूर्ण अभ्यास प्रश्नोत्तर एवं संख्यात्मक हल",
    "heading_en": "5. Complete Textbook (NCERT/SCERT Bihar) Exercise Solutions & Numericals",
    "analogy_hi": "अध्याय 11 के पाठ्यपुस्तक अभ्यास में नेत्र दोष के सटीक संख्यात्मक (Q5, Q6, Q7) और कारण-बताओ प्रश्न (Q10–Q13) हैं — इन्हें तैयार कर लेने पर 7 में से 7 अंक सुनिश्चित हैं!",
    "analogy_en": "Chapter 11 textbook exercises include classic vision-defect numericals (Q5, Q6, Q7) and high-yield reasoning questions (Q10–Q13). Master them below for full 7/7 marks!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "अध्याय 11 पाठ्यपुस्तक अभ्यास — संपूर्ण उत्तर तालिका",
      "title_en": "Chapter 11 Textbook Exercise — Complete Solutions Table",
      "headers_hi": [
        "अभ्यास प्रश्न",
        "मुख्य अवधारणा",
        "सटीक बोर्ड उत्तर"
      ],
      "headers_en": [
        "Exercise Q.",
        "Core Concept",
        "Exact Board Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "Q1: अभिनेत्र लेंस विभिन्न दूरियों पर फोकस कैसे करता है?",
            "समंजन क्षमता",
            "समंजन (Accommodation) द्वारा पक्ष्माभी पेशियाँ लेंस की फोकस दूरी बदलती हैं।"
          ],
          "cells_en": [
            "Q1: How does the eye focus at different distances?",
            "Accommodation",
            "By Accommodation — ciliary muscles adjust the eye lens focal length."
          ]
        },
        {
          "cells_hi": [
            "Q2: मानव नेत्र जिस भाग पर प्रतिबिंब बनाता है वह है:",
            "नेत्र संरचना",
            "दृष्टिपटल (Retina)।"
          ],
          "cells_en": [
            "Q2: The eye forms the image of an object at its:",
            "Eye Structure",
            "Retina."
          ]
        },
        {
          "cells_hi": [
            "Q3: सामान्य दृष्टि के वयस्क के लिए सुस्पष्ट दर्शन की अल्पतम दूरी?",
            "निकट बिंदु",
            "25 cm (और दूर बिंदु = अनंत)।"
          ],
          "cells_en": [
            "Q3: Least distance of distinct vision for a normal adult?",
            "Near Point",
            "25 cm (and far point = infinity)."
          ]
        },
        {
          "cells_hi": [
            "Q4: अभिनेत्र लेंस की फोकस दूरी में परिवर्तन किसके द्वारा?",
            "पक्ष्माभी पेशियाँ",
            "पक्ष्माभी पेशियाँ (Ciliary Muscles)।"
          ],
          "cells_en": [
            "Q4: Change in focal length of eye lens is caused by:",
            "Ciliary Muscles",
            "Ciliary muscles."
          ]
        },
        {
          "cells_hi": [
            "Q10–Q11: तारे क्यों टिमटिमाते हैं, ग्रह क्यों नहीं?",
            "वायुमंडलीय अपवर्तन",
            "तारे बिंदु-स्रोत हैं (अपवर्तन से चमक बदलती है); ग्रह विस्तृत स्रोत हैं (औसत विचलन शून्य)।"
          ],
          "cells_en": [
            "Q10-Q11: Why stars twinkle while planets do not?",
            "Atmospheric Refraction",
            "Stars are point sources (fluctuations visible); planets are extended sources (net fluctuation averages to zero)."
          ]
        },
        {
          "cells_hi": [
            "Q12–Q13: सूर्योदय पर सूर्य रक्ताभ व अंतरिक्ष में काला आकाश?",
            "प्रकाश का प्रकीर्णन",
            "क्षितिज पर लंबी दूरी से नीला प्रकीर्णित हो जाता है, लाल पहुँचता है; अंतरिक्ष में वायुमंडल नहीं।"
          ],
          "cells_en": [
            "Q12-Q13: Reddish sunrise & dark sky for astronauts?",
            "Scattering of Light",
            "Longer path at horizon scatters away blue leaving red; space has no atmosphere for scattering."
          ]
        }
      ]
    },
    "concept_md_hi": "### पाठ्यपुस्तक के प्रमुख संख्यात्मक हल (Q5, Q6, Q7)\n\n**प्रश्न 5:** किसी व्यक्ति को अपनी दूर की दृष्टि संशोधित करने के लिए $-5.5\\text{ D}$ क्षमता तथा निकट की दृष्टि के लिए $+1.5\\text{ D}$ क्षमता का लेंस चाहिए। दोनों की फोकस दूरी ज्ञात करें।\n- **दूर की दृष्टि (अवतल लेंस):** $f_1 = \\frac{1}{P_1} = \\frac{1}{-5.5} = -0.182\\text{ m} = -18.2\\text{ cm}$।\n- **निकट की दृष्टि (उत्तल लेंस):** $f_2 = \\frac{1}{P_2} = \\frac{1}{+1.5} = +0.667\\text{ m} = +66.7\\text{ cm}$।\n\n**प्रश्न 6:** किसी निकट-दृष्टि दोष से पीड़ित व्यक्ति का दूर बिंदु नेत्र के सामने $80\\text{ cm}$ दूरी पर है। संशोधन लेंस की प्रकृति व क्षमता क्या होगी?\n- $u = -\\infty,\\ v = -80\\text{ cm}$।\n- $\\frac{1}{f} = \\frac{1}{-80} - \\frac{1}{-\\infty} = -\\frac{1}{80} \\implies f = -80\\text{ cm} = -0.8\\text{ m}$।\n- क्षमता $P = \\frac{1}{-0.8} = -1.25\\text{ D}$ (**अवतल लेंस**)।\n\n**प्रश्न 7:** दीर्घ-दृष्टि दोष युक्त नेत्र का निकट बिंदु $1\\text{ m}$ है। $25\\text{ cm}$ पर रखी पुस्तक पढ़ने के लिए आवश्यक लेंस की क्षमता ज्ञात करें।\n- $u = -25\\text{ cm},\\ v = -100\\text{ cm}$।\n- $\\frac{1}{f} = \\frac{1}{-100} - \\frac{1}{-25} = \\frac{-1 + 4}{100} = \\frac{3}{100} \\implies f = +\\frac{100}{3}\\text{ cm} = +\\frac{1}{3}\\text{ m}$।\n- क्षमता $P = \\frac{1}{1/3} = +3.0\\text{ D}$ (**उत्तल लेंस**)।",
    "concept_md_en": "### Worked Textbook Numericals (Q5, Q6, Q7)\n\n**Q5:** A person needs $-5.5\\text{ D}$ lens for distant vision and $+1.5\\text{ D}$ for near vision. Find focal lengths.\n- **Distant vision (concave):** $f_1 = 1/(-5.5) = -0.182\\text{ m} = -18.2\\text{ cm}$.\n- **Near vision (convex):** $f_2 = 1/(+1.5) = +0.667\\text{ m} = +66.7\\text{ cm}$.\n\n**Q6:** Far point of a myopic person is $80\\text{ cm}$. Find nature and power of corrective lens.\n- $u = -\\infty,\\ v = -80\\text{ cm} \\implies f = -80\\text{ cm} = -0.8\\text{ m}$.\n- Power $P = 1/(-0.8) = -1.25\\text{ D}$ (**Concave lens**).\n\n**Q7:** Near point of a hypermetropic eye is $1\\text{ m}$. Find power of lens needed to read at $25\\text{ cm}$.\n- $u = -25\\text{ cm},\\ v = -100\\text{ cm} \\implies \\frac{1}{f} = -\\frac{1}{100} + \\frac{1}{25} = \\frac{3}{100} \\implies f = +\\frac{1}{3}\\text{ m}$.\n- Power $P = +3.0\\text{ D}$ (**Convex lens**).",
    "exam_tip_hi": "Q6 और Q7 के उत्तर ($-1.25\\text{ D}$ और $+3.0\\text{ D}$) बिहार बोर्ड के ऑब्जेक्टिव और 2-अंकीय दोनों खंडों में सीधे पूछे जा चुके हैं — इनकी विधि पक्की रखें।",
    "exam_tip_en": "Both Q6 ($-1.25\\text{ D}$) and Q7 ($+3.0\\text{ D}$) appear directly in BSEB MCQs and 2-mark questions — practice the exact steps.",
    "glossary_terms": [
      {
        "term_hi": "दीर्घ-दृष्टि दोष",
        "term_en": "Hypermetropia",
        "pronunciation_hi": "हाइपरमेट्रोपिया",
        "definition_hi": "वह दोष जिसमें दूर की वस्तु स्पष्ट पर पास की वस्तु धुँधली दिखती है; उत्तल लेंस से ठीक होता है।",
        "definition_en": "Vision defect where far objects are clear but near objects look blurry; corrected by a convex lens."
      },
      {
        "term_hi": "जरा-दूरदृष्टिता",
        "term_en": "Presbyopia",
        "pronunciation_hi": "प्रेसबायोपिया",
        "definition_hi": "वृद्धावस्था में समंजन क्षमता घटने से उत्पन्न दृष्टि दोष, जिसका निवारण द्विफोकसी लेंस से होता है।",
        "definition_en": "Age-related loss of accommodation power, corrected by bifocal lenses."
      }
    ],
    "quick_check": {
      "q_hi": "सामान्य नेत्र $25\\text{ cm}$ से निकट रखी वस्तुओं को स्पष्ट क्यों नहीं देख पाते?",
      "q_en": "Why can a normal eye not see objects clearly when placed closer than $25\\text{ cm}$?",
      "answer_hi": "क्योंकि पक्ष्माभी पेशियाँ एक सीमा के बाद अभिनेत्र लेंस की फोकस दूरी को और अधिक कम नहीं कर सकतीं।",
      "answer_en": "Because ciliary muscles cannot reduce the focal length of the eye lens below a certain minimum limit."
    }
  },
  {
    "id": "sci11-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड विगत वर्षों के प्रश्न (BSEB PYQ 2018–2025 मास्टर बैंक)",
    "heading_en": "6. Bihar Board Previous Years Questions (BSEB PYQ 2018–2025 Master Bank)",
    "analogy_hi": "अध्याय 11 से हर वर्ष 4–5 ऑब्जेक्टिव और एक 2-अंकीय या 5-अंकीय प्रश्न (मानव नेत्र चित्र या दृष्टि दोष) आना तय है। 2018–2025 का पूरा पैटर्न यहाँ सारणीबद्ध है।",
    "analogy_en": "Every single year BSEB asks 4–5 MCQs plus one 2-mark or 5-mark question (Human Eye diagram or Vision Defects) from Chapter 11. Here is the complete 2018–2025 pattern.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB 2018–2025 विगत वर्ष प्रश्न बैंक (अध्याय 11)",
      "title_en": "BSEB 2018–2025 Previous Years Question Bank (Chapter 11)",
      "headers_hi": [
        "वर्ष व प्रकार",
        "पूछा गया प्रश्न",
        "सटीक उत्तर"
      ],
      "headers_en": [
        "Year & Type",
        "Asked Question",
        "Exact Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "2019, 2021, 2024 (MCQ)",
            "मानव नेत्र में किस प्रकार का लेंस पाया जाता है?",
            "उत्तल लेंस (क्रिस्टलीय अभिसारी लेंस)।"
          ],
          "cells_en": [
            "2019, 2021, 2024 (MCQ)",
            "Which type of lens is present in the human eye?",
            "Convex lens (crystalline converging lens)."
          ]
        },
        {
          "cells_hi": [
            "2018, 2020, 2023, 2025 (MCQ)",
            "निकट-दृष्टि दोष का निवारण किस लेंस से होता है?",
            "अवतल लेंस (Concave lens)।"
          ],
          "cells_en": [
            "2018, 2020, 2023, 2025 (MCQ)",
            "Which lens corrects Myopia?",
            "Concave lens."
          ]
        },
        {
          "cells_hi": [
            "2020, 2022, 2024 (MCQ)",
            "किस रंग का तरंगदैर्घ्य सबसे अधिक होता है?",
            "लाल रंग (Red); सबसे कम बैंगनी।"
          ],
          "cells_en": [
            "2020, 2022, 2024 (MCQ)",
            "Which colour has the longest wavelength?",
            "Red; Violet has the shortest wavelength."
          ]
        },
        {
          "cells_hi": [
            "2019, 2022, 2025 (2M)",
            "तारे क्यों टिमटिमाते हैं?",
            "वायुमंडलीय अपवर्तन के कारण तारों के आभासी स्थान व प्रकाश की मात्रा में निरंतर परिवर्तन।"
          ],
          "cells_en": [
            "2019, 2022, 2025 (2M)",
            "Why do stars twinkle?",
            "Continuous fluctuations in apparent starlight intensity due to atmospheric refraction."
          ]
        },
        {
          "cells_hi": [
            "2021, 2023, 2024 (2M)",
            "टिंडल प्रभाव क्या है? उदाहरण दें।",
            "कोलाइडी कणों द्वारा प्रकाश का प्रकीर्णन; जैसे घने जंगल के वितान से सूर्य किरणें।"
          ],
          "cells_en": [
            "2021, 2023, 2024 (2M)",
            "What is Tyndall effect? Give an example.",
            "Scattering of light by colloidal particles; e.g., sunlight through dense forest canopy."
          ]
        },
        {
          "cells_hi": [
            "2020, 2023, 2025 (5M)",
            "दृष्टि दोष क्या हैं? इसके प्रकार व किरण आरेख सहित निवारण लिखें।",
            "निकट (अवतल), दीर्घ (उत्तल), जरा (द्विफोकसी) — कारण + 2-2 किरण आरेख।"
          ],
          "cells_en": [
            "2020, 2023, 2025 (5M)",
            "What are defects of vision? Explain types and corrections with diagrams.",
            "Myopia (concave), Hypermetropia (convex), Presbyopia (bifocal) with ray diagrams."
          ]
        }
      ]
    },
    "concept_md_hi": "### परीक्षा-हॉल के लिए 3 गोल्डन टिप्स (अध्याय 11)\n1. **मानव नेत्र का चित्र:** केवल 6 साफ नामांकन — कॉर्निया, परितारिका, पुतली, क्रिस्टलीय लेंस, पक्ष्माभी पेशियाँ, रेटिना और दृक् तंत्रिका — आपको पूरे 5 अंक दिला देते हैं।\n2. **दृष्टि दोष किरण आरेख:** निकट-दृष्टि दोष में किरणों को रेटिना से **पहले** मिलाएँ और अवतल लेंस लगाकर रेटिना पर पहुँचाएँ; दीर्घ-दृष्टि दोष में रेटिना के **पीछे** मिलाएँ और उत्तल लेंस से रेटिना पर लाएँ।\n3. **इकाई पर ध्यान:** स्पष्ट दर्शन की न्यूनतम दूरी **25 cm** है ($0.25\\text{ m}$), 25 मीटर कभी न चुनें।",
    "concept_md_en": "### 3 Golden Exam-Hall Tips (Chapter 11)\n1. **Human Eye Diagram:** Neat sketching with 6 crisp labels — Cornea, Iris, Pupil, Crystalline Lens, Ciliary Muscles, Retina, and Optic Nerve — earns full 5/5 marks.\n2. **Defect Ray Diagrams:** For Myopia, focus rays **in front of** retina then correct with a concave lens; for Hypermetropia, focus rays **behind** retina then correct with a convex lens.\n3. **Unit Trap Alert:** Least distance of distinct vision is **25 cm** ($0.25\\text{ m}$), never 25 m.",
    "exam_tip_hi": "बिहार बोर्ड में \"श्वेत प्रकाश में कितने वर्ण होते हैं?\" (7), \"स्पेक्ट्रम प्राप्त करने के लिए किसका उपयोग?\" (प्रिज्म), और \"आकाश नीला क्यों?\" (प्रकीर्णन) — ये तीन सबसे आसान बोनस अंक हैं।",
    "exam_tip_en": "Easy bonus marks in BSEB: colours in white light (7), device for spectrum (Prism), cause of blue sky (Scattering).",
    "glossary_terms": [
      {
        "term_hi": "स्पेक्ट्रम (वर्णपट)",
        "term_en": "Spectrum",
        "pronunciation_hi": "स्पेक्ट्रम",
        "definition_hi": "श्वेत प्रकाश के वर्ण विक्षेपण से प्राप्त सात रंगों की पट्टी (VIBGYOR)।",
        "definition_en": "The band of seven colours (VIBGYOR) produced by dispersion of white light."
      },
      {
        "term_hi": "प्रकीर्णन",
        "term_en": "Scattering of Light",
        "pronunciation_hi": "स्कैटरिंग ऑफ लाइट",
        "definition_hi": "सूक्ष्म कणों से टकराकर प्रकाश किरणों का विभिन्न दिशाओं में फैल जाना।",
        "definition_en": "Redirection of light rays in multiple directions upon striking fine particles."
      }
    ],
    "quick_check": {
      "q_hi": "प्रिज्म से गुजरने पर श्वेत प्रकाश के किस रंग का वेग काँच में सर्वाधिक होता है?",
      "q_en": "Which colour of white light travels fastest inside a glass prism?",
      "answer_hi": "**लाल (Red)** रंग का वेग सर्वाधिक होता है, इसी कारण इसका अपवर्तनांक व विचलन सबसे कम होता है।",
      "answer_en": "**Red** light travels fastest in glass, which is why it undergoes the least bending."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [
    {
      "latex": "\\frac{1}{v} - \\frac{1}{u} = \\frac{1}{f}",
      "label_hi": "संशोधक लेंस सूत्र (दृष्टि दोष निवारण)",
      "label_en": "Corrective Lens Formula (Vision Defects)",
      "when_to_use_hi": "निकट-दृष्टि या दीर्घ-दृष्टि दोष के लिए आवश्यक फोकस दूरी निकालने हेतु",
      "when_to_use_en": "Finding required focal length for myopia or hypermetropia correction"
    },
    {
      "latex": "P = \\frac{1}{f(\\text{m})} = \\frac{100}{f(\\text{cm})}",
      "label_hi": "चश्मे के लेंस की क्षमता (डायोप्टर)",
      "label_en": "Power of Corrective Spectacle Lens",
      "when_to_use_hi": "चश्मे की क्षमता D ज्ञात करने हेतु",
      "when_to_use_en": "Computing spectacle power in Dioptres"
    }
  ],
  "key_dates_or_facts": [
    {
      "tag": "25 cm",
      "fact_hi": "सामान्य नेत्र का निकट बिंदु (स्पष्ट दर्शन की न्यूनतम दूरी) = 25 cm; दूर बिंदु = अनंत।",
      "fact_en": "Near point of normal eye = 25 cm; far point = infinity."
    },
    {
      "tag": "2.3 cm",
      "fact_hi": "मानव नेत्र गोलक का व्यास लगभग 2.3 cm होता है।",
      "fact_en": "Diameter of human eyeball is approximately 2.3 cm."
    },
    {
      "tag": "5 Faces",
      "fact_hi": "काँच का प्रिज्म 5 सतहों (2 त्रिभुज + 3 आयत) से घिरा होता है।",
      "fact_en": "A triangular glass prism has 5 surfaces (2 triangles + 3 rectangles)."
    },
    {
      "tag": "+4 min",
      "fact_hi": "वायुमंडलीय अपवर्तन से दिन की लंबाई 4 मिनट (2 min पहले सूर्योदय + 2 min बाद सूर्यास्त) बढ़ जाती है।",
      "fact_en": "Atmospheric refraction lengthens the day by 4 minutes (2 min sunrise + 2 min sunset)."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "निकट-दृष्टि दोष में उत्तल लेंस और दीर्घ-दृष्टि दोष में अवतल लेंस लिख देना।",
      "mistake_en": "Swapping concave and convex lenses between myopia and hypermetropia.",
      "fix_hi": "हमेशा याद रखें: निकट-दृष्टि = अवतल (−), दीर्घ-दृष्टि = उत्तल (+)।",
      "fix_en": "Always lock in: Myopia = Concave (−), Hypermetropia = Convex (+)."
    },
    {
      "mistake_hi": "तारों के टिमटिमाने का कारण प्रकीर्णन लिख देना।",
      "mistake_en": "Writing scattering as the cause of twinkling of stars.",
      "fix_hi": "तारों का टिमटिमाना = वायुमंडलीय अपवर्तन; आकाश का नीला रंग = प्रकीर्णन।",
      "fix_en": "Twinkling of stars = Atmospheric Refraction; Blue sky = Scattering."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "मानव नेत्र की संरचना व नामांकित चित्र",
      "topic_en": "Human Eye Structure & Labeled Diagram",
      "years": [
        "2019",
        "2022",
        "2024"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "निकट, दीर्घ व जरा दृष्टि दोष एवं निवारण",
      "topic_en": "Myopia, Hypermetropia, Presbyopia & Correction",
      "years": [
        "2020",
        "2021",
        "2023",
        "2025"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "प्रिज्म वर्ण विक्षेपण, तारों का टिमटिमाना व टिंडल प्रभाव",
      "topic_en": "Prism Dispersion, Twinkling Stars & Tyndall Effect",
      "years": [
        "2019",
        "2022",
        "2024",
        "2025"
      ],
      "expected_marks": 2
    }
  ]
}$json$::jsonb,
  $json${
  "hindi_reviewed": true,
  "english_reviewed": true,
  "visuals_count": 6,
  "analogy_count": 6,
  "bseb_pyq_mapped": true,
  "syllabus_year": "2026-27"
}$json$::jsonb,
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
  'bseb-10-sci-ch11',
  3,
  'विद्यार्थी मानव नेत्र के सभी भागों के कार्य बता सकेंगे, दृष्टि दोषों का कारण व लेंस निवारण किरण आरेख सहित समझा सकेंगे, तथा प्रिज्म वर्ण विक्षेपण, वायुमंडलीय अपवर्तन और टिंडल प्रकीर्णन में स्पष्ट अंतर कर सकेंगे।',
  'Students will explain every part of the human eye, diagnose and correct vision defects with ray diagrams and numericals, and clearly distinguish prism dispersion, atmospheric refraction, and Tyndall scattering.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "मानव नेत्र की संरचना व समंजन क्षमता",
    "phase_en": "Human Eye Structure & Power of Accommodation",
    "teacher_action_hi": "ब्लैकबोर्ड पर गोला बनाकर नेत्र के 6 प्रमुख भाग चरणबद्ध अंकित करें। छात्रों से अपनी उँगली आँख के पास लाकर 25 cm का निकट बिंदु स्वयं अनुभव करवाएँ।",
    "teacher_action_en": "Draw a neat circle on the board labelling all 6 eye parts step-by-step. Have students bring a finger close to their eye to experience the 25 cm near point directly.",
    "student_check_hi": "पूछें: आँख में प्रवेश करने वाले प्रकाश की मात्रा कौन नियंत्रित करता है?",
    "student_check_en": "Ask: Which part controls the amount of light entering the eye?"
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "दृष्टि दोष (निकट, दीर्घ, जरा) व निवारण न्यूमेरिकल",
    "phase_en": "Vision Defects & Corrective Lens Numericals",
    "teacher_action_hi": "दो समानांतर किरण आरेख (दोषयुक्त बनाम संशोधित) बोर्ड पर खींचें और दूर बिंदु 80 cm वाला न्यूमेरिकल (-1.25 D) हल कराएँ।",
    "teacher_action_en": "Draw side-by-side defective vs corrected eye ray diagrams and solve the 80 cm far-point myopia numerical (-1.25 D).",
    "student_check_hi": "जल्दी पूछें: यदि चश्मे का नंबर +2.0 D है, तो व्यक्ति को कौन-सा दृष्टि दोष है?",
    "student_check_en": "Quick check: If a spectacle power is +2.0 D, which vision defect does the person have?"
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "प्रिज्म वर्ण विक्षेपण, वायुमंडलीय अपवर्तन व टिंडल प्रभाव",
    "phase_en": "Prism Dispersion, Atmospheric Refraction & Tyndall Scattering",
    "teacher_action_hi": "सूर्य के प्रकाश में स्केल या काँच के प्रिज्म से 7 रंग दिखाएँ। काँच के गिलास में दूध की दो बूँदें डालकर टॉर्च से टिंडल प्रभाव का लाइव प्रयोग दिखाएँ।",
    "teacher_action_en": "Project a VIBGYOR spectrum with a prism in sunlight. Add 2 drops of milk to water in a glass and shine a torch through it to demonstrate Tyndall scattering live.",
    "student_check_hi": "पूछें: रेलवे सिग्नल लाल क्यों होते हैं और अंतरिक्ष यात्री को आकाश काला क्यों दिखता है?",
    "student_check_en": "Ask: Why are danger signals red and why is the sky black for astronauts?"
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड सारणी: दृष्टि दोष व प्रकाशिक घटनाएँ",
    "heading_en": "Blackboard Summary: Vision Defects & Optical Effects",
    "points_hi": [
      "सामान्य नेत्र: निकट बिंदु = 25 cm | दूर बिंदु = अनंत | प्रतिबिंब = रेटिना पर (वास्तविक, उल्टा)",
      "निकट-दृष्टि (Myopia) -> अवतल लेंस (-P) | दीर्घ-दृष्टि (Hypermetropia) -> उत्तल लेंस (+P)",
      "जरा-दूरदृष्टिता (Presbyopia) -> द्विफोकसी लेंस (ऊपर अवतल, नीचे उत्तल)",
      "VIBGYOR: लाल (सर्वाधिक तरंगदैर्घ्य, न्यूनतम विचलन) | बैंगनी (सर्वाधिक विचलन)",
      "अपवर्तन = तारों का टिमटिमाना | प्रकीर्णन = नीला आकाश व लाल सूर्योदय"
    ],
    "points_en": [
      "Normal Eye: Near point = 25 cm | Far point = Infinity | Image = on Retina (real, inverted)",
      "Myopia -> Concave lens (-P) | Hypermetropia -> Convex lens (+P)",
      "Presbyopia -> Bifocal lens (upper concave, lower convex)",
      "VIBGYOR: Red (longest wavelength, least bend) | Violet (most bend)",
      "Refraction = Twinkling stars | Scattering = Blue sky & red sunrise"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "दूध की दो बूँदों से टिंडल प्रभाव का जीवंत प्रदर्शन",
    "title_en": "Live Tyndall Effect Demo with Two Drops of Milk",
    "materials_hi": "काँच का पारदर्शी गिलास, साफ पानी, 2 बूँद दूध, मोबाइल टॉर्च",
    "materials_en": "Clear glass tumbler, clean water, 2 drops of milk, mobile torch",
    "steps_hi": "साफ पानी में टॉर्च की रोशनी डालने पर पथ नहीं दिखता। अब 2 बूँद दूध मिलाकर टॉर्च जलाएँ — पूरा प्रकाश-पथ चमकने लगता है और किनारों से हल्का नीला रंग दिखता है!",
    "steps_en": "Shine a torch through clear water — the beam path is invisible. Mix in 2 drops of milk and shine again — the entire light path glows with a bluish tinge on the sides!"
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "मानव नेत्र का स्वच्छ नामांकित चित्र बनाकर 6 भागों के एक-एक वाक्य में कार्य लिखें।",
    "task_en": "Draw a neat labeled diagram of the human eye and state one function each for 6 parts."
  },
  {
    "level": "BOARD",
    "task_hi": "निकट-दृष्टि दोष और दीर्घ-दृष्टि दोष में 3 प्रमुख अंतर तालिका बनाकर लिखें।",
    "task_en": "Write 3 key differences between Myopia and Hypermetropia in tabular form."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "यदि किसी व्यक्ति का दूर बिंदु 50 cm है, तो अनंत की वस्तु देखने के लिए आवश्यक लेंस की फोकस दूरी, प्रकृति और क्षमता निकालें।",
    "task_en": "If a person has a far point of 50 cm, compute the focal length, type, and power of the lens required to see infinity."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र समझते हैं कि निकट-दृष्टि दोष में निकट की वस्तु नहीं दिखती।",
    "misconception_en": "Students think near-sightedness means inability to see near objects.",
    "correction_hi": "स्पष्ट करें: दोष का नाम उस दृष्टि पर है जो **बची हुई** है — निकट-दृष्टि = निकट साफ, दूर धुँधला।",
    "correction_en": "Clarify: the defect is named after the vision that **remains intact** — near-sighted means near is clear, far is blurry."
  },
  {
    "misconception_hi": "छात्र सोचते हैं कि प्रिज्म खुद 7 नए रंग पैदा करता है।",
    "misconception_en": "Students believe a glass prism creates 7 new colours from scratch.",
    "correction_hi": "न्यूटन के उल्टे प्रिज्म का उदाहरण दें — सातों रंग पहले से श्वेत प्रकाश में छिपे हैं, प्रिज्म केवल अलग करता है।",
    "correction_en": "Cite Newton inverted prism experiment — all 7 colours already exist inside white light; the prism only separates them."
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
    '10000023-0011-4000-8000-000000000001', 'bseb-10-sci', 'bseb-10-sci-ch11', 'Eye Near & Far Point', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2024',
    'सामान्य मानव नेत्र का निकट बिंदु और दूर बिंदु कितना होता है?',
    'What are the near point and far point of a normal human eye?',
    NULL, NULL,
    NULL,
    NULL,
    NULL,
    NULL,
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "सामान्य स्वस्थ नेत्र के लिए स्पष्ट दर्शन की न्यूनतम दूरी (निकट बिंदु) और दूर बिंदु बताएँ।",
  "front_en": "State the near point (least distance of distinct vision) and far point of a normal eye.",
  "back_hi": "निकट बिंदु = 25 cm तथा दूर बिंदु = अनंत (Infinity)। सामान्य दृष्टि का परास 25 cm से अनंत तक होता है।",
  "back_en": "Near point = 25 cm and Far point = Infinity. Range of normal vision is 25 cm to infinity.",
  "mnemonic_hi": "ध्यान दें: 25 cm (सेंटीमीटर), कभी 25 m नहीं!",
  "mnemonic_en": "Watch units: 25 cm (centimetres), never 25 m!"
}$json$::jsonb,
    true
  ),
  (
    '10000023-0011-4000-8000-000000000002', 'bseb-10-sci', 'bseb-10-sci-ch11', 'Vision Defect Lenses', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2023',
    'तीनों प्रमुख दृष्टि दोषों के निवारण में कौन-सा लेंस प्रयुक्त होता है?',
    'Which corrective lens is used for each of the three vision defects?',
    NULL, NULL,
    NULL,
    NULL,
    NULL,
    NULL,
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "निकट-दृष्टि, दीर्घ-दृष्टि और जरा-दूरदृष्टिता के निवारण लेंस बताएँ।",
  "front_en": "Name the corrective lenses for Myopia, Hypermetropia, and Presbyopia.",
  "back_hi": "निकट-दृष्टि (Myopia) -> अवतल लेंस (−P); दीर्घ-दृष्टि (Hypermetropia) -> उत्तल लेंस (+P); जरा-दूरदृष्टिता (Presbyopia) -> द्विफोकसी लेंस।",
  "back_en": "Myopia -> Concave lens (−P); Hypermetropia -> Convex lens (+P); Presbyopia -> Bifocal lens.",
  "mnemonic_hi": "ट्रिक: नि-अ (निकट = अवतल), दी-उ (दीर्घ = उत्तल), ज-द्वि (जरा = द्विफोकसी)",
  "mnemonic_en": "Hook: Myopia = Concave (−), Hypermetropia = Convex (+), Presbyopia = Bifocal"
}$json$::jsonb,
    true
  ),
  (
    '10000023-0011-4000-8000-000000000003', 'bseb-10-sci', 'bseb-10-sci-ch11', 'Optical Phenomena Matching', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2022',
    'स्तंभ A की प्राकृतिक घटनाओं को स्तंभ B के उनके सही वैज्ञानिक कारण से मिलाएँ:',
    'Match the natural optical phenomena in Column A with their scientific causes in Column B:',
    NULL, NULL,
    'अपवर्तन, प्रकीर्णन और वर्ण विक्षेपण में अंतर याद रखें!',
    'Distinguish carefully between atmospheric refraction, scattering, and dispersion!',
    'तारों का टिमटिमाना वायुमंडलीय अपवर्तन है, नीला आकाश टिंडल/प्रकीर्णन है, इंद्रधनुष वर्ण विक्षेपण है और मोतियाबिंद लेंस का दूधियापन है।',
    'Twinkling is atmospheric refraction, blue sky is scattering, rainbow involves dispersion, and cataract is clouding of the eye lens.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "प्रत्येक घटना को उसके सही कारण से मिलाएँ",
  "instruction_en": "Match each phenomenon with its exact cause",
  "pairs": [
    {
      "id": "p1",
      "left_hi": "तारों का टिमटिमाना",
      "left_en": "Twinkling of stars",
      "right_hi": "वायुमंडलीय अपवर्तन",
      "right_en": "Atmospheric refraction"
    },
    {
      "id": "p2",
      "left_hi": "आकाश का नीला रंग",
      "left_en": "Blue colour of the sky",
      "right_hi": "प्रकाश का प्रकीर्णन",
      "right_en": "Scattering of light"
    },
    {
      "id": "p3",
      "left_hi": "श्वेत प्रकाश से 7 रंग (VIBGYOR)",
      "left_en": "7 colours from white light",
      "right_hi": "प्रिज्म द्वारा वर्ण विक्षेपण",
      "right_en": "Dispersion through a prism"
    },
    {
      "id": "p4",
      "left_hi": "अभिनेत्र लेंस की फोकस दूरी बदलना",
      "left_en": "Adjusting eye lens focal length",
      "right_hi": "पक्ष्माभी पेशियों की समंजन क्षमता",
      "right_en": "Accommodation by ciliary muscles"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000023-0011-4000-8000-000000000004', 'bseb-10-sci', 'bseb-10-sci-ch11', 'Human Eye Labeling', 'PRACTICE', 'DIAGRAM_LABEL', 'FOUNDATION', 'BSEB 2024',
    'मानव नेत्र के आरेख में अंकित भाग (1), (2) और (3) को सही नाम से पहचानें:',
    'Identify parts (1), (2), and (3) marked on the human eye diagram:',
    NULL, NULL,
    'बाहरी पारदर्शी भाग कॉर्निया, बीच में उत्तल लेंस और सबसे पीछे प्रतिबिंब का पर्दा रेटिना होता है।',
    'Front transparent dome is cornea, middle is eye lens, and rear image screen is retina.',
    '(1) कॉर्निया प्रकाश का प्रमुख अपवर्तन करता है, (2) क्रिस्टलीय उत्तल लेंस किरणों को केंद्रित करता है, और (3) रेटिना पर वास्तविक व उल्टा प्रतिबिंब बनता है।',
    '(1) Cornea refracts entering light, (2) Crystalline lens focuses rays, and (3) Retina receives the real, inverted image.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    $json${
  "kind": "DIAGRAM_LABEL",
  "instruction_hi": "चित्र में 1, 2 और 3 के सही नाम चुनें",
  "instruction_en": "Select the correct name for parts 1, 2, and 3",
  "diagram": {
    "type": "SVG_DIAGRAM",
    "title_hi": "मानव नेत्र के प्रमुख भाग पहचानें",
    "title_en": "Identify Major Parts of the Human Eye",
    "caption_hi": "नेत्र में प्रकाश के मार्ग पर तीन प्रमुख अंग चिह्नित हैं।",
    "caption_en": "Three key eye structures along the light path are marked.",
    "viewBox": "0 0 560 220",
    "elements": [
      {
        "kind": "circle",
        "cx": 280,
        "cy": 110,
        "r": 85,
        "fill": "#EFF6FF",
        "stroke": "#1E3A8A",
        "strokeWidth": 3
      },
      {
        "kind": "path",
        "d": "M 205 66 Q 170 110 205 154",
        "fill": "#DBEAFE",
        "stroke": "#2563EB",
        "strokeWidth": 3.5
      },
      {
        "kind": "ellipse",
        "cx": 235,
        "cy": 110,
        "rx": 12,
        "ry": 28,
        "fill": "#BFDBFE",
        "stroke": "#1D4ED8",
        "strokeWidth": 2.5
      },
      {
        "kind": "path",
        "d": "M 350 56 Q 372 110 350 164",
        "fill": "none",
        "stroke": "#DC2626",
        "strokeWidth": 4
      },
      {
        "kind": "circle",
        "cx": 188,
        "cy": 110,
        "r": 6,
        "fill": "#2563EB"
      },
      {
        "kind": "circle",
        "cx": 235,
        "cy": 110,
        "r": 6,
        "fill": "#059669"
      },
      {
        "kind": "circle",
        "cx": 360,
        "cy": 110,
        "r": 6,
        "fill": "#DC2626"
      },
      {
        "kind": "label",
        "x": 162,
        "y": 114,
        "text_hi": "(1)",
        "text_en": "(1)",
        "fill": "#2563EB",
        "fontSize": 15,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "label",
        "x": 235,
        "y": 68,
        "text_hi": "(2)",
        "text_en": "(2)",
        "fill": "#059669",
        "fontSize": 15,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "label",
        "x": 388,
        "y": 114,
        "text_hi": "(3)",
        "text_en": "(3)",
        "fill": "#DC2626",
        "fontSize": 15,
        "anchor": "middle",
        "bold": true
      }
    ]
  },
  "hotspots": [
    {
      "id": "h1",
      "x": 188,
      "y": 110,
      "label_code": "1",
      "answer_hi": "कॉर्निया (स्वच्छ मंडल)",
      "answer_en": "Cornea",
      "options_hi": [
        "कॉर्निया (स्वच्छ मंडल)",
        "क्रिस्टलीय लेंस",
        "रेटिना (दृष्टिपटल)"
      ],
      "options_en": [
        "Cornea",
        "Crystalline Lens",
        "Retina"
      ]
    },
    {
      "id": "h2",
      "x": 235,
      "y": 110,
      "label_code": "2",
      "answer_hi": "क्रिस्टलीय लेंस",
      "answer_en": "Crystalline Lens",
      "options_hi": [
        "कॉर्निया (स्वच्छ मंडल)",
        "क्रिस्टलीय लेंस",
        "रेटिना (दृष्टिपटल)"
      ],
      "options_en": [
        "Cornea",
        "Crystalline Lens",
        "Retina"
      ]
    },
    {
      "id": "h3",
      "x": 360,
      "y": 110,
      "label_code": "3",
      "answer_hi": "रेटिना (दृष्टिपटल)",
      "answer_en": "Retina",
      "options_hi": [
        "कॉर्निया (स्वच्छ मंडल)",
        "क्रिस्टलीय लेंस",
        "रेटिना (दृष्टिपटल)"
      ],
      "options_en": [
        "Cornea",
        "Crystalline Lens",
        "Retina"
      ]
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000023-0011-4000-8000-000000000005', 'bseb-10-sci', 'bseb-10-sci-ch11', 'Blue Sky Explanation', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB 2023',
    'आकाश के नीले दिखाई देने का सटीक वैज्ञानिक वाक्य बनाएँ:',
    'Build the exact scientific explanation for why the sky appears blue:',
    NULL, NULL,
    'किस रंग का प्रकीर्णन सबसे अधिक होता है?',
    'Which colour undergoes maximum scattering in the atmosphere?',
    'वायुमंडल के सूक्ष्म कण छोटी तरंगदैर्घ्य वाले नीले प्रकाश का प्रकीर्णन सर्वाधिक करते हैं, जिससे आकाश नीला दिखता है।',
    'Fine particles in the atmosphere scatter shorter-wavelength blue light the most, making the sky look blue.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "सही क्रम में शब्द चुनकर वैज्ञानिक कारण पूरा करें:",
  "prompt_en": "Arrange the tokens in order to complete the scientific reason:",
  "grammar_formula": "Fine air particles + Maximum scattering of blue light -> Blue sky",
  "tokens": [
    "वायुमंडल",
    "के",
    "सूक्ष्म",
    "कण",
    "नीले",
    "प्रकाश",
    "का",
    "प्रकीर्णन",
    "सर्वाधिक",
    "करते",
    "हैं"
  ],
  "distractors": [
    "लाल",
    "अपवर्तन",
    "न्यूनतम"
  ],
  "correct_sentence": "वायुमंडल के सूक्ष्म कण नीले प्रकाश का प्रकीर्णन सर्वाधिक करते हैं",
  "pronunciation_hi": "वायुमंडल के सूक्ष्म कण नीले प्रकाश का प्रकीर्णन सर्वाधिक करते हैं"
}$json$::jsonb,
    true
  ),
  (
    '10000023-0011-4000-8000-000000000006', 'bseb-10-sci', 'bseb-10-sci-ch11', 'Vision Defect Diagnosis', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2024',
    'नेत्र जाँच परिदृश्य: गया के एक विद्यालय में रवि अपनी कॉपी साफ पढ़ लेता है, किंतु 4 मीटर दूर ब्लैकबोर्ड के अक्षर धुँधले दिखते हैं। डॉक्टर उसे कौन-सा चश्मा लिखेंगे?',
    'Eye Checkup Scenario: Ravi in a Gaya school reads his notebook clearly, but the blackboard 4 m away looks blurry. What lens will the doctor prescribe?',
    NULL, NULL,
    'पास साफ और दूर धुँधला = निकट-दृष्टि दोष। इसके निवारण के लिए अपसारी लेंस चाहिए।',
    'Near clear, far blurry = Myopia. It needs a diverging lens.',
    'रवि को निकट-दृष्टि दोष (Myopia) है जिसमें प्रतिबिंब रेटिना के पहले बनता है। ऋणात्मक क्षमता का अवतल (अपसारी) लेंस प्रतिबिंब को वापस रेटिना पर पहुँचाता है।',
    'Ravi has Myopia where distant rays converge before the retina. A negative-power concave (diverging) lens shifts the focus back onto the retina.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "RIBBON_DETECTIVE",
  "scene_title_hi": "विद्यालय नेत्र शिविर — सही चश्मा चुनें",
  "scene_title_en": "School Eye Camp — Choose the Right Spectacles",
  "prompt_hi": "रवि की दृष्टि ठीक करने के लिए उचित निवारण चुनें:",
  "prompt_en": "Select the right corrective prescription for Ravi:",
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "उत्तल लेंस (+P) क्योंकि उसे दीर्घ-दृष्टि दोष है",
      "label_en": "Convex lens (+P) for Hypermetropia"
    },
    {
      "id": "c2",
      "icon": "Search",
      "label_hi": "अवतल लेंस (−P) क्योंकि उसे निकट-दृष्टि दोष है",
      "label_en": "Concave lens (−P) for Myopia"
    },
    {
      "id": "c3",
      "icon": "PenTool",
      "label_hi": "समतल काँच का चश्मा (0 D)",
      "label_en": "Plain glass spectacles (0 D)"
    },
    {
      "id": "c4",
      "icon": "List",
      "label_hi": "बेलनाकार दर्पण युक्त चश्मा",
      "label_en": "Cylindrical mirror spectacles"
    }
  ],
  "correct_choice_id": "c2"
}$json$::jsonb,
    true
  ),
  (
    '10000023-0011-4000-8000-000000000007', 'bseb-10-sci', 'bseb-10-sci-ch11', 'Human Eye Image', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'मानव नेत्र के किस भाग पर किसी वस्तु का प्रतिबिंब बनता है?',
    'On which part of the human eye is the image of an object formed?',
    $json$[{"key":"A","text_hi":"रेटिना (दृष्टिपटल)","text_en":"Retina"},{"key":"B","text_hi":"कॉर्निया","text_en":"Cornea"},{"key":"C","text_hi":"परितारिका (Iris)","text_en":"Iris"},{"key":"D","text_hi":"पुतली (Pupil)","text_en":"Pupil"}]$json$::jsonb, 'A',
    'आँख के सबसे पीछे का प्रकाश-सुग्राही पर्दा कौन-सा है?',
    'Which light-sensitive screen sits at the back of the eyeball?',
    'क्रिस्टलीय लेंस प्रकाश किरणों को नेत्र के पीछे स्थित रेटिना (दृष्टिपटल) पर केंद्रित कर वास्तविक व उल्टा प्रतिबिंब बनाता है।',
    'The crystalline lens focuses light onto the Retina at the back of the eye to form a real, inverted image.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000023-0011-4000-8000-000000000008', 'bseb-10-sci', 'bseb-10-sci-ch11', 'Least Distance', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    'सामान्य नेत्र के लिए सुस्पष्ट दर्शन की न्यूनतम दूरी होती है:',
    'The least distance of distinct vision for a normal human eye is:',
    $json$[{"key":"A","text_hi":"25 m","text_en":"25 m"},{"key":"B","text_hi":"25 cm","text_en":"25 cm"},{"key":"C","text_hi":"2.5 cm","text_en":"2.5 cm"},{"key":"D","text_hi":"250 cm","text_en":"250 cm"}]$json$::jsonb, 'B',
    'पुस्तक को आँख से लगभग एक स्केल से थोड़ा कम दूरी पर रखा जाता है (सेंटीमीटर में)।',
    'Hold a textbook comfortably in front of your eyes — measure in centimetres!',
    'सामान्य स्वस्थ वयस्क नेत्र बिना तनाव के न्यूनतम 25 cm दूरी तक की वस्तु स्पष्ट देख सकता है।',
    'A normal healthy eye can clearly see objects as close as 25 cm without strain.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000023-0011-4000-8000-000000000009', 'bseb-10-sci', 'bseb-10-sci-ch11', 'Prism Surfaces', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2021',
    'काँच का एक त्रिभुजाकार प्रिज्म कितनी सतहों से घिरा होता है?',
    'How many surfaces bound a triangular glass prism?',
    $json$[{"key":"A","text_hi":"3","text_en":"3"},{"key":"B","text_hi":"4","text_en":"4"},{"key":"C","text_hi":"5","text_en":"5"},{"key":"D","text_hi":"6","text_en":"6"}]$json$::jsonb, 'C',
    '2 त्रिभुजाकार आधार और 3 आयताकार पार्श्व फलक जोड़ें!',
    'Add 2 triangular bases and 3 rectangular lateral faces!',
    'त्रिभुजाकार प्रिज्म में 2 त्रिभुजाकार आधार + 3 आयताकार पार्श्व पृष्ठ = कुल 5 सतहें होती हैं।',
    'A triangular prism consists of 2 triangular bases + 3 rectangular lateral faces = 5 surfaces in total.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000023-0011-4000-8000-000000000010', 'bseb-10-sci', 'bseb-10-sci-ch11', 'Wavelength Spectrum', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2022',
    'स्पेक्ट्रम (VIBGYOR) में किस रंग का तरंगदैर्घ्य सर्वाधिक और झुकाव सबसे कम होता है?',
    'Which colour in the visible spectrum (VIBGYOR) has the longest wavelength and bends the least?',
    $json$[{"key":"A","text_hi":"बैंगनी (Violet)","text_en":"Violet"},{"key":"B","text_hi":"नीला (Blue)","text_en":"Blue"},{"key":"C","text_hi":"हरा (Green)","text_en":"Green"},{"key":"D","text_hi":"लाल (Red)","text_en":"Red"}]$json$::jsonb, 'D',
    'इसी गुण के कारण रेलवे के खतरे के सिग्नल में यह रंग इस्तेमाल होता है।',
    'This exact property makes it ideal for railway danger signals.',
    'लाल रंग की तरंगदैर्घ्य सर्वाधिक (~700 nm) होती है, जिससे काँच में इसका वेग अधिक और विचलन न्यूनतम होता है।',
    'Red light has the longest wavelength (~700 nm), so it travels fastest in glass and suffers the least deviation.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000023-0011-4000-8000-000000000011', 'bseb-10-sci', 'bseb-10-sci-ch11', 'Twinkling of Stars', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2025',
    'रात्रि में तारों के टिमटिमाने का मुख्य कारण क्या है?',
    'What is the primary cause of the twinkling of stars at night?',
    $json$[{"key":"A","text_hi":"वायुमंडलीय अपवर्तन","text_en":"Atmospheric refraction"},{"key":"B","text_hi":"प्रकाश का परावर्तन","text_en":"Reflection of light"},{"key":"C","text_hi":"प्रकाश का प्रकीर्णन","text_en":"Scattering of light"},{"key":"D","text_hi":"प्रकाश का ध्रुवण","text_en":"Polarisation of light"}]$json$::jsonb, 'A',
    'वायुमंडल की विभिन्न परतों में तारों के प्रकाश का बार-बार मुड़ना।',
    'Repeated bending of starlight through varying layers of Earth atmosphere.',
    'तारे बिंदु-स्रोत हैं; वायुमंडल की बदलती परतों से लगातार अपवर्तन के कारण उनकी चमक बदलती दिखती है।',
    'Stars act as point sources; changing optical density of atmospheric layers causes continuous refraction and apparent flickering.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000023-0011-4000-8000-000000000012', 'bseb-10-sci', 'bseb-10-sci-ch11', 'Astronaut Sky Colour', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2020',
    'अंतरिक्ष यात्री को बाह्य अंतरिक्ष से आकाश किस रंग का दिखाई देता है?',
    'What colour does the sky appear to an astronaut in outer space?',
    $json$[{"key":"A","text_hi":"नीला","text_en":"Blue"},{"key":"B","text_hi":"काला","text_en":"Black"},{"key":"C","text_hi":"लाल","text_en":"Red"},{"key":"D","text_hi":"सफेद","text_en":"White"}]$json$::jsonb, 'B',
    'अंतरिक्ष में वायुमंडल नहीं है, इसलिए प्रकाश का कोई प्रकीर्णन नहीं होता।',
    'Outer space has no atmosphere, so no scattering of sunlight happens.',
    'वायुमंडल के अभाव में प्रकाश का प्रकीर्णन नहीं होता, अतः अंतरिक्ष यात्री को आकाश काला दिखता है।',
    'Without an atmosphere, sunlight is not scattered, making the sky appear completely black to astronauts.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000023-0011-4000-8000-000000000013', 'bseb-10-sci', 'bseb-10-sci-ch11', 'Ciliary Muscles Function', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2023',
    'अभिनेत्र लेंस की फोकस दूरी में परिवर्तन किसके द्वारा किया जाता है?',
    'The change in focal length of an eye lens is caused by the action of the:',
    $json$[{"key":"A","text_hi":"पुतली (Pupil)","text_en":"Pupil"},{"key":"B","text_hi":"दृष्टिपटल (Retina)","text_en":"Retina"},{"key":"C","text_hi":"पक्ष्माभी पेशियाँ (Ciliary Muscles)","text_en":"Ciliary muscles"},{"key":"D","text_hi":"परितारिका (Iris)","text_en":"Iris"}]$json$::jsonb, 'C',
    'वे पेशियाँ जो लेंस को खींचकर पतला या दबाकर मोटा करती हैं।',
    'The muscles that stretch or relax the crystalline lens to change its curvature.',
    'पक्ष्माभी पेशियाँ (Ciliary muscles) शिथिल या संकुचित होकर अभिनेत्र लेंस की वक्रता व फोकस दूरी को समायोजित करती हैं।',
    'Ciliary muscles contract or relax to vary the curvature and focal length of the eye lens (accommodation).',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000023-0011-4000-8000-000000000014', 'bseb-10-sci', 'bseb-10-sci-ch11', 'Myopia Power Numerical', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2024',
    'एक निकट-दृष्टि दोष वाले व्यक्ति का दूर बिंदु $80\text{ cm}$ है। दोष निवारण के लिए आवश्यक लेंस की क्षमता होगी:',
    'The far point of a myopic person is $80\text{ cm}$. What is the power of the corrective lens required?',
    $json$[{"key":"A","text_hi":"+1.25 D","text_en":"+1.25 D"},{"key":"B","text_hi":"-0.80 D","text_en":"-0.80 D"},{"key":"C","text_hi":"+0.80 D","text_en":"+0.80 D"},{"key":"D","text_hi":"-1.25 D","text_en":"-1.25 D"}]$json$::jsonb, 'D',
    '$f = -80\text{ cm} = -0.8\text{ m}$ रखकर $P = 1/f$ निकालें।',
    'Take $f = -80\text{ cm} = -0.8\text{ m}$ and compute $P = 1/f$.',
    '$u = -\infty,\ v = -80\text{ cm} \implies f = -80\text{ cm} = -0.8\text{ m}$। अतः $P = 1/(-0.8) = -1.25\text{ D}$।',
    '$f = -80\text{ cm} = -0.8\text{ m}$, giving $P = 1/(-0.8) = -1.25\text{ D}$ (concave lens).',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000023-0011-4000-8000-000000000015', 'bseb-10-sci', 'bseb-10-sci-ch11', 'Presbyopia Correction', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2022',
    'जरा-दूरदृष्टिता (Presbyopia) के निवारण के लिए किस प्रकार के लेंस का उपयोग किया जाता है?',
    'Which type of lens is used to correct Presbyopia?',
    $json$[{"key":"A","text_hi":"द्विफोकसी लेंस (Bifocal Lens)","text_en":"Bifocal lens"},{"key":"B","text_hi":"केवल अवतल लेंस","text_en":"Only concave lens"},{"key":"C","text_hi":"केवल उत्तल लेंस","text_en":"Only convex lens"},{"key":"D","text_hi":"बेलनाकार लेंस","text_en":"Cylindrical lens"}]$json$::jsonb, 'A',
    'इस चश्मे में ऊपर अवतल और नीचे उत्तल — दोनों लेंस एक साथ होते हैं।',
    'This spectacle combines an upper concave section and a lower convex section.',
    'वृद्धावस्था में समंजन क्षमता कम होने पर जरा-दूरदृष्टिता होती है, जिसे द्विफोकसी (Bifocal) लेंस से ठीक किया जाता है।',
    'Presbyopia in old age is corrected using a bifocal lens having both concave (distance) and convex (reading) parts.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000023-0011-4000-8000-000000000016', 'bseb-10-sci', 'bseb-10-sci-ch11', 'Advance Sunrise Time', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2023',
    'वायुमंडलीय अपवर्तन के कारण सूर्य वास्तविक सूर्योदय से कितने समय पहले दिखाई देने लगता है?',
    'Due to atmospheric refraction, how much earlier does the Sun become visible before actual sunrise?',
    $json$[{"key":"A","text_hi":"4 मिनट","text_en":"4 minutes"},{"key":"B","text_hi":"2 मिनट","text_en":"2 minutes"},{"key":"C","text_hi":"10 मिनट","text_en":"10 minutes"},{"key":"D","text_hi":"30 सेकंड","text_en":"30 seconds"}]$json$::jsonb, 'B',
    'सूर्योदय 2 मिनट पहले और सूर्यास्त 2 मिनट बाद — कुल दिन 4 मिनट लंबा।',
    '2 minutes before sunrise and 2 minutes after sunset, totaling 4 minutes per day.',
    'वायुमंडलीय अपवर्तन से सूर्य वास्तविक सूर्योदय से लगभग 2 मिनट पूर्व ही क्षितिज के ऊपर दिखाई देता है।',
    'Atmospheric refraction bends sunlight around the horizon so the Sun appears about 2 minutes before actual sunrise.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000023-0011-4000-8000-000000000017', 'bseb-10-sci', 'bseb-10-sci-ch11', 'Hypermetropia Numerical', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2025',
    'दीर्घ-दृष्टि दोष से पीड़ित व्यक्ति का निकट बिंदु $1\text{ m}$ है। $25\text{ cm}$ पर रखी पुस्तक पढ़ने हेतु आवश्यक लेंस की क्षमता होगी:',
    'The near point of a hypermetropic eye is $1\text{ m}$. What lens power is needed to read a book at $25\text{ cm}$?',
    $json$[{"key":"A","text_hi":"-3.0 D","text_en":"-3.0 D"},{"key":"B","text_hi":"+1.5 D","text_en":"+1.5 D"},{"key":"C","text_hi":"+3.0 D","text_en":"+3.0 D"},{"key":"D","text_hi":"+4.0 D","text_en":"+4.0 D"}]$json$::jsonb, 'C',
    '$u = -25\text{ cm},\ v = -100\text{ cm}$ को लेंस सूत्र में रखकर $f$ और $P = 100/f$ निकालें।',
    'Put $u = -25\text{ cm}$ and $v = -100\text{ cm}$ in the lens formula, then find $P = 100/f$.',
    '$\frac{1}{f} = \frac{1}{-100} - \frac{1}{-25} = \frac{3}{100} \implies f = +\frac{100}{3}\text{ cm} \implies P = \frac{100}{100/3} = +3.0\text{ D}$।',
    '$\frac{1}{f} = -\frac{1}{100} + \frac{1}{25} = \frac{3}{100} \implies f = +\frac{1}{3}\text{ m} \implies P = +3.0\text{ D}$.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000023-0011-4000-8000-000000000018', 'bseb-10-sci', 'bseb-10-sci-ch11', 'Tyndall Phenomenon', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2024',
    'टिंडल प्रभाव प्रकाश की किस परिघटना को प्रदर्शित करता है?',
    'Which optical phenomenon is demonstrated by the Tyndall effect?',
    $json$[{"key":"A","text_hi":"प्रकाश का परावर्तन","text_en":"Reflection of light"},{"key":"B","text_hi":"प्रकाश का अपवर्तन","text_en":"Refraction of light"},{"key":"C","text_hi":"प्रकाश का वर्ण विक्षेपण","text_en":"Dispersion of light"},{"key":"D","text_hi":"प्रकाश का प्रकीर्णन","text_en":"Scattering of light"}]$json$::jsonb, 'D',
    'धूल व कोलाइडी कणों से टकराकर प्रकाश चारों ओर फैलता है।',
    'Light bounces off fine colloidal particles in all directions.',
    'टिंडल प्रभाव कोलाइडी माध्यम (जैसे धुआँ, कोहरा या दूध-मिश्रित जल) के सूक्ष्म कणों द्वारा प्रकाश के प्रकीर्णन को दर्शाता है।',
    'The Tyndall effect is the scattering of light by fine colloidal particles such as smoke, fog, or diluted milk.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000023-0011-4000-8000-000000000019', 'bseb-10-sci', 'bseb-10-sci-ch11', 'Why Stars Twinkle', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2023',
    'तारे क्यों टिमटिमाते हैं, जबकि ग्रह नहीं टिमटिमाते? स्पष्ट करें।',
    'Why do stars twinkle whereas planets do not? Explain clearly.',
    NULL, NULL,
    'वायुमंडलीय अपवर्तन तथा बिंदु-स्रोत बनाम विस्तृत-स्रोत का अंतर लिखें।',
    'Contrast point-sized light source (stars) vs extended source (planets) under atmospheric refraction.',
    NULL,
    NULL,
    '1. **तारों का टिमटिमाना:** तारे पृथ्वी से अत्यधिक दूर होने के कारण प्रकाश के **बिंदु-स्रोत** जैसे प्रतीत होते हैं। पृथ्वी के वायुमंडल की बदलती परतों से तारों का प्रकाश लगातार **अपवर्तित** होता रहता है, जिससे आँख में पहुँचने वाली प्रकाश की मात्रा झिलमिलाती है और तारे टिमटिमाते दिखते हैं।
2. **ग्रहों का न टिमटिमाना:** ग्रह पृथ्वी के काफी निकट हैं, अतः वे अनेक बिंदु-स्रोतों के **विस्तृत समूह** की तरह कार्य करते हैं। सभी बिंदुओं से आने वाले प्रकाश में होने वाले परिवर्तन का औसत प्रभाव शून्य हो जाता है, इसलिए ग्रह नहीं टिमटिमाते।',
    '1. **Twinkling of Stars:** Stars are extremely distant and act as **point sources** of light. As starlight passes through continuously varying layers of Earth atmosphere, **atmospheric refraction** causes its apparent position and brightness to fluctuate continuously.
2. **Why Planets Do Not Twinkle:** Planets are much closer to Earth and behave as **extended sources** (collections of many point sources). The variations from all individual points average out to zero, nullifying the twinkling effect.',
    $json$[{"cue_hi":"तारे = बिंदु-स्रोत + वायुमंडलीय अपवर्तन","cue_en":"Stars = point source + atmospheric refraction"},{"cue_hi":"ग्रह = विस्तृत स्रोत -> औसत परिवर्तन शून्य","cue_en":"Planets = extended source -> fluctuations average to zero"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"तारों के बिंदु-स्रोत होने व वायुमंडलीय अपवर्तन का सही उल्लेख","criterion_en":"Explains stars as point sources affected by atmospheric refraction"},{"step_no":2,"marks":1,"criterion_hi":"ग्रहों के निकट व विस्तृत स्रोत होने से औसत प्रभाव शून्य होने का उल्लेख","criterion_en":"Explains planets as extended sources where fluctuations cancel out"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000023-0011-4000-8000-000000000020', 'bseb-10-sci', 'bseb-10-sci-ch11', 'Vision Defects 5M', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2025',
    'दृष्टि दोष क्या है? इसके तीन प्रमुख प्रकारों के कारण तथा लेंस द्वारा निवारण का सविस्तार वर्णन करें। यदि किसी निकट-दृष्टि दोष वाले व्यक्ति का दूर बिंदु $1.2\text{ m}$ है, तो संशोधक लेंस की क्षमता भी ज्ञात करें।',
    'What is a defect of vision? Explain the causes and lens corrections of its three main types in detail. Also calculate the power of the corrective lens for a myopic person whose far point is $1.2\text{ m}$.',
    NULL, NULL,
    'परिभाषा + तीनों दोष (कारण, प्रतिबिंब स्थिति, लेंस) + $f = -1.2\text{ m}$ से क्षमता $P$ निकालें।',
    'Define defect + cover all 3 defects (cause, image spot, lens) + compute power $P$ for $f = -1.2\text{ m}$.',
    NULL,
    NULL,
    '**चरण 1: दृष्टि दोष की परिभाषा**
जब मानव नेत्र की समंजन क्षमता कम हो जाती है और वह दूर या निकट की वस्तुओं का स्पष्ट प्रतिबिंब रेटिना पर नहीं बना पाता, तो इस अवस्था को **दृष्टि दोष** कहते हैं।

**चरण 2: निकट-दृष्टि दोष (Myopia) व दीर्घ-दृष्टि दोष (Hypermetropia)**
- **निकट-दृष्टि दोष:** निकट की वस्तु स्पष्ट पर दूर की वस्तु धुँधली दिखती है। *कारण:* अभिनेत्र लेंस की वक्रता बढ़ना या नेत्र गोलक का लंबा हो जाना, जिससे प्रतिबिंब **रेटिना से पहले** बनता है। *निवारण:* उपयुक्त ऋणात्मक क्षमता का **अवतल लेंस**।
- **दीर्घ-दृष्टि दोष:** दूर की वस्तु स्पष्ट पर निकट की वस्तु धुँधली दिखती है। *कारण:* लेंस की फोकस दूरी अधिक होना या नेत्र गोलक छोटा होना, जिससे प्रतिबिंब **रेटिना के पीछे** बनता है। *निवारण:* उपयुक्त धनात्मक क्षमता का **उत्तल लेंस**।

**चरण 3: जरा-दूरदृष्टिता (Presbyopia)**
वृद्धावस्था में पक्ष्माभी पेशियों के कमजोर होने और लेंस के लचीलेपन में कमी आने से पास व दूर दोनों की दृष्टि प्रभावित होती है। इसका निवारण **द्विफोकसी लेंस (Bifocal Lens)** से होता है (ऊपरी भाग अवतल, निचला भाग उत्तल)।

**चरण 4: संख्यात्मक हल ($1.2\text{ m}$ दूर बिंदु)**
अनंत ($u = -\infty$) की वस्तु देखने हेतु प्रतिबिंब $v = -1.2\text{ m}$ पर बनना चाहिए:
$$\frac{1}{f} = \frac{1}{v} - \frac{1}{u} = \frac{1}{-1.2} - 0 \implies f = -1.2\text{ m}$$
$$P = \frac{1}{f} = \frac{1}{-1.2} = -0.83\text{ D}$$
अतः व्यक्ति को **$-0.83\text{ D}$ क्षमता का अवतल लेंस** उपयोग करना चाहिए।',
    '**Step 1: Definition of Vision Defect**
When the eye loses its ability to accommodate properly and fails to form a sharp image of distant or near objects on the retina, it is called a **defect of vision**.

**Step 2: Myopia & Hypermetropia**
- **Myopia (Near-sightedness):** Near objects clear, distant blurry. *Causes:* Excessive curvature of eye lens or elongated eyeball; image forms **in front of retina**. *Correction:* **Concave lens** of suitable negative power.
- **Hypermetropia (Far-sightedness):** Distant objects clear, near blurry. *Causes:* Long focal length or shortened eyeball; image forms **behind retina**. *Correction:* **Convex lens** of suitable positive power.

**Step 3: Presbyopia**
In old age, weakening ciliary muscles and less flexible eye lens impair accommodation. Corrected by a **bifocal lens** (upper concave for distance, lower convex for reading).

**Step 4: Numerical Solution (Far point $= 1.2\text{ m}$)**
For $u = -\infty$ and $v = -1.2\text{ m}$:
$$\frac{1}{f} = \frac{1}{-1.2} - \frac{1}{-\infty} \implies f = -1.2\text{ m}$$
$$P = \frac{1}{-1.2} = -0.83\text{ D}$$
Hence a **concave lens of power $-0.83\text{ D}$** is required.',
    $json$[{"cue_hi":"निकट = रेटिना से पहले -> अवतल लेंस","cue_en":"Myopia = before retina -> Concave lens"},{"cue_hi":"दीर्घ = रेटिना के पीछे -> उत्तल लेंस","cue_en":"Hypermetropia = behind retina -> Convex lens"},{"cue_hi":"जरा = बुढ़ापा -> द्विफोकसी लेंस","cue_en":"Presbyopia = old age -> Bifocal lens"},{"cue_hi":"P = 1 / (-1.2) = -0.83 D","cue_en":"P = 1 / (-1.2) = -0.83 D"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"दृष्टि दोष की स्पष्ट परिभाषा","criterion_en":"Clear definition of vision defect"},{"step_no":2,"marks":1.5,"criterion_hi":"निकट-दृष्टि व दीर्घ-दृष्टि दोष के कारण, प्रतिबिंब स्थिति व निवारण लेंस","criterion_en":"Causes, image position, and corrective lenses for Myopia & Hypermetropia"},{"step_no":3,"marks":1,"criterion_hi":"जरा-दूरदृष्टिता का कारण व द्विफोकसी लेंस निवारण","criterion_en":"Cause and bifocal lens correction of Presbyopia"},{"step_no":4,"marks":1.5,"criterion_hi":"सही सूत्र से f = -1.2 m तथा P = -0.83 D (अवतल लेंस) की गणना","criterion_en":"Accurate calculation of f = -1.2 m and P = -0.83 D (concave lens)"}]$json$::jsonb,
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
-- CHAPTER 12: BSEB-10-SCI-CH12 — Electricity
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-sci-ch12',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: विद्युत (Electricity)",
  "title_en": "30-Second Mindmap: Electricity",
  "read_time_seconds": 30,
  "central_node": {
    "id": "sci12-root",
    "label_hi": "विद्युत धारा (Electricity)",
    "label_en": "Electricity",
    "subtitle_hi": "आवेश (C) · धारा (A) · विभवांतर (V) · प्रतिरोध (Ω) · BSEB 10 अंक",
    "subtitle_en": "Charge (C) · Current (A) · Voltage (V) · Resistance (Ω) · BSEB 10 Marks"
  },
  "branches": [
    {
      "id": "sci12-b1",
      "label_hi": "1. आवेश, धारा व विभवांतर",
      "label_en": "1. Charge, Current & Potential Difference",
      "color": "#1E3A8A",
      "formula_latex": "I = \\frac{Q}{t},\\quad V = \\frac{W}{Q},\\quad Q = ne",
      "children": [
        {
          "id": "sci12-b1a",
          "label_hi": "1 इलेक्ट्रॉन आवेश e = 1.6 × 10⁻¹⁹ C; 1 C में 6.25 × 10¹⁸ इलेक्ट्रॉन",
          "label_en": "Electron charge e = 1.6 × 10^-19 C; 6.25 × 10^18 electrons in 1 C"
        },
        {
          "id": "sci12-b1b",
          "label_hi": "ऐमीटर (धारा मापक) = श्रेणीक्रम; वोल्टमीटर (विभवांतर) = पार्श्वक्रम",
          "label_en": "Ammeter (current) in series; Voltmeter (voltage) in parallel"
        }
      ]
    },
    {
      "id": "sci12-b2",
      "label_hi": "2. ओम का नियम व प्रतिरोधकता",
      "label_en": "2. Ohm Law & Resistivity",
      "color": "#059669",
      "formula_latex": "V = IR,\\quad R = \\rho \\frac{l}{A}",
      "children": [
        {
          "id": "sci12-b2a",
          "label_hi": "प्रतिरोध का SI मात्रक = ओम (Ω); प्रतिरोधकता का मात्रक = Ω·m",
          "label_en": "SI unit of resistance = Ohm (Ω); resistivity = Ω·m"
        },
        {
          "id": "sci12-b2b",
          "label_hi": "R निर्भर करता है: लंबाई (l), मोटाई (A), पदार्थ व ताप पर",
          "label_en": "R depends on length (l), area (A), material & temperature"
        }
      ]
    },
    {
      "id": "sci12-b3",
      "label_hi": "3. श्रेणी व पार्श्वक्रम संयोजन",
      "label_en": "3. Series & Parallel Resistors",
      "color": "#D97706",
      "formula_latex": "R_s = R_1 + R_2 + R_3,\\quad \\frac{1}{R_p} = \\frac{1}{R_1} + \\frac{1}{R_2} + \\frac{1}{R_3}",
      "children": [
        {
          "id": "sci12-b3a",
          "label_hi": "श्रेणीक्रम: धारा समान, विभवांतर विभाजित, कुल प्रतिरोध अधिकतम",
          "label_en": "Series: same current, voltage splits, maximum total resistance"
        },
        {
          "id": "sci12-b3b",
          "label_hi": "पार्श्वक्रम: विभवांतर समान, घरेलू परिपथ में प्रयुक्त, कुल R न्यूनतम",
          "label_en": "Parallel: same voltage, used in household wiring, minimum total R"
        }
      ]
    },
    {
      "id": "sci12-b4",
      "label_hi": "4. जूल तापन नियम, शक्ति व यूनिट (kWh)",
      "label_en": "4. Joule Heating, Power & kWh Unit",
      "color": "#7C3AED",
      "formula_latex": "H = I^2 R t,\\quad P = VI = I^2 R = \\frac{V^2}{R}",
      "children": [
        {
          "id": "sci12-b4a",
          "label_hi": "विद्युत शक्ति का SI मात्रक = वाट (W); 1 HP = 746 W",
          "label_en": "SI unit of power = Watt (W); 1 Horsepower = 746 W"
        },
        {
          "id": "sci12-b4b",
          "label_hi": "1 यूनिट = 1 kWh = 3.6 × 10⁶ J (जूल)",
          "label_en": "1 Commercial Unit = 1 kWh = 3.6 × 10^6 J"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "sci12-sec1",
    "order": 1,
    "heading_hi": "1. विद्युत आवेश, धारा, विभवांतर और विद्युत परिपथ (पानी की टंकी से समझें)",
    "heading_en": "1. Electric Charge, Current, Potential Difference & Circuit Diagram",
    "analogy_hi": "गाँव की छत पर रखी पानी की टंकी की कल्पना कीजिए: टंकी की ऊँचाई का दबाव **विभवांतर ($V$)** है, पाइप में बहने वाले पानी की दर **विद्युत धारा ($I$)** है, और पाइप में फँसा कचरा या संकरापन **प्रतिरोध ($R$)** है! बिना ऊँचाई के अंतर के पानी नहीं बहता — वैसे ही बिना विभवांतर (बैटरी) के तार में धारा नहीं बहती!",
    "analogy_en": "Picture a rooftop water tank in a village home: the water pressure height is **Potential Difference ($V$)**, the water flow rate through the pipe is **Electric Current ($I$)**, and pipe narrowness/friction is **Resistance ($R$)**! Just as water flows only with a pressure difference, current flows only when a cell maintains a potential difference!",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "बंद विद्युत परिपथ (बैटरी, कुंजी, ऐमीटर श्रेणी में व वोल्टमीटर पार्श्व में)",
      "title_en": "Closed Electric Circuit (Ammeter in Series & Voltmeter in Parallel)",
      "caption_hi": "विद्युत धारा सदैव बैटरी के धन (+) टर्मिनल से ऋण (−) टर्मिनल की ओर दिखाई जाती है (इलेक्ट्रॉन प्रवाह के विपरीत)।",
      "caption_en": "Conventional current flows from the positive (+) to negative (−) terminal of the battery (opposite to electron drift).",
      "viewBox": "0 0 640 270",
      "elements": [
        {
          "kind": "rect",
          "x": 90,
          "y": 80,
          "width": 460,
          "height": 145,
          "rx": 4,
          "fill": "none",
          "stroke": "#1E3A8A",
          "strokeWidth": 3
        },
        {
          "kind": "rect",
          "x": 255,
          "y": 65,
          "width": 130,
          "height": 30,
          "rx": 4,
          "fill": "#FEF3C7",
          "stroke": "#D97706",
          "strokeWidth": 2.5
        },
        {
          "kind": "line",
          "x1": 255,
          "y1": 80,
          "x2": 255,
          "y2": 32,
          "stroke": "#059669",
          "strokeWidth": 2
        },
        {
          "kind": "line",
          "x1": 385,
          "y1": 80,
          "x2": 385,
          "y2": 32,
          "stroke": "#059669",
          "strokeWidth": 2
        },
        {
          "kind": "line",
          "x1": 255,
          "y1": 32,
          "x2": 385,
          "y2": 32,
          "stroke": "#059669",
          "strokeWidth": 2
        },
        {
          "kind": "circle",
          "cx": 320,
          "cy": 32,
          "r": 18,
          "fill": "#ECFDF5",
          "stroke": "#059669",
          "strokeWidth": 2.5
        },
        {
          "kind": "circle",
          "cx": 165,
          "cy": 80,
          "r": 18,
          "fill": "#EFF6FF",
          "stroke": "#2563EB",
          "strokeWidth": 2.5
        },
        {
          "kind": "rect",
          "x": 280,
          "y": 207,
          "width": 80,
          "height": 36,
          "rx": 4,
          "fill": "#FFFFFF",
          "stroke": "#FFFFFF",
          "strokeWidth": 1
        },
        {
          "kind": "line",
          "x1": 304,
          "y1": 205,
          "x2": 304,
          "y2": 245,
          "stroke": "#DC2626",
          "strokeWidth": 4
        },
        {
          "kind": "line",
          "x1": 322,
          "y1": 215,
          "x2": 322,
          "y2": 235,
          "stroke": "#0F172A",
          "strokeWidth": 5
        },
        {
          "kind": "line",
          "x1": 338,
          "y1": 205,
          "x2": 338,
          "y2": 245,
          "stroke": "#DC2626",
          "strokeWidth": 4
        },
        {
          "kind": "line",
          "x1": 354,
          "y1": 215,
          "x2": 354,
          "y2": 235,
          "stroke": "#0F172A",
          "strokeWidth": 5
        },
        {
          "kind": "circle",
          "cx": 455,
          "cy": 225,
          "r": 14,
          "fill": "#F8FAFC",
          "stroke": "#475569",
          "strokeWidth": 2
        },
        {
          "kind": "circle",
          "cx": 455,
          "cy": 225,
          "r": 4,
          "fill": "#0F172A"
        },
        {
          "kind": "arrow",
          "x1": 90,
          "y1": 170,
          "x2": 90,
          "y2": 120,
          "stroke": "#DC2626",
          "strokeWidth": 3
        },
        {
          "kind": "arrow",
          "x1": 550,
          "y1": 120,
          "x2": 550,
          "y2": 170,
          "stroke": "#DC2626",
          "strokeWidth": 3
        },
        {
          "kind": "label",
          "x": 165,
          "y": 85,
          "text_hi": "A",
          "text_en": "A",
          "fill": "#2563EB",
          "fontSize": 15,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 320,
          "y": 37,
          "text_hi": "V",
          "text_en": "V",
          "fill": "#059669",
          "fontSize": 15,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 320,
          "y": 85,
          "text_hi": "प्रतिरोधक (R)",
          "text_en": "Resistor (R)",
          "fill": "#92400E",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 165,
          "y": 116,
          "text_hi": "ऐमीटर (श्रेणी)",
          "text_en": "Ammeter (Series)",
          "fill": "#2563EB",
          "fontSize": 11,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 455,
          "y": 37,
          "text_hi": "वोल्टमीटर (पार्श्व)",
          "text_en": "Voltmeter (Parallel)",
          "fill": "#059669",
          "fontSize": 12,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "label",
          "x": 328,
          "y": 262,
          "text_hi": "बैटरी (+ / −)",
          "text_en": "Battery (+ / −)",
          "fill": "#DC2626",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 455,
          "y": 258,
          "text_hi": "बंद कुंजी (K)",
          "text_en": "Closed Key (K)",
          "fill": "#334155",
          "fontSize": 11,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 56,
          "y": 148,
          "text_hi": "धारा I",
          "text_en": "Current I",
          "fill": "#DC2626",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        }
      ]
    },
    "concept_md_hi": "### मूल भौतिक राशियाँ व उनके SI मात्रक (100% BSEB परीक्षा उपयोगी)\n1. **विद्युत आवेश ($Q$):** SI मात्रक **कूलॉम ($\\text{C}$)**। एक इलेक्ट्रॉन पर आवेश $e = 1.6 \\times 10^{-19}\\text{ C}$ होता है। $1\\text{ C}$ आवेश में इलेक्ट्रॉनों की संख्या:\n$$n = \\frac{Q}{e} = \\frac{1}{1.6 \\times 10^{-19}} = 6.25 \\times 10^{18} \\text{ electrons}$$\n2. **विद्युत धारा ($I$):** आवेश प्रवाह की दर। SI मात्रक **ऐम्पियर ($\\text{A}$)**।\n$$I = \\frac{Q}{t} \\implies 1\\text{ A} = \\frac{1\\text{ C}}{1\\text{ s}}$$\n- धारा मापने का यंत्र: **ऐमीटर (Ammeter)** — परिपथ में सदैव **श्रेणीक्रम (Series)** में जुड़ता है और इसका प्रतिरोध बहुत कम होता है।\n3. **विद्युत विभवांतर ($V$):** एकांक धन आवेश को एक बिंदु से दूसरे बिंदु तक ले जाने में किया गया कार्य। SI मात्रक **वोल्ट ($\\text{V}$)**।\n$$V = \\frac{W}{Q} \\implies 1\\text{ V} = \\frac{1\\text{ J}}{1\\text{ C}}$$\n- विभवांतर मापने का यंत्र: **वोल्टमीटर (Voltmeter)** — सदैव **पार्श्वक्रम (Parallel)** में जुड़ता है और इसका प्रतिरोध बहुत उच्च होता है।",
    "concept_md_en": "### Core Electrical Quantities & Their SI Units\n1. **Electric Charge ($Q$):** SI unit is **Coulomb ($\\text{C}$)**. Charge on one electron $e = 1.6 \\times 10^{-19}\\text{ C}$. Electrons in $1\\text{ C}$:\n$$n = \\frac{Q}{e} = \\frac{1}{1.6 \\times 10^{-19}} = 6.25 \\times 10^{18} \\text{ electrons}$$\n2. **Electric Current ($I$):** Rate of flow of electric charge. SI unit is **Ampere ($\\text{A}$)**.\n$$I = \\frac{Q}{t} \\implies 1\\text{ A} = \\frac{1\\text{ C}}{1\\text{ s}}$$\n- Instrument: **Ammeter** — always connected in **Series** (very low resistance).\n3. **Potential Difference ($V$):** Work done per unit charge moved between two points. SI unit is **Volt ($\\text{V}$)**.\n$$V = \\frac{W}{Q} \\implies 1\\text{ V} = \\frac{1\\text{ J}}{1\\text{ C}}$$\n- Instrument: **Voltmeter** — always connected in **Parallel** (very high resistance).",
    "exam_tip_hi": "गारंटीड BSEB MCQ: \"ऐमीटर को परिपथ में कैसे जोड़ा जाता है?\" → **श्रेणीक्रम (Series)**। \"वोल्टमीटर को कैसे जोड़ा जाता है?\" → **समांतर/पार्श्वक्रम (Parallel)**।",
    "exam_tip_en": "Guaranteed BSEB MCQs: Ammeter is connected in **Series**; Voltmeter is connected in **Parallel**.",
    "glossary_terms": [
      {
        "term_hi": "1 ऐम्पियर",
        "term_en": "1 Ampere",
        "pronunciation_hi": "वन ऐम्पियर",
        "definition_hi": "जब चालक से 1 सेकंड में 1 कूलॉम आवेश प्रवाहित हो, तो धारा 1 ऐम्पियर कहलाती है ($1\\text{ A} = 1\\text{ C/s}$)।",
        "definition_en": "Current when 1 Coulomb of charge flows through a cross-section in 1 second ($1\\text{ A} = 1\\text{ C/s}$)."
      },
      {
        "term_hi": "1 वोल्ट",
        "term_en": "1 Volt",
        "pronunciation_hi": "वन वोल्ट",
        "definition_hi": "यदि 1 कूलॉम आवेश को दो बिंदुओं के बीच ले जाने में 1 जूल कार्य हो, तो विभवांतर 1 वोल्ट है ($1\\text{ V} = 1\\text{ J/C}$)।",
        "definition_en": "Potential difference when 1 Joule of work moves 1 Coulomb of charge between two points."
      }
    ],
    "quick_check": {
      "q_hi": "यदि किसी बल्ब के तंतु से $0.5\\text{ A}$ की धारा $10$ मिनट तक प्रवाहित हो, तो कितना आवेश प्रवाहित होगा?",
      "q_en": "If a current of $0.5\\text{ A}$ flows through a bulb filament for $10\\text{ minutes}$, how much charge flows?",
      "answer_hi": "$t = 10 \\times 60 = 600\\text{ s}$। अतः $Q = I \\times t = 0.5 \\times 600 = 300\\text{ C}$।",
      "answer_en": "$t = 10 \\times 60 = 600\\text{ s}$. Therefore $Q = I \\times t = 0.5 \\times 600 = 300\\text{ C}$."
    }
  },
  {
    "id": "sci12-sec2",
    "order": 2,
    "heading_hi": "2. ओम का नियम, प्रतिरोध और प्रतिरोधकता (संपूर्ण सूत्र कार्ड)",
    "heading_en": "2. Ohm Law, Resistance & Resistivity (Master Formula Card)",
    "analogy_hi": "गाँव के पंपसेट का मोटर जितना अधिक वोल्टेज पाता है, उतनी ही तेज़ धारा खींचता है — यही **ओम का नियम ($V \\propto I$)** है! और मोटे ताँबे के तार की जगह पतला लंबा तार लगाने पर बिजली गिरती (वोल्टेज ड्रॉप होती) है क्योंकि लंबाई बढ़ने पर प्रतिरोध बढ़ता है और मोटाई घटने पर प्रतिरोध बढ़ता है ($R = \\rho l / A$)!",
    "analogy_en": "The higher the voltage across a circuit, the higher the current — that is **Ohm Law ($V \\propto I$)**! And replacing a thick copper cable with a long thin wire causes heavy voltage drop because resistance grows with length and shrinks with cross-sectional area ($R = \\rho l / A$)!",
    "visual_diagram": {
      "type": "FORMULA_CARD",
      "title_hi": "विद्युत अध्याय के सभी स्वर्णिम सूत्र (SI मात्रक सहित)",
      "title_en": "All Golden Formulas of Electricity (with SI Units)",
      "formulas": [
        {
          "latex": "I = \\frac{Q}{t},\\quad V = \\frac{W}{Q}",
          "meaning_hi": "विद्युत धारा और विभवांतर के मूल सूत्र",
          "meaning_en": "Basic electric current and potential difference formulas",
          "unit": "A (C/s), V (J/C)"
        },
        {
          "latex": "V = I R \\iff R = \\frac{V}{I}",
          "meaning_hi": "ओम का नियम (नियत ताप पर V और I का अनुपात नियत)",
          "meaning_en": "Ohm Law (at constant temperature V/I is constant)",
          "unit": "Ohm (Omega)"
        },
        {
          "latex": "R = \\rho \\frac{l}{A}",
          "meaning_hi": "प्रतिरोध व प्रतिरोधकता संबंध (लम्बाई l, क्षेत्रफल A)",
          "meaning_en": "Resistance in terms of resistivity, length l, and area A",
          "unit": "rho in Ohm-m"
        },
        {
          "latex": "R_s = R_1 + R_2 + R_3,\\quad \\frac{1}{R_p} = \\frac{1}{R_1} + \\frac{1}{R_2} + \\frac{1}{R_3}",
          "meaning_hi": "श्रेणीक्रम (Series) और पार्श्वक्रम (Parallel) समतुल्य प्रतिरोध",
          "meaning_en": "Equivalent resistance in Series and Parallel combinations",
          "unit": "Ohm"
        },
        {
          "latex": "H = I^2 R t = V I t = \\frac{V^2}{R} t",
          "meaning_hi": "जूल का तापन नियम (उत्पन्न ऊष्मा)",
          "meaning_en": "Joule Law of Heating (Heat produced)",
          "unit": "Joule (J)"
        },
        {
          "latex": "P = V I = I^2 R = \\frac{V^2}{R},\\quad 1\\text{ kWh} = 3.6 \\times 10^6\\text{ J}",
          "meaning_hi": "विद्युत शक्ति तथा 1 व्यावसायिक यूनिट (kWh)",
          "meaning_en": "Electric power and 1 commercial unit (kWh)",
          "unit": "Watt (W), kWh"
        }
      ]
    },
    "concept_md_hi": "### ओम का नियम (Ohm Law — 1827)\nनियत ताप पर किसी धातु के तार में प्रवाहित होने वाली विद्युत धारा ($I$), उसके सिरों के बीच के विभवांतर ($V$) के **समानुपाती** होती है:\n$$V \\propto I \\implies V = IR$$\nयहाँ $R$ एक नियतांक है जिसे चालक का **प्रतिरोध (Resistance)** कहते हैं। इसका SI मात्रक **ओम ($\\Omega$)** है ($1\\ \\Omega = 1\\text{ V}/1\\text{ A}$)। $V$ और $I$ का ग्राफ़ मूलबिंदु से गुजरती एक **सरल रेखा** होता है।\n\n### प्रतिरोध किन 4 कारकों पर निर्भर करता है?\n1. चालक की लंबाई ($l$) के समानुपाती: $R \\propto l$\n2. अनुप्रस्थ काट के क्षेत्रफल ($A$) के व्युत्क्रमानुपाती: $R \\propto \\frac{1}{A}$\n3. चालक के पदार्थ की प्रकृति (प्रतिरोधकता $\\rho$)\n4. ताप (धातुओं में ताप बढ़ने पर $R$ बढ़ता है)\n$$R = \\rho \\frac{l}{A}$$\n- **प्रतिरोधकता ($\\rho$)** केवल पदार्थ की प्रकृति और ताप पर निर्भर करती है (लंबाई या मोटाई पर नहीं)। इसका SI मात्रक **ओम-मीटर ($\\Omega\\cdot\\text{m}$)** है।\n- विद्युत हीटर/इस्त्री के तापन अवयव में **नाइक्रोम (मिश्रधातु)** का उपयोग होता है क्योंकि इसकी प्रतिरोधकता उच्च होती है और उच्च ताप पर यह शीघ्र ऑक्सीकृत (जलता) नहीं है।\n- बल्ब के तंतु में **टंगस्टन (W)** प्रयुक्त होता है क्योंकि इसका गलनांक अत्यंत उच्च ($3380^\\circ\\text{C}$) होता है।",
    "concept_md_en": "### Ohm Law (1827)\nAt constant temperature, the electric current ($I$) flowing through a metallic conductor is **directly proportional** to the potential difference ($V$) across its ends:\n$$V \\propto I \\implies V = IR$$\nHere $R$ is the **Resistance** of the conductor, with SI unit **Ohm ($\\Omega$)** ($1\\ \\Omega = 1\\text{ V}/1\\text{ A}$). The $V$-$I$ graph is a **straight line** passing through the origin.\n\n### 4 Factors Affecting Resistance\n1. Directly proportional to length: $R \\propto l$\n2. Inversely proportional to cross-sectional area: $R \\propto 1/A$\n3. Nature of material (resistivity $\\rho$)\n4. Temperature (increases with temperature in metals)\n$$R = \\rho \\frac{l}{A}$$\n- **Resistivity ($\\rho$)** depends only on material and temperature (independent of length/area); SI unit is **$\\Omega\\cdot\\text{m}$**.\n- **Nichrome (alloy)** is used in electric irons/toasters because it has high resistivity and does not oxidise (burn) easily at red-hot temperatures.\n- **Tungsten (W)** is used for bulb filaments due to its ultra-high melting point ($3380^\\circ\\text{C}$).",
    "exam_tip_hi": "BSEB का प्रसिद्ध ट्रैप प्रश्न: \"प्रतिरोधकता का SI मात्रक क्या है?\" → **ओम-मीटर ($\\Omega\\cdot\\text{m}$)** (जल्दबाज़ी में केवल ओम न टिक करें — ओम प्रतिरोध का मात्रक है!)।",
    "exam_tip_en": "Classic BSEB trap: SI unit of Resistance is **Ohm ($\\Omega$)**, whereas SI unit of Resistivity is **Ohm-metre ($\\Omega\\cdot\\text{m}$)**!",
    "glossary_terms": [
      {
        "term_hi": "प्रतिरोधकता",
        "term_en": "Resistivity",
        "pronunciation_hi": "रेज़िस्टिविटी",
        "definition_hi": "एकांक लंबाई और एकांक अनुप्रस्थ काट क्षेत्रफल वाले पदार्थ का प्रतिरोध; SI मात्रक $\\Omega\\cdot\\text{m}$।",
        "definition_en": "Characteristic resistance of a material of unit length and unit cross-sectional area; SI unit $\\Omega\\cdot\\text{m}$."
      },
      {
        "term_hi": "ओम का नियम",
        "term_en": "Ohm Law",
        "pronunciation_hi": "ओम्स लॉ",
        "definition_hi": "नियत ताप पर चालक के सिरों का विभवांतर प्रवाहित धारा के समानुपाती होता है ($V = IR$)।",
        "definition_en": "At constant temperature, potential difference across a conductor is directly proportional to current ($V = IR$)."
      }
    ],
    "quick_check": {
      "q_hi": "किसी तार को खींचकर उसकी लंबाई दोगुनी (और क्षेत्रफल आधा) कर दी जाए, तो उसका नया प्रतिरोध कितने गुना हो जाएगा?",
      "q_en": "If a wire is stretched to double its length (halving its area), how many times does its resistance become?",
      "answer_hi": "नया प्रतिरोध **4 गुना** हो जाएगा ($R' = \\rho \\frac{2l}{A/2} = 4 R$), जबकि प्रतिरोधकता $\\rho$ अपरिवर्तित रहेगी।",
      "answer_en": "New resistance becomes **4 times** ($R' = \\rho \\frac{2l}{A/2} = 4 R$), while resistivity $\\rho$ stays unchanged."
    }
  },
  {
    "id": "sci12-sec3",
    "order": 3,
    "heading_hi": "3. प्रतिरोधकों का श्रेणीक्रम और पार्श्वक्रम संयोजन (घरेलू वायरिंग का रहस्य)",
    "heading_en": "3. Resistors in Series & Parallel (Secret Behind Home Wiring)",
    "analogy_hi": "दीपावली की झालर में यदि एक छोटा बल्ब फ्यूज हो जाए तो पूरी लड़ी बुझ जाती है क्योंकि वे **श्रेणीक्रम (Series)** में जुड़े हैं। लेकिन आपके घर में जब कमरे का बल्ब फ्यूज होता है तो पंखा और टीवी चलते रहते हैं — क्योंकि घर के सभी उपकरण **पार्श्वक्रम (Parallel)** में जुड़े हैं और हर उपकरण को पूरा $220\\text{ V}$ मिलता है!",
    "analogy_en": "In Diwali decorative fairy lights, if one bulb fuses the whole string goes dark because they are in **Series**. Yet in your home, if a bedroom bulb fuses, the fan and TV keep working seamlessly because household wiring is in **Parallel**, giving every appliance the full $220\\text{ V}$!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "श्रेणीक्रम (Series) बनाम पार्श्वक्रम (Parallel) संयोजन — पूर्ण तुलना",
      "title_en": "Series vs Parallel Combination of Resistors — Complete Comparison",
      "headers_hi": [
        "विशेषता",
        "श्रेणीक्रम संयोजन (Series)",
        "पार्श्वक्रम संयोजन (Parallel)"
      ],
      "headers_en": [
        "Property",
        "Series Combination",
        "Parallel Combination"
      ],
      "rows": [
        {
          "cells_hi": [
            "समतुल्य प्रतिरोध सूत्र",
            "Rs = R1 + R2 + R3",
            "1/Rp = 1/R1 + 1/R2 + 1/R3"
          ],
          "cells_en": [
            "Equivalent Resistance",
            "Rs = R1 + R2 + R3",
            "1/Rp = 1/R1 + 1/R2 + 1/R3"
          ]
        },
        {
          "cells_hi": [
            "विद्युत धारा (I)",
            "प्रत्येक प्रतिरोधक में समान धारा प्रवाहित होती है",
            "धारा प्रतिरोध के अनुसार शाखाओं में बँट जाती है (I = I1 + I2)"
          ],
          "cells_en": [
            "Electric Current (I)",
            "Same current flows through every resistor",
            "Current divides among branches (I = I1 + I2)"
          ]
        },
        {
          "cells_hi": [
            "विभवांतर (V)",
            "विभवांतर विभाजित हो जाता है (V = V1 + V2)",
            "प्रत्येक प्रतिरोधक के सिरों पर समान विभवांतर (220 V)"
          ],
          "cells_en": [
            "Potential Difference (V)",
            "Voltage divides across resistors (V = V1 + V2)",
            "Same potential difference across every branch (220 V)"
          ]
        },
        {
          "cells_hi": [
            "परिणामी प्रतिरोध का मान",
            "सबसे बड़े प्रतिरोधक से भी अधिक (अधिकतम)",
            "सबसे छोटे प्रतिरोधक से भी कम (न्यूनतम)"
          ],
          "cells_en": [
            "Net Resistance Magnitude",
            "Greater than the largest individual resistor (maximum)",
            "Smaller than the smallest individual resistor (minimum)"
          ]
        },
        {
          "cells_hi": [
            "एक उपकरण खराब होने पर",
            "पूरा परिपथ टूट जाता है, सब बंद हो जाते हैं",
            "अन्य सभी उपकरण स्वतंत्र रूप से चलते रहते हैं"
          ],
          "cells_en": [
            "If one appliance fails",
            "Entire circuit breaks and stops working",
            "All other appliances continue working independently"
          ]
        }
      ]
    },
    "concept_md_hi": "### हल उदाहरण: $2\\ \\Omega$, $3\\ \\Omega$ और $6\\ \\Omega$ के तीन प्रतिरोधक\n1. **अधिकतम प्रतिरोध (श्रेणीक्रम):**\n$$R_s = 2 + 3 + 6 = 11\\ \\Omega$$\n2. **न्यूनतम प्रतिरोध (पार्श्वक्रम):**\n$$\\frac{1}{R_p} = \\frac{1}{2} + \\frac{1}{3} + \\frac{1}{6} = \\frac{3 + 2 + 1}{6} = \\frac{6}{6} = 1 \\implies R_p = 1\\ \\Omega$$\n3. **मिश्रित संयोजन ($4\\ \\Omega$ प्राप्त करना):**\n$3\\ \\Omega$ और $6\\ \\Omega$ को पार्श्वक्रम में जोड़ें: $R' = \\frac{3 \\times 6}{3 + 6} = \\frac{18}{9} = 2\\ \\Omega$। अब इसे $2\\ \\Omega$ के साथ श्रेणीक्रम में जोड़ें: $R_{\\text{total}} = 2 + 2 = 4\\ \\Omega$!\n\n### घरेलू परिपथ में पार्श्वक्रम (Parallel) के 3 लाभ (2M/5M PYQ)\n1. प्रत्येक उपकरण को समान वोल्टेज ($220\\text{ V}$) और आवश्यकतानुसार धारा मिलती है।\n2. हर उपकरण का अलग स्विच होता है; एक के फ्यूज होने पर बाकी बंद नहीं होते।\n3. कुल परिपथ प्रतिरोध कम रहता है जिससे धारा प्रवाह सुगम होता है।",
    "concept_md_en": "### Worked Example: Resistors of $2\\ \\Omega$, $3\\ \\Omega$, and $6\\ \\Omega$\n1. **Maximum Resistance (Series):**\n$$R_s = 2 + 3 + 6 = 11\\ \\Omega$$\n2. **Minimum Resistance (Parallel):**\n$$\\frac{1}{R_p} = \\frac{1}{2} + \\frac{1}{3} + \\frac{1}{6} = \\frac{3 + 2 + 1}{6} = 1 \\implies R_p = 1\\ \\Omega$$\n3. **Mixed Combination (to obtain $4\\ \\Omega$):**\nConnect $3\\ \\Omega$ and $6\\ \\Omega$ in parallel: $R' = \\frac{3 \\times 6}{3 + 6} = 2\\ \\Omega$. Connect this in series with $2\\ \\Omega$: $R_{\\text{total}} = 2 + 2 = 4\\ \\Omega$!\n\n### 3 Advantages of Parallel Wiring in Homes\n1. Every appliance receives full $220\\text{ V}$ and draws the exact current it needs.\n2. Each device has an independent switch; failure of one does not shut down others.\n3. Total equivalent resistance of the household circuit stays low.",
    "exam_tip_hi": "दो प्रतिरोधकों $R_1, R_2$ के पार्श्वक्रम के लिए तेज़ शॉर्टकट सूत्र याद रखें: $R_p = \\frac{R_1 R_2}{R_1 + R_2}$। और यदि $n$ समान प्रतिरोध $R$ पार्श्वक्रम में हों, तो $R_p = R / n$!",
    "exam_tip_en": "Fast shortcut for two parallel resistors: $R_p = \\frac{R_1 R_2}{R_1 + R_2}$. For $n$ identical resistors of value $R$ in parallel, $R_p = R / n$!",
    "glossary_terms": [
      {
        "term_hi": "समतुल्य प्रतिरोध",
        "term_en": "Equivalent Resistance",
        "pronunciation_hi": "इक्विवैलेंट रेज़िस्टेंस",
        "definition_hi": "वह एकल प्रतिरोध जो किसी परिपथ में जुड़े अनेक प्रतिरोधकों के समान धारा प्रवाहित होने दे।",
        "definition_en": "Single effective resistance that draws the same total current as a network of resistors."
      },
      {
        "term_hi": "पार्श्वक्रम संयोजन",
        "term_en": "Parallel Combination",
        "pronunciation_hi": "पैरेलल कॉम्बिनेशन",
        "definition_hi": "वह संयोजन जिसमें सभी प्रतिरोधकों के दोनों सिरे समान दो बिंदुओं से जुड़े हों और विभवांतर समान रहे।",
        "definition_en": "Arrangement where all resistors connect across the same two terminals with equal potential difference."
      }
    ],
    "quick_check": {
      "q_hi": "$10\\ \\Omega$ के दो प्रतिरोधकों को पार्श्वक्रम में जोड़ने पर समतुल्य प्रतिरोध कितना होगा?",
      "q_en": "What is the equivalent resistance when two $10\\ \\Omega$ resistors are connected in parallel?",
      "answer_hi": "$R_p = R / 2 = 10 / 2 = 5\\ \\Omega$।",
      "answer_en": "$R_p = R / 2 = 10 / 2 = 5\\ \\Omega$."
    }
  },
  {
    "id": "sci12-sec4",
    "order": 4,
    "heading_hi": "4. जूल का तापन नियम, विद्युत शक्ति और गाँव का बिजली बिल (kWh)",
    "heading_en": "4. Joule Law of Heating, Electric Power & Village Electricity Bill (kWh)",
    "analogy_hi": "जब आप अपने घर का बिजली मीटर देखते हैं तो उसमें \"यूनिट\" (kWh) चलती है! यदि बिहार के किसी घर में $400\\text{ W}$ का फ्रिज रोज़ $8$ घंटे चलता है, तो 30 दिन में कितने यूनिट बिजली खपत होगी और ₹6 प्रति यूनिट के दर से बिल कितना आएगा? आइए ठीक इसी सूत्र से निकालते हैं!",
    "analogy_en": "Your home electricity meter counts energy in \"Units\" (kWh)! If a $400\\text{ W}$ refrigerator runs $8\\text{ hours/day}$ in a Bihar household for 30 days, how many units are consumed and what is the bill at Rs 6/unit? Let us compute it right now!",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "विद्युत शक्ति (W) से मासिक बिजली बिल (₹) की गणना प्रक्रिया",
      "title_en": "Step-by-Step Flow: From Electric Power (W) to Monthly Electricity Bill",
      "direction": "LR",
      "steps": [
        {
          "id": "e1",
          "label_hi": "1. कुल वाट (P)",
          "label_en": "1. Total Power (W)",
          "detail_hi": "सभी उपकरणों की शक्ति वाट में जोड़ें",
          "detail_en": "Sum watt ratings of appliances",
          "accent": "indigo"
        },
        {
          "id": "e2",
          "label_hi": "2. कुल घंटे (t)",
          "label_en": "2. Total Hours (h)",
          "detail_hi": "दैनिक घंटे × दिनों की संख्या",
          "detail_en": "Hours per day × Number of days",
          "accent": "amber"
        },
        {
          "id": "e3",
          "label_hi": "3. यूनिट (kWh)",
          "label_en": "3. Units (kWh)",
          "detail_hi": "Units = (W × h) / 1000",
          "detail_en": "Units = (W × h) / 1000",
          "accent": "emerald"
        },
        {
          "id": "e4",
          "label_hi": "4. कुल बिल (₹)",
          "label_en": "4. Monthly Bill",
          "detail_hi": "यूनिट × प्रति यूनिट दर",
          "detail_en": "Total Units × Tariff rate",
          "accent": "slate"
        }
      ],
      "edges": [
        {
          "from": "e1",
          "to": "e2",
          "label_hi": "गुणा",
          "label_en": "Multiply"
        },
        {
          "from": "e2",
          "to": "e3",
          "label_hi": "÷ 1000",
          "label_en": "÷ 1000"
        },
        {
          "from": "e3",
          "to": "e4",
          "label_hi": "× दर",
          "label_en": "× Rate"
        }
      ]
    },
    "concept_md_hi": "### जूल का तापन नियम (Joule Law of Heating)\nकिसी प्रतिरोधक ($R$) में $I$ धारा $t$ समय तक प्रवाहित होने पर उत्पन्न ऊष्मा ($H$):\n$$H = I^2 R t$$\nअर्थात् उत्पन्न ऊष्मा: (1) धारा के वर्ग ($I^2$) के समानुपाती, (2) प्रतिरोध ($R$) के समानुपाती, तथा (3) समय ($t$) के समानुपाती होती है।\n- **व्यावहारिक उपयोग:** विद्युत इस्त्री, टोस्टर, गीज़र, बल्ब का टंगस्टन तंतु (आर्गन/नाइट्रोजन अक्रिय गैस भरी जाती है ताकि तंतु का ऑक्सीकरण न हो), तथा **विद्युत फ्यूज़** (कम गलनांक वाला टिन-लेड मिश्रधातु तार जो श्रेणीक्रम में लगता है)।\n\n### विद्युत शक्ति व व्यावसायिक मात्रक (kWh)\n$$P = VI = I^2 R = \\frac{V^2}{R}, \\qquad 1\\text{ kWh} = 1000\\text{ W} \\times 3600\\text{ s} = 3.6 \\times 10^6\\text{ J}$$\n\n### हल बिजली बिल उदाहरण\n$400\\text{ W}$ का फ्रिज $8$ घंटे/दिन × $30$ दिन:\n$$\\text{Energy} = \\frac{400 \\times 8 \\times 30}{1000} = 96\\text{ kWh} \\ (96\\text{ Units})$$\nयदि दर ₹6 प्रति यूनिट हो, तो मासिक बिल $= 96 \\times 6 = 576$ रुपये!",
    "concept_md_en": "### Joule Law of Heating\nHeat ($H$) produced in a resistor $R$ carrying current $I$ for time $t$ is:\n$$H = I^2 R t$$\nHeat is directly proportional to: (1) square of current ($I^2$), (2) resistance ($R$), and (3) time ($t$).\n- **Applications:** Electric iron, heater, geyser, tungsten bulb filament (filled with inert Argon/Nitrogen gas to prolong filament life), and **Electric Fuse** (low-melting tin-lead alloy wire connected in series).\n\n### Electric Power & Commercial Energy Unit (kWh)\n$$P = VI = I^2 R = \\frac{V^2}{R}, \\qquad 1\\text{ kWh} = 1000\\text{ W} \\times 3600\\text{ s} = 3.6 \\times 10^6\\text{ J}$$\n\n### Worked Electricity Bill Example\nA $400\\text{ W}$ fridge running $8\\text{ h/day}$ for $30\\text{ days}$:\n$$\\text{Energy} = \\frac{400 \\times 8 \\times 30}{1000} = 96\\text{ kWh} \\ (96\\text{ Units})$$\nAt Rs 6 per unit, the monthly cost $= 96 \\times 6 = \\text{Rs } 576$.",
    "exam_tip_hi": "बिहार बोर्ड में हर साल पूछा जाने वाला तथ्य: $1\\text{ kWh} = 3.6 \\times 10^6\\text{ J}$ तथा **1 अश्वशक्ति (1 HP) = 746 W**। और ध्यान दें: kWh **विद्युत ऊर्जा** का मात्रक है, शक्ति का नहीं!",
    "exam_tip_en": "Repeated BSEB facts: $1\\text{ kWh} = 3.6 \\times 10^6\\text{ J}$ and **1 Horsepower (1 HP) = 746 W**. Also remember: kWh is a unit of **electrical energy**, NOT power!",
    "glossary_terms": [
      {
        "term_hi": "किलोवाट-घंटा (kWh)",
        "term_en": "Kilowatt-hour (kWh)",
        "pronunciation_hi": "किलोवाट-आवर",
        "definition_hi": "विद्युत ऊर्जा का व्यावसायिक मात्रक (1 यूनिट); $1\\text{ kWh} = 3.6 \\times 10^6\\text{ J}$।",
        "definition_en": "Commercial unit of electrical energy (1 Board of Trade Unit); $1\\text{ kWh} = 3.6 \\times 10^6\\text{ J}$."
      },
      {
        "term_hi": "विद्युत फ्यूज़",
        "term_en": "Electric Fuse",
        "pronunciation_hi": "इलेक्ट्रिक फ्यूज़",
        "definition_hi": "जूल तापन नियम पर आधारित सुरक्षा युक्ति (कम गलनांक का तार) जो अतिभारण या लघुपथन पर पिघलकर परिपथ तोड़ देती है।",
        "definition_en": "Safety device based on Joule heating (low-melting alloy wire in series) that melts during overload/short-circuit."
      }
    ],
    "quick_check": {
      "q_hi": "एक बल्ब पर $220\\text{ V} - 100\\text{ W}$ अंकित है। यदि इसे $110\\text{ V}$ पर चलाया जाए तो यह कितनी शक्ति उपभोग करेगा?",
      "q_en": "A bulb is rated $220\\text{ V} - 100\\text{ W}$. What power will it consume when operated on $110\\text{ V}$?",
      "answer_hi": "बल्ब का प्रतिरोध $R = V^2/P = 220^2/100 = 484\\ \\Omega$। अब $110\\text{ V}$ पर $P' = 110^2 / 484 = 25\\text{ W}$!",
      "answer_en": "Bulb resistance $R = V^2/P = 220^2/100 = 484\\ \\Omega$. At $110\\text{ V}$, $P' = 110^2 / 484 = 25\\text{ W}$!"
    }
  },
  {
    "id": "sci12-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (NCERT/SCERT बिहार) के संपूर्ण अभ्यास प्रश्नोत्तर एवं संख्यात्मक हल",
    "heading_en": "5. Complete Textbook (NCERT/SCERT Bihar) Exercise Solutions & Numericals",
    "analogy_hi": "विद्युत अध्याय के पाठ्यपुस्तक अभ्यास प्रश्न (Q1 से Q18) पूरे बोर्ड परीक्षा के सबसे मूल्यवान संख्यात्मक हैं — एक-एक सूत्र व मान नीचे स्पष्ट हल किए गए हैं।",
    "analogy_en": "Textbook exercises Q1 to Q18 of Electricity are the goldmine for BSEB Physics numericals — master every single formula and worked calculation below.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "अध्याय 12 पाठ्यपुस्तक अभ्यास — प्रमुख प्रश्नों के सटीक हल",
      "title_en": "Chapter 12 Textbook Exercise — Key Solutions Reference",
      "headers_hi": [
        "अभ्यास प्रश्न",
        "प्रयुक्त सूत्र / सिद्धांत",
        "सटीक उत्तर"
      ],
      "headers_en": [
        "Exercise Q.",
        "Formula / Principle",
        "Exact Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "Q1: R प्रतिरोध के तार को 5 बराबर भागों में काटकर पार्श्व में जोड़ें -> R/R'?",
            "प्रत्येक भाग R/5; Rp = (R/5)/5 = R/25",
            "अनुपात R / R' = 25।"
          ],
          "cells_en": [
            "Q1: Wire of resistance R cut into 5 equal parts connected in parallel -> R/R'?",
            "Each part R/5; Rp = R/25",
            "Ratio R / R' = 25."
          ]
        },
        {
          "cells_hi": [
            "Q2: कौन-सा पद विद्युत शक्ति को निरूपित नहीं करता?",
            "P = VI = I^2 R = V^2 / R",
            "I R^2 शक्ति को निरूपित नहीं करता।"
          ],
          "cells_en": [
            "Q2: Which term does NOT represent electric power?",
            "P = VI = I^2 R = V^2 / R",
            "I R^2 does NOT represent electric power."
          ]
        },
        {
          "cells_hi": [
            "Q3: 220 V - 100 W बल्ब को 110 V पर चलाने पर शक्ति?",
            "R = V^2/P = 484 Ω -> P' = 110^2 / 484",
            "25 W (आधे वोल्टेज पर चौथाई शक्ति)।"
          ],
          "cells_en": [
            "Q3: 220 V - 100 W bulb operated at 110 V — power consumed?",
            "R = 484 Ω -> P' = 110^2 / 484",
            "25 W (halving voltage quarters power)."
          ]
        },
        {
          "cells_hi": [
            "Q4: दो समान तार पहले श्रेणी फिर पार्श्व में -> ऊष्मा अनुपात Hs : Hp?",
            "H = V^2 t / R; Rs = 2R, Rp = R/2",
            "Hs : Hp = Rp : Rs = 1 : 4।"
          ],
          "cells_en": [
            "Q4: Two identical wires in series then parallel -> heat ratio Hs : Hp?",
            "H = V^2 t / R; Rs = 2R, Rp = R/2",
            "Hs : Hp = 1 : 4."
          ]
        },
        {
          "cells_hi": [
            "Q10: 176 Ω के कितने प्रतिरोध पार्श्व में जोड़ें कि 220 V पर 5 A धारा बहे?",
            "Req = 220/5 = 44 Ω; n = 176 / 44",
            "4 प्रतिरोधक।"
          ],
          "cells_en": [
            "Q10: How many 176 Ω resistors in parallel carry 5 A on a 220 V line?",
            "Req = 220/5 = 44 Ω; n = 176 / 44",
            "4 resistors."
          ]
        },
        {
          "cells_hi": [
            "Q18: बल्ब में टंगस्टन, हीटर में मिश्रधातु, संचरण में ताँबा-एल्युमिनियम क्यों?",
            "गलनांक, प्रतिरोधकता व चालकता",
            "टंगस्टन (उच्च गलनांक 3380°C), नाइक्रोम (उच्च ρ, ऑक्सीकरण नहीं), ताँबा (न्यूनतम ρ)।"
          ],
          "cells_en": [
            "Q18: Why tungsten in bulbs, alloys in heaters, Cu/Al in cables?",
            "Melting point & resistivity",
            "Tungsten (high MP 3380 C), Nichrome (high rho, no oxidation), Cu/Al (very low rho)."
          ]
        }
      ]
    },
    "concept_md_hi": "### पाठ्यपुस्तक के विस्तृत संख्यात्मक हल\n\n**प्रश्न 11:** $6\\ \\Omega$ के तीन प्रतिरोधकों को कैसे जोड़ें कि कुल प्रतिरोध (a) $9\\ \\Omega$ और (b) $4\\ \\Omega$ हो?\n- **(a) $9\\ \\Omega$ के लिए:** दो $6\\ \\Omega$ को पार्श्वक्रम में जोड़ें ($R_p = 6/2 = 3\\ \\Omega$), फिर तीसरे $6\\ \\Omega$ को श्रेणीक्रम में जोड़ें: $3 + 6 = 9\\ \\Omega$।\n- **(b) $4\\ \\Omega$ के लिए:** दो $6\\ \\Omega$ को श्रेणीक्रम में जोड़ें ($R_s = 6 + 6 = 12\\ \\Omega$), फिर तीसरे $6\\ \\Omega$ को इसके साथ पार्श्वक्रम में जोड़ें: $R = \\frac{12 \\times 6}{12 + 6} = \\frac{72}{18} = 4\\ \\Omega$।\n\n**प्रश्न 13:** $220\\text{ V}$ लाइन पर दो कुंडलियाँ $A$ व $B$ (प्रत्येक $24\\ \\Omega$) हैं। तीनों स्थितियों में धारा निकालें:\n- अकेली कुंडली: $I = 220 / 24 = 9.17\\text{ A}$।\n- श्रेणीक्रम ($R_s = 48\\ \\Omega$): $I = 220 / 48 = 4.58\\text{ A}$।\n- पार्श्वक्रम ($R_p = 12\\ \\Omega$): $I = 220 / 12 = 18.33\\text{ A}$।\n\n**प्रश्न 16:** किसमें अधिक ऊर्जा उपभोग होती है: $250\\text{ W}$ का टीवी $1$ घंटे में या $1200\\text{ W}$ का टोस्टर $10$ मिनट में?\n- टीवी ऊर्जा: $E_1 = 250\\text{ W} \\times 1\\text{ h} = 250\\text{ Wh}$।\n- टोस्टर ऊर्जा: $E_2 = 1200\\text{ W} \\times \\frac{10}{60}\\text{ h} = 200\\text{ Wh}$।\n- अतः **टीवी ($250\\text{ Wh}$)** अधिक ऊर्जा उपभोग करता है।",
    "concept_md_en": "### Detailed Worked Textbook Numericals\n\n**Q11:** Combine three $6\\ \\Omega$ resistors to get (a) $9\\ \\Omega$ and (b) $4\\ \\Omega$.\n- **(a) For $9\\ \\Omega$:** Connect two $6\\ \\Omega$ in parallel ($3\\ \\Omega$), then in series with the third $6\\ \\Omega$: $3 + 6 = 9\\ \\Omega$.\n- **(b) For $4\\ \\Omega$:** Connect two $6\\ \\Omega$ in series ($12\\ \\Omega$), then in parallel with the third $6\\ \\Omega$: $\\frac{12 \\times 6}{12 + 6} = 4\\ \\Omega$.\n\n**Q13:** Two $24\\ \\Omega$ coils connected to $220\\text{ V}$:\n- Separately: $I = 220 / 24 = 9.17\\text{ A}$.\n- In series ($48\\ \\Omega$): $I = 220 / 48 = 4.58\\text{ A}$.\n- In parallel ($12\\ \\Omega$): $I = 220 / 12 = 18.33\\text{ A}$.\n\n**Q16:** Which uses more energy — a $250\\text{ W}$ TV in $1\\text{ h}$ or a $1200\\text{ W}$ toaster in $10\\text{ min}$?\n- TV: $250 \\times 1 = 250\\text{ Wh}$.\n- Toaster: $1200 \\times (10/60) = 200\\text{ Wh}$.\n- Therefore, the **TV ($250\\text{ Wh}$)** consumes more energy.",
    "exam_tip_hi": "पाठ्यपुस्तक Q1 (अनुपात 25), Q2 ($IR^2$), Q3 ($25\\text{ W}$), और Q4 ($1:4$) बिहार बोर्ड मैट्रिक OMR में ज्यों के त्यों पूछे जाते हैं — इन्हें उँगलियों पर रट लें!",
    "exam_tip_en": "Textbook Q1 (ratio 25), Q2 ($IR^2$), Q3 ($25\\text{ W}$), and Q4 ($1:4$) appear verbatim in BSEB OMR papers — master every single one!",
    "glossary_terms": [
      {
        "term_hi": "टंगस्टन",
        "term_en": "Tungsten",
        "pronunciation_hi": "टंगस्टन",
        "definition_hi": "उच्च गलनांक ($3380^\\circ\\text{C}$) वाली धातु जिसका उपयोग विद्युत बल्ब के तंतु (Filament) में होता है।",
        "definition_en": "Metal with an extremely high melting point ($3380^\\circ\\text{C}$) used for electric bulb filaments."
      },
      {
        "term_hi": "नाइक्रोम",
        "term_en": "Nichrome",
        "pronunciation_hi": "नाइक्रोम",
        "definition_hi": "निकेल, क्रोमियम, मैंगनीज व लोहे की उच्च-प्रतिरोधकता मिश्रधातु जो हीटर व इस्त्री में प्रयुक्त होती है।",
        "definition_en": "High-resistivity alloy of Ni, Cr, Mn, and Fe used in heating coils of irons and heaters."
      }
    ],
    "quick_check": {
      "q_hi": "विद्युत बल्ब में निष्क्रिय गैस (आर्गन या नाइट्रोजन) क्यों भरी जाती है?",
      "q_en": "Why are inert gases like Argon or Nitrogen filled inside electric bulbs?",
      "answer_hi": "ताकि अत्यंत गर्म टंगस्टन तंतु का ऑक्सीकरण (जलकर टूटना) न हो और बल्ब की आयु बढ़े।",
      "answer_en": "To prevent oxidation/evaporation of the white-hot tungsten filament and prolong bulb life."
    }
  },
  {
    "id": "sci12-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड विगत वर्षों के प्रश्न (BSEB PYQ 2018–2025 मास्टर बैंक)",
    "heading_en": "6. Bihar Board Previous Years Questions (BSEB PYQ 2018–2025 Master Bank)",
    "analogy_hi": "अध्याय 12 (विद्युत) से बिहार बोर्ड में हर साल 8 से 10 अंक आते हैं — SI मात्रकों से 3–4 पक्के ऑब्जेक्टिव, ओम नियम का प्रायोगिक सत्यापन या श्रेणी/पार्श्व व्यंजक (5 अंक) सबसे बड़े स्कोरर हैं!",
    "analogy_en": "Chapter 12 (Electricity) awards 8 to 10 marks every year in BSEB — SI unit MCQs (3–4 marks) plus Ohm Law verification or Series/Parallel derivation (5 marks) are top scorers!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB 2018–2025 महा-दोहराए गए प्रश्न (विद्युत PYQ बैंक)",
      "title_en": "BSEB 2018–2025 Most Repeated Questions (Electricity PYQ Bank)",
      "headers_hi": [
        "वर्ष व प्रकार",
        "पूछा गया प्रश्न",
        "सटीक उत्तर"
      ],
      "headers_en": [
        "Year & Type",
        "Asked Question",
        "Exact Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "2018, 2020, 2023, 2025 (MCQ)",
            "विद्युत प्रतिरोध व प्रतिरोधकता के SI मात्रक क्या हैं?",
            "प्रतिरोध = ओम (Ω); प्रतिरोधकता = ओम-मीटर (Ω·m)।"
          ],
          "cells_en": [
            "2018, 2020, 2023, 2025 (MCQ)",
            "SI units of Resistance and Resistivity?",
            "Resistance = Ohm (Ω); Resistivity = Ohm-metre (Ω·m)."
          ]
        },
        {
          "cells_hi": [
            "2019, 2021, 2024 (MCQ)",
            "1 kWh (किलोवाट-घंटा) कितने जूल के बराबर है?",
            "3.6 × 10⁶ जूल (ऊर्जा का व्यावसायिक मात्रक)।"
          ],
          "cells_en": [
            "2019, 2021, 2024 (MCQ)",
            "1 kWh equals how many Joules?",
            "3.6 × 10^6 Joules (commercial unit of energy)."
          ]
        },
        {
          "cells_hi": [
            "2020, 2022, 2024 (MCQ)",
            "विद्युत बल्ब का तंतु किस धातु का बना होता है?",
            "टंगस्टन (गलनांक 3380°C)।"
          ],
          "cells_en": [
            "2020, 2022, 2024 (MCQ)",
            "Which metal forms the filament of an electric bulb?",
            "Tungsten (melting point 3380 C)."
          ]
        },
        {
          "cells_hi": [
            "2019, 2022, 2024 (2M)",
            "प्रतिरोध क्या है? यह किन बातों पर निर्भर करता है?",
            "धारा विरोध का गुण; l, A, पदार्थ की प्रकृति व ताप पर निर्भर।"
          ],
          "cells_en": [
            "2019, 2022, 2024 (2M)",
            "What is resistance? State factors on which it depends.",
            "Opposition to current; depends on l, A, material, temperature."
          ]
        },
        {
          "cells_hi": [
            "2021, 2023, 2025 (5M)",
            "ओम का नियम लिखें तथा इसका प्रायोगिक सत्यापन चित्र व ग्राफ सहित करें।",
            "V = IR कथन + बैटरी/ऐमीटर/वोल्टमीटर/रिओस्टैट परिपथ + सरल रेखा V-I ग्राफ।"
          ],
          "cells_en": [
            "2021, 2023, 2025 (5M)",
            "State Ohm law and verify it experimentally with circuit & V-I graph.",
            "V = IR statement + circuit diagram + straight-line V-I graph."
          ]
        },
        {
          "cells_hi": [
            "2020, 2023 (5M)",
            "श्रेणीक्रम व पार्श्वक्रम में जुड़े तीन प्रतिरोधकों के समतुल्य प्रतिरोध का व्यंजक प्राप्त करें।",
            "Rs = R1+R2+R3 तथा 1/Rp = 1/R1+1/R2+1/R3 का चरणबद्ध निगमन।"
          ],
          "cells_en": [
            "2020, 2023 (5M)",
            "Derive equivalent resistance formulas for three resistors in series & parallel.",
            "Step-by-step derivation of Rs and 1/Rp using Ohm law."
          ]
        }
      ]
    },
    "concept_md_hi": "### सभी 7 SI मात्रकों की 10-सेकंड चेकलिस्ट (0 गलती गारंटी)\n- आवेश ($Q$) → **कूलॉम ($\\text{C}$)**\n- विद्युत धारा ($I$) → **ऐम्पियर ($\\text{A}$)**\n- विभवांतर ($V$) → **वोल्ट ($\\text{V}$)**\n- प्रतिरोध ($R$) → **ओम ($\\Omega$)**\n- प्रतिरोधकता ($\\rho$) → **ओम-मीटर ($\\Omega\\cdot\\text{m}$)**\n- विद्युत शक्ति ($P$) → **वाट ($\\text{W}$)**\n- विद्युत ऊर्जा ($E$) → **जूल ($\\text{J}$)** या **किलोवाट-घंटा ($\\text{kWh}$)**",
    "concept_md_en": "### 10-Second Checklist of All 7 SI Units (Zero-Mistake Guarantee)\n- Charge ($Q$) -> **Coulomb ($\\text{C}$)**\n- Current ($I$) -> **Ampere ($\\text{A}$)**\n- Potential Difference ($V$) -> **Volt ($\\text{V}$)**\n- Resistance ($R$) -> **Ohm ($\\Omega$)**\n- Resistivity ($\\rho$) -> **Ohm-metre ($\\Omega\\cdot\\text{m}$)**\n- Electric Power ($P$) -> **Watt ($\\text{W}$)**\n- Electrical Energy ($E$) -> **Joule ($\\text{J}$)** or **kWh**",
    "exam_tip_hi": "दीर्घ उत्तरीय (5M) में यदि \"ओम का नियम सत्यापन\" आए तो (1) नियम का कथन, (2) परिपथ आरेख (बैटरी, कुंजी, धारानियंत्रक, ऐमीटर, वोल्टमीटर, प्रतिरोधक), (3) प्रयोग विधि, और (4) सरल रेखीय V-I ग्राफ — चारों भाग जरूर बनाएँ!",
    "exam_tip_en": "For the 5M Ohm Law verification question, always include all 4 parts: (1) Statement, (2) Labeled circuit with rheostat/ammeter/voltmeter, (3) Procedure, and (4) Straight-line V-I graph!",
    "glossary_terms": [
      {
        "term_hi": "धारानियंत्रक (रिओस्टैट)",
        "term_en": "Rheostat",
        "pronunciation_hi": "रिओस्टैट",
        "definition_hi": "परिपथ में प्रतिरोध को कम-अधिक करके धारा का मान बदलने वाला परिवर्ती प्रतिरोधक।",
        "definition_en": "Variable resistor device used to adjust current in a circuit without changing the voltage source."
      },
      {
        "term_hi": "विद्युत शक्ति",
        "term_en": "Electric Power",
        "pronunciation_hi": "इलेक्ट्रिक पावर",
        "definition_hi": "किसी विद्युत परिपथ में ऊर्जा उपभोग या कार्य करने की दर ($P = VI$); SI मात्रक वाट (W)।",
        "definition_en": "Rate at which electrical energy is consumed or dissipated ($P = VI$); SI unit Watt (W)."
      }
    ],
    "quick_check": {
      "q_hi": "विद्युत का सबसे अच्छा सुचालक (न्यूनतम प्रतिरोधकता वाली धातु) कौन है?",
      "q_en": "Which metal is the best conductor of electricity (lowest resistivity)?",
      "answer_hi": "**चाँदी (Silver, Ag)** सबसे अच्छा सुचालक है ($\\rho = 1.60 \\times 10^{-8}\\ \\Omega\\cdot\\text{m}$), जिसके बाद ताँबा (Cu) और एल्युमिनियम (Al) आते हैं।",
      "answer_en": "**Silver (Ag)** is the best conductor ($\\rho = 1.60 \\times 10^{-8}\\ \\Omega\\cdot\\text{m}$), followed by Copper (Cu) and Aluminium (Al)."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [
    {
      "latex": "I = \\frac{Q}{t},\\quad V = \\frac{W}{Q}",
      "label_hi": "विद्युत धारा व विभवांतर",
      "label_en": "Current & Potential Difference"
    },
    {
      "latex": "V = IR,\\quad R = \\rho \\frac{l}{A}",
      "label_hi": "ओम का नियम व प्रतिरोधकता",
      "label_en": "Ohm Law & Resistivity"
    },
    {
      "latex": "R_s = R_1 + R_2 + R_3,\\quad \\frac{1}{R_p} = \\frac{1}{R_1} + \\frac{1}{R_2} + \\frac{1}{R_3}",
      "label_hi": "श्रेणी व पार्श्वक्रम प्रतिरोध",
      "label_en": "Series & Parallel Resistance"
    },
    {
      "latex": "H = I^2 R t,\\quad P = VI = I^2 R = \\frac{V^2}{R}",
      "label_hi": "जूल तापन नियम व विद्युत शक्ति",
      "label_en": "Joule Heating & Electric Power"
    },
    {
      "latex": "1\\text{ kWh} = 3.6 \\times 10^6\\text{ J}",
      "label_hi": "1 यूनिट (किलोवाट-घंटा) का जूल में मान",
      "label_en": "1 Commercial Unit (kWh) in Joules"
    }
  ],
  "key_dates_or_facts": [
    {
      "tag": "1 C",
      "fact_hi": "1 कूलॉम आवेश में 6.25 × 10¹⁸ इलेक्ट्रॉन होते हैं (1 इलेक्ट्रॉन = 1.6 × 10⁻¹⁹ C)।",
      "fact_en": "1 Coulomb consists of 6.25 × 10^18 electrons (e = 1.6 × 10^-19 C)."
    },
    {
      "tag": "1 kWh",
      "fact_hi": "1 यूनिट (1 kWh) = 3.6 × 10⁶ जूल (ऊर्जा का व्यावसायिक मात्रक)।",
      "fact_en": "1 Unit (1 kWh) = 3.6 × 10^6 Joules (commercial unit of energy)."
    },
    {
      "tag": "1 HP",
      "fact_hi": "1 अश्वशक्ति (Horsepower) = 746 वाट (W)।",
      "fact_en": "1 Horsepower (HP) = 746 Watts (W)."
    },
    {
      "tag": "3380 C",
      "fact_hi": "बल्ब के तंतु (टंगस्टन) का गलनांक लगभग 3380°C होता है।",
      "fact_en": "Melting point of tungsten bulb filament is approximately 3380 C."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "पार्श्वक्रम में 1/Rp निकालकर उसे उल्टा (व्युत्क्रम) करना भूल जाना।",
      "mistake_en": "Forgetting to take the reciprocal after calculating 1/Rp in parallel circuits.",
      "fix_hi": "अंतिम चरण में हमेशा Rp = 1 / (प्राप्त भिन्न) जरूर लिखें (जैसे 1/Rp = 1/4 => Rp = 4 Ω)।",
      "fix_en": "Always invert the final fraction to write Rp explicitly (e.g., 1/Rp = 1/4 => Rp = 4 Ω)."
    },
    {
      "mistake_hi": "kWh को विद्युत शक्ति का मात्रक समझ लेना।",
      "mistake_en": "Mistaking kWh as a unit of electric power.",
      "fix_hi": "वाट (W) या kW शक्ति का मात्रक है, जबकि किलोवाट-घंटा (kWh = शक्ति × समय) विद्युत ऊर्जा का मात्रक है।",
      "fix_en": "W or kW measures power; kWh (Power × Time) measures electrical energy."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "ओम का नियम व प्रायोगिक सत्यापन (V-I ग्राफ)",
      "topic_en": "Ohm Law & Experimental Verification (V-I Graph)",
      "years": [
        "2019",
        "2021",
        "2023",
        "2025"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "श्रेणी व पार्श्वक्रम संयोजन निगमन एवं न्यूमेरिकल",
      "topic_en": "Series & Parallel Derivation & Numericals",
      "years": [
        "2020",
        "2022",
        "2023",
        "2024"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "जूल तापन नियम, kWh बिजली बिल व SI मात्रक",
      "topic_en": "Joule Heating, kWh Bill & SI Units",
      "years": [
        "2018",
        "2021",
        "2024",
        "2025"
      ],
      "expected_marks": 3
    }
  ]
}$json$::jsonb,
  $json${
  "hindi_reviewed": true,
  "english_reviewed": true,
  "visuals_count": 6,
  "analogy_count": 6,
  "bseb_pyq_mapped": true,
  "syllabus_year": "2026-27"
}$json$::jsonb,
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
  'bseb-10-sci-ch12',
  3,
  'विद्यार्थी आवेश, धारा, विभवांतर और प्रतिरोध के SI मात्रक पहचान सकेंगे, ओम का नियम व प्रतिरोधकता के संख्यात्मक हल कर सकेंगे, श्रेणी व पार्श्वक्रम में अंतर बता सकेंगे और घरेलू बिजली बिल की गणना कर सकेंगे।',
  'Students will identify SI units of charge, current, voltage, and resistance, solve Ohm law and resistivity numericals, compare series vs parallel wiring, and calculate household electricity bills in kWh.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "आवेश, धारा, विभवांतर व ओम का नियम (V-I ग्राफ)",
    "phase_en": "Charge, Current, Voltage & Ohm Law (V-I Graph)",
    "teacher_action_hi": "पानी की टंकी व पाइप की तुलना से V, I, R समझाएँ। बोर्ड पर मानक विद्युत परिपथ प्रतीक तथा ओम का नियम सत्यापन परिपथ व V-I ग्राफ खींचें।",
    "teacher_action_en": "Explain V, I, R using the water-tank analogy. Draw standard circuit symbols, the Ohm law verification setup, and the straight-line V-I graph on the board.",
    "student_check_hi": "पूछें: ऐमीटर और वोल्टमीटर परिपथ में किस क्रम में जोड़े जाते हैं और क्यों?",
    "student_check_en": "Ask: How are an ammeter and voltmeter connected in a circuit, and why?"
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "प्रतिरोधकता तथा श्रेणी व पार्श्वक्रम संयोजन",
    "phase_en": "Resistivity and Series vs Parallel Combinations",
    "teacher_action_hi": "दीपावली झालर (श्रेणी) बनाम घर के बल्ब-पंखे (पार्श्व) के उदाहरण से दोनों सूत्रों का निगमन करें और 2 Ω, 3 Ω, 6 Ω वाला न्यूमेरिकल हल कराएँ।",
    "teacher_action_en": "Contrast Diwali string lights (series) vs home fans/bulbs (parallel), derive Rs and 1/Rp, and solve the 2 Ω, 3 Ω, 6 Ω combination problem.",
    "student_check_hi": "छात्रों से 6 Ω के तीन प्रतिरोधकों से 9 Ω और 4 Ω बनाने को कहें।",
    "student_check_en": "Challenge students to combine three 6 Ω resistors to obtain 9 Ω and 4 Ω."
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "जूल तापन नियम, विद्युत शक्ति व बिजली बिल गणना",
    "phase_en": "Joule Heating, Electric Power & Home Electricity Bill",
    "teacher_action_hi": "एक असली घरेलू बिजली बिल का उदाहरण लेकर (W × घंटे × दिन) / 1000 से यूनिट और रुपये निकालना सिखाएँ; फ्यूज़, टंगस्टन व नाइक्रोम के कारण स्पष्ट करें।",
    "teacher_action_en": "Demonstrate a real home electricity bill calculation using (W × hours × days) / 1000; explain fuse wire, tungsten filament, and nichrome coils.",
    "student_check_hi": "पूछें: 1 kWh में कितने जूल होते हैं और 100 W के 5 बल्ब 4 घंटे जलें तो कितने यूनिट खर्च होंगे?",
    "student_check_en": "Ask: How many Joules are in 1 kWh, and how many units do five 100 W bulbs use in 4 hours?"
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड महा-बॉक्स: विद्युत के सभी सूत्र व मात्रक",
    "heading_en": "Blackboard Master Box: Electricity Formulas & Units",
    "points_hi": [
      "I = Q/t (A) | V = W/Q (V) | V = IR (Ω) | R = ρ l/A (ρ in Ω·m)",
      "ऐमीटर = श्रेणीक्रम (कम प्रतिरोध) | वोल्टमीटर = पार्श्वक्रम (उच्च प्रतिरोध)",
      "श्रेणी: Rs = R1 + R2 + R3 | पार्श्व: 1/Rp = 1/R1 + 1/R2 + 1/R3",
      "ऊष्मा: H = I²Rt (J) | शक्ति: P = VI = I²R = V²/R (W)",
      "1 यूनिट = 1 kWh = 3.6 × 10⁶ J | 1 HP = 746 W"
    ],
    "points_en": [
      "I = Q/t (A) | V = W/Q (V) | V = IR (Ω) | R = ρ l/A (ρ in Ω·m)",
      "Ammeter = Series (low R) | Voltmeter = Parallel (high R)",
      "Series: Rs = R1 + R2 + R3 | Parallel: 1/Rp = 1/R1 + 1/R2 + 1/R3",
      "Heat: H = I^2 Rt (J) | Power: P = VI = I^2 R = V^2/R (W)",
      "1 Unit = 1 kWh = 3.6 × 10^6 J | 1 HP = 746 W"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "अपने घर का बिजली बिल स्वयं निकालें (व्यावहारिक प्रोजेक्ट)",
    "title_en": "Calculate Your Own Home Electricity Bill (Zero-Cost Activity)",
    "materials_hi": "कॉपी, पेन और घर के बल्ब/पंखे पर लिखे वाट (W) के मान",
    "materials_en": "Notebook, pen, and Watt ratings read from home bulbs/fans",
    "steps_hi": "हर छात्र अपने घर के 3 उपकरणों (जैसे 9 W LED बल्ब, 75 W पंखा, 15 W मोबाइल चार्जर) के दैनिक घंटे लिखकर 30 दिन की कुल यूनिट और ₹6/यूनिट के हिसाब से बिल निकालेगा।",
    "steps_en": "Each student lists 3 home devices (e.g., 9 W LED bulb, 75 W fan, 15 W charger), estimates daily hours, and computes 30-day kWh units and bill at Rs 6/unit."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "विद्युत अध्याय की 7 भौतिक राशियों (आवेश, धारा, विभवांतर, प्रतिरोध, प्रतिरोधकता, शक्ति, ऊर्जा) के प्रतीक व SI मात्रक सारणी में लिखें।",
    "task_en": "Make a table of symbols and SI units for all 7 quantities (charge, current, voltage, resistance, resistivity, power, energy)."
  },
  {
    "level": "BOARD",
    "task_hi": "2 Ω, 3 Ω तथा 6 Ω के तीन प्रतिरोधकों को कैसे जोड़ें कि कुल प्रतिरोध (a) 4 Ω और (b) 1 Ω प्राप्त हो?",
    "task_en": "How should 2 Ω, 3 Ω, and 6 Ω resistors be connected to obtain total resistance of (a) 4 Ω and (b) 1 Ω?"
  },
  {
    "level": "CHALLENGE",
    "task_hi": "एक घर में 100 W के 4 बल्ब प्रतिदिन 5 घंटे और 80 W के 2 पंखे प्रतिदिन 10 घंटे चलते हैं। ₹7 प्रति यूनिट की दर से 30 दिन का बिजली बिल निकालें।",
    "task_en": "A home runs four 100 W bulbs for 5 h/day and two 80 W fans for 10 h/day. Compute the 30-day bill at Rs 7 per unit."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र सोचते हैं कि तार को खींचकर लंबा करने पर उसकी प्रतिरोधकता (ρ) भी बदल जाती है।",
    "misconception_en": "Students think stretching a wire changes its resistivity (ρ) too.",
    "correction_hi": "स्पष्ट करें: प्रतिरोध (R) बदलता है, किंतु प्रतिरोधकता (ρ) केवल पदार्थ व ताप का गुण है — ताँबा खींचने पर भी ताँबा ही रहेगा!",
    "correction_en": "Clarify: Resistance (R) changes, but resistivity (ρ) depends only on material & temperature — stretched copper is still copper!"
  },
  {
    "misconception_hi": "छात्र kWh को शक्ति (Power) की इकाई मान लेते हैं।",
    "misconception_en": "Students confuse kWh as a unit of power.",
    "correction_hi": "इकाई को तोड़कर दिखाएँ: kW (शक्ति) × h (समय) = ऊर्जा (Energy = Power × Time)।",
    "correction_en": "Break down the unit: kW (Power) × h (Time) = Electrical Energy."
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
    '10000023-0012-4000-8000-000000000001', 'bseb-10-sci', 'bseb-10-sci-ch12', 'Ohm Law & Resistivity', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2024',
    'ओम का नियम तथा प्रतिरोधकता का सूत्र व SI मात्रक क्या है?',
    'State Ohm law and the formula & SI unit of resistivity.',
    NULL, NULL,
    NULL,
    NULL,
    NULL,
    NULL,
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "ओम का नियम (V, I, R संबंध) तथा प्रतिरोध और प्रतिरोधकता के SI मात्रक बताएँ।",
  "front_en": "State Ohm law and the SI units of Resistance vs Resistivity.",
  "back_hi": "नियत ताप पर V = IR। प्रतिरोध (R) का SI मात्रक = ओम (Ω), और प्रतिरोधकता (ρ = RA/l) का SI मात्रक = ओम-मीटर (Ω·m)।",
  "back_en": "At constant temperature V = IR. SI unit of Resistance (R) = Ohm (Ω); SI unit of Resistivity (ρ = RA/l) = Ohm-metre (Ω·m).",
  "formula_latex": "V = IR,\\quad R = \\rho\\frac{l}{A}"
}$json$::jsonb,
    true
  ),
  (
    '10000023-0012-4000-8000-000000000002', 'bseb-10-sci', 'bseb-10-sci-ch12', 'Joule Heating & kWh', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2023',
    'जूल तापन नियम का सूत्र तथा 1 kWh का जूल में मान क्या है?',
    'What is Joule law of heating formula and the value of 1 kWh in Joules?',
    NULL, NULL,
    NULL,
    NULL,
    NULL,
    NULL,
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "जूल के तापन नियम का सूत्र तथा 1 किलोवाट-घंटा (1 यूनिट) का जूल में मान लिखें।",
  "front_en": "State Joule law of heating formula and the value of 1 kWh in Joules.",
  "back_hi": "H = I²Rt (उत्पन्न ऊष्मा)। 1 kWh = 1000 W × 3600 s = 3.6 × 10⁶ J (जूल)। 1 HP = 746 W।",
  "back_en": "H = I^2 R t (heat generated). 1 kWh = 1000 W × 3600 s = 3.6 × 10^6 J. 1 HP = 746 W.",
  "formula_latex": "H = I^2 R t,\\quad 1\\text{ kWh} = 3.6 \\times 10^6\\text{ J}"
}$json$::jsonb,
    true
  ),
  (
    '10000023-0012-4000-8000-000000000003', 'bseb-10-sci', 'bseb-10-sci-ch12', 'SI Units Matching', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2024',
    'स्तंभ A की विद्युत राशियों को स्तंभ B के उनके सही SI मात्रक से मिलाएँ:',
    'Match the electrical quantities in Column A with their exact SI units in Column B:',
    NULL, NULL,
    'ओम और ओम-मीटर तथा वाट और वोल्ट में ध्यान से अंतर करें!',
    'Distinguish carefully between Ohm vs Ohm-metre, and Watt vs Volt!',
    'आवेश = कूलॉम, धारा = ऐम्पियर, प्रतिरोधकता = ओम-मीटर, और विद्युत शक्ति = वाट।',
    'Charge = Coulomb, Current = Ampere, Resistivity = Ohm-metre, and Electric Power = Watt.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "प्रत्येक राशि को उसके सटीक SI मात्रक से मिलाएँ",
  "instruction_en": "Match each electrical quantity with its SI unit",
  "pairs": [
    {
      "id": "p1",
      "left_hi": "विद्युत आवेश (Q)",
      "left_en": "Electric Charge (Q)",
      "right_hi": "कूलॉम (C)",
      "right_en": "Coulomb (C)"
    },
    {
      "id": "p2",
      "left_hi": "विद्युत धारा (I)",
      "left_en": "Electric Current (I)",
      "right_hi": "ऐम्पियर (A)",
      "right_en": "Ampere (A)"
    },
    {
      "id": "p3",
      "left_hi": "प्रतिरोधकता (ρ)",
      "left_en": "Resistivity (ρ)",
      "right_hi": "ओम-मीटर (Ω·m)",
      "right_en": "Ohm-metre (Ω·m)"
    },
    {
      "id": "p4",
      "left_hi": "विद्युत शक्ति (P)",
      "left_en": "Electric Power (P)",
      "right_hi": "वाट (W)",
      "right_en": "Watt (W)"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000023-0012-4000-8000-000000000004', 'bseb-10-sci', 'bseb-10-sci-ch12', 'Circuit Instruments', 'PRACTICE', 'DIAGRAM_LABEL', 'FOUNDATION', 'BSEB 2022',
    'दिए गए विद्युत परिपथ चित्र में अंकित घटक (1), (2) और (3) की पहचान करें:',
    'Identify components (1), (2), and (3) in the given electric circuit diagram:',
    NULL, NULL,
    'श्रेणीक्रम में जुड़ा गोल मीटर धारा मापता है और प्रतिरोधक के सिरों पर पार्श्वक्रम में जुड़ा मीटर विभवांतर मापता है।',
    'The round meter in series measures current, while the meter in parallel across the resistor measures voltage.',
    '(1) ऐमीटर श्रेणीक्रम में धारा मापता है, (2) वोल्टमीटर पार्श्वक्रम में विभवांतर मापता है, और (3) प्रतिरोधक (Resistor) धारा को नियंत्रित करता है।',
    '(1) Ammeter in series measures current, (2) Voltmeter in parallel measures potential difference, and (3) Resistor limits current.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    $json${
  "kind": "DIAGRAM_LABEL",
  "instruction_hi": "परिपथ में 1, 2 और 3 के सही नाम चुनें",
  "instruction_en": "Select the correct label for components 1, 2, and 3",
  "diagram": {
    "type": "SVG_DIAGRAM",
    "title_hi": "विद्युत परिपथ के घटक पहचानें",
    "title_en": "Identify Components of an Electric Circuit",
    "caption_hi": "बंद परिपथ में तीन प्रमुख घटक (1), (2), (3) चिह्नित हैं।",
    "caption_en": "Three key components (1), (2), (3) are marked on the closed circuit.",
    "viewBox": "0 0 560 220",
    "elements": [
      {
        "kind": "rect",
        "x": 70,
        "y": 75,
        "width": 420,
        "height": 115,
        "rx": 4,
        "fill": "none",
        "stroke": "#1E3A8A",
        "strokeWidth": 3
      },
      {
        "kind": "circle",
        "cx": 145,
        "cy": 75,
        "r": 18,
        "fill": "#EFF6FF",
        "stroke": "#2563EB",
        "strokeWidth": 2.5
      },
      {
        "kind": "rect",
        "x": 235,
        "y": 60,
        "width": 110,
        "height": 30,
        "rx": 4,
        "fill": "#FEF3C7",
        "stroke": "#D97706",
        "strokeWidth": 2.5
      },
      {
        "kind": "line",
        "x1": 235,
        "y1": 75,
        "x2": 235,
        "y2": 30,
        "stroke": "#059669",
        "strokeWidth": 2
      },
      {
        "kind": "line",
        "x1": 345,
        "y1": 75,
        "x2": 345,
        "y2": 30,
        "stroke": "#059669",
        "strokeWidth": 2
      },
      {
        "kind": "line",
        "x1": 235,
        "y1": 30,
        "x2": 345,
        "y2": 30,
        "stroke": "#059669",
        "strokeWidth": 2
      },
      {
        "kind": "circle",
        "cx": 290,
        "cy": 30,
        "r": 17,
        "fill": "#ECFDF5",
        "stroke": "#059669",
        "strokeWidth": 2.5
      },
      {
        "kind": "label",
        "x": 145,
        "y": 80,
        "text_hi": "(1)",
        "text_en": "(1)",
        "fill": "#2563EB",
        "fontSize": 14,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "label",
        "x": 290,
        "y": 35,
        "text_hi": "(2)",
        "text_en": "(2)",
        "fill": "#059669",
        "fontSize": 14,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "label",
        "x": 290,
        "y": 80,
        "text_hi": "(3)",
        "text_en": "(3)",
        "fill": "#92400E",
        "fontSize": 14,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "label",
        "x": 280,
        "y": 208,
        "text_hi": "बैटरी व बंद कुंजी",
        "text_en": "Battery & Closed Key",
        "fill": "#334155",
        "fontSize": 12,
        "anchor": "middle",
        "bold": true
      }
    ]
  },
  "hotspots": [
    {
      "id": "h1",
      "x": 145,
      "y": 75,
      "label_code": "1",
      "answer_hi": "ऐमीटर (श्रेणीक्रम)",
      "answer_en": "Ammeter (in Series)",
      "options_hi": [
        "ऐमीटर (श्रेणीक्रम)",
        "वोल्टमीटर (पार्श्वक्रम)",
        "प्रतिरोधक (Resistor)"
      ],
      "options_en": [
        "Ammeter (in Series)",
        "Voltmeter (in Parallel)",
        "Resistor"
      ]
    },
    {
      "id": "h2",
      "x": 290,
      "y": 30,
      "label_code": "2",
      "answer_hi": "वोल्टमीटर (पार्श्वक्रम)",
      "answer_en": "Voltmeter (in Parallel)",
      "options_hi": [
        "ऐमीटर (श्रेणीक्रम)",
        "वोल्टमीटर (पार्श्वक्रम)",
        "प्रतिरोधक (Resistor)"
      ],
      "options_en": [
        "Ammeter (in Series)",
        "Voltmeter (in Parallel)",
        "Resistor"
      ]
    },
    {
      "id": "h3",
      "x": 290,
      "y": 75,
      "label_code": "3",
      "answer_hi": "प्रतिरोधक (Resistor)",
      "answer_en": "Resistor",
      "options_hi": [
        "ऐमीटर (श्रेणीक्रम)",
        "वोल्टमीटर (पार्श्वक्रम)",
        "प्रतिरोधक (Resistor)"
      ],
      "options_en": [
        "Ammeter (in Series)",
        "Voltmeter (in Parallel)",
        "Resistor"
      ]
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000023-0012-4000-8000-000000000005', 'bseb-10-sci', 'bseb-10-sci-ch12', 'Ohm Law Statement', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB 2023',
    'ओम के नियम का शुद्ध वैज्ञानिक कथन शब्दों को जोड़कर बनाएँ:',
    'Arrange the tokens to form the exact scientific statement of Ohm law:',
    NULL, NULL,
    'ओम का नियम नियत ताप पर विभवांतर और धारा के संबंध को बताता है।',
    'Ohm law links potential difference and current at constant temperature.',
    'नियत ताप पर किसी चालक के सिरों का विभवांतर उसमें प्रवाहित विद्युत धारा के समानुपाती होता है (V = IR)।',
    'At constant temperature, potential difference across a conductor is directly proportional to the current through it (V = IR).',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "सही क्रम में शब्द चुनकर ओम का नियम पूरा करें:",
  "prompt_en": "Assemble the tokens in order to complete Ohm law:",
  "grammar_formula": "Constant Temperature -> V proportional to I (V = IR)",
  "tokens": [
    "नियत",
    "ताप",
    "पर",
    "चालक",
    "का",
    "विभवांतर",
    "प्रवाहित",
    "विद्युत",
    "धारा",
    "के",
    "समानुपाती",
    "होता",
    "है"
  ],
  "distractors": [
    "व्युत्क्रमानुपाती",
    "अचर",
    "शून्य"
  ],
  "correct_sentence": "नियत ताप पर चालक का विभवांतर प्रवाहित विद्युत धारा के समानुपाती होता है",
  "pronunciation_hi": "नियत ताप पर चालक का विभवांतर प्रवाहित विद्युत धारा के समानुपाती होता है"
}$json$::jsonb,
    true
  ),
  (
    '10000023-0012-4000-8000-000000000006', 'bseb-10-sci', 'bseb-10-sci-ch12', 'Household Wiring Choice', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2025',
    'व्यावहारिक परिदृश्य: मुजफ्फरपुर में एक नए घर की बिजली वायरिंग हो रही है जहाँ बल्ब, पंखा और टीवी तीनों को अलग-अलग स्विच से 220 V पर चलाना है। मिस्त्री को कौन-सा संयोजन करना चाहिए?',
    'Practical Scenario: A new house in Muzaffarpur is being wired so that a bulb, fan, and TV each run on 220 V with independent switches. Which wiring should the electrician use?',
    NULL, NULL,
    'किस संयोजन में प्रत्येक शाखा को पूरा 220 V मिलता है और एक उपकरण बंद करने से बाकी नहीं रुकते?',
    'Which connection gives every branch 220 V and keeps other appliances running if one fails?',
    'पार्श्वक्रम (Parallel) संयोजन में सभी उपकरणों को समान 220 V विभवांतर मिलता है, प्रत्येक का स्वतंत्र स्विच होता है और कुल प्रतिरोध कम रहता है।',
    'In a Parallel circuit, every appliance gets full 220 V, operates independently via its own switch, and keeps overall resistance low.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "RIBBON_DETECTIVE",
  "scene_title_hi": "घरेलू बिजली वायरिंग — सही संयोजन चुनें",
  "scene_title_en": "Home Electrical Wiring — Choose the Safe Circuit",
  "prompt_hi": "बल्ब, पंखा और टीवी के लिए सर्वोत्तम संयोजन चुनें:",
  "prompt_en": "Select the best electrical arrangement for home appliances:",
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "श्रेणीक्रम (Series) ताकि सबमें समान धारा बहे और वोल्टेज बँटे",
      "label_en": "Series connection so voltage splits among devices"
    },
    {
      "id": "c2",
      "icon": "PenTool",
      "label_hi": "बिना फ्यूज़ के श्रेणीक्रम ताकि तार की बचत हो",
      "label_en": "Series without fuse to save wire"
    },
    {
      "id": "c3",
      "icon": "Sparkles",
      "label_hi": "पार्श्वक्रम (Parallel) ताकि हर उपकरण को 220 V व स्वतंत्र स्विच मिले",
      "label_en": "Parallel connection so each gets 220 V & independent switch"
    },
    {
      "id": "c4",
      "icon": "List",
      "label_hi": "वोल्टमीटर को श्रेणीक्रम में जोड़कर मुख्य लाइन चलाना",
      "label_en": "Connecting a voltmeter in series on the main line"
    }
  ],
  "correct_choice_id": "c3"
}$json$::jsonb,
    true
  ),
  (
    '10000023-0012-4000-8000-000000000007', 'bseb-10-sci', 'bseb-10-sci-ch12', 'Resistivity Unit', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'विद्युत प्रतिरोधकता (Resistivity) का SI मात्रक क्या होता है?',
    'What is the SI unit of electrical resistivity?',
    $json$[{"key":"A","text_hi":"ओम-मीटर (Ω·m)","text_en":"Ohm-metre (Ω·m)"},{"key":"B","text_hi":"ओम (Ω)","text_en":"Ohm (Ω)"},{"key":"C","text_hi":"ओम प्रति मीटर (Ω/m)","text_en":"Ohm per metre (Ω/m)"},{"key":"D","text_hi":"वोल्ट-मीटर (V·m)","text_en":"Volt-metre (V·m)"}]$json$::jsonb, 'A',
    'सूत्र $\rho = R A / l$ में मात्रक रखकर सरल करें ($\Omega \cdot \text{m}^2 / \text{m}$)।',
    'Substitute units in $\rho = R A / l$ ($\Omega \cdot \text{m}^2 / \text{m}$).',
    '$\rho = \frac{R \cdot A}{l} \Rightarrow \frac{\Omega \cdot \text{m}^2}{\text{m}} = \Omega\cdot\text{m}$ (ओम-मीटर)।',
    '$\rho = \frac{R \cdot A}{l} \Rightarrow \frac{\Omega \cdot \text{m}^2}{\text{m}} = \Omega\cdot\text{m}$ (Ohm-metre).',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000023-0012-4000-8000-000000000008', 'bseb-10-sci', 'bseb-10-sci-ch12', 'Bulb Filament Metal', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2022',
    'विद्युत बल्ब का तंतु (Filament) किस धातु का बना होता है?',
    'Which metal is used to make the filament of an electric bulb?',
    $json$[{"key":"A","text_hi":"लोहा","text_en":"Iron"},{"key":"B","text_hi":"टंगस्टन","text_en":"Tungsten"},{"key":"C","text_hi":"ताँबा","text_en":"Copper"},{"key":"D","text_hi":"सोना","text_en":"Gold"}]$json$::jsonb, 'B',
    'इस धातु का गलनांक $3380^\circ\text{C}$ होता है ताकि श्वेत-तप्त होने पर भी न पिघले।',
    'This metal has a melting point of $3380^\circ\text{C}$ so it glows white-hot without melting.',
    'टंगस्टन (W) का गलनांक अत्यंत उच्च ($3380^\circ\text{C}$) होने के कारण इसे विद्युत बल्ब के तंतु के रूप में उपयोग करते हैं।',
    'Tungsten (W) has an extremely high melting point ($3380^\circ\text{C}$), making it ideal for incandescent bulb filaments.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000023-0012-4000-8000-000000000009', 'bseb-10-sci', 'bseb-10-sci-ch12', 'Ammeter Connection', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    'विद्युत परिपथ में धारा मापने के लिए ऐमीटर को किस क्रम में जोड़ा जाता है?',
    'How is an ammeter connected in an electric circuit to measure current?',
    $json$[{"key":"A","text_hi":"पार्श्वक्रम (समांतर) में","text_en":"In parallel"},{"key":"B","text_hi":"किसी भी क्रम में","text_en":"In any combination"},{"key":"C","text_hi":"श्रेणीक्रम में","text_en":"In series"},{"key":"D","text_hi":"भू-संपर्क तार में","text_en":"In the earth wire"}]$json$::jsonb, 'C',
    'संपूर्ण धारा को इसके भीतर से होकर गुजरना चाहिए, इसलिए इसे एक ही पथ में लगाते हैं।',
    'The entire circuit current must pass straight through it in a single path.',
    'ऐमीटर का प्रतिरोध अत्यंत कम होता है और इसे परिपथ में सदैव श्रेणीक्रम (Series) में जोड़ा जाता है ताकि पूरी धारा मापी जा सके।',
    'An ammeter has very low resistance and is always connected in series so the full circuit current flows through it.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000023-0012-4000-8000-000000000010', 'bseb-10-sci', 'bseb-10-sci-ch12', '1 kWh in Joules', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    '1 किलोवाट-घंटा ($1\text{ kWh}$) निम्नलिखित में से किसके बराबर होता है?',
    '1 kilowatt-hour ($1\text{ kWh}$) is equal to:',
    $json$[{"key":"A","text_hi":"3.6 × 10³ J","text_en":"3.6 × 10^3 J"},{"key":"B","text_hi":"3.6 × 10⁴ J","text_en":"3.6 × 10^4 J"},{"key":"C","text_hi":"3.6 × 10⁵ J","text_en":"3.6 × 10^5 J"},{"key":"D","text_hi":"3.6 × 10⁶ J","text_en":"3.6 × 10^6 J"}]$json$::jsonb, 'D',
    '$1000\text{ W} \times 3600\text{ s}$ का गुणनफल निकालें।',
    'Multiply $1000\text{ W}$ by $3600\text{ s}$.',
    '$1\text{ kWh} = 1000\text{ J/s} \times 3600\text{ s} = 36,00,000\text{ J} = 3.6 \times 10^6\text{ J}$।',
    '$1\text{ kWh} = 1000\text{ J/s} \times 3600\text{ s} = 3,600,000\text{ J} = 3.6 \times 10^6\text{ J}$.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000023-0012-4000-8000-000000000011', 'bseb-10-sci', 'bseb-10-sci-ch12', 'Power Formula Trap', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2021',
    'निम्नलिखित में कौन-सा पद विद्युत परिपथ में विद्युत शक्ति को निरूपित नहीं करता है?',
    'Which of the following terms does NOT represent electrical power in a circuit?',
    $json$[{"key":"A","text_hi":"I R²","text_en":"I R^2"},{"key":"B","text_hi":"I² R","text_en":"I^2 R"},{"key":"C","text_hi":"V I","text_en":"V I"},{"key":"D","text_hi":"V² / R","text_en":"V^2 / R"}]$json$::jsonb, 'A',
    'शक्ति के तीन मानक रूप $P = VI = I^2 R = V^2/R$ होते हैं — इनमें से कौन मेल नहीं खाता?',
    'Power has three valid forms: $P = VI = I^2 R = V^2/R$ — spot the odd one out!',
    '$V = IR$ रखने पर $P = VI = I^2 R = V^2 / R$ प्राप्त होता है; अतः $I R^2$ शक्ति का सूत्र नहीं है।',
    'Substituting $V = IR$ gives $P = VI = I^2 R = V^2/R$; therefore $I R^2$ is NOT a valid expression for power.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000023-0012-4000-8000-000000000012', 'bseb-10-sci', 'bseb-10-sci-ch12', 'Parallel Combination Numerical', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2023',
    '$2\ \Omega$, $3\ \Omega$ तथा $6\ \Omega$ के तीन प्रतिरोधकों को पार्श्वक्रम में जोड़ने पर समतुल्य प्रतिरोध कितना होगा?',
    'What is the equivalent resistance when $2\ \Omega$, $3\ \Omega$, and $6\ \Omega$ resistors are connected in parallel?',
    $json$[{"key":"A","text_hi":"11 Ω","text_en":"11 Ω"},{"key":"B","text_hi":"1 Ω","text_en":"1 Ω"},{"key":"C","text_hi":"2 Ω","text_en":"2 Ω"},{"key":"D","text_hi":"4 Ω","text_en":"4 Ω"}]$json$::jsonb, 'B',
    '$\frac{1}{R_p} = \frac{1}{2} + \frac{1}{3} + \frac{1}{6}$ जोड़ें और व्युत्क्रम लें।',
    'Sum $\frac{1}{2} + \frac{1}{3} + \frac{1}{6}$ and take the reciprocal.',
    '$\frac{1}{R_p} = \frac{3 + 2 + 1}{6} = \frac{6}{6} = 1 \implies R_p = 1\ \Omega$।',
    '$\frac{1}{R_p} = \frac{3 + 2 + 1}{6} = 1 \implies R_p = 1\ \Omega$.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000023-0012-4000-8000-000000000013', 'bseb-10-sci', 'bseb-10-sci-ch12', 'Bulb Power at Half Voltage', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2025',
    'किसी विद्युत बल्ब का अनुमतांक $220\text{ V} - 100\text{ W}$ है। जब इसे $110\text{ V}$ पर प्रचालित करते हैं, तब इसके द्वारा उपभुक्त शक्ति कितनी होती है?',
    'An electric bulb is rated $220\text{ V}$ and $100\text{ W}$. When operated on $110\text{ V}$, the power consumed will be:',
    $json$[{"key":"A","text_hi":"100 W","text_en":"100 W"},{"key":"B","text_hi":"50 W","text_en":"50 W"},{"key":"C","text_hi":"25 W","text_en":"25 W"},{"key":"D","text_hi":"75 W","text_en":"75 W"}]$json$::jsonb, 'C',
    'प्रतिरोध $R = V^2/P$ नियत रहता है; वोल्टेज आधा होने पर $P'' \propto V^2$ एक-चौथाई हो जाता है!',
    'Resistance $R = V^2/P$ stays constant; halving voltage makes $P'' \propto V^2$ one-fourth!',
    '$R = \frac{220^2}{100} = 484\ \Omega$। अतः $110\text{ V}$ पर $P'' = \frac{110^2}{484} = \frac{12100}{484} = 25\text{ W}$।',
    '$R = \frac{220^2}{100} = 484\ \Omega$. At $110\text{ V}$, $P'' = \frac{110^2}{484} = 25\text{ W}$.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000023-0012-4000-8000-000000000014', 'bseb-10-sci', 'bseb-10-sci-ch12', 'Wire Cut into 5 Parts', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2024',
    'प्रतिरोध $R$ के किसी तार को 5 बराबर भागों में काटकर पार्श्वक्रम में संयोजित किया गया है। यदि संयोजन का तुल्य प्रतिरोध $R''$ है, तो $R / R''$ का अनुपात होगा:',
    'A wire of resistance $R$ is cut into 5 equal parts connected in parallel. If the equivalent resistance is $R''$, the ratio $R / R''$ is:',
    $json$[{"key":"A","text_hi":"1/25","text_en":"1/25"},{"key":"B","text_hi":"1/5","text_en":"1/5"},{"key":"C","text_hi":"5","text_en":"5"},{"key":"D","text_hi":"25","text_en":"25"}]$json$::jsonb, 'D',
    'प्रत्येक टुकड़े का प्रतिरोध $R/5$ होगा; 5 ऐसे टुकड़ों को पार्श्वक्रम में जोड़ने पर $R'' = (R/5)/5$ मिलेगा।',
    'Each piece has resistance $R/5$; 5 identical pieces in parallel give $R'' = (R/5)/5$.',
    'प्रत्येक भाग $= R/5$। पार्श्वक्रम में $R'' = \frac{R/5}{5} = \frac{R}{25} \implies \frac{R}{R''} = 25$।',
    'Each part $= R/5$. In parallel, $R'' = \frac{R/5}{5} = \frac{R}{25} \implies \frac{R}{R''} = 25$.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000023-0012-4000-8000-000000000015', 'bseb-10-sci', 'bseb-10-sci-ch12', '1 Horsepower Value', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2023',
    '1 अश्वशक्ति (1 Horsepower) कितने वाट के बराबर होती है?',
    '1 Horsepower (1 HP) is equal to how many Watts?',
    $json$[{"key":"A","text_hi":"746 W","text_en":"746 W"},{"key":"B","text_hi":"736 W","text_en":"736 W"},{"key":"C","text_hi":"767 W","text_en":"767 W"},{"key":"D","text_hi":"1000 W","text_en":"1000 W"}]$json$::jsonb, 'A',
    'सिंचाई के मोटर पंप की क्षमता इसी मानक मान में मापी जाती है (700 से थोड़ा ऊपर)।',
    'Standard mechanical horsepower used for water pumps is just under 750 W.',
    '1 अश्वशक्ति (1 HP) का मानक मान 746 वाट (W) होता है।',
    '1 mechanical Horsepower (HP) is strictly equal to 746 Watts (W).',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000023-0012-4000-8000-000000000016', 'bseb-10-sci', 'bseb-10-sci-ch12', 'Best Conductor', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2021',
    'निम्नलिखित में कौन-सी धातु विद्युत की सर्वश्रेष्ठ सुचालक है?',
    'Which of the following metals is the best conductor of electricity?',
    $json$[{"key":"A","text_hi":"लोहा","text_en":"Iron"},{"key":"B","text_hi":"चाँदी","text_en":"Silver"},{"key":"C","text_hi":"एल्युमिनियम","text_en":"Aluminium"},{"key":"D","text_hi":"नाइक्रोम","text_en":"Nichrome"}]$json$::jsonb, 'B',
    'इसकी प्रतिरोधकता सभी धातुओं में सबसे कम ($1.60 \times 10^{-8}\ \Omega\cdot\text{m}$) होती है।',
    'It possesses the lowest electrical resistivity ($1.60 \times 10^{-8}\ \Omega\cdot\text{m}$) of all metals.',
    'चाँदी (Silver) की प्रतिरोधकता न्यूनतम होती है, अतः यह विद्युत की सर्वोत्तम सुचालक धातु है।',
    'Silver has the lowest resistivity among metals, making it the best electrical conductor.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000023-0012-4000-8000-000000000017', 'bseb-10-sci', 'bseb-10-sci-ch12', 'Series vs Parallel Heat Ratio', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2024',
    'समान पदार्थ व समान लंबाई-व्यास के दो चालक तारों को समान विभवांतर पर पहले श्रेणीक्रम में और फिर पार्श्वक्रम में जोड़ा जाता है। दोनों स्थितियों में उत्पन्न ऊष्माओं का अनुपात ($H_s : H_p$) होगा:',
    'Two identical conducting wires are first connected in series and then in parallel across the same potential difference. The ratio of heat produced ($H_s : H_p$) is:',
    $json$[{"key":"A","text_hi":"1 : 2","text_en":"1 : 2"},{"key":"B","text_hi":"2 : 1","text_en":"2 : 1"},{"key":"C","text_hi":"1 : 4","text_en":"1 : 4"},{"key":"D","text_hi":"4 : 1","text_en":"4 : 1"}]$json$::jsonb, 'C',
    'समान विभवांतर के लिए $H = V^2 t / R$ उपयोग करें; $R_s = 2R$ और $R_p = R/2$।',
    'For constant voltage use $H = V^2 t / R$ with $R_s = 2R$ and $R_p = R/2$.',
    '$\frac{H_s}{H_p} = \frac{V^2 t / (2R)}{V^2 t / (R/2)} = \frac{R/2}{2R} = \frac{1}{4}$ (अर्थात् $1 : 4$)।',
    '$\frac{H_s}{H_p} = \frac{R_p}{R_s} = \frac{R/2}{2R} = \frac{1}{4}$ (i.e., $1 : 4$).',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000023-0012-4000-8000-000000000018', 'bseb-10-sci', 'bseb-10-sci-ch12', 'Parallel Resistors Count', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2025',
    '$176\ \Omega$ प्रतिरोध के कितने प्रतिरोधकों को पार्श्वक्रम में संयोजित करें कि $220\text{ V}$ के विद्युत स्रोत से $5\text{ A}$ धारा प्रवाहित हो?',
    'How many $176\ \Omega$ resistors in parallel are required to carry $5\text{ A}$ on a $220\text{ V}$ line?',
    $json$[{"key":"A","text_hi":"2","text_en":"2"},{"key":"B","text_hi":"3","text_en":"3"},{"key":"C","text_hi":"5","text_en":"5"},{"key":"D","text_hi":"4","text_en":"4"}]$json$::jsonb, 'D',
    'पहले कुल आवश्यक प्रतिरोध $R_{\text{eq}} = V/I = 220/5$ निकालें, फिर $n = 176 / R_{\text{eq}}$ करें।',
    'First find required $R_{\text{eq}} = V/I = 220/5$, then compute $n = 176 / R_{\text{eq}}$.',
    '$R_{\text{eq}} = \frac{220}{5} = 44\ \Omega$। चूँकि $R_{\text{eq}} = \frac{176}{n}$, अतः $n = \frac{176}{44} = 4$ प्रतिरोधक।',
    '$R_{\text{eq}} = \frac{220}{5} = 44\ \Omega$. Since $R_{\text{eq}} = \frac{176}{n}$, we get $n = \frac{176}{44} = 4$ resistors.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000023-0012-4000-8000-000000000019', 'bseb-10-sci', 'bseb-10-sci-ch12', 'Nichrome in Heating Devices', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2024',
    'विद्युत टोस्टर तथा विद्युत इस्त्री के तापन अवयव शुद्ध धातु के न बनाकर किसी मिश्रधातु (नाइक्रोम) के क्यों बनाए जाते हैं?',
    'Why are coils of electric toasters and electric irons made of an alloy (nichrome) rather than a pure metal?',
    NULL, NULL,
    'मिश्रधातु के दो मुख्य गुण लिखें: उच्च प्रतिरोधकता और उच्च ताप पर ऑक्सीकरण का न होना।',
    'Give two exact reasons: higher resistivity and resistance to oxidation at high temperatures.',
    NULL,
    NULL,
    'विद्युत इस्त्री व टोस्टर के तापन अवयव शुद्ध धातु के बजाय मिश्रधातु (नाइक्रोम) के निम्नलिखित दो कारणों से बनाए जाते हैं:
1. **उच्च प्रतिरोधकता:** मिश्रधातुओं की प्रतिरोधकता शुद्ध धातुओं की अपेक्षा बहुत अधिक होती है, जिससे जूल नियम ($H = I^2 Rt$) के अनुसार अधिक ऊष्मा उत्पन्न होती है।
2. **ऑक्सीकरण न होना:** उच्च ताप (लाल-तप्त अवस्था) पर भी मिश्रधातुओं का शीघ्र ऑक्सीकरण (दहन) नहीं होता और इनका गलनांक उच्च होता है।',
    'Coils of electric toasters and irons are made of an alloy like nichrome for two key reasons:
1. **High Resistivity:** Alloys have much higher resistivity than pure metals, producing large heat according to Joule law ($H = I^2 Rt$).
2. **No Rapid Oxidation:** Alloys do not oxidise (burn) easily even at red-hot temperatures and have high melting points.',
    $json$[{"cue_hi":"उच्च प्रतिरोधकता -> अधिक ऊष्मा (H = I²Rt)","cue_en":"High resistivity -> more heat (H = I^2 Rt)"},{"cue_hi":"उच्च ताप पर ऑक्सीकरण (जलना) नहीं होता","cue_en":"Does not oxidise/burn easily at high temperatures"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"मिश्रधातु की उच्च प्रतिरोधकता व अधिक ऊष्मा उत्पादन का उल्लेख","criterion_en":"Mentions high resistivity of alloys producing greater heat"},{"step_no":2,"marks":1,"criterion_hi":"उच्च ताप पर शीघ्र ऑक्सीकरण (दहन) न होने का उल्लेख","criterion_en":"Mentions non-oxidation / high melting point at red-hot temperatures"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000023-0012-4000-8000-000000000020', 'bseb-10-sci', 'bseb-10-sci-ch12', 'Ohm Law Verification & Numerical', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2025',
    'ओम का नियम लिखें तथा इसके प्रायोगिक सत्यापन का वर्णन करें। यदि $220\text{ V}$ सप्लाई पर $400\text{ W}$ का एक रेफ्रिजरेटर प्रतिदिन $8$ घंटे चलता है, तो ₹6 प्रति यूनिट की दर से 30 दिनों का बिजली बिल भी ज्ञात करें।',
    'State Ohm law and describe its experimental verification. Also calculate the 30-day electricity bill at Rs 6 per unit for a $400\text{ W}$ refrigerator operating $8\text{ hours/day}$ on a $220\text{ V}$ supply.',
    NULL, NULL,
    'नियम कथन ($V=IR$) + परिपथ व्यवस्था + $V$-$I$ सरल रेखा ग्राफ + kWh बिल गणना चारों चरण लिखें।',
    'Cover all 4 parts: Ohm law statement, circuit setup, straight-line V-I graph, and kWh bill calculation.',
    NULL,
    NULL,
    '**चरण 1: ओम का नियम (Statement)**
नियत ताप पर किसी धात्विक चालक के सिरों के बीच का विभवांतर ($V$), उसमें प्रवाहित होने वाली विद्युत धारा ($I$) के समानुपाती होता है:
$$V \propto I \implies V = IR \quad \text{or} \quad \frac{V}{I} = R \ (\text{constant})$$

**चरण 2: प्रायोगिक परिपथ व्यवस्था**
एक नाइक्रोम प्रतिरोध तार $XY$, ऐमीटर ($A$, श्रेणीक्रम में), वोल्टमीटर ($V$, $XY$ के समांतर पार्श्वक्रम में), कुंजी ($K$) तथा 4 सेलों की बैटरी (या धारानियंत्रक) को परिपथ में जोड़ते हैं।

**चरण 3: प्रेक्षण व V-I ग्राफ द्वारा सत्यापन**
क्रमशः 1, 2, 3 व 4 सेल जोड़कर हर बार ऐमीटर से धारा $I$ और वोल्टमीटर से विभवांतर $V$ नोट करते हैं। हर प्रेक्षण में अनुपात $V/I$ समान (नियत $R$) प्राप्त होता है तथा $V$ और $I$ के बीच खींचा गया ग्राफ मूलबिंदु से गुजरती एक **सरल रेखा** आता है, जिससे ओम का नियम सत्यापित होता है।

**चरण 4: 30 दिनों के बिजली बिल की गणना**
- शक्ति $P = 400\text{ W} = 0.4\text{ kW}$
- कुल समय $t = 8\text{ h/day} \times 30\text{ days} = 240\text{ h}$
- कुल ऊर्जा (यूनिट) $= P \times t = 0.4 \times 240 = 96\text{ kWh}$ ($96$ यूनिट)
- कुल मासिक बिजली बिल $= 96 \times 6 = 576$ रुपये।',
    '**Step 1: Statement of Ohm Law**
At constant temperature, the potential difference ($V$) across a metallic conductor is directly proportional to the current ($I$) flowing through it:
$$V \propto I \implies V = IR \quad \text{or} \quad \frac{V}{I} = R \ (\text{constant})$$

**Step 2: Experimental Circuit Setup**
Connect a nichrome resistor $XY$, an ammeter ($A$) in series, a voltmeter ($V$) in parallel across $XY$, a plug key ($K$), and a variable 4-cell battery (or rheostat).

**Step 3: Observations & V-I Graph Verification**
Apply 1, 2, 3, and 4 cells successively and record corresponding pairs of $V$ and $I$. In every reading, the ratio $V/I$ stays constant ($R$), and plotting $V$ vs $I$ yields a **straight line** through the origin — verifying Ohm law.

**Step 4: 30-Day Electricity Bill Calculation**
- Power $P = 400\text{ W} = 0.4\text{ kW}$
- Total operating time $t = 8 \times 30 = 240\text{ hours}$
- Total energy consumed $= 0.4 \times 240 = 96\text{ kWh}$ ($96\text{ units}$)
- Monthly cost at Rs 6/unit $= 96 \times 6 = \text{Rs } 576$.',
    $json$[{"cue_hi":"नियत ताप पर V ∝ I -> V = IR","cue_en":"At constant temp V proportional to I -> V = IR"},{"cue_hi":"ऐमीटर श्रेणी में, वोल्टमीटर पार्श्व में","cue_en":"Ammeter in series, Voltmeter in parallel"},{"cue_hi":"V-I ग्राफ मूलबिंदु से सरल रेखा","cue_en":"V-I graph is a straight line through origin"},{"cue_hi":"Units = (400×8×30)/1000 = 96 -> बिल ₹576","cue_en":"Units = 96 kWh -> Bill Rs 576"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"नियत ताप की शर्त सहित ओम का नियम व सूत्र V = IR लिखना","criterion_en":"States Ohm law with constant temperature condition and V = IR"},{"step_no":2,"marks":1.5,"criterion_hi":"ऐमीटर, वोल्टमीटर, बैटरी व प्रतिरोधक सहित सही परिपथ वर्णन/आरेख","criterion_en":"Describes/draws circuit with series ammeter and parallel voltmeter"},{"step_no":3,"marks":1,"criterion_hi":"V/I नियत होने व सरल रेखीय V-I ग्राफ द्वारा सत्यापन","criterion_en":"Verifies constant V/I ratio and straight-line V-I graph"},{"step_no":4,"marks":1.5,"criterion_hi":"96 kWh ऊर्जा व ₹576 बिजली बिल की सटीक गणना","criterion_en":"Accurately computes 96 kWh energy and Rs 576 bill"}]$json$::jsonb,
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
-- CHAPTER 13: BSEB-10-SCI-CH13 — Magnetic Effects of Electric Current
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-sci-ch13',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: विद्युत धारा के चुंबकीय प्रभाव",
  "title_en": "30-Second Mindmap: Magnetic Effects of Electric Current",
  "read_time_seconds": 30,
  "central_node": {
    "id": "sci13-root",
    "label_hi": "विद्युत-चुंबकत्व (Electromagnetism)",
    "label_en": "Electromagnetism",
    "subtitle_hi": "धारा से चुंबकत्व (ऑर्स्टेड) · चुंबकत्व से धारा (फैराडे) · BSEB 7 अंक",
    "subtitle_en": "Current -> Magnetism (Oersted) · Magnetism -> Current (Faraday) · BSEB 7 Marks"
  },
  "branches": [
    {
      "id": "sci13-b1",
      "label_hi": "1. चुंबकीय क्षेत्र व परिनालिका",
      "label_en": "1. Magnetic Field & Solenoid",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "sci13-b1a",
          "label_hi": "बंद वक्र: बाहर N -> S, भीतर S -> N; दो रेखाएँ कभी नहीं काटतीं",
          "label_en": "Closed loops: N -> S outside, S -> N inside; never intersect"
        },
        {
          "id": "sci13-b1b",
          "label_hi": "परिनालिका (Solenoid) के भीतर एकसमान चुंबकीय क्षेत्र; नर्म लोहा -> विद्युत चुंबक",
          "label_en": "Uniform field inside solenoid; soft iron core -> Electromagnet"
        }
      ]
    },
    {
      "id": "sci13-b2",
      "label_hi": "2. तीन स्वर्णिम हाथ-नियम",
      "label_en": "2. Three Golden Hand Rules",
      "color": "#059669",
      "children": [
        {
          "id": "sci13-b2a",
          "label_hi": "दक्षिण-हस्त अंगुष्ठ नियम: तार में धारा -> चुंबकीय क्षेत्र की दिशा",
          "label_en": "Right-Hand Thumb Rule: current direction -> magnetic field direction"
        },
        {
          "id": "sci13-b2b",
          "label_hi": "फ्लेमिंग वाम-हस्त (मोटर: बल) | फ्लेमिंग दक्षिण-हस्त (जनित्र: प्रेरित धारा)",
          "label_en": "Fleming Left-Hand (Motor: Force) | Right-Hand (Generator: Induced Current)"
        }
      ]
    },
    {
      "id": "sci13-b3",
      "label_hi": "3. विद्युत मोटर बनाम जनित्र (डायनेमो)",
      "label_en": "3. Electric Motor vs Generator",
      "color": "#D97706",
      "children": [
        {
          "id": "sci13-b3a",
          "label_hi": "मोटर: विद्युत ऊर्जा -> यांत्रिक ऊर्जा (विभक्त वलय दिक्परिवर्तक)",
          "label_en": "Motor: Electrical -> Mechanical energy (split-ring commutator)"
        },
        {
          "id": "sci13-b3b",
          "label_hi": "जनित्र (डायनेमो): यांत्रिक ऊर्जा -> विद्युत ऊर्जा (भारत में AC = 50 Hz)",
          "label_en": "Generator (Dynamo): Mechanical -> Electrical energy (India AC = 50 Hz)"
        }
      ]
    },
    {
      "id": "sci13-b4",
      "label_hi": "4. घरेलू विद्युत परिपथ व सुरक्षा",
      "label_en": "4. Domestic Circuit & Safety",
      "color": "#7C3AED",
      "children": [
        {
          "id": "sci13-b4a",
          "label_hi": "लाल (विद्युन्मय/Live), काला (उदासीन/Neutral), हरा (भू-संपर्क/Earth); 220 V AC",
          "label_en": "Red (Live), Black (Neutral), Green (Earth); 220 V AC supply"
        },
        {
          "id": "sci13-b4b",
          "label_hi": "फ्यूज़ (श्रेणी में लाइव तार पर), अर्थिंग (झटके से बचाव), लघुपथन (अत्यधिक धारा)",
          "label_en": "Fuse (series on live wire), Earthing (shock protection), Short-circuit"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "sci13-sec1",
    "order": 1,
    "heading_hi": "1. चुंबकीय क्षेत्र रेखाएँ, ऑर्स्टेड प्रयोग और परिनालिका (विद्युत चुंबक)",
    "heading_en": "1. Magnetic Field Lines, Oersted Discovery & Solenoid (Electromagnet)",
    "analogy_hi": "बिहार में कबाड़ की बड़ी फैक्ट्री में विशाल क्रेन बिना किसी रस्सी के भारी लोहे को उठा लेती है और बटन बंद करते ही छोड़ देती है — वह **विद्युत चुंबक (Electromagnet)** है! एक लोहे की कील पर ताँबे का तार लपेटकर बैटरी जोड़ें तो वह चुंबक बन जाती है — यही **परिनालिका** का जादू है!",
    "analogy_en": "In a scrapyard crane, a huge metal plate lifts heavy iron beams with no hooks and drops them at the flip of a switch — that is an **Electromagnet**! Wrap insulated copper wire around a soft iron nail and connect a cell — you just built a **Solenoid**!",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "छड़ चुंबक के चारों ओर चुंबकीय क्षेत्र रेखाएँ (बंद वक्र N -> S)",
      "title_en": "Magnetic Field Lines Around a Bar Magnet (Closed Loops N -> S)",
      "caption_hi": "चुंबक के बाहर रेखाएँ उत्तरी ध्रुव (N) से दक्षिणी ध्रुव (S) की ओर जाती हैं और भीतर S से N की ओर; ध्रुवों के पास सबसे सघन होती हैं।",
      "caption_en": "Outside the magnet lines run from North (N) to South (S), and inside from S to N; lines are densest near the poles and never cross.",
      "viewBox": "0 0 640 270",
      "elements": [
        {
          "kind": "rect",
          "x": 210,
          "y": 112,
          "width": 110,
          "height": 46,
          "rx": 3,
          "fill": "#DC2626",
          "stroke": "#991B1B",
          "strokeWidth": 2
        },
        {
          "kind": "rect",
          "x": 320,
          "y": 112,
          "width": 110,
          "height": 46,
          "rx": 3,
          "fill": "#1E3A8A",
          "stroke": "#1E3A8A",
          "strokeWidth": 2
        },
        {
          "kind": "path",
          "d": "M 210 120 C 140 30, 500 30, 430 120",
          "fill": "none",
          "stroke": "#059669",
          "strokeWidth": 2.2
        },
        {
          "kind": "path",
          "d": "M 210 114 C 95 -10, 545 -10, 430 114",
          "fill": "none",
          "stroke": "#059669",
          "strokeWidth": 2
        },
        {
          "kind": "path",
          "d": "M 210 150 C 140 240, 500 240, 430 150",
          "fill": "none",
          "stroke": "#059669",
          "strokeWidth": 2.2
        },
        {
          "kind": "path",
          "d": "M 210 156 C 95 280, 545 280, 430 156",
          "fill": "none",
          "stroke": "#059669",
          "strokeWidth": 2
        },
        {
          "kind": "arrow",
          "x1": 300,
          "y1": 52,
          "x2": 340,
          "y2": 52,
          "stroke": "#D97706",
          "strokeWidth": 2.8
        },
        {
          "kind": "arrow",
          "x1": 300,
          "y1": 218,
          "x2": 340,
          "y2": 218,
          "stroke": "#D97706",
          "strokeWidth": 2.8
        },
        {
          "kind": "arrow",
          "x1": 120,
          "y1": 135,
          "x2": 205,
          "y2": 135,
          "stroke": "#059669",
          "strokeWidth": 2.2
        },
        {
          "kind": "arrow",
          "x1": 435,
          "y1": 135,
          "x2": 520,
          "y2": 135,
          "stroke": "#059669",
          "strokeWidth": 2.2
        },
        {
          "kind": "label",
          "x": 265,
          "y": 141,
          "text_hi": "N (उत्तर)",
          "text_en": "N (North)",
          "fill": "#FFFFFF",
          "fontSize": 15,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 375,
          "y": 141,
          "text_hi": "S (दक्षिण)",
          "text_en": "S (South)",
          "fill": "#FFFFFF",
          "fontSize": 15,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 320,
          "y": 24,
          "text_hi": "बाहर दिशा: N → S",
          "text_en": "Outside: N -> S",
          "fill": "#059669",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 320,
          "y": 258,
          "text_hi": "ध्रुवों के पास क्षेत्र सबसे प्रबल (रेखाएँ सघन)",
          "text_en": "Strongest field at poles (crowded lines)",
          "fill": "#1E3A8A",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        }
      ]
    },
    "concept_md_hi": "### चुंबकीय क्षेत्र रेखाओं के 4 मुख्य गुण (BSEB 2M PYQ)\n1. चुंबक के बाहर ये **उत्तरी ध्रुव (N)** से निकलकर **दक्षिणी ध्रुव (S)** में प्रवेश करती हैं, और भीतर S से N की ओर जाकर **बंद वक्र (Closed Curves)** बनाती हैं।\n2. जहाँ क्षेत्र रेखाएँ सघन (पास-पास) होती हैं (ध्रुवों के निकट), वहाँ चुंबकीय क्षेत्र प्रबल होता है।\n3. **दो चुंबकीय क्षेत्र रेखाएँ कभी एक-दूसरे को प्रतिच्छेद (काटती) नहीं करतीं**, क्योंकि कटान बिंदु पर दिक्सूची की सुई दो दिशाएँ दर्शाएगी जो असंभव है!\n4. चुंबकीय क्षेत्र का SI मात्रक **टेस्ला ($\\text{T}$)** है।\n\n### परिनालिका (Solenoid) व विद्युत चुंबक\n- पास-पास लिपटे विद्युतरोधी ताँबे के तार की बेलनाकार कुंडली को **परिनालिका** कहते हैं।\n- धारा प्रवाहित करने पर परिनालिका छड़ चुंबक जैसा व्यवहार करती है और इसके **भीतर सभी बिंदुओं पर चुंबकीय क्षेत्र एकसमान (समांतर सीधी रेखाएँ)** होता है।\n- परिनालिका के भीतर **नर्म लोहे (Soft Iron)** की छड़ रखने पर प्रबल अस्थायी **विद्युत चुंबक** बनता है (स्थायी चुंबक के लिए **इस्पात/Steel** प्रयुक्त होता है)।",
    "concept_md_en": "### 4 Key Properties of Magnetic Field Lines (BSEB 2M PYQ)\n1. Outside a magnet they emerge from the **North pole** and enter the **South pole**, continuing S to N inside to form **closed continuous loops**.\n2. Closer spacing of lines (near the poles) indicates a stronger magnetic field.\n3. **Two magnetic field lines never intersect each other**, because at a point of intersection a compass needle would have to point in two directions simultaneously — which is impossible!\n4. SI unit of magnetic field is **Tesla ($\\text{T}$)**.\n\n### Solenoid & Electromagnet\n- A cylindrical coil of many closely wound turns of insulated copper wire is a **Solenoid**.\n- When current flows, it behaves like a bar magnet and the magnetic field **inside the solenoid is uniform** (parallel straight lines).\n- Placing a **soft iron** core inside produces a strong temporary **Electromagnet** (whereas **steel** is used for permanent magnets).",
    "exam_tip_hi": "BSEB का हर साल आने वाला 2-अंकीय प्रश्न: \"दो चुंबकीय क्षेत्र रेखाएँ एक-दूसरे को प्रतिच्छेद क्यों नहीं करतीं?\" और MCQ: \"विद्युत चुंबक बनाने में किस पदार्थ का उपयोग होता है?\" → **नर्म लोहा (Soft Iron)**।",
    "exam_tip_en": "Super-frequent 2M BSEB question: \"Why do two magnetic field lines never intersect?\" And MCQ: Core of an electromagnet -> **Soft Iron**.",
    "glossary_terms": [
      {
        "term_hi": "परिनालिका",
        "term_en": "Solenoid",
        "pronunciation_hi": "सॉलेनॉइड",
        "definition_hi": "विद्युतरोधी ताँबे के तार के अनेक फेरों की बेलनाकार कुंडली जिसके भीतर एकसमान चुंबकीय क्षेत्र बनता है।",
        "definition_en": "Cylindrical coil of many turns of insulated copper wire producing a uniform magnetic field inside."
      },
      {
        "term_hi": "विद्युत चुंबक",
        "term_en": "Electromagnet",
        "pronunciation_hi": "इलेक्ट्रोमैग्नेट",
        "definition_hi": "परिनालिका के भीतर नर्म लोहे की छड़ रखकर धारा से बनाया गया अस्थायी प्रबल चुंबक।",
        "definition_en": "Temporary strong magnet formed by placing a soft iron core inside a current-carrying solenoid."
      }
    ],
    "quick_check": {
      "q_hi": "किसी विद्युत धारावाही लंबी सीधी परिनालिका के भीतर चुंबकीय क्षेत्र कैसा होता है?",
      "q_en": "How is the magnetic field inside a long straight current-carrying solenoid?",
      "answer_hi": "परिनालिका के भीतर सभी बिंदुओं पर चुंबकीय क्षेत्र **समान (एकसमान / Uniform)** होता है।",
      "answer_en": "The magnetic field is **uniform (the same)** at all points inside the solenoid."
    }
  },
  {
    "id": "sci13-sec2",
    "order": 2,
    "heading_hi": "2. तीनों हाथ के नियम — अंगुष्ठ, फ्लेमिंग वाम-हस्त व दक्षिण-हस्त नियम",
    "heading_en": "2. The Three Hand Rules — Thumb Rule, Fleming Left & Right-Hand Rules",
    "analogy_hi": "छात्र अक्सर फ्लेमिंग के बाएँ और दाएँ हाथ के नियम में भ्रमित हो जाते हैं। आज एक सेकंड की बिहार ट्रिक से हमेशा के लिए पक्का कर लीजिए: **बायाँ हाथ (Left) = मोटर (बल की दिशा)** — याद रखें *FBI* (अंगूठा = Force/बल, तर्जनी = B/चुंबकीय क्षेत्र, मध्यमा = I/धारा)! और **दायाँ हाथ (Right) = जनित्र/डायनेमो (प्रेरित धारा)**!",
    "analogy_en": "Never confuse Fleming Left and Right-Hand Rules again! Lock in this instant memory hook: **Left Hand = Electric Motor** (finds **Force** using **FBI**: Thumb = Force, Forefinger = B-field, Middle finger = I-current). **Right Hand = Generator** (finds **Induced Current**)!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "तीनों चुंबकीय हाथ-नियमों का सटीक तुलनात्मक चार्ट (FBI ट्रिक)",
      "title_en": "Master Comparison Chart of All Three Magnetic Hand Rules",
      "headers_hi": [
        "नियम का नाम",
        "क्या ज्ञात करते हैं?",
        "उँगलियों का संकेत",
        "मुख्य अनुप्रयोग"
      ],
      "headers_en": [
        "Rule Name",
        "What It Finds",
        "Finger Mapping",
        "Main Application"
      ],
      "rows": [
        {
          "cells_hi": [
            "मैक्सवेल दक्षिण-हस्त अंगुष्ठ नियम",
            "सीधे तार के चारों ओर चुंबकीय क्षेत्र की दिशा",
            "अंगूठा = धारा (I); मुड़ी उँगलियाँ = चुंबकीय क्षेत्र (B)",
            "सीधा चालक तार व वृत्ताकार पाश"
          ],
          "cells_en": [
            "Maxwell Right-Hand Thumb Rule",
            "Direction of magnetic field around a wire",
            "Thumb = Current (I); Curled fingers = Field (B)",
            "Straight wire & circular loop"
          ]
        },
        {
          "cells_hi": [
            "फ्लेमिंग का वाम-हस्त नियम (Left)",
            "चुंबकीय क्षेत्र में चालक पर लगने वाले बल की दिशा",
            "अंगूठा = बल (F), तर्जनी = क्षेत्र (B), मध्यमा = धारा (I)",
            "विद्युत मोटर (पंखा, मिक्सर)"
          ],
          "cells_en": [
            "Fleming Left-Hand Rule",
            "Direction of force on current-carrying conductor",
            "Thumb = Force (F), Forefinger = Field (B), Middle = Current (I)",
            "Electric Motor (fan, mixer)"
          ]
        },
        {
          "cells_hi": [
            "फ्लेमिंग का दक्षिण-हस्त नियम (Right)",
            "विद्युत चुंबकीय प्रेरण में प्रेरित धारा की दिशा",
            "अंगूठा = गति, तर्जनी = क्षेत्र (B), मध्यमा = प्रेरित धारा",
            "विद्युत जनित्र / डायनेमो (AC/DC)"
          ],
          "cells_en": [
            "Fleming Right-Hand Rule",
            "Direction of induced current in electromagnetic induction",
            "Thumb = Motion, Forefinger = Field (B), Middle = Induced Current",
            "Electric Generator / Dynamo"
          ]
        }
      ]
    },
    "concept_md_hi": "### 1. दक्षिण-हस्त अंगुष्ठ नियम (Right-Hand Thumb Rule)\nकल्पना कीजिए कि आप दाहिने हाथ में विद्युत धारावाही सीधे चालक को पकड़े हैं और **अंगूठा विद्युत धारा की दिशा** की ओर संकेत करता है, तो लिपटी हुई उँगलियाँ **चुंबकीय क्षेत्र रेखाओं की दिशा** दर्शाएँगी।\n\n### 2. फ्लेमिंग का वाम-हस्त नियम (Fleming Left-Hand Rule — मोटर के लिए)\nअपने बाएँ हाथ की **तर्जनी, मध्यमा और अंगूठे** को परस्पर लंबवत ($90^\\circ$) फैलाएँ:\n- **तर्जनी (Forefinger):** चुंबकीय क्षेत्र ($B$) की दिशा\n- **मध्यमा (Middle finger):** विद्युत धारा ($I$) की दिशा\n- **अंगूठा (Thumb):** चालक पर लगने वाले **बल / गति ($F$)** की दिशा।\n\n### 3. विद्युत चुंबकीय प्रेरण व फ्लेमिंग दक्षिण-हस्त नियम (फैराडे — 1831)\nजब किसी बंद कुंडली और चुंबक के बीच सापेक्ष गति होती है, तो कुंडली में चुंबकीय क्षेत्र बदलने से **प्रेरित विद्युत धारा** उत्पन्न होती है (**माइकल फैराडे** की खोज)। प्रेरित धारा की दिशा **फ्लेमिंग के दक्षिण-हस्त नियम** से ज्ञात की जाती है और इसकी उपस्थिति **गैल्वेनोमीटर** से जाँची जाती है।",
    "concept_md_en": "### 1. Right-Hand Thumb Rule\nImagine holding a current-carrying straight conductor in your right hand so the **thumb points in the direction of current**; then your curled fingers wrap in the **direction of magnetic field lines**.\n\n### 2. Fleming Left-Hand Rule (For Electric Motor)\nStretch the **thumb, forefinger, and middle finger** of your left hand mutually perpendicular ($90^\\circ$):\n- **Forefinger:** Direction of Magnetic Field ($B$)\n- **Middle finger:** Direction of Electric Current ($I$)\n- **Thumb:** Direction of **Force / Motion ($F$)** on the conductor.\n\n### 3. Electromagnetic Induction & Fleming Right-Hand Rule (Faraday — 1831)\nRelative motion between a magnet and a closed coil changes the magnetic field and produces an **induced current** (discovered by **Michael Faraday**). Its direction is given by **Fleming Right-Hand Rule** and detected by a **Galvanometer**.",
    "exam_tip_hi": "BSEB में अक्सर पूछा जाता है: \"विद्युत चुंबकीय प्रेरण की खोज किसने की?\" → **माइकल फैराडे (Michael Faraday)**। और \"विद्युत धारा के चुंबकीय प्रभाव की खोज किसने की?\" → **हैंस क्रिश्चियन ऑर्स्टेड (Oersted, 1820)**।",
    "exam_tip_en": "Keep the two discoverers straight: Magnetic effect of current -> **H.C. Oersted (1820)**; Electromagnetic induction -> **Michael Faraday (1831)**.",
    "glossary_terms": [
      {
        "term_hi": "विद्युत चुंबकीय प्रेरण",
        "term_en": "Electromagnetic Induction",
        "pronunciation_hi": "इलेक्ट्रोमैग्नेटिक इंडक्शन",
        "definition_hi": "परिवर्तित होते चुंबकीय क्षेत्र द्वारा किसी चालक कुंडली में विद्युत धारा उत्पन्न होने की प्रक्रिया।",
        "definition_en": "Production of induced electric current in a conductor coil due to a changing magnetic field."
      },
      {
        "term_hi": "गैल्वेनोमीटर",
        "term_en": "Galvanometer",
        "pronunciation_hi": "गैल्वेनोमीटर",
        "definition_hi": "परिपथ में अत्यंत सूक्ष्म विद्युत धारा की उपस्थिति तथा उसकी दिशा संसूचित करने वाला यंत्र।",
        "definition_en": "Sensitive instrument used to detect the presence and direction of tiny electric currents."
      }
    ],
    "quick_check": {
      "q_hi": "फ्लेमिंग के वाम-हस्त नियम में बाएँ हाथ का अंगूठा, तर्जनी और मध्यमा क्रमशः क्या दर्शाते हैं?",
      "q_en": "In Fleming left-hand rule, what do the thumb, forefinger, and middle finger represent?",
      "answer_hi": "अंगूठा = **बल (Force)**, तर्जनी = **चुंबकीय क्षेत्र (B)**, तथा मध्यमा = **विद्युत धारा (I)**।",
      "answer_en": "Thumb = **Force (F)**, Forefinger = **Magnetic Field (B)**, and Middle finger = **Electric Current (I)**."
    }
  },
  {
    "id": "sci13-sec3",
    "order": 3,
    "heading_hi": "3. विद्युत मोटर और विद्युत जनित्र / डायनेमो (AC बनाम DC)",
    "heading_en": "3. Electric Motor & Electric Generator / Dynamo (AC vs DC)",
    "analogy_hi": "छत पर घूमता पंखा **विद्युत मोटर** है जो बिजली खाकर हवा (घूर्णन गति) देता है। शादी-विवाह के पंडाल में बाहर गूँजता डीज़ल सेट **विद्युत जनित्र (डायनेमो)** है जो इंजन की घूर्णन गति से बिजली पैदा करता है! दोनों एक-दूसरे के ठीक उल्टे रूपांतरण हैं!",
    "analogy_en": "The ceiling fan spinning above you is an **Electric Motor** converting electrical energy into rotation. The diesel generator humming outside a Bihar wedding pandal is an **Electric Generator (Dynamo)** converting mechanical rotation into electricity! They are exact opposites!",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "विद्युत मोटर बनाम विद्युत जनित्र — ऊर्जा रूपांतरण व कार्य-प्रणाली",
      "title_en": "Electric Motor vs Electric Generator — Energy Conversion Flow",
      "direction": "LR",
      "steps": [
        {
          "id": "m1",
          "label_hi": "विद्युत मोटर (पंखा, पंप)",
          "label_en": "Electric Motor (Fan, Pump)",
          "detail_hi": "विद्युत ऊर्जा -> यांत्रिक ऊर्जा",
          "detail_en": "Electrical -> Mechanical energy",
          "accent": "indigo"
        },
        {
          "id": "m2",
          "label_hi": "फ्लेमिंग वाम-हस्त + विभक्त वलय",
          "label_en": "Left-Hand Rule + Split Ring",
          "detail_hi": "विभक्त वलय दिक्परिवर्तक हर आधे घूर्णन पर धारा उलटता है",
          "detail_en": "Split-ring commutator reverses current every half turn",
          "accent": "emerald"
        },
        {
          "id": "g1",
          "label_hi": "विद्युत जनित्र / डायनेमो",
          "label_en": "Electric Generator / Dynamo",
          "detail_hi": "यांत्रिक ऊर्जा -> विद्युत ऊर्जा",
          "detail_en": "Mechanical -> Electrical energy",
          "accent": "amber"
        },
        {
          "id": "g2",
          "label_hi": "विद्युत चुंबकीय प्रेरण (AC / DC)",
          "label_en": "EM Induction (AC / DC)",
          "detail_hi": "सर्पी वलय -> AC (50 Hz); विभक्त वलय -> DC",
          "detail_en": "Slip rings -> AC (50 Hz); Split ring -> DC",
          "accent": "slate"
        }
      ],
      "edges": [
        {
          "from": "m1",
          "to": "m2",
          "label_hi": "सिद्धांत",
          "label_en": "Principle"
        },
        {
          "from": "g1",
          "to": "g2",
          "label_hi": "सिद्धांत",
          "label_en": "Principle"
        }
      ]
    },
    "concept_md_hi": "### 1. विद्युत मोटर (Electric Motor — 5M BSEB PYQ)\n- **परिभाषा:** वह युक्ति जो **विद्युत ऊर्जा को यांत्रिक ऊर्जा** में रूपांतरित करती है।\n- **सिद्धांत:** जब किसी धारावाही आयताकार कुंडली (आर्मेचर) को चुंबकीय क्षेत्र में रखा जाता है, तो उसकी विपरीत भुजाओं पर **फ्लेमिंग के वाम-हस्त नियम** से बराबर व विपरीत बल युग्म लगता है जिससे कुंडली घूमने लगती है।\n- **विभक्त वलय (Split-Ring Commutator) का कार्य:** यह **दिक्परिवर्तक** का कार्य करता है — प्रत्येक आधे घूर्णन के बाद कुंडली में धारा की दिशा उत्क्रमित कर देता है जिससे कुंडली निरंतर एक ही दिशा में घूमती रहे।\n\n### 2. विद्युत जनित्र / डायनेमो (Electric Generator)\n- **परिभाषा:** वह युक्ति जो **यांत्रिक ऊर्जा को विद्युत ऊर्जा** में रूपांतरित करती है (विद्युत चुंबकीय प्रेरण के सिद्धांत पर)।\n- **प्रत्यावर्ती धारा (AC) बनाम दिष्ट धारा (DC):**\n  - **AC (Alternating Current):** समय के साथ दिशा व परिमाण आवर्ती रूप से बदलती है; **सर्पी वलय (Slip Rings)** से प्राप्त होती है। भारत में घरेलू AC की आवृत्ति **$50\\text{ Hz}$** है (अर्थात् प्रत्येक $\\frac{1}{100}\\text{ s}$ में दिशा बदलती है)। AC को लंबी दूरी तक कम ऊर्जा हानि से भेजा जा सकता है।\n  - **DC (Direct Current):** सदैव एक ही दिशा में बहती है (बैटरी, सेल व विभक्त वलय जनित्र से प्राप्त)।",
    "concept_md_en": "### 1. Electric Motor (5M BSEB Favourite)\n- **Definition:** Rotating device that converts **electrical energy into mechanical energy**.\n- **Principle:** A current-carrying rectangular coil placed in a magnetic field experiences equal and opposite forces on opposite arms (by **Fleming Left-Hand Rule**), producing continuous torque.\n- **Role of Split-Ring Commutator:** Reverses the direction of current in the coil after every half rotation so rotation continues steadily in the same direction.\n\n### 2. Electric Generator (Dynamo)\n- **Definition:** Device converting **mechanical energy into electrical energy** via electromagnetic induction.\n- **AC vs DC:**\n  - **AC (Alternating Current):** Reverses direction periodically; uses **slip rings**. India mains AC frequency is **$50\\text{ Hz}$** (reverses direction every $1/100\\text{ s}$). Ideal for long-distance transmission with minimal energy loss.\n  - **DC (Direct Current):** Flows in one constant direction (cells, batteries, split-ring DC generator).",
    "exam_tip_hi": "BSEB का हर साल आने वाला MCQ: \"भारत में उत्पादित प्रत्यावर्ती विद्युत धारा (AC) की आवृत्ति कितनी होती है?\" → **50 Hz**! और \"डायनेमो किस ऊर्जा को किसमें बदलता है?\" → **यांत्रिक ऊर्जा को विद्युत ऊर्जा में**।",
    "exam_tip_en": "Guaranteed BSEB MCQs: Frequency of AC in India = **50 Hz**; Dynamo converts **mechanical energy to electrical energy**.",
    "glossary_terms": [
      {
        "term_hi": "दिक्परिवर्तक (विभक्त वलय)",
        "term_en": "Split-Ring Commutator",
        "pronunciation_hi": "स्प्लिट-रिंग कम्यूटेटर",
        "definition_hi": "अर्धवृत्ताकार ताम्र वलय जो मोटर में प्रत्येक आधे चक्कर के बाद धारा की दिशा उलटता है।",
        "definition_en": "Split copper ring that reverses current direction in a motor coil every half rotation."
      },
      {
        "term_hi": "प्रत्यावर्ती धारा (AC)",
        "term_en": "Alternating Current (AC)",
        "pronunciation_hi": "ऑल्टरनेटिंग करंट",
        "definition_hi": "वह विद्युत धारा जिसकी दिशा समान समय अंतरालों के बाद बदलती रहती है (भारत में 50 Hz)।",
        "definition_en": "Electric current that periodically reverses direction (50 Hz in India, reversing 100 times per second)."
      }
    ],
    "quick_check": {
      "q_hi": "भारत में $50\\text{ Hz}$ की प्रत्यावर्ती धारा (AC) एक सेकंड में कितनी बार अपनी दिशा बदलती है?",
      "q_en": "How many times per second does $50\\text{ Hz}$ AC reverse its direction in India?",
      "answer_hi": "1 चक्र में 2 बार दिशा बदलती है, अतः $50\\text{ Hz}$ में $50 \\times 2 = 100$ बार प्रति सेकंड (प्रत्येक $1/100\\text{ s}$ पर)।",
      "answer_en": "It reverses twice per cycle, so at $50\\text{ Hz}$ it reverses $50 \\times 2 = 100$ times every second."
    }
  },
  {
    "id": "sci13-sec4",
    "order": 4,
    "heading_hi": "4. घरेलू विद्युत परिपथ — तारों के रंग, फ्यूज़, अर्थिंग, लघुपथन व अतिभारण",
    "heading_en": "4. Domestic Electric Circuits — Wire Colours, Fuse, Earthing, Short-Circuit & Overloading",
    "analogy_hi": "अपने घर के मुख्य बिजली बोर्ड को देखिए: **लाल तार** बिजली लाता है (विद्युन्मय/Live), **काला तार** परिपथ पूरा करता है (उदासीन/Neutral), और **हरा तार** ज़मीन में गड़ी धातु की प्लेट से जुड़कर (अर्थिंग) फ्रिज या कूलर में करंट आने पर आपकी जान बचाता है! और **फ्यूज़ / MCB** घर का चौकीदार है!",
    "analogy_en": "Look at your home main switchboard: the **Red (Live)** wire brings $220\\text{ V}$, the **Black (Neutral)** wire completes the return path, and the **Green (Earth)** wire connects metallic appliance bodies to the ground to save you from electric shocks! The **Fuse / MCB** acts as your home security guard!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "घरेलू विद्युत परिपथ (220 V, 50 Hz) के तीनों तार और सुरक्षा युक्तियाँ",
      "title_en": "Three Wires & Safety Devices in a Domestic Circuit (220 V, 50 Hz)",
      "headers_hi": [
        "तार / सुरक्षा युक्ति",
        "विद्युतरोधी रंग / रेटिंग",
        "मुख्य भूमिका व सुरक्षा महत्व"
      ],
      "headers_en": [
        "Wire / Safety Device",
        "Insulation Colour / Rating",
        "Primary Role & Safety Function"
      ],
      "rows": [
        {
          "cells_hi": [
            "विद्युन्मय तार (Live Wire)",
            "लाल (Red) आवरण",
            "220 V उच्च विभव पर धारा लाता है; स्विच व फ्यूज़ इसी तार पर लगते हैं।"
          ],
          "cells_en": [
            "Live Wire (Positive)",
            "Red insulation",
            "Carries 220 V high potential; switches and fuses are placed on this wire."
          ]
        },
        {
          "cells_hi": [
            "उदासीन तार (Neutral Wire)",
            "काला (Black) आवरण",
            "शून्य विभव (0 V) पर रहता है और धारा का वापसी पथ पूरा करता है।"
          ],
          "cells_en": [
            "Neutral Wire (Negative)",
            "Black insulation",
            "Maintained at 0 V and completes the return path of the circuit."
          ]
        },
        {
          "cells_hi": [
            "भू-संपर्क तार (Earth Wire)",
            "हरा (Green) आवरण",
            "धातु के आवरण (इस्त्री, फ्रिज) को भूमि से जोड़कर तीव्र विद्युत झटके से बचाता है।"
          ],
          "cells_en": [
            "Earth Wire",
            "Green insulation",
            "Connects metallic appliance casings to ground, preventing severe electric shocks."
          ]
        },
        {
          "cells_hi": [
            "दो घरेलू परिपथ रेटिंग",
            "5 A (बल्ब/पंखा) व 15 A (गीज़र/एसी)",
            "कम शक्ति उपकरण 5 A लाइन पर और अधिक शक्ति उपकरण 15 A पावर लाइन पर।"
          ],
          "cells_en": [
            "Two Home Circuit Ratings",
            "5 A (bulbs/fans) & 15 A (geyser/AC)",
            "Low-power devices on 5 A lighting line; heavy appliances on 15 A power line."
          ]
        },
        {
          "cells_hi": [
            "लघुपथन (Short-Circuit) बनाम अतिभारण (Overloading)",
            "अचानक धारा का अत्यधिक बढ़ना",
            "लघुपथन: लाइव व न्यूट्रल तार का सीधे सटना; अतिभारण: एक सॉकेट में अनेक भारी उपकरण लगाना।"
          ],
          "cells_en": [
            "Short-Circuit vs Overloading",
            "Sudden massive surge in current",
            "Short-circuit: live touches neutral directly; Overloading: too many heavy appliances in one socket."
          ]
        }
      ]
    },
    "concept_md_hi": "### घरेलू परिपथ के 4 अनिवार्य बोर्ड तथ्य\n1. **विभवांतर व आवृत्ति:** भारत में घरेलू सप्लाई **$220\\text{ V}$** तथा **$50\\text{ Hz}$** की प्रत्यावर्ती धारा (AC) है।\n2. **भू-संपर्क (Earthing) क्यों आवश्यक है?** यदि धातु के आवरण वाले उपकरण (जैसे विद्युत इस्त्री, टोस्टर, फ्रिज) में विद्युन्मय तार का क्षरण (leakage) हो जाए, तो हरा भू-संपर्क तार धारा को अत्यंत कम प्रतिरोध वाला पथ देकर सीधे पृथ्वी में भेज देता है — जिससे उपभोक्ता को घातक बिजली का झटका नहीं लगता।\n3. **लघुपथन (Short-Circuiting):** तारों के विद्युतरोधी आवरण खराब होने पर जब लाल (विद्युन्मय) और काला (उदासीन) तार सीधे संपर्क में आ जाते हैं, तो परिपथ का प्रतिरोध लगभग शून्य हो जाता है और **धारा का मान अचानक बहुत अधिक बढ़ जाता है**, जिससे चिंगारी या आग लग सकती है।\n4. **विद्युत फ्यूज़ (Electric Fuse):** सदैव विद्युन्मय तार में **श्रेणीक्रम** में लगाया जाता है। अतिभारण या लघुपथन होने पर जूल तापन से फ्यूज़ तार पिघलकर परिपथ विच्छेदित कर देता है।",
    "concept_md_en": "### 4 Essential Domestic Circuit Facts for BSEB\n1. **Supply Rating:** Household electricity in India is **$220\\text{ V}$, $50\\text{ Hz}$ AC**.\n2. **Why Earthing Is Essential:** If live insulation leaks onto the metal body of an iron or fridge, the green earth wire offers a low-resistance path straight into the ground, protecting the user from a fatal shock.\n3. **Short-Circuiting:** When damaged insulation lets the live (red) and neutral (black) wires touch directly, resistance drops abruptly to nearly zero and **current increases heavily**, risking sparks and fire.\n4. **Electric Fuse:** Always wired in **series on the live wire**. During short-circuit or overloading, Joule heating melts the low-melting fuse wire, breaking the circuit safely.",
    "exam_tip_hi": "हर साल का फिक्स MCQ: \"लघुपथन (Short-circuit) के समय परिपथ में विद्युत धारा का मान...\" → **बहुत अधिक बढ़ जाता है**! और \"उदासीन तार का रंग कैसा होता है?\" → **काला (Black)**।",
    "exam_tip_en": "Annual BSEB MCQs: During a short-circuit, current **increases heavily**! Colour of neutral wire -> **Black**; live -> **Red**; earth -> **Green**.",
    "glossary_terms": [
      {
        "term_hi": "लघुपथन",
        "term_en": "Short-Circuiting",
        "pronunciation_hi": "शॉर्ट-सर्किटिंग",
        "definition_hi": "विद्युन्मय और उदासीन तारों के सीधे संपर्क में आने से परिपथ में अचानक अत्यधिक धारा प्रवाहित होना।",
        "definition_en": "Sudden massive surge of current caused by direct contact between live and neutral wires."
      },
      {
        "term_hi": "अतिभारण",
        "term_en": "Overloading",
        "pronunciation_hi": "ओवरलोडिंग",
        "definition_hi": "एक ही सॉकेट में कई उच्च-शक्ति उपकरण जोड़ने या वोल्टेज बढ़ने से सुरक्षित सीमा से अधिक धारा खींचना।",
        "definition_en": "Drawing current beyond safe circuit capacity by plugging too many high-power devices into one socket."
      }
    ],
    "quick_check": {
      "q_hi": "$2\\text{ kW}$ शक्ति वाले एक विद्युत तंदूर को $220\\text{ V}$ और $5\\text{ A}$ अनुमतांक वाले घरेलू परिपथ में चलाने पर क्या होगा?",
      "q_en": "What happens if a $2\\text{ kW}$ electric oven is operated on a $220\\text{ V}$, $5\\text{ A}$ domestic circuit?",
      "answer_hi": "तंदूर द्वारा खींची गई धारा $I = P/V = 2000/220 = 9.09\\text{ A}$ होगी जो $5\\text{ A}$ सीमा से अधिक है — अतः **अतिभारण** होकर फ्यूज़ पिघल जाएगा!",
      "answer_en": "The oven draws $I = 2000/220 = 9.09\\text{ A}$, exceeding the $5\\text{ A}$ rating — causing **overloading** and blowing the fuse!"
    }
  },
  {
    "id": "sci13-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (NCERT/SCERT बिहार) के संपूर्ण अभ्यास प्रश्नोत्तर",
    "heading_en": "5. Complete Textbook (NCERT/SCERT Bihar) Exercise Solutions",
    "analogy_hi": "अध्याय 13 के पाठ्यपुस्तक अभ्यास के हर एक वस्तुनिष्ठ और वर्णनात्मक प्रश्न (Q1 से Q18) का स्पष्ट, सटीक बोर्ड-स्तरीय उत्तर यहाँ संकलित है।",
    "analogy_en": "Every objective and descriptive textbook exercise question (Q1 to Q18) of Chapter 13 is solved cleanly below for rapid board mastery.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "अध्याय 13 पाठ्यपुस्तक अभ्यास — संपूर्ण उत्तर सारणी",
      "title_en": "Chapter 13 Textbook Exercise — Complete Solutions Table",
      "headers_hi": [
        "अभ्यास प्रश्न",
        "मुख्य अवधारणा",
        "सटीक बोर्ड उत्तर"
      ],
      "headers_en": [
        "Exercise Q.",
        "Core Concept",
        "Exact Board Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "Q1: लंबे सीधे धारावाही तार के निकट चुंबकीय क्षेत्र का सही वर्णन?",
            "दक्षिण-हस्त अंगुष्ठ नियम",
            "चुंबकीय क्षेत्र की संकेंद्री क्षेत्र रेखाओं का केंद्र तार होता है।"
          ],
          "cells_en": [
            "Q1: Best description of magnetic field near a long straight wire?",
            "Right-Hand Thumb Rule",
            "Field consists of concentric circles centred on the wire."
          ]
        },
        {
          "cells_hi": [
            "Q2: विद्युत चुंबकीय प्रेरण की परिघटना है:",
            "फैराडे का प्रेरण नियम",
            "कुंडली तथा चुंबक के बीच आपेक्षिक गति के कारण कुंडली में प्रेरित धारा उत्पन्न करना।"
          ],
          "cells_en": [
            "Q2: The phenomenon of electromagnetic induction is:",
            "Faraday Induction Law",
            "Producing induced current in a coil due to relative motion between magnet and coil."
          ]
        },
        {
          "cells_hi": [
            "Q3: विद्युत धारा उत्पन्न करने की युक्ति को कहते हैं:",
            "ऊर्जा रूपांतरण",
            "जनित्र (Generator / Dynamo)।"
          ],
          "cells_en": [
            "Q3: Device used for producing electric current is called:",
            "Energy Conversion",
            "Generator (Dynamo)."
          ]
        },
        {
          "cells_hi": [
            "Q4: AC जनित्र और DC जनित्र में मूलभूत अंतर क्या है?",
            "वलय संरचना",
            "AC जनित्र में सर्पी वलय (Slip rings) जबकि DC जनित्र में दिक्परिवर्तक (विभक्त वलय) होता है।"
          ],
          "cells_en": [
            "Q4: Essential difference between AC and DC generator?",
            "Ring Structure",
            "AC generator has slip rings while DC generator has a split-ring commutator."
          ]
        },
        {
          "cells_hi": [
            "Q5: लघुपथन के समय परिपथ में विद्युत धारा का मान:",
            "लघुपथन प्रभाव",
            "बहुत अधिक बढ़ जाता है।"
          ],
          "cells_en": [
            "Q5: At the time of short-circuit, current in the circuit:",
            "Short-Circuit Effect",
            "Increases heavily."
          ]
        },
        {
          "cells_hi": [
            "Q7–Q18: प्रमुख वर्णनात्मक प्रश्न (चुंबकत्व स्रोत, मोटर, जनित्र, अर्थिंग)",
            "संपूर्ण अध्याय",
            "नीचे सटीक बिंदुवार बोर्ड उत्तर दिए गए हैं।"
          ],
          "cells_en": [
            "Q7-Q18: Key Descriptive Questions (Motor, Generator, Earthing)",
            "Full Chapter",
            "Complete point-by-point board answers are written below."
          ]
        }
      ]
    },
    "concept_md_hi": "### प्रमुख पाठ्यपुस्तक प्रश्नों के बिंदुवार उत्तर\n\n**प्रश्न 7:** चुंबकीय क्षेत्र उत्पन्न करने के तीन तरीके लिखें:\n1. स्थायी छड़ चुंबक द्वारा\n2. विद्युत धारावाही सीधे चालक या वृत्ताकार कुंडली द्वारा\n3. धारावाही परिनालिका (विद्युत चुंबक) द्वारा।\n\n**प्रश्न 8:** परिनालिका चुंबक की भाँति कैसे व्यवहार करती है?\n- परिनालिका में धारा प्रवाहित करने पर इसका एक सिरा उत्तरी ध्रुव (N) तथा दूसरा दक्षिणी ध्रुव (S) बन जाता है। किसी छड़ चुंबक के उत्तरी ध्रुव को इसके सिरों के पास लाकर प्रतिकर्षण (N-N) व आकर्षण (N-S) से ध्रुव पहचान सकते हैं।\n\n**प्रश्न 9:** चुंबकीय क्षेत्र में रखे धारावाही चालक पर अधिकतम बल कब लगता है?\n- जब विद्युत धारा की दिशा, चुंबकीय क्षेत्र की दिशा के **लंबवत ($90^\\circ$)** होती है।\n\n**प्रश्न 13:** विद्युत मोटर में विभक्त वलय की क्या भूमिका है?\n- यह दिक्परिवर्तक की तरह कार्य कर प्रत्येक आधे घूर्णन के बाद कुंडली में धारा की दिशा उलट देता है, जिससे कुंडली निरंतर एक ही दिशा में घूमती रहे।\n\n**प्रश्न 17–18:** भू-संपर्क तार का कार्य व अतिभारण से बचाव:\n- भू-संपर्क तार धातु के उपकरणों से लीक हुई धारा को सीधे भूमि में भेजकर झटके से बचाता है। अतिभारण से बचने हेतु एक सॉकेट में अनेक भारी उपकरण न जोड़ें और उपयुक्त रेटिंग का फ्यूज़/MCB लगाएँ।",
    "concept_md_en": "### Point-by-Point Solutions to Key Textbook Questions\n\n**Q7:** List three sources of magnetic fields:\n1. Permanent bar magnet\n2. Current-carrying straight conductor or circular loop\n3. Current-carrying solenoid (electromagnet).\n\n**Q8:** How does a solenoid behave like a magnet?\n- When current flows, one end acts as North pole and the other as South pole; bringing a known bar magnet North pole close identifies each end via repulsion/attraction.\n\n**Q9:** When is the force on a current-carrying conductor in a magnetic field largest?\n- When the direction of current is **perpendicular ($90^\\circ$)** to the direction of the magnetic field.\n\n**Q13:** Role of split ring in an electric motor?\n- Acts as a commutator, reversing current direction in the coil after every half rotation to keep torque unidirectional.\n\n**Q17–Q18:** Earth wire function & preventing overloading:\n- Earth wire safely conducts leaked current from metallic casings to the ground. Avoid overloading by not plugging multiple heavy appliances into one socket and using a proper fuse/MCB.",
    "exam_tip_hi": "Q9 (\"धारावाही चालक पर अधिकतम बल कब?\") का उत्तर हमेशा याद रखें: जब धारा और चुंबकीय क्षेत्र के बीच का कोण **$90^\\circ$ (लंबवत)** हो!",
    "exam_tip_en": "Remember Q9 verbatim: Force on a current-carrying conductor in a magnetic field is maximum when angle between current and field is **$90^\\circ$ (perpendicular)**!",
    "glossary_terms": [
      {
        "term_hi": "सर्पी वलय",
        "term_en": "Slip Rings",
        "pronunciation_hi": "स्लिप रिंग्स",
        "definition_hi": "AC जनित्र में प्रयुक्त दो पूर्ण वृत्ताकार वलय जो बाहरी परिपथ में प्रत्यावर्ती धारा भेजते हैं।",
        "definition_en": "Two complete circular rings in an AC generator that deliver alternating current to the external circuit."
      },
      {
        "term_hi": "आर्मेचर",
        "term_en": "Armature",
        "pronunciation_hi": "आर्मेचर",
        "definition_hi": "मोटर या जनित्र में नर्म लोहे के क्रोड पर लिपटी अनेक फेरों वाली घूर्णी ताम्र कुंडली।",
        "definition_en": "Rotating multi-turn copper coil wound on a soft iron core inside a motor or generator."
      }
    ],
    "quick_check": {
      "q_hi": "दिष्ट धारा (DC) के दो प्रमुख स्रोत और प्रत्यावर्ती धारा (AC) के दो प्रमुख स्रोत बताएँ।",
      "q_en": "Name two sources of Direct Current (DC) and two sources of Alternating Current (AC).",
      "answer_hi": "DC स्रोत: शुष्क सेल (बैटरी), DC जनित्र। AC स्रोत: विद्युत शक्ति संयंत्र (पावर हाउस), AC जनित्र (डायनेमो)।",
      "answer_en": "DC sources: Dry cell/battery, DC generator. AC sources: Power stations, AC generator (dynamo)."
    }
  },
  {
    "id": "sci13-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड विगत वर्षों के प्रश्न (BSEB PYQ 2018–2025 मास्टर बैंक)",
    "heading_en": "6. Bihar Board Previous Years Questions (BSEB PYQ 2018–2025 Master Bank)",
    "analogy_hi": "अध्याय 13 में हर साल फिक्स प्रश्न आते हैं: मोटर/डायनेमो का ऊर्जा रूपांतरण, फ्लेमिंग नियम, लघुपथन, 50 Hz आवृत्ति और 5-अंकीय डायनेमो/मोटर का सचित्र वर्णन!",
    "analogy_en": "Chapter 13 has rock-solid annual BSEB patterns: Motor/Dynamo energy conversion, Fleming rules, Short-circuit, 50 Hz AC frequency, and 5-mark Motor/Generator diagram & working!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB 2018–2025 महा-दोहराए गए प्रश्न (चुंबकीय प्रभाव PYQ बैंक)",
      "title_en": "BSEB 2018–2025 Most Repeated Questions (Magnetic Effects PYQ Bank)",
      "headers_hi": [
        "वर्ष व प्रकार",
        "पूछा गया प्रश्न",
        "सटीक उत्तर"
      ],
      "headers_en": [
        "Year & Type",
        "Asked Question",
        "Exact Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "2019, 2021, 2023, 2025 (MCQ)",
            "डायनेमो किस ऊर्जा को किस ऊर्जा में बदलता है?",
            "यांत्रिक ऊर्जा को विद्युत ऊर्जा में।"
          ],
          "cells_en": [
            "2019, 2021, 2023, 2025 (MCQ)",
            "Dynamo converts which energy into which?",
            "Mechanical energy into electrical energy."
          ]
        },
        {
          "cells_hi": [
            "2018, 2020, 2024 (MCQ)",
            "भारत में घरेलू AC विद्युत धारा की आवृत्ति व वोल्टता कितनी है?",
            "50 Hz आवृत्ति तथा 220 V विभवांतर।"
          ],
          "cells_en": [
            "2018, 2020, 2024 (MCQ)",
            "Frequency and voltage of domestic AC supply in India?",
            "50 Hz frequency and 220 V potential difference."
          ]
        },
        {
          "cells_hi": [
            "2020, 2022, 2024 (MCQ)",
            "विद्युत फ्यूज़ विद्युत धारा के किस प्रभाव पर कार्य करता है?",
            "ऊष्मीय प्रभाव (जूल तापन नियम) पर।"
          ],
          "cells_en": [
            "2020, 2022, 2024 (MCQ)",
            "Electric fuse works on which effect of electric current?",
            "Heating effect (Joule law of heating)."
          ]
        },
        {
          "cells_hi": [
            "2019, 2022, 2025 (2M)",
            "फ्लेमिंग का वाम-हस्त नियम लिखें।",
            "बाएँ हाथ की तर्जनी (क्षेत्र), मध्यमा (धारा) व अंगूठा (बल) परस्पर लंबवत।"
          ],
          "cells_en": [
            "2019, 2022, 2025 (2M)",
            "State Fleming left-hand rule.",
            "Left hand forefinger (field), middle (current), thumb (force) mutually perpendicular."
          ]
        },
        {
          "cells_hi": [
            "2021, 2023 (2M)",
            "प्रत्यावर्ती धारा (AC) और दिष्ट धारा (DC) में दो अंतर लिखें।",
            "AC दिशा बदलती है व दूर तक आसानी से भेजी जाती है; DC एकदिशीय है व बैटरी में संचित।"
          ],
          "cells_en": [
            "2021, 2023 (2M)",
            "State two differences between AC and DC.",
            "AC reverses periodically & transmits far easily; DC is unidirectional & stored in batteries."
          ]
        },
        {
          "cells_hi": [
            "2020, 2022, 2024 (5M)",
            "विद्युत मोटर (या डायनेमो) का सिद्धांत, नामांकित चित्र व कार्यविधि लिखें।",
            "परिभाषा + सिद्धांत + नामांकित चित्र (N-S, आर्मेचर, वलय, ब्रुश) + कार्यविधि।"
          ],
          "cells_en": [
            "2020, 2022, 2024 (5M)",
            "Explain principle, labeled diagram & working of Electric Motor (or Dynamo).",
            "Definition + principle + labeled sketch (N-S, coil, rings, brushes) + working."
          ]
        }
      ]
    },
    "concept_md_hi": "### बोर्ड में पूरे 7/7 अंक लाने की रणनीति\n1. **विद्युत फ्यूज़ का ट्रैप:** ध्यान रहे — फ्यूज़ **ऊष्मीय प्रभाव** पर काम करता है, चुंबकीय प्रभाव पर नहीं! (जबकि MCB विद्युत-चुंबकीय व तापीय दोनों पर काम करता है।)\n2. **स्थायी बनाम अस्थायी चुंबक:** विद्युत चुंबक (अस्थायी) = **नर्म लोहा (Soft Iron)**; स्थायी चुंबक = **इस्पात (Steel)**।\n3. **5-अंकीय मोटर/जनित्र चित्र:** दो चुंबकीय ध्रुव (N, S), आयताकार कुंडली (ABCD), विभक्त या सर्पी वलय, कार्बन ब्रुश ($B_1, B_2$) और बैटरी/गैल्वेनोमीटर को साफ-साफ नामांकित करें।",
    "concept_md_en": "### Strategy for Full 7/7 Marks in Chapter 13\n1. **Fuse Trap:** Remember — an electric fuse works on the **heating effect** of current, NOT magnetic effect!\n2. **Core Materials:** Temporary electromagnet = **Soft Iron**; Permanent magnet = **Steel**.\n3. **5-Mark Diagram Clarity:** Clearly label N-S magnet poles, rectangular coil ABCD, split/slip rings, carbon brushes ($B_1, B_2$), and battery/galvanometer.",
    "exam_tip_hi": "अंतिम 10 सेकंड रिवीजन: लाल = विद्युन्मय (Live), काला = उदासीन (Neutral), हरा = भू-संपर्क (Earth); बायाँ = मोटर, दायाँ = जनित्र!",
    "exam_tip_en": "Final 10-second recap: Red = Live, Black = Neutral, Green = Earth; Left hand = Motor, Right hand = Generator!",
    "glossary_terms": [
      {
        "term_hi": "चुंबकीय क्षेत्र",
        "term_en": "Magnetic Field",
        "pronunciation_hi": "मैग्नेटिक फील्ड",
        "definition_hi": "किसी चुंबक या धारावाही चालक के चारों ओर का वह क्षेत्र जिसमें चुंबकीय बल का अनुभव होता है; SI मात्रक टेस्ला (T)।",
        "definition_en": "Region around a magnet or current-carrying wire where magnetic force can be detected; SI unit Tesla (T)."
      },
      {
        "term_hi": "दिष्ट धारा (DC)",
        "term_en": "Direct Current (DC)",
        "pronunciation_hi": "डायरेक्ट करंट",
        "definition_hi": "वह विद्युत धारा जो परिपथ में सदैव एक ही दिशा में प्रवाहित होती है।",
        "definition_en": "Electric current that flows continuously in only one direction."
      }
    ],
    "quick_check": {
      "q_hi": "यदि किसी विद्युत परिपथ में विद्युत फ्यूज़ की जगह मोटा ताँबे का तार लगा दिया जाए तो क्या खतरा होगा?",
      "q_en": "What danger arises if a thick copper wire replaces a proper electric fuse?",
      "answer_hi": "मोटे ताँबे के तार का गलनांक उच्च होता है; लघुपथन या अतिभारण होने पर यह पिघलेगा नहीं जिससे उपकरण जल सकते हैं या घर में आग लग सकती है!",
      "answer_en": "Thick copper has a high melting point and will not melt during overload or short-circuit, risking burnt appliances or electrical fire!"
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "50 Hz / 220 V",
      "fact_hi": "भारत में घरेलू प्रत्यावर्ती धारा (AC) 220 V और 50 Hz की होती है (1 सेकंड में 100 बार दिशा बदलती है)।",
      "fact_en": "India domestic AC supply is 220 V, 50 Hz (reverses direction 100 times per second)."
    },
    {
      "tag": "Oersted 1820",
      "fact_hi": "हैंस क्रिश्चियन ऑर्स्टेड ने विद्युत धारा के चुंबकीय प्रभाव की खोज की।",
      "fact_en": "Hans Christian Oersted discovered the magnetic effect of electric current in 1820."
    },
    {
      "tag": "Faraday 1831",
      "fact_hi": "माइकल फैराडे ने विद्युत चुंबकीय प्रेरण की खोज की (जनित्र का सिद्धांत)।",
      "fact_en": "Michael Faraday discovered electromagnetic induction in 1831 (generator principle)."
    },
    {
      "tag": "Wire Colours",
      "fact_hi": "लाल = विद्युन्मय (Live), काला = उदासीन (Neutral), हरा = भू-संपर्क (Earth)।",
      "fact_en": "Red = Live, Black = Neutral, Green = Earth wire."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "फ्लेमिंग के वाम-हस्त (मोटर) और दक्षिण-हस्त (जनित्र) नियम को आपस में बदल देना।",
      "mistake_en": "Swapping Fleming Left-Hand (Motor) and Right-Hand (Generator) rules.",
      "fix_hi": "याद रखें: Left = Motor (बल ज्ञात करना), Right = Generator (प्रेरित धारा ज्ञात करना)।",
      "fix_en": "Lock in: Left = Motor (Force), Right = Generator (Induced Current)."
    },
    {
      "mistake_hi": "विद्युत फ्यूज़ को चुंबकीय प्रभाव पर आधारित लिख देना।",
      "mistake_en": "Writing that electric fuse works on the magnetic effect of current.",
      "fix_hi": "विद्युत फ्यूज़ सदैव विद्युत धारा के **ऊष्मीय प्रभाव** (जूल नियम) पर कार्य करता है।",
      "fix_en": "An electric fuse strictly works on the **heating effect** (Joule law) of current."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "विद्युत मोटर व विद्युत जनित्र (डायनेमो) का सचित्र वर्णन",
      "topic_en": "Electric Motor & Generator (Dynamo) with Diagram",
      "years": [
        "2019",
        "2020",
        "2022",
        "2024"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "फ्लेमिंग के नियम व चुंबकीय क्षेत्र रेखाओं के गुण",
      "topic_en": "Fleming Hand Rules & Properties of Field Lines",
      "years": [
        "2019",
        "2021",
        "2023",
        "2025"
      ],
      "expected_marks": 2
    },
    {
      "topic_hi": "घरेलू परिपथ, अर्थिंग, लघुपथन व AC बनाम DC",
      "topic_en": "Domestic Circuit, Earthing, Short-Circuit & AC vs DC",
      "years": [
        "2018",
        "2021",
        "2023",
        "2025"
      ],
      "expected_marks": 3
    }
  ]
}$json$::jsonb,
  $json${
  "hindi_reviewed": true,
  "english_reviewed": true,
  "visuals_count": 6,
  "analogy_count": 6,
  "bseb_pyq_mapped": true,
  "syllabus_year": "2026-27"
}$json$::jsonb,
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
  'bseb-10-sci-ch13',
  3,
  'विद्यार्थी चुंबकीय क्षेत्र रेखाओं के गुण बता सकेंगे, परिनालिका व विद्युत चुंबक समझा सकेंगे, तीनों हाथ-नियमों का सही प्रयोग कर मोटर व जनित्र में अंतर कर सकेंगे तथा घरेलू परिपथ की सुरक्षा व्यवस्था समझा सकेंगे।',
  'Students will state properties of magnetic field lines, explain solenoids & electromagnets, apply all three hand rules to distinguish motors from generators, and explain domestic electrical safety.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "चुंबकीय क्षेत्र रेखाएँ, ऑर्स्टेड प्रयोग व परिनालिका",
    "phase_en": "Magnetic Field Lines, Oersted Experiment & Solenoid",
    "teacher_action_hi": "छड़ चुंबक के नीचे कागज़ रखकर लोहे का बुरादा छिड़कें या बोर्ड पर N -> S बंद वक्र बनाएँ। लोहे की कील पर ताँबे का तार लपेटकर सेल से विद्युत चुंबक का जीवंत प्रदर्शन करें।",
    "teacher_action_en": "Draw closed N -> S field loops on the board. Wrap copper wire around an iron nail connected to a dry cell to demonstrate a live electromagnet.",
    "student_check_hi": "पूछें: दो चुंबकीय क्षेत्र रेखाएँ कभी एक-दूसरे को क्यों नहीं काटतीं?",
    "student_check_en": "Ask: Why can two magnetic field lines never intersect?"
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "तीनों हाथ के नियम, विद्युत मोटर व डायनेमो",
    "phase_en": "Three Hand Rules, Electric Motor & Generator",
    "teacher_action_hi": "पूरी कक्षा से एक साथ बाएँ हाथ की उँगलियाँ (FBI) और दाएँ हाथ की उँगलियाँ फैलवाकर अभ्यास कराएँ। मोटर और जनित्र का तुलनात्मक आरेख बोर्ड पर बनाएँ।",
    "teacher_action_en": "Have the whole class hold up Left Hand (FBI — Motor) and Right Hand (Generator) together. Sketch side-by-side diagrams of Motor and Generator.",
    "student_check_hi": "पूछें: मोटर में विभक्त वलय का क्या काम है और AC जनित्र में कौन-से वलय होते हैं?",
    "student_check_en": "Ask: What does the split ring do in a motor, and which rings are in an AC generator?"
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "घरेलू विद्युत परिपथ, तारों के रंग, अर्थिंग व लघुपथन",
    "phase_en": "Domestic Circuit, Wire Colours, Earthing & Short-Circuit",
    "teacher_action_hi": "तीन-पिन प्लग दिखाकर सबसे मोटे ऊपरी पिन (अर्थिंग/हरा), लाल (लाइव) और काले (न्यूट्रल) तार का महत्व समझाएँ; लघुपथन व अतिभारण में अंतर स्पष्ट करें।",
    "teacher_action_en": "Hold up a 3-pin plug to point out the thick top Earth pin (green), Live (red), and Neutral (black) connections; contrast short-circuit vs overloading.",
    "student_check_hi": "पूछें: भारत में घरेलू AC की आवृत्ति और वोल्टता कितनी है?",
    "student_check_en": "Ask: What are the frequency and voltage of domestic AC in India?"
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड सारणी: चुंबकीय नियम, मोटर-जनित्र व घरेलू परिपथ",
    "heading_en": "Blackboard Summary: Rules, Motor-Generator & Domestic Circuit",
    "points_hi": [
      "चुंबकीय क्षेत्र रेखाएँ: बाहर N -> S, भीतर S -> N (बंद वक्र, कभी नहीं काटतीं)",
      "फ्लेमिंग वाम-हस्त = मोटर (FBI: बल) | दक्षिण-हस्त = जनित्र (प्रेरित धारा)",
      "मोटर: विद्युत -> यांत्रिक (विभक्त वलय) | डायनेमो: यांत्रिक -> विद्युत (AC: सर्पी वलय, 50 Hz)",
      "विद्युत चुंबक = नर्म लोहा | स्थायी चुंबक = इस्पात | फ्यूज़ = ऊष्मीय प्रभाव",
      "घरेलू तार (220 V): लाल = लाइव, काला = न्यूट्रल, हरा = अर्थिंग"
    ],
    "points_en": [
      "Field lines: N -> S outside, S -> N inside (closed loops, never cross)",
      "Fleming Left = Motor (FBI: Force) | Right = Generator (Induced current)",
      "Motor: Electrical -> Mechanical | Dynamo: Mechanical -> Electrical (50 Hz AC)",
      "Electromagnet = Soft iron | Permanent = Steel | Fuse = Heating effect",
      "Domestic wires (220 V): Red = Live, Black = Neutral, Green = Earth"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "एक कील और बैटरी से अपना विद्युत चुंबक बनाएँ (शून्य-लागत डेमो)",
    "title_en": "Build Your Own Nail Electromagnet (Zero-Cost Demo)",
    "materials_hi": "एक बड़ी लोहे की कील, 1 मीटर विद्युतरोधी ताँबे का तार, 1.5 V सेल, कुछ पिन",
    "materials_en": "One iron nail, 1 m insulated copper wire, 1.5 V dry cell, paper clips/pins",
    "steps_hi": "कील पर 30 फेरे तार लपेटें और दोनों सिरे सेल से स्पर्श कराएँ — कील पिनों को चिपका लेगी! तार हटाते ही पिन गिर जाएँगे — यही अस्थायी विद्युत चुंबक है।",
    "steps_en": "Wind 30 turns of wire around the nail and touch the ends to the cell — the nail picks up pins! Disconnect and the pins drop — proving temporary electromagnetism."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "चुंबकीय क्षेत्र रेखाओं के 3 गुण तथा घरेलू परिपथ के तीनों तारों के रंग व कार्य लिखें।",
    "task_en": "Write 3 properties of magnetic field lines and the colours & functions of all 3 domestic wires."
  },
  {
    "level": "BOARD",
    "task_hi": "प्रत्यावर्ती धारा (AC) और दिष्ट धारा (DC) में 3 अंतर तथा फ्लेमिंग के वाम-हस्त नियम को लिखें।",
    "task_en": "Write 3 differences between AC and DC, and state Fleming left-hand rule."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "विद्युत मोटर का नामांकित चित्र बनाकर उसके सिद्धांत, विभक्त वलय की भूमिका और कार्यविधि का वर्णन करें।",
    "task_en": "Draw a labeled diagram of an electric motor and explain its principle, split-ring role, and working."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र सोचते हैं कि छड़ चुंबक के भीतर क्षेत्र रेखाएँ नहीं होतीं या N से S ही जाती हैं।",
    "misconception_en": "Students think field lines stop at the magnet poles or run N to S inside too.",
    "correction_hi": "बोर्ड पर पूरा बंद लूप दिखाएँ: बाहर N से S और चुंबक के भीतर S से N — तभी बंद वक्र बनता है।",
    "correction_en": "Trace the continuous closed loop on the board: N to S outside and S to N inside."
  },
  {
    "misconception_hi": "छात्र फ्यूज़ को न्यूट्रल तार या पार्श्वक्रम में जोड़ने की बात लिख देते हैं।",
    "misconception_en": "Students place the fuse in the neutral wire or in parallel.",
    "correction_hi": "स्पष्ट करें: यदि फ्यूज़ न्यूट्रल में होगा तो फ्यूज़ उड़ने पर भी उपकरण में 220 V लाइव करंट बना रहेगा — इसलिए फ्यूज़ हमेशा लाइव तार में श्रेणीक्रम में लगता है।",
    "correction_en": "Explain: if the fuse were on neutral, the appliance would remain live at 220 V even after melting — hence fuse goes in series on the live wire."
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
    '10000023-0013-4000-8000-000000000001', 'bseb-10-sci', 'bseb-10-sci-ch13', 'Fleming Rules Memory', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2024',
    'फ्लेमिंग के वाम-हस्त और दक्षिण-हस्त नियम का उपयोग किन यंत्रों में होता है?',
    'Which devices use Fleming left-hand rule vs Fleming right-hand rule?',
    NULL, NULL,
    NULL,
    NULL,
    NULL,
    NULL,
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "फ्लेमिंग का वाम-हस्त (Left) बनाम दक्षिण-हस्त (Right) नियम — क्या ज्ञात होता है और किस यंत्र में?",
  "front_en": "Fleming Left-Hand vs Right-Hand Rule — what does each find and in which device?",
  "back_hi": "वाम-हस्त (Left): चालक पर बल (F) की दिशा -> विद्युत मोटर। दक्षिण-हस्त (Right): प्रेरित धारा की दिशा -> विद्युत जनित्र (डायनेमो)।",
  "back_en": "Left-Hand: Direction of Force (F) -> Electric Motor. Right-Hand: Direction of Induced Current -> Electric Generator (Dynamo).",
  "mnemonic_hi": "ट्रिक: बायाँ = मोटर (बल), दायाँ = डायनेमो (प्रेरित धारा)",
  "mnemonic_en": "Hook: Left = Motor (FBI: Force), Right = Dynamo (Induced Current)"
}$json$::jsonb,
    true
  ),
  (
    '10000023-0013-4000-8000-000000000002', 'bseb-10-sci', 'bseb-10-sci-ch13', 'Domestic Wire Colours', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2023',
    'घरेलू विद्युत परिपथ के तीनों तारों के रंग और भारत की AC सप्लाई रेटिंग क्या है?',
    'What are the colours of the three domestic wires and India AC supply rating?',
    NULL, NULL,
    NULL,
    NULL,
    NULL,
    NULL,
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "घरेलू विद्युत परिपथ के तीनों तारों (Live, Neutral, Earth) के रंग और भारत की AC आवृत्ति/वोल्टता बताएँ।",
  "front_en": "State the colours of Live, Neutral, and Earth wires plus India AC voltage & frequency.",
  "back_hi": "लाल = विद्युन्मय (Live), काला = उदासीन (Neutral), हरा = भू-संपर्क (Earth)। घरेलू सप्लाई = 220 V तथा 50 Hz AC।",
  "back_en": "Red = Live, Black = Neutral, Green = Earth. Domestic supply = 220 V at 50 Hz AC.",
  "mnemonic_hi": "लाल (खतरा/लाइव), काला (उदासीन), हरा (धरती/अर्थिंग)",
  "mnemonic_en": "Red (Live danger), Black (Neutral), Green (Earth/ground)"
}$json$::jsonb,
    true
  ),
  (
    '10000023-0013-4000-8000-000000000003', 'bseb-10-sci', 'bseb-10-sci-ch13', 'Electromagnetism Devices', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2022',
    'स्तंभ A की युक्तियों को स्तंभ B के उनके सही सिद्धांत / कार्य से मिलाएँ:',
    'Match the electrical devices in Column A with their exact principle or role in Column B:',
    NULL, NULL,
    'ऊर्जा रूपांतरण और सुरक्षा कार्य को ध्यान से जोड़ें।',
    'Connect each device to its energy conversion or safety role.',
    'मोटर विद्युत को यांत्रिक में, डायनेमो यांत्रिक को विद्युत में, फ्यूज़ ऊष्मीय प्रभाव से सुरक्षा, और गैल्वेनोमीटर सूक्ष्म धारा संसूचित करता है।',
    'Motor converts electrical to mechanical, dynamo does the reverse, fuse protects via heating effect, and galvanometer detects tiny currents.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "प्रत्येक युक्ति को उसके सही कार्य से मिलाएँ",
  "instruction_en": "Match each device with its exact function",
  "pairs": [
    {
      "id": "p1",
      "left_hi": "विद्युत मोटर",
      "left_en": "Electric Motor",
      "right_hi": "विद्युत ऊर्जा को यांत्रिक ऊर्जा में बदलना",
      "right_en": "Converts electrical to mechanical energy"
    },
    {
      "id": "p2",
      "left_hi": "विद्युत जनित्र (डायनेमो)",
      "left_en": "Electric Generator (Dynamo)",
      "right_hi": "यांत्रिक ऊर्जा को विद्युत ऊर्जा में बदलना",
      "right_en": "Converts mechanical to electrical energy"
    },
    {
      "id": "p3",
      "left_hi": "विद्युत फ्यूज़",
      "left_en": "Electric Fuse",
      "right_hi": "ऊष्मीय प्रभाव द्वारा परिपथ की सुरक्षा",
      "right_en": "Circuit protection via heating effect"
    },
    {
      "id": "p4",
      "left_hi": "गैल्वेनोमीटर",
      "left_en": "Galvanometer",
      "right_hi": "परिपथ में सूक्ष्म प्रेरित धारा का संसूचन",
      "right_en": "Detects tiny induced electric currents"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000023-0013-4000-8000-000000000004', 'bseb-10-sci', 'bseb-10-sci-ch13', 'Bar Magnet Field Diagram', 'PRACTICE', 'DIAGRAM_LABEL', 'FOUNDATION', 'BSEB 2023',
    'छड़ चुंबक के चुंबकीय क्षेत्र आरेख में अंकित (1), (2) और (3) की पहचान करें:',
    'Identify parts (1), (2), and (3) in the bar magnet field diagram:',
    NULL, NULL,
    'तीर जिस ध्रुव से बाहर निकलते हैं वह उत्तरी ध्रुव (N) है और जिसमें प्रवेश करते हैं वह दक्षिणी ध्रुव (S) है।',
    'Arrows emerge from the North pole (N) and enter the South pole (S).',
    'चुंबकीय क्षेत्र रेखाएँ बाहर उत्तरी ध्रुव (1) से निकलकर दक्षिणी ध्रुव (2) में प्रवेश करती हैं; ये बंद वक्र (3) चुंबकीय क्षेत्र रेखाएँ कहलाती हैं।',
    'Field lines emerge from the North pole (1) and enter the South pole (2); the curved paths (3) are magnetic field lines.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    $json${
  "kind": "DIAGRAM_LABEL",
  "instruction_hi": "चित्र में 1, 2 और 3 के सही नाम चुनें",
  "instruction_en": "Select the correct label for points 1, 2, and 3",
  "diagram": {
    "type": "SVG_DIAGRAM",
    "title_hi": "छड़ चुंबक व चुंबकीय क्षेत्र पहचानें",
    "title_en": "Identify Bar Magnet Poles & Field Lines",
    "caption_hi": "तीर की दिशा से ध्रुवों और क्षेत्र रेखाओं को पहचानें।",
    "caption_en": "Use the arrow directions to identify the poles and field lines.",
    "viewBox": "0 0 560 220",
    "elements": [
      {
        "kind": "rect",
        "x": 170,
        "y": 90,
        "width": 110,
        "height": 40,
        "rx": 3,
        "fill": "#DC2626",
        "stroke": "#991B1B",
        "strokeWidth": 2
      },
      {
        "kind": "rect",
        "x": 280,
        "y": 90,
        "width": 110,
        "height": 40,
        "rx": 3,
        "fill": "#1E3A8A",
        "stroke": "#1E3A8A",
        "strokeWidth": 2
      },
      {
        "kind": "path",
        "d": "M 170 96 C 110 20, 450 20, 390 96",
        "fill": "none",
        "stroke": "#059669",
        "strokeWidth": 2.5
      },
      {
        "kind": "path",
        "d": "M 170 124 C 110 200, 450 200, 390 124",
        "fill": "none",
        "stroke": "#059669",
        "strokeWidth": 2.5
      },
      {
        "kind": "arrow",
        "x1": 260,
        "y1": 40,
        "x2": 300,
        "y2": 40,
        "stroke": "#D97706",
        "strokeWidth": 3
      },
      {
        "kind": "arrow",
        "x1": 260,
        "y1": 180,
        "x2": 300,
        "y2": 180,
        "stroke": "#D97706",
        "strokeWidth": 3
      },
      {
        "kind": "label",
        "x": 225,
        "y": 115,
        "text_hi": "(1)",
        "text_en": "(1)",
        "fill": "#FFFFFF",
        "fontSize": 15,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "label",
        "x": 335,
        "y": 115,
        "text_hi": "(2)",
        "text_en": "(2)",
        "fill": "#FFFFFF",
        "fontSize": 15,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "label",
        "x": 280,
        "y": 24,
        "text_hi": "(3)",
        "text_en": "(3)",
        "fill": "#059669",
        "fontSize": 15,
        "anchor": "middle",
        "bold": true
      }
    ]
  },
  "hotspots": [
    {
      "id": "h1",
      "x": 225,
      "y": 110,
      "label_code": "1",
      "answer_hi": "उत्तरी ध्रुव (North Pole)",
      "answer_en": "North Pole (N)",
      "options_hi": [
        "उत्तरी ध्रुव (North Pole)",
        "दक्षिणी ध्रुव (South Pole)",
        "चुंबकीय क्षेत्र रेखाएँ"
      ],
      "options_en": [
        "North Pole (N)",
        "South Pole (S)",
        "Magnetic Field Lines"
      ]
    },
    {
      "id": "h2",
      "x": 335,
      "y": 110,
      "label_code": "2",
      "answer_hi": "दक्षिणी ध्रुव (South Pole)",
      "answer_en": "South Pole (S)",
      "options_hi": [
        "उत्तरी ध्रुव (North Pole)",
        "दक्षिणी ध्रुव (South Pole)",
        "चुंबकीय क्षेत्र रेखाएँ"
      ],
      "options_en": [
        "North Pole (N)",
        "South Pole (S)",
        "Magnetic Field Lines"
      ]
    },
    {
      "id": "h3",
      "x": 280,
      "y": 40,
      "label_code": "3",
      "answer_hi": "चुंबकीय क्षेत्र रेखाएँ",
      "answer_en": "Magnetic Field Lines",
      "options_hi": [
        "उत्तरी ध्रुव (North Pole)",
        "दक्षिणी ध्रुव (South Pole)",
        "चुंबकीय क्षेत्र रेखाएँ"
      ],
      "options_en": [
        "North Pole (N)",
        "South Pole (S)",
        "Magnetic Field Lines"
      ]
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000023-0013-4000-8000-000000000005', 'bseb-10-sci', 'bseb-10-sci-ch13', 'Magnetic Lines Property', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB 2024',
    'चुंबकीय क्षेत्र रेखाओं के प्रमुख गुण का शुद्ध वाक्य बनाएँ:',
    'Arrange the tokens to form the key property of magnetic field lines:',
    NULL, NULL,
    'दो चुंबकीय क्षेत्र रेखाएँ आपस में कभी क्या नहीं करतीं?',
    'What do two magnetic field lines never do with each other?',
    'दो चुंबकीय क्षेत्र रेखाएँ कभी एक-दूसरे को प्रतिच्छेद नहीं करतीं क्योंकि एक बिंदु पर क्षेत्र की दो दिशाएँ असंभव हैं।',
    'Two magnetic field lines never intersect each other because a compass needle cannot point in two directions at once.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "सही क्रम में शब्द जोड़कर नियम पूरा करें:",
  "prompt_en": "Arrange tokens in order to complete the rule:",
  "grammar_formula": "Magnetic field lines -> Never intersect each other",
  "tokens": [
    "दो",
    "चुंबकीय",
    "क्षेत्र",
    "रेखाएँ",
    "कभी",
    "एक-दूसरे",
    "को",
    "प्रतिच्छेद",
    "नहीं",
    "करती",
    "हैं"
  ],
  "distractors": [
    "सदैव",
    "समांतर",
    "टूटती"
  ],
  "correct_sentence": "दो चुंबकीय क्षेत्र रेखाएँ कभी एक-दूसरे को प्रतिच्छेद नहीं करती हैं",
  "pronunciation_hi": "दो चुंबकीय क्षेत्र रेखाएँ कभी एक-दूसरे को प्रतिच्छेद नहीं करती हैं"
}$json$::jsonb,
    true
  ),
  (
    '10000023-0013-4000-8000-000000000006', 'bseb-10-sci', 'bseb-10-sci-ch13', 'Domestic Electrical Safety', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2025',
    'सुरक्षा परिदृश्य: भागलपुर के एक घर में भारी लोहे के आवरण वाली विद्युत इस्त्री (Electric Iron) का तार अंदर से छिल गया है। उपयोगकर्ता को बिजली के झटके से बचाने के लिए कौन-सा उपाय सबसे आवश्यक है?',
    'Safety Scenario: Inside a metallic-body electric iron in a Bhagalpur home, a wire insulation wears out. Which safety measure protects the user from electric shock?',
    NULL, NULL,
    'धातु के आवरण से लीक हुई धारा को सीधे भूमि में भेजने वाला हरा तार कौन-सा है?',
    'Which green wire safely drains leaked current from the metal body straight into the ground?',
    'हरे रंग के भू-संपर्क तार (Earth Wire) को धातु के आवरण से जोड़ने पर लीक हुई धारा कम प्रतिरोध पथ से सीधे भूमि में चली जाती है और उपयोगकर्ता को झटका नहीं लगता।',
    'Connecting the metallic casing to the green Earth Wire provides a low-resistance path directly to ground, preventing fatal electric shock.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "RIBBON_DETECTIVE",
  "scene_title_hi": "घरेलू विद्युत सुरक्षा — झटके से बचाव",
  "scene_title_en": "Home Electrical Safety — Shock Prevention",
  "prompt_hi": "विद्युत इस्त्री के सुरक्षित संचालन के लिए सही उपाय चुनें:",
  "prompt_en": "Choose the essential safety step for a metallic-body electric iron:",
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "फ्यूज़ को हटाकर मोटा ताँबे का तार बाँध देना",
      "label_en": "Replacing the fuse with thick copper wire"
    },
    {
      "id": "c2",
      "icon": "PenTool",
      "label_hi": "इस्त्री को 5 A की लाइन पर हीटर और फ्रिज के साथ एक ही सॉकेट में लगाना",
      "label_en": "Plugging iron, heater, and fridge into one 5 A socket"
    },
    {
      "id": "c3",
      "icon": "List",
      "label_hi": "केवल 2-पिन प्लग से बिना भू-संपर्क के चलाना",
      "label_en": "Running with a 2-pin plug without earthing"
    },
    {
      "id": "c4",
      "icon": "Search",
      "label_hi": "3-पिन प्लग द्वारा हरे भू-संपर्क (Earth) तार से धातु आवरण को जोड़ना",
      "label_en": "Connecting metal body to the green Earth wire via 3-pin plug"
    }
  ],
  "correct_choice_id": "c4"
}$json$::jsonb,
    true
  ),
  (
    '10000023-0013-4000-8000-000000000007', 'bseb-10-sci', 'bseb-10-sci-ch13', 'Dynamo Energy Conversion', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'विद्युत जनित्र (डायनेमो) यांत्रिक ऊर्जा को किस ऊर्जा में रूपांतरित करता है?',
    'An electric generator (dynamo) converts mechanical energy into:',
    $json$[{"key":"A","text_hi":"विद्युत ऊर्जा","text_en":"Electrical energy"},{"key":"B","text_hi":"रासायनिक ऊर्जा","text_en":"Chemical energy"},{"key":"C","text_hi":"प्रकाश ऊर्जा","text_en":"Light energy"},{"key":"D","text_hi":"ध्वनि ऊर्जा","text_en":"Sound energy"}]$json$::jsonb, 'A',
    'जनरेटर चलने पर हमें क्या प्राप्त होता है?',
    'What useful output do we get when a generator spins?',
    'विद्युत जनित्र (डायनेमो) विद्युत चुंबकीय प्रेरण के सिद्धांत पर यांत्रिक ऊर्जा को विद्युत ऊर्जा में परिवर्तित करता है।',
    'An electric generator (dynamo) converts mechanical energy into electrical energy via electromagnetic induction.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000023-0013-4000-8000-000000000008', 'bseb-10-sci', 'bseb-10-sci-ch13', 'India AC Frequency', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    'भारत में उत्पादित प्रत्यावर्ती विद्युत धारा (AC) की आवृत्ति होती है:',
    'The frequency of alternating current (AC) supplied in India is:',
    $json$[{"key":"A","text_hi":"60 Hz","text_en":"60 Hz"},{"key":"B","text_hi":"50 Hz","text_en":"50 Hz"},{"key":"C","text_hi":"100 Hz","text_en":"100 Hz"},{"key":"D","text_hi":"220 Hz","text_en":"220 Hz"}]$json$::jsonb, 'B',
    'घरेलू वोल्टेज $220\text{ V}$ और आवृत्ति पचास हर्ट्ज होती है।',
    'Domestic supply is $220\text{ V}$ at fifty cycles per second.',
    'भारत में घरेलू AC विद्युत आपूर्ति की मानक आवृत्ति $50\text{ Hz}$ होती है (प्रत्येक $1/100$ सेकंड में दिशा बदलती है)।',
    'Standard domestic AC frequency in India is $50\text{ Hz}$ (reversing direction every $1/100$ second).',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000023-0013-4000-8000-000000000009', 'bseb-10-sci', 'bseb-10-sci-ch13', 'Electromagnet Core', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2022',
    'विद्युत चुंबक बनाने के लिए प्रायः किस पदार्थ के क्रोड का उपयोग होता है?',
    'Which material core is commonly used to make an electromagnet?',
    $json$[{"key":"A","text_hi":"इस्पात (Steel)","text_en":"Steel"},{"key":"B","text_hi":"पीतल (Brass)","text_en":"Brass"},{"key":"C","text_hi":"नर्म लोहा (Soft Iron)","text_en":"Soft iron"},{"key":"D","text_hi":"ताँबा (Copper)","text_en":"Copper"}]$json$::jsonb, 'C',
    'वह पदार्थ जो धारा चालू करते ही तीव्र चुंबकित और बंद करते ही विचुंबकित हो जाता है।',
    'The material that magnetises strongly when current flows and loses magnetism immediately when switched off.',
    'नर्म लोहा (Soft iron) शीघ्र चुंबकित और विचुंबकित होता है, इसलिए विद्युत चुंबक बनाने में इसका उपयोग होता है।',
    'Soft iron magnetises strongly and demagnetises rapidly when current stops, making it ideal for electromagnets.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000023-0013-4000-8000-000000000010', 'bseb-10-sci', 'bseb-10-sci-ch13', 'Short-Circuit Current', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2025',
    'लघुपथन (Short-Circuit) के समय परिपथ में विद्युत धारा का मान:',
    'At the time of a short-circuit, the electric current in the circuit:',
    $json$[{"key":"A","text_hi":"बहुत कम हो जाता है","text_en":"Reduces substantially"},{"key":"B","text_hi":"परिवर्तित नहीं होता","text_en":"Does not change"},{"key":"C","text_hi":"शून्य हो जाता है","text_en":"Becomes zero"},{"key":"D","text_hi":"बहुत अधिक बढ़ जाता है","text_en":"Increases heavily"}]$json$::jsonb, 'D',
    'लाइव और न्यूट्रल तार सीधे सटने पर प्रतिरोध लगभग शून्य हो जाता है ($I = V/R$)!',
    'Direct live-neutral contact drops resistance nearly to zero ($I = V/R$)!',
    'लघुपथन में प्रतिरोध अत्यंत कम हो जाने के कारण परिपथ में विद्युत धारा का मान अचानक बहुत अधिक बढ़ जाता है।',
    'During a short-circuit, resistance drops abruptly to nearly zero, causing the current to increase heavily.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000023-0013-4000-8000-000000000011', 'bseb-10-sci', 'bseb-10-sci-ch13', 'Fuse Working Principle', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2021',
    'विद्युत फ्यूज़ विद्युत धारा के किस प्रभाव पर कार्य करता है?',
    'An electric fuse works on which effect of electric current?',
    $json$[{"key":"A","text_hi":"ऊष्मीय प्रभाव","text_en":"Heating effect"},{"key":"B","text_hi":"चुंबकीय प्रभाव","text_en":"Magnetic effect"},{"key":"C","text_hi":"रासायनिक प्रभाव","text_en":"Chemical effect"},{"key":"D","text_hi":"प्रकाशीय प्रभाव","text_en":"Lighting effect"}]$json$::jsonb, 'A',
    'अधिक धारा बहने पर फ्यूज़ का तार गर्म होकर पिघल जाता है ($H = I^2 Rt$)।',
    'Excess current heats up and melts the fuse wire ($H = I^2 Rt$).',
    'विद्युत फ्यूज़ जूल के ऊष्मीय प्रभाव पर कार्य करता है; सुरक्षित सीमा से अधिक धारा आने पर यह पिघलकर परिपथ तोड़ देता है।',
    'A fuse works on the heating effect of current — excessive current melts the low-melting wire to break the circuit.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000023-0013-4000-8000-000000000012', 'bseb-10-sci', 'bseb-10-sci-ch13', 'Domestic Wire Colour', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2023',
    'घरेलू विद्युत परिपथ में उदासीन तार (Neutral Wire) का रंग कैसा होता है?',
    'What is the colour of the neutral wire in a domestic electric circuit?',
    $json$[{"key":"A","text_hi":"लाल","text_en":"Red"},{"key":"B","text_hi":"काला","text_en":"Black"},{"key":"C","text_hi":"हरा","text_en":"Green"},{"key":"D","text_hi":"पीला","text_en":"Yellow"}]$json$::jsonb, 'B',
    'लाल विद्युन्मय (Live) और हरा भू-संपर्क (Earth) के लिए है; तीसरा मानक रंग कौन-सा है?',
    'Red is for Live and Green is for Earth; what is the third standard colour?',
    'मानक भारतीय रंग कोड में लाल = विद्युन्मय (Live), काला = उदासीन (Neutral), तथा हरा = भू-संपर्क (Earth) होता है।',
    'In standard coding: Red = Live, Black = Neutral, and Green = Earth wire.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000023-0013-4000-8000-000000000013', 'bseb-10-sci', 'bseb-10-sci-ch13', 'Field Inside Solenoid', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2024',
    'किसी विद्युत धारावाही सीधी लंबी परिनालिका के भीतर चुंबकीय क्षेत्र:',
    'The magnetic field inside a long straight solenoid carrying current:',
    $json$[{"key":"A","text_hi":"शून्य होता है","text_en":"Is zero"},{"key":"B","text_hi":"इसके सिरे की ओर जाने पर घटता है","text_en":"Decreases as we move toward its end"},{"key":"C","text_hi":"सभी बिंदुओं पर समान होता है","text_en":"Is the same at all points"},{"key":"D","text_hi":"इसके सिरे की ओर जाने पर बढ़ता है","text_en":"Increases as we move toward its end"}]$json$::jsonb, 'C',
    'परिनालिका के भीतर क्षेत्र रेखाएँ एक-दूसरे के समांतर और समान दूरी पर सीधी रेखाएँ होती हैं।',
    'Inside a solenoid, magnetic field lines are parallel, equally spaced straight lines.',
    'समांतर व समदूरस्थ क्षेत्र रेखाएँ दर्शाती हैं कि लंबी परिनालिका के भीतर सभी बिंदुओं पर चुंबकीय क्षेत्र एकसमान (Uniform) होता है।',
    'Parallel equally spaced field lines confirm that the magnetic field is uniform (same) at all points inside the solenoid.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000023-0013-4000-8000-000000000014', 'bseb-10-sci', 'bseb-10-sci-ch13', 'EM Induction Discoverer', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2020',
    'विद्युत चुंबकीय प्रेरण (Electromagnetic Induction) की खोज किस वैज्ञानिक ने की थी?',
    'Which scientist discovered the phenomenon of Electromagnetic Induction?',
    $json$[{"key":"A","text_hi":"मैक्सवेल ने","text_en":"Maxwell"},{"key":"B","text_hi":"फ्लेमिंग ने","text_en":"Fleming"},{"key":"C","text_hi":"ऐम्पियर ने","text_en":"Ampere"},{"key":"D","text_hi":"माइकल फैराडे ने","text_en":"Michael Faraday"}]$json$::jsonb, 'D',
    '1831 में उन्होंने गतिशील चुंबक से कुंडली में धारा उत्पन्न करके जनित्र की नींव रखी।',
    'In 1831, he induced current in a coil with a moving magnet, laying the foundation for generators.',
    'माइकल फैराडे ने 1831 में विद्युत चुंबकीय प्रेरण की खोज की थी।',
    'Michael Faraday discovered electromagnetic induction in 1831.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000023-0013-4000-8000-000000000015', 'bseb-10-sci', 'bseb-10-sci-ch13', 'Magnetic Field SI Unit', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2024',
    'चुंबकीय क्षेत्र की तीव्रता का SI मात्रक क्या होता है?',
    'What is the SI unit of magnetic field strength?',
    $json$[{"key":"A","text_hi":"टेस्ला (T)","text_en":"Tesla (T)"},{"key":"B","text_hi":"ऐम्पियर (A)","text_en":"Ampere (A)"},{"key":"C","text_hi":"वोल्ट (V)","text_en":"Volt (V)"},{"key":"D","text_hi":"ओम (Ω)","text_en":"Ohm (Ω)"}]$json$::jsonb, 'A',
    'प्रसिद्ध आविष्कारक निकोला टेस्ला के सम्मान में रखा गया मात्रक!',
    'Named in honour of the famous electrical inventor Nikola Tesla!',
    'चुंबकीय क्षेत्र (B) का SI मात्रक टेस्ला (T या Wb/m²) होता है।',
    'The SI unit of magnetic field is Tesla (T, or Wb/m^2).',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000023-0013-4000-8000-000000000016', 'bseb-10-sci', 'bseb-10-sci-ch13', 'Split Ring Function', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2023',
    'विद्युत मोटर में विभक्त वलय (Split Ring) किस रूप में कार्य करता है?',
    'In an electric motor, the split ring acts as a:',
    $json$[{"key":"A","text_hi":"विद्युत फ्यूज़","text_en":"Electric fuse"},{"key":"B","text_hi":"दिक्परिवर्तक (Commutator)","text_en":"Commutator"},{"key":"C","text_hi":"प्रतिरोधक","text_en":"Resistor"},{"key":"D","text_hi":"वोल्टमीटर","text_en":"Voltmeter"}]$json$::jsonb, 'B',
    'यह प्रत्येक आधे घूर्णन के बाद कुंडली में धारा की दिशा को उत्क्रमित करता है।',
    'It reverses the direction of current flow in the coil after every half rotation.',
    'विभक्त वलय दिक्परिवर्तक (Commutator) के रूप में कार्य कर मोटर की कुंडली को लगातार एक ही दिशा में घुमाता है।',
    'The split ring acts as a commutator to reverse current every half turn, keeping rotation unidirectional.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000023-0013-4000-8000-000000000017', 'bseb-10-sci', 'bseb-10-sci-ch13', 'AC vs DC Generator Difference', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2025',
    'AC जनित्र तथा DC जनित्र में एक मूलभूत संरचनात्मक अंतर यह है कि:',
    'An essential structural difference between an AC generator and a DC generator is that:',
    $json$[{"key":"A","text_hi":"AC जनित्र में विद्युत चुंबक जबकि DC में स्थायी चुंबक होता है","text_en":"AC has an electromagnet while DC has a permanent magnet"},{"key":"B","text_hi":"DC जनित्र उच्च वोल्टता उत्पन्न करता है","text_en":"DC generator generates higher voltage"},{"key":"C","text_hi":"AC जनित्र में सर्पी वलय (Slip rings) जबकि DC जनित्र में दिक्परिवर्तक (विभक्त वलय) होता है","text_en":"AC generator has slip rings while DC generator has a split-ring commutator"},{"key":"D","text_hi":"AC जनित्र में आर्मेचर नहीं होता","text_en":"AC generator has no armature"}]$json$::jsonb, 'C',
    'दोनों जनित्रों में केवल बाहरी परिपथ से जुड़े वलय (rings) का प्रकार अलग होता है।',
    'The key structural difference lies strictly in the type of rings connecting the rotating coil to the brushes.',
    'AC जनित्र में दो पूर्ण सर्पी वलय (Slip rings) होते हैं, जबकि DC जनित्र में विभक्त वलय दिक्परिवर्तक (Commutator) लगा होता है।',
    'An AC generator uses two full slip rings, whereas a DC generator uses a split-ring commutator.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000023-0013-4000-8000-000000000018', 'bseb-10-sci', 'bseb-10-sci-ch13', 'Maximum Magnetic Force Angle', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2022',
    'किसी चुंबकीय क्षेत्र में स्थित विद्युत धारावाही चालक पर आरोपित बल कब अधिकतम होता है?',
    'When is the magnetic force experienced by a current-carrying conductor placed in a magnetic field maximum?',
    $json$[{"key":"A","text_hi":"जब धारा चुंबकीय क्षेत्र के समांतर ($0^\\circ$) हो","text_en":"When current is parallel ($0^\\circ$) to the magnetic field"},{"key":"B","text_hi":"जब धारा क्षेत्र के विपरीत ($180^\\circ$) हो","text_en":"When current is opposite ($180^\\circ$) to the magnetic field"},{"key":"C","text_hi":"जब कोण $45^\\circ$ हो","text_en":"When the angle is $45^\\circ$"},{"key":"D","text_hi":"जब धारा चुंबकीय क्षेत्र के लंबवत ($90^\\circ$) हो","text_en":"When current is perpendicular ($90^\\circ$) to the magnetic field"}]$json$::jsonb, 'D',
    'चुंबकीय बल $F \propto \sin\theta$; $\sin\theta$ का अधिकतम मान 1 किस कोण पर होता है?',
    'Magnetic force $F \propto \sin\theta$; at what angle does $\sin\theta$ reach its maximum of 1?',
    'जब धारा की दिशा चुंबकीय क्षेत्र की दिशा के लंबवत ($90^\circ$) होती है, तो चालक पर लगने वाला चुंबकीय बल अधिकतम होता है।',
    'The force on a current-carrying conductor is maximum when the current is perpendicular ($90^\circ$) to the magnetic field.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000023-0013-4000-8000-000000000019', 'bseb-10-sci', 'bseb-10-sci-ch13', 'Why Magnetic Lines Never Intersect', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2024',
    'दो चुंबकीय क्षेत्र रेखाएँ एक-दूसरे को प्रतिच्छेद (काटती) क्यों नहीं करती हैं? स्पष्ट करें।',
    'Why do two magnetic field lines never intersect each other? Explain clearly.',
    NULL, NULL,
    'कटान बिंदु पर स्पर्श रेखा और दिक्सूची की सुई की दो दिशाओं का विरोधाभास लिखें।',
    'State the contradiction of a compass needle pointing in two directions at an intersection point.',
    NULL,
    NULL,
    '1. किसी चुंबकीय क्षेत्र रेखा के किसी बिंदु पर खींची गई स्पर्श रेखा उस बिंदु पर चुंबकीय क्षेत्र की **परिणामी दिशा** को दर्शाती है।
2. यदि दो चुंबकीय क्षेत्र रेखाएँ किसी बिंदु पर एक-दूसरे को काटेंगी, तो कटान बिंदु पर दिक्सूची (कंपास) की सुई एक ही समय में **दो भिन्न दिशाओं** की ओर संकेत करेगी, जो भौतिक रूप से **असंभव** है। अतः दो चुंबकीय क्षेत्र रेखाएँ कभी प्रतिच्छेद नहीं करतीं।',
    '1. The tangent drawn at any point on a magnetic field line indicates the unique **direction** of the magnetic field at that point.
2. If two magnetic field lines intersected, a compass needle placed at the intersection point would have to point toward **two different directions simultaneously**, which is physically **impossible**. Hence, magnetic field lines never intersect.',
    $json$[{"cue_hi":"स्पर्श रेखा = चुंबकीय क्षेत्र की एकमात्र दिशा","cue_en":"Tangent = unique direction of magnetic field"},{"cue_hi":"कटान पर सुई दो दिशाएँ दिखाएगी जो असंभव है","cue_en":"Compass needle pointing two ways at once is impossible"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"चुंबकीय क्षेत्र रेखा की स्पर्श रेखा द्वारा दिशा प्रदर्शन का उल्लेख","criterion_en":"States that tangent gives direction of magnetic field"},{"step_no":2,"marks":1,"criterion_hi":"प्रतिच्छेद बिंदु पर कंपास सुई की दो दिशाएँ असंभव होने का तर्क","criterion_en":"Explains impossibility of two directions at an intersection point"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000023-0013-4000-8000-000000000020', 'bseb-10-sci', 'bseb-10-sci-ch13', 'Electric Motor Principle & Working', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2024',
    'विद्युत मोटर क्या है? इसका सिद्धांत, प्रमुख संरचनात्मक भाग (विभक्त वलय की भूमिका सहित) तथा कार्यविधि का सविस्तार वर्णन करें। इसके दो उपयोग भी लिखें।',
    'What is an electric motor? Explain its principle, main structural components (including the role of the split ring), and step-by-step working. Also mention two everyday uses.',
    NULL, NULL,
    'परिभाषा व सिद्धांत + 4 प्रमुख भाग + दोनों अर्ध-घूर्णनों की कार्यविधि + 2 उपयोग लिखें।',
    'Include definition & principle + 4 main components + two half-rotation working steps + 2 uses.',
    NULL,
    NULL,
    '**चरण 1: परिभाषा व सिद्धांत**
विद्युत मोटर एक ऐसी घूर्णी युक्ति है जो **विद्युत ऊर्जा को यांत्रिक ऊर्जा** में रूपांतरित करती है। *सिद्धांत:* जब किसी धारावाही कुंडली को प्रबल चुंबकीय क्षेत्र में रखा जाता है, तो उसकी विपरीत भुजाओं पर **फ्लेमिंग के वाम-हस्त नियम** से बराबर व विपरीत बल युग्म लगता है जिससे कुंडली लगातार घूमने लगती है।

**चरण 2: मुख्य संरचनात्मक भाग (आरेख के बिंदु)**
1. **क्षेत्र चुंबक (N-S):** प्रबल स्थायी चुंबक या विद्युत चुंबक।
2. **आर्मेचर कुंडली (ABCD):** नर्म लोहे के क्रोड पर लिपटी आयताकार ताम्र कुंडली।
3. **विभक्त वलय ($P, Q$):** अर्धवृत्ताकार ताम्र वलय जो **दिक्परिवर्तक** का कार्य करते हैं।
4. **कार्बन ब्रुश ($X, Y$) व बैटरी:** स्थिर ब्रुश जो घूमते वलयों को बैटरी से धारा पहुँचाते हैं।

**चरण 3: कार्यविधि (दो अर्ध-घूर्णन)**
- प्रथम अर्ध-घूर्णन में धारा $A \to B \to C \to D$ बहती है। फ्लेमिंग के वाम-हस्त नियम से भुजा $AB$ पर **नीचे की ओर** तथा $CD$ पर **ऊपर की ओर** बल लगता है, जिससे कुंडली वामावर्त घूमती है।
- आधे घूर्णन के बाद विभक्त वलय $P$ व $Q$ आपस में ब्रुश बदल लेते हैं, जिससे कुंडली में धारा की दिशा उलटकर $D \to C \to B \to A$ हो जाती है। अब $CD$ पर नीचे व $AB$ पर ऊपर बल लगता है और कुंडली निरंतर एक ही दिशा में घूमती रहती है।

**चरण 4: उपयोग**
विद्युत पंखा, वाशिंग मशीन, मिक्सर-ग्राइंडर, पानी का मोटर पंप, रेफ्रिजरेटर आदि।',
    '**Step 1: Definition & Principle**
An electric motor is a rotating device that converts **electrical energy into mechanical energy**. *Principle:* When a current-carrying rectangular coil is placed in a magnetic field, equal and opposite forces act on its opposite arms (by **Fleming Left-Hand Rule**), producing continuous rotation.

**Step 2: Main Structural Parts (Labeled Sketch Points)**
1. **Field Magnet (N-S):** Strong permanent or electromagnet.
2. **Armature Coil (ABCD):** Insulated copper coil wound on a soft iron core.
3. **Split Rings ($P, Q$):** Two semicircular copper halves acting as a **commutator**.
4. **Carbon Brushes ($X, Y$) & Battery:** Stationary brushes supplying current from battery to the spinning rings.

**Step 3: Working (Two Half-Rotations)**
- In the first half-turn, current flows along $A \to B \to C \to D$. By Fleming Left-Hand Rule, arm $AB$ is pushed **downward** and arm $CD$ **upward**, rotating the coil anticlockwise.
- After half a rotation, split rings $P$ and $Q$ swap contact with brushes $X$ and $Y$, reversing current to $D \to C \to B \to A$. Now $CD$ moves downward and $AB$ upward, maintaining continuous rotation in the same direction.

**Step 4: Everyday Uses**
Ceiling fans, washing machines, mixer-grinders, agricultural water pumps, and refrigerators.',
    $json$[{"cue_hi":"विद्युत ऊर्जा -> यांत्रिक ऊर्जा (वाम-हस्त नियम)","cue_en":"Electrical -> Mechanical energy (Left-Hand Rule)"},{"cue_hi":"4 भाग: N-S चुंबक, आर्मेचर ABCD, विभक्त वलय, ब्रुश","cue_en":"4 parts: N-S magnet, coil ABCD, split rings, brushes"},{"cue_hi":"विभक्त वलय हर आधे चक्कर में धारा उलटता है","cue_en":"Split ring reverses current every half turn"},{"cue_hi":"उपयोग: पंखा, पंप, मिक्सर, वाशिंग मशीन","cue_en":"Uses: Fan, pump, mixer, washing machine"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"विद्युत मोटर की परिभाषा व फ्लेमिंग वाम-हस्त सिद्धांत का उल्लेख","criterion_en":"States definition and Fleming left-hand principle accurately"},{"step_no":2,"marks":1.5,"criterion_hi":"आर्मेचर, चुंबक, विभक्त वलय व ब्रुश सहित संरचनात्मक आरेख/वर्णन","criterion_en":"Explains/sketches all 4 structural components including commutator"},{"step_no":3,"marks":1.5,"criterion_hi":"दोनों अर्ध-घूर्णनों की सटीक कार्यविधि व विभक्त वलय की भूमिका","criterion_en":"Explains both half-rotations and exact role of split-ring commutator"},{"step_no":4,"marks":1,"criterion_hi":"दैनिक जीवन के दो सटीक उपयोग लिखना","criterion_en":"States two accurate everyday uses of an electric motor"}]$json$::jsonb,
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
-- CHAPTER 14: BSEB-10-SCI-CH14 — Sources of Energy
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-sci-ch14',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: ऊर्जा के स्रोत (Sources of Energy)",
  "title_en": "30-Second Mindmap: Sources of Energy",
  "read_time_seconds": 30,
  "central_node": {
    "id": "sci14-root",
    "label_hi": "ऊर्जा के स्रोत (Sources of Energy)",
    "label_en": "Sources of Energy",
    "subtitle_hi": "नवीकरणीय बनाम अनवीकरणीय · स्वच्छ भविष्य · BSEB 4 अंक",
    "subtitle_en": "Renewable vs Non-Renewable · Clean Future · BSEB 4 Marks"
  },
  "branches": [
    {
      "id": "sci14-b1",
      "label_hi": "1. पारंपरिक स्रोत (जीवाश्म व जलविद्युत)",
      "label_en": "1. Conventional Sources",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "sci14-b1a",
          "label_hi": "जीवाश्म ईंधन (कोयला, पेट्रोलियम, प्राकृतिक गैस) — अनवीकरणीय व अम्ल वर्षा कारण",
          "label_en": "Fossil fuels (coal, petroleum, natural gas) — non-renewable & acid rain"
        },
        {
          "id": "sci14-b1b",
          "label_hi": "तापीय संयंत्र (कोयले से भाप) व जलविद्युत (बाँध की स्थितिज ऊर्जा -> विद्युत)",
          "label_en": "Thermal plants (coal steam) & Hydropower (dam PE -> electricity)"
        }
      ]
    },
    {
      "id": "sci14-b2",
      "label_hi": "2. बायोगैस (गोबर गैस) व पवन ऊर्जा",
      "label_en": "2. Biogas & Wind Energy",
      "color": "#059669",
      "children": [
        {
          "id": "sci14-b2a",
          "label_hi": "बायोगैस: अवायवीय अपघटन, ~75% मीथेन (CH4), धुआँरहित + उत्तम खाद",
          "label_en": "Biogas: anaerobic digestion, ~75% Methane (CH4), smokeless + rich manure"
        },
        {
          "id": "sci14-b2b",
          "label_hi": "पवन चक्की न्यूनतम वेग >= 15 km/h; डेनमार्क = पवनों का देश",
          "label_en": "Wind turbine min speed >= 15 km/h; Denmark = Country of Winds"
        }
      ]
    },
    {
      "id": "sci14-b3",
      "label_hi": "3. सौर ऊर्जा व महासागरीय/भूतापीय",
      "label_en": "3. Solar, Ocean & Geothermal Energy",
      "color": "#D97706",
      "children": [
        {
          "id": "sci14-b3a",
          "label_hi": "सौर कुकर (अवतल/समतल दर्पण + काँच ढक्कन); सौर सेल (सिलिकॉन अर्धचालक)",
          "label_en": "Solar cooker (mirror + glass sheet); Solar cell (Silicon semiconductor)"
        },
        {
          "id": "sci14-b3b",
          "label_hi": "OTEC के लिए सतह व 2 km गहराई में 20°C तापांतर आवश्यक; भूतापीय (तप्त स्थल)",
          "label_en": "OTEC requires 20 C temp diff across 2 km depth; Geothermal (hot spots)"
        }
      ]
    },
    {
      "id": "sci14-b4",
      "label_hi": "4. नाभिकीय ऊर्जा (विखंडन व संलयन)",
      "label_en": "4. Nuclear Energy (Fission & Fusion)",
      "color": "#7C3AED",
      "formula_latex": "E = \\Delta m c^2",
      "children": [
        {
          "id": "sci14-b4a",
          "label_hi": "नाभिकीय विखंडन: भारी नाभिक (U-235) का टूटना -> परमाणु बिजलीघर",
          "label_en": "Nuclear fission: heavy nucleus (U-235) splits -> nuclear reactors"
        },
        {
          "id": "sci14-b4b",
          "label_hi": "नाभिकीय संलयन: हाइड्रोजन से हीलियम -> सूर्य व तारों की ऊर्जा का स्रोत",
          "label_en": "Nuclear fusion: Hydrogen to Helium -> source of Sun & star energy"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "sci14-sec1",
    "order": 1,
    "heading_hi": "1. उत्तम ऊर्जा स्रोत के गुण तथा पारंपरिक स्रोत (जीवाश्म, तापीय व जलविद्युत)",
    "heading_en": "1. Qualities of a Good Fuel & Conventional Energy Sources",
    "analogy_hi": "बिहार में बरौनी और बाढ़ के थर्मल पावर प्लांट कोयला जलाकर पानी से भाप बनाते हैं और टरबाइन घुमाकर गाँव-गाँव बिजली भेजते हैं। पर कोयला करोड़ों साल में बनता है और सीमित है — इसलिए आज बिहार के स्कूलों और खेतों में सौर पैनल व बायोगैस जैसे स्वच्छ नवीकरणीय स्रोतों को बढ़ावा मिल रहा है!",
    "analogy_en": "Bihar thermal stations like Barauni and NTPC Barh burn coal to make steam that spins turbines for electricity. Yet coal took millions of years to form and is finite — which is why solar panels and biogas plants are rapidly growing across Bihar villages!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "नवीकरणीय (अक्षय) बनाम अनवीकरणीय (समाप्य) ऊर्जा स्रोत",
      "title_en": "Renewable vs Non-Renewable Sources of Energy",
      "headers_hi": [
        "तुलना का आधार",
        "नवीकरणीय ऊर्जा स्रोत (Renewable)",
        "अनवीकरणीय ऊर्जा स्रोत (Non-Renewable)"
      ],
      "headers_en": [
        "Basis",
        "Renewable Sources",
        "Non-Renewable Sources"
      ],
      "rows": [
        {
          "cells_hi": [
            "पुनः पूर्ति क्षमता",
            "प्रकृति में निरंतर पुनः उत्पन्न होते रहते हैं (असीमित)",
            "सीमित भंडार; एक बार समाप्त होने पर करोड़ों वर्ष लगते हैं"
          ],
          "cells_en": [
            "Replenishment",
            "Continuously replenished in nature (inexhaustible)",
            "Finite reserves; take millions of years to form"
          ]
        },
        {
          "cells_hi": [
            "पर्यावरणीय प्रदूषण",
            "लगभग शून्य धुआँ व स्वच्छ ऊर्जा",
            "CO2, SO2, NO2 उत्सर्जन -> अम्ल वर्षा व ग्रीनहाउस प्रभाव"
          ],
          "cells_en": [
            "Pollution Impact",
            "Clean, nearly smokeless and eco-friendly",
            "Emit CO2, SO2, NO2 -> acid rain & greenhouse effect"
          ]
        },
        {
          "cells_hi": [
            "प्रमुख उदाहरण",
            "सौर ऊर्जा, पवन ऊर्जा, जलविद्युत, बायोगैस, भूतापीय",
            "कोयला, पेट्रोलियम, प्राकृतिक गैस, यूरेनियम"
          ],
          "cells_en": [
            "Key Examples",
            "Solar, wind, hydro, biogas, geothermal energy",
            "Coal, petroleum, natural gas, uranium"
          ]
        }
      ]
    },
    "concept_md_hi": "### उत्तम ऊर्जा स्रोत (या आदर्श ईंधन) के 4 लक्षण (BSEB 2M PYQ)\n1. प्रति एकांक द्रव्यमान या आयतन में **अधिक कार्य (उच्च ऊष्मीय मान / High Calorific Value)** दे।\n2. **सरलता से सुलभ** और **सस्ता** हो।\n3. **भंडारण व परिवहन** में आसान और सुरक्षित हो।\n4. जलने पर **धुआँ या विषैली गैसें** न छोड़े।\n\n### जीवाश्म ईंधन, तापीय व जलविद्युत संयंत्र\n- **जीवाश्म ईंधन (Fossil Fuels):** कोयला, पेट्रोलियम व प्राकृतिक गैस करोड़ों वर्ष पूर्व दबे जीव-वनस्पतियों से बने **अनवीकरणीय स्रोत** हैं। इनके दहन से कार्बन, नाइट्रोजन व सल्फर के अम्लीय ऑक्साइड निकलते हैं जो **अम्ल वर्षा (Acid Rain)** तथा **ग्लोबल वार्मिंग** करते हैं।\n- **तापीय विद्युत संयंत्र:** कोयले या तेल के दहन से जल उबालकर भाप द्वारा टरबाइन घुमाया जाता है; ये प्रायः कोयला/तेल क्षेत्रों के निकट लगाए जाते हैं क्योंकि कोयले की तुलना में विद्युत का संचरण सस्ता पड़ता है।\n- **जलविद्युत संयंत्र:** ऊँचे बाँध में एकत्रित जल की **स्थितिज ऊर्जा** गिरते समय **गतिज ऊर्जा** में बदलकर टरबाइन घुमाती है और विद्युत उत्पन्न करती है। भारत में ऊर्जा माँग का लगभग 25% जलविद्युत से आता है। (हानि: बड़े बाँधों से विस्थापन, कृषि भूमि डूबना व डूबी वनस्पति से मीथेन ग्रीनहाउस गैस उत्सर्जन।)",
    "concept_md_en": "### 4 Qualities of a Good Source of Energy (BSEB 2M PYQ)\n1. Delivers a **large amount of work per unit mass/volume** (high calorific value).\n2. **Easily accessible** and **economical**.\n3. **Easy and safe to store and transport**.\n4. Burns cleanly without excessive smoke or toxic residue.\n\n### Fossil Fuels, Thermal & Hydropower Plants\n- **Fossil Fuels:** Coal, petroleum, and natural gas are **non-renewable**. Burning them releases acidic oxides of C, N, and S causing **acid rain** and **global warming**.\n- **Thermal Power Plants:** Burn fossil fuels to boil water into high-pressure steam that spins generator turbines; built near coal fields because transmitting electricity is cheaper than hauling coal.\n- **Hydro Power Plants:** Convert **potential energy** of water stored in high dams into **kinetic energy** to spin turbines (~25% of India demand). Drawbacks: displacement of people, submerged fertile land, and methane gas from rotting submerged vegetation.",
    "exam_tip_hi": "BSEB का बार-बार आने वाला प्रश्न: \"जलविद्युत संयंत्र किस ऊर्जा को विद्युत ऊर्जा में बदलता है?\" → **स्थितिज ऊर्जा (बाँध में संचित जल) को विद्युत ऊर्जा में**!",
    "exam_tip_en": "Frequent BSEB MCQ: A hydropower plant converts the **potential energy** of stored dam water into electrical energy!",
    "glossary_terms": [
      {
        "term_hi": "जीवाश्म ईंधन",
        "term_en": "Fossil Fuels",
        "pronunciation_hi": "फॉसिल फ्यूल्स",
        "definition_hi": "करोड़ों वर्ष पूर्व पृथ्वी में दबे जीवों व पौधों के अवशेषों से बने अनवीकरणीय ईंधन (कोयला, पेट्रोलियम)।",
        "definition_en": "Non-renewable fuels (coal, petroleum, natural gas) formed from ancient buried plants and animals."
      },
      {
        "term_hi": "ऊष्मीय मान",
        "term_en": "Calorific Value",
        "pronunciation_hi": "कैलोरिफिक वैल्यू",
        "definition_hi": "1 किलोग्राम ईंधन के पूर्ण दहन से प्राप्त ऊष्मा ऊर्जा की मात्रा (kJ/kg में)।",
        "definition_en": "Amount of heat energy liberated by complete combustion of 1 kg of a fuel (in kJ/kg)."
      }
    ],
    "quick_check": {
      "q_hi": "अम्ल वर्षा (Acid Rain) किन गैसों के कारण होती है?",
      "q_en": "Which gases released by burning fossil fuels cause Acid Rain?",
      "answer_hi": "सल्फर डाइऑक्साइड ($\\text{SO}_2$) और नाइट्रोजन के ऑक्साइड ($\\text{NO}_2$) वर्षा के जल से मिलकर अम्ल वर्षा बनाते हैं।",
      "answer_en": "Acidic oxides of sulphur ($\\text{SO}_2$) and nitrogen ($\\text{NO}_2$) dissolve in rainwater to form Acid Rain."
    }
  },
  {
    "id": "sci14-sec2",
    "order": 2,
    "heading_hi": "2. जैव-मात्रा (बायोगैस / गोबर गैस संयंत्र) और पवन ऊर्जा",
    "heading_en": "2. Biomass (Biogas / Gobar Gas Plant) & Wind Energy",
    "analogy_hi": "गाँव में गाय-भैंस के गोबर के उपले जलाने से आँखों में धुआँ लगता है और कम आँच मिलती है। पर उसी गोबर को पानी के साथ **बायोगैस संयंत्र** के बंद गुंबद में डाल दें तो अवायवीय बैक्टीरिया उसे **75% मीथेन** वाली धुआँरहित स्वच्छ गैस में बदल देते हैं — और बची हुई कर्दम (Slurry) खेतों के लिए नाइट्रोजन-फास्फोरस युक्त सोने जैसी खाद बनती है!",
    "analogy_en": "Burning dried cow-dung cakes in a village kitchen produces thick smoke and low heat. Putting that exact same dung and water into a sealed **Biogas Digester** lets anaerobic microbes produce clean, smokeless fuel with **75% Methane** — while the leftover slurry becomes nitrogen- and phosphorus-rich organic fertiliser!",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "स्थिर गुंबद प्रकार का बायोगैस (गोबर गैस) संयंत्र",
      "title_en": "Fixed-Dome Type Biogas (Gobar Gas) Plant",
      "caption_hi": "कर्दम टंकी से गोबर-पानी का घोल पाचित्र (Digester) में जाता है जहाँ ऑक्सीजन के बिना मीथेन गैस गुंबद में जमा होती है।",
      "caption_en": "Cow-dung slurry enters the airtight Digester where anaerobic bacteria produce Methane gas collected in the dome.",
      "viewBox": "0 0 640 270",
      "elements": [
        {
          "kind": "line",
          "x1": 20,
          "y1": 120,
          "x2": 620,
          "y2": 120,
          "stroke": "#92400E",
          "strokeWidth": 2,
          "dashed": true
        },
        {
          "kind": "rect",
          "x": 55,
          "y": 80,
          "width": 95,
          "height": 60,
          "rx": 4,
          "fill": "#FEF3C7",
          "stroke": "#B45309",
          "strokeWidth": 2.5
        },
        {
          "kind": "path",
          "d": "M 210 155 A 110 75 0 0 1 430 155 L 430 245 L 210 245 Z",
          "fill": "#ECFDF5",
          "stroke": "#059669",
          "strokeWidth": 3
        },
        {
          "kind": "rect",
          "x": 213,
          "y": 162,
          "width": 214,
          "height": 80,
          "fill": "#D1FAE5",
          "stroke": "#059669",
          "strokeWidth": 1.5
        },
        {
          "kind": "line",
          "x1": 150,
          "y1": 125,
          "x2": 212,
          "y2": 185,
          "stroke": "#B45309",
          "strokeWidth": 8
        },
        {
          "kind": "line",
          "x1": 428,
          "y1": 185,
          "x2": 492,
          "y2": 135,
          "stroke": "#059669",
          "strokeWidth": 8
        },
        {
          "kind": "rect",
          "x": 490,
          "y": 85,
          "width": 95,
          "height": 75,
          "rx": 4,
          "fill": "#DBEAFE",
          "stroke": "#1E3A8A",
          "strokeWidth": 2.5
        },
        {
          "kind": "line",
          "x1": 320,
          "y1": 80,
          "x2": 320,
          "y2": 32,
          "stroke": "#DC2626",
          "strokeWidth": 4
        },
        {
          "kind": "arrow",
          "x1": 320,
          "y1": 32,
          "x2": 410,
          "y2": 32,
          "stroke": "#DC2626",
          "strokeWidth": 3
        },
        {
          "kind": "label",
          "x": 102,
          "y": 68,
          "text_hi": "मिश्रण टंकी (गोबर+जल)",
          "text_en": "Mixing Tank (Slurry)",
          "fill": "#92400E",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 320,
          "y": 136,
          "text_hi": "गैस टंकी (75% CH4)",
          "text_en": "Gas Dome (75% CH4)",
          "fill": "#DC2626",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 320,
          "y": 208,
          "text_hi": "पाचित्र (Digester - अवायवीय)",
          "text_en": "Digester (Anaerobic)",
          "fill": "#065F46",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 538,
          "y": 74,
          "text_hi": "निर्गम टंकी (उत्तम खाद)",
          "text_en": "Outlet Tank (Manure)",
          "fill": "#1E3A8A",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 430,
          "y": 36,
          "text_hi": "गैस निकास वॉल्व",
          "text_en": "Gas Outlet Valve",
          "fill": "#DC2626",
          "fontSize": 12,
          "anchor": "start",
          "bold": true
        }
      ]
    },
    "concept_md_hi": "### बायोगैस (गोबर गैस) — उत्तम ईंधन क्यों?\n1. इसमें लगभग **75% मीथेन ($\\text{CH}_4$)** गैस होती है (साथ में $\\text{CO}_2, \\text{H}_2, \\text{H}_2\\text{S}$)।\n2. यह **बिना धुएँ** के जलती है और लकड़ी या कोयले की तरह **कोई राख (अवशेष)** नहीं छोड़ती।\n3. इसकी तापन क्षमता (ऊष्मीय मान) उच्च होती है।\n4. पाचित्र में **अवायवीय सूक्ष्मजीव** ऑक्सीजन की अनुपस्थिति में गोबर, फसलों के अवशेष व मल-जल को अपघटित करते हैं; शेष कर्दम **नाइट्रोजन व फॉस्फोरस** से भरपूर उत्तम जैविक खाद होती है।\n- **चारकोल (काठकोयला):** सीमित ऑक्सीजन में लकड़ी जलाने पर बनता है; बिना ज्वाला व कम धुएँ के अधिक ऊष्मा देता है।\n\n### पवन ऊर्जा (Wind Energy)\n- सूर्य के विकिरण से भूखंड व जलाशयों के असमान तप्त होने से पवनें चलती हैं।\n- पवन टरबाइन की घूर्णन गति बनाए रखने के लिए **पवन की न्यूनतम चाल $15\\text{ km/h}$ से अधिक** होनी चाहिए।\n- **डेनमार्क** को **\"पवनों का देश (Country of Winds)\"** कहते हैं (25% से अधिक बिजली पवन चक्कियों से)। भारत में तमिलनाडु (कन्याकुमारी के पास) में विशाल पवन ऊर्जा फार्म स्थित है।",
    "concept_md_en": "### Why Biogas (Gobar Gas) Is an Excellent Fuel\n1. Contains up to **75% Methane ($\\text{CH}_4$)** along with $\\text{CO}_2$, $\\text{H}_2$, and traces of $\\text{H}_2\\text{S}$.\n2. Burns **without smoke** and leaves **no ash residue** unlike wood or dung cakes.\n3. Has a high heating capacity (calorific value).\n4. **Anaerobic microorganisms** decompose slurry in the airtight digester without oxygen; leftover slurry is an excellent manure rich in **nitrogen and phosphorus**.\n- **Charcoal:** Formed by heating wood in limited oxygen; burns without flame, almost smokelessly, with greater heat.\n\n### Wind Energy\n- Unequal heating of land and water by solar radiation generates winds.\n- Wind speed must exceed **$15\\text{ km/h}$** to keep wind turbine blades turning.\n- **Denmark** is called the **\"Country of Winds\"** (>25% electricity from wind). India largest wind farm cluster is near Kanyakumari, Tamil Nadu.",
    "exam_tip_hi": "BSEB के 3 गारंटीड MCQ: (1) बायोगैस का मुख्य घटक = **मीथेन ($\\text{CH}_4$, 75%)**, (2) \"पवनों का देश\" = **डेनमार्क**, (3) पवन चक्की हेतु न्यूनतम पवन चाल = **$15\\text{ km/h}$**!",
    "exam_tip_en": "3 Guaranteed BSEB MCQs: Main component of biogas = **Methane ($\\text{CH}_4$, 75%)**, Country of Winds = **Denmark**, Min wind speed = **$15\\text{ km/h}$**!",
    "glossary_terms": [
      {
        "term_hi": "जैव-मात्रा (बायोमास)",
        "term_en": "Biomass",
        "pronunciation_hi": "बायोमास",
        "definition_hi": "पादप व जंतु उत्पादों (लकड़ी, गोबर, कृषि अवशेष) से प्राप्त नवीकरणीय ईंधन स्रोत।",
        "definition_en": "Renewable fuel derived from plant and animal products such as wood, dung, and crop residue."
      },
      {
        "term_hi": "अवायवीय अपघटन",
        "term_en": "Anaerobic Decomposition",
        "pronunciation_hi": "एनएरोबिक डीकम्पोज़िशन",
        "definition_hi": "ऑक्सीजन की अनुपस्थिति में सूक्ष्मजीवों द्वारा कार्बनिक पदार्थों को तोड़कर बायोगैस बनाना।",
        "definition_en": "Breakdown of organic waste by microbes in the absence of oxygen to yield biogas."
      }
    ],
    "quick_check": {
      "q_hi": "बायोगैस संयंत्र के पाचित्र से बची हुई कर्दम (Slurry) किन दो प्रमुख पोषक तत्वों से भरपूर होती है?",
      "q_en": "Which two key nutrients are abundant in the leftover slurry from a biogas plant?",
      "answer_hi": "**नाइट्रोजन (N)** तथा **फॉस्फोरस (P)** — इसलिए यह खेतों के लिए अत्यंत उपयोगी जैविक खाद है।",
      "answer_en": "**Nitrogen (N)** and **Phosphorus (P)** — making it a superior organic manure."
    }
  },
  {
    "id": "sci14-sec3",
    "order": 3,
    "heading_hi": "3. सौर ऊर्जा — सौर कुकर (बॉक्स प्रकार) और सिलिकॉन सौर सेल",
    "heading_en": "3. Solar Energy — Box-Type Solar Cooker & Silicon Solar Cells",
    "analogy_hi": "गर्मियों की दोपहर में बंद शीशे वाली कार के अंदर बैठिए — बाहर से कहीं अधिक गर्मी महसूस होती है क्योंकि काँच की शीट धूप को अंदर आने देती है पर अवरक्त ऊष्मा को बाहर जाने नहीं देती (**ग्रीनहाउस प्रभाव**)! बिल्कुल इसी सिद्धांत पर **बॉक्स सौर कुकर** बिना गैस-लकड़ी के दाल-चावल पका देता है!",
    "analogy_en": "Step into a parked car with closed windows on a sunny afternoon — it is much hotter inside because glass traps infrared heat (**Greenhouse Effect**)! A **Box-Type Solar Cooker** uses this exact principle to cook dal and rice with zero LPG or firewood!",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "सौर कुकर और सौर सेल (सोलर पैनल) की कार्य-प्रणाली",
      "title_en": "How a Solar Cooker and a Silicon Solar Panel Work",
      "direction": "LR",
      "steps": [
        {
          "id": "s1",
          "label_hi": "सूर्य का प्रकाश (1.4 kW/m²)",
          "label_en": "Sunlight (1.4 kW/m^2)",
          "detail_hi": "पृथ्वी के ऊपरी वायुमंडल पर सौर स्थिरांक",
          "detail_en": "Solar constant at outer atmosphere",
          "accent": "amber"
        },
        {
          "id": "s2",
          "label_hi": "बॉक्स सौर कुकर (100°–140°C)",
          "label_en": "Box Solar Cooker (100-140 C)",
          "detail_hi": "काला आंतरिक पृष्ठ (अवशोषक) + समतल/अवतल दर्पण + काँच ढक्कन",
          "detail_en": "Blackened interior + reflector mirror + glass cover (greenhouse)",
          "accent": "indigo"
        },
        {
          "id": "s3",
          "label_hi": "सिलिकॉन सौर सेल (0.5–1 V)",
          "label_en": "Silicon Solar Cell (0.5-1 V)",
          "detail_hi": "अर्धचालक सिलिकॉन सौर ऊर्जा को सीधे DC विद्युत में बदलता है",
          "detail_en": "Semiconductor silicon converts sunlight directly to DC electricity",
          "accent": "emerald"
        },
        {
          "id": "s4",
          "label_hi": "सौर पैनल (चाँदी संयोजन)",
          "label_en": "Solar Panel (Silver Wiring)",
          "detail_hi": "उपग्रह, ट्रैफिक सिग्नल, ग्रामीण सौर पंप व स्ट्रीट लाइट",
          "detail_en": "Satellites, traffic lights, rural irrigation pumps & street lamps",
          "accent": "slate"
        }
      ],
      "edges": [
        {
          "from": "s1",
          "to": "s2",
          "label_hi": "ऊष्मा",
          "label_en": "Thermal"
        },
        {
          "from": "s1",
          "to": "s3",
          "label_hi": "प्रकाश-विद्युत",
          "label_en": "Photovoltaic"
        },
        {
          "from": "s3",
          "to": "s4",
          "label_hi": "संयोजन",
          "label_en": "Array"
        }
      ]
    },
    "concept_md_hi": "### सौर कुकर (Solar Cooker) के 3 मुख्य हिस्से व कार्य\n1. **काला आंतरिक पृष्ठ:** काला रंग अन्य रंगों की तुलना में सर्वाधिक ऊष्मा अवशोषित करता है।\n2. **काँच की शीट (ढक्कन):** यह **पौधाघर प्रभाव (Greenhouse Effect)** उत्पन्न कर अवरक्त ऊष्मा को बॉक्स के भीतर रोकती है (ताप $100^\\circ\\text{C}$ से $140^\\circ\\text{C}$ तक पहुँचता है)।\n3. **परावर्तक दर्पण:** समतल या अवतल दर्पण अधिक सूर्य किरणों को बॉक्स में केंद्रित करता है।\n- *सीमाएँ:* रात में या बादल वाले दिन काम नहीं करता तथा रोटी सेंकने या तलने के लिए उपयुक्त नहीं।\n\n### सौर सेल (Solar Cell) व सौर पैनल\n- सौर सेल **सौर ऊर्जा को सीधे विद्युत ऊर्जा** में रूपांतरित करता है।\n- यह **सिलिकॉन (Silicon)** जैसे विशेष अर्धचालक से बनता है। एक सामान्य सौर सेल लगभग $0.5\\text{ V} - 1\\text{ V}$ विभवांतर और $0.7\\text{ W}$ विद्युत शक्ति उत्पन्न करता है।\n- अनेक सौर सेलों को **चाँदी (Silver)** के तारों से जोड़कर **सौर पैनल** बनाया जाता है (इसीलिए यह अभी महँगा पड़ता है)।\n- *प्रमुख उपयोग:* कृत्रिम उपग्रह (Satellites), मार्स ऑर्बिटर, दूरस्थ ग्रामीण प्रकाश व्यवस्था, कैलकुलेटर व ट्रैफिक सिग्नल।",
    "concept_md_en": "### 3 Key Components of a Box-Type Solar Cooker\n1. **Blackened Inner Surface:** Black absorbs maximum heat radiation compared to white or shiny surfaces.\n2. **Glass Sheet Cover:** Traps infrared heat inside via the **Greenhouse Effect** (raising temperature to $100^\\circ\\text{C}$–$140^\\circ\\text{C}$).\n3. **Reflector Mirror:** Plane or concave mirror reflects extra sunlight into the box.\n- *Limitations:* Cannot work at night or on cloudy days, nor for frying/baking chapatis.\n\n### Solar Cell & Solar Panel\n- Directly converts **solar energy into electrical energy**.\n- Made of special-grade semiconductor **Silicon (Si)**. A typical solar cell produces $0.5\\text{ V} - 1\\text{ V}$ and about $0.7\\text{ W}$ of electric power.\n- Multiple cells are interconnected with **Silver** (keeping panels costly) to build a **Solar Panel**.\n- *Key Uses:* Artificial satellites, space probes, remote village lighting, calculators, and traffic signals.",
    "exam_tip_hi": "BSEB बार-बार पूछता है: (1) सौर सेल बनाने में किस तत्व का उपयोग होता है? → **सिलिकॉन (Silicon)**! (2) सौर कुकर में किस दर्पण का सर्वाधिक उपयोग होता है? → **अवतल दर्पण (या समतल दर्पण परावर्तक)**। (3) सौर स्थिरांक का मान = **$1.4\\text{ kW/m}^2$**।",
    "exam_tip_en": "Repeated BSEB MCQs: Element used in solar cells -> **Silicon**; Solar constant -> **$1.4\\text{ kW/m}^2$**; Metal joining cells in panels -> **Silver**.",
    "glossary_terms": [
      {
        "term_hi": "सौर स्थिरांक",
        "term_en": "Solar Constant",
        "pronunciation_hi": "सोलर कॉन्स्टैंट",
        "definition_hi": "पृथ्वी के वायुमंडल की बाहरी परिरेखा पर प्रति वर्ग मीटर प्रति सेकंड प्राप्त सौर ऊर्जा ($1.4\\text{ kJ/s}\\cdot\\text{m}^2$ या $1.4\\text{ kW/m}^2$)।",
        "definition_en": "Solar energy received per square metre per second at Earth outer atmosphere ($1.4\\text{ kW/m}^2$)."
      },
      {
        "term_hi": "सौर सेल",
        "term_en": "Solar Cell",
        "pronunciation_hi": "सोलर सेल",
        "definition_hi": "सिलिकॉन अर्धचालक से बनी युक्ति जो सौर ऊर्जा को सीधे विद्युत ऊर्जा में बदलती है।",
        "definition_en": "Silicon semiconductor device that converts sunlight directly into electrical energy."
      }
    ],
    "quick_check": {
      "q_hi": "सौर पैनल में विभिन्न सौर सेलों को आपस में संयोजित करने के लिए किस धातु का उपयोग किया जाता है?",
      "q_en": "Which metal is used to interconnect individual solar cells inside a solar panel?",
      "answer_hi": "**चाँदी (Silver)** का — क्योंकि इसकी चालकता सर्वाधिक होती है।",
      "answer_en": "**Silver (Ag)** — because it has the highest electrical conductivity among metals."
    }
  },
  {
    "id": "sci14-sec4",
    "order": 4,
    "heading_hi": "4. महासागरीय, भूतापीय तथा नाभिकीय ऊर्जा (विखंडन बनाम संलयन)",
    "heading_en": "4. Ocean Energy, Geothermal Energy & Nuclear Energy (Fission vs Fusion)",
    "analogy_hi": "बिहार के राजगीर (ब्रह्मकुंड) और मुंगेर (भीमबांध) में धरती से प्राकृतिक रूप से खौलता गर्म पानी निकलता है — यही पृथ्वी के गर्भ में छिपी **भूतापीय ऊर्जा (Geothermal Energy)** का प्रत्यक्ष प्रमाण है! और आकाश में चमकता सूर्य 5 अरब वर्षों से **नाभिकीय संलयन** (हाइड्रोजन से हीलियम) द्वारा असीमित ऊर्जा दे रहा है!",
    "analogy_en": "Natural hot springs at Rajgir (Brahmakund) and Munger (Bhimbandh) in Bihar are living proof of **Geothermal Energy** beneath Earth crust! Meanwhile, our Sun has been shining for 5 billion years powered by **Nuclear Fusion** of hydrogen into helium!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "नाभिकीय विखंडन (Fission) बनाम नाभिकीय संलयन (Fusion) + महासागरीय/भूतापीय ऊर्जा",
      "title_en": "Nuclear Fission vs Nuclear Fusion + Ocean & Geothermal Energy",
      "headers_hi": [
        "ऊर्जा प्रकार",
        "मूल प्रक्रिया / शर्त",
        "उदाहरण व मुख्य तथ्य"
      ],
      "headers_en": [
        "Energy Type",
        "Core Process / Requirement",
        "Examples & Key Facts"
      ],
      "rows": [
        {
          "cells_hi": [
            "नाभिकीय विखंडन (Nuclear Fission)",
            "भारी नाभिक (U-235, Pu-239) पर मंद न्यूट्रॉन की बमबारी से हल्के नाभिकों में टूटना",
            "तारापुर, कलपक्कम, नरौरा, काकरापार परमाणु बिजलीघर; 1 विखंडन ≈ 200 MeV"
          ],
          "cells_en": [
            "Nuclear Fission",
            "Heavy nucleus (U-235, Pu-239) splits into lighter nuclei under slow neutron bombardment",
            "Tarapur, Kalpakkam, Narora, Kakrapar nuclear power plants"
          ]
        },
        {
          "cells_hi": [
            "नाभिकीय संलयन (Nuclear Fusion)",
            "अत्यधिक ताप व दाब पर दो हल्के नाभिकों (हाइड्रोजन) का जुड़कर हीलियम बनाना",
            "सूर्य व तारों की ऊर्जा का स्रोत; हाइड्रोजन बम (विखंडन से भी अधिक ऊर्जा)"
          ],
          "cells_en": [
            "Nuclear Fusion",
            "Two light nuclei (Hydrogen) fuse at extreme heat & pressure to form Helium",
            "Source of energy of the Sun and stars; hydrogen bomb"
          ]
        },
        {
          "cells_hi": [
            "महासागरीय तापीय ऊर्जा (OTEC)",
            "समुद्र की ऊपरी सतह व 2 km गहराई के जल में कम से कम 20°C तापांतर",
            "अमोनिया जैसे वाष्पशील द्रव को उबालकर टरबाइन चलाया जाता है"
          ],
          "cells_en": [
            "Ocean Thermal Energy (OTEC)",
            "At least 20 C temperature difference between surface water and 2 km depth",
            "Boils volatile liquid like ammonia to spin turbines"
          ]
        },
        {
          "cells_hi": [
            "ज्वारीय, तरंग व भूतापीय ऊर्जा",
            "ज्वार-भाटा (चंद्रमा गुरुत्व), समुद्री लहरें, तथा भूगर्भीय तप्त स्थल (Hot spots)",
            "न्यूज़ीलैंड व USA में भूतापीय विद्युत संयंत्र; बिहार में राजगीर गर्म जलकुंड"
          ],
          "cells_en": [
            "Tidal, Wave & Geothermal",
            "Moon gravity tides, ocean waves, and underground molten hot spots",
            "Geothermal plants in New Zealand & USA; Rajgir hot springs in Bihar"
          ]
        }
      ]
    },
    "concept_md_hi": "### आइंस्टीन का द्रव्यमान-ऊर्जा समीकरण\nनाभिकीय अभिक्रियाओं में द्रव्यमान में थोड़ी-सी कमी ($\\Delta m$) विशाल ऊर्जा में बदलती है:\n$$E = \\Delta m c^2$$\n- $1\\text{ u}$ (परमाणु द्रव्यमान मात्रक) के तुल्य ऊर्जा $\\approx 931\\text{ MeV}$ होती है। $1\\text{ eV} = 1.6 \\times 10^{-19}\\text{ J}$।\n- **भारत के प्रमुख नाभिकीय विद्युत संयंत्र:** तारापुर (महाराष्ट्र), राणाप्रताप सागर (राजस्थान), कलपक्कम (तमिलनाडु), नरौरा (उत्तर प्रदेश), काकरापार (गुजरात) तथा कैगा (कर्नाटक)।\n- **नाभिकीय ऊर्जा के प्रमुख खतरे:** (1) प्रयुक्त नाभिकीय ईंधन (रेडियोधर्मी कचरा) का सुरक्षित भंडारण व निपटान अत्यंत कठिन है, (2) दुर्घटना होने पर घातक विकिरण का रिसाव हो सकता है, (3) संयंत्र स्थापना की लागत अत्यंत उच्च है।",
    "concept_md_en": "### Einstein Mass-Energy Equivalence\nIn nuclear reactions, a tiny loss of mass ($\\Delta m$) converts into huge energy:\n$$E = \\Delta m c^2$$\n- $1\\text{ u}$ (atomic mass unit) is equivalent to $\\approx 931\\text{ MeV}$, where $1\\text{ eV} = 1.6 \\times 10^{-19}\\text{ J}$.\n- **Major Nuclear Power Plants in India:** Tarapur (Maharashtra), Rana Pratap Sagar (Rajasthan), Kalpakkam (Tamil Nadu), Narora (UP), Kakrapar (Gujarat), and Kaiga (Karnataka).\n- **Major Hazards of Nuclear Energy:** (1) Safe storage and disposal of spent radioactive nuclear waste, (2) Risk of accidental radiation leakage, and (3) Very high installation cost.",
    "exam_tip_hi": "BSEB का हर साल का फेवरेट प्रश्न: \"सूर्य तथा अन्य तारों की विशाल ऊर्जा का स्रोत क्या है?\" → **नाभिकीय संलयन (Nuclear Fusion)**! और \"नाभिकीय ऊर्जा प्राप्त करने हेतु आवश्यक ईंधन?\" → **यूरेनियम (U-235)**।",
    "exam_tip_en": "Annual BSEB favourites: Source of Sun energy -> **Nuclear Fusion**; Fuel for nuclear fission reactors -> **Uranium (U-235)**.",
    "glossary_terms": [
      {
        "term_hi": "भूतापीय ऊर्जा",
        "term_en": "Geothermal Energy",
        "pronunciation_hi": "जियोथर्मल एनर्जी",
        "definition_hi": "पृथ्वी की गहराई के तप्त स्थलों (Hot spots) से प्राप्त भाप द्वारा उत्पन्न ऊर्जा।",
        "definition_en": "Heat energy trapped in underground hot spots inside Earth crust, harnessed via steam to generate power."
      },
      {
        "term_hi": "नाभिकीय संलयन",
        "term_en": "Nuclear Fusion",
        "pronunciation_hi": "न्यूक्लियर फ्यूज़न",
        "definition_hi": "दो हल्के नाभिकों (हाइड्रोजन समस्थानिकों) का संलयित होकर भारी नाभिक (हीलियम) व अपार ऊर्जा बनाना।",
        "definition_en": "Joining of two light nuclei (hydrogen isotopes) into a heavier helium nucleus releasing immense energy."
      }
    ],
    "quick_check": {
      "q_hi": "महासागरीय तापीय ऊर्जा रूपांतरण संयंत्र (OTEC) चलाने के लिए सतह व 2 km गहराई के जल में न्यूनतम कितना तापांतर चाहिए?",
      "q_en": "What minimum temperature difference between surface water and water at 2 km depth is needed to run an OTEC plant?",
      "answer_hi": "कम से कम **$20^\\circ\\text{C}$ (या $20\\text{ K}$)** का तापांतर आवश्यक है।",
      "answer_en": "At least **$20^\\circ\\text{C}$ (or $20\\text{ K}$)** temperature difference is required."
    }
  },
  {
    "id": "sci14-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (NCERT/SCERT बिहार) के संपूर्ण अभ्यास प्रश्नोत्तर",
    "heading_en": "5. Complete Textbook (NCERT/SCERT Bihar) Exercise Solutions",
    "analogy_hi": "अध्याय 14 के सभी पाठ्यपुस्तक अभ्यास प्रश्न (Q1 से Q10) सीधे बिहार बोर्ड के 1-अंकीय और 2-अंकीय प्रश्नों में आते हैं — सभी के सटीक उत्तर नीचे दिए गए हैं।",
    "analogy_en": "Every textbook exercise question (Q1 to Q10) of Chapter 14 maps straight to BSEB 1M and 2M questions — master all exact solutions below.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "अध्याय 14 पाठ्यपुस्तक अभ्यास — संपूर्ण उत्तर तालिका",
      "title_en": "Chapter 14 Textbook Exercise — Complete Solutions Table",
      "headers_hi": [
        "अभ्यास प्रश्न",
        "सटीक बोर्ड उत्तर"
      ],
      "headers_en": [
        "Exercise Q.",
        "Exact Board Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "Q1: गर्म जल प्राप्त करने के लिए सौर जल तापक का उपयोग किस दिन नहीं कर सकते?",
            "बादलों वाले दिन (Cloudy day) — क्योंकि सीधी धूप उपलब्ध नहीं होती।"
          ],
          "cells_en": [
            "Q1: Solar water heater cannot be used to get hot water on a:",
            "Cloudy day — because direct sunlight is unavailable."
          ]
        },
        {
          "cells_hi": [
            "Q2: निम्नलिखित में कौन जैव-मात्रा (Biomass) ऊर्जा स्रोत का उदाहरण नहीं है?",
            "नाभिकीय ऊर्जा (लकड़ी, गोबर गैस व कोयला जैव-स्रोत से बने हैं)।"
          ],
          "cells_en": [
            "Q2: Which of the following is NOT an example of a biomass energy source?",
            "Nuclear energy (wood, gobar gas, coal originate from biological matter)."
          ]
        },
        {
          "cells_hi": [
            "Q3: जितने ऊर्जा स्रोत हम उपयोग करते हैं उनमें अधिकांश सौर ऊर्जा को निरूपित करते हैं। कौन सौर ऊर्जा से व्युत्पन्न नहीं है?",
            "नाभिकीय ऊर्जा (भूतापीय भी पृथ्वी के भीतर की ऊष्मा है; विकल्प में नाभिकीय ऊर्जा प्रमुख उत्तर है)।"
          ],
          "cells_en": [
            "Q3: Which energy source is NOT ultimately derived from solar energy?",
            "Nuclear energy (and geothermal — Nuclear energy is the standard textbook MCQ key)."
          ]
        },
        {
          "cells_hi": [
            "Q4: ऊर्जा स्रोत के रूप में जीवाश्म ईंधन तथा सूर्य की तुलना करें।",
            "जीवाश्म ईंधन अनवीकरणीय, प्रदूषक व सीमित हैं; सौर ऊर्जा नवीकरणीय, स्वच्छ व असीमित है।"
          ],
          "cells_en": [
            "Q4: Compare fossil fuels and the Sun as direct sources of energy.",
            "Fossil fuels are non-renewable & polluting; solar energy is renewable, clean & inexhaustible."
          ]
        },
        {
          "cells_hi": [
            "Q6: पवन, तरंगें व ज्वार-भाटा से ऊर्जा निष्कर्षण की सीमाएँ क्या हैं?",
            "पवन (>=15 km/h चाहिए व बड़ी भूमि), तरंग (प्रबल तरंगें केवल कुछ तटों पर), ज्वार (सीमित बाँध स्थल)।"
          ],
          "cells_en": [
            "Q6: Limitations of wind, wave, and tidal energy?",
            "Wind (needs >=15 km/h & large land), Wave (strong waves only in few zones), Tidal (limited dam sites)."
          ]
        },
        {
          "cells_hi": [
            "Q9: ऐसे दो ऊर्जा स्रोतों के नाम लिखें जिन्हें आप नवीकरणीय मानते हैं।",
            "सौर ऊर्जा तथा पवन ऊर्जा (या जलविद्युत / बायोगैस) — प्रकृति में निरंतर पुनः उपलब्ध।"
          ],
          "cells_en": [
            "Q9: Name two renewable energy sources with reasons.",
            "Solar energy and Wind energy (or hydro/biogas) — continuously replenished in nature."
          ]
        }
      ]
    },
    "concept_md_hi": "### प्रमुख वर्णनात्मक अभ्यास प्रश्नों के सटीक उत्तर\n\n**प्रश्न 5:** जैव-मात्रा तथा ऊर्जा स्रोत के रूप में जलविद्युत की तुलना करें:\n- **जैव-मात्रा (बायोमास):** नवीकरणीय है; बायोगैस बनाकर स्वच्छ ईंधन व खाद मिलती है; गोबर/लकड़ी आसानी से ग्रामीण क्षेत्रों में उपलब्ध है।\n- **जलविद्युत:** नवीकरणीय व प्रदूषणरहित बिजली देती है; किंतु ऊँचे बाँध बनाने में भारी खर्च, वनों का जलमग्न होना व स्थानीय लोगों के विस्थापन की समस्या आती है।\n\n**प्रश्न 8:** आदर्श ऊर्जा स्रोत के क्या गुण होते हैं?\n- (1) उच्च ऊष्मीय मान, (2) सस्ता व आसानी से उपलब्ध, (3) भंडारण व परिवहन में सुगम, (4) जलने पर कम धुआँ व प्रदूषणरहित।\n\n**प्रश्न 10:** ऊर्जा की बढ़ती माँग के पर्यावरणीय परिणाम क्या हैं? ऊर्जा खपत कम करने के 3 उपाय लिखें:\n- **परिणाम:** जीवाश्म ईंधन के अत्यधिक दहन से ग्रीनहाउस प्रभाव, ग्लोबल वार्मिंग, अम्ल वर्षा तथा वायु प्रदूषण बढ़ रहा है।\n- **उपाय:** (1) LED बल्ब व 5-स्टार उपकरणों का उपयोग, (2) सौर कुकर, सौर पैनल व सार्वजनिक परिवहन को अपनाना, (3) कमरे से बाहर निकलते समय पंखे-बल्ब बंद करना।",
    "concept_md_en": "### Key Descriptive Textbook Exercise Answers\n\n**Q5:** Compare Biomass and Hydroelectricity:\n- **Biomass:** Renewable; converted into smokeless biogas plus rich manure; locally available in villages.\n- **Hydroelectricity:** Renewable and pollution-free generation, but requires expensive dams, submerges forests, and displaces communities.\n\n**Q8:** Qualities of an ideal source of energy:\n- (1) High calorific value, (2) Economical and easily available, (3) Easy to store and transport, (4) Smokeless and non-polluting.\n\n**Q10:** Environmental consequences of rising energy demand & 3 conservation steps:\n- **Consequences:** Greenhouse effect, global warming, acid rain, and depletion of non-renewable reserves.\n- **Steps:** (1) Use LED bulbs and energy-efficient appliances, (2) Adopt solar cookers/panels and public transport, (3) Switch off lights and fans when not in use.",
    "exam_tip_hi": "यदि परीक्षा में \"ऊर्जा संकट क्या है?\" आए, तो लिखें: जनसंख्या व औद्योगीकरण के कारण सीमित अनवीकरणीय स्रोतों (कोयला, पेट्रोल) के तीव्र क्षय से उत्पन्न ऊर्जा की कमी की स्थिति।",
    "exam_tip_en": "If asked \"What is Energy Crisis?\", define it as the shortage caused by rapid depletion of finite fossil fuels due to rising population and industrialisation.",
    "glossary_terms": [
      {
        "term_hi": "पौधाघर प्रभाव (ग्रीनहाउस)",
        "term_en": "Greenhouse Effect",
        "pronunciation_hi": "ग्रीनहाउस इफेक्ट",
        "definition_hi": "काँच की शीट या वायुमंडलीय CO2 द्वारा अवरक्त ऊष्मा विकिरण को रोककर ताप बढ़ाना।",
        "definition_en": "Trapping of infrared heat radiation by a glass cover or atmospheric CO2, raising temperature."
      },
      {
        "term_hi": "ऊर्जा संकट",
        "term_en": "Energy Crisis",
        "pronunciation_hi": "एनर्जी क्राइसिस",
        "definition_hi": "सीमित जीवाश्म ईंधनों की तीव्र खपत के कारण भविष्य में ऊर्जा की गंभीर कमी का खतरा।",
        "definition_en": "Threat of severe energy shortage due to rapid exhaustion of limited fossil fuel reserves."
      }
    ],
    "quick_check": {
      "q_hi": "क्या कोई भी ऊर्जा स्रोत पूर्णतः प्रदूषण-मुक्त हो सकता है?",
      "q_en": "Can any source of energy be completely pollution-free?",
      "answer_hi": "नहीं — जैसे सौर सेल उपयोग के समय स्वच्छ है, किंतु उसके निर्माण की प्रक्रिया में कुछ पर्यावरणीय क्षति होती है।",
      "answer_en": "No — even a solar cell is clean in operation, but manufacturing its silicon components causes some environmental impact."
    }
  },
  {
    "id": "sci14-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड विगत वर्षों के प्रश्न (BSEB PYQ 2018–2025 मास्टर बैंक)",
    "heading_en": "6. Bihar Board Previous Years Questions (BSEB PYQ 2018–2025 Master Bank)",
    "analogy_hi": "अध्याय 14 छोटा और बेहद स्कोरिंग है — केवल 6 मुख्य बिंदुओं (बायोगैस, सौर सेल, पवन वेग, डेनमार्क, जीवाश्म ईंधन, नाभिकीय विखंडन/संलयन) से हर वर्ष 3 से 4 पक्के अंक आते हैं!",
    "analogy_en": "Chapter 14 is concise and ultra-high scoring — just 6 core facts (Biogas, Silicon Solar Cell, 15 km/h Wind, Denmark, Fossil Fuels, Fission/Fusion) deliver 3 to 4 guaranteed marks every year!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB 2018–2025 विगत वर्ष प्रश्न बैंक (ऊर्जा के स्रोत)",
      "title_en": "BSEB 2018–2025 Previous Years Bank (Sources of Energy)",
      "headers_hi": [
        "वर्ष व प्रकार",
        "पूछा गया प्रश्न",
        "सटीक उत्तर"
      ],
      "headers_en": [
        "Year & Type",
        "Asked Question",
        "Exact Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "2019, 2021, 2024 (MCQ)",
            "पवनों का देश किसे कहा जाता है?",
            "डेनमार्क (Denmark)।"
          ],
          "cells_en": [
            "2019, 2021, 2024 (MCQ)",
            "Which country is called the \"Country of Winds\"?",
            "Denmark."
          ]
        },
        {
          "cells_hi": [
            "2018, 2020, 2023, 2025 (MCQ)",
            "जैव गैस (बायोगैस) का मुख्य घटक क्या है?",
            "मीथेन (CH4 — लगभग 75%)।"
          ],
          "cells_en": [
            "2018, 2020, 2023, 2025 (MCQ)",
            "Main constituent of biogas (gobar gas)?",
            "Methane (CH4 — up to 75%)."
          ]
        },
        {
          "cells_hi": [
            "2020, 2022, 2024 (MCQ)",
            "सौर सेल बनाने के लिए किस अर्धचालक का उपयोग होता है?",
            "सिलिकॉन (Silicon)।"
          ],
          "cells_en": [
            "2020, 2022, 2024 (MCQ)",
            "Which semiconductor is used to make solar cells?",
            "Silicon (Si)."
          ]
        },
        {
          "cells_hi": [
            "2019, 2023 (MCQ)",
            "ग्लोबल वार्मिंग (वैश्विक ऊष्मन) के लिए उत्तरदायी प्रमुख गैस?",
            "कार्बन डाइऑक्साइड (CO2)।"
          ],
          "cells_en": [
            "2019, 2023 (MCQ)",
            "Primary gas responsible for Global Warming?",
            "Carbon dioxide (CO2)."
          ]
        },
        {
          "cells_hi": [
            "2021, 2024 (2M)",
            "जीवाश्म ईंधन की दो हानियाँ लिखें।",
            "अनवीकरणीय (सीमित भंडार) + वायु प्रदूषण, अम्ल वर्षा व ग्लोबल वार्मिंग।"
          ],
          "cells_en": [
            "2021, 2024 (2M)",
            "Write two disadvantages of fossil fuels.",
            "Non-renewable (exhaustible) + air pollution, acid rain & global warming."
          ]
        },
        {
          "cells_hi": [
            "2020, 2022, 2025 (2M/5M)",
            "बायोगैस संयंत्र की संरचना व लाभ (या नाभिकीय विखंडन बनाम संलयन) लिखें।",
            "पाचित्र में अवायवीय अपघटन -> 75% CH4 धुआँरहित गैस + N, P युक्त खाद।"
          ],
          "cells_en": [
            "2020, 2022, 2025 (2M/5M)",
            "Explain biogas plant working & benefits (or Fission vs Fusion).",
            "Anaerobic digester -> 75% CH4 smokeless fuel + N, P rich organic manure."
          ]
        }
      ]
    },
    "concept_md_hi": "### 10-सेकंड परीक्षा-पूर्व चेकलिस्ट\n- **अनवीकरणीय:** कोयला, पेट्रोलियम, प्राकृतिक गैस (CNG/LPG)।\n- **नवीकरणीय:** सौर, पवन, जलविद्युत, बायोगैस, भूतापीय, ज्वारीय।\n- **भारत के परमाणु केंद्र:** तारापुर (पहला), नरौरा, कलपक्कम, काकरापार, कैगा, राणाप्रताप सागर।\n- **सूर्य की ऊर्जा:** नाभिकीय संलयन (हाइड्रोजन $\\to$ हीलियम)।",
    "concept_md_en": "### 10-Second Pre-Exam Checklist\n- **Non-renewable:** Coal, petroleum, natural gas.\n- **Renewable:** Solar, wind, hydropower, biogas, geothermal, tidal.\n- **India Nuclear Plants:** Tarapur (first), Narora, Kalpakkam, Kakrapar, Kaiga, Rana Pratap Sagar.\n- **Sun Energy Source:** Nuclear Fusion (Hydrogen $\\to$ Helium).",
    "exam_tip_hi": "CNG का पूरा नाम = **Compressed Natural Gas (संपीडित प्राकृतिक गैस)** तथा LPG = **Liquefied Petroleum Gas** (मुख्य घटक ब्यूटेन) — ये दोनों ऑब्जेक्टिव में अक्सर पूछे जाते हैं!",
    "exam_tip_en": "Know both full forms: CNG = **Compressed Natural Gas** (main component Methane); LPG = **Liquefied Petroleum Gas** (main component Butane).",
    "glossary_terms": [
      {
        "term_hi": "नाभिकीय विखंडन",
        "term_en": "Nuclear Fission",
        "pronunciation_hi": "न्यूक्लियर फिशन",
        "definition_hi": "यूरेनियम-235 जैसे भारी नाभिक का मंद न्यूट्रॉन द्वारा दो हल्के नाभिकों में टूटकर अपार ऊर्जा मुक्त करना।",
        "definition_en": "Splitting of a heavy nucleus like U-235 into lighter nuclei when struck by a slow neutron, releasing huge energy."
      },
      {
        "term_hi": "टरबाइन",
        "term_en": "Turbine",
        "pronunciation_hi": "टरबाइन",
        "definition_hi": "पंखों वाला घूर्णी यंत्र जिसे भाप, बहता जल या पवन घुमाकर जनित्र से विद्युत पैदा करता है।",
        "definition_en": "Bladed rotor spun by steam, falling water, or wind to turn a generator and produce electricity."
      }
    ],
    "quick_check": {
      "q_hi": "भारत का प्रथम परमाणु विद्युत गृह (Nuclear Power Station) कहाँ स्थापित किया गया था?",
      "q_en": "Where was India first nuclear power station established?",
      "answer_hi": "**तारापुर (महाराष्ट्र)** में।",
      "answer_en": "At **Tarapur (Maharashtra)**."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [
    {
      "latex": "E = \\Delta m c^2",
      "label_hi": "आइंस्टीन का द्रव्यमान-ऊर्जा समीकरण",
      "label_en": "Einstein Mass-Energy Equivalence",
      "when_to_use_hi": "नाभिकीय विखंडन और संलयन में द्रव्यमान क्षति से ऊर्जा गणना हेतु",
      "when_to_use_en": "Calculating nuclear energy released from mass defect in fission/fusion"
    }
  ],
  "key_dates_or_facts": [
    {
      "tag": "75% CH4",
      "fact_hi": "बायोगैस (गोबर गैस) में लगभग 75% मीथेन होती है; धुआँरहित व राख-रहित ईंधन।",
      "fact_en": "Biogas contains up to 75% Methane (CH4); burns cleanly with zero smoke or ash."
    },
    {
      "tag": "15 km/h",
      "fact_hi": "पवन ऊर्जा टरबाइन चलाने हेतु न्यूनतम पवन चाल 15 km/h से अधिक होनी चाहिए; डेनमार्क = पवनों का देश।",
      "fact_en": "Wind speed > 15 km/h is needed for wind turbines; Denmark is the Country of Winds."
    },
    {
      "tag": "1.4 kW/m^2",
      "fact_hi": "पृथ्वी पर सौर स्थिरांक = 1.4 kW/m²; सौर सेल अर्धचालक सिलिकॉन से बनते हैं।",
      "fact_en": "Solar constant = 1.4 kW/m^2; solar cells are fabricated from Silicon."
    },
    {
      "tag": "20 C OTEC",
      "fact_hi": "OTEC संयंत्र के लिए समुद्र की सतह और 2 km गहराई के बीच कम से कम 20°C तापांतर चाहिए।",
      "fact_en": "OTEC requires at least a 20 C temperature gap between surface water and 2 km depth."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "सूर्य की ऊर्जा का स्रोत नाभिकीय विखंडन लिख देना।",
      "mistake_en": "Writing nuclear fission as the source of the Sun energy.",
      "fix_hi": "परमाणु बिजलीघर = विखंडन (U-235 का टूटना); सूर्य व तारे = संलयन (हाइड्रोजन का जुड़ना)।",
      "fix_en": "Nuclear power plant = Fission (splitting U-235); Sun & stars = Fusion (fusing Hydrogen)."
    },
    {
      "mistake_hi": "नाभिकीय ऊर्जा को जैव-मात्रा (Biomass) स्रोत मान लेना।",
      "mistake_en": "Classifying nuclear energy as a biomass source.",
      "fix_hi": "लकड़ी, गोबर गैस व कोयला जैव-स्रोत हैं; नाभिकीय ऊर्जा यूरेनियम के परमाणु नाभिक से आती है।",
      "fix_en": "Wood, biogas, and coal come from biological matter; nuclear energy comes from atomic nuclei."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "बायोगैस संयंत्र की संरचना, 75% मीथेन व लाभ",
      "topic_en": "Biogas Plant Structure, 75% Methane & Benefits",
      "years": [
        "2018",
        "2020",
        "2023",
        "2025"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "नवीकरणीय बनाम अनवीकरणीय तथा जीवाश्म ईंधन की हानियाँ",
      "topic_en": "Renewable vs Non-Renewable & Fossil Fuel Drawbacks",
      "years": [
        "2019",
        "2021",
        "2024"
      ],
      "expected_marks": 2
    },
    {
      "topic_hi": "सौर कुकर, सिलिकॉन सौर सेल, डेनमार्क व नाभिकीय संलयन",
      "topic_en": "Solar Cooker, Silicon Cell, Denmark & Nuclear Fusion",
      "years": [
        "2019",
        "2022",
        "2024",
        "2025"
      ],
      "expected_marks": 2
    }
  ]
}$json$::jsonb,
  $json${
  "hindi_reviewed": true,
  "english_reviewed": true,
  "visuals_count": 6,
  "analogy_count": 6,
  "bseb_pyq_mapped": true,
  "syllabus_year": "2026-27"
}$json$::jsonb,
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
  'bseb-10-sci-ch14',
  2,
  'विद्यार्थी नवीकरणीय व अनवीकरणीय स्रोतों में अंतर कर सकेंगे, बायोगैस संयंत्र व सौर कुकर की कार्यविधि समझा सकेंगे तथा नाभिकीय विखंडन व संलयन के बीच स्पष्ट भेद कर सकेंगे।',
  'Students will distinguish renewable from non-renewable sources, explain biogas plants and solar cookers, and contrast nuclear fission with nuclear fusion.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "उत्तम ईंधन, जीवाश्म ईंधन, जलविद्युत, बायोगैस व पवन ऊर्जा",
    "phase_en": "Good Fuel, Fossil Fuels, Hydropower, Biogas & Wind Energy",
    "teacher_action_hi": "गाँव के चूल्हे (उपले/लकड़ी) बनाम बायोगैस की तुलना से कक्षा शुरू करें। बोर्ड पर बायोगैस संयंत्र का सरल चित्र बनाकर अवायवीय अपघटन, 75% मीथेन और जैविक खाद समझाएँ।",
    "teacher_action_en": "Start by comparing traditional smoky dung-cake chulhas against a rural biogas plant. Sketch the fixed-dome digester on the board highlighting anaerobic digestion, 75% CH4, and manure.",
    "student_check_hi": "पूछें: बायोगैस का मुख्य घटक कौन-सी गैस है और पवन चक्की के लिए न्यूनतम पवन चाल कितनी चाहिए?",
    "student_check_en": "Ask: Which gas is the main component of biogas, and what minimum wind speed is required?"
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "सौर कुकर, सौर सेल, महासागरीय, भूतापीय व नाभिकीय ऊर्जा",
    "phase_en": "Solar Cooker, Solar Cell, Ocean, Geothermal & Nuclear Energy",
    "teacher_action_hi": "राजगीर के गर्म जलकुंड से भूतापीय ऊर्जा जोड़ें। सौर कुकर के 3 भाग (काला पृष्ठ, काँच, दर्पण), सिलिकॉन सौर सेल तथा नाभिकीय विखंडन बनाम संलयन (सूर्य) सारणी से पढ़ाएँ।",
    "teacher_action_en": "Link Rajgir hot springs to geothermal energy. Teach solar cooker design, silicon solar cells, and nuclear fission (reactors) vs fusion (Sun) in a comparative table.",
    "student_check_hi": "पूछें: सूर्य की अपार ऊर्जा का स्रोत विखंडन है या संलयन? सौर सेल किस तत्व से बनते हैं?",
    "student_check_en": "Ask: Is the Sun powered by fission or fusion? Which element makes up solar cells?"
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड सारांश: ऊर्जा स्रोतों का महा-चार्ट",
    "heading_en": "Blackboard Summary: Sources of Energy Chart",
    "points_hi": [
      "बायोगैस: अवायवीय अपघटन -> 75% मीथेन (CH4) + N, P युक्त खाद",
      "पवन ऊर्जा: न्यूनतम वेग >= 15 km/h | डेनमार्क = पवनों का देश",
      "सौर सेल = सिलिकॉन (चाँदी के तार से संयोजन) | सौर स्थिरांक = 1.4 kW/m²",
      "OTEC तापांतर >= 20°C (2 km गहराई) | भूतापीय = तप्त स्थल (राजगीर जलकुंड)",
      "विखंडन (U-235) = परमाणु बिजलीघर | संलयन (H -> He) = सूर्य व तारे"
    ],
    "points_en": [
      "Biogas: Anaerobic digestion -> 75% CH4 + N, P rich organic manure",
      "Wind energy: Min speed >= 15 km/h | Denmark = Country of Winds",
      "Solar cell = Silicon (wired with Silver) | Solar constant = 1.4 kW/m^2",
      "OTEC temp diff >= 20 C (2 km depth) | Geothermal = Hot spots",
      "Fission (U-235) = Nuclear reactors | Fusion (H -> He) = Sun & stars"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "काला बनाम सफेद कागज़ — धूप अवशोषण परीक्षण (शून्य-लागत डेमो)",
    "title_en": "Black vs White Paper — Heat Absorption Demo (Zero-Cost)",
    "materials_hi": "दो स्टील के गिलास में समान जल, एक पर काला कागज़ और एक पर सफेद कागज़ लपेटकर धूप में रखें",
    "materials_en": "Two steel glasses of water, one wrapped in black paper and one in white paper in sunlight",
    "steps_hi": "दोनों गिलासों को 15 मिनट धूप में रखकर छात्रों से छूकर अंतर महसूस कराएँ — काले कागज़ वाला जल अधिक गर्म मिलेगा, जिससे सौर कुकर के काले रंग का सिद्धांत तुरंत सिद्ध होगा!",
    "steps_en": "Leave both glasses in sunlight for 15 minutes and let students feel the warmth — the black-wrapped glass heats up noticeably faster, proving why solar cookers are painted black!"
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "नवीकरणीय और अनवीकरणीय ऊर्जा स्रोतों में 3 अंतर व 3-3 उदाहरण लिखें।",
    "task_en": "Write 3 differences and 3 examples each of renewable and non-renewable energy sources."
  },
  {
    "level": "BOARD",
    "task_hi": "आदर्श ईंधन के 4 लक्षण तथा बायोगैस को उत्तम ईंधन मानने के 3 कारण लिखें।",
    "task_en": "List 4 qualities of an ideal fuel and 3 reasons why biogas is considered an excellent fuel."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "बायोगैस संयंत्र का नामांकित चित्र बनाकर उसकी कार्यविधि तथा ग्रामीण बिहार के लिए इसके लाभों का वर्णन करें।",
    "task_en": "Draw a labeled biogas plant diagram and explain its working and benefits for rural Bihar."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र गोबर गैस में ऑक्सीजन की उपस्थिति में दहन द्वारा गैस बनना समझ लेते हैं।",
    "misconception_en": "Students think biogas forms by burning dung in the presence of oxygen.",
    "correction_hi": "स्पष्ट करें: पाचित्र पूरी तरह वायुरोधी होता है और **ऑक्सीजन की अनुपस्थिति (अवायवीय)** में सूक्ष्मजीव मीथेन बनाते हैं।",
    "correction_en": "Clarify: the digester is airtight and anaerobic bacteria generate methane **without oxygen**."
  },
  {
    "misconception_hi": "छात्र कोयला और लकड़ी को एक ही श्रेणी (नवीकरणीय या अनवीकरणीय) में रख देते हैं।",
    "misconception_en": "Students lump coal and firewood into the exact same category.",
    "correction_hi": "लकड़ी (पुनः वृक्षारोपण से) नवीकरणीय जैव-मात्रा है, जबकि कोयला करोड़ों वर्षों में बना अनवीकरणीय जीवाश्म ईंधन है।",
    "correction_en": "Wood (if trees are replanted) is renewable biomass, whereas coal took millions of years and is non-renewable."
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
    '10000023-0014-4000-8000-000000000001', 'bseb-10-sci', 'bseb-10-sci-ch14', 'Biogas & Wind Facts', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2024',
    'बायोगैस का मुख्य घटक तथा पवन ऊर्जा के दो मुख्य तथ्य क्या हैं?',
    'What is the main constituent of biogas and two key facts about wind energy?',
    NULL, NULL,
    NULL,
    NULL,
    NULL,
    NULL,
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "बायोगैस (गोबर गैस) का मुख्य घटक, पवन चक्की की न्यूनतम चाल और \"पवनों का देश\" बताएँ।",
  "front_en": "State the main gas in biogas, minimum wind speed for turbines, and the \"Country of Winds\".",
  "back_hi": "बायोगैस का मुख्य घटक = मीथेन (CH4, ~75%)। न्यूनतम पवन चाल = 15 km/h से अधिक। \"पवनों का देश\" = डेनमार्क।",
  "back_en": "Main gas in biogas = Methane (CH4, ~75%). Min wind speed > 15 km/h. Country of Winds = Denmark.",
  "mnemonic_hi": "75% CH4 + 15 km/h + डेनमार्क = 3 पक्के OMR अंक!",
  "mnemonic_en": "75% CH4 + 15 km/h + Denmark = 3 guaranteed OMR marks!"
}$json$::jsonb,
    true
  ),
  (
    '10000023-0014-4000-8000-000000000002', 'bseb-10-sci', 'bseb-10-sci-ch14', 'Fission vs Fusion', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2023',
    'नाभिकीय विखंडन और नाभिकीय संलयन में क्या अंतर है?',
    'What is the difference between Nuclear Fission and Nuclear Fusion?',
    NULL, NULL,
    NULL,
    NULL,
    NULL,
    NULL,
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "नाभिकीय विखंडन (Fission) बनाम नाभिकीय संलयन (Fusion) — प्रक्रिया व प्रमुख उदाहरण बताएँ।",
  "front_en": "Compare Nuclear Fission vs Nuclear Fusion with their key examples.",
  "back_hi": "विखंडन: भारी नाभिक (U-235) का टूटना -> परमाणु बिजलीघर। संलयन: हल्के हाइड्रोजन नाभिकों का जुड़कर हीलियम बनाना -> सूर्य व तारों की ऊर्जा।",
  "back_en": "Fission: Heavy nucleus (U-235) splits -> Nuclear reactors. Fusion: Light hydrogen nuclei fuse into helium -> Sun & stars.",
  "formula_latex": "E = \\Delta m c^2"
}$json$::jsonb,
    true
  ),
  (
    '10000023-0014-4000-8000-000000000003', 'bseb-10-sci', 'bseb-10-sci-ch14', 'Energy Sources Matching', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2022',
    'स्तंभ A के ऊर्जा स्रोतों / युक्तियों को स्तंभ B के उनके सही तथ्य से मिलाएँ:',
    'Match the energy devices/sources in Column A with their exact facts in Column B:',
    NULL, NULL,
    'सिलिकॉन, मीथेन, यूरेनियम और डेनमार्क को सही जोड़ी से जोड़ें!',
    'Pair Silicon, Methane, Uranium, and Denmark cleanly!',
    'सौर सेल में सिलिकॉन, बायोगैस में 75% मीथेन, परमाणु संयंत्र में यूरेनियम-235 और पवनों का देश डेनमार्क है।',
    'Solar cells use Silicon, biogas has 75% Methane, nuclear plants use U-235, and Denmark is the Country of Winds.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "सही जोड़े मिलाएँ",
  "instruction_en": "Match each source with its exact characteristic",
  "pairs": [
    {
      "id": "p1",
      "left_hi": "सौर सेल (Solar Cell)",
      "left_en": "Solar Cell",
      "right_hi": "सिलिकॉन अर्धचालक से निर्मित",
      "right_en": "Made of Silicon semiconductor"
    },
    {
      "id": "p2",
      "left_hi": "बायोगैस (गोबर गैस)",
      "left_en": "Biogas (Gobar Gas)",
      "right_hi": "लगभग 75% मीथेन (CH4)",
      "right_en": "Up to 75% Methane (CH4)"
    },
    {
      "id": "p3",
      "left_hi": "नाभिकीय विखंडन संयंत्र",
      "left_en": "Nuclear Fission Plant",
      "right_hi": "यूरेनियम-235 ईंधन",
      "right_en": "Uranium-235 fuel"
    },
    {
      "id": "p4",
      "left_hi": "पवनों का देश",
      "left_en": "Country of Winds",
      "right_hi": "डेनमार्क (Denmark)",
      "right_en": "Denmark"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000023-0014-4000-8000-000000000004', 'bseb-10-sci', 'bseb-10-sci-ch14', 'Biogas Plant Anatomy', 'PRACTICE', 'DIAGRAM_LABEL', 'FOUNDATION', 'BSEB 2024',
    'बायोगैस संयंत्र के आरेख में अंकित भाग (1), (2) और (3) की पहचान करें:',
    'Identify parts (1), (2), and (3) marked on the biogas plant diagram:',
    NULL, NULL,
    'बाएँ गोबर-जल घोल डाला जाता है, बीच में गुंबद के नीचे अवायवीय पाचन होता है और ऊपर गैस जमा होती है।',
    'Left receives dung slurry, bottom middle is the anaerobic digester, and upper dome stores methane gas.',
    '(1) मिश्रण टंकी में गोबर-पानी का घोल बनता है, (2) गुंबद गैस टंकी में मीथेन एकत्रित होती है, और (3) पाचित्र (Digester) में अवायवीय अपघटन होता है।',
    '(1) Mixing tank prepares slurry, (2) Gas dome collects methane, and (3) Digester performs anaerobic decomposition.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    $json${
  "kind": "DIAGRAM_LABEL",
  "instruction_hi": "बायोगैस संयंत्र में 1, 2 और 3 के सही नाम चुनें",
  "instruction_en": "Select the exact names for parts 1, 2, and 3",
  "diagram": {
    "type": "SVG_DIAGRAM",
    "title_hi": "बायोगैस संयंत्र के मुख्य भाग पहचानें",
    "title_en": "Identify Parts of a Biogas Plant",
    "caption_hi": "संयंत्र के तीन प्रमुख भाग (1), (2) और (3) चिह्नित हैं।",
    "caption_en": "Three key chambers (1), (2), and (3) of the plant are marked.",
    "viewBox": "0 0 560 220",
    "elements": [
      {
        "kind": "rect",
        "x": 45,
        "y": 70,
        "width": 85,
        "height": 55,
        "rx": 4,
        "fill": "#FEF3C7",
        "stroke": "#B45309",
        "strokeWidth": 2.5
      },
      {
        "kind": "path",
        "d": "M 185 130 A 95 60 0 0 1 375 130 L 375 200 L 185 200 Z",
        "fill": "#ECFDF5",
        "stroke": "#059669",
        "strokeWidth": 3
      },
      {
        "kind": "rect",
        "x": 188,
        "y": 136,
        "width": 184,
        "height": 62,
        "fill": "#D1FAE5",
        "stroke": "#059669",
        "strokeWidth": 1.5
      },
      {
        "kind": "line",
        "x1": 130,
        "y1": 110,
        "x2": 188,
        "y2": 155,
        "stroke": "#B45309",
        "strokeWidth": 7
      },
      {
        "kind": "line",
        "x1": 372,
        "y1": 155,
        "x2": 430,
        "y2": 115,
        "stroke": "#059669",
        "strokeWidth": 7
      },
      {
        "kind": "rect",
        "x": 430,
        "y": 75,
        "width": 85,
        "height": 65,
        "rx": 4,
        "fill": "#DBEAFE",
        "stroke": "#1E3A8A",
        "strokeWidth": 2.5
      },
      {
        "kind": "label",
        "x": 88,
        "y": 102,
        "text_hi": "(1)",
        "text_en": "(1)",
        "fill": "#92400E",
        "fontSize": 15,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "label",
        "x": 280,
        "y": 112,
        "text_hi": "(2)",
        "text_en": "(2)",
        "fill": "#DC2626",
        "fontSize": 15,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "label",
        "x": 280,
        "y": 172,
        "text_hi": "(3)",
        "text_en": "(3)",
        "fill": "#065F46",
        "fontSize": 15,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "label",
        "x": 472,
        "y": 112,
        "text_hi": "खाद टंकी",
        "text_en": "Manure",
        "fill": "#1E3A8A",
        "fontSize": 12,
        "anchor": "middle",
        "bold": true
      }
    ]
  },
  "hotspots": [
    {
      "id": "h1",
      "x": 88,
      "y": 98,
      "label_code": "1",
      "answer_hi": "मिश्रण टंकी (Slurry Tank)",
      "answer_en": "Mixing Tank (Slurry)",
      "options_hi": [
        "मिश्रण टंकी (Slurry Tank)",
        "गैस टंकी (Gas Dome)",
        "पाचित्र (Digester)"
      ],
      "options_en": [
        "Mixing Tank (Slurry)",
        "Gas Dome (CH4)",
        "Digester (Anaerobic)"
      ]
    },
    {
      "id": "h2",
      "x": 280,
      "y": 108,
      "label_code": "2",
      "answer_hi": "गैस टंकी (Gas Dome)",
      "answer_en": "Gas Dome (CH4)",
      "options_hi": [
        "मिश्रण टंकी (Slurry Tank)",
        "गैस टंकी (Gas Dome)",
        "पाचित्र (Digester)"
      ],
      "options_en": [
        "Mixing Tank (Slurry)",
        "Gas Dome (CH4)",
        "Digester (Anaerobic)"
      ]
    },
    {
      "id": "h3",
      "x": 280,
      "y": 168,
      "label_code": "3",
      "answer_hi": "पाचित्र (Digester)",
      "answer_en": "Digester (Anaerobic)",
      "options_hi": [
        "मिश्रण टंकी (Slurry Tank)",
        "गैस टंकी (Gas Dome)",
        "पाचित्र (Digester)"
      ],
      "options_en": [
        "Mixing Tank (Slurry)",
        "Gas Dome (CH4)",
        "Digester (Anaerobic)"
      ]
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000023-0014-4000-8000-000000000005', 'bseb-10-sci', 'bseb-10-sci-ch14', 'Sun Nuclear Fusion', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB 2023',
    'सूर्य की अपार ऊर्जा के स्रोत का सटीक वैज्ञानिक वाक्य बनाएँ:',
    'Assemble the tokens to state the exact source of the Sun immense energy:',
    NULL, NULL,
    'सूर्य में कौन-सी नाभिकीय अभिक्रिया होती है?',
    'Which nuclear reaction powers the Sun?',
    'सूर्य की अपार ऊर्जा का मुख्य स्रोत हाइड्रोजन नाभिकों का नाभिकीय संलयन है जिससे हीलियम बनता है।',
    'The immense energy of the Sun comes from nuclear fusion of hydrogen nuclei into helium.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "शब्दों को सही क्रम में जोड़ें:",
  "prompt_en": "Arrange the tokens in exact order:",
  "grammar_formula": "Sun energy source = Nuclear fusion of Hydrogen",
  "tokens": [
    "सूर्य",
    "की",
    "अपार",
    "ऊर्जा",
    "का",
    "मुख्य",
    "स्रोत",
    "नाभिकीय",
    "संलयन",
    "अभिक्रिया",
    "है"
  ],
  "distractors": [
    "विखंडन",
    "दहन",
    "कोयला"
  ],
  "correct_sentence": "सूर्य की अपार ऊर्जा का मुख्य स्रोत नाभिकीय संलयन अभिक्रिया है",
  "pronunciation_hi": "सूर्य की अपार ऊर्जा का मुख्य स्रोत नाभिकीय संलयन अभिक्रिया है"
}$json$::jsonb,
    true
  ),
  (
    '10000023-0014-4000-8000-000000000006', 'bseb-10-sci', 'bseb-10-sci-ch14', 'Rural Bihar Clean Energy Choice', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2025',
    'ग्रामीण विकास परिदृश्य: समस्तीपुर के एक डेयरी गाँव में 50 गाय-भैंस हैं और परिवार धुएँ वाले चूल्हे से परेशान हैं। स्वच्छ रसोई ईंधन और खेतों के लिए जैविक खाद दोनों एक साथ पाने का सर्वोत्तम उपाय क्या है?',
    'Rural Scenario: A dairy village in Samastipur has 50 cattle and wants both smokeless cooking fuel and nutrient-rich organic farm manure. What is the best solution?',
    NULL, NULL,
    'कौन-सा संयंत्र गोबर से धुआँरहित 75% मीथेन गैस और N-P युक्त खाद दोनों देता है?',
    'Which plant converts cattle dung into both smokeless 75% methane fuel and N-P rich manure?',
    'बायोगैस (गोबर गैस) संयंत्र अवायवीय अपघटन द्वारा धुआँरहित 75% मीथेन रसोई गैस तथा नाइट्रोजन-फॉस्फोरस युक्त उत्तम जैविक खाद दोनों प्रदान करता है।',
    'A biogas plant uses anaerobic digestion to produce both clean 75% methane cooking fuel and nitrogen-phosphorus rich organic manure.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "RIBBON_DETECTIVE",
  "scene_title_hi": "ग्रामीण स्वच्छ ऊर्जा व खाद योजना",
  "scene_title_en": "Rural Clean Fuel & Organic Manure Plan",
  "prompt_hi": "गाँव के लिए सबसे उपयोगी ऊर्जा संयंत्र चुनें:",
  "prompt_en": "Choose the most suitable energy solution for the dairy village:",
  "choices": [
    {
      "id": "c1",
      "icon": "Sparkles",
      "label_hi": "सामुदायिक बायोगैस (गोबर गैस) संयंत्र स्थापित करना",
      "label_en": "Installing a community Biogas (Gobar Gas) plant"
    },
    {
      "id": "c2",
      "icon": "FileText",
      "label_hi": "अधिक कोयला खरीदकर कच्चे चूल्हे में जलाना",
      "label_en": "Buying extra coal to burn in open stoves"
    },
    {
      "id": "c3",
      "icon": "PenTool",
      "label_hi": "गोबर के उपले सुखाकर बंद कमरे में जलाना",
      "label_en": "Burning dried dung cakes in closed kitchens"
    },
    {
      "id": "c4",
      "icon": "List",
      "label_hi": "छोटे गाँव में महासागरीय ज्वारीय संयंत्र लगाना",
      "label_en": "Building an ocean tidal plant in the landlocked village"
    }
  ],
  "correct_choice_id": "c1"
}$json$::jsonb,
    true
  ),
  (
    '10000023-0014-4000-8000-000000000007', 'bseb-10-sci', 'bseb-10-sci-ch14', 'Biogas Main Component', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'बायोगैस (जैव गैस) का मुख्य घटक निम्नलिखित में से कौन-सा है?',
    'Which of the following is the main component of biogas?',
    $json$[{"key":"A","text_hi":"मीथेन (CH4)","text_en":"Methane (CH4)"},{"key":"B","text_hi":"ऑक्सीजन (O2)","text_en":"Oxygen (O2)"},{"key":"C","text_hi":"नाइट्रोजन (N2)","text_en":"Nitrogen (N2)"},{"key":"D","text_hi":"ब्यूटेन (C4H10)","text_en":"Butane (C4H10)"}]$json$::jsonb, 'A',
    'यह गैस बायोगैस में लगभग 75% मात्रा में पाई जाती है और धुआँरहित जलती है।',
    'This clean-burning gas makes up nearly 75% of biogas.',
    'बायोगैस में लगभग 75% मीथेन ($\text{CH}_4$) होता है जो इसे उच्च ऊष्मीय मान वाला स्वच्छ ईंधन बनाता है।',
    'Biogas contains up to 75% Methane ($\text{CH}_4$), giving it a high calorific value and smokeless flame.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000023-0014-4000-8000-000000000008', 'bseb-10-sci', 'bseb-10-sci-ch14', 'Country of Winds', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    'निम्नलिखित में से किस देश को "पवनों का देश (Country of Winds)" कहा जाता है?',
    'Which country is known as the "Country of Winds"?',
    $json$[{"key":"A","text_hi":"जापान","text_en":"Japan"},{"key":"B","text_hi":"डेनमार्क","text_en":"Denmark"},{"key":"C","text_hi":"भारत","text_en":"India"},{"key":"D","text_hi":"ब्राज़ील","text_en":"Brazil"}]$json$::jsonb, 'B',
    'इस यूरोपीय देश की 25% से अधिक विद्युत आवश्यकता पवन चक्कियों से पूरी होती है।',
    'This European nation meets over 25% of its electricity demand through wind turbines.',
    'डेनमार्क को "पवनों का देश" कहा जाता है क्योंकि वहाँ विशाल पवन ऊर्जा नेटवर्क से 25% से अधिक बिजली बनती है।',
    'Denmark is called the "Country of Winds" as more than 25% of its electricity is generated by wind turbines.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000023-0014-4000-8000-000000000009', 'bseb-10-sci', 'bseb-10-sci-ch14', 'Solar Cell Element', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2022',
    'सौर सेल (Solar Cell) बनाने के लिए किस अर्धचालक तत्व का उपयोग किया जाता है?',
    'Which semiconductor element is used to manufacture solar cells?',
    $json$[{"key":"A","text_hi":"ताँबा","text_en":"Copper"},{"key":"B","text_hi":"लोहा","text_en":"Iron"},{"key":"C","text_hi":"सिलिकॉन","text_en":"Silicon"},{"key":"D","text_hi":"सोडियम","text_en":"Sodium"}]$json$::jsonb, 'C',
    'प्रकृति में रेत/क्वार्ट्ज़ में प्रचुर मिलने वाला अर्धचालक (प्रतीक Si)।',
    'Abundant semiconductor element (symbol Si) that converts light directly to electricity.',
    'सौर सेल बनाने के लिए विशेष श्रेणी के सिलिकॉन (Si) अर्धचालक का उपयोग होता है।',
    'Special-grade Silicon (Si) semiconductor is used to fabricate photovoltaic solar cells.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000023-0014-4000-8000-000000000010', 'bseb-10-sci', 'bseb-10-sci-ch14', 'Minimum Wind Speed', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2021',
    'पवन विद्युत जनित्र में पवन की चाल कम से कम कितनी होनी चाहिए?',
    'What should be the minimum wind speed to run a wind electric generator?',
    $json$[{"key":"A","text_hi":"1.5 km/h","text_en":"1.5 km/h"},{"key":"B","text_hi":"5 km/h","text_en":"5 km/h"},{"key":"C","text_hi":"150 km/h","text_en":"150 km/h"},{"key":"D","text_hi":"15 km/h","text_en":"15 km/h"}]$json$::jsonb, 'D',
    'पंद्रह किलोमीटर प्रति घंटा से अधिक चाल टरबाइन घुमाने के लिए आवश्यक है।',
    'Speed higher than fifteen kilometres per hour is required to maintain turbine rotation.',
    'पवन टरबाइन को आवश्यक गति से घुमाने हेतु पवन की चाल $15\text{ km/h}$ से अधिक होनी चाहिए।',
    'Wind speed must be higher than $15\text{ km/h}$ to maintain the required speed of the wind turbine.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000023-0014-4000-8000-000000000011', 'bseb-10-sci', 'bseb-10-sci-ch14', 'Not a Biomass Source', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    'निम्नलिखित में से कौन जैव-मात्रा (Biomass) ऊर्जा स्रोत का उदाहरण नहीं है?',
    'Which of the following is NOT an example of a biomass energy source?',
    $json$[{"key":"A","text_hi":"नाभिकीय ऊर्जा","text_en":"Nuclear energy"},{"key":"B","text_hi":"लकड़ी","text_en":"Wood"},{"key":"C","text_hi":"गोबर गैस","text_en":"Gobar gas"},{"key":"D","text_hi":"कोयला","text_en":"Coal"}]$json$::jsonb, 'A',
    'कौन-सा स्रोत जीवों या पौधों के बजाय यूरेनियम के परमाणु नाभिक से प्राप्त होता है?',
    'Which source originates from uranium atomic nuclei rather than plants or animals?',
    'लकड़ी, गोबर गैस व कोयला जीव/पादप स्रोतों से बने हैं, जबकि नाभिकीय ऊर्जा रेडियोधर्मी तत्वों के नाभिक से प्राप्त होती है।',
    'Wood, gobar gas, and coal are biologically derived, whereas nuclear energy comes from atomic nuclei.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000023-0014-4000-8000-000000000012', 'bseb-10-sci', 'bseb-10-sci-ch14', 'Solar Water Heater Limitation', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2020',
    'गर्म जल प्राप्त करने के लिए हम सौर जल तापक का उपयोग किस दिन नहीं कर सकते हैं?',
    'A solar water heater cannot be used to get hot water on:',
    $json$[{"key":"A","text_hi":"धूप वाले दिन","text_en":"A sunny day"},{"key":"B","text_hi":"बादलों वाले दिन","text_en":"A cloudy day"},{"key":"C","text_hi":"गरम दिन","text_en":"A hot day"},{"key":"D","text_hi":"पवन वाले दिन","text_en":"A windy day"}]$json$::jsonb, 'B',
    'जब सूर्य की किरणें घने मेघों से ढक जाती हैं!',
    'When thick clouds block direct solar radiation!',
    'बादलों वाले दिन पर्याप्त सीधी सूर्य की किरणें न मिलने से सौर जल तापक पानी गर्म नहीं कर पाता।',
    'On a cloudy day, insufficient direct solar radiation prevents the solar water heater from heating water.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000023-0014-4000-8000-000000000013', 'bseb-10-sci', 'bseb-10-sci-ch14', 'Nuclear Energy Fuel', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2023',
    'नाभिकीय विद्युत संयंत्र (विखंडन रिएक्टर) में प्रमुख ईंधन के रूप में किस तत्व का उपयोग होता है?',
    'Which element is primarily used as fuel in nuclear fission power plants?',
    $json$[{"key":"A","text_hi":"हीलियम","text_en":"Helium"},{"key":"B","text_hi":"क्रोमियम","text_en":"Chromium"},{"key":"C","text_hi":"यूरेनियम (U-235)","text_en":"Uranium (U-235)"},{"key":"D","text_hi":"एल्युमिनियम","text_en":"Aluminium"}]$json$::jsonb, 'C',
    'भारी रेडियोधर्मी तत्व जिस पर मंद न्यूट्रॉन की बमबारी कर ऊर्जा उत्पन्न की जाती है।',
    'Heavy radioactive element bombarded by slow neutrons to split and release energy.',
    'यूरेनियम-235 (तथा प्लूटोनियम-239/थोरियम) का उपयोग परमाणु बिजलीघरों में नाभिकीय विखंडन ईंधन के रूप में किया जाता है।',
    'Uranium-235 (and Plutonium-239) serves as the primary nuclear fission fuel in power reactors.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000023-0014-4000-8000-000000000014', 'bseb-10-sci', 'bseb-10-sci-ch14', 'OTEC Temperature Gap', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2025',
    'महासागरीय तापीय ऊर्जा रूपांतरण संयंत्र (OTEC) तभी प्रचालित हो सकते हैं जब समुद्र के पृष्ठ तथा $2\text{ km}$ गहराई के जल के ताप में कम से कम कितना अंतर हो?',
    'Ocean Thermal Energy Conversion (OTEC) plants can operate only if the temperature difference between surface water and water at $2\text{ km}$ depth is at least:',
    $json$[{"key":"A","text_hi":"5°C","text_en":"5 C"},{"key":"B","text_hi":"10°C","text_en":"10 C"},{"key":"C","text_hi":"15°C","text_en":"15 C"},{"key":"D","text_hi":"20°C","text_en":"20 C"}]$json$::jsonb, 'D',
    'अमोनिया जैसे वाष्पशील द्रव को उबालने के लिए बीस डिग्री सेल्सियस (20 K) का तापांतर आवश्यक है।',
    'A twenty-degree Celsius (20 K) difference is needed to boil volatile ammonia.',
    'OTEC संयंत्र के संचालन के लिए सतह के गर्म जल व 2 km गहरे ठंडे जल के बीच न्यूनतम $20^\circ\text{C}$ ($20\text{ K}$) तापांतर होना चाहिए।',
    'OTEC requires a minimum temperature difference of $20^\circ\text{C}$ ($20\text{ K}$) across a $2\text{ km}$ depth.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000023-0014-4000-8000-000000000015', 'bseb-10-sci', 'bseb-10-sci-ch14', 'Non-Renewable Identification', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2024',
    'निम्नलिखित में से कौन ऊर्जा का अनवीकरणीय (समाप्य) स्रोत है?',
    'Which of the following is a non-renewable source of energy?',
    $json$[{"key":"A","text_hi":"कोयला (जीवाश्म ईंधन)","text_en":"Coal (fossil fuel)"},{"key":"B","text_hi":"सौर ऊर्जा","text_en":"Solar energy"},{"key":"C","text_hi":"पवन ऊर्जा","text_en":"Wind energy"},{"key":"D","text_hi":"जलविद्युत ऊर्जा","text_en":"Hydroelectric energy"}]$json$::jsonb, 'A',
    'वह ईंधन जिसका भंडार सीमित है और बनने में करोड़ों वर्ष लगते हैं।',
    'The fuel with finite reserves that took millions of years to form.',
    'कोयला (जीवाश्म ईंधन) सीमित भंडार वाला अनवीकरणीय स्रोत है, जबकि सौर, पवन व जलविद्युत नवीकरणीय हैं।',
    'Coal is an exhaustible non-renewable fossil fuel, while solar, wind, and hydro are renewable.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000023-0014-4000-8000-000000000016', 'bseb-10-sci', 'bseb-10-sci-ch14', 'Solar Cooker Mirror', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2022',
    'सौर कुकर में सूर्य की किरणों को एक बिंदु पर केंद्रित कर उच्च ताप पाने के लिए सर्वाधिक उपयुक्त दर्पण कौन-सा है?',
    'Which mirror is best suited in a solar cooker to concentrate sunlight to a focus for higher heat?',
    $json$[{"key":"A","text_hi":"उत्तल दर्पण","text_en":"Convex mirror"},{"key":"B","text_hi":"अवतल दर्पण","text_en":"Concave mirror"},{"key":"C","text_hi":"केवल लाल काँच","text_en":"Only red glass"},{"key":"D","text_hi":"अपसारी लेंस","text_en":"Diverging lens"}]$json$::jsonb, 'B',
    'अभिसारी दर्पण जो समांतर सूर्य किरणों को मुख्य फोकस पर एकत्रित करता है।',
    'The converging mirror that concentrates parallel solar rays onto its focus.',
    'अवतल दर्पण अभिसारी होता है और सूर्य की समांतर किरणों को एक बिंदु (फोकस) पर केंद्रित कर अत्यधिक ताप उत्पन्न करता है।',
    'A concave mirror converges parallel sun rays to a focal point, generating maximum heating.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000023-0014-4000-8000-000000000017', 'bseb-10-sci', 'bseb-10-sci-ch14', 'Solar Panel Interconnect Metal', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2023',
    'सौर पैनल में अनेक सौर सेलों को आपस में संयोजित करने के लिए किस धातु का उपयोग किया जाता है?',
    'Which metal is used to interconnect individual solar cells in a solar panel?',
    $json$[{"key":"A","text_hi":"लोहा","text_en":"Iron"},{"key":"B","text_hi":"सीसा (लेड)","text_en":"Lead"},{"key":"C","text_hi":"चाँदी","text_en":"Silver"},{"key":"D","text_hi":"जस्ता","text_en":"Zinc"}]$json$::jsonb, 'C',
    'विद्युत की सर्वोत्तम सुचालक धातु जिसके कारण सौर पैनल महँगे होते हैं।',
    'The best conducting metal whose use raises the cost of solar panels.',
    'चाँदी (Silver) की विद्युत चालकता सर्वाधिक होती है, इसलिए सौर पैनल के आंतरिक संयोजन में इसका उपयोग होता है।',
    'Silver is used for interconnecting solar cells due to its highest electrical conductivity.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000023-0014-4000-8000-000000000018', 'bseb-10-sci', 'bseb-10-sci-ch14', 'Global Warming Gas', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2025',
    'जीवाश्म ईंधन के अत्यधिक दहन से उत्पन्न कौन-सी गैस वैश्विक ऊष्मन (Global Warming) के लिए सर्वाधिक उत्तरदायी है?',
    'Which gas released by excessive burning of fossil fuels is primarily responsible for Global Warming?',
    $json$[{"key":"A","text_hi":"ऑक्सीजन (O2)","text_en":"Oxygen (O2)"},{"key":"B","text_hi":"नाइट्रोजन (N2)","text_en":"Nitrogen (N2)"},{"key":"C","text_hi":"आर्गन (Ar)","text_en":"Argon (Ar)"},{"key":"D","text_hi":"कार्बन डाइऑक्साइड (CO2)","text_en":"Carbon dioxide (CO2)"}]$json$::jsonb, 'D',
    'प्रमुख ग्रीनहाउस गैस जो पृथ्वी की ऊष्मा को अंतरिक्ष में जाने से रोकती है।',
    'The principal greenhouse gas trapping Earth outgoing infrared heat.',
    'कार्बन डाइऑक्साइड ($\text{CO}_2$) प्रमुख ग्रीनहाउस गैस है जो पृथ्वी के औसत तापमान में वृद्धि (ग्लोबल वार्मिंग) करती है।',
    'Carbon dioxide ($\text{CO}_2$) is the principal greenhouse gas driving global warming.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000023-0014-4000-8000-000000000019', 'bseb-10-sci', 'bseb-10-sci-ch14', 'Ideal Fuel Characteristics', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2024',
    'उत्तम ईंधन (आदर्श ऊर्जा स्रोत) की चार प्रमुख विशेषताएँ लिखें।',
    'State four major characteristics of an ideal fuel (good source of energy).',
    NULL, NULL,
    'ऊष्मीय मान, उपलब्धता, भंडारण/परिवहन तथा धुआँरहित दहन चारों बिंदु लिखें।',
    'Write four crisp points: calorific value, availability/cost, storage/transport, and clean combustion.',
    NULL,
    NULL,
    'एक उत्तम ईंधन या आदर्श ऊर्जा स्रोत के चार प्रमुख गुण निम्नलिखित हैं:
1. **उच्च ऊष्मीय मान:** यह प्रति एकांक द्रव्यमान या आयतन में अत्यधिक ऊष्मा (कार्य) प्रदान करे।
2. **सस्ता व सुलभ:** यह आसानी से तथा कम मूल्य पर उपलब्ध हो।
3. **भंडारण व परिवहन में आसान:** इसका संग्रहण और एक स्थान से दूसरे स्थान तक ले जाना सुरक्षित हो।
4. **प्रदूषण-रहित दहन:** जलने पर धुआँ, विषैली गैसें या राख (अवशेष) न छोड़े।',
    'Four key characteristics of an ideal fuel (good source of energy) are:
1. **High Calorific Value:** Delivers a large amount of energy per unit mass or volume.
2. **Economical & Accessible:** Easily available at an affordable cost.
3. **Easy Storage & Transport:** Safe and convenient to store and transport.
4. **Clean Burning:** Produces minimal smoke, toxic gases, or ash residue.',
    $json$[{"cue_hi":"उच्च ऊष्मीय मान + सस्ता/सुलभ","cue_en":"High calorific value + affordable/accessible"},{"cue_hi":"सुरक्षित भंडारण + धुआँरहित दहन","cue_en":"Safe storage/transport + smokeless combustion"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"उच्च ऊष्मीय मान तथा सरल उपलब्धता/कम लागत का उल्लेख","criterion_en":"Mentions high calorific value and easy availability/low cost"},{"step_no":2,"marks":1,"criterion_hi":"भंडारण-परिवहन की सुगमता व धुआँरहित स्वच्छ दहन का उल्लेख","criterion_en":"Mentions safe storage/transport and clean smokeless combustion"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000023-0014-4000-8000-000000000020', 'bseb-10-sci', 'bseb-10-sci-ch14', 'Biogas Plant Working & Benefits', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2025',
    'बायोगैस (गोबर गैस) संयंत्र की संरचना एवं कार्यविधि का सविस्तार वर्णन करें। बायोगैस को एक उत्तम ग्रामीण ऊर्जा स्रोत क्यों माना जाता है? चार प्रमुख लाभ लिखें।',
    'Describe the structure and working of a Biogas (Gobar Gas) plant in detail. Why is biogas considered an excellent rural energy source? List four major advantages.',
    NULL, NULL,
    'संरचना (4 भाग) + अवायवीय अपघटन कार्यविधि + 75% मीथेन संघटन + 4 लाभ लिखें।',
    'Cover structure (4 parts) + anaerobic digestion process + 75% CH4 composition + 4 rural benefits.',
    NULL,
    NULL,
    '**चरण 1: बायोगैस संयंत्र की संरचना (स्थिर गुंबद मॉडल)**
1. **मिश्रण टंकी (Mixing Tank):** यहाँ गोबर व जल को मिलाकर गाढ़ा घोल (कर्दम / Slurry) बनाया जाता है।
2. **पाचित्र (Digester):** ईंटों से बना भूमिगत वायुरोधी कक्ष जिसमें ऑक्सीजन नहीं होती।
3. **गैस टंकी (गुंबद):** पाचित्र के ऊपरी भाग में बनी गुंबदनुमा टंकी जहाँ गैस एकत्र होती है और निकास वॉल्व से रसोई तक जाती है।
4. **निर्गम टंकी (Outlet Tank):** यहाँ अपघटित कर्दम बाहर निकलती है।

**चरण 2: कार्यविधि (अवायवीय अपघटन)**
मिश्रण टंकी से गोबर-जल की कर्दम पाचित्र में भेजी जाती है। ऑक्सीजन की अनुपस्थिति में **अवायवीय सूक्ष्मजीव (Anaerobic Bacteria)** कुछ दिनों में कर्दम के जटिल कार्बनिक यौगिकों को अपघटित कर **बायोगैस** उत्पन्न करते हैं, जो गुंबद में दाब के साथ जमा हो जाती है।

**चरण 3: रासायनिक संघटन**
बायोगैस में लगभग **75% मीथेन ($\text{CH}_4$)**, कार्बन डाइऑक्साइड ($\text{CO}_2$), हाइड्रोजन ($\text{H}_2$) तथा अल्प मात्रा में हाइड्रोजन सल्फाइड ($\text{H}_2\text{S}$) होती है।

**चरण 4: ग्रामीण भारत/बिहार के लिए 4 प्रमुख लाभ**
1. यह **धुआँरहित** जलती है और बर्तन काले नहीं होते न ही राख बचती है।
2. इसकी तापन क्षमता (ऊष्मीय मान) उच्च होती है और यह सस्ता नवीकरणीय स्रोत है।
3. शेष बची कर्दम **नाइट्रोजन व फॉस्फोरस** से भरपूर उत्तम जैविक खाद होती है।
4. जैव अपशिष्ट के सुरक्षित निपटान से गाँव में स्वच्छता बढ़ती है और वनों की कटाई रुकती है।',
    '**Step 1: Structure of a Fixed-Dome Biogas Plant**
1. **Mixing Tank:** Cow dung and water are mixed to form a thick slurry.
2. **Digester:** Underground airtight brick chamber completely sealed from oxygen.
3. **Gas Dome:** Upper dome chamber collecting generated biogas with an outlet pipe and control valve.
4. **Outlet Tank:** Collects spent slurry for use as manure.

**Step 2: Working (Anaerobic Decomposition)**
Slurry flows from the mixing tank into the airtight digester. In the absence of oxygen, **anaerobic microorganisms** decompose complex organic compounds over a few days, releasing **biogas** which rises and builds pressure in the gas dome.

**Step 3: Composition of Biogas**
Biogas consists of up to **75% Methane ($\text{CH}_4$)** along with $\text{CO}_2$, $\text{H}_2$, and traces of $\text{H}_2\text{S}$.

**Step 4: Four Major Advantages for Rural Households**
1. Burns **without smoke** and leaves **no ash residue**.
2. High calorific value and economical renewable energy source.
3. Leftover slurry is an outstanding manure rich in **nitrogen and phosphorus**.
4. Safe disposal of organic waste improves village sanitation and reduces deforestation.',
    $json$[{"cue_hi":"4 भाग: मिश्रण टंकी, पाचित्र, गैस गुंबद, निर्गम टंकी","cue_en":"4 parts: Mixing tank, Digester, Gas dome, Outlet tank"},{"cue_hi":"अवायवीय जीवाणु (ऑक्सीजन रहित) -> 75% CH4","cue_en":"Anaerobic microbes (no oxygen) -> 75% CH4"},{"cue_hi":"लाभ: धुआँरहित, राख-रहित, N-P खाद, स्वच्छता","cue_en":"Benefits: Smokeless, ash-free, N-P manure, sanitation"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1.5,"criterion_hi":"मिश्रण टंकी, पाचित्र, गैस गुंबद व निर्गम टंकी का सटीक वर्णन/आरेख","criterion_en":"Describes/sketches mixing tank, digester, gas dome & outlet tank"},{"step_no":2,"marks":1.5,"criterion_hi":"ऑक्सीजन-रहित अवायवीय अपघटन की कार्यविधि स्पष्ट करना","criterion_en":"Explains anaerobic microbial decomposition clearly"},{"step_no":3,"marks":0.5,"criterion_hi":"75% मीथेन (CH4) प्रमुख घटक का उल्लेख","criterion_en":"Mentions ~75% Methane (CH4) composition"},{"step_no":4,"marks":1.5,"criterion_hi":"धुआँरहित दहन, N-P युक्त खाद व स्वच्छता सहित 4 लाभ लिखना","criterion_en":"Lists 4 advantages including smokeless fuel and N-P manure"}]$json$::jsonb,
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
-- CHAPTER 15: BSEB-10-SCI-CH15 — Our Environment
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-sci-ch15',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: हमारा पर्यावरण (Our Environment)",
  "title_en": "30-Second Mindmap: Our Environment",
  "read_time_seconds": 30,
  "central_node": {
    "id": "sci15-root",
    "label_hi": "हमारा पर्यावरण (Our Environment)",
    "label_en": "Our Environment",
    "subtitle_hi": "पारितंत्र · 10% ऊर्जा नियम · ओजोन (O3) · BSEB 4 अंक",
    "subtitle_en": "Ecosystem · 10% Energy Law · Ozone (O3) · BSEB 4 Marks"
  },
  "branches": [
    {
      "id": "sci15-b1",
      "label_hi": "1. पारितंत्र (जैव व अजैव घटक)",
      "label_en": "1. Ecosystem Components",
      "color": "#059669",
      "children": [
        {
          "id": "sci15-b1a",
          "label_hi": "जैव: उत्पादक (हरे पौधे), उपभोक्ता (शाकाहारी/मांसाहारी), अपमार्जक (जीवाणु/कवक)",
          "label_en": "Biotic: Producers (green plants), Consumers, Decomposers (bacteria/fungi)"
        },
        {
          "id": "sci15-b1b",
          "label_hi": "अजैव: ताप, वर्षा, वायु, मृदा, खनिज; प्राकृतिक (तालाब/वन) बनाम कृत्रिम (खेत/बगीचा)",
          "label_en": "Abiotic: temp, rain, soil, air; Natural (pond/forest) vs Artificial (crop field)"
        }
      ]
    },
    {
      "id": "sci15-b2",
      "label_hi": "2. आहार श्रृंखला व 10% ऊर्जा नियम",
      "label_en": "2. Food Chain & 10% Energy Law",
      "color": "#1E3A8A",
      "formula_latex": "E_{n+1} = 0.1 \\times E_n",
      "children": [
        {
          "id": "sci15-b2a",
          "label_hi": "पौधे सूर्य ऊर्जा का 1% लेते हैं; अगले पोषी स्तर को केवल 10% ऊर्जा जाती है",
          "label_en": "Plants capture 1% of sunlight; only 10% passes to the next trophic level"
        },
        {
          "id": "sci15-b2b",
          "label_hi": "ऊर्जा प्रवाह सदैव एकदिशीय; जैव आवर्धन में शीर्ष उपभोक्ता (मनुष्य) सर्वाधिक प्रभावित",
          "label_en": "Energy flow is unidirectional; biomagnification peaks in top consumers (humans)"
        }
      ]
    },
    {
      "id": "sci15-b3",
      "label_hi": "3. ओजोन परत (O3) व CFC अपक्षय",
      "label_en": "3. Ozone Layer (O3) & CFC Depletion",
      "color": "#D97706",
      "children": [
        {
          "id": "sci15-b3a",
          "label_hi": "समतापमंडल में O3 सूर्य की घातक पराबैंगनी (UV) किरणों से त्वचा कैंसर रोकती है",
          "label_en": "Stratospheric O3 shields Earth from UV rays preventing skin cancer"
        },
        {
          "id": "sci15-b3b",
          "label_hi": "CFC (क्लोरोफ्लोरोकार्बन — फ्रिज/AC) से अपक्षय; UNEP 1987 समझौता",
          "label_en": "Depleted by CFCs (fridges/AC); UNEP 1987 freeze agreement"
        }
      ]
    },
    {
      "id": "sci15-b4",
      "label_hi": "4. कचरा प्रबंधन (जैव बनाम अजैव निम्नीकरणीय)",
      "label_en": "4. Waste Management",
      "color": "#7C3AED",
      "children": [
        {
          "id": "sci15-b4a",
          "label_hi": "जैव निम्नीकरणीय: फल-सब्जी छिलके, कागज़, सूती कपड़ा (एंज़ाइम अपघटित)",
          "label_en": "Biodegradable: peels, paper, cotton (broken down by microbial enzymes)"
        },
        {
          "id": "sci15-b4b",
          "label_hi": "अजैव निम्नीकरणीय: प्लास्टिक, पॉलीथीन, DDT, काँच — पर्यावरण में दीर्घकाल तक रहते हैं",
          "label_en": "Non-biodegradable: plastic, polythene, DDT, glass — persist in environment"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "sci15-sec1",
    "order": 1,
    "heading_hi": "1. पारितंत्र (Ecosystem) — जैव व अजैव घटक तथा अपमार्जकों की भूमिका",
    "heading_en": "1. Ecosystem — Biotic & Abiotic Components and Role of Decomposers",
    "analogy_hi": "बिहार के गाँव का एक धान का खेत या तालाब देखिए: उसमें धान के पौधे धूप से भोजन बनाते हैं (उत्पादक), टिड्डा और मेंढक उन्हें खाते हैं (उपभोक्ता), और मिट्टी के सूक्ष्म जीवाणु व कवक मरे पत्तों को सड़ाकर वापस खाद बना देते हैं (अपमार्जक)! मिट्टी, पानी और धूप इसके अजैव घटक हैं — यही पूरा परिवार एक **पारितंत्र (Ecosystem)** है!",
    "analogy_en": "Look at a Bihar village paddy field or pond: green rice plants make food from sunlight (Producers), grasshoppers and frogs eat them (Consumers), and soil bacteria/fungi decay dead leaves back into fertile minerals (Decomposers)! Water, soil, and sunlight are its abiotic parts — together they form an **Ecosystem**!",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "पारितंत्र (Ecosystem) के प्रमुख घटक व परस्पर संबंध",
      "title_en": "Components of an Ecosystem and Their Interdependence",
      "direction": "LR",
      "steps": [
        {
          "id": "eco1",
          "label_hi": "अजैव घटक (Abiotic)",
          "label_en": "Abiotic Factors",
          "detail_hi": "सूर्य प्रकाश, जल, वायु, मृदा, ताप, खनिज",
          "detail_en": "Sunlight, water, air, soil, temp, minerals",
          "accent": "slate"
        },
        {
          "id": "eco2",
          "label_hi": "उत्पादक (Producers)",
          "label_en": "Producers (Autotrophs)",
          "detail_hi": "हरे पौधे व नील-हरित शैवाल (प्रकाश संश्लेषण)",
          "detail_en": "Green plants & blue-green algae (photosynthesis)",
          "accent": "emerald"
        },
        {
          "id": "eco3",
          "label_hi": "उपभोक्ता (Consumers)",
          "label_en": "Consumers (Heterotrophs)",
          "detail_hi": "शाकाहारी, मांसाहारी, सर्वाहारी व परजीवी",
          "detail_en": "Herbivores, carnivores, omnivores, parasites",
          "accent": "amber"
        },
        {
          "id": "eco4",
          "label_hi": "अपमार्जक (Decomposers)",
          "label_en": "Decomposers",
          "detail_hi": "जीवाणु व कवक — मृत पदार्थों को पुनः मृदा में मिलाते हैं",
          "detail_en": "Bacteria & fungi — recycle nutrients back to soil",
          "accent": "indigo"
        }
      ],
      "edges": [
        {
          "from": "eco1",
          "to": "eco2",
          "label_hi": "पोषण",
          "label_en": "Support"
        },
        {
          "from": "eco2",
          "to": "eco3",
          "label_hi": "भोजन",
          "label_en": "Food"
        },
        {
          "from": "eco3",
          "to": "eco4",
          "label_hi": "मृत अवशेष",
          "label_en": "Remains"
        },
        {
          "from": "eco4",
          "to": "eco1",
          "label_hi": "पुनर्चक्रण",
          "label_en": "Recycle"
        }
      ]
    },
    "concept_md_hi": "### पारितंत्र के प्रकार (BSEB MCQ फेवरेट)\n- **प्राकृतिक पारितंत्र:** वन, तालाब, झील, नदी, घास का मैदान।\n- **कृत्रिम (मानव-निर्मित) पारितंत्र:** बगीचा, फसल का खेत (धान/गेहूँ खेत), जलजीवशाला (Aquarium)।\n\n### अपमार्जक (Decomposers — जीवाणु व कवक) क्यों अनिवार्य हैं? (2M PYQ)\n1. **प्राकृतिक सफाईकर्मी:** ये मृत पौधों, जंतुओं व जैव कचरे के जटिल कार्बनिक पदार्थों को सरल अकार्बनिक पदार्थों में बदल देते हैं।\n2. **पोषक तत्वों का पुनर्चक्रण:** सरल खनिजों को पुनः मृदा में मिलाकर पौधों की उर्वरता बनाए रखते हैं। यदि अपमार्जक न हों, तो पृथ्वी पर मृत शरीरों के ढेर लग जाएँगे और मिट्टी के खनिज समाप्त हो जाएँगे!",
    "concept_md_en": "### Types of Ecosystems (BSEB MCQ Favourite)\n- **Natural Ecosystems:** Forests, ponds, lakes, rivers, grasslands.\n- **Artificial (Man-made) Ecosystems:** Gardens, crop fields (paddy/wheat), aquarium.\n\n### Why Are Decomposers (Bacteria & Fungi) Essential? (2M PYQ)\n1. **Nature Cleansing Agents:** Break down complex organic remains of dead plants/animals into simple inorganic substances.\n2. **Nutrient Recycling:** Return essential minerals back to the soil for green plants. Without decomposers, dead organic matter would pile up and soil fertility would collapse!",
    "exam_tip_hi": "BSEB बार-बार पूछता है: \"निम्न में कौन कृत्रिम पारितंत्र है?\" → **बगीचा / फसल खेत / एक्वेरियम**। और \"हरे पौधे कहलाते हैं?\" → **उत्पादक (Producers)**।",
    "exam_tip_en": "Repeated BSEB MCQs: Examples of artificial ecosystems -> **Garden / Crop field / Aquarium**. Green plants are called **Producers**.",
    "glossary_terms": [
      {
        "term_hi": "पारितंत्र",
        "term_en": "Ecosystem",
        "pronunciation_hi": "इकोसिस्टम",
        "definition_hi": "किसी क्षेत्र के सभी जीवधारियों (जैव) तथा भौतिक पर्यावरण (अजैव) की परस्पर अंतर्क्रिया से बना तंत्र।",
        "definition_en": "Self-sustaining system formed by interacting biotic organisms and abiotic environment of an area."
      },
      {
        "term_hi": "अपमार्जक (अपघटक)",
        "term_en": "Decomposers",
        "pronunciation_hi": "डीकम्पोज़र्स",
        "definition_hi": "जीवाणु व कवक जैसे सूक्ष्मजीव जो मृत जीव-अवशेषों को सड़ाकर सरल खनिजों में बदलते हैं।",
        "definition_en": "Microorganisms like bacteria and fungi that break down dead remains into simple soil nutrients."
      }
    ],
    "quick_check": {
      "q_hi": "हम तालाब या झील की सफाई नहीं करते, पर जलजीवशाला (Aquarium) को नियमित साफ क्यों करना पड़ता है?",
      "q_en": "Why do we need to clean an aquarium regularly whereas ponds and lakes clean themselves?",
      "answer_hi": "तालाब एक पूर्ण प्राकृतिक पारितंत्र है जिसमें **अपमार्जक (जीवाणु/कवक)** कचरा स्वतः अपघटित करते हैं; एक्वेरियम एक अधूरा कृत्रिम पारितंत्र है जिसमें पर्याप्त अपमार्जक नहीं होते।",
      "answer_en": "A pond is a complete natural ecosystem with **decomposers** that break down waste automatically; an aquarium is an incomplete artificial system lacking enough decomposers."
    }
  },
  {
    "id": "sci15-sec2",
    "order": 2,
    "heading_hi": "2. आहार श्रृंखला, पोषी स्तर और लिंडमान का 10% ऊर्जा नियम",
    "heading_en": "2. Food Chains, Trophic Levels & Lindeman 10% Energy Law",
    "analogy_hi": "सोचिए एक धान के पौधे के पास $10,000\\text{ J}$ भोजन ऊर्जा है। जब टिड्डा पौधे को खाएगा तो $90\\%$ ऊर्जा श्वसन, गति व ऊष्मा में खर्च हो जाएगी और टिड्डे को केवल $10\\%$ ($1,000\\text{ J}$) मिलेगी! मेंढक को $100\\text{ J}$ और साँप को केवल $10\\text{ J}$! यही कारण है कि आहार श्रृंखला में **3 या 4 चरणों** के बाद आगे के लिए ऊर्जा बचती ही नहीं!",
    "analogy_en": "Imagine paddy plants hold $10,000\\text{ J}$ of food energy. When a grasshopper eats them, $90\\%$ is lost as heat and metabolism — only $10\\%$ ($1,000\\text{ J}$) reaches the grasshopper, $100\\text{ J}$ reaches the frog, and just $10\\text{ J}$ reaches the snake! That is why food chains rarely exceed **3 or 4 trophic levels**!",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "लिंडमान का 10% ऊर्जा प्रवाह पिरामिड (एकदिशीय प्रवाह)",
      "title_en": "Lindeman 10% Energy Transfer Pyramid (Unidirectional Flow)",
      "caption_hi": "प्रत्येक अगले पोषी स्तर पर केवल 10% ऊर्जा स्थानांतरित होती है तथा 90% ऊष्मा व जैविक क्रियाओं में व्यय होती है।",
      "caption_en": "Only 10% of energy moves up to the next trophic level while 90% is dissipated as heat and life processes.",
      "viewBox": "0 0 640 270",
      "elements": [
        {
          "kind": "polygon",
          "points": "120,240 520,240 475,188 165,188",
          "fill": "#D1FAE5",
          "stroke": "#059669",
          "strokeWidth": 2.5
        },
        {
          "kind": "polygon",
          "points": "165,184 475,184 430,132 210,132",
          "fill": "#DBEAFE",
          "stroke": "#1E3A8A",
          "strokeWidth": 2.5
        },
        {
          "kind": "polygon",
          "points": "210,128 430,128 385,76 255,76",
          "fill": "#FEF3C7",
          "stroke": "#D97706",
          "strokeWidth": 2.5
        },
        {
          "kind": "polygon",
          "points": "255,72 385,72 320,20",
          "fill": "#FEE2E2",
          "stroke": "#DC2626",
          "strokeWidth": 2.5
        },
        {
          "kind": "arrow",
          "x1": 95,
          "y1": 230,
          "x2": 95,
          "y2": 35,
          "stroke": "#1E3A8A",
          "strokeWidth": 3
        },
        {
          "kind": "label",
          "x": 320,
          "y": 218,
          "text_hi": "T1: उत्पादक (घास/पौधे) — 10,000 J",
          "text_en": "T1: Producers (Plants) — 10,000 J",
          "fill": "#065F46",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 320,
          "y": 162,
          "text_hi": "T2: प्राथमिक उपभोक्ता (टिड्डा) — 1,000 J",
          "text_en": "T2: Primary Consumer (Deer/Insect) — 1,000 J",
          "fill": "#1E3A8A",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 320,
          "y": 106,
          "text_hi": "T3: द्वितीयक (मेंढक) — 100 J",
          "text_en": "T3: Secondary (Frog) — 100 J",
          "fill": "#92400E",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 320,
          "y": 58,
          "text_hi": "T4: तृतीयक (साँप) — 10 J",
          "text_en": "T4: Tertiary (Snake) — 10 J",
          "fill": "#991B1B",
          "fontSize": 11,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 52,
          "y": 136,
          "text_hi": "एकदिशीय 10%",
          "text_en": "10% Upward",
          "fill": "#1E3A8A",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        }
      ]
    },
    "concept_md_hi": "### ऊर्जा प्रवाह के 3 स्वर्णिम नियम (BSEB मास्टर तथ्य)\n1. **1% सूर्य अवशोषण:** हरे पौधे सूर्य के कुल प्रकाश का लगभग **$1\\%$** भाग ही प्रकाश संश्लेषण द्वारा खाद्य ऊर्जा में बदलते हैं।\n2. **लिंडमान का 10% नियम:** एक पोषी स्तर से अगले पोषी स्तर में औसत रूप से केवल **$10\\%$** ऊर्जा पहुँचती है:\n$$E_{n+1} = 0.1 \\times E_n$$\n3. **एकदिशीय प्रवाह (Unidirectional Flow):** ऊर्जा का प्रवाह सदैव **एकदिशीय** होता है — पौधों द्वारा ग्रहण सौर ऊर्जा वापस सूर्य को नहीं लौट सकती और शाकाहारी की ऊर्जा वापस पौधों को नहीं मिलती।\n\n### हल उदाहरण (BSEB PYQ न्यूमेरिकल)\nआहार श्रृंखला: $\\text{Grass} \\to \\text{Deer} \\to \\text{Lion}$ में यदि शेर ($T_3$) के पास $100\\text{ J}$ ऊर्जा है, तो हिरण ($T_2$) व घास ($T_1$) के पास कितनी ऊर्जा थी?\n- हिरण ($T_2$) $= 100 \\times 10 = 1,000\\text{ J}$\n- घास ($T_1$) $= 1,000 \\times 10 = 10,000\\text{ J}$!",
    "concept_md_en": "### 3 Golden Laws of Energy Flow\n1. **1% Solar Capture:** Green plants trap only about **$1\\%$** of incident sunlight energy as food energy.\n2. **Lindeman 10% Law:** Only **$10\\%$** of energy passes from one trophic level to the next:\n$$E_{n+1} = 0.1 \\times E_n$$\n3. **Unidirectional Flow:** Energy always flows in **one direction** — energy captured by autotrophs never returns to the Sun, nor does herbivore energy return to plants.\n\n### Worked Numerical (BSEB PYQ)\nIn $\\text{Grass} \\to \\text{Deer} \\to \\text{Lion}$, if the Lion ($T_3$) has $100\\text{ J}$ energy, how much did the Deer and Grass hold?\n- Deer ($T_2$) $= 100 \\times 10 = 1,000\\text{ J}$\n- Grass ($T_1$) $= 1,000 \\times 10 = 10,000\\text{ J}$!",
    "exam_tip_hi": "गारंटीड BSEB MCQ: \"किसी आहार श्रृंखला में ऊर्जा का प्रवाह होता है?\" → **एकदिशीय (Unidirectional)**! और \"एक पोषी स्तर से दूसरे में कितनी ऊर्जा जाती है?\" → **10%**।",
    "exam_tip_en": "Guaranteed BSEB MCQs: Energy flow in an ecosystem is **Unidirectional**; transfer between consecutive trophic levels is **10%**.",
    "glossary_terms": [
      {
        "term_hi": "पोषी स्तर",
        "term_en": "Trophic Level",
        "pronunciation_hi": "ट्रॉफिक लेवल",
        "definition_hi": "आहार श्रृंखला का प्रत्येक चरण जहाँ भोजन या ऊर्जा का स्थानांतरण होता है ($T_1, T_2, T_3, T_4$)।",
        "definition_en": "Each step or level in a food chain where transfer of food energy occurs ($T_1$ to $T_4$)."
      },
      {
        "term_hi": "10% ऊर्जा नियम",
        "term_en": "10% Energy Law",
        "pronunciation_hi": "टेन परसेंट लॉ",
        "definition_hi": "लिंडमान का नियम कि एक पोषी स्तर से अगले स्तर तक केवल 10% जैव-ऊर्जा पहुँचती है।",
        "definition_en": "Lindeman law stating only 10% of available energy transfers from one trophic level to the next."
      }
    ],
    "quick_check": {
      "q_hi": "यदि पौधों ($T_1$) में $20,000\\text{ J}$ ऊर्जा उपलब्ध है, तो तृतीय पोषी स्तर ($T_3$) के मांसाहारी को कितनी ऊर्जा मिलेगी?",
      "q_en": "If plants ($T_1$) have $20,000\\text{ J}$ of energy, how much energy reaches the third trophic level ($T_3$)?",
      "answer_hi": "$T_2 = 2,000\\text{ J}$, और $T_3 = 200\\text{ J}$ ऊर्जा प्राप्त होगी।",
      "answer_en": "$T_2 = 2,000\\text{ J}$, and $T_3 = 200\\text{ J}$ reaches the third trophic level."
    }
  },
  {
    "id": "sci15-sec3",
    "order": 3,
    "heading_hi": "3. आहार श्रृंखला बनाम आहार जाल तथा जैव आवर्धन (Biological Magnification)",
    "heading_en": "3. Food Chain vs Food Web & Biological Magnification",
    "analogy_hi": "मान लीजिए खेतों में फसल बचाने के लिए DDT या रासायनिक कीटनाशक छिड़का गया। बारिश से वह नदी में गया — छोटे शैवाल में थोड़ा ज़हर, मछली ने सैकड़ों शैवाल खाए तो मछली में 10 गुना ज़हर, और मनुष्य ने कई मछलियाँ या अनाज खाया तो **शीर्ष उपभोक्ता (मनुष्य)** के शरीर में वह ज़हर सबसे अधिक मात्रा में जमा हो जाता है! यही **जैव आवर्धन** है!",
    "analogy_en": "Suppose chemical pesticides like DDT are sprayed on crops and wash into rivers: algae absorb traces, fish eat hundreds of algae concentrating the toxin 10x, and humans eating fish or grain accumulate the **highest concentration of toxins** at the top of the food chain! That is **Biological Magnification**!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "आहार श्रृंखला (Food Chain) बनाम आहार जाल (Food Web)",
      "title_en": "Food Chain vs Food Web — Key Differences",
      "headers_hi": [
        "विशेषता",
        "आहार श्रृंखला (Food Chain)",
        "आहार जाल (Food Web)"
      ],
      "headers_en": [
        "Feature",
        "Food Chain",
        "Food Web"
      ],
      "rows": [
        {
          "cells_hi": [
            "संरचना",
            "जीवों का एक सीधा रैखिक क्रम (घास -> हिरण -> शेर)",
            "अनेक परस्पर जुड़ी आहार श्रृंखलाओं का शाखान्वित जाल"
          ],
          "cells_en": [
            "Structure",
            "Single linear sequence (Grass -> Deer -> Lion)",
            "Interconnected branching network of many food chains"
          ]
        },
        {
          "cells_hi": [
            "भोजन विकल्प",
            "प्रत्येक जीव एक निश्चित स्तर से भोजन पाता है",
            "जीवों के पास भोजन के अनेक वैकल्पिक स्रोत होते हैं"
          ],
          "cells_en": [
            "Food Options",
            "Each organism feeds at one fixed step",
            "Organisms have multiple alternative food sources"
          ]
        },
        {
          "cells_hi": [
            "पारितंत्र स्थिरता",
            "एक कड़ी टूटने पर पूरी श्रृंखला संकट में आ जाती है",
            "पारितंत्र अधिक स्थिर व संतुलित रहता है"
          ],
          "cells_en": [
            "Ecosystem Stability",
            "Removal of one link disrupts the whole chain",
            "Provides high ecological stability and balance"
          ]
        }
      ]
    },
    "concept_md_hi": "### जैव आवर्धन (Biological Magnification — BSEB 2M PYQ)\n- **परिभाषा:** जब फसलों पर छिड़के गए **अजैव निम्नीकरणीय विषैले रसायन** (जैसे DDT, कीटनाशक, भारी धातुएँ) जल व मृदा से पौधों में पहुँचते हैं, तो आहार श्रृंखला के **प्रत्येक ऊपरी पोषी स्तर पर इनकी सांद्रता उत्तरोत्तर बढ़ती जाती है**। इस परिघटना को **जैव आवर्धन** कहते हैं।\n- **सर्वाधिक प्रभाव किस पर?** चूँकि **मनुष्य** किसी भी आहार श्रृंखला में **शीर्षस्थ स्तर (Top Consumer)** पर है, अतः हमारे शरीर में इन रसायनों का संचय **सर्वाधिक** होता है — धोने से भी अनाज, फल, सब्ज़ी व दूध के भीतर समाए रसायन पूरी तरह नहीं हटते।\n- **पारिस्थितिक असंतुलन:** यदि किसी एक पोषी स्तर के सभी जीव (जैसे सभी हिरण या सभी मेंढक) समाप्त कर दिए जाएँ, तो निचले स्तर की आबादी अनियंत्रित बढ़ जाएगी और ऊपरी स्तर के जीव भूख से मर जाएँगे।",
    "concept_md_en": "### Biological Magnification (BSEB 2M PYQ)\n- **Definition:** Progressive increase in the concentration of **non-biodegradable toxic chemicals** (such as pesticides, DDT, heavy metals) at **each successive higher trophic level** of a food chain.\n- **Who Suffers Most?** Because **humans** occupy the **top level** in most food chains, maximum concentration of these harmful chemicals accumulates inside human bodies — mere washing cannot remove pesticides absorbed internally by grains and vegetables.\n- **Impact of Removing One Trophic Level:** Eliminating all organisms at one level causes unchecked overpopulation of the lower level and starvation/extinction of the upper level.",
    "exam_tip_hi": "BSEB MCQ: \"आहार श्रृंखला में सबसे अधिक हानिकारक रसायन (जैव आवर्धन) किस पोषी स्तर में संचित होते हैं?\" → **शीर्षस्थ उपभोक्ता (मनुष्य)** में!",
    "exam_tip_en": "BSEB MCQ: Highest concentration of pesticides via biomagnification occurs in the **top trophic level (humans)**!",
    "glossary_terms": [
      {
        "term_hi": "जैव आवर्धन",
        "term_en": "Biological Magnification",
        "pronunciation_hi": "बायोलॉजिकल मैग्निफिकेशन",
        "definition_hi": "आहार श्रृंखला के प्रत्येक बढ़ते पोषी स्तर पर अजैव निम्नीकरणीय विषैले रसायनों की सांद्रता में वृद्धि।",
        "definition_en": "Progressive accumulation of non-biodegradable toxins at higher trophic levels of a food chain."
      },
      {
        "term_hi": "आहार जाल",
        "term_en": "Food Web",
        "pronunciation_hi": "फूड वेब",
        "definition_hi": "पारितंत्र में अनेक आहार श्रृंखलाओं के आपसी जुड़ाव से बना जटिल पोषण नेटवर्क।",
        "definition_en": "Complex interconnected network of multiple food chains operating within an ecosystem."
      }
    ],
    "quick_check": {
      "q_hi": "आहार श्रृंखला घास → बकरी → मानव में मानव किस पोषी स्तर पर है और जैव आवर्धन सबसे अधिक किसमें होगा?",
      "q_en": "In the food chain Grass -> Goat -> Human, which trophic level is Human and who suffers highest biomagnification?",
      "answer_hi": "मानव **तृतीय पोषी स्तर ($T_3$)** पर है तथा शीर्ष उपभोक्ता होने से **मानव** में जैव आवर्धन सर्वाधिक होगा।",
      "answer_en": "Human occupies the **third trophic level ($T_3$)** and suffers the highest biomagnification."
    }
  },
  {
    "id": "sci15-sec4",
    "order": 4,
    "heading_hi": "4. ओजोन परत (O3), CFC अपक्षय और जैव/अजैव निम्नीकरणीय कचरा प्रबंधन",
    "heading_en": "4. Ozone Layer (O3), CFC Depletion & Biodegradable Waste Management",
    "analogy_hi": "पृथ्वी से 20–30 km ऊपर समतापमंडल में **ओजोन ($\\text{O}_3$)** की परत हमारी धरती के लिए एक विशाल **धूप के चश्मे / छतरी** का काम करती है! यह सूर्य की घातक **पराबैंगनी (UV) किरणों** को रोककर हमें त्वचा कैंसर से बचाती है। पर पुराने फ्रिज और AC से निकलने वाली **CFC गैस** इस छतरी में छेद कर रही है!",
    "analogy_en": "High in the stratosphere, the **Ozone ($\\text{O}_3$) layer** acts like a giant invisible **umbrella** shielding Earth from deadly **ultraviolet (UV)** rays that cause skin cancer! However, **CFC gases** from old refrigerators and aerosol sprays began punching holes in this protective shield!",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "ओजोन (O3) निर्माण, CFC अपक्षय एवं UNEP वैश्विक बचाव चक्र",
      "title_en": "Ozone (O3) Formation, CFC Depletion & UNEP 1987 Protection",
      "direction": "LR",
      "steps": [
        {
          "id": "oz1",
          "label_hi": "1. UV किरणों से O2 विखंडन",
          "label_en": "1. UV Splits O2",
          "detail_hi": "O2 --(UV)--> O + O (स्वतंत्र ऑक्सीजन परमाणु)",
          "detail_en": "O2 --(UV)--> O + O (free oxygen atoms)",
          "accent": "indigo"
        },
        {
          "id": "oz2",
          "label_hi": "2. ओजोन परत (O3) निर्माण",
          "label_en": "2. Ozone (O3) Formed",
          "detail_hi": "O + O2 -> O3 (UV रोककर त्वचा कैंसर से बचाव)",
          "detail_en": "O + O2 -> O3 (blocks UV, prevents skin cancer)",
          "accent": "emerald"
        },
        {
          "id": "oz3",
          "label_hi": "3. CFC द्वारा अपक्षय",
          "label_en": "3. Depletion by CFCs",
          "detail_hi": "रेफ्रिजरेटर, AC व अग्निशमन से निकला क्लोरोफ्लोरोकार्बन",
          "detail_en": "Chlorofluorocarbons from fridges & extinguishers",
          "accent": "amber"
        },
        {
          "id": "oz4",
          "label_hi": "4. UNEP 1987 समझौता",
          "label_en": "4. UNEP 1987 Protocol",
          "detail_hi": "CFC उत्पादन को 1986 के स्तर पर सीमित व CFC-मुक्त फ्रिज अनिवार्य",
          "detail_en": "Froze CFC output at 1986 levels & mandated CFC-free fridges",
          "accent": "slate"
        }
      ],
      "edges": [
        {
          "from": "oz1",
          "to": "oz2",
          "label_hi": "संयोजन",
          "label_en": "Combines"
        },
        {
          "from": "oz2",
          "to": "oz3",
          "label_hi": "क्षति",
          "label_en": "Damaged by"
        },
        {
          "from": "oz3",
          "to": "oz4",
          "label_hi": "समाधान",
          "label_en": "Solved by"
        }
      ]
    },
    "concept_md_hi": "### ओजोन ($\\text{O}_3$) का निर्माण व महत्व (BSEB 2M PYQ)\n- ओजोन के एक अणु में ऑक्सीजन के **3 परमाणु** होते हैं। भूतल पर यह घातक विष है, किंतु वायुमंडल के ऊपरी स्तर (समतापमंडल) में यह सूर्य से आने वाली **पराबैंगनी (UV) विकिरण** को अवशोषित कर पृथ्वी पर जीवन की रक्षा करती है।\n- **रासायनिक समीकरण:**\n$$\\text{O}_2 \\xrightarrow{\\text{UV}} \\text{O} + \\text{O}, \\qquad \\text{O} + \\text{O}_2 \\longrightarrow \\text{O}_3$$\n- **ओजोन अपक्षय का कारण:** 1980 के दशक में **क्लोरोफ्लोरोकार्बन (CFC)** के कारण ओजोन परत पतली होने लगी। **1987** में **संयुक्त राष्ट्र पर्यावरण कार्यक्रम (UNEP)** ने CFC उत्पादन को 1986 के स्तर पर सीमित करने की सर्वानुमति बनाई।\n\n### जैव निम्नीकरणीय बनाम अजैव निम्नीकरणीय कचरा\n- **जैव निम्नीकरणीय (Biodegradable):** सूक्ष्मजीवों के विशिष्ट एंज़ाइम द्वारा सरल पदार्थों में टूट जाते हैं — जैसे सब्ज़ी के छिलके, कागज़, लकड़ी, सूती कपड़ा, गोबर।\n- **अजैव निम्नीकरणीय (Non-biodegradable):** एंज़ाइम अपनी क्रिया में **विशिष्ट** होते हैं, इसलिए वे प्लास्टिक, पॉलीथीन, काँच व DDT को नहीं तोड़ सकते! ये सैकड़ों वर्षों तक मृदा व जल प्रदूषित करते हैं।\n- **कचरा निपटान के उपाय:** गीला कचरा (हरा कूड़ेदान — कम्पोस्ट खाद) व सूखा कचरा (नीला कूड़ेदान — पुनर्चक्रण) अलग करें; प्लास्टिक की जगह **कुल्हड़ / कागज़ के कप / कपड़े के थैले** अपनाएँ।",
    "concept_md_en": "### Ozone ($\\text{O}_3$) Formation & Protection (BSEB 2M PYQ)\n- Each ozone molecule has **3 oxygen atoms**. Deadly poison at ground level, yet in the upper stratosphere it absorbs harmful **ultraviolet (UV)** radiation that causes skin cancer and cataracts.\n- **Chemical Equations:**\n$$\\text{O}_2 \\xrightarrow{\\text{UV}} \\text{O} + \\text{O}, \\qquad \\text{O} + \\text{O}_2 \\longrightarrow \\text{O}_3$$\n- **Depletion & UNEP 1987:** **Chlorofluorocarbons (CFCs)** used in refrigerants and fire extinguishers severely thinned the ozone layer in the 1980s. In **1987**, **UNEP** forged a global agreement to freeze CFC production at 1986 levels.\n\n### Biodegradable vs Non-Biodegradable Waste\n- **Biodegradable:** Broken down by microbial enzymes (peels, paper, cotton, cow dung).\n- **Non-Biodegradable:** Enzymes are **specific** in action and cannot break down plastics, polythene, glass, or DDT — so they persist in soil and water for centuries.\n- **Waste Management:** Separate wet waste (green bin -> compost) and dry waste (blue bin -> recycling); replace single-use plastics with paper cups and cloth bags.",
    "exam_tip_hi": "BSEB के 3 सुपर-हॉट MCQ: (1) ओजोन के एक अणु में ऑक्सीजन के परमाणु = **3**, (2) ओजोन अपक्षय का मुख्य कारण = **CFC (क्लोरोफ्लोरोकार्बन)**, (3) ओजोन किससे बचाती है = **पराबैंगनी (UV) किरणों** से!",
    "exam_tip_en": "3 Super-Hot BSEB MCQs: Oxygen atoms in 1 ozone molecule = **3**; Main ozone depleter = **CFC**; Shield against = **UV radiation**!",
    "glossary_terms": [
      {
        "term_hi": "ओजोन परत",
        "term_en": "Ozone Layer",
        "pronunciation_hi": "ओज़ोन लेयर",
        "definition_hi": "समतापमंडल में स्थित $\\text{O}_3$ गैस की सुरक्षात्मक परत जो सूर्य की पराबैंगनी (UV) किरणों को रोकती है।",
        "definition_en": "Protective stratospheric layer of $\\text{O}_3$ gas absorbing harmful solar UV radiation."
      },
      {
        "term_hi": "जैव निम्नीकरणीय पदार्थ",
        "term_en": "Biodegradable Substances",
        "pronunciation_hi": "बायोडिग्रेडेबल सब्सटैंसेज़",
        "definition_hi": "वे अपशिष्ट पदार्थ जो जीवाणुओं व कवकों के एंज़ाइमों द्वारा प्राकृतिक रूप से अपघटित हो जाते हैं।",
        "definition_en": "Waste materials that are naturally decomposed into harmless substances by microbial enzymes."
      }
    ],
    "quick_check": {
      "q_hi": "क्या कारण है कि कुछ पदार्थ जैव निम्नीकरणीय होते हैं और कुछ (जैसे प्लास्टिक) अजैव निम्नीकरणीय?",
      "q_en": "Why are some substances biodegradable while others like plastics are non-biodegradable?",
      "answer_hi": "सूक्ष्मजीवों के **एंज़ाइम अपनी क्रिया में विशिष्ट (Specific)** होते हैं — वे प्राकृतिक जैव पदार्थों को तोड़ सकते हैं, पर मानव-निर्मित प्लास्टिक के रासायनिक बंधों को नहीं तोड़ पाते।",
      "answer_en": "Microbial **enzymes are specific in their action** — they break down natural organic matter but cannot digest synthetic plastics."
    }
  },
  {
    "id": "sci15-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (NCERT/SCERT बिहार) के संपूर्ण अभ्यास प्रश्नोत्तर",
    "heading_en": "5. Complete Textbook (NCERT/SCERT Bihar) Exercise Solutions",
    "analogy_hi": "अध्याय 15 के पाठ्यपुस्तक अभ्यास के सभी 9 प्रश्न (Q1 से Q9) हर बोर्ड परीक्षा के सीधे आधार हैं — सभी सटीक उत्तर नीचे दिए गए हैं।",
    "analogy_en": "All 9 textbook exercise questions (Q1 to Q9) of Chapter 15 are direct BSEB board favourites — review every complete answer below.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "अध्याय 15 पाठ्यपुस्तक अभ्यास — संपूर्ण उत्तर सारणी",
      "title_en": "Chapter 15 Textbook Exercise — Complete Solutions Table",
      "headers_hi": [
        "अभ्यास प्रश्न",
        "सटीक बोर्ड उत्तर"
      ],
      "headers_en": [
        "Exercise Q.",
        "Exact Board Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "Q1: किस समूह में केवल जैव निम्नीकरणीय पदार्थ हैं?",
            "(a) घास, पुष्प तथा चमड़ा; (c) फलों के छिलके, केक एवं नींबू का रस; (d) केक, लकड़ी एवं घास (प्लास्टिक वाला समूह नहीं)।"
          ],
          "cells_en": [
            "Q1: Which groups contain ONLY biodegradable items?",
            "Grass/flowers/leather, fruit-peels/cake/lime-juice, and cake/wood/grass (excluding plastic)."
          ]
        },
        {
          "cells_hi": [
            "Q2: निम्नलिखित में से कौन आहार श्रृंखला का निर्माण करते हैं?",
            "घास, बकरी तथा मानव (उत्पादक -> शाकाहारी -> उपभोक्ता)।"
          ],
          "cells_en": [
            "Q2: Which of the following constitute a valid food chain?",
            "Grass, goat, and human (Producer -> Herbivore -> Consumer)."
          ]
        },
        {
          "cells_hi": [
            "Q3: निम्नलिखित में कौन पर्यावरण-मित्र व्यवहार कहलाते हैं?",
            "उपरोक्त सभी — कपड़े का थैला ले जाना, अनावश्यक बल्ब-पंखे बंद करना व पैदल विद्यालय जाना।"
          ],
          "cells_en": [
            "Q3: Which are environment-friendly practices?",
            "All of the above — cloth bags, switching off unused lights/fans, walking to school."
          ]
        },
        {
          "cells_hi": [
            "Q4: क्या होगा यदि हम एक पोषी स्तर के सभी जीवों को समाप्त कर दें?",
            "निचले स्तर की संख्या अनियंत्रित बढ़ेगी और ऊपरी स्तर के जीव भोजन के अभाव में मर जाएँगे -> पारितंत्र असंतुलित होगा।"
          ],
          "cells_en": [
            "Q4: What happens if we kill all organisms in one trophic level?",
            "Lower trophic level overpopulates while upper level starves -> ecological collapse."
          ]
        },
        {
          "cells_hi": [
            "Q6: जैविक आवर्धन क्या है? क्या इसके स्तर भिन्न-भिन्न होते हैं?",
            "प्रत्येक बढ़ते पोषी स्तर पर विषैले रसायनों की सांद्रता बढ़ना; हाँ, शीर्ष स्तर (मनुष्य) पर यह सर्वाधिक होती है।"
          ],
          "cells_en": [
            "Q6: What is biological magnification? Does its level vary across levels?",
            "Increasing toxin concentration up a food chain; yes, it is highest at the top level (humans)."
          ]
        },
        {
          "cells_hi": [
            "Q7–Q9: अजैव निम्नीकरणीय कचरे की समस्या व ओजोन क्षति चिंता का विषय क्यों?",
            "प्लास्टिक से जल-मृदा प्रदूषण व नालियाँ जाम; ओजोन क्षति से UV किरणें त्वचा कैंसर व मोतियाबिंद करती हैं।"
          ],
          "cells_en": [
            "Q7-Q9: Non-biodegradable waste problems & why ozone depletion worries us?",
            "Plastics clog drains & pollute soil/water; ozone thinning lets UV cause skin cancer & cataracts."
          ]
        }
      ]
    },
    "concept_md_hi": "### प्रमुख वर्णनात्मक अभ्यास प्रश्नों के बिंदुवार उत्तर\n\n**प्रश्न 7:** हमारे द्वारा उत्पादित अजैव निम्नीकरणीय कचरे से कौन-सी समस्याएँ उत्पन्न होती हैं?\n1. नालियों व सीवर का जाम होना जिससे गंदा पानी फैलता है।\n2. मृदा की उर्वरता नष्ट होना तथा भूजल संचयन बाधित होना।\n3. गाय-भैंस जैसे पशुओं द्वारा पॉलीथीन निगलने से उनकी मृत्यु।\n4. जैव आवर्धन द्वारा मानव स्वास्थ्य पर गंभीर दुष्प्रभाव।\n\n**प्रश्न 8:** यदि हमारे द्वारा उत्पादित सारा कचरा जैव निम्नीकरणीय हो, तो क्या पर्यावरण पर कोई प्रभाव नहीं पड़ेगा?\n- प्रभाव तब भी पड़ेगा! अत्यधिक मात्रा में जैव कचरा एक साथ जमा होने पर अपघटन धीमा होगा, दुर्गंध फैलेगी, मक्खी-मच्छर पनपेंगे और हैजा-डेंगू जैसे रोग फैलेंगे। अतः कचरे का सही प्रबंधन (कम्पोस्टिंग) आवश्यक है।",
    "concept_md_en": "### Detailed Answers to Key Descriptive Textbook Questions\n\n**Q7:** Problems caused by non-biodegradable wastes we generate:\n1. Clogging of drains and urban flooding.\n2. Loss of soil fertility and reduced groundwater recharge.\n3. Stray cattle swallowing polythene bags and dying.\n4. Entry into food chains causing biological magnification.\n\n**Q8:** If all waste were biodegradable, would it have zero impact on the environment?\n- No! Huge unmanaged piles of biodegradable waste still emit foul odour, release methane, and breed flies/mosquitoes spreading cholera and dengue. Proper composting is still necessary.",
    "exam_tip_hi": "पाठ्यपुस्तक Q2 (\"घास, बकरी तथा मानव\") बिहार बोर्ड मैट्रिक में कम से कम 5 बार ज्यों का त्यों MCQ बनकर आ चुका है!",
    "exam_tip_en": "Textbook Q2 (\"Grass, goat, and human\") has appeared verbatim in BSEB Matric MCQs at least 5 times!",
    "glossary_terms": [
      {
        "term_hi": "पराबैंगनी विकिरण (UV)",
        "term_en": "Ultraviolet Radiation (UV)",
        "pronunciation_hi": "अल्ट्रावायलेट रेडिएशन",
        "definition_hi": "सूर्य से आने वाली उच्च-ऊर्जा अदृश्य किरणें जो त्वचा कैंसर का कारण बनती हैं और ओजोन द्वारा रोकी जाती हैं।",
        "definition_en": "High-energy invisible solar rays blocked by ozone that otherwise cause skin cancer."
      },
      {
        "term_hi": "CFC (क्लोरोफ्लोरोकार्बन)",
        "term_en": "Chlorofluorocarbons (CFCs)",
        "pronunciation_hi": "क्लोरोफ्लोरोकार्बन",
        "definition_hi": "प्रशीतकों (फ्रिज/AC) व अग्निशमन में प्रयुक्त रसायन जो समतापमंडल की ओजोन परत को नष्ट करता है।",
        "definition_en": "Synthetic chemicals used in refrigerants and aerosols that deplete the stratospheric ozone layer."
      }
    ],
    "quick_check": {
      "q_hi": "ओजोन परत की क्षति को कम करने के लिए 1987 में किस अंतर्राष्ट्रीय संस्था ने समझौता कराया था?",
      "q_en": "Which international organisation forged the 1987 agreement to freeze CFC production?",
      "answer_hi": "**संयुक्त राष्ट्र पर्यावरण कार्यक्रम (UNEP — United Nations Environment Programme)** ने।",
      "answer_en": "**UNEP (United Nations Environment Programme)**."
    }
  },
  {
    "id": "sci15-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड विगत वर्षों के प्रश्न (BSEB PYQ 2018–2025 मास्टर बैंक)",
    "heading_en": "6. Bihar Board Previous Years Questions (BSEB PYQ 2018–2025 Master Bank)",
    "analogy_hi": "हमारा पर्यावरण अध्याय से हर वर्ष 4 अंक अत्यंत सरलता से मिलते हैं — ओजोन ($\\text{O}_3$), CFC, एकदिशीय ऊर्जा प्रवाह, 10% नियम तथा जैव निम्नीकरणीय कचरा इसके महा-दोहराए गए टॉपिक हैं।",
    "analogy_en": "Our Environment yields 4 effortless marks every year — Ozone ($\\text{O}_3$), CFC, unidirectional energy flow, 10% law, and biodegradable waste are its top repeated themes.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB 2018–2025 महा-दोहराए गए प्रश्न (हमारा पर्यावरण PYQ)",
      "title_en": "BSEB 2018–2025 Most Repeated Questions (Our Environment PYQ)",
      "headers_hi": [
        "वर्ष व प्रकार",
        "पूछा गया प्रश्न",
        "सटीक उत्तर"
      ],
      "headers_en": [
        "Year & Type",
        "Asked Question",
        "Exact Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "2018, 2020, 2023, 2025 (MCQ)",
            "ओजोन के एक अणु में ऑक्सीजन के कितने परमाणु होते हैं?",
            "3 परमाणु (रासायनिक सूत्र O3)।"
          ],
          "cells_en": [
            "2018, 2020, 2023, 2025 (MCQ)",
            "How many oxygen atoms are in one molecule of ozone?",
            "3 atoms (chemical formula O3)."
          ]
        },
        {
          "cells_hi": [
            "2019, 2021, 2024 (MCQ)",
            "पारितंत्र में ऊर्जा का प्रवाह कैसा होता है?",
            "एकदिशीय (Unidirectional) — प्रत्येक चरण में 10% स्थानांतरण।"
          ],
          "cells_en": [
            "2019, 2021, 2024 (MCQ)",
            "How does energy flow in an ecosystem?",
            "Unidirectional — with 10% transfer per trophic level."
          ]
        },
        {
          "cells_hi": [
            "2019, 2022, 2024 (MCQ)",
            "निम्न में कौन आहार श्रृंखला का निर्माण करता है?",
            "घास -> बकरी -> मानव (या घास -> हिरण -> बाघ)।"
          ],
          "cells_en": [
            "2019, 2022, 2024 (MCQ)",
            "Which sequence forms a valid food chain?",
            "Grass -> Goat -> Human (or Grass -> Deer -> Tiger)."
          ]
        },
        {
          "cells_hi": [
            "2020, 2023, 2025 (MCQ)",
            "हरे पौधे पारितंत्र में क्या कहलाते हैं?",
            "उत्पादक (Producers / स्वपोषी)।"
          ],
          "cells_en": [
            "2020, 2023, 2025 (MCQ)",
            "What are green plants called in an ecosystem?",
            "Producers (Autotrophs)."
          ]
        },
        {
          "cells_hi": [
            "2019, 2022, 2024 (2M)",
            "ओजोन परत क्या है? इसके अपक्षय के कारण व हानियाँ लिखें।",
            "समतापमंडल में O3 की रक्षात्मक परत; CFC से क्षति; UV से त्वचा कैंसर।"
          ],
          "cells_en": [
            "2019, 2022, 2024 (2M)",
            "What is the ozone layer? State causes & harms of its depletion.",
            "Stratospheric O3 shield; depleted by CFCs; UV rays cause skin cancer."
          ]
        },
        {
          "cells_hi": [
            "2021, 2023, 2025 (2M)",
            "पारितंत्र में अपमार्जकों (अपघटकों) की क्या भूमिका है?",
            "मृत जीव-कचरे की सफाई तथा सरल खनिजों का मृदा में पुनर्चक्रण।"
          ],
          "cells_en": [
            "2021, 2023, 2025 (2M)",
            "What is the role of decomposers in an ecosystem?",
            "Natural cleansing of dead remains & recycling nutrients into soil."
          ]
        }
      ]
    },
    "concept_md_hi": "### बिहार बोर्ड में पूरे 4/4 अंक सुनिश्चित करने के 3 मंत्र\n1. **ओजोन समीकरण लिखें:** 2-अंकीय प्रश्न में $\\text{O}_2 \\xrightarrow{\\text{UV}} \\text{O} + \\text{O}$ तथा $\\text{O} + \\text{O}_2 \\to \\text{O}_3$ लिखते ही परीक्षक पूरे अंक देते हैं।\n2. **पोषी स्तर गिनती:** प्रथम पोषी स्तर ($T_1$) सदैव **उत्पादक (हरे पौधे)**, द्वितीय ($T_2$) **शाकाहारी (प्राथमिक उपभोक्ता)**, तृतीय ($T_3$) **छोटे मांसाहारी (द्वितीयक उपभोक्ता)**, चतुर्थ ($T_4$) **शीर्ष मांसाहारी (तृतीयक उपभोक्ता)**!\n3. **CFC का पूरा नाम:** Chlorofluorocarbon (क्लोरोफ्लोरोकार्बन) शुद्ध वर्तनी में याद रखें।",
    "concept_md_en": "### 3 Mantras for Full 4/4 Marks in BSEB\n1. **Write Ozone Equations:** Including $\\text{O}_2 \\xrightarrow{\\text{UV}} \\text{O} + \\text{O}$ and $\\text{O} + \\text{O}_2 \\to \\text{O}_3$ guarantees full credit.\n2. **Trophic Level Numbering:** $T_1$ = Producers, $T_2$ = Herbivores (Primary consumers), $T_3$ = Secondary consumers, $T_4$ = Tertiary/Top consumers.\n3. **Full Form:** Memorise **CFC = Chlorofluorocarbon** and **UNEP = United Nations Environment Programme**.",
    "exam_tip_hi": "याद रखें: \"प्राथमिक उपभोक्ता\" = शाकाहारी ($T_2$), जबकि \"प्रथम पोषी स्तर\" = उत्पादक हरे पौधे ($T_1$)! इस छोटे शब्द-अंतर से छात्र अक्सर 1 अंक गँवाते हैं — आप कभी न गँवाएँ!",
    "exam_tip_en": "Watch the wording trap: **First trophic level ($T_1$)** = Producers (plants), whereas **Primary consumers ($T_2$)** = Herbivores!",
    "glossary_terms": [
      {
        "term_hi": "उत्पादक",
        "term_en": "Producers",
        "pronunciation_hi": "प्रोड्यूसर्स",
        "definition_hi": "हरे पौधे एवं नील-हरित शैवाल जो प्रकाश संश्लेषण द्वारा सूर्य ऊर्जा से भोजन बनाते हैं।",
        "definition_en": "Green plants and blue-green algae that synthesise food using sunlight via photosynthesis."
      },
      {
        "term_hi": "प्राथमिक उपभोक्ता",
        "term_en": "Primary Consumers",
        "pronunciation_hi": "प्राइमरी कंज्यूमर्स",
        "definition_hi": "सीधे उत्पादकों (हरे पौधों) को खाने वाले शाकाहारी जीव (द्वितीय पोषी स्तर $T_2$)।",
        "definition_en": "Herbivores feeding directly on producers, occupying the second trophic level ($T_2$)."
      }
    ],
    "quick_check": {
      "q_hi": "हरे पौधे सूर्य की प्रकाश ऊर्जा का लगभग कितने प्रतिशत भाग खाद्य ऊर्जा में रूपांतरित करते हैं?",
      "q_en": "Approximately what percentage of incident solar energy do green plants convert into food energy?",
      "answer_hi": "लगभग **$1\\%$** भाग (जबकि एक पोषी स्तर से दूसरे में $10\\%$ ऊर्जा जाती है)।",
      "answer_en": "Approximately **$1\\%$** (whereas $10\\%$ transfers from one trophic level to the next)."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [
    {
      "latex": "E_{n+1} = 0.1 \\times E_n",
      "label_hi": "लिंडमान का 10% ऊर्जा स्थानांतरण नियम",
      "label_en": "Lindeman 10% Energy Transfer Law",
      "when_to_use_hi": "एक पोषी स्तर से अगले पोषी स्तर में उपलब्ध ऊर्जा गणना हेतु",
      "when_to_use_en": "Computing energy reaching the next trophic level in a food chain"
    }
  ],
  "key_dates_or_facts": [
    {
      "tag": "1% & 10%",
      "fact_hi": "पौधे सौर ऊर्जा का 1% ग्रहण करते हैं; अगले पोषी स्तर में केवल 10% ऊर्जा जाती है (प्रवाह एकदिशीय)।",
      "fact_en": "Plants capture 1% of sunlight; only 10% moves to each higher trophic level (unidirectional flow)."
    },
    {
      "tag": "O3 (3 Atoms)",
      "fact_hi": "ओजोन (O3) समतापमंडल में पराबैंगनी (UV) किरणों से पृथ्वी की रक्षा करती है।",
      "fact_en": "Stratospheric Ozone (O3) shields Earth from harmful UV radiation."
    },
    {
      "tag": "UNEP 1987",
      "fact_hi": "1987 में UNEP ने ओजोन रक्षार्थ CFC उत्पादन को 1986 के स्तर पर सीमित करने का समझौता किया।",
      "fact_en": "In 1987, UNEP agreed to freeze CFC production at 1986 levels to save the ozone layer."
    },
    {
      "tag": "Top Level",
      "fact_hi": "जैव आवर्धन (DDT/कीटनाशक संचय) आहार श्रृंखला के शीर्षस्थ स्तर (मनुष्य) में सर्वाधिक होता है।",
      "fact_en": "Biological magnification of pesticides peaks in top-level consumers (humans)."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "प्रथम पोषी स्तर (T1) में शाकाहारी लिख देना।",
      "mistake_en": "Placing herbivores in the first trophic level (T1).",
      "fix_hi": "T1 सदैव उत्पादक (हरे पौधे) होते हैं; शाकाहारी (प्राथमिक उपभोक्ता) T2 में आते हैं।",
      "fix_en": "T1 is always Producers (green plants); herbivores (primary consumers) occupy T2."
    },
    {
      "mistake_hi": "पारितंत्र में ऊर्जा प्रवाह को चक्रीय लिख देना।",
      "mistake_en": "Writing that energy flow in an ecosystem is cyclic.",
      "fix_hi": "पोषक तत्वों (खनिज) का प्रवाह चक्रीय है, पर **ऊर्जा का प्रवाह सदैव एकदिशीय (Unidirectional)** होता है!",
      "fix_en": "Nutrients recycle, but **energy flow is strictly unidirectional**!"
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "ओजोन परत (O3), UV रक्षा व CFC अपक्षय",
      "topic_en": "Ozone Layer (O3), UV Shield & CFC Depletion",
      "years": [
        "2018",
        "2020",
        "2023",
        "2025"
      ],
      "expected_marks": 2
    },
    {
      "topic_hi": "आहार श्रृंखला, 10% ऊर्जा नियम व जैव आवर्धन",
      "topic_en": "Food Chain, 10% Energy Law & Biomagnification",
      "years": [
        "2019",
        "2021",
        "2023",
        "2024"
      ],
      "expected_marks": 3
    },
    {
      "topic_hi": "अपमार्जकों की भूमिका तथा जैव/अजैव निम्नीकरणीय कचरा",
      "topic_en": "Role of Decomposers & Biodegradable Waste",
      "years": [
        "2020",
        "2022",
        "2025"
      ],
      "expected_marks": 2
    }
  ]
}$json$::jsonb,
  $json${
  "hindi_reviewed": true,
  "english_reviewed": true,
  "visuals_count": 6,
  "analogy_count": 6,
  "bseb_pyq_mapped": true,
  "syllabus_year": "2026-27"
}$json$::jsonb,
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
  'bseb-10-sci-ch15',
  2,
  'विद्यार्थी पारितंत्र के जैव-अजैव घटकों की पहचान कर सकेंगे, 10% ऊर्जा नियम से पोषी स्तर के संख्यात्मक हल कर सकेंगे, जैव आवर्धन व ओजोन अपक्षय समझा सकेंगे तथा स्कूल-घर में कचरा पृथक्करण अपना सकेंगे।',
  'Students will classify biotic and abiotic ecosystem components, solve 10% energy-law numericals, explain biomagnification and ozone depletion, and practise waste segregation.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "पारितंत्र, आहार श्रृंखला, 10% ऊर्जा पिरामिड व जैव आवर्धन",
    "phase_en": "Ecosystem, Food Chain, 10% Energy Pyramid & Biomagnification",
    "teacher_action_hi": "गाँव के धान खेत (धान -> टिड्डा -> मेंढक -> साँप -> बाज) की आहार श्रृंखला बोर्ड पर बनाएँ। 10,000 J से 10% नियम द्वारा हर स्तर पर ऊर्जा घटाकर दिखाएँ और कीटनाशक का जैव आवर्धन समझाएँ।",
    "teacher_action_en": "Draw a local paddy-field food chain (Paddy -> Grasshopper -> Frog -> Snake -> Hawk) on the board. Compute the 10% drop from 10,000 J upward and contrast it with upward pesticide biomagnification.",
    "student_check_hi": "पूछें: यदि घास में 5,000 J ऊर्जा है तो बकरी और शेर को कितनी ऊर्जा मिलेगी?",
    "student_check_en": "Ask: If grass has 5,000 J of energy, how much reaches the goat and the lion?"
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "ओजोन परत (O3), CFC अपक्षय व जैव/अजैव निम्नीकरणीय कचरा प्रबंधन",
    "phase_en": "Ozone Layer (O3), CFC Depletion & Waste Management",
    "teacher_action_hi": "ओजोन निर्माण का दो-चरणीय रासायनिक समीकरण लिखें, UNEP 1987 की चर्चा करें और कक्षा में हरा (गीला) व नीला (सूखा) कूड़ेदान पृथक्करण अभ्यास कराएँ।",
    "teacher_action_en": "Write the two-step O3 formation equation, discuss UNEP 1987, and run a live green-bin (wet biodegradable) vs blue-bin (dry recyclable) sorting drill.",
    "student_check_hi": "पूछें: एंज़ाइम प्लास्टिक को क्यों नहीं सड़ा पाते और ओजोन परत हमें किस विकिरण से बचाती है?",
    "student_check_en": "Ask: Why can enzymes not digest plastics, and which solar rays does ozone block?"
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड सारांश: पर्यावरण के 5 महा-तथ्य",
    "heading_en": "Blackboard Summary: 5 Golden Environment Facts",
    "points_hi": [
      "पारितंत्र = जैव (उत्पादक, उपभोक्ता, अपमार्जक) + अजैव (जल, वायु, मृदा, ताप)",
      "सूर्य से पौधे = 1% | अगले पोषी स्तर में ऊर्जा = 10% (प्रवाह सदैव एकदिशीय)",
      "जैव आवर्धन: प्रत्येक ऊपरी स्तर पर कीटनाशक बढ़ना -> मनुष्य (शीर्ष) सर्वाधिक प्रभावित",
      "ओजोन (O3): O2 --(UV)--> O + O; O + O2 -> O3 | CFC से क्षरण | UNEP 1987",
      "जैव निम्नीकरणीय (छिलके, कागज़) बनाम अजैव निम्नीकरणीय (प्लास्टिक, DDT)"
    ],
    "points_en": [
      "Ecosystem = Biotic (Producers, Consumers, Decomposers) + Abiotic factors",
      "Plants capture 1% sunlight | 10% energy transfer per level (Unidirectional)",
      "Biomagnification: toxins concentrate upward -> Humans (top) affected most",
      "Ozone (O3): O2 -(UV)-> O + O; O + O2 -> O3 | Depleted by CFC | UNEP 1987",
      "Biodegradable (peels, paper) vs Non-biodegradable (plastic, DDT)"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "हरा बनाम नीला कूड़ेदान — 2 मिनट कचरा पृथक्करण खेल",
    "title_en": "Green Bin vs Blue Bin — 2-Minute Waste Sorting Game",
    "materials_hi": "कागज़ की 10 पर्चियाँ (केले का छिलका, प्लास्टिक रैपर, सूखी पत्ती, पुराना पेन, अखबार, टूटा काँच आदि)",
    "materials_en": "10 paper slips naming items (banana peel, plastic wrapper, dry leaf, broken pen, newspaper, glass)",
    "steps_hi": "दो छात्र सामने आकर प्रत्येक पर्ची को सही श्रेणी (जैव निम्नीकरणीय = हरा या अजैव निम्नीकरणीय = नीला) में रखते हैं और एंज़ाइम क्रिया का कारण बताते हैं।",
    "steps_en": "Pairs of students sort each slip into Green (Biodegradable) or Blue (Non-biodegradable) and state whether microbial enzymes can break it down."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "अपने आस-पास के 5 जैव निम्नीकरणीय व 5 अजैव निम्नीकरणीय पदार्थों की सूची और एक 4-चरणीय आहार श्रृंखला बनाएँ।",
    "task_en": "List 5 biodegradable & 5 non-biodegradable items around you and sketch one 4-step food chain."
  },
  {
    "level": "BOARD",
    "task_hi": "लिंडमान का 10% ऊर्जा नियम और जैव आवर्धन को एक-एक उदाहरण सहित समझाएँ।",
    "task_en": "Explain Lindeman 10% energy law and biological magnification with one example each."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "यदि किसी घास पारितंत्र में सूर्य से प्राप्त $10,00,000\\text{ J}$ ऊर्जा गिरती है (पौधे 1% लेते हैं), तो घास, हिरण और शेर प्रत्येक को मिलने वाली ऊर्जा की गणना करें।",
    "task_en": "If $1,000,000\\text{ J}$ of sunlight falls on grass (1% captured), compute energy available to grass, deer, and lion."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र सोचते हैं कि भूतल पर ओजोन गैस मानव स्वास्थ्य के लिए लाभदायक है।",
    "misconception_en": "Students think ozone gas at ground level is healthy to breathe.",
    "correction_hi": "स्पष्ट करें: ओजोन एक घातक विष है — केवल ऊपरी समतापमंडल में ही यह UV रोककर लाभकारी रक्षा कवच बनाती है।",
    "correction_en": "Clarify: ozone is a deadly poison at ground level — it is beneficial only high up in the stratosphere blocking UV rays."
  },
  {
    "misconception_hi": "छात्र 10% नियम को सूर्य से पौधे तक भी लागू कर देते हैं।",
    "misconception_en": "Students apply 10% transfer from sunlight to green plants as well.",
    "correction_hi": "सूर्य से हरे पौधों में केवल **1%** ऊर्जा अवशोषित होती है; 10% नियम पौधों ($T_1$) के बाद अगले पोषी स्तरों ($T_2, T_3, T_4$) में लागू होता है!",
    "correction_en": "Plants capture only **1%** of sunlight; the 10% rule applies from $T_1$ upward to $T_2, T_3, T_4$!"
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
    '10000023-0015-4000-8000-000000000001', 'bseb-10-sci', 'bseb-10-sci-ch15', '10% Energy Law', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2024',
    'लिंडमान का 10% ऊर्जा नियम तथा ऊर्जा प्रवाह की दिशा क्या है?',
    'What is Lindeman 10% energy law and the direction of energy flow?',
    NULL, NULL,
    NULL,
    NULL,
    NULL,
    NULL,
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "पारितंत्र में पौधे सूर्य की कितनी ऊर्जा लेते हैं और अगले पोषी स्तर को कितनी ऊर्जा जाती है?",
  "front_en": "How much sunlight do plants trap, and what fraction passes to the next trophic level?",
  "back_hi": "हरे पौधे सूर्य प्रकाश का 1% ग्रहण करते हैं। प्रत्येक अगले पोषी स्तर को केवल 10% ऊर्जा जाती है (90% व्यय) और प्रवाह सदैव एकदिशीय होता है।",
  "back_en": "Green plants capture 1% of sunlight. Only 10% transfers to each successive trophic level (90% lost) and flow is always unidirectional.",
  "formula_latex": "E_{n+1} = 0.1 \\times E_n"
}$json$::jsonb,
    true
  ),
  (
    '10000023-0015-4000-8000-000000000002', 'bseb-10-sci', 'bseb-10-sci-ch15', 'Ozone Layer & CFC', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2023',
    'ओजोन (O3) का कार्य, अपक्षय का कारण और UNEP समझौता वर्ष क्या है?',
    'State the role of ozone (O3), cause of its depletion, and the UNEP agreement year.',
    NULL, NULL,
    NULL,
    NULL,
    NULL,
    NULL,
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "ओजोन परत (O3) हमें किससे बचाती है, इसका अपक्षय किससे होता है, और UNEP समझौता कब हुआ?",
  "front_en": "What does O3 protect us from, what depletes it, and when was the UNEP freeze signed?",
  "back_hi": "O3 सूर्य की घातक पराबैंगनी (UV) किरणों को रोककर त्वचा कैंसर से बचाती है। CFC (क्लोरोफ्लोरोकार्बन) इसका क्षरण करता है। UNEP समझौता = 1987।",
  "back_en": "O3 blocks harmful UV rays preventing skin cancer. Depleted by CFCs. UNEP freeze agreement = 1987.",
  "mnemonic_hi": "O3 (3 परमाणु) + UV रक्षा + CFC दुश्मन + UNEP 1987!",
  "mnemonic_en": "O3 (3 atoms) + blocks UV + CFC threat + UNEP 1987!"
}$json$::jsonb,
    true
  ),
  (
    '10000023-0015-4000-8000-000000000003', 'bseb-10-sci', 'bseb-10-sci-ch15', 'Ecosystem Roles Matching', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2022',
    'स्तंभ A के पारिस्थितिक पदों को स्तंभ B के उनके सही उदाहरण से मिलाएँ:',
    'Match the ecological terms in Column A with their accurate examples in Column B:',
    NULL, NULL,
    'हरे पौधे उत्पादक हैं और जीवाणु-कवक अपमार्जक हैं!',
    'Green plants are producers and bacteria/fungi are decomposers!',
    'उत्पादक = हरे पौधे, अपमार्जक = जीवाणु व कवक, कृत्रिम पारितंत्र = बगीचा/फसल खेत, अजैव निम्नीकरणीय = प्लास्टिक/DDT।',
    'Producers = green plants, Decomposers = bacteria & fungi, Artificial ecosystem = crop field, Non-biodegradable = plastic/DDT.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "प्रत्येक पद को उसके सही उदाहरण से मिलाएँ",
  "instruction_en": "Match each term with its exact example",
  "pairs": [
    {
      "id": "p1",
      "left_hi": "उत्पादक (Producers)",
      "left_en": "Producers",
      "right_hi": "हरे पौधे व नील-हरित शैवाल",
      "right_en": "Green plants & blue-green algae"
    },
    {
      "id": "p2",
      "left_hi": "अपमार्जक (Decomposers)",
      "left_en": "Decomposers",
      "right_hi": "जीवाणु तथा कवक",
      "right_en": "Bacteria and fungi"
    },
    {
      "id": "p3",
      "left_hi": "कृत्रिम पारितंत्र",
      "left_en": "Artificial Ecosystem",
      "right_hi": "बगीचा व फसल का खेत",
      "right_en": "Garden and crop field"
    },
    {
      "id": "p4",
      "left_hi": "अजैव निम्नीकरणीय पदार्थ",
      "left_en": "Non-Biodegradable",
      "right_hi": "प्लास्टिक, पॉलीथीन व DDT",
      "right_en": "Plastic, polythene & DDT"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000023-0015-4000-8000-000000000004', 'bseb-10-sci', 'bseb-10-sci-ch15', 'Trophic Pyramid Labeling', 'PRACTICE', 'DIAGRAM_LABEL', 'FOUNDATION', 'BSEB 2024',
    'ऊर्जा पिरामिड के आरेख में अंकित पोषी स्तर (1), (2) और (3) को सही नाम से पहचानें:',
    'Identify trophic levels (1), (2), and (3) on the 10% energy pyramid diagram:',
    NULL, NULL,
    'पिरामिड के आधार पर सर्वाधिक ऊर्जा वाले उत्पादक होते हैं और ऊपर की ओर ऊर्जा 10% घटती जाती है।',
    'Producers sit at the wide base with maximum energy, shrinking by 10% at each upper tier.',
    '(1) उत्पादक (10,000 J), (2) प्राथमिक उपभोक्ता / शाकाहारी (1,000 J), और (3) द्वितीयक उपभोक्ता / मांसाहारी (100 J)।',
    '(1) Producers (10,000 J), (2) Primary Consumers / Herbivores (1,000 J), and (3) Secondary Consumers (100 J).',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    $json${
  "kind": "DIAGRAM_LABEL",
  "instruction_hi": "पिरामिड में 1, 2 और 3 के सही पोषी स्तर चुनें",
  "instruction_en": "Select the exact trophic levels for 1, 2, and 3",
  "diagram": {
    "type": "SVG_DIAGRAM",
    "title_hi": "10% ऊर्जा पिरामिड के पोषी स्तर पहचानें",
    "title_en": "Identify Trophic Levels in the 10% Energy Pyramid",
    "caption_hi": "आधार से शीर्ष तक तीन स्तर (1), (2), (3) चिह्नित हैं।",
    "caption_en": "Three pyramid tiers (1), (2), and (3) are marked from base to top.",
    "viewBox": "0 0 560 220",
    "elements": [
      {
        "kind": "polygon",
        "points": "90,200 470,200 420,145 140,145",
        "fill": "#D1FAE5",
        "stroke": "#059669",
        "strokeWidth": 2.5
      },
      {
        "kind": "polygon",
        "points": "140,140 420,140 370,85 190,85",
        "fill": "#DBEAFE",
        "stroke": "#1E3A8A",
        "strokeWidth": 2.5
      },
      {
        "kind": "polygon",
        "points": "190,80 370,80 280,22",
        "fill": "#FEF3C7",
        "stroke": "#D97706",
        "strokeWidth": 2.5
      },
      {
        "kind": "label",
        "x": 280,
        "y": 178,
        "text_hi": "(1) — 10,000 J",
        "text_en": "(1) — 10,000 J",
        "fill": "#065F46",
        "fontSize": 14,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "label",
        "x": 280,
        "y": 118,
        "text_hi": "(2) — 1,000 J",
        "text_en": "(2) — 1,000 J",
        "fill": "#1E3A8A",
        "fontSize": 14,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "label",
        "x": 280,
        "y": 62,
        "text_hi": "(3) — 100 J",
        "text_en": "(3) — 100 J",
        "fill": "#92400E",
        "fontSize": 13,
        "anchor": "middle",
        "bold": true
      }
    ]
  },
  "hotspots": [
    {
      "id": "h1",
      "x": 280,
      "y": 172,
      "label_code": "1",
      "answer_hi": "उत्पादक (हरे पौधे)",
      "answer_en": "Producers (Green Plants)",
      "options_hi": [
        "उत्पादक (हरे पौधे)",
        "प्राथमिक उपभोक्ता (शाकाहारी)",
        "द्वितीयक उपभोक्ता (मांसाहारी)"
      ],
      "options_en": [
        "Producers (Green Plants)",
        "Primary Consumers (Herbivores)",
        "Secondary Consumers (Carnivores)"
      ]
    },
    {
      "id": "h2",
      "x": 280,
      "y": 112,
      "label_code": "2",
      "answer_hi": "प्राथमिक उपभोक्ता (शाकाहारी)",
      "answer_en": "Primary Consumers (Herbivores)",
      "options_hi": [
        "उत्पादक (हरे पौधे)",
        "प्राथमिक उपभोक्ता (शाकाहारी)",
        "द्वितीयक उपभोक्ता (मांसाहारी)"
      ],
      "options_en": [
        "Producers (Green Plants)",
        "Primary Consumers (Herbivores)",
        "Secondary Consumers (Carnivores)"
      ]
    },
    {
      "id": "h3",
      "x": 280,
      "y": 58,
      "label_code": "3",
      "answer_hi": "द्वितीयक उपभोक्ता (मांसाहारी)",
      "answer_en": "Secondary Consumers (Carnivores)",
      "options_hi": [
        "उत्पादक (हरे पौधे)",
        "प्राथमिक उपभोक्ता (शाकाहारी)",
        "द्वितीयक उपभोक्ता (मांसाहारी)"
      ],
      "options_en": [
        "Producers (Green Plants)",
        "Primary Consumers (Herbivores)",
        "Secondary Consumers (Carnivores)"
      ]
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000023-0015-4000-8000-000000000005', 'bseb-10-sci', 'bseb-10-sci-ch15', 'Ozone Layer Function', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB 2023',
    'ओजोन परत के सुरक्षात्मक कार्य का शुद्ध वैज्ञानिक वाक्य बनाएँ:',
    'Assemble the tokens to state the protective role of the ozone layer:',
    NULL, NULL,
    'ओजोन परत सूर्य की किन घातक किरणों से पृथ्वी की रक्षा करती है?',
    'Which harmful solar rays does the ozone layer shield Earth from?',
    'ओजोन परत सूर्य से आने वाली हानिकारक पराबैंगनी विकिरण से पृथ्वी के जीवों की रक्षा करती है।',
    'The ozone layer protects life on Earth from harmful ultraviolet radiation from the Sun.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "सही क्रम में शब्द जोड़कर कथन पूरा करें:",
  "prompt_en": "Arrange tokens in exact order:",
  "grammar_formula": "Ozone layer -> Shields Earth from harmful UV radiation",
  "tokens": [
    "ओजोन",
    "परत",
    "सूर्य",
    "की",
    "हानिकारक",
    "पराबैंगनी",
    "विकिरण",
    "से",
    "पृथ्वी",
    "की",
    "रक्षा",
    "करती",
    "है"
  ],
  "distractors": [
    "अवरक्त",
    "ध्वनि",
    "नष्ट"
  ],
  "correct_sentence": "ओजोन परत सूर्य की हानिकारक पराबैंगनी विकिरण से पृथ्वी की रक्षा करती है",
  "pronunciation_hi": "ओजोन परत सूर्य की हानिकारक पराबैंगनी विकिरण से पृथ्वी की रक्षा करती है"
}$json$::jsonb,
    true
  ),
  (
    '10000023-0015-4000-8000-000000000006', 'bseb-10-sci', 'bseb-10-sci-ch15', 'School Waste Management', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2025',
    'विद्यालय पर्यावरण क्लब परिदृश्य: दरभंगा के एक उच्च विद्यालय में मध्याह्न भोजन के छिलके, कागज़ और प्लास्टिक की बोतलें एक साथ जलाकर फेंकी जा रही थीं। पर्यावरण-मित्र प्रबंधन का सर्वोत्तम तरीका क्या है?',
    'Eco-Club Scenario: In a Darbhanga high school, vegetable peels, paper, and plastic bottles were being burnt together. What is the most eco-friendly management practice?',
    NULL, NULL,
    'जैव निम्नीकरणीय और अजैव निम्नीकरणीय कचरे को अलग-अलग प्रबंधित करना चाहिए।',
    'Biodegradable and non-biodegradable wastes must be segregated and treated differently.',
    'गीले जैव निम्नीकरणीय कचरे (छिलके/पत्ते) को हरे कूड़ेदान में डालकर कम्पोस्ट खाद बनाना तथा प्लास्टिक/कागज़ को नीले कूड़ेदान से पुनर्चक्रण (Recycle) हेतु भेजना सर्वोत्तम उपाय है।',
    'Segregating wet biodegradable peels into green bins for composting and dry plastics/paper into blue bins for recycling prevents toxic smoke and soil pollution.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "RIBBON_DETECTIVE",
  "scene_title_hi": "स्वच्छ विद्यालय — कचरा प्रबंधन चुनौती",
  "scene_title_en": "Clean School — Smart Waste Management",
  "prompt_hi": "विद्यालय के कचरे के सुरक्षित निपटान का सर्वोत्तम उपाय चुनें:",
  "prompt_en": "Choose the best eco-friendly way to handle school waste:",
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "सभी प्लास्टिक व छिलकों को एक साथ मैदान में जला देना",
      "label_en": "Burning all plastics and peels together in the field"
    },
    {
      "id": "c2",
      "icon": "Sparkles",
      "label_hi": "छिलकों से हरे कूड़ेदान में कम्पोस्ट खाद व प्लास्टिक का नीले कूड़ेदान से पुनर्चक्रण",
      "label_en": "Composting peels via green bin & recycling dry plastics via blue bin"
    },
    {
      "id": "c3",
      "icon": "PenTool",
      "label_hi": "सारा कचरा पास के तालाब में डाल देना",
      "label_en": "Dumping all mixed waste into the nearby village pond"
    },
    {
      "id": "c4",
      "icon": "List",
      "label_hi": "प्लास्टिक की बोतलों को मिट्टी में दबा देना ताकि वे खाद बन जाएँ",
      "label_en": "Burying plastic bottles in soil hoping they turn into compost"
    }
  ],
  "correct_choice_id": "c2"
}$json$::jsonb,
    true
  ),
  (
    '10000023-0015-4000-8000-000000000007', 'bseb-10-sci', 'bseb-10-sci-ch15', 'Ozone Molecule Atoms', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'ओजोन के एक अणु में ऑक्सीजन के परमाणुओं की संख्या कितनी होती है?',
    'How many atoms of oxygen are present in one molecule of ozone?',
    $json$[{"key":"A","text_hi":"3","text_en":"3"},{"key":"B","text_hi":"1","text_en":"1"},{"key":"C","text_hi":"2","text_en":"2"},{"key":"D","text_hi":"4","text_en":"4"}]$json$::jsonb, 'A',
    'ओजोन का रासायनिक सूत्र $\text{O}_3$ होता है।',
    'The chemical formula of ozone is $\text{O}_3$.',
    'ओजोन ($\text{O}_3$) के एक अणु का निर्माण ऑक्सीजन के 3 परमाणुओं से होता है।',
    'One molecule of ozone ($\text{O}_3$) consists of 3 oxygen atoms.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000023-0015-4000-8000-000000000008', 'bseb-10-sci', 'bseb-10-sci-ch15', 'Valid Food Chain', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    'निम्नलिखित में से कौन एक सही आहार श्रृंखला का निर्माण करते हैं?',
    'Which of the following constitute a valid food chain?',
    $json$[{"key":"A","text_hi":"घास, गेहूँ तथा आम","text_en":"Grass, wheat and mango"},{"key":"B","text_hi":"घास, बकरी तथा मानव","text_en":"Grass, goat and human"},{"key":"C","text_hi":"बकरी, गाय तथा हाथी","text_en":"Goat, cow and elephant"},{"key":"D","text_hi":"घास, मछली तथा बकरी","text_en":"Grass, fish and goat"}]$json$::jsonb, 'B',
    'सही क्रम: उत्पादक (घास) -> शाकाहारी -> उपभोक्ता!',
    'Look for the sequence: Producer -> Herbivore -> Consumer!',
    'घास (उत्पादक) को बकरी (शाकाहारी) खाती है और बकरी/दूध का उपयोग मानव करता है — यही सटीक आहार श्रृंखला है।',
    'Grass (producer) is eaten by goat (herbivore), which is consumed by humans — forming a valid food chain.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000023-0015-4000-8000-000000000009', 'bseb-10-sci', 'bseb-10-sci-ch15', 'Green Plants Role', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2021',
    'किसी पारितंत्र में हरे पौधे क्या कहलाते हैं?',
    'What are green plants called in an ecosystem?',
    $json$[{"key":"A","text_hi":"उपभोक्ता","text_en":"Consumers"},{"key":"B","text_hi":"अपमार्जक","text_en":"Decomposers"},{"key":"C","text_hi":"उत्पादक","text_en":"Producers"},{"key":"D","text_hi":"परजीवी","text_en":"Parasites"}]$json$::jsonb, 'C',
    'ये प्रकाश संश्लेषण द्वारा समस्त पारितंत्र के लिए भोजन का उत्पादन करते हैं।',
    'They produce food for the entire ecosystem via photosynthesis.',
    'हरे पौधे स्वपोषी होते हैं और प्रकाश संश्लेषण से भोजन निर्माण करने के कारण उत्पादक (Producers) कहलाते हैं।',
    'Green plants synthesise organic food from sunlight and are therefore called Producers.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000023-0015-4000-8000-000000000010', 'bseb-10-sci', 'bseb-10-sci-ch15', 'Energy Flow Direction', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    'किसी भी पारितंत्र में ऊर्जा का प्रवाह सदैव होता है:',
    'The flow of energy in an ecosystem is always:',
    $json$[{"key":"A","text_hi":"द्विदिशीय","text_en":"Bidirectional"},{"key":"B","text_hi":"चक्रीय","text_en":"Cyclic"},{"key":"C","text_hi":"बहुदिशीय","text_en":"Multidirectional"},{"key":"D","text_hi":"एकदिशीय","text_en":"Unidirectional"}]$json$::jsonb, 'D',
    'ऊर्जा सूर्य -> पौधे -> शाकाहारी -> मांसाहारी की ओर केवल एक दिशा में जाती है, कभी वापस नहीं लौटती।',
    'Energy moves one way from Sun -> plants -> herbivores -> carnivores and never flows backward.',
    'पारितंत्र में ऊर्जा का प्रवाह सदैव एकदिशीय (Unidirectional) होता है।',
    'Energy flow in any ecosystem is strictly unidirectional.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000023-0015-4000-8000-000000000011', 'bseb-10-sci', 'bseb-10-sci-ch15', 'CFC Ozone Depletion', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2025',
    'ओजोन परत के अपक्षय (क्षरण) के लिए मुख्य रूप से कौन-सा रसायन उत्तरदायी है?',
    'Which synthetic chemical is mainly responsible for depletion of the ozone layer?',
    $json$[{"key":"A","text_hi":"क्लोरोफ्लोरोकार्बन (CFC)","text_en":"Chlorofluorocarbon (CFC)"},{"key":"B","text_hi":"मीथेन (CH4)","text_en":"Methane (CH4)"},{"key":"C","text_hi":"ऑक्सीजन (O2)","text_en":"Oxygen (O2)"},{"key":"D","text_hi":"हाइड्रोजन (H2)","text_en":"Hydrogen (H2)"}]$json$::jsonb, 'A',
    'रेफ्रिजरेटर और एरोसोल स्प्रे में प्रयुक्त तीन अक्षरों वाला रसायन!',
    'Three-letter chemical formerly used in refrigerators and fire extinguishers!',
    'क्लोरोफ्लोरोकार्बन (CFC) समतापमंडल में पहुँचकर ओजोन ($\text{O}_3$) अणुओं को विघटित करता है।',
    'Chlorofluorocarbons (CFCs) break down stratospheric ozone molecules, thinning the ozone layer.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000023-0015-4000-8000-000000000012', 'bseb-10-sci', 'bseb-10-sci-ch15', 'Artificial Ecosystem', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2022',
    'निम्नलिखित में से कौन एक कृत्रिम (मानव-निर्मित) पारितंत्र है?',
    'Which of the following is an artificial (man-made) ecosystem?',
    $json$[{"key":"A","text_hi":"वन (जंगल)","text_en":"Forest"},{"key":"B","text_hi":"बगीचा व फसल का खेत","text_en":"Garden and crop field"},{"key":"C","text_hi":"समुद्र","text_en":"Ocean"},{"key":"D","text_hi":"प्राकृतिक झील","text_en":"Natural lake"}]$json$::jsonb, 'B',
    'जिसे मनुष्य स्वयं तैयार और प्रबंधित करता है।',
    'The ecosystem created and maintained by humans.',
    'बगीचा, फसल का खेत और जलजीवशाला (एक्वेरियम) मानव-निर्मित कृत्रिम पारितंत्र हैं।',
    'Gardens, crop fields, and aquariums are man-made artificial ecosystems.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000023-0015-4000-8000-000000000013', 'bseb-10-sci', 'bseb-10-sci-ch15', '10% Law Numerical', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2024',
    'आहार श्रृंखला $\text{Grass} \to \text{Grasshopper} \to \text{Frog} \to \text{Snake}$ में यदि घास के पास $10,000\text{ J}$ ऊर्जा है, तो साँप ($T_4$) को कितनी ऊर्जा प्राप्त होगी?',
    'In the food chain $\text{Grass} \to \text{Grasshopper} \to \text{Frog} \to \text{Snake}$, if Grass holds $10,000\text{ J}$ energy, how much energy reaches the Snake ($T_4$)?',
    $json$[{"key":"A","text_hi":"1,000 J","text_en":"1,000 J"},{"key":"B","text_hi":"100 J","text_en":"100 J"},{"key":"C","text_hi":"10 J","text_en":"10 J"},{"key":"D","text_hi":"1 J","text_en":"1 J"}]$json$::jsonb, 'C',
    'प्रत्येक चरण पर 10 से भाग दें: टिड्डा ($T_2$), मेंढक ($T_3$), साँप ($T_4$)।',
    'Divide by 10 at each step: Grasshopper ($T_2$), Frog ($T_3$), Snake ($T_4$).',
    'घास $= 10,000\text{ J} \to$ टिड्डा $= 1,000\text{ J} \to$ मेंढक $= 100\text{ J} \to$ साँप $= 10\text{ J}$।',
    'Grass $= 10,000\text{ J} \to$ Grasshopper $= 1,000\text{ J} \to$ Frog $= 100\text{ J} \to$ Snake $= 10\text{ J}$.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000023-0015-4000-8000-000000000014', 'bseb-10-sci', 'bseb-10-sci-ch15', 'Biomagnification Peak', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2025',
    'जैव आवर्धन (Biological Magnification) में हानिकारक कीटनाशकों की सांद्रता किस पोषी स्तर में सर्वाधिक होती है?',
    'In biological magnification, the concentration of harmful pesticides is highest at which trophic level?',
    $json$[{"key":"A","text_hi":"प्रथम पोषी स्तर (उत्पादक)","text_en":"First trophic level (producers)"},{"key":"B","text_hi":"द्वितीय पोषी स्तर (शाकाहारी)","text_en":"Second trophic level (herbivores)"},{"key":"C","text_hi":"केवल मिट्टी में","text_en":"Only in the soil"},{"key":"D","text_hi":"शीर्षस्थ पोषी स्तर (मनुष्य / शीर्ष उपभोक्ता)","text_en":"Top trophic level (humans / top consumers)"}]$json$::jsonb, 'D',
    'अजैव निम्नीकरणीय रसायन हर ऊपरी स्तर पर संचित होते-होते शिखर पर सर्वाधिक हो जाते हैं।',
    'Non-biodegradable toxins accumulate progressively and peak at the highest consumer.',
    'शीर्षस्थ उपभोक्ता (जैसे मनुष्य) में जैव आवर्धन के कारण विषैले रसायनों की सांद्रता सर्वाधिक होती है।',
    'Top-level consumers (such as humans) accumulate the highest toxin concentration via biomagnification.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000023-0015-4000-8000-000000000015', 'bseb-10-sci', 'bseb-10-sci-ch15', 'Decomposers Example', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2023',
    'निम्नलिखित में से कौन पारितंत्र के अपमार्जक (अपघटक) हैं?',
    'Which of the following act as decomposers in an ecosystem?',
    $json$[{"key":"A","text_hi":"जीवाणु एवं कवक","text_en":"Bacteria and fungi"},{"key":"B","text_hi":"हरे पौधे एवं शैवाल","text_en":"Green plants and algae"},{"key":"C","text_hi":"हिरण एवं खरगोश","text_en":"Deer and rabbit"},{"key":"D","text_hi":"शेर एवं बाज","text_en":"Lion and hawk"}]$json$::jsonb, 'A',
    'वे सूक्ष्मजीव जो मृत शरीरों को सड़ाकर मिट्टी के पोषक तत्व लौटाते हैं।',
    'The microbes that break down dead matter and return nutrients to soil.',
    'जीवाणु (Bacteria) और कवक (Fungi) मृत कार्बनिक अवशेषों का अपघटन करने वाले प्रमुख अपमार्जक हैं।',
    'Bacteria and fungi are the chief decomposers breaking down dead organic matter.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000023-0015-4000-8000-000000000016', 'bseb-10-sci', 'bseb-10-sci-ch15', 'Biodegradable Identification', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2022',
    'निम्नलिखित में से कौन एक अजैव निम्नीकरणीय (Non-Biodegradable) पदार्थ है?',
    'Which of the following is a non-biodegradable substance?',
    $json$[{"key":"A","text_hi":"कागज़","text_en":"Paper"},{"key":"B","text_hi":"डीडीटी (DDT) व प्लास्टिक","text_en":"DDT and plastic"},{"key":"C","text_hi":"सब्ज़ी के छिलके","text_en":"Vegetable peels"},{"key":"D","text_hi":"सूती कपड़ा","text_en":"Cotton cloth"}]$json$::jsonb, 'B',
    'जिसे सूक्ष्मजीवों के एंज़ाइम अपघटित नहीं कर सकते।',
    'Materials that microbial enzymes cannot break down.',
    'DDT और प्लास्टिक अजैव निम्नीकरणीय पदार्थ हैं जो पर्यावरण में लंबे समय तक बने रहते हैं।',
    'DDT and plastics are non-biodegradable and persist in the environment for decades.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000023-0015-4000-8000-000000000017', 'bseb-10-sci', 'bseb-10-sci-ch15', 'Solar Energy Capture Rate', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2024',
    'स्थलीय पारितंत्र में हरे पौधे अपनी पत्तियों पर पड़ने वाली सौर ऊर्जा का लगभग कितने प्रतिशत भाग खाद्य ऊर्जा में परिवर्तित करते हैं?',
    'In a terrestrial ecosystem, approximately what percentage of solar energy falling on leaves is converted into food energy by green plants?',
    $json$[{"key":"A","text_hi":"10%","text_en":"10%"},{"key":"B","text_hi":"50%","text_en":"50%"},{"key":"C","text_hi":"1%","text_en":"1%"},{"key":"D","text_hi":"90%","text_en":"90%"}]$json$::jsonb, 'C',
    'ध्यान दें: 10% पोषी स्तरों के बीच है, जबकि सूर्य से पौधों द्वारा अवशोषण केवल एक प्रतिशत है!',
    'Careful: 10% is between trophic levels, whereas sunlight capture by leaves is just one percent!',
    'हरे पौधे आपतित सूर्य के प्रकाश की ऊर्जा का लगभग 1% भाग ही प्रकाश संश्लेषण द्वारा खाद्य ऊर्जा में बदलते हैं।',
    'Green plants capture roughly 1% of incident sunlight energy and convert it into chemical food energy.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000023-0015-4000-8000-000000000018', 'bseb-10-sci', 'bseb-10-sci-ch15', 'UNEP CFC Freeze Year', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2025',
    'संयुक्त राष्ट्र पर्यावरण कार्यक्रम (UNEP) में किस वर्ष सर्वानुमति से CFC उत्पादन को 1986 के स्तर पर सीमित करने का निर्णय लिया गया?',
    'In which year did UNEP forge a global agreement to freeze CFC production at 1986 levels?',
    $json$[{"key":"A","text_hi":"1972","text_en":"1972"},{"key":"B","text_hi":"1992","text_en":"1992"},{"key":"C","text_hi":"2000","text_en":"2000"},{"key":"D","text_hi":"1987","text_en":"1987"}]$json$::jsonb, 'D',
    '1986 के ठीक एक वर्ष बाद मॉन्ट्रियल प्रोटोकॉल वर्ष!',
    'Exactly one year after 1986 — the landmark Montreal Protocol year!',
    '1987 में UNEP ने ओजोन परत की रक्षा हेतु CFC उत्पादन को 1986 के स्तर पर सीमित करने का अंतर्राष्ट्रीय समझौता किया।',
    'In 1987, UNEP forged the global pact freezing CFC production at 1986 levels.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000023-0015-4000-8000-000000000019', 'bseb-10-sci', 'bseb-10-sci-ch15', 'Ozone Layer & Depletion', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2024',
    'ओजोन परत क्या है और यह किसी पारितंत्र को किस प्रकार प्रभावित करती है? इसके अपक्षय का मुख्य कारण भी लिखें।',
    'What is the ozone layer and how does it affect any ecosystem? State the main cause of its depletion.',
    NULL, NULL,
    'O3 संरचना व UV रक्षा + CFC अपक्षय और त्वचा कैंसर प्रभाव लिखें।',
    'Mention O3 UV protection + CFC depletion and skin cancer risk.',
    NULL,
    NULL,
    '1. **ओजोन परत व महत्व:** वायुमंडल के ऊपरी स्तर (समतापमंडल) में ऑक्सीजन के 3 परमाणुओं से बनी **ओजोन ($\text{O}_3$)** की परत स्थित है। यह सूर्य से आने वाली घातक **पराबैंगनी (UV) किरणों** को अवशोषित कर पृथ्वी के सभी जीवों की रक्षा करती है।
2. **अपक्षय का कारण व प्रभाव:** रेफ्रिजरेटर व AC से निकलने वाले **क्लोरोफ्लोरोकार्बन (CFC)** इस परत को नष्ट कर रहे हैं। ओजोन के पतले होने से UV किरणें पृथ्वी पर पहुँचकर **त्वचा कैंसर, मोतियाबिंद** और फसलों को क्षति पहुँचाती हैं।',
    '1. **Ozone Layer & Role:** Located in the upper stratosphere, the **ozone ($\text{O}_3$)** layer shields all ecosystems by absorbing harmful solar **ultraviolet (UV)** radiation.
2. **Cause & Impact of Depletion:** **Chlorofluorocarbons (CFCs)** from refrigerants deplete this layer; increased UV exposure causes **skin cancer, cataracts**, and crop damage.',
    $json$[{"cue_hi":"O3 (समतापमंडल) = UV किरणों से सुरक्षा","cue_en":"O3 (Stratosphere) = blocks harmful UV rays"},{"cue_hi":"CFC से क्षरण -> त्वचा कैंसर व मोतियाबिंद","cue_en":"Depleted by CFCs -> skin cancer & cataracts"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"ओजोन (O3) परत की परिभाषा व पराबैंगनी (UV) किरणों से रक्षा का उल्लेख","criterion_en":"Defines ozone (O3) layer and its UV-shielding role"},{"step_no":2,"marks":1,"criterion_hi":"CFC द्वारा अपक्षय व त्वचा कैंसर/पारितंत्र क्षति का उल्लेख","criterion_en":"States CFC depletion and skin cancer / ecological harm"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000023-0015-4000-8000-000000000020', 'bseb-10-sci', 'bseb-10-sci-ch15', 'Ecosystem Energy Flow & Waste 5M', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2025',
    'पारितंत्र क्या है? इसके जैव घटकों (उत्पादक, उपभोक्ता, अपमार्जक) की भूमिका लिखें। एक 4-चरणीय आहार श्रृंखला द्वारा लिंडमान के 10% ऊर्जा नियम तथा जैव आवर्धन को उदाहरण सहित समझाइए।',
    'What is an ecosystem? Explain the roles of its biotic components (producers, consumers, decomposers). Using a 4-step food chain, explain Lindeman 10% energy law and biological magnification with examples.',
    NULL, NULL,
    'परिभाषा + तीनों जैव घटक + 4-चरणीय श्रृंखला में 10% गणना + जैव आवर्धन चारों चरण लिखें।',
    'Include definition + 3 biotic roles + 4-step chain with 10% calculation + biological magnification.',
    NULL,
    NULL,
    '**चरण 1: पारितंत्र की परिभाषा**
किसी स्थान के सभी सजीव (जैव घटक) तथा निर्जीव भौतिक कारक (अजैव घटक — जल, वायु, मृदा, ताप, सूर्य प्रकाश) आपस में अंतर्क्रिया करके जिस संतुलित तंत्र का निर्माण करते हैं, उसे **पारितंत्र (Ecosystem)** कहते हैं।

**चरण 2: जैव घटकों की भूमिका**
1. **उत्पादक (हरे पौधे):** सूर्य की $1\%$ प्रकाश ऊर्जा से प्रकाश संश्लेषण द्वारा भोजन बनाते हैं।
2. **उपभोक्ता:** प्रत्यक्ष या अप्रत्यक्ष रूप से उत्पादकों पर निर्भर जीव (शाकाहारी, मांसाहारी, सर्वाहारी)।
3. **अपमार्जक (जीवाणु व कवक):** मृत जीवों व जैव कचरे को सड़ाकर सरल खनिजों को पुनः मृदा में मिलाते हैं।

**चरण 3: 4-चरणीय आहार श्रृंखला व लिंडमान का 10% नियम**
$$\text{Grass } (10,000\text{ J}) \to \text{Grasshopper } (1,000\text{ J}) \to \text{Frog } (100\text{ J}) \to \text{Snake } (10\text{ J})$$
लिंडमान के नियम के अनुसार प्रत्येक अगले पोषी स्तर पर केवल **$10\%$** ऊर्जा स्थानांतरित होती है और $90\%$ ऊष्मा व जैविक क्रियाओं में व्यय होती है। ऊर्जा का प्रवाह सदैव **एकदिशीय** होता है।

**चरण 4: जैव आवर्धन (Biological Magnification)**
जब खेतों में छिड़के गए अजैव निम्नीकरणीय कीटनाशक (जैसे DDT) जल व फसलों के माध्यम से आहार श्रृंखला में प्रवेश करते हैं, तो प्रत्येक ऊपरी पोषी स्तर पर इनकी सांद्रता बढ़ती जाती है। शीर्ष उपभोक्ता (मनुष्य) के शरीर में इनका संचय सर्वाधिक होता है।',
    '**Step 1: Definition of Ecosystem**
An **ecosystem** is a self-sustaining functional unit formed by the interaction of all living (biotic) organisms with the non-living (abiotic) physical factors such as air, water, soil, and sunlight.

**Step 2: Roles of Biotic Components**
1. **Producers (Green Plants):** Capture $1\%$ of sunlight to synthesise food via photosynthesis.
2. **Consumers:** Herbivores, carnivores, and omnivores depending directly or indirectly on producers.
3. **Decomposers (Bacteria & Fungi):** Clean dead remains and recycle minerals back into the soil.

**Step 3: 4-Step Food Chain & Lindeman 10% Law**
$$\text{Grass } (10,000\text{ J}) \to \text{Grasshopper } (1,000\text{ J}) \to \text{Frog } (100\text{ J}) \to \text{Snake } (10\text{ J})$$
Only **$10\%$** of available energy moves to the next trophic level while $90\%$ is lost as heat and metabolism; energy flow is strictly **unidirectional**.

**Step 4: Biological Magnification**
Non-biodegradable pesticides like DDT absorbed by crops accumulate progressively at each successive trophic level, reaching their maximum harmful concentration in top consumers (humans).',
    $json$[{"cue_hi":"पारितंत्र = जैव + अजैव घटक","cue_en":"Ecosystem = Biotic + Abiotic factors"},{"cue_hi":"उत्पादक -> उपभोक्ता -> अपमार्जक (सफाई व पुनर्चक्रण)","cue_en":"Producers -> Consumers -> Decomposers"},{"cue_hi":"10,000 J -> 1,000 J -> 100 J -> 10 J (एकदिशीय)","cue_en":"10,000 J -> 1,000 J -> 100 J -> 10 J (Unidirectional)"},{"cue_hi":"जैव आवर्धन = ऊपर जाते हुए DDT बढ़ना (मनुष्य शीर्ष)","cue_en":"Biomagnification = toxins peak in humans"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"पारितंत्र की सटीक परिभाषा (जैव व अजैव अंतर्क्रिया)","criterion_en":"Accurate definition of ecosystem (biotic + abiotic interaction)"},{"step_no":2,"marks":1.5,"criterion_hi":"उत्पादक, उपभोक्ता व अपमार्जकों की स्पष्ट भूमिका","criterion_en":"Clear roles of producers, consumers, and decomposers"},{"step_no":3,"marks":1.5,"criterion_hi":"4-चरणीय आहार श्रृंखला के साथ 10% नियम व एकदिशीय प्रवाह की व्याख्या","criterion_en":"Explains 10% law & unidirectional flow via 4-step food chain"},{"step_no":4,"marks":1,"criterion_hi":"जैव आवर्धन व शीर्ष उपभोक्ता पर इसके प्रभाव की व्याख्या","criterion_en":"Explains biological magnification peaking in top consumers"}]$json$::jsonb,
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
-- CHAPTER 16: BSEB-10-SCI-CH16 — Sustainable Management of Natural Resources
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-sci-ch16',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: प्राकृतिक संसाधनों का संपोषित प्रबंधन",
  "title_en": "30-Second Mindmap: Sustainable Management of Natural Resources",
  "read_time_seconds": 30,
  "central_node": {
    "id": "sci16-root",
    "label_hi": "संपोषित संसाधन प्रबंधन",
    "label_en": "Sustainable Resource Management",
    "subtitle_hi": "5R · गंगा कार्य योजना · चिपको · आहर-पइन (बिहार) · BSEB 4 अंक",
    "subtitle_en": "5R · Ganga Plan · Chipko · Ahar-Pyne (Bihar) · BSEB 4 Marks"
  },
  "branches": [
    {
      "id": "sci16-b1",
      "label_hi": "1. 5R सिद्धांत व गंगा कार्य योजना",
      "label_en": "1. 5R Principle & Ganga Plan",
      "color": "#059669",
      "children": [
        {
          "id": "sci16-b1a",
          "label_hi": "5R: Refuse (इनकार), Reduce (कम उपयोग), Reuse (पुनः उपयोग), Repurpose, Recycle",
          "label_en": "5R: Refuse, Reduce, Reuse, Repurpose, Recycle (Reuse beats Recycle)"
        },
        {
          "id": "sci16-b1b",
          "label_hi": "गंगा कार्य योजना (1985); कोलिफॉर्म जीवाणु (आँत में) = जल संदूषण का सूचक",
          "label_en": "Ganga Action Plan (1985); Coliform bacteria = water contamination indicator"
        }
      ]
    },
    {
      "id": "sci16-b2",
      "label_hi": "2. वन संरक्षण जन-आंदोलन",
      "label_en": "2. Forest Conservation Movements",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "sci16-b2a",
          "label_hi": "अमृता देवी बिश्नोई (1731, खेजराली राजस्थान — खेजरी वृक्षों हेतु 363 बलिदान)",
          "label_en": "Amrita Devi Bishnoi (1731, Khejarli Rajasthan — 363 lives for Khejri trees)"
        },
        {
          "id": "sci16-b2b",
          "label_hi": "चिपको आंदोलन (1970s, रेणी गढ़वाल — सुंदरलाल बहुगुणा); अराबाड़ी साल वन (1972, ए.के. बनर्जी)",
          "label_en": "Chipko (1970s Reni Garhwal); Arabari Sal Forest (1972, A.K. Banerjee)"
        }
      ]
    },
    {
      "id": "sci16-b3",
      "label_hi": "3. जल संचयन (बिहार आहर-पइन) व बाँध",
      "label_en": "3. Water Harvesting (Bihar Ahar-Pyne) & Dams",
      "color": "#D97706",
      "children": [
        {
          "id": "sci16-b3a",
          "label_hi": "बिहार = आहर व पइन; राजस्थान = खादिन/नाड़ी; हिमाचल = कुल्ह; महाराष्ट्र = बंधारस",
          "label_en": "Bihar = Ahar & Pyne; Rajasthan = Khadin; Himachal = Kulh; Maharashtra = Bandharas"
        },
        {
          "id": "sci16-b3b",
          "label_hi": "बाँध विवाद (टिहरी, सरदार सरोवर): सामाजिक (विस्थापन), आर्थिक, पर्यावरणीय समस्याएँ",
          "label_en": "Big dams (Tehri, Sardar Sarovar): social displacement, economic & ecological issues"
        }
      ]
    },
    {
      "id": "sci16-b4",
      "label_hi": "4. कोयला व पेट्रोलियम संरक्षण",
      "label_en": "4. Coal & Petroleum Conservation",
      "color": "#7C3AED",
      "children": [
        {
          "id": "sci16-b4a",
          "label_hi": "सीमित भंडार: पेट्रोलियम ~40 वर्ष, कोयला ~200 वर्ष; दहन से CO2 (ग्लोबल वार्मिंग) व CO (विषैली)",
          "label_en": "Limited reserves: petroleum ~40 yrs, coal ~200 yrs; emit CO2 & toxic CO"
        },
        {
          "id": "sci16-b4b",
          "label_hi": "बचाव: साइकिल/सार्वजनिक बस, LED बल्ब, सीढ़ियों का उपयोग, सौर हीटर",
          "label_en": "Save via public bus/bicycle, LED bulbs, stairs over lifts, solar heaters"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "sci16-sec1",
    "order": 1,
    "heading_hi": "1. संपोषित प्रबंधन, 5R सिद्धांत और गंगा कार्य योजना (कोलिफॉर्म सूचक)",
    "heading_en": "1. Sustainable Management, 5R Principle & Ganga Action Plan (Coliform)",
    "analogy_hi": "पटना, बक्सर और भागलपुर से होकर बहती माँ गंगा बिहार की जीवनरेखा है! वैज्ञानिक गंगा जल की शुद्धता जाँचने के लिए दो सरल परीक्षण करते हैं — **pH मान** (सार्वत्रिक सूचक से) और **कोलिफॉर्म (Coliform) जीवाणुओं की संख्या**। कोलिफॉर्म मनुष्य की आँत में पाया जाता है — जल में इसका मिलना प्रमाणित करता है कि नदी में बिना उपचारित मल-जल मिल रहा है!",
    "analogy_en": "The Ganga flowing past Buxar, Patna, and Bhagalpur is Bihar lifeline! Scientists check Ganga water quality using two fast tests — **pH value** (universal indicator) and **Coliform bacteria count**. Because Coliform lives in human intestines, its presence proves contamination by untreated sewage!",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "पर्यावरण संरक्षण का 5R सिद्धांत (संपोषित विकास का मार्ग)",
      "title_en": "The 5R Principle of Environmental Conservation",
      "direction": "LR",
      "steps": [
        {
          "id": "r1",
          "label_hi": "1. Refuse (इनकार)",
          "label_en": "1. Refuse",
          "detail_hi": "एकल-उपयोग प्लास्टिक थैलियों को ना कहें",
          "detail_en": "Say no to single-use plastic bags",
          "accent": "indigo"
        },
        {
          "id": "r2",
          "label_hi": "2. Reduce (कम उपयोग)",
          "label_en": "2. Reduce",
          "detail_hi": "टपकते नल ठीक करें, अनावश्यक बिजली बचाएँ",
          "detail_en": "Fix leaking taps, turn off unused lights",
          "accent": "amber"
        },
        {
          "id": "r3",
          "label_hi": "3. Reuse (पुनः उपयोग)",
          "label_en": "3. Reuse",
          "detail_hi": "अचार-जैम के डिब्बों को दोबारा काम में लाएँ (पुनर्चक्रण से श्रेष्ठ!)",
          "detail_en": "Reuse glass jars & envelopes (better than recycle!)",
          "accent": "emerald"
        },
        {
          "id": "r4",
          "label_hi": "4. Repurpose व 5. Recycle",
          "label_en": "4. Repurpose & 5. Recycle",
          "detail_hi": "टूटे मटके में पौधे उगाएँ; कागज़-धातु का पुनर्चक्रण",
          "detail_en": "Grow plants in cracked pots; recycle paper & metal",
          "accent": "slate"
        }
      ],
      "edges": [
        {
          "from": "r1",
          "to": "r2",
          "label_hi": "अगला",
          "label_en": "Next"
        },
        {
          "from": "r2",
          "to": "r3",
          "label_hi": "अगला",
          "label_en": "Next"
        },
        {
          "from": "r3",
          "to": "r4",
          "label_hi": "अगला",
          "label_en": "Next"
        }
      ]
    },
    "concept_md_hi": "### संपोषित प्रबंधन (Sustainable Management) क्या है?\nप्राकृतिक संसाधनों का इस प्रकार विवेकपूर्ण उपयोग करना कि वर्तमान पीढ़ी की आवश्यकताएँ भी पूरी हों और **भावी पीढ़ियों के लिए भी संसाधन सुरक्षित** बने रहें तथा पर्यावरण को न्यूनतम क्षति हो।\n\n### \"पुनः उपयोग (Reuse)\" पुनर्चक्रण (Recycle) से बेहतर क्यों है? (2M PYQ)\n- पुनर्चक्रण (Recycle) में कागज़, काँच या प्लास्टिक को फैक्ट्री में पिघलाकर नया रूप देने में **कुछ ऊर्जा अवश्य खर्च** होती है।\n- जबकि **पुनः उपयोग (Reuse)** में किसी वस्तु (जैसे खाली काँच की बोतल, लिफाफे या कपड़े के थैले) को बिना किसी अतिरिक्त ऊर्जा खर्च के बार-बार उपयोग किया जाता है!\n\n### गंगा कार्य योजना (Ganga Action Plan — 1985)\n- गंगोत्री से बंगाल की खाड़ी (गंगासागर) तक **2500 km** लंबी गंगा की सफाई हेतु **1985** में शुरू हुई (2014 में **नमामि गंगे** मिशन से विस्तार)।\n- **कोलिफॉर्म (Coliform):** जीवाणुओं का एक वर्ग जो **मानव आँत** में पाया जाता है; जल में इसकी उपस्थिति रोगजनक सूक्ष्मजीवों द्वारा संदूषण का सबसे बड़ा प्रमाण है।",
    "concept_md_en": "### What Is Sustainable Management?\nUsing natural resources wisely so that current needs are met while **preserving resources for future generations** with minimal environmental harm and equitable distribution (not just for a rich minority).\n\n### Why Is \"Reuse\" Better Than \"Recycle\"? (2M PYQ)\n- **Recycling** requires melting and reprocessing plastic, glass, or paper in factories, which **consumes energy**.\n- **Reuse** simply uses the same jar, envelope, or cloth bag again and again with **zero extra energy expenditure**!\n\n### Ganga Action Plan (1985)\n- Launched in **1985** to restore the **2500 km** stretch of the Ganga from Gangotri to Gangasagar (expanded under **Namami Gange** in 2014).\n- **Coliform:** A group of bacteria living in **human intestines**; their presence in river water indicates contamination by disease-causing sewage microbes.",
    "exam_tip_hi": "BSEB का हर साल का फेवरेट MCQ: \"कोलिफॉर्म जीवाणु कहाँ पाया जाता है?\" → **मानव की आँत में**! और \"गंगा कार्य योजना कब प्रारंभ हुई?\" → **1985 में**।",
    "exam_tip_en": "Repeated BSEB MCQs: Where is Coliform found? -> **Human intestine**! When did the Ganga Action Plan launch? -> **1985**!",
    "glossary_terms": [
      {
        "term_hi": "कोलिफॉर्म",
        "term_en": "Coliform Bacteria",
        "pronunciation_hi": "कोलिफॉर्म बैक्टीरिया",
        "definition_hi": "मानव आँत में पाया जाने वाला जीवाणु वर्ग जिसकी जल में उपस्थिति मल-जल संदूषण को दर्शाती है।",
        "definition_en": "Group of bacteria found in human intestines whose presence in water indicates faecal contamination."
      },
      {
        "term_hi": "संपोषित विकास",
        "term_en": "Sustainable Development",
        "pronunciation_hi": "सस्टेनेबल डेवलपमेंट",
        "definition_hi": "वर्तमान आवश्यकताओं की पूर्ति के साथ भावी पीढ़ियों के लिए संसाधनों का संरक्षण।",
        "definition_en": "Development that meets present needs while safeguarding resources for future generations."
      }
    ],
    "quick_check": {
      "q_hi": "पर्यावरण संरक्षण के 5R में से \"पुनः उपयोग (Reuse)\" को \"पुनर्चक्रण (Recycle)\" से श्रेष्ठ क्यों माना जाता है?",
      "q_en": "Why is Reuse considered better than Recycle among the 5Rs?",
      "answer_hi": "क्योंकि पुनर्चक्रण में कारखानों में ऊर्जा खर्च होती है, जबकि पुनः उपयोग में **कोई अतिरिक्त ऊर्जा व्यय नहीं** होती।",
      "answer_en": "Because recycling consumes industrial energy, whereas reuse requires **zero additional energy**."
    }
  },
  {
    "id": "sci16-sec2",
    "order": 2,
    "heading_hi": "2. वन एवं वन्यजीव — 4 दावेदार, चिपको आंदोलन, अमृता देवी बिश्नोई व अराबाड़ी",
    "heading_en": "2. Forests & Wildlife — 4 Stakeholders, Chipko, Amrita Devi Bishnoi & Arabari",
    "analogy_hi": "1731 में राजस्थान के खेजराली गाँव में **अमृता देवी बिश्नोई** ने खेजरी के पेड़ों को बचाने के लिए 363 लोगों संग अपने प्राण न्योछावर कर दिए; और 1970 के दशक में गढ़वाल के रेणी गाँव की महिलाओं ने ठेकेदार की कुल्हाड़ी के सामने पेड़ों से **चिपककर** जंगल बचाया! आज भारत सरकार वन्यजीव संरक्षण हेतु **\"अमृता देवी बिश्नोई राष्ट्रीय पुरस्कार\"** देती है!",
    "analogy_en": "In 1731 at Khejarli (Rajasthan), **Amrita Devi Bishnoi** and 363 villagers sacrificed their lives to protect Khejri trees; in the 1970s at Reni village (Garhwal), village women **hugged trees (Chipko)** to stop loggers! Today India awards the **\"Amrita Devi Bishnoi National Award\"** for wildlife conservation!",
    "visual_diagram": {
      "type": "TIMELINE",
      "title_hi": "भारत में वन एवं जल संरक्षण के ऐतिहासिक मील के पत्थर (1731–2014)",
      "title_en": "Historic Milestones of Forest & Water Conservation in India (1731–2014)",
      "events": [
        {
          "year": "1731",
          "title_hi": "अमृता देवी बिश्नोई बलिदान (खेजराली, जोधपुर)",
          "title_en": "Amrita Devi Bishnoi Sacrifice (Khejarli, Jodhpur)",
          "detail_hi": "खेजरी वृक्षों की रक्षा हेतु अमृता देवी व 363 लोगों का बलिदान; इसी नाम से राष्ट्रीय वन्यजीव पुरस्कार।",
          "detail_en": "Amrita Devi & 363 villagers gave their lives to save Khejri trees; national award instituted in her memory.",
          "highlight": true
        },
        {
          "year": "1970s",
          "title_hi": "चिपको आंदोलन (रेणी गाँव, गढ़वाल)",
          "title_en": "Chipko Andolan (Reni Village, Garhwal)",
          "detail_hi": "सुंदरलाल बहुगुणा व स्थानीय महिलाओं ने वृक्षों से चिपककर ठेकेदारों को पेड़ काटने से रोका।",
          "detail_en": "Local women led by Sunderlal Bahuguna hugged trees to stop commercial logging in Garhwal.",
          "highlight": true
        },
        {
          "year": "1972",
          "title_hi": "अराबाड़ी साल वन (मिदनापुर, पश्चिम बंगाल)",
          "title_en": "Arabari Sal Forest Revival (West Bengal)",
          "detail_hi": "वन अधिकारी ए.के. बनर्जी ने ग्रामवासियों को 25% लाभ हिस्सेदारी देकर 1,272 हेक्टेयर साल वन को 12.5 करोड़ का बनाया।",
          "detail_en": "Officer A.K. Banerjee partnered with villagers (25% harvest share) reviving 1,272 ha of Sal forest worth Rs 12.5 crore."
        },
        {
          "year": "1985",
          "title_hi": "गंगा कार्य योजना (Ganga Action Plan)",
          "title_en": "Ganga Action Plan Launched",
          "detail_hi": "गंगा नदी के जल की गुणवत्ता सुधारने हेतु प्रथम राष्ट्रीय कार्य योजना।",
          "detail_en": "India first major river restoration plan to improve Ganga water quality."
        },
        {
          "year": "2014",
          "title_hi": "नमामि गंगे कार्यक्रम",
          "title_en": "Namami Gange Programme",
          "detail_hi": "गंगा संरक्षण व स्वच्छता हेतु एकीकृत राष्ट्रीय मिशन (बिहार के सभी गंगा तट नगर शामिल)।",
          "detail_en": "Integrated national mission for Ganga rejuvenation covering all Ganga-bank towns of Bihar."
        }
      ]
    },
    "concept_md_hi": "### वनों के 4 प्रमुख दावेदार (Stakeholders — BSEB 2M/5M PYQ)\n1. **स्थानीय निवासी:** जो वन के भीतर या निकट रहते हैं और ईंधन, चारा, बाँस व फल के लिए वन पर निर्भर हैं (ये संपोषित उपयोग करते हैं)।\n2. **सरकारी वन विभाग:** जिसके पास भूमि का स्वामित्व है व वन संसाधनों का नियंत्रण है (पर एकल-पादप जैसे पाइन/सागौन/यूकेलिप्टस लगाने से **जैव विविधता** घटती है!)।\n3. **उद्योगपति:** जो तेंदू पत्ता (बीड़ी), कागज़ व इमारती लकड़ी के लिए वनों को कच्चा माल मानते हैं।\n4. **वन्यजीव एवं प्रकृति प्रेमी:** जो वनों को उनकी मूल **जैव विविधता (Biodiversity Hotspots)** के रूप में बचाना चाहते हैं।\n\n### वन प्रबंधन में जन-भागीदारी के 3 स्वर्णिम उदाहरण\n- **चिपको आंदोलन:** 1970 के दशक में गढ़वाल के **रेणी गाँव** से शुरू हुआ (नेतृत्व: **सुंदरलाल बहुगुणा** व गौरा देवी)।\n- **अमृता देवी बिश्नोई:** 1731 में राजस्थान के जोधपुर के पास खेजराली गाँव में **खेजरी वृक्षों** हेतु 363 लोगों का बलिदान।\n- **अराबाड़ी वन (1972):** पश्चिम बंगाल के मिदनापुर जिले में वन अधिकारी **ए.के. बनर्जी** ने स्थानीय लोगों को रोजगार व अंतिम फसल में 25% हिस्सेदारी देकर नष्ट हो चुके **साल (Sal)** वनों को 1983 तक ₹12.5 करोड़ मूल्य का समृद्ध वन बना दिया।",
    "concept_md_en": "### 4 Major Stakeholders of Forests (BSEB 2M/5M PYQ)\n1. **Local People:** Living in or around forests, relying sustainably on firewood, fodder, bamboo, and fruits.\n2. **Forest Department:** Government body owning land and controlling resources (note: monoculture plantations of pine, teak, or eucalyptus destroy **biodiversity**!).\n3. **Industrialists:** View forests as raw-material depots for tendu leaves, paper mills, and timber.\n4. **Wildlife & Nature Enthusiasts:** Strive to conserve forests as rich **Biodiversity Hotspots**.\n\n### 3 Golden Examples of Community Forest Conservation\n- **Chipko Movement:** Began in the 1970s in **Reni village, Garhwal** (led by **Sunderlal Bahuguna** & Gaura Devi).\n- **Amrita Devi Bishnoi:** Sacrificed life with 363 villagers in 1731 at Khejarli (Jodhpur) protecting **Khejri trees**.\n- **Arabari Forest (1972):** Forest Officer **A.K. Banerjee** in Midnapore (West Bengal) involved locals with employment & 25% harvest share, turning degraded **Sal** forests into an asset worth Rs 12.5 crore by 1983.",
    "exam_tip_hi": "BSEB का हर साल आने वाला MCQ: \"चिपको आंदोलन किससे संबंधित है?\" → **वन संरक्षण (पेड़ों को काटने से बचाना)**! \"अमृता देवी बिश्नोई पुरस्कार किस क्षेत्र में दिया जाता है?\" → **जीव/वन्यजीव संरक्षण**! \"अराबाड़ी में किस वृक्ष का संरक्षण हुआ?\" → **साल (Sal)**।",
    "exam_tip_en": "Annual BSEB MCQs: Chipko Movement -> **Forest conservation**; Amrita Devi Bishnoi Award -> **Wildlife conservation**; Arabari forest tree -> **Sal**.",
    "glossary_terms": [
      {
        "term_hi": "जैव विविधता तप्त स्थल",
        "term_en": "Biodiversity Hotspot",
        "pronunciation_hi": "बायोडायवर्सिटी हॉटस्पॉट",
        "definition_hi": "वह क्षेत्र (जैसे वन) जहाँ विभिन्न प्रकार के पेड़-पौधे, जीव-जंतु व सूक्ष्मजीव प्रचुर संख्या में पाए जाते हैं।",
        "definition_en": "Region such as a natural forest rich in diverse species of plants, animals, and microbes."
      },
      {
        "term_hi": "दावेदार (स्टेकहोल्डर)",
        "term_en": "Stakeholder",
        "pronunciation_hi": "स्टेकहोल्डर",
        "definition_hi": "वह व्यक्ति या समूह जिसका किसी प्राकृतिक संसाधन (जैसे वन) में प्रत्यक्ष हित या निर्भरता हो।",
        "definition_en": "Any person or group with a direct interest or stake in a natural resource like forests."
      }
    ],
    "quick_check": {
      "q_hi": "पश्चिम बंगाल के अराबाड़ी वन क्षेत्र में किन वृक्षों की बहुलता थी और इस सफल परियोजना का नेतृत्व किस अधिकारी ने किया?",
      "q_en": "Which tree dominated the Arabari forest in West Bengal, and which officer led its revival?",
      "answer_hi": "**साल (Sal)** के वृक्ष; नेतृत्व वन अधिकारी **ए.के. बनर्जी (A.K. Banerjee)** ने 1972 में किया।",
      "answer_en": "**Sal** trees; led by Forest Officer **A.K. Banerjee** in 1972."
    }
  },
  {
    "id": "sci16-sec3",
    "order": 3,
    "heading_hi": "3. बिहार की गौरवशाली आहर-पइन प्रणाली, जल संचयन और बड़े बाँधों के विवाद",
    "heading_en": "3. Bihar Proud Ahar-Pyne System, Water Harvesting & Big Dam Debates",
    "analogy_hi": "सैकड़ों साल पहले से ही दक्षिणी बिहार (मगध — गया, नवादा, नालंदा, जहानाबाद) के किसानों ने बिना सीमेंट-कंक्रीट के जल प्रबंधन की अद्भुत तकनीक बनाई — **आहर और पइन (Ahar-Pyne)**! *पइन* नदी से खेतों तक पानी लाने वाली नहर है और *आहर* तीन तरफ से बाँध से घिरा जलाशय जो मानसून का पानी रोककर रबी-खरीफ सिंचाई और **भूजल पुनर्भरण (Groundwater Recharge)** करता है!",
    "analogy_en": "Centuries ago, farmers of South Bihar (Magadh — Gaya, Nawada, Nalanda, Jehanabad) engineered a brilliant traditional water harvesting marvel — **Ahar and Pyne**! A *Pyne* is a diversion channel from seasonal rivers, and an *Ahar* is a three-sided catchment embankment that stores monsoon runoff for irrigation and **groundwater recharge**!",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "बिहार की पारंपरिक आहर-पइन जल संचयन एवं भूजल पुनर्भरण प्रणाली",
      "title_en": "Traditional Ahar-Pyne Water Harvesting & Groundwater Recharge in Bihar",
      "caption_hi": "पइन नहर द्वारा बरसाती जल आहर जलाशय में संचित होता है; पानी रिसकर भूमिगत जलस्तर (कुएँ/चापाकल) को ऊँचा बनाए रखता है।",
      "caption_en": "Monsoon runoff channeled via Pyne collects in the Ahar catchment basin, percolating downward to recharge underground aquifers.",
      "viewBox": "0 0 640 270",
      "elements": [
        {
          "kind": "rect",
          "x": 30,
          "y": 165,
          "width": 580,
          "height": 85,
          "rx": 4,
          "fill": "#FEF3C7",
          "stroke": "#B45309",
          "strokeWidth": 2
        },
        {
          "kind": "rect",
          "x": 30,
          "y": 210,
          "width": 580,
          "height": 40,
          "rx": 4,
          "fill": "#DBEAFE",
          "stroke": "#1E3A8A",
          "strokeWidth": 2
        },
        {
          "kind": "polygon",
          "points": "30,165 130,110 185,165",
          "fill": "#D97706",
          "stroke": "#92400E",
          "strokeWidth": 2
        },
        {
          "kind": "polygon",
          "points": "185,165 440,165 420,125 205,125",
          "fill": "#60A5FA",
          "stroke": "#1D4ED8",
          "strokeWidth": 2.5
        },
        {
          "kind": "polygon",
          "points": "440,165 475,105 510,165",
          "fill": "#92400E",
          "stroke": "#78350F",
          "strokeWidth": 2
        },
        {
          "kind": "arrow",
          "x1": 110,
          "y1": 95,
          "x2": 200,
          "y2": 132,
          "stroke": "#2563EB",
          "strokeWidth": 3
        },
        {
          "kind": "arrow",
          "x1": 265,
          "y1": 168,
          "x2": 265,
          "y2": 206,
          "stroke": "#059669",
          "strokeWidth": 2.5
        },
        {
          "kind": "arrow",
          "x1": 355,
          "y1": 168,
          "x2": 355,
          "y2": 206,
          "stroke": "#059669",
          "strokeWidth": 2.5
        },
        {
          "kind": "rect",
          "x": 535,
          "y": 120,
          "width": 22,
          "height": 105,
          "rx": 2,
          "fill": "#F8FAFC",
          "stroke": "#334155",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 108,
          "y": 78,
          "text_hi": "पइन (वर्षा जल नहर)",
          "text_en": "Pyne (Diversion Channel)",
          "fill": "#1D4ED8",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 312,
          "y": 148,
          "text_hi": "आहर (संचित जल भंडार)",
          "text_en": "Ahar (Water Reservoir)",
          "fill": "#FFFFFF",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 475,
          "y": 94,
          "text_hi": "मिट्टी का बाँध",
          "text_en": "Earthen Bund",
          "fill": "#92400E",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 312,
          "y": 234,
          "text_hi": "भूमिगत जल स्तर (Groundwater Recharge)",
          "text_en": "Recharged Underground Water Table",
          "fill": "#1E3A8A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 546,
          "y": 110,
          "text_hi": "कुआँ/चापाकल",
          "text_en": "Dug Well",
          "fill": "#0F172A",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        }
      ]
    },
    "concept_md_hi": "### बड़े बाँध (टिहरी बाँध — गंगा, सरदार सरोवर — नर्मदा) की 3 प्रमुख समस्याएँ (2M/5M PYQ)\n1. **सामाजिक समस्या:** बड़ी संख्या में किसानों व आदिवासियों का **विस्थापन** होता है और उन्हें उचित मुआवज़ा व पुनर्वास नहीं मिल पाता (नर्मदा बचाओ आंदोलन)।\n2. **आर्थिक समस्या:** इनमें जनता का अत्यधिक धन लगता है और उस अनुपात में समान लाभ सब तक नहीं पहुँचता।\n3. **पर्यावरणीय समस्या:** विशाल स्तर पर **वनों का विनाश** तथा जैव विविधता की भारी क्षति होती है।\n\n### भूमिगत जल संचयन (जल संभर प्रबंधन) के 4 महा-लाभ (BSEB PYQ)\n1. भूमि के नीचे संचित जल **वाष्प बनकर उड़ता नहीं** है।\n2. यह आसपास के कुओं व चापाकलों के **जलस्तर का पुनर्भरण** करता है और बड़े क्षेत्र में वनस्पति को नमी देता है।\n3. यह **मच्छरों के प्रजनन** के लिए खुला स्थान नहीं देता।\n4. यह मानव एवं जंतु अपशिष्ट के संदूषण से **सुरक्षित** रहता है।",
    "concept_md_en": "### 3 Major Problems with Large Dams (Tehri on Ganga, Sardar Sarovar on Narmada)\n1. **Social Problems:** Displace large numbers of peasants and tribals without adequate compensation or rehabilitation (Narmada Bachao Andolan).\n2. **Economic Problems:** Swallow huge amounts of public money without delivering proportionate equitable benefits.\n3. **Environmental Problems:** Cause massive **deforestation** and severe loss of biological diversity.\n\n### 4 Key Advantages of Storing Water Underground (Watershed Management)\n1. Stored underground water **does not evaporate**.\n2. Spreads out to **recharge wells and handpumps** and provides moisture to vegetation over a wide area.\n3. Does **not provide breeding grounds for mosquitoes** like stagnant open pools.\n4. Remains **protected from contamination** by human and animal waste.",
    "exam_tip_hi": "बिहार बोर्ड का गर्व व सुपर-हॉट MCQ: \"बिहार में जल संचयन की पारंपरिक विधि कौन-सी है?\" → **आहर तथा पइन (Ahar and Pyne)**! और \"टिहरी बाँध किस नदी पर है?\" → **गंगा (भागीरथी)**; \"सरदार सरोवर बाँध?\" → **नर्मदा नदी**।",
    "exam_tip_en": "Bihar pride & guaranteed BSEB MCQs: Traditional water harvesting in Bihar -> **Ahar & Pyne**! Tehri Dam -> **Ganga**; Sardar Sarovar Dam -> **Narmada**.",
    "glossary_terms": [
      {
        "term_hi": "आहर और पइन",
        "term_en": "Ahar and Pyne",
        "pronunciation_hi": "आहर-पइन",
        "definition_hi": "दक्षिणी बिहार की पारंपरिक जल संचयन प्रणाली जिसमें पइन नहरें वर्षा जल को आहर जलाशयों में एकत्रित करती हैं।",
        "definition_en": "Traditional South Bihar water harvesting system using Pyne channels to fill three-sided Ahar basins."
      },
      {
        "term_hi": "जल संभर प्रबंधन",
        "term_en": "Watershed Management",
        "pronunciation_hi": "वाटरशेड मैनेजमेंट",
        "definition_hi": "वैज्ञानिक मृदा एवं जल संरक्षण जिससे जैव-मात्रा उत्पादन बढ़े और सूखे-बाढ़ पर नियंत्रण रहे।",
        "definition_en": "Scientific soil and water conservation aimed at raising biomass production and preventing droughts/floods."
      }
    ],
    "quick_check": {
      "q_hi": "हिमाचल प्रदेश में लगभग 400 वर्ष पुरानी पारंपरिक नहर सिंचाई व्यवस्था को क्या कहते हैं?",
      "q_en": "What is the 400-year-old traditional canal irrigation system of Himachal Pradesh called?",
      "answer_hi": "**कुल्ह (Kulh)** — जिसका प्रबंधन स्थानीय ग्रामवासी मिल-जुलकर करते थे।",
      "answer_en": "**Kulh** — managed cooperatively by local village communities."
    }
  },
  {
    "id": "sci16-sec4",
    "order": 4,
    "heading_hi": "4. राज्यों की जल संचयन प्रणालियाँ तथा कोयला व पेट्रोलियम संरक्षण",
    "heading_en": "4. Traditional Water Systems Across India & Coal-Petroleum Conservation",
    "analogy_hi": "अनुमान है कि वर्तमान दर से उपयोग जारी रहा तो दुनिया के **पेट्रोलियम भंडार लगभग 40 वर्षों** में और **कोयला लगभग 200 वर्षों** में समाप्त हो जाएगा! बिहार के प्रत्येक छात्र की छोटी आदतें — जैसे पास के बाज़ार पैदल या साइकिल से जाना, LED बल्ब लगाना और ट्रैफिक लाइट पर बाइक बंद करना — लाखों टन $\\text{CO}_2$ बचा सकती हैं!",
    "analogy_en": "At current usage rates, global **petroleum reserves may last only ~40 years** and **coal ~200 years**! Simple student habits across Bihar — cycling to nearby markets, using LED bulbs, and turning off engines at railway crossings — can save thousands of tonnes of $\\text{CO}_2$!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "भारत के विभिन्न राज्यों की पारंपरिक जल संचयन प्रणालियाँ (BSEB Match Master)",
      "title_en": "Traditional Water Harvesting Systems Across Indian States (BSEB Master)",
      "headers_hi": [
        "राज्य / क्षेत्र",
        "पारंपरिक जल संचयन प्रणाली का नाम"
      ],
      "headers_en": [
        "State / Region",
        "Traditional Water Harvesting Name"
      ],
      "rows": [
        {
          "cells_hi": [
            "बिहार",
            "आहर तथा पइन (Ahar & Pyne)"
          ],
          "cells_en": [
            "Bihar",
            "Ahar and Pyne"
          ]
        },
        {
          "cells_hi": [
            "राजस्थान",
            "खादिन, बड़े पात्र व नाड़ी (Khadin, Tanks, Nadi)"
          ],
          "cells_en": [
            "Rajasthan",
            "Khadin, Tanks and Nadis"
          ]
        },
        {
          "cells_hi": [
            "महाराष्ट्र",
            "बंधारस एवं ताल (Bandharas & Tals)"
          ],
          "cells_en": [
            "Maharashtra",
            "Bandharas and Tals"
          ]
        },
        {
          "cells_hi": [
            "मध्य प्रदेश व उत्तर प्रदेश",
            "बुंधिस (Bundhis)"
          ],
          "cells_en": [
            "Madhya Pradesh & UP",
            "Bundhis"
          ]
        },
        {
          "cells_hi": [
            "हिमाचल प्रदेश",
            "कुल्ह (Kulh)"
          ],
          "cells_en": [
            "Himachal Pradesh",
            "Kulhs"
          ]
        },
        {
          "cells_hi": [
            "तमिलनाडु / केरल / कर्नाटक",
            "एरिस (तमिलनाडु), सुरंगम (केरल), कट्टा (कर्नाटक)"
          ],
          "cells_en": [
            "Tamil Nadu / Kerala / Karnataka",
            "Eris (TN), Surangams (Kerala), Kattas (Karnataka)"
          ]
        }
      ]
    },
    "concept_md_hi": "### कोयला व पेट्रोलियम का सीमित भंडार और प्रदूषण\n- कोयला और पेट्रोलियम में कार्बन के अतिरिक्त **हाइड्रोजन, नाइट्रोजन तथा सल्फर** भी होते हैं।\n- पूर्ण दहन से $\\text{CO}_2$ (ग्रीनहाउस गैस $\\to$ ग्लोबल वार्मिंग) तथा **अपर्याप्त वायु (अपूर्ण दहन)** में अत्यंत विषैली **कार्बन मोनोऑक्साइड ($\\text{CO}$)** गैस बनती है। साथ ही $\\text{SO}_2$ व $\\text{NO}_2$ अम्ल वर्षा करते हैं।\n- **अनुमानित आयु:** ज्ञात **पेट्रोलियम भंडार ~40 वर्ष** और **कोयला ~200 वर्ष** ही चलेंगे।\n\n### व्यक्तिगत स्तर पर कोयला व पेट्रोलियम बचाने के 5 सरल उपाय\n1. निजी वाहन की जगह **बस/सार्वजनिक परिवहन** या **साइकिल/पैदल** चलना।\n2. घर में साधारण बल्ब की जगह **LED / CFL** बल्ब का उपयोग।\n3. लिफ्ट की जगह **सीढ़ियों** का उपयोग करना।\n4. सर्दियों में हीटर/सिगड़ी की जगह **एक अतिरिक्त स्वेटर** पहनना।\n5. सौर कुकर और सौर जल तापक जैसे नवीकरणीय विकल्पों को अपनाना।",
    "concept_md_en": "### Finite Reserves & Pollution of Coal and Petroleum\n- Besides carbon, coal and petroleum contain **hydrogen, nitrogen, and sulphur**.\n- Complete combustion releases greenhouse gas $\\text{CO}_2$ (global warming), while **incomplete combustion** in insufficient air produces highly poisonous **Carbon Monoxide ($\\text{CO}$)**, along with acidic oxides of N and S.\n- **Estimated Life:** Known **petroleum reserves ~40 years** and **coal ~200 years**.\n\n### 5 Simple Personal Steps to Conserve Coal & Petroleum\n1. Take **public transport / bicycle / walk** instead of personal vehicles.\n2. Replace incandescent bulbs with **LED / CFL** lamps.\n3. Use **stairs** instead of lifts.\n4. Wear an **extra sweater** in winter instead of electric room heaters.\n5. Adopt solar cookers and solar water heaters.",
    "exam_tip_hi": "BSEB का प्रसिद्ध प्रश्न: \"अपूर्ण दहन (कम ऑक्सीजन) में कोयला जलाने पर कौन-सी विषैली गैस बनती है?\" → **कार्बन मोनोऑक्साइड ($\\text{CO}$)**!",
    "exam_tip_en": "Key BSEB MCQ: Burning coal in insufficient oxygen (incomplete combustion) releases deadly poisonous **Carbon Monoxide ($\\text{CO}$)**!",
    "glossary_terms": [
      {
        "term_hi": "खादिन (Khadin)",
        "term_en": "Khadin",
        "pronunciation_hi": "खादिन",
        "definition_hi": "राजस्थान की पारंपरिक जल संचयन संरचना जो वर्षा जल रोककर भूजल पुनर्भरण व खेती में सहायक होती है।",
        "definition_en": "Traditional Rajasthani earthen embankment structure storing rainwater for farming and groundwater recharge."
      },
      {
        "term_hi": "कार्बन मोनोऑक्साइड (CO)",
        "term_en": "Carbon Monoxide (CO)",
        "pronunciation_hi": "कार्बन मोनोऑक्साइड",
        "definition_hi": "जीवाश्म ईंधन के अपर्याप्त ऑक्सीजन में जलने से बनने वाली अत्यंत विषैली गैस।",
        "definition_en": "Highly toxic gas generated by incomplete combustion of fossil fuels in limited air."
      }
    ],
    "quick_check": {
      "q_hi": "यदि हम वर्तमान दर से उपयोग करते रहे, तो ज्ञात पेट्रोलियम और कोयले के भंडार लगभग कितने वर्षों में समाप्त हो जाएँगे?",
      "q_en": "At current consumption rates, roughly how many years will known petroleum and coal reserves last?",
      "answer_hi": "**पेट्रोलियम लगभग 40 वर्षों** में और **कोयला लगभग 200 वर्षों** में समाप्त हो जाएगा।",
      "answer_en": "**Petroleum in about 40 years** and **coal in about 200 years**."
    }
  },
  {
    "id": "sci16-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (NCERT/SCERT बिहार) के संपूर्ण अभ्यास प्रश्नोत्तर",
    "heading_en": "5. Complete Textbook (NCERT/SCERT Bihar) Exercise Solutions",
    "analogy_hi": "अध्याय 16 के सभी 7 पाठ्यपुस्तक अभ्यास प्रश्न (Q1 से Q7) सरल, व्यावहारिक और सीधे बिहार बोर्ड के 2-अंकीय व 5-अंकीय प्रश्नों में पूछे जाते हैं।",
    "analogy_en": "All 7 textbook exercise questions (Q1 to Q7) of Chapter 16 are practical, high-scoring, and frequently appear in BSEB 2M and 5M sections.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "अध्याय 16 पाठ्यपुस्तक अभ्यास — संपूर्ण उत्तर तालिका",
      "title_en": "Chapter 16 Textbook Exercise — Complete Solutions Table",
      "headers_hi": [
        "अभ्यास प्रश्न",
        "सटीक बोर्ड उत्तर"
      ],
      "headers_en": [
        "Exercise Q.",
        "Exact Board Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "Q1: घर को पर्यावरण-मित्र बनाने हेतु आप क्या परिवर्तन करेंगे?",
            "5R अपनाना: LED बल्ब, टपकते नल बंद करना, कपड़े के थैले, गीले-सूखे कचरे का पृथक्करण व सौर ऊर्जा।"
          ],
          "cells_en": [
            "Q1: Changes to make your home more environment-friendly?",
            "Apply 5R: LED bulbs, repair leaking taps, cloth bags, waste segregation, and solar appliances."
          ]
        },
        {
          "cells_hi": [
            "Q2: विद्यालय में पर्यावरण-अनुकूल बनाने हेतु 3 सुझाव दें।",
            "परिसर में वृक्षारोपण, वर्षा जल संचयन, खाली कक्षाओं के पंखे-बल्ब बंद करना व प्लास्टिक-मुक्त कैंपस।"
          ],
          "cells_en": [
            "Q2: Suggest 3 eco-friendly changes in your school.",
            "Tree plantation, rainwater harvesting, switching off empty-room fans/lights, plastic-free campus."
          ]
        },
        {
          "cells_hi": [
            "Q3: वनों के 4 प्रमुख दावेदार कौन हैं? प्रबंधन का अधिकार किसे होना चाहिए?",
            "स्थानीय निवासी, वन विभाग, उद्योगपति व प्रकृति प्रेमी; स्थानीय निवासियों की भागीदारी (अराबाड़ी मॉडल) सर्वश्रेष्ठ।"
          ],
          "cells_en": [
            "Q3: Who are the 4 forest stakeholders? Who should manage forests?",
            "Locals, forest dept, industrialists, nature lovers; participatory management with locals (Arabari model) works best."
          ]
        },
        {
          "cells_hi": [
            "Q4: वन, जल और कोयला-पेट्रोलियम के प्रबंधन में एक नागरिक की भूमिका?",
            "कागज़ बचाना व पौधारोपण (वन); जल संचयन व रिसाव रोकना (जल); साइकिल/सार्वजनिक बस व LED (ईंधन)।"
          ],
          "cells_en": [
            "Q4: Individual role in managing forests, water, and coal/petroleum?",
            "Save paper & plant trees (forests); harvest rainwater (water); cycle/bus & LEDs (fossil fuels)."
          ]
        },
        {
          "cells_hi": [
            "Q5: विभिन्न प्राकृतिक उत्पादों की खपत कम करने हेतु आप क्या कर सकते हैं?",
            "5R सिद्धांत का पालन — अनावश्यक खरीदारी से इनकार, वस्तुओं का पुनः उपयोग, भोजन व जल की बर्बादी रोकना।"
          ],
          "cells_en": [
            "Q5: How can you reduce consumption of natural resources?",
            "Follow 5Rs — refuse unnecessary goods, reuse containers, avoid wasting food, water & power."
          ]
        },
        {
          "cells_hi": [
            "Q6–Q7: जल संरक्षण व संपोषित विकास हेतु दीर्घकालिक दृष्टिकोण क्यों आवश्यक है?",
            "ताकि संसाधन केवल कुछ अमीरों तक सीमित न रहकर समाज के सभी वर्गों और आने वाली पीढ़ियों को समान रूप से मिलें।"
          ],
          "cells_en": [
            "Q6-Q7: Why is a long-term perspective needed for sustainable resource use?",
            "So resources remain available equitably to all sections of society and future generations alike."
          ]
        }
      ]
    },
    "concept_md_hi": "### प्रमुख पाठ्यपुस्तक प्रश्नों के अतिरिक्त बोर्ड उत्तर\n\n**प्रश्न:** संसाधनों के दोहन के लिए कम अवधि के उद्देश्य के क्या लाभ हो सकते हैं? यह दीर्घ अवधि के दृष्टिकोण से कैसे भिन्न है?\n- **कम अवधि का लाभ:** वर्तमान पीढ़ी को तुरंत उच्च आर्थिक लाभ व तेज़ औद्योगिक वृद्धि मिलती है, पर संसाधन शीघ्र समाप्त होकर पर्यावरण नष्ट होता है।\n- **दीर्घ अवधि का दृष्टिकोण (संपोषित प्रबंधन):** संसाधनों का संतुलित उपयोग होता है जिससे वर्तमान के साथ-साथ भावी पीढ़ियाँ भी लाभान्वित हों और जैव विविधता सुरक्षित रहे।\n\n**प्रश्न:** संसाधनों का समान वितरण क्यों आवश्यक है? कौन-सी शक्तियाँ इसके विरुद्ध कार्य करती हैं?\n- पृथ्वी के संसाधनों पर अमीर और गरीब सभी का समान अधिकार है। केवल मुनाफा चाहने वाले स्वार्थी उद्योगपति, लालच और भ्रष्टाचार समान वितरण के विरुद्ध कार्य करते हैं।",
    "concept_md_en": "### Additional Key Textbook Exercise Solutions\n\n**Q:** Advantages of short-term exploitation vs long-term sustainable perspective:\n- **Short-term aim:** Delivers rapid immediate profit and industrial output, but quickly exhausts resources and damages ecosystems.\n- **Long-term (sustainable) aim:** Balances present needs with conservation so future generations inherit healthy forests, clean water, and biodiversity.\n\n**Q:** Why is equitable distribution of resources essential, and what forces oppose it?\n- Everyone — rich and poor alike — has an equal right to nature resources. Greed, short-sighted profiteering, and corruption work against equitable distribution.",
    "exam_tip_hi": "यदि परीक्षा में \"3R\" या \"5R\" पूछे जाएँ: 3R = Reduce, Reuse, Recycle; 5R = **Refuse, Reduce, Reuse, Repurpose, Recycle** — दोनों के हिंदी अर्थ साथ में जरूर लिखें!",
    "exam_tip_en": "Know both sets: 3R = Reduce, Reuse, Recycle; 5R = **Refuse, Reduce, Reuse, Repurpose, Recycle**!",
    "glossary_terms": [
      {
        "term_hi": "पुनः उपयोग (Reuse)",
        "term_en": "Reuse",
        "pronunciation_hi": "रीयूज़",
        "definition_hi": "किसी वस्तु को बिना ऊर्जा खर्च किए बार-बार उपयोग करना (पुनर्चक्रण से अधिक पर्यावरण-मित्र)।",
        "definition_en": "Using an item repeatedly without spending industrial energy (even greener than recycling)."
      },
      {
        "term_hi": "जैव विविधता",
        "term_en": "Biodiversity",
        "pronunciation_hi": "बायोडायवर्सिटी",
        "definition_hi": "किसी क्षेत्र में पाए जाने वाले जीव-जंतुओं, पेड़-पौधों व सूक्ष्मजीवों की प्रजातियों की विविधता।",
        "definition_en": "Variety of plant, animal, and microbial species found in a given habitat or forest."
      }
    ],
    "quick_check": {
      "q_hi": "जैव विविधता के विशिष्ट स्थल (Biodiversity Hotspots) किन्हें कहा जाता है?",
      "q_en": "What are called \"Biodiversity Hotspots\" in this chapter?",
      "answer_hi": "**वनों (Forests)** को जैव विविधता के विशिष्ट स्थल कहा जाता है क्योंकि उनमें सर्वाधिक प्रजातियाँ निवास करती हैं।",
      "answer_en": "**Forests** are called biodiversity hotspots because they harbour the widest variety of life forms."
    }
  },
  {
    "id": "sci16-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड विगत वर्षों के प्रश्न (BSEB PYQ 2018–2025 मास्टर बैंक)",
    "heading_en": "6. Bihar Board Previous Years Questions (BSEB PYQ 2018–2025 Master Bank)",
    "analogy_hi": "अध्याय 16 बिहार बोर्ड का सबसे प्रिय और स्कोरिंग पर्यावरण अध्याय है — चिपको आंदोलन, अमृता देवी बिश्नोई, गंगा कार्य योजना, टिहरी बाँध और बिहार के आहर-पइन से हर वर्ष प्रश्न आते हैं!",
    "analogy_en": "Chapter 16 is a perennial BSEB favourite — Chipko Movement, Amrita Devi Bishnoi, Ganga Action Plan, Tehri Dam, and Bihar Ahar-Pyne appear almost every single year!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB 2018–2025 महा-दोहराए गए प्रश्न (प्राकृतिक संसाधन प्रबंधन PYQ)",
      "title_en": "BSEB 2018–2025 Most Repeated Questions (Natural Resources PYQ)",
      "headers_hi": [
        "वर्ष व प्रकार",
        "पूछा गया प्रश्न",
        "सटीक उत्तर"
      ],
      "headers_en": [
        "Year & Type",
        "Asked Question",
        "Exact Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "2018, 2020, 2023, 2025 (MCQ)",
            "चिपको आंदोलन के प्रमुख प्रणेता कौन थे और यह कहाँ से शुरू हुआ?",
            "सुंदरलाल बहुगुणा; गढ़वाल (उत्तराखंड) के रेणी गाँव से (1970 के दशक में)।"
          ],
          "cells_en": [
            "2018, 2020, 2023, 2025 (MCQ)",
            "Who led the Chipko Movement and where did it start?",
            "Sunderlal Bahuguna; Reni village in Garhwal (1970s)."
          ]
        },
        {
          "cells_hi": [
            "2019, 2021, 2024 (MCQ)",
            "बिहार में जल संचयन की पारंपरिक विधि कौन-सी है?",
            "आहर तथा पइन (Ahar and Pyne)।"
          ],
          "cells_en": [
            "2019, 2021, 2024 (MCQ)",
            "Traditional water harvesting method of Bihar?",
            "Ahar and Pyne."
          ]
        },
        {
          "cells_hi": [
            "2019, 2022, 2024 (MCQ)",
            "टिहरी बाँध किस नदी पर और किस राज्य में बना है?",
            "गंगा (भागीरथी) नदी पर, उत्तराखंड में।"
          ],
          "cells_en": [
            "2019, 2022, 2024 (MCQ)",
            "Tehri Dam is built on which river and in which state?",
            "River Ganga (Bhagirathi), in Uttarakhand."
          ]
        },
        {
          "cells_hi": [
            "2020, 2023, 2025 (MCQ)",
            "अमृता देवी बिश्नोई राष्ट्रीय पुरस्कार किस क्षेत्र में दिया जाता है?",
            "जीव / वन्यजीव संरक्षण (1731 में खेजरी वृक्षों के संरक्षण हेतु)।"
          ],
          "cells_en": [
            "2020, 2023, 2025 (MCQ)",
            "Amrita Devi Bishnoi National Award is given in which field?",
            "Wildlife conservation (for 1731 Khejri tree sacrifice)."
          ]
        },
        {
          "cells_hi": [
            "2021, 2024 (2M)",
            "वन एवं वन्यजीव संरक्षण के दो उपाय लिखें।",
            "अंधाधुंध कटाई पर रोक व वृक्षारोपण; स्थानीय जन-भागीदारी (अराबाड़ी/चिपको मॉडल) व अवैध शिकार पर प्रतिबंध।"
          ],
          "cells_en": [
            "2021, 2024 (2M)",
            "Write two measures for forest & wildlife conservation.",
            "Ban illegal felling/poaching + afforestation; participatory local management (Arabari/Chipko)."
          ]
        },
        {
          "cells_hi": [
            "2020, 2022, 2025 (2M)",
            "जल संचयन (Water Harvesting) के दो प्रमुख लाभ लिखें।",
            "भूमिगत जलस्तर का पुनर्भरण (वाष्पन नहीं) तथा सूखे में सिंचाई व स्वच्छ पेयजल उपलब्धता।"
          ],
          "cells_en": [
            "2020, 2022, 2025 (2M)",
            "State two key benefits of water harvesting.",
            "Recharges groundwater (no evaporation) and ensures irrigation & clean drinking water during drought."
          ]
        }
      ]
    },
    "concept_md_hi": "### बिहार बोर्ड 4/4 अंक पक्के करने के 3 अंतिम सूत्र\n1. **गंगा प्रदूषण जाँच:** दो वैज्ञानिक मानक — **pH मान** तथा **कोलिफॉर्म जीवाणु** की मात्रा।\n2. **बिहार कनेक्शन:** जल संचयन उत्तर में बिहार के **आहर-पइन (Ahar-Pyne)** का उल्लेख करने से उत्तर अत्यंत प्रभावी और स्थानीय संदर्भ से समृद्ध दिखता है!\n3. **बाँध बनाम स्थानीय जल संचयन:** बड़े बाँधों के 3 विवाद (सामाजिक विस्थापन, आर्थिक व्यय, पर्यावरणीय वन-नाश) तथा भूमिगत जल के 4 लाभ पक्के याद रखें।",
    "concept_md_en": "### 3 Final Keys for Full 4/4 Marks in BSEB\n1. **Ganga Quality Tests:** Mention both **pH measurement** and **Coliform bacteria count**.\n2. **Bihar Pride:** Highlighting **Ahar-Pyne** in water harvesting answers makes your copy stand out immediately.\n3. **Dams vs Groundwater:** Keep the 3 big-dam issues (social, economic, ecological) and 4 underground water benefits sharp.",
    "exam_tip_hi": "याद रखें: **सरदार सरोवर बाँध = नर्मदा नदी (गुजरात)**, **टिहरी बाँध = गंगा नदी (उत्तराखंड)**, **इंदिरा गांधी नहर = राजस्थान** — इन तीनों का मिलान हर वर्ष OMR में आता है!",
    "exam_tip_en": "Lock in the river-project trio: **Sardar Sarovar = Narmada**, **Tehri Dam = Ganga**, **Indira Gandhi Canal = Rajasthan**!",
    "glossary_terms": [
      {
        "term_hi": "चिपको आंदोलन",
        "term_en": "Chipko Movement",
        "pronunciation_hi": "चिपको मूवमेंट",
        "definition_hi": "1970 के दशक में गढ़वाल के रेणी गाँव में पेड़ों से चिपककर वनों को कटाई से बचाने का ऐतिहासिक जन-आंदोलन।",
        "definition_en": "Historic 1970s grassroots movement in Reni (Garhwal) where villagers hugged trees to stop logging."
      },
      {
        "term_hi": "नर्मदा बचाओ आंदोलन",
        "term_en": "Narmada Bachao Andolan",
        "pronunciation_hi": "नर्मदा बचाओ आंदोलन",
        "definition_hi": "नर्मदा नदी पर सरदार सरोवर बाँध की ऊँचाई बढ़ाने से होने वाले विस्थापन के विरुद्ध जन-आंदोलन।",
        "definition_en": "Social movement questioning the raising of Sardar Sarovar Dam height on the Narmada due to displacement."
      }
    ],
    "quick_check": {
      "q_hi": "राजस्थान में हरियाली लाने वाली प्रसिद्ध नहर कौन-सी है?",
      "q_en": "Which famous canal brought greenery to arid areas of Rajasthan?",
      "answer_hi": "**इंदिरा गांधी नहर (Indira Gandhi Canal)**।",
      "answer_en": "The **Indira Gandhi Canal**."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "1731 / 1970s",
      "fact_hi": "1731: अमृता देवी बिश्नोई (खेजरी वृक्ष, जोधपुर); 1970s: चिपको आंदोलन (रेणी, गढ़वाल — सुंदरलाल बहुगुणा)।",
      "fact_en": "1731: Amrita Devi Bishnoi (Khejri trees); 1970s: Chipko Movement (Reni, Garhwal)."
    },
    {
      "tag": "1972 Arabari",
      "fact_hi": "अराबाड़ी (पश्चिम बंगाल) में ए.के. बनर्जी ने स्थानीय सहभागिता से 1,272 हेक्टेयर साल वन बचाया।",
      "fact_en": "A.K. Banerjee revived 1,272 ha of Arabari Sal forest in 1972 through villager participation."
    },
    {
      "tag": "1985 GAP",
      "fact_hi": "गंगा कार्य योजना 1985 में शुरू हुई; मानव आँत का कोलिफॉर्म जीवाणु जल संदूषण का सूचक है।",
      "fact_en": "Ganga Action Plan began in 1985; intestinal Coliform bacteria indicates water pollution."
    },
    {
      "tag": "Ahar-Pyne",
      "fact_hi": "बिहार की पारंपरिक जल संचयन प्रणाली = आहर तथा पइन; राजस्थान = खादिन; हिमाचल = कुल्ह।",
      "fact_en": "Bihar traditional water harvesting = Ahar & Pyne; Rajasthan = Khadin; Himachal = Kulh."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "पुनर्चक्रण (Recycle) को पुनः उपयोग (Reuse) से बेहतर लिख देना।",
      "mistake_en": "Claiming Recycle is better than Reuse.",
      "fix_hi": "पुनः उपयोग (Reuse) बेहतर है क्योंकि इसमें पुनर्चक्रण की तरह कोई अतिरिक्त ऊर्जा खर्च नहीं होती।",
      "fix_en": "Reuse beats Recycle because Reuse consumes zero additional industrial energy."
    },
    {
      "mistake_hi": "टिहरी बाँध को नर्मदा नदी पर या सरदार सरोवर को गंगा नदी पर लिख देना।",
      "mistake_en": "Swapping the rivers of Tehri Dam and Sardar Sarovar Dam.",
      "fix_hi": "टिहरी बाँध = गंगा (भागीरथी) नदी; सरदार सरोवर बाँध = नर्मदा नदी।",
      "fix_en": "Tehri Dam = Ganga (Bhagirathi); Sardar Sarovar Dam = Narmada."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "चिपको आंदोलन, अमृता देवी बिश्नोई व अराबाड़ी वन प्रबंधन",
      "topic_en": "Chipko, Amrita Devi Bishnoi & Arabari Forest",
      "years": [
        "2018",
        "2020",
        "2023",
        "2025"
      ],
      "expected_marks": 2
    },
    {
      "topic_hi": "बिहार में आहर-पइन जल संचयन व भूमिगत जल के लाभ",
      "topic_en": "Bihar Ahar-Pyne Water Harvesting & Groundwater Benefits",
      "years": [
        "2019",
        "2021",
        "2024",
        "2025"
      ],
      "expected_marks": 2
    },
    {
      "topic_hi": "5R सिद्धांत, गंगा कार्य योजना (कोलिफॉर्म) व कोयला-पेट्रोलियम संरक्षण",
      "topic_en": "5R Principle, Ganga Plan (Coliform) & Fossil Fuel Conservation",
      "years": [
        "2019",
        "2022",
        "2024"
      ],
      "expected_marks": 3
    }
  ]
}$json$::jsonb,
  $json${
  "hindi_reviewed": true,
  "english_reviewed": true,
  "visuals_count": 6,
  "analogy_count": 6,
  "bseb_pyq_mapped": true,
  "syllabus_year": "2026-27"
}$json$::jsonb,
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
  'bseb-10-sci-ch16',
  2,
  'विद्यार्थी 5R सिद्धांत को दैनिक जीवन में अपना सकेंगे, गंगा प्रदूषण सूचक (कोलिफॉर्म) समझ सकेंगे, वन संरक्षण के ऐतिहासिक आंदोलनों से प्रेरणा ले सकेंगे तथा बिहार की आहर-पइन जल संचयन प्रणाली का महत्व समझा सकेंगे।',
  'Students will apply the 5R principle in daily life, explain Coliform water-quality testing, appreciate historic forest movements, and explain Bihar traditional Ahar-Pyne water harvesting.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "5R सिद्धांत, गंगा कार्य योजना व वन संरक्षण आंदोलन",
    "phase_en": "5R Principle, Ganga Action Plan & Forest Movements",
    "teacher_action_hi": "ब्लैकबोर्ड पर 5R के पाँचों चरण लिखें और समझाएँ कि Reuse क्यों Recycle से बेहतर है। अमृता देवी बिश्नोई (1731), चिपको आंदोलन और अराबाड़ी साल वन (1972) की प्रेरक कहानियाँ सुनाएँ।",
    "teacher_action_en": "Write all 5Rs on the board and prove why Reuse beats Recycle. Narrate the inspiring stories of Amrita Devi Bishnoi (1731), Chipko (1970s), and Arabari Sal Forest (1972).",
    "student_check_hi": "पूछें: गंगा जल के संदूषण की पहचान किस जीवाणु से होती है और अराबाड़ी में कौन-से वृक्ष बचाए गए?",
    "student_check_en": "Ask: Which bacteria indicates Ganga water pollution, and which tree was revived in Arabari?"
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "बिहार की आहर-पइन जल संचयन प्रणाली, बड़े बाँध व जीवाश्म ईंधन संरक्षण",
    "phase_en": "Bihar Ahar-Pyne Water Harvesting, Dams & Coal-Petroleum Conservation",
    "teacher_action_hi": "दक्षिणी बिहार के आहर-पइन का आरेख बोर्ड पर बनाएँ और भूमिगत जल के 4 लाभ समझाएँ। राज्यों की पारंपरिक जल प्रणालियाँ (खादिन, कुल्ह, बंधारस) व कोयला-पेट्रोलियम बचाने के 5 कदम बताएँ।",
    "teacher_action_en": "Sketch South Bihar Ahar-Pyne on the board and list the 4 advantages of groundwater recharge. Review state-wise harvesting names and 5 fossil-fuel saving habits.",
    "student_check_hi": "पूछें: भूमिगत जल संचयन के दो लाभ बताएँ और बिहार, राजस्थान व हिमाचल की जल प्रणालियों के नाम बताएँ।",
    "student_check_en": "Ask: State two benefits of underground water storage and name the traditional systems of Bihar, Rajasthan, and Himachal."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड सारांश: संपोषित संसाधन प्रबंधन मास्टर बॉक्स",
    "heading_en": "Blackboard Summary: Sustainable Management Master Box",
    "points_hi": [
      "5R: Refuse (इनकार), Reduce (कम), Reuse (पुनः उपयोग > Recycle), Repurpose, Recycle",
      "गंगा कार्य योजना = 1985 | जल संदूषण सूचक = कोलिफॉर्म जीवाणु (मानव आँत में)",
      "1731: अमृता देवी बिश्नोई (खेजरी) | 1970s: चिपको (रेणी, गढ़वाल) | 1972: अराबाड़ी साल वन",
      "जल संचयन: बिहार = आहर-पइन | राजस्थान = खादिन | हिमाचल = कुल्ह | टिहरी = गंगा | सरदार सरोवर = नर्मदा",
      "शेष भंडार: पेट्रोलियम ~40 वर्ष, कोयला ~200 वर्ष | अपूर्ण दहन -> विषैली CO गैस"
    ],
    "points_en": [
      "5R: Refuse, Reduce, Reuse (beats Recycle), Repurpose, Recycle",
      "Ganga Action Plan = 1985 | Contamination indicator = Coliform bacteria",
      "1731: Amrita Devi (Khejri) | 1970s: Chipko (Garhwal) | 1972: Arabari Sal Forest",
      "Water Harvesting: Bihar = Ahar-Pyne | Rajasthan = Khadin | HP = Kulh | Tehri = Ganga",
      "Estimated reserves: Petroleum ~40 yrs, Coal ~200 yrs | Incomplete burning -> toxic CO"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "मेरा गाँव — मेरा 5R संकल्प (समूह गतिविधि)",
    "title_en": "My Village — My 5R Pledge (Zero-Cost Group Activity)",
    "materials_hi": "कॉपी व चॉकबोर्ड",
    "materials_en": "Notebooks and chalkboard",
    "steps_hi": "कक्षा को 4 समूहों (वन, जल, ऊर्जा, कचरा) में बाँटें। प्रत्येक समूह अपने गाँव/मोहल्ले में लागू होने वाले 3 व्यावहारिक उपाय 5 मिनट में तैयार कर पूरी कक्षा के सामने प्रस्तुत करेगा।",
    "steps_en": "Divide the class into 4 groups (Forest, Water, Energy, Waste). Each group drafts 3 practical conservation actions for their village/town in 5 minutes and presents them orally."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "पर्यावरण संरक्षण के 5R सिद्धांत के पाँचों चरण एक-एक घरेलू उदाहरण सहित लिखें।",
    "task_en": "Write all 5 steps of the 5R principle with one household example each."
  },
  {
    "level": "BOARD",
    "task_hi": "बड़े बाँधों के निर्माण से उत्पन्न तीन प्रमुख समस्याओं और भूमिगत जल संचयन के चार लाभों को लिखें।",
    "task_en": "List the three major problems of large dams and four advantages of underground water storage."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "बिहार की पारंपरिक आहर-पइन जल संचयन प्रणाली पर एक संक्षिप्त सचित्र नोट लिखें और बताएँ कि यह सूखा-प्रभावित क्षेत्रों में कैसे वरदान है।",
    "task_en": "Write a short illustrated note on Bihar traditional Ahar-Pyne system and explain how it helps drought-prone areas."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र सोचते हैं कि कोलिफॉर्म जीवाणु स्वयं खतरनाक बीमारी फैलाता है।",
    "misconception_en": "Students think Coliform bacteria itself causes cholera.",
    "correction_hi": "स्पष्ट करें: कोलिफॉर्म मानव आँत का सामान्य हानिरहित जीवाणु है, पर नदी के जल में इसकी उपस्थिति बताती है कि जल में मल-जल व अन्य रोगजनक सूक्ष्मजीव मिल चुके हैं।",
    "correction_en": "Clarify: Coliform is normally harmless in human intestines, but its presence in river water signals sewage contamination carrying disease-causing pathogens."
  },
  {
    "misconception_hi": "छात्र वन विभाग द्वारा एक ही प्रजाति (सागौन/यूकेलिप्टस) के पेड़ लगाने को जैव विविधता संरक्षण मान लेते हैं।",
    "misconception_en": "Students think monoculture plantations of teak or eucalyptus boost biodiversity.",
    "correction_hi": "स्पष्ट करें: एकल-पादप रोपण (Monoculture) से विविध पशु-पक्षी व औषधीय पौधे नष्ट हो जाते हैं — प्राकृतिक मिश्रित वन ही सच्ची जैव विविधता हैं।",
    "correction_en": "Clarify: Monoculture destroys diverse wildlife and medicinal flora — natural mixed forests sustain true biodiversity."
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
    '10000023-0016-4000-8000-000000000001', 'bseb-10-sci', 'bseb-10-sci-ch16', '5R Principle', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2024',
    'पर्यावरण संरक्षण के 5R क्या हैं और Reuse क्यों Recycle से बेहतर है?',
    'What are the 5Rs of conservation and why is Reuse better than Recycle?',
    NULL, NULL,
    NULL,
    NULL,
    NULL,
    NULL,
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "पर्यावरण बचाने के 5R सिद्धांत के पाँचों शब्द बताएँ और बताएँ कि Reuse क्यों Recycle से श्रेष्ठ है।",
  "front_en": "Name all 5Rs of environmental conservation and state why Reuse beats Recycle.",
  "back_hi": "5R: Refuse (इनकार), Reduce (कम उपयोग), Reuse (पुनः उपयोग), Repurpose (पुनः प्रयोजन), Recycle (पुनर्चक्रण)। Reuse बेहतर है क्योंकि इसमें अतिरिक्त ऊर्जा खर्च नहीं होती।",
  "back_en": "5Rs: Refuse, Reduce, Reuse, Repurpose, Recycle. Reuse beats Recycle because Reuse spends zero extra industrial energy.",
  "mnemonic_hi": "5R: इनकार -> कम -> पुनः उपयोग -> नया प्रयोजन -> पुनर्चक्रण",
  "mnemonic_en": "Refuse -> Reduce -> Reuse -> Repurpose -> Recycle"
}$json$::jsonb,
    true
  ),
  (
    '10000023-0016-4000-8000-000000000002', 'bseb-10-sci', 'bseb-10-sci-ch16', 'Water Harvesting States', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2023',
    'बिहार, राजस्थान, हिमाचल प्रदेश और महाराष्ट्र की पारंपरिक जल संचयन प्रणालियाँ क्या हैं?',
    'Name the traditional water harvesting systems of Bihar, Rajasthan, Himachal Pradesh, and Maharashtra.',
    NULL, NULL,
    NULL,
    NULL,
    NULL,
    NULL,
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "बिहार, राजस्थान, हिमाचल प्रदेश और महाराष्ट्र की पारंपरिक जल संचयन प्रणालियों के नाम बताएँ।",
  "front_en": "State the traditional water harvesting systems of Bihar, Rajasthan, Himachal, and Maharashtra.",
  "back_hi": "बिहार = आहर तथा पइन; राजस्थान = खादिन व नाड़ी; हिमाचल प्रदेश = कुल्ह; महाराष्ट्र = बंधारस व ताल।",
  "back_en": "Bihar = Ahar & Pyne; Rajasthan = Khadin & Nadi; Himachal Pradesh = Kulh; Maharashtra = Bandharas & Tals.",
  "mnemonic_hi": "बिहार की शान = आहर और पइन (Ahar-Pyne)!",
  "mnemonic_en": "Bihar pride = Ahar and Pyne!"
}$json$::jsonb,
    true
  ),
  (
    '10000023-0016-4000-8000-000000000003', 'bseb-10-sci', 'bseb-10-sci-ch16', 'Conservation Movements Matching', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2024',
    'स्तंभ A के ऐतिहासिक संरक्षण प्रयासों को स्तंभ B के उनके सही स्थान/व्यक्तित्व से मिलाएँ:',
    'Match the historic conservation efforts in Column A with their exact place or leader in Column B:',
    NULL, NULL,
    'बिहार, राजस्थान, गढ़वाल और पश्चिम बंगाल की प्रमुख घटनाएँ जोड़ें!',
    'Connect the landmark efforts across Bihar, Rajasthan, Garhwal, and West Bengal!',
    'चिपको = गढ़वाल (रेणी), अमृता देवी = खेजरी वृक्ष (जोधपुर), अराबाड़ी = साल वन (ए.के. बनर्जी), आहर-पइन = बिहार।',
    'Chipko = Garhwal (Reni), Amrita Devi = Khejri trees (Jodhpur), Arabari = Sal forest (A.K. Banerjee), Ahar-Pyne = Bihar.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "प्रत्येक संरक्षण प्रयास को उसके सही तथ्य से मिलाएँ",
  "instruction_en": "Match each conservation milestone with its exact fact",
  "pairs": [
    {
      "id": "p1",
      "left_hi": "चिपको आंदोलन (1970s)",
      "left_en": "Chipko Movement (1970s)",
      "right_hi": "रेणी गाँव, गढ़वाल (सुंदरलाल बहुगुणा)",
      "right_en": "Reni village, Garhwal (Sunderlal Bahuguna)"
    },
    {
      "id": "p2",
      "left_hi": "अमृता देवी बिश्नोई (1731)",
      "left_en": "Amrita Devi Bishnoi (1731)",
      "right_hi": "खेजरी वृक्षों हेतु 363 लोगों का बलिदान",
      "right_en": "363 lives sacrificed for Khejri trees"
    },
    {
      "id": "p3",
      "left_hi": "अराबाड़ी वन परियोजना (1972)",
      "left_en": "Arabari Forest Project (1972)",
      "right_hi": "पश्चिम बंगाल में साल वनों का पुनरुद्धार",
      "right_en": "Sal forest revival in West Bengal"
    },
    {
      "id": "p4",
      "left_hi": "आहर तथा पइन (Ahar-Pyne)",
      "left_en": "Ahar and Pyne",
      "right_hi": "बिहार की पारंपरिक जल संचयन प्रणाली",
      "right_en": "Traditional water harvesting of Bihar"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000023-0016-4000-8000-000000000004', 'bseb-10-sci', 'bseb-10-sci-ch16', 'Coliform Pollution Indicator', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB 2023',
    'जल प्रदूषण के कोलिफॉर्म सूचक का सही वैज्ञानिक वाक्य बनाएँ:',
    'Arrange the tokens to form the exact statement on Coliform water contamination:',
    NULL, NULL,
    'नदी के जल में कोलिफॉर्म जीवाणु की उपस्थिति क्या प्रमाणित करती है?',
    'What does the presence of Coliform bacteria in river water indicate?',
    'जल में कोलिफॉर्म जीवाणु की उपस्थिति रोगजनक सूक्ष्मजीवों द्वारा जल संदूषण को दर्शाती है।',
    'The presence of Coliform bacteria in water indicates contamination by disease-causing microorganisms.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "सही क्रम में शब्द जोड़कर कथन पूरा करें:",
  "prompt_en": "Assemble tokens in order to complete the scientific fact:",
  "grammar_formula": "Coliform bacteria in water -> Indicates microbial contamination",
  "tokens": [
    "जल",
    "में",
    "कोलिफॉर्म",
    "जीवाणु",
    "की",
    "उपस्थिति",
    "रोगजनक",
    "संदूषण",
    "को",
    "दर्शाती",
    "है"
  ],
  "distractors": [
    "शुद्धता",
    "ऑक्सीजन",
    "खनिज"
  ],
  "correct_sentence": "जल में कोलिफॉर्म जीवाणु की उपस्थिति रोगजनक संदूषण को दर्शाती है",
  "pronunciation_hi": "जल में कोलिफॉर्म जीवाणु की उपस्थिति रोगजनक संदूषण को दर्शाती है"
}$json$::jsonb,
    true
  ),
  (
    '10000023-0016-4000-8000-000000000005', 'bseb-10-sci', 'bseb-10-sci-ch16', 'Bihar Ahar-Pyne Harvesting', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB 2024',
    'बिहार की पारंपरिक जल संचयन प्रणाली के बारे में सटीक वाक्य बनाएँ:',
    'Build the exact sentence about Bihar traditional water harvesting system:',
    NULL, NULL,
    'बिहार में वर्षा जल संचयन की सदियों पुरानी पारंपरिक प्रणाली कौन-सी है?',
    'Name the centuries-old traditional rainwater harvesting system of Bihar.',
    'आहर और पइन बिहार की पारंपरिक वर्षा जल संचयन प्रणाली है जो भूजल स्तर बढ़ाती है।',
    'Ahar and Pyne is Bihar traditional rainwater harvesting system that recharges groundwater.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "शब्दों को सही क्रम में जोड़ें:",
  "prompt_en": "Arrange the tokens in exact order:",
  "grammar_formula": "Ahar and Pyne -> Traditional rainwater harvesting system of Bihar",
  "tokens": [
    "आहर",
    "और",
    "पइन",
    "बिहार",
    "की",
    "पारंपरिक",
    "वर्षा",
    "जल",
    "संचयन",
    "प्रणाली",
    "है"
  ],
  "distractors": [
    "खादिन",
    "कुल्ह",
    "रेगिस्तान"
  ],
  "correct_sentence": "आहर और पइन बिहार की पारंपरिक वर्षा जल संचयन प्रणाली है",
  "pronunciation_hi": "आहर और पइन बिहार की पारंपरिक वर्षा जल संचयन प्रणाली है"
}$json$::jsonb,
    true
  ),
  (
    '10000023-0016-4000-8000-000000000006', 'bseb-10-sci', 'bseb-10-sci-ch16', 'South Bihar Drought Solution', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2025',
    'जल प्रबंधन परिदृश्य: नवादा (दक्षिणी बिहार) के एक गाँव में गर्मियों में चापाकल सूख जाते हैं जबकि बरसात में पानी खेतों से बहकर बर्बाद हो जाता है। बिना विस्थापन के सबसे टिकाऊ व कम खर्चीला उपाय क्या होगा?',
    'Water Management Scenario: In a Nawada (South Bihar) village, handpumps dry up in summer while monsoon runoff goes waste. What is the most sustainable, zero-displacement solution?',
    NULL, NULL,
    'स्थानीय पारंपरिक जल संचयन प्रणाली जो भूजल पुनर्भरण करती है और वाष्पन से पानी बचाती है!',
    'The local traditional harvesting structure that recharges groundwater without evaporation or displacement!',
    'पारंपरिक आहर-पइन (और छत वर्षा जल संचयन) को पुनर्जीवित करने से मानसून का पानी रिसकर भूमिगत जलस्तर को ऊँचा करता है और बिना किसी विस्थापन के साल भर सिंचाई व पेयजल मिलता है।',
    'Reviving traditional Ahar-Pyne basins and rainwater harvesting recharges aquifers underground without evaporation or displacing villagers.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "RIBBON_DETECTIVE",
  "scene_title_hi": "नवादा ग्राम जल संरक्षण योजना",
  "scene_title_en": "Nawada Village Water Conservation Plan",
  "prompt_hi": "गाँव के भूजल पुनर्भरण के लिए सर्वोत्तम उपाय चुनें:",
  "prompt_en": "Choose the most sustainable groundwater recharge plan for the village:",
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "पूरे गाँव को खाली कराकर विशाल कंक्रीट बाँध बनाना",
      "label_en": "Displacing the entire village to build a mega concrete dam"
    },
    {
      "id": "c2",
      "icon": "PenTool",
      "label_hi": "500 फीट गहरे अतिरिक्त बोरवेल खोदकर और पानी खींचना",
      "label_en": "Drilling deeper borewells to pump out remaining groundwater"
    },
    {
      "id": "c3",
      "icon": "Search",
      "label_hi": "स्थानीय आहर-पइन व वर्षा जल संचयन का पुनरुद्धार कर भूजल पुनर्भरण करना",
      "label_en": "Reviving local Ahar-Pyne & rainwater harvesting to recharge aquifers"
    },
    {
      "id": "c4",
      "icon": "List",
      "label_hi": "आसपास के जंगल काटकर खेतों की चौड़ाई बढ़ाना",
      "label_en": "Cutting nearby forests to widen dry fields"
    }
  ],
  "correct_choice_id": "c3"
}$json$::jsonb,
    true
  ),
  (
    '10000023-0016-4000-8000-000000000007', 'bseb-10-sci', 'bseb-10-sci-ch16', 'Bihar Water Harvesting', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'बिहार में जल संचयन की पारंपरिक विधि निम्नलिखित में से कौन-सी है?',
    'Which of the following is the traditional water harvesting system of Bihar?',
    $json$[{"key":"A","text_hi":"आहर तथा पइन","text_en":"Ahar and Pyne"},{"key":"B","text_hi":"खादिन तथा नाड़ी","text_en":"Khadin and Nadi"},{"key":"C","text_hi":"कुल्ह","text_en":"Kulh"},{"key":"D","text_hi":"सुरंगम","text_en":"Surangam"}]$json$::jsonb, 'A',
    'दक्षिणी बिहार (मगध क्षेत्र) में सदियों से प्रचलित नहर और जलाशय व्यवस्था!',
    'The centuries-old canal and embankment reservoir network of South Bihar (Magadh)!',
    'आहर तथा पइन बिहार की पारंपरिक जल संचयन प्रणाली है (खादिन = राजस्थान, कुल्ह = हिमाचल, सुरंगम = केरल)।',
    'Ahar and Pyne is Bihar traditional water harvesting system (Khadin = Rajasthan, Kulh = Himachal, Surangam = Kerala).',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000023-0016-4000-8000-000000000008', 'bseb-10-sci', 'bseb-10-sci-ch16', 'Chipko Movement Origin', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    'चिपको आंदोलन का मुख्य उद्देश्य क्या था?',
    'What was the primary objective of the Chipko Movement?',
    $json$[{"key":"A","text_hi":"नदियों पर बड़े बाँध बनाना","text_en":"Building large dams on rivers"},{"key":"B","text_hi":"वृक्षों की अंधाधुंध कटाई रोकना (वन संरक्षण)","text_en":"Stopping reckless felling of trees (forest conservation)"},{"key":"C","text_hi":"कोयला खनन को बढ़ावा देना","text_en":"Promoting coal mining"},{"key":"D","text_hi":"रासायनिक उर्वरक फैक्ट्री लगाना","text_en":"Setting up chemical fertiliser plants"}]$json$::jsonb, 'B',
    'गढ़वाल के रेणी गाँव में महिलाएँ पेड़ों से चिपककर उन्हें कुल्हाड़ी से बचाती थीं!',
    'Villagers in Reni (Garhwal) literally hugged trees to stop loggers!',
    'चिपको आंदोलन 1970 के दशक में गढ़वाल के रेणी गाँव से वृक्षों को कटने से बचाने के लिए शुरू हुआ था।',
    'Chipko Andolan began in the 1970s in Reni (Garhwal) to protect forests from commercial logging.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000023-0016-4000-8000-000000000009', 'bseb-10-sci', 'bseb-10-sci-ch16', 'Ganga Action Plan Year', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2022',
    'गंगा कार्य योजना (Ganga Action Plan) किस वर्ष प्रारंभ की गई थी?',
    'In which year was the Ganga Action Plan launched?',
    $json$[{"key":"A","text_hi":"1973","text_en":"1973"},{"key":"B","text_hi":"1995","text_en":"1995"},{"key":"C","text_hi":"1985","text_en":"1985"},{"key":"D","text_hi":"2005","text_en":"2005"}]$json$::jsonb, 'C',
    'उन्नीस सौ पचासी में गंगा की स्वच्छता हेतु यह करोड़ों की परियोजना शुरू हुई।',
    'This multi-crore river cleanup project started in nineteen eighty-five.',
    'गंगा नदी के जल की गुणवत्ता में सुधार के लिए 1985 में गंगा कार्य योजना शुरू की गई थी।',
    'The Ganga Action Plan was launched in 1985 to improve the water quality of the river Ganga.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000023-0016-4000-8000-000000000010', 'bseb-10-sci', 'bseb-10-sci-ch16', 'Coliform Bacteria Habitat', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    'कोलिफॉर्म (Coliform) जीवाणु का एक वर्ग है जो प्राकृतिक रूप से कहाँ पाया जाता है?',
    'Coliform is a group of bacteria naturally found in:',
    $json$[{"key":"A","text_hi":"पौधों की पत्तियों में","text_en":"Plant leaves"},{"key":"B","text_hi":"समुद्री चट्टानों में","text_en":"Marine rocks"},{"key":"C","text_hi":"मरुस्थलीय रेत में","text_en":"Desert sand"},{"key":"D","text_hi":"मानव की आँत में","text_en":"Human intestines"}]$json$::jsonb, 'D',
    'जल में इसकी उपस्थिति मल-जल (Sewage) से संदूषण को दर्शाती है।',
    'Its detection in river water proves contamination by human sewage.',
    'कोलिफॉर्म जीवाणु मानव की आँत में पाए जाते हैं; जल में इनकी उपस्थिति मल-जल व रोगजनक सूक्ष्मजीवों के संदूषण की सूचक है।',
    'Coliform bacteria live in human intestines; their presence in water signals sewage and pathogen contamination.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000023-0016-4000-8000-000000000011', 'bseb-10-sci', 'bseb-10-sci-ch16', 'Amrita Devi Bishnoi Award', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2025',
    'अमृता देवी बिश्नोई ने 1731 में राजस्थान के खेजराली गाँव में किन वृक्षों की रक्षा हेतु बलिदान दिया था?',
    'Which trees did Amrita Devi Bishnoi sacrifice her life to protect in Khejarli (Rajasthan) in 1731?',
    $json$[{"key":"A","text_hi":"खेजरी के वृक्ष","text_en":"Khejri trees"},{"key":"B","text_hi":"साल के वृक्ष","text_en":"Sal trees"},{"key":"C","text_hi":"देवदार के वृक्ष","text_en":"Deodar trees"},{"key":"D","text_hi":"चीड़ के वृक्ष","text_en":"Pine trees"}]$json$::jsonb, 'A',
    'गाँव का नाम "खेजराली" इसी मरुस्थलीय वृक्ष के नाम पर है!',
    'The village name "Khejarli" itself comes from this desert tree!',
    '1731 में अमृता देवी बिश्नोई ने 363 लोगों संग खेजरी वृक्षों की रक्षा के लिए अपने प्राण न्योछावर किए थे।',
    'In 1731, Amrita Devi Bishnoi and 363 others sacrificed their lives to protect Khejri trees.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000023-0016-4000-8000-000000000012', 'bseb-10-sci', 'bseb-10-sci-ch16', 'Tehri Dam River', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2023',
    'टिहरी बाँध का निर्माण किस प्रमुख नदी पर किया गया है?',
    'On which major river is the Tehri Dam constructed?',
    $json$[{"key":"A","text_hi":"नर्मदा नदी","text_en":"Narmada river"},{"key":"B","text_hi":"गंगा (भागीरथी) नदी","text_en":"Ganga (Bhagirathi) river"},{"key":"C","text_hi":"यमुना नदी","text_en":"Yamuna river"},{"key":"D","text_hi":"गोदावरी नदी","text_en":"Godavari river"}]$json$::jsonb, 'B',
    'उत्तराखंड में स्थित इस बाँध का पानी उत्तर भारत की सबसे पवित्र नदी से आता है।',
    'Located in Uttarakhand on the headstream of India longest sacred river.',
    'टिहरी बाँध उत्तराखंड में गंगा (भागीरथी) नदी पर बना है (जबकि सरदार सरोवर बाँध नर्मदा नदी पर है)।',
    'Tehri Dam is built on the Ganga (Bhagirathi) river in Uttarakhand (whereas Sardar Sarovar is on Narmada).',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000023-0016-4000-8000-000000000013', 'bseb-10-sci', 'bseb-10-sci-ch16', 'Arabari Sal Forest', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2024',
    'पश्चिम बंगाल के मिदनापुर जिले के अराबाड़ी वन क्षेत्र में वन अधिकारी ए.के. बनर्जी ने स्थानीय लोगों की भागीदारी से किस वृक्ष के वनों को पुनर्जीवित किया?',
    'In the Arabari forest range of West Bengal, Forest Officer A.K. Banerjee partnered with villagers to revive which trees?',
    $json$[{"key":"A","text_hi":"बाँस (Bamboo)","text_en":"Bamboo"},{"key":"B","text_hi":"यूकेलिप्टस (Eucalyptus)","text_en":"Eucalyptus"},{"key":"C","text_hi":"साल (Sal)","text_en":"Sal"},{"key":"D","text_hi":"खेजरी (Khejri)","text_en":"Khejri"}]$json$::jsonb, 'C',
    '1972 में 1,272 हेक्टेयर नष्ट हो चुके इन बहुमूल्य इमारती वृक्षों का मूल्य 1983 तक 12.5 करोड़ हो गया।',
    '1,272 hectares of degraded hardwood forest revived to a value of Rs 12.5 crore by 1983.',
    'ए.के. बनर्जी ने 1972 में अराबाड़ी में स्थानीय लोगों को 25% हिस्सेदारी देकर समृद्ध साल (Sal) वनों को पुनर्जीवित किया।',
    'A.K. Banerjee revived degraded Sal forests in Arabari (1972) through community participation.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000023-0016-4000-8000-000000000014', 'bseb-10-sci', 'bseb-10-sci-ch16', 'Incomplete Combustion Gas', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2025',
    'कोयला या पेट्रोलियम का अपर्याप्त वायु (सीमित ऑक्सीजन) में दहन होने पर कौन-सी अत्यंत विषैली गैस उत्पन्न होती है?',
    'Which highly poisonous gas is produced when coal or petroleum burns in insufficient air (oxygen)?',
    $json$[{"key":"A","text_hi":"ऑक्सीजन (O2)","text_en":"Oxygen (O2)"},{"key":"B","text_hi":"नाइट्रोजन (N2)","text_en":"Nitrogen (N2)"},{"key":"C","text_hi":"हीलियम (He)","text_en":"Helium (He)"},{"key":"D","text_hi":"कार्बन मोनोऑक्साइड (CO)","text_en":"Carbon monoxide (CO)"}]$json$::jsonb, 'D',
    'अपूर्ण दहन में $\text{CO}_2$ के बजाय एक ऑक्सीजन परमाणु वाली घातक गैस बनती है।',
    'Incomplete combustion yields the deadly one-oxygen oxide of carbon instead of $\text{CO}_2$.',
    'अपर्याप्त ऑक्सीजन में जीवाश्म ईंधन के अपूर्ण दहन से अत्यंत विषैली कार्बन मोनोऑक्साइड ($\text{CO}$) गैस बनती है।',
    'Incomplete combustion of coal or petroleum in limited oxygen forms highly poisonous Carbon Monoxide ($\text{CO}$).',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000023-0016-4000-8000-000000000015', 'bseb-10-sci', 'bseb-10-sci-ch16', 'Biodiversity Hotspots', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2023',
    'निम्नलिखित में से किसे "जैव विविधता का विशिष्ट स्थल (Biodiversity Hotspot)" कहा जाता है?',
    'Which of the following is considered a "Biodiversity Hotspot"?',
    $json$[{"key":"A","text_hi":"वन (Forests)","text_en":"Forests"},{"key":"B","text_hi":"फैक्ट्री परिसर","text_en":"Factory compound"},{"key":"C","text_hi":"राजमार्ग","text_en":"Highway"},{"key":"D","text_hi":"कोयला खदान","text_en":"Coal mine"}]$json$::jsonb, 'A',
    'यहाँ पेड़-पौधों, पक्षियों, कीटों, स्तनधारियों और सूक्ष्मजीवों की सर्वाधिक प्रजातियाँ पाई जाती हैं।',
    'The natural habitat harbouring the greatest diversity of flora, fauna, and microbes.',
    'प्राकृतिक वन जैव विविधता के विशिष्ट (तप्त) स्थल हैं क्योंकि इनमें अनगिनत प्रजातियाँ एक साथ निवास करती हैं।',
    'Natural forests are biodiversity hotspots housing vast numbers of plant, animal, and microbial species.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000023-0016-4000-8000-000000000016', 'bseb-10-sci', 'bseb-10-sci-ch16', 'Sardar Sarovar River', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2022',
    'सरदार सरोवर बाँध (नर्मदा बचाओ आंदोलन से जुड़ा) किस नदी पर स्थित है?',
    'The Sardar Sarovar Dam (associated with Narmada Bachao Andolan) is built on which river?',
    $json$[{"key":"A","text_hi":"गंगा","text_en":"Ganga"},{"key":"B","text_hi":"नर्मदा","text_en":"Narmada"},{"key":"C","text_hi":"कोसी","text_en":"Kosi"},{"key":"D","text_hi":"सतलुज","text_en":"Sutlej"}]$json$::jsonb, 'B',
    'आंदोलन के नाम में ही इस पश्चिम-वाहिनी नदी का नाम छिपा है!',
    'The river name is right inside the name of the grassroots movement!',
    'सरदार सरोवर बाँध गुजरात में नर्मदा नदी पर बना है।',
    'Sardar Sarovar Dam is built on the Narmada river in Gujarat.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000023-0016-4000-8000-000000000017', 'bseb-10-sci', 'bseb-10-sci-ch16', 'Reuse Beats Recycle', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2024',
    'पर्यावरण संरक्षण में "पुनः उपयोग (Reuse)" को "पुनर्चक्रण (Recycle)" से भी बेहतर क्यों माना जाता है?',
    'Why is "Reuse" considered even better than "Recycle" for environmental conservation?',
    $json$[{"key":"A","text_hi":"क्योंकि पुनः उपयोग से नई फैक्ट्रियाँ खुलती हैं","text_en":"Because reuse opens new factories"},{"key":"B","text_hi":"क्योंकि पुनर्चक्रण से प्लास्टिक खाद बन जाता है","text_en":"Because recycling turns plastic into compost"},{"key":"C","text_hi":"क्योंकि पुनर्चक्रण में ऊर्जा खर्च होती है जबकि पुनः उपयोग में कोई अतिरिक्त ऊर्जा नहीं लगती","text_en":"Because recycling consumes energy whereas reuse uses zero extra energy"},{"key":"D","text_hi":"क्योंकि पुनः उपयोग केवल धातुओं पर लागू होता है","text_en":"Because reuse applies only to metals"}]$json$::jsonb, 'C',
    'कारखाने में पिघलाने की प्रक्रिया में बिजली/ईंधन खर्च होता है, जबकि लिफाफा या डिब्बा दोबारा इस्तेमाल करने में नहीं!',
    'Factory reprocessing consumes energy, whereas reusing a jar or envelope consumes none!',
    'पुनर्चक्रण की प्रक्रिया में कुछ ऊर्जा अवश्य खर्च होती है, जबकि पुनः उपयोग में उसी वस्तु का बार-बार उपयोग बिना किसी ऊर्जा व्यय के होता है।',
    'Recycling uses energy during reprocessing, whereas reuse uses the same item repeatedly with zero energy cost.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000023-0016-4000-8000-000000000018', 'bseb-10-sci', 'bseb-10-sci-ch16', 'Himachal Water Harvesting', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2025',
    'हिमाचल प्रदेश में लगभग 400 वर्ष पूर्व विकसित स्थानीय नहर सिंचाई प्रणाली को किस नाम से जाना जाता है?',
    'What is the 400-year-old local canal irrigation system of Himachal Pradesh called?',
    $json$[{"key":"A","text_hi":"खादिन","text_en":"Khadin"},{"key":"B","text_hi":"आहर-पइन","text_en":"Ahar-Pyne"},{"key":"C","text_hi":"बंधारस","text_en":"Bandharas"},{"key":"D","text_hi":"कुल्ह (Kulh)","text_en":"Kulh"}]$json$::jsonb, 'D',
    'पहाड़ी झरनों से खेतों तक पानी पहुँचाने वाली पारंपरिक नालियाँ (क अक्षर से नाम)।',
    'Traditional hillside channels managed by villages in Himachal Pradesh.',
    'हिमाचल प्रदेश में पारंपरिक नहर सिंचाई प्रणाली को कुल्ह (Kulh) कहते हैं।',
    'The traditional community-managed canal irrigation system of Himachal Pradesh is called Kulh.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000023-0016-4000-8000-000000000019', 'bseb-10-sci', 'bseb-10-sci-ch16', 'Underground Water Benefits', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2024',
    'भूमिगत जल के रूप में जल संचयन (Water Harvesting) के चार प्रमुख लाभ लिखें।',
    'State four major advantages of storing water underground through water harvesting.',
    NULL, NULL,
    'वाष्पन न होना, कुओं का पुनर्भरण, मच्छर न पनपना और संदूषण से सुरक्षा — चारों बिंदु लिखें।',
    'Mention: no evaporation, well recharge, no mosquito breeding, and protection from waste contamination.',
    NULL,
    NULL,
    'भूमिगत जल के रूप में संचित जल के चार प्रमुख लाभ निम्नलिखित हैं:
1. **वाष्पन नहीं होता:** भूमि के नीचे संचित जल धूप से भाप बनकर नहीं उड़ता।
2. **पुनर्भरण व नमी:** यह फैलकर आसपास के कुओं व चापाकलों के जलस्तर को ऊँचा करता है तथा दूर तक वनस्पति को नमी देता है।
3. **मच्छरों से बचाव:** यह खुले गड्ढों की तरह मच्छरों के प्रजनन का स्थान नहीं बनता।
4. **संदूषण से सुरक्षा:** यह मानव व जंतु अपशिष्ट के सीधे संपर्क और संदूषण से सुरक्षित रहता है।',
    'Four major advantages of storing water underground are:
1. **No Evaporation:** Water stored beneath the ground does not evaporate.
2. **Recharges Wells & Soil:** Spreads outward to recharge wells/handpumps and provides moisture to vegetation over a wide area.
3. **No Mosquito Breeding:** Does not create open stagnant pools where mosquitoes breed.
4. **Protected from Contamination:** Remains safe from direct pollution by human and animal wastes.',
    $json$[{"cue_hi":"वाष्पन नहीं + कुओं/चापाकलों का पुनर्भरण","cue_en":"No evaporation + recharges wells & soil"},{"cue_hi":"मच्छर प्रजनन नहीं + अपशिष्ट संदूषण से सुरक्षा","cue_en":"No mosquito breeding + safe from waste contamination"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"वाष्पन न होने तथा कुओं/भूजल के पुनर्भरण का उल्लेख","criterion_en":"Mentions zero evaporation and recharging of wells/vegetation"},{"step_no":2,"marks":1,"criterion_hi":"मच्छरों के प्रजनन से बचाव व अपशिष्ट संदूषण से सुरक्षा का उल्लेख","criterion_en":"Mentions no mosquito breeding and protection from contamination"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000023-0016-4000-8000-000000000020', 'bseb-10-sci', 'bseb-10-sci-ch16', 'Sustainable Forest & Water Management 5M', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2025',
    'प्राकृतिक संसाधनों के संपोषित प्रबंधन से आप क्या समझते हैं? पर्यावरण संरक्षण के 5R सिद्धांत, वन संरक्षण में जन-भागीदारी (चिपको / अराबाड़ी उदाहरण) तथा बिहार की आहर-पइन जल संचयन प्रणाली का सविस्तार वर्णन करें।',
    'What do you understand by sustainable management of natural resources? Explain in detail the 5R principle, community participation in forest conservation (Chipko / Arabari examples), and Bihar traditional Ahar-Pyne water harvesting system.',
    NULL, NULL,
    'संपोषित प्रबंधन परिभाषा + 5R के पाँचों चरण + चिपको व अराबाड़ी उदाहरण + बिहार की आहर-पइन प्रणाली लिखें।',
    'Write definition + all 5Rs + Chipko & Arabari community examples + Bihar Ahar-Pyne harvesting.',
    NULL,
    NULL,
    '**चरण 1: संपोषित प्रबंधन की परिभाषा**
प्राकृतिक संसाधनों (वन, जल, कोयला, पेट्रोलियम) का ऐसा विवेकपूर्ण व न्यायसंगत प्रबंधन जिससे वर्तमान पीढ़ी की आवश्यकताएँ पूरी हों, संसाधन सभी वर्गों में समान रूप से वितरित हों और **आने वाली पीढ़ियों के लिए भी सुरक्षित** रहें, संपोषित प्रबंधन कहलाता है।

**चरण 2: पर्यावरण संरक्षण का 5R सिद्धांत**
1. **Refuse (इनकार):** एकल-उपयोग प्लास्टिक व अनावश्यक वस्तुएँ लेने से मना करें।
2. **Reduce (कम उपयोग):** बिजली, पानी व ईंधन की बर्बादी रोकें।
3. **Reuse (पुनः उपयोग):** डिब्बे, बोतल व थैले बार-बार उपयोग करें (बिना ऊर्जा खर्च के)।
4. **Repurpose (पुनः प्रयोजन):** टूटी वस्तुओं को नए काम (जैसे मटके में पौधा) में लाएँ।
5. **Recycle (पुनर्चक्रण):** कागज़, प्लास्टिक व धातु को अलग कर पुनर्चक्रित कराएँ।

**चरण 3: वन संरक्षण में जन-भागीदारी (चिपको व अराबाड़ी)**
- **चिपको आंदोलन (1970s):** गढ़वाल के रेणी गाँव की महिलाओं ने पेड़ों से चिपककर ठेकेदारों को जंगल काटने से रोका।
- **अराबाड़ी वन परियोजना (1972):** पश्चिम बंगाल में वन अधिकारी ए.के. बनर्जी ने स्थानीय ग्रामीणों को रोजगार व 25% हिस्सेदारी देकर 1,272 हेक्टेयर नष्ट साल वनों को पुनः हरा-भरा कर दिया।

**चरण 4: बिहार की आहर-पइन जल संचयन प्रणाली**
दक्षिणी बिहार (मगध क्षेत्र) में **पइन** (वर्षा-जल नहरें) नदी का पानी **आहर** (तीन तरफ से मिट्टी के बाँध से घिरा जलाशय) में एकत्रित करती हैं। यह प्रणाली बिना किसी विस्थापन के सिंचाई करती है और भूमिगत जलस्तर का पुनर्भरण कर सूखे से गाँवों को बचाती है।',
    '**Step 1: Definition of Sustainable Management**
Judicious and equitable management of natural resources (forests, water, coal, petroleum) that satisfies present needs while **conserving them for future generations** with minimal ecological harm.

**Step 2: The 5R Principle of Conservation**
1. **Refuse:** Say no to single-use plastics and unneeded products.
2. **Reduce:** Prevent wastage of water, electricity, and fuel.
3. **Reuse:** Use containers, jars, and cloth bags repeatedly with zero extra energy.
4. **Repurpose:** Give broken items a new use (e.g., planting saplings in cracked pots).
5. **Recycle:** Segregate paper, metal, and plastic for recycling.

**Step 3: Community Forest Conservation (Chipko & Arabari)**
- **Chipko Movement (1970s):** Women of Reni village (Garhwal) hugged trees to prevent commercial logging.
- **Arabari Model (1972):** Forest Officer A.K. Banerjee partnered with West Bengal villagers (25% harvest share), regenerating 1,272 hectares of Sal forest.

**Step 4: Bihar Traditional Ahar-Pyne System**
In South Bihar, **Pynes** (diversion channels) carry monsoon runoff into **Ahars** (three-sided earthen catchment basins). Without displacing people, this time-tested system provides irrigation and recharges underground aquifers against summer droughts.',
    $json$[{"cue_hi":"वर्तमान + भावी पीढ़ी + समान वितरण = संपोषित प्रबंधन","cue_en":"Present + future generations + equity = Sustainable management"},{"cue_hi":"5R: Refuse, Reduce, Reuse, Repurpose, Recycle","cue_en":"5Rs: Refuse, Reduce, Reuse, Repurpose, Recycle"},{"cue_hi":"चिपको (रेणी, गढ़वाल) + अराबाड़ी साल वन (ए.के. बनर्जी)","cue_en":"Chipko (Reni, Garhwal) + Arabari Sal Forest (A.K. Banerjee)"},{"cue_hi":"बिहार आहर-पइन = वर्षा जल संचयन + भूजल पुनर्भरण","cue_en":"Bihar Ahar-Pyne = rainwater storage + aquifer recharge"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"संपोषित प्रबंधन की स्पष्ट परिभाषा (भावी पीढ़ी व समान वितरण)","criterion_en":"Defines sustainable management (future generations & equity)"},{"step_no":2,"marks":1.5,"criterion_hi":"5R सिद्धांत के पाँचों चरणों की सटीक व्याख्या","criterion_en":"Explains all 5 stages of the 5R principle accurately"},{"step_no":3,"marks":1.5,"criterion_hi":"चिपको आंदोलन व अराबाड़ी साल वन जन-भागीदारी का उल्लेख","criterion_en":"Explains Chipko & Arabari participatory forest conservation"},{"step_no":4,"marks":1,"criterion_hi":"बिहार की आहर-पइन प्रणाली व भूजल पुनर्भरण लाभ का वर्णन","criterion_en":"Explains Bihar Ahar-Pyne system and groundwater recharge"}]$json$::jsonb,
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
