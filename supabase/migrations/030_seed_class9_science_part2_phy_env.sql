-- =============================================================================
-- Students of Bihar (9-12) — BSEB Class 9 Science — Part 2: Physics, Food & Natural Resources
-- Subject ID: bseb-9-sci (BSEB Code 112)
-- Covers: Ch 7 (Motion — UPGRADE preserving 003 UUIDs), Ch 8 (Force and Laws of Motion),
--         Ch 9 (Gravitation), Ch 10 (Work and Energy), Ch 11 (Sound),
--         Ch 12 (Improvement in Food Resources), Ch 15 (NEW — Natural Resources)
-- Total: 7 Chapters (6 Visual Sections each = 42 sections), 7 Teacher Lesson Plans,
--        140 Questions (112 PRACTICE + 28 EXAM_ONLY; 84 MCQs = 21A/21B/21C/21D)
-- Deterministic UUID Namespace: 10000000-0040-* (6 preserved) + 10000030-0007..0015-* (134 new)
-- 100% Idempotent (ON CONFLICT DO UPDATE) · Verified against QUALITY_CHECKLIST.md
-- =============================================================================

-- -----------------------------------------------------------------------------
-- 1. CHAPTERS CATALOG UPSERT (Upgrades Ch 7–12 + Adds NEW Ch 15)
-- -----------------------------------------------------------------------------

INSERT INTO public.chapters (
  id, subject_id, chapter_no, title_en, title_hi, summary_en, summary_hi, bseb_weightage_marks, estimated_mins, is_published
) VALUES
  ('bseb-9-sci-ch7', 'bseb-9-sci', 7, 'Motion', 'गति', 'Reference point, distance vs displacement, uniform & non-uniform motion, speed, velocity, acceleration, distance-time & velocity-time graphs, graphical derivation of all three equations of motion, and uniform circular motion.', 'निर्देश बिंदु, दूरी बनाम विस्थापन, एकसमान व असमान गति, चाल, वेग, त्वरण, दूरी-समय व वेग-समय ग्राफ़, गति के तीनों समीकरणों का ग्राफ़ीय निगमन तथा एकसमान वृत्तीय गति।', 9, 24, true),
  ('bseb-9-sci-ch8', 'bseb-9-sci', 8, 'Force and Laws of Motion', 'बल तथा गति के नियम', 'Balanced & unbalanced forces, Galileo inclined plane, Newton first law & inertia (mass as measure of inertia), momentum (p = mv), Newton second law (F = ma) & impulse, Newton third law (action-reaction), and law of conservation of momentum.', 'संतुलित व असंतुलित बल, गैलीलियो का प्रयोग, न्यूटन का प्रथम नियम व जड़त्व, संवेग (p = mv), न्यूटन का द्वितीय नियम (F = ma), तृतीय नियम (क्रिया-प्रतिक्रिया) तथा संवेग संरक्षण का नियम।', 8, 22, true),
  ('bseb-9-sci-ch9', 'bseb-9-sci', 9, 'Gravitation', 'गुरुत्वाकर्षण', 'Universal law of gravitation (F = GMm/d^2), value and SI unit of G, free fall and acceleration due to gravity (g = GM/R^2 = 9.8 m/s^2), mass vs weight (Moon weight = 1/6 Earth weight), thrust & pressure (Pascal), buoyancy, Archimedes principle, and relative density.', 'गुरुत्वाकर्षण का सार्वत्रिक नियम (F = GMm/d^2), G का मान व SI मात्रक, मुक्त पतन व गुरुत्वीय त्वरण (g = 9.8 m/s^2), द्रव्यमान बनाम भार (चंद्रमा पर 1/6), प्रणोद व दाब (पास्कल), उत्प्लावकता, आर्किमिडीज सिद्धांत तथा आपेक्षिक घनत्व।', 7, 20, true),
  ('bseb-9-sci-ch10', 'bseb-9-sci', 10, 'Work and Energy', 'कार्य तथा ऊर्जा', 'Scientific definition of work (W = F s), positive/negative/zero work, Joule (1 J = 1 N m), kinetic energy (KE = 1/2 mv^2) and work-energy theorem, gravitational potential energy (PE = mgh), law of conservation of energy, power (P = W/t, Watt), and commercial unit of energy (1 kWh = 3.6 x 10^6 J).', 'कार्य की वैज्ञानिक परिभाषा (W = F s), धनात्मक-ऋणात्मक-शून्य कार्य, जूल, गतिज ऊर्जा (KE = 1/2 mv^2), स्थितिज ऊर्जा (PE = mgh), ऊर्जा संरक्षण का नियम, शक्ति (वाट) तथा व्यावसायिक मात्रक (1 kWh = 3.6 x 10^6 J)।', 7, 20, true),
  ('bseb-9-sci-ch11', 'bseb-9-sci', 11, 'Sound', 'ध्वनि', 'Production of sound by vibrations, longitudinal mechanical waves (compressions & rarefactions), wavelength, frequency (Hz), time period, amplitude, pitch & loudness, speed of sound (v = nu lambda) in solids/liquids/gases, reflection, echo (min 17.2 m), reverberation, audible range (20 Hz - 20 kHz), infrasound, ultrasound & SONAR, and human ear structure.', 'कंपन द्वारा ध्वनि उत्पादन, अनुदैर्ध्य यांत्रिक तरंग (संपीडन व विरलन), तरंगदैर्ध्य, आवृत्ति (Hz), आवर्तकाल, आयाम, तारत्व व प्रबलता, ध्वनि की चाल (v = nu lambda), प्रतिध्वनि (न्यूनतम 17.2 m), अनुरणन, श्रव्य परास (20 Hz - 20 kHz), पराध्वनि व सोनार तथा मानव कर्ण की संरचना।', 6, 20, true),
  ('bseb-9-sci-ch12', 'bseb-9-sci', 12, 'Improvement in Food Resources', 'खाद्य संसाधनों में सुधार', 'Kharif vs Rabi crops, crop variety improvement (hybridisation & GM crops), macro & micronutrients (16 total), manure (compost, vermicompost, green manure) vs fertilizers, irrigation systems, mixed cropping/inter-cropping/crop rotation, weed & pest protection, grain storage, cattle farming (Bos indicus & Bos bubalis), poultry (broilers & layers), composite fish culture, and bee-keeping (Apis mellifera).', 'खरीफ व रबी फसलें, फसल किस्म सुधार (संकरण व आनुवंशिक रूपांतरण), वृहत् व सूक्ष्म पोषक (16), खाद (कंपोस्ट, वर्मीकंपोस्ट, हरी खाद) बनाम उर्वरक, सिंचाई, फसल पैटर्न (मिश्रित, अंतराफसलीकरण, फसल चक्र), खरपतवार-पीड़क सुरक्षा, पशुपालन, कुक्कुट, मिश्रित मत्स्य संवर्धन व मधुमक्खी पालन।', 5, 18, true),
  ('bseb-9-sci-ch15', 'bseb-9-sci', 15, 'Natural Resources', 'प्राकृतिक संपदा', 'Biosphere (lithosphere, hydrosphere, atmosphere), role of atmosphere in climate control, winds & sea/land breezes, rain formation, air & water pollution, soil formation (weathering, humus, erosion), biogeochemical cycles (Water, Nitrogen — Rhizobium/nitrification/denitrification, Carbon, Oxygen), Greenhouse effect & global warming, and Ozone layer (O3) depletion by CFCs.', 'जैवमंडल (स्थलमंडल, जलमंडल, वायुमंडल), जलवायु नियंत्रण में वायुमंडल की भूमिका, पवन व वर्षा निर्माण, वायु-जल प्रदूषण, मृदा निर्माण (अपक्षय, ह्यूमस, अपरदन), जैव-भूरासायनिक चक्र (जल, नाइट्रोजन, कार्बन, ऑक्सीजन चक्र), ग्रीनहाउस प्रभाव व वैश्विक तापन तथा ओजोन परत (O3) व CFC अपक्षय।', 5, 18, true)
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
-- CHAPTER 7: BSEB-9-SCI-CH7 — Motion
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-9-sci-ch7',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: गति (Motion — कक्षा 9)",
  "title_en": "30-Second Mindmap: Motion (Class 9)",
  "read_time_seconds": 30,
  "central_node": {
    "id": "sci9-7-root",
    "label_hi": "गति (Motion)",
    "label_en": "Motion",
    "subtitle_hi": "समय के साथ स्थिति परिवर्तन · सदिश-अदिश · BSEB 9 अंक",
    "subtitle_en": "Change of position with time · Scalars & Vectors · BSEB 9 Marks"
  },
  "branches": [
    {
      "id": "sci9-7-b1",
      "label_hi": "1. दूरी बनाम विस्थापन",
      "label_en": "1. Distance vs Displacement",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "sci9-7-b1a",
          "label_hi": "दूरी: कुल पथ लंबाई (अदिश, सदैव धनात्मक, SI: m)",
          "label_en": "Distance: Total path length (Scalar, always +, SI: m)"
        },
        {
          "id": "sci9-7-b1b",
          "label_hi": "विस्थापन: न्यूनतम सीधी दूरी (सदिश, 0 या ऋण संभव)",
          "label_en": "Displacement: Shortest straight path (Vector, can be 0 or -)"
        }
      ]
    },
    {
      "id": "sci9-7-b2",
      "label_hi": "2. चाल, वेग व त्वरण",
      "label_en": "2. Speed, Velocity & Acceleration",
      "color": "#059669",
      "formula_latex": "a = \\frac{v - u}{t},\\quad 1\\text{ km/h} = \\frac{5}{18}\\text{ m/s}",
      "children": [
        {
          "id": "sci9-7-b2a",
          "label_hi": "औसत चाल = कुल दूरी / कुल समय; औसत वेग = (u + v) / 2",
          "label_en": "Avg speed = Total distance / Total time; Avg velocity = (u + v) / 2"
        },
        {
          "id": "sci9-7-b2b",
          "label_hi": "ऋणात्मक त्वरण को मंदन (Retardation) कहते हैं",
          "label_en": "Negative acceleration (braking) is called Retardation"
        }
      ]
    },
    {
      "id": "sci9-7-b3",
      "label_hi": "3. ग्राफ़ व गति के 3 समीकरण",
      "label_en": "3. Graphs & 3 Equations of Motion",
      "color": "#D97706",
      "formula_latex": "v = u + at,\\quad s = ut + \\frac{1}{2}at^2,\\quad v^2 - u^2 = 2as",
      "children": [
        {
          "id": "sci9-7-b3a",
          "label_hi": "s-t ग्राफ़ की ढाल = चाल; v-t ग्राफ़ की ढाल = त्वरण",
          "label_en": "Slope of s-t graph = Speed; Slope of v-t graph = Acceleration"
        },
        {
          "id": "sci9-7-b3b",
          "label_hi": "v-t ग्राफ़ के नीचे का क्षेत्रफल = तय विस्थापन (s)",
          "label_en": "Area under v-t graph = Displacement (s)"
        }
      ]
    },
    {
      "id": "sci9-7-b4",
      "label_hi": "4. एकसमान वृत्तीय गति",
      "label_en": "4. Uniform Circular Motion",
      "color": "#7C3AED",
      "formula_latex": "v = \\frac{2\\pi r}{t}",
      "children": [
        {
          "id": "sci9-7-b4a",
          "label_hi": "चाल नियत पर दिशा निरंतर बदलती है, अतः त्वरित गति",
          "label_en": "Constant speed but continuously changing direction -> Accelerated"
        },
        {
          "id": "sci9-7-b4b",
          "label_hi": "धागा टूटने पर पत्थर स्पर्श रेखा (Tangent) पर उड़ता है",
          "label_en": "Released stone flies off along the tangent to the circle"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "sci9-7-sec1",
    "order": 1,
    "heading_hi": "1. गति, निर्देश बिंदु, दूरी और विस्थापन — घर से स्कूल का रास्ता",
    "heading_en": "1. Motion, Reference Point, Distance & Displacement — Home to School",
    "analogy_hi": "मान लीजिए आप सुबह साइकिल से गाँव की सड़क पर पहले $400\\text{ m}$ पूर्व और फिर $300\\text{ m}$ उत्तर चलकर स्कूल पहुँचते हैं। आपके पहियों ने कुल $400 + 300 = 700\\text{ m}$ रास्ता तय किया — यही **दूरी (Distance)** है। परंतु यदि एक कबूतर आपके घर की छत से सीधे स्कूल की छत तक उड़े, तो वह केवल $\\sqrt{400^2 + 300^2} = 500\\text{ m}$ सीधी रेखा में पहुँचेगा — यही **विस्थापन (Displacement)** है! शाम को घर लौटते ही आपकी कुल दूरी $1400\\text{ m}$ हो जाती है, जबकि विस्थापन **शून्य ($0$)** हो जाता है!",
    "analogy_en": "Suppose you cycle from home to school along village roads — $400\\text{ m}$ East then $300\\text{ m}$ North. Your tyres covered $400 + 300 = 700\\text{ m}$ of actual road — that is **Distance**. A pigeon flying straight from your roof to the school roof covers only $\\sqrt{400^2 + 300^2} = 500\\text{ m}$ — that straight arrow is **Displacement**! When you return home in the evening, total distance doubles to $1400\\text{ m}$, yet net displacement drops to **zero ($0$)**!",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "दूरी (700 m) बनाम विस्थापन (500 m) — सदिश-अदिश अंतर",
      "title_en": "Distance (700 m) vs Displacement (500 m)",
      "caption_hi": "नीली सड़क वास्तविक पथ (दूरी = 400 + 300 = 700 m) दिखाती है; हरी बिंदुवार रेखा प्रारंभ से अंत तक न्यूनतम सीधी दूरी (विस्थापन = 500 m) दिखाती है।",
      "caption_en": "Blue road shows actual path (Distance = 400 + 300 = 700 m); dashed green arrow shows shortest straight path (Displacement = 500 m).",
      "viewBox": "0 0 600 260",
      "elements": [
        {
          "kind": "arrow",
          "x1": 90,
          "y1": 200,
          "x2": 430,
          "y2": 200,
          "stroke": "#1E3A8A",
          "strokeWidth": 3.5
        },
        {
          "kind": "arrow",
          "x1": 430,
          "y1": 200,
          "x2": 430,
          "y2": 55,
          "stroke": "#1E3A8A",
          "strokeWidth": 3.5
        },
        {
          "kind": "arrow",
          "x1": 90,
          "y1": 200,
          "x2": 423,
          "y2": 59,
          "stroke": "#059669",
          "strokeWidth": 3.5,
          "dashed": true
        },
        {
          "kind": "circle",
          "cx": 90,
          "cy": 200,
          "r": 7,
          "fill": "#D97706"
        },
        {
          "kind": "circle",
          "cx": 430,
          "cy": 55,
          "r": 7,
          "fill": "#059669"
        },
        {
          "kind": "label",
          "x": 90,
          "y": 228,
          "text_hi": "घर (निर्देश बिंदु)",
          "text_en": "Home (Start)",
          "fill": "#0F172A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 446,
          "y": 52,
          "text_hi": "स्कूल (अंतिम बिंदु)",
          "text_en": "School (End)",
          "fill": "#059669",
          "fontSize": 13,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "label",
          "x": 260,
          "y": 224,
          "text_hi": "400 m (पूर्व)",
          "text_en": "400 m (East)",
          "fill": "#1E3A8A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 448,
          "y": 132,
          "text_hi": "300 m (उत्तर)",
          "text_en": "300 m (North)",
          "fill": "#1E3A8A",
          "fontSize": 13,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "label",
          "x": 235,
          "y": 112,
          "text_hi": "विस्थापन = 500 m",
          "text_en": "Displacement = 500 m",
          "fill": "#059669",
          "fontSize": 14,
          "anchor": "end",
          "bold": true
        },
        {
          "kind": "label",
          "x": 300,
          "y": 26,
          "text_hi": "दूरी >= |विस्थापन| सदैव सत्य",
          "text_en": "Distance >= |Displacement| always",
          "fill": "#DC2626",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        }
      ]
    },
    "concept_md_hi": "### गति सापेक्ष है (Motion is Relative)\nजब आप पटना जाने वाली बस में बैठे होते हैं, तो सहयात्री के सापेक्ष आप **विरामावस्था (Rest)** में हैं, लेकिन सड़क किनारे खड़े व्यक्ति के सापेक्ष आप **गति (Motion)** में हैं। किसी वस्तु की स्थिति बताने के लिए चुने गए स्थिर बिंदु को **मूल बिंदु या निर्देश बिंदु (Reference Point)** कहते हैं।\n\n### दूरी बनाम विस्थापन (मुख्य अंतर)\n- **दूरी (Distance):** वस्तु द्वारा तय किए गए वास्तविक पथ की कुल लंबाई। यह **अदिश राशि (Scalar)** है — इसमें केवल परिमाण होता है, दिशा नहीं। गतिशील वस्तु की दूरी कभी शून्य नहीं होती।\n- **विस्थापन (Displacement):** प्रारंभिक और अंतिम स्थिति के बीच की न्यूनतम सीधी दूरी (दिशा सहित)। यह **सदिश राशि (Vector)** है। यह धनात्मक, ऋणात्मक या **शून्य** हो सकता है।\n- **महत्त्वपूर्ण संबंध:** सदैव $\\text{Distance} \\ge |\\text{Displacement}|$। समानता केवल तब होती है जब वस्तु बिना मुड़े एक सीधी रेखा में एक ही दिशा में चले।\n- **ओडोमीटर (Odometer):** बाइक, ऑटो या कार में लगा यह यंत्र वाहन द्वारा तय की गई कुल **दूरी** मापता है।",
    "concept_md_en": "### Motion is Relative\nSitting inside a Patna-bound bus, you are at **rest** relative to your co-passenger, yet in **motion** relative to a roadside tree. The fixed origin chosen to specify position is called the **Reference Point**.\n\n### Distance vs Displacement\n- **Distance:** Total actual path length covered by a moving object. It is a **scalar quantity** (magnitude only, always positive for a moving body).\n- **Displacement:** Shortest straight-line distance directed from initial position to final position. It is a **vector quantity** and can be positive, negative, or **zero**.\n- **Key Inequality:** Always $\\text{Distance} \\ge |\\text{Displacement}|$. Equality holds only for straight-line motion in one fixed direction without turning back.\n- **Odometer:** The dashboard meter in vehicles that measures total **distance** travelled (while speedometer measures instantaneous speed).",
    "exam_tip_hi": "BSEB ऑब्जेक्टिव ट्रिक: यदि कोई किसान $10\\text{ m}$ भुजा वाले वर्गाकार खेत का $1$ पूरा चक्कर लगाता है, तो दूरी $= 40\\text{ m}$ और विस्थापन $= 0$। यदि वह $2.5$ चक्कर लगाकर विपरीत कोने पर रुके, तो विस्थापन विकर्ण $= 10\\sqrt{2}\\text{ m} \\approx 14.14\\text{ m}$!",
    "exam_tip_en": "BSEB Objective Trick: After 1 complete lap of a $10\\text{ m}$ square field, distance $= 40\\text{ m}$ and displacement $= 0$. After $2.5$ laps (at the diagonally opposite corner), displacement $= 10\\sqrt{2}\\text{ m} \\approx 14.14\\text{ m}$!",
    "glossary_terms": [
      {
        "term_hi": "निर्देश बिंदु",
        "term_en": "Reference Point",
        "pronunciation_hi": "रेफरेंस पॉइंट",
        "definition_hi": "वह स्थिर बिंदु जिसके सापेक्ष किसी वस्तु की स्थिति और गति का वर्णन किया जाता है।",
        "definition_en": "A fixed origin with respect to which the position and motion of an object are described."
      },
      {
        "term_hi": "सदिश राशि",
        "term_en": "Vector Quantity",
        "pronunciation_hi": "वेक्टर क्वांटिटी",
        "definition_hi": "ऐसी भौतिक राशि जिसे पूर्णतः व्यक्त करने के लिए परिमाण तथा दिशा दोनों आवश्यक हों (जैसे विस्थापन, वेग, त्वरण)।",
        "definition_en": "A physical quantity requiring both magnitude and direction for complete specification (e.g., displacement, velocity, acceleration)."
      },
      {
        "term_hi": "अदिश राशि",
        "term_en": "Scalar Quantity",
        "pronunciation_hi": "स्केलर क्वांटिटी",
        "definition_hi": "ऐसी भौतिक राशि जिसमें केवल परिमाण होता है, दिशा नहीं (जैसे दूरी, चाल, समय, द्रव्यमान)।",
        "definition_en": "A physical quantity described completely by magnitude alone without direction (e.g., distance, speed, time, mass)."
      }
    ],
    "quick_check": {
      "q_hi": "क्या किसी गतिशील वस्तु का विस्थापन शून्य हो सकता है जबकि दूरी शून्य न हो? एक उदाहरण दें।",
      "q_en": "Can a moving body have zero displacement with non-zero distance? Give one example.",
      "answer_hi": "हाँ! जब वस्तु घूमकर पुनः प्रारंभिक बिंदु पर लौट आए — जैसे वृत्ताकार ट्रैक का 1 पूरा चक्कर (दूरी = 2πr, विस्थापन = 0)।",
      "answer_en": "Yes! Whenever it returns to its starting point — e.g., 1 full lap on a circular track (distance = 2πr, displacement = 0)."
    }
  },
  {
    "id": "sci9-7-sec2",
    "order": 2,
    "heading_hi": "2. चाल, वेग, त्वरण और 5/18 मात्रक परिवर्तन ट्रिक",
    "heading_en": "2. Speed, Velocity, Acceleration & the 5/18 Unit Conversion Rule",
    "analogy_hi": "हाजीपुर से मुज़फ़्फ़रपुर जाती बस कभी बाज़ार की भीड़ में धीमी ($20\\text{ km/h}$) और कभी खाली हाईवे पर तेज़ ($72\\text{ km/h}$) चलती है — यह **असमान गति** है। जब ड्राइवर एक्सीलरेटर दबाता है तो वेग बढ़ता है (**धनात्मक त्वरण**), और जब अचानक गाय सामने आने पर ब्रेक लगाता है तो वेग घटता है (**ऋणात्मक त्वरण या मंदन**)।",
    "analogy_en": "A bus from Hajipur to Muzaffarpur crawls through market traffic ($20\\text{ km/h}$) and speeds on open highway ($72\\text{ km/h}$) — that is **non-uniform motion**. Pressing the accelerator increases velocity (**positive acceleration**), while applying brakes drops velocity (**negative acceleration or retardation**).",
    "visual_diagram": {
      "type": "FORMULA_CARD",
      "title_hi": "चाल, वेग और त्वरण के अनिवार्य सूत्र (SI मात्रक सहित)",
      "title_en": "Essential Speed, Velocity & Acceleration Formulas (with SI Units)",
      "formulas": [
        {
          "latex": "v_{\\text{avg}} = \\frac{\\text{Total Distance}}{\\text{Total Time}}",
          "meaning_hi": "औसत चाल (Average Speed) — असमान गति के लिए",
          "meaning_en": "Average Speed — for non-uniform motion",
          "unit": "m/s",
          "example_hi": "100 m दूरी 20 s में -> औसत चाल = 5 m/s",
          "example_en": "100 m in 20 s -> Average speed = 5 m/s"
        },
        {
          "latex": "\\vec{v}_{\\text{avg}} = \\frac{u + v}{2}",
          "meaning_hi": "औसत वेग (केवल एकसमान त्वरण के लिए)",
          "meaning_en": "Average Velocity (valid only for uniform acceleration)",
          "unit": "m/s",
          "example_hi": "u = 10 m/s से v = 20 m/s -> औसत वेग = 15 m/s",
          "example_en": "u = 10 m/s to v = 20 m/s -> Avg velocity = 15 m/s"
        },
        {
          "latex": "a = \\frac{v - u}{t}",
          "meaning_hi": "त्वरण (Acceleration) = वेग में परिवर्तन की दर",
          "meaning_en": "Acceleration = Rate of change of velocity",
          "unit": "m/s^2",
          "example_hi": "5 s में वेग 0 से 20 m/s -> a = +4 m/s²",
          "example_en": "0 to 20 m/s in 5 s -> a = +4 m/s²"
        },
        {
          "latex": "1\\text{ km/h} = \\frac{1000\\text{ m}}{3600\\text{ s}} = \\frac{5}{18}\\text{ m/s}",
          "meaning_hi": "km/h को m/s में बदलने का जादुई गुणक",
          "meaning_en": "Quick conversion factor from km/h to m/s",
          "unit": "5/18",
          "example_hi": "72 km/h × 5/18 = 20 m/s; 36 km/h = 10 m/s",
          "example_en": "72 km/h × 5/18 = 20 m/s; 36 km/h = 10 m/s"
        }
      ]
    },
    "concept_md_hi": "### एकसमान बनाम असमान गति\n- **एकसमान गति (Uniform Motion):** जब वस्तु समान समय-अंतरालों में समान दूरियाँ तय करे (जैसे हर $1\\text{ s}$ में ठीक $5\\text{ m}$)।\n- **असमान गति (Non-Uniform Motion):** जब वस्तु समान समय-अंतरालों में असमान दूरियाँ तय करे (दैनिक जीवन की अधिकांश गतियाँ)।\n\n### चाल (Speed) बनाम वेग (Velocity)\n- इकाई समय में तय की गई दूरी को **चाल** कहते हैं (अदिश, SI मात्रक $\\text{m/s}$)।\n- निश्चित दिशा में इकाई समय में तय विस्थापन को **वेग** कहते हैं (सदिश, SI मात्रक $\\text{m/s}$)।\n\n### त्वरण (Acceleration) व हल उदाहरण\nकिसी वस्तु के वेग में प्रति इकाई समय होने वाले परिवर्तन को **त्वरण ($a$)** कहते हैं:\n$$a = \\frac{v - u}{t}$$\n**हल उदाहरण (BSEB पाठ्यपुस्तक):** एक बस की गति $5\\text{ s}$ में $80\\text{ km/h}$ से घटकर $60\\text{ km/h}$ हो जाती है। बस का त्वरण ज्ञात करें।\n- $u = 80 \\times \\frac{5}{18} = 22.22\\text{ m/s}$\n- $v = 60 \\times \\frac{5}{18} = 16.67\\text{ m/s}$, $t = 5\\text{ s}$\n- $a = \\frac{16.67 - 22.22}{5} = \\frac{-5.55}{5} = -1.11\\text{ m/s}^2$ (ऋणात्मक चिह्न **मंदन** दर्शाता है)।",
    "concept_md_en": "### Uniform vs Non-Uniform Motion\n- **Uniform Motion:** Equal distances covered in equal intervals of time (e.g., exactly $5\\text{ m}$ every $1\\text{ s}$).\n- **Non-Uniform Motion:** Unequal distances covered in equal intervals of time (most everyday road traffic).\n\n### Speed vs Velocity\n- **Speed** is distance travelled per unit time (scalar, SI unit $\\text{m/s}$).\n- **Velocity** is displacement per unit time in a specified direction (vector, SI unit $\\text{m/s}$).\n\n### Acceleration & Worked Example\n**Acceleration ($a$)** is the rate of change of velocity per unit time:\n$$a = \\frac{v - u}{t}$$\n**Worked Example (NCERT/SCERT):** A bus slows down from $80\\text{ km/h}$ to $60\\text{ km/h}$ in $5\\text{ s}$. Find its acceleration.\n- $u = 80 \\times \\frac{5}{18} = 22.22\\text{ m/s}$, $v = 60 \\times \\frac{5}{18} = 16.67\\text{ m/s}$, $t = 5\\text{ s}$\n- $a = \\frac{16.67 - 22.22}{5} = -1.11\\text{ m/s}^2$ (the minus sign indicates **retardation**).",
    "exam_tip_hi": "संख्यात्मक प्रश्नों में कभी भी $\\text{km/h}$ और सेकंड ($\\text{s}$) को सीधे एक ही सूत्र में न रखें! पहले $\\text{km/h} \\times \\frac{5}{18}$ से $\\text{m/s}$ बनाएँ, और $\\text{m/s}$ से $\\text{km/h}$ बनाने के लिए $\\frac{18}{5}$ से गुणा करें।",
    "exam_tip_en": "Never plug $\\text{km/h}$ and seconds directly into one formula! Always multiply $\\text{km/h}$ by $\\frac{5}{18}$ to convert to $\\text{m/s}$ first (and multiply by $\\frac{18}{5}$ for the reverse).",
    "glossary_terms": [
      {
        "term_hi": "त्वरण",
        "term_en": "Acceleration",
        "pronunciation_hi": "एक्सेलरेशन",
        "definition_hi": "प्रति इकाई समय में वेग में होने वाला परिवर्तन ($a = (v-u)/t$); यह एक सदिश राशि है जिसका SI मात्रक $\\text{m/s}^2$ है।",
        "definition_en": "Rate of change of velocity per unit time ($a = (v-u)/t$); vector quantity with SI unit $\\text{m/s}^2$."
      },
      {
        "term_hi": "मंदन",
        "term_en": "Retardation",
        "pronunciation_hi": "रिटार्डेशन",
        "definition_hi": "वेग घटने की स्थिति में उत्पन्न ऋणात्मक त्वरण, जैसे ब्रेक लगाने पर वाहन का धीमा होना।",
        "definition_en": "Negative acceleration occurring when velocity decreases with time, such as during braking."
      }
    ],
    "quick_check": {
      "q_hi": "$54\\text{ km/h}$ को $\\text{m/s}$ में बदलें।",
      "q_en": "Convert $54\\text{ km/h}$ into $\\text{m/s}$.",
      "answer_hi": "$54 \\times \\frac{5}{18} = 3 \\times 5 = 15\\text{ m/s}$।",
      "answer_en": "$54 \\times \\frac{5}{18} = 3 \\times 5 = 15\\text{ m/s}$."
    }
  },
  {
    "id": "sci9-7-sec3",
    "order": 3,
    "heading_hi": "3. दूरी-समय (s-t) व वेग-समय (v-t) ग्राफ़ तथा तीनों समीकरणों का निगमन",
    "heading_en": "3. s-t & v-t Graphs and Graphical Derivation of All 3 Equations of Motion",
    "analogy_hi": "वेग-समय ($v$-$t$) ग्राफ़ को अपनी कॉपी के दो जादुई औज़ार मानिए: ग्राफ़ रेखा की **ढाल (Slope)** सीधे **त्वरण ($a$)** बताती है, और रेखा के नीचे का **छायांकित क्षेत्रफल (Area)** सीधे **तय विस्थापन ($s$)** बताता है! नीचे बने आयत ($u \\times t$) और ऊपर बने त्रिभुज ($\\frac{1}{2}at^2$) को जोड़ते ही दूसरा समीकरण अपने-आप प्रकट हो जाता है!",
    "analogy_en": "Treat a velocity-time ($v$-$t$) graph as a two-superpower tool: its **Slope** gives **Acceleration ($a$)**, and the **Area shaded below it** gives **Displacement ($s$)**! Adding the bottom rectangle ($u \\times t$) and top triangle ($\\frac{1}{2}at^2$) immediately proves the second equation of motion!",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "एकसमान त्वरित गति का वेग-समय (v-t) ग्राफ़: क्षेत्रफल = विस्थापन s",
      "title_en": "Velocity-Time (v-t) Graph for Uniform Acceleration: Area = Displacement s",
      "caption_hi": "नीला आयत (क्षेत्रफल = u × t) + सुनहरा त्रिभुज (क्षेत्रफल = ½ × t × (v - u) = ½at²) मिलकर s = ut + ½at² सिद्ध करते हैं।",
      "caption_en": "Blue rectangle (area = u × t) + Amber triangle (area = ½ × t × (v - u) = ½at²) sum to prove s = ut + ½at².",
      "viewBox": "0 0 600 270",
      "elements": [
        {
          "kind": "polygon",
          "points": "105,150 450,150 450,215 105,215",
          "fill": "#DBEAFE",
          "stroke": "#1E3A8A",
          "strokeWidth": 1.5
        },
        {
          "kind": "polygon",
          "points": "105,150 450,55 450,150",
          "fill": "#FEF3C7",
          "stroke": "#D97706",
          "strokeWidth": 1.5
        },
        {
          "kind": "arrow",
          "x1": 105,
          "y1": 215,
          "x2": 530,
          "y2": 215,
          "stroke": "#0F172A",
          "strokeWidth": 2.5
        },
        {
          "kind": "arrow",
          "x1": 105,
          "y1": 215,
          "x2": 105,
          "y2": 25,
          "stroke": "#0F172A",
          "strokeWidth": 2.5
        },
        {
          "kind": "line",
          "x1": 105,
          "y1": 150,
          "x2": 450,
          "y2": 55,
          "stroke": "#DC2626",
          "strokeWidth": 3.5
        },
        {
          "kind": "line",
          "x1": 105,
          "y1": 55,
          "x2": 450,
          "y2": 55,
          "stroke": "#94A3B8",
          "strokeWidth": 1.5,
          "dashed": true
        },
        {
          "kind": "circle",
          "cx": 105,
          "cy": 150,
          "r": 4.5,
          "fill": "#1E3A8A"
        },
        {
          "kind": "circle",
          "cx": 450,
          "cy": 55,
          "r": 4.5,
          "fill": "#DC2626"
        },
        {
          "kind": "label",
          "x": 90,
          "y": 154,
          "text_hi": "A (u)",
          "text_en": "A (u)",
          "fill": "#1E3A8A",
          "fontSize": 13,
          "anchor": "end",
          "bold": true
        },
        {
          "kind": "label",
          "x": 90,
          "y": 60,
          "text_hi": "E (v)",
          "text_en": "E (v)",
          "fill": "#DC2626",
          "fontSize": 13,
          "anchor": "end",
          "bold": true
        },
        {
          "kind": "label",
          "x": 462,
          "y": 58,
          "text_hi": "B",
          "text_en": "B",
          "fill": "#DC2626",
          "fontSize": 13,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "label",
          "x": 462,
          "y": 154,
          "text_hi": "D",
          "text_en": "D",
          "fill": "#1E3A8A",
          "fontSize": 13,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "label",
          "x": 450,
          "y": 238,
          "text_hi": "C (समय t)",
          "text_en": "C (Time t)",
          "fill": "#0F172A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 92,
          "y": 235,
          "text_hi": "O",
          "text_en": "O",
          "fill": "#0F172A",
          "fontSize": 13,
          "anchor": "end",
          "bold": true
        },
        {
          "kind": "label",
          "x": 278,
          "y": 188,
          "text_hi": "आयत OADC = u × t",
          "text_en": "Rectangle OADC = u × t",
          "fill": "#1E3A8A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 358,
          "y": 122,
          "text_hi": "त्रिभुज ABD = ½at²",
          "text_en": "Triangle ABD = ½at²",
          "fill": "#B45309",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 265,
          "y": 80,
          "text_hi": "ढाल AB = त्वरण (a)",
          "text_en": "Slope AB = Accel. (a)",
          "fill": "#DC2626",
          "fontSize": 13,
          "anchor": "end",
          "bold": true
        }
      ]
    },
    "concept_md_hi": "### ग्राफ़ पहचान नियम (BSEB ऑब्जेक्टिव के लिए रामबाण)\n1. **$s$-$t$ ग्राफ़ समय-अक्ष के समांतर सीधी रेखा:** वस्तु **विरामावस्था** में है ($v = 0$)।\n2. **$s$-$t$ ग्राफ़ झुकी सीधी रेखा:** वस्तु **एकसमान चाल** से चल रही है।\n3. **$v$-$t$ ग्राफ़ समय-अक्ष के समांतर सीधी रेखा:** **एकसमान वेग** ($a = 0$)।\n4. **$v$-$t$ ग्राफ़ ऊपर चढ़ती सीधी रेखा:** **एकसमान धनात्मक त्वरण**।\n\n### गति के तीनों समीकरणों का ग्राफ़ीय निगमन\nमाना $t = 0$ पर प्रारंभिक वेग $OA = u$, समय $OC = t$ के बाद अंतिम वेग $BC = v$ और $BD = v - u$ है।\n1. **प्रथम समीकरण ($v = u + at$):** त्वरण $a =$ ढाल $= \\frac{BD}{AD} = \\frac{v - u}{t} \\implies v - u = at \\implies v = u + at$।\n2. **द्वितीय समीकरण ($s = ut + \\frac{1}{2}at^2$):**\n$$s = \\text{Area}(OADC) + \\text{Area}(\\triangle ABD) = (u \\times t) + \\frac{1}{2} \\times t \\times (v - u)$$\nचूँकि $v - u = at$, अतः:\n$$s = ut + \\frac{1}{2}at^2$$\n3. **तृतीय समीकरण ($v^2 - u^2 = 2as$):** समलंब $OABC$ का क्षेत्रफल:\n$$s = \\frac{(OA + BC) \\times OC}{2} = \\frac{(u + v) \\times t}{2}$$\nप्रथम समीकरण से $t = \\frac{v - u}{a}$ रखने पर:\n$$s = \\frac{(v + u)(v - u)}{2a} = \\frac{v^2 - u^2}{2a} \\implies v^2 - u^2 = 2as$$",
    "concept_md_en": "### Instant Graph Reading Rules (High-Yield BSEB MCQs)\n1. **$s$-$t$ line parallel to time axis:** Object is at **rest** ($v = 0$).\n2. **$s$-$t$ inclined straight line:** **Uniform speed**.\n3. **$v$-$t$ line parallel to time axis:** **Uniform velocity** ($a = 0$).\n4. **$v$-$t$ upward inclined straight line:** **Uniform positive acceleration**.\n\n### Graphical Derivation of All Three Equations\nLet initial velocity $OA = u$ at $t = 0$, final velocity $BC = v$ at $OC = t$, and $BD = v - u$.\n1. **1st Equation ($v = u + at$):** Acceleration $a = \\text{slope} = \\frac{BD}{AD} = \\frac{v - u}{t} \\implies v = u + at$.\n2. **2nd Equation ($s = ut + \\frac{1}{2}at^2$):**\n$$s = \\text{Area}(OADC) + \\text{Area}(\\triangle ABD) = (u \\times t) + \\frac{1}{2}t(v - u)$$\nSubstituting $v - u = at$:\n$$s = ut + \\frac{1}{2}at^2$$\n3. **3rd Equation ($v^2 - u^2 = 2as$):** Area of trapezium $OABC$:\n$$s = \\frac{(OA + BC) \\times OC}{2} = \\frac{(u + v)t}{2}$$\nSubstituting $t = \\frac{v - u}{a}$:\n$$s = \\frac{(v + u)(v - u)}{2a} \\implies v^2 - u^2 = 2as$$",
    "exam_tip_hi": "किस समीकरण को कब चुनें? यदि प्रश्न में **दूरी $s$ न हो** तो $v = u + at$; यदि **अंतिम वेग $v$ न हो** तो $s = ut + \\frac{1}{2}at^2$; और यदि **समय $t$ न हो** तो $v^2 - u^2 = 2as$ लगाएँ!",
    "exam_tip_en": "Smart Equation Selector: Missing $s$ -> use $v = u + at$; missing $v$ -> use $s = ut + \\frac{1}{2}at^2$; missing $t$ -> use $v^2 - u^2 = 2as$!",
    "glossary_terms": [
      {
        "term_hi": "ढाल (प्रवणता)",
        "term_en": "Slope (Gradient)",
        "pronunciation_hi": "स्लोप",
        "definition_hi": "ग्राफ़ पर $y$-अक्ष में परिवर्तन और $x$-अक्ष में परिवर्तन का अनुपात ($\\Delta y / \\Delta x$)।",
        "definition_en": "Ratio of vertical change to horizontal change on a graph ($\\Delta y / \\Delta x$)."
      },
      {
        "term_hi": "समलंब चतुर्भुज",
        "term_en": "Trapezium",
        "pronunciation_hi": "ट्रेपीज़ियम",
        "definition_hi": "ऐसा चतुर्भुज जिसकी समांतर भुजाओं का एक युग्म हो; इसका क्षेत्रफल $= \\frac{1}{2}(a + b) \\times h$ (समांतर भुजाओं के योग का आधा × ऊँचाई) होता है।",
        "definition_en": "A quadrilateral with one pair of parallel sides; area equals $\\frac{1}{2}(\\text{sum of parallel sides}) \\times \\text{height}$."
      }
    ],
    "quick_check": {
      "q_hi": "यदि किसी कार का वेग-समय ग्राफ़ समय-अक्ष के समांतर एक सीधी रेखा है, तो कार का त्वरण कितना होगा?",
      "q_en": "If the velocity-time graph of a car is a straight line parallel to the time axis, what is its acceleration?",
      "answer_hi": "वेग नियत है ($v = u$), अतः कार का त्वरण **शून्य ($0\\text{ m/s}^2$)** होगा।",
      "answer_en": "Velocity is constant ($v = u$), so its acceleration is **zero ($0\\text{ m/s}^2$)**."
    }
  },
  {
    "id": "sci9-7-sec4",
    "order": 4,
    "heading_hi": "4. एकसमान वृत्तीय गति (Uniform Circular Motion) व तुलना तालिका",
    "heading_en": "4. Uniform Circular Motion & Master Comparison Table",
    "analogy_hi": "गाँव के खेल में धागे से पत्थर बाँधकर गोल-गोल घुमाइए। भले ही पत्थर की चाल एकसमान रहे, लेकिन वृत्त के हर बिंदु पर उसकी **दिशा लगातार बदलती रहती है**। जैसे ही आप धागा छोड़ते हैं, पत्थर गोल न घूमकर उसी बिंदु की **स्पर्श रेखा (Tangent)** की सीध में उड़ जाता है — यही **एकसमान वृत्तीय गति** है!",
    "analogy_en": "Whirl a small stone tied to a thread in a horizontal circle. Even if its speed stays constant, its **direction changes at every instant**. The moment you release the thread, the stone flies straight along the **tangent** at that point — classic **Uniform Circular Motion**!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "अध्याय 7 की प्रमुख भौतिक राशियों की तुलना तालिका",
      "title_en": "Master Comparison of Key Physical Quantities in Chapter 7",
      "caption_hi": "राशि का प्रकार, सूत्र और SI मात्रक एक नज़र में याद करें।",
      "caption_en": "Compare quantity type, formula, and SI unit at a glance.",
      "headers_hi": [
        "भौतिक राशि",
        "प्रकार (अदिश/सदिश)",
        "सूत्र / संबंध",
        "SI मात्रक"
      ],
      "headers_en": [
        "Physical Quantity",
        "Scalar / Vector",
        "Formula / Relation",
        "SI Unit"
      ],
      "rows": [
        {
          "cells_hi": [
            "दूरी (Distance)",
            "अदिश (हमेशा धनात्मक)",
            "तय कुल पथ की लंबाई",
            "मीटर (m)"
          ],
          "cells_en": [
            "Distance",
            "Scalar (always positive)",
            "Total actual path length",
            "metre (m)"
          ]
        },
        {
          "cells_hi": [
            "विस्थापन (Displacement)",
            "सदिश (+, -, या 0)",
            "अंतिम स्थिति - प्रारंभिक स्थिति",
            "मीटर (m)"
          ],
          "cells_en": [
            "Displacement",
            "Vector (+, -, or 0)",
            "Final position - Initial position",
            "metre (m)"
          ]
        },
        {
          "cells_hi": [
            "चाल (Speed)",
            "अदिश",
            "दूरी / समय",
            "m/s"
          ],
          "cells_en": [
            "Speed",
            "Scalar",
            "Distance / Time",
            "m/s"
          ]
        },
        {
          "cells_hi": [
            "वेग (Velocity)",
            "सदिश",
            "विस्थापन / समय",
            "m/s"
          ],
          "cells_en": [
            "Velocity",
            "Vector",
            "Displacement / Time",
            "m/s"
          ]
        },
        {
          "cells_hi": [
            "त्वरण (Acceleration)",
            "सदिश (+ या -)",
            "a = (v - u) / t",
            "m/s^2"
          ],
          "cells_en": [
            "Acceleration",
            "Vector (+ or -)",
            "a = (v - u) / t",
            "m/s^2"
          ]
        },
        {
          "cells_hi": [
            "वृत्तीय चाल (Circular Speed)",
            "अदिश परिमाण (वेग त्वरित)",
            "v = 2 * pi * r / t",
            "m/s"
          ],
          "cells_en": [
            "Uniform Circular Speed",
            "Scalar magnitude (accelerated velocity)",
            "v = 2 * pi * r / t",
            "m/s"
          ]
        }
      ]
    },
    "concept_md_hi": "### एकसमान वृत्तीय गति त्वरित गति क्यों है?\nजब कोई वस्तु $r$ त्रिज्या के वृत्ताकार पथ पर एकसमान चाल से चलती है, तो $1$ चक्कर ($t$ समय में) की दूरी परिधि $2\\pi r$ होती है:\n$$v = \\frac{2\\pi r}{t}$$\nचूँकि वेग में परिमाण और दिशा दोनों होते हैं तथा वृत्ताकार पथ के प्रत्येक बिंदु पर गति की दिशा (स्पर्श रेखा के अनुदिश) लगातार बदलती है, इसलिए **वेग निरंतर बदलता है**। अतः एकसमान वृत्तीय गति सदैव एक **त्वरित गति (Accelerated Motion)** होती है!\n\n### दैनिक जीवन व खगोलीय उदाहरण\n- पृथ्वी के चारों ओर चंद्रमा और कृत्रिम उपग्रहों की गति।\n- सूर्य के चारों ओर पृथ्वी की परिक्रमा।\n- घड़ी की सेकंड सुई की नोक की गति तथा हथौड़ा-फेंक (Hammer Throw) खिलाड़ी द्वारा गोला घुमाना।\n\n### हल उदाहरण (NCERT अभ्यास प्रश्न 10)\nएक कृत्रिम उपग्रह $42250\\text{ km}$ त्रिज्या की वृत्ताकार कक्षा में $24\\text{ h}$ में पृथ्वी की एक परिक्रमा करता है। इसकी चाल ज्ञात करें:\n$$v = \\frac{2\\pi r}{t} = \\frac{2 \\times \\frac{22}{7} \\times 42250}{24} \\approx 11065.5\\text{ km/h} \\approx 3.07\\text{ km/s}$$",
    "concept_md_en": "### Why is Uniform Circular Motion Accelerated?\nWhen an object moves with constant speed along a circular path of radius $r$, one revolution takes time $t$ covering circumference $2\\pi r$:\n$$v = \\frac{2\\pi r}{t}$$\nBecause velocity includes direction, and the direction changes continuously along the tangent at every point on the circle, velocity keeps changing. Hence uniform circular motion is ALWAYS an **accelerated motion**!\n\n### Everyday & Astronomical Examples\n- Motion of the Moon and artificial satellites around the Earth.\n- Motion of Earth around the Sun.\n- Tip of a clock second hand and an athlete whirling a discus/hammer.\n\n### Worked Example (NCERT Exercise Q10)\nAn artificial satellite orbits in a circle of radius $42250\\text{ km}$ taking $24\\text{ h}$ per revolution. Its speed:\n$$v = \\frac{2\\pi r}{t} = \\frac{2 \\times \\frac{22}{7} \\times 42250}{24} \\approx 11065.5\\text{ km/h} \\approx 3.07\\text{ km/s}$$",
    "exam_tip_hi": "BSEB का सबसे आम फँसाने वाला प्रश्न: \"एकसमान वृत्तीय गति में क्या नियत रहता है और क्या बदलता है?\" उत्तर: **चाल (Speed) नियत** रहती है, जबकि **दिशा और वेग (Direction & Velocity) लगातार बदलते हैं**।",
    "exam_tip_en": "Classic BSEB trap question: \"In uniform circular motion, what stays constant and what changes?\" Answer: **Speed stays constant**, while **direction and velocity change continuously**.",
    "glossary_terms": [
      {
        "term_hi": "एकसमान वृत्तीय गति",
        "term_en": "Uniform Circular Motion",
        "pronunciation_hi": "यूनिफॉर्म सर्कुलर मोशन",
        "definition_hi": "वृत्ताकार पथ पर नियत चाल से होने वाली गति, जो दिशा बदलने के कारण त्वरित होती है।",
        "definition_en": "Motion at constant speed along a circular path, which is accelerated because direction changes continuously."
      },
      {
        "term_hi": "स्पर्श रेखा",
        "term_en": "Tangent",
        "pronunciation_hi": "टैंजेंट",
        "definition_hi": "वृत्त के किसी बिंदु को केवल एक बिंदु पर स्पर्श करने वाली सीधी रेखा; वृत्तीय गति में वेग की दिशा इसी के अनुदिश होती है।",
        "definition_en": "Straight line touching a circle at exactly one point; velocity in circular motion points along this line."
      }
    ],
    "quick_check": {
      "q_hi": "यदि धागे से बंधा पत्थर वृत्त में घूमते समय अचानक छूट जाए, तो वह किस दिशा में जाएगा?",
      "q_en": "If a stone whirled in a circle breaks free suddenly, in which direction will it move?",
      "answer_hi": "वह छूटने के बिंदु पर वृत्त की **स्पर्श रेखा (Tangent)** के अनुदिश सीधी रेखा में चला जाएगा।",
      "answer_en": "It moves straight along the **tangent** to the circular path at the point of release."
    }
  },
  {
    "id": "sci9-7-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (NCERT/SCERT बिहार) के संपूर्ण अभ्यास प्रश्नोत्तर एवं संख्यात्मक हल",
    "heading_en": "5. Complete NCERT / SCERT Bihar Textbook Exercise Solutions & Numericals",
    "analogy_hi": "बिहार बोर्ड कक्षा 9 की वार्षिक परीक्षा में लगभग 70% संख्यात्मक और लघु उत्तरीय प्रश्न सीधे SCERT/NCERT पाठ्यपुस्तक के अभ्यास (प्रश्न 1 से 10) से पूछे जाते हैं। सभी प्रश्नों के सटीक चरणबद्ध हल नीचे दिए गए हैं।",
    "analogy_en": "Nearly 70% of BSEB Class 9 annual exam numericals and short questions come straight from the SCERT/NCERT chapter exercises (Q1 to Q10). Master every step-by-step solution below.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "पाठ्यपुस्तक अभ्यास संख्यात्मक प्रश्नों का त्वरित उत्तर-सार (Q1-Q10)",
      "title_en": "Quick Answer Summary of Textbook Exercise Numericals (Q1-Q10)",
      "caption_hi": "प्रत्येक प्रश्न में प्रयुक्त सूत्र और सटीक अंतिम SI उत्तर की जाँच करें।",
      "caption_en": "Verify formula used and exact SI final answer for each textbook problem.",
      "headers_hi": [
        "अभ्यास प्रश्न",
        "दिए गए मान (Given)",
        "प्रयुक्त सूत्र",
        "अंतिम उत्तर (SI)"
      ],
      "headers_en": [
        "Exercise Q",
        "Given Data",
        "Formula Used",
        "Final Answer (SI)"
      ],
      "rows": [
        {
          "cells_hi": [
            "Q1: वृत्ताकार पथ (व्यास 200 m, 40 s में 1 चक्कर, कुल 2m 20s)",
            "d = 200 m, r = 100 m, t = 140 s (3.5 चक्कर)",
            "दूरी = 3.5 * 2*pi*r; विस्थापन = व्यास",
            "दूरी = 2200 m; विस्थापन = 200 m"
          ],
          "cells_en": [
            "Q1: Circular track (d = 200 m, 1 lap in 40 s, total 2m 20s)",
            "d = 200 m, r = 100 m, t = 140 s (3.5 laps)",
            "Dist = 3.5 * 2*pi*r; Disp = diameter",
            "Distance = 2200 m; Displacement = 200 m"
          ]
        },
        {
          "cells_hi": [
            "Q2: जोसेफ जॉगिंग (A->B 300 m, 150 s; फिर B->C 100 m, 60 s)",
            "AB = 300 m (150 s); BC = 100 m (60 s)",
            "औसत चाल = दूरी/समय; औसत वेग = विस्थापन/समय",
            "A->B: 2 m/s, 2 m/s; A->C: 1.90 m/s, 0.95 m/s"
          ],
          "cells_en": [
            "Q2: Joseph jogging (A->B 300 m in 150 s; B->C 100 m in 60 s)",
            "AB = 300 m (150 s); BC = 100 m (60 s)",
            "Avg speed = d/t; Avg velocity = s/t",
            "A->B: 2 m/s, 2 m/s; A->C: 1.90 m/s, 0.95 m/s"
          ]
        },
        {
          "cells_hi": [
            "Q3: अब्दुल स्कूल यात्रा (जाते 20 km/h, लौटते 30 km/h)",
            "v1 = 20 km/h, v2 = 30 km/h (समान दूरी x)",
            "v_avg = 2*v1*v2 / (v1 + v2)",
            "औसत चाल = 24 km/h"
          ],
          "cells_en": [
            "Q3: Abdul school trip (going 20 km/h, return 30 km/h)",
            "v1 = 20 km/h, v2 = 30 km/h (equal dist x)",
            "v_avg = 2*v1*v2 / (v1 + v2)",
            "Average speed = 24 km/h"
          ]
        },
        {
          "cells_hi": [
            "Q4: मोटरबोट विरामावस्था से (a = 3 m/s^2, t = 8 s)",
            "u = 0, a = 3 m/s^2, t = 8 s",
            "s = ut + 1/2 a t^2",
            "तय दूरी s = 96 m"
          ],
          "cells_en": [
            "Q4: Motorboat from rest (a = 3 m/s^2, t = 8 s)",
            "u = 0, a = 3 m/s^2, t = 8 s",
            "s = ut + 1/2 a t^2",
            "Distance s = 96 m"
          ]
        },
        {
          "cells_hi": [
            "Q7: 20 m ऊँचाई से गेंद गिराना (a = 10 m/s^2)",
            "u = 0, s = 20 m, a = 10 m/s^2",
            "v^2 = u^2 + 2as; t = (v - u)/a",
            "अंतिम वेग v = 20 m/s; समय t = 2 s"
          ],
          "cells_en": [
            "Q7: Ball dropped from 20 m (a = 10 m/s^2)",
            "u = 0, s = 20 m, a = 10 m/s^2",
            "v^2 = u^2 + 2as; t = (v - u)/a",
            "Final velocity v = 20 m/s; Time t = 2 s"
          ]
        },
        {
          "cells_hi": [
            "Q10: कृत्रिम उपग्रह (r = 42250 km, t = 24 h)",
            "r = 42250 km, t = 24 h",
            "v = 2 * pi * r / t",
            "चाल = 11065.5 km/h (3.07 km/s)"
          ],
          "cells_en": [
            "Q10: Artificial satellite (r = 42250 km, t = 24 h)",
            "r = 42250 km, t = 24 h",
            "v = 2 * pi * r / t",
            "Speed = 11065.5 km/h (3.07 km/s)"
          ]
        }
      ]
    },
    "concept_md_hi": "### प्रमुख अभ्यास प्रश्नों के पूर्ण चरणबद्ध हल\n\n**प्रश्न 1 (वृत्ताकार पथ):** एक एथलीट $200\\text{ m}$ व्यास ($r = 100\\text{ m}$) वाले वृत्ताकार रास्ते का $1$ चक्कर $40\\text{ s}$ में लगाता है। $2\\text{ min } 20\\text{ s} = 140\\text{ s}$ बाद दूरी और विस्थापन निकालें।\n- चक्करों की संख्या $= \\frac{140}{40} = 3.5$ चक्कर।\n- तय दूरी $= 3.5 \\times 2\\pi r = 3.5 \\times 2 \\times \\frac{22}{7} \\times 100 = 2200\\text{ m}$।\n- $3$ पूरे चक्कर बाद प्रारंभिक बिंदु पर और आधे ($0.5$) चक्कर बाद ठीक विपरीत छोर पर होगा, अतः विस्थापन $=$ व्यास $= 200\\text{ m}$।\n\n**प्रश्न 3 (अब्दुल की औसत चाल):** माना स्कूल की एक तरफ़ की दूरी $x\\text{ km}$ है।\n- जाने का समय $t_1 = \\frac{x}{20}$, लौटने का समय $t_2 = \\frac{x}{30}$।\n- कुल समय $T = \\frac{x}{20} + \\frac{x}{30} = \\frac{5x}{60} = \\frac{x}{12}$।\n- औसत चाल $=$ कुल दूरी / कुल समय $= \\frac{2x}{x/12} = 24\\text{ km/h}$ (ध्यान दें: $25\\text{ km/h}$ नहीं!)।\n\n**प्रश्न 4 (मोटरबोट):** $u = 0$, $a = 3.0\\text{ m/s}^2$, $t = 8.0\\text{ s}$।\n$$s = ut + \\frac{1}{2}at^2 = 0 + \\frac{1}{2} \\times 3 \\times 8^2 = \\frac{1}{2} \\times 3 \\times 64 = 96\\text{ m}$$\n\n**प्रश्न 7 (मुक्त रूप से गिरती गेंद):** $u = 0$, $s = 20\\text{ m}$, $a = 10\\text{ m/s}^2$।\n- $v^2 = u^2 + 2as = 0 + 2 \\times 10 \\times 20 = 400 \\implies v = 20\\text{ m/s}$।\n- $t = \\frac{v - u}{a} = \\frac{20 - 0}{10} = 2\\text{ s}$।\n\n**प्रश्न 9 (संभव अवस्थाएँ):**\n- (a) नियत त्वरण पर शून्य वेग संभव है — जैसे ऊपर फेंकी गई गेंद अधिकतम ऊँचाई पर ($v = 0$, पर $g = 9.8\\text{ m/s}^2$ नीचे की ओर)।\n- (b) किसी निश्चित दिशा में गति व लंबवत त्वरण संभव है — जैसे **एकसमान वृत्तीय गति** (वेग स्पर्श रेखा पर, त्वरण केंद्र की ओर)।",
    "concept_md_en": "### Complete Step-by-Step Solutions of Key Exercises\n\n**Q1 (Circular Track):** Diameter $d = 200\\text{ m}$ ($r = 100\\text{ m}$), 1 lap in $40\\text{ s}$. Total time $= 2\\text{ min } 20\\text{ s} = 140\\text{ s}$.\n- Number of laps $= \\frac{140}{40} = 3.5$.\n- Distance $= 3.5 \\times 2\\pi r = 3.5 \\times 2 \\times \\frac{22}{7} \\times 100 = 2200\\text{ m}$.\n- After 3 full laps + 0.5 lap, the athlete is diametrically opposite -> Displacement $= 200\\text{ m}$.\n\n**Q3 (Abdul School Trip):** Let one-way distance be $x\\text{ km}$.\n- $t_1 = \\frac{x}{20}$, $t_2 = \\frac{x}{30} \\implies T = \\frac{3x + 2x}{60} = \\frac{x}{12}$.\n- Average speed $= \\frac{2x}{x/12} = 24\\text{ km/h}$ (NOT $25\\text{ km/h}$!).\n\n**Q4 (Motorboat):** $u = 0$, $a = 3.0\\text{ m/s}^2$, $t = 8.0\\text{ s}$.\n$$s = ut + \\frac{1}{2}at^2 = 0 + \\frac{1}{2}(3)(64) = 96\\text{ m}$$\n\n**Q7 (Falling Ball):** $u = 0$, $s = 20\\text{ m}$, $a = 10\\text{ m/s}^2$.\n- $v^2 = 0 + 2(10)(20) = 400 \\implies v = 20\\text{ m/s}$.\n- $t = \\frac{v - u}{a} = \\frac{20}{10} = 2\\text{ s}$.\n\n**Q9 (Possible Situations):**\n- (a) Constant acceleration with zero velocity: A ball thrown vertically upward at its highest point ($v = 0$, yet $g = 9.8\\text{ m/s}^2$ downward).\n- (b) Acceleration perpendicular to velocity: **Uniform circular motion** (velocity tangential, centripetal acceleration toward centre).",
    "exam_tip_hi": "प्रश्न 3 (अब्दुल वाली औसत चाल) बिहार बोर्ड में बार-बार आता है! जब जाने और लौटने की दूरी समान हो, तो सीधे शॉर्टकट सूत्र $v_{\\text{avg}} = \\frac{2v_1 v_2}{v_1 + v_2}$ से उत्तर की जाँच करें: $\\frac{2 \\times 20 \\times 30}{20 + 30} = \\frac{1200}{50} = 24\\text{ km/h}$।",
    "exam_tip_en": "Q3 (Abdul average speed) is a BSEB favourite! For equal going and returning distances, verify using $v_{\\text{avg}} = \\frac{2v_1 v_2}{v_1 + v_2} = \\frac{2 \\times 20 \\times 30}{50} = 24\\text{ km/h}$.",
    "glossary_terms": [
      {
        "term_hi": "औसत चाल",
        "term_en": "Average Speed",
        "pronunciation_hi": "एवरेज स्पीड",
        "definition_hi": "कुल तय दूरी को कुल लिए गए समय से भाग देने पर प्राप्त मान।",
        "definition_en": "Total distance travelled divided by total time taken."
      },
      {
        "term_hi": "मुक्त पतन",
        "term_en": "Free Fall",
        "pronunciation_hi": "फ्री फॉल",
        "definition_hi": "केवल पृथ्वी के गुरुत्व बल के प्रभाव में किसी वस्तु का नीचे गिरना ($u = 0, a = g$)।",
        "definition_en": "Downward motion of an object solely under Earth gravity ($u = 0, a = g$)."
      }
    ],
    "quick_check": {
      "q_hi": "यदि कोई छात्र $10\\text{ km/h}$ से स्कूल जाता है और $10\\text{ km/h}$ से लौटता है, तो पूरी यात्रा का औसत वेग क्या होगा?",
      "q_en": "If a student goes to school at $10\\text{ km/h}$ and returns at $10\\text{ km/h}$, what is the average velocity for the round trip?",
      "answer_hi": "घर लौटने पर कुल विस्थापन $= 0$, अतः औसत वेग $= 0\\text{ km/h}$ (जबकि औसत चाल $= 10\\text{ km/h}$)।",
      "answer_en": "Net displacement on returning home is $0$, so average velocity $= 0\\text{ km/h}$ (while average speed $= 10\\text{ km/h}$)."
    }
  },
  {
    "id": "sci9-7-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड कक्षा 9 वार्षिक परीक्षा प्रश्न बैंक एवं मॉडल प्रश्नोत्तर",
    "heading_en": "6. BSEB Class 9 Annual Exam Question Bank & Model Solutions",
    "analogy_hi": "इस खंड में पिछले वर्षों के बिहार बोर्ड कक्षा 9 वार्षिक परीक्षा प्रश्नपत्रों से चुने गए सबसे अधिक दोहराए जाने वाले 1-अंकीय, 2-अंकीय और 5-अंकीय मॉडल प्रश्नोत्तर संकलित हैं ताकि आप पूरे 9 में से 9 अंक सुनिश्चित कर सकें।",
    "analogy_en": "This section compiles the highest-frequency 1-mark, 2-mark, and 5-mark BSEB Class 9 annual exam model Q&A so you can secure full 9/9 marks from Motion.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB कक्षा 9 वार्षिक परीक्षा — अध्याय 7 (गति) अंक वितरण ब्लूप्रिंट",
      "title_en": "BSEB Class 9 Annual Exam — Chapter 7 (Motion) Marks Blueprint",
      "caption_hi": "प्रश्नों के प्रकार के अनुसार सटीक लेखन रणनीति।",
      "caption_en": "Exact writing strategy by BSEB question type.",
      "headers_hi": [
        "प्रश्न श्रेणी",
        "अंक",
        "सर्वाधिक संभावित विषय",
        "पूरे अंक पाने की कुंजी"
      ],
      "headers_en": [
        "Question Type",
        "Marks",
        "Highest-Yield Topics",
        "Key to Full Marks"
      ],
      "rows": [
        {
          "cells_hi": [
            "वस्तुनिष्ठ (OMR MCQ)",
            "1 x 3 = 3",
            "SI मात्रक, 5/18 रूपांतरण, ओडोमीटर, s-t/v-t ग्राफ़",
            "मात्रक जाँचें व वृत्तीय गति में विस्थापन 0 याद रखें"
          ],
          "cells_en": [
            "Objective (OMR MCQ)",
            "1 x 3 = 3",
            "SI units, 5/18 conversion, odometer, s-t/v-t graphs",
            "Verify units and remember 0 displacement for full loop"
          ]
        },
        {
          "cells_hi": [
            "लघु उत्तरीय (Short)",
            "2 x 1 = 2",
            "दूरी-विस्थापन अंतर, चाल-वेग अंतर, एकसमान वृत्तीय गति",
            "तालिका बनाकर 2 स्पष्ट अंतर + SI मात्रक लिखें"
          ],
          "cells_en": [
            "Short Answer",
            "2 x 1 = 2",
            "Distance vs displacement, speed vs velocity, circular motion",
            "Write 2 crisp tabular differences + SI units"
          ]
        },
        {
          "cells_hi": [
            "दीर्घ उत्तरीय (Long)",
            "5 x 1 = 5",
            "v-t ग्राफ़ से गति के तीनों समीकरणों का निगमन या 2-चरण न्यूमेरिकल",
            "स्वच्छ नामांकित ग्राफ़ + आयत/त्रिभुज चरणबद्ध निगमन"
          ],
          "cells_en": [
            "Long Answer",
            "5 x 1 = 5",
            "Graphical derivation of motion equations or 2-step numerical",
            "Neat labeled v-t graph + step-by-step area derivation"
          ]
        }
      ]
    },
    "concept_md_hi": "### मॉडल प्रश्नोत्तर (BSEB वार्षिक परीक्षा पैटर्न)\n\n**1. (2 अंक) चाल और वेग में दो मुख्य अंतर लिखें।**\n- **परिभाषा व राशि:** इकाई समय में तय दूरी को चाल कहते हैं (अदिश राशि), जबकि निश्चित दिशा में इकाई समय में तय विस्थापन को वेग कहते हैं (सदिश राशि)।\n- **मान:** गतिशील वस्तु की चाल सदैव धनात्मक होती है, जबकि वेग धनात्मक, ऋणात्मक या शून्य हो सकता है।\n\n**2. (2 अंक) एक ट्रेन विरामावस्था से चलकर $5\\text{ min}$ में $72\\text{ km/h}$ का वेग प्राप्त करती है। त्वरण और तय दूरी ज्ञात करें।**\n- दिया है: $u = 0$, $v = 72 \\times \\frac{5}{18} = 20\\text{ m/s}$, $t = 5 \\times 60 = 300\\text{ s}$।\n- त्वरण $a = \\frac{v - u}{t} = \\frac{20 - 0}{300} = \\frac{1}{15}\\text{ m/s}^2$।\n- दूरी $s = ut + \\frac{1}{2}at^2 = 0 + \\frac{1}{2} \\times \\frac{1}{15} \\times (300)^2 = 3000\\text{ m} = 3\\text{ km}$।\n\n**3. (5 अंक) ग्राफ़ीय विधि से $v^2 - u^2 = 2as$ सिद्ध करें।**\n- स्वच्छ $v$-$t$ ग्राफ़ बनाकर $OA = u$, $BC = v$, $OC = t$ दर्शाएँ।\n- विस्थापन $s =$ समलंब $OABC$ का क्षेत्रफल $= \\frac{(u + v)}{2} \\times t$।\n- प्रथम समीकरण $v = u + at$ से $t = \\frac{v - u}{a}$ रखने पर $s = \\frac{(v + u)(v - u)}{2a} \\implies v^2 - u^2 = 2as$ (सिद्ध हुआ)।",
    "concept_md_en": "### Model Q&A (BSEB Annual Exam Pattern)\n\n**1. (2 Marks) Write two main differences between Speed and Velocity.**\n- **Nature:** Speed is distance per unit time (scalar), whereas velocity is displacement per unit time in a specific direction (vector).\n- **Value:** Speed of a moving object is always positive, whereas velocity can be positive, negative, or zero.\n\n**2. (2 Marks) A train starting from rest attains $72\\text{ km/h}$ in $5\\text{ min}$. Find acceleration and distance travelled.**\n- Given: $u = 0$, $v = 72 \\times \\frac{5}{18} = 20\\text{ m/s}$, $t = 5 \\times 60 = 300\\text{ s}$.\n- Acceleration $a = \\frac{20 - 0}{300} = \\frac{1}{15}\\text{ m/s}^2$.\n- Distance $s = 0 + \\frac{1}{2} \\times \\frac{1}{15} \\times 300^2 = 3000\\text{ m} = 3\\text{ km}$.\n\n**3. (5 Marks) Derive $v^2 - u^2 = 2as$ graphically.**\n- Draw a labeled $v$-$t$ graph with $OA = u$, $BC = v$, $OC = t$.\n- Displacement $s = \\text{Area of trapezium } OABC = \\frac{u + v}{2} \\times t$.\n- Substituting $t = \\frac{v - u}{a}$ from $v = u + at$ yields $s = \\frac{v^2 - u^2}{2a} \\implies v^2 - u^2 = 2as$.",
    "exam_tip_hi": "5-अंकीय निगमन में पेंसिल-स्केल से $v$-$t$ ग्राफ़ अवश्य बनाएँ और हर अक्ष पर राशि व मात्रक ($\\text{m/s}$, $\\text{s}$) लिखें — इससे परीक्षक को तुरंत स्पष्टता मिलती है।",
    "exam_tip_en": "Always draw the $v$-$t$ graph neatly with pencil and ruler in 5-mark derivations, labeling both axes with SI units ($\\text{m/s}$, $\\text{s}$).",
    "glossary_terms": [
      {
        "term_hi": "ओडोमीटर",
        "term_en": "Odometer",
        "pronunciation_hi": "ओडोमीटर",
        "definition_hi": "वाहनों में लगा यंत्र जो वाहन द्वारा तय की गई कुल दूरी को मापता है।",
        "definition_en": "Instrument fitted in vehicles to measure the total distance travelled."
      },
      {
        "term_hi": "स्पीडोमीटर",
        "term_en": "Speedometer",
        "pronunciation_hi": "स्पीडोमीटर",
        "definition_hi": "वाहनों में लगा यंत्र जो किसी विशेष क्षण की तात्क्षणिक चाल ($\text{km/h}$ में) दर्शाता है।",
        "definition_en": "Instrument in vehicles indicating instantaneous speed (in $\\text{km/h}$)."
      }
    ],
    "quick_check": {
      "q_hi": "यदि किसी ट्रेन का वेग $36\\text{ km/h}$ से $5\\text{ s}$ में बढ़कर $72\\text{ km/h}$ हो जाए, तो त्वरण कितना होगा?",
      "q_en": "If a train accelerates from $36\\text{ km/h}$ to $72\\text{ km/h}$ in $5\\text{ s}$, what is its acceleration?",
      "answer_hi": "$u = 10\\text{ m/s}$, $v = 20\\text{ m/s}$, $t = 5\\text{ s} \\implies a = \\frac{20 - 10}{5} = 2\\text{ m/s}^2$।",
      "answer_en": "$u = 10\\text{ m/s}$, $v = 20\\text{ m/s}$, $t = 5\\text{ s} \\implies a = \\frac{20 - 10}{5} = 2\\text{ m/s}^2$."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [
    {
      "latex": "a = \\frac{v - u}{t}",
      "label_hi": "त्वरण (Acceleration)",
      "label_en": "Acceleration",
      "when_to_use_hi": "जब प्रारंभिक वेग u, अंतिम वेग v और समय t दिया हो।",
      "when_to_use_en": "When initial velocity u, final velocity v, and time t are given."
    },
    {
      "latex": "v = u + at",
      "label_hi": "गति का प्रथम समीकरण",
      "label_en": "1st Equation of Motion",
      "when_to_use_hi": "जब दूरी s अज्ञात/अनुपस्थित हो।",
      "when_to_use_en": "When displacement s is not involved."
    },
    {
      "latex": "s = ut + \\frac{1}{2}at^2",
      "label_hi": "गति का द्वितीय समीकरण",
      "label_en": "2nd Equation of Motion",
      "when_to_use_hi": "जब अंतिम वेग v न दिया हो और दूरी निकालनी हो।",
      "when_to_use_en": "When final velocity v is absent and displacement is needed."
    },
    {
      "latex": "v^2 - u^2 = 2as",
      "label_hi": "गति का तृतीय समीकरण",
      "label_en": "3rd Equation of Motion",
      "when_to_use_hi": "जब समय t न दिया हो।",
      "when_to_use_en": "When time t is not given."
    },
    {
      "latex": "v = \\frac{2\\pi r}{t}",
      "label_hi": "एकसमान वृत्तीय गति की चाल",
      "label_en": "Speed in Uniform Circular Motion",
      "when_to_use_hi": "वृत्ताकार पथ की त्रिज्या r और 1 चक्कर का समय t दिए होने पर।",
      "when_to_use_en": "When circular radius r and time period t for 1 revolution are given."
    }
  ],
  "key_dates_or_facts": [
    {
      "tag": "Odometer vs Speedometer",
      "fact_hi": "ओडोमीटर तय की गई कुल दूरी मापता है, जबकि स्पीडोमीटर तात्क्षणिक चाल मापता है।",
      "fact_en": "Odometer measures total distance travelled; Speedometer measures instantaneous speed."
    },
    {
      "tag": "5/18 Rule",
      "fact_hi": "1 km/h = 5/18 m/s (36 km/h = 10 m/s, 54 km/h = 15 m/s, 72 km/h = 20 m/s)।",
      "fact_en": "1 km/h = 5/18 m/s (36 km/h = 10 m/s, 54 km/h = 15 m/s, 72 km/h = 20 m/s)."
    },
    {
      "tag": "v-t Area",
      "fact_hi": "वेग-समय (v-t) ग्राफ़ के नीचे घिरा क्षेत्रफल विस्थापन (s) और उसकी ढाल त्वरण (a) दर्शाती है।",
      "fact_en": "Area under a v-t graph gives displacement (s) and its slope gives acceleration (a)."
    },
    {
      "tag": "Circular Motion",
      "fact_hi": "एकसमान वृत्तीय गति में चाल नियत रहती है पर दिशा बदलने से यह त्वरित गति है।",
      "fact_en": "In uniform circular motion speed stays constant, yet continuous direction change makes it accelerated."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "km/h और सेकंड (s) को बिना मात्रक बदले एक ही समीकरण में रख देना।",
      "mistake_en": "Mixing km/h velocity with seconds in the same equation without conversion.",
      "fix_hi": "हमेशा पहले km/h को 5/18 से गुणा कर m/s में बदलें।",
      "fix_en": "Always multiply km/h by 5/18 to convert into m/s before substituting."
    },
    {
      "mistake_hi": "समान दूरी की दो चालों (20 व 30 km/h) की औसत चाल सीधे (20+30)/2 = 25 km/h लिख देना।",
      "mistake_en": "Taking simple arithmetic mean (20+30)/2 = 25 km/h for equal-distance round trips.",
      "fix_hi": "हमेशा कुल दूरी / कुल समय = 2*v1*v2/(v1+v2) = 24 km/h उपयोग करें।",
      "fix_en": "Always compute Total Distance / Total Time = 2*v1*v2/(v1+v2) = 24 km/h."
    },
    {
      "mistake_hi": "ब्रेक लगाकर रुकने वाले सवालों में त्वरण को धनात्मक (+) मान लेना।",
      "mistake_en": "Using positive acceleration when a vehicle applies brakes to stop.",
      "fix_hi": "ब्रेक लगाने पर मंदन (a ऋणात्मक) और अंतिम वेग v = 0 लें।",
      "fix_en": "During braking, use negative acceleration (retardation) and final velocity v = 0."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "दूरी और विस्थापन में अंतर",
      "topic_en": "Distance vs Displacement",
      "years": [
        "2022",
        "2023",
        "2024"
      ],
      "expected_marks": 2
    },
    {
      "topic_hi": "v-t ग्राफ़ से गति के समीकरणों का निगमन",
      "topic_en": "Graphical Derivation of Motion Equations",
      "years": [
        "2021",
        "2023",
        "2024"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "km/h से m/s परिवर्तन व त्वरण संख्यात्मक",
      "topic_en": "Unit Conversion & Acceleration Numericals",
      "years": [
        "2022",
        "2024",
        "2025"
      ],
      "expected_marks": 2
    },
    {
      "topic_hi": "एकसमान वृत्तीय गति व स्पर्शरेखीय दिशा",
      "topic_en": "Uniform Circular Motion & Tangential Velocity",
      "years": [
        "2023",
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
  'bseb-9-sci-ch7',
  3,
  'छात्र दूरी-विस्थापन व चाल-वेग का सटीक अंतर कर सकेंगे, 5/18 नियम से मात्रक रूपांतरण करेंगे, v-t ग्राफ़ से गति के तीनों समीकरण सिद्ध करेंगे तथा एकसमान वृत्तीय गति को त्वरित गति के रूप में समझा सकेंगे।',
  'Students will distinguish distance from displacement and speed from velocity, convert km/h to m/s using the 5/18 rule, derive all three kinematic equations graphically, and explain why uniform circular motion is accelerated.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "दूरी बनाम विस्थापन, चाल-वेग और 5/18 मात्रक ट्रिक",
    "phase_en": "Distance vs Displacement, Speed-Velocity & 5/18 Conversion",
    "teacher_action_hi": "एक छात्र को कक्षा के चारों कोनों से चलाकर प्रारंभिक स्थान पर वापस लाएँ और शून्य विस्थापन दिखाएँ। फिर बोर्ड पर 1000m/3600s = 5/18 सिद्ध कर 36, 54, 72 km/h को m/s में बदलवाएँ।",
    "teacher_action_en": "Have a student walk around the four corners of the classroom back to start to prove zero displacement. Derive 1000m/3600s = 5/18 and drill converting 36, 54, 72 km/h.",
    "student_check_hi": "दो छात्रों से पूछें: वृत्ताकार मैदान के आधे चक्कर में दूरी व विस्थापन क्या होगा? 54 km/h कितने m/s है?",
    "student_check_en": "Cold-call two students: What are distance and displacement after half a circular lap? Convert 54 km/h to m/s."
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "s-t व v-t ग्राफ़ और गति के तीनों समीकरणों का निगमन",
    "phase_en": "s-t & v-t Graphs and Graphical Derivation of 3 Equations",
    "teacher_action_hi": "रंगीन चॉक से v-t ग्राफ़ के नीचे आयत (ut) और त्रिभुज (½at²) को छायांकित करें। क्रमशः ढाल से पहला, आयत+त्रिभुज से दूसरा और समलंब क्षेत्रफल से तीसरा समीकरण सिद्ध कराएँ।",
    "teacher_action_en": "Shade the rectangle (ut) and triangle (½at²) under a v-t graph using coloured chalk. Derive equations 1, 2, and 3 via slope, split area, and trapezium area.",
    "student_check_hi": "छात्रों से अपनी कॉपी में बिना देखे तीनों समीकरण लिखकर प्रत्येक प्रतीक (u, v, a, t, s) का अर्थ बताने को कहें।",
    "student_check_en": "Ask students to write all 3 equations from memory and state the meaning + SI unit of each symbol."
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "एकसमान वृत्तीय गति व BSEB संख्यात्मक अभ्यास",
    "phase_en": "Uniform Circular Motion & BSEB Numericals Drill",
    "teacher_action_hi": "धागे में बँधे रबर/चॉक के टुकड़े को सुरक्षित रूप से घुमाकर दिशा परिवर्तन दिखाएँ। फिर \"विरामावस्था से चलना (u=0)\" और \"ब्रेक लगाकर रुकना (v=0)\" वाले 2 BSEB न्यूमेरिकल हल कराएँ।",
    "teacher_action_en": "Safely whirl a rubber eraser tied to a string to show continuous direction change. Then solve 2 BSEB numericals involving starts-from-rest (u=0) and braking (v=0).",
    "student_check_hi": "5-प्रश्नों की मौखिक त्वरित जाँच करें कि छात्र सही समीकरण चुन पा रहे हैं या नहीं।",
    "student_check_en": "Run a 5-question oral check to verify students pick the right equation based on the missing variable."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड सूत्र पेटी: गति (Motion)",
    "heading_en": "Blackboard Formula Box: Motion",
    "points_hi": [
      "1 km/h = 5/18 m/s  |  1 m/s = 18/5 km/h",
      "त्वरण: a = (v - u) / t (SI मात्रक: m/s²)",
      "1) v = u + at  |  2) s = ut + ½at²  |  3) v² - u² = 2as",
      "v-t ग्राफ़: ढाल = त्वरण (a), क्षेत्रफल = विस्थापन (s)",
      "वृत्तीय गति: v = 2πr / t (नियत चाल, पर त्वरित गति)"
    ],
    "points_en": [
      "1 km/h = 5/18 m/s  |  1 m/s = 18/5 km/h",
      "Acceleration: a = (v - u) / t (SI unit: m/s²)",
      "1) v = u + at  |  2) s = ut + ½at²  |  3) v² - u² = 2as",
      "v-t graph: Slope = Acceleration (a), Area = Displacement (s)",
      "Circular motion: v = 2πr / t (constant speed, accelerated)"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "प्रांगण पाइथागोरस कदम मापन (शून्य-लागत गतिविधि)",
    "title_en": "Courtyard Pythagoras Pace Activity (Zero-Cost Demo)",
    "materials_hi": "चॉक, डोरी या मापने की रस्सी, घड़ी/टाइमर",
    "materials_en": "Chalk, measuring string, watch/timer",
    "steps_hi": "विद्यालय प्रांगण में 4 मीटर × 3 मीटर का समकोण पथ चॉक से खींचें। छात्रों की जोड़ी से दोनों भुजाओं (7 m दूरी) और सीधे विकर्ण (5 m विस्थापन) को रस्सी से नपवाकर अंतर प्रत्यक्ष दिखाएँ।",
    "steps_en": "Chalk a 4 m × 3 m right-angled path in the courtyard. Have student pairs measure both sides (7 m distance) vs the straight diagonal (5 m displacement) with string."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "दूरी-विस्थापन तथा चाल-वेग में 3-3 अंतर तालिका बनाकर लिखें और 36, 72, 90 km/h को m/s में बदलें।",
    "task_en": "Write 3 differences each between distance-displacement and speed-velocity, and convert 36, 72, 90 km/h to m/s."
  },
  {
    "level": "BOARD",
    "task_hi": "v-t ग्राफ़ की सहायता से गति के द्वितीय समीकरण s = ut + ½at² का स्वच्छ निगमन लिखें।",
    "task_en": "Derive the second equation of motion s = ut + ½at² cleanly using a velocity-time graph."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "एक कार 72 km/h की चाल से चल रही है। ब्रेक लगाने पर -4 m/s² का मंदन उत्पन्न होता है। रुकने से पहले कार कितनी दूरी तय करेगी?",
    "task_en": "A car moving at 72 km/h brakes with a retardation of -4 m/s². Calculate its stopping distance."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र मानते हैं कि नियत चाल से वृत्त में घूमने पर त्वरण शून्य होता है।",
    "misconception_en": "Students assume constant speed on a circle means zero acceleration.",
    "correction_hi": "स्पष्ट करें कि वेग में दिशा शामिल है; वृत्त में हर क्षण दिशा बदलती है, अतः वेग बदलता है और गति त्वरित है।",
    "correction_en": "Clarify that velocity includes direction; since direction changes at every point on a circle, the motion is accelerated."
  },
  {
    "misconception_hi": "छात्र समान दूरी के दो अलग वेगों का औसत सीधे (v1 + v2)/2 निकाल देते हैं।",
    "misconception_en": "Students compute average speed for equal-distance trips as (v1 + v2)/2.",
    "correction_hi": "बोर्ड पर x दूरी मानकर सिद्ध करें कि औसत चाल = कुल दूरी / कुल समय = 2v1v2/(v1+v2) होती है।",
    "correction_en": "Prove on the board using distance x that average speed = total distance / total time = 2v1v2/(v1+v2)."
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
    '10000000-0040-4000-8000-000000000005', 'bseb-9-sci', 'bseb-9-sci-ch7', 'Motion Equations Flashcard', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Class 9',
    'गति के तीनों समीकरण और km/h से m/s रूपांतरण नियम क्या हैं?',
    'What are the three equations of uniformly accelerated motion and the km/h to m/s rule?',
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
  "front_hi": "एकसमान त्वरण (a) के लिए गति के तीनों समीकरण और km/h से m/s बदलने का गुणक बताएँ।",
  "front_en": "State all three equations of motion and the km/h to m/s conversion factor.",
  "back_hi": "1) v = u + at  |  2) s = ut + ½at²  |  3) v² - u² = 2as। km/h से m/s बदलने के लिए 5/18 से गुणा करें।",
  "back_en": "1) v = u + at  |  2) s = ut + ½at²  |  3) v² - u² = 2as. Multiply km/h by 5/18 to get m/s.",
  "mnemonic_hi": "बिना s -> पहला, बिना v -> दूसरा, बिना t -> तीसरा!",
  "mnemonic_en": "No s -> 1st, No v -> 2nd, No t -> 3rd!",
  "formula_latex": "v = u + at,\\quad s = ut + \\frac{1}{2}at^2,\\quad v^2 - u^2 = 2as"
}$json$::jsonb,
    true
  ),
  (
    '10000030-0007-4000-8000-000000000007', 'bseb-9-sci', 'bseb-9-sci-ch7', 'v-t Graph Reading', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Class 9',
    'वेग-समय (v-t) ग्राफ़ की ढाल और इसके नीचे का क्षेत्रफल क्या दर्शाते हैं?',
    'What do the slope and area under a velocity-time (v-t) graph represent?',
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
  "front_hi": "वेग-समय (v-t) ग्राफ़ की ढाल (Slope) और नीचे का क्षेत्रफल (Area) किन भौतिक राशियों को दर्शाते हैं?",
  "front_en": "Which physical quantities are represented by the slope and area under a v-t graph?",
  "back_hi": "ढाल (Slope) = त्वरण (a, m/s² में)  |  नीचे का क्षेत्रफल (Area) = तय विस्थापन / दूरी (s, m में)।",
  "back_en": "Slope = Acceleration (a, in m/s²)  |  Area under curve = Displacement / Distance (s, in m).",
  "mnemonic_hi": "v-t ग्राफ़ में ढाल = a, क्षेत्रफल = s!",
  "mnemonic_en": "On v-t graph: Slope = a, Area = s!",
  "formula_latex": "a = \\frac{\\Delta v}{\\Delta t},\\quad s = \\text{Area under } v\\text{-}t"
}$json$::jsonb,
    true
  ),
  (
    '10000000-0040-4000-8000-000000000001', 'bseb-9-sci', 'bseb-9-sci-ch7', 'SI Units & Instruments', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', NULL,
    'भौतिक राशियों व यंत्रों को उनके सही SI मात्रक या कार्य से मिलाएँ:',
    'Match each physical quantity or instrument in Column A with its SI unit or function in Column B:',
    NULL, NULL,
    'त्वरण में समय का वर्ग (s²) आता है और ओडोमीटर दूरी नापता है।',
    'Acceleration has seconds squared (s²) and odometer records distance.',
    'विस्थापन (m), वेग (m/s), त्वरण (m/s²), ओडोमीटर (तय की गई दूरी)।',
    'Displacement (m), Velocity (m/s), Acceleration (m/s²), Odometer (Distance travelled).',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "राशि/यंत्र को सही मात्रक/कार्य से मिलाएँ",
  "instruction_en": "Match each quantity/instrument to its SI unit or function",
  "pairs": [
    {
      "id": "m1",
      "left_hi": "विस्थापन (Displacement)",
      "left_en": "Displacement",
      "right_hi": "मीटर (m)",
      "right_en": "metre (m)"
    },
    {
      "id": "m2",
      "left_hi": "वेग (Velocity)",
      "left_en": "Velocity",
      "right_hi": "m/s",
      "right_en": "m/s"
    },
    {
      "id": "m3",
      "left_hi": "त्वरण (Acceleration)",
      "left_en": "Acceleration",
      "right_hi": "m/s²",
      "right_en": "m/s²"
    },
    {
      "id": "m4",
      "left_hi": "वाहन का ओडोमीटर मापता है",
      "left_en": "Vehicle Odometer measures",
      "right_hi": "तय की गई दूरी",
      "right_en": "Distance travelled"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000030-0007-4000-8000-000000000008', 'bseb-9-sci', 'bseb-9-sci-ch7', 'v-t Graph Regions', 'PRACTICE', 'DIAGRAM_LABEL', 'BOARD', 'BSEB Class 9',
    'वेग-समय (v-t) ग्राफ़ के चित्र में अंकित भाग (1), (2) और (3) को सही भौतिक राशि से पहचानें:',
    'Identify labeled parts (1), (2), and (3) on the velocity-time (v-t) graph:',
    NULL, NULL,
    'रेखा की ढाल त्वरण देती है; निचला आयत u×t और ऊपरी त्रिभुज ½at² देता है।',
    'Line slope gives acceleration; bottom rectangle gives ut and top triangle gives ½at².',
    '(1) ढाल AB = एकसमान त्वरण a; (2) त्रिभुज ABD का क्षेत्रफल = ½at²; (3) आयत OADC का क्षेत्रफल = ut।',
    '(1) Slope AB = uniform acceleration a; (2) Triangle ABD area = ½at²; (3) Rectangle OADC area = ut.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    $json${
  "kind": "DIAGRAM_LABEL",
  "instruction_hi": "ग्राफ़ में 1, 2 और 3 के सही नाम चुनें",
  "instruction_en": "Select the exact label for regions 1, 2, and 3 on the v-t graph",
  "diagram": {
    "type": "SVG_DIAGRAM",
    "title_hi": "वेग-समय ग्राफ़ के भाग पहचानें",
    "title_en": "Identify Parts of the v-t Graph",
    "caption_hi": "एकसमान त्वरित गति के v-t ग्राफ़ पर तीन प्रमुख भाग चिह्नित हैं।",
    "caption_en": "Three key features are marked on the uniformly accelerated v-t graph.",
    "viewBox": "0 0 560 240",
    "elements": [
      {
        "kind": "polygon",
        "points": "90,135 440,135 440,195 90,195",
        "fill": "#DBEAFE",
        "stroke": "#1E3A8A",
        "strokeWidth": 1.5
      },
      {
        "kind": "polygon",
        "points": "90,135 440,45 440,135",
        "fill": "#FEF3C7",
        "stroke": "#D97706",
        "strokeWidth": 1.5
      },
      {
        "kind": "arrow",
        "x1": 90,
        "y1": 195,
        "x2": 500,
        "y2": 195,
        "stroke": "#0F172A",
        "strokeWidth": 2.5
      },
      {
        "kind": "arrow",
        "x1": 90,
        "y1": 195,
        "x2": 90,
        "y2": 20,
        "stroke": "#0F172A",
        "strokeWidth": 2.5
      },
      {
        "kind": "line",
        "x1": 90,
        "y1": 135,
        "x2": 440,
        "y2": 45,
        "stroke": "#DC2626",
        "strokeWidth": 3.5
      },
      {
        "kind": "circle",
        "cx": 255,
        "cy": 92,
        "r": 7,
        "fill": "#DC2626"
      },
      {
        "kind": "circle",
        "cx": 360,
        "cy": 108,
        "r": 7,
        "fill": "#D97706"
      },
      {
        "kind": "circle",
        "cx": 265,
        "cy": 165,
        "r": 7,
        "fill": "#1E3A8A"
      },
      {
        "kind": "label",
        "x": 255,
        "y": 74,
        "text_hi": "(1)",
        "text_en": "(1)",
        "fill": "#DC2626",
        "fontSize": 15,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "label",
        "x": 360,
        "y": 92,
        "text_hi": "(2)",
        "text_en": "(2)",
        "fill": "#B45309",
        "fontSize": 15,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "label",
        "x": 265,
        "y": 150,
        "text_hi": "(3)",
        "text_en": "(3)",
        "fill": "#1E3A8A",
        "fontSize": 15,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "label",
        "x": 465,
        "y": 218,
        "text_hi": "समय (t)",
        "text_en": "Time (t)",
        "fill": "#0F172A",
        "fontSize": 12,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "label",
        "x": 52,
        "y": 40,
        "text_hi": "वेग (v)",
        "text_en": "Vel (v)",
        "fill": "#0F172A",
        "fontSize": 12,
        "anchor": "middle",
        "bold": true
      }
    ]
  },
  "hotspots": [
    {
      "id": "h1",
      "x": 255,
      "y": 92,
      "label_code": "1",
      "answer_hi": "रेखा की ढाल = त्वरण (a)",
      "answer_en": "Slope of line = Acceleration (a)",
      "options_hi": [
        "रेखा की ढाल = त्वरण (a)",
        "त्रिभुज क्षेत्रफल = ½at²",
        "आयत क्षेत्रफल = ut"
      ],
      "options_en": [
        "Slope of line = Acceleration (a)",
        "Triangle area = ½at²",
        "Rectangle area = ut"
      ]
    },
    {
      "id": "h2",
      "x": 360,
      "y": 108,
      "label_code": "2",
      "answer_hi": "त्रिभुज क्षेत्रफल = ½at²",
      "answer_en": "Triangle area = ½at²",
      "options_hi": [
        "रेखा की ढाल = त्वरण (a)",
        "त्रिभुज क्षेत्रफल = ½at²",
        "आयत क्षेत्रफल = ut"
      ],
      "options_en": [
        "Slope of line = Acceleration (a)",
        "Triangle area = ½at²",
        "Rectangle area = ut"
      ]
    },
    {
      "id": "h3",
      "x": 265,
      "y": 165,
      "label_code": "3",
      "answer_hi": "आयत क्षेत्रफल = ut",
      "answer_en": "Rectangle area = ut",
      "options_hi": [
        "रेखा की ढाल = त्वरण (a)",
        "त्रिभुज क्षेत्रफल = ½at²",
        "आयत क्षेत्रफल = ut"
      ],
      "options_en": [
        "Slope of line = Acceleration (a)",
        "Triangle area = ½at²",
        "Rectangle area = ut"
      ]
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000030-0007-4000-8000-000000000009', 'bseb-9-sci', 'bseb-9-sci-ch7', 'Uniform Circular Motion Rule', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB Class 9',
    'एकसमान वृत्तीय गति के बारे में सटीक वैज्ञानिक कथन तैयार करें:',
    'Assemble the exact scientific statement about uniform circular motion:',
    NULL, NULL,
    'वृत्ताकार पथ पर चाल समान रहती है, पर दिशा बदलने से गति कैसी होती है?',
    'Speed stays constant on a circle, so what kind of motion is it because direction changes?',
    'एकसमान वृत्तीय गति में चाल नियत रहने के बावजूद दिशा लगातार बदलने के कारण वेग बदलता है, अतः यह त्वरित गति है।',
    'In uniform circular motion, direction changes continuously despite constant speed, making it accelerated motion.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "शब्दों को सही क्रम में जोड़कर वैज्ञानिक नियम बनाएँ:",
  "prompt_en": "Arrange the tokens in order to build the scientific rule:",
  "grammar_formula": "Constant speed + Changing direction = Accelerated motion",
  "tokens": [
    "एकसमान",
    "वृत्तीय",
    "गति",
    "में",
    "दिशा",
    "बदलने",
    "के",
    "कारण",
    "यह",
    "त्वरित",
    "गति",
    "होती",
    "है"
  ],
  "distractors": [
    "विराम",
    "अदिश",
    "शून्य"
  ],
  "correct_sentence": "एकसमान वृत्तीय गति में दिशा बदलने के कारण यह त्वरित गति होती है",
  "pronunciation_hi": "एकसमान वृत्तीय गति में दिशा बदलने के कारण यह त्वरित गति होती है"
}$json$::jsonb,
    true
  ),
  (
    '10000030-0007-4000-8000-000000000010', 'bseb-9-sci', 'bseb-9-sci-ch7', 'Motion Numerical Strategy', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB Class 9',
    'प्रयोगशाला परिदृश्य: बिहार राज्य परिवहन की बस $72\text{ km/h}$ से चल रही है और ब्रेक लगाने पर $5\text{ s}$ में रुक जाती है। मंदन निकालने का पहला सही कदम क्या होगा?',
    'Lab Scenario: A BSRTC bus travels at $72\text{ km/h}$ and stops in $5\text{ s}$ after braking. What is the correct first calculation step?',
    NULL, NULL,
    'मात्रकों को SI प्रणाली में लाएँ और अंतिम वेग $v = 0$ पहचानें।',
    'Convert units into SI and identify final velocity $v = 0$.',
    'पहले $u = 72 \times \frac{5}{18} = 20\text{ m/s}$ बदलें, फिर $v = 0$ व $t = 5\text{ s}$ रखकर $a = \frac{0 - 20}{5} = -4\text{ m/s}^2$ निकालें।',
    'First convert $u = 72 \times \frac{5}{18} = 20\text{ m/s}$, then substitute $v = 0, t = 5\text{ s}$ to get $a = -4\text{ m/s}^2$.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "RIBBON_DETECTIVE",
  "scene_title_hi": "बस ब्रेक मंदन गणना प्रयोगशाला",
  "scene_title_en": "Bus Braking Retardation Lab",
  "prompt_hi": "सही SI गणना विधि चुनें:",
  "prompt_en": "Select the exact SI calculation approach:",
  "choices": [
    {
      "id": "c1",
      "icon": "Search",
      "label_hi": "u = 72 × 5/18 = 20 m/s, v = 0 रखकर a = (0 - 20)/5 = -4 m/s² निकालें",
      "label_en": "Convert u = 72 × 5/18 = 20 m/s, set v = 0 -> a = (0 - 20)/5 = -4 m/s²"
    },
    {
      "id": "c2",
      "icon": "FileText",
      "label_hi": "सीधे a = 72 / 5 = +14.4 m/s² निकालें",
      "label_en": "Compute a = 72 / 5 = +14.4 m/s² directly"
    },
    {
      "id": "c3",
      "icon": "Sparkles",
      "label_hi": "u = 0 और v = 72 × 18/5 रखकर धनात्मक त्वरण निकालें",
      "label_en": "Set u = 0 and v = 72 × 18/5 for positive acceleration"
    },
    {
      "id": "c4",
      "icon": "List",
      "label_hi": "समय t = 5 s को घंटे में बदलकर बिना चिह्न उत्तर लिखें",
      "label_en": "Convert 5 s to hours and omit the negative sign"
    }
  ],
  "correct_choice_id": "c1"
}$json$::jsonb,
    true
  ),
  (
    '10000000-0040-4000-8000-000000000002', 'bseb-9-sci', 'bseb-9-sci-ch7', 'Circular Track Displacement', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'यदि कोई धावक $R$ त्रिज्या वाले वृत्ताकार पथ का $1$ पूरा चक्कर लगाता है, तो उसका विस्थापन कितना होगा?',
    'If an athlete completes $1$ full round of a circular track of radius $R$, what is the displacement?',
    $json$[{"key":"A","text_hi":"$2\\pi R$","text_en":"$2\\pi R$"},{"key":"B","text_hi":"$\\pi R$","text_en":"$\\pi R$"},{"key":"C","text_hi":"$2R$","text_en":"$2R$"},{"key":"D","text_hi":"शून्य (0)","text_en":"Zero (0)"}]$json$::jsonb, 'D',
    'पूरे चक्कर के बाद प्रारंभिक और अंतिम बिंदु एक ही हो जाते हैं!',
    'After one full lap, the starting and ending points coincide!',
    'प्रारंभिक और अंतिम स्थिति समान होने के कारण विस्थापन $= 0$, जबकि तय दूरी $= 2\pi R$ होगी।',
    'Since start and end points are identical, displacement $= 0$ (while distance $= 2\pi R$).',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000030-0007-4000-8000-000000000011', 'bseb-9-sci', 'bseb-9-sci-ch7', 'SI Unit of Acceleration', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    'त्वरण (Acceleration) का SI मात्रक क्या होता है?',
    'What is the SI unit of acceleration?',
    $json$[{"key":"A","text_hi":"$\\text{m/s}^2$","text_en":"$\\text{m/s}^2$"},{"key":"B","text_hi":"$\\text{m/s}$","text_en":"$\\text{m/s}$"},{"key":"C","text_hi":"$\\text{m} \\cdot \\text{s}$","text_en":"$\\text{m} \\cdot \\text{s}$"},{"key":"D","text_hi":"$\\text{km/h}$","text_en":"$\\text{km/h}$"}]$json$::jsonb, 'A',
    'वेग ($\text{m/s}$) को पुनः समय ($\text{s}$) से भाग देने पर कौन-सा मात्रक बनता है?',
    'What unit results when velocity ($\text{m/s}$) is divided again by time ($\text{s}$)?',
    '$a = \frac{v - u}{t} = \frac{\text{m/s}}{\text{s}} = \text{m/s}^2$ (या $\text{m s}^{-2}$)।',
    '$a = \frac{v - u}{t} = \frac{\text{m/s}}{\text{s}} = \text{m/s}^2$ (or $\text{m s}^{-2}$).',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000030-0007-4000-8000-000000000012', 'bseb-9-sci', 'bseb-9-sci-ch7', 'Odometer Function', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2022',
    'स्वचालित वाहनों में लगा ओडोमीटर (Odometer) क्या मापता है?',
    'What does the odometer fitted in an automobile measure?',
    $json$[{"key":"A","text_hi":"त्वरण","text_en":"Acceleration"},{"key":"B","text_hi":"तय की गई दूरी","text_en":"Distance travelled"},{"key":"C","text_hi":"औसत वेग","text_en":"Average velocity"},{"key":"D","text_hi":"इंजन का तापमान","text_en":"Engine temperature"}]$json$::jsonb, 'B',
    'यह मीटर कुल किलोमीटर दर्ज करता है।',
    'This meter logs the total kilometres covered.',
    'ओडोमीटर वाहन द्वारा तय की गई कुल दूरी मापता है, जबकि स्पीडोमीटर तात्क्षणिक चाल दर्शाता है।',
    'An odometer measures total distance travelled, whereas a speedometer indicates instantaneous speed.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000030-0007-4000-8000-000000000013', 'bseb-9-sci', 'bseb-9-sci-ch7', 'v-t Graph Area', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    'वेग-समय ($v$-$t$) ग्राफ़ के नीचे घिरा हुआ क्षेत्रफल किस भौतिक राशि को दर्शाता है?',
    'The area enclosed under a velocity-time ($v$-$t$) graph represents which physical quantity?',
    $json$[{"key":"A","text_hi":"त्वरण","text_en":"Acceleration"},{"key":"B","text_hi":"बल","text_en":"Force"},{"key":"C","text_hi":"विस्थापन (या दूरी)","text_en":"Displacement (or distance)"},{"key":"D","text_hi":"संवेग","text_en":"Momentum"}]$json$::jsonb, 'C',
    'वेग ($\text{m/s}$) × समय ($\text{s}$) का मात्रक क्या होता है?',
    'What is the unit of velocity ($\text{m/s}$) × time ($\text{s}$)?',
    '$v$-$t$ ग्राफ़ के नीचे का क्षेत्रफल वेग × समय ($v \times t$) होता है, जो तय किए गए विस्थापन ($s$) के बराबर है।',
    'Area under a $v$-$t$ graph equals velocity multiplied by time, which is displacement ($s$).',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000030-0007-4000-8000-000000000014', 'bseb-9-sci', 'bseb-9-sci-ch7', 'Distance vs Displacement Ratio', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    'किसी गतिशील वस्तु के लिए विस्थापन के परिमाण और दूरी का अनुपात ($|\text{Displacement}| / \text{Distance}$) सदैव होता है:',
    'For a moving object, the numerical ratio of displacement to distance ($|\text{Displacement}| / \text{Distance}$) is always:',
    $json$[{"key":"A","text_hi":"$1$ के बराबर या $1$ से कम","text_en":"Equal to or less than $1$"},{"key":"B","text_hi":"सदैव $1$ से अधिक","text_en":"Always greater than $1$"},{"key":"C","text_hi":"सदैव $1$ के बराबर","text_en":"Always equal to $1$"},{"key":"D","text_hi":"सदैव शून्य","text_en":"Always zero"}]$json$::jsonb, 'A',
    'विस्थापन कभी भी कुल दूरी से बड़ा नहीं हो सकता।',
    'Displacement can never exceed total distance.',
    'चूँकि $|\text{Displacement}| \le \text{Distance}$, इसलिए इनका अनुपात सदैव $\le 1$ होता है।',
    'Since $|\text{Displacement}| \le \text{Distance}$, their ratio is always equal to or less than $1$.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000030-0007-4000-8000-000000000015', 'bseb-9-sci', 'bseb-9-sci-ch7', 'Equal Distance Average Speed', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2025',
    'अब्दुल गाड़ी से स्कूल जाते समय $20\text{ km/h}$ की औसत चाल और उसी रास्ते से लौटते समय $30\text{ km/h}$ की औसत चाल रखता है। पूरी यात्रा की औसत चाल क्या होगी?',
    'Abdul drives to school at an average speed of $20\text{ km/h}$ and returns along the same route at $30\text{ km/h}$. What is his average speed for the entire trip?',
    $json$[{"key":"A","text_hi":"$25\\text{ km/h}$","text_en":"$25\\text{ km/h}$"},{"key":"B","text_hi":"$24\\text{ km/h}$","text_en":"$24\\text{ km/h}$"},{"key":"C","text_hi":"$26\\text{ km/h}$","text_en":"$26\\text{ km/h}$"},{"key":"D","text_hi":"$22\\text{ km/h}$","text_en":"$22\\text{ km/h}$"}]$json$::jsonb, 'B',
    'समान दूरी के लिए सूत्र $\frac{2v_1v_2}{v_1 + v_2}$ उपयोग करें।',
    'Use $\frac{2v_1v_2}{v_1 + v_2}$ for equal going and return distances.',
    '$v_{\text{avg}} = \frac{2 \times 20 \times 30}{20 + 30} = \frac{1200}{50} = 24\text{ km/h}$।',
    '$v_{\text{avg}} = \frac{2 \times 20 \times 30}{20 + 30} = \frac{1200}{50} = 24\text{ km/h}$.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000030-0007-4000-8000-000000000016', 'bseb-9-sci', 'bseb-9-sci-ch7', 'Second Equation Numerical', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2023',
    'एक मोटरबोट झील में विरामावस्था से सरल रेखा में $3.0\text{ m/s}^2$ के नियत त्वरण से $8.0\text{ s}$ तक चलती है। बोट ने कितनी दूरी तय की?',
    'A motorboat starting from rest on a lake accelerates in a straight line at $3.0\text{ m/s}^2$ for $8.0\text{ s}$. How far does it travel?',
    $json$[{"key":"A","text_hi":"$24\\text{ m}$","text_en":"$24\\text{ m}$"},{"key":"B","text_hi":"$48\\text{ m}$","text_en":"$48\\text{ m}$"},{"key":"C","text_hi":"$96\\text{ m}$","text_en":"$96\\text{ m}$"},{"key":"D","text_hi":"$192\\text{ m}$","text_en":"$192\\text{ m}$"}]$json$::jsonb, 'C',
    '$u = 0$ रखकर $s = ut + \frac{1}{2}at^2$ लगाएँ।',
    'Substitute $u = 0$ into $s = ut + \frac{1}{2}at^2$.',
    '$s = 0 + \frac{1}{2} \times 3 \times 8^2 = \frac{1}{2} \times 3 \times 64 = 96\text{ m}$।',
    '$s = 0 + \frac{1}{2} \times 3 \times 8^2 = \frac{1}{2} \times 3 \times 64 = 96\text{ m}$.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000030-0007-4000-8000-000000000017', 'bseb-9-sci', 'bseb-9-sci-ch7', 'Uniform Circular Motion Concept', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2024',
    'एकसमान वृत्तीय गति में निम्नलिखित में से कौन-सा कथन सत्य है?',
    'Which statement is true about uniform circular motion?',
    $json$[{"key":"A","text_hi":"चाल और वेग दोनों नियत रहते हैं","text_en":"Both speed and velocity remain constant"},{"key":"B","text_hi":"त्वरण सदैव शून्य होता है","text_en":"Acceleration is always zero"},{"key":"C","text_hi":"चाल बदलती है पर दिशा नियत रहती है","text_en":"Speed changes while direction stays fixed"},{"key":"D","text_hi":"चाल नियत रहती है पर दिशा बदलने से वेग बदलता है","text_en":"Speed is constant but velocity changes due to changing direction"}]$json$::jsonb, 'D',
    'वृत्ताकार पथ के हर बिंदु पर स्पर्शरेखीय दिशा बदलती है।',
    'The tangential direction changes at every point on a circle.',
    'एकसमान वृत्तीय गति में चाल का परिमाण नियत रहता है, परंतु दिशा लगातार बदलने के कारण वेग परिवर्तित होता है और गति त्वरित होती है।',
    'Speed magnitude stays constant, but continuous direction change alters velocity, making it accelerated motion.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000000-0040-4000-8000-000000000003', 'bseb-9-sci', 'bseb-9-sci-ch7', 'Unit Conversion & Acceleration', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Class 9',
    'एक कार विरामावस्था से चलकर $10\text{ s}$ में $72\text{ km/h}$ का वेग प्राप्त करती है। कार का एकसमान त्वरण क्या है?',
    'Starting from rest, a car attains a velocity of $72\text{ km/h}$ in $10\text{ s}$. What is its uniform acceleration?',
    $json$[{"key":"A","text_hi":"$7.2\\text{ m/s}^2$","text_en":"$7.2\\text{ m/s}^2$"},{"key":"B","text_hi":"$2\\text{ m/s}^2$","text_en":"$2\\text{ m/s}^2$"},{"key":"C","text_hi":"$20\\text{ m/s}^2$","text_en":"$20\\text{ m/s}^2$"},{"key":"D","text_hi":"$0.5\\text{ m/s}^2$","text_en":"$0.5\\text{ m/s}^2$"}]$json$::jsonb, 'B',
    'पहले $72\text{ km/h}$ को $\frac{5}{18}$ से गुणा कर $\text{m/s}$ में बदलें।',
    'First convert $72\text{ km/h}$ to $\text{m/s}$ by multiplying by $\frac{5}{18}$.',
    '$u = 0$, $v = 72 \times \frac{5}{18} = 20\text{ m/s}$, $t = 10\text{ s}$। अतः $a = \frac{20 - 0}{10} = 2\text{ m/s}^2$।',
    '$u = 0$, $v = 72 \times \frac{5}{18} = 20\text{ m/s}$, $t = 10\text{ s}$. So $a = \frac{20 - 0}{10} = 2\text{ m/s}^2$.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000030-0007-4000-8000-000000000018', 'bseb-9-sci', 'bseb-9-sci-ch7', 'Third Equation Free Fall', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Class 9',
    'एक गेंद को $20\text{ m}$ की ऊँचाई से धीरे से गिराया जाता है। यदि उसका वेग $10\text{ m/s}^2$ की दर से बढ़े, तो वह किस वेग से धरती से टकराएगी?',
    'A ball is gently dropped from a height of $20\text{ m}$. If its velocity increases at $10\text{ m/s}^2$, with what velocity will it strike the ground?',
    $json$[{"key":"A","text_hi":"$20\\text{ m/s}$","text_en":"$20\\text{ m/s}$"},{"key":"B","text_hi":"$10\\text{ m/s}$","text_en":"$10\\text{ m/s}$"},{"key":"C","text_hi":"$40\\text{ m/s}$","text_en":"$40\\text{ m/s}$"},{"key":"D","text_hi":"$200\\text{ m/s}$","text_en":"$200\\text{ m/s}$"}]$json$::jsonb, 'A',
    'समय नहीं दिया है, अतः $v^2 = u^2 + 2as$ उपयोग करें।',
    'Time is not given, so apply $v^2 = u^2 + 2as$.',
    '$u = 0$, $a = 10\text{ m/s}^2$, $s = 20\text{ m} \implies v^2 = 0 + 2(10)(20) = 400 \implies v = 20\text{ m/s}$।',
    '$u = 0$, $a = 10\text{ m/s}^2$, $s = 20\text{ m} \implies v^2 = 400 \implies v = 20\text{ m/s}$.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000030-0007-4000-8000-000000000019', 'bseb-9-sci', 'bseb-9-sci-ch7', 'Graph Interpretation', 'EXAM_ONLY', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'यदि किसी वस्तु का दूरी-समय ($s$-$t$) ग्राफ़ समय-अक्ष के समांतर एक सीधी रेखा है, तो वस्तु की अवस्था क्या है?',
    'If the distance-time ($s$-$t$) graph of an object is a straight line parallel to the time axis, what is its state?',
    $json$[{"key":"A","text_hi":"एकसमान त्वरित गति में","text_en":"In uniformly accelerated motion"},{"key":"B","text_hi":"एकसमान चाल से गतिशील","text_en":"Moving with uniform speed"},{"key":"C","text_hi":"विरामावस्था में (Rest)","text_en":"At rest"},{"key":"D","text_hi":"वृत्तीय गति में","text_en":"In circular motion"}]$json$::jsonb, 'C',
    'समय बढ़ रहा है पर दूरी का मान बिल्कुल नहीं बदल रहा।',
    'Time increases while distance stays completely unchanged.',
    'समय के साथ स्थिति में कोई परिवर्तन नहीं हो रहा, अतः वस्तु विरामावस्था ($v = 0$) में है।',
    'Position does not change as time passes, meaning the object is at rest ($v = 0$).',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000030-0007-4000-8000-000000000020', 'bseb-9-sci', 'bseb-9-sci-ch7', 'Half-Circle Displacement', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB Class 9',
    '$r$ त्रिज्या वाले वृत्ताकार पथ का आधा चक्कर पूरा करने के बाद किसी कण का विस्थापन कितना होगा?',
    'After completing half a revolution along a circular path of radius $r$, what is the displacement of the particle?',
    $json$[{"key":"A","text_hi":"शून्य","text_en":"Zero"},{"key":"B","text_hi":"$\\pi r$","text_en":"$\\pi r$"},{"key":"C","text_hi":"$2\\pi r$","text_en":"$2\\pi r$"},{"key":"D","text_hi":"$2r$","text_en":"$2r$"}]$json$::jsonb, 'D',
    'आधे चक्कर के बाद कण व्यास के ठीक विपरीत छोर पर होता है।',
    'After half a circle, the particle reaches the diametrically opposite end.',
    'आधे चक्कर में दूरी $= \pi r$ होती है, जबकि प्रारंभ व अंत के बीच की सीधी दूरी (विस्थापन) $=$ व्यास $= 2r$ होती है।',
    'Half-circle distance is $\pi r$, while the straight-line displacement across the diameter is $2r$.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000000-0040-4000-8000-000000000006', 'bseb-9-sci', 'bseb-9-sci-ch7', 'Distance vs Displacement 2M', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB Class 9',
    'दूरी (Distance) और विस्थापन (Displacement) में दो प्रमुख अंतर लिखें।',
    'Write two key differences between Distance and Displacement.',
    NULL, NULL,
    'अदिश बनाम सदिश तथा शून्य होने की संभावना लिखें।',
    'Contrast scalar vs vector and whether each can be zero.',
    NULL,
    NULL,
    '1. **परिभाषा व राशि:** दूरी वस्तु द्वारा तय किए गए कुल पथ की लंबाई है (अदिश राशि), जबकि विस्थापन प्रारंभिक व अंतिम बिंदु के बीच की न्यूनतम सीधी दूरी है (सदिश राशि)।
2. **मान एवं चिह्न:** गतिशील वस्तु की दूरी कभी शून्य या ऋणात्मक नहीं होती, जबकि विस्थापन धनात्मक, ऋणात्मक या शून्य हो सकता है।',
    '1. **Nature:** Distance is total path length covered (scalar), whereas displacement is the shortest straight-line distance from start to end (vector).
2. **Sign & Zero:** Distance for a moving body is always positive, whereas displacement can be positive, negative, or zero.',
    $json$[{"cue_hi":"दूरी = अदिश, हमेशा धनात्मक","cue_en":"Distance = scalar, always positive"},{"cue_hi":"विस्थापन = सदिश, 0 या ऋण संभव","cue_en":"Displacement = vector, can be 0 or negative"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"अदिश/सदिश व परिभाषा का स्पष्ट अंतर","criterion_en":"Distinguishes scalar path length vs vector shortest path"},{"step_no":2,"marks":1,"criterion_hi":"शून्य व धनात्मक/ऋणात्मक चिह्न का अंतर","criterion_en":"Notes distance > 0 while displacement can be 0 or negative"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000000-0040-4000-8000-000000000004', 'bseb-9-sci', 'bseb-9-sci-ch7', 'Graphical Derivation 5M', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB Class 9',
    'वेग-समय ($v$-$t$) ग्राफ़ की सहायता से गति का दूसरा समीकरण $s = ut + \frac{1}{2}at^2$ सिद्ध करें।',
    'Derive the second equation of motion $s = ut + \frac{1}{2}at^2$ using a velocity-time ($v$-$t$) graph.',
    NULL, NULL,
    'वेग-समय ग्राफ़ के नीचे के क्षेत्रफल को आयत OADC और समकोण त्रिभुज ABD के योग के रूप में लिखें।',
    'Split the area under the v-t line into rectangle OADC plus right triangle ABD.',
    NULL,
    NULL,
    'मान लीजिए कोई वस्तु एकसमान त्वरण $a$ से प्रारंभिक वेग $OA = u$ से चलकर समय $OC = t$ में अंतिम वेग $BC = v$ प्राप्त करती है।

वेग-समय ($v$-$t$) ग्राफ़ रेखा $AB$ के नीचे घिरा कुल क्षेत्रफल तय विस्थापन $s$ के बराबर होता है:
$$s = \text{Area}(OADC) + \text{Area}(\triangle ABD)$$
- आयत $OADC$ का क्षेत्रफल $= OA \times OC = u \times t = ut$
- समकोण त्रिभुज $ABD$ का क्षेत्रफल $= \frac{1}{2} \times AD \times BD = \frac{1}{2} \times t \times (v - u)$

चूँकि गति के प्रथम समीकरण से $v - u = at$, इस मान को रखने पर:
$$s = ut + \frac{1}{2} \times t \times (at) = ut + \frac{1}{2}at^2$$
अतः गति का द्वितीय समीकरण सिद्ध हुआ।',
    'Suppose an object moves with uniform acceleration $a$ from initial velocity $OA = u$ to final velocity $BC = v$ in time $OC = t$.

Total displacement $s$ equals the total area enclosed under the $v$-$t$ graph line $AB$:
$$s = \text{Area}(OADC) + \text{Area}(\triangle ABD)$$
- Area of rectangle $OADC = OA \times OC = u \times t = ut$
- Area of right triangle $ABD = \frac{1}{2} \times AD \times BD = \frac{1}{2} \times t \times (v - u)$

Substituting $v - u = at$ from the first equation of motion:
$$s = ut + \frac{1}{2} \times t \times (at) = ut + \frac{1}{2}at^2$$
Hence proved.',
    $json$[{"cue_hi":"विस्थापन = आयत OADC + त्रिभुज ABD का क्षेत्रफल","cue_en":"Displacement = Rectangle OADC + Triangle ABD area"},{"cue_hi":"आयत = u × t, त्रिभुज = ½ × t × (v - u)","cue_en":"Rectangle = ut, Triangle = ½t(v - u)"},{"cue_hi":"अंत में v - u = at रखें","cue_en":"Substitute v - u = at at the final step"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1.5,"criterion_hi":"स्वच्छ नामांकित वेग-समय (v-t) ग्राफ़ बनाना","criterion_en":"Draws neat labeled v-t graph"},{"step_no":2,"marks":1,"criterion_hi":"विस्थापन = ग्राफ़ के नीचे का क्षेत्रफल लिखना","criterion_en":"States displacement = area under v-t curve"},{"step_no":3,"marks":1.5,"criterion_hi":"आयत (ut) व त्रिभुज (½t(v-u)) का क्षेत्रफल लिखना","criterion_en":"Writes rectangle and triangle areas accurately"},{"step_no":4,"marks":1,"criterion_hi":"v - u = at रखकर s = ut + ½at² सिद्ध करना","criterion_en":"Substitutes v - u = at to prove s = ut + ½at²"}]$json$::jsonb,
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
-- CHAPTER 8: BSEB-9-SCI-CH8 — Force and Laws of Motion
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-9-sci-ch8',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: बल तथा गति के नियम (कक्षा 9)",
  "title_en": "30-Second Mindmap: Force and Laws of Motion (Class 9)",
  "read_time_seconds": 30,
  "central_node": {
    "id": "sci9-8-root",
    "label_hi": "बल व गति के नियम",
    "label_en": "Force & Laws of Motion",
    "subtitle_hi": "न्यूटन के 3 नियम · जड़त्व · संवेग संरक्षण · BSEB 8 अंक",
    "subtitle_en": "Newton 3 Laws · Inertia · Momentum Conservation · BSEB 8 Marks"
  },
  "branches": [
    {
      "id": "sci9-8-b1",
      "label_hi": "1. बल व न्यूटन प्रथम नियम",
      "label_en": "1. Force & Newton 1st Law",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "sci9-8-b1a",
          "label_hi": "संतुलित बल (नेट बल = 0) बनाम असंतुलित बल (गति बदले)",
          "label_en": "Balanced (net F = 0) vs Unbalanced Force (changes motion)"
        },
        {
          "id": "sci9-8-b1b",
          "label_hi": "जड़त्व (Inertia): द्रव्यमान जड़त्व की माप है",
          "label_en": "Inertia: Mass is the quantitative measure of inertia"
        }
      ]
    },
    {
      "id": "sci9-8-b2",
      "label_hi": "2. संवेग व द्वितीय नियम",
      "label_en": "2. Momentum & 2nd Law",
      "color": "#059669",
      "formula_latex": "p = mv,\\quad F = ma = \\frac{m(v - u)}{t}",
      "children": [
        {
          "id": "sci9-8-b2a",
          "label_hi": "संवेग SI मात्रक: kg·m/s; बल SI मात्रक: न्यूटन (N)",
          "label_en": "Momentum SI unit: kg·m/s; Force SI unit: Newton (N)"
        },
        {
          "id": "sci9-8-b2b",
          "label_hi": "कैच लेते समय हाथ पीछे खींचने से समय t बढ़ता है, बल F घटता है",
          "label_en": "Pulling hands back while catching increases t, reducing force F"
        }
      ]
    },
    {
      "id": "sci9-8-b3",
      "label_hi": "3. न्यूटन का तृतीय नियम",
      "label_en": "3. Newton 3rd Law",
      "color": "#D97706",
      "formula_latex": "F_{AB} = -F_{BA}",
      "children": [
        {
          "id": "sci9-8-b3a",
          "label_hi": "प्रत्येक क्रिया के बराबर और विपरीत प्रतिक्रिया होती है",
          "label_en": "Every action has an equal and opposite reaction"
        },
        {
          "id": "sci9-8-b3b",
          "label_hi": "क्रिया-प्रतिक्रिया हमेशा दो अलग वस्तुओं पर लगती हैं",
          "label_en": "Action and reaction always act on two different bodies"
        }
      ]
    },
    {
      "id": "sci9-8-b4",
      "label_hi": "4. संवेग संरक्षण का नियम",
      "label_en": "4. Conservation of Momentum",
      "color": "#7C3AED",
      "formula_latex": "m_1 u_1 + m_2 u_2 = m_1 v_1 + m_2 v_2",
      "children": [
        {
          "id": "sci9-8-b4a",
          "label_hi": "बाह्य बल शून्य होने पर टक्कर से पहले व बाद कुल संवेग समान",
          "label_en": "With zero external force, total momentum before = after collision"
        },
        {
          "id": "sci9-8-b4b",
          "label_hi": "बंदूक का प्रतिक्षेप (Recoil) और रॉकेट का प्रक्षेपण",
          "label_en": "Gun recoil velocity and rocket propulsion"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "sci9-8-sec1",
    "order": 1,
    "heading_hi": "1. संतुलित-असंतुलित बल, न्यूटन का प्रथम नियम और जड़त्व",
    "heading_en": "1. Balanced & Unbalanced Forces, Newton 1st Law & Inertia",
    "analogy_hi": "पटना से गया जाती बस में जब आप खड़े होते हैं और ड्राइवर अचानक ब्रेक लगाता है, तो आपका शरीर **आगे की ओर झुक जाता है**! क्यों? क्योंकि आपके पैर बस के फर्श के साथ तुरंत रुक जाते हैं, लेकिन आपका ऊपरी शरीर **गति के जड़त्व** के कारण आगे बढ़ते रहना चाहता है। ठीक वैसे ही, बस अचानक चलने पर आप पीछे की ओर झटका खाते हैं (**विराम का जड़त्व**)।",
    "analogy_en": "Standing inside a Patna-Gaya bus when the driver suddenly slams the brakes, your body **lurches forward**! Your feet stop with the bus floor, while your upper body tries to keep moving due to **inertia of motion**. Likewise, when the stationary bus starts suddenly, you jerk backward due to **inertia of rest**.",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "संतुलित बल (विराम) बनाम असंतुलित बल (त्वरित गति)",
      "title_en": "Balanced Forces (Rest) vs Unbalanced Force (Acceleration)",
      "caption_hi": "ऊपर: दाएँ और बाएँ बराबर 10 N बल लगने से कुल बल = 0 (बॉक्स नहीं हिलता)। नीचे: दाईं ओर 25 N > 10 N घर्षण होने से शुद्ध बल 15 N दाएँ कार्य करता है।",
      "caption_en": "Top: Equal 10 N pulls cancel (Net F = 0, box stays at rest). Bottom: 25 N pull > 10 N friction leaves 15 N net force to the right.",
      "viewBox": "0 0 600 260",
      "elements": [
        {
          "kind": "rect",
          "x": 245,
          "y": 38,
          "width": 110,
          "height": 56,
          "rx": 6,
          "fill": "#DBEAFE",
          "stroke": "#1E3A8A",
          "strokeWidth": 2.5
        },
        {
          "kind": "arrow",
          "x1": 245,
          "y1": 66,
          "x2": 145,
          "y2": 66,
          "stroke": "#1E3A8A",
          "strokeWidth": 3
        },
        {
          "kind": "arrow",
          "x1": 355,
          "y1": 66,
          "x2": 455,
          "y2": 66,
          "stroke": "#1E3A8A",
          "strokeWidth": 3
        },
        {
          "kind": "label",
          "x": 300,
          "y": 71,
          "text_hi": "बॉक्स (विराम)",
          "text_en": "Box (Rest)",
          "fill": "#1E3A8A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 195,
          "y": 54,
          "text_hi": "10 N",
          "text_en": "10 N",
          "fill": "#1E3A8A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 405,
          "y": 54,
          "text_hi": "10 N",
          "text_en": "10 N",
          "fill": "#1E3A8A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 300,
          "y": 114,
          "text_hi": "संतुलित बल: नेट F = 0 -> गति में कोई परिवर्तन नहीं",
          "text_en": "Balanced: Net F = 0 -> No change in motion",
          "fill": "#475569",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "line",
          "x1": 40,
          "y1": 132,
          "x2": 560,
          "y2": 132,
          "stroke": "#CBD5E1",
          "strokeWidth": 1.5,
          "dashed": true
        },
        {
          "kind": "rect",
          "x": 245,
          "y": 155,
          "width": 110,
          "height": 56,
          "rx": 6,
          "fill": "#DCFCE7",
          "stroke": "#059669",
          "strokeWidth": 2.5
        },
        {
          "kind": "arrow",
          "x1": 245,
          "y1": 183,
          "x2": 165,
          "y2": 183,
          "stroke": "#D97706",
          "strokeWidth": 3
        },
        {
          "kind": "arrow",
          "x1": 355,
          "y1": 183,
          "x2": 515,
          "y2": 183,
          "stroke": "#059669",
          "strokeWidth": 4
        },
        {
          "kind": "label",
          "x": 300,
          "y": 188,
          "text_hi": "बॉक्स (गतिशील)",
          "text_en": "Box (Moves)",
          "fill": "#059669",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 205,
          "y": 171,
          "text_hi": "घर्षण 10 N",
          "text_en": "Friction 10 N",
          "fill": "#B45309",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 438,
          "y": 171,
          "text_hi": "आरोपित बल 25 N",
          "text_en": "Applied Force 25 N",
          "fill": "#059669",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 300,
          "y": 236,
          "text_hi": "असंतुलित बल: नेट F = 15 N (दाएँ) -> त्वरण उत्पन्न",
          "text_en": "Unbalanced: Net F = 15 N (Right) -> Accelerates",
          "fill": "#DC2626",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        }
      ]
    },
    "concept_md_hi": "### संतुलित बनाम असंतुलित बल\n- **संतुलित बल (Balanced Forces):** जब किसी वस्तु पर लगने वाले सभी बलों का परिणामी (नेट) बल **शून्य** हो। यह वस्तु की गति अवस्था नहीं बदलता, केवल आकृति बदल सकता है (जैसे रबर की गेंद दोनों हाथों से दबाना)।\n- **असंतुलित बल (Unbalanced Force):** जब नेट बल शून्य न हो। किसी वस्तु को गति में लाने, रोकने या दिशा बदलने के लिए सदैव **असंतुलित बाह्य बल** चाहिए।\n\n### न्यूटन का गति का प्रथम नियम (जड़त्व का नियम)\nप्रत्येक वस्तु अपनी **विरामावस्था** अथवा सरल रेखा में **एकसमान गति की अवस्था** में बनी रहती है, जब तक कि उस पर कोई असंतुलित बाह्य बल कार्य न करे।\n\n### जड़त्व (Inertia) और द्रव्यमान\nवस्तु का वह स्वाभाविक गुण जिसके कारण वह अपनी विराम या गति की अवस्था में परिवर्तन का विरोध करती है, **जड़त्व** कहलाता है।\n- **द्रव्यमान जड़त्व की माप है:** भारी वस्तु (जैसे ट्रक या पत्थर) का जड़त्व हल्की वस्तु (जैसे साइकिल या रबर की गेंद) से बहुत अधिक होता है।\n- **प्रमुख उदाहरण:** गिलास पर रखे कार्ड को झटके से मारने पर सिक्का गिलास में गिरना; कंबल झाड़ने पर धूल के कण अलग होना; पेड़ की डाली हिलाने पर पके आम/पत्ते गिरना।",
    "concept_md_en": "### Balanced vs Unbalanced Forces\n- **Balanced Forces:** Resultant (net) force is **zero**. They do not change the state of rest or motion, though they can change shape (squeezing a balloon).\n- **Unbalanced Force:** Non-zero net force. Always required to start, stop, speed up, or change the direction of an object.\n\n### Newton First Law of Motion (Law of Inertia)\nEvery object remains in its state of **rest** or of **uniform motion in a straight line** unless compelled to change that state by an external unbalanced force.\n\n### Inertia and Mass\n**Inertia** is the natural tendency of an object to resist any change in its state of rest or motion.\n- **Mass measures inertia:** Heavier objects (a loaded truck or stone) have far greater inertia than lighter objects (a bicycle or rubber ball).\n- **Classic examples:** Flicking a card drops the coin into the tumbler; beating a carpet shakes dust off; shaking a mango branch detaches ripe fruits.",
    "exam_tip_hi": "BSEB ऑब्जेक्टिव का सबसे लोकप्रिय प्रश्न: \"किस नियम को जड़त्व का नियम कहते हैं?\" उत्तर: **न्यूटन का प्रथम नियम**। और \"जड़त्व की माप क्या है?\" उत्तर: **द्रव्यमान (Mass)**!",
    "exam_tip_en": "Top BSEB MCQ pair: \"Which law is the Law of Inertia?\" -> **Newton 1st Law**. \"What measures inertia?\" -> **Mass**!",
    "glossary_terms": [
      {
        "term_hi": "जड़त्व",
        "term_en": "Inertia",
        "pronunciation_hi": "इनर्शिया",
        "definition_hi": "वस्तु का वह गुण जिसके कारण वह अपनी विराम या एकसमान गति की अवस्था में परिवर्तन का विरोध करती है।",
        "definition_en": "Natural tendency of an object to resist any change in its state of rest or uniform motion."
      },
      {
        "term_hi": "असंतुलित बल",
        "term_en": "Unbalanced Force",
        "pronunciation_hi": "अनबैलेंस्ड फोर्स",
        "definition_hi": "जब वस्तु पर कार्यरत सभी बलों का परिणामी मान अशून्य हो और वह त्वरण उत्पन्न करे।",
        "definition_en": "A non-zero resultant force acting on an object that produces acceleration."
      }
    ],
    "quick_check": {
      "q_hi": "एक ही आकार की रबर की गेंद और पत्थर में से किसका जड़त्व अधिक होगा और क्यों?",
      "q_en": "Between a rubber ball and a stone of the same size, which has more inertia and why?",
      "answer_hi": "**पत्थर** का जड़त्व अधिक होगा, क्योंकि पत्थर का द्रव्यमान रबर की गेंद से अधिक है और द्रव्यमान जड़त्व की माप है।",
      "answer_en": "The **stone** has greater inertia because it has more mass, and mass is the measure of inertia."
    }
  },
  {
    "id": "sci9-8-sec2",
    "order": 2,
    "heading_hi": "2. संवेग (p = mv) और न्यूटन का गति का द्वितीय नियम (F = ma)",
    "heading_en": "2. Momentum (p = mv) & Newton Second Law of Motion (F = ma)",
    "analogy_hi": "गाँव के मैदान में क्रिकेट खेलते समय जब तेज़ आती हुई गेंद को कैच किया जाता है, तो खिलाड़ी अपने **हाथों को पीछे की ओर खींचता है**! ऐसा करने से गेंद को रोकने का **समय ($t$) बढ़ जाता है**, जिससे संवेग परिवर्तन की दर कम हो जाती है और हाथ पर लगने वाला चोट पहुँचाने वाला **बल ($F$) बहुत घट जाता है**।",
    "analogy_en": "When catching a fast cricket ball on the village ground, a fielder smoothly **pulls their hands backward**! This increases the **stopping time ($t$)**, lowering the rate of change of momentum so the impact **force ($F$)** on the palms drops dramatically.",
    "visual_diagram": {
      "type": "FORMULA_CARD",
      "title_hi": "संवेग और न्यूटन के द्वितीय नियम के सूत्र (SI मात्रक सहित)",
      "title_en": "Momentum & Newton 2nd Law Formulas (with SI Units)",
      "formulas": [
        {
          "latex": "p = m v",
          "meaning_hi": "संवेग (Momentum) = द्रव्यमान × वेग (सदिश राशि)",
          "meaning_en": "Momentum = Mass × Velocity (Vector quantity)",
          "unit": "kg m/s",
          "example_hi": "2 kg की वस्तु 5 m/s से -> p = 10 kg·m/s",
          "example_en": "2 kg body at 5 m/s -> p = 10 kg·m/s"
        },
        {
          "latex": "F = \\frac{p_2 - p_1}{t} = \\frac{m(v - u)}{t}",
          "meaning_hi": "न्यूटन का द्वितीय नियम: बल = संवेग परिवर्तन की दर",
          "meaning_en": "Newton 2nd Law: Force = Rate of change of momentum",
          "unit": "N (kg m/s^2)",
          "example_hi": "हाथ पीछे खींचने पर t बढ़ता है -> F घटता है",
          "example_en": "Increasing t while catching reduces F"
        },
        {
          "latex": "F = m a",
          "meaning_hi": "बल = द्रव्यमान × त्वरण (1 N = 1 kg × 1 m/s²)",
          "meaning_en": "Force = Mass × Acceleration (1 N = 1 kg × 1 m/s²)",
          "unit": "Newton (N)",
          "example_hi": "5 kg द्रव्यमान में 4 m/s² त्वरण -> F = 20 N",
          "example_en": "5 kg mass with 4 m/s² accel -> F = 20 N"
        }
      ]
    },
    "concept_md_hi": "### संवेग (Momentum, $p$)\nकिसी वस्तु के द्रव्यमान ($m$) और वेग ($v$) के गुणनफल को **संवेग** कहते हैं:\n$$p = mv$$\n- संवेग एक **सदिश राशि** है जिसकी दिशा वेग की दिशा में होती है।\n- SI मात्रक: $\\text{kg}\\cdot\\text{m/s}$ (या $\\text{N}\\cdot\\text{s}$)।\n\n### न्यूटन का द्वितीय नियम व $F = ma$ की व्युत्पत्ति\nकिसी वस्तु के संवेग में परिवर्तन की दर उस पर आरोपित असंतुलित बल के समानुपाती होती है और बल की दिशा में होती है।\n- प्रारंभिक संवेग $p_1 = mu$, समय $t$ बाद अंतिम संवेग $p_2 = mv$।\n- संवेग में परिवर्तन की दर $= \\frac{mv - mu}{t} = m\\left(\\frac{v - u}{t}\\right) = ma$।\n- अतः $F \\propto ma \\implies F = kma$। SI मात्रकों में $k = 1$ चुनने पर:\n$$F = ma$$\n**1 न्यूटन ($1\\text{ N}$) की परिभाषा:** वह बल जो $1\\text{ kg}$ द्रव्यमान की वस्तु में $1\\text{ m/s}^2$ का त्वरण उत्पन्न कर दे ($1\\text{ N} = 1\\text{ kg}\\cdot\\text{m/s}^2$)।\n\n### हल उदाहरण (NCERT मानक)\n$5\\text{ kg}$ द्रव्यमान की वस्तु पर $2\\text{ s}$ तक नियत बल लगाने से वेग $3\\text{ m/s}$ से बढ़कर $7\\text{ m/s}$ हो जाता है। बल का मान ज्ञात करें:\n$$F = \\frac{m(v - u)}{t} = \\frac{5(7 - 3)}{2} = \\frac{20}{2} = 10\\text{ N}$$",
    "concept_md_en": "### Momentum ($p$)\nThe product of mass ($m$) and velocity ($v$) of a body is its **momentum**:\n$$p = mv$$\n- Vector quantity pointing in the direction of velocity; SI unit: $\\text{kg}\\cdot\\text{m/s}$.\n\n### Newton Second Law & Derivation of $F = ma$\nThe rate of change of momentum of an object is proportional to the applied unbalanced force and occurs in the direction of that force.\n- Initial momentum $p_1 = mu$, final momentum $p_2 = mv$ in time $t$.\n- Rate of change of momentum $= \\frac{m(v - u)}{t} = ma$.\n- Thus $F = kma$; defining $1\\text{ N}$ such that $k = 1$ gives:\n$$F = ma$$\n**Definition of $1\\text{ N}$:** Force that produces an acceleration of $1\\text{ m/s}^2$ in a $1\\text{ kg}$ mass.\n\n### Worked Example (NCERT)\nA constant force acts on a $5\\text{ kg}$ object for $2\\text{ s}$, increasing its velocity from $3\\text{ m/s}$ to $7\\text{ m/s}$. Find the force:\n$$F = \\frac{m(v - u)}{t} = \\frac{5(7 - 3)}{2} = 10\\text{ N}$$",
    "exam_tip_hi": "BSEB 2-अंकीय पसंदीदा प्रश्न: \"ऊँची कूद वाले खिलाड़ी गद्दे या बालू के ढेर पर क्यों कूदते हैं?\" उत्तर में हमेशा लिखें: गद्दा रुकने का **समय ($t$) बढ़ाता है**, जिससे $F = \\frac{m(v-u)}{t}$ के अनुसार चोट का **बल ($F$) कम** हो जाता है!",
    "exam_tip_en": "Classic 2M BSEB question: \"Why do high-jump athletes land on cushioned beds or sand?\" Always mention: it **increases stopping time ($t$)**, lowering the impact **force ($F$)** via $F = m(v-u)/t$!",
    "glossary_terms": [
      {
        "term_hi": "संवेग",
        "term_en": "Momentum",
        "pronunciation_hi": "मोमेंटम",
        "definition_hi": "किसी वस्तु के द्रव्यमान तथा वेग का गुणनफल ($p = mv$); यह सदिश राशि है।",
        "definition_en": "Product of an object mass and velocity ($p = mv$); a vector quantity."
      },
      {
        "term_hi": "न्यूटन (बल का मात्रक)",
        "term_en": "Newton (Unit of Force)",
        "pronunciation_hi": "न्यूटन",
        "definition_hi": "बल का SI मात्रक; $1\\text{ N} = 1\\text{ kg}\\cdot\\text{m/s}^2$।",
        "definition_en": "SI unit of force; $1\\text{ N} = 1\\text{ kg}\\cdot\\text{m/s}^2$."
      }
    ],
    "quick_check": {
      "q_hi": "यदि किसी $2\\text{ kg}$ की वस्तु पर $10\\text{ N}$ का नेट बल लगे, तो उसमें कितना त्वरण उत्पन्न होगा?",
      "q_en": "If a net force of $10\\text{ N}$ acts on a $2\\text{ kg}$ body, what acceleration is produced?",
      "answer_hi": "$a = \\frac{F}{m} = \\frac{10}{2} = 5\\text{ m/s}^2$।",
      "answer_en": "$a = \\frac{F}{m} = \\frac{10}{2} = 5\\text{ m/s}^2$."
    }
  },
  {
    "id": "sci9-8-sec3",
    "order": 3,
    "heading_hi": "3. न्यूटन का तृतीय नियम (क्रिया-प्रतिक्रिया) — नाव से किनारे कूदना",
    "heading_en": "3. Newton Third Law (Action-Reaction) — Jumping Off a Boat",
    "analogy_hi": "गंगा या गंडक नदी के घाट पर जब कोई यात्री नाव से किनारे पर आगे की ओर छलाँग लगाता है, तो **नाव तुरंत पीछे की ओर हट जाती है**! यात्री ने अपने पैरों से नाव को पीछे धकेला (**क्रिया**), और बदले में नाव ने यात्री को आगे धकेला (**प्रतिक्रिया**)। दोनों बल बराबर व विपरीत हैं, फिर भी एक-दूसरे को रद्द नहीं करते क्योंकि वे **दो अलग वस्तुओं** (नाव और यात्री) पर लगते हैं!",
    "analogy_en": "At a Ganga or Gandak river ghat, when a passenger jumps forward from a boat onto the bank, the **boat immediately pushes backward**! The passenger feet push the boat backward (**action**), and the boat pushes the passenger forward (**reaction**). Both forces are equal and opposite yet never cancel because they act on **two different bodies**!",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "न्यूटन का तृतीय नियम: क्रिया (नाव पर पीछे) व प्रतिक्रिया (यात्री पर आगे)",
      "title_en": "Newton 3rd Law: Action (Backward on Boat) & Reaction (Forward on Jumper)",
      "caption_hi": "क्रिया बल F1 और प्रतिक्रिया बल F2 परिमाण में समान, दिशा में विपरीत, तथा दो भिन्न वस्तुओं पर कार्य करते हैं।",
      "caption_en": "Action force F1 and reaction force F2 are equal in magnitude, opposite in direction, and act on two distinct bodies.",
      "viewBox": "0 0 600 240",
      "elements": [
        {
          "kind": "rect",
          "x": 30,
          "y": 165,
          "width": 410,
          "height": 55,
          "fill": "#DBEAFE",
          "stroke": "#3B82F6",
          "strokeWidth": 1.5
        },
        {
          "kind": "rect",
          "x": 440,
          "y": 120,
          "width": 130,
          "height": 100,
          "fill": "#FEF3C7",
          "stroke": "#B45309",
          "strokeWidth": 2
        },
        {
          "kind": "polygon",
          "points": "170,150 380,150 355,182 195,182",
          "fill": "#92400E",
          "stroke": "#451A03",
          "strokeWidth": 2
        },
        {
          "kind": "circle",
          "cx": 382,
          "cy": 95,
          "r": 12,
          "fill": "#1E3A8A"
        },
        {
          "kind": "line",
          "x1": 382,
          "y1": 107,
          "x2": 370,
          "y2": 145,
          "stroke": "#1E3A8A",
          "strokeWidth": 4
        },
        {
          "kind": "arrow",
          "x1": 360,
          "y1": 112,
          "x2": 475,
          "y2": 96,
          "stroke": "#059669",
          "strokeWidth": 3.5
        },
        {
          "kind": "arrow",
          "x1": 215,
          "y1": 166,
          "x2": 95,
          "y2": 166,
          "stroke": "#DC2626",
          "strokeWidth": 3.5
        },
        {
          "kind": "label",
          "x": 505,
          "y": 165,
          "text_hi": "नदी किनारा",
          "text_en": "River Bank",
          "fill": "#92400E",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 275,
          "y": 170,
          "text_hi": "नाव",
          "text_en": "Boat",
          "fill": "#FFFFFF",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 430,
          "y": 78,
          "text_hi": "प्रतिक्रिया बल (यात्री आगे)",
          "text_en": "Reaction (Jumper Forward)",
          "fill": "#059669",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 150,
          "y": 145,
          "text_hi": "क्रिया बल (नाव पीछे)",
          "text_en": "Action (Boat Backward)",
          "fill": "#DC2626",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 300,
          "y": 30,
          "text_hi": "F(क्रिया) = -F(प्रतिक्रिया) — दो अलग वस्तुओं पर",
          "text_en": "F(action) = -F(reaction) on two different objects",
          "fill": "#0F172A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        }
      ]
    },
    "concept_md_hi": "### न्यूटन का गति का तृतीय नियम\n**प्रत्येक क्रिया के समान (परिमाण में बराबर) एवं विपरीत दिशा में प्रतिक्रिया होती है**, और ये दोनों बल सदैव **दो भिन्न वस्तुओं** पर एक साथ कार्य करते हैं:\n$$\\vec{F}_{AB} = -\\vec{F}_{BA}$$\n\n### महत्वपूर्ण संकल्पना: बराबर बल होने पर भी अलग त्वरण क्यों?\nजब बंदूक से गोली चलाई जाती है, तो बंदूक गोली पर आगे बल लगाती है और गोली बंदूक पर ठीक उतना ही बल पीछे (**प्रतिक्षेप / Recoil**) लगाती है। चूँकि बंदूक का द्रव्यमान गोली से बहुत अधिक होता है, इसलिए $a = F/m$ के अनुसार बंदूक का त्वरण बहुत कम और गोली का त्वरण अत्यधिक होता है!\n\n### प्रमुख दैनिक एवं वैज्ञानिक उदाहरण\n1. **चलना:** हम पैर से धरती को पीछे धकेलते हैं, धरती हमें आगे धकेलती है।\n2. **नाव से कूदना:** यात्री आगे कूदता है, नाव पीछे खिसकती है।\n3. **रॉकेट का उड़ना:** जलती गैसें नीचे तेज़ी से निकलती हैं (क्रिया), रॉकेट ऊपर उठता है (प्रतिक्रिया)।\n4. **दमकल (फायर ब्रिगेड) की नली:** तेज़ पानी आगे निकलने से नली पीछे धक्का मारती है, इसलिए उसे पकड़ना कठिन होता है।",
    "concept_md_en": "### Newton Third Law of Motion\n**To every action there is an equal and opposite reaction**, and the two forces always act simultaneously on **two different bodies**:\n$$\\vec{F}_{AB} = -\\vec{F}_{BA}$$\n\n### Crucial Insight: Equal Forces, Different Accelerations!\nWhen a gun fires a bullet, the gun pushes the bullet forward and the bullet pushes the gun backward (**recoil**) with equal force. Because the gun has a much larger mass than the bullet, $a = F/m$ gives the gun a tiny recoil acceleration while the bullet shoots out at huge speed!\n\n### Everyday & Scientific Examples\n1. **Walking:** Feet push the ground backward; ground pushes us forward.\n2. **Jumping off a boat:** Jumper moves forward; boat recoils backward.\n3. **Rocket launch:** Exhaust gases shoot downward (action); rocket accelerates upward (reaction).\n4. **Fireman hosepipe:** High-speed forward water jet creates a strong backward reaction thrust.",
    "exam_tip_hi": "BSEB का प्रसिद्ध 2-अंकीय तर्क प्रश्न: \"यदि क्रिया और प्रतिक्रिया सदैव बराबर व विपरीत हैं, तो घोड़ा गाड़ी को कैसे खींच पाता है?\" मुख्य उत्तर: क्रिया-प्रतिक्रिया दो अलग वस्तुओं पर लगती हैं; घोड़ा धरती को तिरछा पीछे धकेलता है और धरती की आगे की प्रतिक्रिया घर्षण से अधिक होने पर गाड़ी चल पड़ती है।",
    "exam_tip_en": "Classic 2M BSEB conceptual question: \"If action and reaction are always equal and opposite, how does a horse pull a cart?\" Key: They act on different bodies; the forward reaction from the ground on the horse hooves exceeds cart friction.",
    "glossary_terms": [
      {
        "term_hi": "क्रिया-प्रतिक्रिया युग्म",
        "term_en": "Action-Reaction Pair",
        "pronunciation_hi": "एक्शन-रिएक्शन पेयर",
        "definition_hi": "दो भिन्न वस्तुओं के बीच एक साथ लगने वाले बराबर परिमाण और विपरीत दिशा के बल।",
        "definition_en": "Pair of equal and opposite forces acting simultaneously on two different interacting bodies."
      },
      {
        "term_hi": "प्रतिक्षेप वेग",
        "term_en": "Recoil Velocity",
        "pronunciation_hi": "रिकॉइल वेलोसिटी",
        "definition_hi": "गोली छूटने के बाद बंदूक के पीछे हटने का वेग।",
        "definition_en": "The backward velocity acquired by a gun immediately after firing a bullet."
      }
    ],
    "quick_check": {
      "q_hi": "क्या क्रिया और प्रतिक्रिया बल एक ही वस्तु पर कार्य करते हैं?",
      "q_en": "Do action and reaction forces act on the same object?",
      "answer_hi": "**नहीं!** वे सदैव **दो भिन्न वस्तुओं** पर कार्य करते हैं, इसीलिए एक-दूसरे को निरस्त (cancel) नहीं करते।",
      "answer_en": "**No!** They always act on **two different objects**, which is why they never cancel each other."
    }
  },
  {
    "id": "sci9-8-sec4",
    "order": 4,
    "heading_hi": "4. संवेग संरक्षण का नियम एवं बंदूक-गोली संख्यात्मक हल",
    "heading_en": "4. Law of Conservation of Momentum & Gun-Bullet Numericals",
    "analogy_hi": "कैरम बोर्ड पर स्ट्राइकर जब लाल रानी (Queen) से टकराता है, तो स्ट्राइकर धीमा हो जाता है और रानी तेज़ी से आगे भागती है। स्ट्राइकर ने जितना संवेग खोया, ठीक उतना ही संवेग रानी को मिल गया! टक्कर से पहले और टक्कर के बाद **दोनों का कुल संवेग बिल्कुल बराबर** रहता है।",
    "analogy_en": "On a carrom board, when the striker hits the coin, the striker slows down while the coin shoots forward. Whatever momentum the striker lost was gained exactly by the coin! The **total momentum before and after collision stays identical**.",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "संवेग संरक्षण के नियम की व्युत्पत्ति (टक्कर का चरणबद्ध प्रवाह)",
      "title_en": "Step-by-Step Derivation of Conservation of Momentum",
      "caption_hi": "तृतीय नियम और द्वितीय नियम को जोड़ते ही संवेग संरक्षण स्वतः सिद्ध हो जाता है।",
      "caption_en": "Combining Newton 3rd Law and 2nd Law directly proves conservation of momentum.",
      "direction": "LR",
      "steps": [
        {
          "id": "s1",
          "label_hi": "1. टक्कर से पहले",
          "label_en": "1. Before Collision",
          "detail_hi": "कुल संवेग = m1u1 + m2u2",
          "detail_en": "Total p = m1u1 + m2u2",
          "accent": "indigo"
        },
        {
          "id": "s2",
          "label_hi": "2. टक्कर (समय t)",
          "label_en": "2. Collision (time t)",
          "detail_hi": "तृतीय नियम: F_AB = -F_BA",
          "detail_en": "3rd Law: F_AB = -F_BA",
          "accent": "amber"
        },
        {
          "id": "s3",
          "label_hi": "3. द्वितीय नियम रखें",
          "label_en": "3. Apply 2nd Law",
          "detail_hi": "m1(v1-u1)/t = -m2(v2-u2)/t",
          "detail_en": "m1(v1-u1)/t = -m2(v2-u2)/t",
          "accent": "slate"
        },
        {
          "id": "s4",
          "label_hi": "4. संवेग संरक्षित",
          "label_en": "4. Momentum Conserved",
          "detail_hi": "m1u1 + m2u2 = m1v1 + m2v2",
          "detail_en": "m1u1 + m2u2 = m1v1 + m2v2",
          "accent": "emerald"
        }
      ],
      "edges": [
        {
          "from": "s1",
          "to": "s2",
          "label_hi": "टकराते हैं",
          "label_en": "Collide"
        },
        {
          "from": "s2",
          "to": "s3",
          "label_hi": "F = ma",
          "label_en": "F = ma"
        },
        {
          "from": "s3",
          "to": "s4",
          "label_hi": "t कटा",
          "label_en": "t cancels"
        }
      ]
    },
    "concept_md_hi": "### संवेग संरक्षण का नियम (Law of Conservation of Momentum)\nयदि किसी निकाय (वस्तुओं के समूह) पर कोई **असंतुलित बाह्य बल कार्य न करे**, तो उस निकाय का **कुल संवेग सदैव नियत (संरक्षित)** रहता है:\n$$m_1 u_1 + m_2 u_2 = m_1 v_1 + m_2 v_2$$\n\n### हल उदाहरण (बंदूक का प्रतिक्षेप वेग — BSEB अति-महत्त्वपूर्ण)\n$2\\text{ kg}$ द्रव्यमान की एक पिस्तौल से $20\\text{ g}$ द्रव्यमान की एक गोली $150\\text{ m/s}$ के क्षैतिज वेग से छोड़ी जाती है। पिस्तौल का प्रतिक्षेप वेग ज्ञात करें।\n- दिया है: गोली का द्रव्यमान $m_1 = 20\\text{ g} = 0.02\\text{ kg}$, पिस्तौल का द्रव्यमान $m_2 = 2\\text{ kg}$।\n- दागने से पहले दोनों विराम में थे ($u_1 = u_2 = 0$), अतः प्रारंभिक कुल संवेग $= 0$।\n- दागने के बाद: $v_1 = +150\\text{ m/s}$, माना पिस्तौल का वेग $= v_2$।\n- संवेग संरक्षण से:\n$$0 = m_1 v_1 + m_2 v_2 \\implies 0 = (0.02)(150) + (2)(v_2)$$\n$$3 + 2v_2 = 0 \\implies v_2 = -1.5\\text{ m/s}$$\nऋणात्मक चिह्न दर्शाता है कि पिस्तौल गोली के **विपरीत (पीछे)** दिशा में $1.5\\text{ m/s}$ से झटका खाती है।",
    "concept_md_en": "### Law of Conservation of Momentum\nIn the absence of an external unbalanced force, the **total momentum of an isolated system remains constant (conserved)** before and after any interaction:\n$$m_1 u_1 + m_2 u_2 = m_1 v_1 + m_2 v_2$$\n\n### Worked Example (Pistol Recoil — High-Yield BSEB Problem)\nA $20\\text{ g}$ bullet is fired horizontally at $150\\text{ m/s}$ from a $2\\text{ kg}$ pistol. Find the recoil velocity of the pistol.\n- Given: $m_1 = 20\\text{ g} = 0.02\\text{ kg}$, $m_2 = 2\\text{ kg}$, $u_1 = u_2 = 0$, $v_1 = +150\\text{ m/s}$.\n- By conservation of momentum:\n$$0 = (0.02)(150) + 2v_2 \\implies 3 + 2v_2 = 0 \\implies v_2 = -1.5\\text{ m/s}$$\nThe negative sign shows the pistol recoils **backward** opposite to the bullet at $1.5\\text{ m/s}$.",
    "exam_tip_hi": "बंदूक-गोली वाले प्रश्नों में गोली का द्रव्यमान अक्सर **ग्राम ($\text{g}$)** में दिया होता है! हमेशा $1000$ से भाग देकर पहले $\\text{kg}$ में बदलें, वरना उत्तर $1000$ गुना गलत हो जाएगा!",
    "exam_tip_en": "In bullet-gun numericals, bullet mass is usually given in **grams**! Always divide by $1000$ to convert to $\\text{kg}$ first!",
    "glossary_terms": [
      {
        "term_hi": "संवेग संरक्षण",
        "term_en": "Conservation of Momentum",
        "pronunciation_hi": "कंजर्वेशन ऑफ मोमेंटम",
        "definition_hi": "बाह्य बल की अनुपस्थिति में टक्कर से पूर्व और पश्चात कुल संवेग का सदैव समान रहना।",
        "definition_en": "Principle that total momentum before and after collision stays constant if no external force acts."
      },
      {
        "term_hi": "विलगित निकाय",
        "term_en": "Isolated System",
        "pronunciation_hi": "आइसोलेटेड सिस्टम",
        "definition_hi": "ऐसा निकाय जिस पर बाहर से कोई असंतुलित बल कार्य न कर रहा हो।",
        "definition_en": "A system of objects on which zero net external force acts."
      }
    ],
    "quick_check": {
      "q_hi": "बंदूक से गोली चलाने से ठीक पहले बंदूक और गोली का कुल संवेग कितना होता है?",
      "q_en": "What is the total momentum of a gun and bullet just before firing?",
      "answer_hi": "दोनों विरामावस्था में होते हैं ($u_1 = u_2 = 0$), अतः कुल प्रारंभिक संवेग **शून्य ($0$)** होता है।",
      "answer_en": "Both are at rest ($u_1 = u_2 = 0$), so total initial momentum is **zero ($0$)**."
    }
  },
  {
    "id": "sci9-8-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (NCERT/SCERT बिहार) के संपूर्ण अभ्यास प्रश्नोत्तर एवं संख्यात्मक हल",
    "heading_en": "5. Complete NCERT / SCERT Bihar Textbook Exercise Solutions & Numericals",
    "analogy_hi": "अध्याय 8 के पाठ्यपुस्तक अभ्यास में ट्रक, पत्थर-बर्फ, रेलगाड़ी-डिब्बे, और दो वस्तुओं की टक्कर के सभी महत्वपूर्ण संख्यात्मक प्रश्न शामिल हैं जिनका संक्षिप्त सार और चरणबद्ध हल नीचे दिया गया है।",
    "analogy_en": "Chapter 8 textbook exercises feature classic numericals on trucks, sliding stones on ice, train wagons, and colliding balls — summarised and solved step by step below.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "अध्याय 8 पाठ्यपुस्तक अभ्यास संख्यात्मक प्रश्नों का सार (Q5-Q15)",
      "title_en": "Summary of Chapter 8 Textbook Exercise Numericals (Q5-Q15)",
      "caption_hi": "दिए गए मान, सूत्र और सटीक SI उत्तर की त्वरित पुनरावृत्ति।",
      "caption_en": "Quick revision of given values, formulas, and exact SI results.",
      "headers_hi": [
        "प्रश्न",
        "दिया है (Given)",
        "प्रयुक्त सूत्र",
        "उत्तर"
      ],
      "headers_en": [
        "Question",
        "Given Data",
        "Formula Used",
        "Final Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "Q5: पहाड़ी से लुढ़कता ट्रक (7000 kg, 20 s में 400 m)",
            "m = 7000 kg, u = 0, s = 400 m, t = 20 s",
            "s = 1/2 a t^2; F = ma",
            "a = 2 m/s^2; F = 14000 N"
          ],
          "cells_en": [
            "Q5: Truck rolling down hill (7000 kg, 400 m in 20 s)",
            "m = 7000 kg, u = 0, s = 400 m, t = 20 s",
            "s = 1/2 a t^2; F = ma",
            "a = 2 m/s^2; F = 14000 N"
          ]
        },
        {
          "cells_hi": [
            "Q6: झील की बर्फ पर 1 kg पत्थर (20 m/s से 50 m बाद रुका)",
            "m = 1 kg, u = 20 m/s, v = 0, s = 50 m",
            "v^2 - u^2 = 2as; F = ma",
            "a = -4 m/s^2; घर्षण बल = -4 N"
          ],
          "cells_en": [
            "Q6: 1 kg stone on ice (20 m/s stops after 50 m)",
            "m = 1 kg, u = 20 m/s, v = 0, s = 50 m",
            "v^2 - u^2 = 2as; F = ma",
            "a = -4 m/s^2; Friction = -4 N"
          ]
        },
        {
          "cells_hi": [
            "Q8: 1500 kg वाहन में -1.7 m/s^2 मंदन",
            "m = 1500 kg, a = -1.7 m/s^2",
            "F = ma",
            "F = -2550 N (विपरीत दिशा में)"
          ],
          "cells_en": [
            "Q8: 1500 kg automobile decelerating at -1.7 m/s^2",
            "m = 1500 kg, a = -1.7 m/s^2",
            "F = ma",
            "F = -2550 N (opposite motion)"
          ]
        },
        {
          "cells_hi": [
            "Q11: दो 1.5 kg वस्तुएँ विपरीत 2.5 m/s से टकराकर चिपकीं",
            "m1 = m2 = 1.5 kg, u1 = +2.5, u2 = -2.5",
            "m1u1 + m2u2 = (m1+m2)v",
            "संयुक्त वेग v = 0 m/s"
          ],
          "cells_en": [
            "Q11: Two 1.5 kg balls collide at +2.5 & -2.5 m/s and stick",
            "m1 = m2 = 1.5 kg, u1 = +2.5, u2 = -2.5",
            "m1u1 + m2u2 = (m1+m2)v",
            "Combined velocity v = 0 m/s"
          ]
        },
        {
          "cells_hi": [
            "Q13: 200 g हॉकी गेंद (10 m/s से विपरीत 5 m/s लौटी)",
            "m = 0.2 kg, u = +10 m/s, v = -5 m/s",
            "Delta p = m(v - u)",
            "संवेग परिवर्तन = -3 kg m/s"
          ],
          "cells_en": [
            "Q13: 200 g hockey ball (+10 m/s rebounds at -5 m/s)",
            "m = 0.2 kg, u = +10 m/s, v = -5 m/s",
            "Delta p = m(v - u)",
            "Change in p = -3 kg m/s"
          ]
        },
        {
          "cells_hi": [
            "Q15: 1 kg वस्तु (10 m/s) स्थिर 5 kg लकड़ी से चिपकी",
            "m1 = 1 kg, u1 = 10; m2 = 5 kg, u2 = 0",
            "m1u1 + m2u2 = (m1+m2)v",
            "कुल p = 10 kg m/s; v = 5/3 m/s"
          ],
          "cells_en": [
            "Q15: 1 kg object (10 m/s) sticks to stationary 5 kg block",
            "m1 = 1 kg, u1 = 10; m2 = 5 kg, u2 = 0",
            "m1u1 + m2u2 = (m1+m2)v",
            "Total p = 10 kg m/s; v = 5/3 m/s"
          ]
        }
      ]
    },
    "concept_md_hi": "### पाठ्यपुस्तक के प्रमुख अभ्यास प्रश्नों के पूर्ण हल\n\n**प्रश्न 2 (दरी झाड़ना):** दरी को छड़ी से पीटने पर दरी तो बल के कारण गति में आ जाती है, परंतु धूल के कण **विराम के जड़त्व** के कारण अपने स्थान पर बने रहना चाहते हैं और दरी से अलग होकर नीचे गिर जाते हैं।\n\n**प्रश्न 3 (बस की छत पर सामान बाँधना):** बस अचानक चलने पर विराम के जड़त्व से सामान पीछे गिर सकता है और अचानक ब्रेक लगने पर गति के जड़त्व से आगे गिर सकता है; इसलिए छत पर रखे सामान को रस्सी से बाँधा जाता है।\n\n**प्रश्न 5 (ट्रक का त्वरण व बल):** $m = 7\\text{ tonnes} = 7000\\text{ kg}$, $u = 0$, $s = 400\\text{ m}$, $t = 20\\text{ s}$।\n- $s = ut + \\frac{1}{2}at^2 \\implies 400 = 0 + \\frac{1}{2}a(400) \\implies a = 2\\text{ m/s}^2$।\n- बल $F = ma = 7000 \\times 2 = 14000\\text{ N}$।\n\n**प्रश्न 6 (बर्फ पर पत्थर का घर्षण बल):** $m = 1\\text{ kg}$, $u = 20\\text{ m/s}$, $v = 0$, $s = 50\\text{ m}$।\n- $v^2 - u^2 = 2as \\implies 0 - 400 = 2a(50) \\implies a = -4\\text{ m/s}^2$।\n- घर्षण बल $F = ma = 1 \\times (-4) = -4\\text{ N}$।\n\n**प्रश्न 13 (हॉकी गेंद का संवेग परिवर्तन):** $m = 200\\text{ g} = 0.2\\text{ kg}$, $u = +10\\text{ m/s}$, $v = -5\\text{ m/s}$ (विपरीत दिशा के कारण ऋण चिह्न!)।\n$$\\Delta p = m(v - u) = 0.2(-5 - 10) = 0.2(-15) = -3\\text{ kg}\\cdot\\text{m/s}$$",
    "concept_md_en": "### Detailed Solutions to Key Textbook Exercises\n\n**Q2 (Beating a Carpet):** Beating sets the carpet into motion, while dust particles tend to stay at rest due to **inertia of rest** and fall out.\n\n**Q3 (Tying Luggage on a Bus Roof):** Sudden acceleration causes luggage to slide backward (inertia of rest), while sudden braking throws it forward (inertia of motion); tying prevents falls.\n\n**Q5 (Truck Acceleration & Force):** $m = 7\\text{ tonnes} = 7000\\text{ kg}$, $u = 0$, $s = 400\\text{ m}$, $t = 20\\text{ s}$.\n- $400 = \\frac{1}{2}a(20)^2 \\implies a = 2\\text{ m/s}^2$.\n- $F = ma = 7000 \\times 2 = 14000\\text{ N}$.\n\n**Q6 (Stone on Frozen Lake):** $m = 1\\text{ kg}$, $u = 20\\text{ m/s}$, $v = 0$, $s = 50\\text{ m}$.\n- $0 - 20^2 = 2a(50) \\implies a = -4\\text{ m/s}^2 \\implies F = 1 \\times (-4) = -4\\text{ N}$.\n\n**Q13 (Hockey Ball Momentum Change):** $m = 0.2\\text{ kg}$, $u = +10\\text{ m/s}$, $v = -5\\text{ m/s}$ (opposite sign!).\n$$\\Delta p = m(v - u) = 0.2(-5 - 10) = -3\\text{ kg}\\cdot\\text{m/s}$$",
    "exam_tip_hi": "प्रश्न 13 में गेंद **उसी रास्ते पर विपरीत दिशा में** लौटती है, इसलिए $v = -5\\text{ m/s}$ लेना अनिवार्य है! यदि $+5$ ले लिया तो उत्तर $-1$ आएगा जो गलत है — सही उत्तर $-3\\text{ kg}\\cdot\\text{m/s}$ है।",
    "exam_tip_en": "In Q13 the ball returns along its original path, so $v = -5\\text{ m/s}$ is mandatory! Using $+5$ gives the wrong answer $-1$ instead of $-3\\text{ kg}\\cdot\\text{m/s}$.",
    "glossary_terms": [
      {
        "term_hi": "मीट्रिक टन",
        "term_en": "Metric Tonne",
        "pronunciation_hi": "मीट्रिक टन",
        "definition_hi": "द्रव्यमान की बड़ी इकाई; $1$ टन $= 1000\\text{ kg}$।",
        "definition_en": "Large unit of mass; $1\\text{ tonne} = 1000\\text{ kg}$."
      },
      {
        "term_hi": "घर्षण बल",
        "term_en": "Frictional Force",
        "pronunciation_hi": "फ्रिक्शनल फोर्स",
        "definition_hi": "दो संपर्क सतहों के बीच सापेक्ष गति का विरोध करने वाला बल।",
        "definition_en": "Contact force opposing the relative motion between two surfaces."
      }
    ],
    "quick_check": {
      "q_hi": "यदि $1\\text{ kg}$ द्रव्यमान की वस्तु $10\\text{ m/s}$ से चलकर स्थिर $5\\text{ kg}$ के गुटके से चिपक जाए, तो संयुक्त निकाय का वेग क्या होगा?",
      "q_en": "If a $1\\text{ kg}$ object at $10\\text{ m/s}$ sticks to a stationary $5\\text{ kg}$ block, what is their combined velocity?",
      "answer_hi": "$(1)(10) + 0 = (1 + 5)v \\implies v = \\frac{10}{6} = \\frac{5}{3}\\text{ m/s} \\approx 1.67\\text{ m/s}$।",
      "answer_en": "$(1)(10) + 0 = (1 + 5)v \\implies v = \\frac{10}{6} = \\frac{5}{3}\\text{ m/s} \\approx 1.67\\text{ m/s}$."
    }
  },
  {
    "id": "sci9-8-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड कक्षा 9 वार्षिक परीक्षा प्रश्न बैंक एवं मॉडल प्रश्नोत्तर",
    "heading_en": "6. BSEB Class 9 Annual Exam Question Bank & Model Solutions",
    "analogy_hi": "अध्याय 8 (बल तथा गति के नियम) से बिहार बोर्ड में हर वर्ष न्यूटन के नियमों के दैनिक उदाहरण, संवेग का SI मात्रक, $F = ma$ की व्युत्पत्ति और संवेग संरक्षण पर प्रश्न पूछे जाते हैं।",
    "analogy_en": "BSEB Class 9 exams reliably test everyday applications of Newton laws, SI unit of momentum, derivation of $F = ma$, and conservation of momentum.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "न्यूटन के तीनों नियमों का त्वरित परीक्षा तुलना सार",
      "title_en": "Quick Exam Comparison of Newton Three Laws of Motion",
      "caption_hi": "एक ही तालिका में तीनों नियम, मुख्य सूत्र और दैनिक उदाहरण।",
      "caption_en": "All three laws, core formulas, and daily applications in one table.",
      "headers_hi": [
        "नियम",
        "मुख्य विचार",
        "सूत्र / परिणाम",
        "BSEB दैनिक उदाहरण"
      ],
      "headers_en": [
        "Law",
        "Core Idea",
        "Formula / Outcome",
        "BSEB Everyday Example"
      ],
      "rows": [
        {
          "cells_hi": [
            "प्रथम नियम",
            "जड़त्व का नियम (बल की परिभाषा)",
            "F = 0 होने पर v नियत",
            "बस में ब्रेक लगने पर आगे झुकना, कंबल से धूल झड़ना"
          ],
          "cells_en": [
            "1st Law",
            "Law of Inertia (Defines Force)",
            "If F = 0, velocity constant",
            "Leaning forward on sudden braking, dusting carpet"
          ]
        },
        {
          "cells_hi": [
            "द्वितीय नियम",
            "बल का परिमाण (संवेग परिवर्तन दर)",
            "F = ma = m(v - u)/t",
            "कैच लेते समय हाथ पीछे खींचना, ऊँची कूद में गद्दा"
          ],
          "cells_en": [
            "2nd Law",
            "Magnitude of Force (dp/dt)",
            "F = ma = m(v - u)/t",
            "Pulling hands back in cricket catch, foam mat"
          ]
        },
        {
          "cells_hi": [
            "तृतीय नियम",
            "क्रिया-प्रतिक्रिया (बलों के युग्म)",
            "F_AB = -F_BA (दो वस्तुएँ)",
            "नाव से कूदना, बंदूक का प्रतिक्षेप, रॉकेट का उड़ना"
          ],
          "cells_en": [
            "3rd Law",
            "Action-Reaction Force Pairs",
            "F_AB = -F_BA (two bodies)",
            "Jumping off boat, gun recoil, rocket propulsion"
          ]
        }
      ]
    },
    "concept_md_hi": "### मॉडल प्रश्नोत्तर (BSEB वार्षिक परीक्षा पैटर्न)\n\n**1. (2 अंक) क्रिकेट खिलाड़ी तेज़ गेंद को लपकते समय अपने हाथ पीछे क्यों खींचता है?**\nउत्तर: हाथ पीछे खींचने से गेंद के वेग को शून्य होने में लगा **समय ($t$) बढ़ जाता है**। न्यूटन के द्वितीय नियम $F = \\frac{m(v - u)}{t}$ के अनुसार समय बढ़ने से संवेग परिवर्तन की दर घटती है और हाथों पर लगने वाला चोट पहुँचाने वाला बल बहुत कम हो जाता है।\n\n**2. (2 अंक) $1\\text{ N}$ (1 न्यूटन) बल की परिभाषा दें तथा बल और संवेग के SI मात्रक लिखें।**\nउत्तर: वह बल जो $1\\text{ kg}$ द्रव्यमान की वस्तु में $1\\text{ m/s}^2$ का त्वरण उत्पन्न कर दे, **$1$ न्यूटन ($1\\text{ N}$)** कहलाता है। बल का SI मात्रक **न्यूटन ($\\text{N}$)** तथा संवेग का SI मात्रक **$\\text{kg}\\cdot\\text{m/s}$** है।\n\n**3. (5 अंक) न्यूटन के द्वितीय नियम को लिखें, $F = ma$ व्युत्पन्न करें और सिद्ध करें कि प्रथम नियम द्वितीय नियम का ही विशेष रूप है।**\nउत्तर: द्वितीय नियम से $F = \\frac{m(v - u)}{t} = ma$। यदि बाह्य बल $F = 0$ हो, तो $m(v - u) = 0 \\implies v = u$ (अर्थात् वेग नियत रहता है; यदि $u = 0$ तो वस्तु विराम में रहेगी)। यही न्यूटन का प्रथम नियम है।",
    "concept_md_en": "### Model Q&A (BSEB Annual Exam Pattern)\n\n**1. (2 Marks) Why does a cricket fielder pull his hands backward while catching a fast ball?**\nAnswer: Pulling the hands back **increases the time ($t$)** taken to reduce the ball velocity to zero. By Newton 2nd law $F = \\frac{m(v - u)}{t}$, larger time lowers the rate of change of momentum and greatly reduces the force on the palms.\n\n**2. (2 Marks) Define $1\\text{ Newton}$ and state SI units of force and momentum.**\nAnswer: $1\\text{ N}$ is the force that produces an acceleration of $1\\text{ m/s}^2$ in a $1\\text{ kg}$ mass. SI unit of force is **Newton ($\\text{N}$)** and momentum is **$\\text{kg}\\cdot\\text{m/s}$**.\n\n**3. (5 Marks) State Newton 2nd law, derive $F = ma$, and show that the 1st law follows from it.**\nAnswer: From $F = \\frac{m(v - u)}{t} = ma$, setting $F = 0$ gives $v = u$ for any time $t$, meaning an object maintains uniform velocity (or rest if $u = 0$) in the absence of external force — which is the 1st law.",
    "exam_tip_hi": "परीक्षा में \"बल की परिभाषा किस नियम से मिलती है?\" पूछे तो **प्रथम नियम**, और \"बल का व्यंजक / परिमाण ($F = ma$) किस नियम से मिलता है?\" पूछे तो **द्वितीय नियम** चुनें!",
    "exam_tip_en": "Distinguish carefully in MCQs: **1st Law** gives the qualitative *definition* of force; **2nd Law** gives the quantitative *formula* ($F = ma$)!",
    "glossary_terms": [
      {
        "term_hi": "आवेग",
        "term_en": "Impulse",
        "pronunciation_hi": "इंपल्स",
        "definition_hi": "बल और समय-अंतराल का गुणनफल ($F \\times t$), जो संवेग में कुल परिवर्तन ($\\Delta p$) के बराबर होता है।",
        "definition_en": "Product of force and time duration ($F \\times t$), equal to total change in momentum ($\\Delta p$)."
      },
      {
        "term_hi": "प्रणोद (रॉकेट)",
        "term_en": "Rocket Thrust",
        "pronunciation_hi": "रॉकेट थ्रस्ट",
        "definition_hi": "रॉकेट से नीचे निकलती गैसों की प्रतिक्रिया के रूप में ऊपर की ओर लगने वाला बल।",
        "definition_en": "Upward reaction force on a rocket due to downward ejection of exhaust gases."
      }
    ],
    "quick_check": {
      "q_hi": "रॉकेट का प्रक्षेपण किस भौतिक सिद्धांत पर आधारित है?",
      "q_en": "Which physics principle governs rocket propulsion?",
      "answer_hi": "न्यूटन का **तृतीय नियम** (क्रिया-प्रतिक्रिया) तथा **संवेग संरक्षण का नियम**।",
      "answer_en": "Newton **Third Law** (action-reaction) and the **Law of Conservation of Momentum**."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [
    {
      "latex": "p = m v",
      "label_hi": "संवेग (Momentum)",
      "label_en": "Momentum",
      "when_to_use_hi": "द्रव्यमान m (kg) और वेग v (m/s) दिए होने पर।",
      "when_to_use_en": "When mass m (kg) and velocity v (m/s) are known."
    },
    {
      "latex": "F = m a = \\frac{m(v - u)}{t}",
      "label_hi": "न्यूटन का द्वितीय नियम (बल)",
      "label_en": "Newton 2nd Law (Force)",
      "when_to_use_hi": "बल, द्रव्यमान, त्वरण या वेग परिवर्तन के प्रश्नों में।",
      "when_to_use_en": "In problems involving force, mass, acceleration, or change in velocity."
    },
    {
      "latex": "m_1 u_1 + m_2 u_2 = m_1 v_1 + m_2 v_2",
      "label_hi": "संवेग संरक्षण का नियम",
      "label_en": "Conservation of Momentum",
      "when_to_use_hi": "दो वस्तुओं की टक्कर या बंदूक-गोली प्रतिक्षेप प्रश्नों में।",
      "when_to_use_en": "In two-body collisions or gun-bullet recoil problems."
    }
  ],
  "key_dates_or_facts": [
    {
      "tag": "1st Law = Inertia",
      "fact_hi": "न्यूटन के प्रथम नियम को जड़त्व का नियम कहते हैं; द्रव्यमान जड़त्व की माप है।",
      "fact_en": "Newton 1st law is the Law of Inertia; mass measures inertia."
    },
    {
      "tag": "1 Newton",
      "fact_hi": "1 N = 1 kg·m/s² (1 kg द्रव्यमान में 1 m/s² त्वरण उत्पन्न करने वाला बल)।",
      "fact_en": "1 N = 1 kg·m/s² (force giving 1 m/s² acceleration to 1 kg mass)."
    },
    {
      "tag": "Action-Reaction",
      "fact_hi": "क्रिया और प्रतिक्रिया सदैव दो अलग-अलग वस्तुओं पर एक साथ कार्य करती हैं।",
      "fact_en": "Action and reaction always act simultaneously on two different bodies."
    },
    {
      "tag": "Rocket Principle",
      "fact_hi": "रॉकेट और जेट इंजन संवेग संरक्षण के नियम व न्यूटन के तृतीय नियम पर कार्य करते हैं।",
      "fact_en": "Rockets and jet engines operate on conservation of momentum and Newton 3rd law."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "गोली का द्रव्यमान ग्राम (g) में रखकर सीधे संवेग संरक्षण सूत्र लगा देना।",
      "mistake_en": "Substituting bullet mass in grams directly into the momentum formula.",
      "fix_hi": "ग्राम को 1000 से भाग देकर पहले kg में बदलें (जैसे 20 g = 0.02 kg)।",
      "fix_en": "Always divide grams by 1000 to get kg first (e.g., 20 g = 0.02 kg)."
    },
    {
      "mistake_hi": "विपरीत दिशा में लौटती गेंद के अंतिम वेग v का ऋण (-) चिह्न भूल जाना।",
      "mistake_en": "Forgetting the negative sign for a ball rebounding in the opposite direction.",
      "fix_hi": "एक दिशा को धनात्मक (+) और ठीक विपरीत दिशा को ऋणात्मक (-) लें।",
      "fix_en": "Assign + to initial direction and - to the exact opposite return direction."
    },
    {
      "mistake_hi": "क्रिया व प्रतिक्रिया को एक ही वस्तु पर मानकर नेट बल शून्य समझ लेना।",
      "mistake_en": "Assuming action and reaction cancel on the same body.",
      "fix_hi": "याद रखें: वे दो अलग वस्तुओं पर लगती हैं, इसलिए गति संभव होती है।",
      "fix_en": "Remember they act on two separate objects, so they never cancel."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "जड़त्व के प्रकार व दैनिक उदाहरण",
      "topic_en": "Types of Inertia & Everyday Examples",
      "years": [
        "2022",
        "2023",
        "2024"
      ],
      "expected_marks": 2
    },
    {
      "topic_hi": "न्यूटन के द्वितीय नियम से F = ma की व्युत्पत्ति",
      "topic_en": "Derivation of F = ma from 2nd Law",
      "years": [
        "2021",
        "2023",
        "2024"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "संवेग संरक्षण का नियम व बंदूक प्रतिक्षेप",
      "topic_en": "Conservation of Momentum & Gun Recoil",
      "years": [
        "2022",
        "2024",
        "2025"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "कैच लेते समय हाथ पीछे खींचना",
      "topic_en": "Pulling Hands Back in Cricket Catch",
      "years": [
        "2023",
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
  'bseb-9-sci-ch8',
  3,
  'छात्र संतुलित-असंतुलित बल व जड़त्व का दैनिक प्रयोग से अनुभव करेंगे, F = ma की व्युत्पत्ति व संख्यात्मक हल करेंगे तथा तृतीय नियम से संवेग संरक्षण सिद्ध करेंगे।',
  'Students will experience inertia via live classroom demos, derive and apply F = ma, and prove conservation of momentum from Newton 3rd law.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "संतुलित-असंतुलित बल, प्रथम नियम व सिक्का-गिलास जड़त्व प्रयोग",
    "phase_en": "Forces, 1st Law & Coin-Tumbler Inertia Demo",
    "teacher_action_hi": "गिलास के मुँह पर पोस्टकार्ड व 5 रुपये का सिक्का रखकर कार्ड को तेज़ी से उँगली से झटकें — सिक्का सीधे गिलास में गिरेगा! इसके बाद बस ब्रेक व कंबल उदाहरण समझाएँ।",
    "teacher_action_en": "Place a postcard and a 5-rupee coin on a glass tumbler and flick the card sharply — the coin drops straight into the glass! Connect this to bus braking and dusting carpets.",
    "student_check_hi": "छात्रों से पूछें: साइकिल और ट्रक में किसका जड़त्व अधिक है और क्यों?",
    "student_check_en": "Ask students: Which has greater inertia, a bicycle or a truck, and why?"
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "संवेग (p = mv), द्वितीय नियम (F = ma) व कैच प्रयोग",
    "phase_en": "Momentum, 2nd Law (F = ma) & Catching Demo",
    "teacher_action_hi": "बोर्ड पर F = m(v-u)/t = ma की चरणबद्ध व्युत्पत्ति कराएँ। कागज़ की गेंद उछालकर कठोर हाथ बनाम पीछे खींचते हाथ से कैच दिखाएँ और 2 संख्यात्मक हल कराएँ।",
    "teacher_action_en": "Derive F = m(v-u)/t = ma on the board. Toss a paper ball to demonstrate stiff vs yielding hands while catching, then solve 2 numericals.",
    "student_check_hi": "पूछें: 10 kg द्रव्यमान में 3 m/s² त्वरण के लिए कितना बल चाहिए? (30 N)",
    "student_check_en": "Check: How much force gives 3 m/s² acceleration to 10 kg? (30 N)"
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "तृतीय नियम, गुब्बारा रॉकेट व संवेग संरक्षण",
    "phase_en": "3rd Law, Balloon Rocket & Conservation of Momentum",
    "teacher_action_hi": "फुलाए हुए गुब्बारे का मुँह छोड़ें — हवा पीछे निकलेगी और गुब्बारा आगे भागेगा! इसके बाद टक्कर से m1u1 + m2u2 = m1v1 + m2v2 सिद्ध कर बंदूक-गोली सवाल हल कराएँ।",
    "teacher_action_en": "Release an inflated balloon — air rushes backward while the balloon darts forward! Then derive m1u1 + m2u2 = m1v1 + m2v2 and solve a gun recoil problem.",
    "student_check_hi": "जाँचें कि हर छात्र ने गोली के ग्राम को kg में बदला है और प्रतिक्षेप वेग के आगे ऋण चिह्न लिखा है।",
    "student_check_en": "Verify every student converted bullet grams to kg and included the minus sign for recoil."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड सूत्र बॉक्स: बल व गति के नियम",
    "heading_en": "Blackboard Formula Box: Force & Laws of Motion",
    "points_hi": [
      "प्रथम नियम: जड़त्व का नियम (माप = द्रव्यमान)",
      "संवेग: p = m × v (SI मात्रक: kg·m/s)",
      "द्वितीय नियम: F = m(v - u)/t = ma (1 N = 1 kg·m/s²)",
      "तृतीय नियम: F_AB = -F_BA (दो अलग वस्तुओं पर)",
      "संवेग संरक्षण: m1u1 + m2u2 = m1v1 + m2v2"
    ],
    "points_en": [
      "1st Law: Law of Inertia (Measured by Mass)",
      "Momentum: p = m × v (SI unit: kg·m/s)",
      "2nd Law: F = m(v - u)/t = ma (1 N = 1 kg·m/s²)",
      "3rd Law: F_AB = -F_BA (on two different objects)",
      "Conservation: m1u1 + m2u2 = m1v1 + m2v2"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "सिक्का-कार्ड जड़त्व व गुब्बारा रॉकेट (शून्य-लागत प्रयोग)",
    "title_en": "Coin-Card Inertia & Balloon Rocket (Zero-Cost Demo)",
    "materials_hi": "एक गिलास, मोटा कागज़/पोस्टकार्ड, 5 रुपये का सिक्का, एक गुब्बारा",
    "materials_en": "One tumbler, stiff card, 5-rupee coin, one balloon",
    "steps_hi": "पहले समूह में कार्ड झटककर विराम का जड़त्व परखें। फिर गुब्बारे में हवा भरकर छोड़ें और हवा की दिशा (क्रिया) बनाम गुब्बारे की दिशा (प्रतिक्रिया) कॉपी में अंकित करें।",
    "steps_en": "First test inertia of rest with the coin-card flick. Next inflate and release a balloon, sketching air jet direction (action) vs balloon flight (reaction)."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "न्यूटन के गति के तीनों नियम अपनी भाषा में लिखें और प्रत्येक का एक-एक दैनिक उदाहरण दें।",
    "task_en": "State all three of Newton laws of motion in your own words with one daily example each."
  },
  {
    "level": "BOARD",
    "task_hi": "2 kg की पिस्तौल से 20 g की गोली 150 m/s से छोड़ी जाती है। पिस्तौल का प्रतिक्षेप वेग ज्ञात करें।",
    "task_en": "A 20 g bullet is fired at 150 m/s from a 2 kg pistol. Calculate the pistol recoil velocity."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "दो 1.5 kg के गोले एक ही रेखा पर विपरीत दिशा में 2.5 m/s से टकराकर चिपक जाते हैं। संवेग संरक्षण से सिद्ध करें कि संयुक्त वेग शून्य होगा।",
    "task_en": "Two 1.5 kg spheres move toward each other at 2.5 m/s and stick together on collision. Prove via momentum conservation that their final velocity is zero."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र मानते हैं कि किसी वस्तु को एकसमान वेग से चलाते रहने के लिए लगातार बल लगाना आवश्यक है।",
    "misconception_en": "Students think continuous force is needed to maintain uniform velocity.",
    "correction_hi": "गैलीलियो के घर्षण-रहित तल का उदाहरण दें: घर्षण न हो तो बिना बल लगाए वस्तु अनंत तक एकसमान वेग से चलती रहेगी।",
    "correction_en": "Cite Galileo frictionless plane: without friction, an object moves forever at constant velocity with zero applied force."
  },
  {
    "misconception_hi": "छात्र समझते हैं कि भारी वस्तु हल्की वस्तु पर अधिक क्रिया बल लगाती है।",
    "misconception_en": "Students think a heavier object exerts a larger action force than a lighter one.",
    "correction_hi": "स्पष्ट करें: ट्रक और मच्छर की टक्कर में भी दोनों पर बल ठीक बराबर होते हैं; फर्क केवल द्रव्यमान के कारण त्वरण में आता है।",
    "correction_en": "Clarify: even when a truck hits a mosquito, both forces are strictly equal; only accelerations differ due to mass."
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
    '10000030-0008-4000-8000-000000000001', 'bseb-9-sci', 'bseb-9-sci-ch8', 'Momentum & 2nd Law', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Class 9',
    'संवेग और न्यूटन के द्वितीय नियम के सूत्र व SI मात्रक क्या हैं?',
    'What are the formulas and SI units of Momentum and Newton 2nd Law?',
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
  "front_hi": "संवेग (p) और बल (F) के सूत्र तथा उनके SI मात्रक बताएँ।",
  "front_en": "State the formulas and SI units of Momentum (p) and Force (F).",
  "back_hi": "संवेग: p = mv (SI: kg·m/s)  |  बल: F = ma = m(v - u)/t (SI: न्यूटन N = kg·m/s²)।",
  "back_en": "Momentum: p = mv (SI: kg·m/s)  |  Force: F = ma = m(v - u)/t (SI: Newton N = kg·m/s²).",
  "mnemonic_hi": "p = mv (मास × वेग), F = ma (माँ!)",
  "mnemonic_en": "p = mv, F = ma!",
  "formula_latex": "p = mv,\\quad F = ma = \\frac{m(v - u)}{t}"
}$json$::jsonb,
    true
  ),
  (
    '10000030-0008-4000-8000-000000000002', 'bseb-9-sci', 'bseb-9-sci-ch8', 'Conservation of Momentum', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Class 9',
    'संवेग संरक्षण का नियम और समीकरण क्या है?',
    'What is the Law of Conservation of Momentum and its equation?',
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
  "front_hi": "संवेग संरक्षण का नियम कब लागू होता है और इसका समीकरण क्या है?",
  "front_en": "When does Conservation of Momentum hold and what is its equation?",
  "back_hi": "जब कोई बाह्य असंतुलित बल न लगे, तो टक्कर से पहले और बाद का कुल संवेग समान रहता है: m1u1 + m2u2 = m1v1 + m2v2।",
  "back_en": "When no external unbalanced force acts, total momentum before equals after collision: m1u1 + m2u2 = m1v1 + m2v2.",
  "mnemonic_hi": "बाह्य बल 0 -> पहले का p = बाद का p",
  "mnemonic_en": "Zero external F -> Total p before = Total p after",
  "formula_latex": "m_1 u_1 + m_2 u_2 = m_1 v_1 + m_2 v_2"
}$json$::jsonb,
    true
  ),
  (
    '10000030-0008-4000-8000-000000000003', 'bseb-9-sci', 'bseb-9-sci-ch8', 'Newton Laws Applications', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB Class 9',
    'दैनिक घटनाओं को उनके सही भौतिक नियम से मिलाएँ:',
    'Match each everyday event in Column A with the governing physics law in Column B:',
    NULL, NULL,
    'बस ब्रेक = जड़त्व; कैच में हाथ पीछे = द्वितीय नियम; नाव से कूदना = तृतीय नियम।',
    'Bus braking = inertia; cricket catch = 2nd law; jumping off boat = 3rd law.',
    'बस ब्रेक (प्रथम नियम), कैच में हाथ पीछे (द्वितीय नियम), नाव से कूदना (तृतीय नियम), बंदूक प्रतिक्षेप (संवेग संरक्षण)।',
    'Bus braking (1st law), cricket catch (2nd law), jumping off boat (3rd law), gun recoil (conservation of momentum).',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "घटना को सही नियम से मिलाएँ",
  "instruction_en": "Match each event to its physics law",
  "pairs": [
    {
      "id": "f1",
      "left_hi": "बस में अचानक ब्रेक लगने पर आगे झुकना",
      "left_en": "Leaning forward on sudden bus braking",
      "right_hi": "न्यूटन का प्रथम नियम (जड़त्व)",
      "right_en": "Newton 1st Law (Inertia)"
    },
    {
      "id": "f2",
      "left_hi": "क्रिकेट कैच में हाथ पीछे खींचना",
      "left_en": "Pulling hands back during a cricket catch",
      "right_hi": "न्यूटन का द्वितीय नियम",
      "right_en": "Newton 2nd Law"
    },
    {
      "id": "f3",
      "left_hi": "नाव से किनारे कूदने पर नाव का पीछे हटना",
      "left_en": "Boat moving back when jumping ashore",
      "right_hi": "न्यूटन का तृतीय नियम",
      "right_en": "Newton 3rd Law"
    },
    {
      "id": "f4",
      "left_hi": "गोली छूटने पर बंदूक का प्रतिक्षेप वेग",
      "left_en": "Recoil velocity of a fired gun",
      "right_hi": "संवेग संरक्षण का नियम",
      "right_en": "Conservation of Momentum"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000030-0008-4000-8000-000000000004', 'bseb-9-sci', 'bseb-9-sci-ch8', 'Free Body Forces Diagram', 'PRACTICE', 'DIAGRAM_LABEL', 'BOARD', 'BSEB Class 9',
    'समतल मेज़ पर खींचे जा रहे गुटके के बल आरेख में (1), (2) और (3) को पहचानें:',
    'Identify forces (1), (2), and (3) on the free-body diagram of a block pulled across a table:',
    NULL, NULL,
    'खींचने का बल गति की दिशा में, घर्षण विपरीत दिशा में और भार नीचे की ओर लगता है।',
    'Pulling force acts along motion, friction opposes motion, and weight acts downward.',
    '(1) दाईं ओर आरोपित बल, (2) बाईं ओर घर्षण बल (गति के विपरीत), (3) नीचे की ओर गुरुत्वीय भार।',
    '(1) Applied pulling force right, (2) Opposing friction left, (3) Downward gravitational weight.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    $json${
  "kind": "DIAGRAM_LABEL",
  "instruction_hi": "बल आरेख में तीर 1, 2 और 3 के सही नाम चुनें",
  "instruction_en": "Choose the exact label for force arrows 1, 2, and 3",
  "diagram": {
    "type": "SVG_DIAGRAM",
    "title_hi": "मेज़ पर खींचे जा रहे गुटके पर कार्यरत बल",
    "title_en": "Forces Acting on a Block Pulled Across a Table",
    "caption_hi": "गुटके पर तीन प्रमुख बलों की दिशाएँ अंकित हैं।",
    "caption_en": "Directions of three key forces acting on the block are marked.",
    "viewBox": "0 0 560 230",
    "elements": [
      {
        "kind": "line",
        "x1": 40,
        "y1": 145,
        "x2": 520,
        "y2": 145,
        "stroke": "#64748B",
        "strokeWidth": 3
      },
      {
        "kind": "rect",
        "x": 225,
        "y": 85,
        "width": 110,
        "height": 60,
        "rx": 6,
        "fill": "#DBEAFE",
        "stroke": "#1E3A8A",
        "strokeWidth": 2.5
      },
      {
        "kind": "arrow",
        "x1": 335,
        "y1": 115,
        "x2": 475,
        "y2": 115,
        "stroke": "#059669",
        "strokeWidth": 3.5
      },
      {
        "kind": "arrow",
        "x1": 225,
        "y1": 115,
        "x2": 105,
        "y2": 115,
        "stroke": "#D97706",
        "strokeWidth": 3.5
      },
      {
        "kind": "arrow",
        "x1": 280,
        "y1": 145,
        "x2": 280,
        "y2": 215,
        "stroke": "#DC2626",
        "strokeWidth": 3.5
      },
      {
        "kind": "label",
        "x": 280,
        "y": 120,
        "text_hi": "गुटका (m)",
        "text_en": "Block (m)",
        "fill": "#1E3A8A",
        "fontSize": 13,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "circle",
        "cx": 410,
        "cy": 115,
        "r": 7,
        "fill": "#059669"
      },
      {
        "kind": "circle",
        "cx": 160,
        "cy": 115,
        "r": 7,
        "fill": "#D97706"
      },
      {
        "kind": "circle",
        "cx": 280,
        "cy": 185,
        "r": 7,
        "fill": "#DC2626"
      },
      {
        "kind": "label",
        "x": 410,
        "y": 97,
        "text_hi": "(1)",
        "text_en": "(1)",
        "fill": "#059669",
        "fontSize": 15,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "label",
        "x": 160,
        "y": 97,
        "text_hi": "(2)",
        "text_en": "(2)",
        "fill": "#B45309",
        "fontSize": 15,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "label",
        "x": 304,
        "y": 190,
        "text_hi": "(3)",
        "text_en": "(3)",
        "fill": "#DC2626",
        "fontSize": 15,
        "anchor": "start",
        "bold": true
      }
    ]
  },
  "hotspots": [
    {
      "id": "h1",
      "x": 410,
      "y": 115,
      "label_code": "1",
      "answer_hi": "आरोपित खींचने का बल",
      "answer_en": "Applied pulling force",
      "options_hi": [
        "आरोपित खींचने का बल",
        "घर्षण बल",
        "गुरुत्वीय भार (mg)"
      ],
      "options_en": [
        "Applied pulling force",
        "Frictional force",
        "Gravitational weight (mg)"
      ]
    },
    {
      "id": "h2",
      "x": 160,
      "y": 115,
      "label_code": "2",
      "answer_hi": "घर्षण बल",
      "answer_en": "Frictional force",
      "options_hi": [
        "आरोपित खींचने का बल",
        "घर्षण बल",
        "गुरुत्वीय भार (mg)"
      ],
      "options_en": [
        "Applied pulling force",
        "Frictional force",
        "Gravitational weight (mg)"
      ]
    },
    {
      "id": "h3",
      "x": 280,
      "y": 185,
      "label_code": "3",
      "answer_hi": "गुरुत्वीय भार (mg)",
      "answer_en": "Gravitational weight (mg)",
      "options_hi": [
        "आरोपित खींचने का बल",
        "घर्षण बल",
        "गुरुत्वीय भार (mg)"
      ],
      "options_en": [
        "Applied pulling force",
        "Frictional force",
        "Gravitational weight (mg)"
      ]
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000030-0008-4000-8000-000000000005', 'bseb-9-sci', 'bseb-9-sci-ch8', 'Newton Third Law Statement', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB Class 9',
    'न्यूटन के गति के तृतीय नियम का सटीक कथन बनाएँ:',
    'Assemble the exact statement of Newton Third Law of Motion:',
    NULL, NULL,
    'प्रत्येक क्रिया के बराबर और कैसी प्रतिक्रिया होती है?',
    'To every action there is an equal and what reaction?',
    'प्रत्येक क्रिया के समान और विपरीत प्रतिक्रिया होती है, जो दो भिन्न वस्तुओं पर कार्य करती है।',
    'Every action has an equal and opposite reaction acting on two different bodies.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "सही क्रम में शब्द चुनकर न्यूटन का तृतीय नियम पूरा करें:",
  "prompt_en": "Order the tokens to state Newton 3rd Law:",
  "grammar_formula": "Action = -Reaction (equal magnitude, opposite direction)",
  "tokens": [
    "प्रत्येक",
    "क्रिया",
    "के",
    "समान",
    "और",
    "विपरीत",
    "दिशा",
    "में",
    "प्रतिक्रिया",
    "होती",
    "है"
  ],
  "distractors": [
    "शून्य",
    "दोगुनी",
    "असमान"
  ],
  "correct_sentence": "प्रत्येक क्रिया के समान और विपरीत दिशा में प्रतिक्रिया होती है",
  "pronunciation_hi": "प्रत्येक क्रिया के समान और विपरीत दिशा में प्रतिक्रिया होती है"
}$json$::jsonb,
    true
  ),
  (
    '10000030-0008-4000-8000-000000000006', 'bseb-9-sci', 'bseb-9-sci-ch8', 'Cricket Catch Impulse', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB Class 9',
    'मैदान परिदृश्य: स्कूल क्रिकेट टूर्नामेंट में $150\text{ g}$ की गेंद तेज़ी से आपकी ओर आ रही है। हाथ में चोट से बचने का सही वैज्ञानिक तरीका क्या है?',
    'Field Scenario: During a school cricket match, a fast $150\text{ g}$ ball flies straight at you. What is the scientifically correct way to avoid palm injury?',
    NULL, NULL,
    'सूत्र $F = \frac{m(v - u)}{t}$ में $t$ को कैसे बढ़ाया जाए?',
    'How can you increase $t$ in $F = \frac{m(v - u)}{t}$?',
    'हाथों को गेंद की दिशा में पीछे खींचने से रुकने का समय $t$ बढ़ जाता है, जिससे संवेग परिवर्तन की दर और हाथ पर चोट का बल कम हो जाता है।',
    'Drawing hands backward along the ball path increases stopping time $t$, reducing the rate of momentum change and impact force.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "RIBBON_DETECTIVE",
  "scene_title_hi": "क्रिकेट कैच व आवेग संरक्षण प्रयोगशाला",
  "scene_title_en": "Cricket Catch & Force Reduction Lab",
  "prompt_hi": "सबसे सुरक्षित और वैज्ञानिक विकल्प चुनें:",
  "prompt_en": "Select the safest, scientifically sound technique:",
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "हाथों को आगे की ओर धकेलें ताकि समय t कम हो जाए",
      "label_en": "Push hands forward aggressively to shorten time t"
    },
    {
      "id": "c2",
      "icon": "Search",
      "label_hi": "गेंद के साथ हाथों को पीछे खींचें ताकि समय t बढ़े और बल F घटे",
      "label_en": "Pull hands backward with the ball to increase time t and reduce force F"
    },
    {
      "id": "c3",
      "icon": "Sparkles",
      "label_hi": "हथेलियों को पत्थर की तरह बिल्कुल स्थिर रखें ताकि संवेग शून्य हो जाए",
      "label_en": "Keep palms completely rigid so momentum vanishes"
    },
    {
      "id": "c4",
      "icon": "List",
      "label_hi": "गेंद को एक उँगली से रोकें ताकि क्षेत्रफल घट जाए",
      "label_en": "Stop the ball with one finger to decrease area"
    }
  ],
  "correct_choice_id": "c2"
}$json$::jsonb,
    true
  ),
  (
    '10000030-0008-4000-8000-000000000007', 'bseb-9-sci', 'bseb-9-sci-ch8', 'Measure of Inertia', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    'किसी वस्तु के जड़त्व (Inertia) की माप क्या होती है?',
    'What is the quantitative measure of inertia of an object?',
    $json$[{"key":"A","text_hi":"द्रव्यमान (Mass)","text_en":"Mass"},{"key":"B","text_hi":"वेग (Velocity)","text_en":"Velocity"},{"key":"C","text_hi":"त्वरण (Acceleration)","text_en":"Acceleration"},{"key":"D","text_hi":"आयतन (Volume)","text_en":"Volume"}]$json$::jsonb, 'A',
    'हल्की साइकिल की तुलना में भारी ट्रक को धक्का देना क्यों कठिन है?',
    'Why is a heavy truck harder to push than a light bicycle?',
    'किसी वस्तु का द्रव्यमान जितना अधिक होता है, उसका जड़त्व भी उतना ही अधिक होता है।',
    'The greater the mass of an object, the greater is its inertia.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000030-0008-4000-8000-000000000008', 'bseb-9-sci', 'bseb-9-sci-ch8', 'SI Unit of Momentum', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'संवेग (Momentum) का SI मात्रक क्या है?',
    'What is the SI unit of momentum?',
    $json$[{"key":"A","text_hi":"$\\text{kg}\\cdot\\text{m/s}^2$","text_en":"$\\text{kg}\\cdot\\text{m/s}^2$"},{"key":"B","text_hi":"$\\text{kg}\\cdot\\text{m/s}$","text_en":"$\\text{kg}\\cdot\\text{m/s}$"},{"key":"C","text_hi":"$\\text{N/m}$","text_en":"$\\text{N/m}$"},{"key":"D","text_hi":"$\\text{kg/m}$","text_en":"$\\text{kg/m}$"}]$json$::jsonb, 'B',
    'सूत्र $p = m \times v$ में $m$ और $v$ के मात्रक गुणा करें।',
    'Multiply the SI units of $m$ and $v$ in $p = m \times v$.',
    '$p = mv \implies \text{kg} \times \text{m/s} = \text{kg}\cdot\text{m/s}$।',
    '$p = mv \implies \text{kg} \times \text{m/s} = \text{kg}\cdot\text{m/s}$.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000030-0008-4000-8000-000000000009', 'bseb-9-sci', 'bseb-9-sci-ch8', 'Newton Second Law Formula', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2022',
    '$2\text{ kg}$ द्रव्यमान वाली वस्तु को $5\text{ m/s}^2$ की दर से त्वरित करने के लिए कितने बल की आवश्यकता होगी?',
    'How much force is required to accelerate a $2\text{ kg}$ mass at $5\text{ m/s}^2$?',
    $json$[{"key":"A","text_hi":"$2.5\\text{ N}$","text_en":"$2.5\\text{ N}$"},{"key":"B","text_hi":"$7\\text{ N}$","text_en":"$7\\text{ N}$"},{"key":"C","text_hi":"$10\\text{ N}$","text_en":"$10\\text{ N}$"},{"key":"D","text_hi":"$20\\text{ N}$","text_en":"$20\\text{ N}$"}]$json$::jsonb, 'C',
    'न्यूटन का द्वितीय नियम $F = m \times a$ लागू करें।',
    'Apply Newton 2nd law $F = m \times a$.',
    '$F = ma = 2 \times 5 = 10\text{ N}$।',
    '$F = ma = 2 \times 5 = 10\text{ N}$.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000030-0008-4000-8000-000000000010', 'bseb-9-sci', 'bseb-9-sci-ch8', 'Rocket Propulsion', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2023',
    'रॉकेट किसके संरक्षण के सिद्धांत पर कार्य करता है?',
    'A rocket works on the principle of conservation of:',
    $json$[{"key":"A","text_hi":"द्रव्यमान","text_en":"Mass"},{"key":"B","text_hi":"वेग","text_en":"Velocity"},{"key":"C","text_hi":"बल","text_en":"Force"},{"key":"D","text_hi":"संवेग","text_en":"Momentum"}]$json$::jsonb, 'D',
    'नीचे निकलती गैस और ऊपर उठते रॉकेट का कुल $mv$ संरक्षित रहता है।',
    'Total $mv$ of downward exhaust gases and upward rocket stays conserved.',
    'रॉकेट संवेग संरक्षण के नियम तथा न्यूटन के तृतीय नियम पर कार्य करता है।',
    'Rockets operate on the law of conservation of momentum and Newton 3rd law.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000030-0008-4000-8000-000000000011', 'bseb-9-sci', 'bseb-9-sci-ch8', 'Action-Reaction Property', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    'न्यूटन के तृतीय नियम के अनुसार क्रिया और प्रतिक्रिया बल सदैव कार्य करते हैं:',
    'According to Newton Third Law, action and reaction forces always act:',
    $json$[{"key":"A","text_hi":"दो भिन्न वस्तुओं पर विपरीत दिशा में","text_en":"On two different bodies in opposite directions"},{"key":"B","text_hi":"एक ही वस्तु पर एक ही दिशा में","text_en":"On the same body in the same direction"},{"key":"C","text_hi":"एक ही वस्तु पर विपरीत दिशा में","text_en":"On the same body in opposite directions"},{"key":"D","text_hi":"दो भिन्न वस्तुओं पर एक ही दिशा में","text_en":"On two different bodies in the same direction"}]$json$::jsonb, 'A',
    'यदि वे एक ही वस्तु पर लगते तो कभी गति ही नहीं होती!',
    'If they acted on the same object, they would cancel and nothing could move!',
    'क्रिया-प्रतिक्रिया बल परिमाण में बराबर, दिशा में विपरीत और सदैव दो भिन्न वस्तुओं पर कार्य करते हैं।',
    'Action and reaction forces are equal, opposite, and always act on two different bodies.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000030-0008-4000-8000-000000000012', 'bseb-9-sci', 'bseb-9-sci-ch8', '1 Newton Definition', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2022',
    '$1$ न्यूटन ($1\text{ N}$) किसके बराबर होता है?',
    '$1\text{ Newton}$ ($1\text{ N}$) is equal to:',
    $json$[{"key":"A","text_hi":"$1\\text{ kg}\\cdot\\text{m/s}$","text_en":"$1\\text{ kg}\\cdot\\text{m/s}$"},{"key":"B","text_hi":"$1\\text{ kg}\\cdot\\text{m/s}^2$","text_en":"$1\\text{ kg}\\cdot\\text{m/s}^2$"},{"key":"C","text_hi":"$1\\text{ g}\\cdot\\text{cm/s}^2$","text_en":"$1\\text{ g}\\cdot\\text{cm/s}^2$"},{"key":"D","text_hi":"$1\\text{ kg}\\cdot\\text{m}^2/\\text{s}^2$","text_en":"$1\\text{ kg}\\cdot\\text{m}^2/\\text{s}^2$"}]$json$::jsonb, 'B',
    '$F = ma$ में $m = 1\text{ kg}$ और $a = 1\text{ m/s}^2$ रखें।',
    'Substitute $m = 1\text{ kg}$ and $a = 1\text{ m/s}^2$ in $F = ma$.',
    '$1\text{ N} = 1\text{ kg} \times 1\text{ m/s}^2 = 1\text{ kg}\cdot\text{m/s}^2$।',
    '$1\text{ N} = 1\text{ kg} \times 1\text{ m/s}^2 = 1\text{ kg}\cdot\text{m/s}^2$.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000030-0008-4000-8000-000000000013', 'bseb-9-sci', 'bseb-9-sci-ch8', 'Change in Momentum', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2025',
    '$200\text{ g}$ द्रव्यमान की हॉकी गेंद $10\text{ m/s}$ से चलकर स्टिक से टकराने के बाद उसी मार्ग पर $5\text{ m/s}$ से लौटती है। संवेग में परिवर्तन का परिमाण क्या होगा?',
    'A $200\text{ g}$ hockey ball travelling at $10\text{ m/s}$ is struck back along its original path at $5\text{ m/s}$. What is the magnitude of change in momentum?',
    $json$[{"key":"A","text_hi":"$1\\text{ kg}\\cdot\\text{m/s}$","text_en":"$1\\text{ kg}\\cdot\\text{m/s}$"},{"key":"B","text_hi":"$2\\text{ kg}\\cdot\\text{m/s}$","text_en":"$2\\text{ kg}\\cdot\\text{m/s}$"},{"key":"C","text_hi":"$3\\text{ kg}\\cdot\\text{m/s}$","text_en":"$3\\text{ kg}\\cdot\\text{m/s}$"},{"key":"D","text_hi":"$15\\text{ kg}\\cdot\\text{m/s}$","text_en":"$15\\text{ kg}\\cdot\\text{m/s}$"}]$json$::jsonb, 'C',
    '$m = 0.2\text{ kg}$, $u = +10\text{ m/s}$ तथा विपरीत दिशा में $v = -5\text{ m/s}$ लें।',
    'Take $m = 0.2\text{ kg}$, $u = +10\text{ m/s}$, and opposite $v = -5\text{ m/s}$.',
    '$|\Delta p| = |0.2(-5 - 10)| = |-3| = 3\text{ kg}\cdot\text{m/s}$।',
    '$|\Delta p| = |0.2(-5 - 10)| = |-3| = 3\text{ kg}\cdot\text{m/s}$.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000030-0008-4000-8000-000000000014', 'bseb-9-sci', 'bseb-9-sci-ch8', 'Gun Recoil Numerical', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2024',
    '$2\text{ kg}$ की पिस्तौल से $20\text{ g}$ की गोली $150\text{ m/s}$ से छोड़ी जाती है। पिस्तौल का प्रतिक्षेप वेग कितना होगा?',
    'A $20\text{ g}$ bullet is fired at $150\text{ m/s}$ from a $2\text{ kg}$ pistol. What is the recoil velocity of the pistol?',
    $json$[{"key":"A","text_hi":"$-3.0\\text{ m/s}$","text_en":"$-3.0\\text{ m/s}$"},{"key":"B","text_hi":"$+1.5\\text{ m/s}$","text_en":"$+1.5\\text{ m/s}$"},{"key":"C","text_hi":"$-15\\text{ m/s}$","text_en":"$-15\\text{ m/s}$"},{"key":"D","text_hi":"$-1.5\\text{ m/s}$","text_en":"$-1.5\\text{ m/s}$"}]$json$::jsonb, 'D',
    '$0.02 \times 150 + 2v = 0$ हल करें।',
    'Solve $0.02 \times 150 + 2v = 0$.',
    '$3 + 2v = 0 \implies v = -1.5\text{ m/s}$ (पीछे की दिशा में)।',
    '$3 + 2v = 0 \implies v = -1.5\text{ m/s}$ (backward).',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000030-0008-4000-8000-000000000015', 'bseb-9-sci', 'bseb-9-sci-ch8', 'Inertia of Rest Example', 'EXAM_ONLY', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'पेड़ की शाखा को ज़ोर से हिलाने पर उसकी कुछ पत्तियाँ और पके फल झड़कर नीचे गिर जाते हैं। इसका कारण है:',
    'When a tree branch is shaken vigorously, some leaves and ripe fruits detach and fall due to:',
    $json$[{"key":"A","text_hi":"विराम का जड़त्व","text_en":"Inertia of rest"},{"key":"B","text_hi":"गति का जड़त्व","text_en":"Inertia of motion"},{"key":"C","text_hi":"वायु का दाब","text_en":"Air pressure"},{"key":"D","text_hi":"चुंबकीय आकर्षण","text_en":"Magnetic attraction"}]$json$::jsonb, 'A',
    'शाखा गति में आ जाती है पर फल अपनी स्थिर अवस्था बनाए रखना चाहते हैं।',
    'The branch moves while the fruits tend to stay stationary.',
    'शाखा हिलने पर गति में आती है, जबकि फल विराम के जड़त्व के कारण वहीं स्थिर रहना चाहते हैं और डंठल से टूट जाते हैं।',
    'The branch moves suddenly while fruits resist motion due to inertia of rest and detach.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000030-0008-4000-8000-000000000016', 'bseb-9-sci', 'bseb-9-sci-ch8', 'Force from Velocity Change', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Class 9',
    '$5\text{ kg}$ द्रव्यमान की वस्तु पर $2\text{ s}$ तक एक नियत बल लगाने पर उसका वेग $3\text{ m/s}$ से बढ़कर $7\text{ m/s}$ हो जाता है। आरोपित बल का परिमाण है:',
    'A constant force acts on a $5\text{ kg}$ object for $2\text{ s}$, increasing its velocity from $3\text{ m/s}$ to $7\text{ m/s}$. The magnitude of the applied force is:',
    $json$[{"key":"A","text_hi":"$5\\text{ N}$","text_en":"$5\\text{ N}$"},{"key":"B","text_hi":"$10\\text{ N}$","text_en":"$10\\text{ N}$"},{"key":"C","text_hi":"$20\\text{ N}$","text_en":"$20\\text{ N}$"},{"key":"D","text_hi":"$40\\text{ N}$","text_en":"$40\\text{ N}$"}]$json$::jsonb, 'B',
    'सूत्र $F = \frac{m(v - u)}{t}$ लगाएँ।',
    'Use $F = \frac{m(v - u)}{t}$.',
    '$F = \frac{5(7 - 3)}{2} = \frac{20}{2} = 10\text{ N}$।',
    '$F = \frac{5(7 - 3)}{2} = \frac{20}{2} = 10\text{ N}$.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000030-0008-4000-8000-000000000017', 'bseb-9-sci', 'bseb-9-sci-ch8', 'Friction Force Numerical', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB Class 9',
    '$1\text{ kg}$ का पत्थर जमी झील की सतह पर $20\text{ m/s}$ से फेंकने पर $50\text{ m}$ दूरी तय कर रुक जाता है। पत्थर और बर्फ के बीच घर्षण बल है:',
    'A $1\text{ kg}$ stone thrown at $20\text{ m/s}$ across a frozen lake comes to rest after $50\text{ m}$. The frictional force between stone and ice is:',
    $json$[{"key":"A","text_hi":"$-2\\text{ N}$","text_en":"$-2\\text{ N}$"},{"key":"B","text_hi":"$+4\\text{ N}$","text_en":"$+4\\text{ N}$"},{"key":"C","text_hi":"$-4\\text{ N}$","text_en":"$-4\\text{ N}$"},{"key":"D","text_hi":"$-8\\text{ N}$","text_en":"$-8\\text{ N}$"}]$json$::jsonb, 'C',
    'पहले $v^2 - u^2 = 2as$ से मंदन $a$ निकालें, फिर $F = ma$ करें।',
    'First find retardation $a$ using $v^2 - u^2 = 2as$, then $F = ma$.',
    '$0 - 400 = 2a(50) \implies a = -4\text{ m/s}^2$, अतः $F = 1 \times (-4) = -4\text{ N}$।',
    '$0 - 400 = 2a(50) \implies a = -4\text{ m/s}^2$, so $F = 1 \times (-4) = -4\text{ N}$.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000030-0008-4000-8000-000000000018', 'bseb-9-sci', 'bseb-9-sci-ch8', 'Qualitative Law of Force', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Class 9',
    'यदि किसी वस्तु पर कार्यरत कुल असंतुलित बाह्य बल शून्य हो, तो उसका त्वरण कितना होगा?',
    'If the net external unbalanced force acting on an object is zero, what is its acceleration?',
    $json$[{"key":"A","text_hi":"$9.8\\text{ m/s}^2$","text_en":"$9.8\\text{ m/s}^2$"},{"key":"B","text_hi":"$1\\text{ m/s}^2$","text_en":"$1\\text{ m/s}^2$"},{"key":"C","text_hi":"अनंत","text_en":"Infinite"},{"key":"D","text_hi":"शून्य ($0\\text{ m/s}^2$)","text_en":"Zero ($0\\text{ m/s}^2$)"}]$json$::jsonb, 'D',
    'सूत्र $F = ma$ में $F = 0$ रखें।',
    'Put $F = 0$ in $F = ma$.',
    '$F = ma = 0 \implies a = 0$ (चूँकि द्रव्यमान $m \neq 0$)।',
    '$F = ma = 0 \implies a = 0$ (since mass $m \neq 0$).',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000030-0008-4000-8000-000000000019', 'bseb-9-sci', 'bseb-9-sci-ch8', 'Inertia & Bus Braking 2M', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB Class 9',
    'चलती बस में अचानक ब्रेक लगाने पर यात्री आगे की ओर क्यों झुक जाते हैं? जड़त्व की परिभाषा भी लिखें।',
    'Why do passengers lean forward when a moving bus suddenly applies brakes? Also define inertia.',
    NULL, NULL,
    'जड़त्व की परिभाषा और ऊपरी शरीर के गति के जड़त्व को स्पष्ट करें।',
    'Define inertia and explain inertia of motion of the upper body.',
    NULL,
    NULL,
    '1. **जड़त्व की परिभाषा:** वस्तु का वह स्वाभाविक गुण जिसके कारण वह अपनी विराम या एकसमान गति की अवस्था में परिवर्तन का विरोध करती है, जड़त्व कहलाता है।
2. **कारण:** अचानक ब्रेक लगने पर बस के फर्श के संपर्क में रहने वाले पैर तुरंत विराम में आ जाते हैं, जबकि शरीर का ऊपरी भाग **गति के जड़त्व** के कारण आगे बढ़ता रहता है, जिससे यात्री आगे की ओर झुक जाते हैं।',
    '1. **Inertia:** The natural tendency of an object to resist any change in its state of rest or uniform motion in a straight line.
2. **Reason:** On sudden braking, the passenger feet touching the bus floor stop immediately, while the upper body continues moving forward due to **inertia of motion**, causing a forward lean.',
    $json$[{"cue_hi":"जड़त्व = अवस्था परिवर्तन का विरोध","cue_en":"Inertia = resistance to change of state"},{"cue_hi":"पैर रुके, ऊपरी शरीर गति के जड़त्व से आगे","cue_en":"Feet stop, upper body moves forward (inertia of motion)"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"जड़त्व की सटीक परिभाषा लिखना","criterion_en":"Writes accurate definition of inertia"},{"step_no":2,"marks":1,"criterion_hi":"गति के जड़त्व द्वारा आगे झुकने का कारण स्पष्ट करना","criterion_en":"Explains forward lean via inertia of motion"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000030-0008-4000-8000-000000000020', 'bseb-9-sci', 'bseb-9-sci-ch8', 'Newton 2nd Law & Conservation 5M', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB Class 9',
    'न्यूटन के गति के द्वितीय नियम को लिखें और सिद्ध करें कि $F = ma$। इसके आधार पर $1$ न्यूटन ($1\text{ N}$) बल की परिभाषा दें तथा संवेग संरक्षण का समीकरण लिखें।',
    'State Newton Second Law of Motion and derive $F = ma$. Using it, define $1\text{ Newton}$ force and write the equation for conservation of momentum.',
    NULL, NULL,
    'प्रारंभिक संवेग $p_1 = mu$, अंतिम संवेग $p_2 = mv$ से दर निकालें और $k = 1$ से $1\text{ N}$ परिभाषित करें।',
    'Compute rate of change from $p_1 = mu$ and $p_2 = mv$, set $k = 1$ to define $1\text{ N}$, and write momentum conservation.',
    NULL,
    NULL,
    '1. **न्यूटन का द्वितीय नियम:** किसी वस्तु के संवेग में परिवर्तन की दर उस पर आरोपित असंतुलित बल के समानुपाती होती है और उसी दिशा में होती है।
2. **$F = ma$ की व्युत्पत्ति:** माना $m$ द्रव्यमान की वस्तु का प्रारंभिक वेग $u$ है और बल $F$ के प्रभाव में समय $t$ में अंतिम वेग $v$ हो जाता है।
- प्रारंभिक संवेग $p_1 = mu$, अंतिम संवेग $p_2 = mv$।
- संवेग परिवर्तन $= p_2 - p_1 = m(v - u)$।
- संवेग परिवर्तन की दर $= \frac{m(v - u)}{t} = ma$ (चूँकि $a = \frac{v - u}{t}$)।
- द्वितीय नियम से: $F \propto ma \implies F = kma$। SI मात्रकों में $k = 1$ लेने पर:
$$F = ma$$
3. **$1$ न्यूटन ($1\text{ N}$) की परिभाषा:** वह बल जो $1\text{ kg}$ द्रव्यमान की वस्तु में $1\text{ m/s}^2$ का त्वरण उत्पन्न कर दे, $1\text{ N}$ कहलाता है ($1\text{ N} = 1\text{ kg}\cdot\text{m/s}^2$)।
4. **संवेग संरक्षण समीकरण:** बाह्य बल शून्य होने पर दो वस्तुओं की टक्कर के लिए:
$$m_1 u_1 + m_2 u_2 = m_1 v_1 + m_2 v_2$$',
    '1. **Newton 2nd Law:** The rate of change of momentum of a body is directly proportional to the applied unbalanced force and takes place in the direction of the force.
2. **Derivation of $F = ma$:** Let a body of mass $m$ change velocity from $u$ to $v$ in time $t$ under force $F$.
- Initial momentum $p_1 = mu$, final momentum $p_2 = mv$.
- Rate of change of momentum $= \frac{m(v - u)}{t} = ma$.
- Hence $F \propto ma \implies F = kma$. Defining $1\text{ N}$ so that $k = 1$ yields:
$$F = ma$$
3. **Definition of $1\text{ N}$:** Force that produces an acceleration of $1\text{ m/s}^2$ in a $1\text{ kg}$ mass.
4. **Conservation of Momentum Equation:** With zero external force:
$$m_1 u_1 + m_2 u_2 = m_1 v_1 + m_2 v_2$$',
    $json$[{"cue_hi":"बल ∝ संवेग परिवर्तन की दर","cue_en":"Force proportional to rate of change of momentum"},{"cue_hi":"p2 - p1 = m(v - u), t से भाग -> ma","cue_en":"Divide m(v - u) by t to get ma"},{"cue_hi":"1 N = 1 kg × 1 m/s²","cue_en":"1 N = 1 kg × 1 m/s²"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"न्यूटन के द्वितीय नियम का सटीक कथन","criterion_en":"Accurate statement of Newton 2nd Law"},{"step_no":2,"marks":2,"criterion_hi":"p1 = mu, p2 = mv से F = ma की पूर्ण व्युत्पत्ति","criterion_en":"Complete derivation of F = ma from momentum change"},{"step_no":3,"marks":1,"criterion_hi":"1 न्यूटन बल की सटीक परिभाषा","criterion_en":"Exact definition of 1 Newton force"},{"step_no":4,"marks":1,"criterion_hi":"संवेग संरक्षण समीकरण m1u1 + m2u2 = m1v1 + m2v2 लिखना","criterion_en":"Correct conservation of momentum equation"}]$json$::jsonb,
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
-- CHAPTER 9: BSEB-9-SCI-CH9 — Gravitation
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-9-sci-ch9',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: गुरुत्वाकर्षण (Gravitation — कक्षा 9)",
  "title_en": "30-Second Mindmap: Gravitation (Class 9)",
  "read_time_seconds": 30,
  "central_node": {
    "id": "sci9-9-root",
    "label_hi": "गुरुत्वाकर्षण (Gravitation)",
    "label_en": "Gravitation",
    "subtitle_hi": "सार्वत्रिक नियम · मुक्त पतन g · उत्प्लावकता · BSEB 7 अंक",
    "subtitle_en": "Universal Law · Free Fall g · Buoyancy · BSEB 7 Marks"
  },
  "branches": [
    {
      "id": "sci9-9-b1",
      "label_hi": "1. सार्वत्रिक गुरुत्वाकर्षण नियम",
      "label_en": "1. Universal Law of Gravitation",
      "color": "#1E3A8A",
      "formula_latex": "F = G\\frac{Mm}{d^2},\\quad G = 6.67 \\times 10^{-11}\\text{ N m}^2\\text{/kg}^2",
      "children": [
        {
          "id": "sci9-9-b1a",
          "label_hi": "दूरी दोगुनी करने पर बल 1/4 रह जाता है (व्युत्क्रम वर्ग नियम)",
          "label_en": "Doubling distance makes force 1/4 (inverse-square law)"
        },
        {
          "id": "sci9-9-b1b",
          "label_hi": "G ब्रह्मांड में हर जगह समान (सार्वत्रिक स्थिरांक)",
          "label_en": "G is constant everywhere in the universe"
        }
      ]
    },
    {
      "id": "sci9-9-b2",
      "label_hi": "2. मुक्त पतन व गुरुत्वीय त्वरण (g)",
      "label_en": "2. Free Fall & Gravity (g)",
      "color": "#059669",
      "formula_latex": "g = \\frac{GM}{R^2} = 9.8\\text{ m/s}^2",
      "children": [
        {
          "id": "sci9-9-b2a",
          "label_hi": "g वस्तु के द्रव्यमान m पर निर्भर नहीं (निर्वात में पंख व पत्थर साथ गिरें)",
          "label_en": "g is independent of object mass m (feather & stone fall together in vacuum)"
        },
        {
          "id": "sci9-9-b2b",
          "label_hi": "ध्रुवों पर g अधिकतम, विषुवत वृत्त पर न्यूनतम",
          "label_en": "g is maximum at poles and minimum at equator"
        }
      ]
    },
    {
      "id": "sci9-9-b3",
      "label_hi": "3. द्रव्यमान (m) बनाम भार (W)",
      "label_en": "3. Mass (m) vs Weight (W)",
      "color": "#D97706",
      "formula_latex": "W = m g,\\quad W_{\\text{moon}} = \\frac{1}{6}W_{\\text{earth}}",
      "children": [
        {
          "id": "sci9-9-b3a",
          "label_hi": "द्रव्यमान अदिश (kg) व हर जगह नियत; भार सदिश (N) व स्थान से बदले",
          "label_en": "Mass scalar (kg), constant everywhere; Weight vector (N), varies with g"
        },
        {
          "id": "sci9-9-b3b",
          "label_hi": "पृथ्वी पर 60 N भार वाली वस्तु चंद्रमा पर 10 N की होगी",
          "label_en": "60 N object on Earth weighs 10 N on the Moon"
        }
      ]
    },
    {
      "id": "sci9-9-b4",
      "label_hi": "4. दाब, उत्प्लावकता व आर्किमिडीज",
      "label_en": "4. Pressure, Buoyancy & Archimedes",
      "color": "#7C3AED",
      "formula_latex": "P = \\frac{F}{A}\\ (\\text{Pa}),\\quad \\text{RD} = \\frac{\\rho_{\\text{sub}}}{\\rho_{\\text{water}}}",
      "children": [
        {
          "id": "sci9-9-b4a",
          "label_hi": "उत्प्लावन बल = वस्तु द्वारा हटाए गए तरल का भार",
          "label_en": "Buoyant force = Weight of fluid displaced by the body"
        },
        {
          "id": "sci9-9-b4b",
          "label_hi": "लैक्टोमीटर (दूध शुद्धता), हाइड्रोमीटर, जहाज व पनडुब्बी",
          "label_en": "Lactometer (milk purity), hydrometer, ships & submarines"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "sci9-9-sec1",
    "order": 1,
    "heading_hi": "1. गुरुत्वाकर्षण का सार्वत्रिक नियम — आम का गिरना और चंद्रमा की परिक्रमा",
    "heading_en": "1. Universal Law of Gravitation — Falling Mango & Orbiting Moon",
    "analogy_hi": "गर्मियों में भागलपुर या दरभंगा के बगीचे में पका जर्दालू आम डाल से टूटकर हमेशा **सीधे नीचे धरती पर** गिरता है, ऊपर आकाश में नहीं उड़ता! सर आइजैक न्यूटन ने सोचा: जो अदृश्य आकर्षण बल आम को धरती की ओर खींचता है, **वही बल चंद्रमा को पृथ्वी के चारों ओर और पृथ्वी को सूर्य के चारों ओर बाँधे रखता है**!",
    "analogy_en": "In a Bhagalpur or Darbhanga orchard, a ripe Jardalu mango detaches and ALWAYS falls **straight down to Earth**, never floating skyward! Sir Isaac Newton realized that the very same invisible pull drawing the fruit down **keeps the Moon orbiting Earth and planets orbiting the Sun**!",
    "visual_diagram": {
      "type": "FORMULA_CARD",
      "title_hi": "गुरुत्वाकर्षण के सार्वत्रिक नियम व गुरुत्वीय त्वरण के मूल सूत्र",
      "title_en": "Core Formulas of Universal Gravitation & Free Fall",
      "formulas": [
        {
          "latex": "F = G\\frac{M m}{d^2}",
          "meaning_hi": "दो पिंडों (द्रव्यमान M, m; दूरी d) के बीच आकर्षण बल",
          "meaning_en": "Gravitational attraction between masses M and m at distance d",
          "unit": "N",
          "example_hi": "d दोगुनी करने पर F एक-चौथाई (1/4) हो जाता है",
          "example_en": "Doubling d reduces F to one-fourth (1/4)"
        },
        {
          "latex": "G = 6.67 \\times 10^{-11}\\text{ N m}^2\\text{ kg}^{-2}",
          "meaning_hi": "सार्वत्रिक गुरुत्वीय स्थिरांक (हेनरी कैवेंडिश द्वारा मापित)",
          "meaning_en": "Universal Gravitational Constant (measured by Henry Cavendish)",
          "unit": "N m^2/kg^2",
          "example_hi": "पृथ्वी, चंद्रमा और अंतरिक्ष में हर जगह समान",
          "example_en": "Identical on Earth, Moon, and deep space"
        },
        {
          "latex": "g = \\frac{G M}{R^2} = 9.8\\text{ m/s}^2",
          "meaning_hi": "पृथ्वी की सतह पर गुरुत्वीय त्वरण",
          "meaning_en": "Acceleration due to gravity at Earth surface",
          "unit": "m/s^2",
          "example_hi": "M = 6 × 10^24 kg, R = 6.4 × 10^6 m से g = 9.8 m/s²",
          "example_en": "From Earth M = 6 × 10^24 kg, R = 6.4 × 10^6 m"
        }
      ]
    },
    "concept_md_hi": "### गुरुत्वाकर्षण का सार्वत्रिक नियम (Universal Law of Gravitation)\nविश्व का प्रत्येक पिंड प्रत्येक अन्य पिंड को एक बल से आकर्षित करता है, जो:\n1. दोनों पिंडों के **द्रव्यमानों के गुणनफल ($M \\times m$) के समानुपाती** होता है, तथा\n2. उनके बीच की **दूरी के वर्ग ($d^2$) के व्युत्क्रमानुपाती** होता है।\n$$F = G\\frac{Mm}{d^2}$$\nजहाँ $G = 6.67 \\times 10^{-11}\\text{ N m}^2\\text{ kg}^{-2}$ को **सार्वत्रिक गुरुत्वीय स्थिरांक** कहते हैं।\n\n### सार्वत्रिक नियम का महत्त्व\nइस एक नियम ने चार प्राकृतिक घटनाओं को एक साथ समझाया:\n1. हमें पृथ्वी से बाँधे रखने वाला बल।\n2. पृथ्वी के चारों ओर चंद्रमा की वृत्तीय गति (अभिकेंद्र बल प्रदान करता है)।\n3. सूर्य के चारों ओर ग्रहों की परिक्रमा।\n4. चंद्रमा तथा सूर्य के आकर्षण से समुद्र में **ज्वार-भाटा (Tides)** आना।\n\n### अनुपात ट्रिक (BSEB ऑब्जेक्टिव के लिए अनिवार्य)\n- यदि दूरी $d$ को **दोगुना ($2d$)** करें $\\Rightarrow F_2 = \\frac{F}{4}$।\n- यदि दूरी $d$ को **आधा ($d/2$)** करें $\\Rightarrow F_2 = 4F$।\n- यदि दोनों द्रव्यमान **दोगुने** करें $\\Rightarrow F_2 = 4F$।",
    "concept_md_en": "### Universal Law of Gravitation\nEvery object in the universe attracts every other object with a force that is:\n1. Directly proportional to the **product of their masses ($M \\times m$)**, and\n2. Inversely proportional to the **square of the distance ($d^2$)** between their centres.\n$$F = G\\frac{Mm}{d^2}$$\nWhere $G = 6.67 \\times 10^{-11}\\text{ N m}^2\\text{ kg}^{-2}$ is the **Universal Gravitational Constant**.\n\n### Four Phenomena Unified by This Law\n1. The force binding us to Earth.\n2. Motion of the Moon around Earth (provides centripetal force).\n3. Motion of planets around the Sun.\n4. Ocean **tides** due to the Moon and Sun.\n\n### Ratio Shortcuts (High-Yield BSEB MCQs)\n- Distance doubled ($2d$) $\\Rightarrow F$ becomes **$1/4$**.\n- Distance halved ($d/2$) $\\Rightarrow F$ becomes **$4$ times**.\n- Both masses doubled $\\Rightarrow F$ becomes **$4$ times**.",
    "exam_tip_hi": "अधिकांश छात्र $G$ और $g$ के SI मात्रक में भ्रमित होते हैं! याद रखें: बड़े $G$ का मात्रक **$\\text{N m}^2\\text{ kg}^{-2}$** है और यह कहीं नहीं बदलता; छोटे $g$ का मात्रक **$\\text{m/s}^2$** है और यह ग्रह के अनुसार बदलता है!",
    "exam_tip_en": "Never confuse $G$ and $g$! Big $G$ has unit **$\\text{N m}^2\\text{ kg}^{-2}$** (universal constant); small $g$ has unit **$\\text{m/s}^2$** (varies by planet/altitude)!",
    "glossary_terms": [
      {
        "term_hi": "अभिकेंद्र बल",
        "term_en": "Centripetal Force",
        "pronunciation_hi": "सेंट्रिपेटल फोर्स",
        "definition_hi": "वृत्ताकार पथ पर गति बनाए रखने के लिए केंद्र की ओर लगने वाला बल (चंद्रमा के लिए यह गुरुत्वाकर्षण बल है)।",
        "definition_en": "Centre-seeking force needed to maintain circular motion (gravity supplies it for the Moon)."
      },
      {
        "term_hi": "सार्वत्रिक गुरुत्वीय स्थिरांक (G)",
        "term_en": "Universal Gravitational Constant (G)",
        "pronunciation_hi": "यूनिवर्सल ग्रैविटेशनल कॉन्स्टेंट",
        "definition_hi": "$1\\text{ m}$ दूरी पर रखे $1\\text{ kg}$ के दो पिंडों के बीच लगने वाला गुरुत्वीय बल ($6.67 \\times 10^{-11}\\text{ N m}^2\\text{ kg}^{-2}$)।",
        "definition_en": "Gravitational force between two $1\\text{ kg}$ masses $1\\text{ m}$ apart ($6.67 \\times 10^{-11}\\text{ N m}^2\\text{ kg}^{-2}$)."
      }
    ],
    "quick_check": {
      "q_hi": "यदि दो वस्तुओं के बीच की दूरी आधी कर दी जाए, तो उनके बीच गुरुत्वाकर्षण बल कितने गुना हो जाएगा?",
      "q_en": "If the distance between two objects is halved, how many times does the gravitational force change?",
      "answer_hi": "$F \\propto \\frac{1}{d^2} \\implies \\frac{1}{(1/2)^2} = 4$ गुना बढ़ जाएगा।",
      "answer_en": "$F \\propto \\frac{1}{d^2} \\implies \\frac{1}{(1/2)^2} = 4$ times larger."
    }
  },
  {
    "id": "sci9-9-sec2",
    "order": 2,
    "heading_hi": "2. मुक्त पतन (g = 9.8 m/s²), द्रव्यमान बनाम भार तथा चंद्रमा पर भार",
    "heading_en": "2. Free Fall (g = 9.8 m/s²), Mass vs Weight & Weight on the Moon",
    "analogy_hi": "यदि आप बिहार के अपने घर से अंतरिक्ष यान में बैठकर **चंद्रमा** पर चले जाएँ, तो क्या आपके शरीर का पदार्थ (हड्डियाँ-मांस) कम हो जाएगा? नहीं! आपका **द्रव्यमान ($m = 60\\text{ kg}$)** वही रहेगा। परंतु चूँकि चंद्रमा का गुरुत्व पृथ्वी का केवल **$1/6$** है, इसलिए वहाँ आपका **भार** $588\\text{ N}$ से घटकर केवल $98\\text{ N}$ रह जाएगा और आप एक छलाँग में $6$ गुना ऊँचा कूद सकेंगे!",
    "analogy_en": "If you fly from Bihar to the **Moon**, does the matter inside your body shrink? No! Your **mass ($60\\text{ kg}$)** stays identical. Yet because lunar gravity is only **$1/6$** of Earth gravity, your **weight** drops from $588\\text{ N}$ to $98\\text{ N}$, letting you jump $6$ times higher!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "द्रव्यमान (Mass) बनाम भार (Weight) — BSEB 2-अंकीय मास्टर तालिका",
      "title_en": "Mass vs Weight — BSEB High-Yield Comparison Table",
      "caption_hi": "प्रत्येक अंतर बिहार बोर्ड के लघु व वस्तुनिष्ठ प्रश्नों के लिए अत्यंत उपयोगी है।",
      "caption_en": "Every row maps directly to frequent BSEB short and objective questions.",
      "headers_hi": [
        "आधार",
        "द्रव्यमान (Mass, m)",
        "भार (Weight, W = mg)"
      ],
      "headers_en": [
        "Basis",
        "Mass (m)",
        "Weight (W = mg)"
      ],
      "rows": [
        {
          "cells_hi": [
            "परिभाषा",
            "वस्तु में उपस्थित पदार्थ की कुल मात्रा (जड़त्व की माप)",
            "पृथ्वी द्वारा वस्तु को अपनी ओर खींचने का गुरुत्व बल"
          ],
          "cells_en": [
            "Definition",
            "Amount of matter contained in a body (measure of inertia)",
            "Gravitational force with which Earth attracts the body"
          ]
        },
        {
          "cells_hi": [
            "राशि प्रकार",
            "अदिश राशि (Scalar)",
            "सदिश राशि (Vector — सदैव पृथ्वी के केंद्र की ओर)"
          ],
          "cells_en": [
            "Quantity Type",
            "Scalar quantity",
            "Vector quantity (always toward Earth centre)"
          ]
        },
        {
          "cells_hi": [
            "SI मात्रक",
            "किलोग्राम (kg)",
            "न्यूटन (N)"
          ],
          "cells_en": [
            "SI Unit",
            "kilogram (kg)",
            "Newton (N)"
          ]
        },
        {
          "cells_hi": [
            "स्थान परिवर्तन का प्रभाव",
            "ब्रह्मांड में हर जगह नियत (कभी शून्य नहीं)",
            "स्थान बदलने पर बदलता है (पृथ्वी के केंद्र व अंतरिक्ष में 0)"
          ],
          "cells_en": [
            "Effect of Location",
            "Constant everywhere in the universe (never zero)",
            "Changes with g (becomes zero at Earth centre or space)"
          ]
        },
        {
          "cells_hi": [
            "मापन यंत्र",
            "दंड तुला (Beam Balance)",
            "कमानीदार तुला (Spring Balance)"
          ],
          "cells_en": [
            "Measuring Device",
            "Beam balance",
            "Spring balance"
          ]
        }
      ]
    },
    "concept_md_hi": "### मुक्त पतन और गुरुत्वीय त्वरण ($g$)\nजब कोई वस्तु केवल गुरुत्व बल के अधीन गिरती है, तो उसे **मुक्त पतन (Free Fall)** कहते हैं। न्यूटन के द्वितीय नियम $F = mg$ को $F = G\\frac{Mm}{R^2}$ के बराबर रखने पर $m$ कट जाता है:\n$$g = \\frac{GM}{R^2} = 9.8\\text{ m/s}^2$$\n- चूँकि सूत्र में गिरने वाली वस्तु का द्रव्यमान $m$ नहीं आता, इसलिए **निर्वात में हल्का पंख और भारी पत्थर ठीक एक साथ जमीन पर गिरते हैं**!\n- पृथ्वी ध्रुवों पर थोड़ी चपटी ($R_{\\text{pole}} < R_{\\text{equator}}$) है, इसलिए **$g$ ध्रुवों पर अधिकतम** और **विषुवत वृत्त पर न्यूनतम** होता है।\n\n### गुरुत्व के अधीन गति के समीकरण\n- **नीचे गिरने पर:** $a = +g$ ($v = u + gt$, $h = ut + \\frac{1}{2}gt^2$, $v^2 = u^2 + 2gh$)\n- **ऊपर फेंकने पर:** $a = -g$ तथा अधिकतम ऊँचाई पर अंतिम वेग $v = 0$!\n\n### चंद्रमा पर भार\n$$W_{\\text{moon}} = \\frac{1}{6} W_{\\text{earth}}$$\n**उदाहरण:** यदि किसी वस्तु का द्रव्यमान $10\\text{ kg}$ है, तो पृथ्वी पर भार $W_e = 10 \\times 9.8 = 98\\text{ N}$, तथा चंद्रमा पर भार $W_m = \\frac{98}{6} \\approx 16.33\\text{ N}$ (जबकि चंद्रमा पर भी द्रव्यमान $10\\text{ kg}$ ही रहेगा!)।",
    "concept_md_en": "### Free Fall & Acceleration Due to Gravity ($g$)\nMotion solely under gravity is **free fall**. Equating $mg = G\\frac{Mm}{R^2}$ cancels the object mass $m$:\n$$g = \\frac{GM}{R^2} = 9.8\\text{ m/s}^2$$\n- Since $m$ cancels, a **feather and a heavy stone fall at the exact same rate in vacuum**!\n- Earth is flattened at the poles ($R_{\\text{pole}} < R_{\\text{equator}}$), so **$g$ is maximum at poles** and **minimum at the equator**.\n\n### Equations Under Gravity\n- **Falling down:** $a = +g$ ($v = u + gt$, $h = ut + \\frac{1}{2}gt^2$, $v^2 = u^2 + 2gh$)\n- **Thrown vertically upward:** $a = -g$ and at highest point $v = 0$!\n\n### Weight on the Moon\n$$W_{\\text{moon}} = \\frac{1}{6} W_{\\text{earth}}$$\n**Example:** A $10\\text{ kg}$ object weighs $W_e = 10 \\times 9.8 = 98\\text{ N}$ on Earth and $W_m = \\frac{98}{6} \\approx 16.33\\text{ N}$ on the Moon (while its mass remains $10\\text{ kg}$!).",
    "exam_tip_hi": "यदि कोई व्यापारी ध्रुवों पर कुछ ग्राम सोना खरीदकर विषुवत वृत्त पर बेचे, तो भार में कमी दिखेगी क्योंकि विषुवत वृत्त पर $g$ कम होता है ($W = mg$)!",
    "exam_tip_en": "Gold weighed by a spring balance at the poles weighs slightly less at the equator because $g$ is lower at the equator ($W = mg$)!",
    "glossary_terms": [
      {
        "term_hi": "गुरुत्वीय त्वरण",
        "term_en": "Acceleration Due to Gravity",
        "pronunciation_hi": "एक्सेलरेशन ड्यू टू ग्रैविटी",
        "definition_hi": "मुक्त रूप से गिरती वस्तु में पृथ्वी के गुरुत्व के कारण उत्पन्न त्वरण ($g = 9.8\\text{ m/s}^2$)।",
        "definition_en": "Uniform acceleration produced in a freely falling body by Earth gravity ($g = 9.8\\text{ m/s}^2$)."
      },
      {
        "term_hi": "भार",
        "term_en": "Weight",
        "pronunciation_hi": "वेट",
        "definition_hi": "वह बल जिससे पृथ्वी किसी वस्तु को अपने केंद्र की ओर आकर्षित करती है ($W = mg$, SI मात्रक न्यूटन)।",
        "definition_en": "Gravitational force with which Earth pulls an object toward its centre ($W = mg$, SI unit Newton)."
      }
    ],
    "quick_check": {
      "q_hi": "यदि किसी व्यक्ति का पृथ्वी पर भार $600\\text{ N}$ है, तो चंद्रमा पर उसका भार कितना होगा?",
      "q_en": "If a person weighs $600\\text{ N}$ on Earth, what will their weight be on the Moon?",
      "answer_hi": "$W_{\\text{moon}} = \\frac{600}{6} = 100\\text{ N}$।",
      "answer_en": "$W_{\\text{moon}} = \\frac{600}{6} = 100\\text{ N}$."
    }
  },
  {
    "id": "sci9-9-sec3",
    "order": 3,
    "heading_hi": "3. प्रणोद, दाब, उत्प्लावकता और आर्किमिडीज का सिद्धांत",
    "heading_en": "3. Thrust, Pressure, Buoyancy & Archimedes Principle",
    "analogy_hi": "गाँव के कुएँ से पानी भरी बाल्टी खींचते समय जब तक बाल्टी **पानी के अंदर** रहती है, वह बड़ी हल्की लगती है; लेकिन जैसे ही वह पानी से बाहर हवा में आती है, अचानक भारी लगने लगती है! क्यों? क्योंकि पानी बाल्टी पर ऊपर की ओर एक धक्का लगाता है — यही **उत्प्लावन बल (Buoyant Force)** है। ठीक वैसे ही स्कूल बैग की पट्टियाँ चौड़ी बनाई जाती हैं ताकि क्षेत्रफल बढ़ने से कंधे पर **दाब ($P = F/A$)** कम पड़े!",
    "analogy_en": "While drawing water from a village well, the bucket feels remarkably light **underwater** and suddenly becomes heavy the instant it leaves the water! Why? Water pushes upward on the immersed bucket — that upward push is **Buoyant Force**. Similarly, school bag straps are made wide so larger contact area reduces **pressure ($P = F/A$)** on your shoulders!",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "आर्किमिडीज सिद्धांत व उत्प्लावकता: नीचे भार (W) बनाम ऊपर उत्प्लावन बल (Fb)",
      "title_en": "Archimedes Principle & Buoyancy: Weight (W) vs Upthrust (Fb)",
      "caption_hi": "यदि उत्प्लावन बल Fb >= भार W (अर्थात् वस्तु का घनत्व <= जल का घनत्व), तो वस्तु तैरती है; यदि W > Fb तो डूब जाती है।",
      "caption_en": "If buoyant upthrust Fb >= Weight W (object density <= water density), the object floats; if W > Fb it sinks.",
      "viewBox": "0 0 600 260",
      "elements": [
        {
          "kind": "rect",
          "x": 130,
          "y": 55,
          "width": 340,
          "height": 175,
          "rx": 6,
          "fill": "#F8FAFC",
          "stroke": "#334155",
          "strokeWidth": 3
        },
        {
          "kind": "rect",
          "x": 133,
          "y": 105,
          "width": 334,
          "height": 122,
          "fill": "#DBEAFE",
          "stroke": "#3B82F6",
          "strokeWidth": 1.5
        },
        {
          "kind": "rect",
          "x": 185,
          "y": 88,
          "width": 85,
          "height": 48,
          "rx": 6,
          "fill": "#FEF3C7",
          "stroke": "#B45309",
          "strokeWidth": 2.5
        },
        {
          "kind": "arrow",
          "x1": 227,
          "y1": 136,
          "x2": 227,
          "y2": 192,
          "stroke": "#DC2626",
          "strokeWidth": 3
        },
        {
          "kind": "arrow",
          "x1": 227,
          "y1": 136,
          "x2": 227,
          "y2": 46,
          "stroke": "#059669",
          "strokeWidth": 3
        },
        {
          "kind": "rect",
          "x": 345,
          "y": 155,
          "width": 75,
          "height": 55,
          "rx": 6,
          "fill": "#94A3B8",
          "stroke": "#1E293B",
          "strokeWidth": 2.5
        },
        {
          "kind": "arrow",
          "x1": 382,
          "y1": 182,
          "x2": 382,
          "y2": 245,
          "stroke": "#DC2626",
          "strokeWidth": 3.5
        },
        {
          "kind": "arrow",
          "x1": 382,
          "y1": 155,
          "x2": 382,
          "y2": 112,
          "stroke": "#059669",
          "strokeWidth": 2.5
        },
        {
          "kind": "label",
          "x": 227,
          "y": 117,
          "text_hi": "लकड़ी",
          "text_en": "Wood",
          "fill": "#92400E",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 382,
          "y": 187,
          "text_hi": "लोहा",
          "text_en": "Iron",
          "fill": "#FFFFFF",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 227,
          "y": 34,
          "text_hi": "Fb >= W (तैरेगा)",
          "text_en": "Fb >= W (Floats)",
          "fill": "#059669",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 382,
          "y": 100,
          "text_hi": "W > Fb (डूबेगा)",
          "text_en": "W > Fb (Sinks)",
          "fill": "#DC2626",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 64,
          "y": 165,
          "text_hi": "जल का स्तर",
          "text_en": "Water Level",
          "fill": "#1E3A8A",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 535,
          "y": 145,
          "text_hi": "Fb = विस्थापित",
          "text_en": "Fb = Displaced",
          "fill": "#059669",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 535,
          "y": 165,
          "text_hi": "जल का भार",
          "text_en": "Water Weight",
          "fill": "#059669",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        }
      ]
    },
    "concept_md_hi": "### प्रणोद (Thrust) और दाब (Pressure)\n- **प्रणोद:** किसी सतह के लंबवत लगने वाले बल को प्रणोद कहते हैं (SI मात्रक: **न्यूटन, $\\text{N}$**)।\n- **दाब:** प्रति एकांक क्षेत्रफल पर लगने वाले प्रणोद को दाब कहते हैं:\n$$P = \\frac{\\text{Thrust } (F)}{\\text{Area } (A)}$$\n- दाब का SI मात्रक **$\\text{N/m}^2$** या **पास्कल ($\\text{Pa}$)** है। क्षेत्रफल कम होने पर दाब बढ़ता है (तेज़ चाकू, सुई की नोक) और क्षेत्रफल बढ़ने पर दाब घटता है (ट्रक के चौड़े टायर, ऊँट के गद्दीदार पैर, चौड़ी स्कूल बैग पट्टी)।\n\n### आर्किमिडीज का सिद्धांत (Archimedes Principle)\nजब किसी वस्तु को किसी तरल (द्रव या गैस) में पूर्ण या आंशिक रूप से डुबोया जाता है, तो वह ऊपर की दिशा में एक बल (**उत्प्लावन बल**) का अनुभव करती है, जो **वस्तु द्वारा हटाए गए तरल के भार के बराबर** होता है।\n\n### अनुप्रयोग (BSEB 2-अंकीय प्रश्न)\n1. जलयानों (जहाजों) और पनडुब्बियों के डिज़ाइन में।\n2. **लैक्टोमीटर (Lactometer):** दूध की शुद्धता की जाँच में।\n3. **हाइड्रोमीटर (Hydrometer):** द्रवों का घनत्व मापने में।",
    "concept_md_en": "### Thrust and Pressure\n- **Thrust:** Force acting perpendicular to a surface (SI unit: **Newton, $\\text{N}$**).\n- **Pressure:** Thrust per unit area:\n$$P = \\frac{F}{A}$$\n- SI unit: **$\\text{N/m}^2$** or **Pascal ($\\text{Pa}$)**. Smaller area increases pressure (sharp knife, needle tip); larger area reduces pressure (wide truck tyres, wide school bag straps).\n\n### Archimedes Principle\nWhen a body is immersed fully or partially in a fluid, it experiences an upward force (**buoyant force / upthrust**) equal to the **weight of the fluid displaced by it**.\n\n### Key Applications (BSEB 2M Favourite)\n1. Designing ships and submarines.\n2. **Lactometer:** Testing purity of milk.\n3. **Hydrometer:** Determining density of liquids.",
    "exam_tip_hi": "अक्सर पूछा जाने वाला प्रश्न: \"लोहे की कील पानी में डूब जाती है, जबकि लोहे का विशाल जहाज क्यों तैरता है?\" उत्तर: कील का घनत्व जल से अधिक है और वह कम जल हटाती है, जबकि जहाज को खोखला बनाने से उसका औसत घनत्व जल से कम हो जाता है और हटाए गए जल का भार जहाज के भार के बराबर हो जाता है।",
    "exam_tip_en": "Frequent question: \"Why does an iron nail sink while a huge iron ship floats?\" The hollow ship lowers its average density below water and displaces water equal to its own weight.",
    "glossary_terms": [
      {
        "term_hi": "दाब (पास्कल)",
        "term_en": "Pressure (Pascal)",
        "pronunciation_hi": "प्रेशर / पास्कल",
        "definition_hi": "प्रति एकांक क्षेत्रफल पर लगने वाला लंबवत बल ($P = F/A$); $1\\text{ Pa} = 1\\text{ N/m}^2$।",
        "definition_en": "Perpendicular thrust per unit area ($P = F/A$); $1\\text{ Pa} = 1\\text{ N/m}^2$."
      },
      {
        "term_hi": "उत्प्लावकता",
        "term_en": "Buoyancy",
        "pronunciation_hi": "बॉयेंसी",
        "definition_hi": "किसी तरल द्वारा उसमें डूबी वस्तु पर ऊपर की ओर बल लगाने की प्रवृत्ति।",
        "definition_en": "Tendency of a fluid to exert an upward force on a body immersed in it."
      }
    ],
    "quick_check": {
      "q_hi": "दूध की शुद्धता किस यंत्र से मापी जाती है और वह किस सिद्धांत पर कार्य करता है?",
      "q_en": "Which instrument measures milk purity and on what principle does it work?",
      "answer_hi": "**लैक्टोमीटर (Lactometer)** — यह **आर्किमिडीज के सिद्धांत** पर कार्य करता है।",
      "answer_en": "**Lactometer** — it works on **Archimedes Principle**."
    }
  },
  {
    "id": "sci9-9-sec4",
    "order": 4,
    "heading_hi": "4. घनत्व, आपेक्षिक घनत्व (Relative Density) और तैरने-डूबने के नियम",
    "heading_en": "4. Density, Relative Density & Laws of Flotation",
    "analogy_hi": "एक ही आकार की कटोरी में यदि आप रुई भरें और दूसरी में लोहा, तो लोहा बहुत भारी होगा क्योंकि उसके कण घने बसे हैं — यही **घनत्व** है। यदि किसी पदार्थ का घनत्व पानी ($1\\text{ g/cm}^3 = 1000\\text{ kg/m}^3$) से कम है (जैसे लकड़ी, बर्फ, तेल), तो वह **तैरेगा**; और यदि पानी से अधिक है (जैसे चाँदी, लोहा, पत्थर), तो वह **डूब जाएगा**!",
    "analogy_en": "Two identical bowls filled with cotton vs iron differ hugely in weight because iron atoms pack much more mass per unit volume — that is **Density**. If a substance density is less than water ($1\\text{ g/cm}^3 = 1000\\text{ kg/m}^3$), it **floats**; if greater, it **sinks**!",
    "visual_diagram": {
      "type": "FORMULA_CARD",
      "title_hi": "घनत्व व आपेक्षिक घनत्व के सूत्र (तैरने की शर्त सहित)",
      "title_en": "Density & Relative Density Formulas (with Flotation Rule)",
      "formulas": [
        {
          "latex": "\\rho = \\frac{m}{V}",
          "meaning_hi": "घनत्व (Density) = द्रव्यमान / आयतन",
          "meaning_en": "Density = Mass / Volume",
          "unit": "kg/m^3 or g/cm^3",
          "example_hi": "जल का घनत्व = 1000 kg/m³ = 1 g/cm³",
          "example_en": "Density of water = 1000 kg/m³ = 1 g/cm³"
        },
        {
          "latex": "\\text{RD} = \\frac{\\rho_{\\text{substance}}}{\\rho_{\\text{water}}}",
          "meaning_hi": "आपेक्षिक घनत्व (Relative Density) — मात्रकहीन अनुपात!",
          "meaning_en": "Relative Density — Dimensionless (No unit)!",
          "unit": "No unit",
          "example_hi": "चाँदी RD = 10.8 -> घनत्व = 10.8 × 10³ kg/m³",
          "example_en": "Silver RD = 10.8 -> density = 10.8 × 10³ kg/m³"
        }
      ]
    },
    "concept_md_hi": "### घनत्व (Density) और आपेक्षिक घनत्व (Relative Density)\n- किसी पदार्थ के प्रति एकांक आयतन के द्रव्यमान को **घनत्व** कहते हैं ($\\rho = m/V$, SI मात्रक $\\text{kg/m}^3$)।\n- किसी पदार्थ के घनत्व और जल के घनत्व ($1000\\text{ kg/m}^3$) के अनुपात को **आपेक्षिक घनत्व** कहते हैं:\n$$\\text{Relative Density} = \\frac{\\text{Density of substance}}{\\text{Density of water}}$$\n- चूँकि यह दो समान राशियों का अनुपात है, इसलिए **आपेक्षिक घनत्व का कोई मात्रक नहीं होता**!\n\n### तैरने व डूबने का नियम (NCERT अभ्यास प्रश्न 21-22)\n- यदि वस्तु का घनत्व $< 1\\text{ g/cm}^3$ (या $\\text{RD} < 1$) $\\Rightarrow$ वस्तु पानी पर **तैरेगी**।\n- यदि वस्तु का घनत्व $> 1\\text{ g/cm}^3$ (या $\\text{RD} > 1$) $\\Rightarrow$ वस्तु पानी में **डूब जाएगी**।\n\n### हल उदाहरण (NCERT प्रश्न 21 व 22)\n1. **$50\\text{ g}$ पदार्थ का आयतन $20\\text{ cm}^3$ है।** घनत्व $= \\frac{50}{20} = 2.5\\text{ g/cm}^3 > 1\\text{ g/cm}^3 \\implies$ पदार्थ पानी में **डूब जाएगा**।\n2. **$500\\text{ g}$ के सीलबंद पैकेट का आयतन $350\\text{ cm}^3$ है।** घनत्व $= \\frac{500}{350} = 1.43\\text{ g/cm}^3 > 1\\text{ g/cm}^3 \\implies$ पैकेट **डूब जाएगा** और विस्थापित जल का द्रव्यमान $= 350\\text{ cm}^3 \\times 1\\text{ g/cm}^3 = 350\\text{ g}$ होगा।",
    "concept_md_en": "### Density and Relative Density\n- **Density** is mass per unit volume ($\\rho = m/V$, SI unit $\\text{kg/m}^3$).\n- **Relative Density (RD)** is the ratio of density of a substance to density of water ($1000\\text{ kg/m}^3$):\n$$\\text{RD} = \\frac{\\rho_{\\text{substance}}}{\\rho_{\\text{water}}}$$\n- Being a ratio of identical quantities, **Relative Density has NO unit**!\n\n### Flotation Criterion (NCERT Exercise Q21-Q22)\n- Density $< 1\\text{ g/cm}^3$ ($\\text{RD} < 1$) $\\Rightarrow$ **Floats** on water.\n- Density $> 1\\text{ g/cm}^3$ ($\\text{RD} > 1$) $\\Rightarrow$ **Sinks** in water.\n\n### Worked Examples (NCERT Q21 & Q22)\n1. **$50\\text{ g}$ substance, volume $20\\text{ cm}^3$:** $\\rho = \\frac{50}{20} = 2.5\\text{ g/cm}^3 > 1 \\implies$ **Sinks**.\n2. **$500\\text{ g}$ sealed packet, volume $350\\text{ cm}^3$:** $\\rho = \\frac{500}{350} = 1.43\\text{ g/cm}^3 > 1 \\implies$ **Sinks**; mass of water displaced $= 350\\text{ cm}^3 \\times 1\\text{ g/cm}^3 = 350\\text{ g}$.",
    "exam_tip_hi": "BSEB ऑब्जेक्टिव का सीधा सवाल: \"आपेक्षिक घनत्व का SI मात्रक क्या होता है?\" सही उत्तर: **कोई मात्रक नहीं (मात्रकहीन / Unitless)**!",
    "exam_tip_en": "Direct BSEB MCQ: \"What is the SI unit of Relative Density?\" Answer: **Unitless / No unit**!",
    "glossary_terms": [
      {
        "term_hi": "घनत्व",
        "term_en": "Density",
        "pronunciation_hi": "डेंसिटी",
        "definition_hi": "प्रति एकांक आयतन में निहित द्रव्यमान ($\\rho = m/V$, SI मात्रक $\\text{kg/m}^3$)।",
        "definition_en": "Mass per unit volume ($\\rho = m/V$, SI unit $\\text{kg/m}^3$)."
      },
      {
        "term_hi": "आपेक्षिक घनत्व",
        "term_en": "Relative Density",
        "pronunciation_hi": "रिलेटिव डेंसिटी",
        "definition_hi": "पदार्थ के घनत्व व जल के घनत्व का मात्रकहीन अनुपात।",
        "definition_en": "Unitless ratio of the density of a substance to the density of water."
      }
    ],
    "quick_check": {
      "q_hi": "यदि चाँदी का आपेक्षिक घनत्व $10.8$ है, तो SI मात्रक ($\\text{kg/m}^3$) में चाँदी का घनत्व कितना होगा?",
      "q_en": "If the relative density of silver is $10.8$, what is its density in SI units ($\\text{kg/m}^3$)?",
      "answer_hi": "$\\rho = 10.8 \\times 1000 = 10.8 \\times 10^3\\text{ kg/m}^3 = 10800\\text{ kg/m}^3$।",
      "answer_en": "$\\rho = 10.8 \\times 1000 = 10.8 \\times 10^3\\text{ kg/m}^3 = 10800\\text{ kg/m}^3$."
    }
  },
  {
    "id": "sci9-9-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (NCERT/SCERT बिहार) के संपूर्ण अभ्यास प्रश्नोत्तर एवं संख्यात्मक हल",
    "heading_en": "5. Complete NCERT / SCERT Bihar Textbook Exercise Solutions & Numericals",
    "analogy_hi": "अध्याय 9 के पाठ्यपुस्तक अभ्यास में गुरुत्व बल के अनुपात, ऊर्ध्वाधर ऊपर फेंकी गई गेंद (Q13, Q15, Q18), और घनत्व-उत्प्लावकता (Q21, Q22) के सभी महत्वपूर्ण प्रश्न नीचे चरणबद्ध हल किए गए हैं।",
    "analogy_en": "All key Chapter 9 NCERT/SCERT textbook exercises — gravitation force scaling, vertical throw numericals (Q13, Q15, Q18), and flotation (Q21, Q22) — are solved below.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "अध्याय 9 पाठ्यपुस्तक अभ्यास संख्यात्मक प्रश्नों का सार",
      "title_en": "Chapter 9 Textbook Exercise Numericals Quick Reference",
      "caption_hi": "ऊपर फेंकने पर a = -g और नीचे गिरने पर a = +g का सटीक उपयोग।",
      "caption_en": "Accurate use of a = -g upward and a = +g downward.",
      "headers_hi": [
        "अभ्यास प्रश्न",
        "दिया है (Given)",
        "प्रयुक्त सूत्र",
        "अंतिम उत्तर"
      ],
      "headers_en": [
        "Exercise Q",
        "Given Data",
        "Formula Used",
        "Final Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "Q1: दो वस्तुओं के बीच दूरी आधी करने पर बल",
            "d_new = d / 2",
            "F = G M m / d^2",
            "बल 4 गुना (4F) हो जाता है"
          ],
          "cells_en": [
            "Q1: Distance between two masses halved",
            "d_new = d / 2",
            "F = G M m / d^2",
            "Force becomes 4 times (4F)"
          ]
        },
        {
          "cells_hi": [
            "Q12: पृथ्वी पर भार 10 N, चंद्रमा पर भार?",
            "W_earth = 10 N",
            "W_moon = W_earth / 6",
            "W_moon = 1.67 N"
          ],
          "cells_en": [
            "Q12: Weight on Earth 10 N, weight on Moon?",
            "W_earth = 10 N",
            "W_moon = W_earth / 6",
            "W_moon = 1.67 N"
          ]
        },
        {
          "cells_hi": [
            "Q13: गेंद 49 m/s से ऊपर फेंकी गई (g = 9.8)",
            "u = 49 m/s, v = 0, a = -9.8",
            "v^2 = u^2 - 2gh; t_up = u/g",
            "h_max = 122.5 m; कुल समय = 10 s"
          ],
          "cells_en": [
            "Q13: Ball thrown up at 49 m/s (g = 9.8)",
            "u = 49 m/s, v = 0, a = -9.8",
            "v^2 = u^2 - 2gh; t_up = u/g",
            "h_max = 122.5 m; Total time = 10 s"
          ]
        },
        {
          "cells_hi": [
            "Q14: 19.6 m मीनार से छोड़ा गया पत्थर",
            "u = 0, h = 19.6 m, g = 9.8",
            "v^2 = u^2 + 2gh",
            "अंतिम वेग v = 19.6 m/s"
          ],
          "cells_en": [
            "Q14: Stone dropped from 19.6 m tower",
            "u = 0, h = 19.6 m, g = 9.8",
            "v^2 = u^2 + 2gh",
            "Final velocity v = 19.6 m/s"
          ]
        },
        {
          "cells_hi": [
            "Q15: पत्थर 40 m/s से ऊपर फेंका (g = 10)",
            "u = 40 m/s, v = 0, g = 10",
            "h = u^2 / (2g)",
            "h_max = 80 m; कुल दूरी = 160 m; विस्थापन = 0"
          ],
          "cells_en": [
            "Q15: Stone thrown up at 40 m/s (g = 10)",
            "u = 40 m/s, v = 0, g = 10",
            "h = u^2 / (2g)",
            "h_max = 80 m; Distance = 160 m; Disp = 0"
          ]
        },
        {
          "cells_hi": [
            "Q21: 50 g वस्तु का आयतन 20 cm^3",
            "m = 50 g, V = 20 cm^3",
            "rho = m / V",
            "rho = 2.5 g/cm^3 (> 1) -> डूबेगी"
          ],
          "cells_en": [
            "Q21: 50 g object of volume 20 cm^3",
            "m = 50 g, V = 20 cm^3",
            "rho = m / V",
            "rho = 2.5 g/cm^3 (> 1) -> Sinks"
          ]
        }
      ]
    },
    "concept_md_hi": "### पाठ्यपुस्तक के प्रमुख प्रश्नों के चरणबद्ध हल\n\n**प्रश्न 13 (ऊपर फेंकी गई गेंद):** प्रारंभिक वेग $u = 49\\text{ m/s}$, अधिकतम ऊँचाई पर $v = 0$, $a = -9.8\\text{ m/s}^2$।\n- अधिकतम ऊँचाई: $v^2 = u^2 - 2gh \\implies 0 = (49)^2 - 2(9.8)h \\implies h = \\frac{2401}{19.6} = 122.5\\text{ m}$।\n- ऊपर जाने का समय: $v = u - gt \\implies t_{\\text{up}} = \\frac{49}{9.8} = 5\\text{ s}$।\n- पृथ्वी पर वापस लौटने का कुल समय $= t_{\\text{up}} + t_{\\text{down}} = 5 + 5 = 10\\text{ s}$।\n\n**प्रश्न 14 ($19.6\\text{ m}$ ऊँची मीनार से गिराया पत्थर):** $u = 0$, $h = 19.6\\text{ m}$, $g = 9.8\\text{ m/s}^2$।\n$$v^2 = 0 + 2(9.8)(19.6) = (19.6)^2 \\implies v = 19.6\\text{ m/s}$$\n\n**प्रश्न 18 (गेंद $6\\text{ s}$ बाद फेंकने वाले के हाथ में लौटती है, $g = 9.8\\text{ m/s}^2$):**\n- ऊपर जाने का समय $t = \\frac{6}{2} = 3\\text{ s}$, शीर्ष पर $v = 0$।\n- (a) फेंकने का वेग: $0 = u - 9.8(3) \\implies u = 29.4\\text{ m/s}$।\n- (b) अधिकतम ऊँचाई: $h = \\frac{u^2}{2g} = \\frac{(29.4)^2}{19.6} = 44.1\\text{ m}$।\n- (c) $4\\text{ s}$ बाद स्थिति: $3\\text{ s}$ में शीर्ष पर, फिर अगले $1\\text{ s}$ में नीचे गिरी दूरी $= \\frac{1}{2}(9.8)(1)^2 = 4.9\\text{ m}$ शीर्ष से नीचे (या पृथ्वी से $44.1 - 4.9 = 39.2\\text{ m}$ ऊपर)।",
    "concept_md_en": "### Detailed Solutions of Key Exercises\n\n**Q13 (Ball Thrown Upward at $49\\text{ m/s}$):** $u = 49\\text{ m/s}$, $v = 0$ at peak, $a = -9.8\\text{ m/s}^2$.\n- Max height: $h = \\frac{u^2}{2g} = \\frac{49^2}{19.6} = 122.5\\text{ m}$.\n- Time of ascent: $t = \\frac{49}{9.8} = 5\\text{ s}$; total time to return $= 2 \\times 5 = 10\\text{ s}$.\n\n**Q14 (Stone Dropped from $19.6\\text{ m}$):** $u = 0$, $h = 19.6\\text{ m}$, $g = 9.8\\text{ m/s}^2$.\n$$v^2 = 2(9.8)(19.6) = 19.6^2 \\implies v = 19.6\\text{ m/s}$$\n\n**Q18 (Ball Returns to Thrower in $6\\text{ s}$):** Ascent time $t = 3\\text{ s}$.\n- (a) Launch velocity: $u = gt = 9.8 \\times 3 = 29.4\\text{ m/s}$.\n- (b) Max height: $h = \\frac{29.4^2}{19.6} = 44.1\\text{ m}$.\n- (c) Position at $4\\text{ s}$: $1\\text{ s}$ after peak -> falls $\\frac{1}{2}(9.8)(1)^2 = 4.9\\text{ m}$ below peak ($39.2\\text{ m}$ above ground).",
    "exam_tip_hi": "ऊपर फेंकने वाले सवालों में हमेशा याद रखें: **ऊपर जाने का समय = नीचे आने का समय**! यदि कुल समय $6\\text{ s}$ दिया है, तो शीर्ष तक केवल $3\\text{ s}$ लें।",
    "exam_tip_en": "In vertical throw problems, **time of ascent = time of descent**! If total round-trip time is $6\\text{ s}$, use $3\\text{ s}$ to reach the top.",
    "glossary_terms": [
      {
        "term_hi": "ऊर्ध्वाधर प्रक्षेपण",
        "term_en": "Vertical Projection",
        "pronunciation_hi": "वर्टिकल प्रोजेक्शन",
        "definition_hi": "किसी वस्तु को सीधे ऊपर की ओर फेंकना, जहाँ अधिकतम ऊँचाई पर अंतिम वेग शून्य होता है।",
        "definition_en": "Throwing an object straight upward, where instantaneous velocity becomes zero at maximum height."
      },
      {
        "term_hi": "वायु प्रतिरोध",
        "term_en": "Air Resistance",
        "pronunciation_hi": "एयर रेसिस्टेंस",
        "definition_hi": "हवा द्वारा गिरती वस्तु पर ऊपर की ओर लगाया जाने वाला घर्षण बल (जो कागज़ की शीट को धीमा करता है)।",
        "definition_en": "Upward drag exerted by air on falling objects (which slows down an unfolded paper sheet)."
      }
    ],
    "quick_check": {
      "q_hi": "एक कागज़ की सीधी शीट और उसी कागज़ को मोड़कर बनाई गई गेंद में से हवा में कौन पहले गिरेगा और क्यों?",
      "q_en": "Between a flat sheet of paper and a crumpled ball of the same paper, which falls faster in air and why?",
      "answer_hi": "**मुड़ी हुई गेंद** पहले गिरेगी, क्योंकि सीधी शीट का क्षेत्रफल बड़ा होने से उस पर **वायु का प्रतिरोध** अधिक लगता है (निर्वात में दोनों साथ गिरेंगे)।",
      "answer_en": "The **crumpled ball** falls faster because the flat sheet experiences far greater **air resistance** (in vacuum both fall together)."
    }
  },
  {
    "id": "sci9-9-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड कक्षा 9 वार्षिक परीक्षा प्रश्न बैंक एवं मॉडल प्रश्नोत्तर",
    "heading_en": "6. BSEB Class 9 Annual Exam Question Bank & Model Solutions",
    "analogy_hi": "बिहार बोर्ड कक्षा 9 की परीक्षा में अध्याय 9 से $G$ का मान व मात्रक, द्रव्यमान-भार अंतर, चंद्रमा पर $1/6$ भार, और आर्किमिडीज सिद्धांत के अनुप्रयोग लगभग हर वर्ष पूछे जाते हैं।",
    "analogy_en": "BSEB Class 9 exams consistently ask the value & unit of $G$, mass vs weight, $1/6$ Moon weight, and Archimedes principle applications.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "गुरुत्वीय स्थिरांक (G) बनाम गुरुत्वीय त्वरण (g) — परीक्षा तुलना",
      "title_en": "Universal Constant (G) vs Acceleration Due to Gravity (g)",
      "caption_hi": "बिहार बोर्ड के 2-अंकीय व ऑब्जेक्टिव प्रश्नों का सीधा उत्तर।",
      "caption_en": "Direct answers for BSEB 2-mark and objective questions.",
      "headers_hi": [
        "गुण",
        "सार्वत्रिक स्थिरांक (G)",
        "गुरुत्वीय त्वरण (g)"
      ],
      "headers_en": [
        "Property",
        "Universal Constant (G)",
        "Gravity Acceleration (g)"
      ],
      "rows": [
        {
          "cells_hi": [
            "मान",
            "6.67 × 10^-11 (हर जगह नियत)",
            "9.8 m/s^2 (पृथ्वी की सतह पर औसत)"
          ],
          "cells_en": [
            "Value",
            "6.67 × 10^-11 (constant everywhere)",
            "9.8 m/s^2 (average on Earth surface)"
          ]
        },
        {
          "cells_hi": [
            "SI मात्रक",
            "N m^2 kg^-2",
            "m/s^2"
          ],
          "cells_en": [
            "SI Unit",
            "N m^2 kg^-2",
            "m/s^2"
          ]
        },
        {
          "cells_hi": [
            "राशि प्रकार",
            "अदिश राशि (Scalar)",
            "सदिश राशि (Vector — केंद्र की ओर)"
          ],
          "cells_en": [
            "Quantity Type",
            "Scalar quantity",
            "Vector quantity (toward centre)"
          ]
        },
        {
          "cells_hi": [
            "स्थान पर निर्भरता",
            "ब्रह्मांड में कहीं भी नहीं बदलता",
            "ऊँचाई, गहराई, ध्रुव-विषुवत व ग्रह के साथ बदलता है"
          ],
          "cells_en": [
            "Location Dependence",
            "Never changes anywhere in universe",
            "Varies with altitude, depth, poles/equator & planet"
          ]
        }
      ]
    },
    "concept_md_hi": "### मॉडल प्रश्नोत्तर (BSEB वार्षिक परीक्षा पैटर्न)\n\n**1. (2 अंक) दाब क्या है? इसका SI मात्रक लिखें और बताएँ कि स्कूल बैग की पट्टियाँ चौड़ी क्यों होती हैं?**\nउत्तर: प्रति एकांक क्षेत्रफल पर लगने वाले लंबवत बल (प्रणोद) को **दाब ($P = F/A$)** कहते हैं। इसका SI मात्रक **पास्कल ($\\text{Pa} = \\text{N/m}^2$)** है। चौड़ी पट्टियों से कंधे का संपर्क क्षेत्रफल $A$ बढ़ जाता है, जिससे दाब $P$ कम हो जाता है और बैग उठाना आरामदायक होता है।\n\n**2. (2 अंक) आर्किमिडीज का सिद्धांत लिखें और इसके दो अनुप्रयोग बताएँ।**\nउत्तर: जब किसी वस्तु को किसी तरल में पूर्ण या आंशिक रूप से डुबोया जाता है, तो उस पर ऊपर की ओर लगने वाला उत्प्लावन बल वस्तु द्वारा विस्थापित तरल के भार के बराबर होता है। अनुप्रयोग: (1) जहाज व पनडुब्बी निर्माण, (2) दूध की शुद्धता जाँचने वाला लैक्टोमीटर।\n\n**3. (5 अंक) गुरुत्वाकर्षण का सार्वत्रिक नियम लिखें, $g = GM/R^2$ संबंध स्थापित करें तथा द्रव्यमान और भार में 3 अंतर लिखें।**\nउत्तर: $F = G\\frac{Mm}{R^2}$ तथा $F = mg$ को बराबर करने पर $mg = G\\frac{Mm}{R^2} \\implies g = \\frac{GM}{R^2}$। द्रव्यमान (अदिश, $\\text{kg}$, नियत) तथा भार (सदिश, $\\text{N}$, $W = mg$, स्थान से परिवर्तनीय)।",
    "concept_md_en": "### Model Q&A (BSEB Annual Exam Pattern)\n\n**1. (2 Marks) Define pressure, state its SI unit, and explain why school bags have wide straps.**\nAnswer: Pressure is perpendicular thrust per unit area ($P = F/A$), SI unit **Pascal ($\\text{Pa} = \\text{N/m}^2$)**. Wide straps increase contact area $A$, lowering pressure $P$ on the shoulders.\n\n**2. (2 Marks) State Archimedes Principle and give two applications.**\nAnswer: When immersed fully or partially in a fluid, a body experiences an upward buoyant force equal to the weight of the fluid displaced. Applications: (1) Ships & submarines, (2) Lactometer for milk purity.\n\n**3. (5 Marks) State Universal Law of Gravitation, derive $g = GM/R^2$, and write 3 differences between mass and weight.**\nAnswer: Equating $mg = G\\frac{Mm}{R^2}$ gives $g = \\frac{GM}{R^2}$. Contrast mass (scalar, $\\text{kg}$, constant) vs weight (vector, $\\text{N}$, varies with $g$).",
    "exam_tip_hi": "यदि प्रश्न $1\\text{ kg}$ द्रव्यमान का पृथ्वी पर भार पूछे तो उत्तर $1\\text{ kg}$ नहीं, बल्कि **$9.8\\text{ N}$** ($W = 1 \\times 9.8$) लिखें!",
    "exam_tip_en": "If asked for the *weight* of a $1\\text{ kg}$ mass on Earth, write **$9.8\\text{ N}$** ($W = mg$), NOT $1\\text{ kg}$!",
    "glossary_terms": [
      {
        "term_hi": "लैक्टोमीटर",
        "term_en": "Lactometer",
        "pronunciation_hi": "लैक्टोमीटर",
        "definition_hi": "आर्किमिडीज सिद्धांत पर आधारित यंत्र जो दूध के घनत्व से उसकी शुद्धता की जाँच करता है।",
        "definition_en": "Archimedes-principle instrument checking milk purity via its density."
      },
      {
        "term_hi": "हाइड्रोमीटर",
        "term_en": "Hydrometer",
        "pronunciation_hi": "हाइड्रोमीटर",
        "definition_hi": "द्रवों का घनत्व या आपेक्षिक घनत्व मापने का उपकरण।",
        "definition_en": "Instrument used to measure the density or relative density of liquids."
      }
    ],
    "quick_check": {
      "q_hi": "पृथ्वी के ठीक केंद्र पर किसी वस्तु का भार कितना होगा?",
      "q_en": "What is the weight of an object at the exact centre of the Earth?",
      "answer_hi": "पृथ्वी के केंद्र पर $g = 0$ होता है, अतः वस्तु का भार $W = mg = 0\\text{ N}$ होगा (जबकि द्रव्यमान वही रहेगा)।",
      "answer_en": "At Earth centre $g = 0$, so weight $W = mg = 0\\text{ N}$ (while mass remains unchanged)."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [
    {
      "latex": "F = G\\frac{M m}{d^2}",
      "label_hi": "गुरुत्वाकर्षण का सार्वत्रिक नियम",
      "label_en": "Universal Law of Gravitation",
      "when_to_use_hi": "दो पिंडों के बीच आकर्षण बल या दूरी-परिवर्तन अनुपात में।",
      "when_to_use_en": "For attraction force or inverse-square distance scaling."
    },
    {
      "latex": "g = \\frac{G M}{R^2} = 9.8\\text{ m/s}^2",
      "label_hi": "गुरुत्वीय त्वरण (g)",
      "label_en": "Acceleration Due to Gravity (g)",
      "when_to_use_hi": "ग्रह के द्रव्यमान व त्रिज्या से g निकालने के लिए।",
      "when_to_use_en": "To relate g with planetary mass M and radius R."
    },
    {
      "latex": "W = m g,\\quad W_{\\text{moon}} = \\frac{1}{6} W_{\\text{earth}}",
      "label_hi": "भार और चंद्रमा पर भार",
      "label_en": "Weight & Lunar Weight",
      "when_to_use_hi": "पृथ्वी या चंद्रमा पर किसी वस्तु का भार निकालने के लिए।",
      "when_to_use_en": "To compute weight on Earth or the Moon."
    },
    {
      "latex": "P = \\frac{F}{A},\\quad \\rho = \\frac{m}{V}",
      "label_hi": "दाब (पास्कल) व घनत्व",
      "label_en": "Pressure (Pascal) & Density",
      "when_to_use_hi": "प्रणोद-दाब तथा तैरने-डूबने के घनत्व प्रश्नों में।",
      "when_to_use_en": "In thrust-pressure and flotation density numericals."
    }
  ],
  "key_dates_or_facts": [
    {
      "tag": "G Value",
      "fact_hi": "G = 6.67 × 10^-11 N m²/kg² (हेनरी कैवेंडिश द्वारा सुग्राही तुला से ज्ञात)।",
      "fact_en": "G = 6.67 × 10^-11 N m²/kg² (measured by Henry Cavendish using a sensitive balance)."
    },
    {
      "tag": "Poles vs Equator",
      "fact_hi": "ध्रुवों पर पृथ्वी की त्रिज्या कम होने से g का मान ध्रुवों पर अधिकतम और विषुवत वृत्त पर न्यूनतम होता है।",
      "fact_en": "Smaller polar radius makes g maximum at poles and minimum at the equator."
    },
    {
      "tag": "Pressure Unit",
      "fact_hi": "दाब का SI मात्रक पास्कल (Pa = N/m²) है; आपेक्षिक घनत्व का कोई मात्रक नहीं होता।",
      "fact_en": "SI unit of pressure is Pascal (Pa = N/m²); relative density is unitless."
    },
    {
      "tag": "Archimedes Devices",
      "fact_hi": "लैक्टोमीटर (दूध शुद्धता), हाइड्रोमीटर (द्रव घनत्व), जहाज और पनडुब्बी आर्किमिडीज सिद्धांत पर आधारित हैं।",
      "fact_en": "Lactometer, hydrometer, ships, and submarines operate on Archimedes Principle."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "चंद्रमा पर वस्तु का द्रव्यमान (kg) भी 1/6 कर देना।",
      "mistake_en": "Dividing mass (in kg) by 6 on the Moon.",
      "fix_hi": "केवल भार (N) 1/6 होता है; द्रव्यमान (kg) हर जगह बिल्कुल समान रहता है!",
      "fix_en": "Only weight (in N) becomes 1/6; mass (in kg) stays identical everywhere!"
    },
    {
      "mistake_hi": "G और g के SI मात्रकों की अदला-बदली कर देना।",
      "mistake_en": "Swapping the SI units of G and g.",
      "fix_hi": "G = N m²/kg² (सार्वत्रिक) तथा g = m/s² (त्वरण)।",
      "fix_en": "G = N m²/kg² (universal constant) and g = m/s² (acceleration)."
    },
    {
      "mistake_hi": "ऊपर फेंकने पर भी g को +9.8 ले लेना।",
      "mistake_en": "Using +9.8 m/s² for upward vertical projection.",
      "fix_hi": "ऊपर फेंकने पर वेग घटता है, अतः a = -g लें और शीर्ष पर v = 0 रखें।",
      "fix_en": "Velocity decreases going up, so use a = -g and v = 0 at peak."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "गुरुत्वाकर्षण का सार्वत्रिक नियम व G का मात्रक",
      "topic_en": "Universal Law of Gravitation & Unit of G",
      "years": [
        "2022",
        "2023",
        "2024"
      ],
      "expected_marks": 2
    },
    {
      "topic_hi": "द्रव्यमान और भार में अंतर व चंद्रमा पर भार",
      "topic_en": "Mass vs Weight & Weight on Moon",
      "years": [
        "2021",
        "2023",
        "2024"
      ],
      "expected_marks": 2
    },
    {
      "topic_hi": "आर्किमिडीज सिद्धांत, उत्प्लावकता व अनुप्रयोग",
      "topic_en": "Archimedes Principle & Applications",
      "years": [
        "2022",
        "2024",
        "2025"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "ऊर्ध्वाधर ऊपर फेंकी गेंद के संख्यात्मक",
      "topic_en": "Vertical Projection Free-Fall Numericals",
      "years": [
        "2023",
        "2025"
      ],
      "expected_marks": 5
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
  'bseb-9-sci-ch9',
  3,
  'छात्र सार्वत्रिक गुरुत्वाकर्षण नियम व g = GM/R² का संबंध समझेंगे, द्रव्यमान-भार का अंतर स्पष्ट करेंगे और पानी-बोतल प्रयोग से उत्प्लावकता व आर्किमिडीज सिद्धांत की पुष्टि करेंगे।',
  'Students will master the universal law of gravitation and g = GM/R², contrast mass vs weight, and verify buoyancy & Archimedes principle via a live water-bottle experiment.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "सार्वत्रिक नियम, G का मान और मुक्त पतन (g = 9.8 m/s²)",
    "phase_en": "Universal Law, Constant G & Free Fall (g = 9.8 m/s²)",
    "teacher_action_hi": "एक किताब और उसके ऊपर कागज़ रखकर साथ गिराएँ — वायु प्रतिरोध हटने से दोनों साथ गिरते हैं! फिर बोर्ड पर F = GMm/d² से g = GM/R² सिद्ध करें।",
    "teacher_action_en": "Drop a book with a paper sheet resting on top — removing air drag lets both hit together! Then derive g = GM/R² from F = GMm/d² on the board.",
    "student_check_hi": "पूछें: यदि दूरी 3 गुनी कर दी जाए तो गुरुत्व बल कितना रह जाएगा? (1/9 भाग)",
    "student_check_en": "Ask: If distance triples, what fraction of gravitational force remains? (1/9)"
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "द्रव्यमान बनाम भार, चंद्रमा पर 1/6 भार व मुक्त पतन न्यूमेरिकल",
    "phase_en": "Mass vs Weight, Lunar 1/6 Weight & Free-Fall Numericals",
    "teacher_action_hi": "5-बिंदु तुलना तालिका बनवाकर 10 kg वस्तु का पृथ्वी (98 N) व चंद्रमा (16.33 N) पर भार निकलवाएँ। फिर 49 m/s से ऊपर फेंकी गेंद का न्यूमेरिकल हल कराएँ।",
    "teacher_action_en": "Build the 5-point comparison table and compute Earth (98 N) vs Moon (16.33 N) weight for 10 kg. Solve the 49 m/s vertical throw numerical.",
    "student_check_hi": "जाँचें: 12 kg द्रव्यमान का चंद्रमा पर द्रव्यमान क्या होगा? (12 kg ही!)",
    "student_check_en": "Trick check: What is the mass of a 12 kg body on the Moon? (Still 12 kg!)"
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "प्रणोद-दाब, उत्प्लावकता, आर्किमिडीज सिद्धांत व आपेक्षिक घनत्व",
    "phase_en": "Thrust-Pressure, Buoyancy, Archimedes & Relative Density",
    "teacher_action_hi": "बाल्टी में बंद खाली प्लास्टिक बोतल को हाथ से दबाकर ऊपर धकेलता उत्प्लावन बल महसूस कराएँ। फिर कील बनाम जहाज और लैक्टोमीटर-हाइड्रोमीटर समझाएँ।",
    "teacher_action_en": "Let students push a sealed empty plastic bottle into a bucket of water to feel upward buoyant force. Explain iron nail vs ship and lactometer.",
    "student_check_hi": "पूछें: 50 g वस्तु का आयतन 20 cm³ है — तैरेगी या डूबेगी? (घनत्व 2.5 > 1 -> डूबेगी)",
    "student_check_en": "Ask: Will a 50 g object of volume 20 cm³ float or sink? (Density 2.5 > 1 -> Sinks)"
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड सूत्र बॉक्स: गुरुत्वाकर्षण व उत्प्लावकता",
    "heading_en": "Blackboard Formula Box: Gravitation & Buoyancy",
    "points_hi": [
      "F = G M m / d²  |  G = 6.67 × 10⁻¹¹ N m²/kg²",
      "g = G M / R² = 9.8 m/s² (ध्रुवों पर अधिकतम)",
      "W = m g (N)  |  चंद्रमा पर भार = 1/6 × पृथ्वी पर भार",
      "दाब P = F / A (पास्कल, Pa = N/m²)",
      "घनत्व = m / V  |  आपेक्षिक घनत्व = पदार्थ घनत्व / जल घनत्व (मात्रकहीन)"
    ],
    "points_en": [
      "F = G M m / d²  |  G = 6.67 × 10⁻¹¹ N m²/kg²",
      "g = G M / R² = 9.8 m/s² (maximum at poles)",
      "W = m g (N)  |  W_moon = (1/6) × W_earth",
      "Pressure P = F / A (Pascal, Pa = N/m²)",
      "Density = m / V  |  Relative Density = rho_sub / rho_water (unitless)"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "प्लास्टिक बोतल उत्प्लावन व किताब-कागज़ मुक्त पतन (शून्य-लागत प्रयोग)",
    "title_en": "Bottle Buoyancy & Book-Paper Free Fall (Zero-Cost Demo)",
    "materials_hi": "पानी भरी बाल्टी, ढक्कन बंद खाली प्लास्टिक बोतल, एक पाठ्यपुस्तक, कागज़ की शीट",
    "materials_en": "Bucket of water, capped empty plastic bottle, textbook, sheet of paper",
    "steps_hi": "पहले किताब पर कागज़ रखकर साथ गिराकर दिखाएँ कि g द्रव्यमान पर निर्भर नहीं। फिर बोतल को पानी में दबाकर उत्प्लावन बल का प्रत्यक्ष अनुभव करें।",
    "steps_en": "First drop paper flat atop a textbook to prove g is mass-independent. Next push the capped bottle underwater to feel buoyant upthrust firsthand."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "द्रव्यमान और भार में 4 अंतर तथा G और g में 3 अंतर तालिका बनाकर लिखें।",
    "task_en": "Tabulate 4 differences between mass & weight and 3 differences between G & g."
  },
  {
    "level": "BOARD",
    "task_hi": "एक गेंद 49 m/s के वेग से ऊर्ध्वाधर ऊपर फेंकी जाती है। अधिकतम ऊँचाई और पृथ्वी पर लौटने का कुल समय ज्ञात करें (g = 9.8 m/s²)।",
    "task_en": "A ball is thrown vertically upward at 49 m/s. Find maximum height and total time to return (g = 9.8 m/s²)."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "500 g के सीलबंद पैकेट का आयतन 350 cm³ है। गणना कर बताएँ कि यह पानी में तैरेगा या डूबेगा और कितने ग्राम पानी विस्थापित करेगा?",
    "task_en": "A 500 g sealed packet has volume 350 cm³. Calculate whether it floats or sinks in water and the mass of water displaced."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र सोचते हैं कि भारी पत्थर हल्के पत्थर की तुलना में निर्वात में भी तेज़ गिरता है।",
    "misconception_en": "Students think a heavier stone falls faster than a lighter one even in vacuum.",
    "correction_hi": "g = GM/R² में गिरती वस्तु का द्रव्यमान m नहीं आता — हवा न होने पर सभी वस्तुएँ समान त्वरण 9.8 m/s² से गिरती हैं।",
    "correction_en": "Object mass m cancels in g = GM/R² — absent air drag, all objects fall with identical acceleration 9.8 m/s²."
  },
  {
    "misconception_hi": "छात्र समझते हैं कि चंद्रमा पर जाने पर द्रव्यमान (kg) भी 1/6 हो जाता है।",
    "misconception_en": "Students assume mass in kg also drops to 1/6 on the Moon.",
    "correction_hi": "दोहराएँ: द्रव्यमान पदार्थ की मात्रा है जो कभी नहीं बदलती; केवल भार (न्यूटन में) 1/6 होता है।",
    "correction_en": "Reinforce: mass is matter content and stays invariant; only weight (in Newtons) becomes 1/6."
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
    '10000030-0009-4000-8000-000000000001', 'bseb-9-sci', 'bseb-9-sci-ch9', 'Universal Law & G', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Class 9',
    'गुरुत्वाकर्षण का सार्वत्रिक सूत्र तथा G का मान व SI मात्रक क्या है?',
    'What is the Universal Law of Gravitation formula and the value & SI unit of G?',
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
  "front_hi": "सार्वत्रिक गुरुत्वाकर्षण बल का सूत्र तथा G का संख्यात्मक मान व SI मात्रक बताएँ।",
  "front_en": "State the universal gravitation formula along with the value and SI unit of G.",
  "back_hi": "F = G M m / d²  |  G = 6.67 × 10⁻¹¹ N m²/kg² (ब्रह्मांड में हर जगह नियत)।",
  "back_en": "F = G M m / d²  |  G = 6.67 × 10⁻¹¹ N m²/kg² (constant throughout the universe).",
  "mnemonic_hi": "6.67 × 10^-11, मात्रक: न्यूटन-मीटर² प्रति किग्रा²!",
  "mnemonic_en": "6.67 × 10^-11 N m²/kg² everywhere!",
  "formula_latex": "F = G\\frac{M m}{d^2},\\quad G = 6.67 \\times 10^{-11}\\text{ N m}^2\\text{/kg}^2"
}$json$::jsonb,
    true
  ),
  (
    '10000030-0009-4000-8000-000000000002', 'bseb-9-sci', 'bseb-9-sci-ch9', 'Pressure & Buoyancy', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Class 9',
    'दाब (Pressure), घनत्व (Density) और आपेक्षिक घनत्व के सूत्र व मात्रक क्या हैं?',
    'What are the formulas and SI units of Pressure, Density, and Relative Density?',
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
  "front_hi": "दाब, घनत्व और आपेक्षिक घनत्व के सूत्र और उनके SI मात्रक बताएँ।",
  "front_en": "State the formulas and SI units of Pressure, Density, and Relative Density.",
  "back_hi": "दाब P = F/A (SI: पास्कल Pa = N/m²) | घनत्व ρ = m/V (kg/m³) | आपेक्षिक घनत्व = ρ_पदार्थ/ρ_जल (मात्रकहीन!)।",
  "back_en": "Pressure P = F/A (Pa = N/m²) | Density ρ = m/V (kg/m³) | Relative Density = ρ_sub/ρ_water (Unitless!).",
  "mnemonic_hi": "दाब = पास्कल, आपेक्षिक घनत्व = कोई मात्रक नहीं!",
  "mnemonic_en": "Pressure = Pascal, Relative Density = No unit!",
  "formula_latex": "P = \\frac{F}{A},\\quad \\rho = \\frac{m}{V},\\quad \\text{RD} = \\frac{\\rho_{\\text{sub}}}{\\rho_{\\text{water}}}"
}$json$::jsonb,
    true
  ),
  (
    '10000030-0009-4000-8000-000000000003', 'bseb-9-sci', 'bseb-9-sci-ch9', 'Gravitation Quantities & Units', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB Class 9',
    'स्तंभ A की राशियों/यंत्रों को स्तंभ B के सही SI मात्रक या उपयोग से मिलाएँ:',
    'Match each quantity/instrument in Column A with its exact SI unit or use in Column B:',
    NULL, NULL,
    'दाब का मात्रक पास्कल और आपेक्षिक घनत्व मात्रकहीन है।',
    'Pressure is measured in Pascal and relative density has no unit.',
    'दाब (पास्कल), भार (न्यूटन), आपेक्षिक घनत्व (मात्रकहीन), लैक्टोमीटर (दूध की शुद्धता)।',
    'Pressure (Pascal), Weight (Newton), Relative Density (Unitless), Lactometer (Milk purity).',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "सही जोड़े मिलाएँ",
  "instruction_en": "Match each item to its exact SI unit or function",
  "pairs": [
    {
      "id": "g1",
      "left_hi": "दाब (Pressure)",
      "left_en": "Pressure",
      "right_hi": "पास्कल (Pa = N/m²)",
      "right_en": "Pascal (Pa = N/m²)"
    },
    {
      "id": "g2",
      "left_hi": "भार (Weight)",
      "left_en": "Weight",
      "right_hi": "न्यूटन (N)",
      "right_en": "Newton (N)"
    },
    {
      "id": "g3",
      "left_hi": "आपेक्षिक घनत्व (RD)",
      "left_en": "Relative Density",
      "right_hi": "मात्रकहीन (Unitless)",
      "right_en": "Unitless (No unit)"
    },
    {
      "id": "g4",
      "left_hi": "लैक्टोमीटर (Lactometer)",
      "left_en": "Lactometer",
      "right_hi": "दूध की शुद्धता की जाँच",
      "right_en": "Testing purity of milk"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000030-0009-4000-8000-000000000004', 'bseb-9-sci', 'bseb-9-sci-ch9', 'Buoyancy Forces Diagram', 'PRACTICE', 'DIAGRAM_LABEL', 'BOARD', 'BSEB Class 9',
    'जल में डूबे गुटके के आरेख में अंकित (1), (2) और (3) को सही नाम से पहचानें:',
    'Identify labeled parts (1), (2), and (3) on the submerged block buoyancy diagram:',
    NULL, NULL,
    'ऊपर की ओर लगने वाला बल उत्प्लावन बल और नीचे की ओर भार है।',
    'The upward arrow is buoyant force and the downward arrow is weight.',
    '(1) ऊपर की ओर उत्प्लावन बल, (2) नीचे की ओर गुरुत्वीय भार W = mg, (3) विस्थापित जल का स्तर।',
    '(1) Upward buoyant force, (2) Downward weight W = mg, (3) Displaced water level.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    $json${
  "kind": "DIAGRAM_LABEL",
  "instruction_hi": "चित्र में 1, 2 और 3 के सही नाम चुनें",
  "instruction_en": "Choose the exact label for markers 1, 2, and 3",
  "diagram": {
    "type": "SVG_DIAGRAM",
    "title_hi": "द्रव में डूबी वस्तु पर कार्यरत बल पहचानें",
    "title_en": "Identify Forces on an Immersed Body in Water",
    "caption_hi": "बीकर में जल के अंदर गुटके पर दो प्रमुख बल व जल स्तर चिह्नित हैं।",
    "caption_en": "Two forces and the water surface are marked inside the beaker.",
    "viewBox": "0 0 560 230",
    "elements": [
      {
        "kind": "rect",
        "x": 150,
        "y": 35,
        "width": 260,
        "height": 175,
        "rx": 6,
        "fill": "#F8FAFC",
        "stroke": "#334155",
        "strokeWidth": 3
      },
      {
        "kind": "rect",
        "x": 153,
        "y": 80,
        "width": 254,
        "height": 127,
        "fill": "#DBEAFE",
        "stroke": "#3B82F6",
        "strokeWidth": 1.5
      },
      {
        "kind": "rect",
        "x": 235,
        "y": 112,
        "width": 90,
        "height": 56,
        "rx": 6,
        "fill": "#FEF3C7",
        "stroke": "#B45309",
        "strokeWidth": 2.5
      },
      {
        "kind": "arrow",
        "x1": 280,
        "y1": 112,
        "x2": 280,
        "y2": 45,
        "stroke": "#059669",
        "strokeWidth": 3.5
      },
      {
        "kind": "arrow",
        "x1": 280,
        "y1": 168,
        "x2": 280,
        "y2": 222,
        "stroke": "#DC2626",
        "strokeWidth": 3.5
      },
      {
        "kind": "circle",
        "cx": 280,
        "cy": 68,
        "r": 7,
        "fill": "#059669"
      },
      {
        "kind": "circle",
        "cx": 280,
        "cy": 196,
        "r": 7,
        "fill": "#DC2626"
      },
      {
        "kind": "circle",
        "cx": 370,
        "cy": 80,
        "r": 7,
        "fill": "#1E3A8A"
      },
      {
        "kind": "label",
        "x": 302,
        "y": 72,
        "text_hi": "(1)",
        "text_en": "(1)",
        "fill": "#059669",
        "fontSize": 15,
        "anchor": "start",
        "bold": true
      },
      {
        "kind": "label",
        "x": 302,
        "y": 200,
        "text_hi": "(2)",
        "text_en": "(2)",
        "fill": "#DC2626",
        "fontSize": 15,
        "anchor": "start",
        "bold": true
      },
      {
        "kind": "label",
        "x": 370,
        "y": 65,
        "text_hi": "(3)",
        "text_en": "(3)",
        "fill": "#1E3A8A",
        "fontSize": 15,
        "anchor": "middle",
        "bold": true
      }
    ]
  },
  "hotspots": [
    {
      "id": "h1",
      "x": 280,
      "y": 68,
      "label_code": "1",
      "answer_hi": "उत्प्लावन बल (ऊपर की ओर)",
      "answer_en": "Buoyant force (upward)",
      "options_hi": [
        "उत्प्लावन बल (ऊपर की ओर)",
        "वस्तु का भार W = mg (नीचे)",
        "द्रव की ऊपरी सतह"
      ],
      "options_en": [
        "Buoyant force (upward)",
        "Weight of object W = mg (downward)",
        "Upper liquid surface"
      ]
    },
    {
      "id": "h2",
      "x": 280,
      "y": 196,
      "label_code": "2",
      "answer_hi": "वस्तु का भार W = mg (नीचे)",
      "answer_en": "Weight of object W = mg (downward)",
      "options_hi": [
        "उत्प्लावन बल (ऊपर की ओर)",
        "वस्तु का भार W = mg (नीचे)",
        "द्रव की ऊपरी सतह"
      ],
      "options_en": [
        "Buoyant force (upward)",
        "Weight of object W = mg (downward)",
        "Upper liquid surface"
      ]
    },
    {
      "id": "h3",
      "x": 370,
      "y": 80,
      "label_code": "3",
      "answer_hi": "द्रव की ऊपरी सतह",
      "answer_en": "Upper liquid surface",
      "options_hi": [
        "उत्प्लावन बल (ऊपर की ओर)",
        "वस्तु का भार W = mg (नीचे)",
        "द्रव की ऊपरी सतह"
      ],
      "options_en": [
        "Buoyant force (upward)",
        "Weight of object W = mg (downward)",
        "Upper liquid surface"
      ]
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000030-0009-4000-8000-000000000005', 'bseb-9-sci', 'bseb-9-sci-ch9', 'Archimedes Principle Rule', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB Class 9',
    'आर्किमिडीज के सिद्धांत का सटीक वैज्ञानिक कथन बनाएँ:',
    'Assemble the exact scientific statement of Archimedes Principle:',
    NULL, NULL,
    'उत्प्लावन बल वस्तु द्वारा हटाए गए किसके बराबर होता है?',
    'Buoyant force equals what property of the displaced fluid?',
    'किसी तरल में डूबी वस्तु पर उत्प्लावन बल उसके द्वारा विस्थापित तरल के भार के बराबर होता है।',
    'The buoyant force on an immersed object equals the weight of the fluid displaced by it.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "सही क्रम में शब्दों को जोड़कर आर्किमिडीज सिद्धांत बनाएँ:",
  "prompt_en": "Arrange tokens to form Archimedes Principle:",
  "grammar_formula": "Buoyant Force = Weight of Displaced Fluid",
  "tokens": [
    "डूबी",
    "वस्तु",
    "पर",
    "उत्प्लावन",
    "बल",
    "विस्थापित",
    "तरल",
    "के",
    "भार",
    "के",
    "बराबर",
    "होता",
    "है"
  ],
  "distractors": [
    "आयतन",
    "आधा",
    "शून्य"
  ],
  "correct_sentence": "डूबी वस्तु पर उत्प्लावन बल विस्थापित तरल के भार के बराबर होता है",
  "pronunciation_hi": "डूबी वस्तु पर उत्प्लावन बल विस्थापित तरल के भार के बराबर होता है"
}$json$::jsonb,
    true
  ),
  (
    '10000030-0009-4000-8000-000000000006', 'bseb-9-sci', 'bseb-9-sci-ch9', 'Flotation Density Test', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB Class 9',
    'प्रयोगशाला परिदृश्य: छात्र ने $500\text{ g}$ के एक सीलबंद प्लास्टिक पैकेट का आयतन $350\text{ cm}^3$ मापा। पानी ($1\text{ g/cm}^3$) में डालने पर क्या होगा?',
    'Lab Scenario: A student measures a $500\text{ g}$ sealed packet with volume $350\text{ cm}^3$. What happens when placed in water ($1\text{ g/cm}^3$)?',
    NULL, NULL,
    'पहले $\rho = m / V = 500 / 350$ निकालें और $1\text{ g/cm}^3$ से तुलना करें।',
    'First compute $\rho = m / V = 500 / 350$ and compare with $1\text{ g/cm}^3$.',
    'पैकेट का घनत्व $= 500 / 350 \approx 1.43\text{ g/cm}^3 > 1\text{ g/cm}^3$, अतः पैकेट डूब जाएगा और $350\text{ g}$ पानी विस्थापित करेगा।',
    'Packet density $= 500 / 350 \approx 1.43\text{ g/cm}^3 > 1\text{ g/cm}^3$, so it sinks and displaces $350\text{ g}$ of water.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "RIBBON_DETECTIVE",
  "scene_title_hi": "घनत्व व तैरने-डूबने का परीक्षण",
  "scene_title_en": "Density & Flotation Test Lab",
  "prompt_hi": "सही वैज्ञानिक निष्कर्ष चुनें:",
  "prompt_en": "Select the scientifically accurate prediction:",
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "पैकेट तैरेगा क्योंकि वह प्लास्टिक का बना है",
      "label_en": "The packet floats because it is made of plastic"
    },
    {
      "id": "c2",
      "icon": "Sparkles",
      "label_hi": "पैकेट आधा तैरेगा और 500 g पानी हटाएगा",
      "label_en": "The packet half-floats and displaces 500 g of water"
    },
    {
      "id": "c3",
      "icon": "Search",
      "label_hi": "घनत्व 1.43 g/cm³ > 1 होने से पैकेट डूबेगा और 350 g पानी हटाएगा",
      "label_en": "Density 1.43 g/cm³ > 1 so it sinks and displaces 350 g of water"
    },
    {
      "id": "c4",
      "icon": "List",
      "label_hi": "पैकेट बिल्कुल पानी नहीं हटाएगा",
      "label_en": "The packet displaces zero water"
    }
  ],
  "correct_choice_id": "c3"
}$json$::jsonb,
    true
  ),
  (
    '10000030-0009-4000-8000-000000000007', 'bseb-9-sci', 'bseb-9-sci-ch9', 'Value of G', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    'सार्वत्रिक गुरुत्वीय स्थिरांक ($G$) का मान क्या होता है?',
    'What is the value of the Universal Gravitational Constant ($G$)?',
    $json$[{"key":"A","text_hi":"$6.67 \\times 10^{-11}\\text{ N m}^2\\text{ kg}^{-2}$","text_en":"$6.67 \\times 10^{-11}\\text{ N m}^2\\text{ kg}^{-2}$"},{"key":"B","text_hi":"$9.8\\text{ m/s}^2$","text_en":"$9.8\\text{ m/s}^2$"},{"key":"C","text_hi":"$6.67 \\times 10^{11}\\text{ N m}^2\\text{ kg}^{-2}$","text_en":"$6.67 \\times 10^{11}\\text{ N m}^2\\text{ kg}^{-2}$"},{"key":"D","text_hi":"$1.67 \\times 10^{-11}\\text{ N/kg}$","text_en":"$1.67 \\times 10^{-11}\\text{ N/kg}$"}]$json$::jsonb, 'A',
    '$10$ की घात ऋणात्मक ($-11$) होती है।',
    'The power of $10$ is negative ($-11$).',
    'हेनरी कैवेंडिश द्वारा ज्ञात $G = 6.67 \times 10^{-11}\text{ N m}^2\text{ kg}^{-2}$।',
    'Measured by Cavendish: $G = 6.67 \times 10^{-11}\text{ N m}^2\text{ kg}^{-2}$.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000030-0009-4000-8000-000000000008', 'bseb-9-sci', 'bseb-9-sci-ch9', 'Moon Weight Ratio', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'यदि किसी वस्तु का पृथ्वी पर भार $60\text{ N}$ है, तो चंद्रमा की सतह पर उसका भार कितना होगा?',
    'If an object weighs $60\text{ N}$ on Earth, what will be its weight on the surface of the Moon?',
    $json$[{"key":"A","text_hi":"$60\\text{ N}$","text_en":"$60\\text{ N}$"},{"key":"B","text_hi":"$10\\text{ N}$","text_en":"$10\\text{ N}$"},{"key":"C","text_hi":"$6\\text{ N}$","text_en":"$6\\text{ N}$"},{"key":"D","text_hi":"$360\\text{ N}$","text_en":"$360\\text{ N}$"}]$json$::jsonb, 'B',
    'चंद्रमा पर भार पृथ्वी के भार का $\frac{1}{6}$ होता है।',
    'Weight on the Moon is $\frac{1}{6}$ of weight on Earth.',
    '$W_{\text{moon}} = \frac{1}{6} \times 60 = 10\text{ N}$।',
    '$W_{\text{moon}} = \frac{1}{6} \times 60 = 10\text{ N}$.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000030-0009-4000-8000-000000000009', 'bseb-9-sci', 'bseb-9-sci-ch9', 'SI Unit of Pressure', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2022',
    'दाब (Pressure) का SI मात्रक क्या होता है?',
    'What is the SI unit of pressure?',
    $json$[{"key":"A","text_hi":"न्यूटन (N)","text_en":"Newton (N)"},{"key":"B","text_hi":"जूल (J)","text_en":"Joule (J)"},{"key":"C","text_hi":"पास्कल (Pa या $\\text{N/m}^2$)","text_en":"Pascal (Pa or $\\text{N/m}^2$)"},{"key":"D","text_hi":"वाट (W)","text_en":"Watt (W)"}]$json$::jsonb, 'C',
    'दाब = बल / क्षेत्रफल = $\text{N/m}^2$।',
    'Pressure = Force / Area = $\text{N/m}^2$.',
    'दाब का SI मात्रक $\text{N/m}^2$ है, जिसे वैज्ञानिक ब्लेज़ पास्कल के सम्मान में **पास्कल (Pa)** कहते हैं।',
    'SI unit of pressure is $\text{N/m}^2$, named **Pascal (Pa)** after Blaise Pascal.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000030-0009-4000-8000-000000000010', 'bseb-9-sci', 'bseb-9-sci-ch9', 'Inverse Square Distance', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2023',
    'यदि दो वस्तुओं के बीच की दूरी को आधा ($d/2$) कर दिया जाए, तो उनके बीच गुरुत्वाकर्षण बल हो जाएगा:',
    'If the distance between two objects is reduced to half ($d/2$), the gravitational force between them becomes:',
    $json$[{"key":"A","text_hi":"आधा ($F/2$)","text_en":"Half ($F/2$)"},{"key":"B","text_hi":"एक-चौथाई ($F/4$)","text_en":"One-fourth ($F/4$)"},{"key":"C","text_hi":"दोगुना ($2F$)","text_en":"Twice ($2F$)"},{"key":"D","text_hi":"चार गुना ($4F$)","text_en":"Four times ($4F$)"}]$json$::jsonb, 'D',
    '$F \propto 1/d^2$ में $d$ के स्थान पर $d/2$ रखें।',
    'Substitute $d/2$ into $F \propto 1/d^2$.',
    '$F'' = \frac{GMm}{(d/2)^2} = 4\frac{GMm}{d^2} = 4F$।',
    '$F'' = \frac{GMm}{(d/2)^2} = 4F$.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000030-0009-4000-8000-000000000011', 'bseb-9-sci', 'bseb-9-sci-ch9', 'Gravity at Poles', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    'पृथ्वी की सतह पर गुरुत्वीय त्वरण ($g$) का मान कहाँ अधिकतम होता है?',
    'Where on Earth surface is the value of acceleration due to gravity ($g$) maximum?',
    $json$[{"key":"A","text_hi":"ध्रुवों (Poles) पर","text_en":"At the Poles"},{"key":"B","text_hi":"विषुवत वृत्त (Equator) पर","text_en":"At the Equator"},{"key":"C","text_hi":"पृथ्वी के केंद्र पर","text_en":"At the centre of Earth"},{"key":"D","text_hi":"पर्वत की चोटी पर","text_en":"At a mountain peak"}]$json$::jsonb, 'A',
    'ध्रुवों पर पृथ्वी थोड़ी चपटी होने से त्रिज्या $R$ सबसे कम होती है।',
    'Earth is flattened at the poles so radius $R$ is smallest there.',
    '$g = GM/R^2$ के अनुसार त्रिज्या $R$ सबसे कम होने के कारण ध्रुवों पर $g$ का मान अधिकतम होता है।',
    'Since $g = GM/R^2$ and polar radius $R$ is smallest, $g$ is maximum at the poles.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000030-0009-4000-8000-000000000012', 'bseb-9-sci', 'bseb-9-sci-ch9', 'Relative Density Unit', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2023',
    'आपेक्षिक घनत्व (Relative Density) का SI मात्रक क्या होता है?',
    'What is the SI unit of Relative Density?',
    $json$[{"key":"A","text_hi":"$\\text{kg/m}^3$","text_en":"$\\text{kg/m}^3$"},{"key":"B","text_hi":"कोई मात्रक नहीं (मात्रकहीन)","text_en":"No unit (Unitless)"},{"key":"C","text_hi":"$\\text{g/cm}^3$","text_en":"$\\text{g/cm}^3$"},{"key":"D","text_hi":"$\\text{N/m}^2$","text_en":"$\\text{N/m}^2$"}]$json$::jsonb, 'B',
    'यह दो समान भौतिक राशियों (घनत्व / घनत्व) का अनुपात है।',
    'It is a ratio of two identical physical quantities (density / density).',
    'दो घनत्वों के अनुपात में मात्रक कट जाते हैं, इसलिए आपेक्षिक घनत्व मात्रकहीन राशि है।',
    'Units cancel in the ratio of two densities, making relative density dimensionless.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000030-0009-4000-8000-000000000013', 'bseb-9-sci', 'bseb-9-sci-ch9', 'Free Fall Vertical Throw', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2025',
    'एक पत्थर को $40\text{ m/s}$ के वेग से ऊर्ध्वाधर ऊपर फेंका जाता है ($g = 10\text{ m/s}^2$)। पत्थर कितनी अधिकतम ऊँचाई तक पहुँचेगा?',
    'A stone is thrown vertically upward at $40\text{ m/s}$ ($g = 10\text{ m/s}^2$). What maximum height does it reach?',
    $json$[{"key":"A","text_hi":"$40\\text{ m}$","text_en":"$40\\text{ m}$"},{"key":"B","text_hi":"$160\\text{ m}$","text_en":"$160\\text{ m}$"},{"key":"C","text_hi":"$80\\text{ m}$","text_en":"$80\\text{ m}$"},{"key":"D","text_hi":"$20\\text{ m}$","text_en":"$20\\text{ m}$"}]$json$::jsonb, 'C',
    'शीर्ष पर $v = 0$ रखकर $h = \frac{u^2}{2g}$ निकालें।',
    'Set $v = 0$ at peak and compute $h = \frac{u^2}{2g}$.',
    '$h = \frac{40^2}{2 \times 10} = \frac{1600}{20} = 80\text{ m}$।',
    '$h = \frac{40^2}{2 \times 10} = \frac{1600}{20} = 80\text{ m}$.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000030-0009-4000-8000-000000000014', 'bseb-9-sci', 'bseb-9-sci-ch9', 'Mass Invariance on Moon', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2024',
    'यदि किसी वस्तु का द्रव्यमान पृथ्वी पर $12\text{ kg}$ है, तो चंद्रमा पर उसका द्रव्यमान कितना होगा?',
    'If the mass of an object on Earth is $12\text{ kg}$, what will be its mass on the Moon?',
    $json$[{"key":"A","text_hi":"$2\\text{ kg}$","text_en":"$2\\text{ kg}$"},{"key":"B","text_hi":"$72\\text{ kg}$","text_en":"$72\\text{ kg}$"},{"key":"C","text_hi":"$0\\text{ kg}$","text_en":"$0\\text{ kg}$"},{"key":"D","text_hi":"$12\\text{ kg}$","text_en":"$12\\text{ kg}$"}]$json$::jsonb, 'D',
    'प्रश्न में **भार** नहीं, **द्रव्यमान** पूछा गया है!',
    'Notice the question asks for **mass**, not weight!',
    'द्रव्यमान पदार्थ की मात्रा है जो स्थान बदलने से नहीं बदलता — अतः चंद्रमा पर भी यह $12\text{ kg}$ ही रहेगा।',
    'Mass is invariant with location, so it remains $12\text{ kg}$ on the Moon.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000030-0009-4000-8000-000000000015', 'bseb-9-sci', 'bseb-9-sci-ch9', 'Weight of 10 kg on Earth', 'EXAM_ONLY', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    '$10\text{ kg}$ द्रव्यमान वाली किसी वस्तु का पृथ्वी पर भार कितना होगा? ($g = 9.8\text{ m/s}^2$)',
    'What is the weight on Earth of an object whose mass is $10\text{ kg}$? ($g = 9.8\text{ m/s}^2$)',
    $json$[{"key":"A","text_hi":"$98\\text{ N}$","text_en":"$98\\text{ N}$"},{"key":"B","text_hi":"$10\\text{ N}$","text_en":"$10\\text{ N}$"},{"key":"C","text_hi":"$9.8\\text{ N}$","text_en":"$9.8\\text{ N}$"},{"key":"D","text_hi":"$980\\text{ N}$","text_en":"$980\\text{ N}$"}]$json$::jsonb, 'A',
    '$W = m \times g$ लागू करें।',
    'Apply $W = m \times g$.',
    '$W = 10 \times 9.8 = 98\text{ N}$।',
    '$W = 10 \times 9.8 = 98\text{ N}$.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000030-0009-4000-8000-000000000016', 'bseb-9-sci', 'bseb-9-sci-ch9', 'Lactometer Principle', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Class 9',
    'दूध की शुद्धता मापने वाला लैक्टोमीटर किस वैज्ञानिक सिद्धांत पर कार्य करता है?',
    'A lactometer used to test milk purity works on which scientific principle?',
    $json$[{"key":"A","text_hi":"ओम का नियम","text_en":"Ohm Law"},{"key":"B","text_hi":"आर्किमिडीज का सिद्धांत","text_en":"Archimedes Principle"},{"key":"C","text_hi":"न्यूटन का प्रथम नियम","text_en":"Newton First Law"},{"key":"D","text_hi":"परावर्तन का नियम","text_en":"Law of Reflection"}]$json$::jsonb, 'B',
    'यह द्रवों में उत्प्लावकता और घनत्व के सिद्धांत पर आधारित है।',
    'It relies on buoyancy and liquid density.',
    'लैक्टोमीटर और हाइड्रोमीटर दोनों आर्किमिडीज के सिद्धांत पर कार्य करते हैं।',
    'Both lactometer and hydrometer operate on Archimedes Principle.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000030-0009-4000-8000-000000000017', 'bseb-9-sci', 'bseb-9-sci-ch9', 'Tower Free Fall Velocity', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Class 9',
    '$19.6\text{ m}$ ऊँची मीनार की चोटी से एक पत्थर छोड़ा जाता है ($g = 9.8\text{ m/s}^2$)। पृथ्वी पर पहुँचने से ठीक पहले इसका वेग क्या होगा?',
    'A stone is released from the top of a $19.6\text{ m}$ tower ($g = 9.8\text{ m/s}^2$). What is its final velocity just before touching the ground?',
    $json$[{"key":"A","text_hi":"$9.8\\text{ m/s}$","text_en":"$9.8\\text{ m/s}$"},{"key":"B","text_hi":"$39.2\\text{ m/s}$","text_en":"$39.2\\text{ m/s}$"},{"key":"C","text_hi":"$19.6\\text{ m/s}$","text_en":"$19.6\\text{ m/s}$"},{"key":"D","text_hi":"$14.0\\text{ m/s}$","text_en":"$14.0\\text{ m/s}$"}]$json$::jsonb, 'C',
    '$v^2 = u^2 + 2gh$ में $u = 0$ रखें।',
    'Put $u = 0$ in $v^2 = u^2 + 2gh$.',
    '$v^2 = 2 \times 9.8 \times 19.6 = (19.6)^2 \implies v = 19.6\text{ m/s}$।',
    '$v^2 = 2 \times 9.8 \times 19.6 = (19.6)^2 \implies v = 19.6\text{ m/s}$.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000030-0009-4000-8000-000000000018', 'bseb-9-sci', 'bseb-9-sci-ch9', 'Weight at Earth Centre', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'पृथ्वी के ठीक केंद्र पर किसी वस्तु का भार कितना होता है?',
    'What is the weight of an object at the exact centre of the Earth?',
    $json$[{"key":"A","text_hi":"अनंत","text_en":"Infinite"},{"key":"B","text_hi":"सतह के भार का दोगुना","text_en":"Twice its surface weight"},{"key":"C","text_hi":"सतह के भार के बराबर","text_en":"Equal to its surface weight"},{"key":"D","text_hi":"शून्य ($0\\text{ N}$)","text_en":"Zero ($0\\text{ N}$)"}]$json$::jsonb, 'D',
    'पृथ्वी के केंद्र पर चारों ओर से समान आकर्षण होने से $g = 0$ हो जाता है।',
    'Equal gravitational pull from all directions makes $g = 0$ at Earth centre.',
    'पृथ्वी के केंद्र पर $g = 0$ होता है, अतः $W = mg = 0\text{ N}$।',
    'At Earth centre $g = 0$, so $W = mg = 0\text{ N}$.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000030-0009-4000-8000-000000000019', 'bseb-9-sci', 'bseb-9-sci-ch9', 'Mass vs Weight 2M', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB Class 9',
    'द्रव्यमान (Mass) और भार (Weight) में दो प्रमुख अंतर लिखें।',
    'Write two key differences between Mass and Weight.',
    NULL, NULL,
    'राशि का प्रकार, SI मात्रक और स्थान के साथ परिवर्तन लिखें।',
    'Contrast scalar/vector, SI unit, and variation with location.',
    NULL,
    NULL,
    '1. **परिभाषा व SI मात्रक:** द्रव्यमान किसी वस्तु में निहित पदार्थ की मात्रा है (अदिश, SI मात्रक **किलोग्राम $\text{kg}$**), जबकि भार वह गुरुत्व बल है जिससे पृथ्वी वस्तु को खींचती है ($W = mg$, सदिश, SI मात्रक **न्यूटन $\text{N}$**)।
2. **स्थान का प्रभाव:** द्रव्यमान ब्रह्मांड में हर जगह नियत रहता है और कभी शून्य नहीं होता, जबकि भार $g$ के मान के अनुसार स्थान बदलने पर बदलता है (चंद्रमा पर $\frac{1}{6}$ तथा पृथ्वी के केंद्र पर शून्य)।',
    '1. **Definition & SI Unit:** Mass is the quantity of matter in a body (scalar, SI unit **kg**), whereas weight is the gravitational pull of Earth ($W = mg$, vector, SI unit **Newton N**).
2. **Location Dependence:** Mass stays constant everywhere and is never zero, whereas weight varies with $g$ ($1/6$ on the Moon and zero at Earth centre).',
    $json$[{"cue_hi":"द्रव्यमान = kg, अदिश, सदैव नियत","cue_en":"Mass = kg, scalar, always constant"},{"cue_hi":"भार = N, सदिश, W = mg, स्थान से बदले","cue_en":"Weight = N, vector, W = mg, varies with g"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"परिभाषा, राशि प्रकार व SI मात्रक (kg बनाम N) का अंतर","criterion_en":"Contrasts definition, scalar/vector & SI unit (kg vs N)"},{"step_no":2,"marks":1,"criterion_hi":"स्थान परिवर्तन (नियत बनाम परिवर्तनीय) का स्पष्ट अंतर","criterion_en":"Contrasts constancy of mass vs variation of weight"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000030-0009-4000-8000-000000000020', 'bseb-9-sci', 'bseb-9-sci-ch9', 'Universal Gravitation & Archimedes 5M', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB Class 9',
    'गुरुत्वाकर्षण का सार्वत्रिक नियम लिखें और गणितीय सूत्र स्थापित करें। गुरुत्वीय त्वरण $g$ व $G$ में संबंध सिद्ध करें तथा आर्किमिडीज का सिद्धांत लिखकर उसके दो अनुप्रयोग बताएँ।',
    'State the Universal Law of Gravitation with its mathematical formula. Derive the relation between $g$ and $G$, and state Archimedes Principle with two applications.',
    NULL, NULL,
    'क्रमशः सार्वत्रिक नियम, $mg = GMm/R^2$, और आर्किमिडीज सिद्धांत व लैक्टोमीटर/जहाज लिखें।',
    'Present universal law, equate $mg = GMm/R^2$, then state Archimedes Principle and two applications.',
    NULL,
    NULL,
    '1. **गुरुत्वाकर्षण का सार्वत्रिक नियम:** विश्व का प्रत्येक पिंड प्रत्येक अन्य पिंड को एक आकर्षण बल से खींचता है जो उनके द्रव्यमानों ($M, m$) के गुणनफल के समानुपाती और बीच की दूरी ($d$) के वर्ग के व्युत्क्रमानुपाती होता है:
$$F = G\frac{Mm}{d^2}$$
जहाँ $G = 6.67 \times 10^{-11}\text{ N m}^2\text{ kg}^{-2}$ है।
2. **$g$ और $G$ में संबंध:** पृथ्वी (द्रव्यमान $M$, त्रिज्या $R$) की सतह पर रखे $m$ द्रव्यमान के पिंड पर गुरुत्व बल $F = G\frac{Mm}{R^2}$। न्यूटन के द्वितीय नियम से यही बल भार $F = mg$ है। दोनों को बराबर करने पर:
$$mg = G\frac{Mm}{R^2} \implies g = \frac{GM}{R^2}$$
3. **आर्किमिडीज का सिद्धांत:** जब किसी वस्तु को किसी तरल में पूर्ण या आंशिक रूप से डुबोया जाता है, तो वह ऊपर की ओर एक उत्प्लावन बल का अनुभव करती है जो वस्तु द्वारा विस्थापित तरल के भार के बराबर होता है।
4. **दो अनुप्रयोग:** (i) जलयानों तथा पनडुब्बियों का निर्माण, (ii) दूध की शुद्धता जाँचने वाले **लैक्टोमीटर** एवं द्रव घनत्व मापी **हाइड्रोमीटर** का निर्माण।',
    '1. **Universal Law of Gravitation:** Every mass attracts every other mass with a force proportional to the product of their masses and inversely proportional to the square of the distance between them:
$$F = G\frac{Mm}{d^2}$$
where $G = 6.67 \times 10^{-11}\text{ N m}^2\text{ kg}^{-2}$.
2. **Relation between $g$ and $G$:** On Earth surface (mass $M$, radius $R$), gravitational force on mass $m$ equals $mg$:
$$mg = G\frac{Mm}{R^2} \implies g = \frac{GM}{R^2}$$
3. **Archimedes Principle:** A body fully or partially immersed in a fluid experiences an upward buoyant force equal to the weight of the fluid displaced by it.
4. **Two Applications:** (i) Designing ships and submarines, (ii) **Lactometer** (milk purity) and **Hydrometer** (liquid density).',
    $json$[{"cue_hi":"F = GMm/d², G = 6.67 × 10^-11","cue_en":"F = GMm/d², G = 6.67 × 10^-11"},{"cue_hi":"mg = GMm/R² -> g = GM/R²","cue_en":"Equate mg = GMm/R² -> g = GM/R²"},{"cue_hi":"आर्किमिडीज: उत्प्लावन = विस्थापित तरल भार; लैक्टोमीटर, जहाज","cue_en":"Archimedes: upthrust = displaced weight; lactometer, ships"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1.5,"criterion_hi":"सार्वत्रिक नियम का कथन, सूत्र व G का मान/मात्रक","criterion_en":"States universal law, formula, and value/unit of G"},{"step_no":2,"marks":1.5,"criterion_hi":"mg = GMm/R² से g = GM/R² की व्युत्पत्ति","criterion_en":"Derives g = GM/R² cleanly"},{"step_no":3,"marks":1,"criterion_hi":"आर्किमिडीज सिद्धांत का सटीक कथन","criterion_en":"Accurate statement of Archimedes Principle"},{"step_no":4,"marks":1,"criterion_hi":"दो व्यावहारिक अनुप्रयोग (लैक्टोमीटर, जहाज/पनडुब्बी)","criterion_en":"Writes two valid applications"}]$json$::jsonb,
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
-- CHAPTER 10: BSEB-9-SCI-CH10 — Work and Energy
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-9-sci-ch10',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: कार्य तथा ऊर्जा (Work & Energy — कक्षा 9)",
  "title_en": "30-Second Mindmap: Work and Energy (Class 9)",
  "read_time_seconds": 30,
  "central_node": {
    "id": "sci9-10-root",
    "label_hi": "कार्य तथा ऊर्जा",
    "label_en": "Work & Energy",
    "subtitle_hi": "W = Fs · गतिज/स्थितिज ऊर्जा · शक्ति · kWh · BSEB 7 अंक",
    "subtitle_en": "W = Fs · KE & PE · Power · 1 kWh · BSEB 7 Marks"
  },
  "branches": [
    {
      "id": "sci9-10-b1",
      "label_hi": "1. वैज्ञानिक कार्य (Work)",
      "label_en": "1. Scientific Work",
      "color": "#1E3A8A",
      "formula_latex": "W = F \\times s\\ (\\text{SI: J = N}\\cdot\\text{m})",
      "children": [
        {
          "id": "sci9-10-b1a",
          "label_hi": "दो शर्तें अनिवार्य: बल (F) लगे + वस्तु विस्थापित (s) हो",
          "label_en": "Two conditions required: Force (F) + Displacement (s)"
        },
        {
          "id": "sci9-10-b1b",
          "label_hi": "90° कोण (सिर पर बोझ लेकर चलना) या s = 0 -> कार्य = 0",
          "label_en": "90° angle (porter walking horizontally) or s = 0 -> Work = 0"
        }
      ]
    },
    {
      "id": "sci9-10-b2",
      "label_hi": "2. गतिज व स्थितिज ऊर्जा",
      "label_en": "2. Kinetic & Potential Energy",
      "color": "#059669",
      "formula_latex": "E_k = \\frac{1}{2}mv^2,\\quad E_p = mgh",
      "children": [
        {
          "id": "sci9-10-b2a",
          "label_hi": "वेग दोगुना -> KE 4 गुना; वेग तिगुना -> KE 9 गुना",
          "label_en": "Double speed -> KE 4x; Triple speed -> KE 9x"
        },
        {
          "id": "sci9-10-b2b",
          "label_hi": "स्थितिज ऊर्जा पथ पर नहीं, केवल ऊँचाई h पर निर्भर",
          "label_en": "PE depends only on vertical height h, not the path"
        }
      ]
    },
    {
      "id": "sci9-10-b3",
      "label_hi": "3. ऊर्जा संरक्षण का नियम",
      "label_en": "3. Conservation of Energy",
      "color": "#D97706",
      "formula_latex": "E_p + E_k = mgh + \\frac{1}{2}mv^2 = \\text{Constant}",
      "children": [
        {
          "id": "sci9-10-b3a",
          "label_hi": "ऊर्जा न उत्पन्न होती है न नष्ट, केवल रूप बदलती है",
          "label_en": "Energy is neither created nor destroyed, only transformed"
        },
        {
          "id": "sci9-10-b3b",
          "label_hi": "मुक्त पतन में PE घटती है व KE बराबर बढ़ती है",
          "label_en": "In free fall, PE decreases while KE increases equally"
        }
      ]
    },
    {
      "id": "sci9-10-b4",
      "label_hi": "4. शक्ति (Power) व 1 kWh",
      "label_en": "4. Power & Commercial Unit (kWh)",
      "color": "#7C3AED",
      "formula_latex": "P = \\frac{W}{t}\\ (\\text{W}),\\quad 1\\text{ kWh} = 3.6 \\times 10^6\\text{ J}",
      "children": [
        {
          "id": "sci9-10-b4a",
          "label_hi": "1 वाट = 1 J/s; 1 kW = 1000 W; 1 HP = 746 W",
          "label_en": "1 Watt = 1 J/s; 1 kW = 1000 W; 1 HP = 746 W"
        },
        {
          "id": "sci9-10-b4b",
          "label_hi": "घरेलू बिजली बिल का 1 यूनिट = 1 किलोवाट-घंटा (kWh)",
          "label_en": "1 domestic electricity unit = 1 kilowatt-hour (kWh)"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "sci9-10-sec1",
    "order": 1,
    "heading_hi": "1. कार्य की वैज्ञानिक संकल्पना — कुएँ की घिरनी और कुली का शून्य कार्य",
    "heading_en": "1. Scientific Concept of Work — Well Pulley & Porter Zero Work",
    "analogy_hi": "यदि कोई छात्र परीक्षा से पहले $5$ घंटे कुर्सी पर बैठकर किताब पढ़ता रहे या पूरी ताक़त से पक्की दीवार को धकेले, तो वह थक ज़रूर जाएगा — पर विज्ञान की भाषा में उसने **शून्य ($0$) कार्य** किया क्योंकि कोई **विस्थापन ($s = 0$)** नहीं हुआ! इसके विपरीत, जब आप गाँव के कुएँ से रस्सी-घिरनी के ज़रिए पानी की बाल्टी ऊपर खींचते हैं, तो बल और विस्थापन दोनों एक ही दिशा में होते हैं — यहाँ **धनात्मक कार्य** होता है!",
    "analogy_en": "Sitting still studying for $5$ hours or pushing a rigid brick wall exhausts you, yet in physics you did **ZERO work** because **displacement $s = 0$**! Conversely, pulling a water bucket up from a village well via a pulley applies force in the exact direction of upward displacement — doing **positive work**!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "धनात्मक, ऋणात्मक और शून्य कार्य की स्पष्ट तुलना",
      "title_en": "Positive, Negative, and Zero Work Compared",
      "caption_hi": "बल और विस्थापन के बीच कोण के आधार पर कार्य का चिह्न पहचानें।",
      "caption_en": "Determine the sign of work from the angle between force and displacement.",
      "headers_hi": [
        "कार्य का प्रकार",
        "बल व विस्थापन की दिशा",
        "सूत्र / मान",
        "दैनिक उदाहरण"
      ],
      "headers_en": [
        "Type of Work",
        "Force vs Displacement",
        "Formula / Value",
        "Everyday Example"
      ],
      "rows": [
        {
          "cells_hi": [
            "धनात्मक कार्य (+W)",
            "बल और विस्थापन एक ही दिशा में (0°)",
            "W = +F × s",
            "कुएँ से बाल्टी खींचना, गिरते आम पर गुरुत्व का कार्य"
          ],
          "cells_en": [
            "Positive Work (+W)",
            "Force and displacement in same direction (0°)",
            "W = +F × s",
            "Pulling bucket from well, gravity on falling mango"
          ]
        },
        {
          "cells_hi": [
            "ऋणात्मक कार्य (-W)",
            "बल विस्थापन के ठीक विपरीत (180°)",
            "W = -F × s",
            "ब्रेक या घर्षण बल द्वारा किया कार्य, ऊपर फेंकी गेंद पर गुरुत्व"
          ],
          "cells_en": [
            "Negative Work (-W)",
            "Force opposite to displacement (180°)",
            "W = -F × s",
            "Work by brakes/friction, gravity on upward thrown ball"
          ]
        },
        {
          "cells_hi": [
            "शून्य कार्य (0)",
            "s = 0 या बल विस्थापन के लंबवत (90°)",
            "W = 0",
            "सिर पर बोझ रखकर समतल प्लेटफ़ॉर्म पर चलता कुली, पृथ्वी के चारों ओर उपग्रह"
          ],
          "cells_en": [
            "Zero Work (0)",
            "s = 0 or force perpendicular to motion (90°)",
            "W = 0",
            "Porter carrying load horizontally, satellite orbiting Earth"
          ]
        }
      ]
    },
    "concept_md_hi": "### वैज्ञानिक कार्य की दो अनिवार्य शर्तें\n1. वस्तु पर कोई **बल ($F$)** लगना चाहिए।\n2. वस्तु बल की दिशा में **विस्थापित ($s$)** होनी चाहिए।\n$$W = F \\times s$$\n- कार्य एक **अदिश राशि** है (इसमें दिशा नहीं, केवल परिमाण व चिह्न होता है)।\n- **SI मात्रक:** **जूल ($\\text{J}$)** या न्यूटन-मीटर ($\\text{N}\\cdot\\text{m}$)।\n- **$1$ जूल ($1\\text{ J}$) की परिभाषा:** जब $1\\text{ N}$ का बल किसी वस्तु को बल की दिशा में $1\\text{ m}$ विस्थापित कर दे, तो किया गया कार्य $1\\text{ J}$ होता है।\n\n### पटना जंक्शन का कुली और $90^\\circ$ का नियम\nजब कुली अपने सिर पर $15\\text{ kg}$ सूटकेस रखकर समतल प्लेटफ़ॉर्म पर आगे चलता है, तो गुरुत्व बल (या कुली द्वारा ऊपर लगाया बल) ऊर्ध्वाधर है जबकि विस्थापन क्षैतिज ($90^\\circ$ कोण पर) है। अतः गुरुत्व के विरुद्ध किया गया कार्य **शून्य ($0\\text{ J}$)** होता है! (लेकिन यदि वही कुली सूटकेस को जमीन से $1.5\\text{ m}$ ऊपर सिर पर उठाए, तो $W = mgh = 15 \\times 10 \\times 1.5 = 225\\text{ J}$ कार्य होगा।)",
    "concept_md_en": "### Two Mandatory Conditions for Scientific Work\n1. A **force ($F$)** must act on the object.\n2. The object must undergo **displacement ($s$)** along the force direction.\n$$W = F \\times s$$\n- Work is a **scalar quantity**.\n- **SI Unit:** **Joule ($\\text{J}$)** $= 1\\text{ N}\\cdot\\text{m}$.\n- **Definition of $1\\text{ J}$:** Work done when a $1\\text{ N}$ force displaces an object by $1\\text{ m}$ along the line of action of the force.\n\n### Patna Junction Porter & the $90^\\circ$ Rule\nWhen a porter walks horizontally along a level platform carrying a $15\\text{ kg}$ suitcase on his head, the vertical lifting force is at **$90^\\circ$** to horizontal displacement -> **Work done against gravity $= 0\\text{ J}$**! (Whereas lifting the suitcase $1.5\\text{ m}$ vertically from the floor does $W = mgh = 15 \\times 10 \\times 1.5 = 225\\text{ J}$.)",
    "exam_tip_hi": "BSEB ऑब्जेक्टिव का सबसे प्रसिद्ध सवाल: \"यदि कोई उपग्रह पृथ्वी के चारों ओर वृत्ताकार कक्षा में घूम रहा है, तो गुरुत्वाकर्षण बल द्वारा किया गया कार्य कितना होगा?\" उत्तर: **शून्य**, क्योंकि गुरुत्व बल (केंद्र की ओर) और गति (स्पर्श रेखा पर) के बीच कोण $90^\\circ$ है!",
    "exam_tip_en": "Classic BSEB MCQ: \"What is the work done by Earth gravity on a satellite in a circular orbit?\" Answer: **Zero**, because gravity (radial) is perpendicular ($90^\\circ$) to displacement (tangential)!",
    "glossary_terms": [
      {
        "term_hi": "जूल (Joule)",
        "term_en": "Joule",
        "pronunciation_hi": "जूल",
        "definition_hi": "कार्य और ऊर्जा का SI मात्रक; $1\\text{ J} = 1\\text{ N} \\times 1\\text{ m}$।",
        "definition_en": "SI unit of work and energy; $1\\text{ J} = 1\\text{ N} \\times 1\\text{ m}$."
      },
      {
        "term_hi": "ऋणात्मक कार्य",
        "term_en": "Negative Work",
        "pronunciation_hi": "निगेटिव वर्क",
        "definition_hi": "जब आरोपित बल विस्थापन की विपरीत दिशा में कार्य करे (जैसे घर्षण बल द्वारा किया गया कार्य)।",
        "definition_en": "Work done when force acts opposite to displacement (such as work done by friction)."
      }
    ],
    "quick_check": {
      "q_hi": "किसी वस्तु पर $7\\text{ N}$ बल लगाने पर वह बल की दिशा में $8\\text{ m}$ विस्थापित होती है। किया गया कार्य कितना होगा?",
      "q_en": "A force of $7\\text{ N}$ displaces an object by $8\\text{ m}$ in its direction. How much work is done?",
      "answer_hi": "$W = F \\times s = 7 \\times 8 = 56\\text{ J}$।",
      "answer_en": "$W = F \\times s = 7 \\times 8 = 56\\text{ J}$."
    }
  },
  {
    "id": "sci9-10-sec2",
    "order": 2,
    "heading_hi": "2. ऊर्जा, गतिज ऊर्जा (KE = ½mv²) और स्थितिज ऊर्जा (PE = mgh)",
    "heading_en": "2. Energy, Kinetic Energy (KE = ½mv²) & Potential Energy (PE = mgh)",
    "analogy_hi": "कोसी या सोन नदी का तेज़ी से बहता पानी अपनी **गति** के कारण टरबाइन के पंखे घुमाता है — यह **गतिज ऊर्जा (Kinetic Energy)** है। वहीं, बाँध के पीछे ऊँचाई पर जमा शांत पानी या तनी हुई गुलेल की रबर में उसकी **ऊँचाई या खिंचाव** के कारण जो छिपी हुई ताकत जमा है, वह **स्थितिज ऊर्जा (Potential Energy)** है!",
    "analogy_en": "Fast-flowing water of the Kosi or Sone river spins turbine blades due to its **motion** — that is **Kinetic Energy**. Meanwhile, calm water stored high behind a dam or a stretched catapult rubber holds stored energy due to **position or shape** — that is **Potential Energy**!",
    "visual_diagram": {
      "type": "FORMULA_CARD",
      "title_hi": "यांत्रिक ऊर्जा के दोनों रूप (गतिज व स्थितिज ऊर्जा सूत्र)",
      "title_en": "Both Forms of Mechanical Energy (KE & PE Formulas)",
      "formulas": [
        {
          "latex": "E_k = \\frac{1}{2} m v^2",
          "meaning_hi": "गतिज ऊर्जा (Kinetic Energy) — गति के कारण ऊर्जा",
          "meaning_en": "Kinetic Energy — energy due to motion",
          "unit": "Joule (J)",
          "example_hi": "m = 15 kg, v = 4 m/s -> KE = 1/2 × 15 × 16 = 120 J",
          "example_en": "m = 15 kg, v = 4 m/s -> KE = 1/2 × 15 × 16 = 120 J"
        },
        {
          "latex": "W = \\Delta E_k = \\frac{1}{2}m(v^2 - u^2)",
          "meaning_hi": "कार्य-ऊर्जा प्रमेय: किया गया कार्य = गतिज ऊर्जा में परिवर्तन",
          "meaning_en": "Work-Energy Theorem: Net work equals change in KE",
          "unit": "Joule (J)",
          "example_hi": "वेग बढ़ाने या कार रोकने में किया कार्य",
          "example_en": "Work required to accelerate or stop a car"
        },
        {
          "latex": "E_p = m g h",
          "meaning_hi": "गुरुत्वीय स्थितिज ऊर्जा — ऊँचाई h के कारण संचित ऊर्जा",
          "meaning_en": "Gravitational Potential Energy — stored due to height h",
          "unit": "Joule (J)",
          "example_hi": "m = 10 kg, g = 9.8, h = 6 m -> PE = 588 J",
          "example_en": "m = 10 kg, g = 9.8, h = 6 m -> PE = 588 J"
        }
      ]
    },
    "concept_md_hi": "### ऊर्जा (Energy)\nकार्य करने की क्षमता को **ऊर्जा** कहते हैं। ऊर्जा का SI मात्रक भी **जूल ($\\text{J}$)** है ($1\\text{ kJ} = 1000\\text{ J}$)।\n\n### गतिज ऊर्जा ($E_k = \\frac{1}{2}mv^2$) की व्युत्पत्ति\nमाना $m$ द्रव्यमान की वस्तु प्रारंभिक वेग $u = 0$ से बल $F$ के प्रभाव में दूरी $s$ चलकर अंतिम वेग $v$ प्राप्त करती है।\n- कार्य $W = F \\times s = (ma) \\times s$\n- गति के तृतीय समीकरण $v^2 - u^2 = 2as$ से $s = \\frac{v^2 - u^2}{2a}$\n- मान रखने पर:\n$$W = m a \\times \\frac{v^2 - u^2}{2a} = \\frac{1}{2}m(v^2 - u^2)$$\nयदि वस्तु विरामावस्था से चले ($u = 0$), तो यही कार्य गतिज ऊर्जा बन जाता है:\n$$E_k = \\frac{1}{2}mv^2$$\n**त्वरित अनुपात नियम:** यदि वेग **दोगुना ($2v$)** करें $\\Rightarrow E_k$ **4 गुना**; यदि वेग **तिगुना ($3v$)** करें $\\Rightarrow E_k$ **9 गुना** हो जाती है!\n\n### गुरुत्वीय स्थितिज ऊर्जा ($E_p = mgh$)\n$m$ द्रव्यमान की वस्तु को पृथ्वी से ऊँचाई $h$ तक उठाने के लिए न्यूनतम बल $F = mg$ लगाना पड़ता है:\n$$E_p = W = F \\times h = mgh$$\nयह मान केवल **प्रारंभिक व अंतिम ऊँचाई के अंतर $h$** पर निर्भर करता है — सीढ़ी से चढ़ें या सीधे रस्सी से खींचें, $E_p$ समान रहेगा!",
    "concept_md_en": "### Energy\nCapacity to do work is **energy** (SI unit: **Joule, $\\text{J}$**; $1\\text{ kJ} = 1000\\text{ J}$).\n\n### Derivation of Kinetic Energy ($E_k = \\frac{1}{2}mv^2$)\nLet mass $m$ accelerate from $u$ to $v$ over distance $s$ under constant force $F = ma$.\n- Using $v^2 - u^2 = 2as \\implies s = \\frac{v^2 - u^2}{2a}$:\n$$W = F s = ma \\left(\\frac{v^2 - u^2}{2a}\\right) = \\frac{1}{2}m(v^2 - u^2)$$\nStarting from rest ($u = 0$) yields:\n$$E_k = \\frac{1}{2}mv^2$$\n**Quick Scaling Rule:** Doubling speed ($2v$) makes $E_k$ **$4$ times**; tripling speed ($3v$) makes $E_k$ **$9$ times**!\n\n### Gravitational Potential Energy ($E_p = mgh$)\nMinimum force to lift mass $m$ vertically by height $h$ is $F = mg$:\n$$E_p = W = F \\times h = mgh$$\nIt depends ONLY on vertical height $h$, independent of the path taken!",
    "exam_tip_hi": "NCERT का मशहूर प्रश्न: \"यदि किसी वस्तु का वेग $5\\text{ m/s}$ होने पर गतिज ऊर्जा $25\\text{ J}$ है, तो वेग दोगुना करने पर कितनी होगी और तिगुना करने पर कितनी?\" सीधा शॉर्टकट: दोगुना $\\Rightarrow 25 \\times 4 = 100\\text{ J}$; तिगुना $\\Rightarrow 25 \\times 9 = 225\\text{ J}$!",
    "exam_tip_en": "Famous NCERT question: If KE is $25\\text{ J}$ at $5\\text{ m/s}$, doubling velocity gives $25 \\times 4 = 100\\text{ J}$ and tripling gives $25 \\times 9 = 225\\text{ J}$!",
    "glossary_terms": [
      {
        "term_hi": "गतिज ऊर्जा",
        "term_en": "Kinetic Energy",
        "pronunciation_hi": "काइनेटिक एनर्जी",
        "definition_hi": "किसी वस्तु में उसकी गति के कारण निहित ऊर्जा ($E_k = \\frac{1}{2}mv^2$)।",
        "definition_en": "Energy possessed by a body by virtue of its motion ($E_k = \\frac{1}{2}mv^2$)."
      },
      {
        "term_hi": "स्थितिज ऊर्जा",
        "term_en": "Potential Energy",
        "pronunciation_hi": "पोटेंशियल एनर्जी",
        "definition_hi": "किसी वस्तु में उसकी स्थिति या आकृति-परिवर्तन के कारण संचित ऊर्जा ($E_p = mgh$)।",
        "definition_en": "Energy stored in a body due to its position or configuration ($E_p = mgh$)."
      }
    ],
    "quick_check": {
      "q_hi": "किसी वस्तु की यांत्रिक ऊर्जा (Mechanical Energy) किन दो ऊर्जाओं का योग होती है?",
      "q_en": "Mechanical energy of an object is the sum of which two energies?",
      "answer_hi": "यांत्रिक ऊर्जा = **स्थितिज ऊर्जा ($E_p$) + गतिज ऊर्जा ($E_k$)**।",
      "answer_en": "Mechanical Energy = **Potential Energy ($E_p$) + Kinetic Energy ($E_k$)**."
    }
  },
  {
    "id": "sci9-10-sec3",
    "order": 3,
    "heading_hi": "3. ऊर्जा संरक्षण का नियम — मुक्त पतन में कुल ऊर्जा सदैव नियत",
    "heading_en": "3. Law of Conservation of Energy — Constant Total Energy in Free Fall",
    "analogy_hi": "इसे अपनी जेब में रखे $100$ रुपये के दो हिस्सों की तरह समझिए: मान लीजिए ऊँचाई पर पत्थर के पास पूरी $100\\text{ J}$ **स्थितिज ऊर्जा** और $0\\text{ J}$ **गतिज ऊर्जा** है। जैसे-जैसे पत्थर नीचे गिरता है, स्थितिज ऊर्जा घटकर $60\\text{ J}, 25\\text{ J}, 0\\text{ J}$ होती है और ठीक उतना ही पैसा दूसरी जेब (**गतिज ऊर्जा**) में $40\\text{ J}, 75\\text{ J}, 100\\text{ J}$ बनकर जुड़ता जाता है — **कुल योग हर पल $100\\text{ J}$ ही रहता है**!",
    "analogy_en": "Imagine shifting Rs 100 between two pockets: at the top, a falling stone holds $100\\text{ J}$ in its **PE pocket** and $0\\text{ J}$ in its **KE pocket**. As it falls, PE drops ($60\\text{ J}, 25\\text{ J}, 0\\text{ J}$) while KE rises by the exact same amount ($40\\text{ J}, 75\\text{ J}, 100\\text{ J}$) — the **total remains $100\\text{ J}$ at every single instant**!",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "मुक्त पतन में ऊर्जा संरक्षण: प्रत्येक बिंदु पर PE + KE = mgh (नियत)",
      "title_en": "Conservation of Energy in Free Fall: PE + KE = mgh Constant Everywhere",
      "caption_hi": "बिंदु A (शीर्ष): PE = mgh, KE = 0 | बिंदु B (मध्य): PE = ½mgh, KE = ½mgh | बिंदु C (तल): PE = 0, KE = mgh।",
      "caption_en": "Point A (Top): PE = mgh, KE = 0 | Point B (Mid): PE = ½mgh, KE = ½mgh | Point C (Bottom): PE = 0, KE = mgh.",
      "viewBox": "0 0 600 265",
      "elements": [
        {
          "kind": "line",
          "x1": 60,
          "y1": 230,
          "x2": 540,
          "y2": 230,
          "stroke": "#475569",
          "strokeWidth": 3
        },
        {
          "kind": "line",
          "x1": 180,
          "y1": 42,
          "x2": 180,
          "y2": 230,
          "stroke": "#94A3B8",
          "strokeWidth": 2,
          "dashed": true
        },
        {
          "kind": "circle",
          "cx": 180,
          "cy": 48,
          "r": 13,
          "fill": "#1E3A8A"
        },
        {
          "kind": "circle",
          "cx": 180,
          "cy": 138,
          "r": 13,
          "fill": "#D97706"
        },
        {
          "kind": "circle",
          "cx": 180,
          "cy": 217,
          "r": 13,
          "fill": "#059669"
        },
        {
          "kind": "arrow",
          "x1": 180,
          "y1": 65,
          "x2": 180,
          "y2": 120,
          "stroke": "#DC2626",
          "strokeWidth": 2.5
        },
        {
          "kind": "arrow",
          "x1": 180,
          "y1": 155,
          "x2": 180,
          "y2": 200,
          "stroke": "#DC2626",
          "strokeWidth": 2.5
        },
        {
          "kind": "rect",
          "x": 245,
          "y": 28,
          "width": 300,
          "height": 42,
          "rx": 6,
          "fill": "#DBEAFE",
          "stroke": "#1E3A8A",
          "strokeWidth": 1.5
        },
        {
          "kind": "rect",
          "x": 245,
          "y": 118,
          "width": 300,
          "height": 42,
          "rx": 6,
          "fill": "#FEF3C7",
          "stroke": "#D97706",
          "strokeWidth": 1.5
        },
        {
          "kind": "rect",
          "x": 245,
          "y": 194,
          "width": 300,
          "height": 32,
          "rx": 6,
          "fill": "#DCFCE7",
          "stroke": "#059669",
          "strokeWidth": 1.5
        },
        {
          "kind": "label",
          "x": 145,
          "y": 52,
          "text_hi": "A (ऊँचाई h)",
          "text_en": "A (Height h)",
          "fill": "#1E3A8A",
          "fontSize": 12,
          "anchor": "end",
          "bold": true
        },
        {
          "kind": "label",
          "x": 145,
          "y": 142,
          "text_hi": "B (h/2)",
          "text_en": "B (h/2)",
          "fill": "#B45309",
          "fontSize": 12,
          "anchor": "end",
          "bold": true
        },
        {
          "kind": "label",
          "x": 145,
          "y": 221,
          "text_hi": "C (h = 0)",
          "text_en": "C (h = 0)",
          "fill": "#059669",
          "fontSize": 12,
          "anchor": "end",
          "bold": true
        },
        {
          "kind": "label",
          "x": 395,
          "y": 54,
          "text_hi": "PE = mgh, KE = 0 -> कुल = mgh",
          "text_en": "PE = mgh, KE = 0 -> Total = mgh",
          "fill": "#1E3A8A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 395,
          "y": 144,
          "text_hi": "PE = ½mgh, KE = ½mgh -> कुल = mgh",
          "text_en": "PE = ½mgh, KE = ½mgh -> Total = mgh",
          "fill": "#92400E",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 395,
          "y": 215,
          "text_hi": "PE = 0, KE = mgh -> कुल = mgh",
          "text_en": "PE = 0, KE = mgh -> Total = mgh",
          "fill": "#059669",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        }
      ]
    },
    "concept_md_hi": "### ऊर्जा संरक्षण का नियम (Law of Conservation of Energy)\nऊर्जा को न तो **उत्पन्न** किया जा सकता है और न ही **नष्ट** किया जा सकता है; इसका केवल एक रूप से दूसरे रूप में **रूपांतरण** संभव है। रूपांतरण से पूर्व और पश्चात कुल ऊर्जा सदैव **नियत (अचर)** रहती है।\n\n### मुक्त पतन में गणितीय सत्यापन (5-अंकीय BSEB प्रश्न)\nमाना $m$ द्रव्यमान की वस्तु $h$ ऊँचाई (बिंदु $A$) से विरामावस्था ($u = 0$) से नीचे गिरती है:\n- **बिंदु $A$ (ऊँचाई $h$):** $E_p = mgh$, $E_k = 0 \\implies E_{\\text{total}} = mgh$।\n- **बिंदु $B$ (नीचे $x$ दूरी गिरने पर, ऊँचाई $h - x$):** $v^2 = 0 + 2gx \\implies E_k = \\frac{1}{2}m(2gx) = mgx$, और $E_p = mg(h - x)$।\n$$E_{\\text{total}} = mg(h - x) + mgx = mgh$$\n- **बिंदु $C$ (पृथ्वी से टकराने से ठीक पहले, ऊँचाई $0$):** $v^2 = 2gh \\implies E_k = mgh$, $E_p = 0 \\implies E_{\\text{total}} = mgh$।\nअतः प्रत्येक बिंदु पर $E_p + E_k = mgh$ (अचर) रहता है!\n\n### प्रमुख ऊर्जा रूपांतरण यंत्र\n- **विद्युत बल्ब:** विद्युत ऊर्जा $\\rightarrow$ प्रकाश + ऊष्मा ऊर्जा\n- **विद्युत मोटर:** विद्युत ऊर्जा $\\rightarrow$ यांत्रिक ऊर्जा\n- **जनित्र (डायनेमो):** यांत्रिक ऊर्जा $\\rightarrow$ विद्युत ऊर्जा\n- **माइक्रोफोन:** ध्वनि ऊर्जा $\\rightarrow$ विद्युत ऊर्जा (लाउडस्पीकर ठीक विपरीत)\n- **प्रकाश-संश्लेषण (पौधे):** सौर ऊर्जा $\\rightarrow$ रासायनिक ऊर्जा",
    "concept_md_en": "### Law of Conservation of Energy\nEnergy can neither be **created** nor **destroyed**; it can only be **transformed** from one form to another. The total energy before and after any transformation always remains **constant**.\n\n### Mathematical Proof for Free Fall (5-Mark BSEB Classic)\nLet mass $m$ fall from rest ($u = 0$) at height $h$ (Point $A$):\n- **At $A$ (height $h$):** $E_p = mgh, E_k = 0 \\implies E_{\\text{total}} = mgh$.\n- **At $B$ (after falling distance $x$, height $h - x$):** $v^2 = 2gx \\implies E_k = mgx$, $E_p = mg(h - x)$.\n$$E_{\\text{total}} = mg(h - x) + mgx = mgh$$\n- **At $C$ (just before hitting ground, height $0$):** $v^2 = 2gh \\implies E_k = mgh, E_p = 0 \\implies E_{\\text{total}} = mgh$.\nHence total mechanical energy $E_p + E_k$ stays constant at every height!\n\n### Common Energy Converters\n- **Electric Bulb:** Electrical $\\rightarrow$ Light + Heat\n- **Electric Motor:** Electrical $\\rightarrow$ Mechanical\n- **Generator (Dynamo):** Mechanical $\\rightarrow$ Electrical\n- **Microphone:** Sound $\\rightarrow$ Electrical (Loudspeaker is reverse)\n- **Photosynthesis:** Solar $\\rightarrow$ Chemical",
    "exam_tip_hi": "टक्कर के बाद जमीन पर रुक जाने वाली गेंद की ऊर्जा नष्ट नहीं होती — वह **ऊष्मा (गर्मी)** और **ध्वनि ऊर्जा** में बदल जाती है!",
    "exam_tip_en": "When a falling object finally stops on the ground, its kinetic energy is NOT destroyed — it converts into **heat** and **sound energy**!",
    "glossary_terms": [
      {
        "term_hi": "यांत्रिक ऊर्जा",
        "term_en": "Mechanical Energy",
        "pronunciation_hi": "मैकेनिकल एनर्जी",
        "definition_hi": "किसी वस्तु की गतिज ऊर्जा तथा स्थितिज ऊर्जा का कुल योग ($E = E_k + E_p$)।",
        "definition_en": "Sum of kinetic energy and potential energy of a body ($E = E_k + E_p$)."
      },
      {
        "term_hi": "ऊर्जा रूपांतरण",
        "term_en": "Energy Transformation",
        "pronunciation_hi": "एनर्जी ट्रांसफॉर्मेशन",
        "definition_hi": "ऊर्जा का एक रूप से दूसरे उपयोगी रूप में परिवर्तित होना (जैसे जलविद्युत में स्थितिज से विद्युत ऊर्जा)।",
        "definition_en": "Conversion of energy from one form to another (e.g., PE to electrical energy in hydropower)."
      }
    ],
    "quick_check": {
      "q_hi": "विद्युत जनित्र (डायनेमो) और विद्युत मोटर में ऊर्जा का कौन-सा रूपांतरण होता है?",
      "q_en": "What energy conversion occurs in an electric generator (dynamo) vs an electric motor?",
      "answer_hi": "डायनेमो: **यांत्रिक $\\rightarrow$ विद्युत ऊर्जा**; विद्युत मोटर: **विद्युत $\\rightarrow$ यांत्रिक ऊर्जा**।",
      "answer_en": "Dynamo: **Mechanical $\\rightarrow$ Electrical**; Motor: **Electrical $\\rightarrow$ Mechanical**."
    }
  },
  {
    "id": "sci9-10-sec4",
    "order": 4,
    "heading_hi": "4. शक्ति (Power), वाट, अश्वशक्ति (HP) और व्यावसायिक मात्रक (1 kWh)",
    "heading_en": "4. Power, Watt, Horsepower (HP) & Commercial Unit of Energy (1 kWh)",
    "analogy_hi": "मान लीजिए दो छात्र एक ही $20\\text{ kg}$ की बोरी को छत पर ले जाते हैं — पहला छात्र $20\\text{ s}$ में और दूसरा $40\\text{ s}$ में। दोनों ने बराबर कार्य किया, लेकिन पहले छात्र ने **आधे समय में** वही काम किया, इसलिए उसकी **शक्ति (Power)** दोगुनी है! और हमारे बिहार के घरों में NBPDCL/SBPDCL का जो बिजली बिल \"यूनिट\" में आता है, उसका **$1$ यूनिट $= 1\\text{ kWh} = 3.6 \\times 10^6\\text{ J}$** होता है!",
    "analogy_en": "Suppose two students carry identical $20\\text{ kg}$ sacks to the rooftop — the first takes $20\\text{ s}$ and the second takes $40\\text{ s}$. Both did equal work, yet the first did it in **half the time**, meaning double the **Power**! And the \"Units\" printed on Bihar electricity bills represent **$1\\text{ Unit} = 1\\text{ kWh} = 3.6 \\times 10^6\\text{ J}$**!",
    "visual_diagram": {
      "type": "FORMULA_CARD",
      "title_hi": "शक्ति (Power) और विद्युत बिल (kWh) के अनिवार्य सूत्र",
      "title_en": "Essential Formulas for Power & Commercial Energy (kWh)",
      "formulas": [
        {
          "latex": "P = \\frac{W}{t} = \\frac{E}{t}",
          "meaning_hi": "शक्ति = कार्य करने की दर (SI मात्रक: वाट W = J/s)",
          "meaning_en": "Power = Rate of doing work (SI unit: Watt W = J/s)",
          "unit": "Watt (W)",
          "example_hi": "1000 J कार्य 10 s में -> P = 100 W",
          "example_en": "1000 J work in 10 s -> P = 100 W"
        },
        {
          "latex": "1\\text{ kW} = 1000\\text{ W},\\quad 1\\text{ HP} = 746\\text{ W}",
          "meaning_hi": "किलोवाट व अश्वशक्ति (Horsepower) का वाट में मान",
          "meaning_en": "Kilowatt and Horsepower conversions into Watts",
          "unit": "W",
          "example_hi": "2 HP पंप की शक्ति = 1492 W",
          "example_en": "2 HP water pump = 1492 W"
        },
        {
          "latex": "1\\text{ kWh} = 1000\\text{ W} \\times 3600\\text{ s} = 3.6 \\times 10^6\\text{ J}",
          "meaning_hi": "ऊर्जा का व्यावसायिक मात्रक (1 बिजली यूनिट)",
          "meaning_en": "Commercial unit of energy (1 domestic electricity unit)",
          "unit": "Joule (J)",
          "example_hi": "500 W हीटर 10 घंटे चले -> 0.5 × 10 = 5 यूनिट",
          "example_en": "500 W heater for 10 h -> 0.5 × 10 = 5 units"
        }
      ]
    },
    "concept_md_hi": "### शक्ति (Power)\nकार्य करने की दर अथवा ऊर्जा रूपांतरण की दर को **शक्ति ($P$)** कहते हैं:\n$$P = \\frac{W}{t}$$\n- SI मात्रक: **वाट ($\\text{W}$)**, जहाँ $1\\text{ W} = 1\\text{ J/s}$ (जेम्स वाट के सम्मान में)।\n- बड़े मात्रक: $1\\text{ kW} = 1000\\text{ W}$, $1$ अश्वशक्ति ($1\\text{ HP}) = 746\\text{ W}$।\n\n### ऊर्जा का व्यावसायिक मात्रक: किलोवाट-घंटा ($\\text{kWh}$)\nध्यान दें कि **$\\text{kWh}$ शक्ति का नहीं, बल्कि ऊर्जा का मात्रक है**!\n$$1\\text{ kWh} = 1\\text{ kW} \\times 1\\text{ h} = 1000\\text{ J/s} \\times 3600\\text{ s} = 3.6 \\times 10^6\\text{ J}$$\n\n### बिजली बिल गणना उदाहरण (NCERT प्रश्न 14 व 20)\n1. एक विद्युत हीटर की शक्ति $1500\\text{ W} = 1.5\\text{ kW}$ है। $10$ घंटे में व्यय ऊर्जा:\n$$E = P \\times t = 1.5\\text{ kW} \\times 10\\text{ h} = 15\\text{ kWh}$$\nअर्थात् कुल $15$ यूनिट बिजली खर्च होगी।\n2. यदि $500\\text{ W}$ के $4$ उपकरण प्रतिदिन $10$ घंटे चलें, तो कुल शक्ति $= 4 \\times 500 = 2000\\text{ W} = 2\\text{ kW}$, और व्यय ऊर्जा $= 2 \\times 10 = 20\\text{ kWh}$ ($20$ यूनिट)।",
    "concept_md_en": "### Power\nRate of doing work or rate of transfer of energy is **Power ($P$)**:\n$$P = \\frac{W}{t}$$\n- SI unit: **Watt ($\\text{W}$)** $= 1\\text{ J/s}$ (named after James Watt).\n- Larger units: $1\\text{ kW} = 1000\\text{ W}$, $1\\text{ Horsepower (HP)} = 746\\text{ W}$.\n\n### Commercial Unit of Energy: Kilowatt-Hour ($\\text{kWh}$)\nRemember: **$\\text{kWh}$ is a unit of ENERGY, NOT power!**\n$$1\\text{ kWh} = 1000\\text{ J/s} \\times 3600\\text{ s} = 3.6 \\times 10^6\\text{ J}$$\n\n### Electricity Bill Examples (NCERT Q14 & Q20)\n1. A $1500\\text{ W}$ ($1.5\\text{ kW}$) heater used for $10\\text{ h}$ consumes:\n$$E = 1.5 \\times 10 = 15\\text{ kWh} = 15\\text{ units}$$\n2. Four $500\\text{ W}$ devices running $10\\text{ h}$ consume $P = 2\\text{ kW} \\implies E = 2 \\times 10 = 20\\text{ kWh}$.",
    "exam_tip_hi": "बिहार बोर्ड में यह 2 प्रश्न लगभग तय आते हैं: (1) **$1\\text{ kWh} = 3.6 \\times 10^6\\text{ J}$**, और (2) **$1\\text{ HP}$ (अश्वशक्ति) $= 746\\text{ W}$** — इन्हें कंठस्थ कर लें!",
    "exam_tip_en": "Memorise these two guaranteed BSEB facts: (1) **$1\\text{ kWh} = 3.6 \\times 10^6\\text{ J}$**, and (2) **$1\\text{ HP} = 746\\text{ W}$**!",
    "glossary_terms": [
      {
        "term_hi": "वाट (शक्ति मात्रक)",
        "term_en": "Watt",
        "pronunciation_hi": "वाट",
        "definition_hi": "शक्ति का SI मात्रक; $1\\text{ W} = 1\\text{ J/s}$।",
        "definition_en": "SI unit of power; $1\\text{ W} = 1\\text{ J/s}$."
      },
      {
        "term_hi": "किलोवाट-घंटा (kWh)",
        "term_en": "Kilowatt-Hour",
        "pronunciation_hi": "किलोवाट-आवर",
        "definition_hi": "विद्युत ऊर्जा का व्यावसायिक मात्रक ($1$ यूनिट $= 3.6 \\times 10^6\\text{ J}$)।",
        "definition_en": "Commercial unit of electrical energy ($1\\text{ unit} = 3.6 \\times 10^6\\text{ J}$)."
      }
    ],
    "quick_check": {
      "q_hi": "एक लैंप $10\\text{ s}$ में $1000\\text{ J}$ विद्युत ऊर्जा व्यय करता है। इसकी शक्ति क्या है?",
      "q_en": "A lamp consumes $1000\\text{ J}$ of electrical energy in $10\\text{ s}$. What is its power?",
      "answer_hi": "$P = \\frac{E}{t} = \\frac{1000}{10} = 100\\text{ W}$।",
      "answer_en": "$P = \\frac{E}{t} = \\frac{1000}{10} = 100\\text{ W}$."
    }
  },
  {
    "id": "sci9-10-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (NCERT/SCERT बिहार) के संपूर्ण अभ्यास प्रश्नोत्तर एवं संख्यात्मक हल",
    "heading_en": "5. Complete NCERT / SCERT Bihar Textbook Exercise Solutions & Numericals",
    "analogy_hi": "अध्याय 10 के पाठ्यपुस्तक अभ्यास में $20\\text{ kg}$ द्रव्यमान का वेग बदलना (Q4), $40\\text{ kg}$ वस्तु की स्थितिज व गतिज ऊर्जा (Q10), हीटर की ऊर्जा (Q14), कार रोकने का कार्य (Q17), और $4$ उपकरणों के यूनिट (Q20) जैसे सभी प्रमुख सवाल हल किए गए हैं।",
    "analogy_en": "Every key Chapter 10 NCERT/SCERT textbook exercise — velocity change work (Q4), $40\\text{ kg}$ PE/KE (Q10), heater units (Q14), stopping a car (Q17), and $4$-appliance billing (Q20) — is solved below.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "अध्याय 10 पाठ्यपुस्तक अभ्यास संख्यात्मक प्रश्नों का सार",
      "title_en": "Chapter 10 Textbook Exercise Numericals Summary",
      "caption_hi": "सभी महत्वपूर्ण संख्यात्मक प्रश्नों के सूत्र और सटीक SI उत्तर।",
      "caption_en": "Formulas and exact SI results for all key textbook problems.",
      "headers_hi": [
        "अभ्यास प्रश्न",
        "दिया है (Given)",
        "प्रयुक्त सूत्र",
        "उत्तर"
      ],
      "headers_en": [
        "Exercise Q",
        "Given Data",
        "Formula Used",
        "Final Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "Q4: 20 kg द्रव्यमान का वेग 5 m/s से 2 m/s किया गया",
            "m = 20 kg, u = 5 m/s, v = 2 m/s",
            "W = 1/2 m (v^2 - u^2)",
            "W = -210 J (ऋणात्मक कार्य)"
          ],
          "cells_en": [
            "Q4: 20 kg mass slowed from 5 m/s to 2 m/s",
            "m = 20 kg, u = 5 m/s, v = 2 m/s",
            "W = 1/2 m (v^2 - u^2)",
            "W = -210 J (negative work)"
          ]
        },
        {
          "cells_hi": [
            "Q9: एक माह में 250 यूनिट ऊर्जा व्यय — जूल में मान",
            "E = 250 kWh",
            "1 kWh = 3.6 x 10^6 J",
            "E = 9 x 10^8 J"
          ],
          "cells_en": [
            "Q9: 250 units consumed in a month — value in Joules",
            "E = 250 kWh",
            "1 kWh = 3.6 x 10^6 J",
            "E = 9 x 10^8 J"
          ]
        },
        {
          "cells_hi": [
            "Q10: 40 kg पिंड 5 m ऊँचाई पर; आधे रास्ते पर KE",
            "m = 40 kg, h = 5 m, g = 10",
            "PE = mgh; आधे पर KE = PE/2",
            "PE = 2000 J; आधे पर KE = 1000 J"
          ],
          "cells_en": [
            "Q10: 40 kg body at 5 m height; KE halfway down",
            "m = 40 kg, h = 5 m, g = 10",
            "PE = mgh; halfway KE = PE/2",
            "PE = 2000 J; halfway KE = 1000 J"
          ]
        },
        {
          "cells_hi": [
            "Q14: 1500 W हीटर 10 घंटे चला",
            "P = 1.5 kW, t = 10 h",
            "E = P x t",
            "E = 15 kWh (15 यूनिट)"
          ],
          "cells_en": [
            "Q14: 1500 W heater runs for 10 hours",
            "P = 1.5 kW, t = 10 h",
            "E = P x t",
            "E = 15 kWh (15 units)"
          ]
        },
        {
          "cells_hi": [
            "Q17: 1500 kg कार 60 km/h से रोकने में कार्य",
            "m = 1500 kg, u = 50/3 m/s, v = 0",
            "W = -1/2 m u^2",
            "W = -208333.3 J (approx -208.3 kJ)"
          ],
          "cells_en": [
            "Q17: Work to stop 1500 kg car moving at 60 km/h",
            "m = 1500 kg, u = 50/3 m/s, v = 0",
            "W = -1/2 m u^2",
            "W = -208333.3 J (approx -208.3 kJ)"
          ]
        },
        {
          "cells_hi": [
            "Q20: 500 W के 4 उपकरण 10 घंटे चले",
            "P_total = 4 x 0.5 = 2 kW, t = 10 h",
            "E = P_total x t",
            "E = 20 kWh (20 यूनिट)"
          ],
          "cells_en": [
            "Q20: Four 500 W devices used for 10 hours",
            "P_total = 4 x 0.5 = 2 kW, t = 10 h",
            "E = P_total x t",
            "E = 20 kWh (20 units)"
          ]
        }
      ]
    },
    "concept_md_hi": "### प्रमुख पाठ्यपुस्तक प्रश्नों के चरणबद्ध हल\n\n**प्रश्न 4 (कार्य-ऊर्जा प्रमेय):** $m = 20\\text{ kg}$, $u = 5\\text{ m/s}$, $v = 2\\text{ m/s}$।\n$$W = \\frac{1}{2}m(v^2 - u^2) = \\frac{1}{2}(20)(2^2 - 5^2) = 10(4 - 25) = -210\\text{ J}$$\n\n**प्रश्न 9 ($250$ यूनिट को जूल में बदलना):**\n$$E = 250 \\times 3.6 \\times 10^6\\text{ J} = 900 \\times 10^6\\text{ J} = 9 \\times 10^8\\text{ J}$$\n\n**प्रश्न 10 ($40\\text{ kg}$ पिंड $5\\text{ m}$ ऊँचाई पर, $g = 10\\text{ m/s}^2$):**\n- शीर्ष पर स्थितिज ऊर्जा $E_p = mgh = 40 \\times 10 \\times 5 = 2000\\text{ J}$।\n- ठीक आधे रास्ते ($h = 2.5\\text{ m}$) पर आधी स्थितिज ऊर्जा गतिज ऊर्जा में बदल जाएगी, अतः $E_k = 1000\\text{ J}$।\n\n**प्रश्न 11 (उपग्रह पर गुरुत्व बल का कार्य):** पृथ्वी के चारों ओर घूमते उपग्रह पर गुरुत्व बल विस्थापन के लंबवत ($90^\\circ$) होता है, अतः किया गया कार्य **शून्य ($0\\text{ J}$)** है।\n\n**प्रश्न 15 (लोलक / Pendulum):** दोलन करते लोलक की अंतिम स्थितियों पर $E_p$ अधिकतम व $E_k = 0$, तथा माध्य स्थिति पर $E_k$ अधिकतम व $E_p = 0$ होती है। अंत में वायु घर्षण से यांत्रिक ऊर्जा ऊष्मा में बदल जाती है, अतः ऊर्जा संरक्षण का उल्लंघन नहीं होता।",
    "concept_md_en": "### Step-by-Step Solutions of Key Exercises\n\n**Q4 (Work-Energy Theorem):** $m = 20\\text{ kg}$, $u = 5\\text{ m/s}$, $v = 2\\text{ m/s}$.\n$$W = \\frac{1}{2}(20)(4 - 25) = -210\\text{ J}$$\n\n**Q9 ($250\\text{ units}$ in Joules):**\n$$E = 250 \\times 3.6 \\times 10^6 = 9 \\times 10^8\\text{ J}$$\n\n**Q10 ($40\\text{ kg}$ at $5\\text{ m}$, $g = 10\\text{ m/s}^2$):**\n- Top PE $= 40 \\times 10 \\times 5 = 2000\\text{ J}$; halfway down ($2.5\\text{ m}$), half converts to KE $= 1000\\text{ J}$.\n\n**Q11 (Satellite Work):** Gravity acts at $90^\\circ$ to tangential displacement, so work done $= 0\\text{ J}$.\n\n**Q15 (Pendulum):** Energy alternates between PE (extremes) and KE (mean position); it stops eventually as air friction converts mechanical energy into heat — conserving total energy.",
    "exam_tip_hi": "प्रश्न 9 ($250$ यूनिट $= 9 \\times 10^8\\text{ J}$) बिहार बोर्ड का सीधा ऑब्जेक्टिव और 2-अंकीय प्रश्न है — गणना $250 \\times 3.6 = 900 \\implies 9 \\times 10^8\\text{ J}$ याद रखें!",
    "exam_tip_en": "Q9 ($250\\text{ units} = 9 \\times 10^8\\text{ J}$) is a frequent BSEB MCQ & 2M numerical — remember $250 \\times 3.6 = 900 \\implies 9 \\times 10^8\\text{ J}$!",
    "glossary_terms": [
      {
        "term_hi": "कार्य-ऊर्जा प्रमेय",
        "term_en": "Work-Energy Theorem",
        "pronunciation_hi": "वर्क-एनर्जी थ्योरम",
        "definition_hi": "किसी वस्तु पर किए गए कुल कार्य का उसकी गतिज ऊर्जा में परिवर्तन के बराबर होना ($W = \\Delta E_k$)।",
        "definition_en": "Principle stating net work done on an object equals its change in kinetic energy ($W = \\Delta E_k$)."
      },
      {
        "term_hi": "अश्वशक्ति (HP)",
        "term_en": "Horsepower (HP)",
        "pronunciation_hi": "हॉर्सपावर",
        "definition_hi": "मोटर व पंप की शक्ति का प्रचलित मात्रक ($1\\text{ HP} = 746\\text{ W}$)।",
        "definition_en": "Practical unit of motor/pump power ($1\\text{ HP} = 746\\text{ W}$)."
      }
    ],
    "quick_check": {
      "q_hi": "एक $60\\text{ W}$ का बल्ब प्रतिदिन $6$ घंटे जलता है। एक दिन में कितने यूनिट (kWh) बिजली खर्च होगी?",
      "q_en": "A $60\\text{ W}$ bulb runs $6\\text{ hours}$ daily. How many kWh units does it consume per day?",
      "answer_hi": "$P = 0.06\\text{ kW} \\implies E = 0.06 \\times 6 = 0.36\\text{ kWh}$ (यूनिट)।",
      "answer_en": "$P = 0.06\\text{ kW} \\implies E = 0.06 \\times 6 = 0.36\\text{ kWh}$ (units)."
    }
  },
  {
    "id": "sci9-10-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड कक्षा 9 वार्षिक परीक्षा प्रश्न बैंक एवं मॉडल प्रश्नोत्तर",
    "heading_en": "6. BSEB Class 9 Annual Exam Question Bank & Model Solutions",
    "analogy_hi": "अध्याय 10 से बिहार बोर्ड में हर वर्ष जूल-वाट-kWh के मात्रक, गतिज ऊर्जा का निगमन ($E_k = \\frac{1}{2}mv^2$), और मुक्त पतन में ऊर्जा संरक्षण का 5-अंकीय प्रमाण पूछा जाता है।",
    "analogy_en": "BSEB Class 9 exams reliably ask Joule/Watt/kWh units, derivation of $E_k = \\frac{1}{2}mv^2$, and the 5-mark proof of energy conservation during free fall.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "अध्याय 10 के सभी मात्रकों व राशियों का परीक्षा रिवीजन चार्ट",
      "title_en": "Exam Revision Chart of Chapter 10 Quantities & Units",
      "caption_hi": "कार्य, ऊर्जा और शक्ति के मात्रकों में कभी भ्रमित न हों।",
      "caption_en": "Never mix up units of work, energy, and power.",
      "headers_hi": [
        "भौतिक राशि",
        "सूत्र",
        "SI मात्रक",
        "महत्वपूर्ण रूपांतरण"
      ],
      "headers_en": [
        "Physical Quantity",
        "Formula",
        "SI Unit",
        "Key Conversion"
      ],
      "rows": [
        {
          "cells_hi": [
            "कार्य (Work)",
            "W = F × s",
            "जूल (J = N·m)",
            "1 kJ = 1000 J"
          ],
          "cells_en": [
            "Work",
            "W = F × s",
            "Joule (J = N·m)",
            "1 kJ = 1000 J"
          ]
        },
        {
          "cells_hi": [
            "गतिज ऊर्जा (KE)",
            "E_k = 1/2 m v^2",
            "जूल (J)",
            "वेग 2x -> KE 4x"
          ],
          "cells_en": [
            "Kinetic Energy",
            "E_k = 1/2 m v^2",
            "Joule (J)",
            "Speed 2x -> KE 4x"
          ]
        },
        {
          "cells_hi": [
            "स्थितिज ऊर्जा (PE)",
            "E_p = m g h",
            "जूल (J)",
            "केवल ऊँचाई h पर निर्भर"
          ],
          "cells_en": [
            "Potential Energy",
            "E_p = m g h",
            "Joule (J)",
            "Depends only on height h"
          ]
        },
        {
          "cells_hi": [
            "शक्ति (Power)",
            "P = W / t",
            "वाट (W = J/s)",
            "1 kW = 1000 W; 1 HP = 746 W"
          ],
          "cells_en": [
            "Power",
            "P = W / t",
            "Watt (W = J/s)",
            "1 kW = 1000 W; 1 HP = 746 W"
          ]
        },
        {
          "cells_hi": [
            "व्यावसायिक ऊर्जा",
            "E = P(kW) × t(h)",
            "kWh (1 यूनिट)",
            "1 kWh = 3.6 × 10^6 J"
          ],
          "cells_en": [
            "Commercial Energy",
            "E = P(kW) × t(h)",
            "kWh (1 unit)",
            "1 kWh = 3.6 × 10^6 J"
          ]
        }
      ]
    },
    "concept_md_hi": "### मॉडल प्रश्नोत्तर (BSEB वार्षिक परीक्षा पैटर्न)\n\n**1. (2 अंक) शक्ति किसे कहते हैं? $1$ वाट ($1\\text{ W}$) शक्ति की परिभाषा दें।**\nउत्तर: कार्य करने की दर को **शक्ति ($P = W/t$)** कहते हैं। यदि कोई अभिकर्ता $1\\text{ s}$ (1 सेकंड) में $1\\text{ J}$ (1 जूल) कार्य करे, तो उसकी शक्ति **$1$ वाट ($1\\text{ W}$)** कहलाती है ($1\\text{ W} = 1\\text{ J/s}$)।\n\n**2. (2 अंक) $1\\text{ kWh}$ (1 किलोवाट-घंटा) को जूल में परिवर्तित करें।**\nउत्तर: $1\\text{ kWh} = 1\\text{ kW} \\times 1\\text{ h} = 1000\\text{ W} \\times 3600\\text{ s} = 3600000\\text{ J} = 3.6 \\times 10^6\\text{ J}$।\n\n**3. (5 अंक) गतिज ऊर्जा किसे कहते हैं? $m$ द्रव्यमान और $v$ वेग से गतिशील वस्तु के लिए $E_k = \\frac{1}{2}mv^2$ सिद्ध करें।**\nउत्तर: गति के कारण निहित ऊर्जा गतिज ऊर्जा है। $W = Fs = ma \\times \\frac{v^2 - u^2}{2a} = \\frac{1}{2}m(v^2 - u^2)$; विरामावस्था ($u = 0$) के लिए $E_k = \\frac{1}{2}mv^2$।",
    "concept_md_en": "### Model Q&A (BSEB Annual Exam Pattern)\n\n**1. (2 Marks) Define power and $1\\text{ Watt}$.**\nAnswer: Power is rate of doing work ($P = W/t$). Power is **$1\\text{ Watt}$** when $1\\text{ Joule}$ of work is done in $1\\text{ second}$ ($1\\text{ W} = 1\\text{ J/s}$).\n\n**2. (2 Marks) Convert $1\\text{ kWh}$ into Joules.**\nAnswer: $1\\text{ kWh} = 1000\\text{ W} \\times 3600\\text{ s} = 3.6 \\times 10^6\\text{ J}$.\n\n**3. (5 Marks) Define kinetic energy and derive $E_k = \\frac{1}{2}mv^2$.**\nAnswer: Energy due to motion is kinetic energy. From $W = Fs = ma \\cdot \\frac{v^2 - u^2}{2a}$, taking $u = 0$ yields $E_k = \\frac{1}{2}mv^2$.",
    "exam_tip_hi": "अधिकांश छात्र **kW** (शक्ति का मात्रक) और **kWh** (ऊर्जा का मात्रक) में उलझ जाते हैं! घंटा ($h$) जुड़ते ही वह **ऊर्जा** बन जाता है ($E = P \\times t$)।",
    "exam_tip_en": "Never mix up **kW** (unit of power) with **kWh** (unit of energy)! Multiplying by hours ($h$) turns power into **energy** ($E = P \\times t$).",
    "glossary_terms": [
      {
        "term_hi": "औसत शक्ति",
        "term_en": "Average Power",
        "pronunciation_hi": "एवरेज पावर",
        "definition_hi": "कुल उपभुक्त ऊर्जा को कुल लिए गए समय से भाग देने पर प्राप्त शक्ति।",
        "definition_en": "Total energy consumed divided by total time taken."
      },
      {
        "term_hi": "शून्य कार्य",
        "term_en": "Zero Work",
        "pronunciation_hi": "ज़ीरो वर्क",
        "definition_hi": "विस्थापन शून्य होने अथवा बल व विस्थापन के बीच $90^\\circ$ कोण होने पर किया गया कार्य।",
        "definition_en": "Work when displacement is zero or force is perpendicular ($90^\\circ$) to displacement."
      }
    ],
    "quick_check": {
      "q_hi": "किलोवाट-घंटा ($\\text{kWh}$) किस भौतिक राशि का मात्रक है?",
      "q_en": "Kilowatt-hour ($\\text{kWh}$) is the unit of which physical quantity?",
      "answer_hi": "**विद्युत ऊर्जा (Electrical Energy)** का (शक्ति का नहीं!)।",
      "answer_en": "**Electrical Energy** (NOT power!)."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [
    {
      "latex": "W = F \\times s",
      "label_hi": "कार्य (Work)",
      "label_en": "Work Done",
      "when_to_use_hi": "जब बल F और बल की दिशा में विस्थापन s दिया हो।",
      "when_to_use_en": "When force F and displacement s along F are given."
    },
    {
      "latex": "E_k = \\frac{1}{2} m v^2",
      "label_hi": "गतिज ऊर्जा (Kinetic Energy)",
      "label_en": "Kinetic Energy",
      "when_to_use_hi": "गतिशील वस्तु के द्रव्यमान m और वेग v से ऊर्जा निकालने में।",
      "when_to_use_en": "To compute energy of a moving mass m at velocity v."
    },
    {
      "latex": "E_p = m g h",
      "label_hi": "गुरुत्वीय स्थितिज ऊर्जा",
      "label_en": "Gravitational Potential Energy",
      "when_to_use_hi": "ऊँचाई h पर रखी वस्तु की ऊर्जा या उठाने का कार्य निकालने में।",
      "when_to_use_en": "For energy at height h or work done lifting vertically."
    },
    {
      "latex": "P = \\frac{W}{t},\\quad 1\\text{ kWh} = 3.6 \\times 10^6\\text{ J}",
      "label_hi": "शक्ति व व्यावसायिक ऊर्जा मात्रक",
      "label_en": "Power & Commercial Energy Unit",
      "when_to_use_hi": "शक्ति (W) व घरेलू बिजली बिल (यूनिट) के सवालों में।",
      "when_to_use_en": "In power (W) and electricity unit billing problems."
    }
  ],
  "key_dates_or_facts": [
    {
      "tag": "1 kWh Value",
      "fact_hi": "1 किलोवाट-घंटा (1 यूनिट) = 3.6 × 10^6 जूल (यह ऊर्जा का मात्रक है)।",
      "fact_en": "1 kilowatt-hour (1 unit) = 3.6 × 10^6 Joules (unit of energy)."
    },
    {
      "tag": "1 Horsepower",
      "fact_hi": "1 अश्वशक्ति (1 HP) = 746 वाट।",
      "fact_en": "1 Horsepower (1 HP) = 746 Watts."
    },
    {
      "tag": "90° Zero Work",
      "fact_hi": "बल व विस्थापन के बीच 90° कोण होने पर (कुली का चलना, उपग्रह परिक्रमा) कार्य शून्य होता है।",
      "fact_en": "Work is zero when force and displacement are at 90° (porter walking, orbiting satellite)."
    },
    {
      "tag": "KE Scaling",
      "fact_hi": "गतिज ऊर्जा वेग के वर्ग के समानुपाती है — वेग दोगुना करने पर KE 4 गुना हो जाती है।",
      "fact_en": "KE scales with v^2 — doubling speed quadruples kinetic energy."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "kWh को शक्ति (Power) का मात्रक समझ लेना।",
      "mistake_en": "Confusing kWh as a unit of power.",
      "fix_hi": "kW शक्ति का मात्रक है, जबकि kWh (= kW × h) सदैव ऊर्जा का मात्रक है।",
      "fix_en": "kW is power, whereas kWh (= power × time) is always energy."
    },
    {
      "mistake_hi": "वेग दोगुना होने पर गतिज ऊर्जा को भी केवल दोगुना लिख देना।",
      "mistake_en": "Thinking KE doubles when velocity doubles.",
      "fix_hi": "KE = ½mv² में v का वर्ग होता है, इसलिए 2² = 4 गुना होगी।",
      "fix_en": "Because v is squared in KE = ½mv², doubling v makes KE 4 times."
    },
    {
      "mistake_hi": "बिजली बिल सवाल में वाट (W) को सीधे घंटों से गुणा कर kWh मान लेना।",
      "mistake_en": "Multiplying Watts directly by hours without dividing by 1000.",
      "fix_hi": "पहले वाट को 1000 से भाग देकर kW में बदलें, फिर घंटे से गुणा करें।",
      "fix_en": "Divide Watts by 1000 to convert to kW first, then multiply by hours."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "गतिज ऊर्जा (KE = ½mv²) की व्युत्पत्ति",
      "topic_en": "Derivation of Kinetic Energy Formula",
      "years": [
        "2022",
        "2023",
        "2024"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "मुक्त पतन में ऊर्जा संरक्षण का सत्यापन",
      "topic_en": "Proof of Energy Conservation in Free Fall",
      "years": [
        "2021",
        "2023",
        "2025"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "1 kWh = 3.6 × 10^6 J व बिजली बिल संख्यात्मक",
      "topic_en": "1 kWh Conversion & Electricity Bill Numericals",
      "years": [
        "2022",
        "2024",
        "2025"
      ],
      "expected_marks": 2
    },
    {
      "topic_hi": "धनात्मक, ऋणात्मक व शून्य कार्य के उदाहरण",
      "topic_en": "Positive, Negative & Zero Work Examples",
      "years": [
        "2023",
        "2024"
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
  'bseb-9-sci-ch10',
  3,
  'छात्र वैज्ञानिक कार्य की शर्तें व शून्य कार्य का तर्क समझेंगे, गतिज व स्थितिज ऊर्जा के सूत्र व्युत्पन्न करेंगे, मुक्त पतन में ऊर्जा संरक्षण सिद्ध करेंगे और बिजली बिल के यूनिट निकालना सीखेंगे।',
  'Students will master scientific work and zero-work cases, derive KE & PE formulas, verify energy conservation in free fall, and compute household kWh electricity bills.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "वैज्ञानिक कार्य, शून्य कार्य व कुली उदाहरण",
    "phase_en": "Scientific Work, Zero Work & Porter Example",
    "teacher_action_hi": "एक छात्र को कक्षा की दीवार धकेलने और दूसरे को सिर पर किताब रखकर समतल चलने को कहें। दोनों में वैज्ञानिक कार्य 0 क्यों है — 90° कोण से समझाएँ।",
    "teacher_action_en": "Have one student push the wall and another walk flat with a book on their head. Explain why scientific work is 0 in both (s = 0 and 90° angle).",
    "student_check_hi": "पूछें: 10 N बल से मेज़ 3 m खिसके तो कार्य कितना? (30 J)",
    "student_check_en": "Ask: If 10 N pushes a desk 3 m, what is the work done? (30 J)"
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "गतिज ऊर्जा (½mv²), स्थितिज ऊर्जा (mgh) व ऊर्जा संरक्षण",
    "phase_en": "KE (½mv²), PE (mgh) & Conservation of Energy",
    "teacher_action_hi": "बोर्ड पर v² - u² = 2as से KE = ½mv² सिद्ध करें। फिर A (शीर्ष), B (मध्य), C (तल) तीन बिंदुओं पर PE + KE = mgh सिद्ध कर लोलक गतिविधि दिखाएँ।",
    "teacher_action_en": "Derive KE = ½mv² using v² - u² = 2as. Then prove PE + KE = mgh at points A, B, and C with a simple string-and-chalk pendulum.",
    "student_check_hi": "पूछें: वेग दोगुना करने पर गतिज ऊर्जा कितने गुना बढ़ेगी? (4 गुना)",
    "student_check_en": "Ask: By what factor does KE increase if speed doubles? (4 times)"
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "शक्ति (वाट), अश्वशक्ति व घरेलू बिजली बिल गणना",
    "phase_en": "Power (Watt), Horsepower & Household Bill Calculation",
    "teacher_action_hi": "1 kWh = 1000 W × 3600 s = 3.6 × 10⁶ J सिद्ध करें। कक्षा के पंखे (75 W) और LED बल्ब (10 W) का मासिक यूनिट बिल बोर्ड पर निकलवाएँ।",
    "teacher_action_en": "Derive 1 kWh = 3.6 × 10⁶ J. Calculate a monthly electricity bill in units using classroom ceiling fans (75 W) and LED bulbs (10 W).",
    "student_check_hi": "छात्रों से 1500 W हीटर के 10 घंटे चलने पर खर्च यूनिट निकलवाएँ (15 यूनिट)।",
    "student_check_en": "Have students calculate units for a 1500 W heater running 10 hours (15 units)."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड सूत्र बॉक्स: कार्य, ऊर्जा व शक्ति",
    "heading_en": "Blackboard Formula Box: Work, Energy & Power",
    "points_hi": [
      "कार्य: W = F × s (SI: जूल J = N·m); 90° पर W = 0",
      "गतिज ऊर्जा: E_k = ½mv²  |  स्थितिज ऊर्जा: E_p = mgh",
      "ऊर्जा संरक्षण: E_p + E_k = mgh (सदैव नियत)",
      "शक्ति: P = W / t (SI: वाट W = J/s); 1 HP = 746 W",
      "1 यूनिट = 1 kWh = 3.6 × 10⁶ J"
    ],
    "points_en": [
      "Work: W = F × s (SI: Joule J = N·m); at 90°, W = 0",
      "KE = ½mv²  |  PE = mgh",
      "Conservation: PE + KE = mgh (always constant)",
      "Power: P = W / t (SI: Watt W = J/s); 1 HP = 746 W",
      "1 Unit = 1 kWh = 3.6 × 10⁶ J"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "धागा-पत्थर सरल लोलक व घर का बिजली ऑडिट (शून्य-लागत गतिविधि)",
    "title_en": "String-Stone Pendulum & Home Electricity Audit (Zero-Cost Activity)",
    "materials_hi": "1 मीटर धागा, छोटा पत्थर/रबर, कक्षा की कॉपी",
    "materials_en": "1 m string, small eraser/pebble, notebook",
    "steps_hi": "सरल लोलक झुलाकर किनारों पर अधिकतम स्थितिज ऊर्जा व बीच में अधिकतम गतिज ऊर्जा चिह्नित करें। साथ ही घर के 3 उपकरणों (बल्ब, पंखा, टीवी) की वाट क्षमता लिखकर दैनिक यूनिट निकालें।",
    "steps_en": "Swing a simple pendulum and mark maximum PE at extremes and maximum KE at the centre. Then list wattages of 3 home appliances (bulb, fan, TV) to compute daily kWh."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "धनात्मक, ऋणात्मक और शून्य कार्य के 2-2 उदाहरण लिखें तथा 1 kWh को जूल में बदलें।",
    "task_en": "Write 2 examples each of positive, negative, and zero work, and convert 1 kWh to Joules."
  },
  {
    "level": "BOARD",
    "task_hi": "40 kg की वस्तु 5 m ऊँचाई पर रखी है। इसकी स्थितिज ऊर्जा व गिरते समय ठीक आधे रास्ते पर गतिज ऊर्जा ज्ञात करें (g = 10 m/s²)।",
    "task_en": "A 40 kg mass is raised to 5 m. Find its PE at the top and KE halfway down during free fall (g = 10 m/s²)."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "अपने घर के बिजली मीटर की जाँच कर 100 W के 2 बल्ब (5 घंटे/दिन) और 75 W के 2 पंखे (10 घंटे/दिन) का 30 दिनों का कुल यूनिट व 7 रुपये/यूनिट की दर से बिल निकालें।",
    "task_en": "Calculate the 30-day electricity bill at Rs 7/unit for two 100 W bulbs (5 h/day) and two 75 W fans (10 h/day)."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र मानते हैं कि भारी बैग उठाकर एक जगह खड़े रहने पर बहुत अधिक वैज्ञानिक कार्य होता है।",
    "misconception_en": "Students think standing still holding a heavy bag does a lot of scientific work.",
    "correction_hi": "स्पष्ट करें कि मांसपेशियाँ थकती हैं पर विस्थापन s = 0 होने से भौतिकी में W = F × 0 = 0 J है।",
    "correction_en": "Clarify that muscles tire internally, yet since displacement s = 0, mechanical work W = F × 0 = 0 J."
  },
  {
    "misconception_hi": "छात्र किलोवाट-घंटा (kWh) को शक्ति का मात्रक समझ लेते हैं।",
    "misconception_en": "Students treat kilowatt-hour (kWh) as a unit of power.",
    "correction_hi": "याद दिलाएँ: kW शक्ति है; समय (h) से गुणा करते ही वह ऊर्जा (E = P × t) बन जाती है।",
    "correction_en": "Remind them: kW is power; multiplying by hours (h) converts it into energy (E = P × t)."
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
    '10000030-0010-4000-8000-000000000001', 'bseb-9-sci', 'bseb-9-sci-ch10', 'Work, KE & PE Formulas', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Class 9',
    'कार्य, गतिज ऊर्जा और स्थितिज ऊर्जा के सूत्र व SI मात्रक क्या हैं?',
    'What are the formulas and SI unit of Work, Kinetic Energy, and Potential Energy?',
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
  "front_hi": "कार्य (W), गतिज ऊर्जा (KE) और स्थितिज ऊर्जा (PE) के सूत्र तथा तीनों का साझा SI मात्रक बताएँ।",
  "front_en": "State the formulas of Work, KE, and PE along with their shared SI unit.",
  "back_hi": "W = F × s  |  KE = ½mv²  |  PE = mgh  |  तीनों का SI मात्रक = जूल (J = N·m)।",
  "back_en": "W = F × s  |  KE = ½mv²  |  PE = mgh  |  Shared SI unit = Joule (J = N·m).",
  "mnemonic_hi": "कार्य व सभी ऊर्जाओं का एक ही राजा मात्रक = जूल (J)!",
  "mnemonic_en": "Work and all forms of energy share one SI unit: Joule (J)!",
  "formula_latex": "W = Fs,\\quad E_k = \\frac{1}{2}mv^2,\\quad E_p = mgh"
}$json$::jsonb,
    true
  ),
  (
    '10000030-0010-4000-8000-000000000002', 'bseb-9-sci', 'bseb-9-sci-ch10', 'Power, HP & 1 kWh', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Class 9',
    'शक्ति का सूत्र, 1 HP का मान और 1 kWh का जूल में मान क्या है?',
    'What are the Power formula, value of 1 HP, and Joule equivalent of 1 kWh?',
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
  "front_hi": "शक्ति (P) का सूत्र, 1 अश्वशक्ति (HP) और 1 किलोवाट-घंटा (1 यूनिट) का जूल में मान बताएँ।",
  "front_en": "State the Power formula, 1 HP in Watts, and 1 kWh in Joules.",
  "back_hi": "P = W / t (SI: वाट W = J/s)  |  1 HP = 746 W  |  1 kWh = 3.6 × 10⁶ J (ऊर्जा का व्यावसायिक मात्रक)।",
  "back_en": "P = W / t (SI: Watt W = J/s)  |  1 HP = 746 W  |  1 kWh = 3.6 × 10⁶ J (commercial unit of energy).",
  "mnemonic_hi": "746 वाट = 1 HP, 3.6 × 10^6 जूल = 1 यूनिट!",
  "mnemonic_en": "746 W = 1 HP, 3.6 × 10^6 J = 1 kWh!",
  "formula_latex": "P = \\frac{W}{t},\\quad 1\\text{ HP} = 746\\text{ W},\\quad 1\\text{ kWh} = 3.6 \\times 10^6\\text{ J}"
}$json$::jsonb,
    true
  ),
  (
    '10000030-0010-4000-8000-000000000003', 'bseb-9-sci', 'bseb-9-sci-ch10', 'Energy Conversion Devices', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB Class 9',
    'उपकरणों को उनके द्वारा किए जाने वाले सही ऊर्जा रूपांतरण से मिलाएँ:',
    'Match each device in Column A with the energy transformation it performs in Column B:',
    NULL, NULL,
    'मोटर बिजली लेकर घूमती है, जबकि जनित्र घूमकर बिजली बनाता है।',
    'Motor takes electricity to spin, while generator spins to make electricity.',
    'मोटर (विद्युत->यांत्रिक), जनित्र (यांत्रिक->विद्युत), माइक्रोफोन (ध्वनि->विद्युत), सौर सेल (सौर->विद्युत)।',
    'Motor (Electrical->Mechanical), Generator (Mechanical->Electrical), Microphone (Sound->Electrical), Solar cell (Solar->Electrical).',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "यंत्र को सही ऊर्जा रूपांतरण से मिलाएँ",
  "instruction_en": "Match each device to its energy conversion",
  "pairs": [
    {
      "id": "e1",
      "left_hi": "विद्युत मोटर (Electric Motor)",
      "left_en": "Electric Motor",
      "right_hi": "विद्युत -> यांत्रिक ऊर्जा",
      "right_en": "Electrical -> Mechanical"
    },
    {
      "id": "e2",
      "left_hi": "विद्युत जनित्र (Dynamo)",
      "left_en": "Electric Generator (Dynamo)",
      "right_hi": "यांत्रिक -> विद्युत ऊर्जा",
      "right_en": "Mechanical -> Electrical"
    },
    {
      "id": "e3",
      "left_hi": "माइक्रोफोन (Microphone)",
      "left_en": "Microphone",
      "right_hi": "ध्वनि -> विद्युत ऊर्जा",
      "right_en": "Sound -> Electrical"
    },
    {
      "id": "e4",
      "left_hi": "सौर सेल (Solar Cell)",
      "left_en": "Solar Cell",
      "right_hi": "सौर -> विद्युत ऊर्जा",
      "right_en": "Solar -> Electrical"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000030-0010-4000-8000-000000000004', 'bseb-9-sci', 'bseb-9-sci-ch10', 'Pendulum Energy Positions', 'PRACTICE', 'DIAGRAM_LABEL', 'BOARD', 'BSEB Class 9',
    'दोलन करते सरल लोलक के चित्र में बिंदु (1), (2) और (3) पर ऊर्जा की अवस्था पहचानें:',
    'Identify the energy state at positions (1), (2), and (3) of the oscillating simple pendulum:',
    NULL, NULL,
    'दोनों छोरों पर ऊँचाई अधिकतम (PE अधिकतम) और सबसे नीचे बीच में चाल अधिकतम (KE अधिकतम) होती है।',
    'Extreme ends have max height (max PE) and lowest centre has max speed (max KE).',
    '(1) बायाँ छोर = अधिकतम PE (KE = 0), (2) माध्य स्थिति = अधिकतम KE, (3) दायाँ छोर = अधिकतम PE (KE = 0)।',
    '(1) Left extreme = Max PE (KE = 0), (2) Mean position = Max KE, (3) Right extreme = Max PE (KE = 0).',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    $json${
  "kind": "DIAGRAM_LABEL",
  "instruction_hi": "लोलक के 1, 2 और 3 बिंदुओं की ऊर्जा अवस्था चुनें",
  "instruction_en": "Select the energy state for pendulum points 1, 2, and 3",
  "diagram": {
    "type": "SVG_DIAGRAM",
    "title_hi": "सरल लोलक में स्थितिज व गतिज ऊर्जा रूपांतरण",
    "title_en": "PE and KE Transformation in a Simple Pendulum",
    "caption_hi": "दोलन करते लोलक की तीन प्रमुख स्थितियाँ चिह्नित हैं।",
    "caption_en": "Three key positions of an oscillating pendulum are marked.",
    "viewBox": "0 0 560 240",
    "elements": [
      {
        "kind": "line",
        "x1": 180,
        "y1": 28,
        "x2": 380,
        "y2": 28,
        "stroke": "#334155",
        "strokeWidth": 4
      },
      {
        "kind": "line",
        "x1": 280,
        "y1": 28,
        "x2": 280,
        "y2": 195,
        "stroke": "#059669",
        "strokeWidth": 2.5
      },
      {
        "kind": "line",
        "x1": 280,
        "y1": 28,
        "x2": 155,
        "y2": 155,
        "stroke": "#1E3A8A",
        "strokeWidth": 2,
        "dashed": true
      },
      {
        "kind": "line",
        "x1": 280,
        "y1": 28,
        "x2": 405,
        "y2": 155,
        "stroke": "#D97706",
        "strokeWidth": 2,
        "dashed": true
      },
      {
        "kind": "path",
        "d": "M 155 155 Q 280 225 405 155",
        "fill": "none",
        "stroke": "#94A3B8",
        "strokeWidth": 1.5,
        "dashed": true
      },
      {
        "kind": "circle",
        "cx": 155,
        "cy": 155,
        "r": 14,
        "fill": "#1E3A8A"
      },
      {
        "kind": "circle",
        "cx": 280,
        "cy": 195,
        "r": 14,
        "fill": "#059669"
      },
      {
        "kind": "circle",
        "cx": 405,
        "cy": 155,
        "r": 14,
        "fill": "#D97706"
      },
      {
        "kind": "label",
        "x": 120,
        "y": 160,
        "text_hi": "(1)",
        "text_en": "(1)",
        "fill": "#1E3A8A",
        "fontSize": 15,
        "anchor": "end",
        "bold": true
      },
      {
        "kind": "label",
        "x": 280,
        "y": 228,
        "text_hi": "(2)",
        "text_en": "(2)",
        "fill": "#059669",
        "fontSize": 15,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "label",
        "x": 440,
        "y": 160,
        "text_hi": "(3)",
        "text_en": "(3)",
        "fill": "#B45309",
        "fontSize": 15,
        "anchor": "start",
        "bold": true
      }
    ]
  },
  "hotspots": [
    {
      "id": "h1",
      "x": 155,
      "y": 155,
      "label_code": "1",
      "answer_hi": "बायाँ छोर: अधिकतम स्थितिज ऊर्जा (KE = 0)",
      "answer_en": "Left extreme: Maximum PE (KE = 0)",
      "options_hi": [
        "बायाँ छोर: अधिकतम स्थितिज ऊर्जा (KE = 0)",
        "माध्य स्थिति: अधिकतम गतिज ऊर्जा",
        "दायाँ छोर: अधिकतम स्थितिज ऊर्जा (KE = 0)"
      ],
      "options_en": [
        "Left extreme: Maximum PE (KE = 0)",
        "Mean position: Maximum KE",
        "Right extreme: Maximum PE (KE = 0)"
      ]
    },
    {
      "id": "h2",
      "x": 280,
      "y": 195,
      "label_code": "2",
      "answer_hi": "माध्य स्थिति: अधिकतम गतिज ऊर्जा",
      "answer_en": "Mean position: Maximum KE",
      "options_hi": [
        "बायाँ छोर: अधिकतम स्थितिज ऊर्जा (KE = 0)",
        "माध्य स्थिति: अधिकतम गतिज ऊर्जा",
        "दायाँ छोर: अधिकतम स्थितिज ऊर्जा (KE = 0)"
      ],
      "options_en": [
        "Left extreme: Maximum PE (KE = 0)",
        "Mean position: Maximum KE",
        "Right extreme: Maximum PE (KE = 0)"
      ]
    },
    {
      "id": "h3",
      "x": 405,
      "y": 155,
      "label_code": "3",
      "answer_hi": "दायाँ छोर: अधिकतम स्थितिज ऊर्जा (KE = 0)",
      "answer_en": "Right extreme: Maximum PE (KE = 0)",
      "options_hi": [
        "बायाँ छोर: अधिकतम स्थितिज ऊर्जा (KE = 0)",
        "माध्य स्थिति: अधिकतम गतिज ऊर्जा",
        "दायाँ छोर: अधिकतम स्थितिज ऊर्जा (KE = 0)"
      ],
      "options_en": [
        "Left extreme: Maximum PE (KE = 0)",
        "Mean position: Maximum KE",
        "Right extreme: Maximum PE (KE = 0)"
      ]
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000030-0010-4000-8000-000000000005', 'bseb-9-sci', 'bseb-9-sci-ch10', 'Conservation of Energy Statement', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB Class 9',
    'ऊर्जा संरक्षण के नियम का सटीक वैज्ञानिक कथन बनाएँ:',
    'Assemble the exact statement of the Law of Conservation of Energy:',
    NULL, NULL,
    'ऊर्जा को न उत्पन्न किया जा सकता है न नष्ट, केवल क्या किया जा सकता है?',
    'Energy can neither be created nor destroyed, only what?',
    'ऊर्जा को न तो उत्पन्न किया जा सकता है और न ही नष्ट, केवल इसका रूप बदलता है।',
    'Energy can neither be created nor destroyed; it only changes from one form to another.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "शब्दों को सही क्रम में जोड़कर ऊर्जा संरक्षण का नियम लिखें:",
  "prompt_en": "Order the tokens to state conservation of energy:",
  "grammar_formula": "Energy cannot be created or destroyed -> Only transformed",
  "tokens": [
    "ऊर्जा",
    "को",
    "न",
    "उत्पन्न",
    "किया",
    "जा",
    "सकता",
    "है",
    "और",
    "न",
    "नष्ट"
  ],
  "distractors": [
    "दुगुना",
    "शून्य",
    "घटाया"
  ],
  "correct_sentence": "ऊर्जा को न उत्पन्न किया जा सकता है और न नष्ट",
  "pronunciation_hi": "ऊर्जा को न उत्पन्न किया जा सकता है और न नष्ट"
}$json$::jsonb,
    true
  ),
  (
    '10000030-0010-4000-8000-000000000006', 'bseb-9-sci', 'bseb-9-sci-ch10', 'Household Electricity Bill Lab', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB Class 9',
    'घरेलू ऊर्जा परिदृश्य: बिहार के एक घर में $500\text{ W}$ की क्षमता वाले $4$ उपकरण प्रतिदिन $10$ घंटे चलते हैं। एक दिन में कुल कितने यूनिट (kWh) बिजली खर्च होगी?',
    'Household Energy Scenario: Four appliances rated $500\text{ W}$ each run for $10\text{ hours}$ daily in a Bihar home. How many electricity units (kWh) are consumed per day?',
    NULL, NULL,
    'कुल शक्ति वाट में निकालें, $1000$ से भाग देकर $\text{kW}$ बनाएँ, फिर घंटों से गुणा करें।',
    'Compute total power in Watts, divide by $1000$ to get $\text{kW}$, then multiply by hours.',
    'कुल शक्ति $= 4 \times 500 = 2000\text{ W} = 2\text{ kW}$। व्यय ऊर्जा $= 2\text{ kW} \times 10\text{ h} = 20\text{ kWh}$ ($20$ यूनिट)।',
    'Total power $= 4 \times 500 = 2000\text{ W} = 2\text{ kW}$. Energy $= 2 \times 10 = 20\text{ kWh} = 20\text{ units}$.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "RIBBON_DETECTIVE",
  "scene_title_hi": "घरेलू बिजली यूनिट गणना प्रयोगशाला",
  "scene_title_en": "Household Electricity Unit Calculator Lab",
  "prompt_hi": "सही गणना विधि और उत्तर चुनें:",
  "prompt_en": "Select the accurate calculation and unit count:",
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "500 × 10 = 5000 यूनिट",
      "label_en": "500 × 10 = 5000 units"
    },
    {
      "id": "c2",
      "icon": "Sparkles",
      "label_hi": "4 × 500 / 10 = 200 यूनिट",
      "label_en": "4 × 500 / 10 = 200 units"
    },
    {
      "id": "c3",
      "icon": "List",
      "label_hi": "0.5 kW × 10 h = 5 यूनिट (केवल 1 उपकरण मानकर)",
      "label_en": "0.5 kW × 10 h = 5 units (counting only 1 device)"
    },
    {
      "id": "c4",
      "icon": "Search",
      "label_hi": "कुल शक्ति = 2000 W = 2 kW -> 2 kW × 10 h = 20 यूनिट (kWh)",
      "label_en": "Total P = 2000 W = 2 kW -> 2 kW × 10 h = 20 units (kWh)"
    }
  ],
  "correct_choice_id": "c4"
}$json$::jsonb,
    true
  ),
  (
    '10000030-0010-4000-8000-000000000007', 'bseb-9-sci', 'bseb-9-sci-ch10', '1 kWh in Joules', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    '$1$ किलोवाट-घंटा ($1\text{ kWh}$) कितने जूल के बराबर होता है?',
    '$1\text{ kilowatt-hour (1 kWh)}$ is equal to how many Joules?',
    $json$[{"key":"A","text_hi":"$3.6 \\times 10^6\\text{ J}$","text_en":"$3.6 \\times 10^6\\text{ J}$"},{"key":"B","text_hi":"$3.6 \\times 10^5\\text{ J}$","text_en":"$3.6 \\times 10^5\\text{ J}$"},{"key":"C","text_hi":"$3.6 \\times 10^3\\text{ J}$","text_en":"$3.6 \\times 10^3\\text{ J}$"},{"key":"D","text_hi":"$36 \\times 10^6\\text{ J}$","text_en":"$36 \\times 10^6\\text{ J}$"}]$json$::jsonb, 'A',
    '$1000\text{ W} \times 3600\text{ s}$ की गणना करें।',
    'Compute $1000\text{ W} \times 3600\text{ s}$.',
    '$1\text{ kWh} = 1000 \times 3600 = 3600000\text{ J} = 3.6 \times 10^6\text{ J}$।',
    '$1\text{ kWh} = 1000 \times 3600 = 3.6 \times 10^6\text{ J}$.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000030-0010-4000-8000-000000000008', 'bseb-9-sci', 'bseb-9-sci-ch10', 'SI Unit of Power', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    'शक्ति (Power) का SI मात्रक क्या होता है?',
    'What is the SI unit of power?',
    $json$[{"key":"A","text_hi":"जूल (J)","text_en":"Joule (J)"},{"key":"B","text_hi":"वाट (W)","text_en":"Watt (W)"},{"key":"C","text_hi":"न्यूटन (N)","text_en":"Newton (N)"},{"key":"D","text_hi":"किलोवाट-घंटा (kWh)","text_en":"Kilowatt-hour (kWh)"}]$json$::jsonb, 'B',
    'कार्य प्रति सेकंड ($\text{J/s}$) को क्या कहते हैं?',
    'What is Joule per second ($\text{J/s}$) called?',
    'शक्ति का SI मात्रक वाट ($1\text{ W} = 1\text{ J/s}$) है।',
    'SI unit of power is Watt ($1\text{ W} = 1\text{ J/s}$).',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000030-0010-4000-8000-000000000009', 'bseb-9-sci', 'bseb-9-sci-ch10', 'Zero Work Porter', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2022',
    'एक कुली अपने सिर पर $20\text{ kg}$ का बोझ रखकर क्षैतिज प्लेटफ़ॉर्म पर $50\text{ m}$ चलता है। गुरुत्व बल द्वारा किया गया कार्य कितना होगा?',
    'A porter walks $50\text{ m}$ horizontally along a level platform carrying a $20\text{ kg}$ load on his head. How much work is done by gravity?',
    $json$[{"key":"A","text_hi":"$1000\\text{ J}$","text_en":"$1000\\text{ J}$"},{"key":"B","text_hi":"$9800\\text{ J}$","text_en":"$9800\\text{ J}$"},{"key":"C","text_hi":"शून्य ($0\\text{ J}$)","text_en":"Zero ($0\\text{ J}$)"},{"key":"D","text_hi":"$100\\text{ J}$","text_en":"$100\\text{ J}$"}]$json$::jsonb, 'C',
    'गुरुत्व बल (नीचे) और विस्थापन (क्षैतिज) के बीच कोण $90^\circ$ है!',
    'Gravity (vertical) and displacement (horizontal) are at $90^\circ$!',
    'बल और विस्थापन परस्पर लंबवत ($90^\circ$) होने के कारण किया गया कार्य $0\text{ J}$ है।',
    'Force and displacement are perpendicular ($90^\circ$), so work done is $0\text{ J}$.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000030-0010-4000-8000-000000000010', 'bseb-9-sci', 'bseb-9-sci-ch10', 'KE Scaling With Velocity', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    'यदि किसी गतिशील वस्तु का वेग दोगुना ($2v$) कर दिया जाए, तो उसकी गतिज ऊर्जा कितने गुना हो जाएगी?',
    'If the velocity of a moving object is doubled ($2v$), its kinetic energy becomes:',
    $json$[{"key":"A","text_hi":"आधी","text_en":"Half"},{"key":"B","text_hi":"दोगुनी","text_en":"Double"},{"key":"C","text_hi":"तिगुनी","text_en":"Triple"},{"key":"D","text_hi":"चार गुनी","text_en":"Four times"}]$json$::jsonb, 'D',
    '$E_k = \frac{1}{2}mv^2$ में $v$ की जगह $2v$ रखें।',
    'Substitute $2v$ in $E_k = \frac{1}{2}mv^2$.',
    '$E_k'' = \frac{1}{2}m(2v)^2 = 4\left(\frac{1}{2}mv^2\right) = 4E_k$।',
    '$E_k'' = \frac{1}{2}m(2v)^2 = 4E_k$.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000030-0010-4000-8000-000000000011', 'bseb-9-sci', 'bseb-9-sci-ch10', '1 Horsepower in Watts', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    '$1$ अश्वशक्ति ($1\text{ HP}$) कितने वाट के बराबर होती है?',
    '$1\text{ Horsepower (1 HP)}$ equals how many Watts?',
    $json$[{"key":"A","text_hi":"$746\\text{ W}$","text_en":"$746\\text{ W}$"},{"key":"B","text_hi":"$1000\\text{ W}$","text_en":"$1000\\text{ W}$"},{"key":"C","text_hi":"$764\\text{ W}$","text_en":"$764\\text{ W}$"},{"key":"D","text_hi":"$500\\text{ W}$","text_en":"$500\\text{ W}$"}]$json$::jsonb, 'A',
    'यह मोटर पंप की क्षमता मापने का मानक रूपांतरण है।',
    'Standard conversion used for water pumps and electric motors.',
    '$1\text{ HP} = 746\text{ W}$।',
    '$1\text{ HP} = 746\text{ W}$.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000030-0010-4000-8000-000000000012', 'bseb-9-sci', 'bseb-9-sci-ch10', 'Kinetic Energy Numerical', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2023',
    '$15\text{ kg}$ द्रव्यमान की एक वस्तु $4\text{ m/s}$ के एकसमान वेग से गतिशील है। वस्तु की गतिज ऊर्जा कितनी होगी?',
    'An object of mass $15\text{ kg}$ moves with a uniform velocity of $4\text{ m/s}$. What is its kinetic energy?',
    $json$[{"key":"A","text_hi":"$60\\text{ J}$","text_en":"$60\\text{ J}$"},{"key":"B","text_hi":"$120\\text{ J}$","text_en":"$120\\text{ J}$"},{"key":"C","text_hi":"$240\\text{ J}$","text_en":"$240\\text{ J}$"},{"key":"D","text_hi":"$30\\text{ J}$","text_en":"$30\\text{ J}$"}]$json$::jsonb, 'B',
    'सूत्र $E_k = \frac{1}{2}mv^2$ लगाएँ।',
    'Apply $E_k = \frac{1}{2}mv^2$.',
    '$E_k = \frac{1}{2} \times 15 \times 4^2 = \frac{1}{2} \times 15 \times 16 = 120\text{ J}$।',
    '$E_k = \frac{1}{2} \times 15 \times 16 = 120\text{ J}$.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000030-0010-4000-8000-000000000013', 'bseb-9-sci', 'bseb-9-sci-ch10', 'kWh Quantity Identification', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2025',
    'किलोवाट-घंटा ($\text{kWh}$) निम्नलिखित में से किस भौतिक राशि का मात्रक है?',
    'Kilowatt-hour ($\text{kWh}$) is the unit of which physical quantity?',
    $json$[{"key":"A","text_hi":"शक्ति (Power)","text_en":"Power"},{"key":"B","text_hi":"बल (Force)","text_en":"Force"},{"key":"C","text_hi":"ऊर्जा (Energy)","text_en":"Energy"},{"key":"D","text_hi":"संवेग (Momentum)","text_en":"Momentum"}]$json$::jsonb, 'C',
    'शक्ति ($\text{kW}$) × समय ($\text{h}$) किस राशि के बराबर होता है?',
    'Power ($\text{kW}$) × Time ($\text{h}$) equals which quantity?',
    'चूँकि ऊर्जा $=$ शक्ति × समय ($E = P \times t$), इसलिए $\text{kWh}$ विद्युत ऊर्जा का व्यावसायिक मात्रक है।',
    'Since Energy = Power × Time, $\text{kWh}$ is the commercial unit of electrical energy.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000030-0010-4000-8000-000000000014', 'bseb-9-sci', 'bseb-9-sci-ch10', 'Work-Energy Theorem', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2024',
    '$20\text{ kg}$ द्रव्यमान की वस्तु का वेग $5\text{ m/s}$ से घटाकर $2\text{ m/s}$ करने में किया गया कार्य कितना होगा?',
    'How much work is done to change the velocity of a $20\text{ kg}$ mass from $5\text{ m/s}$ to $2\text{ m/s}$?',
    $json$[{"key":"A","text_hi":"$+210\\text{ J}$","text_en":"$+210\\text{ J}$"},{"key":"B","text_hi":"$-420\\text{ J}$","text_en":"$-420\\text{ J}$"},{"key":"C","text_hi":"$-90\\text{ J}$","text_en":"$-90\\text{ J}$"},{"key":"D","text_hi":"$-210\\text{ J}$","text_en":"$-210\\text{ J}$"}]$json$::jsonb, 'D',
    '$W = \frac{1}{2}m(v^2 - u^2)$ में $u = 5$ और $v = 2$ रखें।',
    'Substitute $u = 5$ and $v = 2$ in $W = \frac{1}{2}m(v^2 - u^2)$.',
    '$W = \frac{1}{2}(20)(2^2 - 5^2) = 10(4 - 25) = -210\text{ J}$।',
    '$W = 10(4 - 25) = -210\text{ J}$.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000030-0010-4000-8000-000000000015', 'bseb-9-sci', 'bseb-9-sci-ch10', 'Potential Energy Numerical', 'EXAM_ONLY', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    '$10\text{ kg}$ द्रव्यमान की वस्तु को धरती से $6\text{ m}$ ऊँचाई तक उठाने पर उसमें संचित स्थितिज ऊर्जा कितनी होगी? ($g = 9.8\text{ m/s}^2$)',
    'Find the potential energy stored in a $10\text{ kg}$ object lifted $6\text{ m}$ above ground ($g = 9.8\text{ m/s}^2$).',
    $json$[{"key":"A","text_hi":"$588\\text{ J}$","text_en":"$588\\text{ J}$"},{"key":"B","text_hi":"$60\\text{ J}$","text_en":"$60\\text{ J}$"},{"key":"C","text_hi":"$58.8\\text{ J}$","text_en":"$58.8\\text{ J}$"},{"key":"D","text_hi":"$980\\text{ J}$","text_en":"$980\\text{ J}$"}]$json$::jsonb, 'A',
    'सूत्र $E_p = mgh$ लागू करें।',
    'Apply $E_p = mgh$.',
    '$E_p = 10 \times 9.8 \times 6 = 588\text{ J}$।',
    '$E_p = 10 \times 9.8 \times 6 = 588\text{ J}$.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000030-0010-4000-8000-000000000016', 'bseb-9-sci', 'bseb-9-sci-ch10', 'Free Fall Halfway KE', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Class 9',
    '$40\text{ kg}$ द्रव्यमान की एक वस्तु को धरती से $5\text{ m}$ ऊँचाई पर उठाया गया ($g = 10\text{ m/s}^2$)। मुक्त रूप से गिरते समय ठीक आधे रास्ते पर उसकी गतिज ऊर्जा क्या होगी?',
    'A $40\text{ kg}$ object is raised to $5\text{ m}$ ($g = 10\text{ m/s}^2$). If dropped freely, what is its kinetic energy halfway down?',
    $json$[{"key":"A","text_hi":"$2000\\text{ J}$","text_en":"$2000\\text{ J}$"},{"key":"B","text_hi":"$1000\\text{ J}$","text_en":"$1000\\text{ J}$"},{"key":"C","text_hi":"$500\\text{ J}$","text_en":"$500\\text{ J}$"},{"key":"D","text_hi":"$0\\text{ J}$","text_en":"$0\\text{ J}$"}]$json$::jsonb, 'B',
    'शीर्ष पर कुल ऊर्जा $mgh = 2000\text{ J}$ है; आधे रास्ते पर PE और KE बराबर होती हैं।',
    'Total energy at top is $mgh = 2000\text{ J}$; halfway down PE and KE are equal.',
    'शीर्ष पर $E_p = 40 \times 10 \times 5 = 2000\text{ J}$; आधे रास्ते पर $E_k = 2000 / 2 = 1000\text{ J}$।',
    'At top $E_p = 2000\text{ J}$; halfway down $E_k = 1000\text{ J}$.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000030-0010-4000-8000-000000000017', 'bseb-9-sci', 'bseb-9-sci-ch10', 'Heater Commercial Energy', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Class 9',
    'एक विद्युत हीटर की घोषित शक्ति $1500\text{ W}$ है। $10$ घंटे में यह कितनी ऊर्जा (यूनिट में) उपयोग करेगा?',
    'An electric heater is rated $1500\text{ W}$. How many units (kWh) of energy does it consume in $10\text{ hours}$?',
    $json$[{"key":"A","text_hi":"$150\\text{ kWh}$","text_en":"$150\\text{ kWh}$"},{"key":"B","text_hi":"$1.5\\text{ kWh}$","text_en":"$1.5\\text{ kWh}$"},{"key":"C","text_hi":"$15\\text{ kWh}$","text_en":"$15\\text{ kWh}$"},{"key":"D","text_hi":"$15000\\text{ kWh}$","text_en":"$15000\\text{ kWh}$"}]$json$::jsonb, 'C',
    '$1500\text{ W} = 1.5\text{ kW}$ को $10\text{ h}$ से गुणा करें।',
    'Multiply $1.5\text{ kW}$ by $10\text{ h}$.',
    '$E = P \times t = 1.5\text{ kW} \times 10\text{ h} = 15\text{ kWh}$।',
    '$E = 1.5 \times 10 = 15\text{ kWh}$.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000030-0010-4000-8000-000000000018', 'bseb-9-sci', 'bseb-9-sci-ch10', 'Monthly Bill in Joules', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'किसी घर में एक महीने में $250$ यूनिट ऊर्जा व्यय हुई। यह ऊर्जा जूल में कितनी होगी?',
    'A household consumed $250\text{ units}$ of energy in a month. How much energy is this in Joules?',
    $json$[{"key":"A","text_hi":"$9 \\times 10^6\\text{ J}$","text_en":"$9 \\times 10^6\\text{ J}$"},{"key":"B","text_hi":"$9 \\times 10^7\\text{ J}$","text_en":"$9 \\times 10^7\\text{ J}$"},{"key":"C","text_hi":"$2.5 \\times 10^8\\text{ J}$","text_en":"$2.5 \\times 10^8\\text{ J}$"},{"key":"D","text_hi":"$9 \\times 10^8\\text{ J}$","text_en":"$9 \\times 10^8\\text{ J}$"}]$json$::jsonb, 'D',
    '$250 \times 3.6 \times 10^6$ की गणना करें।',
    'Calculate $250 \times 3.6 \times 10^6$.',
    '$250 \times 3.6 \times 10^6 = 900 \times 10^6 = 9 \times 10^8\text{ J}$।',
    '$250 \times 3.6 \times 10^6 = 9 \times 10^8\text{ J}$.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000030-0010-4000-8000-000000000019', 'bseb-9-sci', 'bseb-9-sci-ch10', 'Work Conditions & 1 Joule 2M', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB Class 9',
    'वैज्ञानिक दृष्टिकोण से कार्य होने की दो अनिवार्य शर्तें लिखें तथा $1$ जूल ($1\text{ J}$) कार्य की परिभाषा दें।',
    'State the two essential conditions for scientific work to be done and define $1\text{ Joule}$ of work.',
    NULL, NULL,
    'बल और विस्थापन दोनों आवश्यक हैं; $1\text{ J} = 1\text{ N} \times 1\text{ m}$।',
    'Both force and displacement are mandatory; $1\text{ J} = 1\text{ N} \times 1\text{ m}$.',
    NULL,
    NULL,
    '1. **कार्य की दो अनिवार्य शर्तें:** (i) वस्तु पर कोई बल कार्य करना चाहिए, तथा (ii) वस्तु बल की दिशा में विस्थापित होनी चाहिए ($W = F \times s$)।
2. **$1$ जूल ($1\text{ J}$) की परिभाषा:** जब $1\text{ N}$ का बल किसी वस्तु को बल की दिशा में $1\text{ m}$ विस्थापित कर देता है, तो किया गया कार्य **$1$ जूल ($1\text{ J}$)** कहलाता है ($1\text{ J} = 1\text{ N}\cdot\text{m}$)।',
    '1. **Two Conditions for Work:** (i) A force must act on the object, and (ii) the object must be displaced in the direction of the force ($W = F \times s$).
2. **Definition of $1\text{ Joule}$:** Work done when a force of $1\text{ N}$ displaces an object by $1\text{ m}$ along its own line of action ($1\text{ J} = 1\text{ N}\cdot\text{m}$).',
    $json$[{"cue_hi":"दो शर्तें: बल (F) + विस्थापन (s)","cue_en":"Two conditions: Force (F) + Displacement (s)"},{"cue_hi":"1 J = 1 N × 1 m","cue_en":"1 J = 1 N × 1 m"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"कार्य की दोनों आवश्यक शर्तें (बल व विस्थापन) लिखना","criterion_en":"States both conditions: force and displacement"},{"step_no":2,"marks":1,"criterion_hi":"1 जूल कार्य की सटीक परिभाषा (1 N × 1 m)","criterion_en":"Defines 1 Joule accurately (1 N × 1 m)"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000030-0010-4000-8000-000000000020', 'bseb-9-sci', 'bseb-9-sci-ch10', 'Conservation of Energy Free Fall 5M', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB Class 9',
    'ऊर्जा संरक्षण का नियम लिखें। मुक्त रूप से गिरती हुई $m$ द्रव्यमान की वस्तु के लिए सिद्ध करें कि पथ के प्रत्येक बिंदु पर कुल यांत्रिक ऊर्जा ($E_p + E_k$) सदैव अचर रहती है।',
    'State the Law of Conservation of Energy. Prove mathematically that for a freely falling body of mass $m$, total mechanical energy ($E_p + E_k$) remains constant at every point.',
    NULL, NULL,
    'शीर्ष बिंदु $A$ (ऊँचाई $h$), मध्य बिंदु $B$ (नीचे $x$ दूरी), और तल बिंदु $C$ (ऊँचाई $0$) पर $E_p + E_k$ निकालें।',
    'Calculate $E_p + E_k$ at top point $A$ (height $h$), intermediate point $B$ (fallen $x$), and bottom point $C$ (height $0$).',
    NULL,
    NULL,
    '1. **ऊर्जा संरक्षण का नियम:** ऊर्जा को न तो उत्पन्न किया जा सकता है और न ही नष्ट किया जा सकता है; इसे केवल एक रूप से दूसरे रूप में बदला जा सकता है। कुल ऊर्जा सदैव अचर रहती है।
2. **मुक्त पतन में सत्यापन:** माना $m$ द्रव्यमान की वस्तु पृथ्वी से ऊँचाई $h$ (बिंदु $A$) से विरामावस्था ($u = 0$) से नीचे गिरती है।
- **बिंदु $A$ (शीर्ष, ऊँचाई $h$):**
$$E_p = mgh,\quad E_k = 0 \implies E_A = mgh + 0 = mgh$$
- **बिंदु $B$ ($x$ दूरी नीचे गिरने पर, पृथ्वी से ऊँचाई $h - x$):**
गति के तृतीय समीकरण से $v^2 = u^2 + 2gx = 0 + 2gx \implies E_k = \frac{1}{2}m(2gx) = mgx$, और $E_p = mg(h - x)$।
$$E_B = mg(h - x) + mgx = mgh$$
- **बिंदु $C$ (पृथ्वी से टकराने से ठीक पहले, ऊँचाई $0$):**
$v^2 = 2gh \implies E_k = \frac{1}{2}m(2gh) = mgh$, और $E_p = 0$।
$$E_C = 0 + mgh = mgh$$
चूँकि $E_A = E_B = E_C = mgh$, अतः मुक्त पतन के प्रत्येक बिंदु पर कुल यांत्रिक ऊर्जा सदैव नियत रहती है (सिद्ध हुआ)।',
    '1. **Law of Conservation of Energy:** Energy can neither be created nor destroyed; it only transforms from one form to another, keeping total energy constant.
2. **Proof for Free Fall:** Let mass $m$ fall from rest ($u = 0$) from height $h$ (Point $A$).
- **At Point $A$ (height $h$):** $E_p = mgh, E_k = 0 \implies E_A = mgh$.
- **At Point $B$ (fallen distance $x$, height $h - x$):** Using $v^2 = 2gx$, $E_k = \frac{1}{2}m(2gx) = mgx$ and $E_p = mg(h - x)$.
$$E_B = mg(h - x) + mgx = mgh$$
- **At Point $C$ (just above ground, height $0$):** $v^2 = 2gh \implies E_k = mgh, E_p = 0 \implies E_C = mgh$.
Since $E_A = E_B = E_C = mgh$, total mechanical energy remains conserved at every point.',
    $json$[{"cue_hi":"A (शीर्ष): PE = mgh, KE = 0 -> कुल mgh","cue_en":"Point A: PE = mgh, KE = 0 -> Total mgh"},{"cue_hi":"B (x नीचे): PE = mg(h-x), KE = mgx -> कुल mgh","cue_en":"Point B: PE = mg(h-x), KE = mgx -> Total mgh"},{"cue_hi":"C (तल): PE = 0, KE = mgh -> कुल mgh","cue_en":"Point C: PE = 0, KE = mgh -> Total mgh"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"ऊर्जा संरक्षण के नियम का सटीक कथन","criterion_en":"States Law of Conservation of Energy accurately"},{"step_no":2,"marks":1,"criterion_hi":"शीर्ष बिंदु A पर PE + KE = mgh निकालना","criterion_en":"Computes total energy = mgh at Point A"},{"step_no":3,"marks":2,"criterion_hi":"मध्य बिंदु B पर v² = 2gx से PE + KE = mgh सिद्ध करना","criterion_en":"Proves PE + KE = mgh at intermediate Point B"},{"step_no":4,"marks":1,"criterion_hi":"तल बिंदु C पर PE + KE = mgh तथा निष्कर्ष लिखना","criterion_en":"Proves PE + KE = mgh at Point C and concludes"}]$json$::jsonb,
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
-- CHAPTER 11: BSEB-9-SCI-CH11 — Sound
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-9-sci-ch11',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: ध्वनि (Sound — कक्षा 9)",
  "title_en": "30-Second Mindmap: Sound (Class 9)",
  "read_time_seconds": 30,
  "central_node": {
    "id": "sci9-11-root",
    "label_hi": "ध्वनि (Sound)",
    "label_en": "Sound",
    "subtitle_hi": "अनुदैर्ध्य यांत्रिक तरंग · v = νλ · पराध्वनि/सोनार · BSEB 6 अंक",
    "subtitle_en": "Longitudinal Mechanical Wave · v = νλ · Ultrasound & SONAR · BSEB 6 Marks"
  },
  "branches": [
    {
      "id": "sci9-11-b1",
      "label_hi": "1. ध्वनि तरंग की प्रकृति",
      "label_en": "1. Nature of Sound Waves",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "sci9-11-b1a",
          "label_hi": "कंपन से उत्पन्न अनुदैर्ध्य यांत्रिक तरंग (संपीडन C + विरलन R)",
          "label_en": "Longitudinal mechanical wave from vibrations (Compression C + Rarefaction R)"
        },
        {
          "id": "sci9-11-b1b",
          "label_hi": "निर्वात (अंतरिक्ष/चंद्रमा) में गमन नहीं; चाल: ठोस > द्रव > गैस",
          "label_en": "Cannot travel in vacuum; Speed: Solids > Liquids > Gases"
        }
      ]
    },
    {
      "id": "sci9-11-b2",
      "label_hi": "2. तरंग गुण व सूत्र (v = νλ)",
      "label_en": "2. Wave Properties & Formula",
      "color": "#059669",
      "formula_latex": "v = \\nu \\lambda,\\quad \\nu = \\frac{1}{T}",
      "children": [
        {
          "id": "sci9-11-b2a",
          "label_hi": "तारत्व (Pitch) -> आवृत्ति (Hz) पर; प्रबलता -> आयाम (Amplitude) पर",
          "label_en": "Pitch depends on Frequency (Hz); Loudness depends on Amplitude"
        },
        {
          "id": "sci9-11-b2b",
          "label_hi": "हवा में 22°C पर ध्वनि की चाल = 344 m/s (0°C पर 331 m/s)",
          "label_en": "Speed in air: 344 m/s at 22°C (331 m/s at 0°C)"
        }
      ]
    },
    {
      "id": "sci9-11-b3",
      "label_hi": "3. प्रतिध्वनि, अनुरणन व सोनार",
      "label_en": "3. Echo, Reverberation & SONAR",
      "color": "#D97706",
      "formula_latex": "2d = v \\times t,\\quad d_{\\min} = 17.2\\text{ m}",
      "children": [
        {
          "id": "sci9-11-b3a",
          "label_hi": "स्पष्ट प्रतिध्वनि: समय >= 0.1 s व न्यूनतम दूरी 17.2 m",
          "label_en": "Clear echo requires time >= 0.1 s and min distance 17.2 m"
        },
        {
          "id": "sci9-11-b3b",
          "label_hi": "सोनार (SONAR): पराध्वनि से समुद्र की गहराई मापन",
          "label_en": "SONAR: Measures ocean depth using ultrasound"
        }
      ]
    },
    {
      "id": "sci9-11-b4",
      "label_hi": "4. श्रव्यता परास व मानव कर्ण",
      "label_en": "4. Audible Range & Human Ear",
      "color": "#7C3AED",
      "children": [
        {
          "id": "sci9-11-b4a",
          "label_hi": "श्रव्य: 20 Hz - 20 kHz | अवश्रव्य < 20 Hz | पराध्वनि > 20 kHz",
          "label_en": "Audible: 20 Hz - 20 kHz | Infrasound < 20 Hz | Ultrasound > 20 kHz"
        },
        {
          "id": "sci9-11-b4b",
          "label_hi": "बाह्य (कर्णपल्लव) -> मध्य (3 हड्डियाँ) -> आंतरिक (कर्णावर्त/Cochlea)",
          "label_en": "Outer (Pinna) -> Middle (3 bones) -> Inner (Cochlea)"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "sci9-11-sec1",
    "order": 1,
    "heading_hi": "1. ध्वनि का उत्पादन, अनुदैर्ध्य तरंग (संपीडन-विरलन) और माध्यम की आवश्यकता",
    "heading_en": "1. Production of Sound, Longitudinal Waves & Need for a Medium",
    "analogy_hi": "सुबह की प्रार्थना में स्कूल की पीतल की घंटी बजने के बाद यदि आप उसे उँगली से हल्के से छुएँ, तो आपको झनझनाहट (**कंपन / Vibration**) महसूस होती है — जैसे ही आप घंटी को कसकर पकड़ लेते हैं, कंपन रुकते ही आवाज़ बंद हो जाती है! यही कंपन हवा के कणों को आगे-पीछे धकेलकर **संपीडन (भीड़)** और **विरलन (खाली जगह)** बनाते हुए हमारे कान तक पहुँचते हैं।",
    "analogy_en": "Touch the school brass bell gently right after it rings — you feel rapid **vibrations**; grip it tightly and the sound stops immediately! Those vibrations push air molecules back and forth into alternating **compressions (crowded zones)** and **rarefactions (spread-out zones)** that carry sound energy to our ears.",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "अनुदैर्ध्य ध्वनि तरंग: संपीडन (C), विरलन (R) और तरंगदैर्ध्य (λ)",
      "title_en": "Longitudinal Sound Wave: Compressions (C), Rarefactions (R) & Wavelength (λ)",
      "caption_hi": "दो क्रमागत संपीडनों (C से C) अथवा दो क्रमागत विरलनों (R से R) के बीच की दूरी को तरंगदैर्ध्य (λ) कहते हैं।",
      "caption_en": "Distance between two consecutive compressions (C to C) or two consecutive rarefactions (R to R) is the wavelength (λ).",
      "viewBox": "0 0 600 250",
      "elements": [
        {
          "kind": "line",
          "x1": 45,
          "y1": 145,
          "x2": 555,
          "y2": 145,
          "stroke": "#94A3B8",
          "strokeWidth": 1.5,
          "dashed": true
        },
        {
          "kind": "path",
          "d": "M 60 145 Q 110 60 160 145 T 260 145 T 360 145 T 460 145 T 560 145",
          "fill": "none",
          "stroke": "#1E3A8A",
          "strokeWidth": 3.5
        },
        {
          "kind": "arrow",
          "x1": 110,
          "y1": 58,
          "x2": 310,
          "y2": 58,
          "stroke": "#059669",
          "strokeWidth": 2.5
        },
        {
          "kind": "arrow",
          "x1": 310,
          "y1": 58,
          "x2": 110,
          "y2": 58,
          "stroke": "#059669",
          "strokeWidth": 2.5
        },
        {
          "kind": "arrow",
          "x1": 110,
          "y1": 145,
          "x2": 110,
          "y2": 103,
          "stroke": "#D97706",
          "strokeWidth": 2.5
        },
        {
          "kind": "circle",
          "cx": 110,
          "cy": 103,
          "r": 5,
          "fill": "#DC2626"
        },
        {
          "kind": "circle",
          "cx": 310,
          "cy": 103,
          "r": 5,
          "fill": "#DC2626"
        },
        {
          "kind": "circle",
          "cx": 210,
          "cy": 187,
          "r": 5,
          "fill": "#7C3AED"
        },
        {
          "kind": "circle",
          "cx": 410,
          "cy": 187,
          "r": 5,
          "fill": "#7C3AED"
        },
        {
          "kind": "label",
          "x": 210,
          "y": 45,
          "text_hi": "तरंगदैर्ध्य (λ)",
          "text_en": "Wavelength (λ)",
          "fill": "#059669",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 110,
          "y": 92,
          "text_hi": "संपीडन (C / श्रृंग)",
          "text_en": "Compression (C)",
          "fill": "#DC2626",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 310,
          "y": 92,
          "text_hi": "संपीडन (C)",
          "text_en": "Compression (C)",
          "fill": "#DC2626",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 210,
          "y": 212,
          "text_hi": "विरलन (R / गर्त)",
          "text_en": "Rarefaction (R)",
          "fill": "#7C3AED",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 410,
          "y": 212,
          "text_hi": "विरलन (R)",
          "text_en": "Rarefaction (R)",
          "fill": "#7C3AED",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 96,
          "y": 128,
          "text_hi": "आयाम A",
          "text_en": "Amp A",
          "fill": "#B45309",
          "fontSize": 12,
          "anchor": "end",
          "bold": true
        }
      ]
    },
    "concept_md_hi": "### ध्वनि एक अनुदैर्ध्य यांत्रिक तरंग है\n- **उत्पादन:** ध्वनि सदैव किसी कंपमान वस्तु (जैसे सितार का तार, तबले की झिल्ली, हमारे कंठ के वाक्-तंतु) से उत्पन्न होती है।\n- **माध्यम अनिवार्य:** ध्वनि एक **यांत्रिक तरंग (Mechanical Wave)** है जिसे चलने के लिए ठोस, द्रव या गैस माध्यम चाहिए। **निर्वात (चंद्रमा या अंतरिक्ष)** में ध्वनि बिल्कुल नहीं चल सकती (घंटी-जार प्रयोग)।\n- **अनुदैर्ध्य तरंग (Longitudinal Wave):** ध्वनि तरंग में माध्यम के कण तरंग संचरण की दिशा के **समांतर** आगे-पीछे दोलन करते हैं, जिससे उच्च दाब के **संपीडन (Compression, C)** और निम्न दाब के **विरलन (Rarefaction, R)** बनते हैं। (ध्यान दें: प्रकाश एक अनुप्रस्थ विद्युत-चुंबकीय तरंग है जो निर्वात में भी चल सकती है।)\n\n### विभिन्न माध्यमों में ध्वनि की चाल\n$$\\text{Speed in Solids } (\\text{Steel } 5960\\text{ m/s}) > \\text{Liquids } (\\text{Water } 1498\\text{ m/s}) > \\text{Gases } (\\text{Air } 344\\text{ m/s at } 22^\\circ\\text{C})$$\n- तापमान बढ़ने पर वायु में ध्वनि की चाल बढ़ती है ($0^\\circ\\text{C}$ पर $331\\text{ m/s}$, $22^\\circ\\text{C}$ पर $344\\text{ m/s}$)।\n- यही कारण है कि बरसात में **बिजली की चमक पहले दिखती है** ($c = 3\\times 10^8\\text{ m/s}$) और **बादल की गरज कुछ सेकंड बाद सुनाई देती है** ($v \\approx 344\\text{ m/s}$)!",
    "concept_md_en": "### Sound is a Longitudinal Mechanical Wave\n- **Production:** Always produced by vibrating objects (plucked strings, stretched drumhead, human vocal cords).\n- **Medium Required:** Being a **mechanical wave**, sound needs solids, liquids, or gases to travel — it **cannot travel through vacuum** (Bell-jar experiment, no sound on the Moon).\n- **Longitudinal Wave:** Medium particles oscillate **parallel** to wave propagation, creating alternating high-pressure **compressions (C)** and low-pressure **rarefactions (R)**.\n\n### Speed of Sound Across Media\n$$\\text{Solids } (\\text{Steel } 5960\\text{ m/s}) > \\text{Liquids } (\\text{Water } 1498\\text{ m/s}) > \\text{Gases } (\\text{Air } 344\\text{ m/s at } 22^\\circ\\text{C})$$\n- Speed increases with temperature ($331\\text{ m/s}$ at $0^\\circ\\text{C}$ to $344\\text{ m/s}$ at $22^\\circ\\text{C}$).\n- Hence during storms, **lightning is seen first** ($3\\times 10^8\\text{ m/s}$) and **thunder is heard seconds later** ($344\\text{ m/s}$)!",
    "exam_tip_hi": "BSEB ऑब्जेक्टिव का सीधा सवाल: \"ध्वनि की चाल सबसे अधिक किसमें होती है?\" उत्तर: **ठोस (जैसे इस्पात/स्टील या एल्युमिनियम)** में; और \"ध्वनि कहाँ नहीं चल सकती?\" उत्तर: **निर्वात (Vacuum)** में!",
    "exam_tip_en": "Direct BSEB MCQs: Speed of sound is maximum in **solids (steel/aluminium)** and **zero in vacuum**!",
    "glossary_terms": [
      {
        "term_hi": "अनुदैर्ध्य तरंग",
        "term_en": "Longitudinal Wave",
        "pronunciation_hi": "लॉन्गीट्यूडिनल वेव",
        "definition_hi": "ऐसी तरंग जिसमें माध्यम के कण तरंग की दिशा के समांतर आगे-पीछे कंपन करते हैं (जैसे ध्वनि)।",
        "definition_en": "Wave in which particles vibrate parallel to the direction of wave propagation (e.g., sound)."
      },
      {
        "term_hi": "संपीडन व विरलन",
        "term_en": "Compression & Rarefaction",
        "pronunciation_hi": "कंप्रेशन एंड रेयरफैक्शन",
        "definition_hi": "ध्वनि तरंग के क्रमशः उच्च दाब/घनत्व तथा निम्न दाब/घनत्व वाले क्षेत्र।",
        "definition_en": "Regions of high pressure/density and low pressure/density along a sound wave."
      }
    ],
    "quick_check": {
      "q_hi": "चंद्रमा की सतह पर दो अंतरिक्ष यात्री बिना रेडियो के एक-दूसरे की आवाज़ क्यों नहीं सुन सकते?",
      "q_en": "Why cannot two astronauts hear each other directly on the Moon without radio sets?",
      "answer_hi": "चंद्रमा पर वायुमंडल (माध्यम) नहीं है बल्कि **निर्वात** है, और ध्वनि तरंगें निर्वात में गमन नहीं कर सकतीं।",
      "answer_en": "The Moon has **vacuum** (no atmosphere/medium), and sound waves cannot propagate through vacuum."
    }
  },
  {
    "id": "sci9-11-sec2",
    "order": 2,
    "heading_hi": "2. तरंगदैर्ध्य (λ), आवृत्ति (ν), आवर्तकाल (T), तारत्व, प्रबलता व v = νλ",
    "heading_en": "2. Wavelength (λ), Frequency (ν), Time Period (T), Pitch, Loudness & v = νλ",
    "analogy_hi": "मच्छर की भिनभिनाहट पतली/तीखी होती है जबकि शेर की दहाड़ मोटी/भारी — यह अंतर **तारत्व (Pitch)** का है, जो **आवृत्ति (Frequency)** पर निर्भर करता है (मच्छर की आवृत्ति अधिक, शेर की कम)। वहीं, ढोल को हल्के से बजाना बनाम ज़ोर से बजाना **प्रबलता (Loudness)** का अंतर है, जो **आयाम (Amplitude)** पर निर्भर करता है!",
    "analogy_en": "A mosquito buzz sounds shrill while a lion roar sounds deep — that is **Pitch**, governed by **Frequency** (mosquito high frequency, lion low). Meanwhile, tapping a drum softly vs beating it hard changes **Loudness**, governed by **Amplitude**!",
    "visual_diagram": {
      "type": "FORMULA_CARD",
      "title_hi": "ध्वनि तरंग के अनिवार्य सूत्र (आवृत्ति, आवर्तकाल और तरंग वेग)",
      "title_en": "Essential Sound Wave Formulas (Frequency, Time Period & Wave Speed)",
      "formulas": [
        {
          "latex": "\\nu = \\frac{1}{T},\\quad T = \\frac{1}{\\nu}",
          "meaning_hi": "आवृत्ति (Hz) और आवर्तकाल (s) परस्पर व्युत्क्रम हैं",
          "meaning_en": "Frequency (Hz) and Time Period (s) are reciprocals",
          "unit": "Hz = s^-1",
          "example_hi": "यदि T = 0.02 s -> आवृत्ति ν = 50 Hz",
          "example_en": "If T = 0.02 s -> Frequency ν = 50 Hz"
        },
        {
          "latex": "v = \\nu \\lambda = \\frac{\\lambda}{T}",
          "meaning_hi": "तरंग वेग = आवृत्ति × तरंगदैर्ध्य",
          "meaning_en": "Wave Speed = Frequency × Wavelength",
          "unit": "m/s",
          "example_hi": "ν = 2000 Hz, λ = 0.35 m -> v = 700 m/s",
          "example_en": "ν = 2000 Hz, λ = 0.35 m -> v = 700 m/s"
        }
      ]
    },
    "concept_md_hi": "### ध्वनि तरंग के पांच प्रमुख अभिलक्षण\n1. **तरंगदैर्ध्य ($\\lambda$):** दो क्रमागत संपीडनों या विरलनों के बीच की दूरी (SI मात्रक: **मीटर, $\\text{m}$**)।\n2. **आवृत्ति ($\\nu$):** प्रति सेकंड होने वाले दोलनों की संख्या (SI मात्रक: **हर्ट्ज़, $\\text{Hz}$**)। **तारत्व (Pitch)** आवृत्ति पर निर्भर करता है — अधिक आवृत्ति $\\Rightarrow$ तीखी आवाज़ (कोयल, सीटी)।\n3. **आवर्तकाल ($T$):** एक पूर्ण दोलन में लगा समय (SI मात्रक: **सेकंड, $\\text{s}$**), जहाँ $T = \\frac{1}{\\nu}$।\n4. **आयाम ($A$):** माध्यम कण का माध्य स्थिति से अधिकतम विस्थापन। ध्वनि की **प्रबलता (Loudness)** आयाम के वर्ग पर निर्भर करती है (मात्रक: डेसीबल $\\text{dB}$)।\n5. **गुणता (Quality/Timbre):** वह गुण जिससे हम समान तारत्व और प्रबलता वाली बाँसुरी व वायलिन की ध्वनियों में अंतर कर लेते हैं।\n\n### हल उदाहरण (NCERT उदाहरण 11.1)\nकिसी ध्वनि तरंग की आवृत्ति $2\\text{ kHz} = 2000\\text{ Hz}$ और तरंगदैर्ध्य $35\\text{ cm} = 0.35\\text{ m}$ है। $1.5\\text{ km} = 1500\\text{ m}$ दूरी चलने में कितना समय लगेगा?\n- तरंग वेग $v = \\nu\\lambda = 2000 \\times 0.35 = 700\\text{ m/s}$।\n- समय $t = \\frac{d}{v} = \\frac{1500}{700} \\approx 2.14\\text{ s}$।",
    "concept_md_en": "### Five Core Characteristics of a Sound Wave\n1. **Wavelength ($\\lambda$):** Distance between two consecutive compressions or rarefactions (SI unit: **metre, $\\text{m}$**).\n2. **Frequency ($\\nu$):** Number of oscillations per second (SI unit: **Hertz, $\\text{Hz}$**). Determines **Pitch** (higher frequency $\\Rightarrow$ shriller sound).\n3. **Time Period ($T$):** Time for one complete oscillation (SI unit: **second, $\\text{s}$**); $T = \\frac{1}{\\nu}$.\n4. **Amplitude ($A$):** Maximum displacement from mean position. Determines **Loudness** (measured in decibels, $\\text{dB}$).\n5. **Quality (Timbre):** Distinguishes two instruments playing the same note at equal loudness.\n\n### Worked Example (NCERT 11.1)\nA sound wave has frequency $2\\text{ kHz} = 2000\\text{ Hz}$ and wavelength $35\\text{ cm} = 0.35\\text{ m}$. Time to travel $1.5\\text{ km} = 1500\\text{ m}$:\n- $v = \\nu\\lambda = 2000 \\times 0.35 = 700\\text{ m/s}$.\n- $t = \\frac{1500}{700} \\approx 2.14\\text{ s}$.",
    "exam_tip_hi": "BSEB का पक्का जोड़ा याद रखें: **तारत्व (Pitch) = आवृत्ति (Frequency)** और **प्रबलता (Loudness) = आयाम (Amplitude)**!",
    "exam_tip_en": "Memorise this guaranteed BSEB pair: **Pitch -> Frequency**, **Loudness -> Amplitude**!",
    "glossary_terms": [
      {
        "term_hi": "आवृत्ति (हर्ट्ज़)",
        "term_en": "Frequency (Hertz)",
        "pronunciation_hi": "फ्रीक्वेंसी / हर्ट्ज़",
        "definition_hi": "प्रति सेकंड दोलनों की संख्या ($\\nu = 1/T$), जिसका SI मात्रक हर्ट्ज़ ($\\text{Hz}$) है।",
        "definition_en": "Number of complete oscillations per second ($\\nu = 1/T$), SI unit Hertz ($\\text{Hz}$)."
      },
      {
        "term_hi": "तारत्व",
        "term_en": "Pitch",
        "pronunciation_hi": "पिच",
        "definition_hi": "मस्तिष्क द्वारा ध्वनि की आवृत्ति का अनुभव, जिससे तीखी और भारी आवाज़ में अंतर होता है।",
        "definition_en": "Perception of sound frequency by the brain, distinguishing shrill from deep voices."
      }
    ],
    "quick_check": {
      "q_hi": "यदि कोई ध्वनि स्रोत $1$ मिनट ($60\\text{ s}$) में $6000$ बार कंपन करता है, तो उसकी आवृत्ति कितनी होगी?",
      "q_en": "If a sound source vibrates $6000$ times in $1\\text{ minute}$, what is its frequency?",
      "answer_hi": "$\\nu = \\frac{6000}{60\\text{ s}} = 100\\text{ Hz}$।",
      "answer_en": "$\\nu = \\frac{6000}{60\\text{ s}} = 100\\text{ Hz}$."
    }
  },
  {
    "id": "sci9-11-sec3",
    "order": 3,
    "heading_hi": "3. ध्वनि का परावर्तन, प्रतिध्वनि (17.2 m), अनुरणन, पराध्वनि व सोनार",
    "heading_en": "3. Reflection of Sound, Echo (17.2 m), Reverberation, Ultrasound & SONAR",
    "analogy_hi": "राजगीर की पहाड़ियों या बड़े खाली मंदिर परिसर में घंटी बजाकर जोर से बोलने पर आपकी आवाज़ लौटकर दोबारा सुनाई देती है — यही **प्रतिध्वनि (Echo)** है! हमारे मस्तिष्क में कोई भी ध्वनि **$0.1\\text{ s}$ (0.1 सेकंड)** तक टिकी रहती है, इसलिए स्पष्ट प्रतिध्वनि सुनने के लिए अवरोधक दीवार कम से कम **$17.2\\text{ m}$ (17.2 मीटर)** दूर होनी चाहिए!",
    "analogy_en": "Shout across the Rajgir hills or inside a large temple courtyard and your voice bounces back clearly — that is an **Echo**! Because sound sensation persists in the human brain for **$0.1\\text{ s}$**, the reflecting surface must be at least **$17.2\\text{ m}$** away to hear a distinct echo!",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "सोनार (SONAR) द्वारा समुद्र की गहराई मापन की कार्यप्रणाली",
      "title_en": "How SONAR Measures Ocean Depth Using Ultrasound",
      "caption_hi": "जहाज से भेजी पराध्वनि समुद्र तल से टकराकर लौटती है; कुल दूरी 2d = v × t होती है।",
      "caption_en": "Ultrasound transmitted from a ship bounces off the seabed; round-trip distance is 2d = v × t.",
      "direction": "LR",
      "steps": [
        {
          "id": "sn1",
          "label_hi": "1. प्रेषित्र (Transmitter)",
          "label_en": "1. Transmitter",
          "detail_hi": "पराध्वनि (>20 kHz) नीचे भेजता है",
          "detail_en": "Emits ultrasound (>20 kHz) downward",
          "accent": "indigo"
        },
        {
          "id": "sn2",
          "label_hi": "2. समुद्र तल से परावर्तन",
          "label_en": "2. Seabed Reflection",
          "detail_hi": "तरंग गहराई d तय कर लौटती है",
          "detail_en": "Pulse reflects back from depth d",
          "accent": "amber"
        },
        {
          "id": "sn3",
          "label_hi": "3. संसूचक (Detector)",
          "label_en": "3. Detector",
          "detail_hi": "कुल समय t रिकॉर्ड करता है",
          "detail_en": "Records total round-trip time t",
          "accent": "slate"
        },
        {
          "id": "sn4",
          "label_hi": "4. गहराई गणना",
          "label_en": "4. Depth Calculation",
          "detail_hi": "2d = v × t -> d = (v × t) / 2",
          "detail_en": "2d = v × t -> d = (v × t) / 2",
          "accent": "emerald"
        }
      ],
      "edges": [
        {
          "from": "sn1",
          "to": "sn2",
          "label_hi": "नीचे (d)",
          "label_en": "Down (d)"
        },
        {
          "from": "sn2",
          "to": "sn3",
          "label_hi": "ऊपर (d)",
          "label_en": "Up (d)"
        },
        {
          "from": "sn3",
          "to": "sn4",
          "label_hi": "सूत्र",
          "label_en": "Formula"
        }
      ]
    },
    "concept_md_hi": "### प्रतिध्वनि (Echo) और $17.2\\text{ m}$ की शर्त\n- हमारे कान में ध्वनि की संवेदना **$0.1\\text{ s}$** तक बनी रहती है। $22^\\circ\\text{C}$ पर हवा में ध्वनि की चाल $v = 344\\text{ m/s}$ होती है।\n- कुल चली दूरी $= 2d = v \\times t = 344 \\times 0.1 = 34.4\\text{ m} \\implies d = \\frac{34.4}{2} = 17.2\\text{ m}$।\n- **अनुरणन (Reverberation):** किसी बड़े हॉल में बारंबार परावर्तन के कारण ध्वनि का अधिक देर तक गूँजते रहना। इसे कम करने के लिए सिनेमाघरों की दीवारों व छत पर **ध्वनि-अवशोषक पदार्थ** (संपीडित फाइबर बोर्ड, खुरदरा प्लास्टर, भारी पर्दे) लगाए जाते हैं।\n- **बहुल परावर्तन के उपयोग:** मेगाफोन, शहनाई, डॉक्टर का **स्टेथोस्कोप**, और सभागार की वक्राकार छतें।\n\n### श्रव्यता का परास (Range of Hearing)\n- **अवश्रव्य (Infrasound):** $< 20\\text{ Hz}$ (हाथी, गैंडा, व्हेल, भूकंप से पहले की तरंगें)।\n- **श्रव्य (Audible):** $20\\text{ Hz}$ से $20000\\text{ Hz}$ ($20\\text{ kHz}$) — मानव कान की सीमा।\n- **पराध्वनि (Ultrasound):** $> 20\\text{ kHz}$ (चमगादड़, डॉल्फिन)।\n\n### पराध्वनि के प्रमुख उपयोग व सोनार (SONAR)\n1. **सोनार (Sound Navigation and Ranging):** समुद्र की गहराई, डूबी पनडुब्बी व हिमशैल का पता लगाना ($d = \\frac{v \\times t}{2}$)।\n2. **चिकित्सा:** **अल्ट्रासोनोग्राफी** (गर्भस्थ शिशु व अंगों की जाँच), **इकोकार्डियोग्राफी (ECG/हृदय प्रतिबिंब)**, और **गुर्दे की पथरी (Kidney Stones)** को बारीक कणों में तोड़ना।\n3. **उद्योग:** धातु के बड़े ब्लॉकों की भीतरी दरारों का पता लगाना तथा सर्पिलाकार नलियों की सफ़ाई।",
    "concept_md_en": "### Echo & the $17.2\\text{ m}$ Condition\n- Persistence of hearing in the human brain is **$0.1\\text{ s}$**. At $22^\\circ\\text{C}$, $v = 344\\text{ m/s}$.\n- Total path $2d = 344 \\times 0.1 = 34.4\\text{ m} \\implies d_{\\min} = 17.2\\text{ m}$.\n- **Reverberation:** Persistence of sound in large halls due to repeated reflections. Reduced using **sound-absorbing materials** (compressed fibreboard, rough plaster, heavy curtains).\n- **Multiple Reflection Uses:** Megaphones, horns, **stethoscope**, and curved auditorium ceilings.\n\n### Range of Hearing\n- **Infrasound:** $< 20\\text{ Hz}$ (elephants, rhinoceroses, whales, pre-earthquake waves).\n- **Audible:** $20\\text{ Hz}$ to $20000\\text{ Hz}$ ($20\\text{ kHz}$).\n- **Ultrasound:** $> 20\\text{ kHz}$ (bats, dolphins).\n\n### Applications of Ultrasound & SONAR\n1. **SONAR (Sound Navigation and Ranging):** Measures seabed depth via $d = \\frac{v \\times t}{2}$.\n2. **Medical:** **Ultrasonography**, **Echocardiography**, and breaking **kidney stones** into fine grains.\n3. **Industrial:** Detecting hidden cracks in metal blocks and cleaning hard-to-reach parts.",
    "exam_tip_hi": "प्रतिध्वनि व सोनार के सभी संख्यात्मक प्रश्नों में हमेशा **$2d = v \\times t$** (जाने की दूरी $d$ + लौटने की दूरी $d$) उपयोग करें! यदि $2$ से भाग देना भूल गए तो उत्तर दोगुना गलत हो जाएगा!",
    "exam_tip_en": "In EVERY echo and SONAR numerical, use **$2d = v \\times t$** (down + back)! Forgetting to divide by $2$ doubles the answer erroneously!",
    "glossary_terms": [
      {
        "term_hi": "प्रतिध्वनि",
        "term_en": "Echo",
        "pronunciation_hi": "इको",
        "definition_hi": "किसी दूर अवरोधक से ध्वनि के परावर्तन के बाद मूल ध्वनि के कम से कम $0.1\\text{ s}$ पश्चात स्पष्ट सुनाई देने वाली ध्वनि।",
        "definition_en": "Distinct reflected sound heard at least $0.1\\text{ s}$ after the original sound."
      },
      {
        "term_hi": "अनुरणन",
        "term_en": "Reverberation",
        "pronunciation_hi": "रिवर्बरेशन",
        "definition_hi": "बड़े हॉल की दीवारों से बारंबार परावर्तन के कारण ध्वनि का अवांछित रूप से देर तक गूँजते रहना।",
        "definition_en": "Undesirable persistence of sound in a big hall due to repeated reflections."
      }
    ],
    "quick_check": {
      "q_hi": "सोनार (SONAR) का पूरा नाम क्या है और इसमें किस प्रकार की ध्वनि तरंगें उपयोग होती हैं?",
      "q_en": "What is the full form of SONAR and what type of sound waves does it use?",
      "answer_hi": "**Sound Navigation and Ranging** — इसमें **पराध्वनि (Ultrasound, $> 20\\text{ kHz}$)** तरंगें उपयोग होती हैं।",
      "answer_en": "**Sound Navigation and Ranging** — it uses **Ultrasound ($> 20\\text{ kHz}$)** waves."
    }
  },
  {
    "id": "sci9-11-sec4",
    "order": 4,
    "heading_hi": "4. मानव कर्ण (Human Ear) की संरचना एवं सुनने की क्रियाविधि",
    "heading_en": "4. Structure & Working of the Human Ear",
    "analogy_hi": "मानव कान एक अद्भुत प्राकृतिक माइक्रोफोन है! बाहर का **कर्णपल्लव (Pinna)** आवाज़ को फ़नल (कीप) की तरह बटोरता है, **कर्णपटह (Eardrum)** ढोल की झिल्ली की तरह काँपता है, मध्य कान की **तीन नन्ही हड्डियाँ** उस कंपन को कई गुना बढ़ाती हैं, और भीतर का शंख जैसा **कर्णावर्त (Cochlea)** उसे बिजली के संकेतों में बदलकर दिमाग तक भेज देता है!",
    "analogy_en": "The human ear works like a natural precision microphone! The outer **Pinna** funnels sound in, the **Eardrum** vibrates like a tiny drumhead, **three tiny bones** in the middle ear amplify the vibrations, and the snail-shaped **Cochlea** converts them into electrical nerve signals for the brain!",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "मानव कान में ध्वनि से मस्तिष्क तक संकेत प्रवाह",
      "title_en": "Sound-to-Brain Signal Pathway in the Human Ear",
      "caption_hi": "बाह्य कर्ण -> मध्य कर्ण (3 अस्थियाँ) -> आंतरिक कर्ण (कर्णावर्त) -> श्रवण तंत्रिका -> मस्तिष्क।",
      "caption_en": "Outer Ear -> Middle Ear (3 bones) -> Inner Ear (Cochlea) -> Auditory Nerve -> Brain.",
      "direction": "LR",
      "steps": [
        {
          "id": "ear1",
          "label_hi": "1. बाह्य कर्ण",
          "label_en": "1. Outer Ear",
          "detail_hi": "कर्णपल्लव (Pinna) व श्रवण नलिका -> कर्णपटह (Eardrum)",
          "detail_en": "Pinna & auditory canal -> Eardrum",
          "accent": "indigo"
        },
        {
          "id": "ear2",
          "label_hi": "2. मध्य कर्ण",
          "label_en": "2. Middle Ear",
          "detail_hi": "3 हड्डियाँ (मुग्दरक, निहाई, वलयक) कंपन बढ़ाती हैं",
          "detail_en": "Hammer, Anvil & Stirrup amplify vibrations",
          "accent": "amber"
        },
        {
          "id": "ear3",
          "label_hi": "3. आंतरिक कर्ण",
          "label_en": "3. Inner Ear",
          "detail_hi": "कर्णावर्त (Cochlea) दाब को विद्युत संकेत बनाता है",
          "detail_en": "Cochlea converts pressure into electrical signals",
          "accent": "emerald"
        },
        {
          "id": "ear4",
          "label_hi": "4. श्रवण तंत्रिका",
          "label_en": "4. Auditory Nerve",
          "detail_hi": "संकेत मस्तिष्क को भेजकर ध्वनि की पहचान",
          "detail_en": "Carries electrical impulses to brain",
          "accent": "slate"
        }
      ],
      "edges": [
        {
          "from": "ear1",
          "to": "ear2",
          "label_hi": "कंपन",
          "label_en": "Vibrations"
        },
        {
          "from": "ear2",
          "to": "ear3",
          "label_hi": "प्रवर्धन",
          "label_en": "Amplified"
        },
        {
          "from": "ear3",
          "to": "ear4",
          "label_hi": "विद्युत संकेत",
          "label_en": "Nerve Signal"
        }
      ]
    },
    "concept_md_hi": "### मानव कर्ण के तीन प्रमुख भाग\n1. **बाह्य कर्ण (Outer Ear):** इसका बाहरी भाग **कर्णपल्लव (Pinna)** कहलाता है जो परिवेश से ध्वनि एकत्र कर **श्रवण नलिका (Auditory Canal)** द्वारा पतली झिल्ली **कर्णपटह (Eardrum / Tympanic Membrane)** तक पहुँचाता है। संपीडन आने पर झिल्ली अंदर और विरलन आने पर बाहर दबती है — इस प्रकार वह कंपन करती है।\n2. **मध्य कर्ण (Middle Ear):** इसमें तीन परस्पर जुड़ी छोटी अस्थियाँ — **मुग्दरक (Hammer/Malleus), निहाई (Anvil/Incus), और वलयक (Stirrup/Stapes)** — होती हैं जो कर्णपटह के कंपनों को कई गुना **प्रवर्धित (Amplify)** करके आंतरिक कर्ण तक पहुँचाती हैं। (ध्यान दें: स्टेपीज़ मानव शरीर की सबसे छोटी हड्डी है!)\n3. **आंतरिक कर्ण (Inner Ear):** इसमें शंख के आकार का **कर्णावर्त (Cochlea)** होता है जो दाब परिवर्तनों को **विद्युत संकेतों** में रूपांतरित करता है। ये संकेत **श्रवण तंत्रिका (Auditory Nerve)** द्वारा मस्तिष्क को भेजे जाते हैं, जहाँ मस्तिष्क उन्हें ध्वनि के रूप में समझता है।",
    "concept_md_en": "### Three Main Parts of the Human Ear\n1. **Outer Ear:** The visible **Pinna** collects ambient sound and guides it through the **auditory canal** to the thin **eardrum (tympanic membrane)**. Alternating compressions and rarefactions set the eardrum vibrating.\n2. **Middle Ear:** Three interlocked tiny bones — **Hammer (Malleus), Anvil (Incus), and Stirrup (Stapes)** — **amplify** the eardrum vibrations several times and pass them to the inner ear. (Stapes is the smallest bone in the human body!)\n3. **Inner Ear:** The coiled **Cochlea** transforms pressure variations into **electrical signals**, which travel along the **auditory nerve** to the brain for interpretation as sound.",
    "exam_tip_hi": "BSEB ऑब्जेक्टिव का पसंदीदा प्रश्न: \"मानव कान का कौन-सा भाग दाब परिवर्तन को विद्युत संकेत में बदलता है?\" उत्तर: **कर्णावर्त (Cochlea)**!",
    "exam_tip_en": "Top BSEB MCQ: \"Which part of the human ear converts pressure variations into electrical signals?\" Answer: **Cochlea**!",
    "glossary_terms": [
      {
        "term_hi": "कर्णावर्त",
        "term_en": "Cochlea",
        "pronunciation_hi": "कॉक्लिया",
        "definition_hi": "आंतरिक कर्ण की शंख-सदृश संरचना जो यांत्रिक दाब कंपनों को विद्युत तंत्रिका संकेतों में बदलती है।",
        "definition_en": "Snail-shaped inner ear structure converting pressure vibrations into electrical nerve signals."
      },
      {
        "term_hi": "कर्णपटह",
        "term_en": "Eardrum (Tympanic Membrane)",
        "pronunciation_hi": "ईयरड्रम",
        "definition_hi": "श्रवण नलिका के सिरे पर स्थित पतली तनी झिल्ली जो ध्वनि दाब से कंपन करती है।",
        "definition_en": "Thin stretched membrane at the end of the auditory canal that vibrates with sound waves."
      }
    ],
    "quick_check": {
      "q_hi": "मध्य कर्ण की तीन अस्थियों के नाम लिखें जो ध्वनि के कंपन को बढ़ाती हैं।",
      "q_en": "Name the three bones in the middle ear that amplify sound vibrations.",
      "answer_hi": "**मुग्दरक (Hammer), निहाई (Anvil), और वलयक (Stirrup/Stapes)**।",
      "answer_en": "**Hammer (Malleus), Anvil (Incus), and Stirrup (Stapes)**."
    }
  },
  {
    "id": "sci9-11-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (NCERT/SCERT बिहार) के संपूर्ण अभ्यास प्रश्नोत्तर एवं संख्यात्मक हल",
    "heading_en": "5. Complete NCERT / SCERT Bihar Textbook Exercise Solutions & Numericals",
    "analogy_hi": "अध्याय 11 के पाठ्यपुस्तक अभ्यास में आवृत्ति-दोलन (Q9), श्रव्य तरंगदैर्ध्य सीमा (Q11), मीनार से गिरे पत्थर की छपाक ध्वनि (Q13), $220\\text{ Hz}$ तरंग (Q14), और सोनार गहराई (Q18) के सभी महत्वपूर्ण प्रश्न नीचे चरणबद्ध हल किए गए हैं।",
    "analogy_en": "All key Chapter 11 NCERT/SCERT textbook exercises — vibrations per minute (Q9), audible wavelength bounds (Q11), tower splash delay (Q13), $220\\text{ Hz}$ wave (Q14), and SONAR depth (Q18) — are solved below.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "अध्याय 11 पाठ्यपुस्तक अभ्यास संख्यात्मक प्रश्नों का सार",
      "title_en": "Chapter 11 Textbook Exercise Numericals Summary",
      "caption_hi": "सभी महत्वपूर्ण संख्यात्मक प्रश्नों के सूत्र और सटीक SI उत्तर।",
      "caption_en": "Formulas and exact SI results for all key textbook problems.",
      "headers_hi": [
        "अभ्यास प्रश्न",
        "दिया है (Given)",
        "प्रयुक्त सूत्र",
        "अंतिम उत्तर"
      ],
      "headers_en": [
        "Exercise Q",
        "Given Data",
        "Formula Used",
        "Final Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "Q9: 100 Hz का स्रोत 1 मिनट में कितनी बार कंपन करेगा?",
            "nu = 100 Hz, t = 60 s",
            "कंपन संख्या = nu × t",
            "6000 बार कंपन"
          ],
          "cells_en": [
            "Q9: Vibrations in 1 minute by a 100 Hz source",
            "nu = 100 Hz, t = 60 s",
            "Total count = nu × t",
            "6000 vibrations"
          ]
        },
        {
          "cells_hi": [
            "Q11: श्रव्य परास (20 Hz - 20 kHz) के लिए तरंगदैर्ध्य (v = 344 m/s)",
            "v = 344 m/s, nu1 = 20, nu2 = 20000",
            "lambda = v / nu",
            "17.2 m से 0.0172 m (1.72 cm)"
          ],
          "cells_en": [
            "Q11: Wavelength limits for 20 Hz - 20 kHz (v = 344 m/s)",
            "v = 344 m/s, nu1 = 20, nu2 = 20000",
            "lambda = v / nu",
            "17.2 m to 0.0172 m (1.72 cm)"
          ]
        },
        {
          "cells_hi": [
            "Q13: 500 m मीनार से गिरे पत्थर की छपाक कब सुनाई देगी?",
            "h = 500 m, g = 10, v_sound = 340 m/s",
            "t1 = sqrt(2h/g); t2 = h/v",
            "t1 = 10 s + t2 = 1.47 s = 11.47 s"
          ],
          "cells_en": [
            "Q13: Splash heard from 500 m tower (g = 10, v = 340 m/s)",
            "h = 500 m, g = 10, v_sound = 340 m/s",
            "t1 = sqrt(2h/g); t2 = h/v",
            "t1 = 10 s + t2 = 1.47 s = 11.47 s"
          ]
        },
        {
          "cells_hi": [
            "Q14: चाल 339 m/s, तरंगदैर्ध्य 1.5 cm -> आवृत्ति?",
            "v = 339 m/s, lambda = 0.015 m",
            "nu = v / lambda",
            "22600 Hz (पराध्वनि — अश्रव्य!)"
          ],
          "cells_en": [
            "Q14: Speed 339 m/s, wavelength 1.5 cm -> Frequency?",
            "v = 339 m/s, lambda = 0.015 m",
            "nu = v / lambda",
            "22600 Hz (Ultrasound — inaudible!)"
          ]
        },
        {
          "cells_hi": [
            "Q18: सोनार स्पंद 3.42 s में लौटा (v = 1531 m/s)",
            "t = 3.42 s, v = 1531 m/s",
            "d = (v × t) / 2",
            "गहराई d = 2618 m (2.62 km)"
          ],
          "cells_en": [
            "Q18: SONAR pulse returns in 3.42 s (v = 1531 m/s)",
            "t = 3.42 s, v = 1531 m/s",
            "d = (v × t) / 2",
            "Depth d = 2618 m (2.62 km)"
          ]
        }
      ]
    },
    "concept_md_hi": "### पाठ्यपुस्तक के प्रमुख प्रश्नों के चरणबद्ध हल\n\n**प्रश्न 13 ($500\\text{ m}$ मीनार से तालाब में गिराया पत्थर):**\n- पत्थर के पानी तक गिरने का समय $t_1$: $h = \\frac{1}{2}gt_1^2 \\implies 500 = \\frac{1}{2}(10)t_1^2 \\implies t_1^2 = 100 \\implies t_1 = 10\\text{ s}$।\n- छपाक की ध्वनि के ऊपर मीनार तक पहुँचने का समय $t_2 = \\frac{500}{340} \\approx 1.47\\text{ s}$।\n- कुल समय $= t_1 + t_2 = 10 + 1.47 = 11.47\\text{ s}$।\n\n**प्रश्न 14 (श्रव्यता जाँच):** $v = 339\\text{ m/s}$, $\\lambda = 1.5\\text{ cm} = 0.015\\text{ m}$।\n$$\\nu = \\frac{v}{\\lambda} = \\frac{339}{0.015} = 22600\\text{ Hz}$$\nचूँकि यह मान $20000\\text{ Hz}$ से अधिक है, इसलिए यह **पराध्वनि** है और मानव कान को **सुनाई नहीं देगी**!\n\n**प्रश्न 18 (सोनार गहराई):** $v = 1531\\text{ m/s}$, $t = 3.42\\text{ s}$।\n$$d = \\frac{v \\times t}{2} = \\frac{1531 \\times 3.42}{2} = 2618.01\\text{ m} \\approx 2.62\\text{ km}$$\n\n**प्रश्न 20 (चमगादड़ शिकार कैसे पकड़ता है):** चमगादड़ उच्च आवृत्ति की **पराध्वनि (Ultrasound)** तरंगें उत्सर्जित करता है जो कीट या अवरोधक से टकराकर परावर्तित हो जाती हैं; लौटती तरंग से चमगादड़ शिकार की दूरी व स्थिति का सटीक पता लगा लेता है।",
    "concept_md_en": "### Detailed Solutions of Key Exercises\n\n**Q13 ($500\\text{ m}$ Tower Splash Delay):**\n- Stone falling time: $500 = \\frac{1}{2}(10)t_1^2 \\implies t_1 = 10\\text{ s}$.\n- Sound climbing back up: $t_2 = \\frac{500}{340} \\approx 1.47\\text{ s}$.\n- Total time $= 10 + 1.47 = 11.47\\text{ s}$.\n\n**Q14 (Audibility Check):** $v = 339\\text{ m/s}$, $\\lambda = 0.015\\text{ m}$.\n$$\\nu = \\frac{339}{0.015} = 22600\\text{ Hz}$$\nSince $22600\\text{ Hz} > 20000\\text{ Hz}$, it is **ultrasound** and **inaudible** to humans!\n\n**Q18 (SONAR Depth):** $d = \\frac{1531 \\times 3.42}{2} = 2618\\text{ m} \\approx 2.62\\text{ km}$.\n\n**Q20 (How Bats Hunt):** Bats emit high-frequency **ultrasound** pulses that reflect off insects/obstacles back to their ears, revealing exact target distance and location.",
    "exam_tip_hi": "प्रश्न 14 में $\\lambda = 1.5\\text{ cm}$ को पहले $0.015\\text{ m}$ में बदलना न भूलें! $22600\\text{ Hz}$ आने पर अंत में \"नहीं, यह श्रव्य नहीं है\" लिखने से पूरे अंक मिलते हैं।",
    "exam_tip_en": "Always convert $\\lambda = 1.5\\text{ cm} = 0.015\\text{ m}$ in Q14, and conclude explicitly that $22600\\text{ Hz}$ is inaudible!",
    "glossary_terms": [
      {
        "term_hi": "पराध्वनि",
        "term_en": "Ultrasound",
        "pronunciation_hi": "अल्ट्रासाउंड",
        "definition_hi": "$20000\\text{ Hz}$ ($20\\text{ kHz}$) से अधिक आवृत्ति की ध्वनि तरंगें।",
        "definition_en": "Sound waves with frequency above $20000\\text{ Hz}$ ($20\\text{ kHz}$)."
      },
      {
        "term_hi": "अवश्रव्य ध्वनि",
        "term_en": "Infrasound",
        "pronunciation_hi": "इन्फ्रासाउंड",
        "definition_hi": "$20\\text{ Hz}$ से कम आवृत्ति की ध्वनि तरंगें जिन्हें मानव कान नहीं सुन सकते।",
        "definition_en": "Sound waves with frequency below $20\\text{ Hz}$, inaudible to human ears."
      }
    ],
    "quick_check": {
      "q_hi": "यदि किसी पहाड़ी के सामने ताली बजाने के $2\\text{ s}$ बाद प्रतिध्वनि सुनाई दे ($v = 346\\text{ m/s}$), तो पहाड़ी की दूरी क्या है?",
      "q_en": "If an echo from a cliff is heard $2\\text{ s}$ after clapping ($v = 346\\text{ m/s}$), how far is the cliff?",
      "answer_hi": "$d = \\frac{v \\times t}{2} = \\frac{346 \\times 2}{2} = 346\\text{ m}$।",
      "answer_en": "$d = \\frac{v \\times t}{2} = \\frac{346 \\times 2}{2} = 346\\text{ m}$."
    }
  },
  {
    "id": "sci9-11-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड कक्षा 9 वार्षिक परीक्षा प्रश्न बैंक एवं मॉडल प्रश्नोत्तर",
    "heading_en": "6. BSEB Class 9 Annual Exam Question Bank & Model Solutions",
    "analogy_hi": "बिहार बोर्ड कक्षा 9 की परीक्षा में अध्याय 11 से श्रव्यता परास ($20\\text{ Hz}$-$20\\text{ kHz}$), प्रतिध्वनि की न्यूनतम दूरी ($17.2\\text{ m}$), पराध्वनि के अनुप्रयोग और मानव कर्ण की क्रियाविधि बार-बार पूछे जाते हैं।",
    "analogy_en": "BSEB Class 9 exams consistently test audible range ($20\\text{ Hz}$-$20\\text{ kHz}$), min echo distance ($17.2\\text{ m}$), ultrasound applications, and working of the human ear.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "ध्वनि के तीनों आवृत्ति परास की तुलना तालिका (BSEB रिवीजन)",
      "title_en": "Comparison of the Three Sound Frequency Ranges (BSEB Revision)",
      "caption_hi": "आवृत्ति सीमा, प्राकृतिक स्रोत और व्यावहारिक उपयोग एक साथ याद करें।",
      "caption_en": "Review frequency limits, natural emitters, and applications together.",
      "headers_hi": [
        "ध्वनि श्रेणी",
        "आवृत्ति परास",
        "उत्पादक / श्रोता जीव",
        "प्रमुख उपयोग / घटना"
      ],
      "headers_en": [
        "Category",
        "Frequency Range",
        "Living Organisms",
        "Key Use / Phenomenon"
      ],
      "rows": [
        {
          "cells_hi": [
            "अवश्रव्य (Infrasound)",
            "< 20 Hz",
            "गैंडा (5 Hz), हाथी, व्हेल",
            "भूकंप से पहले की पूर्व-चेतावनी तरंगें"
          ],
          "cells_en": [
            "Infrasound",
            "< 20 Hz",
            "Rhinoceros (5 Hz), elephants, whales",
            "Pre-earthquake warning tremors"
          ]
        },
        {
          "cells_hi": [
            "श्रव्य (Audible)",
            "20 Hz से 20,000 Hz",
            "मानव (5 वर्ष से कम बच्चे 25 kHz तक)",
            "सामान्य बातचीत, संगीत, कक्षा शिक्षण"
          ],
          "cells_en": [
            "Audible Sound",
            "20 Hz to 20,000 Hz",
            "Humans (children under 5 up to 25 kHz)",
            "Speech, music, classroom communication"
          ]
        },
        {
          "cells_hi": [
            "पराध्वनि (Ultrasound)",
            "> 20,000 Hz (20 kHz)",
            "चमगादड़, डॉल्फिन, पोरपॉइज़",
            "सोनार, अल्ट्रासोनोग्राफी, गुर्दे की पथरी तोड़ना, दरार जाँच"
          ],
          "cells_en": [
            "Ultrasound",
            "> 20,000 Hz (20 kHz)",
            "Bats, dolphins, porpoises",
            "SONAR, ultrasonography, kidney stone breakup, flaw detection"
          ]
        }
      ]
    },
    "concept_md_hi": "### मॉडल प्रश्नोत्तर (BSEB वार्षिक परीक्षा पैटर्न)\n\n**1. (2 अंक) अनुरणन (Reverberation) क्या है? इसे कम करने के दो उपाय लिखें।**\nउत्तर: किसी बड़े सभागार में ध्वनि के बारंबार परावर्तन के कारण उसका अवांछित रूप से देर तक बने रहना **अनुरणन** कहलाता है। उपाय: (i) छत व दीवारों पर संपीडित फाइबर बोर्ड या खुरदरा प्लास्टर लगाना, (ii) भारी पर्दे व गद्देदार कुर्सियाँ उपयोग करना।\n\n**2. (2 अंक) पराध्वनि के चार उपयोग लिखें।**\nउत्तर: (i) सोनार द्वारा समुद्र की गहराई मापन, (ii) अल्ट्रासोनोग्राफी द्वारा गर्भस्थ शिशु व आंतरिक अंगों की जाँच, (iii) गुर्दे की छोटी पथरी को बारीक कणों में तोड़ना, (iv) धातु के ब्लॉकों की भीतरी दरारों का पता लगाना।\n\n**3. (5 अंक) मानव कर्ण के तीन प्रमुख भागों और सुनने की क्रियाविधि का वर्णन करें।**\nउत्तर: बाह्य कर्ण (कर्णपल्लव व कर्णपटह) ध्वनि को ग्रहण कर कंपन उत्पन्न करता है; मध्य कर्ण की तीन हड्डियाँ (मुग्दरक, निहाई, वलयक) कंपन को कई गुना बढ़ाती हैं; आंतरिक कर्ण का कर्णावर्त (Cochlea) दाब को विद्युत संकेतों में बदलकर श्रवण तंत्रिका द्वारा मस्तिष्क को भेजता है।",
    "concept_md_en": "### Model Q&A (BSEB Annual Exam Pattern)\n\n**1. (2 Marks) What is reverberation? State two ways to reduce it.**\nAnswer: Undesirable persistence of sound in a large hall due to repeated reflections is **reverberation**. Remedies: (i) Covering walls/ceilings with sound-absorbing fibreboard or rough plaster, (ii) Using heavy curtains and cushioned seats.\n\n**2. (2 Marks) Write four applications of ultrasound.**\nAnswer: (i) SONAR depth measurement, (ii) Medical ultrasonography, (iii) Breaking kidney stones into fine grains, (iv) Detecting internal cracks in metal blocks.\n\n**3. (5 Marks) Describe the three parts of the human ear and how it hears sound.**\nAnswer: Outer ear (pinna & eardrum) collects sound and vibrates; middle ear (hammer, anvil, stirrup) amplifies vibrations; inner ear (cochlea) converts pressure into electrical signals sent via auditory nerve to the brain.",
    "exam_tip_hi": "यदि 2-अंकीय सवाल पूछे कि \"गर्म दिनों में प्रतिध्वनि सुनने की न्यूनतम दूरी $17.2\\text{ m}$ से अधिक क्यों हो जाती है?\" उत्तर: गर्म दिन में तापमान बढ़ने से हवा में ध्वनि की चाल $v$ बढ़ जाती है, अतः $d = \\frac{v \\times 0.1}{2}$ भी बढ़ जाता है!",
    "exam_tip_en": "Why does minimum echo distance exceed $17.2\\text{ m}$ on a hot day? Higher temperature increases speed of sound $v$ in air, increasing $d = \\frac{v \\times 0.1}{2}$!",
    "glossary_terms": [
      {
        "term_hi": "स्टेथोस्कोप",
        "term_en": "Stethoscope",
        "pronunciation_hi": "स्टेथोस्कोप",
        "definition_hi": "चिकित्सीय यंत्र जो ध्वनि के बहुल परावर्तन द्वारा रोगी के हृदय व फेफड़ों की धड़कन डॉक्टर के कान तक पहुँचाता है।",
        "definition_en": "Medical device using multiple reflections of sound to convey heartbeat/lung sounds to a doctor ears."
      },
      {
        "term_hi": "अल्ट्रासोनोग्राफी",
        "term_en": "Ultrasonography",
        "pronunciation_hi": "अल्ट्रासोनोग्राफी",
        "definition_hi": "पराध्वनि तरंगों द्वारा मानव शरीर के आंतरिक अंगों (यकृत, गुर्दा, गर्भाशय) का प्रतिबिंब बनाने की तकनीक।",
        "definition_en": "Diagnostic technique using ultrasound waves to image internal body organs."
      }
    ],
    "quick_check": {
      "q_hi": "सभागारों (Auditoriums) की छतें वक्राकार (Curved) क्यों बनाई जाती हैं?",
      "q_en": "Why are ceilings of concert halls and auditoriums curved?",
      "answer_hi": "ताकि ध्वनि परावर्तन के पश्चात हॉल के **सभी कोनों में समान रूप से** पहुँच सके।",
      "answer_en": "So that sound after reflection reaches **all corners of the hall evenly**."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [
    {
      "latex": "v = \\nu \\lambda",
      "label_hi": "तरंग वेग, आवृत्ति व तरंगदैर्ध्य संबंध",
      "label_en": "Wave Speed, Frequency & Wavelength Relation",
      "when_to_use_hi": "जब v, ν, λ में से कोई दो मान दिए हों।",
      "when_to_use_en": "Whenever any two of v, ν, λ are given."
    },
    {
      "latex": "\\nu = \\frac{1}{T}",
      "label_hi": "आवृत्ति और आवर्तकाल संबंध",
      "label_en": "Frequency & Time Period Relation",
      "when_to_use_hi": "आवर्तकाल T से आवृत्ति ν (Hz) या विपरीत निकालने में।",
      "when_to_use_en": "To convert between time period T and frequency ν."
    },
    {
      "latex": "2d = v \\times t \\implies d = \\frac{v \\times t}{2}",
      "label_hi": "प्रतिध्वनि व सोनार दूरी सूत्र",
      "label_en": "Echo & SONAR Distance Formula",
      "when_to_use_hi": "प्रतिध्वनि दूरी या सोनार से समुद्र की गहराई निकालने में।",
      "when_to_use_en": "To compute echo distance or ocean depth via SONAR."
    }
  ],
  "key_dates_or_facts": [
    {
      "tag": "Audible Range",
      "fact_hi": "मानव श्रव्यता परास: 20 Hz से 20,000 Hz (20 kHz)।",
      "fact_en": "Human audible frequency range: 20 Hz to 20,000 Hz (20 kHz)."
    },
    {
      "tag": "Min Echo Distance",
      "fact_hi": "स्पष्ट प्रतिध्वनि के लिए न्यूनतम समय 0.1 s व न्यूनतम दूरी 17.2 m (22°C पर v = 344 m/s)।",
      "fact_en": "Minimum echo time 0.1 s and minimum distance 17.2 m (at 22°C, v = 344 m/s)."
    },
    {
      "tag": "Speed Order",
      "fact_hi": "ध्वनि की चाल: ठोस (अधिकतम) > द्रव > गैस; निर्वात में 0 m/s।",
      "fact_en": "Speed of sound: Solids (max) > Liquids > Gases; 0 m/s in vacuum."
    },
    {
      "tag": "Ear Bones",
      "fact_hi": "मध्य कर्ण की 3 अस्थियाँ (मुग्दरक, निहाई, वलयक) कंपन बढ़ाती हैं; कर्णावर्त विद्युत संकेत बनाता है।",
      "fact_en": "Three middle-ear bones amplify vibrations; cochlea generates electrical signals."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "प्रतिध्वनि या सोनार के सवाल में सीधे d = v × t लिख देना (2 से भाग भूलना)।",
      "mistake_en": "Writing d = v × t in echo/SONAR numericals instead of dividing by 2.",
      "fix_hi": "ध्वनि जाती भी है और लौटती भी है, इसलिए हमेशा d = (v × t)/2 उपयोग करें।",
      "fix_en": "Sound travels both ways, so always use d = (v × t)/2."
    },
    {
      "mistake_hi": "तारत्व (Pitch) को आयाम से और प्रबलता (Loudness) को आवृत्ति से जोड़ देना।",
      "mistake_en": "Swapping Pitch with Amplitude and Loudness with Frequency.",
      "fix_hi": "तारत्व = आवृत्ति (तीखापन), प्रबलता = आयाम (तेज़/धीमा)।",
      "fix_en": "Pitch = Frequency (shrillness); Loudness = Amplitude (volume)."
    },
    {
      "mistake_hi": "kHz या cm में दिए मान को बिना SI (Hz और m) में बदले v = νλ में रख देना।",
      "mistake_en": "Plugging kHz or cm directly into v = νλ without converting to Hz and m.",
      "fix_hi": "1 kHz = 1000 Hz और 1 cm = 0.01 m में बदलकर ही गुणा करें।",
      "fix_en": "Always convert kHz -> Hz and cm -> m before multiplying."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "प्रतिध्वनि (17.2 m) व अनुरणन कम करने के उपाय",
      "topic_en": "Echo (17.2 m) & Reverberation Control",
      "years": [
        "2022",
        "2023",
        "2024"
      ],
      "expected_marks": 2
    },
    {
      "topic_hi": "पराध्वनि के अनुप्रयोग व सोनार गहराई गणना",
      "topic_en": "Ultrasound Applications & SONAR Numericals",
      "years": [
        "2021",
        "2023",
        "2025"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "मानव कर्ण की संरचना एवं क्रियाविधि",
      "topic_en": "Human Ear Structure & Working",
      "years": [
        "2022",
        "2024"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "श्रव्य परास, तारत्व-प्रबलता व v = νλ",
      "topic_en": "Audible Range, Pitch/Loudness & v = νλ",
      "years": [
        "2023",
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
  'bseb-9-sci-ch11',
  3,
  'छात्र कंपन से ध्वनि उत्पत्ति व अनुदैर्ध्य तरंग समझेंगे, v = νλ तथा सोनार/प्रतिध्वनि के संख्यात्मक हल करेंगे और मानव कान के तीनों भागों की कार्यप्रणाली समझा सकेंगे।',
  'Students will observe vibration-driven sound production, solve v = νλ and SONAR/echo numericals, and explain the 3-stage working of the human ear.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "कंपन प्रयोग, अनुदैर्ध्य तरंग व तारत्व-प्रबलता",
    "phase_en": "Vibration Demo, Longitudinal Wave & Pitch/Loudness",
    "teacher_action_hi": "धातु के स्केल को मेज़ के किनारे दबाकर कंपन कराएँ — लंबाई बदलकर तीखी (अधिक आवृत्ति) और भारी (कम आवृत्ति) आवाज़ सुनाएँ और तारत्व-प्रबलता का अंतर प्रत्यक्ष दिखाएँ।",
    "teacher_action_en": "Vibrate a metal ruler over a desk edge — vary overhang length to demonstrate high pitch vs low pitch and tap softly vs firmly for loudness.",
    "student_check_hi": "पूछें: तारत्व किस पर और प्रबलता किस पर निर्भर करती है?",
    "student_check_en": "Ask: What determines pitch and what determines loudness?"
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "v = νλ, प्रतिध्वनि (17.2 m), अनुरणन व सोनार",
    "phase_en": "v = νλ, Echo (17.2 m), Reverberation & SONAR",
    "teacher_action_hi": "बोर्ड पर d = (344 × 0.1)/2 = 17.2 m सिद्ध करें। श्रव्यता परास (20 Hz - 20 kHz) लिखकर चमगादड़ व सोनार गहराई का एक संख्यात्मक हल कराएँ।",
    "teacher_action_en": "Derive d = (344 × 0.1)/2 = 17.2 m on the board. Map out audible range (20 Hz - 20 kHz) and solve one SONAR depth numerical.",
    "student_check_hi": "छात्रों से 2000 Hz व 0.35 m तरंगदैर्ध्य वाली तरंग की चाल निकलवाएँ (700 m/s)।",
    "student_check_en": "Have students compute speed for 2000 Hz and 0.35 m wavelength (700 m/s)."
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "मानव कर्ण की संरचना एवं क्रियाविधि",
    "phase_en": "Structure & Working of the Human Ear",
    "teacher_action_hi": "बोर्ड पर बाह्य कर्ण -> मध्य कर्ण (3 अस्थियाँ) -> आंतरिक कर्ण (कर्णावर्त) का प्रवाह आरेख बनाएँ और कान की सुरक्षा के नियम बताएँ।",
    "teacher_action_en": "Draw the Outer Ear -> Middle Ear (3 bones) -> Inner Ear (Cochlea) flow diagram and discuss ear hygiene/safety.",
    "student_check_hi": "पूछें: ध्वनि दाब को विद्युत संकेत में कौन बदलता है? (कर्णावर्त/Cochlea)",
    "student_check_en": "Ask: Which organ turns sound pressure into electrical signals? (Cochlea)"
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड सूत्र बॉक्स: ध्वनि (Sound)",
    "heading_en": "Blackboard Formula Box: Sound",
    "points_hi": [
      "ध्वनि = अनुदैर्ध्य यांत्रिक तरंग (निर्वात में चाल = 0)",
      "चाल क्रम: ठोस (इस्पात) > द्रव (जल) > गैस (वायु 344 m/s)",
      "v = ν × λ  |  ν = 1 / T (SI: Hz)",
      "प्रतिध्वनि / सोनार: 2d = v × t (न्यूनतम दूरी = 17.2 m)",
      "श्रव्य: 20 Hz - 20 kHz | पराध्वनि > 20 kHz | अवश्रव्य < 20 Hz"
    ],
    "points_en": [
      "Sound = Longitudinal mechanical wave (0 m/s in vacuum)",
      "Speed order: Solids > Liquids > Gases (air 344 m/s)",
      "v = ν × λ  |  ν = 1 / T (SI: Hz)",
      "Echo / SONAR: 2d = v × t (min echo distance = 17.2 m)",
      "Audible: 20 Hz - 20 kHz | Ultrasound > 20 kHz | Infrasound < 20 Hz"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "रबर बैंड व धागा-कप टेलीफोन (शून्य-लागत प्रयोग)",
    "title_en": "Rubber Band Pitch & String-Cup Telephone (Zero-Cost Demo)",
    "materials_hi": "दो कागज़ के कप, 5 मीटर सूती धागा, एक रबर बैंड",
    "materials_en": "Two paper cups, 5 m cotton string, one rubber band",
    "steps_hi": "दो कपों को तने धागे से जोड़कर धीमी आवाज़ में बात करें और सिद्ध करें कि ठोस धागे में ध्वनि हवा से बेहतर चलती है। रबर बैंड को कम व अधिक खींचकर तारत्व परिवर्तन सुनें।",
    "steps_en": "Speak softly through a taut string-cup telephone to prove sound travels well through solids. Pluck a rubber band at low vs high tension to hear pitch change."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "अवश्रव्य, श्रव्य और पराध्वनि की आवृत्ति सीमा लिखें तथा पराध्वनि के 4 उपयोग सूचीबद्ध करें।",
    "task_en": "Write the frequency ranges of infrasound, audible sound & ultrasound, and list 4 ultrasound uses."
  },
  {
    "level": "BOARD",
    "task_hi": "किसी जहाज से भेजा गया सोनार स्पंद 3.42 s बाद लौटता है। यदि समुद्री जल में ध्वनि की चाल 1531 m/s है, तो समुद्र की गहराई ज्ञात करें।",
    "task_en": "A SONAR pulse returns after 3.42 s in seawater (v = 1531 m/s). Calculate the ocean depth."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "500 m ऊँची मीनार की चोटी से पत्थर तालाब में गिराया जाता है (g = 10 m/s², v = 340 m/s)। छपाक की ध्वनि ऊपर कब सुनाई देगी?",
    "task_en": "A stone is dropped from a 500 m tower into a pond (g = 10 m/s², v = 340 m/s). When is the splash heard at the top?"
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र मानते हैं कि ध्वनि प्रकाश की तरह निर्वात में भी चल सकती है।",
    "misconception_en": "Students think sound travels through vacuum just like light.",
    "correction_hi": "घंटी-जार प्रयोग व चंद्रमा उदाहरण दोहराएँ: ध्वनि कणों के टकराने से चलती है, अतः माध्यम अनिवार्य है।",
    "correction_en": "Cite the bell-jar experiment and Moon: sound needs colliding particles, so a material medium is mandatory."
  },
  {
    "misconception_hi": "छात्र मानते हैं कि ध्वनि हवा में सबसे तेज़ चलती है क्योंकि हम हवा में ही सुनते हैं।",
    "misconception_en": "Students assume sound is fastest in air since we hear through air.",
    "correction_hi": "रेल की पटरी पर कान लगाकर दूर आती ट्रेन की आवाज़ का उदाहरण दें: ठोस में कण पास होने से चाल सर्वाधिक होती है।",
    "correction_en": "Point to hearing a distant train via iron rails: closely packed particles in solids transmit vibrations fastest."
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
    '10000030-0011-4000-8000-000000000001', 'bseb-9-sci', 'bseb-9-sci-ch11', 'Sound Wave Equation & Range', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Class 9',
    'तरंग वेग का सूत्र और मानव श्रव्यता का आवृत्ति परास क्या है?',
    'What is the wave speed equation and the human audible frequency range?',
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
  "front_hi": "तरंग वेग (v), आवृत्ति (ν), तरंगदैर्ध्य (λ) का संबंध और मानव श्रव्यता परास बताएँ।",
  "front_en": "State the relation between v, ν, λ and the human audible range.",
  "back_hi": "v = ν × λ  |  ν = 1 / T (SI: Hz)  |  मानव श्रव्यता परास: 20 Hz से 20,000 Hz (20 kHz)।",
  "back_en": "v = ν × λ  |  ν = 1 / T (SI: Hz)  |  Human audible range: 20 Hz to 20,000 Hz (20 kHz).",
  "mnemonic_hi": "20 से 20,000 Hz सुनो; <20 अवश्रव्य, >20k पराध्वनि!",
  "mnemonic_en": "20 Hz to 20 kHz audible; below = infra, above = ultra!",
  "formula_latex": "v = \\nu \\lambda,\\quad \\nu = \\frac{1}{T}"
}$json$::jsonb,
    true
  ),
  (
    '10000030-0011-4000-8000-000000000002', 'bseb-9-sci', 'bseb-9-sci-ch11', 'Echo & SONAR Formula', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Class 9',
    'स्पष्ट प्रतिध्वनि की न्यूनतम दूरी व समय तथा सोनार का दूरी सूत्र क्या है?',
    'What are the minimum echo time & distance and the SONAR depth formula?',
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
  "front_hi": "स्पष्ट प्रतिध्वनि के लिए न्यूनतम समय व दूरी (22°C पर) और सोनार का सूत्र बताएँ।",
  "front_en": "State the minimum echo time & distance (at 22°C) and the SONAR depth formula.",
  "back_hi": "न्यूनतम समय = 0.1 s  |  न्यूनतम दूरी = 17.2 m  |  सोनार/प्रतिध्वनि सूत्र: 2d = v × t (या d = v × t / 2)।",
  "back_en": "Min time = 0.1 s  |  Min distance = 17.2 m  |  SONAR/Echo formula: 2d = v × t (d = v × t / 2).",
  "mnemonic_hi": "जाना + आना = 2d; 0.1 सेकंड और 17.2 मीटर!",
  "mnemonic_en": "Round trip = 2d; 0.1 s and 17.2 m!",
  "formula_latex": "d = \\frac{v \\times t}{2},\\quad d_{\\min} = 17.2\\text{ m}"
}$json$::jsonb,
    true
  ),
  (
    '10000030-0011-4000-8000-000000000003', 'bseb-9-sci', 'bseb-9-sci-ch11', 'Sound Characteristics & Organ Match', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB Class 9',
    'स्तंभ A के ध्वनि गुण/उपकरण को स्तंभ B के सही कारक/कार्य से मिलाएँ:',
    'Match each sound property or device in Column A with its governing factor or role in Column B:',
    NULL, NULL,
    'तारत्व आवृत्ति पर और प्रबलता आयाम पर निर्भर करती है।',
    'Pitch depends on frequency and loudness depends on amplitude.',
    'तारत्व (आवृत्ति), प्रबलता (आयाम), सोनार (पराध्वनि), कर्णावर्त (विद्युत संकेत निर्माण)।',
    'Pitch (Frequency), Loudness (Amplitude), SONAR (Ultrasound), Cochlea (Electrical nerve signals).',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "सही जोड़े मिलाएँ",
  "instruction_en": "Match each sound concept to its exact partner",
  "pairs": [
    {
      "id": "s1",
      "left_hi": "तारत्व (Pitch)",
      "left_en": "Pitch",
      "right_hi": "आवृत्ति (Frequency, Hz)",
      "right_en": "Frequency (Hz)"
    },
    {
      "id": "s2",
      "left_hi": "प्रबलता (Loudness)",
      "left_en": "Loudness",
      "right_hi": "आयाम (Amplitude)",
      "right_en": "Amplitude"
    },
    {
      "id": "s3",
      "left_hi": "सोनार (SONAR)",
      "left_en": "SONAR",
      "right_hi": "पराध्वनि तरंगें (> 20 kHz)",
      "right_en": "Ultrasound waves (> 20 kHz)"
    },
    {
      "id": "s4",
      "left_hi": "कर्णावर्त (Cochlea)",
      "left_en": "Cochlea",
      "right_hi": "दाब को विद्युत संकेत में बदलना",
      "right_en": "Converts pressure to electrical signals"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000030-0011-4000-8000-000000000004', 'bseb-9-sci', 'bseb-9-sci-ch11', 'Sound Wave Diagram Label', 'PRACTICE', 'DIAGRAM_LABEL', 'BOARD', 'BSEB Class 9',
    'ध्वनि तरंग के आरेख में अंकित (1), (2) और (3) को सही वैज्ञानिक नाम से पहचानें:',
    'Identify labeled features (1), (2), and (3) on the sound wave diagram:',
    NULL, NULL,
    'दो श्रृंगों के बीच की दूरी तरंगदैर्ध्य, माध्य से ऊँचाई आयाम और सबसे निचला बिंदु गर्त/विरलन है।',
    'Crest-to-crest distance is wavelength, height from mean line is amplitude, and lowest dip is trough/rarefaction.',
    '(1) तरंगदैर्ध्य λ, (2) आयाम A, (3) निम्न दाब विरलन (गर्त)।',
    '(1) Wavelength λ, (2) Amplitude A, (3) Rarefaction (Trough).',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    $json${
  "kind": "DIAGRAM_LABEL",
  "instruction_hi": "तरंग आरेख में 1, 2 और 3 के सही नाम चुनें",
  "instruction_en": "Select the exact label for markers 1, 2, and 3",
  "diagram": {
    "type": "SVG_DIAGRAM",
    "title_hi": "ध्वनि तरंग के प्रमुख भाग पहचानें",
    "title_en": "Identify Key Parts of a Sound Wave",
    "caption_hi": "दाब-दूरी वक्र पर तीन प्रमुख तरंग अभिलक्षण चिह्नित हैं।",
    "caption_en": "Three key wave features are marked on the pressure-distance curve.",
    "viewBox": "0 0 560 230",
    "elements": [
      {
        "kind": "line",
        "x1": 40,
        "y1": 135,
        "x2": 520,
        "y2": 135,
        "stroke": "#94A3B8",
        "strokeWidth": 1.5,
        "dashed": true
      },
      {
        "kind": "path",
        "d": "M 60 135 Q 110 55 160 135 T 260 135 T 360 135 T 460 135",
        "fill": "none",
        "stroke": "#1E3A8A",
        "strokeWidth": 3.5
      },
      {
        "kind": "arrow",
        "x1": 110,
        "y1": 55,
        "x2": 310,
        "y2": 55,
        "stroke": "#059669",
        "strokeWidth": 2.5
      },
      {
        "kind": "arrow",
        "x1": 310,
        "y1": 55,
        "x2": 110,
        "y2": 55,
        "stroke": "#059669",
        "strokeWidth": 2.5
      },
      {
        "kind": "arrow",
        "x1": 110,
        "y1": 135,
        "x2": 110,
        "y2": 95,
        "stroke": "#D97706",
        "strokeWidth": 3
      },
      {
        "kind": "circle",
        "cx": 210,
        "cy": 55,
        "r": 7,
        "fill": "#059669"
      },
      {
        "kind": "circle",
        "cx": 110,
        "cy": 115,
        "r": 7,
        "fill": "#D97706"
      },
      {
        "kind": "circle",
        "cx": 210,
        "cy": 175,
        "r": 7,
        "fill": "#DC2626"
      },
      {
        "kind": "label",
        "x": 210,
        "y": 38,
        "text_hi": "(1)",
        "text_en": "(1)",
        "fill": "#059669",
        "fontSize": 15,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "label",
        "x": 88,
        "y": 120,
        "text_hi": "(2)",
        "text_en": "(2)",
        "fill": "#B45309",
        "fontSize": 15,
        "anchor": "end",
        "bold": true
      },
      {
        "kind": "label",
        "x": 210,
        "y": 205,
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
      "x": 210,
      "y": 55,
      "label_code": "1",
      "answer_hi": "तरंगदैर्ध्य (λ)",
      "answer_en": "Wavelength (λ)",
      "options_hi": [
        "तरंगदैर्ध्य (λ)",
        "आयाम (Amplitude)",
        "विरलन / गर्त (Rarefaction)"
      ],
      "options_en": [
        "Wavelength (λ)",
        "Amplitude",
        "Rarefaction / Trough"
      ]
    },
    {
      "id": "h2",
      "x": 110,
      "y": 115,
      "label_code": "2",
      "answer_hi": "आयाम (Amplitude)",
      "answer_en": "Amplitude",
      "options_hi": [
        "तरंगदैर्ध्य (λ)",
        "आयाम (Amplitude)",
        "विरलन / गर्त (Rarefaction)"
      ],
      "options_en": [
        "Wavelength (λ)",
        "Amplitude",
        "Rarefaction / Trough"
      ]
    },
    {
      "id": "h3",
      "x": 210,
      "y": 175,
      "label_code": "3",
      "answer_hi": "विरलन / गर्त (Rarefaction)",
      "answer_en": "Rarefaction / Trough",
      "options_hi": [
        "तरंगदैर्ध्य (λ)",
        "आयाम (Amplitude)",
        "विरलन / गर्त (Rarefaction)"
      ],
      "options_en": [
        "Wavelength (λ)",
        "Amplitude",
        "Rarefaction / Trough"
      ]
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000030-0011-4000-8000-000000000005', 'bseb-9-sci', 'bseb-9-sci-ch11', 'Sound Medium Requirement', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB Class 9',
    'ध्वनि तरंग के संचरण के बारे में सटीक वैज्ञानिक कथन बनाएँ:',
    'Assemble the exact scientific statement about sound wave propagation:',
    NULL, NULL,
    'ध्वनि एक यांत्रिक तरंग है जो किसमें गमन नहीं कर सकती?',
    'Sound is a mechanical wave that cannot travel through what?',
    'ध्वनि एक अनुदैर्ध्य यांत्रिक तरंग है जो निर्वात में गमन नहीं कर सकती।',
    'Sound is a longitudinal mechanical wave that cannot travel through vacuum.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "सही क्रम में शब्द जोड़कर ध्वनि का नियम बनाएँ:",
  "prompt_en": "Arrange tokens to build the sound propagation rule:",
  "grammar_formula": "Sound = Longitudinal mechanical wave -> Cannot travel in vacuum",
  "tokens": [
    "ध्वनि",
    "एक",
    "अनुदैर्ध्य",
    "यांत्रिक",
    "तरंग",
    "है",
    "जो",
    "निर्वात",
    "में",
    "नहीं",
    "चलती"
  ],
  "distractors": [
    "प्रकाश",
    "तेज़",
    "सदैव"
  ],
  "correct_sentence": "ध्वनि एक अनुदैर्ध्य यांत्रिक तरंग है जो निर्वात में नहीं चलती",
  "pronunciation_hi": "ध्वनि एक अनुदैर्ध्य यांत्रिक तरंग है जो निर्वात में नहीं चलती"
}$json$::jsonb,
    true
  ),
  (
    '10000030-0011-4000-8000-000000000006', 'bseb-9-sci', 'bseb-9-sci-ch11', 'Auditorium Reverberation Control', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB Class 9',
    'स्कूल सभागार परिदृश्य: आपके विद्यालय के नए बड़े सभागार में भाषण देते समय आवाज़ बार-बार गूँज (अनुरणन) रही है जिससे छात्रों को शब्द साफ़ नहीं सुनाई देते। इसका वैज्ञानिक समाधान क्या है?',
    'School Auditorium Scenario: Speeches inside your school new large hall suffer from heavy echoing (reverberation), making words unclear. What is the scientific fix?',
    NULL, NULL,
    'बारंबार ध्वनि परावर्तन को रोकने के लिए दीवारों पर कैसे पदार्थ लगाने चाहिए?',
    'What kind of materials absorb excess reflections on walls and ceilings?',
    'दीवारों व छत पर संपीडित फाइबर बोर्ड, खुरदरा प्लास्टर और भारी पर्दे लगाने से अतिरिक्त ध्वनि अवशोषित हो जाती है और अनुरणन कम हो जाता है।',
    'Installing compressed fibreboard, rough plaster, and heavy curtains absorbs excess reflections and controls reverberation.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "RIBBON_DETECTIVE",
  "scene_title_hi": "सभागार ध्वनि सुधार प्रयोगशाला",
  "scene_title_en": "Auditorium Acoustics Lab",
  "prompt_hi": "अनुरणन कम करने का सर्वोत्तम वैज्ञानिक उपाय चुनें:",
  "prompt_en": "Choose the most effective scientific solution to cut reverberation:",
  "choices": [
    {
      "id": "c1",
      "icon": "Search",
      "label_hi": "दीवारों पर ध्वनि-अवशोषक फाइबर बोर्ड, खुरदरा प्लास्टर व भारी पर्दे लगाएँ",
      "label_en": "Install sound-absorbing fibreboard, rough plaster & heavy curtains"
    },
    {
      "id": "c2",
      "icon": "FileText",
      "label_hi": "सभी दीवारों पर चिकना काँच और स्टील की चादर लगवा दें",
      "label_en": "Cover every wall with smooth glass and steel sheets"
    },
    {
      "id": "c3",
      "icon": "Sparkles",
      "label_hi": "माइक की आवाज़ को दोगुना बढ़ा दें",
      "label_en": "Double the microphone volume"
    },
    {
      "id": "c4",
      "icon": "List",
      "label_hi": "हॉल की सभी कुर्सियाँ हटाकर फर्श खाली कर दें",
      "label_en": "Remove all cushioned chairs and leave the floor bare"
    }
  ],
  "correct_choice_id": "c1"
}$json$::jsonb,
    true
  ),
  (
    '10000030-0011-4000-8000-000000000007', 'bseb-9-sci', 'bseb-9-sci-ch11', 'Human Audible Range', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'सामान्य मानव कान के लिए श्रव्यता (Audible) का आवृत्ति परास कितना होता है?',
    'What is the audible frequency range for an average human ear?',
    $json$[{"key":"A","text_hi":"$20\\text{ Hz}$ से $20,000\\text{ Hz}$","text_en":"$20\\text{ Hz}$ to $20,000\\text{ Hz}$"},{"key":"B","text_hi":"$2\\text{ Hz}$ से $2,000\\text{ Hz}$","text_en":"$2\\text{ Hz}$ to $2,000\\text{ Hz}$"},{"key":"C","text_hi":"$200\\text{ Hz}$ से $200,000\\text{ Hz}$","text_en":"$200\\text{ Hz}$ to $200,000\\text{ Hz}$"},{"key":"D","text_hi":"$0\\text{ Hz}$ से $20\\text{ Hz}$","text_en":"$0\\text{ Hz}$ to $20\\text{ Hz}$"}]$json$::jsonb, 'A',
    '$20\text{ Hz}$ से $20\text{ kHz}$ तक की ध्वनि मनुष्य सुन सकता है।',
    'Humans hear sounds between $20\text{ Hz}$ and $20\text{ kHz}$.',
    'मानव कान $20\text{ Hz}$ से $20,000\text{ Hz}$ ($20\text{ kHz}$) आवृत्ति की ध्वनि सुन सकता है।',
    'The human audible range extends from $20\text{ Hz}$ to $20,000\text{ Hz}$ ($20\text{ kHz}$).',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000030-0011-4000-8000-000000000008', 'bseb-9-sci', 'bseb-9-sci-ch11', 'Minimum Echo Distance', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    '$22^\circ\text{C}$ पर स्पष्ट प्रतिध्वनि (Echo) सुनने के लिए श्रोता और परावर्तक सतह के बीच न्यूनतम दूरी कितनी होनी चाहिए?',
    'What is the minimum distance between observer and reflector to hear a distinct echo at $22^\circ\text{C}$?',
    $json$[{"key":"A","text_hi":"$34.4\\text{ m}$","text_en":"$34.4\\text{ m}$"},{"key":"B","text_hi":"$17.2\\text{ m}$","text_en":"$17.2\\text{ m}$"},{"key":"C","text_hi":"$10.0\\text{ m}$","text_en":"$10.0\\text{ m}$"},{"key":"D","text_hi":"$8.6\\text{ m}$","text_en":"$8.6\\text{ m}$"}]$json$::jsonb, 'B',
    '$2d = 344 \times 0.1 = 34.4\text{ m}$ को $2$ से भाग दें।',
    'Divide $2d = 344 \times 0.1 = 34.4\text{ m}$ by $2$.',
    '$d = \frac{344 \times 0.1}{2} = 17.2\text{ m}$।',
    '$d = \frac{344 \times 0.1}{2} = 17.2\text{ m}$.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000030-0011-4000-8000-000000000009', 'bseb-9-sci', 'bseb-9-sci-ch11', 'Speed of Sound Maximum', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2022',
    'निम्नलिखित में से किस माध्यम में ध्वनि की चाल सबसे अधिक होती है?',
    'In which of the following media is the speed of sound maximum?',
    $json$[{"key":"A","text_hi":"वायु (गैस)","text_en":"Air (Gas)"},{"key":"B","text_hi":"जल (द्रव)","text_en":"Water (Liquid)"},{"key":"C","text_hi":"इस्पात (ठोस)","text_en":"Steel (Solid)"},{"key":"D","text_hi":"निर्वात (Vacuum)","text_en":"Vacuum"}]$json$::jsonb, 'C',
    'जिस माध्यम के कण सबसे अधिक सघन और प्रत्यास्थ होते हैं!',
    'The medium whose particles are most tightly packed and elastic!',
    'ध्वनि की चाल ठोसों (जैसे इस्पात $\approx 5960\text{ m/s}$) में सर्वाधिक, द्रवों में मध्यम, गैसों में कम और निर्वात में शून्य होती है।',
    'Sound travels fastest in solids (steel $\approx 5960\text{ m/s}$), slower in liquids/gases, and zero in vacuum.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000030-0011-4000-8000-000000000010', 'bseb-9-sci', 'bseb-9-sci-ch11', 'SI Unit of Frequency', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2023',
    'आवृत्ति (Frequency) का SI मात्रक क्या होता है?',
    'What is the SI unit of frequency?',
    $json$[{"key":"A","text_hi":"मीटर (m)","text_en":"metre (m)"},{"key":"B","text_hi":"सेकंड (s)","text_en":"second (s)"},{"key":"C","text_hi":"पास्कल (Pa)","text_en":"Pascal (Pa)"},{"key":"D","text_hi":"हर्ट्ज़ (Hz)","text_en":"Hertz (Hz)"}]$json$::jsonb, 'D',
    'प्रति सेकंड दोलनों की संख्या का मात्रक वैज्ञानिक हेनरिख हर्ट्ज़ के नाम पर है।',
    'Named after physicist Heinrich Hertz for oscillations per second.',
    'आवृत्ति का SI मात्रक हर्ट्ज़ ($1\text{ Hz} = 1\text{ s}^{-1}$) है।',
    'SI unit of frequency is Hertz ($1\text{ Hz} = 1\text{ s}^{-1}$).',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000030-0011-4000-8000-000000000011', 'bseb-9-sci', 'bseb-9-sci-ch11', 'Pitch vs Frequency', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    'ध्वनि का तारत्व (Pitch) मुख्य रूप से किस भौतिक राशि पर निर्भर करता है?',
    'The pitch of a sound depends primarily on which physical quantity?',
    $json$[{"key":"A","text_hi":"आवृत्ति (Frequency)","text_en":"Frequency"},{"key":"B","text_hi":"आयाम (Amplitude)","text_en":"Amplitude"},{"key":"C","text_hi":"माध्यम का घनत्व","text_en":"Density of medium"},{"key":"D","text_hi":"स्रोत का द्रव्यमान","text_en":"Mass of source"}]$json$::jsonb, 'A',
    'मच्छर की तीखी भिनभिनाहट में प्रति सेकंड कंपन बहुत अधिक होते हैं।',
    'A shrill mosquito buzz has very high vibrations per second.',
    'अधिक आवृत्ति से अधिक तारत्व (तीखी आवाज़) और कम आवृत्ति से कम तारत्व (भारी आवाज़) मिलता है।',
    'Higher frequency produces higher pitch (shrill), while lower frequency produces lower pitch.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000030-0011-4000-8000-000000000012', 'bseb-9-sci', 'bseb-9-sci-ch11', 'Bat Ultrasound Navigation', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    'चमगादड़ अँधेरे में उड़ने और शिकार पकड़ने के लिए किस प्रकार की तरंगों का उपयोग करता है?',
    'Which type of waves do bats use to navigate and hunt insects in the dark?',
    $json$[{"key":"A","text_hi":"अवश्रव्य ध्वनि (< 20 Hz)","text_en":"Infrasound (< 20 Hz)"},{"key":"B","text_hi":"पराध्वनि (> 20 kHz)","text_en":"Ultrasound (> 20 kHz)"},{"key":"C","text_hi":"रेडियो तरंगें","text_en":"Radio waves"},{"key":"D","text_hi":"एक्स-किरणें","text_en":"X-rays"}]$json$::jsonb, 'B',
    '$20,000\text{ Hz}$ से अधिक आवृत्ति वाली उच्च-आवृत्ति ध्वनि तरंगें।',
    'High-frequency sound waves above $20,000\text{ Hz}$.',
    'चमगादड़ पराध्वनि (Ultrasound) उत्सर्जित कर उसके परावर्तन (प्रतिध्वनि) से शिकार की सटीक दूरी जान लेता है।',
    'Bats emit ultrasound pulses and detect reflected echoes to locate prey precisely.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000030-0011-4000-8000-000000000013', 'bseb-9-sci', 'bseb-9-sci-ch11', 'Wave Speed Numerical', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2025',
    'यदि किसी ध्वनि तरंग की आवृत्ति $2\text{ kHz}$ और तरंगदैर्ध्य $35\text{ cm}$ है, तो तरंग की चाल कितनी होगी?',
    'If a sound wave has a frequency of $2\text{ kHz}$ and wavelength $35\text{ cm}$, what is its speed?',
    $json$[{"key":"A","text_hi":"$70\\text{ m/s}$","text_en":"$70\\text{ m/s}$"},{"key":"B","text_hi":"$350\\text{ m/s}$","text_en":"$350\\text{ m/s}$"},{"key":"C","text_hi":"$700\\text{ m/s}$","text_en":"$700\\text{ m/s}$"},{"key":"D","text_hi":"$7000\\text{ m/s}$","text_en":"$7000\\text{ m/s}$"}]$json$::jsonb, 'C',
    '$\nu = 2000\text{ Hz}$ और $\lambda = 0.35\text{ m}$ को $v = \nu\lambda$ में रखें।',
    'Substitute $\nu = 2000\text{ Hz}$ and $\lambda = 0.35\text{ m}$ into $v = \nu\lambda$.',
    '$v = 2000 \times 0.35 = 700\text{ m/s}$।',
    '$v = 2000 \times 0.35 = 700\text{ m/s}$.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000030-0011-4000-8000-000000000014', 'bseb-9-sci', 'bseb-9-sci-ch11', 'Human Ear Cochlea Role', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2024',
    'मानव कर्ण का कौन-सा भाग दाब परिवर्तनों को विद्युत संकेतों में बदलकर श्रवण तंत्रिका द्वारा मस्तिष्क को भेजता है?',
    'Which part of the human ear converts pressure variations into electrical signals for the auditory nerve?',
    $json$[{"key":"A","text_hi":"कर्णपल्लव (Pinna)","text_en":"Pinna"},{"key":"B","text_hi":"कर्णपटह (Eardrum)","text_en":"Eardrum"},{"key":"C","text_hi":"श्रवण नलिका (Auditory canal)","text_en":"Auditory canal"},{"key":"D","text_hi":"कर्णावर्त (Cochlea)","text_en":"Cochlea"}]$json$::jsonb, 'D',
    'यह आंतरिक कर्ण में शंख के आकार की संरचना है।',
    'It is the coiled snail-shaped structure in the inner ear.',
    'आंतरिक कर्ण में स्थित कर्णावर्त (Cochlea) यांत्रिक दाब परिवर्तनों को विद्युत संकेतों में परिवर्तित करता है।',
    'The cochlea in the inner ear transforms mechanical pressure waves into electrical impulses.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000030-0011-4000-8000-000000000015', 'bseb-9-sci', 'bseb-9-sci-ch11', 'Nature of Sound Wave', 'EXAM_ONLY', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'वायु में ध्वनि तरंगें किस प्रकार की तरंगें होती हैं?',
    'Sound waves in air are what type of waves?',
    $json$[{"key":"A","text_hi":"अनुदैर्ध्य यांत्रिक तरंगें","text_en":"Longitudinal mechanical waves"},{"key":"B","text_hi":"अनुप्रस्थ विद्युत-चुंबकीय तरंगें","text_en":"Transverse electromagnetic waves"},{"key":"C","text_hi":"प्रकाश तरंगें","text_en":"Light waves"},{"key":"D","text_hi":"स्थिर तरंगें","text_en":"Stationary waves"}]$json$::jsonb, 'A',
    'कण तरंग की दिशा के समांतर कंपन करते हैं और माध्यम की आवश्यकता होती है।',
    'Particles vibrate parallel to propagation and need a medium.',
    'वायु में ध्वनि तरंगें संपीडन व विरलन के रूप में चलने वाली अनुदैर्ध्य यांत्रिक तरंगें हैं।',
    'Sound in air travels as longitudinal mechanical waves via compressions and rarefactions.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000030-0011-4000-8000-000000000016', 'bseb-9-sci', 'bseb-9-sci-ch11', 'SONAR Depth Numerical', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Class 9',
    'एक जहाज से भेजी गई पराध्वनि तरंग $2\text{ s}$ बाद समुद्र तल से परावर्तित होकर लौटती है। यदि समुद्री जल में ध्वनि की चाल $1500\text{ m/s}$ हो, तो समुद्र की गहराई कितनी है?',
    'An ultrasound signal sent from a ship returns from the seabed after $2\text{ s}$. If sound speed in seawater is $1500\text{ m/s}$, what is the sea depth?',
    $json$[{"key":"A","text_hi":"$3000\\text{ m}$","text_en":"$3000\\text{ m}$"},{"key":"B","text_hi":"$1500\\text{ m}$","text_en":"$1500\\text{ m}$"},{"key":"C","text_hi":"$750\\text{ m}$","text_en":"$750\\text{ m}$"},{"key":"D","text_hi":"$6000\\text{ m}$","text_en":"$6000\\text{ m}$"}]$json$::jsonb, 'B',
    'सूत्र $d = \frac{v \times t}{2}$ लागू करें।',
    'Apply $d = \frac{v \times t}{2}$.',
    '$d = \frac{1500 \times 2}{2} = 1500\text{ m}$।',
    '$d = \frac{1500 \times 2}{2} = 1500\text{ m}$.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000030-0011-4000-8000-000000000017', 'bseb-9-sci', 'bseb-9-sci-ch11', 'Vibrations in One Minute', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Class 9',
    '$100\text{ Hz}$ आवृत्ति वाला एक ध्वनि स्रोत $1$ मिनट में कितनी बार कंपन करेगा?',
    'How many times does a sound source of frequency $100\text{ Hz}$ vibrate in $1\text{ minute}$?',
    $json$[{"key":"A","text_hi":"$100$","text_en":"$100$"},{"key":"B","text_hi":"$600$","text_en":"$600$"},{"key":"C","text_hi":"$6000$","text_en":"$6000$"},{"key":"D","text_hi":"$60000$","text_en":"$60000$"}]$json$::jsonb, 'C',
    '$1$ मिनट $= 60\text{ s}$ को $100\text{ Hz}$ (100 कंपन/सेकंड) से गुणा करें।',
    'Multiply $100\text{ vibrations/s}$ by $60\text{ s}$.',
    'कुल कंपन $= 100 \times 60 = 6000$ बार।',
    'Total vibrations $= 100 \times 60 = 6000$.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000030-0011-4000-8000-000000000018', 'bseb-9-sci', 'bseb-9-sci-ch11', 'Inaudible Frequency Identification', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'निम्नलिखित में से किस आवृत्ति की ध्वनि को पराध्वनि (Ultrasound) कहा जाता है?',
    'Sound of which frequency below is classified as Ultrasound?',
    $json$[{"key":"A","text_hi":"$10\\text{ Hz}$","text_en":"$10\\text{ Hz}$"},{"key":"B","text_hi":"$500\\text{ Hz}$","text_en":"$500\\text{ Hz}$"},{"key":"C","text_hi":"$15,000\\text{ Hz}$","text_en":"$15,000\\text{ Hz}$"},{"key":"D","text_hi":"$25,000\\text{ Hz}$","text_en":"$25,000\\text{ Hz}$"}]$json$::jsonb, 'D',
    'पराध्वनि की आवृत्ति $20,000\text{ Hz}$ से अधिक होती है।',
    'Ultrasound frequency exceeds $20,000\text{ Hz}$.',
    '$25,000\text{ Hz}$ ($25\text{ kHz}$) $> 20\text{ kHz}$ होने के कारण पराध्वनि है।',
    '$25,000\text{ Hz}$ ($25\text{ kHz}$) exceeds $20\text{ kHz}$, so it is ultrasound.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000030-0011-4000-8000-000000000019', 'bseb-9-sci', 'bseb-9-sci-ch11', 'Echo & Reverberation 2M', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB Class 9',
    'प्रतिध्वनि (Echo) और अनुरणन (Reverberation) में अंतर स्पष्ट करें तथा स्पष्ट प्रतिध्वनि की न्यूनतम दूरी लिखें।',
    'Distinguish between Echo and Reverberation, and state the minimum distance for a clear echo.',
    NULL, NULL,
    'एकल स्पष्ट परावर्तन बनाम बारंबार गूँज, तथा $17.2\text{ m}$ ($0.1\text{ s}$) लिखें।',
    'Contrast single distinct reflection vs repeated persistence, and state $17.2\text{ m}$ ($0.1\text{ s}$).',
    NULL,
    NULL,
    '1. **प्रतिध्वनि बनाम अनुरणन:** किसी दूर अवरोधक से परावर्तित होकर मूल ध्वनि के कम से कम $0.1\text{ s}$ बाद अलग-से सुनाई देने वाली ध्वनि **प्रतिध्वनि** कहलाती है, जबकि बड़े हॉल की दीवारों से बारंबार परावर्तन के कारण ध्वनि का देर तक गूँजते रहना **अनुरणन** कहलाता है।
2. **न्यूनतम दूरी:** $22^\circ\text{C}$ पर हवा में ध्वनि की चाल $344\text{ m/s}$ होने से स्पष्ट प्रतिध्वनि की न्यूनतम दूरी $d = \frac{344 \times 0.1}{2} = 17.2\text{ m}$ है।',
    '1. **Echo vs Reverberation:** An **echo** is a distinct reflected sound heard at least $0.1\text{ s}$ after the original sound, whereas **reverberation** is the undesirable persistence of sound in a large hall due to repeated reflections.
2. **Minimum Distance:** At $22^\circ\text{C}$ ($v = 344\text{ m/s}$), minimum distance $d = \frac{344 \times 0.1}{2} = 17.2\text{ m}$.',
    $json$[{"cue_hi":"प्रतिध्वनि = 0.1 s बाद स्पष्ट परावर्तित ध्वनि","cue_en":"Echo = distinct reflection >= 0.1 s later"},{"cue_hi":"न्यूनतम दूरी = 17.2 m; अनुरणन = बारंबार गूँज","cue_en":"Min distance = 17.2 m; Reverberation = repeated overlap"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"प्रतिध्वनि और अनुरणन की सटीक परिभाषा व अंतर","criterion_en":"Clear distinction between echo and reverberation"},{"step_no":2,"marks":1,"criterion_hi":"0.1 s तथा 17.2 m न्यूनतम दूरी की गणना/उल्लेख","criterion_en":"States 0.1 s persistence and 17.2 m minimum distance"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000030-0011-4000-8000-000000000020', 'bseb-9-sci', 'bseb-9-sci-ch11', 'SONAR & Human Ear 5M', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB Class 9',
    'सोनार (SONAR) की कार्यविधि और पराध्वनि के तीन उपयोग लिखें। इसके साथ मानव कर्ण के तीनों भागों की सुनने की क्रियाविधि स्पष्ट करें।',
    'Explain the working of SONAR with three applications of ultrasound. Also describe how the three parts of the human ear enable hearing.',
    NULL, NULL,
    'SONAR पूरा नाम व $d = vt/2$, पराध्वनि के 3 उपयोग, और बाह्य-मध्य-आंतरिक कर्ण की क्रियाविधि लिखें।',
    'Include SONAR full form & $d = vt/2$, 3 ultrasound uses, and outer/middle/inner ear working.',
    NULL,
    NULL,
    '1. **सोनार (SONAR — Sound Navigation and Ranging):** जहाज के नीचे लगा प्रेषित्र पराध्वनि तरंगें समुद्र तल की ओर भेजता है। तल से परावर्तित होकर तरंग संसूचक तक लौटती है। यदि समय $t$ व जल में चाल $v$ हो, तो समुद्र की गहराई:
$$2d = v \times t \implies d = \frac{v \times t}{2}$$
2. **पराध्वनि के तीन उपयोग:** (i) चिकित्सा में अल्ट्रासोनोग्राफी व इकोकार्डियोग्राफी, (ii) गुर्दे की पथरी को बारीक कणों में तोड़ना, (iii) धातु के बड़े ब्लॉकों की भीतरी दरारों का पता लगाना।
3. **मानव कर्ण की क्रियाविधि:**
- **बाह्य कर्ण:** कर्णपल्लव (Pinna) ध्वनि एकत्र कर श्रवण नलिका से कर्णपटह (Eardrum) तक भेजता है, जिससे झिल्ली कंपन करने लगती है।
- **मध्य कर्ण:** तीन छोटी अस्थियाँ (मुग्दरक, निहाई, वलयक) इस कंपन को कई गुना प्रवर्धित करती हैं।
- **आंतरिक कर्ण:** कर्णावर्त (Cochlea) दाब परिवर्तनों को विद्युत संकेतों में बदलकर श्रवण तंत्रिका द्वारा मस्तिष्क को भेजता है, जहाँ ध्वनि की पहचान होती है।',
    '1. **SONAR (Sound Navigation and Ranging):** A transmitter beneath a ship emits ultrasound pulses toward the seabed; reflected waves return to a detector in time $t$. Depth:
$$2d = v \times t \implies d = \frac{v \times t}{2}$$
2. **Three Ultrasound Uses:** (i) Medical ultrasonography & echocardiography, (ii) Breaking kidney stones into fine grains, (iii) Detecting internal flaws in metal blocks.
3. **Working of the Human Ear:**
- **Outer Ear:** Pinna funnels sound down the auditory canal to vibrate the eardrum.
- **Middle Ear:** Three bones (hammer, anvil, stirrup) amplify the vibrations.
- **Inner Ear:** Cochlea converts pressure variations into electrical signals carried by the auditory nerve to the brain.',
    $json$[{"cue_hi":"SONAR: d = (v × t)/2","cue_en":"SONAR: d = (v × t)/2"},{"cue_hi":"उपयोग: अल्ट्रासोनोग्राफी, पथरी तोड़ना, धातु दरार","cue_en":"Uses: ultrasonography, kidney stones, metal flaws"},{"cue_hi":"कान: बाह्य (कर्णपटह) -> मध्य (3 अस्थियाँ) -> आंतरिक (कर्णावर्त)","cue_en":"Ear: Outer (eardrum) -> Middle (3 bones) -> Inner (cochlea)"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1.5,"criterion_hi":"SONAR पूरा नाम, कार्यविधि व सूत्र d = vt/2","criterion_en":"Explains SONAR full form, working, and d = vt/2"},{"step_no":2,"marks":1,"criterion_hi":"पराध्वनि के तीन सही उपयोग लिखना","criterion_en":"Lists three accurate ultrasound applications"},{"step_no":3,"marks":1.5,"criterion_hi":"बाह्य, मध्य (3 अस्थियाँ) व आंतरिक कर्ण (कर्णावर्त) का कार्य","criterion_en":"Describes outer, middle (3 bones), and inner ear (cochlea)"},{"step_no":4,"marks":1,"criterion_hi":"श्रवण तंत्रिका द्वारा मस्तिष्क को संकेत भेजने का निष्कर्ष","criterion_en":"Explains electrical impulse transmission via auditory nerve"}]$json$::jsonb,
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
-- CHAPTER 12: BSEB-9-SCI-CH12 — Improvement in Food Resources
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-9-sci-ch12',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: खाद्य संसाधनों में सुधार (कक्षा 9)",
  "title_en": "30-Second Mindmap: Improvement in Food Resources (Class 9)",
  "read_time_seconds": 30,
  "central_node": {
    "id": "sci9-12-root",
    "label_hi": "खाद्य संसाधन सुधार",
    "label_en": "Food Resources",
    "subtitle_hi": "खरीफ-रबी · खाद-उर्वरक · पशुपालन-मत्स्य-मधुमक्खी · BSEB 5 अंक",
    "subtitle_en": "Kharif-Rabi · Manure-Fertilizer · Animal Husbandry · BSEB 5 Marks"
  },
  "branches": [
    {
      "id": "sci9-12-b1",
      "label_hi": "1. फसल ऋतुएँ व किस्म सुधार",
      "label_en": "1. Crop Seasons & Variety Improvement",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "sci9-12-b1a",
          "label_hi": "खरीफ (जून-अक्टूबर): धान, मक्का, सोयाबीन, अरहर",
          "label_en": "Kharif (Jun-Oct): Paddy, maize, soybean, pigeon pea"
        },
        {
          "id": "sci9-12-b1b",
          "label_hi": "रबी (नवंबर-अप्रैल): गेहूँ, चना, मटर, सरसों, अलसी",
          "label_en": "Rabi (Nov-Apr): Wheat, gram, pea, mustard, linseed"
        }
      ]
    },
    {
      "id": "sci9-12-b2",
      "label_hi": "2. पोषक, खाद-उर्वरक व पैटर्न",
      "label_en": "2. Nutrients, Manure & Cropping",
      "color": "#059669",
      "children": [
        {
          "id": "sci9-12-b2a",
          "label_hi": "16 पोषक तत्व: 6 वृहत् (N,P,K,Ca,Mg,S) + 7 सूक्ष्म + C,H,O",
          "label_en": "16 nutrients: 6 Macro (N,P,K,Ca,Mg,S) + 7 Micro + C,H,O"
        },
        {
          "id": "sci9-12-b2b",
          "label_hi": "वर्मीकंपोस्ट (केंचुआ), हरी खाद (सनई-ढैंचा) व फसल चक्र",
          "label_en": "Vermicompost (earthworms), green manure & crop rotation"
        }
      ]
    },
    {
      "id": "sci9-12-b3",
      "label_hi": "3. फसल सुरक्षा व पशुपालन",
      "label_en": "3. Crop Protection & Livestock",
      "color": "#D97706",
      "children": [
        {
          "id": "sci9-12-b3a",
          "label_hi": "खरपतवार: गोखरू (Xanthium), गाजरघास (Parthenium), मोथा",
          "label_en": "Weeds: Xanthium, Parthenium, Cyperinus rotundus"
        },
        {
          "id": "sci9-12-b3b",
          "label_hi": "देसी गाय (रेड सिंधी, साहीवाल) × विदेशी (जर्सी, ब्राउन स्विस)",
          "label_en": "Indian cattle (Red Sindhi, Sahiwal) × Exotic (Jersey, Brown Swiss)"
        }
      ]
    },
    {
      "id": "sci9-12-b4",
      "label_hi": "4. कुक्कुट, मत्स्य व मधुमक्खी",
      "label_en": "4. Poultry, Fish & Bee-Keeping",
      "color": "#7C3AED",
      "children": [
        {
          "id": "sci9-12-b4a",
          "label_hi": "कुक्कुट: असील × लेगहॉर्न (अंडे: लेयर, मांस: ब्रायलर)",
          "label_en": "Poultry: Aseel × Leghorn (Eggs: Layers, Meat: Broilers)"
        },
        {
          "id": "sci9-12-b4b",
          "label_hi": "मिश्रित मछली (कतला-रोहू-मृगल) व इटालियन मक्खी (Apis mellifera)",
          "label_en": "Composite fish (Catla-Rohu-Mrigal) & Italian bee (Apis mellifera)"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "sci9-12-sec1",
    "order": 1,
    "heading_hi": "1. फसल ऋतुएँ (खरीफ-रबी), फसल किस्म सुधार और हरित-श्वेत क्रांति",
    "heading_en": "1. Crop Seasons (Kharif-Rabi), Variety Improvement & Revolutions",
    "analogy_hi": "बिहार के गंगा के उपजाऊ मैदानों में किसान एक ही खेत से साल में दो-तीन फसलें लेते हैं: सावन-भादो की बारिश में **धान और मक्का (खरीफ फसल)**, और जाड़े की ठंड में **गेहूँ, चना और सरसों (रबी फसल)**! आज बढ़ती जनसंख्या का पेट भरने के लिए खेती की ज़मीन बढ़ाने के बजाय **उन्नत बीज, फसल चक्र और वैज्ञानिक प्रबंधन** से प्रति एकड़ पैदावार बढ़ाना ही टिकाऊ कृषि है।",
    "analogy_en": "Across the fertile Gangetic plains of Bihar, farmers harvest multiple crops from the same field each year: **paddy and maize during monsoon (Kharif)**, followed by **wheat, gram, and mustard in winter (Rabi)**! Feeding a growing population sustainably means boosting yield per acre via **improved seeds, crop rotation, and scientific farming**.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "खरीफ बनाम रबी फसलें — बिहार कृषि व BSEB तुलना तालिका",
      "title_en": "Kharif vs Rabi Crops — Bihar Agriculture & BSEB Table",
      "caption_hi": "बुआई-कटाई का समय और मुख्य फसलों के उदाहरण याद रखें।",
      "caption_en": "Memorise sowing-harvest months and representative crops.",
      "headers_hi": [
        "आधार",
        "खरीफ फसलें (Kharif)",
        "रबी फसलें (Rabi)"
      ],
      "headers_en": [
        "Feature",
        "Kharif Crops",
        "Rabi Crops"
      ],
      "rows": [
        {
          "cells_hi": [
            "मौसम व अवधि",
            "वर्षा ऋतु (जून से अक्टूबर)",
            "शीत ऋतु (नवंबर से अप्रैल)"
          ],
          "cells_en": [
            "Season & Period",
            "Rainy season (June to October)",
            "Winter season (November to April)"
          ]
        },
        {
          "cells_hi": [
            "जल आवश्यकता",
            "अधिक वर्षा व गर्म-आर्द्र मौसम",
            "कम पानी व ठंडा मौसम"
          ],
          "cells_en": [
            "Water Need",
            "High rainfall & warm humid climate",
            "Moderate irrigation & cool climate"
          ]
        },
        {
          "cells_hi": [
            "प्रमुख फसलें",
            "धान, मक्का, सोयाबीन, अरहर, कपास, मूँग, उड़द",
            "गेहूँ, चना, मटर, सरसों, अलसी, मसूर"
          ],
          "cells_en": [
            "Key Crops",
            "Paddy, maize, soybean, pigeon pea, cotton, moong",
            "Wheat, gram, pea, mustard, linseed, lentil"
          ]
        }
      ]
    },
    "concept_md_hi": "### प्रमुख कृषि क्रांतियाँ\n- **हरित क्रांति (Green Revolution):** खाद्यान्न (विशेषकर गेहूँ व धान) उत्पादन में अभूतपूर्व वृद्धि।\n- **श्वेत क्रांति (White Revolution):** दुग्ध उत्पादन में वृद्धि (बिहार में सुधा डेयरी / कॉम्फेड इसका जीवंत उदाहरण है)।\n- **नीली क्रांति (Blue Revolution):** मत्स्य (मछली) उत्पादन में वृद्धि।\n\n### फसल उत्पादन सुधार के तीन प्रमुख चरण\n1. **फसल की किस्मों में सुधार (Crop Variety Improvement):** दो विधियाँ — **संकरण (Hybridisation)** (विभिन्न आनुवंशिक गुणों वाले पौधों का क्रॉस) तथा **आनुवंशिक रूपांतरण (Genetic Modification)**। लक्ष्य: उच्च उत्पादन, उन्नत गुणवत्ता (गेहूँ में बेकिंग गुण, दालों में प्रोटीन, तिलहन में तेल), जैविक (रोग-कीट) व अजैविक (सूखा, बाढ़, क्षारता) प्रतिरोधकता, परिपक्वन काल में कमी, व्यापक अनुकूलता और ऐच्छिक सस्य विज्ञान गुण (अनाज के पौधे बौने ताकि कम पोषक लें, चारे की फसलें लंबी व सघन शाखाओं वाली)।\n2. **फसल उत्पादन प्रबंधन (Crop Production Management):** पोषक प्रबंधन, सिंचाई तथा फसल पैटर्न।\n3. **फसल सुरक्षा प्रबंधन (Crop Protection Management):** खेत में खरपतवार-कीट-रोग नियंत्रण तथा भंडारण सुरक्षा।",
    "concept_md_en": "### Key Agricultural Revolutions\n- **Green Revolution:** Rapid jump in food grain (wheat & rice) production.\n- **White Revolution:** Surge in milk production (Sudha Dairy / COMFED in Bihar).\n- **Blue Revolution:** Growth in fisheries and aquaculture.\n\n### Three Pillars of Crop Yield Improvement\n1. **Crop Variety Improvement:** Via **Hybridisation** (crossing genetically dissimilar plants) or **Genetic Modification (GM)**. Goals: higher yield, better quality (baking quality in wheat, protein in pulses, oil in oilseeds), biotic (pest/disease) & abiotic (drought/flood/salinity) resistance, shorter maturity duration, wider adaptability, and desirable agronomic traits (dwarf cereals, tall profusely branched fodder crops).\n2. **Crop Production Management:** Nutrient supply, irrigation, and cropping patterns.\n3. **Crop Protection Management:** Controlling weeds, pests, diseases, and safe grain storage.",
    "exam_tip_hi": "BSEB ऑब्जेक्टिव का सीधा सवाल: \"धान किस प्रकार की फसल है?\" उत्तर: **खरीफ**। \"गेहूँ व सरसों किस प्रकार की फसलें हैं?\" उत्तर: **रबी**।",
    "exam_tip_en": "Direct BSEB MCQs: **Paddy = Kharif**; **Wheat & Mustard = Rabi**.",
    "glossary_terms": [
      {
        "term_hi": "संकरण",
        "term_en": "Hybridisation",
        "pronunciation_hi": "हाइब्रिडाइजेशन",
        "definition_hi": "विभिन्न आनुवंशिक गुणों वाले पौधों या जंतुओं के बीच क्रॉस कराकर वांछित गुणों वाली नई किस्म तैयार करना।",
        "definition_en": "Crossing genetically dissimilar plants or animals to combine desirable traits in a new variety."
      },
      {
        "term_hi": "सस्य विज्ञान गुण",
        "term_en": "Agronomic Traits",
        "pronunciation_hi": "एग्रोनॉमिक ट्रेट्स",
        "definition_hi": "अधिक उत्पादन के लिए फसल की अनुकूल शारीरिक विशेषताएँ (जैसे अनाज में बौनापन और चारे में लंबी शाखाएँ)।",
        "definition_en": "Useful physical crop features promoting higher yield (dwarfness in cereals, tall branching in fodder)."
      }
    ],
    "quick_check": {
      "q_hi": "अनाज वाली फसलों (जैसे गेहूँ) के लिए बौनापन (Dwarfness) क्यों लाभदायक माना जाता है?",
      "q_en": "Why is dwarfness considered a desirable agronomic trait in cereal crops like wheat?",
      "answer_hi": "बौने पौधे कम पोषक तत्वों का उपयोग करते हैं और तेज़ हवा/वर्षा में गिरते (Lodge) नहीं हैं।",
      "answer_en": "Dwarf plants consume fewer nutrients and resist lodging (falling flat) in strong winds."
    }
  },
  {
    "id": "sci9-12-sec2",
    "order": 2,
    "heading_hi": "2. 16 पोषक तत्व, खाद बनाम उर्वरक, सिंचाई और फसल पैटर्न (फसल चक्र)",
    "heading_en": "2. 16 Plant Nutrients, Manure vs Fertilizers, Irrigation & Cropping Patterns",
    "analogy_hi": "बिहार के किसान खेत में एक मौसम में **गेहूँ या धान** उगाते हैं और अगले मौसम में **चना, मटर या मूँग (दलहनी फसल)** बोते हैं — यही **फसल चक्र (Crop Rotation)** है! दलहनी पौधों की जड़ों में रहने वाले राइजोबियम जीवाणु हवा से नाइट्रोजन खींचकर मिट्टी को प्राकृतिक रूप से फिर उपजाऊ बना देते हैं।",
    "analogy_en": "Bihar farmers grow **wheat or paddy** in one season and rotate with **gram, pea, or moong (legumes)** in the next — classic **Crop Rotation**! Rhizobium bacteria in legume root nodules naturally fix atmospheric nitrogen and restore soil fertility.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "खाद (Manure) बनाम उर्वरक (Fertilizer) — BSEB 2-अंकीय मुख्य अंतर",
      "title_en": "Manure vs Fertilizers — Key BSEB Comparison",
      "caption_hi": "खाद मिट्टी को ह्यूमस देकर जीवंत बनाती है, जबकि उर्वरक का अति-प्रयोग मिट्टी को नुकसान पहुँचाता है।",
      "caption_en": "Manure enriches humus and soil structure, whereas excessive chemical fertilizers degrade soil.",
      "headers_hi": [
        "आधार",
        "खाद (Manure)",
        "उर्वरक (Fertilizer)"
      ],
      "headers_en": [
        "Basis",
        "Manure",
        "Fertilizer"
      ],
      "rows": [
        {
          "cells_hi": [
            "स्रोत व निर्माण",
            "प्राकृतिक जैविक अपघटन (गोबर, पादप अपशिष्ट, वर्मीकंपोस्ट)",
            "कारखानों में निर्मित रासायनिक पादप पोषक (यूरिया, NPK)"
          ],
          "cells_en": [
            "Source",
            "Natural decomposition of dung & plant waste (vermicompost)",
            "Commercially manufactured chemical nutrients (Urea, NPK)"
          ]
        },
        {
          "cells_hi": [
            "ह्यूमस (कार्बनिक पदार्थ)",
            "प्रचुर मात्रा में ह्यूमस देता है, जलधारण क्षमता बढ़ाता है",
            "मिट्टी को कोई ह्यूमस प्रदान नहीं करता"
          ],
          "cells_en": [
            "Humus Content",
            "Rich in organic humus; improves water-holding capacity",
            "Provides zero humus to the soil"
          ]
        },
        {
          "cells_hi": [
            "पोषक विशिष्टता",
            "पोषक कम मात्रा में पर संपूर्ण संतुलित",
            "विशेष पोषकों (N, P, K) में अत्यंत समृद्ध"
          ],
          "cells_en": [
            "Nutrient Richness",
            "Less concentrated but balanced",
            "Highly concentrated in specific nutrients (N, P, K)"
          ]
        },
        {
          "cells_hi": [
            "पर्यावरणीय प्रभाव",
            "पर्यावरण-मित्र, मृदा सूक्ष्मजीवों के लिए लाभदायक",
            "अत्यधिक प्रयोग से जल प्रदूषण (सुपोषण) व मृदा अम्लता"
          ],
          "cells_en": [
            "Environmental Impact",
            "Eco-friendly; nurtures beneficial soil microbes",
            "Overuse causes water pollution (eutrophication) & soil degradation"
          ]
        }
      ]
    },
    "concept_md_hi": "### पौधों के लिए आवश्यक 16 पोषक तत्व\n- **हवा से (2):** कार्बन (C), ऑक्सीजन (O)।\n- **जल से (1):** हाइड्रोजन (H)।\n- **मिट्टी से (13):**\n  - **6 वृहत् पोषक (Macronutrients):** नाइट्रोजन (N), फॉस्फोरस (P), पोटैशियम (K), कैल्शियम (Ca), मैग्नीशियम (Mg), सल्फर (S)।\n  - **7 सूक्ष्म पोषक (Micronutrients):** आयरन (Fe), मैंगनीज़ (Mn), बोरॉन (B), जिंक (Zn), कॉपर (Cu), मोलिब्डेनम (Mo), क्लोरीन (Cl)।\n\n### खाद के प्रकार\n1. **कंपोस्ट (Compost):** गोबर, सब्जी छिलके व अपशिष्ट को गड्ढे में सड़ाकर बनाई खाद।\n2. **वर्मीकंपोस्ट (Vermicompost):** **केंचुओं (Earthworms)** की सहायता से तेज़ी से तैयार उच्च गुणवत्ता वाली खाद।\n3. **हरी खाद (Green Manure):** फसल बोने से पहले **सनई (Sun hemp) या ग्वार/ढैंचा** उगाकर हल चलाकर मिट्टी में दबाना (N और P बढ़ाता है)।\n\n### तीन प्रमुख फसल पैटर्न\n- **मिश्रित फसल (Mixed Cropping):** एक ही खेत में दो या अधिक फसलें बिना पंक्ति बनाए एक साथ बोना (जैसे गेहूँ + चना, गेहूँ + सरसों)।\n- **अंतराफसलीकरण (Inter-cropping):** निश्चित पैटर्न में एकांतर पंक्तियों में दो फसलें बोना (जैसे सोयाबीन + मक्का, बाजरा + लोबिया) — इससे पोषकों का अधिकतम उपयोग होता है और रोग फैलना रुकता है।\n- **फसल चक्र (Crop Rotation):** एक ही खेत में पूर्व-नियोजित क्रम से बदल-बदलकर फसलें उगाना।",
    "concept_md_en": "### 16 Essential Plant Nutrients\n- **From Air (2):** Carbon (C), Oxygen (O); **From Water (1):** Hydrogen (H).\n- **From Soil (13):**\n  - **6 Macronutrients:** N, P, K, Ca, Mg, S.\n  - **7 Micronutrients:** Fe, Mn, B, Zn, Cu, Mo, Cl.\n\n### Types of Manure\n1. **Compost:** Pit decomposition of farm waste, dung, and vegetable refuse.\n2. **Vermicompost:** Rapid composting accelerated by **earthworms**.\n3. **Green Manure:** Ploughing young **sun hemp or guar** into the soil before sowing to enrich N and P.\n\n### Three Cropping Patterns\n- **Mixed Cropping:** Growing two or more crops simultaneously without row pattern (wheat + gram, wheat + mustard) to insure against crop failure.\n- **Inter-cropping:** Growing two crops in alternating definite rows (soybean + maize, bajra + lobia) for optimal nutrient use and pest control.\n- **Crop Rotation:** Growing different crops sequentially in a planned rotation on the same land.",
    "exam_tip_hi": "BSEB ऑब्जेक्टिव के 3 पक्के सवाल: (1) पौधों को कुल **16** पोषक तत्व चाहिए (6 वृहत् + 7 सूक्ष्म मिट्टी से), (2) वर्मीकंपोस्ट **केंचुए** से बनती है, (3) हरी खाद में **सनई/ग्वार** उपयोग होता है।",
    "exam_tip_en": "Three guaranteed BSEB MCQs: **16** total nutrients (**6 macro + 7 micro** from soil), vermicompost uses **earthworms**, green manure uses **sun hemp/guar**.",
    "glossary_terms": [
      {
        "term_hi": "वर्मीकंपोस्ट",
        "term_en": "Vermicompost",
        "pronunciation_hi": "वर्मीकंपोस्ट",
        "definition_hi": "केंचुओं द्वारा जैविक कचरे के तीव्र अपघटन से तैयार पोषक-युक्त खाद।",
        "definition_en": "Nutrient-rich organic compost prepared rapidly using earthworms."
      },
      {
        "term_hi": "अंतराफसलीकरण",
        "term_en": "Inter-cropping",
        "pronunciation_hi": "इंटर-क्रॉपिंग",
        "definition_hi": "एक ही खेत में दो या अधिक फसलों को निश्चित एकांतर पंक्तियों में एक साथ उगाने की विधि।",
        "definition_en": "Growing two or more crops simultaneously on the same field in definite alternating rows."
      }
    ],
    "quick_check": {
      "q_hi": "पौधों के लिए आवश्यक 6 वृहत् पोषक (Macronutrients) तत्वों के नाम लिखें।",
      "q_en": "Name the 6 soil macronutrients required by plants.",
      "answer_hi": "**नाइट्रोजन (N), फॉस्फोरस (P), पोटैशियम (K), कैल्शियम (Ca), मैग्नीशियम (Mg) और सल्फर (S)**।",
      "answer_en": "**Nitrogen (N), Phosphorus (P), Potassium (K), Calcium (Ca), Magnesium (Mg), and Sulphur (S)**."
    }
  },
  {
    "id": "sci9-12-sec3",
    "order": 3,
    "heading_hi": "3. फसल सुरक्षा (खरपतवार व भंडारण) तथा पशुपालन व कुक्कुट पालन",
    "heading_en": "3. Crop Protection (Weeds & Storage), Cattle Farming & Poultry",
    "analogy_hi": "बिहार में अनाज कटाई के बाद किसान गेहूँ-धान को धूप में अच्छी तरह सुखाकर **नीम की सूखी पत्तियों** के साथ कोठी या ड्रम में रखते हैं ताकि नमी और घुन (कीट) अनाज न सड़ाएँ। ठीक वैसे ही, दुग्ध उत्पादन बढ़ाने के लिए स्थानीय रोग-प्रतिरोधी गायों (**रेड सिंधी, साहीवाल**) का लंबे दुग्ध-स्रवण वाली विदेशी नस्लों (**जर्सी, ब्राउन स्विस**) के साथ संकरण कराया जाता है!",
    "analogy_en": "After harvest in Bihar, farmers sun-dry wheat and paddy thoroughly and store them with **dried neem leaves** in sealed drums to block moisture and weevils. Similarly, to boost milk yields, disease-resistant indigenous cows (**Red Sindhi, Sahiwal**) are crossbred with long-lactation exotic breeds (**Jersey, Brown Swiss**)!",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "उन्नत पशुपालन व कुक्कुट संकरण मॉडल (रोग प्रतिरोध + उच्च उत्पादन)",
      "title_en": "Crossbreeding Model in Cattle & Poultry Farming",
      "caption_hi": "विदेशी नस्ल के उच्च उत्पादन गुण व देसी नस्ल की रोग-प्रतिरोधकता का संयोजन।",
      "caption_en": "Combining high productivity of exotic breeds with disease resistance of indigenous breeds.",
      "direction": "LR",
      "steps": [
        {
          "id": "ah1",
          "label_hi": "विदेशी नस्ल (Exotic)",
          "label_en": "Exotic Breed",
          "detail_hi": "गाय: जर्सी, ब्राउन स्विस | मुर्गी: लेगहॉर्न",
          "detail_en": "Cattle: Jersey, Brown Swiss | Poultry: Leghorn",
          "accent": "indigo"
        },
        {
          "id": "ah2",
          "label_hi": "देसी नस्ल (Indigenous)",
          "label_en": "Indigenous Breed",
          "detail_hi": "गाय: रेड सिंधी, साहीवाल | मुर्गी: असील",
          "detail_en": "Cattle: Red Sindhi, Sahiwal | Poultry: Aseel",
          "accent": "amber"
        },
        {
          "id": "ah3",
          "label_hi": "संकरण (Crossbreeding)",
          "label_en": "Crossbreeding",
          "detail_hi": "दोनों के सर्वोत्तम गुणों का संगम",
          "detail_en": "Combines best traits of both parents",
          "accent": "slate"
        },
        {
          "id": "ah4",
          "label_hi": "उन्नत संकर नस्ल",
          "label_en": "Superior Hybrid",
          "detail_hi": "लंबा दुग्ध-स्रवण काल + उच्च रोग प्रतिरोधकता",
          "detail_en": "Long lactation + high disease resistance",
          "accent": "emerald"
        }
      ],
      "edges": [
        {
          "from": "ah1",
          "to": "ah3",
          "label_hi": "उच्च उत्पादन",
          "label_en": "High Yield"
        },
        {
          "from": "ah2",
          "to": "ah3",
          "label_hi": "रोग प्रतिरोध",
          "label_en": "Hardiness"
        },
        {
          "from": "ah3",
          "to": "ah4",
          "label_hi": "परिणाम",
          "label_en": "Result"
        }
      ]
    },
    "concept_md_hi": "### खरपतवार, कीट-पीड़क व अनाज भंडारण\n- **खरपतवार (Weeds):** फसल के साथ उगने वाले अवांछित पौधे जो भोजन, जगह व प्रकाश की स्पर्धा करते हैं — उदाहरण: **गोखरू (Xanthium), गाजरघास (Parthenium), मोथा (Cyperinus rotundus)**।\n- **अनाज भंडारण क्षति के कारक:** **जैविक कारक** (कीट, कृंतक/चूहे, कवक, चिंचड़ी, जीवाणु) तथा **अजैविक कारक** (भंडारण स्थान में अनुचित नमी व ताप)। बचाव: धूप में सुखाना, सफ़ाई तथा धूमन (Fumigation)।\n\n### पशुपालन (Cattle Farming)\n- दो मुख्य भारतीय प्रजातियाँ: **गाय (*Bos indicus*)** और **भैंस (*Bos bubalis*)**।\n- दो वर्ग: **दुधारू पशु (Milch animals)** और **भारवाही/कृषि पशु (Draught animals)**।\n- दुग्ध उत्पादन **दुग्ध-स्रवण काल (Lactation Period)** पर निर्भर करता है। विदेशी नस्लें (**जर्सी, ब्राउन स्विस**) लंबा दुग्ध-स्रवण काल देती हैं और देसी नस्लें (**रेड सिंधी, साहीवाल**) उत्कृष्ट रोग-प्रतिरोधक क्षमता रखती हैं।\n- पशु आहार: **रुक्षांश (Roughage — मोटा चारा/रेशा)** + **सांद्र (Concentrates — कम रेशा, अधिक प्रोटीन व पोषक)**।\n\n### कुक्कुट पालन (Poultry Farming)\n- अंडों के लिए **लेयर (Layers)** और मांस के लिए **ब्रायलर (Broilers)** (विटामिन A और K से भरपूर प्रोटीन-वसा आहार)।\n- भारतीय नस्ल **असील (Aseel)** और विदेशी नस्ल **लेगहॉर्न (Leghorn)** के संकरण से उन्नत किस्में बनाई जाती हैं।",
    "concept_md_en": "### Weeds, Pests & Grain Storage\n- **Weeds:** Unwanted competing plants in crop fields — e.g., **Xanthium (Gokhroo), Parthenium (Gajar Ghas), Cyperinus rotundus (Motha)**.\n- **Storage Loss Factors:** **Biotic** (insects, rodents, fungi, mites, bacteria) and **Abiotic** (inappropriate moisture & temperature). Prevention: thorough sun-drying, cleaning, and fumigation.\n\n### Cattle Farming\n- Two major Indian species: **Cow (*Bos indicus*)** and **Buffalo (*Bos bubalis*)**.\n- **Milch animals** (milk-producing females) vs **Draught animals** (farm labour).\n- Exotic breeds (**Jersey, Brown Swiss**) have long lactation periods; local breeds (**Red Sindhi, Sahiwal**) show high disease resistance — crossbreeding unites both.\n- Cattle feed: **Roughage** (high fibre) + **Concentrates** (low fibre, high protein/nutrients).\n\n### Poultry Farming\n- **Layers** for eggs and **Broilers** for meat (fed protein-, fat-, and vitamin A & K-rich ration).\n- Crossbreeding Indian **Aseel** with exotic **Leghorn** improves chick quality, summer tolerance, and low maintenance.",
    "exam_tip_hi": "BSEB ऑब्जेक्टिव के तीन सीधे नाम याद रखें: गाय (*Bos indicus*), भैंस (*Bos bubalis*), और कुक्कुट संकरण (**असील × लेगहॉर्न**)!",
    "exam_tip_en": "Memorise these three exact BSEB MCQ names: Cow (*Bos indicus*), Buffalo (*Bos bubalis*), Poultry cross (**Aseel × Leghorn**)!",
    "glossary_terms": [
      {
        "term_hi": "खरपतवार",
        "term_en": "Weeds",
        "pronunciation_hi": "वीड्स",
        "definition_hi": "कृषि योग्य भूमि में मुख्य फसल के साथ उगने वाले अवांछित पौधे (जैसे गाजरघास, गोखरू, मोथा)।",
        "definition_en": "Unwanted plants growing alongside cultivated crops and competing for nutrients and light."
      },
      {
        "term_hi": "दुग्ध-स्रवण काल",
        "term_en": "Lactation Period",
        "pronunciation_hi": "लैक्टेशन पीरियड",
        "definition_hi": "बछड़े के जन्म के पश्चात गाय या भैंस द्वारा दूध देने की कुल अवधि।",
        "definition_en": "Duration of milk production by a cow or buffalo following the birth of a calf."
      }
    ],
    "quick_check": {
      "q_hi": "अंडों और मांस के लिए पाली जाने वाली मुर्गियों को क्रमशः क्या कहा जाता है?",
      "q_en": "What are poultry birds raised for eggs and for meat called respectively?",
      "answer_hi": "अंडों के लिए **लेयर (Layers)** तथा मांस के लिए **ब्रायलर (Broilers)**।",
      "answer_en": "**Layers** for eggs and **Broilers** for meat."
    }
  },
  {
    "id": "sci9-12-sec4",
    "order": 4,
    "heading_hi": "4. मिश्रित मत्स्य संवर्धन (कतला-रोहू-मृगल) और मधुमक्खी पालन (Apis mellifera)",
    "heading_en": "4. Composite Fish Culture (Catla-Rohu-Mrigal) & Bee-Keeping (Apis mellifera)",
    "analogy_hi": "मिथिलांचल (दरभंगा-मधुबनी) के तालाबों में किसान एक ही तालाब में **5-6 प्रकार की मछलियाँ** एक साथ पालते हैं जो आपस में भोजन के लिए बिल्कुल नहीं लड़तीं! **कतला** पानी की ऊपरी सतह से खाती है, **रोहू** तालाब के बीच के हिस्से से, और **मृगल व कॉमन कार्प** तल से — इससे तालाब के हर स्तर के भोजन का पूरा उपयोग हो जाता है! वहीं, मुज़फ़्फ़रपुर के लीची बागानों में **इटालियन मधुमक्खी (*Apis mellifera*)** से भरपूर शुद्ध शहद मिलता है!",
    "analogy_en": "In Mithila (Darbhanga-Madhubani) ponds, farmers rear **5-6 fish species** together without food competition! **Catla** feeds at the surface, **Rohu** in the middle zone, and **Mrigal & Common Carp** at the pond bottom — utilising every layer of pond food! Meanwhile, Muzaffarpur litchi orchards thrive with **Italian bees (*Apis mellifera*)** producing abundant honey!",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "मिश्रित मत्स्य संवर्धन: एक ही तालाब के तीनों भोजन स्तर",
      "title_en": "Composite Fish Culture: Three Non-Competing Feeding Zones in One Pond",
      "caption_hi": "ऊपरी सतह (कतला), मध्य क्षेत्र (रोहू), तथा तल (मृगल, कॉमन कार्प) व खरपतवार (ग्रास कार्प) — भोजन के लिए शून्य प्रतिस्पर्धा!",
      "caption_en": "Surface (Catla), Middle zone (Rohu), Bottom (Mrigal & Common Carp), and Weeds (Grass Carp) — zero food competition!",
      "viewBox": "0 0 600 250",
      "elements": [
        {
          "kind": "rect",
          "x": 50,
          "y": 35,
          "width": 500,
          "height": 62,
          "fill": "#DBEAFE",
          "stroke": "#3B82F6",
          "strokeWidth": 1.5
        },
        {
          "kind": "rect",
          "x": 50,
          "y": 97,
          "width": 500,
          "height": 64,
          "fill": "#BFDBFE",
          "stroke": "#2563EB",
          "strokeWidth": 1.5
        },
        {
          "kind": "rect",
          "x": 50,
          "y": 161,
          "width": 500,
          "height": 64,
          "fill": "#93C5FD",
          "stroke": "#1E3A8A",
          "strokeWidth": 1.5
        },
        {
          "kind": "ellipse",
          "cx": 175,
          "cy": 66,
          "rx": 36,
          "ry": 14,
          "fill": "#1E3A8A"
        },
        {
          "kind": "polygon",
          "points": "139,66 122,55 122,77",
          "fill": "#1E3A8A"
        },
        {
          "kind": "ellipse",
          "cx": 215,
          "cy": 129,
          "rx": 38,
          "ry": 14,
          "fill": "#059669"
        },
        {
          "kind": "polygon",
          "points": "177,129 160,118 160,140",
          "fill": "#059669"
        },
        {
          "kind": "ellipse",
          "cx": 195,
          "cy": 193,
          "rx": 38,
          "ry": 14,
          "fill": "#B45309"
        },
        {
          "kind": "polygon",
          "points": "157,193 140,182 140,204",
          "fill": "#B45309"
        },
        {
          "kind": "label",
          "x": 395,
          "y": 62,
          "text_hi": "ऊपरी सतह: कतला (Catla)",
          "text_en": "Surface Feeder: Catla",
          "fill": "#1E3A8A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 395,
          "y": 80,
          "text_hi": "सतह के प्लवक खाती है",
          "text_en": "Feeds on surface plankton",
          "fill": "#334155",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 395,
          "y": 125,
          "text_hi": "मध्य क्षेत्र: रोहू (Rohu)",
          "text_en": "Middle-Zone Feeder: Rohu",
          "fill": "#065F46",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 395,
          "y": 143,
          "text_hi": "जल के बीच के क्षेत्र से भोजन",
          "text_en": "Feeds in the middle water column",
          "fill": "#334155",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 395,
          "y": 189,
          "text_hi": "तल: मृगल व कॉमन कार्प (+ ग्रास कार्प)",
          "text_en": "Bottom: Mrigal & Common Carp (+ Grass Carp)",
          "fill": "#7C2D12",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 395,
          "y": 207,
          "text_hi": "तल के जीव व खरपतवार खाती हैं",
          "text_en": "Feeds on bottom detritus & pond weeds",
          "fill": "#334155",
          "fontSize": 11,
          "anchor": "middle"
        }
      ]
    },
    "concept_md_hi": "### मत्स्य उत्पादन (Fish Production)\n- **समुद्री मत्स्यकी (Marine Fisheries):** पॉमफ्रेट, मैकेरल, टूना, सार्डिन, बॉम्बे डक; समुद्री संवर्धन (Mariculture) में मुलेट, भेटकी, पर्ल स्पॉट, झींगा व मोती हेतु सीप (Oysters)।\n- **अंतःस्थली मत्स्यकी व मिश्रित मत्स्य संवर्धन (Composite Fish Culture):** एक ही तालाब में 5-6 देसी व विदेशी मछलियाँ एक साथ पालना:\n  - **कतला (Catla):** जल की ऊपरी सतह से भोजन लेती है।\n  - **रोहू (Rohu):** तालाब के मध्य क्षेत्र से भोजन लेती है।\n  - **मृगल (Mrigal) व कॉमन कार्प:** तालाब की तली से भोजन लेती हैं।\n  - **ग्रास कार्प (Grass Carp):** तालाब के खरपतवार खाती है।\n- **समस्या व समाधान:** इनमें से कई मछलियाँ केवल वर्षा ऋतु में ही जनन करती हैं, जिससे शुद्ध मछली बीज (डिंभ) मिलना कठिन होता है। समाधान: **हार्मोनल उत्तेजना (Hormonal Stimulation)** द्वारा तालाब में ही शुद्ध बीज तैयार करना।\n\n### मधुमक्खी पालन (Bee-Keeping / Apiculture)\n- कम निवेश में किसानों को अतिरिक्त आय — **शहद** और **मोम (Wax — औषधि निर्माण में उपयोगी)** दोनों मिलते हैं।\n- **प्रजातियाँ:** भारतीय मक्खी (*Apis cerana indica*), शैल मक्खी (*Apis dorsata*), लिटिल मक्खी (*Apis florae*), तथा व्यावसायिक रूप से सर्वश्रेष्ठ **इटालियन मधुमक्खी (*Apis mellifera*)**।\n- **इटालियन मक्खी के 4 गुण:** (1) अधिक शहद संग्रह क्षमता, (2) कम डंक मारना, (3) निर्धारित छत्ते में लंबे समय तक रहना, (4) तीव्र प्रजनन दर।\n- **चरागाह (Pasturage):** मधुमक्खियों को मधु व पराग के लिए उपलब्ध फूलों की किस्म व मात्रा — यही शहद के **स्वाद और गुणवत्ता** को तय करती है (जैसे मुज़फ़्फ़रपुर का लीची शहद!)।",
    "concept_md_en": "### Fish Production & Composite Fish Culture\n- **Marine Fisheries:** Pomphret, mackerel, tuna, sardines, Bombay duck; mariculture raises mullets, bhetki, pearl spots, prawns, and pearl oysters.\n- **Composite Fish Culture:** Rearing 5-6 compatible species in one pond without food competition:\n  - **Catla:** Surface feeder.\n  - **Rohu:** Middle-zone feeder.\n  - **Mrigal & Common Carp:** Bottom feeders.\n  - **Grass Carp:** Feeds on aquatic weeds.\n- **Challenge & Fix:** Many breed only during monsoon, causing mixed/impure fish seed. Solved by **hormonal stimulation** to breed pure fish seed in ponds.\n\n### Bee-Keeping (Apiculture)\n- Low-investment income yielding **honey** and **beeswax** (used in medicines).\n- **Species:** Indian bee (*Apis cerana indica*), rock bee (*Apis dorsata*), little bee (*Apis florae*), and commercial **Italian bee (*Apis mellifera*)**.\n- **4 Merits of Italian Bee:** High honey yield, stings less, stays long in given beehive, breeds rapidly.\n- **Pasturage:** Flowers available for nectar and pollen collection — determines the **taste and quality** of honey (like Bihar famous Muzaffarpur litchi honey!).",
    "exam_tip_hi": "BSEB ऑब्जेक्टिव के दो सुपर-हिट सवाल: (1) व्यावसायिक शहद उत्पादन के लिए सर्वोत्तम मधुमक्खी = **इटालियन मक्खी (*Apis mellifera*)**; (2) शहद का स्वाद किस पर निर्भर करता है = **चरागाह (Pasturage — उपलब्ध फूलों)** पर!",
    "exam_tip_en": "Two super-hit BSEB MCQs: Best commercial honeybee = **Italian bee (*Apis mellifera*)**; honey taste depends on **Pasturage (available flowers)**!",
    "glossary_terms": [
      {
        "term_hi": "चरागाह (मधुमक्खी)",
        "term_en": "Pasturage",
        "pronunciation_hi": "पाश्चरेज",
        "definition_hi": "मधुमक्खियों के मधु व पराग एकत्रित करने हेतु आसपास उपलब्ध फूलों की किस्म व पर्याप्तता।",
        "definition_en": "Availability and variety of flowers around beehives for nectar and pollen collection."
      },
      {
        "term_hi": "मिश्रित मत्स्य संवर्धन",
        "term_en": "Composite Fish Culture",
        "pronunciation_hi": "कंपोज़िट फिश कल्चर",
        "definition_hi": "एक ही तालाब में भिन्न भोजन स्तरों वाली 5-6 मछली प्रजातियों (कतला, रोहू, मृगल आदि) को साथ पालना।",
        "definition_en": "Rearing 5-6 fish species with distinct feeding zones (Catla, Rohu, Mrigal, etc.) in the same pond."
      }
    ],
    "quick_check": {
      "q_hi": "मिश्रित मत्स्य संवर्धन में कतला, रोहू और मृगल तालाब के किन स्तरों से भोजन ग्रहण करती हैं?",
      "q_en": "From which pond zones do Catla, Rohu, and Mrigal feed in composite fish culture?",
      "answer_hi": "**कतला** ऊपरी सतह से, **रोहू** मध्य क्षेत्र से, और **मृगल** तली से भोजन ग्रहण करती है।",
      "answer_en": "**Catla** at surface, **Rohu** in middle zone, and **Mrigal** at the bottom."
    }
  },
  {
    "id": "sci9-12-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (NCERT/SCERT बिहार) के संपूर्ण अभ्यास प्रश्नोत्तर",
    "heading_en": "5. Complete NCERT / SCERT Bihar Textbook Exercise Solutions",
    "analogy_hi": "अध्याय 12 के पाठ्यपुस्तक अभ्यास में दिए गए सभी 9 प्रमुख प्रश्नों (फसल उत्पादन विधि, खाद-उर्वरक, अंतराफसलीकरण-फसल चक्र, आनुवंशिक फेरबदल, भंडारण क्षति, पशुपालन, मत्स्य व मधुमक्खी पालन) के सटीक परीक्षा-योग्य उत्तर नीचे संकलित हैं।",
    "analogy_en": "All 9 NCERT/SCERT Chapter 12 textbook exercise questions — crop methods, manure/fertilizer, inter-cropping/rotation, GM crops, storage loss, livestock, fisheries & apiculture — are answered crisply below.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "पाठ्यपुस्तक अभ्यास प्रश्नोत्तर का त्वरित सार (Q1-Q9)",
      "title_en": "Quick Summary of Textbook Exercise Q&A (Q1-Q9)",
      "caption_hi": "हर प्रश्न का मुख्य बिंदु तुरंत दोहराएँ।",
      "caption_en": "Revise the core takeaway of each textbook exercise instantly.",
      "headers_hi": [
        "अभ्यास प्रश्न",
        "मुख्य वैज्ञानिक उत्तर बिंदु"
      ],
      "headers_en": [
        "Exercise Q",
        "Core Scientific Answer Points"
      ],
      "rows": [
        {
          "cells_hi": [
            "Q1: अधिक उत्पादन की एक फसल विधि",
            "संकरण (Hybridisation) + अंतराफसलीकरण + फसल चक्र से भूमि की उर्वरता व उपज दोनों बढ़ती हैं।"
          ],
          "cells_en": [
            "Q1: One crop production method for high yield",
            "Hybridisation + inter-cropping + crop rotation boost yield while maintaining fertility."
          ]
        },
        {
          "cells_hi": [
            "Q2: खेतों में खाद व उर्वरक का उपयोग क्यों?",
            "मृदा में समाप्त हुए N, P, K आदि पोषकों की पूर्ति, ह्यूमस वृद्धि व स्वस्थ पौध विकास हेतु।"
          ],
          "cells_en": [
            "Q2: Why use manure and fertilizers?",
            "Replenishes depleted soil nutrients (N, P, K), adds humus, and promotes healthy growth."
          ]
        },
        {
          "cells_hi": [
            "Q3: अंतराफसलीकरण व फसल चक्र के लाभ",
            "पोषकों का अधिकतम उपयोग, पीड़क-रोग प्रसार पर रोक, और एक ही भूमि से वर्ष में कई फसलें।"
          ],
          "cells_en": [
            "Q3: Benefits of inter-cropping & crop rotation",
            "Maximal nutrient utilisation, pest/disease containment, and multiple harvests per year."
          ]
        },
        {
          "cells_hi": [
            "Q4: आनुवंशिक फेरबदल (GM) क्या व कैसे उपयोगी?",
            "वांछित गुण वाले जीन को फसल में प्रविष्ट कराना — इससे उच्च उपज, रोग-सूखा प्रतिरोध मिलता है।"
          ],
          "cells_en": [
            "Q4: Genetic manipulation & its usefulness",
            "Introducing desired genes into crops for higher yield, pest resistance, and drought tolerance."
          ]
        },
        {
          "cells_hi": [
            "Q5: भंडार गृहों में अनाज की हानि कैसे होती है?",
            "जैविक कारक (कीट, चूहे, कवक, जीवाणु) व अजैविक कारक (अनुचित नमी व तापमान) से।"
          ],
          "cells_en": [
            "Q5: How do storage grain losses occur?",
            "Due to biotic factors (insects, rodents, fungi, bacteria) and abiotic factors (moisture, temp)."
          ]
        },
        {
          "cells_hi": [
            "Q7-Q9: पशुपालन, कुक्कुट-मत्स्य-मधुमक्खी की समानता",
            "अच्छी नस्ल चयन, संतुलित आहार, स्वच्छ आवास व रोग नियंत्रण — सभी में सामान्य प्रबंधन अभ्यास हैं।"
          ],
          "cells_en": [
            "Q7-Q9: Common thread across cattle, poultry, fish & bees",
            "Good breed selection, balanced nutrition, clean shelter, and disease control across all."
          ]
        }
      ]
    },
    "concept_md_hi": "### प्रमुख अभ्यास प्रश्नों के पूर्ण उत्तर\n\n**प्रश्न 6 (किसानों के लिए पशुपालन प्रणालियाँ कैसे लाभदायक हैं?):**\n1. उन्नत संकर नस्लों से दूध, मांस और अंडों का उत्पादन बढ़ता है।\n2. कृषि कार्यों (जुताई, सिंचाई, बोझा ढोना) हेतु स्वस्थ भारवाही पशु मिलते हैं।\n3. गोबर से जैविक खाद (कंपोस्ट/वर्मीकंपोस्ट) व बायोगैस प्राप्त होती है।\n\n**प्रश्न 8 (उत्पादन बढ़ाने हेतु कुक्कुट, मत्स्य व मधुमक्खी पालन में क्या समानताएँ हैं?):**\nतीनों में (1) उच्च उत्पादन वाली उन्नत किस्मों का चयन, (2) संतुलित व पोषक आहार/चरागाह, (3) स्वच्छ व सुरक्षित आवास/तालाब, तथा (4) परजीवी व रोगों से समय पर टीकाकरण व बचाव समान प्रबंधन सिद्धांत हैं।\n\n**प्रश्न 9 (प्रग्रहण मत्स्यन, मेरीकल्चर तथा जल संवर्धन में अंतर):**\n- **प्रग्रहण मत्स्यन (Capture Fishing):** प्राकृतिक जल स्रोतों (नदी, समुद्र, तालाब) से सीधे मछली पकड़ना।\n- **मेरीकल्चर (Mariculture):** समुद्री जल में आर्थिक महत्त्व की मछलियों (मुलेट, भेटकी, झींगा, मोती सीप) का संवर्धन।\n- **जल संवर्धन (Aquaculture):** ताजे व समुद्री दोनों जलों में मछली व अन्य जलीय जीवों का वैज्ञानिक पालन।",
    "concept_md_en": "### Detailed Textbook Exercise Answers\n\n**Q6 (How Animal Husbandry Benefits Farmers):**\n1. Higher milk, egg, and meat yields from improved crossbreeds.\n2. Stronger draught animals for ploughing and transport.\n3. Organic manure (compost/vermicompost) and biogas from animal dung.\n\n**Q8 (Common Management Across Poultry, Fisheries & Apiculture):**\nAll three rely on (1) superior breed selection, (2) proper nutrition/pasturage, (3) hygienic shelter/ponds, and (4) timely vaccination/disease prevention.\n\n**Q9 (Capture Fishing vs Mariculture vs Aquaculture):**\n- **Capture Fishing:** Catching fish directly from natural waters.\n- **Mariculture:** Culturing marine fish, prawns, and oysters in seawater.\n- **Aquaculture:** Scientific farming of aquatic organisms in both fresh and marine water.",
    "exam_tip_hi": "प्रश्न 9 (प्रग्रहण मत्स्यन, मेरीकल्चर और जल संवर्धन का अंतर) सीधे 2-अंकीय या 5-अंकीय प्रश्न में आता है — तीनों की एक-एक लाइन की स्पष्ट परिभाषा लिखें!",
    "exam_tip_en": "Q9 (Capture fishing vs Mariculture vs Aquaculture) is a classic 2M/5M question — write one crisp line defining each!",
    "glossary_terms": [
      {
        "term_hi": "प्रग्रहण मत्स्यन",
        "term_en": "Capture Fishing",
        "pronunciation_hi": "कैप्चर फिशिंग",
        "definition_hi": "प्राकृतिक जल स्रोतों (समुद्र, नदी, झील) से सीधे मछलियाँ पकड़ने की विधि।",
        "definition_en": "Obtaining fish directly from natural water resources like rivers and seas."
      },
      {
        "term_hi": "मेरीकल्चर",
        "term_en": "Mariculture",
        "pronunciation_hi": "मेरीकल्चर",
        "definition_hi": "समुद्री जल में आर्थिक महत्त्व की मछलियों, झींगा और मोती सीप का वैज्ञानिक संवर्धन।",
        "definition_en": "Scientific culturing of marine fish, prawns, and pearl oysters in seawater."
      }
    ],
    "quick_check": {
      "q_hi": "अनाज भंडारण को नुकसान पहुँचाने वाले दो जैविक और दो अजैविक कारक बताएँ।",
      "q_en": "Name two biotic and two abiotic factors that cause grain storage losses.",
      "answer_hi": "जैविक: **कीट व चूहे (या कवक)**; अजैविक: **अधिक नमी व अनुचित तापमान**।",
      "answer_en": "Biotic: **insects & rodents (or fungi)**; Abiotic: **excess moisture & improper temperature**."
    }
  },
  {
    "id": "sci9-12-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड कक्षा 9 वार्षिक परीक्षा प्रश्न बैंक एवं मॉडल प्रश्नोत्तर",
    "heading_en": "6. BSEB Class 9 Annual Exam Question Bank & Model Solutions",
    "analogy_hi": "बिहार कृषि-प्रधान राज्य है, इसलिए BSEB कक्षा 9 विज्ञान में इस अध्याय से खरीफ-रबी, खाद-उर्वरक, मिश्रित मत्स्य संवर्धन और इटालियन मधुमक्खी पर हर वर्ष सीधे व आसान अंक दिलाने वाले प्रश्न आते हैं।",
    "analogy_en": "Given Bihar rich agricultural economy, BSEB Class 9 Science consistently features high-scoring questions on Kharif-Rabi, manure vs fertilizer, composite fish culture, and Italian bees.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB कक्षा 9 — अध्याय 12 के उच्च-प्रायिकता वाले तथ्य",
      "title_en": "BSEB Class 9 — Chapter 12 High-Probability Facts",
      "caption_hi": "सीधे OMR और लघु उत्तरीय अंक सुनिश्चित करने वाला संक्षिप्त सार।",
      "caption_en": "Compact summary guaranteeing direct OMR and short-answer marks.",
      "headers_hi": [
        "विषय",
        "सटीक वैज्ञानिक नाम / उदाहरण",
        "मुख्य उपयोग / विशेषता"
      ],
      "headers_en": [
        "Topic",
        "Exact Scientific Name / Example",
        "Core Use / Feature"
      ],
      "rows": [
        {
          "cells_hi": [
            "गाय व भैंस",
            "Bos indicus (गाय), Bos bubalis (भैंस)",
            "दुधारू व भारवाही पशु; जर्सी × साहीवाल संकरण"
          ],
          "cells_en": [
            "Cow & Buffalo",
            "Bos indicus (Cow), Bos bubalis (Buffalo)",
            "Milch & draught cattle; Jersey × Sahiwal cross"
          ]
        },
        {
          "cells_hi": [
            "कुक्कुट संकरण",
            "असील (देसी) × लेगहॉर्न (विदेशी)",
            "लेयर (अंडे), ब्रायलर (मांस — विटामिन A व K समृद्ध आहार)"
          ],
          "cells_en": [
            "Poultry Cross",
            "Aseel (Indian) × Leghorn (Exotic)",
            "Layers (eggs), Broilers (meat — vitamin A & K rich feed)"
          ]
        },
        {
          "cells_hi": [
            "मिश्रित मछली पालन",
            "कतला (सतह), रोहू (मध्य), मृगल (तल), ग्रास कार्प (खरपतवार)",
            "हार्मोनल उत्तेजना से शुद्ध मछली बीज उत्पादन"
          ],
          "cells_en": [
            "Composite Fish",
            "Catla (surface), Rohu (mid), Mrigal (bottom), Grass Carp (weeds)",
            "Hormonal stimulation ensures pure fish seed"
          ]
        },
        {
          "cells_hi": [
            "मधुमक्खी पालन",
            "Apis mellifera (इटालियन मधुमक्खी)",
            "अधिक शहद, कम डंक, छत्ते में स्थिरता; स्वाद चरागाह पर निर्भर"
          ],
          "cells_en": [
            "Bee-keeping",
            "Apis mellifera (Italian honeybee)",
            "High honey yield, docile, stays in hive; taste depends on pasturage"
          ]
        }
      ]
    },
    "concept_md_hi": "### मॉडल प्रश्नोत्तर (BSEB वार्षिक परीक्षा पैटर्न)\n\n**1. (2 अंक) हरी खाद (Green Manure) क्या है? यह मिट्टी के लिए क्यों लाभदायक है?**\nउत्तर: मुख्य फसल बोने से पहले खेत में **सनई या ग्वार** जैसे पौधे उगाकर उन पर हल चलाकर मिट्टी में दबा देने से वे सड़कर **हरी खाद** बन जाते हैं। यह मिट्टी को **नाइट्रोजन व फॉस्फोरस** तथा ह्यूमस से समृद्ध बनाती है।\n\n**2. (2 अंक) मिश्रित फसल और अंतराफसलीकरण में दो अंतर लिखें।**\nउत्तर: (i) मिश्रित फसल में बीजों को बिना किसी पंक्ति-क्रम के मिलाकर बोया जाता है (गेहूँ + चना), जबकि अंतराफसलीकरण में निश्चित एकांतर पंक्तियों में बोया जाता है (सोयाबीन + मक्का)। (ii) अंतराफसलीकरण में अलग-अलग उर्वरक डालना और कटाई करना अधिक आसान होता है।\n\n**3. (5 अंक) मिश्रित मत्स्य संवर्धन क्या है? इसमें प्रयुक्त मछलियों के भोजन स्तर, लाभ तथा इसकी मुख्य समस्या का समाधान लिखें।**\nउत्तर: एक ही तालाब में कतला (सतह), रोहू (मध्य), मृगल व कॉमन कार्प (तल), और ग्रास कार्प (खरपतवार) को साथ पालने से तालाब के हर भाग के भोजन का उपयोग होता है और उत्पादन कई गुना बढ़ता है। मुख्य समस्या मानसून में मिश्रित बीज की थी, जिसे **हार्मोनल उत्तेजना** से हल किया गया।",
    "concept_md_en": "### Model Q&A (BSEB Annual Exam Pattern)\n\n**1. (2 Marks) What is green manure and why is it beneficial?**\nAnswer: Ploughing young **sun hemp or guar** into the soil before sowing the main crop converts them into **green manure**, enriching soil with **nitrogen, phosphorus**, and humus.\n\n**2. (2 Marks) Write two differences between Mixed Cropping and Inter-cropping.**\nAnswer: (i) Mixed cropping has no row pattern (wheat + gram), while inter-cropping follows definite alternating rows (soybean + maize). (ii) Inter-cropping allows separate fertilising and harvesting while preventing pest spread.\n\n**3. (5 Marks) Explain Composite Fish Culture, its feeding zones, merits, and solution to its seed problem.**\nAnswer: Rearing Catla (surface), Rohu (middle), Mrigal & Common Carp (bottom), and Grass Carp (weeds) together uses all pond food without competition. The seasonal pure-seed challenge is overcome by **hormonal stimulation**.",
    "exam_tip_hi": "जैविक खेती (Organic Farming) पर संक्षिप्त टिप्पणी भी पूछी जा सकती है — इसमें रासायनिक उर्वरक/कीटनाशक के शून्य या न्यूनतम प्रयोग तथा जैविक खाद, नीम पत्तियों व फसल चक्र के उपयोग का उल्लेख करें।",
    "exam_tip_en": "For short notes on Organic Farming, highlight minimal/zero chemical inputs, reliance on manure/vermicompost, neem-leaf bio-pesticides, and crop rotation.",
    "glossary_terms": [
      {
        "term_hi": "जैविक खेती",
        "term_en": "Organic Farming",
        "pronunciation_hi": "ऑर्गेनिक फार्मिंग",
        "definition_hi": "रासायनिक उर्वरकों व पीड़कनाशियों के न्यूनतम या शून्य उपयोग तथा जैविक खाद व फसल चक्र पर आधारित खेती।",
        "definition_en": "Farming system with minimal/zero synthetic chemicals, using organic manure, bio-pesticides, and crop rotation."
      },
      {
        "term_hi": "हार्मोनल उत्तेजना",
        "term_en": "Hormonal Stimulation",
        "pronunciation_hi": "हार्मोनल स्टिमुलेशन",
        "definition_hi": "तालाब में मछलियों के प्रजनन को प्रेरित कर शुद्ध गुणवत्ता वाले मछली बीज (डिंभ) प्राप्त करने की तकनीक।",
        "definition_en": "Technique of inducing fish breeding in ponds to ensure supply of pure-quality fish seed."
      }
    ],
    "quick_check": {
      "q_hi": "शहद के अतिरिक्त मधुमक्खी के छत्ते से कौन-सा उपयोगी पदार्थ मिलता है जिसका उपयोग औषधियों में होता है?",
      "q_en": "Besides honey, what valuable substance from beehives is used in medicinal preparations?",
      "answer_hi": "**मोम (Beeswax)**।",
      "answer_en": "**Beeswax**."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "16 Plant Nutrients",
      "fact_hi": "पौधों के 16 आवश्यक पोषक तत्व: 2 हवा से (C, O), 1 जल से (H), 6 वृहत् (N, P, K, Ca, Mg, S) और 7 सूक्ष्म मिट्टी से।",
      "fact_en": "16 essential plant nutrients: 2 from air (C, O), 1 from water (H), 6 macro and 7 micro from soil."
    },
    {
      "tag": "Kharif vs Rabi",
      "fact_hi": "खरीफ (जून-अक्टूबर): धान, मक्का, सोयाबीन; रबी (नवंबर-अप्रैल): गेहूँ, चना, मटर, सरसों।",
      "fact_en": "Kharif (Jun-Oct): paddy, maize, soybean; Rabi (Nov-Apr): wheat, gram, pea, mustard."
    },
    {
      "tag": "Composite Fish",
      "fact_hi": "कतला (सतह), रोहू (मध्य), मृगल व कॉमन कार्प (तल), ग्रास कार्प (खरपतवार)।",
      "fact_en": "Catla (surface), Rohu (middle), Mrigal & Common Carp (bottom), Grass Carp (weeds)."
    },
    {
      "tag": "Italian Bee",
      "fact_hi": "इटालियन मधुमक्खी (Apis mellifera) व्यावसायिक शहद उत्पादन के लिए सर्वश्रेष्ठ मानी जाती है।",
      "fact_en": "Italian honeybee (Apis mellifera) is ideal for commercial honey production."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "धान को रबी फसल और गेहूँ को खरीफ फसल लिख देना।",
      "mistake_en": "Mixing up Paddy as Rabi and Wheat as Kharif.",
      "fix_hi": "याद रखें: बारिश = खरीफ = धान; जाड़ा = रबी = गेहूँ-सरसों।",
      "fix_en": "Monsoon = Kharif = Paddy; Winter = Rabi = Wheat & Mustard."
    },
    {
      "mistake_hi": "मिश्रित फसल (Mixed Cropping) और अंतराफसलीकरण (Inter-cropping) को एक ही बता देना।",
      "mistake_en": "Treating mixed cropping and inter-cropping as identical.",
      "fix_hi": "अंतराफसलीकरण में निश्चित एकांतर पंक्तियाँ (Row pattern) होती हैं, मिश्रित में नहीं।",
      "fix_en": "Inter-cropping uses definite alternating rows; mixed cropping does not."
    },
    {
      "mistake_hi": "ब्रायलर (मांस) और लेयर (अंडे) मुर्गियों को आपस में बदल देना।",
      "mistake_en": "Swapping Broilers (meat) and Layers (eggs).",
      "fix_hi": "याद रखें: Layer = Lay eggs (अंडे देना), Broiler = मांस हेतु।",
      "fix_en": "Remember: Layer = lays eggs; Broiler = raised for meat."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "खरीफ और रबी फसलों में अंतर व उदाहरण",
      "topic_en": "Kharif vs Rabi Crops & Examples",
      "years": [
        "2022",
        "2023",
        "2024"
      ],
      "expected_marks": 2
    },
    {
      "topic_hi": "खाद और उर्वरक में अंतर व वर्मीकंपोस्ट",
      "topic_en": "Manure vs Fertilizers & Vermicompost",
      "years": [
        "2021",
        "2023",
        "2024"
      ],
      "expected_marks": 2
    },
    {
      "topic_hi": "मिश्रित मत्स्य संवर्धन (कतला-रोहू-मृगल)",
      "topic_en": "Composite Fish Culture",
      "years": [
        "2022",
        "2024",
        "2025"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "इटालियन मधुमक्खी व पशुपालन संकरण",
      "topic_en": "Italian Honeybee & Livestock Crossbreeding",
      "years": [
        "2023",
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
  'bseb-9-sci-ch12',
  2,
  'छात्र बिहार की खरीफ व रबी फसलों, 16 पादप पोषकों, खाद-उर्वरक अंतर, फसल चक्र तथा उन्नत पशुपालन, कुक्कुट, मिश्रित मत्स्य व मधुमक्खी पालन की वैज्ञानिक विधियों को समझ सकेंगे।',
  'Students will classify Bihar Kharif & Rabi crops, compare manure vs fertilizers, explain crop rotation, and master cattle, poultry, composite fish, and bee-keeping principles.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "खरीफ-रबी फसलें, 16 पोषक तत्व, खाद-उर्वरक व फसल पैटर्न",
    "phase_en": "Kharif-Rabi Crops, 16 Nutrients, Manure vs Fertilizers & Cropping Patterns",
    "teacher_action_hi": "छात्रों से उनके गाँव में अभी उगी फसलों के नाम पूछकर खरीफ-रबी तालिका बनवाएँ। बोर्ड पर 6 वृहत् व 7 सूक्ष्म पोषक तत्व तथा खाद बनाम उर्वरक का अंतर स्पष्ट करें।",
    "teacher_action_en": "Poll crops currently growing in students villages to build the Kharif-Rabi table. Explain the 6 macro & 7 micro soil nutrients and contrast manure vs fertilizers.",
    "student_check_hi": "पूछें: वर्मीकंपोस्ट किस जीव से बनती है? गाजरघास क्या है? (केंचुआ; खरपतवार)",
    "student_check_en": "Ask: Which organism makes vermicompost? What is Parthenium? (Earthworm; weed)"
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "पशुपालन, कुक्कुट, मिश्रित मत्स्य संवर्धन व मधुमक्खी पालन",
    "phase_en": "Cattle, Poultry, Composite Fish Culture & Apiculture",
    "teacher_action_hi": "बोर्ड पर तालाब के 3 स्तर बनाकर कतला (ऊपर), रोहू (बीच), मृगल (नीचे) दर्शाएँ। बिहार के सुधा डेयरी और मुज़फ़्फ़रपुर लीची शहद से पशुपालन व इटालियन मधुमक्खी जोड़ें।",
    "teacher_action_en": "Sketch the 3-layer pond (Catla, Rohu, Mrigal) on the board. Link cattle farming to Bihar Sudha Dairy and Apis mellifera to Muzaffarpur litchi honey.",
    "student_check_hi": "पूछें: अंडे देने वाली मुर्गी क्या कहलाती है और इटालियन मक्खी का वैज्ञानिक नाम क्या है?",
    "student_check_en": "Ask: What are egg-laying hens called and what is the scientific name of the Italian bee?"
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड सार: खाद्य संसाधनों में सुधार",
    "heading_en": "Blackboard Summary: Improvement in Food Resources",
    "points_hi": [
      "खरीफ (जून-अक्टूबर): धान, मक्का, सोयाबीन | रबी (नवंबर-अप्रैल): गेहूँ, चना, सरसों",
      "16 पोषक: हवा (C,O) + जल (H) + 6 वृहत् (N,P,K,Ca,Mg,S) + 7 सूक्ष्म",
      "खरपतवार: गोखरू, गाजरघास, मोथा | हरी खाद: सनई, ग्वार",
      "गाय (Bos indicus): जर्सी × साहीवाल | कुक्कुट: असील × लेगहॉर्न",
      "मछली: कतला (सतह), रोहू (मध्य), मृगल (तल) | मधुमक्खी: Apis mellifera"
    ],
    "points_en": [
      "Kharif (Jun-Oct): Paddy, maize | Rabi (Nov-Apr): Wheat, gram, mustard",
      "16 Nutrients: Air (C,O) + Water (H) + 6 Macro + 7 Micro",
      "Weeds: Xanthium, Parthenium, Motha | Green Manure: Sun hemp, Guar",
      "Cattle: Jersey × Sahiwal | Poultry: Aseel × Leghorn",
      "Fish: Catla (top), Rohu (mid), Mrigal (bottom) | Bee: Apis mellifera"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "गाँव फसल-कैलेंडर व बीज पहचान प्रदर्शनी (शून्य-लागत गतिविधि)",
    "title_en": "Village Crop Calendar & Seed Identification Showcase (Zero-Cost)",
    "materials_hi": "धान, गेहूँ, चना, सरसों, मक्का के 5-5 दाने (घर से लाए), चार्ट पेपर/कॉपी",
    "materials_en": "5 seeds each of paddy, wheat, gram, mustard, maize, notebook",
    "steps_hi": "छात्रों के समूह बीजों को खरीफ व रबी में वर्गीकृत करें और अपने गाँव के किसी किसान से पूछकर फसल चक्र व अनाज भंडारण में नीम के उपयोग की रिपोर्ट प्रस्तुत करें।",
    "steps_en": "Have student groups classify sample seeds into Kharif vs Rabi and interview a local farmer about crop rotation and neem-leaf grain storage."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "खरीफ व रबी फसलों तथा खाद व उर्वरक में 3-3 अंतर लिखें।",
    "task_en": "Write 3 differences each between Kharif vs Rabi crops and Manure vs Fertilizers."
  },
  {
    "level": "BOARD",
    "task_hi": "मिश्रित मत्स्य संवर्धन का चित्र बनाकर कतला, रोहू और मृगल के भोजन स्तर लिखें।",
    "task_en": "Sketch composite fish culture showing feeding zones of Catla, Rohu, and Mrigal."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "बिहार के किसानों की आय दोगुनी करने में एकीकृत कृषि (फसल चक्र + डेयरी + मधुमक्खी पालन) कैसे मदद कर सकती है? 8-10 पंक्तियों में लिखें।",
    "task_en": "Explain in 8-10 lines how integrated farming (crop rotation + dairy + apiculture) boosts Bihar farmers income."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र मानते हैं कि रासायनिक उर्वरक अधिक डालने से मिट्टी हमेशा उपजाऊ बनी रहेगी।",
    "misconception_en": "Students believe heavier fertilizer application keeps soil fertile forever.",
    "correction_hi": "स्पष्ट करें कि अत्यधिक उर्वरक मिट्टी के सूक्ष्मजीव नष्ट करते हैं और ह्यूमस घटने से मिट्टी बंजर/अम्लीय हो सकती है।",
    "correction_en": "Explain that excess fertilizers harm soil microbes and deplete humus, degrading long-term fertility."
  },
  {
    "misconception_hi": "छात्र सोचते हैं कि एक ही तालाब में 5-6 किस्म की मछलियाँ एक-दूसरे का खाना छीन लेंगी।",
    "misconception_en": "Students think 5-6 fish species in one pond will compete for food.",
    "correction_hi": "तालाब के तीनों स्तरों (सतह, मध्य, तल) और खरपतवार का विभाजन दिखाकर शून्य प्रतिस्पर्धा समझाएँ।",
    "correction_en": "Show how surface, middle, bottom, and weed feeders occupy distinct niches with zero competition."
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
    '10000030-0012-4000-8000-000000000001', 'bseb-9-sci', 'bseb-9-sci-ch12', 'Kharif vs Rabi Crops', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Class 9',
    'खरीफ और रबी फसलों की अवधि व प्रमुख उदाहरण क्या हैं?',
    'What are the seasons and main examples of Kharif and Rabi crops?',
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
  "front_hi": "खरीफ और रबी फसलों का मौसम और 3-3 उदाहरण बताएँ।",
  "front_en": "State the growing season and 3 examples each of Kharif and Rabi crops.",
  "back_hi": "खरीफ (जून-अक्टूबर, वर्षा): धान, मक्का, सोयाबीन, अरहर | रबी (नवंबर-अप्रैल, शीत): गेहूँ, चना, मटर, सरसों।",
  "back_en": "Kharif (Jun-Oct, monsoon): Paddy, maize, soybean, pigeon pea | Rabi (Nov-Apr, winter): Wheat, gram, pea, mustard.",
  "mnemonic_hi": "खरीफ = बारिश (धान); रबी = सर्दी (गेहूँ-सरसों)!",
  "mnemonic_en": "Kharif = Rainy (Paddy); Rabi = Winter (Wheat-Mustard)!"
}$json$::jsonb,
    true
  ),
  (
    '10000030-0012-4000-8000-000000000002', 'bseb-9-sci', 'bseb-9-sci-ch12', 'Livestock & Bee Scientific Names', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Class 9',
    'गाय, भैंस और इटालियन मधुमक्खी के वैज्ञानिक नाम क्या हैं?',
    'What are the scientific names of Indian cow, buffalo, and Italian honeybee?',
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
  "front_hi": "भारतीय गाय, भैंस और व्यावसायिक इटालियन मधुमक्खी के वैज्ञानिक नाम बताएँ।",
  "front_en": "State the scientific names of Indian cow, buffalo, and commercial Italian honeybee.",
  "back_hi": "गाय: Bos indicus  |  भैंस: Bos bubalis  |  इटालियन मधुमक्खी: Apis mellifera।",
  "back_en": "Cow: Bos indicus  |  Buffalo: Bos bubalis  |  Italian honeybee: Apis mellifera.",
  "mnemonic_hi": "इंडीकस (गाय), बुबैलिस (भैंस), मेलीफेरा (इटालियन मधुमक्खी)!",
  "mnemonic_en": "Indicus (cow), Bubalis (buffalo), Mellifera (Italian bee)!"
}$json$::jsonb,
    true
  ),
  (
    '10000030-0012-4000-8000-000000000003', 'bseb-9-sci', 'bseb-9-sci-ch12', 'Agricultural Terms Match', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB Class 9',
    'स्तंभ A की कृषि/पशुपालन इकाइयों को स्तंभ B के सही उदाहरण या कार्य से मिलाएँ:',
    'Match each agricultural/husbandry item in Column A with its exact example or role in Column B:',
    NULL, NULL,
    'कतला सतह से, वर्मीकंपोस्ट केंचुए से और गाजरघास खरपतवार है।',
    'Catla feeds at surface, vermicompost uses earthworms, and Parthenium is a weed.',
    'वर्मीकंपोस्ट (केंचुआ), गाजरघास (खरपतवार), कतला (ऊपरी सतह), इटालियन मक्खी (अधिक शहद)।',
    'Vermicompost (Earthworm), Parthenium (Weed), Catla (Surface feeder), Apis mellifera (High honey yield).',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "सही जोड़े मिलाएँ",
  "instruction_en": "Match each item to its exact agricultural partner",
  "pairs": [
    {
      "id": "a1",
      "left_hi": "वर्मीकंपोस्ट (Vermicompost)",
      "left_en": "Vermicompost",
      "right_hi": "केंचुए द्वारा तैयार खाद",
      "right_en": "Compost made by earthworms"
    },
    {
      "id": "a2",
      "left_hi": "गाजरघास (Parthenium)",
      "left_en": "Parthenium",
      "right_hi": "फसल का खरपतवार (Weed)",
      "right_en": "Crop field weed"
    },
    {
      "id": "a3",
      "left_hi": "कतला मछली (Catla)",
      "left_en": "Catla fish",
      "right_hi": "तालाब की ऊपरी सतह की भोजी",
      "right_en": "Pond surface feeder"
    },
    {
      "id": "a4",
      "left_hi": "Apis mellifera",
      "left_en": "Apis mellifera",
      "right_hi": "इटालियन मधुमक्खी (अधिक शहद)",
      "right_en": "Italian honeybee (high honey yield)"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000030-0012-4000-8000-000000000004', 'bseb-9-sci', 'bseb-9-sci-ch12', 'Composite Fish Pond Zones', 'PRACTICE', 'DIAGRAM_LABEL', 'BOARD', 'BSEB Class 9',
    'मिश्रित मत्स्य संवर्धन तालाब के चित्र में स्तर (1), (2) और (3) की सही मछली पहचानें:',
    'Identify the correct fish species for pond feeding zones (1), (2), and (3):',
    NULL, NULL,
    'ऊपर से नीचे क्रम: कतला -> रोहू -> मृगल/कॉमन कार्प!',
    'Top-to-bottom order: Catla -> Rohu -> Mrigal/Common Carp!',
    '(1) ऊपरी सतह = कतला, (2) मध्य क्षेत्र = रोहू, (3) तली = मृगल व कॉमन कार्प।',
    '(1) Surface = Catla, (2) Middle zone = Rohu, (3) Bottom = Mrigal & Common Carp.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    $json${
  "kind": "DIAGRAM_LABEL",
  "instruction_hi": "तालाब के स्तर 1, 2 और 3 की सही मछली चुनें",
  "instruction_en": "Select the right fish species for zones 1, 2, and 3",
  "diagram": {
    "type": "SVG_DIAGRAM",
    "title_hi": "मिश्रित मत्स्य संवर्धन के भोजन स्तर पहचानें",
    "title_en": "Identify Feeding Zones in Composite Fish Culture",
    "caption_hi": "तालाब के तीन जल स्तरों (1, 2, 3) पर रहने वाली मछलियाँ चिह्नित हैं।",
    "caption_en": "Three pond water layers (1, 2, 3) are marked for fish identification.",
    "viewBox": "0 0 560 230",
    "elements": [
      {
        "kind": "rect",
        "x": 60,
        "y": 25,
        "width": 440,
        "height": 60,
        "fill": "#DBEAFE",
        "stroke": "#3B82F6",
        "strokeWidth": 1.5
      },
      {
        "kind": "rect",
        "x": 60,
        "y": 85,
        "width": 440,
        "height": 60,
        "fill": "#BFDBFE",
        "stroke": "#2563EB",
        "strokeWidth": 1.5
      },
      {
        "kind": "rect",
        "x": 60,
        "y": 145,
        "width": 440,
        "height": 60,
        "fill": "#93C5FD",
        "stroke": "#1E3A8A",
        "strokeWidth": 1.5
      },
      {
        "kind": "circle",
        "cx": 280,
        "cy": 55,
        "r": 9,
        "fill": "#1E3A8A"
      },
      {
        "kind": "circle",
        "cx": 280,
        "cy": 115,
        "r": 9,
        "fill": "#059669"
      },
      {
        "kind": "circle",
        "cx": 280,
        "cy": 175,
        "r": 9,
        "fill": "#B45309"
      },
      {
        "kind": "label",
        "x": 310,
        "y": 60,
        "text_hi": "(1) ऊपरी सतह",
        "text_en": "(1) Surface",
        "fill": "#1E3A8A",
        "fontSize": 14,
        "anchor": "start",
        "bold": true
      },
      {
        "kind": "label",
        "x": 310,
        "y": 120,
        "text_hi": "(2) मध्य क्षेत्र",
        "text_en": "(2) Middle Zone",
        "fill": "#065F46",
        "fontSize": 14,
        "anchor": "start",
        "bold": true
      },
      {
        "kind": "label",
        "x": 310,
        "y": 180,
        "text_hi": "(3) तली (तलहटी)",
        "text_en": "(3) Pond Bottom",
        "fill": "#7C2D12",
        "fontSize": 14,
        "anchor": "start",
        "bold": true
      }
    ]
  },
  "hotspots": [
    {
      "id": "h1",
      "x": 280,
      "y": 55,
      "label_code": "1",
      "answer_hi": "कतला (Catla)",
      "answer_en": "Catla",
      "options_hi": [
        "कतला (Catla)",
        "रोहू (Rohu)",
        "मृगल व कॉमन कार्प (Mrigal)"
      ],
      "options_en": [
        "Catla",
        "Rohu",
        "Mrigal & Common Carp"
      ]
    },
    {
      "id": "h2",
      "x": 280,
      "y": 115,
      "label_code": "2",
      "answer_hi": "रोहू (Rohu)",
      "answer_en": "Rohu",
      "options_hi": [
        "कतला (Catla)",
        "रोहू (Rohu)",
        "मृगल व कॉमन कार्प (Mrigal)"
      ],
      "options_en": [
        "Catla",
        "Rohu",
        "Mrigal & Common Carp"
      ]
    },
    {
      "id": "h3",
      "x": 280,
      "y": 175,
      "label_code": "3",
      "answer_hi": "मृगल व कॉमन कार्प (Mrigal)",
      "answer_en": "Mrigal & Common Carp",
      "options_hi": [
        "कतला (Catla)",
        "रोहू (Rohu)",
        "मृगल व कॉमन कार्प (Mrigal)"
      ],
      "options_en": [
        "Catla",
        "Rohu",
        "Mrigal & Common Carp"
      ]
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000030-0012-4000-8000-000000000005', 'bseb-9-sci', 'bseb-9-sci-ch12', 'Honey Quality & Pasturage', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB Class 9',
    'शहद की गुणवत्ता और स्वाद के निर्धारक कारक पर सही वाक्य बनाएँ:',
    'Assemble the exact statement explaining what determines honey quality and taste:',
    NULL, NULL,
    'शहद का स्वाद मधुमक्खियों के लिए उपलब्ध किन चीज़ों (चरागाह) पर निर्भर करता है?',
    'Honey flavour depends on the availability of what (pasturage) for bees?',
    'शहद की गुणवत्ता और स्वाद मधुमक्खियों को उपलब्ध चरागाह अर्थात फूलों की किस्म पर निर्भर करते हैं।',
    'The quality and taste of honey depend on the pasturage (flowers) available to bees.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "शब्दों को सही क्रम में जोड़कर वैज्ञानिक तथ्य बनाएँ:",
  "prompt_en": "Order the tokens to form the scientific fact:",
  "grammar_formula": "Honey taste & quality -> Depend on Pasturage (flowers)",
  "tokens": [
    "शहद",
    "का",
    "स्वाद",
    "और",
    "गुणवत्ता",
    "उपलब्ध",
    "चरागाह",
    "यानी",
    "फूलों",
    "पर",
    "निर्भर",
    "करते",
    "हैं"
  ],
  "distractors": [
    "मिट्टी",
    "उर्वरक",
    "तालाब"
  ],
  "correct_sentence": "शहद का स्वाद और गुणवत्ता उपलब्ध चरागाह यानी फूलों पर निर्भर करते हैं",
  "pronunciation_hi": "शहद का स्वाद और गुणवत्ता उपलब्ध चरागाह यानी फूलों पर निर्भर करते हैं"
}$json$::jsonb,
    true
  ),
  (
    '10000030-0012-4000-8000-000000000006', 'bseb-9-sci', 'bseb-9-sci-ch12', 'Sustainable Soil Fertility Lab', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB Class 9',
    'बिहार कृषि परिदृश्य: समस्तीपुर के एक किसान ने लगातार पाँच वर्षों तक केवल यूरिया डालकर गेहूँ-धान उगाया जिससे मिट्टी कठोर और कम उपजाऊ हो गई। मिट्टी को पुनः जीवंत व उपजाऊ बनाने का सर्वोत्तम वैज्ञानिक उपाय क्या है?',
    'Bihar Farm Scenario: After 5 years of continuous rice-wheat farming using only urea, a Samastipur farmer notices hard, less fertile soil. What is the best scientific remedy?',
    NULL, NULL,
    'ह्यूमस बढ़ाने और प्राकृतिक नाइट्रोजन स्थिरीकरण के लिए क्या अपनाना चाहिए?',
    'What restores organic humus and natural nitrogen fixation?',
    'वर्मीकंपोस्ट/हरी खाद (सनई-ढैंचा) का प्रयोग तथा दलहनी फसलों (चना/मूँग) के साथ फसल चक्र अपनाने से मिट्टी में ह्यूमस, सूक्ष्मजीव और नाइट्रोजन पुनः लौट आते हैं।',
    'Adding vermicompost/green manure and rotating with legumes (gram/moong) restores humus, microbes, and natural nitrogen.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "RIBBON_DETECTIVE",
  "scene_title_hi": "मृदा उर्वरता पुनरुद्धार प्रयोगशाला",
  "scene_title_en": "Soil Fertility Restoration Lab",
  "prompt_hi": "किसान के लिए सबसे टिकाऊ व वैज्ञानिक सलाह चुनें:",
  "prompt_en": "Select the most sustainable scientific recommendation:",
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "रासायनिक यूरिया की मात्रा तीन गुनी कर दें",
      "label_en": "Triple the dose of chemical urea immediately"
    },
    {
      "id": "c2",
      "icon": "Search",
      "label_hi": "वर्मीकंपोस्ट/हरी खाद डालें और दलहनी फसलों (चना/मूँग) के साथ फसल चक्र अपनाएँ",
      "label_en": "Apply vermicompost/green manure and rotate with legumes (gram/moong)"
    },
    {
      "id": "c3",
      "icon": "Sparkles",
      "label_hi": "खेत में खरपतवार गाजरघास उगने दें",
      "label_en": "Allow Parthenium weeds to grow across the field"
    },
    {
      "id": "c4",
      "icon": "List",
      "label_hi": "सिंचाई पूरी तरह बंद कर दें",
      "label_en": "Stop irrigating the field altogether"
    }
  ],
  "correct_choice_id": "c2"
}$json$::jsonb,
    true
  ),
  (
    '10000030-0012-4000-8000-000000000007', 'bseb-9-sci', 'bseb-9-sci-ch12', 'Kharif Crop Identification', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    'निम्नलिखित में से कौन-सी एक खरीफ फसल (वर्षा ऋतु की फसल) है?',
    'Which of the following is a Kharif (monsoon season) crop?',
    $json$[{"key":"A","text_hi":"धान (Paddy)","text_en":"Paddy"},{"key":"B","text_hi":"गेहूँ (Wheat)","text_en":"Wheat"},{"key":"C","text_hi":"चना (Gram)","text_en":"Gram"},{"key":"D","text_hi":"सरसों (Mustard)","text_en":"Mustard"}]$json$::jsonb, 'A',
    'जून से अक्टूबर के बीच वर्षा ऋतु में बोई जाने वाली मुख्य फसल।',
    'Major crop sown during the June-October rainy season.',
    'धान, मक्का, सोयाबीन व अरहर खरीफ फसलें हैं, जबकि गेहूँ, चना व सरसों रबी फसलें हैं।',
    'Paddy, maize, soybean, and pigeon pea are Kharif crops; wheat, gram, and mustard are Rabi crops.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000030-0012-4000-8000-000000000008', 'bseb-9-sci', 'bseb-9-sci-ch12', 'Total Essential Plant Nutrients', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'पौधों की स्वस्थ वृद्धि के लिए कुल कितने पोषक तत्व आवश्यक होते हैं?',
    'How many total essential nutrients are required for healthy plant growth?',
    $json$[{"key":"A","text_hi":"6","text_en":"6"},{"key":"B","text_hi":"16","text_en":"16"},{"key":"C","text_hi":"13","text_en":"13"},{"key":"D","text_hi":"24","text_en":"24"}]$json$::jsonb, 'B',
    'हवा से $2$, जल से $1$ और मिट्टी से $13$ (कुल जोड़ करें)।',
    'Sum $2$ from air, $1$ from water, and $13$ from soil.',
    'कुल $16$ पोषक तत्व आवश्यक हैं: हवा से C, O; जल से H; मिट्टी से 6 वृहत् व 7 सूक्ष्म पोषक।',
    'Plants need $16$ essential nutrients in total: C, O (air), H (water), 6 macro & 7 micro (soil).',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000030-0012-4000-8000-000000000009', 'bseb-9-sci', 'bseb-9-sci-ch12', 'Vermicompost Organism', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2022',
    'वर्मीकंपोस्ट (Vermicompost) बनाने में किस जीव का उपयोग किया जाता है?',
    'Which organism is used in preparing Vermicompost?',
    $json$[{"key":"A","text_hi":"मधुमक्खी","text_en":"Honeybee"},{"key":"B","text_hi":"रेशम कीट","text_en":"Silkworm"},{"key":"C","text_hi":"केंचुआ (Earthworm)","text_en":"Earthworm"},{"key":"D","text_hi":"टिड्डा","text_en":"Locust"}]$json$::jsonb, 'C',
    'इसे "किसान का मित्र" भी कहा जाता है।',
    'Often called the "farmer friend".',
    'केंचुए जैविक अपशिष्ट को तेज़ी से अपघटित कर पोषक-समृद्ध वर्मीकंपोस्ट बनाते हैं।',
    'Earthworms accelerate organic waste decomposition into nutrient-rich vermicompost.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000030-0012-4000-8000-000000000010', 'bseb-9-sci', 'bseb-9-sci-ch12', 'Italian Honeybee Species', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    'व्यावसायिक स्तर पर अधिक शहद उत्पादन के लिए उपयोग की जाने वाली इटालियन मधुमक्खी का वैज्ञानिक नाम क्या है?',
    'What is the scientific name of the Italian honeybee used for commercial honey production?',
    $json$[{"key":"A","text_hi":"Apis dorsata","text_en":"Apis dorsata"},{"key":"B","text_hi":"Apis florae","text_en":"Apis florae"},{"key":"C","text_hi":"Apis cerana indica","text_en":"Apis cerana indica"},{"key":"D","text_hi":"Apis mellifera","text_en":"Apis mellifera"}]$json$::jsonb, 'D',
    'यह कम डंक मारती है और निर्धारित छत्ते में लंबे समय तक रहती है।',
    'It stings less and stays in a given beehive for long periods.',
    'इटालियन मधुमक्खी *Apis mellifera* उच्च शहद संग्रह व तीव्र प्रजनन के लिए प्रसिद्ध है।',
    '*Apis mellifera* (Italian bee) yields abundant honey, stings less, and breeds rapidly.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000030-0012-4000-8000-000000000011', 'bseb-9-sci', 'bseb-9-sci-ch12', 'Surface Feeder Fish', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2023',
    'मिश्रित मत्स्य संवर्धन में निम्नलिखित में से कौन-सी मछली तालाब की ऊपरी सतह से भोजन लेती है?',
    'In composite fish culture, which fish feeds at the surface of the pond?',
    $json$[{"key":"A","text_hi":"कतला (Catla)","text_en":"Catla"},{"key":"B","text_hi":"रोहू (Rohu)","text_en":"Rohu"},{"key":"C","text_hi":"मृगल (Mrigal)","text_en":"Mrigal"},{"key":"D","text_hi":"कॉमन कार्प (Common Carp)","text_en":"Common Carp"}]$json$::jsonb, 'A',
    'रोहू मध्य क्षेत्र से और मृगल तल से भोजन लेती है।',
    'Rohu feeds in the middle zone and Mrigal at the bottom.',
    'कतला सतह से, रोहू मध्य क्षेत्र से, तथा मृगल व कॉमन कार्प तली से भोजन ग्रहण करती हैं।',
    'Catla is a surface feeder, Rohu feeds in the middle zone, and Mrigal/Common Carp feed at the bottom.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000030-0012-4000-8000-000000000012', 'bseb-9-sci', 'bseb-9-sci-ch12', 'Poultry Crossbreeding', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2023',
    'कुक्कुट (मुर्गी) पालन में उन्नत किस्म के लिए किन दो नस्लों का संकरण कराया जाता है?',
    'Which two poultry breeds are crossbred to develop improved varieties?',
    $json$[{"key":"A","text_hi":"जर्सी और साहीवाल","text_en":"Jersey and Sahiwal"},{"key":"B","text_hi":"असील (देसी) और लेगहॉर्न (विदेशी)","text_en":"Aseel (Indian) and Leghorn (Exotic)"},{"key":"C","text_hi":"कतला और रोहू","text_en":"Catla and Rohu"},{"key":"D","text_hi":"ब्राउन स्विस और रेड सिंधी","text_en":"Brown Swiss and Red Sindhi"}]$json$::jsonb, 'B',
    'इनमें से एक भारतीय लड़ाकू/सहनशील मुर्गी नस्ल है और दूसरी विदेशी अंडा उत्पादक नस्ल।',
    'Combines an indigenous hardy Indian breed with an exotic high-egg breed.',
    'भारतीय असील और विदेशी लेगहॉर्न के संकरण से उन्नत कुक्कुट किस्में विकसित की जाती हैं।',
    'Crossing Indian Aseel with exotic Leghorn yields improved poultry varieties.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000030-0012-4000-8000-000000000013', 'bseb-9-sci', 'bseb-9-sci-ch12', 'Weed Example', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2025',
    'निम्नलिखित में से कौन-सा समूह कृषि फसलों के प्रमुख खरपतवारों (Weeds) का है?',
    'Which group consists entirely of common crop weeds?',
    $json$[{"key":"A","text_hi":"सनई, ग्वार, ढैंचा","text_en":"Sun hemp, guar, dhaincha"},{"key":"B","text_hi":"चना, मटर, अरहर","text_en":"Gram, pea, pigeon pea"},{"key":"C","text_hi":"गोखरू (Xanthium), गाजरघास (Parthenium), मोथा","text_en":"Xanthium, Parthenium, Cyperinus rotundus"},{"key":"D","text_hi":"सरसों, अलसी, तिल","text_en":"Mustard, linseed, sesame"}]$json$::jsonb, 'C',
    'वे अवांछित पौधे जो मुख्य फसल के पोषक व प्रकाश छीन लेते हैं।',
    'Unwanted wild plants competing with crops for nutrients and light.',
    'गोखरू, गाजरघास और मोथा खेतों के प्रमुख खरपतवार हैं, जबकि सनई व ग्वार हरी खाद हैं।',
    'Xanthium, Parthenium, and Cyperinus rotundus are major weeds, while sun hemp and guar are green manure.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000030-0012-4000-8000-000000000014', 'bseb-9-sci', 'bseb-9-sci-ch12', 'Soil Macronutrients', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2024',
    'निम्नलिखित में से कौन-सा तत्व पौधों के लिए सूक्ष्म पोषक (Micronutrient) है, वृहत् पोषक नहीं?',
    'Which of the following elements is a plant micronutrient rather than a macronutrient?',
    $json$[{"key":"A","text_hi":"नाइट्रोजन (N)","text_en":"Nitrogen (N)"},{"key":"B","text_hi":"फॉस्फोरस (P)","text_en":"Phosphorus (P)"},{"key":"C","text_hi":"पोटैशियम (K)","text_en":"Potassium (K)"},{"key":"D","text_hi":"जिंक (Zn)","text_en":"Zinc (Zn)"}]$json$::jsonb, 'D',
    'N, P, K, Ca, Mg, S छह वृहत् पोषक हैं।',
    'N, P, K, Ca, Mg, S are the six macronutrients.',
    'जिंक (Zn) मिट्टी से मिलने वाले 7 सूक्ष्म पोषकों (Fe, Mn, B, Zn, Cu, Mo, Cl) में शामिल है।',
    'Zinc (Zn) belongs to the 7 micronutrients (Fe, Mn, B, Zn, Cu, Mo, Cl).',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000030-0012-4000-8000-000000000015', 'bseb-9-sci', 'bseb-9-sci-ch12', 'Rabi Crop Example', 'EXAM_ONLY', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'निम्नलिखित में से कौन-सी फसल रबी (शीत ऋतु) की फसल है?',
    'Which of the following is a Rabi (winter season) crop?',
    $json$[{"key":"A","text_hi":"गेहूँ और सरसों","text_en":"Wheat and mustard"},{"key":"B","text_hi":"धान और मक्का","text_en":"Paddy and maize"},{"key":"C","text_hi":"सोयाबीन और कपास","text_en":"Soybean and cotton"},{"key":"D","text_hi":"अरहर और उड़द","text_en":"Pigeon pea and black gram"}]$json$::jsonb, 'A',
    'नवंबर से अप्रैल के बीच ठंड के मौसम में उगाई जाने वाली फसलें।',
    'Crops cultivated in the cool November-April season.',
    'गेहूँ, सरसों, चना, मटर और अलसी प्रमुख रबी फसलें हैं।',
    'Wheat, mustard, gram, pea, and linseed are major Rabi crops.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000030-0012-4000-8000-000000000016', 'bseb-9-sci', 'bseb-9-sci-ch12', 'Cattle Scientific Name', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Class 9',
    'भारतीय भैंस का वैज्ञानिक नाम क्या है?',
    'What is the scientific name of the Indian buffalo?',
    $json$[{"key":"A","text_hi":"Bos indicus","text_en":"Bos indicus"},{"key":"B","text_hi":"Bos bubalis","text_en":"Bos bubalis"},{"key":"C","text_hi":"Apis indica","text_en":"Apis indica"},{"key":"D","text_hi":"Catla catla","text_en":"Catla catla"}]$json$::jsonb, 'B',
    'गाय *Bos indicus* है, जबकि भैंस का नाम *bubalis* से जुड़ा है।',
    'Cow is *Bos indicus*, while buffalo carries the species name *bubalis*.',
    'भारतीय गाय *Bos indicus* और भैंस *Bos bubalis* कहलाती है।',
    'Indian cow is *Bos indicus* and buffalo is *Bos bubalis*.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000030-0012-4000-8000-000000000017', 'bseb-9-sci', 'bseb-9-sci-ch12', 'Broiler Feed Requirement', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Class 9',
    'मांस उत्पादन के लिए पाले जाने वाले ब्रायलर (Broiler) मुर्गों के आहार में किन विटामिनों की मात्रा अधिक रखी जाती है?',
    'Broiler poultry feed is kept rich in protein, adequate fat, and high levels of which vitamins?',
    $json$[{"key":"A","text_hi":"विटामिन B12 और C","text_en":"Vitamins B12 and C"},{"key":"B","text_hi":"केवल विटामिन D","text_en":"Only Vitamin D"},{"key":"C","text_hi":"विटामिन A और K","text_en":"Vitamins A and K"},{"key":"D","text_hi":"केवल विटामिन E","text_en":"Only Vitamin E"}]$json$::jsonb, 'C',
    'NCERT में ब्रायलर आहार के लिए दो विशेष वसा-घुलनशील विटामिन बताए गए हैं।',
    'NCERT highlights two specific fat-soluble vitamins for broiler rations.',
    'ब्रायलर के दैनिक आहार में प्रोटीन, पर्याप्त वसा तथा विटामिन A और K की मात्रा अधिक रखी जाती है।',
    'Broiler feed is rich in protein with adequate fat and high levels of Vitamins A and K.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000030-0012-4000-8000-000000000018', 'bseb-9-sci', 'bseb-9-sci-ch12', 'Grass Carp Function', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'मिश्रित मत्स्य संवर्धन में ग्रास कार्प (Grass Carp) मछली का विशेष कार्य क्या है?',
    'What is the specific feeding role of Grass Carp in composite fish culture?',
    $json$[{"key":"A","text_hi":"केवल सतह के प्लवक खाना","text_en":"Feeding only on surface plankton"},{"key":"B","text_hi":"अन्य छोटी मछलियों का शिकार करना","text_en":"Preying on smaller fish"},{"key":"C","text_hi":"केवल कीचड़ से भोजन लेना","text_en":"Feeding only on bottom mud"},{"key":"D","text_hi":"तालाब के जलीय खरपतवार खाना","text_en":"Feeding on aquatic weeds in the pond"}]$json$::jsonb, 'D',
    'इसके नाम "ग्रास (घास)" में ही इसका भोजन छिपा है!',
    'The word "Grass" in its name reveals its diet!',
    'ग्रास कार्प तालाब में उगने वाले खरपतवारों को खाती है, जिससे तालाब स्वच्छ रहता है और मछली उत्पादन बढ़ता है।',
    'Grass Carp feeds on aquatic weeds, keeping the pond clean while adding to fish harvest.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000030-0012-4000-8000-000000000019', 'bseb-9-sci', 'bseb-9-sci-ch12', 'Manure vs Fertilizer 2M', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB Class 9',
    'खाद (Manure) और उर्वरक (Fertilizer) में दो प्रमुख अंतर लिखें।',
    'Write two key differences between Manure and Fertilizers.',
    NULL, NULL,
    'स्रोत (जैविक बनाम रासायनिक) और ह्यूमस/मृदा संरचना पर प्रभाव की तुलना करें।',
    'Compare origin (organic vs chemical) and impact on soil humus/structure.',
    NULL,
    NULL,
    '1. **स्रोत व प्रकृति:** खाद एक प्राकृतिक जैविक पदार्थ है जो गोबर व पादप अपशिष्ट के अपघटन से बनती है, जबकि उर्वरक कारखानों में निर्मित रासायनिक पोषक (जैसे यूरिया, NPK) होते हैं।
2. **ह्यूमस व मृदा स्वास्थ्य:** खाद मिट्टी को प्रचुर मात्रा में ह्यूमस देकर उसकी जलधारण क्षमता व संरचना सुधारती है, जबकि उर्वरक मिट्टी को ह्यूमस नहीं देते और अत्यधिक उपयोग से मृदा व जल प्रदूषण करते हैं।',
    '1. **Origin:** Manure is a natural organic substance formed by decomposition of cattle dung and plant waste, whereas fertilizers are commercially manufactured chemical nutrients (e.g., urea, NPK).
2. **Humus & Soil Health:** Manure supplies abundant humus and improves water retention, whereas fertilizers add no humus and cause soil/water pollution when overused.',
    $json$[{"cue_hi":"खाद = प्राकृतिक जैविक, ह्यूमस समृद्ध","cue_en":"Manure = natural organic, rich in humus"},{"cue_hi":"उर्वरक = रासायनिक, विशेष पोषक पर ह्यूमस शून्य","cue_en":"Fertilizer = chemical, nutrient-rich, zero humus"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"जैविक बनाम रासायनिक स्रोत का स्पष्ट अंतर","criterion_en":"Distinguishes natural organic vs synthetic chemical origin"},{"step_no":2,"marks":1,"criterion_hi":"ह्यूमस व मृदा/पर्यावरण प्रभाव का स्पष्ट अंतर","criterion_en":"Contrasts humus addition & soil/environmental effects"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000030-0012-4000-8000-000000000020', 'bseb-9-sci', 'bseb-9-sci-ch12', 'Composite Fish & Bee-Keeping 5M', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB Class 9',
    'मिश्रित मत्स्य संवर्धन प्रणाली का वर्णन करें (प्रजातियों के भोजन स्तर व शुद्ध बीज की समस्या के समाधान सहित)। साथ ही व्यावसायिक मधुमक्खी पालन में इटालियन मक्खी के तीन गुण लिखें।',
    'Describe Composite Fish Culture (including feeding zones and the solution to its pure-seed problem). Also state three merits of the Italian honeybee in commercial apiculture.',
    NULL, NULL,
    'कतला-रोहू-मृगल-ग्रास कार्प के भोजन स्तर, हार्मोनल उत्तेजना, और Apis mellifera के 3 गुण लिखें।',
    'Cover Catla-Rohu-Mrigal-Grass Carp zones, hormonal stimulation, and 3 traits of Apis mellifera.',
    NULL,
    NULL,
    '1. **मिश्रित मत्स्य संवर्धन (Composite Fish Culture):** एक ही तालाब में 5-6 देसी व विदेशी मछलियों को एक साथ पालने की प्रणाली जिसमें विभिन्न भोजन आदतों के कारण प्रतिस्पर्धा नहीं होती:
- **कतला:** ऊपरी सतह से भोजन लेती है।
- **रोहू:** तालाब के मध्य क्षेत्र से भोजन लेती है।
- **मृगल व कॉमन कार्प:** तली से भोजन लेती हैं।
- **ग्रास कार्प:** जलीय खरपतवार खाती है।
2. **समस्या व समाधान:** कई मछलियाँ केवल वर्षा ऋतु में ही जनन करती हैं, जिससे शुद्ध मछली बीज (डिंभ) मिलना कठिन होता है। इस समस्या को **हार्मोनल उत्तेजना (Hormonal Stimulation)** द्वारा तालाब में शुद्ध बीज तैयार करके हल किया गया है।
3. **इटालियन मधुमक्खी (*Apis mellifera*) के तीन गुण:**
- (i) इसमें शहद एकत्र करने की क्षमता बहुत अधिक होती है।
- (ii) यह डंक बहुत कम मारती है।
- (iii) यह निर्धारित छत्ते में लंबे समय तक रहती है तथा तीव्रता से प्रजनन करती है।',
    '1. **Composite Fish Culture:** Rearing 5-6 compatible species in one pond with non-overlapping feeding habits:
- **Catla:** Surface feeder.
- **Rohu:** Middle-zone feeder.
- **Mrigal & Common Carp:** Bottom feeders.
- **Grass Carp:** Feeds on pond weeds.
2. **Problem & Solution:** Most breed only in monsoon, causing scarcity of pure fish seed. Resolved using **hormonal stimulation** to breed pure fish seed in ponds.
3. **Three Merits of Italian Honeybee (*Apis mellifera*):**
- (i) High honey collection capacity.
- (ii) Stings far less.
- (iii) Stays in a given beehive for long durations and breeds rapidly.',
    $json$[{"cue_hi":"कतला (सतह), रोहू (मध्य), मृगल (तल), ग्रास कार्प (खरपतवार)","cue_en":"Catla (top), Rohu (mid), Mrigal (bottom), Grass Carp (weeds)"},{"cue_hi":"शुद्ध बीज समाधान = हार्मोनल उत्तेजना","cue_en":"Pure seed fix = hormonal stimulation"},{"cue_hi":"Apis mellifera: अधिक शहद, कम डंक, स्थिर व तीव्र प्रजनन","cue_en":"Apis mellifera: high honey, docile, stays in hive, fast breeding"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1.5,"criterion_hi":"मिश्रित मत्स्य संवर्धन की परिभाषा व चारों मछलियों के भोजन स्तर","criterion_en":"Defines composite fish culture and all four feeding niches"},{"step_no":2,"marks":1,"criterion_hi":"वर्षा-ऋतु बीज समस्या व हार्मोनल उत्तेजना समाधान लिखना","criterion_en":"Explains monsoon breeding issue & hormonal stimulation fix"},{"step_no":3,"marks":1.5,"criterion_hi":"इटालियन मधुमक्खी (Apis mellifera) के तीन प्रमुख गुण","criterion_en":"States three accurate merits of Apis mellifera"},{"step_no":4,"marks":1,"criterion_hi":"स्पष्ट संरचना, सही वैज्ञानिक नाम व शून्य-प्रतिस्पर्धा लाभ का उल्लेख","criterion_en":"Clear presentation, scientific names, and zero-competition benefit"}]$json$::jsonb,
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
-- CHAPTER 15: BSEB-9-SCI-CH15 — Natural Resources
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-9-sci-ch15',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: प्राकृतिक संपदा (Natural Resources — कक्षा 9)",
  "title_en": "30-Second Mindmap: Natural Resources (Class 9)",
  "read_time_seconds": 30,
  "central_node": {
    "id": "sci9-15-root",
    "label_hi": "प्राकृतिक संपदा",
    "label_en": "Natural Resources",
    "subtitle_hi": "वायु-जल-मृदा · 4 जैव-भूरासायनिक चक्र · ओजोन व ग्रीनहाउस · BSEB 5 अंक",
    "subtitle_en": "Air-Water-Soil · 4 Biogeochemical Cycles · Ozone & Greenhouse · BSEB 5 Marks"
  },
  "branches": [
    {
      "id": "sci9-15-b1",
      "label_hi": "1. वायुमंडल, पवन व वर्षा",
      "label_en": "1. Atmosphere, Winds & Rain",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "sci9-15-b1a",
          "label_hi": "वायुमंडल कंबल की भाँति औसत ताप नियंत्रित करता है (चंद्रमा -190°C से 110°C)",
          "label_en": "Atmosphere acts as blanket regulating temp (Moon -190°C to 110°C)"
        },
        {
          "id": "sci9-15-b1b",
          "label_hi": "अम्ल वर्षा (SO2, NO2) व लाइकेन (SO2 प्रदूषण सूचक)",
          "label_en": "Acid rain (SO2, NO2) & Lichens (SO2 air pollution indicator)"
        }
      ]
    },
    {
      "id": "sci9-15-b2",
      "label_hi": "2. जल संसाधन व मृदा निर्माण",
      "label_en": "2. Water & Soil Formation",
      "color": "#059669",
      "children": [
        {
          "id": "sci9-15-b2a",
          "label_hi": "मृदा निर्माण के 4 कारक: सूर्य, जल, पवन, और जीव (लाइकेन-मॉस)",
          "label_en": "4 Soil builders: Sun, Water, Wind, and Living organisms (lichens)"
        },
        {
          "id": "sci9-15-b2b",
          "label_hi": "ह्यूमस मृदा को सरंध्र बनाता है; वृक्षारोपण से मृदा अपरदन रुकता है",
          "label_en": "Humus makes soil porous; afforestation prevents soil erosion"
        }
      ]
    },
    {
      "id": "sci9-15-b3",
      "label_hi": "3. जैव-भूरासायनिक चक्र (4 चक्र)",
      "label_en": "3. Biogeochemical Cycles",
      "color": "#D97706",
      "children": [
        {
          "id": "sci9-15-b3a",
          "label_hi": "नाइट्रोजन चक्र: राइजोबियम (स्थिरीकरण) -> नाइट्रीकरण -> विनाइट्रीकरण",
          "label_en": "Nitrogen cycle: Rhizobium fixation -> Nitrification -> Denitrification"
        },
        {
          "id": "sci9-15-b3b",
          "label_hi": "कार्बन व ऑक्सीजन चक्र: प्रकाश-संश्लेषण (O2 छोड़े) <-> श्वसन (CO2 छोड़े)",
          "label_en": "Carbon & Oxygen cycles: Photosynthesis <-> Respiration"
        }
      ]
    },
    {
      "id": "sci9-15-b4",
      "label_hi": "4. ग्रीनहाउस प्रभाव व ओजोन परत",
      "label_en": "4. Greenhouse Effect & Ozone Layer",
      "color": "#7C3AED",
      "children": [
        {
          "id": "sci9-15-b4a",
          "label_hi": "CO2, CH4 द्वारा ऊष्मा रोकना -> वैश्विक तापन (Global Warming)",
          "label_en": "Heat trapping by CO2, CH4 -> Global Warming"
        },
        {
          "id": "sci9-15-b4b",
          "label_hi": "ओजोन परत (O3) UV किरणें रोकती है; CFC से ओजोन छिद्र",
          "label_en": "Ozone layer (O3) blocks UV rays; CFCs cause ozone depletion"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "sci9-15-sec1",
    "order": 1,
    "heading_hi": "1. जैवमंडल, वायुमंडल (जीवन का कंबल), पवन, वर्षा और वायु प्रदूषण",
    "heading_en": "1. Biosphere, Atmosphere (Blanket of Life), Winds, Rain & Air Pollution",
    "analogy_hi": "सोचिए चंद्रमा पृथ्वी से सूर्य की लगभग बराबर दूरी पर है, फिर भी वहाँ दिन में $+110^\\circ\\text{C}$ झुलसाने वाली गर्मी और रात में $-190^\\circ\\text{C}$ जमा देने वाली ठंड पड़ती है! क्यों? क्योंकि चंद्रमा पर **वायुमंडल रूपी कंबल** नहीं है! पृथ्वी का वायुमंडल ऊष्मा का कुचालक होने के कारण दिन में तापमान बढ़ने से रोकता है और रात में ऊष्मा को अंतरिक्ष में भागने से बचाता है।",
    "analogy_en": "Although the Moon is at roughly the same distance from the Sun as Earth, its temperature swings wildly from $-190^\\circ\\text{C}$ at night to $+110^\\circ\\text{C}$ by day! Why? The Moon lacks an **atmospheric blanket**! Earth air — a poor conductor of heat — shields us from daytime overheating and slows nighttime cooling.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "पृथ्वी बनाम शुक्र व मंगल का वायुमंडल और प्रदूषण सूचक",
      "title_en": "Atmosphere of Earth vs Venus/Mars & Air Pollution Facts",
      "caption_hi": "वायुमंडल की संरचना और प्रमुख वायु प्रदूषकों का त्वरित सार।",
      "caption_en": "Quick reference on atmospheric gases and major air pollutants.",
      "headers_hi": [
        "ग्रह / विषय",
        "मुख्य संघटन / कारण",
        "जीवन व जलवायु पर प्रभाव"
      ],
      "headers_en": [
        "Planet / Topic",
        "Main Composition / Cause",
        "Impact on Life & Climate"
      ],
      "rows": [
        {
          "cells_hi": [
            "पृथ्वी का वायुमंडल",
            "78% नाइट्रोजन (N2), 21% ऑक्सीजन (O2), 0.03-0.04% CO2",
            "जीवन अनुकूल औसत तापमान व श्वसन-प्रकाश संश्लेषण संतुलन"
          ],
          "cells_en": [
            "Earth Atmosphere",
            "78% Nitrogen (N2), 21% Oxygen (O2), 0.03-0.04% CO2",
            "Stable life-supporting climate & respiration-photosynthesis balance"
          ]
        },
        {
          "cells_hi": [
            "शुक्र व मंगल ग्रह",
            "95% से 97% कार्बन डाइऑक्साइड (CO2)",
            "अत्यधिक CO2 के कारण कोई ज्ञात जीवन नहीं"
          ],
          "cells_en": [
            "Venus & Mars",
            "95% to 97% Carbon dioxide (CO2)",
            "No known life due to extreme CO2 atmosphere"
          ]
        },
        {
          "cells_hi": [
            "अम्ल वर्षा (Acid Rain)",
            "जीवाश्म ईंधन दहन से निकले SO2 व NO2 गैसें वर्षा जल में घुलना",
            "मृदा, जलीय जीवों व ऐतिहासिक स्मारकों को क्षति"
          ],
          "cells_en": [
            "Acid Rain",
            "SO2 and NO2 from fossil fuel combustion dissolving in rain",
            "Harms soil, aquatic life, and stone monuments"
          ]
        },
        {
          "cells_hi": [
            "धूम कोहरा (Smog) व लाइकेन",
            "सर्दियों में धुएँ + कोहरे का मिश्रण; लाइकेन SO2 संवेदनशील",
            "दृश्यता घटती है, श्वसन रोग; लाइकेन न मिलना वायु प्रदूषण का संकेत"
          ],
          "cells_en": [
            "Smog & Lichens",
            "Smoke + fog in winter; lichens sensitive to SO2",
            "Low visibility & respiratory illness; absence of lichens signals SO2 pollution"
          ]
        }
      ]
    },
    "concept_md_hi": "### जैवमंडल (Biosphere) के तीन अजैव घटक\n- **स्थलमंडल (Lithosphere):** पृथ्वी की सबसे बाहरी ठोस परत (मिट्टी व चट्टानें)।\n- **जलमंडल (Hydrosphere):** पृथ्वी के लगभग $75\\%$ भाग पर फैला जल (महासागर, नदियाँ, भूजल)।\n- **वायुमंडल (Atmosphere):** पृथ्वी को कंबल की तरह ढकने वाली वायु की परत।\n\n### पवनों की गति व वर्षा निर्माण\n- दिन में तटीय क्षेत्रों में **स्थल समुद्र की तुलना में तेज़ी से गर्म** होता है; स्थल के ऊपर की गर्म हवा ऊपर उठती है (निम्न दाब क्षेत्र) और समुद्र से ठंडी हवा स्थल की ओर बहती है (**समुद्री समीर**)। रात में उल्टा होता है (**थल समीर**)।\n- सूर्य की ऊष्मा से जलाशयों का जल वाष्पित होकर ऊपर उठता है, ठंडा होकर धूल के कणों के चारों ओर **संघनित (Condense)** होकर बादल की सूक्ष्म बूँदें बनाता है और बड़ी होने पर **वर्षा** के रूप में बरसता है। भारत व बिहार में अधिकांश वर्षा **दक्षिण-पश्चिम मानसून** से होती है।\n\n### वायु प्रदूषण (Air Pollution)\nकोयला व पेट्रोलियम के दहन से **नाइट्रोजन व सल्फर के ऑक्साइड ($\\text{NO}_2, \\text{SO}_2$)** निकलते हैं जो वर्षा जल से मिलकर **अम्ल वर्षा** बनाते हैं। सर्दियों में निलंबित कार्बन कण कोहरे से मिलकर **धूम कोहरा (Smog)** बनाते हैं। **लाइकेन** सल्फर डाइऑक्साइड प्रदूषण के प्राकृतिक जैव-सूचक हैं।",
    "concept_md_en": "### Three Abiotic Realms of the Biosphere\n- **Lithosphere:** Outer solid crust of Earth (rocks & soil).\n- **Hydrosphere:** Water covering about $75\\%$ of Earth surface plus groundwater.\n- **Atmosphere:** Protective gaseous blanket surrounding Earth.\n\n### Winds and Rain Formation\n- During the day, **land heats faster than the sea**; warm air rises over land creating low pressure, pulling cooler air from the sea (**sea breeze**). At night, land cools faster and air flows from land to sea (**land breeze**).\n- Solar heating evaporates water; rising vapour cools and **condenses** around dust nuclei into tiny cloud droplets that grow heavy and fall as **rain** (mostly via Southwest Monsoon in Bihar and India).\n\n### Air Pollution\nBurning coal and petroleum releases **oxides of nitrogen and sulphur ($\\text{NO}_2, \\text{SO}_2$)** causing **acid rain**. Unburnt carbon particles in winter fog produce **smog**. **Lichens** act as sensitive natural bio-indicators of $\\text{SO}_2$ pollution.",
    "exam_tip_hi": "BSEB ऑब्जेक्टिव के दो सीधे सवाल: (1) वायु में $\\text{SO}_2$ प्रदूषण का प्राकृतिक सूचक कौन है? उत्तर: **लाइकेन (Lichens)**। (2) शुक्र व मंगल के वायुमंडल में $95$-$97\\%$ कौन-सी गैस है? उत्तर: **$\\text{CO}_2$**।",
    "exam_tip_en": "Two direct BSEB MCQs: Natural $\\text{SO}_2$ pollution bio-indicator = **Lichens**; $95$-$97\\%$ gas in Venus/Mars atmosphere = **$\\text{CO}_2$**.",
    "glossary_terms": [
      {
        "term_hi": "जैवमंडल",
        "term_en": "Biosphere",
        "pronunciation_hi": "बायोस्फीयर",
        "definition_hi": "पृथ्वी का वह जीवन-सहायक क्षेत्र जहाँ स्थलमंडल, जलमंडल और वायुमंडल आपस में मिलकर जीवन को संभव बनाते हैं।",
        "definition_en": "Life-supporting zone of Earth where lithosphere, hydrosphere, and atmosphere interact."
      },
      {
        "term_hi": "धूम कोहरा",
        "term_en": "Smog",
        "pronunciation_hi": "स्मॉग",
        "definition_hi": "सर्दियों में वायु में निलंबित धुएँ के कणों और जल-कोहरे के मिलने से बनने वाला प्रदूषित धुंध।",
        "definition_en": "Visible polluted haze formed when smoke particles mix with winter fog."
      }
    ],
    "quick_check": {
      "q_hi": "समुद्र तट पर दिन के समय पवन किस दिशा में बहती है — समुद्र से स्थल की ओर या स्थल से समुद्र की ओर?",
      "q_en": "During the day in coastal areas, which way does the wind blow — sea to land or land to sea?",
      "answer_hi": "दिन में स्थल तेज़ी से गर्म होकर निम्न दाब बनाता है, अतः पवन **समुद्र से स्थल की ओर** बहती है।",
      "answer_en": "Land heats faster creating low pressure, so air blows **from sea to land**."
    }
  },
  {
    "id": "sci9-15-sec2",
    "order": 2,
    "heading_hi": "2. जल प्रदूषण तथा मृदा (मिट्टी) निर्माण के चार कारक और मृदा अपरदन",
    "heading_en": "2. Water Pollution, Four Factors of Soil Formation & Soil Erosion",
    "analogy_hi": "उत्तर बिहार की नदियों (कोसी, गंडक, गंगा) के किनारों पर जब पेड़ काट दिए जाते हैं, तो बाढ़ के तेज़ पानी के साथ सबसे उपजाऊ ऊपरी मिट्टी (**शीर्ष मृदा / Topsoil**) बह जाती है — यही **मृदा अपरदन (Soil Erosion)** है! पेड़ों की जड़ें मिट्टी को जाल की तरह बाँधे रखती हैं, इसलिए नदी किनारे **वृक्षारोपण** मिट्टी बचाने का सबसे बड़ा हथियार है।",
    "analogy_en": "When trees are cleared along North Bihar rivers (Kosi, Gandak, Ganga), monsoon floodwaters wash away the most fertile upper layer (**Topsoil**) — that is **Soil Erosion**! Plant roots bind soil particles like a living net, making **afforestation** the strongest shield against soil loss.",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "कठोर चट्टानों से उपजाऊ मृदा (मिट्टी) निर्माण के चार प्रमुख कारक",
      "title_en": "Four Major Factors Transforming Hard Rocks into Fertile Soil",
      "caption_hi": "हज़ारों-लाखों वर्षों के भौतिक, रासायनिक और जैविक अपक्षय से मृदा का निर्माण होता है।",
      "caption_en": "Thousands of years of physical, chemical, and biological weathering produce topsoil.",
      "direction": "LR",
      "steps": [
        {
          "id": "sl1",
          "label_hi": "1. सूर्य (ताप)",
          "label_en": "1. The Sun",
          "detail_hi": "दिन में प्रसार व रात में संकुचन से चट्टानों में दरारें",
          "detail_en": "Day expansion & night contraction crack rocks",
          "accent": "amber"
        },
        {
          "id": "sl2",
          "label_hi": "2. जल (Water)",
          "label_en": "2. Water",
          "detail_hi": "दरारों में बर्फ जमना व बहते जल से पत्थरों की घिसाई",
          "detail_en": "Freezing in cracks & river abrasion grind rocks",
          "accent": "indigo"
        },
        {
          "id": "sl3",
          "label_hi": "3. पवन (Wind)",
          "label_en": "3. Wind",
          "detail_hi": "तेज़ हवा से घिसाई व बालू कणों का परिवहन",
          "detail_en": "Wears down rocks & transports fine sand",
          "accent": "slate"
        },
        {
          "id": "sl4",
          "label_hi": "4. जीव (लाइकेन-मॉस)",
          "label_en": "4. Organisms (Lichens)",
          "detail_hi": "लाइकेन रसायन से चट्टान चूर्ण + ह्यूमस निर्माण",
          "detail_en": "Lichens weather rock chemically + form humus",
          "accent": "emerald"
        }
      ],
      "edges": [
        {
          "from": "sl1",
          "to": "sl2",
          "label_hi": "दरारें",
          "label_en": "Cracks"
        },
        {
          "from": "sl2",
          "to": "sl3",
          "label_hi": "टुकड़े",
          "label_en": "Fragments"
        },
        {
          "from": "sl3",
          "to": "sl4",
          "label_hi": "सूक्ष्म कण",
          "label_en": "Fine Soil"
        }
      ]
    },
    "concept_md_hi": "### जल का महत्त्व व जल प्रदूषण (Water Pollution)\n- सभी कोशिकीय प्रक्रियाएँ जलीय माध्यम में होती हैं। जल प्रदूषण के तीन मुख्य रूप:\n  1. **अवांछित पदार्थों का मिलना:** खेतों के उर्वरक-कीटनाशक, कागज़ उद्योग के विषैले पारा लवण, तथा शहरों का वाहित मल (रोगजनक जीवाणु — हैजा, टाइफाइड)।\n  2. **घुली ऑक्सीजन (Dissolved $\\text{O}_2$) की कमी:** पोषकों से शैवाल की अत्यधिक वृद्धि और अपघटन से जल में घुली ऑक्सीजन घटती है जिससे मछलियाँ मरने लगती हैं।\n  3. **तापीय प्रदूषण (Thermal Pollution):** कारखानों का गर्म पानी या बाँधों का अत्यधिक ठंडा पानी जलाशयों में छोड़ने से जलीय जीवों के अंडे व लार्वा नष्ट हो जाते हैं।\n\n### मृदा निर्माण, ह्यूमस व मृदा अपरदन\n- **मृदा निर्माण के 4 कारक:** (1) **सूर्य** (असमान प्रसार-संकुचन से दरारें), (2) **जल** (दरारों में जमकर चौड़ा करना व बहते जल से रगड़), (3) **पवन** (चट्टानों का अपघर्षण), (4) **सजीव** — सबसे पहले **लाइकेन** चट्टानों पर उगकर ऐसे पदार्थ छोड़ते हैं जो चट्टान को चूर्ण में बदलते हैं; फिर मॉस व बड़े वृक्षों की जड़ें दरारें चौड़ी करती हैं।\n- **ह्यूमस (Humus):** सड़े-गले जीवों के अवशेष जो मृदा को **सरंध्र (Porous)** बनाते हैं ताकि जल व वायु जड़ों तक पहुँच सके।\n- **शीर्ष मृदा (Topsoil):** मृदा के कण, ह्यूमस और सूक्ष्मजीवों वाली सबसे ऊपरी उपजाऊ परत। वृक्षारोपण, मेड़बंदी व सीढ़ीदार खेती से मृदा अपरदन रोका जाता है।",
    "concept_md_en": "### Importance of Water & Water Pollution\n- All cellular reactions occur in aqueous medium. Three dimensions of water pollution:\n  1. **Addition of undesirable substances:** Agricultural fertilizers/pesticides, mercury salts from paper mills, and municipal sewage (cholera/typhoid pathogens).\n  2. **Removal of dissolved oxygen ($\\text{O}_2$):** Excess nutrients trigger algal bloom & decay, suffocating fish.\n  3. **Thermal pollution:** Hot industrial discharge or cold deep-dam water kills temperature-sensitive aquatic eggs and larvae.\n\n### Soil Formation, Humus & Soil Erosion\n- **Four Factors:** (1) **Sun** (uneven heating cracks rock), (2) **Water** (freezing cracks & river grinding), (3) **Wind** (abrasion & sand transport), (4) **Living organisms** — **Lichens** secrete rock-weathering substances creating thin soil where moss and tree roots follow.\n- **Humus:** Decayed organic matter making soil **porous** for air and water percolation.\n- **Topsoil:** Uppermost fertile layer containing soil particles, humus, and microbes. Afforestation, bunding, and terrace farming curb soil erosion.",
    "exam_tip_hi": "BSEB का प्रिय प्रश्न: \"मिट्टी निर्माण में लाइकेन की क्या भूमिका है?\" उत्तर: लाइकेन चट्टानों की सतह पर उगकर विशेष रासायनिक पदार्थ स्रावित करते हैं जो कठोर चट्टान को बारीक चूर्ण (मृदा) में बदल देते हैं!",
    "exam_tip_en": "Favourite BSEB question: \"Role of lichens in soil formation?\" Lichens grow on bare rocks and release weathering substances that powder rock into fine soil!",
    "glossary_terms": [
      {
        "term_hi": "ह्यूमस",
        "term_en": "Humus",
        "pronunciation_hi": "ह्यूमस",
        "definition_hi": "मृदा में उपस्थित सड़े-गले पादप व जंतु अवशेष जो मिट्टी को उपजाऊ व सरंध्र बनाते हैं।",
        "definition_en": "Decayed organic remains in soil that make it fertile, dark, and porous."
      },
      {
        "term_hi": "मृदा अपरदन",
        "term_en": "Soil Erosion",
        "pronunciation_hi": "सॉइल इरोज़न",
        "definition_hi": "तेज़ बहते जल या पवन द्वारा उपजाऊ शीर्ष मृदा की ऊपरी परत का कटकर बह जाना।",
        "definition_en": "Removal and washing away of fertile topsoil by flowing water or strong wind."
      }
    ],
    "quick_check": {
      "q_hi": "तापीय जल प्रदूषण (Thermal Pollution) जलीय जीवों को कैसे प्रभावित करता है?",
      "q_en": "How does thermal water pollution harm aquatic organisms?",
      "answer_hi": "अचानक ताप परिवर्तन से जल में घुली ऑक्सीजन घटती है और जलीय जीवों के **अंडे व लार्वा** नष्ट हो जाते हैं।",
      "answer_en": "Sudden temperature shifts lower dissolved oxygen and destroy delicate **eggs and larvae** of aquatic species."
    }
  },
  {
    "id": "sci9-15-sec3",
    "order": 3,
    "heading_hi": "3. चार जैव-भूरासायनिक चक्र: जल, नाइट्रोजन, कार्बन और ऑक्सीजन चक्र",
    "heading_en": "3. Four Biogeochemical Cycles: Water, Nitrogen, Carbon & Oxygen Cycles",
    "analogy_hi": "प्रकृति कभी किसी तत्व को कचरे में नहीं फेंकती — वह हर परमाणु को बार-बार **रीसायकल** करती है! वायुमंडल में **$78\\%$ नाइट्रोजन** होने के बावजूद पौधे इसे सीधे नहीं ले सकते; दलहनी पौधों की जड़ों में बैठे **राइजोबियम जीवाणु** इसे घुलनशील नाइट्रेट में बदलकर पौधों को खिलाते हैं और अंत में विनाइट्रीकरण जीवाणु इसे वापस हवा में लौटा देते हैं!",
    "analogy_en": "Nature wastes zero atoms — it **recycles** every element continuously! Even though air is **$78\\%$ nitrogen**, plants cannot absorb $\\text{N}_2$ gas directly; **Rhizobium bacteria** in legume root nodules convert it into soluble nitrates for plants, and denitrifying bacteria eventually return $\\text{N}_2$ back to the air!",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "प्रकृति में नाइट्रोजन चक्र (Nitrogen Cycle — BSEB 5-अंकीय चित्र)",
      "title_en": "Nitrogen Cycle in Nature (High-Yield BSEB 5-Mark Diagram)",
      "caption_hi": "वायुमंडलीय N2 -> स्थिरीकरण (राइजोबियम / तड़ित) -> पादप व जंतु प्रोटीन -> अमोनीकरण -> नाइट्रीकरण -> विनाइट्रीकरण -> पुनः N2।",
      "caption_en": "Atmospheric N2 -> Fixation (Rhizobium / Lightning) -> Plant & Animal Proteins -> Ammonification -> Nitrification -> Denitrification -> N2.",
      "viewBox": "0 0 600 265",
      "elements": [
        {
          "kind": "rect",
          "x": 205,
          "y": 18,
          "width": 190,
          "height": 42,
          "rx": 8,
          "fill": "#DBEAFE",
          "stroke": "#1E3A8A",
          "strokeWidth": 2.5
        },
        {
          "kind": "rect",
          "x": 35,
          "y": 105,
          "width": 165,
          "height": 48,
          "rx": 8,
          "fill": "#DCFCE7",
          "stroke": "#059669",
          "strokeWidth": 2
        },
        {
          "kind": "rect",
          "x": 220,
          "y": 195,
          "width": 160,
          "height": 46,
          "rx": 8,
          "fill": "#FEF3C7",
          "stroke": "#D97706",
          "strokeWidth": 2
        },
        {
          "kind": "rect",
          "x": 400,
          "y": 105,
          "width": 170,
          "height": 48,
          "rx": 8,
          "fill": "#F3E8FF",
          "stroke": "#7C3AED",
          "strokeWidth": 2
        },
        {
          "kind": "arrow",
          "x1": 205,
          "y1": 48,
          "x2": 118,
          "y2": 102,
          "stroke": "#059669",
          "strokeWidth": 2.5
        },
        {
          "kind": "arrow",
          "x1": 120,
          "y1": 155,
          "x2": 218,
          "y2": 212,
          "stroke": "#D97706",
          "strokeWidth": 2.5
        },
        {
          "kind": "arrow",
          "x1": 382,
          "y1": 212,
          "x2": 480,
          "y2": 155,
          "stroke": "#7C3AED",
          "strokeWidth": 2.5
        },
        {
          "kind": "arrow",
          "x1": 480,
          "y1": 102,
          "x2": 396,
          "y2": 48,
          "stroke": "#1E3A8A",
          "strokeWidth": 2.5
        },
        {
          "kind": "label",
          "x": 300,
          "y": 44,
          "text_hi": "वायुमंडलीय नाइट्रोजन (N2 78%)",
          "text_en": "Atmospheric N2 (78%)",
          "fill": "#1E3A8A",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 118,
          "y": 126,
          "text_hi": "नाइट्रोजन स्थिरीकरण",
          "text_en": "N2 Fixation",
          "fill": "#065F46",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 118,
          "y": 143,
          "text_hi": "(राइजोबियम व तड़ित)",
          "text_en": "(Rhizobium & Lightning)",
          "fill": "#065F46",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 300,
          "y": 215,
          "text_hi": "पादप-जंतु प्रोटीन",
          "text_en": "Plant & Animal Proteins",
          "fill": "#92400E",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 300,
          "y": 232,
          "text_hi": "व अमोनीकरण (NH3)",
          "text_en": "& Ammonification (NH3)",
          "fill": "#92400E",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 485,
          "y": 126,
          "text_hi": "नाइट्रीकरण (NO2-/NO3-)",
          "text_en": "Nitrification (NO2-/NO3-)",
          "fill": "#5B21B6",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 485,
          "y": 143,
          "text_hi": "व विनाइट्रीकरण जीवाणु",
          "text_en": "& Denitrification",
          "fill": "#5B21B6",
          "fontSize": 11,
          "anchor": "middle"
        }
      ]
    },
    "concept_md_hi": "### 1. जल चक्र (Water Cycle)\nसूर्य की ऊष्मा से **वाष्पीकरण (Evaporation)** + पौधों से **वाष्पोत्सर्जन (Transpiration)** $\\rightarrow$ बादल निर्माण (**संघनन**) $\\rightarrow$ **वर्षण (वर्षा/बर्फ)** $\\rightarrow$ नदियों व भूजल द्वारा पुनः महासागरों में वापसी।\n\n### 2. नाइट्रोजन चक्र (Nitrogen Cycle)\nनाइट्रोजन प्रोटीन, DNA, RNA और विटामिनों का अनिवार्य घटक है:\n- **स्थिरीकरण (Fixation):** (i) जैविक — दलहनी पौधों की जड़ ग्रंथिकाओं में रहने वाले **राइजोबियम (Rhizobium)** जीवाणु द्वारा; (ii) भौतिक — वर्षा में **तड़ित (बिजली चमकने)** के उच्च ताप-दाब से नाइट्रोजन ऑक्साइड व नाइट्रेट बनना।\n- **अमोनीकरण (Ammonification):** मृत पादप-जंतुओं से जीवाणुओं द्वारा अमोनिया बनना।\n- **नाइट्रीकरण (Nitrification):** अमोनिया $\\rightarrow$ नाइट्राइट ($\\text{NO}_2^-$) $\\rightarrow$ नाइट्रेट ($\\text{NO}_3^-$)।\n- **विनाइट्रीकरण (Denitrification):** विशेष जीवाणु (जैसे *Pseudomonas*) नाइट्रेट को पुनः स्वतंत्र $\\text{N}_2$ गैस में बदलकर वायुमंडल को लौटाते हैं।\n\n### 3. कार्बन चक्र व 4. ऑक्सीजन चक्र\n- **कार्बन चक्र:** पौधे **प्रकाश-संश्लेषण** द्वारा वायुमंडलीय $\\text{CO}_2$ को ग्लूकोज़ में बदलते हैं; **श्वसन** व ईंधन के **दहन** से $\\text{CO}_2$ पुनः वायुमंडल में लौटती है। समुद्र में कार्बोनेट से जंतुओं के कवच (Shells) व चूनापत्थर बनते हैं।\n- **ऑक्सीजन चक्र:** वायुमंडल में $21\\%$ ऑक्सीजन श्वसन, दहन और नाइट्रोजन ऑक्साइड निर्माण में खर्च होती है तथा केवल एक प्रमुख प्रक्रिया — **प्रकाश-संश्लेषण (Photosynthesis)** — द्वारा वापस लौटती है!",
    "concept_md_en": "### 1. Water Cycle\nSolar **evaporation** + plant **transpiration** $\\rightarrow$ **condensation** into clouds $\\rightarrow$ **precipitation** (rain/snow) $\\rightarrow$ rivers & groundwater returning to oceans.\n\n### 2. Nitrogen Cycle\nEssential for proteins, DNA, RNA, and vitamins:\n- **Fixation:** Biological via **Rhizobium** in legume root nodules, or physical via high-temperature **lightning**.\n- **Ammonification:** Decomposers convert dead organic nitrogen into ammonia.\n- **Nitrification:** Ammonia $\\rightarrow$ Nitrites ($\\text{NO}_2^-$) $\\rightarrow$ Nitrates ($\\text{NO}_3^-$).\n- **Denitrification:** Denitrifying bacteria return nitrates back to atmospheric $\\text{N}_2$ gas.\n\n### 3. Carbon Cycle & 4. Oxygen Cycle\n- **Carbon Cycle:** **Photosynthesis** fixes atmospheric $\\text{CO}_2$ into glucose; **respiration** and **combustion** return $\\text{CO}_2$ to air. Marine carbonates form animal shells and limestone.\n- **Oxygen Cycle:** $21\\%$ atmospheric $\\text{O}_2$ is consumed in respiration, combustion, and oxide formation, and replenished via one major process — **Photosynthesis**!",
    "exam_tip_hi": "BSEB ऑब्जेक्टिव का सीधा प्रश्न: \"वायुमंडल में ऑक्सीजन ($\\text{O}_2$) वापस लौटाने वाली एकमात्र प्रमुख प्रक्रिया कौन-सी है?\" उत्तर: **प्रकाश-संश्लेषण (Photosynthesis)**!",
    "exam_tip_en": "Direct BSEB MCQ: \"Which single major process returns oxygen ($\\text{O}_2$) to the atmosphere?\" Answer: **Photosynthesis**!",
    "glossary_terms": [
      {
        "term_hi": "राइजोबियम",
        "term_en": "Rhizobium",
        "pronunciation_hi": "राइजोबियम",
        "definition_hi": "दलहनी पौधों की जड़ ग्रंथिकाओं में रहने वाला सहजीवी जीवाणु जो वायुमंडलीय नाइट्रोजन का स्थिरीकरण करता है।",
        "definition_en": "Symbiotic bacterium in legume root nodules that fixes atmospheric nitrogen into usable compounds."
      },
      {
        "term_hi": "विनाइट्रीकरण",
        "term_en": "Denitrification",
        "pronunciation_hi": "डीनाइट्रिफिकेशन",
        "definition_hi": "मृदा के नाइट्रेट यौगिकों को जीवाणुओं द्वारा पुनः स्वतंत्र नाइट्रोजन गैस ($\\text{N}_2$) में बदलकर वायुमंडल में लौटाना।",
        "definition_en": "Bacterial conversion of soil nitrates back into free atmospheric nitrogen gas ($\\text{N}_2$)."
      }
    ],
    "quick_check": {
      "q_hi": "नाइट्रोजन स्थिरीकरण करने वाले जीवाणु किन पौधों की जड़ ग्रंथिकाओं में पाए जाते हैं?",
      "q_en": "In the root nodules of which group of plants are nitrogen-fixing bacteria found?",
      "answer_hi": "**दलहनी (फलीदार / Leguminous)** पौधों (जैसे चना, मटर, अरहर, मूँग) की जड़ ग्रंथिकाओं में।",
      "answer_en": "In root nodules of **leguminous plants** (like gram, pea, pigeon pea, moong)."
    }
  },
  {
    "id": "sci9-15-sec4",
    "order": 4,
    "heading_hi": "4. ग्रीनहाउस प्रभाव, वैश्विक तापन और ओजोन परत (O3) का क्षरण",
    "heading_en": "4. Greenhouse Effect, Global Warming & Ozone Layer (O3) Depletion",
    "analogy_hi": "गर्मी की दोपहर में धूप में खड़ी बंद शीशे वाली कार के अंदर बैठकर देखिए — बाहर की तुलना में अंदर भट्टी जैसी गर्मी होती है! क्योंकि सूर्य की किरणें शीशे से अंदर तो आ जाती हैं पर अंदर की ऊष्मा बाहर नहीं निकल पाती। पृथ्वी के वायुमंडल में **$\\text{CO}_2$ और मीथेन ($\\text{CH}_4$)** ठीक उसी शीशे की तरह काम करते हैं (**ग्रीनहाउस प्रभाव**)! वहीं, आकाश के ऊपरी हिस्से में **ओजोन परत ($\\text{O}_3$)** सूर्य की खतरनाक पराबैंगनी (UV) किरणों से हमारी छतरी बनकर रक्षा करती है!",
    "analogy_en": "Step into a closed glass-window car parked in summer sunlight — inside feels like an oven because sunlight enters easily while trapped heat cannot escape! Atmospheric **$\\text{CO}_2$ and methane ($\\text{CH}_4$)** act just like that glass (**Greenhouse Effect**). Meanwhile, high above, the **Ozone Layer ($\\text{O}_3$)** shields Earth like a giant umbrella against harmful ultraviolet (UV) rays!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "ग्रीनहाउस प्रभाव (Global Warming) बनाम ओजोन परत क्षरण (Ozone Hole)",
      "title_en": "Greenhouse Effect (Global Warming) vs Ozone Layer Depletion",
      "caption_hi": "दोनों वैश्विक पर्यावरणीय समस्याओं की प्रमुख गैसें, प्रभाव और उपाय अलग-अलग याद रखें।",
      "caption_en": "Keep the gases, impacts, and remedies of both global issues distinct.",
      "headers_hi": [
        "आधार",
        "ग्रीनहाउस प्रभाव / वैश्विक तापन",
        "ओजोन परत (O3) का क्षरण"
      ],
      "headers_en": [
        "Basis",
        "Greenhouse Effect / Global Warming",
        "Ozone Layer (O3) Depletion"
      ],
      "rows": [
        {
          "cells_hi": [
            "प्रमुख जिम्मेदार गैसें",
            "कार्बन डाइऑक्साइड (CO2), मीथेन (CH4), जलवाष्प",
            "क्लोरोफ्लोरोकार्बन (CFCs — फ्रिज, AC, एरोसोल स्प्रे)"
          ],
          "cells_en": [
            "Main Responsible Gases",
            "Carbon dioxide (CO2), Methane (CH4), Water vapour",
            "Chlorofluorocarbons (CFCs — refrigerators, ACs, aerosols)"
          ]
        },
        {
          "cells_hi": [
            "मुख्य क्रियाविधि",
            "पृथ्वी से लौटने वाली अवरक्त ऊष्मा को वायुमंडल में रोकना",
            "समताप मंडल में O3 अणुओं को तोड़कर ओजोन छिद्र बनाना"
          ],
          "cells_en": [
            "Mechanism",
            "Traps outgoing infrared heat in the lower atmosphere",
            "Breaks down stratospheric O3 molecules creating ozone hole"
          ]
        },
        {
          "cells_hi": [
            "दुष्प्रभाव",
            "पृथ्वी का औसत ताप बढ़ना, ध्रुवीय बर्फ पिघलना, समुद्र जलस्तर उठना",
            "हानिकारक UV किरणें धरती पर आना -> त्वचा कैंसर व मोतियाबिंद"
          ],
          "cells_en": [
            "Harmful Effects",
            "Rising global average temperature, melting glaciers, sea-level rise",
            "Harmful UV rays reach Earth -> skin cancer & eye cataracts"
          ]
        },
        {
          "cells_hi": [
            "नियंत्रण उपाय",
            "वृक्षारोपण, जीवाश्म ईंधन में कमी, सौर व पवन ऊर्जा",
            "CFC पर प्रतिबंध (मॉन्ट्रियल प्रोटोकॉल 1987 / UNEP)"
          ],
          "cells_en": [
            "Control Measures",
            "Afforestation, cutting fossil fuels, solar & wind energy",
            "Ban on CFCs (Montreal Protocol 1987 / UNEP)"
          ]
        }
      ]
    },
    "concept_md_hi": "### ग्रीनहाउस प्रभाव व वैश्विक तापन (Global Warming)\n- वायुमंडल की कुछ गैसें (**$\\text{CO}_2$, मीथेन $\\text{CH}_4$, नाइट्रस ऑक्साइड**) पृथ्वी से विकिरित ऊष्मा को अंतरिक्ष में जाने से रोकती हैं। इसे **ग्रीनहाउस प्रभाव** कहते हैं।\n- जीवाश्म ईंधनों के अत्यधिक दहन और वनों की कटाई से $\\text{CO}_2$ का स्तर बढ़ने पर पृथ्वी का औसत तापमान लगातार बढ़ रहा है — यही **वैश्विक तापन (Global Warming)** है।\n- इसके परिणामस्वरूप ग्लेशियर पिघलते हैं, समुद्र तल बढ़ता है और बिहार जैसे राज्यों में अनियमित बाढ़-सूखा बढ़ता है।\n\n### ओजोन परत ($\\text{O}_3$) व CFC द्वारा क्षरण\n- सामान्य ऑक्सीजन द्विपरमाणुक ($\\text{O}_2$) होती है, जबकि **ओजोन ($\\text{O}_3$)** ऑक्सीजन का त्रिपरमाणुक अणु है। यह पृथ्वी की सतह के पास विषैली है, परंतु वायुमंडल के ऊपरी भाग (**समताप मंडल / Stratosphere**) में यह सूर्य की हानिकारक **पराबैंगनी (UV) विकिरण** को अवशोषित कर जीवन की रक्षा करती है।\n- **अंटार्कटिका** के ऊपर ओजोन परत में स्पष्ट क्षरण (**ओजोन छिद्र**) देखा गया जिसका प्रमुख कारण मानव-निर्मित स्थायी कार्बन यौगिक **क्लोरोफ्लोरोकार्बन (CFCs)** हैं। ओजोन नष्ट होने से UV किरणें **त्वचा कैंसर, मोतियाबिंद (Cataract)** और पादप-क्षति उत्पन्न करती हैं।",
    "concept_md_en": "### Greenhouse Effect & Global Warming\n- Gases like **$\\text{CO}_2$, methane ($\\text{CH}_4$), and nitrous oxide** trap heat radiated by Earth, preventing it from escaping into space (**Greenhouse Effect**).\n- Excessive fossil fuel burning and deforestation raise $\\text{CO}_2$ levels, driving **Global Warming** — melting polar ice caps, raising sea levels, and intensifying floods/droughts.\n\n### Ozone Layer ($\\text{O}_3$) & CFC Depletion\n- Unlike diatomic oxygen ($\\text{O}_2$), **Ozone ($\\text{O}_3$)** is triatomic. Though poisonous near the ground, in the upper atmosphere (**Stratosphere**) it absorbs lethal solar **ultraviolet (UV)** radiation.\n- A major thinning (**Ozone Hole**) was discovered above **Antarctica**, caused chiefly by stable man-made **Chlorofluorocarbons (CFCs)**. UV exposure causes **skin cancer, cataracts**, and crop damage.",
    "exam_tip_hi": "कभी भ्रमित न हों: **ग्रीनहाउस प्रभाव / ग्लोबल वार्मिंग = $\\text{CO}_2$** और **ओजोन परत क्षरण = CFC (क्लोरोफ्लोरोकार्बन)**!",
    "exam_tip_en": "Never mix these up: **Global Warming = $\\text{CO}_2$**; **Ozone Depletion = CFCs**!",
    "glossary_terms": [
      {
        "term_hi": "ग्रीनहाउस प्रभाव",
        "term_en": "Greenhouse Effect",
        "pronunciation_hi": "ग्रीनहाउस इफेक्ट",
        "definition_hi": "वायुमंडल में उपस्थित $\\text{CO}_2$ व $\\text{CH}_4$ जैसी गैसों द्वारा पृथ्वी की ऊष्मा को रोककर औसत ताप बढ़ाना।",
        "definition_en": "Trapping of radiated terrestrial heat by atmospheric gases like $\\text{CO}_2$ and $\\text{CH}_4$."
      },
      {
        "term_hi": "ओजोन परत",
        "term_en": "Ozone Layer",
        "pronunciation_hi": "ओज़ोन लेयर",
        "definition_hi": "समताप मंडल में स्थित $\\text{O}_3$ गैस का सुरक्षा कवच जो हानिकारक पराबैंगनी (UV) किरणों को रोकता है।",
        "definition_en": "Protective $\\text{O}_3$ shield in the stratosphere absorbing harmful solar ultraviolet rays."
      }
    ],
    "quick_check": {
      "q_hi": "ओजोन का रासायनिक सूत्र क्या है और यह सूर्य की किन हानिकारक किरणों को पृथ्वी पर आने से रोकती है?",
      "q_en": "What is the chemical formula of ozone and which harmful solar rays does it block?",
      "answer_hi": "सूत्र **$O_3$**; यह सूर्य की हानिकारक **पराबैंगनी (UV) किरणों** को रोकती है।",
      "answer_en": "Formula **$O_3$**; it blocks harmful **Ultraviolet (UV) rays**."
    }
  },
  {
    "id": "sci9-15-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (NCERT/SCERT बिहार) के संपूर्ण अभ्यास प्रश्नोत्तर",
    "heading_en": "5. Complete NCERT / SCERT Bihar Textbook Exercise Solutions",
    "analogy_hi": "अध्याय 15 (प्राकृतिक संपदा) के सभी पाठ्यपुस्तक अभ्यास प्रश्नों — जीवन के लिए वायुमंडल, जल की आवश्यकता, मृदा निर्भरता, मानवीय गतिविधियाँ और जैव-भूरासायनिक चक्र — के सटीक परीक्षा-योग्य हल नीचे दिए गए हैं।",
    "analogy_en": "All Chapter 15 NCERT/SCERT textbook exercise questions — atmosphere for life, need for water, soil dependence, human activities & biogeochemical cycles — are solved crisply below.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "अध्याय 15 पाठ्यपुस्तक अभ्यास प्रश्नों का त्वरित उत्तर-सार",
      "title_en": "Quick Answer Summary of Chapter 15 Textbook Exercises",
      "caption_hi": "प्रत्येक पाठ्यपुस्तक प्रश्न का मुख्य बिंदु तुरंत दोहराएँ।",
      "caption_en": "Review the core scientific point of every textbook exercise.",
      "headers_hi": [
        "अभ्यास प्रश्न",
        "मुख्य वैज्ञानिक उत्तर"
      ],
      "headers_en": [
        "Exercise Q",
        "Core Scientific Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "Q1: जीवन के लिए वायुमंडल क्यों आवश्यक है?",
            "औसत तापमान नियंत्रित करता है, श्वसन हेतु O2 व प्रकाश-संश्लेषण हेतु CO2 देता है, UV से ओजोन बचाती है।"
          ],
          "cells_en": [
            "Q1: Why is atmosphere essential for life?",
            "Regulates temperature, supplies O2 for respiration & CO2 for photosynthesis, ozone blocks UV."
          ]
        },
        {
          "cells_hi": [
            "Q2: जीवन के लिए जल क्यों अनिवार्य है?",
            "सभी कोशिकीय अभिक्रियाएँ जलीय माध्यम में होती हैं और शरीर में पदार्थों का परिवहन घुली अवस्था में होता है।"
          ],
          "cells_en": [
            "Q2: Why is water essential for life?",
            "All cellular processes occur in water medium and substances transport inside bodies dissolved in water."
          ]
        },
        {
          "cells_hi": [
            "Q3: जीवित प्राणी मृदा पर कैसे निर्भर हैं?",
            "पौधे मृदा से जल-खनिज लेकर भोजन बनाते हैं; जलीय जीव भी नदियों द्वारा बहाए गए मृदा खनिजों पर निर्भर हैं।"
          ],
          "cells_en": [
            "Q3: How do organisms depend on soil?",
            "Plants absorb soil water/minerals to make food; even aquatic organisms rely on runoff soil minerals."
          ]
        },
        {
          "cells_hi": [
            "Q5: वायु, जल व मृदा प्रदूषण बढ़ाने वाली 3 मानवीय गतिविधियाँ",
            "जीवाश्म ईंधन दहन व धुआँ (वायु), सीवेज व कारखाना अपशिष्ट (जल), अत्यधिक उर्वरक व वन कटाई (मृदा)।"
          ],
          "cells_en": [
            "Q5: Three human activities causing pollution",
            "Fossil fuel burning (air), sewage & industrial effluents (water), excess chemicals & deforestation (soil)."
          ]
        },
        {
          "cells_hi": [
            "Q6: जंगल वायु, मृदा व जल स्रोत की गुणवत्ता कैसे सुधारते हैं?",
            "CO2 लेकर O2 छोड़ते हैं, जड़ों से मृदा अपरदन रोकते हैं, और वाष्पोत्सर्जन से वर्षा व भूजल पुनर्भरण बढ़ाते हैं।"
          ],
          "cells_en": [
            "Q6: How do forests improve air, soil & water?",
            "Absorb CO2 & emit O2, bind soil preventing erosion, and promote rainfall & groundwater recharge."
          ]
        }
      ]
    },
    "concept_md_hi": "### पाठ्यपुस्तक के प्रमुख प्रश्नों के विस्तृत उत्तर\n\n**प्रश्न 3 (क्या जल में रहने वाले जीव भी मृदा पर निर्भर हैं?):** हाँ! नदियों व वर्षा का जल स्थलीय मृदा से घुलनशील खनिज (नाइट्रेट, फॉस्फेट, कैल्शियम आदि) बहाकर तालाबों और महासागरों में पहुँचाता है। जलीय पौधे व प्लवक इन्हीं खनिजों से भोजन बनाते हैं, जिन पर मछलियाँ व अन्य जलीय जीव जीवित रहते हैं।\n\n**प्रश्न 4 (मौसम रिपोर्ट व पूर्वानुमान):** टेलीविज़न व समाचारपत्रों में मौसम की रिपोर्ट उपग्रह चित्रों, वायुदाब, आर्द्रता, तापमान और पवन की दिशा के मापन द्वारा तैयार की जाती है।\n\n**प्रश्न 6 (वनों की तीन प्रमुख भूमिकाएँ):**\n1. **वायु गुणवत्ता:** प्रकाश-संश्लेषण से $\\text{CO}_2$ अवशोषित कर $\\text{O}_2$ मुक्त करते हैं और ग्रीनहाउस प्रभाव घटाते हैं।\n2. **मृदा गुणवत्ता:** पेड़ों की जड़ें मिट्टी बाँधकर अपरदन रोकती हैं और गिरती पत्तियाँ सड़कर ह्यूमस बनाती हैं।\n3. **जल स्रोत:** वाष्पोत्सर्जन से वर्षा चक्र बनाए रखते हैं और पानी का प्रवाह धीमा कर भूजल स्तर बढ़ाते हैं।",
    "concept_md_en": "### Detailed Answers to Key Textbook Exercises\n\n**Q3 (Are aquatic organisms also dependent on soil?):** Yes! Rainwater and rivers dissolve minerals (nitrates, phosphates) from land soil and carry them into lakes and oceans, nourishing aquatic plants and plankton that feed all marine life.\n\n**Q4 (Weather Forecasting):** Weather reports rely on satellite imaging and continuous measurements of air pressure, humidity, temperature, and wind direction.\n\n**Q6 (Three Ecological Roles of Forests):**\n1. **Air quality:** Absorb $\\text{CO}_2$ and release $\\text{O}_2$, curbing global warming.\n2. **Soil quality:** Roots prevent erosion while decaying leaf litter enriches humus.\n3. **Water resources:** Transpiration sustains rainfall and roots enhance groundwater recharge.",
    "exam_tip_hi": "प्रश्न 6 (\"जंगल वायु, मृदा और जल की गुणवत्ता को कैसे प्रभावित करते हैं?\") 5-अंकीय दीर्घ प्रश्न के लिए सर्वोत्तम है — तीनों संसाधनों के अलग-अलग शीर्षक बनाकर उत्तर लिखें!",
    "exam_tip_en": "Q6 (How forests improve air, soil, and water) makes a high-scoring 5-mark answer — write three clear subheadings for Air, Soil, and Water!",
    "glossary_terms": [
      {
        "term_hi": "जैव-भूरासायनिक चक्र",
        "term_en": "Biogeochemical Cycle",
        "pronunciation_hi": "बायोजियोकेमिकल साइकल",
        "definition_hi": "जैवमंडल के जैविक और अजैविक घटकों के बीच जल, कार्बन, नाइट्रोजन व ऑक्सीजन जैसे तत्वों का चक्रीय प्रवाह।",
        "definition_en": "Cyclic circulation of water, carbon, nitrogen, and oxygen between biotic and abiotic components of the biosphere."
      },
      {
        "term_hi": "वाष्पोत्सर्जन",
        "term_en": "Transpiration",
        "pronunciation_hi": "ट्रांसपिरेशन",
        "definition_hi": "पौधों की पत्तियों के रंध्रों द्वारा जल का वाष्प रूप में वायुमंडल में मुक्त होना।",
        "definition_en": "Release of water vapour into the atmosphere through stomata of plant leaves."
      }
    ],
    "quick_check": {
      "q_hi": "वायुमंडल में कार्बन डाइऑक्साइड ($\\text{CO}_2$) को स्थिर (कम) करने की दो प्राकृतिक विधियाँ कौन-सी हैं?",
      "q_en": "Name the two natural ways by which atmospheric carbon dioxide ($\\text{CO}_2$) is fixed.",
      "answer_hi": "(1) हरे पौधों द्वारा **प्रकाश-संश्लेषण**, तथा (2) समुद्री जंतुओं द्वारा घुले कार्बोनेट से **कवच (Shells)** का निर्माण।",
      "answer_en": "(1) **Photosynthesis** by green plants, and (2) Formation of **carbonate shells** by marine animals."
    }
  },
  {
    "id": "sci9-15-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड कक्षा 9 वार्षिक परीक्षा प्रश्न बैंक एवं मॉडल प्रश्नोत्तर",
    "heading_en": "6. BSEB Class 9 Annual Exam Question Bank & Model Solutions",
    "analogy_hi": "बिहार बोर्ड कक्षा 9 की परीक्षा में अध्याय 15 से नाइट्रोजन चक्र (राइजोबियम), ग्रीनहाउस प्रभाव ($\\text{CO}_2$), ओजोन परत ($\\text{O}_3$/CFC), और मृदा अपरदन पर हर वर्ष सीधे प्रश्न पूछे जाते हैं।",
    "analogy_en": "BSEB Class 9 exams routinely test the nitrogen cycle (Rhizobium), greenhouse effect ($\\text{CO}_2$), ozone layer ($\\text{O}_3$/CFCs), and soil erosion.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "अध्याय 15 — BSEB परीक्षा के चारों जैव-भूरासायनिक चक्रों का संक्षिप्त सार",
      "title_en": "Chapter 15 — Quick BSEB Summary of All Four Biogeochemical Cycles",
      "caption_hi": "एक ही नज़र में चारों चक्रों के मुख्य घटक व प्रक्रियाएँ याद करें।",
      "caption_en": "Revise key organisms and processes of all four cycles at a glance.",
      "headers_hi": [
        "चक्र",
        "प्रमुख प्रक्रियाएँ / जीव",
        "वायुमंडल में प्रतिशत / भूमिका"
      ],
      "headers_en": [
        "Cycle",
        "Key Processes / Organisms",
        "Atmospheric Share / Role"
      ],
      "rows": [
        {
          "cells_hi": [
            "जल चक्र",
            "वाष्पीकरण, वाष्पोत्सर्जन, संघनन, वर्षण",
            "पृथ्वी का 75% भाग जल; कोशिकीय जीवन का आधार"
          ],
          "cells_en": [
            "Water Cycle",
            "Evaporation, transpiration, condensation, precipitation",
            "75% of Earth surface; base of cellular life"
          ]
        },
        {
          "cells_hi": [
            "नाइट्रोजन चक्र",
            "राइजोबियम, तड़ित, अमोनीकरण, नाइट्रीकरण, विनाइट्रीकरण",
            "वायु में 78% N2; प्रोटीन व DNA-RNA निर्माण"
          ],
          "cells_en": [
            "Nitrogen Cycle",
            "Rhizobium, lightning, ammonification, nitrification, denitrification",
            "78% N2 in air; builds proteins, DNA & RNA"
          ]
        },
        {
          "cells_hi": [
            "कार्बन चक्र",
            "प्रकाश-संश्लेषण (खपत), श्वसन व दहन (मुक्ति), समुद्री कवच",
            "वायु में 0.03-0.04% CO2; सभी जैव अणुओं का मूल"
          ],
          "cells_en": [
            "Carbon Cycle",
            "Photosynthesis (sink), respiration & combustion (source), shells",
            "0.03-0.04% CO2; backbone of all organic molecules"
          ]
        },
        {
          "cells_hi": [
            "ऑक्सीजन चक्र",
            "श्वसन-दहन (खपत) व प्रकाश-संश्लेषण (एकमात्र प्रमुख वापसी)",
            "वायु में 21% O2; श्वसन व समताप मंडल में O3 निर्माण"
          ],
          "cells_en": [
            "Oxygen Cycle",
            "Respiration/combustion (use) & Photosynthesis (main return)",
            "21% O2 in air; respiration & stratospheric O3 shield"
          ]
        }
      ]
    },
    "concept_md_hi": "### मॉडल प्रश्नोत्तर (BSEB वार्षिक परीक्षा पैटर्न)\n\n**1. (2 अंक) ग्रीनहाउस प्रभाव क्या है? दो प्रमुख ग्रीनहाउस गैसों के नाम लिखें।**\nउत्तर: वायुमंडल में उपस्थित कुछ गैसों द्वारा पृथ्वी से विकिरित ऊष्मा को अंतरिक्ष में जाने से रोककर वायुमंडल को गर्म रखना **ग्रीनहाउस प्रभाव** कहलाता है। दो प्रमुख ग्रीनहाउस गैसें: **कार्बन डाइऑक्साइड ($\\text{CO}_2$)** और **मीथेन ($\\text{CH}_4$)**।\n\n**2. (2 अंक) ओजोन परत हमारे लिए क्यों आवश्यक है और इसके क्षरण का मुख्य कारण क्या है?**\nउत्तर: समताप मंडल की ओजोन परत ($\\text{O}_3$) सूर्य से आने वाली हानिकारक **पराबैंगनी (UV) किरणों** को अवशोषित कर हमें त्वचा कैंसर व मोतियाबिंद से बचाती है। इसके क्षरण का मुख्य कारण **क्लोरोफ्लोरोकार्बन (CFCs)** है।\n\n**3. (5 अंक) नाइट्रोजन चक्र का आरेख सहित वर्णन करें।**\nउत्तर: वायुमंडलीय $\\text{N}_2$ ($78\\%$) का राइजोबियम जीवाणु व तड़ित द्वारा **स्थिरीकरण** $\\rightarrow$ पौधों व जंतुओं में प्रोटीन निर्माण $\\rightarrow$ अपघटकों द्वारा **अमोनीकरण** $\\rightarrow$ **नाइट्रीकरण** (नाइट्राइट व नाइट्रेट) $\\rightarrow$ **विनाइट्रीकरण** द्वारा पुनः स्वतंत्र $\\text{N}_2$ का वायुमंडल में लौटना।",
    "concept_md_en": "### Model Q&A (BSEB Annual Exam Pattern)\n\n**1. (2 Marks) What is the Greenhouse Effect? Name two major greenhouse gases.**\nAnswer: Trapping of radiated terrestrial heat by atmospheric gases that warms Earth surface is the **Greenhouse Effect**. Two main gases: **Carbon dioxide ($\\text{CO}_2$)** and **Methane ($\\text{CH}_4$)**.\n\n**2. (2 Marks) Why is the ozone layer vital and what mainly depletes it?**\nAnswer: The stratospheric ozone layer ($\\text{O}_3$) absorbs harmful solar **UV radiation**, protecting against skin cancer and cataracts. It is depleted primarily by **Chlorofluorocarbons (CFCs)**.\n\n**3. (5 Marks) Describe the Nitrogen Cycle with a neat diagram.**\nAnswer: Atmospheric $\\text{N}_2$ ($78\\%$) undergoes **fixation** (Rhizobium & lightning) $\\rightarrow$ plant/animal proteins $\\rightarrow$ **ammonification** $\\rightarrow$ **nitrification** (nitrites/nitrates) $\\rightarrow$ **denitrification** returning $\\text{N}_2$ to the atmosphere.",
    "exam_tip_hi": "नाइट्रोजन चक्र के 5-अंकीय उत्तर में चारों चरणों के हिंदी-अंग्रेज़ी नाम — **स्थिरीकरण, अमोनीकरण, नाइट्रीकरण, विनाइट्रीकरण** — तीर वाले चक्रीय आरेख में अवश्य दिखाएँ!",
    "exam_tip_en": "In a 5-mark Nitrogen Cycle answer, always draw a cyclic arrow chart labeling all 4 stages: **Fixation, Ammonification, Nitrification, Denitrification**!",
    "glossary_terms": [
      {
        "term_hi": "अम्ल वर्षा",
        "term_en": "Acid Rain",
        "pronunciation_hi": "एसिड रेन",
        "definition_hi": "वायुमंडलीय $\\text{SO}_2$ व $\\text{NO}_2$ गैसों के वर्षा जल में घुलकर अम्लीय वर्षा के रूप में बरसना।",
        "definition_en": "Rainfall rendered acidic when atmospheric $\\text{SO}_2$ and $\\text{NO}_2$ dissolve in rainwater."
      },
      {
        "term_hi": "क्लोरोफ्लोरोकार्बन (CFC)",
        "term_en": "Chlorofluorocarbons (CFCs)",
        "pronunciation_hi": "क्लोरोफ्लोरोकार्बन",
        "definition_hi": "फ्लोरीन व क्लोरीन युक्त स्थायी मानव-निर्मित कार्बन यौगिक जो समताप मंडल की ओजोन परत को नष्ट करते हैं।",
        "definition_en": "Stable man-made carbon compounds containing chlorine and fluorine that destroy stratospheric ozone."
      }
    ],
    "quick_check": {
      "q_hi": "सर्वप्रथम ओजोन परत में छिद्र (अत्यधिक क्षरण) किस महाद्वीप के ऊपर देखा गया था?",
      "q_en": "Above which continent was the ozone hole first discovered?",
      "answer_hi": "**अंटार्कटिका (Antarctica)** के ऊपर।",
      "answer_en": "Above **Antarctica**."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "Air Composition",
      "fact_hi": "पृथ्वी का वायुमंडल: 78% N2, 21% O2, 0.03-0.04% CO2 (शुक्र व मंगल पर 95-97% CO2)।",
      "fact_en": "Earth air: 78% N2, 21% O2, 0.03-0.04% CO2 (Venus & Mars have 95-97% CO2)."
    },
    {
      "tag": "Lichens Indicator",
      "fact_hi": "लाइकेन SO2 वायु प्रदूषण के संवेदनशील सूचक हैं तथा चट्टानों पर उगकर मृदा निर्माण भी करते हैं।",
      "fact_en": "Lichens are sensitive SO2 bio-indicators and pioneer organisms in soil formation."
    },
    {
      "tag": "Rhizobium",
      "fact_hi": "दलहनी पौधों की जड़ ग्रंथिकाओं में स्थित राइजोबियम जीवाणु नाइट्रोजन स्थिरीकरण करते हैं।",
      "fact_en": "Rhizobium bacteria in legume root nodules fix atmospheric nitrogen."
    },
    {
      "tag": "Ozone vs Greenhouse",
      "fact_hi": "ओजोन (O3) UV किरणें रोकती है और CFC से क्षरित होती है; ग्रीनहाउस प्रभाव मुख्यतः CO2 व CH4 से होता है।",
      "fact_en": "Ozone (O3) blocks UV and is depleted by CFCs; Greenhouse warming is driven mainly by CO2 & CH4."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "ओजोन परत क्षरण के लिए CO2 और ग्लोबल वार्मिंग के लिए CFC को मुख्य कारण लिख देना।",
      "mistake_en": "Swapping CO2 and CFCs between Global Warming and Ozone Depletion.",
      "fix_hi": "याद रखें: ग्लोबल वार्मिंग = CO2/CH4; ओजोन क्षरण = CFC!",
      "fix_en": "Remember: Global Warming = CO2/CH4; Ozone Depletion = CFCs!"
    },
    {
      "mistake_hi": "नाइट्रीकरण (Nitrification) और विनाइट्रीकरण (Denitrification) को एक ही समझ लेना।",
      "mistake_en": "Confusing Nitrification with Denitrification.",
      "fix_hi": "नाइट्रीकरण = अमोनिया से नाइट्रेट बनाना; विनाइट्रीकरण = नाइट्रेट से पुनः N2 गैस हवा में लौटाना।",
      "fix_en": "Nitrification turns ammonia into nitrates; Denitrification returns nitrates back to N2 gas."
    },
    {
      "mistake_hi": "श्वसन और प्रकाश-संश्लेषण में निकलने वाली गैसों की अदला-बदली करना।",
      "mistake_en": "Mixing up gases released by respiration vs photosynthesis.",
      "fix_hi": "प्रकाश-संश्लेषण = O2 छोड़ता है (CO2 लेता है); श्वसन = CO2 छोड़ता है (O2 लेता है)।",
      "fix_en": "Photosynthesis releases O2 (takes CO2); Respiration releases CO2 (takes O2)."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "नाइट्रोजन चक्र व राइजोबियम की भूमिका",
      "topic_en": "Nitrogen Cycle & Role of Rhizobium",
      "years": [
        "2022",
        "2023",
        "2024"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "ग्रीनहाउस प्रभाव व वैश्विक तापन",
      "topic_en": "Greenhouse Effect & Global Warming",
      "years": [
        "2021",
        "2023",
        "2024"
      ],
      "expected_marks": 2
    },
    {
      "topic_hi": "ओजोन परत (O3), UV सुरक्षा व CFC क्षरण",
      "topic_en": "Ozone Layer, UV Protection & CFC Depletion",
      "years": [
        "2022",
        "2024",
        "2025"
      ],
      "expected_marks": 2
    },
    {
      "topic_hi": "मृदा निर्माण के 4 कारक व मृदा अपरदन रोकथाम",
      "topic_en": "4 Factors of Soil Formation & Erosion Control",
      "years": [
        "2023",
        "2025"
      ],
      "expected_marks": 5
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
  'bseb-9-sci-ch15',
  2,
  'छात्र जलवायु नियंत्रण में वायुमंडल की भूमिका, मृदा निर्माण के 4 कारक, चारों जैव-भूरासायनिक चक्र (विशेषकर नाइट्रोजन चक्र), ग्रीनहाउस प्रभाव और ओजोन परत सुरक्षा को स्पष्ट रूप से समझा सकेंगे।',
  'Students will explain climate regulation by the atmosphere, 4 soil-forming factors, all 4 biogeochemical cycles (especially Nitrogen), the Greenhouse effect, and Ozone layer protection.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "वायुमंडल, समुद्री-थल समीर, जल प्रदूषण व मृदा निर्माण के 4 कारक",
    "phase_en": "Atmosphere, Sea-Land Breezes, Water Pollution & 4 Soil Builders",
    "teacher_action_hi": "धूप में एक कटोरी सूखी मिट्टी और एक कटोरी पानी रखकर 15 मिनट बाद छूकर दिखाएँ कि मिट्टी तेज़ी से गर्म होती है — इससे समुद्री समीर व वर्षा निर्माण समझाएँ। फिर सूर्य-जल-पवन-लाइकेन से मृदा निर्माण बताएँ।",
    "teacher_action_en": "Place a bowl of dry soil and a bowl of water in sunlight for 15 minutes to show soil heats faster — linking directly to sea breezes and rain. Then teach the 4 soil-forming factors.",
    "student_check_hi": "पूछें: चट्टानों पर सबसे पहले कौन-सा जीव उगकर मिट्टी बनाता है? (लाइकेन)",
    "student_check_en": "Ask: Which pioneer organism grows on rocks first to form soil? (Lichens)"
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "नाइट्रोजन-कार्बन-ऑक्सीजन चक्र, ग्रीनहाउस प्रभाव व ओजोन परत",
    "phase_en": "Biogeochemical Cycles, Greenhouse Effect & Ozone Layer",
    "teacher_action_hi": "बोर्ड पर 4-चरण नाइट्रोजन चक्र (स्थिरीकरण-अमोनीकरण-नाइट्रीकरण-विनाइट्रीकरण) खींचें। फिर दो कॉलम बनाकर ग्रीनहाउस प्रभाव (CO2) और ओजोन क्षरण (CFC) का स्पष्ट अंतर कराएँ।",
    "teacher_action_en": "Draw the 4-stage Nitrogen Cycle on the board. Then create a two-column contrast between Greenhouse Warming (CO2) and Ozone Layer Depletion (CFCs).",
    "student_check_hi": "पूछें: वायुमंडल में O2 वापस भेजने वाली एकमात्र बड़ी प्रक्रिया क्या है? ओजोन का सूत्र क्या है?",
    "student_check_en": "Ask: What is the main process returning O2 to air? What is the formula of ozone?"
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड सार: प्राकृतिक संपदा (Natural Resources)",
    "heading_en": "Blackboard Summary: Natural Resources",
    "points_hi": [
      "वायु: 78% N2, 21% O2, 0.03% CO2 | शुक्र/मंगल: 95-97% CO2",
      "मृदा निर्माण के 4 कारक: सूर्य, जल, पवन, जीव (लाइकेन व मॉस)",
      "नाइट्रोजन चक्र: राइजोबियम/तड़ित -> प्रोटीन -> अमोनीकरण -> नाइट्रीकरण -> विनाइट्रीकरण",
      "ग्रीनहाउस प्रभाव: CO2 व CH4 -> वैश्विक तापन (Global Warming)",
      "ओजोन परत (O3): UV किरणें रोकती है; CFC से अंटार्कटिका पर ओजोन छिद्र"
    ],
    "points_en": [
      "Air: 78% N2, 21% O2, 0.03% CO2 | Venus/Mars: 95-97% CO2",
      "4 Soil builders: Sun, Water, Wind, Organisms (Lichens & Moss)",
      "Nitrogen cycle: Rhizobium/lightning -> Protein -> Ammonification -> Nitrification -> Denitrification",
      "Greenhouse effect: CO2 & CH4 -> Global Warming",
      "Ozone layer (O3): Blocks UV rays; CFCs caused Antarctic ozone hole"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "मृदा अपरदन ट्रे प्रयोग व जड़-ग्रंथिका अवलोकन (शून्य-लागत गतिविधि)",
    "title_en": "Soil Erosion Tray Demo & Legume Root Nodule Check (Zero-Cost)",
    "materials_hi": "दो मिट्टी भरी थालियाँ (एक घास लगी, एक खाली मिट्टी), एक मग पानी, चने/मटर के पौधे की जड़",
    "materials_en": "Two trays of soil (one with grass, one bare), mug of water, uprooted gram/pea plant",
    "steps_hi": "दोनों तिरछी थालियों पर बराबर पानी डालकर दिखाएँ कि घास वाली थाली से साफ पानी और खाली मिट्टी से गँदला मिट्टी-युक्त पानी बहता है। चने की जड़ की छोटी गुलाबी ग्रंथिकाएँ (राइजोबियम घर) दिखाएँ।",
    "steps_en": "Pour equal water over both tilted trays to show grass roots hold topsoil while bare soil washes away. Show tiny nodules on gram roots where Rhizobium lives."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "ग्रीनहाउस प्रभाव और ओजोन परत क्षरण में 3 अंतर तालिका बनाकर लिखें।",
    "task_en": "Tabulate 3 differences between the Greenhouse Effect and Ozone Layer Depletion."
  },
  {
    "level": "BOARD",
    "task_hi": "प्रकृति में नाइट्रोजन चक्र का स्वच्छ नामांकित आरेख बनाकर चारों चरणों को संक्षेप में समझाएँ।",
    "task_en": "Draw a neat labeled Nitrogen Cycle diagram and briefly explain all four stages."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "अपने गाँव या मोहल्ले में जल और मृदा प्रदूषण के 3 स्थानीय स्रोत पहचानें और उन्हें रोकने की व्यावहारिक कार्ययोजना लिखें।",
    "task_en": "Identify 3 local sources of water and soil pollution in your village/town and draft a practical prevention plan."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र मानते हैं कि पौधे हवा से सीधे नाइट्रोजन गैस (N2) सोखकर प्रोटीन बना लेते हैं।",
    "misconception_en": "Students think plants directly absorb N2 gas from air to make proteins.",
    "correction_hi": "स्पष्ट करें कि पौधे N2 को सीधे नहीं ले सकते — पहले राइजोबियम या तड़ित उसे घुलनशील नाइट्रेट में बदलते हैं।",
    "correction_en": "Clarify that plants cannot use free N2 — Rhizobium or lightning must first convert it into soluble nitrates."
  },
  {
    "misconception_hi": "छात्र ओजोन छिद्र (CFC) और ग्लोबल वार्मिंग (CO2) को एक ही घटना मान लेते हैं।",
    "misconception_en": "Students conflate the ozone hole (CFCs) with global warming (CO2).",
    "correction_hi": "दोनों की अलग परत, अलग गैस और अलग प्रभाव (UV त्वचा कैंसर बनाम वैश्विक तापमान वृद्धि) स्पष्ट करें।",
    "correction_en": "Keep layers, gases, and impacts distinct: UV skin cancer (CFC/O3) vs rising global temperature (CO2)."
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
    '10000030-0015-4000-8000-000000000001', 'bseb-9-sci', 'bseb-9-sci-ch15', 'Nitrogen Cycle Stages', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Class 9',
    'नाइट्रोजन चक्र के चार मुख्य चरण और राइजोबियम का स्थान क्या है?',
    'What are the four main stages of the Nitrogen Cycle and where does Rhizobium live?',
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
  "front_hi": "नाइट्रोजन चक्र के 4 प्रमुख चरण और राइजोबियम जीवाणु का निवास स्थान बताएँ।",
  "front_en": "Name the 4 main stages of the Nitrogen Cycle and the habitat of Rhizobium bacteria.",
  "back_hi": "4 चरण: 1) स्थिरीकरण (Fixation), 2) अमोनीकरण (Ammonification), 3) नाइट्रीकरण (Nitrification), 4) विनाइट्रीकरण (Denitrification)। राइजोबियम दलहनी पौधों की जड़ ग्रंथिकाओं में रहता है।",
  "back_en": "4 Stages: 1) Fixation, 2) Ammonification, 3) Nitrification, 4) Denitrification. Rhizobium lives in root nodules of leguminous plants.",
  "mnemonic_hi": "स्थिरीकरण -> अमोनीकरण -> नाइट्रीकरण -> विनाइट्रीकरण!",
  "mnemonic_en": "Fix -> Ammonify -> Nitrify -> Denitrify!"
}$json$::jsonb,
    true
  ),
  (
    '10000030-0015-4000-8000-000000000002', 'bseb-9-sci', 'bseb-9-sci-ch15', 'Greenhouse vs Ozone', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Class 9',
    'ग्रीनहाउस गैसें और ओजोन परत को नष्ट करने वाली गैस कौन-सी हैं?',
    'Which gases cause the Greenhouse Effect vs Ozone Layer Depletion?',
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
  "front_hi": "ग्रीनहाउस प्रभाव (वैश्विक तापन) और ओजोन परत (O3) क्षरण के लिए जिम्मेदार मुख्य गैसें बताएँ।",
  "front_en": "State the primary gases responsible for Global Warming vs Ozone Layer (O3) Depletion.",
  "back_hi": "ग्रीनहाउस गैसें: CO2 और मीथेन (CH4) | ओजोन क्षरण गैस: क्लोरोफ्लोरोकार्बन (CFCs)। ओजोन UV किरणों को रोकती है।",
  "back_en": "Greenhouse gases: CO2 and Methane (CH4) | Ozone depleter: Chlorofluorocarbons (CFCs). Ozone shields against UV rays.",
  "mnemonic_hi": "गर्मी = CO2/CH4; ओजोन छिद्र = CFC!",
  "mnemonic_en": "Warming = CO2/CH4; Ozone Hole = CFC!"
}$json$::jsonb,
    true
  ),
  (
    '10000030-0015-4000-8000-000000000003', 'bseb-9-sci', 'bseb-9-sci-ch15', 'Natural Resources Phenomena Match', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB Class 9',
    'स्तंभ A के प्राकृतिक घटक/जीव को स्तंभ B की सही भूमिका से मिलाएँ:',
    'Match each environmental factor/organism in Column A with its exact role in Column B:',
    NULL, NULL,
    'राइजोबियम नाइट्रोजन स्थिर करता है, लाइकेन SO2 सूचक है, CFC ओजोन नष्ट करता है।',
    'Rhizobium fixes nitrogen, lichens indicate SO2, CFCs deplete ozone.',
    'राइजोबियम (नाइट्रोजन स्थिरीकरण), लाइकेन (SO2 सूचक व मृदा निर्माण), CFC (ओजोन क्षरण), CO2 (ग्रीनहाउस प्रभाव)।',
    'Rhizobium (N2 fixation), Lichens (SO2 bio-indicator), CFCs (Ozone depletion), CO2 (Greenhouse effect).',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "सही जोड़े मिलाएँ",
  "instruction_en": "Match each factor to its environmental role",
  "pairs": [
    {
      "id": "n1",
      "left_hi": "राइजोबियम (Rhizobium)",
      "left_en": "Rhizobium",
      "right_hi": "दलहन जड़ों में नाइट्रोजन स्थिरीकरण",
      "right_en": "Nitrogen fixation in legume roots"
    },
    {
      "id": "n2",
      "left_hi": "लाइकेन (Lichens)",
      "left_en": "Lichens",
      "right_hi": "SO2 प्रदूषण सूचक व चट्टान अपक्षय",
      "right_en": "SO2 pollution indicator & rock weathering"
    },
    {
      "id": "n3",
      "left_hi": "क्लोरोफ्लोरोकार्बन (CFC)",
      "left_en": "Chlorofluorocarbons (CFC)",
      "right_hi": "ओजोन परत (O3) का क्षरण",
      "right_en": "Ozone layer (O3) depletion"
    },
    {
      "id": "n4",
      "left_hi": "कार्बन डाइऑक्साइड (CO2)",
      "left_en": "Carbon dioxide (CO2)",
      "right_hi": "ग्रीनहाउस प्रभाव व वैश्विक तापन",
      "right_en": "Greenhouse effect & global warming"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000030-0015-4000-8000-000000000004', 'bseb-9-sci', 'bseb-9-sci-ch15', 'Carbon-Oxygen Cycle Diagram', 'PRACTICE', 'DIAGRAM_LABEL', 'BOARD', 'BSEB Class 9',
    'प्रकृति के कार्बन-ऑक्सीजन संतुलन चक्र में प्रक्रिया (1), (2) और (3) को पहचानें:',
    'Identify processes (1), (2), and (3) in the natural Carbon-Oxygen balance diagram:',
    NULL, NULL,
    'पौधे CO2 लेकर O2 छोड़ते हैं (प्रकाश-संश्लेषण); जीव व ईंधन O2 लेकर CO2 छोड़ते हैं।',
    'Plants absorb CO2 & release O2 (photosynthesis); animals & fuels consume O2 & emit CO2.',
    '(1) प्रकाश-संश्लेषण (CO2 -> O2), (2) श्वसन (O2 -> CO2), (3) जीवाश्म ईंधन दहन (CO2 उत्सर्जन)।',
    '(1) Photosynthesis (CO2 -> O2), (2) Respiration (O2 -> CO2), (3) Fossil fuel combustion (CO2 emission).',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    $json${
  "kind": "DIAGRAM_LABEL",
  "instruction_hi": "चक्र में 1, 2 और 3 की सही प्रक्रिया चुनें",
  "instruction_en": "Select the exact process for markers 1, 2, and 3",
  "diagram": {
    "type": "SVG_DIAGRAM",
    "title_hi": "प्रकृति में कार्बन व ऑक्सीजन का चक्रीय संतुलन",
    "title_en": "Cyclic Balance of Carbon & Oxygen in Nature",
    "caption_hi": "वायुमंडल, हरे पौधों और जंतुओं/उद्योगों के बीच तीन मुख्य प्रक्रियाएँ चिह्नित हैं।",
    "caption_en": "Three major gas-exchange processes are marked across atmosphere, plants, and consumers.",
    "viewBox": "0 0 560 230",
    "elements": [
      {
        "kind": "rect",
        "x": 185,
        "y": 18,
        "width": 190,
        "height": 42,
        "rx": 8,
        "fill": "#DBEAFE",
        "stroke": "#1E3A8A",
        "strokeWidth": 2
      },
      {
        "kind": "rect",
        "x": 40,
        "y": 155,
        "width": 165,
        "height": 48,
        "rx": 8,
        "fill": "#DCFCE7",
        "stroke": "#059669",
        "strokeWidth": 2
      },
      {
        "kind": "rect",
        "x": 355,
        "y": 155,
        "width": 165,
        "height": 48,
        "rx": 8,
        "fill": "#FEF3C7",
        "stroke": "#D97706",
        "strokeWidth": 2
      },
      {
        "kind": "arrow",
        "x1": 215,
        "y1": 60,
        "x2": 122,
        "y2": 150,
        "stroke": "#059669",
        "strokeWidth": 3
      },
      {
        "kind": "arrow",
        "x1": 435,
        "y1": 152,
        "x2": 345,
        "y2": 60,
        "stroke": "#DC2626",
        "strokeWidth": 3
      },
      {
        "kind": "arrow",
        "x1": 205,
        "y1": 179,
        "x2": 350,
        "y2": 179,
        "stroke": "#1E3A8A",
        "strokeWidth": 3
      },
      {
        "kind": "circle",
        "cx": 168,
        "cy": 105,
        "r": 8,
        "fill": "#059669"
      },
      {
        "kind": "circle",
        "cx": 278,
        "cy": 179,
        "r": 8,
        "fill": "#1E3A8A"
      },
      {
        "kind": "circle",
        "cx": 392,
        "cy": 105,
        "r": 8,
        "fill": "#DC2626"
      },
      {
        "kind": "label",
        "x": 280,
        "y": 44,
        "text_hi": "वायुमंडलीय CO2 व O2",
        "text_en": "Atmospheric CO2 & O2",
        "fill": "#1E3A8A",
        "fontSize": 13,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "label",
        "x": 122,
        "y": 184,
        "text_hi": "हरे पौधे (उत्पादक)",
        "text_en": "Green Plants",
        "fill": "#065F46",
        "fontSize": 13,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "label",
        "x": 438,
        "y": 184,
        "text_hi": "जंतु व ईंधन दहन",
        "text_en": "Animals & Fuels",
        "fill": "#92400E",
        "fontSize": 13,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "label",
        "x": 145,
        "y": 100,
        "text_hi": "(1)",
        "text_en": "(1)",
        "fill": "#059669",
        "fontSize": 15,
        "anchor": "end",
        "bold": true
      },
      {
        "kind": "label",
        "x": 278,
        "y": 162,
        "text_hi": "(2)",
        "text_en": "(2)",
        "fill": "#1E3A8A",
        "fontSize": 15,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "label",
        "x": 416,
        "y": 100,
        "text_hi": "(3)",
        "text_en": "(3)",
        "fill": "#DC2626",
        "fontSize": 15,
        "anchor": "start",
        "bold": true
      }
    ]
  },
  "hotspots": [
    {
      "id": "h1",
      "x": 168,
      "y": 105,
      "label_code": "1",
      "answer_hi": "प्रकाश-संश्लेषण (CO2 अवशोषण)",
      "answer_en": "Photosynthesis (CO2 absorption)",
      "options_hi": [
        "प्रकाश-संश्लेषण (CO2 अवशोषण)",
        "ऑक्सीजन व भोजन का प्रवाह",
        "श्वसन व दहन (CO2 मुक्ति)"
      ],
      "options_en": [
        "Photosynthesis (CO2 absorption)",
        "Flow of O2 and organic food",
        "Respiration & Combustion (CO2 release)"
      ]
    },
    {
      "id": "h2",
      "x": 278,
      "y": 179,
      "label_code": "2",
      "answer_hi": "ऑक्सीजन व भोजन का प्रवाह",
      "answer_en": "Flow of O2 and organic food",
      "options_hi": [
        "प्रकाश-संश्लेषण (CO2 अवशोषण)",
        "ऑक्सीजन व भोजन का प्रवाह",
        "श्वसन व दहन (CO2 मुक्ति)"
      ],
      "options_en": [
        "Photosynthesis (CO2 absorption)",
        "Flow of O2 and organic food",
        "Respiration & Combustion (CO2 release)"
      ]
    },
    {
      "id": "h3",
      "x": 392,
      "y": 105,
      "label_code": "3",
      "answer_hi": "श्वसन व दहन (CO2 मुक्ति)",
      "answer_en": "Respiration & Combustion (CO2 release)",
      "options_hi": [
        "प्रकाश-संश्लेषण (CO2 अवशोषण)",
        "ऑक्सीजन व भोजन का प्रवाह",
        "श्वसन व दहन (CO2 मुक्ति)"
      ],
      "options_en": [
        "Photosynthesis (CO2 absorption)",
        "Flow of O2 and organic food",
        "Respiration & Combustion (CO2 release)"
      ]
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000030-0015-4000-8000-000000000005', 'bseb-9-sci', 'bseb-9-sci-ch15', 'Ozone Layer Protection Rule', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB Class 9',
    'ओजोन परत के सुरक्षात्मक कार्य पर सटीक वैज्ञानिक वाक्य बनाएँ:',
    'Assemble the exact scientific statement describing the protective role of the ozone layer:',
    NULL, NULL,
    'ओजोन परत सूर्य से आने वाली किन हानिकारक किरणों को रोकती है?',
    'Which harmful solar rays does the ozone layer absorb?',
    'समताप मंडल की ओजोन परत सूर्य की हानिकारक पराबैंगनी किरणों को पृथ्वी पर आने से रोकती है।',
    'The stratospheric ozone layer prevents harmful solar ultraviolet rays from reaching Earth.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "सही क्रम में शब्द जोड़कर ओजोन परत का कार्य लिखें:",
  "prompt_en": "Arrange tokens to describe the function of the ozone layer:",
  "grammar_formula": "Ozone layer (O3) -> Blocks harmful UV rays from Sun",
  "tokens": [
    "ओजोन",
    "परत",
    "सूर्य",
    "की",
    "हानिकारक",
    "पराबैंगनी",
    "किरणों",
    "को",
    "पृथ्वी",
    "पर",
    "आने",
    "से",
    "रोकती",
    "है"
  ],
  "distractors": [
    "अवरक्त",
    "बढ़ाती",
    "रेडियो"
  ],
  "correct_sentence": "ओजोन परत सूर्य की हानिकारक पराबैंगनी किरणों को पृथ्वी पर आने से रोकती है",
  "pronunciation_hi": "ओजोन परत सूर्य की हानिकारक पराबैंगनी किरणों को पृथ्वी पर आने से रोकती है"
}$json$::jsonb,
    true
  ),
  (
    '10000030-0015-4000-8000-000000000006', 'bseb-9-sci', 'bseb-9-sci-ch15', 'Lichen Air Quality Survey', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB Class 9',
    'पर्यावरण सर्वेक्षण परिदृश्य: विज्ञान क्लब के छात्रों ने देखा कि दूर गाँव के आम के पेड़ों की छाल पर हरे-सफ़ेद **लाइकेन (Lichens)** खूब उगे हैं, परंतु व्यस्त राष्ट्रीय राजमार्ग के किनारे के पेड़ों पर लाइकेन बिल्कुल नहीं हैं। इसका वैज्ञानिक निष्कर्ष क्या है?',
    'Environmental Survey Scenario: Science club students notice abundant **lichens** on village mango tree bark, but zero lichens along a busy national highway. What is the scientific conclusion?',
    NULL, NULL,
    'लाइकेन किस वायु प्रदूषक गैस के प्रति अत्यंत संवेदनशील होते हैं?',
    'Lichens are highly sensitive to which air-polluting gas?',
    'लाइकेन वाहनों के धुएँ से निकलने वाली सल्फर डाइऑक्साइड ($\text{SO}_2$) गैस के प्रति अत्यंत संवेदनशील होते हैं; राजमार्ग पर उनकी अनुपस्थिति उच्च वायु प्रदूषण दर्शाती है।',
    'Lichens are extremely sensitive to sulphur dioxide ($\text{SO}_2$) from vehicle exhaust; their absence along the highway proves high air pollution.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "RIBBON_DETECTIVE",
  "scene_title_hi": "लाइकेन जैव-सूचक पर्यावरण सर्वेक्षण",
  "scene_title_en": "Lichen Bio-Indicator Air Quality Lab",
  "prompt_hi": "सही वैज्ञानिक निष्कर्ष चुनें:",
  "prompt_en": "Choose the accurate scientific conclusion:",
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "राजमार्ग की हवा गाँव की तुलना में अधिक स्वच्छ है",
      "label_en": "Highway air is cleaner than village air"
    },
    {
      "id": "c2",
      "icon": "Sparkles",
      "label_hi": "लाइकेन केवल शोर वाली जगहों पर उगते हैं",
      "label_en": "Lichens only grow in noisy locations"
    },
    {
      "id": "c3",
      "icon": "Search",
      "label_hi": "राजमार्ग पर वाहन धुएँ से SO2 वायु प्रदूषण अधिक है, क्योंकि लाइकेन SO2 के संवेदनशील सूचक हैं",
      "label_en": "High SO2 air pollution from highway traffic kills lichens, which are sensitive SO2 indicators"
    },
    {
      "id": "c4",
      "icon": "List",
      "label_hi": "राजमार्ग के पेड़ों में नाइट्रोजन की कमी है",
      "label_en": "Highway trees simply lack soil nitrogen"
    }
  ],
  "correct_choice_id": "c3"
}$json$::jsonb,
    true
  ),
  (
    '10000030-0015-4000-8000-000000000007', 'bseb-9-sci', 'bseb-9-sci-ch15', 'Ozone Chemical Formula', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'पृथ्वी को पराबैंगनी (UV) किरणों से बचाने वाली ओजोन गैस का रासायनिक सूत्र क्या है?',
    'What is the chemical formula of ozone gas that shields Earth from UV rays?',
    $json$[{"key":"A","text_hi":"$\\text{O}_3$","text_en":"$\\text{O}_3$"},{"key":"B","text_hi":"$\\text{O}_2$","text_en":"$\\text{O}_2$"},{"key":"C","text_hi":"$\\text{CO}_2$","text_en":"$\\text{CO}_2$"},{"key":"D","text_hi":"$\\text{NO}_2$","text_en":"$\\text{NO}_2$"}]$json$::jsonb, 'A',
    'ओजोन ऑक्सीजन का त्रिपरमाणुक (3 परमाणु वाला) अणु है।',
    'Ozone is a triatomic molecule of oxygen.',
    'ओजोन का सूत्र $\text{O}_3$ है जो समताप मंडल में पराबैंगनी किरणों को अवशोषित करती है।',
    'Ozone has formula $\text{O}_3$ and absorbs ultraviolet rays in the stratosphere.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000030-0015-4000-8000-000000000008', 'bseb-9-sci', 'bseb-9-sci-ch15', 'Ozone Depleting Gas', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    'वायुमंडल की ओजोन परत के क्षरण (ओजोन छिद्र) के लिए मुख्य रूप से कौन-सा मानव-निर्मित यौगिक उत्तरदायी है?',
    'Which man-made compound is primarily responsible for depleting the ozone layer?',
    $json$[{"key":"A","text_hi":"नाइट्रोजन ($\\text{N}_2$)","text_en":"Nitrogen ($\\text{N}_2$)"},{"key":"B","text_hi":"क्लोरोफ्लोरोकार्बन (CFC)","text_en":"Chlorofluorocarbons (CFCs)"},{"key":"C","text_hi":"ऑक्सीजन ($\\text{O}_2$)","text_en":"Oxygen ($\\text{O}_2$)"},{"key":"D","text_hi":"आर्गन (Ar)","text_en":"Argon (Ar)"}]$json$::jsonb, 'B',
    'यह पहले रेफ्रिजरेटर और एरोसोल स्प्रे में प्रयुक्त होता था।',
    'Formerly used widely in refrigerators, ACs, and aerosol sprays.',
    'क्लोरोफ्लोरोकार्बन (CFCs) समताप मंडल में पहुँचकर $\text{O}_3$ अणुओं को तोड़ देते हैं।',
    'CFCs reach the stratosphere and catalytically break down $\text{O}_3$ molecules.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000030-0015-4000-8000-000000000009', 'bseb-9-sci', 'bseb-9-sci-ch15', 'Atmospheric Nitrogen Percentage', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2022',
    'पृथ्वी के वायुमंडल में नाइट्रोजन ($\text{N}_2$) गैस का प्रतिशत लगभग कितना है?',
    'Approximately what percentage of Earth atmosphere consists of Nitrogen ($\text{N}_2$) gas?',
    $json$[{"key":"A","text_hi":"$21\\%$","text_en":"$21\\%$"},{"key":"B","text_hi":"$0.03\\%$","text_en":"$0.03\\%$"},{"key":"C","text_hi":"$78\\%$","text_en":"$78\\%$"},{"key":"D","text_hi":"$95\\%$","text_en":"$95\\%$"}]$json$::jsonb, 'C',
    'यह हमारे वायुमंडल की सबसे प्रचुर गैस है।',
    'It is the most abundant gas in Earth atmosphere.',
    'वायुमंडल में $78\%$ नाइट्रोजन, $21\%$ ऑक्सीजन और $0.03$-$0.04\%$ कार्बन डाइऑक्साइड होती है।',
    'Earth atmosphere contains $78\%$ nitrogen, $21\%$ oxygen, and $0.03$-$0.04\%$ carbon dioxide.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000030-0015-4000-8000-000000000010', 'bseb-9-sci', 'bseb-9-sci-ch15', 'Nitrogen Fixing Bacteria', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    'दलहनी (फलीदार) पौधों की जड़ ग्रंथिकाओं में पाया जाने वाला नाइट्रोजन-स्थिरीकरण जीवाणु कौन-सा है?',
    'Which nitrogen-fixing bacterium lives inside the root nodules of leguminous plants?',
    $json$[{"key":"A","text_hi":"लैक्टोबैसिलस","text_en":"Lactobacillus"},{"key":"B","text_hi":"प्लाज्मोडियम","text_en":"Plasmodium"},{"key":"C","text_hi":"ईस्ट (खमीर)","text_en":"Yeast"},{"key":"D","text_hi":"राइजोबियम (Rhizobium)","text_en":"Rhizobium"}]$json$::jsonb, 'D',
    'यह वायुमंडलीय $\text{N}_2$ को पौधों के लिए उपयोगी नाइट्रेट में बदलता है।',
    'It converts atmospheric $\text{N}_2$ into plant-usable nitrates.',
    'राइजोबियम जीवाणु दलहनी फसलों की जड़ ग्रंथिकाओं में सहजीवी रूप से रहकर नाइट्रोजन स्थिरीकरण करता है।',
    'Rhizobium lives symbiotically in legume root nodules and fixes atmospheric nitrogen.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000030-0015-4000-8000-000000000011', 'bseb-9-sci', 'bseb-9-sci-ch15', 'Greenhouse Gases', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2023',
    'निम्नलिखित में से कौन-सी गैसें प्रमुख ग्रीनहाउस गैसें हैं जो वैश्विक तापन (Global Warming) बढ़ाती हैं?',
    'Which gases are major greenhouse gases driving Global Warming?',
    $json$[{"key":"A","text_hi":"कार्बन डाइऑक्साइड ($\\text{CO}_2$) और मीथेन ($\\text{CH}_4$)","text_en":"Carbon dioxide ($\\text{CO}_2$) and Methane ($\\text{CH}_4$)"},{"key":"B","text_hi":"ऑक्सीजन और नाइट्रोजन","text_en":"Oxygen and Nitrogen"},{"key":"C","text_hi":"हीलियम और नियॉन","text_en":"Helium and Neon"},{"key":"D","text_hi":"हाइड्रोजन और आर्गन","text_en":"Hydrogen and Argon"}]$json$::jsonb, 'A',
    'ये गैसें पृथ्वी से निकलने वाली ऊष्मा को वायुमंडल में रोक लेती हैं।',
    'These gases trap outgoing infrared heat in the atmosphere.',
    '$\text{CO}_2$ और $\text{CH}_4$ प्रमुख ग्रीनहाउस गैसें हैं जिनकी अधिकता से वैश्विक तापन होता है।',
    '$\text{CO}_2$ and $\text{CH}_4$ are primary greenhouse gases responsible for global warming.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000030-0015-4000-8000-000000000012', 'bseb-9-sci', 'bseb-9-sci-ch15', 'Oxygen Return Process', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    'प्रकृति में वह कौन-सी एकमात्र प्रमुख प्रक्रिया है जिसके द्वारा ऑक्सीजन ($\text{O}_2$) पुनः वायुमंडल में लौटती है?',
    'Which single major natural process returns Oxygen ($\text{O}_2$) back to the atmosphere?',
    $json$[{"key":"A","text_hi":"श्वसन (Respiration)","text_en":"Respiration"},{"key":"B","text_hi":"प्रकाश-संश्लेषण (Photosynthesis)","text_en":"Photosynthesis"},{"key":"C","text_hi":"दहन (Combustion)","text_en":"Combustion"},{"key":"D","text_hi":"विनाइट्रीकरण (Denitrification)","text_en":"Denitrification"}]$json$::jsonb, 'B',
    'हरे पौधे सूर्य के प्रकाश में भोजन बनाते समय यह गैस मुक्त करते हैं।',
    'Green plants release this gas while making food in sunlight.',
    'श्वसन व दहन ऑक्सीजन खर्च करते हैं, जबकि केवल प्रकाश-संश्लेषण इसे बड़े पैमाने पर वायुमंडल में वापस लौटाता है।',
    'Respiration and combustion consume O2, while photosynthesis is the sole major process replenishing it.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000030-0015-4000-8000-000000000013', 'bseb-9-sci', 'bseb-9-sci-ch15', 'Soil Pioneer Organism', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2025',
    'कठोर चट्टानों की सतह पर सबसे पहले उगकर रासायनिक पदार्थों द्वारा उन्हें मिट्टी के चूर्ण में बदलने वाला जीव कौन-सा है?',
    'Which pioneer organism grows on bare rocks and releases substances that powder them into fine soil?',
    $json$[{"key":"A","text_hi":"फर्न (Fern)","text_en":"Fern"},{"key":"B","text_hi":"आम का वृक्ष","text_en":"Mango tree"},{"key":"C","text_hi":"लाइकेन (Lichens)","text_en":"Lichens"},{"key":"D","text_hi":"अमीबा","text_en":"Amoeba"}]$json$::jsonb, 'C',
    'यही जीव $\text{SO}_2$ वायु प्रदूषण का संवेदनशील सूचक भी है!',
    'The same organism also acts as a sensitive $\text{SO}_2$ bio-indicator!',
    'लाइकेन चट्टानों पर उगकर ऐसे पदार्थ स्रावित करते हैं जो चट्टान को बारीक चूर्ण बनाकर मृदा निर्माण की शुरुआत करते हैं।',
    'Lichens weather bare rocks into thin soil layers, initiating soil formation.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000030-0015-4000-8000-000000000014', 'bseb-9-sci', 'bseb-9-sci-ch15', 'Venus & Mars Atmosphere', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2024',
    'शुक्र (Venus) और मंगल (Mars) ग्रहों के वायुमंडल का $95\%$ से $97\%$ भाग किस गैस से बना है?',
    'About $95\%$ to $97\%$ of the atmospheres of Venus and Mars is composed of which gas?',
    $json$[{"key":"A","text_hi":"ऑक्सीजन ($\\text{O}_2$)","text_en":"Oxygen ($\\text{O}_2$)"},{"key":"B","text_hi":"नाइट्रोजन ($\\text{N}_2$)","text_en":"Nitrogen ($\\text{N}_2$)"},{"key":"C","text_hi":"ओजोन ($\\text{O}_3$)","text_en":"Ozone ($\\text{O}_3$)"},{"key":"D","text_hi":"कार्बन डाइऑक्साइड ($\\text{CO}_2$)","text_en":"Carbon dioxide ($\\text{CO}_2$)"}]$json$::jsonb, 'D',
    'यही कारण है कि उन ग्रहों पर पृथ्वी जैसा जीवन नहीं पाया गया है।',
    'That extreme concentration prevents Earth-like life there.',
    'शुक्र व मंगल ग्रहों के वायुमंडल में मुख्य घटक कार्बन डाइऑक्साइड ($95$-$97\%$) है।',
    'Carbon dioxide makes up $95$-$97\%$ of the atmospheres of Venus and Mars.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000030-0015-4000-8000-000000000015', 'bseb-9-sci', 'bseb-9-sci-ch15', 'Acid Rain Gases', 'EXAM_ONLY', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'अम्ल वर्षा (Acid Rain) मुख्य रूप से किन गैसों के वर्षा जल में घुलने से होती है?',
    'Acid rain is mainly caused when which gases dissolve in rainwater?',
    $json$[{"key":"A","text_hi":"सल्फर डाइऑक्साइड ($\\text{SO}_2$) और नाइट्रोजन ऑक्साइड ($\\text{NO}_2$)","text_en":"Sulphur dioxide ($\\text{SO}_2$) and Nitrogen oxides ($\\text{NO}_2$)"},{"key":"B","text_hi":"ऑक्सीजन और हीलियम","text_en":"Oxygen and Helium"},{"key":"C","text_hi":"हाइड्रोजन और नियॉन","text_en":"Hydrogen and Neon"},{"key":"D","text_hi":"मीथेन और आर्गन","text_en":"Methane and Argon"}]$json$::jsonb, 'A',
    'जीवाश्म ईंधन (कोयला-पेट्रोल) जलने से निकलने वाले अम्लीय ऑक्साइड।',
    'Acidic oxides released by burning coal and petroleum.',
    'जीवाश्म ईंधन के दहन से निकले $\text{SO}_2$ और $\text{NO}_2$ वर्षा जल से क्रिया कर अम्ल वर्षा बनाते हैं।',
    '$\text{SO}_2$ and $\text{NO}_2$ from fossil fuel combustion react with rainwater to form acid rain.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000030-0015-4000-8000-000000000016', 'bseb-9-sci', 'bseb-9-sci-ch15', 'Soil Erosion Prevention', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Class 9',
    'मृदा अपरदन (Soil Erosion) को रोकने का सबसे प्रभावी प्राकृतिक उपाय कौन-सा है?',
    'What is the most effective natural measure to prevent soil erosion?',
    $json$[{"key":"A","text_hi":"वनों की अत्यधिक कटाई","text_en":"Large-scale deforestation"},{"key":"B","text_hi":"वृक्षारोपण (पेड़-पौधे लगाना)","text_en":"Afforestation (planting trees & vegetation)"},{"key":"C","text_hi":"अत्यधिक पशु चारण","text_en":"Overgrazing by cattle"},{"key":"D","text_hi":"रासायनिक कीटनाशक छिड़काव","text_en":"Spraying chemical pesticides"}]$json$::jsonb, 'B',
    'किसकी जड़ें मिट्टी के कणों को कसकर बाँधे रखती हैं?',
    'Whose roots tightly bind topsoil particles together?',
    'पेड़-पौधों की जड़ें मिट्टी को जकड़े रखती हैं, इसलिए वृक्षारोपण मृदा अपरदन रोकने का सर्वश्रेष्ठ उपाय है।',
    'Plant roots anchor topsoil firmly, making afforestation the best defence against erosion.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000030-0015-4000-8000-000000000017', 'bseb-9-sci', 'bseb-9-sci-ch15', 'Humus Function in Soil', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Class 9',
    'मृदा में उपस्थित ह्यूमस (Humus) का प्रमुख कार्य क्या है?',
    'What is the primary role of humus present in topsoil?',
    $json$[{"key":"A","text_hi":"मिट्टी को पत्थर जैसा कठोर बनाना","text_en":"Hardening soil into solid rock"},{"key":"B","text_hi":"पानी को मिट्टी के अंदर जाने से रोकना","text_en":"Blocking water entry into soil"},{"key":"C","text_hi":"मृदा को सरंध्र बनाना ताकि जल व वायु भीतर जा सकें","text_en":"Making soil porous so water and air can penetrate deeply"},{"key":"D","text_hi":"मिट्टी के सभी सूक्ष्मजीवों को नष्ट करना","text_en":"Killing all beneficial soil microbes"}]$json$::jsonb, 'C',
    'ह्यूमस सड़े-गले कार्बनिक पदार्थ हैं जो जड़ों को हवा और पानी पहुँचाते हैं।',
    'Humus is decayed organic matter improving aeration and water absorption.',
    'ह्यूमस मृदा को सरंध्र (Porous) बनाता है, जलधारण क्षमता बढ़ाता है और पौधों को पोषक प्रदान करता है।',
    'Humus makes soil porous, boosts water retention, and supplies plant nutrients.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000030-0015-4000-8000-000000000018', 'bseb-9-sci', 'bseb-9-sci-ch15', 'Denitrification Definition', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'नाइट्रोजन चक्र में मृदा के नाइट्रेट को पुनः स्वतंत्र नाइट्रोजन गैस ($\text{N}_2$) में बदलकर वायुमंडल में लौटाने की प्रक्रिया क्या कहलाती है?',
    'In the nitrogen cycle, the bacterial conversion of soil nitrates back into atmospheric $\text{N}_2$ gas is called:',
    $json$[{"key":"A","text_hi":"नाइट्रोजन स्थिरीकरण","text_en":"Nitrogen fixation"},{"key":"B","text_hi":"अमोनीकरण","text_en":"Ammonification"},{"key":"C","text_hi":"नाइट्रीकरण","text_en":"Nitrification"},{"key":"D","text_hi":"विनाइट्रीकरण (Denitrification)","text_en":"Denitrification"}]$json$::jsonb, 'D',
    'यह नाइट्रोजन चक्र का अंतिम चरण है जो $\text{N}_2$ को हवा में वापस भेजता है।',
    'It is the final step closing the cycle by returning $\text{N}_2$ to the air.',
    'विनाइट्रीकरण जीवाणु नाइट्रेट व नाइट्राइट को पुनः स्वतंत्र $\text{N}_2$ गैस में अपचयित कर वायुमंडल को लौटाते हैं।',
    'Denitrifying bacteria reduce soil nitrates back into free atmospheric $\text{N}_2$ gas.',
    NULL,
    NULL,
    '[]'::jsonb,
    '[]'::jsonb,
    NULL,
    true
  ),
  (
    '10000030-0015-4000-8000-000000000019', 'bseb-9-sci', 'bseb-9-sci-ch15', 'Greenhouse & Ozone 2M', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB Class 9',
    'ग्रीनहाउस प्रभाव (Greenhouse Effect) क्या है? इसके लिए उत्तरदायी दो प्रमुख गैसों के नाम तथा एक दुष्प्रभाव लिखें।',
    'What is the Greenhouse Effect? Name two major greenhouse gases and state one harmful impact.',
    NULL, NULL,
    'ऊष्मा का वायुमंडल में रुकना, $\text{CO}_2$ व $\text{CH}_4$, और वैश्विक तापन/बर्फ पिघलना लिखें।',
    'Define heat trapping, name $\text{CO}_2$ & $\text{CH}_4$, and mention global warming/melting glaciers.',
    NULL,
    NULL,
    '1. **परिभाषा:** वायुमंडल की कुछ गैसों द्वारा पृथ्वी से विकिरित ऊष्मा को अंतरिक्ष में जाने से रोककर पृथ्वी के औसत तापमान को बढ़ाने की प्रक्रिया **ग्रीनहाउस प्रभाव** कहलाती है।
2. **प्रमुख गैसें व दुष्प्रभाव:** मुख्य ग्रीनहाउस गैसें **कार्बन डाइऑक्साइड ($\text{CO}_2$)** और **मीथेन ($\text{CH}_4$)** हैं। इनके बढ़ने से **वैश्विक तापन (Global Warming)** होता है, जिससे ध्रुवीय बर्फ पिघलती है और समुद्र का जलस्तर बढ़ता है।',
    '1. **Definition:** Trapping of heat radiated by Earth within the atmosphere by certain gases, causing the average global temperature to rise, is called the **Greenhouse Effect**.
2. **Gases & Impact:** Key greenhouse gases are **Carbon dioxide ($\text{CO}_2$)** and **Methane ($\text{CH}_4$)**. Rising levels cause **Global Warming**, melting polar glaciers and raising sea levels.',
    $json$[{"cue_hi":"पृथ्वी की ऊष्मा वायुमंडल में रुकना = ग्रीनहाउस प्रभाव","cue_en":"Trapping terrestrial heat = Greenhouse Effect"},{"cue_hi":"गैसें: CO2, CH4 -> वैश्विक तापन व ग्लेशियर पिघलना","cue_en":"Gases: CO2, CH4 -> Global warming & melting glaciers"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"ग्रीनहाउस प्रभाव की सटीक परिभाषा लिखना","criterion_en":"Accurate definition of Greenhouse Effect"},{"step_no":2,"marks":1,"criterion_hi":"दो गैसें (CO2, CH4) तथा एक स्पष्ट दुष्प्रभाव लिखना","criterion_en":"Names two greenhouse gases and one clear consequence"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000030-0015-4000-8000-000000000020', 'bseb-9-sci', 'bseb-9-sci-ch15', 'Soil Formation & Nitrogen Cycle 5M', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB Class 9',
    'मृदा निर्माण के चारों प्रमुख कारकों का वर्णन करें। साथ ही प्रकृति में नाइट्रोजन चक्र के सभी चार चरणों को स्पष्ट करें।',
    'Describe the four major factors responsible for soil formation. Also explain all four stages of the Nitrogen Cycle in nature.',
    NULL, NULL,
    'सूर्य, जल, पवन, जीव (लाइकेन) से मृदा निर्माण तथा स्थिरीकरण-अमोनीकरण-नाइट्रीकरण-विनाइट्रीकरण लिखें।',
    'Explain Sun, Water, Wind, Lichens for soil formation, plus Fixation, Ammonification, Nitrification, Denitrification.',
    NULL,
    NULL,
    '1. **मृदा निर्माण के चार प्रमुख कारक:**
- **सूर्य:** दिन में चट्टानें गर्म होकर फैलती हैं और रात में ठंडी होकर सिकुड़ती हैं; असमान प्रसार से दरारें पड़कर चट्टानें टूटती हैं।
- **जल:** दरारों में भरा जल जमकर चट्टानों को चौड़ा करता है और तेज़ बहती नदियाँ पत्थरों को आपस में रगड़कर बारीक मिट्टी बनाती हैं।
- **पवन:** तेज़ हवा चट्टानों को घिसती है और बालू के कणों को दूर तक बहा ले जाती है।
- **सजीव (लाइकेन व मॉस):** चट्टानों पर उगने वाले लाइकेन रासायनिक पदार्थ छोड़कर कठोर चट्टान को बारीक चूर्ण में बदलते हैं और ह्यूमस बनाते हैं।
2. **नाइट्रोजन चक्र के चार चरण:**
- **नाइट्रोजन स्थिरीकरण:** दलहनी पौधों की जड़ ग्रंथिकाओं में स्थित **राइजोबियम** जीवाणु तथा वर्षा में तड़ित द्वारा वायुमंडलीय $\text{N}_2$ ($78\%$) को घुलनशील नाइट्रेट में बदलना।
- **अमोनीकरण:** मृत पादप-जंतु प्रोटीन का अपघटकों द्वारा अमोनिया में रूपांतरण।
- **नाइट्रीकरण:** जीवाणुओं द्वारा अमोनिया को पहले नाइट्राइट ($\text{NO}_2^-$) फिर नाइट्रेट ($\text{NO}_3^-$) में बदलना।
- **विनाइट्रीकरण:** विशेष जीवाणुओं द्वारा नाइट्रेट को पुनः स्वतंत्र $\text{N}_2$ गैस में बदलकर वायुमंडल में लौटाना।',
    '1. **Four Factors of Soil Formation:**
- **The Sun:** Uneven daytime heating and nighttime cooling creates cracks that break rocks apart.
- **Water:** Freezing water widens cracks while fast-flowing rivers grind rock fragments into fine soil.
- **Wind:** Strong winds abrade rocks and transport fine sand particles across regions.
- **Living Organisms:** Pioneer **lichens** secrete weathering substances that powder bare rocks, followed by moss, tree roots, and humus formation.
2. **Four Stages of the Nitrogen Cycle:**
- **Nitrogen Fixation:** Conversion of atmospheric $\text{N}_2$ ($78\%$) into nitrates by **Rhizobium** in legume root nodules and by lightning.
- **Ammonification:** Decomposers convert organic nitrogen from dead plants/animals into ammonia.
- **Nitrification:** Bacteria convert ammonia into nitrites ($\text{NO}_2^-$) and then nitrates ($\text{NO}_3^-$).
- **Denitrification:** Denitrifying bacteria convert nitrates back into free atmospheric $\text{N}_2$ gas.',
    $json$[{"cue_hi":"मृदा कारक: सूर्य + जल + पवन + लाइकेन/जीव","cue_en":"Soil builders: Sun + Water + Wind + Lichens"},{"cue_hi":"नाइट्रोजन चक्र: स्थिरीकरण (राइजोबियम) -> अमोनीकरण -> नाइट्रीकरण -> विनाइट्रीकरण","cue_en":"N2 cycle: Fixation (Rhizobium) -> Ammonification -> Nitrification -> Denitrification"},{"cue_hi":"ह्यूमस मिट्टी को सरंध्र व उपजाऊ बनाता है","cue_en":"Humus makes topsoil porous and fertile"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1.5,"criterion_hi":"सूर्य, जल और पवन द्वारा चट्टान अपक्षय का वर्णन","criterion_en":"Explains rock weathering by Sun, Water, and Wind"},{"step_no":2,"marks":1,"criterion_hi":"मृदा निर्माण में लाइकेन/जीवों व ह्यूमस की भूमिका","criterion_en":"Explains role of lichens/organisms and humus"},{"step_no":3,"marks":1.5,"criterion_hi":"स्थिरीकरण (राइजोबियम व तड़ित) तथा अमोनीकरण का वर्णन","criterion_en":"Explains nitrogen fixation (Rhizobium/lightning) & ammonification"},{"step_no":4,"marks":1,"criterion_hi":"नाइट्रीकरण व विनाइट्रीकरण द्वारा चक्र पूर्ण करना","criterion_en":"Completes cycle via nitrification & denitrification"}]$json$::jsonb,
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
