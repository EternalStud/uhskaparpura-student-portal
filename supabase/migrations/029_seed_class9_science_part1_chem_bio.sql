-- =============================================================================
-- Students of Bihar (9-12) — BSEB Class 9 Science (Code 112) Part 1: Chemistry & Biology
-- Chapters 1–6, 13–14 (Matter in Our Surroundings to Why Do We Fall Ill?) — 10/10 Visual Bilingual Mastery
-- 8 Chapters · 48 Visual Sections (6/ch) · 8 Lesson Plans · 160 Questions (128 PRACTICE + 32 EXAM_ONLY)
-- UUID Namespace: 10000029-0001..0014-4000-8000-000000000001..000000000020
-- 100% Idempotent (ON CONFLICT DO UPDATE) · Verified against QUALITY_CHECKLIST.md
-- =============================================================================

-- -----------------------------------------------------------------------------
-- 1. CHAPTERS CATALOG UPSERT (BSEB Class 9 Science Code 112 — Part 1: Chem & Bio)
-- -----------------------------------------------------------------------------

INSERT INTO public.chapters (
  id, subject_id, chapter_no, title_en, title_hi, summary_en, summary_hi, bseb_weightage_marks, estimated_mins, is_published
) VALUES
  ('bseb-9-sci-ch1', 'bseb-9-sci', 1, 'Matter in Our Surroundings', 'हमारे आस-पास के पदार्थ', 'Particle nature of matter, solid/liquid/gas states, melting & boiling points, latent heat, sublimation, and evaporative cooling.', 'पदार्थ के कणों के गुण, ठोस-द्रव-गैस अवस्थाएँ, गलनांक व क्वथनांक, गुप्त ऊष्मा, ऊर्ध्वपातन और वाष्पीकरण से शीतलता।', 7, 18, true),
  ('bseb-9-sci-ch2', 'bseb-9-sci', 2, 'Is Matter Around Us Pure?', 'क्या हमारे आस-पास के पदार्थ शुद्ध हैं?', 'Pure substances (elements & compounds) vs mixtures, true solutions, suspensions, colloids, Tyndall effect, and separation techniques.', 'शुद्ध पदार्थ (तत्व व यौगिक) बनाम मिश्रण, विलयन, निलंबन, कोलाइड, टिंडल प्रभाव और पृथक्करण की वैज्ञानिक विधियाँ।', 7, 16, true),
  ('bseb-9-sci-ch3', 'bseb-9-sci', 3, 'Atoms and Molecules', 'परमाणु एवं अणु', 'Laws of chemical combination, Dalton atomic theory, IUPAC symbols, ions, criss-cross chemical formulas, molecular mass, and mole concept.', 'रासायनिक संयोजन के नियम, डाल्टन का परमाणु सिद्धांत, IUPAC प्रतीक, आयन, रासायनिक सूत्र लेखन, आण्विक द्रव्यमान और मोल अवधारणा।', 8, 20, true),
  ('bseb-9-sci-ch4', 'bseb-9-sci', 4, 'Structure of the Atom', 'परमाणु की संरचना', 'Electrons, protons, neutrons, Thomson, Rutherford & Bohr atomic models, K-L-M-N shells (2n²), valency, atomic & mass number, isotopes, and isobars.', 'इलेक्ट्रॉन, प्रोटॉन व न्यूट्रॉन, थॉमसन, रदरफोर्ड और बोर मॉडल (K-L-M-N कोश), संयोजकता, परमाणु संख्या, द्रव्यमान संख्या, समस्थानिक व समभारिक।', 7, 18, true),
  ('bseb-9-sci-ch5', 'bseb-9-sci', 5, 'The Fundamental Unit of Life', 'जीवन की मौलिक इकाई', 'Cell discovery, plasma membrane, osmosis, prokaryotic vs eukaryotic cells, nucleus, mitochondria, lysosomes, plastids, and plant vs animal cells.', 'कोशिका की खोज, प्लाज्मा झिल्ली, परासरण, प्रोकैरियोटिक बनाम यूकैरियोटिक कोशिका, केन्द्रक, माइटोकॉन्ड्रिया, लाइसोसोम, प्लास्टिड व पादप-जन्तु कोशिका अंतर।', 7, 18, true),
  ('bseb-9-sci-ch6', 'bseb-9-sci', 6, 'Tissues', 'ऊतक', 'Plant meristematic and permanent tissues (parenchyma, collenchyma, sclerenchyma, xylem, phloem) and animal tissues (epithelial, connective, muscular, nervous).', 'पादप विभज्योतक व स्थायी ऊतक (पैरेन्काइमा, कॉलेन्काइमा, स्क्लेरेन्काइमा, जाइलम, फ्लोएम) तथा जन्तु ऊतक (एपिथीलियमी, संयोजी, पेशीय व तंत्रिका ऊतक)।', 6, 16, true),
  ('bseb-9-sci-ch13', 'bseb-9-sci', 13, 'Diversity in Living Organisms', 'जीवों में विविधता', 'Whittaker 5-kingdom classification, hierarchy of taxonomy, Plantae (Thallophyta to Angiosperms), Animalia phyla, 5 vertebrate classes, and binomial nomenclature.', 'व्हिटेकर का पाँच जगत वर्गीकरण, वर्गिकी पदानुक्रम, पादप जगत (थैलोफाइटा से एंजियोस्पर्म), जन्तु संघ, कशेरुकी के 5 वर्ग एवं द्विनाम पद्धति।', 7, 18, true),
  ('bseb-9-sci-ch14', 'bseb-9-sci', 14, 'Why Do We Fall Ill?', 'हम बीमार क्यों होते हैं?', 'Health vs disease-free, acute & chronic diseases, infectious agents (viruses, bacteria, fungi, protozoa, worms), transmission vectors, antibiotics, immunity & vaccination.', 'स्वास्थ्य बनाम रोगमुक्त, तीव्र व दीर्घकालिक रोग, संक्रामक कारक (वायरस, बैक्टीरिया, कवक, प्रोटोजोआ, कृमि), संचरण माध्यम, एंटीबायोटिक, प्रतिरक्षा व टीकाकरण।', 6, 16, true)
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
-- CHAPTER 1: BSEB-9-SCI-CH1 — Matter in Our Surroundings
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-9-sci-ch1',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: हमारे आस-पास के पदार्थ",
  "title_en": "30-Second Mindmap: Matter in Our Surroundings",
  "read_time_seconds": 30,
  "central_node": {
    "id": "sci9-1-root",
    "label_hi": "हमारे आस-पास के पदार्थ",
    "label_en": "Matter in Our Surroundings",
    "subtitle_hi": "द्रव्यमान व आयतन · कणों की गतिज ऊर्जा · अवस्था परिवर्तन",
    "subtitle_en": "Mass & Volume · Kinetic Energy of Particles · Change of State"
  },
  "branches": [
    {
      "id": "sci9-1-b1",
      "label_hi": "1. पदार्थ के कणों के अभिलाक्षणिक गुण",
      "label_en": "1. Characteristics of Particles",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "sci9-1-b1-1",
          "label_hi": "रिक्त स्थान व निरंतर गति",
          "label_en": "Spaces & Continuous Motion",
          "detail_hi": "नमक पानी में घुलकर रिक्त स्थान में समा जाता है; ताप बढ़ने पर विसरण तेज होता है।",
          "detail_en": "Salt dissolves into spaces between water particles; diffusion speeds up with heat."
        },
        {
          "id": "sci9-1-b1-2",
          "label_hi": "अंतरा-आण्विक आकर्षण बल",
          "label_en": "Inter-particle Attraction",
          "detail_hi": "ठोस > द्रव > गैस के क्रम में आकर्षण बल घटता है।",
          "detail_en": "Force of attraction decreases in the order Solid > Liquid > Gas."
        }
      ]
    },
    {
      "id": "sci9-1-b2",
      "label_hi": "2. पदार्थ की तीन अवस्थाएँ",
      "label_en": "2. Three States of Matter",
      "color": "#059669",
      "children": [
        {
          "id": "sci9-1-b2-1",
          "label_hi": "ठोस व द्रव",
          "label_en": "Solids & Liquids",
          "detail_hi": "ठोस का निश्चित आकार व आयतन; द्रव तरल हैं जिनका आयतन निश्चित पर आकार अनिश्चित।",
          "detail_en": "Solids have fixed shape and volume; liquids flow with fixed volume but variable shape."
        },
        {
          "id": "sci9-1-b2-2",
          "label_hi": "गैस (अधिकतम संपीड्यता)",
          "label_en": "Gases (High Compressibility)",
          "detail_hi": "अनिश्चित आकार व आयतन; LPG व CNG सिलिंडर में संपीडित की जाती हैं।",
          "detail_en": "Neither fixed shape nor volume; easily compressed into LPG and CNG cylinders."
        }
      ]
    },
    {
      "id": "sci9-1-b3",
      "label_hi": "3. अवस्था परिवर्तन व गुप्त ऊष्मा",
      "label_en": "3. State Change & Latent Heat",
      "color": "#D97706",
      "formula_latex": "T(\\text{K}) = T(^\\circ\\text{C}) + 273",
      "children": [
        {
          "id": "sci9-1-b3-1",
          "label_hi": "गलनांक, क्वथनांक व गुप्त ऊष्मा",
          "label_en": "Melting, Boiling & Latent Heat",
          "detail_hi": "बर्फ का गलनांक 273 K (0°C), जल का क्वथनांक 373 K (100°C); अवस्था परिवर्तन में ताप स्थिर रहता है।",
          "detail_en": "Ice melts at 273 K (0°C), water boils at 373 K (100°C); temperature stays constant during transition."
        },
        {
          "id": "sci9-1-b3-2",
          "label_hi": "ऊर्ध्वपातन व निक्षेपण",
          "label_en": "Sublimation & Deposition",
          "detail_hi": "कपूर, नैफ्थलीन, NH₄Cl व शुष्क बर्फ (ठोस CO₂) बिना द्रव बने सीधे गैस में बदलते हैं।",
          "detail_en": "Camphor, naphthalene, NH₄Cl, and dry ice (solid CO₂) change directly from solid to gas."
        }
      ]
    },
    {
      "id": "sci9-1-b4",
      "label_hi": "4. वाष्पीकरण व शीतलता",
      "label_en": "4. Evaporation & Cooling",
      "color": "#7C3AED",
      "formula_latex": "Q = m L",
      "children": [
        {
          "id": "sci9-1-b4-1",
          "label_hi": "प्रभावित करने वाले 4 कारक",
          "label_en": "4 Factors Affecting Rate",
          "detail_hi": "सतह क्षेत्रफल, तापमान व वायु की गति बढ़ने से बढ़ता है; आर्द्रता बढ़ने से घटता है।",
          "detail_en": "Increases with surface area, temperature, and wind speed; decreases with humidity."
        },
        {
          "id": "sci9-1-b4-2",
          "label_hi": "दैनिक जीवन के उदाहरण",
          "label_en": "Everyday Cooling Examples",
          "detail_hi": "मिट्टी का घड़ा (मटका), सूती कपड़े, कूलर व हथेली पर एसीटोन की ठंडक।",
          "detail_en": "Earthen pot (matka), cotton clothes, desert cooler, and acetone cooling on palm."
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "sci9-1-sec1-particles",
    "order": 1,
    "heading_hi": "1. पदार्थ का भौतिक स्वरूप और कणों के अभिलाक्षणिक गुण",
    "heading_en": "1. Physical Nature of Matter & Characteristics of Particles",
    "analogy_hi": "बिहार के घरों में सुबह पूजा के समय कोने में जलाई गई अगरबत्ती की खुशबू कुछ ही सेकंड में पूरे आँगन और दूसरे कमरे तक पहुँच जाती है! या छठ के प्रसाद में गरम ठेकुआ व खीर की महक दूर से ही आ जाती है, जबकि ठंडे खाने की महक पास जाने पर आती है। यही इस बात का प्रमाण है कि पदार्थ सूक्ष्म कणों से बना है जो लगातार गतिशील रहते हैं।",
    "analogy_en": "When an incense stick (agarbatti) is lit in one corner of a Bihar home during morning prayer, its fragrance reaches the entire courtyard within seconds! Similarly, hot kheer or thekua smells from far away, whereas cold food must be smelled up close. This proves matter is made of tiny particles in continuous motion.",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "पदार्थ के कणों के 3 मुख्य गुण और उनके प्रायोगिक प्रमाण",
      "title_en": "3 Core Properties of Matter Particles & Experimental Proof",
      "caption_hi": "पदार्थ के कण अत्यंत सूक्ष्म होते हैं — 2–3 क्रिस्टल KMnO₄ से 1000 L पानी भी रंगीन हो सकता है।",
      "caption_en": "Particles of matter are extraordinarily tiny — 2–3 crystals of KMnO₄ tint even 1000 L of water.",
      "direction": "LR",
      "steps": [
        {
          "id": "p1",
          "label_hi": "1. कणों के बीच रिक्त स्थान",
          "label_en": "1. Spaces Between Particles",
          "detail_hi": "जल में चीनी/नमक घुलने पर जल स्तर नहीं बढ़ता",
          "detail_en": "Water level does not rise when sugar/salt dissolves",
          "accent": "indigo"
        },
        {
          "id": "p2",
          "label_hi": "2. कण निरंतर गतिशील हैं",
          "label_en": "2. Continuous Motion",
          "detail_hi": "गरम भोजन की गंध का तीव्र विसरण (गतिज ऊर्जा)",
          "detail_en": "Rapid diffusion of hot food aroma (kinetic energy)",
          "accent": "amber"
        },
        {
          "id": "p3",
          "label_hi": "3. कणों में आकर्षण बल",
          "label_en": "3. Inter-particle Attraction",
          "detail_hi": "लोहे की कील तोड़ना कठिन, चॉक तोड़ना आसान",
          "detail_en": "Iron nail hard to break, chalk breaks easily",
          "accent": "emerald"
        }
      ],
      "edges": [
        {
          "from": "p1",
          "to": "p2",
          "label_hi": "विसरण (Diffusion)",
          "label_en": "Enables Diffusion"
        },
        {
          "from": "p2",
          "to": "p3",
          "label_hi": "अवस्था निर्धारण",
          "label_en": "Determines State"
        }
      ]
    },
    "concept_md_hi": "### पदार्थ (Matter) क्या है?\nब्रह्मांड की हर वह वस्तु जो **स्थान घेरती है (आयतन)** और जिसमें **द्रव्यमान (Mass)** होता है, पदार्थ कहलाती है — जैसे वायु, जल, पत्थर, भोजन, बादल। परंतु **स्नेह, घृणा, विचार, गंध की अनुभूति या शीतलता का भाव** पदार्थ नहीं हैं क्योंकि इनका द्रव्यमान और आयतन नहीं होता।\n\n### प्राचीन भारतीय व आधुनिक वर्गीकरण\n- भारत के प्राचीन दार्शनिकों ने पदार्थ को **पंचतत्व** (वायु, पृथ्वी, अग्नि, जल और आकाश) में बाँटा था।\n- आधुनिक वैज्ञानिक पदार्थ को दो आधारों पर वर्गीकृत करते हैं: **भौतिक गुणधर्म** (ठोस, द्रव, गैस) और **रासायनिक प्रकृति** (तत्व, यौगिक, मिश्रण)।\n\n### पदार्थ के कणों के 4 मुख्य प्रमाण\n1. **कण अत्यंत सूक्ष्म होते हैं:** पोटैशियम परमैंगनेट ($KMnO_4$) के 2–3 क्रिस्टल 100 mL जल में घोलकर बार-बार तनु करने पर भी गुलाबी रंग बना रहता है।\n2. **कणों के बीच रिक्त स्थान होता है:** 100 mL पानी में एक चम्मच नमक या चीनी घोलने पर जल का तल नहीं बढ़ता, क्योंकि नमक के कण पानी के कणों के रिक्त स्थानों में समावेशित हो जाते हैं।\n3. **कण निरंतर गतिशील होते हैं (गतिज ऊर्जा):** दो विभिन्न पदार्थों के कणों का स्वतः मिलना **विसरण (Diffusion)** कहलाता है। तापमान बढ़ने पर कणों की गतिज ऊर्जा बढ़ती है, इसलिए गरम खाने की खुशबू दूर तक जल्दी पहुँचती है।\n4. **कण एक-दूसरे को आकर्षित करते हैं:** यह आकर्षण बल लोहे की कील में अधिकतम, रबर बैंड में मध्यम और जल/वायु में सबसे कम होता है।",
    "concept_md_en": "### What is Matter?\nAnything in the universe that occupies **space (volume)** and has **mass** is called matter — e.g., air, water, stones, food, clouds. However, **love, hate, thoughts, or the feeling of cold** are NOT matter because they have neither mass nor volume.\n\n### Ancient Indian & Modern Classification\n- Early Indian philosophers classified matter into five basic elements (**Panch Tatva**): air, earth, fire, sky, and water.\n- Modern scientists classify matter by **physical properties** (solid, liquid, gas) and **chemical nature** (elements, compounds, mixtures).\n\n### 4 Key Proofs of Particulate Nature\n1. **Particles are extremely tiny:** Dissolving 2–3 crystals of potassium permanganate ($KMnO_4$) in 100 mL water and diluting repeatedly still retains a visible pink tint.\n2. **Particles have spaces between them:** Dissolving salt or sugar in water does not raise the water level because solute particles slip into inter-particle spaces of water.\n3. **Particles are continuously moving (Kinetic Energy):** Spontaneous intermixing of two substances is called **diffusion**. Heating increases kinetic energy, so hot food aroma travels much faster than cold food smell.\n4. **Particles attract each other:** Inter-particle force is strongest in an iron nail, moderate in chalk or rubber, and weakest in liquids and gases.",
    "exam_tip_hi": "BSEB कक्षा 9 में अक्सर पूछा जाता है: \"इनमें से कौन पदार्थ नहीं है?\" याद रखें — **स्नेह, विचार, घृणा, शीत, गंध की अनुभूति** पदार्थ नहीं हैं; जबकि **शीतल पेय, इत्र की सुगंध (गैसीय कण), वायु, बादाम** पदार्थ हैं।",
    "exam_tip_en": "Frequent BSEB Class 9 MCQ: \"Which of these is NOT matter?\" Remember — **love, thought, hate, coldness** are not matter, whereas **cold drink, perfume vapour, air, almonds** are matter.",
    "glossary_terms": [
      {
        "term_hi": "पदार्थ (Matter)",
        "term_en": "Matter",
        "pronunciation_hi": "मैटर",
        "definition_hi": "वह हर वस्तु जिसका द्रव्यमान होता है और जो स्थान (आयतन) घेरती है।",
        "definition_en": "Anything that has mass and occupies space (volume)."
      },
      {
        "term_hi": "विसरण (Diffusion)",
        "term_en": "Diffusion",
        "pronunciation_hi": "डिफ्यूजन",
        "definition_hi": "दो विभिन्न पदार्थों के कणों का स्वतः आपस में मिलना, जो ताप बढ़ने पर तेज हो जाता है।",
        "definition_en": "Spontaneous intermixing of particles of two different substances; increases with temperature."
      },
      {
        "term_hi": "गतिज ऊर्जा (Kinetic Energy)",
        "term_en": "Kinetic Energy",
        "pronunciation_hi": "काइनेटिक एनर्जी",
        "definition_hi": "कणों की निरंतर गति के कारण उनमें निहित ऊर्जा, जो तापमान के समानुपाती होती है।",
        "definition_en": "Energy possessed by particles due to continuous motion, rising directly with temperature."
      }
    ],
    "quick_check": {
      "q_hi": "गरमा-गरम खाने की गंध कई मीटर दूर से ही आपके पास पहुँच जाती है, लेकिन ठंडे खाने की महक लेने के लिए पास जाना पड़ता है। क्यों?",
      "q_en": "Why does the smell of hot sizzling food reach you several metres away, whereas you must go close to smell cold food?",
      "answer_hi": "तापमान बढ़ने पर पदार्थ के कणों की गतिज ऊर्जा बढ़ जाती है, जिससे वायु में गंध के कणों के विसरण की दर बहुत तेज हो जाती है।",
      "answer_en": "Higher temperature increases the kinetic energy of food aroma particles, dramatically accelerating their rate of diffusion through air."
    }
  },
  {
    "id": "sci9-1-sec2-states",
    "order": 2,
    "heading_hi": "2. पदार्थ की तीन अवस्थाएँ: ठोस, द्रव और गैस",
    "heading_en": "2. Three States of Matter: Solid, Liquid, and Gas",
    "analogy_hi": "अपने बिहार विद्यालय की प्रार्थना सभा की कल्पना करें: जब सभी छात्र कतार में सटकर खड़े हों तो वे **ठोस** हैं; जब छुट्टी की घंटी पर मैदान में टहल रहे हों पर गेट के अंदर ही हों तो वे **द्रव** हैं; और जब खेल के मैदान में चारों तरफ दौड़ रहे हों तो वे **गैस** के कणों जैसे हैं!",
    "analogy_en": "Imagine your Bihar school assembly: students standing tightly packed in straight rows represent a **solid**; students walking around inside the courtyard during recess represent a **liquid**; and students sprinting freely in every direction across the playground represent **gas** particles!",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "ठोस, द्रव और गैस में कणों की व्यवस्था",
      "title_en": "Particle Arrangement in Solid, Liquid, and Gas",
      "caption_hi": "ठोस में कण सघन व नियमित, द्रव में फिसलने योग्य, और गैस में अत्यधिक दूर व तीव्र गतिशील होते हैं।",
      "caption_en": "Particles are tightly packed in solids, able to slide in liquids, and far apart moving rapidly in gases.",
      "viewBox": "0 0 600 230",
      "elements": [
        {
          "kind": "rect",
          "x": 25,
          "y": 35,
          "width": 160,
          "height": 145,
          "rx": 10,
          "fill": "#EFF6FF",
          "stroke": "#1E3A8A",
          "strokeWidth": 2.5
        },
        {
          "kind": "circle",
          "cx": 65,
          "cy": 75,
          "r": 16,
          "fill": "#3B82F6",
          "stroke": "#1E3A8A",
          "strokeWidth": 1.5
        },
        {
          "kind": "circle",
          "cx": 105,
          "cy": 75,
          "r": 16,
          "fill": "#3B82F6",
          "stroke": "#1E3A8A",
          "strokeWidth": 1.5
        },
        {
          "kind": "circle",
          "cx": 145,
          "cy": 75,
          "r": 16,
          "fill": "#3B82F6",
          "stroke": "#1E3A8A",
          "strokeWidth": 1.5
        },
        {
          "kind": "circle",
          "cx": 65,
          "cy": 112,
          "r": 16,
          "fill": "#3B82F6",
          "stroke": "#1E3A8A",
          "strokeWidth": 1.5
        },
        {
          "kind": "circle",
          "cx": 105,
          "cy": 112,
          "r": 16,
          "fill": "#3B82F6",
          "stroke": "#1E3A8A",
          "strokeWidth": 1.5
        },
        {
          "kind": "circle",
          "cx": 145,
          "cy": 112,
          "r": 16,
          "fill": "#3B82F6",
          "stroke": "#1E3A8A",
          "strokeWidth": 1.5
        },
        {
          "kind": "circle",
          "cx": 65,
          "cy": 149,
          "r": 16,
          "fill": "#3B82F6",
          "stroke": "#1E3A8A",
          "strokeWidth": 1.5
        },
        {
          "kind": "circle",
          "cx": 105,
          "cy": 149,
          "r": 16,
          "fill": "#3B82F6",
          "stroke": "#1E3A8A",
          "strokeWidth": 1.5
        },
        {
          "kind": "circle",
          "cx": 145,
          "cy": 149,
          "r": 16,
          "fill": "#3B82F6",
          "stroke": "#1E3A8A",
          "strokeWidth": 1.5
        },
        {
          "kind": "label",
          "x": 105,
          "y": 24,
          "text_hi": "ठोस (Solid)",
          "text_en": "Solid",
          "fill": "#1E3A8A",
          "fontSize": 14,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 105,
          "y": 202,
          "text_hi": "निश्चित आकार व आयतन",
          "text_en": "Fixed Shape & Volume",
          "fill": "#1E3A8A",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 220,
          "y": 35,
          "width": 160,
          "height": 145,
          "rx": 10,
          "fill": "#ECFDF5",
          "stroke": "#059669",
          "strokeWidth": 2.5
        },
        {
          "kind": "circle",
          "cx": 255,
          "cy": 148,
          "r": 15,
          "fill": "#10B981",
          "stroke": "#065F46",
          "strokeWidth": 1.5
        },
        {
          "kind": "circle",
          "cx": 298,
          "cy": 152,
          "r": 15,
          "fill": "#10B981",
          "stroke": "#065F46",
          "strokeWidth": 1.5
        },
        {
          "kind": "circle",
          "cx": 342,
          "cy": 145,
          "r": 15,
          "fill": "#10B981",
          "stroke": "#065F46",
          "strokeWidth": 1.5
        },
        {
          "kind": "circle",
          "cx": 272,
          "cy": 114,
          "r": 15,
          "fill": "#10B981",
          "stroke": "#065F46",
          "strokeWidth": 1.5
        },
        {
          "kind": "circle",
          "cx": 318,
          "cy": 116,
          "r": 15,
          "fill": "#10B981",
          "stroke": "#065F46",
          "strokeWidth": 1.5
        },
        {
          "kind": "circle",
          "cx": 294,
          "cy": 82,
          "r": 15,
          "fill": "#10B981",
          "stroke": "#065F46",
          "strokeWidth": 1.5
        },
        {
          "kind": "label",
          "x": 300,
          "y": 24,
          "text_hi": "द्रव (Liquid)",
          "text_en": "Liquid",
          "fill": "#059669",
          "fontSize": 14,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 300,
          "y": 202,
          "text_hi": "निश्चित आयतन · तरलता",
          "text_en": "Fixed Volume · Fluidity",
          "fill": "#059669",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 415,
          "y": 35,
          "width": 160,
          "height": 145,
          "rx": 10,
          "fill": "#FEF3C7",
          "stroke": "#D97706",
          "strokeWidth": 2.5
        },
        {
          "kind": "circle",
          "cx": 455,
          "cy": 70,
          "r": 12,
          "fill": "#F59E0B",
          "stroke": "#92400E",
          "strokeWidth": 1.5
        },
        {
          "kind": "arrow",
          "x1": 468,
          "y1": 68,
          "x2": 492,
          "y2": 56,
          "stroke": "#92400E",
          "strokeWidth": 1.5
        },
        {
          "kind": "circle",
          "cx": 535,
          "cy": 88,
          "r": 12,
          "fill": "#F59E0B",
          "stroke": "#92400E",
          "strokeWidth": 1.5
        },
        {
          "kind": "arrow",
          "x1": 525,
          "y1": 98,
          "x2": 505,
          "y2": 116,
          "stroke": "#92400E",
          "strokeWidth": 1.5
        },
        {
          "kind": "circle",
          "cx": 462,
          "cy": 145,
          "r": 12,
          "fill": "#F59E0B",
          "stroke": "#92400E",
          "strokeWidth": 1.5
        },
        {
          "kind": "arrow",
          "x1": 474,
          "y1": 144,
          "x2": 504,
          "y2": 148,
          "stroke": "#92400E",
          "strokeWidth": 1.5
        },
        {
          "kind": "circle",
          "cx": 538,
          "cy": 152,
          "r": 12,
          "fill": "#F59E0B",
          "stroke": "#92400E",
          "strokeWidth": 1.5
        },
        {
          "kind": "label",
          "x": 495,
          "y": 24,
          "text_hi": "गैस (Gas)",
          "text_en": "Gas",
          "fill": "#B45309",
          "fontSize": 14,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 495,
          "y": 202,
          "text_hi": "अधिकतम संपीड्यता व विसरण",
          "text_en": "Max Compressibility & Diffusion",
          "fill": "#B45309",
          "fontSize": 11,
          "anchor": "middle"
        }
      ]
    },
    "concept_md_hi": "### ठोस, द्रव और गैस की तुलनात्मक विशेषताएँ\n1. **ठोस अवस्था (Solid State):**\n   - निश्चित आकार, स्पष्ट सीमाएँ व स्थिर आयतन तथा नगण्य संपीड्यता।\n   - **अपवाद जैसे दिखने वाले प्रश्न:** रबर बैंड बल लगाने पर खिंचता है पर बल हटाते ही पुनः आकार पा लेता है, अतः वह ठोस है। स्पंज में सूक्ष्म छिद्रों में हवा भरी होती है जिसे दबाने पर हवा निकलती है, अतः स्पंज भी ठोस है।\n2. **द्रव अवस्था (Liquid State):**\n   - निश्चित आयतन किंतु अनिश्चित आकार (जिस बर्तन में रखें, वही आकार ले लेते हैं)।\n   - द्रवों में बहाव (**तरलता / Fluidity**) होती है। जल में घुली ऑक्सीजन ($O_2$) और कार्बन डाइऑक्साइड ($CO_2$) गैसों के विसरण के कारण ही जलीय जीव सांस लेते हैं।\n3. **गैसीय अवस्था (Gaseous State):**\n   - ठोस व द्रव की तुलना में गैसों की **संपीड्यता (Compressibility)** अत्यधिक होती है। इसीलिए रसोई में **LPG** (द्रवीकृत पेट्रोलियम गैस) और वाहनों में **CNG** (संपीडित प्राकृतिक गैस) को छोटे सिलिंडरों में भरकर उपयोग किया जाता है।\n   - गैस के कण बर्तन की दीवारों पर प्रति इकाई क्षेत्रफल जो बल लगाते हैं, वही **गैस का दाब** कहलाता है।\n\n### घनत्व (Density) और बर्फ का पानी पर तैरना\n$$\\text{Density} = \\frac{\\text{Mass}}{\\text{Volume}}$$\nयद्यपि बर्फ ठोस है, परंतु इसकी क्रिस्टल संरचना में खाली स्थान (पिंजरे जैसी संरचना) होने के कारण बर्फ का घनत्व जल से **कम** होता है। इसी कारण बर्फ पानी पर तैरती है।",
    "concept_md_en": "### Comparative Properties of Solid, Liquid, and Gas\n1. **Solid State:**\n   - Definite shape, distinct boundaries, fixed volume, and negligible compressibility.\n   - **Tricky NCERT questions:** A rubber band regains its shape once force is removed, so it is a solid. A sponge has minute air-filled pores; pressing expels air, so sponge is still a solid.\n2. **Liquid State:**\n   - Fixed volume but no fixed shape (takes the shape of its container).\n   - Liquids flow (**fluidity**). Aquatic animals breathe dissolved oxygen ($O_2$) and aquatic plants use dissolved $CO_2$ that diffuse from the atmosphere into water.\n3. **Gaseous State:**\n   - Gases are **highly compressible** compared to solids and liquids. This enables large volumes of **LPG** (Liquefied Petroleum Gas) and **CNG** (Compressed Natural Gas) to be packed into compact cylinders.\n   - The pressure exerted by a gas is the force applied by its fast-moving particles per unit area on the walls of the container.\n\n### Density & Why Ice Floats on Water\n$$\\text{Density} = \\frac{\\text{Mass}}{\\text{Volume}}$$\nEven though ice is a solid, its open cage-like crystal structure traps empty spaces, making the density of ice **lower** than liquid water. Hence, ice floats on water.",
    "exam_tip_hi": "BSEB में 2-अंक का पसंदीदा प्रश्न: \"बर्फ ठोस होते हुए भी पानी पर क्यों तैरती है?\" उत्तर में **खुली पिंजरानुमा संरचना** और **बर्फ का घनत्व जल से कम होना** अवश्य लिखें।",
    "exam_tip_en": "Classic 2-mark BSEB question: \"Why does ice float on water despite being a solid?\" Mention its **open cage-like structure** giving **lower density than water**.",
    "glossary_terms": [
      {
        "term_hi": "संपीड्यता (Compressibility)",
        "term_en": "Compressibility",
        "pronunciation_hi": "कम्प्रेसिबिलिटी",
        "definition_hi": "दाब लगाकर किसी पदार्थ के आयतन को कम करने का गुण; यह गैसों में सर्वाधिक होता है।",
        "definition_en": "Property of reducing volume by applying pressure; highest in gases."
      },
      {
        "term_hi": "घनत्व (Density)",
        "term_en": "Density",
        "pronunciation_hi": "डेंसिटी",
        "definition_hi": "किसी पदार्थ के प्रति इकाई आयतन का द्रव्यमान (SI मात्रक: kg/m³)।",
        "definition_en": "Mass per unit volume of a substance (SI unit: kg/m³)."
      },
      {
        "term_hi": "तरलता (Fluidity)",
        "term_en": "Fluidity",
        "pronunciation_hi": "फ्लुइडिटी",
        "definition_hi": "पदार्थ के बहने की प्रवृत्ति; द्रव और गैस दोनों को तरल (Fluids) कहा जाता है।",
        "definition_en": "Tendency of a substance to flow; both liquids and gases are called fluids."
      }
    ],
    "quick_check": {
      "q_hi": "बढ़ते घनत्व के क्रम में व्यवस्थित करें: वायु, चिमनी का धुआँ, शहद, जल, चॉक, रुई और लोहा।",
      "q_en": "Arrange in order of increasing density: air, exhaust from chimneys, honey, water, chalk, cotton, and iron.",
      "answer_hi": "वायु < चिमनी का धुआँ < रुई < जल < शहद < चॉक < लोहा।",
      "answer_en": "Air < Exhaust from chimneys < Cotton < Water < Honey < Chalk < Iron."
    }
  },
  {
    "id": "sci9-1-sec3-latent-sublimation",
    "order": 3,
    "heading_hi": "3. अवस्था परिवर्तन: गलनांक, क्वथनांक, गुप्त ऊष्मा और ऊर्ध्वपातन",
    "heading_en": "3. Change of State: Melting/Boiling Point, Latent Heat & Sublimation",
    "analogy_hi": "पटना के मेलों में आइसक्रीम बेचने वाले भैया आइसक्रीम को पिघलने से बचाने के लिए **सूखी बर्फ (Dry Ice = ठोस $CO_2$)** रखते हैं जो बिना पानी बने सीधे सफेद धुएँ (गैस) में बदल जाती है! और आरती की थाली में रखा **कपूर** भी बिना पिघले सीधे उड़ जाता है — यही **ऊर्ध्वपातन (Sublimation)** है।",
    "analogy_en": "Ice-cream vendors at Bihar fairs pack **Dry Ice (solid $CO_2$)** that turns straight into white gas without wetting the box! Similarly, **camphor (kapoor)** on a puja plate vanishes directly into vapour without melting — that is **sublimation**.",
    "visual_diagram": {
      "type": "FORMULA_CARD",
      "title_hi": "तापमान रूपांतरण व गुप्त ऊष्मा के अनिवार्य सूत्र",
      "title_en": "Essential Formulas: Temperature Conversion & Latent Heat",
      "formulas": [
        {
          "latex": "T(\\text{K}) = T(^\\circ\\text{C}) + 273.15 \\approx T(^\\circ\\text{C}) + 273",
          "meaning_hi": "सेल्सियस से केल्विन (SI मात्रक) में रूपांतरण",
          "meaning_en": "Conversion from Celsius to Kelvin (SI unit)",
          "unit": "K (Kelvin)",
          "example_hi": "25°C = 25 + 273 = 298 K",
          "example_en": "25°C = 25 + 273 = 298 K"
        },
        {
          "latex": "T(^\\circ\\text{C}) = T(\\text{K}) - 273",
          "meaning_hi": "केल्विन से सेल्सियस में रूपांतरण",
          "meaning_en": "Conversion from Kelvin to Celsius",
          "unit": "°C",
          "example_hi": "300 K = 300 - 273 = 27°C",
          "example_en": "300 K = 300 - 273 = 27°C"
        },
        {
          "latex": "Q = m L_f",
          "meaning_hi": "संगलन की गुप्त ऊष्मा (बर्फ के लिए L_f = 3.34 × 10⁵ J/kg)",
          "meaning_en": "Latent heat of fusion (for ice L_f = 3.34 × 10⁵ J/kg)",
          "unit": "J (Joule)",
          "example_hi": "0°C पर 1 kg बर्फ को 0°C जल में बदलने में 3.34 × 10⁵ J ऊष्मा लगती है",
          "example_en": "Melting 1 kg ice at 0°C to water at 0°C absorbs 3.34 × 10⁵ J"
        },
        {
          "latex": "Q = m L_v",
          "meaning_hi": "वाष्पीकरण की गुप्त ऊष्मा (जल के लिए L_v = 22.6 × 10⁵ J/kg)",
          "meaning_en": "Latent heat of vaporisation (for water L_v = 22.6 × 10⁵ J/kg)",
          "unit": "J (Joule)",
          "example_hi": "100°C की भाप में उबलते जल से अधिक ऊर्जा होती है, अतः जलन अधिक तीव्र होती है",
          "example_en": "Steam at 100°C carries extra latent heat, causing more severe burns than boiling water"
        }
      ]
    },
    "concept_md_hi": "### तापमान परिवर्तन का प्रभाव\n1. **गलनांक (Melting Point):** जिस न्यूनतम तापमान पर कोई ठोस वायुमंडलीय दाब पर पिघलकर द्रव बन जाता है। बर्फ का गलनांक $273.15\\text{ K}$ ($0^\\circ\\text{C}$) है। ठोस के द्रव में बदलने की प्रक्रिया **संगलन (Fusion)** कहलाती है।\n2. **क्वथनांक (Boiling Point):** वायुमंडलीय दाब पर वह तापमान जिस पर द्रव उबलने लगता है। जल का क्वथनांक $373\\text{ K}$ ($100^\\circ\\text{C}$) है। क्वथन एक **समष्टि गुण (Bulk Phenomenon)** है।\n\n### अवस्था परिवर्तन के दौरान तापमान स्थिर क्यों रहता है? — गुप्त ऊष्मा (Latent Heat)\nबर्फ पिघलते समय या पानी उबलते समय लगातार ऊष्मा देने पर भी थर्मामीटर का पाठ्यांक नहीं बढ़ता। ऐसा इसलिए क्योंकि दी गई ऊष्मा कणों के बीच के **आकर्षण बल को तोड़कर अवस्था बदलने** में खर्च हो जाती है। यही छिपी हुई ऊष्मा **गुप्त ऊष्मा** है।\n- **संगलन की प्रसुप्त ऊष्मा:** वायुमंडलीय दाब पर $1\\text{ kg}$ ठोस को उसके गलनांक पर द्रव में बदलने के लिए आवश्यक ऊष्मा। इसलिए $273\\text{ K}$ पर बर्फ, उसी ताप के जल की अपेक्षा अधिक शीतलता देती है।\n- **वाष्पीकरण की गुप्त ऊष्मा:** $373\\text{ K}$ ($100^\\circ\\text{C}$) की भाप के कणों में उसी तापमान के उबलते जल के कणों से अधिक ऊर्जा होती है; इसीलिए भाप से जलने पर अधिक गंभीर घाव होता है।\n\n### दाब परिवर्तन, ऊर्ध्वपातन और शुष्क बर्फ\n- **दाब बढ़ाकर व तापमान घटाकर** गैसों को द्रव में बदला जा सकता है।\n- **ऊर्ध्वपातन (Sublimation):** ठोस का द्रव अवस्था में आए बिना सीधे गैस में बदलना (जैसे कपूर, अमोनियम क्लोराइड $NH_4Cl$, नैफ्थलीन, आयोडीन)। गैस का सीधे ठोस बनना **निक्षेपण (Deposition)** है।\n- **शुष्क बर्फ (Dry Ice):** उच्च दाब पर संपीडित ठोस $CO_2$ दाब $1\\text{ atm}$ करने पर बिना द्रव बने सीधे गैस में बदल जाती है।",
    "concept_md_en": "### Effect of Change of Temperature\n1. **Melting Point:** The minimum temperature at which a solid melts into a liquid at atmospheric pressure. Ice melts at $273.15\\text{ K}$ ($0^\\circ\\text{C}$). Melting is also called **fusion**.\n2. **Boiling Point:** The temperature at which a liquid starts boiling at atmospheric pressure. Water boils at $373\\text{ K}$ ($100^\\circ\\text{C}$). Boiling is a **bulk phenomenon**.\n\n### Why Does Temperature Stay Constant During State Change? — Latent Heat\nEven while heat is continuously supplied during melting or boiling, the thermometer reading stops rising because heat energy is consumed in **overcoming inter-particle forces of attraction** to change state. This hidden heat is **Latent Heat**.\n- **Latent Heat of Fusion:** Heat needed to convert $1\\text{ kg}$ of solid to liquid at its melting point at atmospheric pressure. Thus ice at $273\\text{ K}$ cools more effectively than water at $273\\text{ K}$.\n- **Latent Heat of Vaporisation:** Steam particles at $373\\text{ K}$ ($100^\\circ\\text{C}$) absorb extra latent heat over boiling water at the same temperature, causing more severe burns.\n\n### Effect of Pressure, Sublimation & Dry Ice\n- Applying **high pressure and lowering temperature** liquefies gases.\n- **Sublimation:** Direct change of solid into gas without becoming liquid (camphor, ammonium chloride $NH_4Cl$, naphthalene, iodine). Direct gas-to-solid change is **deposition**.\n- **Dry Ice:** Solid $CO_2$ stored under high pressure converts straight to gas when pressure drops to $1\\text{ atm}$.",
    "exam_tip_hi": "BSEB संख्यात्मक ट्रिक: केल्विन को हमेशा **K** लिखें (कभी °K न लिखें!)। सेल्सियस से केल्विन के लिए **+273** और केल्विन से सेल्सियस के लिए **-273** करें।",
    "exam_tip_en": "BSEB numerical tip: Always write Kelvin simply as **K** (never °K!). Add **273** for °C to K, and subtract **273** for K to °C.",
    "glossary_terms": [
      {
        "term_hi": "गुप्त ऊष्मा (Latent Heat)",
        "term_en": "Latent Heat",
        "pronunciation_hi": "लैटेंट हीट",
        "definition_hi": "तापमान बढ़ाए बिना किसी पदार्थ की अवस्था बदलने में प्रयुक्त छिपी हुई ऊष्मीय ऊर्जा।",
        "definition_en": "Hidden heat energy absorbed to change state without raising temperature."
      },
      {
        "term_hi": "ऊर्ध्वपातन (Sublimation)",
        "term_en": "Sublimation",
        "pronunciation_hi": "सब्लिमेशन",
        "definition_hi": "ठोस का द्रव बने बिना सीधे गैस में रूपांतरण (जैसे कपूर व अमोनियम क्लोराइड)।",
        "definition_en": "Direct transition from solid to gas without passing through the liquid state."
      },
      {
        "term_hi": "शुष्क बर्फ (Dry Ice)",
        "term_en": "Dry Ice",
        "pronunciation_hi": "ड्राई आइस",
        "definition_hi": "उच्च दाब पर संग्रहित ठोस कार्बन डाइऑक्साइड (CO₂) जो 1 atm पर सीधे गैस बन जाती है।",
        "definition_en": "Solid carbon dioxide (CO₂) stored under high pressure that sublimes directly at 1 atm."
      }
    ],
    "quick_check": {
      "q_hi": "573 K को सेल्सियस पैमाने में परिवर्तित करें और बताएँ कि इस ताप पर जल किस अवस्था में होगा?",
      "q_en": "Convert 573 K to the Celsius scale and state the physical state of water at this temperature.",
      "answer_hi": "573 - 273 = 300°C। चूँकि यह जल के क्वथनांक (100°C) से बहुत अधिक है, अतः जल गैसीय (भाप) अवस्था में होगा।",
      "answer_en": "573 - 273 = 300°C. Since this is far above water’s boiling point (100°C), water exists in the gaseous (steam) state."
    }
  },
  {
    "id": "sci9-1-sec4-evaporation",
    "order": 4,
    "heading_hi": "4. वाष्पीकरण, प्रभावित करने वाले कारक और शीतलता के दैनिक उदाहरण",
    "heading_en": "4. Evaporation, Affecting Factors & Evaporative Cooling in Daily Life",
    "analogy_hi": "बिहार की मई-जून की तेज लू में गाँवों और शहरों में हर घर में **मिट्टी के घड़े (मटके)** का पानी बिना फ्रिज के ही बर्फ-सा ठंडा रहता है! मटके के बारीक छिद्रों से पानी रिसकर बाहरी सतह पर आता है और वाष्पित होते समय घड़े के भीतर के पानी से गुप्त ऊष्मा खींच लेता है, जिससे पानी ठंडा हो जाता है।",
    "analogy_en": "During the blazing May–June loo in Bihar, water stored in an **earthen pot (matka)** stays refreshingly cold without any refrigerator! Water seeps through tiny pores to the outer wall and draws latent heat from inside as it evaporates, cooling the remaining water.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "वाष्पीकरण (Evaporation) बनाम क्वथन (Boiling)",
      "title_en": "Evaporation vs Boiling — Key Differences",
      "caption_hi": "वाष्पीकरण सतही परिघटना है जो सदैव शीतलता उत्पन्न करती है।",
      "caption_en": "Evaporation is a surface phenomenon that always produces cooling.",
      "headers_hi": [
        "आधार",
        "वाष्पीकरण (Evaporation)",
        "क्वथन (Boiling)"
      ],
      "headers_en": [
        "Basis",
        "Evaporation",
        "Boiling"
      ],
      "rows": [
        {
          "cells_hi": [
            "तापमान",
            "क्वथनांक से कम किसी भी तापमान पर होता है",
            "केवल निश्चित क्वथनांक (जैसे जल के लिए 100°C) पर"
          ],
          "cells_en": [
            "Temperature",
            "Occurs at any temperature below boiling point",
            "Occurs only at a fixed boiling point (100°C for water)"
          ]
        },
        {
          "cells_hi": [
            "प्रकृति",
            "सतही परिघटना (Surface phenomenon)",
            "समष्टि परिघटना (Bulk phenomenon — पूरा द्रव)"
          ],
          "cells_en": [
            "Nature",
            "Surface phenomenon (top particles only)",
            "Bulk phenomenon (entire liquid participates)"
          ]
        },
        {
          "cells_hi": [
            "गति व बुलबुले",
            "धीमी व शांत प्रक्रिया; बुलबुले नहीं बनते",
            "तेज प्रक्रिया; पूरे द्रव में बुलबुले उठते हैं"
          ],
          "cells_en": [
            "Speed & Bubbles",
            "Slow and silent; no bubbles form",
            "Rapid process; vigorous bubbles throughout"
          ]
        },
        {
          "cells_hi": [
            "शीतलता प्रभाव",
            "आस-पास से ऊष्मा लेकर शीतलता उत्पन्न करता है",
            "निरंतर बाहरी ऊष्मा स्रोत की आवश्यकता होती है"
          ],
          "cells_en": [
            "Cooling Effect",
            "Absorbs heat from surroundings, causing cooling",
            "Requires continuous external heat supply"
          ]
        }
      ]
    },
    "concept_md_hi": "### वाष्पीकरण को प्रभावित करने वाले 4 मुख्य कारक\n1. **सतह क्षेत्रफल बढ़ने पर → दर बढ़ती है:** कपड़े सुखाने के लिए उन्हें फैला दिया जाता है; कप की अपेक्षा प्लेट (तश्तरी) में गरम चाय जल्दी ठंडी होती है।\n2. **तापमान बढ़ने पर → दर बढ़ती है:** अधिक कणों को वाष्प बनने के लिए पर्याप्त गतिज ऊर्जा मिल जाती है।\n3. **आर्द्रता (Humidity) घटने पर → दर बढ़ती है:** वायु में पहले से जलवाष्प अधिक होने पर (बरसात के दिन) कपड़े देर से सूखते हैं। इसीलिए **शुष्क गर्म दिन** में कूलर अधिक ठंडक देता है।\n4. **वायु की गति बढ़ने पर → दर बढ़ती है:** तेज हवा जलवाष्प के कणों को उड़ा ले जाती है, जिससे कपड़े जल्दी सूखते हैं।\n\n### वाष्पीकरण से शीतलता के 5 BSEB बोर्ड उदाहरण\n1. **मिट्टी का घड़ा (मटका):** बारीक छिद्रों से रिसा जल वाष्पित होकर अंदर के पानी से गुप्त ऊष्मा अवशोषित करता है।\n2. **गर्मियों में सूती कपड़े:** सूती कपड़ा पसीने को अच्छे से अवशोषित कर वायुमंडल में वाष्पीकरण आसान बनाता है, जिससे शरीर को ठंडक मिलती है।\n3. **हथेली पर एसीटोन/पेट्रोल/इत्र:** इनके कण हथेली से ऊर्जा लेकर तुरंत वाष्पित हो जाते हैं और हथेली ठंडी लगती है।\n4. **बर्फीले जल से भरे गिलास की बाहरी सतह पर जल की बूँदें:** वायु की जलवाष्प ठंडी सतह के संपर्क में आकर संघनित (Condense) हो द्रव बूँदों में बदल जाती है।\n5. **गर्मियों में छत पर पानी छिड़कना:** जल की उच्च वाष्पीकरण गुप्त ऊष्मा गरम छत को तेजी से ठंडा करती है।",
    "concept_md_en": "### 4 Factors Affecting Rate of Evaporation\n1. **Surface Area (Direct):** Spreading wet clothes or pouring hot tea into a saucer increases exposed surface area and speeds up evaporation.\n2. **Temperature (Direct):** More surface particles gain enough kinetic energy to escape into vapour.\n3. **Humidity (Inverse):** Humid monsoon air already holds plenty of water vapour, slowing evaporation. That is why a **desert cooler** works best on a hot, dry day.\n4. **Wind Speed (Direct):** Moving wind sweeps away water vapour particles around wet clothes, accelerating drying.\n\n### 5 BSEB Board Examples of Evaporative Cooling\n1. **Earthen pot (Matka):** Water seeping through micro-pores evaporates by taking latent heat from the inner water.\n2. **Cotton clothes in summer:** Cotton absorbs sweat readily and exposes it to air for rapid evaporation, keeping the body cool.\n3. **Acetone/petrol/perfume on palm:** Volatile particles absorb heat from the palm and evaporate rapidly, leaving a cold sensation.\n4. **Water droplets outside a glass of ice-cold water:** Atmospheric water vapour loses energy on touching the cold glass and condenses into liquid droplets.\n5. **Sprinkling water on hot rooftops:** Water’s high latent heat of vaporisation cools heated roofs quickly.",
    "exam_tip_hi": "BSEB दीर्घ/लघु उत्तरीय सूत्र: हर शीतलता वाले प्रश्न (मटका, सूती कपड़ा, कूलर, एसीटोन, तश्तरी) के उत्तर में ये 3 शब्द जरूर लिखें — **वाष्पीकरण**, **वाष्पीकरण की गुप्त ऊष्मा अवशोषित**, और **शीतलता**।",
    "exam_tip_en": "BSEB scoring formula: In every cooling question (matka, cotton clothes, desert cooler, acetone, saucer), include 3 keywords — **evaporation**, **absorbs latent heat of vaporisation**, and **cooling effect**.",
    "glossary_terms": [
      {
        "term_hi": "वाष्पीकरण (Evaporation)",
        "term_en": "Evaporation",
        "pronunciation_hi": "इवैपोरेशन",
        "definition_hi": "क्वथनांक से कम तापमान पर द्रव की सतह के कणों का वाष्प में परिवर्तित होना।",
        "definition_en": "Conversion of surface liquid particles into vapour at any temperature below boiling point."
      },
      {
        "term_hi": "आर्द्रता (Humidity)",
        "term_en": "Humidity",
        "pronunciation_hi": "ह्यूमिडिटी",
        "definition_hi": "वायु में विद्यमान जलवाष्प की मात्रा; इसके बढ़ने पर वाष्पीकरण की दर घटती है।",
        "definition_en": "Amount of water vapour present in air; higher humidity slows evaporation."
      },
      {
        "term_hi": "संघनन (Condensation)",
        "term_en": "Condensation",
        "pronunciation_hi": "कंडेंसेशन",
        "definition_hi": "ठंडा होने पर गैस (वाष्प) का पुनः द्रव अवस्था में परिवर्तित होना।",
        "definition_en": "Conversion of gas (vapour) back into liquid upon cooling."
      }
    ],
    "quick_check": {
      "q_hi": "कप की अपेक्षा प्लेट (तश्तरी) से हम गरम दूध या चाय जल्दी क्यों पी लेते हैं?",
      "q_en": "Why are we able to sip hot tea or milk faster from a saucer than from a cup?",
      "answer_hi": "प्लेट का सतह क्षेत्रफल कप से अधिक होता है, जिससे वाष्पीकरण की दर बढ़ जाती है और चाय जल्दी ठंडी हो जाती है।",
      "answer_en": "A saucer provides a larger surface area than a cup, speeding up evaporation and cooling the tea faster."
    }
  },
  {
    "id": "sci9-1-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (NCERT/SCERT बिहार) के संपूर्ण अभ्यास प्रश्नोत्तर एवं संख्यात्मक हल",
    "heading_en": "5. Complete NCERT/SCERT Bihar Textbook Exercises & Numerical Solutions",
    "analogy_hi": "अभ्यास के सभी प्रश्नोत्तर एक ही स्थान पर हल करने से परीक्षा की तैयारी आधी नहीं, पूरी हो जाती है — विशेषकर केल्विन-सेल्सियस रूपांतरण के सीधे 4 अंक पक्के हो जाते हैं।",
    "analogy_en": "Mastering every textbook exercise in one structured table guarantees full marks — especially the direct 4-mark Kelvin-Celsius conversion problems.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "NCERT अभ्यास प्रश्न 1 व 2: तापमान रूपांतरण संपूर्ण हल",
      "title_en": "NCERT Exercise Q1 & Q2: Complete Temperature Conversion Solutions",
      "caption_hi": "सूत्र: °C = K - 273 तथा K = °C + 273",
      "caption_en": "Formulas: °C = K - 273 and K = °C + 273",
      "headers_hi": [
        "अभ्यास प्रश्न",
        "दिया गया मान",
        "गणना",
        "अंतिम उत्तर"
      ],
      "headers_en": [
        "Exercise Q",
        "Given Value",
        "Calculation",
        "Final Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "Q1 (a)",
            "293 K",
            "293 - 273",
            "20°C"
          ],
          "cells_en": [
            "Q1 (a)",
            "293 K",
            "293 - 273",
            "20°C"
          ]
        },
        {
          "cells_hi": [
            "Q1 (b)",
            "470 K",
            "470 - 273",
            "197°C"
          ],
          "cells_en": [
            "Q1 (b)",
            "470 K",
            "470 - 273",
            "197°C"
          ]
        },
        {
          "cells_hi": [
            "Q2 (a)",
            "25°C",
            "25 + 273",
            "298 K"
          ],
          "cells_en": [
            "Q2 (a)",
            "25°C",
            "25 + 273",
            "298 K"
          ]
        },
        {
          "cells_hi": [
            "Q2 (b)",
            "373°C",
            "373 + 273",
            "646 K"
          ],
          "cells_en": [
            "Q2 (b)",
            "373°C",
            "373 + 273",
            "646 K"
          ]
        }
      ]
    },
    "concept_md_hi": "### NCERT/SCERT बिहार अभ्यास के शेष सभी प्रश्नों के सटीक उत्तर\n\n**प्रश्न 3 (कारण बताएँ):**\n- **(a) नैफ्थलीन को रखा रहने देने पर यह समय के साथ बिना कोई ठोस छोड़े अदृश्य हो जाती है:** नैफ्थलीन एक ऊर्ध्वपातज पदार्थ है जो कमरे के तापमान पर ही बिना द्रव बने सीधे वाष्प में बदल (ऊर्ध्वपातन) जाती है।\n- **(b) हमें इत्र की गंध बहुत दूर बैठे हुए भी पहुँच जाती है:** इत्र में वाष्पशील द्रव होता है जो तेजी से वाष्प बनकर वायु के कणों के साथ उच्च गति से विसरित (Diffuse) होकर दूर तक फैल जाता है।\n\n**प्रश्न 4 (कणों के बीच बढ़ते आकर्षण बल के क्रम में व्यवस्थित करें — जल, चीनी, ऑक्सीजन):**\n- **सही क्रम:** ऑक्सीजन (गैस) < जल (द्रव) < चीनी (ठोस)।\n\n**प्रश्न 5 (निम्न तापमान पर जल की भौतिक अवस्था क्या है?):**\n- **(a) $25^\\circ\\text{C}$:** द्रव अवस्था।\n- **(b) $0^\\circ\\text{C}$:** ठोस (बर्फ) तथा द्रव (जल) दोनों अवस्थाएँ (यह गलनांक/हिमांक है)।\n- **(c) $100^\\circ\\text{C}$:** द्रव (जल) तथा गैस (भाप) दोनों अवस्थाएँ (यह क्वथनांक है)।\n\n**प्रश्न 6 (पुष्टि के लिए कारण दें):**\n- **(a) जल कमरे के ताप पर द्रव है:** इसका निश्चित आयतन है पर आकार बर्तन के अनुसार बदलता है तथा इसमें बहाव (तरलता) है।\n- **(b) लोहे की अलमारी कमरे के ताप पर ठोस है:** इसका आकार व आयतन निश्चित है, यह दृढ़ (Rigid) है और संपीड्य नहीं है।\n\n**प्रश्न 7 ($273\\text{ K}$ पर बर्फ को ठंडा करने पर तथा जल को इसी तापमान पर ठंडा करने पर शीतलता का प्रभाव अधिक क्यों होता है?):**\n- $273\\text{ K}$ ($0^\\circ\\text{C}$) पर बर्फ पिघलकर जल बनने के लिए परिवेश से **संगलन की गुप्त ऊष्मा** ($3.34 \\times 10^5\\text{ J/kg}$) अतिरिक्त अवशोषित करती है, जबकि $273\\text{ K}$ का जल यह अतिरिक्त ऊष्मा नहीं लेता। अतः बर्फ अधिक शीतलता देती है।\n\n**प्रश्न 8 (उबलते हुए जल अथवा भाप में से जलने की तीव्रता किसमें अधिक महसूस होती है?):**\n- **भाप में** अधिक जलन होती है, क्योंकि $373\\text{ K}$ की भाप में उसी ताप के उबलते जल की अपेक्षा **वाष्पीकरण की गुप्त ऊष्मा** ($22.6 \\times 10^5\\text{ J/kg}$) के रूप में अतिरिक्त ऊर्जा संचित होती है।\n\n**प्रश्न 9 (अवस्था परिवर्तन चित्र A, B, C, D, E, F के नाम):**\n- **A (ठोस → द्रव):** संगलन (Fusion) | **B (द्रव → गैस):** वाष्पीकरण (Vaporisation) | **C (गैस → द्रव):** संघनन (Condensation) | **D (द्रव → ठोस):** जमना (Solidification) | **E (ठोस → गैस):** ऊर्ध्वपातन (Sublimation) | **F (गैस → ठोस):** निक्षेपण (Deposition)।",
    "concept_md_en": "### Complete Solutions to Remaining NCERT/SCERT Bihar Textbook Exercises\n\n**Q3 (Give reasons):**\n- **(a) Naphthalene balls disappear with time without leaving any solid:** Naphthalene undergoes **sublimation** directly from solid to vapour at room temperature without melting.\n- **(b) We get the smell of perfume sitting several metres away:** Perfume contains volatile liquids that vaporise quickly and **diffuse** rapidly through air particles in all directions.\n\n**Q4 (Arrange in increasing order of inter-particle attraction — water, sugar, oxygen):**\n- **Order:** Oxygen (gas) < Water (liquid) < Sugar (solid).\n\n**Q5 (Physical state of water at):**\n- **(a) $25^\\circ\\text{C}$:** Liquid.\n- **(b) $0^\\circ\\text{C}$:** Both solid (ice) and liquid (water) coexist (melting/freezing point).\n- **(c) $100^\\circ\\text{C}$:** Both liquid (water) and gas (steam) coexist (boiling point).\n\n**Q6 (Justify at room temperature):**\n- **(a) Water is a liquid:** Fixed volume, takes container shape, exhibits fluidity.\n- **(b) An iron almirah is a solid:** Fixed shape and volume, rigid, incompressible.\n\n**Q7 (Why is ice at $273\\text{ K}$ more effective in cooling than water at the same temperature?):**\n- Ice at $273\\text{ K}$ absorbs extra **latent heat of fusion** ($3.34 \\times 10^5\\text{ J/kg}$) from the surroundings to melt into water at $273\\text{ K}$, providing stronger cooling.\n\n**Q8 (What produces more severe burns — boiling water or steam?):**\n- **Steam** produces more severe burns because at $373\\text{ K}$ ($100^\\circ\\text{C}$), steam contains extra **latent heat of vaporisation** ($22.6 \\times 10^5\\text{ J/kg}$) compared to boiling water.\n\n**Q9 (Name state transitions A–F):**\n- **A (Solid → Liquid):** Fusion | **B (Liquid → Gas):** Vaporisation | **C (Gas → Liquid):** Condensation | **D (Liquid → Solid):** Solidification | **E (Solid → Gas):** Sublimation | **F (Gas → Solid):** Deposition.",
    "exam_tip_hi": "NCERT प्रश्न 5 में $0^\\circ\\text{C}$ और $100^\\circ\\text{C}$ पर केवल एक अवस्था न लिखें — दोनों अवस्थाओं का सह-अस्तित्व लिखना टॉपर की पहचान है।",
    "exam_tip_en": "In NCERT Q5, never write just one state at $0^\\circ\\text{C}$ or $100^\\circ\\text{C}$ — mentioning coexistence of both phases earns full topper credit.",
    "glossary_terms": [
      {
        "term_hi": "संगलन (Fusion)",
        "term_en": "Fusion (Melting)",
        "pronunciation_hi": "फ्यूजन",
        "definition_hi": "ऊष्मा पाकर ठोस का द्रव अवस्था में बदलना।",
        "definition_en": "Transition of a solid into the liquid state upon absorbing heat."
      },
      {
        "term_hi": "निक्षेपण (Deposition)",
        "term_en": "Deposition",
        "pronunciation_hi": "डिपोजिशन",
        "definition_hi": "गैस का द्रव अवस्था में आए बिना सीधे ठोस बन जाना।",
        "definition_en": "Direct transition of a gas into a solid without becoming liquid."
      }
    ],
    "quick_check": {
      "q_hi": "470 K का मान सेल्सियस पैमाने में कितना होता है?",
      "q_en": "What is the value of 470 K on the Celsius scale?",
      "answer_hi": "470 - 273 = 197°C।",
      "answer_en": "470 - 273 = 197°C."
    }
  },
  {
    "id": "sci9-1-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड कक्षा 9 वार्षिक परीक्षा प्रश्न बैंक एवं मॉडल प्रश्नोत्तर",
    "heading_en": "6. BSEB Class 9 Annual Exam Question Bank & Model Q&A",
    "analogy_hi": "जिस प्रकार क्रिकेट मैच से पहले पिच और विपक्षी गेंदबाजों का विश्लेषण जरूरी है, उसी प्रकार बिहार बोर्ड कक्षा 9 वार्षिक परीक्षा से पहले पिछले वर्षों के प्रश्न-प्रारूप को जानना 95%+ अंकों की कुंजी है।",
    "analogy_en": "Just like studying pitch conditions before a cricket match, reviewing Bihar Board Class 9 annual exam question patterns is the key to scoring 95%+.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB कक्षा 9 वार्षिक परीक्षा — अध्याय 1 उच्च-अंक प्रश्न ब्लूप्रिंट",
      "title_en": "BSEB Class 9 Annual Exam — Chapter 1 High-Yield Blueprint",
      "caption_hi": "इस अध्याय से प्रतिवर्ष 6–7 अंकों के वस्तुनिष्ठ व लघु/दीर्घ उत्तरीय प्रश्न पूछे जाते हैं।",
      "caption_en": "This chapter typically carries 6–7 marks across objective and subjective sections.",
      "headers_hi": [
        "प्रश्न प्रकार",
        "संभावित प्रश्न",
        "अंक",
        "मुख्य कुंजी शब्द"
      ],
      "headers_en": [
        "Question Type",
        "High-Probability Question",
        "Marks",
        "Key Scoring Terms"
      ],
      "rows": [
        {
          "cells_hi": [
            "OMR वस्तुनिष्ठ",
            "तापमान का SI मात्रक / शुष्क बर्फ का सूत्र / 300 K का °C मान",
            "1 × 3",
            "केल्विन (K), ठोस CO₂, 27°C"
          ],
          "cells_en": [
            "OMR Objective",
            "SI unit of temperature / Dry ice formula / 300 K in °C",
            "1 × 3",
            "Kelvin (K), Solid CO₂, 27°C"
          ]
        },
        {
          "cells_hi": [
            "लघु उत्तरीय (2M)",
            "गर्मियों में घड़े का जल ठंडा क्यों होता है? या ऊर्ध्वपातन क्या है?",
            "2",
            "सूक्ष्म छिद्र, वाष्पीकरण, गुप्त ऊष्मा"
          ],
          "cells_en": [
            "Short Answer (2M)",
            "Why is earthen pot water cool in summer? / Define sublimation",
            "2",
            "Micro-pores, Evaporation, Latent heat"
          ]
        },
        {
          "cells_hi": [
            "दीर्घ उत्तरीय (5M)",
            "ठोस, द्रव व गैस में अंतर या वाष्पीकरण को प्रभावित करने वाले 4 कारक",
            "5",
            "सारणीबद्ध अंतर, 4 कारक + उदाहरण"
          ],
          "cells_en": [
            "Long Answer (5M)",
            "Solid vs Liquid vs Gas OR 4 factors affecting evaporation",
            "5",
            "Tabular comparison, 4 factors + examples"
          ]
        }
      ]
    },
    "concept_md_hi": "### बिहार बोर्ड मॉडल लघु एवं दीर्घ प्रश्नोत्तर\n\n**मॉडल प्रश्न 1 (2 अंक): गर्म शुष्क दिन में कूलर अधिक ठंडा क्यों करता है?**\n- **मॉडल उत्तर:** गर्म शुष्क दिन में तापमान अधिक और वायु की आर्द्रता (नमी) बहुत कम होती है। इन दोनों परिस्थितियों के कारण कूलर की खस (पैड) से जल का **वाष्पीकरण** अत्यंत तीव्र गति से होता है। वाष्पीकरण के लिए आवश्यक गुप्त ऊष्मा भीतर की हवा से ली जाती है, जिससे कूलर अधिक ठंडी हवा देता है।\n\n**मॉडल प्रश्न 2 (2 अंक): गैस पूरी तरह उस बर्तन को भर देती है जिसमें इसे रखते हैं — क्यों?**\n- **मॉडल उत्तर:** गैस के कणों के बीच आकर्षण बल नगण्य होता है और उनकी गतिज ऊर्जा अत्यधिक होती है। अतः कण सभी दिशाओं में तीव्र गति से घूमकर बर्तन के संपूर्ण उपलब्ध स्थान को भर देते हैं।\n\n**मॉडल प्रश्न 3 (5 अंक): वाष्पीकरण को प्रभावित करने वाले चारों कारकों का दैनिक जीवन के उदाहरण सहित वर्णन करें।**\n1. **सतह क्षेत्रफल:** क्षेत्रफल बढ़ने पर वाष्पीकरण बढ़ता है (जैसे कपड़े फैलाकर सुखाना)।\n2. **तापमान:** ताप बढ़ने से गतिज ऊर्जा बढ़ती है (जैसे तेज धूप में कपड़े जल्दी सूखना)।\n3. **आर्द्रता:** वायु में नमी अधिक होने पर वाष्पीकरण घटता है (जैसे वर्षा ऋतु में कपड़े देर से सूखना)।\n4. **वायु की गति:** तेज हवा जलवाष्प को दूर हटाती है (जैसे पंखे के नीचे पसीना जल्दी सूखना)।",
    "concept_md_en": "### BSEB Model Short & Long Q&A\n\n**Model Q1 (2 Marks): Why does a desert cooler cool better on a hot dry day?**\n- **Model Answer:** On a hot dry day, temperature is high and atmospheric humidity is low. Both factors accelerate **evaporation** of water from the cooler pads. The latent heat of vaporisation is drawn from the incoming air, delivering noticeably cooler air.\n\n**Model Q2 (2 Marks): Why does a gas fill completely the vessel in which it is kept?**\n- **Model Answer:** Gas particles have negligible inter-particle attraction and very high kinetic energy. They move rapidly in all random directions, occupying the entire available volume of the container.\n\n**Model Q3 (5 Marks): Explain the four factors affecting evaporation with everyday examples.**\n1. **Surface Area:** Larger area speeds evaporation (spreading wet clothes).\n2. **Temperature:** Higher heat raises kinetic energy (clothes dry faster in summer sun).\n3. **Humidity:** Higher moisture slows evaporation (slow drying during Bihar monsoon).\n4. **Wind Speed:** Faster wind sweeps away vapour (sweat dries quickly under a fan).",
    "exam_tip_hi": "अंतर वाले प्रश्नों को हमेशा स्केल से सीधी **सारणी (Table)** बनाकर लिखें — इससे परीक्षक को प्रत्येक बिंदु स्पष्ट दिखता है और पूरे अंक मिलते हैं।",
    "exam_tip_en": "Always write comparison questions in a neat **ruled table** — examiners spot each point instantly and award full marks.",
    "glossary_terms": [
      {
        "term_hi": "केल्विन पैमाना (Kelvin Scale)",
        "term_en": "Kelvin Scale",
        "pronunciation_hi": "केल्विन स्केल",
        "definition_hi": "तापमान का अंतर्राष्ट्रीय (SI) पैमाना जिसमें 0°C = 273.15 K होता है।",
        "definition_en": "SI scale of temperature where 0°C equals 273.15 K."
      },
      {
        "term_hi": "वायुमंडलीय दाब (Atmospheric Pressure)",
        "term_en": "Atmospheric Pressure",
        "pronunciation_hi": "एटमॉस्फेरिक प्रेशर",
        "definition_hi": "समुद्र तल पर वायुमंडल द्वारा लगाया गया मानक दाब (1 atm = 1.01 × 10⁵ Pa)।",
        "definition_en": "Standard pressure exerted by the atmosphere at sea level (1 atm = 1.01 × 10⁵ Pa)."
      }
    ],
    "quick_check": {
      "q_hi": "दाब का SI मात्रक क्या है और 1 atm कितने पास्कल के बराबर होता है?",
      "q_en": "What is the SI unit of pressure, and how many Pascals equal 1 atm?",
      "answer_hi": "दाब का SI मात्रक पास्कल (Pa) है; 1 atm = 1.01 × 10⁵ Pa।",
      "answer_en": "SI unit of pressure is Pascal (Pa); 1 atm = 1.01 × 10⁵ Pa."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [
    {
      "latex": "T(\\text{K}) = T(^\\circ\\text{C}) + 273",
      "label_hi": "सेल्सियस से केल्विन रूपांतरण",
      "label_en": "Celsius to Kelvin conversion",
      "when_to_use_hi": "जब तापमान °C में दिया हो और SI मात्रक K में पूछा जाए।",
      "when_to_use_en": "When temperature is given in °C and asked in SI unit K."
    },
    {
      "latex": "T(^\\circ\\text{C}) = T(\\text{K}) - 273",
      "label_hi": "केल्विन से सेल्सियस रूपांतरण",
      "label_en": "Kelvin to Celsius conversion",
      "when_to_use_hi": "जब तापमान K में दिया हो और °C में बदलना हो।",
      "when_to_use_en": "When temperature is given in K and must be converted to °C."
    },
    {
      "latex": "\\rho = \\frac{m}{V}",
      "label_hi": "घनत्व का सूत्र",
      "label_en": "Density formula",
      "when_to_use_hi": "बर्फ के तैरने या पदार्थों के घनत्व क्रम की तुलना के समय।",
      "when_to_use_en": "When comparing densities or explaining why ice floats."
    },
    {
      "latex": "Q = m L_f, \\quad Q = m L_v",
      "label_hi": "संगलन एवं वाष्पीकरण की गुप्त ऊष्मा",
      "label_en": "Latent heat of fusion & vaporisation",
      "when_to_use_hi": "स्थिर तापमान पर अवस्था परिवर्तन की ऊष्मा गणना हेतु।",
      "when_to_use_en": "For heat absorbed during phase change at constant temperature."
    }
  ],
  "key_dates_or_facts": [
    {
      "tag": "SI Units",
      "fact_hi": "तापमान का SI मात्रक केल्विन (K) और दाब का SI मात्रक पास्कल (Pa) है।",
      "fact_en": "SI unit of temperature is Kelvin (K) and pressure is Pascal (Pa)."
    },
    {
      "tag": "Water Points",
      "fact_hi": "बर्फ का गलनांक 273.15 K (0°C) तथा शुद्ध जल का क्वथनांक 373 K (100°C) है।",
      "fact_en": "Ice melts at 273.15 K (0°C) and pure water boils at 373 K (100°C)."
    },
    {
      "tag": "Dry Ice",
      "fact_hi": "ठोस कार्बन डाइऑक्साइड (CO₂) को शुष्क बर्फ (Dry Ice) कहते हैं।",
      "fact_en": "Solid carbon dioxide (CO₂) is known as Dry Ice."
    },
    {
      "tag": "Plasma & BEC",
      "fact_hi": "आधुनिक विज्ञान में पदार्थ की दो अतिरिक्त अवस्थाएँ प्लाज्मा व बोस-आइंस्टाइन कंडेनसेट (BEC) मानी जाती हैं।",
      "fact_en": "Modern science recognises two extra states: Plasma and Bose-Einstein Condensate (BEC)."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "केल्विन तापमान के साथ डिग्री का चिह्न (°K) लिख देना।",
      "mistake_en": "Writing a degree symbol with Kelvin (°K).",
      "fix_hi": "केल्विन के साथ कभी डिग्री नहीं लगता; केवल 300 K लिखें।",
      "fix_en": "Never use a degree sign with Kelvin; write simply 300 K."
    },
    {
      "mistake_hi": "वाष्पीकरण और क्वथन को एक ही प्रक्रिया समझ लेना।",
      "mistake_en": "Treating evaporation and boiling as identical processes.",
      "fix_hi": "वाष्पीकरण सतही है और किसी भी ताप पर होता है; क्वथन समष्टि गुण है जो केवल क्वथनांक पर होता है।",
      "fix_en": "Evaporation is surface-only at any temperature; boiling is a bulk process at boiling point."
    },
    {
      "mistake_hi": "गैस से सीधे ठोस बनने को भी ऊर्ध्वपातन लिख देना।",
      "mistake_en": "Calling gas-to-solid transition sublimation instead of deposition.",
      "fix_hi": "ठोस → गैस = ऊर्ध्वपातन (Sublimation); गैस → ठोस = निक्षेपण (Deposition)।",
      "fix_en": "Solid → Gas = Sublimation; Gas → Solid = Deposition."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "केल्विन-सेल्सियस रूपांतरण संख्यात्मक",
      "topic_en": "Kelvin-Celsius Conversion Numericals",
      "years": [
        "2021",
        "2022",
        "2024",
        "2025"
      ],
      "expected_marks": 2
    },
    {
      "topic_hi": "गुप्त ऊष्मा, बर्फ बनाम जल व भाप से जलन",
      "topic_en": "Latent Heat, Ice vs Water & Steam Burns",
      "years": [
        "2020",
        "2022",
        "2023",
        "2025"
      ],
      "expected_marks": 2
    },
    {
      "topic_hi": "वाष्पीकरण से शीतलता व प्रभावित करने वाले कारक",
      "topic_en": "Evaporative Cooling & 4 Affecting Factors",
      "years": [
        "2019",
        "2021",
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
  'bseb-9-sci-ch1',
  3,
  'विद्यार्थी पदार्थ की कणीय प्रकृति को प्रयोगों द्वारा सिद्ध कर सकेंगे, ठोस-द्रव-गैस की तुलना कर सकेंगे, केल्विन-सेल्सियस रूपांतरण हल कर सकेंगे और वाष्पीकरण से शीतलता की वैज्ञानिक व्याख्या कर सकेंगे।',
  'Students will demonstrate particulate nature of matter, compare solid/liquid/gas states, solve Kelvin-Celsius conversions, and scientifically explain evaporative cooling.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "पीरियड 1: पदार्थ के कणों के गुण व तीन अवस्थाएँ",
    "phase_en": "Period 1: Particle Properties & Three States of Matter",
    "teacher_action_hi": "कक्षा में एक पारदर्शी गिलास में जल लेकर उसमें नमक घोलें और जल स्तर चिह्नित कर दिखाएँ कि स्तर नहीं बढ़ा। फिर कोने में अगरबत्ती जलाकर विसरण का प्रत्यक्ष अनुभव कराएँ। श्यामपट्ट पर ठोस-द्रव-गैस के कण चित्र बनाएँ।",
    "teacher_action_en": "Dissolve a spoon of salt in a marked glass of water to show unchanged volume. Light an agarbatti in one corner to demonstrate diffusion. Sketch solid, liquid, and gas particle boxes on the blackboard.",
    "student_check_hi": "त्वरित प्रश्न: \"नमक घुलने पर पानी का स्तर क्यों नहीं बढ़ा?\"",
    "student_check_en": "Quick check: \"Why did the water level not rise after dissolving salt?\""
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "पीरियड 2: गलनांक, क्वथनांक, गुप्त ऊष्मा और तापमान रूपांतरण",
    "phase_en": "Period 2: Melting/Boiling Point, Latent Heat & Conversions",
    "teacher_action_hi": "श्यामपट्ट पर K = °C + 273 लिखकर 5 अभ्यास प्रश्न हल कराएँ। बर्फ के 0°C पर पिघलते समय स्थिर ताप के ग्राफ द्वारा गुप्त ऊष्मा समझाएँ तथा कपूर से ऊर्ध्वपातन की अवधारणा स्पष्ट करें।",
    "teacher_action_en": "Write K = °C + 273 on the board and drill 5 conversions. Explain latent heat using a flat melting plateau at 0°C and demonstrate sublimation conceptually using camphor.",
    "student_check_hi": "मौखिक जाँच: \"373 K कितने डिग्री सेल्सियस के बराबर है?\"",
    "student_check_en": "Oral check: \"How many degrees Celsius equal 373 K?\""
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "पीरियड 3: वाष्पीकरण के कारक, मटका शीतलता व OMR अभ्यास",
    "phase_en": "Period 3: Evaporation Factors, Matka Cooling & OMR Drill",
    "teacher_action_hi": "छात्रों की हथेली पर दो बूँद स्पिरिट/सैनिटाइज़र डालकर वाष्पीकरण से ठंडक महसूस कराएँ। मिट्टी के घड़े, सूती कपड़ों और कूलर के पीछे एक ही सिद्धांत जोड़ें। अंत में 10 मौखिक MCQ लें।",
    "teacher_action_en": "Place two drops of hand sanitiser on students’ palms to feel evaporative cooling. Connect matka, cotton clothes, and desert cooler to one unified principle. Finish with 10 oral MCQs.",
    "student_check_hi": "अंतिम जाँच: \"बरसात के दिन कपड़े देर से क्यों सूखते हैं?\"",
    "student_check_en": "Exit check: \"Why do clothes dry slowly on a humid rainy day?\""
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "तापमान रूपांतरण व अवस्था मानक बिंदु",
    "heading_en": "Temperature Conversions & Standard Phase Points",
    "points_hi": [
      "K = °C + 273  |  °C = K - 273",
      "बर्फ का गलनांक = 0°C = 273 K  |  जल का क्वथनांक = 100°C = 373 K",
      "ठोस → गैस = ऊर्ध्वपातन (कपूर, NH₄Cl, शुष्क बर्फ CO₂)"
    ],
    "points_en": [
      "K = °C + 273  |  °C = K - 273",
      "Melting point of ice = 0°C = 273 K  |  Boiling point of water = 100°C = 373 K",
      "Solid → Gas = Sublimation (Camphor, NH₄Cl, Dry ice CO₂)"
    ]
  },
  {
    "heading_hi": "वाष्पीकरण दर का सूत्र",
    "heading_en": "Evaporation Rate Rules",
    "points_hi": [
      "बढ़ता है: सतह क्षेत्रफल ↑, तापमान ↑, वायु गति ↑",
      "घटता है: आर्द्रता (नमी) ↑",
      "शीतलता नियम: वाष्पीकरण सदैव परिवेश से गुप्त ऊष्मा लेता है।"
    ],
    "points_en": [
      "Increases with: Surface area ↑, Temperature ↑, Wind speed ↑",
      "Decreases with: Humidity ↑",
      "Cooling rule: Evaporation always absorbs latent heat from surroundings."
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "शून्य-लागत \"मानव कण नाटिका\" व सैनिटाइज़र शीतलता प्रयोग",
    "title_en": "Zero-Cost \"Human Particle Drama\" & Sanitiser Cooling Demo",
    "materials_hi": "कक्षा का खुला स्थान, 10 छात्र और 1 बोतल अल्कोहल सैनिटाइज़र।",
    "materials_en": "Open classroom floor, 10 volunteer students, and 1 bottle of alcohol sanitiser.",
    "steps_hi": "10 छात्रों को पहले हाथ जोड़कर सटकर खड़े करें (ठोस), फिर हाथ ढीले कर जगह बदलने दें (द्रव), और फिर चारों दिशाओं में हल्की चाल से घुमाएँ (गैस)। इसके बाद हथेली पर सैनिटाइज़र की बूँद से शीतलता का कारण पूछें।",
    "steps_en": "Have 10 students lock elbows tightly (solid), loosen grip and slide past one another (liquid), then walk briskly apart (gas). Follow with a drop of sanitiser on palms to connect cooling to evaporation."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "ठोस, द्रव व गैस के 5 अंतर सारणीबद्ध करें तथा 293 K, 300 K, 470 K को °C में बदलें।",
    "task_en": "Tabulate 5 differences among solid, liquid, and gas, and convert 293 K, 300 K, and 470 K to °C."
  },
  {
    "level": "BOARD",
    "task_hi": "मिट्टी के घड़े का जल ठंडा क्यों होता है और भाप से जलन उबलते जल से अधिक क्यों होती है — 4-4 पंक्तियों में लिखें।",
    "task_en": "Explain in 4 lines each why earthen pot water stays cool and why steam burns worse than boiling water."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "अपने घर में रसोई और आँगन में होने वाले 4 अवस्था परिवर्तन (संगलन, वाष्पीकरण, संघनन, ऊर्ध्वपातन) की सचित्र डायरी तैयार करें।",
    "task_en": "Prepare a short illustrated diary of 4 phase changes (fusion, evaporation, condensation, sublimation) observed at home."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र मानते हैं कि बर्फ पिघलते समय ऊष्मा देने पर उसका तापमान बढ़ता रहता है।",
    "misconception_en": "Students think temperature keeps rising while ice is melting.",
    "correction_hi": "जब तक संपूर्ण बर्फ पिघलकर जल न बन जाए, तापमान 0°C (273 K) पर स्थिर रहता है क्योंकि ऊष्मा संगलन की गुप्त ऊष्मा में खर्च होती है।",
    "correction_en": "Temperature stays locked at 0°C (273 K) until all ice melts because heat is used as latent heat of fusion."
  },
  {
    "misconception_hi": "छात्र समझते हैं कि बर्फीले गिलास के बाहर की बूँदें गिलास के अंदर से रिसकर आई हैं।",
    "misconception_en": "Students believe droplets outside an ice-cold glass seeped through the glass wall.",
    "correction_hi": "वे बूँदें वायुमंडल की जलवाष्प के ठंडी सतह से टकराकर संघनित (Condense) होने से बनती हैं।",
    "correction_en": "Those droplets come from atmospheric water vapour condensing on the cold outer surface."
  },
  {
    "misconception_hi": "छात्र स्पंज को द्रव या गैस समझ लेते हैं क्योंकि वह दब जाता है।",
    "misconception_en": "Students misclassify sponge as non-solid because it compresses.",
    "correction_hi": "स्पंज ठोस है; दबाने पर केवल उसके सूक्ष्म छिद्रों में फँसी हवा बाहर निकलती है।",
    "correction_en": "Sponge is a solid; pressing merely forces trapped air out of its tiny pores."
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
    '10000029-0001-4000-8000-000000000001', 'bseb-9-sci', 'bseb-9-sci-ch1', 'Temperature Conversion', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Class 9',
    'सेल्सियस (°C) और केल्विन (K) पैमाने के बीच रूपांतरण सूत्र याद करें।',
    'Memorise the conversion formulas between Celsius (°C) and Kelvin (K).',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "सेल्सियस को केल्विन में और केल्विन को सेल्सियस में कैसे बदलते हैं?",
  "front_en": "How do you convert Celsius to Kelvin and Kelvin to Celsius?",
  "back_hi": "K = °C + 273 तथा °C = K - 273। उदाहरण: 0°C = 273 K, 27°C = 300 K, 100°C = 373 K।",
  "back_en": "K = °C + 273 and °C = K - 273. Examples: 0°C = 273 K, 27°C = 300 K, 100°C = 373 K.",
  "pronunciation_hi": "केल्विन बराबर सेल्सियस प्लस दो सौ तिहत्तर",
  "mnemonic_hi": "C से K जाना (वर्णमाला में आगे) = +273 जोड़ें; K से C लौटना (पीछे) = -273 घटाएँ!",
  "mnemonic_en": "C to K (forward in alphabet) = +273; K to C (backward) = -273!",
  "formula_latex": "T(\\text{K}) = T(^\\circ\\text{C}) + 273"
}$json$::jsonb,
    true
  ),
  (
    '10000029-0001-4000-8000-000000000002', 'bseb-9-sci', 'bseb-9-sci-ch1', 'Sublimation Examples', 'PRACTICE', 'FLASHCARD', 'BOARD', 'BSEB Class 9',
    'ऊर्ध्वपातन (Sublimation) करने वाले प्रमुख पदार्थों की सूची याद करें।',
    'Recall the classic substances that undergo sublimation.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "ऊर्ध्वपातन (Sublimation) क्या है और इसके 4 प्रमुख उदाहरण कौन से हैं?",
  "front_en": "What is Sublimation, and what are its 4 classic examples?",
  "back_hi": "ठोस का बिना द्रव बने सीधे गैस में बदलना ऊर्ध्वपातन है। उदाहरण: कपूर, नैफ्थलीन, अमोनियम क्लोराइड (NH₄Cl), शुष्क बर्फ (ठोस CO₂)।",
  "back_en": "Direct solid-to-gas change without melting. Examples: Camphor, Naphthalene, Ammonium chloride (NH₄Cl), Dry ice (solid CO₂).",
  "pronunciation_hi": "सब्लिमेशन (ऊर्ध्वपातन)",
  "mnemonic_hi": "याद ट्रिक \"क-नै-अ-शु\": कपूर, नैफ्थलीन, अमोनियम क्लोराइड, शुष्क बर्फ!",
  "mnemonic_en": "Memory code \"CAND\": Camphor, Ammonium chloride, Naphthalene, Dry ice!"
}$json$::jsonb,
    true
  ),
  (
    '10000029-0001-4000-8000-000000000003', 'bseb-9-sci', 'bseb-9-sci-ch1', 'State Transitions Match', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB Class 9',
    'अवस्था परिवर्तन की प्रक्रियाओं को उनके सही रूपांतरण से मिलाएँ:',
    'Match each phase transition process with its exact state change:',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "बाएँ स्तंभ के परिवर्तन को दाएँ स्तंभ की सही प्रक्रिया से जोड़ें",
  "instruction_en": "Pair each change on the left with its process name on the right",
  "pairs": [
    {
      "id": "p1",
      "left_hi": "ठोस → द्रव",
      "left_en": "Solid → Liquid",
      "right_hi": "संगलन (Fusion)",
      "right_en": "Fusion (Melting)"
    },
    {
      "id": "p2",
      "left_hi": "द्रव → गैस",
      "left_en": "Liquid → Gas",
      "right_hi": "वाष्पीकरण (Vaporisation)",
      "right_en": "Vaporisation"
    },
    {
      "id": "p3",
      "left_hi": "गैस → द्रव",
      "left_en": "Gas → Liquid",
      "right_hi": "संघनन (Condensation)",
      "right_en": "Condensation"
    },
    {
      "id": "p4",
      "left_hi": "ठोस → गैस (सीधे)",
      "left_en": "Solid → Gas (direct)",
      "right_hi": "ऊर्ध्वपातन (Sublimation)",
      "right_en": "Sublimation"
    },
    {
      "id": "p5",
      "left_hi": "गैस → ठोस (सीधे)",
      "left_en": "Gas → Solid (direct)",
      "right_hi": "निक्षेपण (Deposition)",
      "right_en": "Deposition"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000029-0001-4000-8000-000000000004', 'bseb-9-sci', 'bseb-9-sci-ch1', 'Interconversion Triangle', 'PRACTICE', 'DIAGRAM_LABEL', 'BOARD', 'BSEB Class 9',
    'पदार्थ की तीन अवस्थाओं के अंतःरूपांतरण त्रिभुज में (1), (2), (3) और (4) की प्रक्रिया पहचानें:',
    'Identify transitions (1), (2), (3), and (4) in the interconversion triangle of states of matter:',
    NULL, NULL,
    'तीर की दिशा ध्यान से देखें: ठोस से द्रव, द्रव से गैस, गैस से द्रव और ठोस से सीधे गैस।', 'Follow each arrow direction carefully: solid to liquid, liquid to gas, gas to liquid, and solid directly to gas.',
    '(1) संगलन (ठोस → द्रव), (2) वाष्पीकरण (द्रव → गैस), (3) संघनन (गैस → द्रव), (4) ऊर्ध्वपातन (ठोस → गैस)।', '(1) Fusion (Solid → Liquid), (2) Vaporisation (Liquid → Gas), (3) Condensation (Gas → Liquid), (4) Sublimation (Solid → Gas).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "DIAGRAM_LABEL",
  "instruction_hi": "त्रिभुज पर अंकित चारों प्रक्रियाओं (1–4) का सही नाम चुनें",
  "instruction_en": "Choose the right process name for pins (1–4) on the triangle",
  "diagram": {
    "type": "SVG_DIAGRAM",
    "title_hi": "पदार्थ की तीन अवस्थाओं का अंतःरूपांतरण",
    "title_en": "Interconversion of the Three States of Matter",
    "caption_hi": "ऊष्मा व दाब परिवर्तन से पदार्थ एक अवस्था से दूसरी अवस्था में बदलता है।",
    "caption_en": "Changing heat or pressure interconverts matter among its three states.",
    "viewBox": "0 0 560 270",
    "elements": [
      {
        "kind": "rect",
        "x": 225,
        "y": 20,
        "width": 110,
        "height": 42,
        "rx": 8,
        "fill": "#EFF6FF",
        "stroke": "#1E3A8A",
        "strokeWidth": 2.5
      },
      {
        "kind": "label",
        "x": 280,
        "y": 46,
        "text_hi": "ठोस (Solid)",
        "text_en": "SOLID",
        "fill": "#1E3A8A",
        "fontSize": 13,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "rect",
        "x": 55,
        "y": 195,
        "width": 115,
        "height": 42,
        "rx": 8,
        "fill": "#ECFDF5",
        "stroke": "#059669",
        "strokeWidth": 2.5
      },
      {
        "kind": "label",
        "x": 112,
        "y": 221,
        "text_hi": "द्रव (Liquid)",
        "text_en": "LIQUID",
        "fill": "#059669",
        "fontSize": 13,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "rect",
        "x": 390,
        "y": 195,
        "width": 115,
        "height": 42,
        "rx": 8,
        "fill": "#FEF3C7",
        "stroke": "#D97706",
        "strokeWidth": 2.5
      },
      {
        "kind": "label",
        "x": 447,
        "y": 221,
        "text_hi": "गैस (Gas)",
        "text_en": "GAS",
        "fill": "#B45309",
        "fontSize": 13,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "arrow",
        "x1": 235,
        "y1": 62,
        "x2": 125,
        "y2": 190,
        "stroke": "#1E3A8A",
        "strokeWidth": 2.2
      },
      {
        "kind": "arrow",
        "x1": 175,
        "y1": 206,
        "x2": 385,
        "y2": 206,
        "stroke": "#059669",
        "strokeWidth": 2.2
      },
      {
        "kind": "arrow",
        "x1": 385,
        "y1": 228,
        "x2": 175,
        "y2": 228,
        "stroke": "#7C3AED",
        "strokeWidth": 2.2
      },
      {
        "kind": "arrow",
        "x1": 325,
        "y1": 62,
        "x2": 435,
        "y2": 190,
        "stroke": "#DC2626",
        "strokeWidth": 2.2
      },
      {
        "kind": "circle",
        "cx": 165,
        "cy": 120,
        "r": 9,
        "fill": "#1E3A8A"
      },
      {
        "kind": "label",
        "x": 142,
        "y": 124,
        "text_hi": "(1)",
        "text_en": "(1)",
        "fill": "#1E3A8A",
        "fontSize": 13,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "circle",
        "cx": 280,
        "cy": 194,
        "r": 9,
        "fill": "#059669"
      },
      {
        "kind": "label",
        "x": 280,
        "y": 178,
        "text_hi": "(2)",
        "text_en": "(2)",
        "fill": "#059669",
        "fontSize": 13,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "circle",
        "cx": 280,
        "cy": 242,
        "r": 9,
        "fill": "#7C3AED"
      },
      {
        "kind": "label",
        "x": 280,
        "y": 263,
        "text_hi": "(3)",
        "text_en": "(3)",
        "fill": "#7C3AED",
        "fontSize": 13,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "circle",
        "cx": 395,
        "cy": 120,
        "r": 9,
        "fill": "#DC2626"
      },
      {
        "kind": "label",
        "x": 420,
        "y": 124,
        "text_hi": "(4)",
        "text_en": "(4)",
        "fill": "#DC2626",
        "fontSize": 13,
        "anchor": "middle",
        "bold": true
      }
    ]
  },
  "hotspots": [
    {
      "id": "h1",
      "x": 165,
      "y": 120,
      "label_code": "1",
      "answer_hi": "संगलन (Fusion)",
      "answer_en": "Fusion (Melting)",
      "options_hi": [
        "संगलन (Fusion)",
        "वाष्पीकरण (Vaporisation)",
        "संघनन (Condensation)",
        "ऊर्ध्वपातन (Sublimation)"
      ],
      "options_en": [
        "Fusion (Melting)",
        "Vaporisation",
        "Condensation",
        "Sublimation"
      ]
    },
    {
      "id": "h2",
      "x": 280,
      "y": 194,
      "label_code": "2",
      "answer_hi": "वाष्पीकरण (Vaporisation)",
      "answer_en": "Vaporisation",
      "options_hi": [
        "संगलन (Fusion)",
        "वाष्पीकरण (Vaporisation)",
        "संघनन (Condensation)",
        "ऊर्ध्वपातन (Sublimation)"
      ],
      "options_en": [
        "Fusion (Melting)",
        "Vaporisation",
        "Condensation",
        "Sublimation"
      ]
    },
    {
      "id": "h3",
      "x": 280,
      "y": 242,
      "label_code": "3",
      "answer_hi": "संघनन (Condensation)",
      "answer_en": "Condensation",
      "options_hi": [
        "संगलन (Fusion)",
        "वाष्पीकरण (Vaporisation)",
        "संघनन (Condensation)",
        "ऊर्ध्वपातन (Sublimation)"
      ],
      "options_en": [
        "Fusion (Melting)",
        "Vaporisation",
        "Condensation",
        "Sublimation"
      ]
    },
    {
      "id": "h4",
      "x": 395,
      "y": 120,
      "label_code": "4",
      "answer_hi": "ऊर्ध्वपातन (Sublimation)",
      "answer_en": "Sublimation",
      "options_hi": [
        "संगलन (Fusion)",
        "वाष्पीकरण (Vaporisation)",
        "संघनन (Condensation)",
        "ऊर्ध्वपातन (Sublimation)"
      ],
      "options_en": [
        "Fusion (Melting)",
        "Vaporisation",
        "Condensation",
        "Sublimation"
      ]
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000029-0001-4000-8000-000000000005', 'bseb-9-sci', 'bseb-9-sci-ch1', 'Evaporative Cooling Rule', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB Class 9',
    'वाष्पीकरण से शीतलता के वैज्ञानिक सिद्धांत का वाक्य सही क्रम में जोड़ें:',
    'Assemble the tokens in exact order to form the scientific rule of evaporative cooling:',
    NULL, NULL,
    'वाष्पीकरण के दौरान द्रव के कण आस-पास से गुप्त ऊष्मा अवशोषित करते हैं।', 'During evaporation, surface liquid particles absorb latent heat from surroundings.',
    'सही कथन: "Evaporation causes cooling because particles absorb latent heat from surroundings" (वाष्पीकरण परिवेश से गुप्त ऊष्मा अवशोषित कर शीतलता देता है)।', 'Exact rule: "Evaporation causes cooling because particles absorb latent heat from surroundings".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "वाष्पीकरण से शीतलता का नियम बनाएँ",
  "prompt_en": "Build the rule of evaporative cooling",
  "grammar_formula": "Process (Evaporation) + Effect (causes cooling) + Reason (particles absorb latent heat)",
  "tokens": [
    "Evaporation",
    "causes",
    "cooling",
    "because",
    "particles",
    "absorb",
    "latent",
    "heat",
    "from",
    "surroundings"
  ],
  "distractors": [
    "Boiling",
    "release",
    "pressure"
  ],
  "correct_sentence": "Evaporation causes cooling because particles absorb latent heat from surroundings",
  "pronunciation_hi": "इवैपोरेशन कॉजेज कूलिंग बिकॉज पार्टिकल्स एब्जॉर्ब लैटेंट हीट फ्रॉम सराउंडिंग्स"
}$json$::jsonb,
    true
  ),
  (
    '10000029-0001-4000-8000-000000000006', 'bseb-9-sci', 'bseb-9-sci-ch1', 'Earthen Pot Cooling', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB Class 9',
    'बिहार की भीषण गर्मी में मिट्टी के घड़े (मटके) का पानी ठंडा रहने का सही वैज्ञानिक कारण चुनें:',
    'Select the exact scientific reason why water in an earthen pot (matka) stays cool during Bihar summer:',
    NULL, NULL,
    'मिट्टी के घड़े की दीवार में असंख्य सूक्ष्म छिद्र होते हैं।', 'The walls of an earthen pot have countless microscopic pores.',
    'सूक्ष्म छिद्रों से रिसा जल बाहरी सतह पर वाष्पित होते समय अंदर के जल से गुप्त ऊष्मा लेता है, जिससे मटके का पानी ठंडा रहता है।', 'Water seeping through tiny pores evaporates from the outer surface by drawing latent heat from inside, cooling the pot water.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "PROMPT_BUILDER",
  "scene_title_hi": "बिहार की मई गर्मी — मिट्टी के मटके की प्रयोगशाला",
  "scene_title_en": "Bihar May Summer — Earthen Matka Cooling Lab",
  "prompt_hi": "44°C की लू में दादी ने मिट्टी के मटके में पानी रखा और स्टील के लोटे में भी। दो घंटे बाद मटके का पानी ठंडा हो गया पर स्टील का नहीं। सही कारण क्या है?",
  "prompt_en": "In 44°C loo, grandmother stored water in a clay matka and a steel jug. After 2 hours, the matka water turned cool while steel stayed warm. Why?",
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "मटके के सूक्ष्म छिद्रों से जल रिसकर वाष्पित होता है और अंदर से गुप्त ऊष्मा खींच लेता है",
      "label_en": "Water seeps through clay micro-pores, evaporates, and draws latent heat from inside"
    },
    {
      "id": "c2",
      "icon": "PenTool",
      "label_hi": "मिट्टी स्वयं रासायनिक अभिक्रिया करके बर्फ बनाती है",
      "label_en": "Clay performs a chemical reaction that produces ice inside"
    },
    {
      "id": "c3",
      "icon": "Search",
      "label_hi": "स्टील ऊष्मा का कुचालक है जबकि मिट्टी सुचालक है",
      "label_en": "Steel is an insulator of heat while clay is a good conductor"
    },
    {
      "id": "c4",
      "icon": "Sparkles",
      "label_hi": "मटके में जल का ऊर्ध्वपातन सीधे गैस में हो जाता है",
      "label_en": "Water in the matka undergoes direct sublimation into gas"
    }
  ],
  "correct_choice_id": "c1"
}$json$::jsonb,
    true
  ),
  (
    '10000029-0001-4000-8000-000000000007', 'bseb-9-sci', 'bseb-9-sci-ch1', 'SI Unit of Temperature', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'तापमान का अंतर्राष्ट्रीय (SI) मात्रक क्या है?',
    'What is the SI unit of temperature?',
    $json$[{"key":"A","text_hi":"केल्विन (K)","text_en":"Kelvin (K)"},{"key":"B","text_hi":"डिग्री सेल्सियस (°C)","text_en":"Degree Celsius (°C)"},{"key":"C","text_hi":"फारेनहाइट (°F)","text_en":"Fahrenheit (°F)"},{"key":"D","text_hi":"जूल (J)","text_en":"Joule (J)"}]$json$::jsonb, 'A',
    'इस मात्रक के साथ कभी डिग्री का चिह्न नहीं लगाया जाता।', 'This unit never uses a degree symbol.',
    'तापमान का SI मात्रक केल्विन (K) है, जहाँ $0^\circ\text{C} = 273.15\text{ K}$ होता है।', 'Kelvin (K) is the SI unit of temperature, where $0^\circ\text{C} = 273.15\text{ K}$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0001-4000-8000-000000000008', 'bseb-9-sci', 'bseb-9-sci-ch1', 'Dry Ice', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'शुष्क बर्फ (Dry Ice) रासायनिक रूप से क्या है?',
    'Chemically, what is Dry Ice?',
    $json$[{"key":"A","text_hi":"ठोस जल ($H_2O$)","text_en":"Solid water ($H_2O$)"},{"key":"B","text_hi":"ठोस कार्बन डाइऑक्साइड ($CO_2$)","text_en":"Solid carbon dioxide ($CO_2$)"},{"key":"C","text_hi":"ठोस नाइट्रोजन ($N_2$)","text_en":"Solid nitrogen ($N_2$)"},{"key":"D","text_hi":"ठोस अमोनिया ($NH_3$)","text_en":"Solid ammonia ($NH_3$)"}]$json$::jsonb, 'B',
    'यह $1\text{ atm}$ दाब पर बिना द्रव बने सीधे गैस में बदल जाती है।', 'It sublimes directly into gas at $1\text{ atm}$ without turning liquid.',
    'उच्च दाब पर संपीडित ठोस $CO_2$ को शुष्क बर्फ कहते हैं क्योंकि यह बिना गीला किए सीधे गैस बन जाती है।', 'Solid $CO_2$ stored under high pressure is called dry ice because it sublimes directly without wetting surfaces.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0001-4000-8000-000000000009', 'bseb-9-sci', 'bseb-9-sci-ch1', 'Kelvin Conversion', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    '$300\text{ K}$ तापमान का मान सेल्सियस पैमाने पर कितना होगा?',
    'What is the value of $300\text{ K}$ on the Celsius scale?',
    $json$[{"key":"A","text_hi":"$573^\\circ\\text{C}$","text_en":"$573^\\circ\\text{C}$"},{"key":"B","text_hi":"$30^\\circ\\text{C}$","text_en":"$30^\\circ\\text{C}$"},{"key":"C","text_hi":"$27^\\circ\\text{C}$","text_en":"$27^\\circ\\text{C}$"},{"key":"D","text_hi":"$100^\\circ\\text{C}$","text_en":"$100^\\circ\\text{C}$"}]$json$::jsonb, 'C',
    'सूत्र $T(^\circ\text{C}) = T(\text{K}) - 273$ का प्रयोग करें।', 'Use $T(^\circ\text{C}) = T(\text{K}) - 273$.',
    '$300 - 273 = 27^\circ\text{C}$।', '$300 - 273 = 27^\circ\text{C}$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0001-4000-8000-000000000010', 'bseb-9-sci', 'bseb-9-sci-ch1', 'Evaporation Humidity', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    'निम्नलिखित में से किस परिस्थिति में जल के वाष्पीकरण की दर **घट** जाएगी?',
    'Under which condition will the rate of evaporation of water **decrease**?',
    $json$[{"key":"A","text_hi":"तापमान में वृद्धि","text_en":"Increase in temperature"},{"key":"B","text_hi":"सतह क्षेत्रफल में वृद्धि","text_en":"Increase in surface area"},{"key":"C","text_hi":"वायु की गति में वृद्धि","text_en":"Increase in wind speed"},{"key":"D","text_hi":"वायु की आर्द्रता (नमी) में वृद्धि","text_en":"Increase in atmospheric humidity"}]$json$::jsonb, 'D',
    'बरसात के चिपचिपे दिनों में कपड़े क्यों देर से सूखते हैं?', 'Why do clothes take longer to dry on humid monsoon days?',
    'वायु में पहले से अधिक जलवाष्प (उच्च आर्द्रता) होने पर अतिरिक्त जल का वाष्पीकरण धीमा हो जाता है।', 'When air already holds abundant water vapour (high humidity), further evaporation slows down.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0001-4000-8000-000000000011', 'bseb-9-sci', 'bseb-9-sci-ch1', 'Sublimation Process', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    'कपूर और अमोनियम क्लोराइड को गर्म करने पर वे बिना द्रव बने सीधे गैस में बदल जाते हैं। यह प्रक्रिया क्या कहलाती है?',
    'On heating, camphor and ammonium chloride turn directly into gas without becoming liquid. This process is:',
    $json$[{"key":"A","text_hi":"ऊर्ध्वपातन (Sublimation)","text_en":"Sublimation"},{"key":"B","text_hi":"संघनन (Condensation)","text_en":"Condensation"},{"key":"C","text_hi":"संगलन (Fusion)","text_en":"Fusion"},{"key":"D","text_hi":"जमना (Solidification)","text_en":"Solidification"}]$json$::jsonb, 'A',
    'ठोस से सीधे वाष्प बनने की विशेष अवस्था परिवर्तन प्रक्रिया याद करें।', 'Recall the direct solid-to-vapour transition process.',
    'ठोस का द्रव अवस्था में आए बिना सीधे गैस में बदलना ऊर्ध्वपातन (Sublimation) कहलाता है।', 'Direct conversion from solid to gas without melting is called sublimation.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0001-4000-8000-000000000012', 'bseb-9-sci', 'bseb-9-sci-ch1', 'Inter-particle Attraction', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    'निम्न में से कणों के बीच आकर्षण बल का सही बढ़ता हुआ क्रम कौन-सा है?',
    'Which is the correct increasing order of force of attraction between particles?',
    $json$[{"key":"A","text_hi":"चीनी < जल < ऑक्सीजन","text_en":"Sugar < Water < Oxygen"},{"key":"B","text_hi":"ऑक्सीजन < जल < चीनी","text_en":"Oxygen < Water < Sugar"},{"key":"C","text_hi":"जल < ऑक्सीजन < चीनी","text_en":"Water < Oxygen < Sugar"},{"key":"D","text_hi":"ऑक्सीजन < चीनी < जल","text_en":"Oxygen < Sugar < Water"}]$json$::jsonb, 'B',
    'गैस में आकर्षण न्यूनतम और ठोस में आकर्षण अधिकतम होता है।', 'Attraction is weakest in gases and strongest in solids.',
    'ऑक्सीजन गैस है (न्यूनतम बल), जल द्रव है (मध्यम बल) और चीनी ठोस है (अधिकतम बल)।', 'Oxygen (gas) has minimal attraction, water (liquid) is intermediate, and sugar (solid) has the strongest attraction.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0001-4000-8000-000000000013', 'bseb-9-sci', 'bseb-9-sci-ch1', 'Liquefying Gas', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'किसी गैस को द्रव में परिवर्तित करने के लिए सबसे उपयुक्त परिस्थिति कौन-सी है?',
    'Which condition is most suitable for liquefying a gas?',
    $json$[{"key":"A","text_hi":"कम दाब और उच्च तापमान","text_en":"Low pressure and high temperature"},{"key":"B","text_hi":"कम दाब और कम तापमान","text_en":"Low pressure and low temperature"},{"key":"C","text_hi":"उच्च दाब और कम तापमान","text_en":"High pressure and low temperature"},{"key":"D","text_hi":"उच्च दाब और उच्च तापमान","text_en":"High pressure and high temperature"}]$json$::jsonb, 'C',
    'कणों को पास लाने के लिए दबाना और धीमा करने के लिए ठंडा करना पड़ता है।', 'Particles must be pushed closer and slowed down.',
    'दाब बढ़ाने से गैस के कण पास आते हैं तथा तापमान घटाने से उनकी गतिज ऊर्जा घटती है, जिससे गैस द्रवित हो जाती है।', 'High pressure brings gas particles closer while low temperature reduces their kinetic energy, causing liquefaction.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0001-4000-8000-000000000014', 'bseb-9-sci', 'bseb-9-sci-ch1', 'Latent Heat Plateau', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'बर्फ पिघलते समय लगातार ऊष्मा देने पर भी तापमान $0^\circ\text{C}$ पर स्थिर क्यों रहता है?',
    'Why does the temperature remain constant at $0^\circ\text{C}$ while ice is melting despite continuous heating?',
    $json$[{"key":"A","text_hi":"बर्फ ऊष्मा को परावर्तित कर देती है","text_en":"Ice reflects all heat away"},{"key":"B","text_hi":"थर्मामीटर $0^\\circ\\text{C}$ पर रुक जाता है","text_en":"The thermometer freezes at $0^\\circ\\text{C}$"},{"key":"C","text_hi":"बर्फ की गतिज ऊर्जा शून्य हो जाती है","text_en":"Kinetic energy of ice becomes zero"},{"key":"D","text_hi":"दी गई ऊष्मा कणों के आकर्षण बल को तोड़ने (संगलन की गुप्त ऊष्मा) में खर्च होती है","text_en":"Heat is consumed in overcoming inter-particle attraction (latent heat of fusion)"}]$json$::jsonb, 'D',
    'अवस्था परिवर्तन के समय ऊष्मा तापमान बढ़ाने के बजाय बंधन तोड़ती है।', 'During melting, heat breaks inter-particle attractions instead of raising temperature.',
    'संपूर्ण बर्फ पिघलने तक आपूर्ति की गई ऊष्मा संगलन की गुप्त ऊष्मा के रूप में कणों के आकर्षण बल को तोड़ने में प्रयुक्त होती है।', 'Until all ice melts, supplied heat is absorbed as latent heat of fusion to break inter-particle forces.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0001-4000-8000-000000000015', 'bseb-9-sci', 'bseb-9-sci-ch1', 'Non-Matter Identification', 'EXAM_ONLY', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'निम्नलिखित में से कौन पदार्थ (Matter) नहीं है?',
    'Which of the following is NOT matter?',
    $json$[{"key":"A","text_hi":"स्नेह (प्रेम) और विचार","text_en":"Love and thoughts"},{"key":"B","text_hi":"वायु","text_en":"Air"},{"key":"C","text_hi":"शीतल पेय","text_en":"Cold drink"},{"key":"D","text_hi":"बादाम","text_en":"Almonds"}]$json$::jsonb, 'A',
    'पदार्थ के लिए द्रव्यमान और स्थान घेरना दोनों आवश्यक हैं।', 'Matter must have both mass and volume.',
    'स्नेह और विचार भावनाएँ हैं जिनका कोई द्रव्यमान या आयतन नहीं होता, अतः ये पदार्थ नहीं हैं।', 'Love and thoughts are emotions/ideas with no mass or volume, so they are not matter.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0001-4000-8000-000000000016', 'bseb-9-sci', 'bseb-9-sci-ch1', 'Celsius to Kelvin', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Class 9',
    '$25^\circ\text{C}$, $38^\circ\text{C}$ तथा $66^\circ\text{C}$ को केल्विन पैमाने में बदलने पर सही क्रम क्या होगा?',
    'Converting $25^\circ\text{C}$, $38^\circ\text{C}$, and $66^\circ\text{C}$ to Kelvin gives the sequence:',
    $json$[{"key":"A","text_hi":"$298\\text{ K}, 310\\text{ K}, 338\\text{ K}$","text_en":"$298\\text{ K}, 310\\text{ K}, 338\\text{ K}$"},{"key":"B","text_hi":"$298\\text{ K}, 311\\text{ K}, 339\\text{ K}$","text_en":"$298\\text{ K}, 311\\text{ K}, 339\\text{ K}$"},{"key":"C","text_hi":"$273\\text{ K}, 278\\text{ K}, 343\\text{ K}$","text_en":"$273\\text{ K}, 278\\text{ K}, 343\\text{ K}$"},{"key":"D","text_hi":"$298\\text{ K}, 311\\text{ K}, 338\\text{ K}$","text_en":"$298\\text{ K}, 311\\text{ K}, 338\\text{ K}$"}]$json$::jsonb, 'B',
    'प्रत्येक मान में ठीक $273$ जोड़कर सावधानी से जाँचें।', 'Add exactly $273$ to each Celsius value carefully.',
    '$25+273=298\text{ K}$, $38+273=311\text{ K}$, $66+273=339\text{ K}$।', '$25+273=298\text{ K}$, $38+273=311\text{ K}$, and $66+273=339\text{ K}$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0001-4000-8000-000000000017', 'bseb-9-sci', 'bseb-9-sci-ch1', 'Ice Floating Density', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Class 9',
    'बर्फ ठोस होते हुए भी जल की सतह पर क्यों तैरती है?',
    'Why does ice float on the surface of liquid water despite being a solid?',
    $json$[{"key":"A","text_hi":"बर्फ का घनत्व जल से अधिक होता है","text_en":"Density of ice is higher than water"},{"key":"B","text_hi":"बर्फ में आकर्षण बल नहीं होता","text_en":"Ice has no inter-particle force"},{"key":"C","text_hi":"पिंजरानुमा संरचना के कारण बर्फ का घनत्व जल से कम होता है","text_en":"Open cage-like structure makes ice less dense than water"},{"key":"D","text_hi":"बर्फ का क्वथनांक कम होता है","text_en":"Ice has a lower boiling point"}]$json$::jsonb, 'C',
    'कम घनत्व वाली वस्तु अधिक घनत्व वाले द्रव पर तैरती है।', 'A substance with lower density floats on a denser liquid.',
    'बर्फ के क्रिस्टल में खाली स्थान (पिंजरानुमा संरचना) होने के कारण इसका आयतन बढ़ जाता है और घनत्व जल से कम हो जाता है।', 'Empty spaces in ice’s open crystal lattice increase its volume and lower its density below that of liquid water.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0001-4000-8000-000000000018', 'bseb-9-sci', 'bseb-9-sci-ch1', 'Steam vs Boiling Water', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB Class 9',
    '$100^\circ\text{C}$ के उबलते जल की अपेक्षा $100^\circ\text{C}$ की भाप से अधिक गंभीर जलन क्यों होती है?',
    'Why does steam at $100^\circ\text{C}$ cause more severe burns than boiling water at $100^\circ\text{C}$?',
    $json$[{"key":"A","text_hi":"भाप का तापमान $200^\\circ\\text{C}$ होता है","text_en":"Steam has a temperature of $200^\\circ\\text{C}$"},{"key":"B","text_hi":"भाप का घनत्व अधिक होता है","text_en":"Steam has higher density"},{"key":"C","text_hi":"भाप अम्लीय होती है","text_en":"Steam is acidic in nature"},{"key":"D","text_hi":"भाप में वाष्पीकरण की गुप्त ऊष्मा के रूप में अतिरिक्त ऊर्जा होती है","text_en":"Steam carries extra energy as latent heat of vaporisation"}]$json$::jsonb, 'D',
    'जल से भाप बनने में कौन-सी अतिरिक्त ऊष्मा अवशोषित हुई थी?', 'Which extra hidden heat was absorbed when water turned into steam?',
    '$373\text{ K}$ की भाप में उसी ताप के उबलते जल की तुलना में वाष्पीकरण की गुप्त ऊष्मा ($22.6 \times 10^5\text{ J/kg}$) अतिरिक्त होती है।', 'Steam at $373\text{ K}$ holds extra latent heat of vaporisation ($22.6 \times 10^5\text{ J/kg}$) over boiling water at $373\text{ K}$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0001-4000-8000-000000000019', 'bseb-9-sci', 'bseb-9-sci-ch1', 'Latent Heat of Fusion', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB Class 9',
    'संगलन की गुप्त ऊष्मा (Latent Heat of Fusion) की परिभाषा लिखें और बताएँ कि $273\text{ K}$ पर बर्फ उसी तापमान के जल की अपेक्षा अधिक शीतलता क्यों देती है?',
    'Define Latent Heat of Fusion and explain why ice at $273\text{ K}$ is more effective in cooling than water at the same temperature.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    '1. **संगलन की गुप्त ऊष्मा:** वायुमंडलीय दाब पर $1\text{ kg}$ ठोस को उसके गलनांक पर द्रव में बदलने के लिए जितनी ऊष्मीय ऊर्जा की आवश्यकता होती है, उसे संगलन की गुप्त ऊष्मा कहते हैं।
2. **अधिक शीतलता का कारण:** $273\text{ K}$ ($0^\circ\text{C}$) पर बर्फ पिघलकर जल बनने के लिए परिवेश से $3.34 \times 10^5\text{ J/kg}$ अतिरिक्त गुप्त ऊष्मा अवशोषित करती है, जबकि $273\text{ K}$ का जल यह अतिरिक्त ऊष्मा नहीं लेता। अतः बर्फ अधिक ठंडक देती है।', '1. **Latent Heat of Fusion:** The amount of heat energy required to change $1\text{ kg}$ of a solid into liquid at atmospheric pressure at its melting point.
2. **Stronger Cooling Reason:** Ice at $273\text{ K}$ ($0^\circ\text{C}$) absorbs an extra $3.34 \times 10^5\text{ J/kg}$ of latent heat of fusion from the surroundings to melt, whereas water at $273\text{ K}$ does not. Hence ice cools more effectively.',
    $json$[{"cue_hi":"1 kg ठोस → द्रव (गलनांक पर, स्थिर ताप)","cue_en":"1 kg solid → liquid at melting point, constant T"},{"cue_hi":"बर्फ परिवेश से 3.34 × 10⁵ J/kg अतिरिक्त ऊष्मा खींचती है","cue_en":"Ice absorbs extra 3.34 × 10⁵ J/kg from surroundings"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"संगलन की गुप्त ऊष्मा की सटीक परिभाषा (1 kg व गलनांक उल्लेख सहित)","criterion_en":"Accurate definition of latent heat of fusion (mentioning 1 kg and melting point)"},{"step_no":2,"marks":1,"criterion_hi":"273 K पर बर्फ द्वारा अतिरिक्त गुप्त ऊष्मा अवशोषण का स्पष्ट तर्क","criterion_en":"Clear explanation of extra latent heat absorbed by ice at 273 K"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0001-4000-8000-000000000020', 'bseb-9-sci', 'bseb-9-sci-ch1', 'States of Matter & Evaporation', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB Class 9',
    '(क) ठोस, द्रव और गैस में 4 मुख्य अंतर लिखें। (ख) वाष्पीकरण को प्रभावित करने वाले चारों कारकों को उदाहरण सहित समझाएँ।',
    '(a) Write 4 key differences among solid, liquid, and gas. (b) Explain the four factors affecting the rate of evaporation with everyday examples.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    '### (क) ठोस, द्रव और गैस में 4 प्रमुख अंतर
1. **आकार व आयतन:** ठोस का दोनों निश्चित; द्रव का आयतन निश्चित पर आकार अनिश्चित; गैस का दोनों अनिश्चित।
2. **अंतरा-आण्विक आकर्षण बल:** ठोस में अधिकतम, द्रव में मध्यम, गैस में नगण्य।
3. **संपीड्यता:** ठोस में नगण्य, द्रव में बहुत कम, गैस में अत्यधिक (LPG/CNG)।
4. **विसरण व तरलता:** ठोस में बहाव नहीं; द्रव व गैस तरल हैं तथा गैस का विसरण सर्वाधिक तेज होता है।

### (ख) वाष्पीकरण को प्रभावित करने वाले 4 कारक
1. **सतह क्षेत्रफल:** क्षेत्रफल बढ़ने पर वाष्पीकरण तेज होता है (कपड़े फैलाकर सुखाना, तश्तरी में चाय ठंडी होना)।
2. **तापमान:** ताप बढ़ने पर अधिक कणों को गतिज ऊर्जा मिलती है (तेज धूप में कपड़े जल्दी सूखना)।
3. **आर्द्रता:** वायु में नमी अधिक होने पर वाष्पीकरण घटता है (बरसात में कपड़े देर से सूखना)।
4. **वायु की गति:** तेज हवा जलवाष्प के कणों को दूर ले जाती है (पंखे के नीचे पसीना सूखकर ठंडक देना)।', '### (a) 4 Key Differences Among Solid, Liquid, and Gas
1. **Shape & Volume:** Solids have both fixed; liquids have fixed volume but variable shape; gases have neither fixed.
2. **Inter-particle Attraction:** Maximum in solids, moderate in liquids, negligible in gases.
3. **Compressibility:** Negligible in solids, very low in liquids, very high in gases (LPG/CNG).
4. **Fluidity & Diffusion:** Solids are rigid; liquids and gases flow, with diffusion fastest in gases.

### (b) 4 Factors Affecting Rate of Evaporation
1. **Surface Area:** Increasing exposed area increases rate (spreading wet clothes, sipping tea from saucer).
2. **Temperature:** Higher temperature boosts particle kinetic energy (faster drying on hot sunny days).
3. **Humidity:** Higher atmospheric moisture lowers evaporation rate (slow drying in monsoon).
4. **Wind Speed:** Faster wind sweeps vapour away (sweat dries rapidly under a fan).',
    $json$[{"cue_hi":"4 अंतर बिंदु: आकार-आयतन, आकर्षण बल, संपीड्यता, विसरण","cue_en":"4 differences: Shape/Volume, Attraction, Compressibility, Diffusion"},{"cue_hi":"4 वाष्पीकरण कारक: सतह ↑, ताप ↑, हवा ↑, आर्द्रता ↓","cue_en":"4 evaporation factors: Area ↑, Temp ↑, Wind ↑, Humidity ↓"},{"cue_hi":"प्रत्येक कारक के साथ 1 बिहार दैनिक उदाहरण","cue_en":"1 daily Bihar example for each factor"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"आकार, आयतन व संपीड्यता आधारित ठोस-द्रव-गैस अंतर","criterion_en":"Shape, volume, and compressibility comparison"},{"step_no":2,"marks":1,"criterion_hi":"आकर्षण बल व विसरण/तरलता आधारित अंतर","criterion_en":"Inter-particle attraction and fluidity/diffusion comparison"},{"step_no":3,"marks":1.5,"criterion_hi":"सतह क्षेत्रफल व तापमान का प्रभाव (उदाहरण सहित)","criterion_en":"Effect of surface area and temperature with examples"},{"step_no":4,"marks":1.5,"criterion_hi":"आर्द्रता (व्युत्क्रमानुपाती) व वायु गति का प्रभाव (उदाहरण सहित)","criterion_en":"Effect of humidity (inverse) and wind speed with examples"}]$json$::jsonb,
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
-- CHAPTER 2: BSEB-9-SCI-CH2 — Is Matter Around Us Pure?
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-9-sci-ch2',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: क्या हमारे आस-पास के पदार्थ शुद्ध हैं?",
  "title_en": "30-Second Mindmap: Is Matter Around Us Pure?",
  "read_time_seconds": 30,
  "central_node": {
    "id": "sci9-2-root",
    "label_hi": "शुद्ध पदार्थ एवं मिश्रण",
    "label_en": "Pure Substances & Mixtures",
    "subtitle_hi": "तत्व-यौगिक · विलयन-निलंबन-कोलाइड · पृथक्करण विधियाँ",
    "subtitle_en": "Elements-Compounds · Solution-Suspension-Colloid · Separation Methods"
  },
  "branches": [
    {
      "id": "sci9-2-b1",
      "label_hi": "1. शुद्ध पदार्थ (तत्व व यौगिक)",
      "label_en": "1. Pure Substances",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "sci9-2-b1-1",
          "label_hi": "तत्व (धातु, अधातु, उपधातु)",
          "label_en": "Elements (Metal/Non-metal/Metalloid)",
          "detail_hi": "एक ही प्रकार के परमाणु; पारा द्रव धातु व ब्रोमीन द्रव अधातु है।",
          "detail_en": "Single kind of atoms; mercury is liquid metal and bromine is liquid non-metal."
        },
        {
          "id": "sci9-2-b1-2",
          "label_hi": "यौगिक (निश्चित अनुपात)",
          "label_en": "Compounds (Fixed Ratio)",
          "detail_hi": "रासायनिक संयोजन से नए गुण; जैसे H₂O, NaCl, CH₄।",
          "detail_en": "Fixed mass ratio with new properties; e.g., H₂O, NaCl, CH₄."
        }
      ]
    },
    {
      "id": "sci9-2-b2",
      "label_hi": "2. विलयन, निलंबन व कोलाइड",
      "label_en": "2. Solution, Suspension & Colloid",
      "color": "#059669",
      "formula_latex": "\\text{Mass \\%} = \\frac{m_{\\text{solute}}}{m_{\\text{solution}}} \\times 100",
      "children": [
        {
          "id": "sci9-2-b2-1",
          "label_hi": "विलयन (समांगी < 1 nm)",
          "label_en": "True Solution (< 1 nm)",
          "detail_hi": "टिंडल प्रभाव नहीं दिखाता; मिश्रधातु (पीतल = Cu + Zn) ठोस विलयन है।",
          "detail_en": "Does not show Tyndall effect; alloy (Brass = Cu + Zn) is a solid solution."
        },
        {
          "id": "sci9-2-b2-2",
          "label_hi": "कोलाइड व टिंडल प्रभाव",
          "label_en": "Colloid & Tyndall Effect",
          "detail_hi": "दूध, धुआँ, कोहरा विषमांगी हैं जो प्रकाश की किरण का प्रकीर्णन करते हैं।",
          "detail_en": "Milk, smoke, fog are heterogeneous and scatter a beam of light."
        }
      ]
    },
    {
      "id": "sci9-2-b3",
      "label_hi": "3. पृथक्करण की प्रमुख विधियाँ",
      "label_en": "3. Separation Techniques",
      "color": "#D97706",
      "children": [
        {
          "id": "sci9-2-b3-1",
          "label_hi": "अपकेंद्रण, ऊर्ध्वपातन व क्रोमैटोग्राफी",
          "label_en": "Centrifugation, Sublimation, Chromatography",
          "detail_hi": "दूध से क्रीम (अपकेंद्रण), स्याही के रंग (क्रोमैटोग्राफी), नमक+कपूर (ऊर्ध्वपातन)।",
          "detail_en": "Cream from milk (centrifugation), ink dyes (chromatography), salt+camphor (sublimation)."
        },
        {
          "id": "sci9-2-b3-2",
          "label_hi": "आसवन, प्रभाजी आसवन व क्रिस्टलीकरण",
          "label_en": "Distillation, Fractional & Crystallisation",
          "detail_hi": "क्वथनांक अंतर < 25 K होने पर प्रभाजी आसवन (वायु के घटक व पेट्रोलियम)।",
          "detail_en": "Boiling point gap < 25 K uses fractional distillation (air gases & petroleum)."
        }
      ]
    },
    {
      "id": "sci9-2-b4",
      "label_hi": "4. भौतिक बनाम रासायनिक परिवर्तन",
      "label_en": "4. Physical vs Chemical Change",
      "color": "#7C3AED",
      "children": [
        {
          "id": "sci9-2-b4-1",
          "label_hi": "भौतिक परिवर्तन",
          "label_en": "Physical Change",
          "detail_hi": "नया पदार्थ नहीं बनता (बर्फ पिघलना, कागज फाड़ना, मक्खन पिघलना)।",
          "detail_en": "No new substance formed (melting ice, tearing paper, melting butter)."
        },
        {
          "id": "sci9-2-b4-2",
          "label_hi": "रासायनिक परिवर्तन",
          "label_en": "Chemical Change",
          "detail_hi": "नया पदार्थ बनता है (लोहे में जंग लगना, भोजन पकना, मोमबत्ती जलना)।",
          "detail_en": "New substance formed (rusting iron, cooking food, burning candle)."
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "sci9-2-sec1-pure-mixtures",
    "order": 1,
    "heading_hi": "1. शुद्ध पदार्थ (तत्व व यौगिक) बनाम मिश्रण (समांगी व विषमांगी)",
    "heading_en": "1. Pure Substances (Elements & Compounds) vs Mixtures",
    "analogy_hi": "बिहार के गाँव में सुधा डेयरी के पैकेट पर लिखा होता है \"शुद्ध दूध\"! लेकिन एक वैज्ञानिक के लिए दूध शुद्ध नहीं, बल्कि जल, वसा और प्रोटीन का **मिश्रण** है। वैज्ञानिक दृष्टि से शुद्ध पदार्थ वह है जिसके सभी कण रासायनिक रूप से एक समान हों — जैसे शुद्ध जल ($H_2O$) या शुद्ध लोहा ($Fe$)।",
    "analogy_en": "A Bihar dairy pouch says \"Pure Milk\"! Yet to a scientist, milk is NOT a pure substance — it is a **mixture** of water, fat, and proteins. Scientifically, a pure substance has only one chemical kind of particle — like pure water ($H_2O$) or pure iron ($Fe$).",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "पदार्थ का रासायनिक वर्गीकरण",
      "title_en": "Chemical Classification of Matter",
      "caption_hi": "मिश्रण भौतिक विधियों से अलग हो सकते हैं; यौगिक केवल रासायनिक या विद्युत-रासायनिक विधि से टूटते हैं।",
      "caption_en": "Mixtures separate physically; compounds break down only via chemical or electrochemical reactions.",
      "direction": "TB",
      "steps": [
        {
          "id": "m1",
          "label_hi": "पदार्थ (Matter)",
          "label_en": "Matter",
          "detail_hi": "शुद्ध पदार्थ या मिश्रण",
          "detail_en": "Pure Substance or Mixture",
          "accent": "slate"
        },
        {
          "id": "m2",
          "label_hi": "शुद्ध पदार्थ (नियत संघटन)",
          "label_en": "Pure Substances (Fixed Composition)",
          "detail_hi": "तत्व (Fe, O₂, Si) व यौगिक (H₂O, NaCl)",
          "detail_en": "Elements (Fe, O₂, Si) & Compounds (H₂O, NaCl)",
          "accent": "indigo"
        },
        {
          "id": "m3",
          "label_hi": "मिश्रण (परिवर्ती संघटन)",
          "label_en": "Mixtures (Variable Composition)",
          "detail_hi": "समांगी (नमक+जल, पीतल) व विषमांगी (रेत+जल, दूध)",
          "detail_en": "Homogeneous (salt+water, brass) & Heterogeneous (sand+water, milk)",
          "accent": "emerald"
        }
      ],
      "edges": [
        {
          "from": "m1",
          "to": "m2",
          "label_hi": "एक ही प्रकार के कण",
          "label_en": "Single Chemical Kind"
        },
        {
          "from": "m1",
          "to": "m3",
          "label_hi": "दो या अधिक पदार्थ",
          "label_en": "Two or More Substances"
        }
      ]
    },
    "concept_md_hi": "### तत्व (Elements) — रॉबर्ट बॉयल (1661) एवं लवाइजिए\nतत्व पदार्थ का वह मूल रूप है जिसे रासायनिक प्रतिक्रिया द्वारा अन्य सरल पदार्थों में विभाजित नहीं किया जा सकता।\n- **धातु (Metals):** चमकदार, आघातवर्ध्य, तन्य, ऊष्मा-विद्युत सुचालक व ध्वानिक (सोना, चाँदी, ताँबा, लोहा)। **अपवाद:** **पारा (Mercury, $Hg$)** कमरे के तापमान पर द्रव धातु है।\n- **अधातु (Non-metals):** चमकहीन, भंगुर, कुचालक (हाइड्रोजन, ऑक्सीजन, कार्बन, आयोडीन)। **अपवाद:** **ब्रोमीन ($Br$)** कमरे के ताप पर द्रव अधातु है।\n- **उपधातु (Metalloids):** धातु व अधातु के बीच के गुण — **बोरॉन ($B$), सिलिकॉन ($Si$), जर्मेनियम ($Ge$)**।\n\n### यौगिक बनाम मिश्रण (BSEB का सबसे महत्वपूर्ण अंतर)\n- **मिश्रण:** दो या अधिक तत्व/यौगिक किसी भी अनुपात में केवल भौतिक रूप से मिलते हैं; घटक अपने गुण नहीं खोते (जैसे लोहे का चूर्ण + सल्फर मिलाने पर चुंबक से लोहा अलग हो जाता है)।\n- **यौगिक:** तत्व एक **निश्चित द्रव्यमान अनुपात** में रासायनिक अभिक्रिया से जुड़ते हैं और नए गुण वाला पदार्थ बनाते हैं (जैसे $Fe + S \\xrightarrow{\\Delta} FeS$ आयरन सल्फाइड, जो चुंबक से आकर्षित नहीं होता और तनु $H_2SO_4$ से सड़े अंडे जैसी गंध वाली $H_2S$ गैस देता है)।\n- **मिश्रधातु (Alloys):** दो या अधिक धातुओं (या धातु-अधातु) के **समांगी मिश्रण** हैं (जैसे **पीतल = 70% ताँबा + 30% जिंक**)। इन्हें मिश्रण माना जाता है क्योंकि ये अपने घटकों के गुण दर्शाते हैं और संघटन परिवर्ती हो सकता है।",
    "concept_md_en": "### Elements — Robert Boyle (1661) & Antoine Lavoisier\nAn element is a basic form of matter that cannot be broken down into simpler substances by chemical reactions.\n- **Metals:** Lustrous, malleable, ductile, sonorous, good conductors (gold, silver, copper, iron). **Exception:** **Mercury ($Hg$)** is liquid at room temperature.\n- **Non-metals:** Non-lustrous, brittle, poor conductors (hydrogen, oxygen, carbon, iodine). **Exception:** **Bromine ($Br$)** is a liquid non-metal at room temperature.\n- **Metalloids:** Intermediate properties — **Boron ($B$), Silicon ($Si$), Germanium ($Ge$)**.\n\n### Compound vs Mixture (Top BSEB Distinction)\n- **Mixture:** Constituents mix physically in any ratio and retain their properties (e.g., iron filings + sulphur powder can still be separated by a magnet).\n- **Compound:** Elements combine chemically in a **fixed mass ratio** to form a substance with totally new properties (e.g., heating $Fe + S \\rightarrow FeS$ gives iron sulphide, which is non-magnetic and reacts with dilute $H_2SO_4$ to release rotten-egg smelling $H_2S$ gas).\n- **Alloys:** **Homogeneous mixtures** of metals (or metal + non-metal) like **Brass (70% Cu + 30% Zn)**. Alloys are mixtures because they retain constituent properties and allow variable composition.",
    "exam_tip_hi": "BSEB OMR में हर साल एक प्रश्न पक्का आता है: **द्रव धातु = पारा ($Hg$)**, **द्रव अधातु = ब्रोमीन ($Br$)**, और **उपधातु = बोरॉन, सिलिकॉन, जर्मेनियम**।",
    "exam_tip_en": "Recurring BSEB OMR fact: **Liquid metal = Mercury ($Hg$)**, **Liquid non-metal = Bromine ($Br$)**, and **Metalloids = Boron, Silicon, Germanium**.",
    "glossary_terms": [
      {
        "term_hi": "उपधातु (Metalloid)",
        "term_en": "Metalloid",
        "pronunciation_hi": "मेटलॉइड",
        "definition_hi": "ऐसे तत्व जो धातु और अधातु दोनों के मध्यवर्ती गुण दर्शाते हैं (जैसे बोरॉन, सिलिकॉन, जर्मेनियम)।",
        "definition_en": "Elements showing properties intermediate between metals and non-metals (B, Si, Ge)."
      },
      {
        "term_hi": "मिश्रधातु (Alloy)",
        "term_en": "Alloy",
        "pronunciation_hi": "अलॉय",
        "definition_hi": "दो या अधिक धातुओं अथवा धातु व अधातु का समांगी मिश्रण (जैसे पीतल = Cu + Zn)।",
        "definition_en": "Homogeneous mixture of two or more metals or a metal and non-metal (e.g., Brass = Cu + Zn)."
      },
      {
        "term_hi": "यौगिक (Compound)",
        "term_en": "Compound",
        "pronunciation_hi": "कंपाउंड",
        "definition_hi": "दो या अधिक तत्वों के निश्चित अनुपात में रासायनिक संयोजन से बना शुद्ध पदार्थ।",
        "definition_en": "Pure substance formed by chemical combination of elements in a fixed mass ratio."
      }
    ],
    "quick_check": {
      "q_hi": "पीतल किसका मिश्रण है और इसे यौगिक क्यों नहीं कहा जाता?",
      "q_en": "What is brass made of, and why is it classified as a mixture rather than a compound?",
      "answer_hi": "पीतल लगभग 70% ताँबा (Cu) और 30% जिंक (Zn) का समांगी मिश्रण है। यह घटकों के गुण दर्शाता है और इसका संघटन परिवर्ती हो सकता है, अतः यह यौगिक नहीं है।",
      "answer_en": "Brass is a homogeneous mixture of ~70% copper and ~30% zinc. It retains constituent properties and can have variable composition, so it is a mixture."
    }
  },
  {
    "id": "sci9-2-sec2-solutions-colloids",
    "order": 2,
    "heading_hi": "2. विलयन, निलंबन, कोलाइड और टिंडल प्रभाव",
    "heading_en": "2. True Solutions, Suspensions, Colloids & Tyndall Effect",
    "analogy_hi": "जब बिहार के गाँव में सुबह खपरैल के घर के छोटे रोशनदान से धूप की पतली किरण अंदर आती है, तो हवा में तैरते धूल के कण चमकते हुए दिखते हैं! ठीक यही **टिंडल प्रभाव (Tyndall Effect)** है जो कोलाइड कणों द्वारा प्रकाश के प्रकीर्णन से उत्पन्न होता है।",
    "analogy_en": "When a thin shaft of morning sunlight enters a Bihar tiled-roof room through a small ventilator, floating dust particles glow visibly in the beam! That is the exact **Tyndall Effect** caused by light scattering off colloidal particles.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "विलयन, कोलाइड और निलंबन की संपूर्ण तुलना",
      "title_en": "Complete Comparison: Solution vs Colloid vs Suspension",
      "caption_hi": "कोलाइड दिखने में समांगी लगता है पर वास्तव में विषमांगी होता है।",
      "caption_en": "Colloids appear homogeneous to the naked eye but are actually heterogeneous.",
      "headers_hi": [
        "गुण",
        "वास्तविक विलयन",
        "कोलाइड (Colloid)",
        "निलंबन (Suspension)"
      ],
      "headers_en": [
        "Property",
        "True Solution",
        "Colloid",
        "Suspension"
      ],
      "rows": [
        {
          "cells_hi": [
            "प्रकृति",
            "समांगी मिश्रण",
            "विषमांगी मिश्रण",
            "विषमांगी मिश्रण"
          ],
          "cells_en": [
            "Nature",
            "Homogeneous mixture",
            "Heterogeneous mixture",
            "Heterogeneous mixture"
          ]
        },
        {
          "cells_hi": [
            "कणों का आकार",
            "1 nm से कम (< 10⁻⁹ m)",
            "1 nm से 1000 nm के बीच",
            "1000 nm से अधिक (नंगी आँख से दृश्य)"
          ],
          "cells_en": [
            "Particle Size",
            "Less than 1 nm (< 10⁻⁹ m)",
            "Between 1 nm and 1000 nm",
            "Greater than 1000 nm (visible)"
          ]
        },
        {
          "cells_hi": [
            "टिंडल प्रभाव",
            "नहीं दिखाता",
            "स्पष्ट दिखाता है",
            "कण बैठने से पहले दिखाता है"
          ],
          "cells_en": [
            "Tyndall Effect",
            "Does not scatter light",
            "Clearly shows Tyndall effect",
            "Shows before particles settle"
          ]
        },
        {
          "cells_hi": [
            "स्थायित्व व छानना",
            "स्थायी; छानना असंभव",
            "स्थायी; अपकेंद्रण से पृथक",
            "अस्थायी (नीचे बैठते हैं); छानना संभव"
          ],
          "cells_en": [
            "Stability & Filtration",
            "Stable; cannot filter",
            "Stable; separated by centrifugation",
            "Unstable (settles); filterable"
          ]
        },
        {
          "cells_hi": [
            "उदाहरण",
            "नमक+जल, टिंक्चर आयोडीन, सोडा जल",
            "दूध, धुआँ, कोहरा, शेविंग क्रीम, जेली",
            "चॉक+जल, कीचड़ वाला पानी"
          ],
          "cells_en": [
            "Examples",
            "Salt water, tincture of iodine, soda",
            "Milk, smoke, fog, shaving cream, jelly",
            "Chalk in water, muddy water"
          ]
        }
      ]
    },
    "concept_md_hi": "### विलयन के घटक (विलायक और विलेय)\n- **विलायक (Solvent):** विलयन का वह घटक जिसकी मात्रा अधिक होती है और जो दूसरे को घोलता है (जैसे जल)।\n- **विलेय (Solute):** जिसकी मात्रा कम होती है और जो घुलता है (जैसे चीनी या नमक)।\n- **टिंक्चर आयोडीन:** आयोडीन (विलेय) का अल्कोहल (विलायक) में विलयन।\n- **संतृप्त विलयन (Saturated Solution):** किसी निश्चित तापमान पर जब विलयन में और अधिक विलेय न घुल सके।\n\n### कोलाइड के प्रमुख प्रकार (NCERT तालिका 2.1 — सीधा BSEB प्रश्न!)\nकोलाइड के दो घटक हैं: **परिक्षिप्त प्रावस्था (Dispersed Phase)** और **परिक्षेपण माध्यम (Dispersing Medium)**।\n1. **ऐरोसोल (Aerosol):** गैस में द्रव (कोहरा, बादल, कुहासा) या गैस में ठोस (धुआँ, वाहन का धुआँ)।\n2. **इमल्शन (Emulsion):** द्रव में द्रव — **दूध**, फेस क्रीम।\n3. **फोम (Foam):** द्रव में गैस (शेविंग क्रीम) या ठोस में गैस (रबर, स्पंज, प्यूमिस)।\n4. **सोल (Sol):** द्रव में ठोस — मैग्नीशिया मिल्क ($Mg(OH)_2$), कीचड़।\n5. **जेल (Gel):** ठोस में द्रव — जेली, पनीर, मक्खन।",
    "concept_md_en": "### Components of a Solution (Solvent & Solute)\n- **Solvent:** Component present in larger amount that dissolves the other component (e.g., water).\n- **Solute:** Component present in smaller amount that gets dissolved (e.g., sugar or salt).\n- **Tincture of Iodine:** Iodine (solid solute) dissolved in alcohol (liquid solvent).\n- **Saturated Solution:** A solution in which no more solute can dissolve at a given temperature.\n\n### Common Types of Colloids (NCERT Table 2.1 — Direct BSEB Questions!)\nA colloid has a **dispersed phase** and a **dispersing medium**:\n1. **Aerosol:** Liquid in gas (fog, clouds, mist) OR solid in gas (smoke, auto exhaust).\n2. **Emulsion:** Liquid in liquid — **milk**, face cream.\n3. **Foam:** Gas in liquid (shaving cream) OR gas in solid (rubber, sponge, pumice).\n4. **Sol:** Solid in liquid — milk of magnesia ($Mg(OH)_2$), mud.\n5. **Gel:** Liquid in solid — jelly, cheese, butter.",
    "exam_tip_hi": "BSEB OMR के 3 सबसे लोकप्रिय कोलाइड: **दूध = इमल्शन (द्रव में द्रव)**, **कोहरा/बादल = ऐरोसोल (गैस में द्रव)**, **धुआँ = ऐरोसोल (गैस में ठोस)**।",
    "exam_tip_en": "Top 3 BSEB OMR colloids: **Milk = Emulsion (liquid in liquid)**, **Fog/Cloud = Aerosol (liquid in gas)**, **Smoke = Aerosol (solid in gas)**.",
    "glossary_terms": [
      {
        "term_hi": "टिंडल प्रभाव (Tyndall Effect)",
        "term_en": "Tyndall Effect",
        "pronunciation_hi": "टिंडल इफेक्ट",
        "definition_hi": "कोलाइड कणों द्वारा प्रकाश की किरण का प्रकीर्णन जिससे प्रकाश का मार्ग दृश्य हो जाता है।",
        "definition_en": "Scattering of a beam of light by colloidal particles, making the light path visible."
      },
      {
        "term_hi": "संतृप्त विलयन (Saturated Solution)",
        "term_en": "Saturated Solution",
        "pronunciation_hi": "सैचुरेटेड सॉल्यूशन",
        "definition_hi": "दिए गए ताप पर वह विलयन जिसमें और अधिक विलेय घुलना संभव न हो।",
        "definition_en": "A solution holding the maximum possible amount of solute at a given temperature."
      },
      {
        "term_hi": "इमल्शन (Emulsion)",
        "term_en": "Emulsion",
        "pronunciation_hi": "इमल्शन",
        "definition_hi": "ऐसा कोलाइड जिसमें परिक्षिप्त प्रावस्था और परिक्षेपण माध्यम दोनों द्रव हों (जैसे दूध)।",
        "definition_en": "A colloid in which both dispersed phase and dispersing medium are liquids (e.g., milk)."
      }
    ],
    "quick_check": {
      "q_hi": "नमक का विलयन, दूध और स्टार्च विलयन में से कौन टिंडल प्रभाव प्रदर्शित करेगा?",
      "q_en": "Which among salt solution, milk, and starch solution will show the Tyndall effect?",
      "answer_hi": "दूध और स्टार्च विलयन (दोनों कोलाइड हैं) टिंडल प्रभाव दिखाएँगे; नमक का विलयन वास्तविक विलयन है, अतः नहीं दिखाएगा।",
      "answer_en": "Milk and starch solution (both colloids) will show the Tyndall effect; salt solution is a true solution and will not."
    }
  },
  {
    "id": "sci9-2-sec3-concentration-separation",
    "order": 3,
    "heading_hi": "3. विलयन की सांद्रता के सूत्र और मिश्रण के पृथक्करण की विधियाँ",
    "heading_en": "3. Concentration Formulas & Mixture Separation Techniques",
    "analogy_hi": "बिहार के गाँवों में सुबह-सुबह मिट्टी की हाँडी में दही मथकर (रई से तेजी से घुमाकर) मक्खन निकाला जाता है! हल्का मक्खन ऊपर तैर जाता है और भारी छाछ नीचे बैठ जाती है — यही **अपकेंद्रण (Centrifugation)** है, जिसका उपयोग डेयरी, वाशिंग मशीन और पैथोलॉजी लैब में रक्त जाँच के लिए होता है।",
    "analogy_en": "Every morning in Bihar villages, curd is churned rapidly with a wooden mathani to pull out butter! Lighter butter floats to the top while heavier buttermilk stays below — this is **centrifugation**, also used in dairies, washing machines, and blood-test labs.",
    "visual_diagram": {
      "type": "FORMULA_CARD",
      "title_hi": "विलयन की सांद्रता (Concentration) के 3 सूत्र",
      "title_en": "3 Formulas for Concentration of a Solution",
      "formulas": [
        {
          "latex": "\\text{Mass by Mass \\%} = \\frac{\\text{Mass of Solute}}{\\text{Mass of Solution}} \\times 100",
          "meaning_hi": "विलयन का द्रव्यमान-द्रव्यमान प्रतिशत (जहाँ विलयन = विलेय + विलायक)",
          "meaning_en": "Mass by mass percentage (Solution mass = Solute + Solvent)",
          "unit": "% (w/w)",
          "example_hi": "40 g नमक + 320 g जल → विलयन = 360 g → (40/360) × 100 = 11.1%",
          "example_en": "40 g salt + 320 g water → solution = 360 g → (40/360) × 100 = 11.1%"
        },
        {
          "latex": "\\text{Mass by Volume \\%} = \\frac{\\text{Mass of Solute (g)}}{\\text{Volume of Solution (mL)}} \\times 100",
          "meaning_hi": "विलयन का द्रव्यमान-आयतन प्रतिशत",
          "meaning_en": "Mass by volume percentage of solution",
          "unit": "% (w/v)",
          "example_hi": "10 g ग्लूकोज 100 mL विलयन में → 10% (w/v)",
          "example_en": "10 g glucose in 100 mL solution → 10% (w/v)"
        },
        {
          "latex": "\\text{Volume by Volume \\%} = \\frac{\\text{Volume of Solute}}{\\text{Volume of Solution}} \\times 100",
          "meaning_hi": "विलयन का आयतन-आयतन प्रतिशत (द्रव-द्रव विलयन हेतु)",
          "meaning_en": "Volume by volume percentage (for liquid-liquid solutions)",
          "unit": "% (v/v)",
          "example_hi": "25 mL अल्कोहल 200 mL विलयन में → 12.5% (v/v)",
          "example_en": "25 mL alcohol in 200 mL solution → 12.5% (v/v)"
        }
      ]
    },
    "concept_md_hi": "### मिश्रण के घटकों को पृथक करने की 7 वैज्ञानिक विधियाँ\n1. **वाष्पीकरण (Evaporation):** अवाष्पशील विलेय (रंग/नमक) को वाष्पशील विलायक (जल) से अलग करना — जैसे स्याही से डाई या समुद्री जल से नमक।\n2. **अपकेंद्रण (Centrifugation):** तीव्र घूर्णन से भारी कण नीचे और हल्के कण ऊपर आ जाते हैं — दूध से क्रीम निकालना, रक्त-मूत्र जाँच, वाशिंग मशीन में कपड़े निचोड़ना।\n3. **पृथक्करण कीप (Separating Funnel):** दो **अघुलनशील द्रवों** (जैसे तेल और जल, केरोसिन और जल) को उनके घनत्व के अंतर के आधार पर अलग करना।\n4. **ऊर्ध्वपातन (Sublimation):** ऊर्ध्वपातज ठोस (कपूर, अमोनियम क्लोराइड, नैफ्थलीन) को गैर-ऊर्ध्वपातज ठोस (नमक) से अलग करना।\n5. **क्रोमैटोग्राफी (Chromatography):** एक ही विलायक में विभिन्न घुलनशीलता वाले विलेयों को अलग करना — काली स्याही से विभिन्न रंग, प्राकृतिक रंगों से पिगमेंट और रक्त से नशीले पदार्थों (Drugs) की पहचान।\n6. **आसवन एवं प्रभाजी आसवन (Distillation & Fractional Distillation):**\n   - दो घुलनशील द्रवों के क्वथनांक में **25 K से अधिक** अंतर हो → **साधारण आसवन** (जैसे एसीटोन $56^\\circ\\text{C}$ + जल $100^\\circ\\text{C}$)।\n   - क्वथनांक अंतर **25 K से कम** हो → **प्रभाजी आसवन** (जैसे पेट्रोलियम शोधन, वायु के घटकों $O_2, Ar, N_2$ का पृथक्करण)।\n7. **क्रिस्टलीकरण (Crystallisation):** अशुद्ध ठोस से शुद्ध क्रिस्टल प्राप्त करना (जैसे समुद्री नमक का शुद्धिकरण, फिटकरी, $CuSO_4$)। यह वाष्पीकरण से बेहतर है क्योंकि इसमें ठोस झुलसता नहीं और घुलनशील अशुद्धियाँ विलयन में ही रह जाती हैं।",
    "concept_md_en": "### 7 Scientific Methods to Separate Mixture Components\n1. **Evaporation:** Separates a non-volatile solute (dye/salt) from a volatile solvent (water) — e.g., dye from ink.\n2. **Centrifugation:** Rapid spinning pushes denser particles down while lighter particles rise — cream from milk, diagnostic blood/urine labs, washing machine spin-dry.\n3. **Separating Funnel:** Separates two **immiscible liquids** (oil and water, kerosene and water) based on density differences.\n4. **Sublimation:** Separates a sublimable solid (camphor, $NH_4Cl$, naphthalene) from a non-sublimable solid (common salt).\n5. **Chromatography:** Separates solutes dissolved in the same solvent with differing solubilities — colours in black ink, pigments from natural colours, drugs from blood.\n6. **Distillation & Fractional Distillation:**\n   - Miscible liquids with boiling point difference **> 25 K** → **Simple Distillation** (acetone + water).\n   - Boiling point difference **< 25 K** → **Fractional Distillation** (crude oil refining, separating air gases $O_2, Ar, N_2$).\n7. **Crystallisation:** Purifies solids into pure crystals (sea salt, alum, $CuSO_4$). Superior to evaporation because solids do not char and soluble impurities stay behind in solution.",
    "exam_tip_hi": "सांद्रता संख्यात्मक में सबसे बड़ी भूल: छात्र हर में केवल विलायक (320 g) रख देते हैं! हमेशा **विलयन का कुल द्रव्यमान = विलेय + विलायक** ($40 + 320 = 360\\text{ g}$) हर में रखें।",
    "exam_tip_en": "Biggest concentration numerical trap: dividing by solvent mass (320 g)! Always divide by **total solution mass = solute + solvent** ($40 + 320 = 360\\text{ g}$).",
    "glossary_terms": [
      {
        "term_hi": "अपकेंद्रण (Centrifugation)",
        "term_en": "Centrifugation",
        "pronunciation_hi": "सेंट्रीफ्यूगेशन",
        "definition_hi": "तीव्र गति से घुमाकर घनत्व के अंतर के आधार पर कोलाइडी कणों को पृथक करने की विधि।",
        "definition_en": "Separating colloidal particles by spinning rapidly based on density differences."
      },
      {
        "term_hi": "क्रोमैटोग्राफी (Chromatography)",
        "term_en": "Chromatography",
        "pronunciation_hi": "क्रोमैटोग्राफी",
        "definition_hi": "विलेयता के अंतर के आधार पर एक ही विलायक में घुले रंगों/घटकों को अलग करने की तकनीक।",
        "definition_en": "Technique separating solutes dissolved in the same solvent using solubility differences."
      },
      {
        "term_hi": "क्रिस्टलीकरण (Crystallisation)",
        "term_en": "Crystallisation",
        "pronunciation_hi": "क्रिस्टलाइजेशन",
        "definition_hi": "विलयन से शुद्ध ठोस को क्रिस्टल के रूप में प्राप्त करने की श्रेष्ठ शुद्धिकरण विधि।",
        "definition_en": "Superior purification technique yielding pure solid crystals from a solution."
      }
    ],
    "quick_check": {
      "q_hi": "36 g सोडियम क्लोराइड को 100 g जल में 293 K पर घोलने पर विलयन की सांद्रता (द्रव्यमान प्रतिशत) ज्ञात करें।",
      "q_en": "Find the mass-by-mass concentration when 36 g of NaCl is dissolved in 100 g of water at 293 K.",
      "answer_hi": "विलयन का द्रव्यमान = 36 + 100 = 136 g। सांद्रता = (36 / 136) × 100 = 26.47%।",
      "answer_en": "Mass of solution = 36 + 100 = 136 g. Concentration = (36 / 136) × 100 = 26.47%."
    }
  },
  {
    "id": "sci9-2-sec4-air-physical-chemical",
    "order": 4,
    "heading_hi": "4. वायु के घटकों का पृथक्करण और भौतिक बनाम रासायनिक परिवर्तन",
    "heading_en": "4. Separation of Air Components & Physical vs Chemical Changes",
    "analogy_hi": "पटना के अस्पतालों में मरीजों के लिए जो **ऑक्सीजन सिलिंडर** आता है, वह वायुमंडल की हवा से ही निकाला जाता है! पहले हवा को दबाकर और ठंडा करके द्रव बनाया जाता है, फिर प्रभाजी आसवन स्तंभ में धीरे-धीरे गर्म कर नाइट्रोजन ($-196^\\circ\\text{C}$), आर्गन ($-186^\\circ\\text{C}$) और ऑक्सीजन ($-183^\\circ\\text{C}$) को अलग-अलग प्राप्त किया जाता है।",
    "analogy_en": "Medical **oxygen cylinders** in Bihar hospitals come straight from atmospheric air! Air is compressed and cooled into liquid air, then warmed slowly in a fractional distillation column to draw off nitrogen ($-196^\\circ\\text{C}$), argon ($-186^\\circ\\text{C}$), and oxygen ($-183^\\circ\\text{C}$) separately.",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "पृथक्करण कीप द्वारा अघुलनशील द्रवों (तेल व जल) का पृथक्करण",
      "title_en": "Separating Funnel for Immiscible Liquids (Oil & Water)",
      "caption_hi": "कम घनत्व वाला केरोसिन/तेल ऊपर की परत में और अधिक घनत्व वाला जल नीचे की परत में रहता है।",
      "caption_en": "Less dense kerosene/oil forms the upper layer while denser water settles at the bottom.",
      "viewBox": "0 0 560 260",
      "elements": [
        {
          "kind": "polygon",
          "points": "170,35 310,35 255,155 225,155",
          "fill": "#FEF3C7",
          "stroke": "#0F172A",
          "strokeWidth": 2.2
        },
        {
          "kind": "polygon",
          "points": "197,95 283,95 255,155 225,155",
          "fill": "#BFDBFE",
          "stroke": "#1E3A8A",
          "strokeWidth": 1.5
        },
        {
          "kind": "rect",
          "x": 233,
          "y": 155,
          "width": 14,
          "height": 55,
          "fill": "#E2E8F0",
          "stroke": "#0F172A",
          "strokeWidth": 2
        },
        {
          "kind": "rect",
          "x": 222,
          "y": 175,
          "width": 36,
          "height": 10,
          "rx": 3,
          "fill": "#DC2626",
          "stroke": "#7F1D1D",
          "strokeWidth": 1.5
        },
        {
          "kind": "rect",
          "x": 205,
          "y": 215,
          "width": 70,
          "height": 35,
          "rx": 4,
          "fill": "#EFF6FF",
          "stroke": "#1E3A8A",
          "strokeWidth": 2
        },
        {
          "kind": "rect",
          "x": 208,
          "y": 232,
          "width": 64,
          "height": 16,
          "fill": "#93C5FD",
          "stroke": "none"
        },
        {
          "kind": "arrow",
          "x1": 355,
          "y1": 65,
          "x2": 295,
          "y2": 65,
          "stroke": "#D97706",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 365,
          "y": 69,
          "text_hi": "केरोसिन तेल (ऊपरी हल्की परत)",
          "text_en": "Kerosene Oil (Lighter Top Layer)",
          "fill": "#B45309",
          "fontSize": 12,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "arrow",
          "x1": 355,
          "y1": 125,
          "x2": 275,
          "y2": 125,
          "stroke": "#1E3A8A",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 365,
          "y": 129,
          "text_hi": "जल (निचली भारी परत)",
          "text_en": "Water (Denser Bottom Layer)",
          "fill": "#1E3A8A",
          "fontSize": 12,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "arrow",
          "x1": 355,
          "y1": 180,
          "x2": 263,
          "y2": 180,
          "stroke": "#DC2626",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 365,
          "y": 184,
          "text_hi": "स्टॉप-कॉक (Stop-cock)",
          "text_en": "Stop-cock Valve",
          "fill": "#DC2626",
          "fontSize": 12,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "label",
          "x": 240,
          "y": 22,
          "text_hi": "पृथक्करण कीप (Separating Funnel)",
          "text_en": "Separating Funnel",
          "fill": "#0F172A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        }
      ]
    },
    "concept_md_hi": "### वायु से विभिन्न गैसों का पृथक्करण (प्रभाजी आसवन)\nवायु एक समांगी मिश्रण है। इसके प्रमुख घटकों के क्वथनांक:\n- **नाइट्रोजन ($N_2$, 78.1%):** क्वथनांक $-196^\\circ\\text{C}$ (सबसे पहले गैस बनकर बाहर निकलती है)\n- **आर्गन ($Ar$, 0.9%):** क्वथनांक $-186^\\circ\\text{C}$\n- **ऑक्सीजन ($O_2$, 20.9%):** क्वथनांक $-183^\\circ\\text{C}$ (अंत में द्रव रूप में एकत्र)\n\n### भौतिक परिवर्तन बनाम रासायनिक परिवर्तन\n- **भौतिक परिवर्तन (Physical Change):** केवल अवस्था, रंग या आकार बदलता है; कोई नया रासायनिक पदार्थ नहीं बनता। उदाहरण: पेड़ों का काटना, मक्खन का बर्तन में पिघलना, जल का उबलकर भाप बनना, नमक का पानी में घुलना, फलों से सलाद बनाना।\n- **रासायनिक परिवर्तन (Chemical Change):** रासायनिक अभिक्रिया से नए गुणों वाला नया पदार्थ बनता है। उदाहरण: अलमारी में जंग लगना, जल का विद्युत अपघटन ($H_2$ व $O_2$ बनना), कागज या लकड़ी का जलना, भोजन का पचना, पौधों की वृद्धि।\n- **विशेष उदाहरण — मोमबत्ती का जलना:** इसमें **भौतिक** (मोम का पिघलना) और **रासायनिक** (धागे व मोम का जलकर $CO_2$ व जलवाष्प बनना) दोनों परिवर्तन एक साथ होते हैं!",
    "concept_md_en": "### Separating Gases from Air (Fractional Distillation)\nAir is a homogeneous mixture. Boiling points of its major components:\n- **Nitrogen ($N_2$, 78.1%):** Boiling point $-196^\\circ\\text{C}$ (boils off first)\n- **Argon ($Ar$, 0.9%):** Boiling point $-186^\\circ\\text{C}$\n- **Oxygen ($O_2$, 20.9%):** Boiling point $-183^\\circ\\text{C}$ (collected last as liquid)\n\n### Physical Change vs Chemical Change\n- **Physical Change:** Alters only physical state, shape, or size; no new chemical substance forms. Examples: cutting trees, melting butter, boiling water, dissolving salt, making fruit salad.\n- **Chemical Change:** Produces a new substance with distinct chemical properties. Examples: rusting of an almirah, electrolysis of water into $H_2$ and $O_2$, burning paper/wood, digestion of food, growth of a plant.\n- **Classic Dual Example — Burning of a Candle:** Involves **both** physical change (melting of wax) and chemical change (combustion of wax vapour into $CO_2$ and water vapour)!",
    "exam_tip_hi": "BSEB चतुर प्रश्न: \"मोमबत्ती का जलना कौन-सा परिवर्तन है?\" उत्तर: इसमें **भौतिक (मोम पिघलना)** और **रासायनिक (मोम का दहन)** दोनों परिवर्तन होते हैं।",
    "exam_tip_en": "Clever BSEB question: \"What kind of change is burning a candle?\" Answer: **Both physical** (melting wax) and **chemical** (burning wax into $CO_2$ and water).",
    "glossary_terms": [
      {
        "term_hi": "अघुलनशील द्रव (Immiscible Liquids)",
        "term_en": "Immiscible Liquids",
        "pronunciation_hi": "इम्मिसिबल लिक्विड्स",
        "definition_hi": "ऐसे दो द्रव जो आपस में नहीं घुलते और अलग परतें बनाते हैं (जैसे तेल व जल)।",
        "definition_en": "Two liquids that do not dissolve in each other and form distinct layers (e.g., oil and water)."
      },
      {
        "term_hi": "प्रभाजी आसवन (Fractional Distillation)",
        "term_en": "Fractional Distillation",
        "pronunciation_hi": "फ्रैक्शनल डिस्टिलेशन",
        "definition_hi": "25 K से कम क्वथनांक अंतर वाले घुलनशील द्रवों या द्रवित वायु की गैसों को अलग करने की विधि।",
        "definition_en": "Separating miscible liquids with boiling point difference under 25 K or liquefied air gases."
      }
    ],
    "quick_check": {
      "q_hi": "वायु को ठंडा कर द्रवित करने के बाद प्रभाजी आसवन करने पर कौन-सी गैस सबसे पहले वाष्पित होकर अलग होती है?",
      "q_en": "During fractional distillation of liquid air, which gas separates out first?",
      "answer_hi": "नाइट्रोजन ($N_2$), क्योंकि इसका क्वथनांक ($-196^\\circ\\text{C}$) सबसे कम होता है।",
      "answer_en": "Nitrogen ($N_2$), because it has the lowest boiling point ($-196^\\circ\\text{C}$)."
    }
  },
  {
    "id": "sci9-2-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (NCERT/SCERT बिहार) के संपूर्ण अभ्यास प्रश्नोत्तर एवं संख्यात्मक हल",
    "heading_en": "5. Complete NCERT/SCERT Bihar Textbook Exercises & Numerical Solutions",
    "analogy_hi": "जैसे घर के अनाज से कंकड़, भूसा और दाने अलग करने के लिए अलग-अलग चलनी-सूप का उपयोग होता है, वैसे ही NCERT प्रश्न 1 की पूरी पृथक्करण तालिका परीक्षा में सीधे अंक दिलाती है।",
    "analogy_en": "Just as different sieves and winnowing fans clean different grains at home, NCERT Q1’s complete separation chart earns direct exam marks.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "NCERT अभ्यास प्रश्न 1: प्रत्येक मिश्रण के लिए सही पृथक्करण तकनीक",
      "title_en": "NCERT Exercise Q1: Exact Separation Technique for Every Mixture",
      "caption_hi": "बिहार बोर्ड कक्षा 9 के वस्तुनिष्ठ व मिलान प्रश्नों का सीधा स्रोत।",
      "caption_en": "Direct source for BSEB Class 9 objective and match-the-pairs questions.",
      "headers_hi": [
        "मिश्रण",
        "उपयुक्त पृथक्करण विधि"
      ],
      "headers_en": [
        "Mixture to Separate",
        "Appropriate Separation Technique"
      ],
      "rows": [
        {
          "cells_hi": [
            "सोडियम क्लोराइड को जल के विलयन से",
            "वाष्पीकरण या क्रिस्टलीकरण"
          ],
          "cells_en": [
            "Sodium chloride from its solution in water",
            "Evaporation or Crystallisation"
          ]
        },
        {
          "cells_hi": [
            "अमोनियम क्लोराइड + सोडियम क्लोराइड",
            "ऊर्ध्वपातन (Sublimation)"
          ],
          "cells_en": [
            "Ammonium chloride + Sodium chloride",
            "Sublimation"
          ]
        },
        {
          "cells_hi": [
            "दही से मक्खन निकालना",
            "अपकेंद्रण (Centrifugation)"
          ],
          "cells_en": [
            "Butter from curd",
            "Centrifugation"
          ]
        },
        {
          "cells_hi": [
            "जल से तेल निकालना",
            "पृथक्करण कीप (Separating funnel)"
          ],
          "cells_en": [
            "Oil from water",
            "Separating funnel"
          ]
        },
        {
          "cells_hi": [
            "पुष्प की पंखुड़ियों के निचोड़ से विभिन्न रंजक",
            "क्रोमैटोग्राफी (Chromatography)"
          ],
          "cells_en": [
            "Different pigments from flower petals",
            "Chromatography"
          ]
        },
        {
          "cells_hi": [
            "बालू से लोहे की पिनें",
            "चुंबकीय पृथक्करण (Magnetic separation)"
          ],
          "cells_en": [
            "Iron pins from sand",
            "Magnetic separation"
          ]
        },
        {
          "cells_hi": [
            "भूसे से गेहूँ के दाने",
            "ओसाई / फटकना (Winnowing)"
          ],
          "cells_en": [
            "Wheat grains from husk",
            "Winnowing"
          ]
        },
        {
          "cells_hi": [
            "पानी में तैरते हुए महीन मिट्टी के कण",
            "भारण व निस्यंदन (Decantation & Filtration)"
          ],
          "cells_en": [
            "Fine mud particles suspended in water",
            "Sedimentation, Decantation & Filtration"
          ]
        }
      ]
    },
    "concept_md_hi": "### NCERT/SCERT बिहार अभ्यास प्रश्न 2 से 11 के संपूर्ण हल\n\n**प्रश्न 2 (चाय बनाने के चरणों में वैज्ञानिक शब्दों का प्रयोग):**\n- **विलायक** के रूप में जल लें, उसे उबालें। उसमें **विलेय** के रूप में चायपत्ती, चीनी और दूध डालें। चीनी **घुलनशील** होकर **विलयन** बनाती है, जबकि चायपत्ती **अघुलनशील** रहती है। छलनी से **निस्यंदन (छानना)** करने पर कप में **निस्यंद (चाय)** और छलनी में **अवशेष (चायपत्ती)** मिलता है।\n\n**प्रश्न 3 (पोटैशियम नाइट्रेट विलेयता संख्यात्मक):**\n- 313 K पर 100 g जल में संतृप्त विलयन हेतु $KNO_3$ = $62\\text{ g}$। अतः 50 g जल में आवश्यक $KNO_3 = \\frac{62}{2} = 31\\text{ g}$।\n- 353 K पर बने $KCl$ संतृप्त विलयन को कमरे के ताप पर ठंडा करने पर विलेयता घटती है और **शुद्ध $KCl$ के क्रिस्टल** बाहर निकल आते हैं।\n- 293 K पर उच्चतम विलेयता: **अमोनियम क्लोराइड ($37\\text{ g}$)**। तापमान बढ़ाने पर ठोसों की विलेयता बढ़ती है।\n\n**प्रश्न 5 (समांगी व विषमांगी वर्गीकरण):**\n- **समांगी:** सोडा जल, सिरका, छनी हुई चाय, वायु।\n- **विषमांगी:** लकड़ी, बर्फ, मिट्टी।\n\n**प्रश्न 6 (रंगहीन द्रव शुद्ध जल है — कैसे पुष्टि करें?):**\n- वायुमंडलीय दाब पर इसका क्वथनांक मापें। यदि यह ठीक $100^\\circ\\text{C}$ ($373\\text{ K}$) पर उबलता है तो यह शुद्ध जल है; अशुद्धि होने पर क्वथनांक बढ़ जाता है।\n\n**प्रश्न 7 (शुद्ध पदार्थ छाँटें):**\n- **शुद्ध पदार्थ:** बर्फ, लोहा, हाइड्रोक्लोरिक अम्ल ($HCl$), कैल्सियम ऑक्साइड ($CaO$), पारा ($Hg$)। (दूध, ईंट, लकड़ी व वायु मिश्रण हैं।)\n\n**प्रश्न 9 (टिंडल प्रभाव दिखाने वाले):**\n- **दूध** और **स्टार्च विलयन** (दोनों कोलाइड हैं)।\n\n**प्रश्न 10 (तत्व, यौगिक, मिश्रण वर्गीकरण):**\n- **तत्व:** सोडियम, चाँदी, टिन, सिलिकॉन।\n- **यौगिक:** कैल्सियम कार्बोनेट, साबुन, मीथेन, कार्बन डाइऑक्साइड।\n- **मिश्रण:** मिट्टी, चीनी का घोल, कोयला, वायु, रक्त।\n\n**प्रश्न 11 (रासायनिक परिवर्तन छाँटें):**\n- पौधों की वृद्धि, लोहे में जंग लगना, खाना पकाना, भोजन का पाचन और मोमबत्ती का जलना रासायनिक परिवर्तन हैं।",
    "concept_md_en": "### Complete Solutions to NCERT/SCERT Bihar Exercises Q2–Q11\n\n**Q2 (Making tea using scientific terms):**\n- Heat water as the **solvent**. Add tea leaves, sugar, and milk as **solutes**. Sugar is **soluble** forming a **solution**, while tea leaves remain **insoluble**. Passing through a strainer (**filtration**) leaves tea leaves as **residue** and gives drinkable tea as **filtrate**.\n\n**Q3 (Potassium nitrate solubility numerical):**\n- At 313 K, $62\\text{ g}$ of $KNO_3$ saturates 100 g water → for 50 g water, needed mass $= \\frac{62}{2} = 31\\text{ g}$.\n- Cooling saturated $KCl$ from 353 K to room temperature reduces solubility, precipitating **pure $KCl$ crystals**.\n- Highest solubility at 293 K: **Ammonium chloride ($37\\text{ g}$)**. Raising temperature increases solubility of solid salts.\n\n**Q5 (Homogeneous vs Heterogeneous):**\n- **Homogeneous:** Soda water, vinegar, filtered tea, air.\n- **Heterogeneous:** Wood, ice, soil.\n\n**Q6 (Confirming a colourless liquid is pure water):**\n- Check its boiling point at $1\\text{ atm}$. Pure water boils sharply at $100^\\circ\\text{C}$ ($373\\text{ K}$); impurities raise the boiling point.\n\n**Q7 (Pure substances):**\n- Ice, iron, hydrochloric acid, calcium oxide, mercury. (Milk, brick, wood, air are mixtures.)\n\n**Q9 (Tyndall effect):** Milk and starch solution.\n\n**Q10 (Elements / Compounds / Mixtures):**\n- **Elements:** Sodium, silver, tin, silicon.\n- **Compounds:** Calcium carbonate, soap, methane, carbon dioxide.\n- **Mixtures:** Soil, sugar solution, coal, air, blood.\n\n**Q11 (Chemical changes):** Growth of a plant, rusting of iron, cooking food, digestion of food, burning of a candle.",
    "exam_tip_hi": "NCERT प्रश्न 6 बहुत महत्वपूर्ण है: किसी भी शुद्ध द्रव की पहचान उसके **निश्चित क्वथनांक (जल के लिए ठीक 100°C)** से की जाती है।",
    "exam_tip_en": "NCERT Q6 is a board favourite: purity of a liquid is confirmed by its **sharp fixed boiling point (exactly 100°C for water)**.",
    "glossary_terms": [
      {
        "term_hi": "निस्यंद (Filtrate)",
        "term_en": "Filtrate",
        "pronunciation_hi": "फिल्ट्रेट",
        "definition_hi": "छानने के बाद फिल्टर पेपर से पार होकर नीचे पात्र में एकत्रित स्वच्छ द्रव।",
        "definition_en": "Clear liquid that passes through filter paper into the receiving vessel."
      },
      {
        "term_hi": "अवशेष (Residue)",
        "term_en": "Residue",
        "pronunciation_hi": "रेजिड्यू",
        "definition_hi": "छानने की प्रक्रिया के बाद फिल्टर पेपर के ऊपर बचा रह गया अघुलनशील ठोस।",
        "definition_en": "Insoluble solid left behind on top of the filter paper after filtration."
      }
    ],
    "quick_check": {
      "q_hi": "313 K पर 100 g जल में 62 g KNO₃ घुलता है, तो 50 g जल में संतृप्त विलयन बनाने हेतु कितना KNO₃ चाहिए?",
      "q_en": "If 62 g of KNO₃ saturates 100 g of water at 313 K, how much is needed for 50 g of water?",
      "answer_hi": "62 / 2 = 31 g पोटैशियम नाइट्रेट (KNO₃)।",
      "answer_en": "62 / 2 = 31 g of potassium nitrate (KNO₃)."
    }
  },
  {
    "id": "sci9-2-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड कक्षा 9 वार्षिक परीक्षा प्रश्न बैंक एवं मॉडल प्रश्नोत्तर",
    "heading_en": "6. BSEB Class 9 Annual Exam Question Bank & Model Q&A",
    "analogy_hi": "अध्याय 2 के प्रश्न सीधे दैनिक रसोई, डेयरी और प्रयोगशाला से आते हैं — यदि आपने विलयन-निलंबन-कोलाइड सारणी व पृथक्करण विधियाँ पक्की कर लीं, तो 7 में से 7 अंक सुनिश्चित हैं।",
    "analogy_en": "Chapter 2 questions draw straight from kitchens, dairies, and school labs — mastering the solution-colloid-suspension table and separation methods secures 7/7 marks.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB कक्षा 9 वार्षिक परीक्षा — अध्याय 2 उच्च-अंक प्रश्न ब्लूप्रिंट",
      "title_en": "BSEB Class 9 Annual Exam — Chapter 2 High-Yield Blueprint",
      "caption_hi": "वस्तुनिष्ठ (OMR), सांद्रता संख्यात्मक और अंतर प्रश्नों का संतुलित अभ्यास।",
      "caption_en": "Balanced drill of OMR objectives, concentration numericals, and comparison questions.",
      "headers_hi": [
        "प्रश्न प्रकार",
        "प्रमुख प्रश्न",
        "अंक",
        "उत्तर का केंद्रबिंदु"
      ],
      "headers_en": [
        "Type",
        "Key Question",
        "Marks",
        "Core Focus"
      ],
      "rows": [
        {
          "cells_hi": [
            "OMR वस्तुनिष्ठ",
            "टिंडल प्रभाव, द्रव धातु/अधातु, उपधातु, दूध से क्रीम विधि",
            "1 × 3",
            "कोलाइड, Hg/Br, Si, अपकेंद्रण"
          ],
          "cells_en": [
            "OMR Objective",
            "Tyndall effect, liquid metal/non-metal, metalloid, cream separation",
            "1 × 3",
            "Colloid, Hg/Br, Si, Centrifugation"
          ]
        },
        {
          "cells_hi": [
            "लघु उत्तरीय (2M)",
            "विलयन सांद्रता संख्यात्मक / क्रिस्टलीकरण वाष्पीकरण से श्रेष्ठ क्यों?",
            "2",
            "विलयन = विलेय + विलायक; झुलसने से बचाव"
          ],
          "cells_en": [
            "Short Answer (2M)",
            "Concentration numerical / Why crystallisation beats evaporation",
            "2",
            "Solution = Solute + Solvent; avoids charring"
          ]
        },
        {
          "cells_hi": [
            "दीर्घ उत्तरीय (5M)",
            "विलयन, निलंबन व कोलाइड में अंतर या मिश्रण बनाम यौगिक",
            "5",
            "5-स्तंभ सारणी + सटीक उदाहरण"
          ],
          "cells_en": [
            "Long Answer (5M)",
            "Solution vs Suspension vs Colloid OR Mixture vs Compound",
            "5",
            "5-point table + exact examples"
          ]
        }
      ]
    },
    "concept_md_hi": "### बिहार बोर्ड मॉडल प्रश्नोत्तर\n\n**मॉडल प्रश्न 1 (2 अंक): क्रिस्टलीकरण विधि साधारण वाष्पीकरण से क्यों श्रेष्ठ है?**\n- **उत्तर:** (1) वाष्पीकरण में कुछ ठोस (जैसे चीनी) अधिक गर्म होने पर विघटित या झुलस जाते हैं। (2) छानने के बाद भी कुछ घुलनशील अशुद्धियाँ विलयन में रह जाती हैं जो वाष्पीकरण पर ठोस को दूषित कर देती हैं। क्रिस्टलीकरण से शुद्ध व चमकदार क्रिस्टल मिलते हैं।\n\n**मॉडल प्रश्न 2 (2 अंक): एक विलयन के $320\\text{ g}$ विलायक जल में $40\\text{ g}$ साधारण नमक घुला है। विलयन की सांद्रता ज्ञात करें।**\n- **हल:** विलेय का द्रव्यमान $= 40\\text{ g}$, विलायक का द्रव्यमान $= 320\\text{ g}$।\n- विलयन का कुल द्रव्यमान $= 40 + 320 = 360\\text{ g}$।\n- $\\text{Mass \\%} = \\frac{40}{360} \\times 100 = 11.11\\%$।\n\n**मॉडल प्रश्न 3 (5 अंक): मिश्रण और यौगिक में 5 प्रमुख अंतर उदाहरण सहित लिखें।**\n1. **निर्माण:** मिश्रण भौतिक संयोग है; यौगिक रासायनिक अभिक्रिया से बनता है।\n2. **संघटन:** मिश्रण का अनुपात परिवर्ती होता है; यौगिक में तत्व निश्चित द्रव्यमान अनुपात में होते हैं।\n3. **गुण:** मिश्रण घटकों के गुण दिखाता है; यौगिक के गुण घटकों से बिल्कुल नए होते हैं।\n4. **पृथक्करण:** मिश्रण भौतिक विधियों से अलग होते हैं; यौगिक केवल रासायनिक विधि से टूटते हैं।\n5. **उदाहरण:** वायु, पीतल, नमक-जल (मिश्रण); जल ($H_2O$), नमक ($NaCl$), मीथेन ($CH_4$) (यौगिक)।",
    "concept_md_en": "### BSEB Model Q&A\n\n**Model Q1 (2 Marks): Why is crystallisation better than simple evaporation?**\n- **Answer:** (1) Some solids like sugar decompose or char upon heating to dryness. (2) Soluble impurities remain dissolved even after filtration and contaminate the solid on evaporation. Crystallisation yields pure crystals.\n\n**Model Q2 (2 Marks): A solution contains $40\\text{ g}$ of common salt in $320\\text{ g}$ of water. Calculate its concentration.**\n- **Solution:** Mass of solute $= 40\\text{ g}$, Mass of solvent $= 320\\text{ g}$.\n- Total mass of solution $= 40 + 320 = 360\\text{ g}$.\n- $\\text{Mass \\%} = \\frac{40}{360} \\times 100 = 11.11\\%$.\n\n**Model Q3 (5 Marks): State 5 key differences between a mixture and a compound with examples.**\n1. **Formation:** Mixture is physical mixing; compound requires chemical reaction.\n2. **Composition:** Variable in mixtures; fixed mass ratio in compounds.\n3. **Properties:** Mixture retains component properties; compound displays totally new properties.\n4. **Separation:** Mixtures separate by physical methods; compounds only by chemical/electrochemical reactions.\n5. **Examples:** Air, brass, brine (mixtures); water ($H_2O$), common salt ($NaCl$), methane ($CH_4$) (compounds).",
    "exam_tip_hi": "मिश्रण बनाम यौगिक के 5-अंकीय प्रश्न में आयरन + सल्फर (मिश्रण) बनाम आयरन सल्फाइड $FeS$ (यौगिक) का प्रयोग लिखने पर परीक्षक पूरे 5 अंक देते हैं।",
    "exam_tip_en": "In the 5-mark Mixture vs Compound answer, citing Iron + Sulphur (mixture) vs heated Iron Sulphide $FeS$ (compound) guarantees 5/5.",
    "glossary_terms": [
      {
        "term_hi": "विलेयता (Solubility)",
        "term_en": "Solubility",
        "pronunciation_hi": "सॉल्युबिलिटी",
        "definition_hi": "किसी निश्चित ताप पर 100 g विलायक में घुल सकने वाले विलेय की अधिकतम मात्रा।",
        "definition_en": "Maximum mass of solute that can dissolve in 100 g of solvent at a given temperature."
      },
      {
        "term_hi": "परिक्षिप्त प्रावस्था (Dispersed Phase)",
        "term_en": "Dispersed Phase",
        "pronunciation_hi": "डिस्पर्स्ड फेज",
        "definition_hi": "कोलाइड में विलेय जैसा घटक जो परिक्षेपण माध्यम में फैला होता है।",
        "definition_en": "The solute-like component suspended throughout the dispersing medium in a colloid."
      }
    ],
    "quick_check": {
      "q_hi": "यदि 20 g चीनी को 180 g जल में घोला जाए, तो विलयन की द्रव्यमान प्रतिशत सांद्रता कितनी होगी?",
      "q_en": "If 20 g of sugar is dissolved in 180 g of water, what is the mass percentage concentration?",
      "answer_hi": "विलयन = 20 + 180 = 200 g; सांद्रता = (20 / 200) × 100 = 10%।",
      "answer_en": "Solution = 20 + 180 = 200 g; Concentration = (20 / 200) × 100 = 10%."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [
    {
      "latex": "\\text{Mass \\% (w/w)} = \\frac{m_{\\text{solute}}}{m_{\\text{solute}} + m_{\\text{solvent}}} \\times 100",
      "label_hi": "द्रव्यमान प्रतिशत सांद्रता",
      "label_en": "Mass-by-mass percentage concentration",
      "when_to_use_hi": "जब विलेय और विलायक दोनों का द्रव्यमान ग्राम में दिया हो।",
      "when_to_use_en": "When masses of both solute and solvent are given in grams."
    },
    {
      "latex": "\\text{Mass/Volume \\% (w/v)} = \\frac{m_{\\text{solute}}}{V_{\\text{solution}}} \\times 100",
      "label_hi": "द्रव्यमान-आयतन प्रतिशत सांद्रता",
      "label_en": "Mass-by-volume percentage concentration",
      "when_to_use_hi": "जब विलेय ग्राम में और विलयन का आयतन mL में दिया हो।",
      "when_to_use_en": "When solute is in grams and solution volume is in mL."
    },
    {
      "latex": "\\text{Volume \\% (v/v)} = \\frac{V_{\\text{solute}}}{V_{\\text{solution}}} \\times 100",
      "label_hi": "आयतन-आयतन प्रतिशत सांद्रता",
      "label_en": "Volume-by-volume percentage concentration",
      "when_to_use_hi": "जब दो घुलनशील द्रवों (जैसे अल्कोहल व जल) की सांद्रता निकालनी हो।",
      "when_to_use_en": "For miscible liquid-liquid solutions like alcohol in water."
    }
  ],
  "key_dates_or_facts": [
    {
      "tag": "1661 Boyle",
      "fact_hi": "रॉबर्ट बॉयल ने 1661 में सर्वप्रथम \"तत्व\" शब्द का प्रयोग किया और लवाइजिए ने इसकी प्रायोगिक परिभाषा दी।",
      "fact_en": "Robert Boyle coined the term \"element\" in 1661; Lavoisier gave its experimental definition."
    },
    {
      "tag": "Liquid Elements",
      "fact_hi": "कमरे के ताप पर पारा (Hg) एकमात्र द्रव धातु तथा ब्रोमीन (Br) एकमात्र द्रव अधातु है।",
      "fact_en": "Mercury (Hg) is the only liquid metal and Bromine (Br) is the only liquid non-metal at room temp."
    },
    {
      "tag": "25 K Rule",
      "fact_hi": "दो घुलनशील द्रवों के क्वथनांक में अंतर 25 K से कम होने पर प्रभाजी आसवन प्रयुक्त होता है।",
      "fact_en": "Fractional distillation is used when boiling points of miscible liquids differ by less than 25 K."
    },
    {
      "tag": "Air Boiling Pts",
      "fact_hi": "द्रव वायु के क्वथनांक: N₂ (-196°C), Ar (-186°C), O₂ (-183°C)।",
      "fact_en": "Boiling points in liquid air: N₂ (-196°C), Ar (-186°C), O₂ (-183°C)."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "सांद्रता निकालते समय हर में विलयन के स्थान पर केवल विलायक का द्रव्यमान लिख देना।",
      "mistake_en": "Putting only solvent mass instead of total solution mass in the denominator.",
      "fix_hi": "पहले विलयन = विलेय + विलायक जोड़ें, फिर प्रतिशत निकालें।",
      "fix_en": "Always add solute + solvent first to get solution mass before dividing."
    },
    {
      "mistake_hi": "कोलाइड (दूध) को समांगी मिश्रण मान लेना।",
      "mistake_en": "Classifying a colloid like milk as a homogeneous mixture.",
      "fix_hi": "कोलाइड देखने में समांगी लगता है पर वास्तव में विषमांगी होता है और टिंडल प्रभाव दिखाता है।",
      "fix_en": "Colloids only look uniform; they are heterogeneous and exhibit the Tyndall effect."
    },
    {
      "mistake_hi": "पीतल जैसी मिश्रधातु को यौगिक लिख देना।",
      "mistake_en": "Labelling an alloy like brass as a compound.",
      "fix_hi": "मिश्रधातु ठोस-ठोस का समांगी मिश्रण है, यौगिक नहीं।",
      "fix_en": "Alloys are homogeneous solid-in-solid mixtures, not compounds."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "विलयन, निलंबन, कोलाइड अंतर व टिंडल प्रभाव",
      "topic_en": "Solution vs Suspension vs Colloid & Tyndall Effect",
      "years": [
        "2020",
        "2022",
        "2024",
        "2025"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "पृथक्करण विधियाँ (अपकेंद्रण, क्रोमैटोग्राफी, प्रभाजी आसवन)",
      "topic_en": "Separation Techniques (Centrifugation, Chromatography, Fractional Distillation)",
      "years": [
        "2021",
        "2023",
        "2025"
      ],
      "expected_marks": 2
    },
    {
      "topic_hi": "द्रव्यमान प्रतिशत सांद्रता संख्यात्मक",
      "topic_en": "Mass Percentage Concentration Numericals",
      "years": [
        "2019",
        "2022",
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
  'bseb-9-sci-ch2',
  3,
  'विद्यार्थी शुद्ध पदार्थ व मिश्रण में अंतर कर सकेंगे, विलयन-निलंबन-कोलाइड के बीच टिंडल प्रयोग कर सकेंगे, सांद्रता के संख्यात्मक हल कर सकेंगे और उपयुक्त पृथक्करण विधि चुन सकेंगे।',
  'Students will distinguish pure substances from mixtures, test Tyndall effect across solution/colloid/suspension, solve concentration numericals, and select separation techniques.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "पीरियड 1: शुद्ध पदार्थ बनाम मिश्रण तथा टिंडल प्रभाव प्रयोग",
    "phase_en": "Period 1: Pure vs Mixture & Live Tyndall Effect Demo",
    "teacher_action_hi": "तीन पारदर्शी गिलासों में (1) नमक+जल, (2) 2 बूँद दूध+जल, (3) चॉक पाउडर+जल रखें। मोबाइल टॉर्च की किरण तीनों से गुजारकर छात्रों को दिखाएँ कि दूध व चॉक में प्रकाश पथ चमकता है पर नमक में नहीं।",
    "teacher_action_en": "Prepare 3 clear glasses: salt water, 2 drops of milk in water, and chalk in water. Shine a mobile torch through all three so students witness the glowing Tyndall beam in milk/chalk but not salt water.",
    "student_check_hi": "त्वरित प्रश्न: \"तीनों गिलासों में से किसके कण छानने से अलग हो जाएँगे?\"",
    "student_check_en": "Quick check: \"Which of the three glasses can be separated by simple filtration?\""
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "पीरियड 2: सांद्रता के संख्यात्मक और पृथक्करण की 7 विधियाँ",
    "phase_en": "Period 2: Concentration Numericals & 7 Separation Methods",
    "teacher_action_hi": "श्यामपट्ट पर 40 g नमक + 320 g जल वाला सवाल हल कराएँ। एक चॉक (या फिल्टर पेपर पट्टी) पर काली स्केच पेन की बिंदी लगाकर पानी में डुबोकर क्रोमैटोग्राफी के रंग खुलते दिखाएँ।",
    "teacher_action_en": "Solve the 40 g salt + 320 g water numerical on the board. Place a black sketch-pen dot on a chalk stick dipped in shallow water to display live chromatography colour bands.",
    "student_check_hi": "अचानक प्रश्न: \"एसीटोन और जल के मिश्रण को किस विधि से अलग करेंगे?\"",
    "student_check_en": "Cold-call check: \"Which method separates acetone and water?\""
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "पीरियड 3: तत्व, यौगिक, भौतिक-रासायनिक परिवर्तन व अभ्यास जाँच",
    "phase_en": "Period 3: Elements, Compounds, Physical/Chemical Changes & Quiz",
    "teacher_action_hi": "मोमबत्ती जलाकर दिखाएँ कि पिघलना भौतिक और जलना रासायनिक परिवर्तन है। श्यामपट्ट पर मिश्रण बनाम यौगिक की 5-बिंदु सारणी बनवाएँ और 10 मौखिक MCQ से पुनरावृत्ति करें।",
    "teacher_action_en": "Light a candle to illustrate simultaneous physical melting and chemical burning. Build a 5-point Mixture vs Compound board table and close with 10 oral MCQs.",
    "student_check_hi": "अंतिम जाँच: \"कमरे के ताप पर द्रव धातु और द्रव अधातु के नाम बताएँ।\"",
    "student_check_en": "Exit check: \"Name the liquid metal and liquid non-metal at room temperature.\""
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "सांद्रता सूत्र व 25 K नियम",
    "heading_en": "Concentration Formula & 25 K Rule",
    "points_hi": [
      "द्रव्यमान % = [विलेय / (विलेय + विलायक)] × 100",
      "क्वथनांक अंतर > 25 K → साधारण आसवन | < 25 K → प्रभाजी आसवन",
      "द्रव धातु = Hg (पारा) | द्रव अधातु = Br (ब्रोमीन) | उपधातु = B, Si, Ge"
    ],
    "points_en": [
      "Mass % = [Solute / (Solute + Solvent)] × 100",
      "BP gap > 25 K → Distillation | < 25 K → Fractional distillation",
      "Liquid metal = Hg | Liquid non-metal = Br | Metalloids = B, Si, Ge"
    ]
  },
  {
    "heading_hi": "मिश्रण पृथक्करण शॉर्टकट",
    "heading_en": "Separation Methods Quick Key",
    "points_hi": [
      "दूध से क्रीम = अपकेंद्रण | तेल + जल = पृथक्करण कीप",
      "नमक + कपूर = ऊर्ध्वपातन | स्याही के रंग = क्रोमैटोग्राफी",
      "अशुद्ध CuSO₄ या समुद्री नमक = क्रिस्टलीकरण"
    ],
    "points_en": [
      "Cream from milk = Centrifugation | Oil + Water = Separating funnel",
      "Salt + Camphor = Sublimation | Ink dyes = Chromatography",
      "Impure CuSO₄ or sea salt = Crystallisation"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "शून्य-लागत \"चॉक क्रोमैटोग्राफी\" और टॉर्च टिंडल प्रयोग",
    "title_en": "Zero-Cost \"Chalk Chromatography\" & Torch Tyndall Demo",
    "materials_hi": "1 सफेद चॉक, काला स्केच पेन, थोड़ा पानी, 3 पारदर्शी गिलास व मोबाइल टॉर्च।",
    "materials_en": "1 white chalk stick, black sketch pen, shallow dish of water, 3 clear glasses, mobile torch.",
    "steps_hi": "चॉक के नीचे से 2 cm ऊपर काले स्केच पेन का गोला बनाएँ और चॉक को 1 cm पानी में खड़ा रखें — 5 मिनट में रंग अलग-अलग पट्टियों में चढ़ते दिखेंगे। साथ ही टॉर्च से दूध के घोल में टिंडल प्रभाव दिखाएँ।",
    "steps_en": "Draw a black sketch-pen ring 2 cm from the base of a chalk stick and stand it in 1 cm water — within 5 minutes separated dye bands climb up! Pair with the torch Tyndall beam in diluted milk."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "विलयन, कोलाइड और निलंबन के 4 अंतर लिखें तथा 5 तत्व, 5 यौगिक और 5 मिश्रण के उदाहरण दें।",
    "task_en": "Write 4 differences among solution, colloid, and suspension, plus 5 examples each of elements, compounds, and mixtures."
  },
  {
    "level": "BOARD",
    "task_hi": "NCERT अभ्यास प्रश्न 1 के सभी 8 मिश्रणों की पृथक्करण विधि लिखें और 36 g NaCl + 100 g जल की सांद्रता निकालें।",
    "task_en": "Write separation methods for all 8 mixtures of NCERT Q1 and compute concentration of 36 g NaCl in 100 g water."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "शहर की जल आपूर्ति प्रणाली (Water Works) में अवसादन, भारण, निस्यंदन व क्लोरीनीकरण के 4 चरणों का चित्र बनाकर व्याख्या करें।",
    "task_en": "Sketch and explain the 4 stages (sedimentation, loading, filtration, chlorination) of a municipal water purification plant."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र दूध को शुद्ध पदार्थ या समांगी विलयन समझ लेते हैं।",
    "misconception_en": "Students classify milk as a pure substance or true homogeneous solution.",
    "correction_hi": "दूध जल, वसा और प्रोटीन का विषमांगी कोलाइड (इमल्शन) है जो टिंडल प्रभाव दिखाता है।",
    "correction_en": "Milk is a heterogeneous colloid (emulsion) of fat, protein, and water that shows the Tyndall effect."
  },
  {
    "misconception_hi": "छात्र सोचते हैं कि विलयन केवल द्रव ही हो सकता है।",
    "misconception_en": "Students think solutions can only be liquids.",
    "correction_hi": "विलयन ठोस (पीतल जैसी मिश्रधातु) और गैस (वायु) भी हो सकते हैं।",
    "correction_en": "Solutions can also be solid (alloys like brass) and gaseous (air)."
  },
  {
    "misconception_hi": "छात्र साधारण आसवन और प्रभाजी आसवन में अंतर नहीं कर पाते।",
    "misconception_en": "Students confuse simple distillation with fractional distillation.",
    "correction_hi": "क्वथनांक अंतर 25 K से अधिक हो तो साधारण आसवन, और 25 K से कम हो तो प्रभाजी स्तंभ (Fractional Distillation) लगता है।",
    "correction_en": "Use simple distillation for boiling point gap > 25 K, and fractional distillation when gap < 25 K."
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
    '10000029-0002-4000-8000-000000000001', 'bseb-9-sci', 'bseb-9-sci-ch2', 'Colloid Types', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Class 9',
    'कोलाइड के प्रमुख प्रकार (ऐरोसोल, इमल्शन, जेल, सोल) और उनके उदाहरण याद करें।',
    'Memorise major colloid types (Aerosol, Emulsion, Gel, Sol) with classic examples.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "दूध, कोहरा, धुआँ और जेली किस प्रकार के कोलाइड हैं?",
  "front_en": "Which types of colloids are Milk, Fog, Smoke, and Jelly?",
  "back_hi": "दूध = इमल्शन (द्रव में द्रव) · कोहरा = ऐरोसोल (गैस में द्रव) · धुआँ = ऐरोसोल (गैस में ठोस) · जेली = जेल (ठोस में द्रव)।",
  "back_en": "Milk = Emulsion (liquid in liquid) · Fog = Aerosol (liquid in gas) · Smoke = Aerosol (solid in gas) · Jelly = Gel (liquid in solid).",
  "pronunciation_hi": "इमल्शन, ऐरोसोल, जेल",
  "mnemonic_hi": "हवा (Air) में फैले = Aero-sol (कोहरा/धुआँ); दूध दो द्रव = Emulsion!",
  "mnemonic_en": "Spread in Air = Aero-sol (fog/smoke); Milk is liquid-in-liquid = Emulsion!"
}$json$::jsonb,
    true
  ),
  (
    '10000029-0002-4000-8000-000000000002', 'bseb-9-sci', 'bseb-9-sci-ch2', 'Concentration Formula', 'PRACTICE', 'FLASHCARD', 'BOARD', 'BSEB Class 9',
    'विलयन की द्रव्यमान प्रतिशत सांद्रता निकालने का सूत्र और सावधानी याद करें।',
    'Memorise the mass percentage concentration formula and its key pitfall.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "विलयन के द्रव्यमान प्रतिशत सांद्रता का सूत्र क्या है?",
  "front_en": "What is the formula for mass-by-mass percentage concentration of a solution?",
  "back_hi": "द्रव्यमान % = (विलेय का द्रव्यमान / विलयन का द्रव्यमान) × 100, जहाँ विलयन = विलेय + विलायक।",
  "back_en": "Mass % = (Mass of Solute / Mass of Solution) × 100, where Solution = Solute + Solvent.",
  "pronunciation_hi": "मास परसेंट बराबर सॉल्यूट बटा सॉल्यूशन गुना सौ",
  "mnemonic_hi": "नीचे हमेशा \"कुल विलयन\" (विलेय + विलायक) लिखें, केवल पानी नहीं!",
  "mnemonic_en": "Always put TOTAL solution (solute + solvent) in the denominator, never solvent alone!",
  "formula_latex": "\\text{Mass \\%} = \\frac{m_{\\text{solute}}}{m_{\\text{solute}} + m_{\\text{solvent}}} \\times 100"
}$json$::jsonb,
    true
  ),
  (
    '10000029-0002-4000-8000-000000000003', 'bseb-9-sci', 'bseb-9-sci-ch2', 'Separation Techniques Match', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB Class 9',
    'प्रत्येक मिश्रण को उसकी सबसे उपयुक्त पृथक्करण विधि से मिलाएँ:',
    'Match each mixture with its most appropriate separation technique:',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "बाएँ स्तंभ के मिश्रण को दाएँ स्तंभ की सही विधि से जोड़ें",
  "instruction_en": "Pair each mixture on the left with the correct separation method on the right",
  "pairs": [
    {
      "id": "p1",
      "left_hi": "दूध से क्रीम / दही से मक्खन",
      "left_en": "Cream from milk / Butter from curd",
      "right_hi": "अपकेंद्रण (Centrifugation)",
      "right_en": "Centrifugation"
    },
    {
      "id": "p2",
      "left_hi": "तेल और जल का मिश्रण",
      "left_en": "Oil and water mixture",
      "right_hi": "पृथक्करण कीप (Separating funnel)",
      "right_en": "Separating funnel"
    },
    {
      "id": "p3",
      "left_hi": "कपूर और नमक का मिश्रण",
      "left_en": "Camphor and common salt",
      "right_hi": "ऊर्ध्वपातन (Sublimation)",
      "right_en": "Sublimation"
    },
    {
      "id": "p4",
      "left_hi": "काली स्याही के विभिन्न रंग",
      "left_en": "Dyes in black ink",
      "right_hi": "क्रोमैटोग्राफी (Chromatography)",
      "right_en": "Chromatography"
    },
    {
      "id": "p5",
      "left_hi": "वायु से ऑक्सीजन व नाइट्रोजन",
      "left_en": "Oxygen and nitrogen from air",
      "right_hi": "प्रभाजी आसवन (Fractional distillation)",
      "right_en": "Fractional distillation"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000029-0002-4000-8000-000000000004', 'bseb-9-sci', 'bseb-9-sci-ch2', 'Separating Funnel Labeling', 'PRACTICE', 'DIAGRAM_LABEL', 'BOARD', 'BSEB Class 9',
    'पृथक्करण कीप द्वारा केरोसिन तेल व जल को अलग करने के चित्र में भाग (1), (2), (3) और (4) पहचानें:',
    'Identify parts (1), (2), (3), and (4) in the separating funnel apparatus for kerosene and water:',
    NULL, NULL,
    'हल्का द्रव (केरोसिन) ऊपर तैरता है और भारी द्रव (जल) नीचे बैठता है।', 'The lighter liquid (kerosene) floats on top while the denser liquid (water) settles below.',
    '(1) केरोसिन तेल की ऊपरी परत, (2) जल की निचली परत, (3) स्टॉप-कॉक वाल्व, (4) पृथक जल एकत्र करने का बीकर।', '(1) Upper kerosene oil layer, (2) Lower water layer, (3) Stop-cock valve, (4) Beaker collecting separated water.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "DIAGRAM_LABEL",
  "instruction_hi": "चित्र के चारों नामांकन बिंदुओं (1–4) का सही विकल्प चुनें",
  "instruction_en": "Select the correct label for each numbered pin (1–4)",
  "diagram": {
    "type": "SVG_DIAGRAM",
    "title_hi": "पृथक्करण कीप का नामांकन अभ्यास",
    "title_en": "Label the Separating Funnel Setup",
    "caption_hi": "अघुलनशील द्रव अपने घनत्व के अंतर के कारण दो स्पष्ट परतें बनाते हैं।",
    "caption_en": "Immiscible liquids form two distinct layers based on density.",
    "viewBox": "0 0 540 260",
    "elements": [
      {
        "kind": "polygon",
        "points": "190,30 350,30 290,150 250,150",
        "fill": "#FEF3C7",
        "stroke": "#0F172A",
        "strokeWidth": 2.2
      },
      {
        "kind": "polygon",
        "points": "220,90 320,90 290,150 250,150",
        "fill": "#BFDBFE",
        "stroke": "#1E3A8A",
        "strokeWidth": 1.5
      },
      {
        "kind": "rect",
        "x": 263,
        "y": 150,
        "width": 14,
        "height": 55,
        "fill": "#E2E8F0",
        "stroke": "#0F172A",
        "strokeWidth": 2
      },
      {
        "kind": "rect",
        "x": 252,
        "y": 170,
        "width": 36,
        "height": 10,
        "rx": 3,
        "fill": "#DC2626",
        "stroke": "#7F1D1D",
        "strokeWidth": 1.5
      },
      {
        "kind": "rect",
        "x": 230,
        "y": 210,
        "width": 80,
        "height": 40,
        "rx": 4,
        "fill": "#EFF6FF",
        "stroke": "#1E3A8A",
        "strokeWidth": 2
      },
      {
        "kind": "circle",
        "cx": 270,
        "cy": 62,
        "r": 9,
        "fill": "#D97706"
      },
      {
        "kind": "label",
        "x": 270,
        "y": 20,
        "text_hi": "(1)",
        "text_en": "(1)",
        "fill": "#D97706",
        "fontSize": 13,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "circle",
        "cx": 270,
        "cy": 122,
        "r": 9,
        "fill": "#1E3A8A"
      },
      {
        "kind": "label",
        "x": 345,
        "y": 126,
        "text_hi": "(2)",
        "text_en": "(2)",
        "fill": "#1E3A8A",
        "fontSize": 13,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "circle",
        "cx": 270,
        "cy": 175,
        "r": 9,
        "fill": "#DC2626"
      },
      {
        "kind": "label",
        "x": 325,
        "y": 179,
        "text_hi": "(3)",
        "text_en": "(3)",
        "fill": "#DC2626",
        "fontSize": 13,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "circle",
        "cx": 270,
        "cy": 232,
        "r": 9,
        "fill": "#059669"
      },
      {
        "kind": "label",
        "x": 335,
        "y": 236,
        "text_hi": "(4)",
        "text_en": "(4)",
        "fill": "#059669",
        "fontSize": 13,
        "anchor": "middle",
        "bold": true
      }
    ]
  },
  "hotspots": [
    {
      "id": "h1",
      "x": 270,
      "y": 62,
      "label_code": "1",
      "answer_hi": "केरोसिन तेल (ऊपरी हल्की परत)",
      "answer_en": "Kerosene oil (lighter top layer)",
      "options_hi": [
        "केरोसिन तेल (ऊपरी हल्की परत)",
        "जल (निचली भारी परत)",
        "स्टॉप-कॉक (Stop-cock)",
        "संग्राहक बीकर"
      ],
      "options_en": [
        "Kerosene oil (lighter top layer)",
        "Water (denser bottom layer)",
        "Stop-cock valve",
        "Collecting beaker"
      ]
    },
    {
      "id": "h2",
      "x": 270,
      "y": 122,
      "label_code": "2",
      "answer_hi": "जल (निचली भारी परत)",
      "answer_en": "Water (denser bottom layer)",
      "options_hi": [
        "केरोसिन तेल (ऊपरी हल्की परत)",
        "जल (निचली भारी परत)",
        "स्टॉप-कॉक (Stop-cock)",
        "संग्राहक बीकर"
      ],
      "options_en": [
        "Kerosene oil (lighter top layer)",
        "Water (denser bottom layer)",
        "Stop-cock valve",
        "Collecting beaker"
      ]
    },
    {
      "id": "h3",
      "x": 270,
      "y": 175,
      "label_code": "3",
      "answer_hi": "स्टॉप-कॉक (Stop-cock)",
      "answer_en": "Stop-cock valve",
      "options_hi": [
        "केरोसिन तेल (ऊपरी हल्की परत)",
        "जल (निचली भारी परत)",
        "स्टॉप-कॉक (Stop-cock)",
        "संग्राहक बीकर"
      ],
      "options_en": [
        "Kerosene oil (lighter top layer)",
        "Water (denser bottom layer)",
        "Stop-cock valve",
        "Collecting beaker"
      ]
    },
    {
      "id": "h4",
      "x": 270,
      "y": 232,
      "label_code": "4",
      "answer_hi": "संग्राहक बीकर",
      "answer_en": "Collecting beaker",
      "options_hi": [
        "केरोसिन तेल (ऊपरी हल्की परत)",
        "जल (निचली भारी परत)",
        "स्टॉप-कॉक (Stop-cock)",
        "संग्राहक बीकर"
      ],
      "options_en": [
        "Kerosene oil (lighter top layer)",
        "Water (denser bottom layer)",
        "Stop-cock valve",
        "Collecting beaker"
      ]
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000029-0002-4000-8000-000000000005', 'bseb-9-sci', 'bseb-9-sci-ch2', 'Tyndall Effect Definition', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB Class 9',
    'टिंडल प्रभाव की सटीक परिभाषा बनाने के लिए शब्दों को सही क्रम में सजाएँ:',
    'Arrange the tokens in exact order to build the definition of the Tyndall effect:',
    NULL, NULL,
    'कोलाइड कणों द्वारा प्रकाश की किरण के प्रकीर्णन को टिंडल प्रभाव कहते हैं।', 'Scattering of a beam of light by colloidal particles is called the Tyndall effect.',
    'सही परिभाषा: "Scattering of a beam of light by colloidal particles is called Tyndall effect"।', 'Exact definition: "Scattering of a beam of light by colloidal particles is called Tyndall effect".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "टिंडल प्रभाव की परिभाषा बनाएँ",
  "prompt_en": "Build the definition of the Tyndall effect",
  "grammar_formula": "Phenomenon (Scattering of light) + Agent (by colloidal particles) + Term (Tyndall effect)",
  "tokens": [
    "Scattering",
    "of",
    "a",
    "beam",
    "of",
    "light",
    "by",
    "colloidal",
    "particles",
    "is",
    "called",
    "Tyndall",
    "effect"
  ],
  "distractors": [
    "Absorption",
    "true",
    "solution"
  ],
  "correct_sentence": "Scattering of a beam of light by colloidal particles is called Tyndall effect",
  "pronunciation_hi": "स्कैटरिंग ऑफ ए बीम ऑफ लाइट बाइ कोलाइडल पार्टिकल्स इज कॉल्ड टिंडल इफेक्ट"
}$json$::jsonb,
    true
  ),
  (
    '10000029-0002-4000-8000-000000000006', 'bseb-9-sci', 'bseb-9-sci-ch2', 'Dairy Centrifugation Lab', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB Class 9',
    'बिहार के डेयरी केंद्र में पूर्ण क्रीम दूध से क्रीम अलग करने की सही वैज्ञानिक विधि चुनें:',
    'Select the right scientific technique used in a Bihar dairy centre to separate cream from full-cream milk:',
    NULL, NULL,
    'दूध एक कोलाइड है जिसके कण फिल्टर पेपर से निकल जाते हैं, इसलिए तीव्र घूर्णन चाहिए।', 'Milk is a colloid whose droplets pass through filter paper, so rapid spinning is required.',
    'अपकेंद्रण (Centrifugation) में दूध को तेज गति से घुमाने पर भारी भाग नीचे और हल्की क्रीम ऊपर एकत्र हो जाती है।', 'In centrifugation, rapid spinning forces denser components downward while lighter cream collects on top.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "PROMPT_BUILDER",
  "scene_title_hi": "बिहार डेयरी मक्खन-पृथक्करण प्रयोगशाला",
  "scene_title_en": "Bihar Dairy Cream Separation Lab",
  "prompt_hi": "मीना ने देखा कि फिल्टर पेपर से छानने पर दूध से क्रीम अलग नहीं हुई। डेयरी मशीन किस सिद्धांत पर दूध से क्रीम तुरंत अलग कर देती है?",
  "prompt_en": "Meena noticed filter paper could not separate cream from milk. Which principle lets a dairy separator extract cream instantly?",
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "ऊर्ध्वपातन (Sublimation) — क्रीम को गैस बनाकर",
      "label_en": "Sublimation — turning cream into gas"
    },
    {
      "id": "c2",
      "icon": "PenTool",
      "label_hi": "अपकेंद्रण (Centrifugation) — तीव्र घूर्णन से घनत्व के आधार पर",
      "label_en": "Centrifugation — rapid spinning separating by density"
    },
    {
      "id": "c3",
      "icon": "Search",
      "label_hi": "क्रोमैटोग्राफी (Chromatography) — रंगों की घुलनशीलता से",
      "label_en": "Chromatography — separating dyes by solubility"
    },
    {
      "id": "c4",
      "icon": "Sparkles",
      "label_hi": "साधारण आसवन — दूध को उबालकर भाप बनाकर",
      "label_en": "Simple distillation — boiling milk into steam"
    }
  ],
  "correct_choice_id": "c2"
}$json$::jsonb,
    true
  ),
  (
    '10000029-0002-4000-8000-000000000007', 'bseb-9-sci', 'bseb-9-sci-ch2', 'Tyndall Effect', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'निम्नलिखित में से कौन टिंडल प्रभाव प्रदर्शित करेगा?',
    'Which of the following will exhibit the Tyndall effect?',
    $json$[{"key":"A","text_hi":"दूध","text_en":"Milk"},{"key":"B","text_hi":"नमक का जलीय विलयन","text_en":"Aqueous salt solution"},{"key":"C","text_hi":"कॉपर सल्फेट का विलयन","text_en":"Copper sulphate solution"},{"key":"D","text_hi":"चीनी का विलयन","text_en":"Sugar solution"}]$json$::jsonb, 'A',
    'इनमें से कौन एक कोलाइड (इमल्शन) है?', 'Which among these is a colloid (emulsion)?',
    'दूध एक कोलाइड है जिसके कण प्रकाश की किरण को प्रकीर्णित कर टिंडल प्रभाव दर्शाते हैं; शेष तीनों वास्तविक विलयन हैं।', 'Milk is a colloid whose particles scatter light to show the Tyndall effect; the other three are true solutions.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0002-4000-8000-000000000008', 'bseb-9-sci', 'bseb-9-sci-ch2', 'Liquid Non-metal', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'कमरे के तापमान पर द्रव अवस्था में पाया जाने वाला अधातु तत्व कौन-सा है?',
    'Which non-metal exists in the liquid state at room temperature?',
    $json$[{"key":"A","text_hi":"पारा ($Hg$)","text_en":"Mercury ($Hg$)"},{"key":"B","text_hi":"ब्रोमीन ($Br$)","text_en":"Bromine ($Br$)"},{"key":"C","text_hi":"आयोडीन ($I$)","text_en":"Iodine ($I$)"},{"key":"D","text_hi":"कार्बन ($C$)","text_en":"Carbon ($C$)"}]$json$::jsonb, 'B',
    'ध्यान दें: प्रश्न में द्रव धातु नहीं, बल्कि द्रव अधातु पूछा गया है।', 'Read carefully: the question asks for a liquid non-metal, not metal.',
    'ब्रोमीन ($Br$) कमरे के तापमान पर द्रव अधातु है, जबकि पारा ($Hg$) द्रव धातु है।', 'Bromine ($Br$) is the liquid non-metal at room temperature, whereas mercury ($Hg$) is the liquid metal.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0002-4000-8000-000000000009', 'bseb-9-sci', 'bseb-9-sci-ch2', 'Metalloid Identification', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'निम्नलिखित में से कौन एक उपधातु (Metalloid) है?',
    'Which of the following is a metalloid?',
    $json$[{"key":"A","text_hi":"सोडियम ($Na$)","text_en":"Sodium ($Na$)"},{"key":"B","text_hi":"ऑक्सीजन ($O_2$)","text_en":"Oxygen ($O_2$)"},{"key":"C","text_hi":"सिलिकॉन ($Si$)","text_en":"Silicon ($Si$)"},{"key":"D","text_hi":"ताँबा ($Cu$)","text_en":"Copper ($Cu$)"}]$json$::jsonb, 'C',
    'उपधातुओं के तीन प्रसिद्ध उदाहरण: बोरॉन, सिलिकॉन व जर्मेनियम।', 'Three classic metalloids are boron, silicon, and germanium.',
    'सिलिकॉन ($Si$) धातु व अधातु दोनों के मध्यवर्ती गुण दर्शाता है, अतः यह उपधातु है।', 'Silicon ($Si$) exhibits properties intermediate between metals and non-metals, making it a metalloid.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0002-4000-8000-000000000010', 'bseb-9-sci', 'bseb-9-sci-ch2', 'Chromatography Use', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    'काली स्याही में उपस्थित विभिन्न रंगों (डाई) को पृथक करने के लिए किस विधि का उपयोग होता है?',
    'Which technique is used to separate different dyes present in black ink?',
    $json$[{"key":"A","text_hi":"ऊर्ध्वपातन","text_en":"Sublimation"},{"key":"B","text_hi":"अपकेंद्रण","text_en":"Centrifugation"},{"key":"C","text_hi":"पृथक्करण कीप","text_en":"Separating funnel"},{"key":"D","text_hi":"क्रोमैटोग्राफी","text_en":"Chromatography"}]$json$::jsonb, 'D',
    'ग्रीक शब्द "Kroma" का अर्थ ही रंग होता है।', 'The Greek word "Kroma" itself means colour.',
    'क्रोमैटोग्राफी द्वारा एक ही विलायक में अलग-अलग घुलनशीलता वाले रंगों को फिल्टर पेपर पर पृथक किया जाता है।', 'Chromatography separates dyes having different solubilities in the same solvent on filter paper.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0002-4000-8000-000000000011', 'bseb-9-sci', 'bseb-9-sci-ch2', 'Concentration Numerical', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    '$40\text{ g}$ साधारण नमक को $320\text{ g}$ जल में घोलने पर विलयन की द्रव्यमान प्रतिशत सांद्रता कितनी होगी?',
    'When $40\text{ g}$ of common salt is dissolved in $320\text{ g}$ of water, the mass percentage concentration is:',
    $json$[{"key":"A","text_hi":"$11.1\\%$","text_en":"$11.1\\%$"},{"key":"B","text_hi":"$12.5\\%$","text_en":"$12.5\\%$"},{"key":"C","text_hi":"$8.0\\%$","text_en":"$8.0\\%$"},{"key":"D","text_hi":"$15.0\\%$","text_en":"$15.0\\%$"}]$json$::jsonb, 'A',
    'पहले कुल विलयन का द्रव्यमान $= 40 + 320 = 360\text{ g}$ निकालें।', 'First find total mass of solution $= 40 + 320 = 360\text{ g}$.',
    '$\text{Mass \%} = \frac{40}{40 + 320} \times 100 = \frac{40}{360} \times 100 = 11.1\%$।', '$\text{Mass \%} = \frac{40}{40 + 320} \times 100 = \frac{40}{360} \times 100 = 11.1\%$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0002-4000-8000-000000000012', 'bseb-9-sci', 'bseb-9-sci-ch2', 'Alloy Classification', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    'पीतल (Brass) किस प्रकार का पदार्थ है?',
    'Brass is classified as which type of matter?',
    $json$[{"key":"A","text_hi":"रासायनिक यौगिक","text_en":"Chemical compound"},{"key":"B","text_hi":"समांगी मिश्रण (ठोस विलयन)","text_en":"Homogeneous mixture (solid solution)"},{"key":"C","text_hi":"विषमांगी निलंबन","text_en":"Heterogeneous suspension"},{"key":"D","text_hi":"शुद्ध तत्व","text_en":"Pure element"}]$json$::jsonb, 'B',
    'पीतल ताँबे (70%) और जिंक (30%) की मिश्रधातु है।', 'Brass is an alloy of copper (70%) and zinc (30%).',
    'मिश्रधातुएँ दो या अधिक धातुओं का समांगी मिश्रण (ठोस विलयन) होती हैं।', 'Alloys are homogeneous mixtures (solid solutions) of metals.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0002-4000-8000-000000000013', 'bseb-9-sci', 'bseb-9-sci-ch2', 'Fractional Distillation', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'जब दो घुलनशील द्रवों के क्वथनांक में अंतर $25\text{ K}$ से कम हो, तो उन्हें अलग करने के लिए कौन-सी विधि अपनाई जाती है?',
    'When the boiling point difference between two miscible liquids is less than $25\text{ K}$, which method is used?',
    $json$[{"key":"A","text_hi":"साधारण आसवन","text_en":"Simple distillation"},{"key":"B","text_hi":"पृथक्करण कीप","text_en":"Separating funnel"},{"key":"C","text_hi":"प्रभाजी आसवन (Fractional Distillation)","text_en":"Fractional distillation"},{"key":"D","text_hi":"वाष्पीकरण","text_en":"Evaporation"}]$json$::jsonb, 'C',
    'इसमें आसवन फ्लास्क और संघनक के बीच शीशे के गुटकों वाला एक स्तंभ लगाया जाता है।', 'A glass-bead column is fitted between the distillation flask and condenser.',
    '$25\text{ K}$ से कम क्वथनांक अंतर वाले घुलनशील द्रवों (तथा वायु के घटकों) को प्रभाजी आसवन से पृथक किया जाता है।', 'Miscible liquids with boiling point differences under $25\text{ K}$ (and air components) require fractional distillation.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0002-4000-8000-000000000014', 'bseb-9-sci', 'bseb-9-sci-ch2', 'Chemical Change', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'निम्नलिखित में से कौन-सा एक रासायनिक परिवर्तन है?',
    'Which of the following is a chemical change?',
    $json$[{"key":"A","text_hi":"मक्खन का बर्तन में पिघलना","text_en":"Melting of butter in a pan"},{"key":"B","text_hi":"जल का उबलकर वाष्प बनना","text_en":"Boiling of water to form steam"},{"key":"C","text_hi":"साधारण नमक का जल में घुलना","text_en":"Dissolving common salt in water"},{"key":"D","text_hi":"लोहे की अलमारी में जंग लगना","text_en":"Rusting of an iron almirah"}]$json$::jsonb, 'D',
    'किस प्रक्रिया में नए रासायनिक गुणों वाला नया पदार्थ बनता है?', 'In which process is a brand-new chemical substance formed?',
    'जंग लगने में लोहा ऑक्सीजन व नमी से अभिक्रिया कर नया पदार्थ आयरन ऑक्साइड बनाता है; शेष तीनों भौतिक परिवर्तन हैं।', 'Rusting converts iron into a new compound (hydrated iron oxide); the other three are purely physical changes.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0002-4000-8000-000000000015', 'bseb-9-sci', 'bseb-9-sci-ch2', 'Tincture of Iodine', 'EXAM_ONLY', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'टिंक्चर आयोडीन के विलयन में विलेय और विलायक क्रमशः क्या होते हैं?',
    'In tincture of iodine, the solute and solvent are respectively:',
    $json$[{"key":"A","text_hi":"आयोडीन (विलेय) और अल्कोहल (विलायक)","text_en":"Iodine (solute) and alcohol (solvent)"},{"key":"B","text_hi":"अल्कोहल (विलेय) और जल (विलायक)","text_en":"Alcohol (solute) and water (solvent)"},{"key":"C","text_hi":"आयोडीन (विलेय) और जल (विलायक)","text_en":"Iodine (solute) and water (solvent)"},{"key":"D","text_hi":"अल्कोहल (विलेय) और आयोडीन (विलायक)","text_en":"Alcohol (solute) and iodine (solvent)"}]$json$::jsonb, 'A',
    'ठोस आयोडीन को किस द्रव में घोलकर एंटीसेप्टिक टिंक्चर बनाया जाता है?', 'Solid iodine is dissolved in which liquid to make antiseptic tincture?',
    'टिंक्चर आयोडीन में ठोस आयोडीन विलेय है और द्रव अल्कोहल विलायक है।', 'Tincture of iodine has solid iodine as the solute and liquid alcohol as the solvent.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0002-4000-8000-000000000016', 'bseb-9-sci', 'bseb-9-sci-ch2', 'Colloid Particle Size', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Class 9',
    'वास्तविक विलयन के कणों का व्यास सामान्यतः कितना होता है?',
    'The diameter of particles in a true solution is typically:',
    $json$[{"key":"A","text_hi":"$1000\\text{ nm}$ से अधिक","text_en":"Greater than $1000\\text{ nm}$"},{"key":"B","text_hi":"$1\\text{ nm}$ ($10^{-9}\\text{ m}$) से कम","text_en":"Less than $1\\text{ nm}$ ($10^{-9}\\text{ m}$)"},{"key":"C","text_hi":"$10\\text{ nm}$ से $100\\text{ nm}$ के बीच","text_en":"Between $10\\text{ nm}$ and $100\\text{ nm}$"},{"key":"D","text_hi":"$1\\text{ mm}$ के बराबर","text_en":"Equal to $1\\text{ mm}$"}]$json$::jsonb, 'B',
    'इसी अति सूक्ष्म आकार के कारण वास्तविक विलयन प्रकाश का प्रकीर्णन नहीं करते।', 'This ultra-tiny size is why true solutions do not scatter light.',
    'वास्तविक विलयन के कण $1\text{ nm}$ ($10^{-9}\text{ m}$) से भी छोटे होते हैं, इसलिए नंगी आँखों से नहीं दिखते और टिंडल प्रभाव नहीं दिखाते।', 'True solution particles are smaller than $1\text{ nm}$ ($10^{-9}\text{ m}$), invisible to the eye and too small to scatter light.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0002-4000-8000-000000000017', 'bseb-9-sci', 'bseb-9-sci-ch2', 'Air Fractional Distillation', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Class 9',
    'द्रवित वायु के प्रभाजी आसवन में सबसे पहले कौन-सी गैस वाष्पित होकर अलग होती है?',
    'In fractional distillation of liquid air, which gas vaporises and separates out first?',
    $json$[{"key":"A","text_hi":"ऑक्सीजन ($-183^\\circ\\text{C}$)","text_en":"Oxygen ($-183^\\circ\\text{C}$)"},{"key":"B","text_hi":"आर्गन ($-186^\\circ\\text{C}$)","text_en":"Argon ($-186^\\circ\\text{C}$)"},{"key":"C","text_hi":"नाइट्रोजन ($-196^\\circ\\text{C}$)","text_en":"Nitrogen ($-196^\\circ\\text{C}$)"},{"key":"D","text_hi":"कार्बन डाइऑक्साइड","text_en":"Carbon dioxide"}]$json$::jsonb, 'C',
    'जिसका क्वथनांक सबसे कम (सबसे अधिक ऋणात्मक) होगा, वह सबसे पहले उबलेगी।', 'The gas with the lowest boiling point boils off first.',
    'नाइट्रोजन का क्वथनांक $-196^\circ\text{C}$ सबसे कम है, अतः यह सबसे पहले अलग होती है।', 'Nitrogen has the lowest boiling point ($-196^\circ\text{C}$), so it separates out first.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0002-4000-8000-000000000018', 'bseb-9-sci', 'bseb-9-sci-ch2', 'Pure Substance Test', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'अशुद्ध कॉपर सल्फेट ($CuSO_4$) के नमूने से शुद्ध क्रिस्टल प्राप्त करने की सर्वोत्तम विधि कौन-सी है?',
    'Which is the best method to obtain pure crystals from an impure sample of copper sulphate ($CuSO_4$)?',
    $json$[{"key":"A","text_hi":"ऊर्ध्वपातन","text_en":"Sublimation"},{"key":"B","text_hi":"अपकेंद्रण","text_en":"Centrifugation"},{"key":"C","text_hi":"पृथक्करण कीप","text_en":"Separating funnel"},{"key":"D","text_hi":"क्रिस्टलीकरण (Crystallisation)","text_en":"Crystallisation"}]$json$::jsonb, 'D',
    'यह विधि ठोस को झुलसने से बचाती है और घुलनशील अशुद्धियाँ दूर करती है।', 'This method avoids charring and leaves soluble impurities behind.',
    'क्रिस्टलीकरण द्वारा अशुद्ध कॉपर सल्फेट या समुद्री नमक से उच्च शुद्धता वाले क्रिस्टल प्राप्त किए जाते हैं।', 'Crystallisation yields high-purity crystals from impure copper sulphate or sea salt.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0002-4000-8000-000000000019', 'bseb-9-sci', 'bseb-9-sci-ch2', 'Tyndall Effect & Colloids', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB Class 9',
    'टिंडल प्रभाव (Tyndall Effect) क्या है? इसके दो दैनिक जीवन के उदाहरण लिखें।',
    'What is the Tyndall Effect? Give two everyday examples.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    '1. **टिंडल प्रभाव:** जब प्रकाश की किरण किसी कोलाइडी विलयन से गुजरती है, तो कोलाइड के कण प्रकाश का प्रकीर्णन (Scattering) कर देते हैं जिससे प्रकाश का मार्ग स्पष्ट दिखाई देने लगता है। इसे टिंडल प्रभाव कहते हैं।
2. **दो उदाहरण:** (क) बंद कमरे के छोटे छिद्र से आती धूप की किरण में धूल व धुएँ के कणों का चमकना। (ख) घने जंगल के आच्छादन से गुजरती सूर्य की किरणों में कोहरे की सूक्ष्म बूँदों द्वारा प्रकाश का प्रकीर्णन।', '1. **Tyndall Effect:** The scattering of a beam of light by colloidal particles, making the path of light visible, is called the Tyndall effect.
2. **Two Examples:** (a) A beam of sunlight entering a dark room through a small hole illuminating dust/smoke particles. (b) Sunlight passing through a dense forest canopy where tiny mist droplets scatter light.',
    $json$[{"cue_hi":"कोलाइड कण + प्रकाश प्रकीर्णन = दृश्य मार्ग","cue_en":"Colloidal particles + light scattering = visible path"},{"cue_hi":"उदाहरण: रोशनदान की धूप, घने जंगल का कोहरा","cue_en":"Examples: Ventilator sunbeam, dense forest mist"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"कोलाइडी कणों द्वारा प्रकाश प्रकीर्णन की सटीक परिभाषा","criterion_en":"Accurate definition of light scattering by colloidal particles"},{"step_no":2,"marks":1,"criterion_hi":"कोई दो प्रामाणिक दैनिक जीवन के उदाहरण","criterion_en":"Any two authentic everyday examples"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0002-4000-8000-000000000020', 'bseb-9-sci', 'bseb-9-sci-ch2', 'Solution Colloid Suspension & Numerical', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB Class 9',
    '(क) वास्तविक विलयन, कोलाइड और निलंबन में 4 प्रमुख अंतर लिखें। (ख) यदि $36\text{ g}$ सोडियम क्लोराइड को $100\text{ g}$ जल में घोला जाए तो विलयन की सांद्रता ज्ञात करें।',
    '(a) Write 4 major differences among a true solution, a colloid, and a suspension. (b) Find the concentration when $36\text{ g}$ of sodium chloride is dissolved in $100\text{ g}$ of water.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    '### (क) वास्तविक विलयन, कोलाइड व निलंबन में अंतर
1. **प्रकृति:** विलयन समांगी है; कोलाइड व निलंबन विषमांगी हैं।
2. **कण का आकार:** विलयन $< 1\text{ nm}$, कोलाइड $1\text{ nm}$ से $1000\text{ nm}$, निलंबन $> 1000\text{ nm}$।
3. **टिंडल प्रभाव:** विलयन नहीं दिखाता; कोलाइड स्पष्ट दिखाता है; निलंबन कण बैठने तक दिखाता है।
4. **स्थायित्व व छानना:** विलयन व कोलाइड स्थायी हैं (फिल्टर पेपर से अलग नहीं होते; कोलाइड अपकेंद्रण से अलग होता है); निलंबन अस्थायी है और छानने से अलग हो जाता है।

### (ख) सांद्रता का संख्यात्मक हल
- विलेय ($NaCl$) का द्रव्यमान $= 36\text{ g}$
- विलायक (जल) का द्रव्यमान $= 100\text{ g}$
- विलयन का कुल द्रव्यमान $= 36 + 100 = 136\text{ g}$
$$\text{Mass \%} = \frac{36}{136} \times 100 = 26.47\%$$', '### (a) Differences Among True Solution, Colloid, and Suspension
1. **Nature:** True solution is homogeneous; colloid and suspension are heterogeneous.
2. **Particle Size:** Solution $< 1\text{ nm}$, colloid $1\text{ nm}$–$1000\text{ nm}$, suspension $> 1000\text{ nm}$.
3. **Tyndall Effect:** Absent in solution; clear in colloid; shown in suspension until particles settle.
4. **Stability & Filtration:** Solution and colloid are stable (unfilterable; colloid separates via centrifugation); suspension settles on standing and can be filtered.

### (b) Concentration Numerical
- Mass of solute ($NaCl$) $= 36\text{ g}$
- Mass of solvent (water) $= 100\text{ g}$
- Total mass of solution $= 36 + 100 = 136\text{ g}$
$$\text{Mass \%} = \frac{36}{136} \times 100 = 26.47\%$$',
    $json$[{"cue_hi":"4 तुलना बिंदु: प्रकृति, आकार, टिंडल प्रभाव, स्थायित्व/छानना","cue_en":"4 points: Nature, Size, Tyndall, Stability/Filtration"},{"cue_hi":"विलयन का द्रव्यमान = 36 + 100 = 136 g","cue_en":"Solution mass = 36 + 100 = 136 g"},{"cue_hi":"उत्तर = (36 / 136) × 100 = 26.47%","cue_en":"Answer = (36 / 136) × 100 = 26.47%"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1.5,"criterion_hi":"प्रकृति एवं कण आकार का सटीक अंतर","criterion_en":"Accurate comparison of nature and particle size"},{"step_no":2,"marks":1.5,"criterion_hi":"टिंडल प्रभाव, स्थायित्व व निस्यंदन का सटीक अंतर","criterion_en":"Accurate comparison of Tyndall effect, stability, and filtration"},{"step_no":3,"marks":1,"criterion_hi":"विलयन का कुल द्रव्यमान (136 g) व सही सूत्र लेखन","criterion_en":"Total solution mass (136 g) and correct formula"},{"step_no":4,"marks":1,"criterion_hi":"सही अंतिम गणना 26.47%","criterion_en":"Correct final answer 26.47%"}]$json$::jsonb,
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
-- CHAPTER 3: BSEB-9-SCI-CH3 — Atoms and Molecules
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-9-sci-ch3',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: परमाणु एवं अणु",
  "title_en": "30-Second Mindmap: Atoms and Molecules",
  "read_time_seconds": 30,
  "central_node": {
    "id": "sci9-3-root",
    "label_hi": "परमाणु एवं अणु",
    "label_en": "Atoms & Molecules",
    "subtitle_hi": "संयोजन नियम · रासायनिक सूत्र · मोल अवधारणा (6.022 × 10²³)",
    "subtitle_en": "Combination Laws · Chemical Formulas · Mole Concept (6.022 × 10²³)"
  },
  "branches": [
    {
      "id": "sci9-3-b1",
      "label_hi": "1. रासायनिक संयोजन नियम व डाल्टन",
      "label_en": "1. Combination Laws & Dalton",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "sci9-3-b1-1",
          "label_hi": "द्रव्यमान संरक्षण (लवाइजिए)",
          "label_en": "Conservation of Mass (Lavoisier)",
          "detail_hi": "अभिक्रिया में कुल अभिकारक द्रव्यमान = कुल उत्पाद द्रव्यमान।",
          "detail_en": "Total mass of reactants equals total mass of products."
        },
        {
          "id": "sci9-3-b1-2",
          "label_hi": "स्थिर अनुपात (प्राउस्ट) व डाल्टन",
          "label_en": "Constant Proportions & Dalton",
          "detail_hi": "H₂O में H:O = 1:8 सदैव निश्चित; डाल्टन (1808) का अविभाज्य परमाणु सिद्धांत।",
          "detail_en": "In H₂O, H:O is always 1:8 by mass; Dalton (1808) atomic theory."
        }
      ]
    },
    {
      "id": "sci9-3-b2",
      "label_hi": "2. परमाणु प्रतीक, द्रव्यमान व परमाणुकता",
      "label_en": "2. Symbols, Atomic Mass & Atomicity",
      "color": "#059669",
      "children": [
        {
          "id": "sci9-3-b2-1",
          "label_hi": "IUPAC लैटिन प्रतीक व C-12 मानक",
          "label_en": "IUPAC Latin Symbols & C-12 Scale",
          "detail_hi": "Na (Natrium), K (Kalium), Fe (Ferrum), Au (Aurum); 1 u = 1/12 C-12 द्रव्यमान।",
          "detail_en": "Na (Natrium), K (Kalium), Fe (Ferrum), Au (Aurum); 1 u = 1/12 mass of C-12."
        },
        {
          "id": "sci9-3-b2-2",
          "label_hi": "परमाणुकता (Atomicity)",
          "label_en": "Atomicity of Molecules",
          "detail_hi": "Ar (1), O₂ (2), O₃ (3), P₄ (4), S₈ (बहुपरमाणुक 8)।",
          "detail_en": "Ar (1), O₂ (2), O₃ (3), P₄ (4), S₈ (polyatomic 8)."
        }
      ]
    },
    {
      "id": "sci9-3-b3",
      "label_hi": "3. आयन व रासायनिक सूत्र लेखन",
      "label_en": "3. Ions & Criss-Cross Formulas",
      "color": "#D97706",
      "children": [
        {
          "id": "sci9-3-b3-1",
          "label_hi": "धनायन (+) व ऋणायन (-)",
          "label_en": "Cations (+) & Anions (-)",
          "detail_hi": "Na⁺, Ca²⁺, Al³⁺, NH₄⁺ तथा Cl⁻, O²⁻, SO₄²⁻, CO₃²⁻, OH⁻।",
          "detail_en": "Na⁺, Ca²⁺, Al³⁺, NH₄⁺ and Cl⁻, O²⁻, SO₄²⁻, CO₃²⁻, OH⁻."
        },
        {
          "id": "sci9-3-b3-2",
          "label_hi": "क्रिस-क्रॉस संयोजकता विधि",
          "label_en": "Criss-Cross Valency Method",
          "detail_hi": "Al³⁺ + SO₄²⁻ → Al₂(SO₄)₃; Ca²⁺ + OH⁻ → Ca(OH)₂।",
          "detail_en": "Al³⁺ + SO₄²⁻ → Al₂(SO₄)₃; Ca²⁺ + OH⁻ → Ca(OH)₂."
        }
      ]
    },
    {
      "id": "sci9-3-b4",
      "label_hi": "4. मोल अवधारणा (Mole Concept)",
      "label_en": "4. Mole Concept",
      "color": "#7C3AED",
      "formula_latex": "n = \\frac{m}{M} = \\frac{N}{N_A}",
      "children": [
        {
          "id": "sci9-3-b4-1",
          "label_hi": "आवोगाद्रो स्थिरांक (N_A)",
          "label_en": "Avogadro Constant (N_A)",
          "detail_hi": "1 मोल = 6.022 × 10²³ कण (परमाणु, अणु या आयन)।",
          "detail_en": "1 mole = 6.022 × 10²³ particles (atoms, molecules, or ions)."
        },
        {
          "id": "sci9-3-b4-2",
          "label_hi": "मोलर द्रव्यमान (M)",
          "label_en": "Molar Mass (M)",
          "detail_hi": "1 मोल पदार्थ का ग्राम में द्रव्यमान (जैसे H₂O = 18 g, CO₂ = 44 g)।",
          "detail_en": "Mass of 1 mole in grams (e.g., H₂O = 18 g, CO₂ = 44 g)."
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "sci9-3-sec1-laws-dalton",
    "order": 1,
    "heading_hi": "1. रासायनिक संयोजन के दो नियम और डाल्टन का परमाणु सिद्धांत",
    "heading_en": "1. Laws of Chemical Combination & Dalton’s Atomic Theory",
    "analogy_hi": "लगभग 500 ईसा पूर्व भारतीय दार्शनिक **महर्षि कणाद** ने कहा था कि यदि पदार्थ को तोड़ते जाएँ तो एक ऐसी सूक्ष्मतम सीमा आएगी जिसे और नहीं तोड़ा जा सकेगा — उन्होंने इसे **परमाणु** नाम दिया! ठीक वैसे ही जैसे बिहार के किसी भी जिले का शुद्ध जल हो (गंगा का जल या कुएँ का जल), उसमें हाइड्रोजन और ऑक्सीजन का द्रव्यमान अनुपात सदैव $1:8$ ही रहता है।",
    "analogy_en": "Around 500 BC, Indian philosopher **Maharishi Kanad** proposed that repeatedly dividing matter reaches an ultimate indivisible particle called **Parmanu**! Just like pure water from any Bihar river or well always has hydrogen and oxygen in the exact mass ratio $1:8$, every compound obeys fixed laws.",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "रासायनिक संयोजन के दो मूल नियम और डाल्टन सिद्धांत का संबंध",
      "title_en": "Two Laws of Chemical Combination & Dalton’s Atomic Theory",
      "caption_hi": "लवाइजिए और प्राउस्ट के प्रायोगिक नियमों की सैद्धांतिक व्याख्या जॉन डाल्टन (1808) ने की।",
      "caption_en": "John Dalton (1808) provided the theoretical explanation for Lavoisier’s and Proust’s laws.",
      "direction": "LR",
      "steps": [
        {
          "id": "l1",
          "label_hi": "1. द्रव्यमान संरक्षण नियम",
          "label_en": "1. Conservation of Mass",
          "detail_hi": "लवाइजिए: द्रव्यमान न सृजित होता है न नष्ट",
          "detail_en": "Lavoisier: Mass neither created nor destroyed",
          "accent": "indigo"
        },
        {
          "id": "l2",
          "label_hi": "2. स्थिर अनुपात नियम",
          "label_en": "2. Constant Proportions",
          "detail_hi": "प्राउस्ट: यौगिक में तत्व निश्चित द्रव्यमान अनुपात में (H₂O = 1:8)",
          "detail_en": "Proust: Fixed mass ratio in a compound (H₂O = 1:8)",
          "accent": "emerald"
        },
        {
          "id": "l3",
          "label_hi": "3. डाल्टन परमाणु सिद्धांत",
          "label_en": "3. Dalton’s Atomic Theory",
          "detail_hi": "अविभाज्य सूक्ष्म परमाणु पूर्ण संख्या अनुपात में जुड़ते हैं",
          "detail_en": "Indivisible atoms combine in simple whole-number ratios",
          "accent": "amber"
        }
      ],
      "edges": [
        {
          "from": "l1",
          "to": "l3",
          "label_hi": "अभिक्रिया में परमाणु नष्ट नहीं",
          "label_en": "Atoms not destroyed"
        },
        {
          "from": "l2",
          "to": "l3",
          "label_hi": "निश्चित परमाणु संख्या अनुपात",
          "label_en": "Fixed atom ratios"
        }
      ]
    },
    "concept_md_hi": "### रासायनिक संयोजन के 2 आधारभूत नियम\n1. **द्रव्यमान संरक्षण का नियम (Law of Conservation of Mass — एंतोनी लवाइजिए, 1774):**\n   - किसी रासायनिक अभिक्रिया में द्रव्यमान का न तो सृजन किया जा सकता है और न ही विनाश।\n   - **उदाहरण:** $5.3\\text{ g}$ सोडियम कार्बोनेट $+ 6.0\\text{ g}$ एथेनॉइक अम्ल $\\rightarrow 2.2\\text{ g } CO_2 + 0.9\\text{ g } H_2O + 8.2\\text{ g}$ सोडियम एथेनॉएट। दोनों ओर कुल द्रव्यमान $= 11.3\\text{ g}$!\n2. **स्थिर अनुपात का नियम (Law of Constant Proportions — जोसेफ प्राउस्ट):**\n   - किसी भी यौगिक में तत्व सदैव एक **निश्चित द्रव्यमान अनुपात** में विद्यमान होते हैं, चाहे उसका स्रोत कोई भी हो।\n   - **उदाहरण:** जल ($H_2O$) में $H : O = 2 : 16 = 1 : 8$। अमोनिया ($NH_3$) में $N : H = 14 : 3$। $CO_2$ में $C : O = 12 : 32 = 3 : 8$।\n\n### डाल्टन के परमाणु सिद्धांत (1808) की 6 अभिधारणाएँ\n1. सभी द्रव्य **परमाणुओं** से निर्मित होते हैं जो रासायनिक अभिक्रिया में भाग लेते हैं।\n2. परमाणु **अविभाज्य सूक्ष्मतम कण** हैं जो अभिक्रिया में न सृजित होते हैं न नष्ट (द्रव्यमान संरक्षण की व्याख्या)।\n3. दिए गए तत्व के सभी परमाणुओं का द्रव्यमान एवं रासायनिक गुणधर्म समान होते हैं।\n4. भिन्न-भिन्न तत्वों के परमाणुओं के द्रव्यमान एवं गुणधर्म भिन्न होते हैं।\n5. भिन्न-भिन्न तत्वों के परमाणु परस्पर **छोटी पूर्ण संख्या के अनुपात** में संयोग कर यौगिक निर्मित करते हैं।\n6. किसी भी यौगिक में परमाणुओं की सापेक्ष संख्या एवं प्रकार निश्चित होते हैं (स्थिर अनुपात की व्याख्या)।",
    "concept_md_en": "### Two Fundamental Laws of Chemical Combination\n1. **Law of Conservation of Mass (Antoine Lavoisier, 1774):**\n   - Mass can neither be created nor destroyed in a chemical reaction.\n   - **Example:** $5.3\\text{ g } Na_2CO_3 + 6.0\\text{ g}$ ethanoic acid $\\rightarrow 2.2\\text{ g } CO_2 + 0.9\\text{ g } H_2O + 8.2\\text{ g}$ sodium ethanoate. Total mass on both sides $= 11.3\\text{ g}$!\n2. **Law of Constant Proportions (Joseph Proust):**\n   - In any chemical compound, elements are always present in **definite proportions by mass**, regardless of source.\n   - **Examples:** In $H_2O$, $H : O = 2 : 16 = 1 : 8$. In $NH_3$, $N : H = 14 : 3$. In $CO_2$, $C : O = 12 : 32 = 3 : 8$.\n\n### 6 Postulates of Dalton’s Atomic Theory (1808)\n1. All matter is made of tiny particles called **atoms** that participate in reactions.\n2. Atoms are **indivisible particles** that cannot be created or destroyed in a reaction (explains Conservation of Mass).\n3. Atoms of a given element are identical in mass and chemical properties.\n4. Atoms of different elements have different masses and chemical properties.\n5. Atoms combine in ratios of **small whole numbers** to form compounds.\n6. The relative number and kinds of atoms are constant in a given compound (explains Constant Proportions).",
    "exam_tip_hi": "BSEB कक्षा 9 का सीधा प्रश्न: \"डाल्टन के परमाणु सिद्धांत का कौन-सा अभिगृहीत स्थिर अनुपात के नियम की व्याख्या करता है?\" उत्तर: **अभिगृहीत 6 — किसी भी यौगिक में परमाणुओं की सापेक्ष संख्या एवं प्रकार निश्चित होते हैं।**",
    "exam_tip_en": "Direct BSEB Class 9 question: \"Which postulate of Dalton explains the Law of Constant Proportions?\" Answer: **The relative number and kinds of atoms are constant in a given compound.**",
    "glossary_terms": [
      {
        "term_hi": "परमाणु (Atom)",
        "term_en": "Atom",
        "pronunciation_hi": "एटम",
        "definition_hi": "किसी तत्व का सूक्ष्मतम कण जो रासायनिक अभिक्रिया में भाग लेता है (त्रिज्या लगभग 10⁻¹⁰ m)।",
        "definition_en": "Smallest building block of an element participating in chemical reactions (radius ~10⁻¹⁰ m)."
      },
      {
        "term_hi": "द्रव्यमान संरक्षण नियम",
        "term_en": "Law of Conservation of Mass",
        "pronunciation_hi": "लॉ ऑफ कंजर्वेशन ऑफ मास",
        "definition_hi": "रासायनिक अभिक्रिया में कुल अभिकारक द्रव्यमान सदैव कुल उत्पाद द्रव्यमान के बराबर होता है।",
        "definition_en": "Total mass of reactants always equals total mass of products in a chemical reaction."
      },
      {
        "term_hi": "स्थिर अनुपात नियम",
        "term_en": "Law of Constant Proportions",
        "pronunciation_hi": "लॉ ऑफ कॉन्स्टैंट प्रोपोर्शंस",
        "definition_hi": "किसी शुद्ध यौगिक में तत्व सदैव निश्चित द्रव्यमान अनुपात में संयोजित रहते हैं।",
        "definition_en": "Elements in a pure compound always combine in a fixed proportion by mass."
      }
    ],
    "quick_check": {
      "q_hi": "यदि 3 g कार्बन 8 g ऑक्सीजन में जलकर 11 g CO₂ बनाता है, तो 3 g कार्बन को 50 g ऑक्सीजन में जलाने पर कितनी CO₂ बनेगी?",
      "q_en": "If 3 g carbon burns in 8 g oxygen to form 11 g CO₂, how much CO₂ forms when 3 g carbon burns in 50 g oxygen?",
      "answer_hi": "स्थिर अनुपात के नियम से केवल 11 g CO₂ बनेगी (क्योंकि 3 g कार्बन केवल 8 g ऑक्सीजन से क्रिया करेगा; शेष 42 g ऑक्सीजन अप्रयुक्त रहेगी)।",
      "answer_en": "By the Law of Constant Proportions, only 11 g CO₂ will form (3 g C reacts only with 8 g O₂; 42 g O₂ remains unreacted)."
    }
  },
  {
    "id": "sci9-3-sec2-symbols-mass-atomicity",
    "order": 2,
    "heading_hi": "2. तत्वों के आधुनिक प्रतीक (IUPAC), परमाणु द्रव्यमान और अणु की परमाणुकता",
    "heading_en": "2. IUPAC Symbols, Atomic Mass (u) & Atomicity of Molecules",
    "analogy_hi": "जिस प्रकार बाजार में तरबूज को 12 बराबर फाँकों में काटकर हर फल का वजन \"एक फाँक\" के सापेक्ष तौला जाए, उसी प्रकार 1961 में IUPAC ने **कार्बन-12 समस्थानिक के 1/12वें भाग** को $1\\text{ u}$ (एकीकृत परमाणु द्रव्यमान मात्रक) का मानक चुना!",
    "analogy_en": "Just like cutting a watermelon into 12 equal slices and weighing other fruits relative to 1 slice, IUPAC (1961) adopted **1/12th the mass of a Carbon-12 atom** as the standard unit $1\\text{ u}$ (unified atomic mass unit)!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "प्रमुख तत्वों के लैटिन प्रतीक, परमाणु द्रव्यमान और परमाणुकता",
      "title_en": "Key Latin IUPAC Symbols, Atomic Masses & Atomicity",
      "caption_hi": "पहला अक्षर सदैव Capital और दूसरा अक्षर सदैव small लिखा जाता है (जैसे Co = कोबाल्ट, CO = कार्बन मोनोऑक्साइड)।",
      "caption_en": "First letter is always uppercase and second lowercase (e.g., Co = Cobalt, CO = Carbon monoxide).",
      "headers_hi": [
        "तत्व",
        "प्रतीक (लैटिन नाम)",
        "परमाणु द्रव्यमान (u)",
        "प्रमुख अणु व परमाणुकता"
      ],
      "headers_en": [
        "Element",
        "Symbol (Latin Origin)",
        "Atomic Mass (u)",
        "Molecule & Atomicity"
      ],
      "rows": [
        {
          "cells_hi": [
            "सोडियम",
            "Na (Natrium)",
            "23 u",
            "धातु (एकपरमाणुक)"
          ],
          "cells_en": [
            "Sodium",
            "Na (Natrium)",
            "23 u",
            "Metal (Monoatomic)"
          ]
        },
        {
          "cells_hi": [
            "पोटैशियम",
            "K (Kalium)",
            "39 u",
            "धातु (एकपरमाणुक)"
          ],
          "cells_en": [
            "Potassium",
            "K (Kalium)",
            "39 u",
            "Metal (Monoatomic)"
          ]
        },
        {
          "cells_hi": [
            "लोहा (आयरन)",
            "Fe (Ferrum)",
            "56 u",
            "धातु (एकपरमाणुक)"
          ],
          "cells_en": [
            "Iron",
            "Fe (Ferrum)",
            "56 u",
            "Metal (Monoatomic)"
          ]
        },
        {
          "cells_hi": [
            "ऑक्सीजन / ओजोन",
            "O (Oxygen)",
            "16 u",
            "O₂ (द्विपरमाणुक 2), O₃ (त्रिपरमाणुक 3)"
          ],
          "cells_en": [
            "Oxygen / Ozone",
            "O (Oxygen)",
            "16 u",
            "O₂ (Diatomic 2), O₃ (Triatomic 3)"
          ]
        },
        {
          "cells_hi": [
            "फॉस्फोरस",
            "P (Phosphorus)",
            "31 u",
            "P₄ (चतुष्परमाणुक 4)"
          ],
          "cells_en": [
            "Phosphorus",
            "P (Phosphorus)",
            "31 u",
            "P₄ (Tetra-atomic 4)"
          ]
        },
        {
          "cells_hi": [
            "सल्फर (गंधक)",
            "S (Sulphur)",
            "32 u",
            "S₈ (बहुपरमाणुक 8)"
          ],
          "cells_en": [
            "Sulphur",
            "S (Sulphur)",
            "32 u",
            "S₈ (Polyatomic 8)"
          ]
        }
      ]
    },
    "concept_md_hi": "### आधुनिक IUPAC प्रतीक नियम (बर्जीलियस प्रणाली)\n- प्रत्येक तत्व के प्रतीक का पहला अक्षर **बड़े अक्षर (Uppercase)** और दूसरा अक्षर **छोटे अक्षर (Lowercase)** में लिखा जाता है — जैसे हाइड्रोजन ($H$), एल्युमीनियम ($Al$), क्लोरीन ($Cl$)।\n- लैटिन/जर्मन नामों से बने महत्वपूर्ण प्रतीक (BSEB OMR के पसंदीदा): **$Na$** (Natrium — सोडियम), **$K$** (Kalium — पोटैशियम), **$Fe$** (Ferrum — आयरन), **$Cu$** (Cuprum — ताँबा), **$Ag$** (Argentum — चाँदी), **$Au$** (Aurum — सोना), **$Pb$** (Plumbum — सीसा), **$Hg$** (Hydrargyrum — पारा)।\n\n### परमाणु द्रव्यमान मात्रक ($1\\text{ u}$)\n- $1\\text{ u}$ (एकीकृत द्रव्यमान) $=$ एक कार्बन-12 ($^{12}C$) परमाणु के द्रव्यमान का ठीक $\\frac{1}{12}$ वाँ भाग।\n- याद रखने योग्य मानक परमाणु द्रव्यमान: $H=1$, $C=12$, $N=14$, $O=16$, $Na=23$, $Mg=24$, $Al=27$, $S=32$, $Cl=35.5$, $K=39$, $Ca=40$।\n\n### अणु (Molecule) और परमाणुकता (Atomicity)\nकिसी अणु की संरचना में प्रयुक्त होने वाले परमाणुओं की संख्या को उसकी **परमाणुकता** कहते हैं:\n- **एकपरमाणुक (1):** आर्गन ($Ar$), हीलियम ($He$)\n- **द्विपरमाणुक (2):** $O_2, H_2, N_2, Cl_2$\n- **त्रिपरमाणुक (3):** ओजोन ($O_3$)\n- **चतुष्परमाणुक (4):** फॉस्फोरस ($P_4$)\n- **बहुपरमाणुक (8):** सल्फर ($S_8$)",
    "concept_md_en": "### Modern IUPAC Symbol Rules (Berzelius System)\n- The first letter of a symbol is always **uppercase** and the second (if any) is **lowercase** — e.g., Hydrogen ($H$), Aluminium ($Al$), Chlorine ($Cl$).\n- Crucial Latin-derived symbols (BSEB OMR favourites): **$Na$** (Natrium — Sodium), **$K$** (Kalium — Potassium), **$Fe$** (Ferrum — Iron), **$Cu$** (Cuprum — Copper), **$Ag$** (Argentum — Silver), **$Au$** (Aurum — Gold), **$Pb$** (Plumbum — Lead), **$Hg$** (Hydrargyrum — Mercury).\n\n### Unified Atomic Mass Unit ($1\\text{ u}$)\n- $1\\text{ u}$ equals exactly $\\frac{1}{12}$th the mass of one Carbon-12 ($^{12}C$) atom.\n- Essential atomic masses to memorise: $H=1$, $C=12$, $N=14$, $O=16$, $Na=23$, $Mg=24$, $Al=27$, $S=32$, $Cl=35.5$, $K=39$, $Ca=40$.\n\n### Molecules & Atomicity\nThe number of atoms constituting a molecule is called its **atomicity**:\n- **Monoatomic (1):** Argon ($Ar$), Helium ($He$)\n- **Diatomic (2):** $O_2, H_2, N_2, Cl_2$\n- **Triatomic (3):** Ozone ($O_3$)\n- **Tetra-atomic (4):** Phosphorus ($P_4$)\n- **Polyatomic (8):** Sulphur ($S_8$)",
    "exam_tip_hi": "BSEB OMR गारंटी: **फॉस्फोरस ($P_4$) की परमाणुकता = 4**, **सल्फर ($S_8$) = 8**, **ओजोन ($O_3$) = 3**, और **सोडियम का लैटिन नाम = Natrium ($Na$)**।",
    "exam_tip_en": "Guaranteed BSEB OMR picks: **Atomicity of $P_4 = 4$, $S_8 = 8$, $O_3 = 3$**, and **Sodium’s Latin name = Natrium ($Na$)**.",
    "glossary_terms": [
      {
        "term_hi": "परमाणुकता (Atomicity)",
        "term_en": "Atomicity",
        "pronunciation_hi": "एटॉमीसिटी",
        "definition_hi": "किसी तत्व के एक अणु में उपस्थित परमाणुओं की कुल संख्या (जैसे O₂ में 2, P₄ में 4, S₈ में 8)।",
        "definition_en": "Total number of atoms present in a single molecule of an element (O₂ = 2, P₄ = 4, S₈ = 8)."
      },
      {
        "term_hi": "एकीकृत परमाणु द्रव्यमान (u)",
        "term_en": "Unified Atomic Mass Unit (u)",
        "pronunciation_hi": "यूनिफाइड एटॉमिक मास यूनिट",
        "definition_hi": "कार्बन-12 समस्थानिक के एक परमाणु के द्रव्यमान का 1/12वाँ भाग।",
        "definition_en": "Exactly 1/12th of the mass of one Carbon-12 atom."
      }
    ],
    "quick_check": {
      "q_hi": "सोना (Gold) और सीसा (Lead) के प्रतीक क्या हैं तथा वे किन लैटिन नामों से बने हैं?",
      "q_en": "What are the symbols of Gold and Lead, and from which Latin names do they come?",
      "answer_hi": "सोना = Au (Aurum) तथा सीसा = Pb (Plumbum)।",
      "answer_en": "Gold = Au (Aurum) and Lead = Pb (Plumbum)."
    }
  },
  {
    "id": "sci9-3-sec3-ions-formulas",
    "order": 3,
    "heading_hi": "3. आयन, बहुपरमाणुक आयन और क्रिस-क्रॉस विधि से रासायनिक सूत्र लेखन",
    "heading_en": "3. Ions, Polyatomic Ions & Criss-Cross Chemical Formula Writing",
    "analogy_hi": "मान लीजिए एक ऑक्टोपस की 3 भुजाएँ ($Al^{3+}$) हैं और एक व्यक्ति के पास 2 हाथ ($SO_4^{2-}$) हैं — सबके हाथ बराबर पकड़ने के लिए 2 ऑक्टोपस और 3 व्यक्ति चाहिए! ठीक यही **क्रिस-क्रॉस (Criss-Cross) संयोजकता नियम** है जिससे $Al_2(SO_4)_3$ सूत्र पलक झपकते बन जाता है।",
    "analogy_en": "Suppose a creature has 3 hands ($Al^{3+}$) and a partner has 2 hands ($SO_4^{2-}$) — to clasp every hand evenly you need 2 creatures and 3 partners! That exact swap is the **Criss-Cross valency rule** yielding $Al_2(SO_4)_3$ in seconds.",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "क्रिस-क्रॉस विधि से एल्युमीनियम सल्फेट Al₂(SO₄)₃ का सूत्र निर्माण",
      "title_en": "Criss-Cross Formula Construction for Aluminium Sulphate Al₂(SO₄)₃",
      "caption_hi": "धनायन व ऋणायन के आवेश को तिरछा नीचे लिखें; बहुपरमाणुक आयन की संख्या > 1 होने पर कोष्ठक लगाएँ।",
      "caption_en": "Cross-swap ion charges as subscripts; enclose polyatomic ions in brackets when subscript > 1.",
      "viewBox": "0 0 560 240",
      "elements": [
        {
          "kind": "rect",
          "x": 75,
          "y": 30,
          "width": 110,
          "height": 48,
          "rx": 8,
          "fill": "#EFF6FF",
          "stroke": "#1E3A8A",
          "strokeWidth": 2.5
        },
        {
          "kind": "label",
          "x": 130,
          "y": 60,
          "text_hi": "Al (एल्युमीनियम)",
          "text_en": "Al (Aluminium)",
          "fill": "#1E3A8A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "rect",
          "x": 255,
          "y": 30,
          "width": 120,
          "height": 48,
          "rx": 8,
          "fill": "#FEF3C7",
          "stroke": "#D97706",
          "strokeWidth": 2.5
        },
        {
          "kind": "label",
          "x": 315,
          "y": 60,
          "text_hi": "SO₄ (सल्फेट)",
          "text_en": "SO₄ (Sulphate)",
          "fill": "#B45309",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "circle",
          "cx": 130,
          "cy": 118,
          "r": 22,
          "fill": "#DBEAFE",
          "stroke": "#1E3A8A",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 130,
          "y": 123,
          "text_hi": "3+",
          "text_en": "3+",
          "fill": "#1E3A8A",
          "fontSize": 15,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "circle",
          "cx": 315,
          "cy": 118,
          "r": 22,
          "fill": "#FDE68A",
          "stroke": "#D97706",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 315,
          "y": 123,
          "text_hi": "2-",
          "text_en": "2-",
          "fill": "#B45309",
          "fontSize": 15,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "arrow",
          "x1": 150,
          "y1": 132,
          "x2": 295,
          "y2": 185,
          "stroke": "#1E3A8A",
          "strokeWidth": 2.5
        },
        {
          "kind": "arrow",
          "x1": 295,
          "y1": 132,
          "x2": 150,
          "y2": 185,
          "stroke": "#D97706",
          "strokeWidth": 2.5
        },
        {
          "kind": "rect",
          "x": 405,
          "y": 80,
          "width": 135,
          "height": 75,
          "rx": 10,
          "fill": "#ECFDF5",
          "stroke": "#059669",
          "strokeWidth": 2.5
        },
        {
          "kind": "label",
          "x": 472,
          "y": 112,
          "text_hi": "Al₂(SO₄)₃",
          "text_en": "Al₂(SO₄)₃",
          "fill": "#065F46",
          "fontSize": 18,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 472,
          "y": 136,
          "text_hi": "अंतिम सूत्र",
          "text_en": "Final Formula",
          "fill": "#059669",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 222,
          "y": 215,
          "text_hi": "आवेशों की तिरछी अदला-बदली (Criss-Cross)",
          "text_en": "Criss-Cross Swap of Valencies",
          "fill": "#334155",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        }
      ]
    },
    "concept_md_hi": "### आयन और बहुपरमाणुक आयन (Polyatomic Ions)\n- **आयन (Ion):** आवेशित परमाणु या परमाणुओं का समूह। धनावेशित आयन को **धनायन (Cation)** जैसे $Na^+, Mg^{2+}, Al^{3+}$ और ऋणावेशित आयन को **ऋणायन (Anion)** जैसे $Cl^-, O^{2-}, S^{2-}$ कहते हैं।\n- **बहुपरमाणुक आयन:** परमाणुओं का ऐसा समूह जिस पर नेट आवेश विद्यमान हो:\n  - धनायन: अमोनियम ($NH_4^+$)\n  - ऋणायन: हाइड्रॉक्साइड ($OH^-$), नाइट्रेट ($NO_3^-$), हाइड्रोजन कार्बोनेट ($HCO_3^-$), कार्बोनेट ($CO_3^{2-}$), सल्फेट ($SO_4^{2-}$), फॉस्फेट ($PO_4^{3-}$)।\n\n### क्रिस-क्रॉस विधि से प्रमुख सूत्र अभ्यास\n1. **कैल्सियम हाइड्रॉक्साइड:** $Ca^{2+}$ व $OH^-$ $\\rightarrow Ca(OH)_2$\n2. **सोडियम कार्बोनेट:** $Na^+$ व $CO_3^{2-}$ $\\rightarrow Na_2CO_3$\n3. **अमोनियम सल्फेट:** $NH_4^+$ व $SO_4^{2-}$ $\\rightarrow (NH_4)_2SO_4$\n4. **मैग्नीशियम क्लोराइड:** $Mg^{2+}$ व $Cl^-$ $\\rightarrow MgCl_2$\n5. **कैल्सियम ऑक्साइड:** $Ca^{2+}$ व $O^{2-}$ $\\rightarrow Ca_2O_2$ को सरल करके **$CaO$**।\n\n### आण्विक द्रव्यमान एवं सूत्र इकाई द्रव्यमान\n- किसी पदार्थ का **आण्विक द्रव्यमान** उसके सभी संघटक परमाणुओं के परमाणु द्रव्यमानों का योग होता है।\n  - **उदाहरण 1 ($HNO_3$):** $1 + 14 + (3 \\times 16) = 63\\text{ u}$।\n  - **उदाहरण 2 ($CaCl_2$ का सूत्र इकाई द्रव्यमान):** $40 + (2 \\times 35.5) = 111\\text{ u}$।",
    "concept_md_en": "### Ions & Polyatomic Ions\n- **Ion:** A charged atom or group of atoms. Positively charged ions are **cations** ($Na^+, Mg^{2+}, Al^{3+}$) and negatively charged ions are **anions** ($Cl^-, O^{2-}, S^{2-}$).\n- **Polyatomic Ions:** Clusters of atoms carrying a net charge:\n  - Cation: Ammonium ($NH_4^+$)\n  - Anions: Hydroxide ($OH^-$), Nitrate ($NO_3^-$), Bicarbonate ($HCO_3^-$), Carbonate ($CO_3^{2-}$), Sulphate ($SO_4^{2-}$), Phosphate ($PO_4^{3-}$).\n\n### Essential Formulas via Criss-Cross Method\n1. **Calcium hydroxide:** $Ca^{2+}$ & $OH^-$ $\\rightarrow Ca(OH)_2$\n2. **Sodium carbonate:** $Na^+$ & $CO_3^{2-}$ $\\rightarrow Na_2CO_3$\n3. **Ammonium sulphate:** $NH_4^+$ & $SO_4^{2-}$ $\\rightarrow (NH_4)_2SO_4$\n4. **Magnesium chloride:** $Mg^{2+}$ & $Cl^-$ $\\rightarrow MgCl_2$\n5. **Calcium oxide:** $Ca^{2+}$ & $O^{2-}$ $\\rightarrow Ca_2O_2$ simplified to **$CaO$**.\n\n### Molecular Mass & Formula Unit Mass\n- **Molecular mass** is the sum of atomic masses of all atoms in a molecule.\n  - **Example 1 ($HNO_3$):** $1 + 14 + (3 \\times 16) = 63\\text{ u}$.\n  - **Example 2 (Formula unit mass of $CaCl_2$):** $40 + (2 \\times 35.5) = 111\\text{ u}$.",
    "exam_tip_hi": "ध्यान रखें: जब किसी बहुपरमाणुक आयन की संख्या $1$ से अधिक हो तभी कोष्ठक लगाएँ — जैसे $Ca(OH)_2$ सही है, पर $Na(OH)$ नहीं बल्कि **$NaOH$** लिखा जाता है।",
    "exam_tip_en": "Rule to avoid losing marks: Use brackets only when a polyatomic ion occurs more than once — $Ca(OH)_2$ needs brackets, while $NaOH$ does NOT.",
    "glossary_terms": [
      {
        "term_hi": "बहुपरमाणुक आयन (Polyatomic Ion)",
        "term_en": "Polyatomic Ion",
        "pronunciation_hi": "पॉलीएटॉमिक आयन",
        "definition_hi": "दो या अधिक परमाणुओं का ऐसा समूह जो एक निश्चित आवेश के साथ एकल इकाई की तरह व्यवहार करता है (जैसे SO₄²⁻, NH₄⁺)।",
        "definition_en": "Group of atoms carrying a net charge that behaves as a single unit (e.g., SO₄²⁻, NH₄⁺)."
      },
      {
        "term_hi": "सूत्र इकाई द्रव्यमान",
        "term_en": "Formula Unit Mass",
        "pronunciation_hi": "फॉर्मूला यूनिट मास",
        "definition_hi": "आयनिक यौगिक (जैसे NaCl, CaCl₂) के सूत्र में उपस्थित सभी आयनों के परमाणु द्रव्यमानों का योग।",
        "definition_en": "Sum of atomic masses of all atoms in a formula unit of an ionic compound (like NaCl, CaCl₂)."
      }
    ],
    "quick_check": {
      "q_hi": "कैल्सियम कार्बोनेट ($CaCO_3$) का सूत्र इकाई द्रव्यमान ज्ञात करें ($Ca=40, C=12, O=16$)।",
      "q_en": "Calculate the formula unit mass of calcium carbonate ($CaCO_3$) given $Ca=40, C=12, O=16$.",
      "answer_hi": "40 + 12 + (3 × 16) = 40 + 12 + 48 = 100 u।",
      "answer_en": "40 + 12 + (3 × 16) = 40 + 12 + 48 = 100 u."
    }
  },
  {
    "id": "sci9-3-sec4-mole-concept",
    "order": 4,
    "heading_hi": "4. मोल अवधारणा (Mole Concept) और आवोगाद्रो संख्या ($N_A$)",
    "heading_en": "4. Mole Concept & Avogadro Constant ($N_A$)",
    "analogy_hi": "हाजीपुर के केले के बाजार में जैसे **1 दर्जन = 12 केले** और कागज़ के बंडल में **1 ग्रॉस = 144** होता है, ठीक वैसे ही रसायन विज्ञान में अति सूक्ष्म परमाणुओं-अणुओं को गिनने की दर्जन को **1 मोल (Mole)** कहते हैं — और **1 मोल = $6.022 \\times 10^{23}$ कण**!",
    "analogy_en": "Just as **1 dozen = 12 bananas** in Hajipur’s banana market and **1 gross = 144 items**, chemists count ultra-tiny atoms and molecules using **1 mole = $6.022 \\times 10^{23}$ particles**!",
    "visual_diagram": {
      "type": "FORMULA_CARD",
      "title_hi": "मोल अवधारणा के 4 अचूक सूत्र (BSEB न्यूमेरिकल मास्टरी)",
      "title_en": "4 Golden Formulas of the Mole Concept",
      "formulas": [
        {
          "latex": "N_A = 6.022 \\times 10^{23}\\text{ mol}^{-1}",
          "meaning_hi": "आवोगाद्रो स्थिरांक (1 मोल में कणों की निश्चित संख्या)",
          "meaning_en": "Avogadro constant (exact number of particles in 1 mole)",
          "unit": "particles / mol",
          "example_hi": "1 मोल C परमाणु = 12 g = 6.022 × 10²³ परमाणु",
          "example_en": "1 mole C atoms = 12 g = 6.022 × 10²³ atoms"
        },
        {
          "latex": "n = \\frac{m}{M}",
          "meaning_hi": "मोलों की संख्या = दिया गया द्रव्यमान (m) / मोलर द्रव्यमान (M)",
          "meaning_en": "Number of moles = Given mass (m) / Molar mass (M)",
          "unit": "mol",
          "example_hi": "52 g He में मोल = 52 / 4 = 13 mol",
          "example_en": "Moles in 52 g He = 52 / 4 = 13 mol"
        },
        {
          "latex": "n = \\frac{N}{N_A}",
          "meaning_hi": "मोलों की संख्या = कणों की संख्या (N) / आवोगाद्रो संख्या (N_A)",
          "meaning_en": "Number of moles = Given number of particles (N) / N_A",
          "unit": "mol",
          "example_hi": "12.044 × 10²³ He परमाणु = 2 mol",
          "example_en": "12.044 × 10²³ He atoms = 2 mol"
        },
        {
          "latex": "N = \\frac{m}{M} \\times N_A",
          "meaning_hi": "दिए गए द्रव्यमान (m) से सीधे कणों की संख्या (N) ज्ञात करना",
          "meaning_en": "Direct particle count (N) from given mass (m)",
          "unit": "particles",
          "example_hi": "46 g Na में परमाणु = (46/23) × 6.022 × 10²³ = 1.2044 × 10²⁴",
          "example_en": "Atoms in 46 g Na = (46/23) × 6.022 × 10²³ = 1.2044 × 10²⁴"
        }
      ]
    },
    "concept_md_hi": "### मोल और मोलर द्रव्यमान के 3 सरल चरण\n1. **मोलर द्रव्यमान ($M$):** किसी पदार्थ के $1\\text{ mol}$ का ग्राम में द्रव्यमान उसका मोलर द्रव्यमान है। संख्यात्मक रूप से यह परमाणु/आण्विक द्रव्यमान के बराबर होता है, बस मात्रक $u$ की जगह **$g\\text{ mol}^{-1}$** हो जाता है।\n   - जैसे $H_2O$ का आण्विक द्रव्यमान $= 18\\text{ u}$ $\\Rightarrow$ $1\\text{ mol } H_2O$ का द्रव्यमान $= 18\\text{ g}$।\n2. **हल उदाहरण 1:** $0.5\\text{ mol } N_2$ गैस का द्रव्यमान निकालें।\n   - $M(N_2) = 2 \\times 14 = 28\\text{ g/mol}$।\n   - $m = n \\times M = 0.5 \\times 28 = 14\\text{ g}$।\n3. **हल उदाहरण 2:** $0.5\\text{ mol } N$ परमाणु का द्रव्यमान निकालें।\n   - $M(N) = 14\\text{ g/mol}$ $\\Rightarrow m = 0.5 \\times 14 = 7\\text{ g}$।\n4. **हल उदाहरण 3:** $8\\text{ g } O_2$ अणुओं में अणुओं की संख्या ज्ञात करें।\n   - $M(O_2) = 32\\text{ g/mol}$ $\\Rightarrow n = \\frac{8}{32} = 0.25\\text{ mol}$।\n   - $N = 0.25 \\times 6.022 \\times 10^{23} = 1.5055 \\times 10^{23}$ अणु।",
    "concept_md_en": "### 3 Simple Steps to Master Mole Numericals\n1. **Molar Mass ($M$):** Mass of $1\\text{ mol}$ of a substance in grams. Numerically identical to atomic/molecular mass, simply replacing $u$ with **$g\\text{ mol}^{-1}$**.\n   - E.g., Molecular mass of $H_2O = 18\\text{ u}$ $\\Rightarrow$ $1\\text{ mol } H_2O = 18\\text{ g}$.\n2. **Worked Example 1:** Mass of $0.5\\text{ mol } N_2$ gas.\n   - $M(N_2) = 2 \\times 14 = 28\\text{ g/mol}$ $\\Rightarrow m = 0.5 \\times 28 = 14\\text{ g}$.\n3. **Worked Example 2:** Mass of $0.5\\text{ mol } N$ atoms.\n   - $M(N) = 14\\text{ g/mol}$ $\\Rightarrow m = 0.5 \\times 14 = 7\\text{ g}$.\n4. **Worked Example 3:** Number of molecules in $8\\text{ g } O_2$.\n   - $M(O_2) = 32\\text{ g/mol}$ $\\Rightarrow n = \\frac{8}{32} = 0.25\\text{ mol}$.\n   - $N = 0.25 \\times 6.022 \\times 10^{23} = 1.5055 \\times 10^{23}$ molecules.",
    "exam_tip_hi": "परीक्षा का सबसे बड़ा जाल: **$N$ परमाणु ($M = 14\\text{ g}$)** और **$N_2$ गैस अणु ($M = 28\\text{ g}$)** को ध्यान से पढ़ें! इसी तरह $O$ ($16\\text{ g}$) और $O_2$ ($32\\text{ g}$) में फर्क है।",
    "exam_tip_en": "Top exam trap: Distinguish carefully between **$N$ atoms ($M = 14\\text{ g}$)** and **$N_2$ gas molecules ($M = 28\\text{ g}$)**, and similarly $O$ ($16\\text{ g}$) vs $O_2$ ($32\\text{ g}$).",
    "glossary_terms": [
      {
        "term_hi": "मोल (Mole)",
        "term_en": "Mole",
        "pronunciation_hi": "मोल",
        "definition_hi": "पदार्थ की मात्रा का SI मात्रक जिसमें ठीक 6.022 × 10²³ कण (परमाणु, अणु या आयन) होते हैं।",
        "definition_en": "SI unit of amount of substance containing exactly 6.022 × 10²³ elementary particles."
      },
      {
        "term_hi": "आवोगाद्रो स्थिरांक (N_A)",
        "term_en": "Avogadro Constant (N_A)",
        "pronunciation_hi": "आवोगाद्रो कॉन्स्टैंट",
        "definition_hi": "1 मोल में उपस्थित कणों की संख्या: 6.022 × 10²³ प्रति मोल।",
        "definition_en": "Number of particles per mole: 6.022 × 10²³ mol⁻¹."
      }
    ],
    "quick_check": {
      "q_hi": "22 g कार्बन डाइऑक्साइड (CO₂) में कितने मोल होते हैं? (C = 12, O = 16)",
      "q_en": "How many moles are present in 22 g of carbon dioxide (CO₂)? (C = 12, O = 16)",
      "answer_hi": "M(CO₂) = 12 + 32 = 44 g/mol; n = 22 / 44 = 0.5 मोल।",
      "answer_en": "M(CO₂) = 12 + 32 = 44 g/mol; n = 22 / 44 = 0.5 mole."
    }
  },
  {
    "id": "sci9-3-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (NCERT/SCERT बिहार) के संपूर्ण अभ्यास प्रश्नोत्तर एवं संख्यात्मक हल",
    "heading_en": "5. Complete NCERT/SCERT Bihar Textbook Exercises & Numerical Solutions",
    "analogy_hi": "अध्याय 3 के NCERT संख्यात्मक प्रश्न कक्षा 11 रसायन विज्ञान की नींव हैं — नीचे दी गई तालिका में सभी सूत्र, मोलर द्रव्यमान और मोल रूपांतरण एक साथ हल हैं।",
    "analogy_en": "Chapter 3 NCERT numericals lay the foundation for Class 11 Chemistry — every formula, molar mass, and mole conversion is solved together below.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "NCERT अभ्यास प्रश्न 6 व 8: मोलर द्रव्यमान व मोल रूपांतरण संपूर्ण हल",
      "title_en": "NCERT Exercise Q6 & Q8: Molar Mass & Mole Conversion Solutions",
      "caption_hi": "सभी मानक परमाणु द्रव्यमान: H=1, C=12, N=14, O=16, P=31, S=32, Cl=35.5",
      "caption_en": "Standard atomic masses: H=1, C=12, N=14, O=16, P=31, S=32, Cl=35.5",
      "headers_hi": [
        "अभ्यास प्रश्न",
        "पदार्थ / मान",
        "गणना चरण",
        "अंतिम उत्तर"
      ],
      "headers_en": [
        "Exercise Q",
        "Substance / Given",
        "Calculation Steps",
        "Final Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "Q6 (a) एथाइन",
            "C₂H₂",
            "(2 × 12) + (2 × 1)",
            "26 g/mol"
          ],
          "cells_en": [
            "Q6 (a) Ethyne",
            "C₂H₂",
            "(2 × 12) + (2 × 1)",
            "26 g/mol"
          ]
        },
        {
          "cells_hi": [
            "Q6 (b) सल्फर अणु",
            "S₈",
            "8 × 32",
            "256 g/mol"
          ],
          "cells_en": [
            "Q6 (b) Sulphur",
            "S₈",
            "8 × 32",
            "256 g/mol"
          ]
        },
        {
          "cells_hi": [
            "Q6 (c) फॉस्फोरस",
            "P₄",
            "4 × 31",
            "124 g/mol"
          ],
          "cells_en": [
            "Q6 (c) Phosphorus",
            "P₄",
            "4 × 31",
            "124 g/mol"
          ]
        },
        {
          "cells_hi": [
            "Q6 (d) हाइड्रोक्लोरिक अम्ल",
            "HCl",
            "1 + 35.5",
            "36.5 g/mol"
          ],
          "cells_en": [
            "Q6 (d) HCl",
            "HCl",
            "1 + 35.5",
            "36.5 g/mol"
          ]
        },
        {
          "cells_hi": [
            "Q6 (e) नाइट्रिक अम्ल",
            "HNO₃",
            "1 + 14 + (3 × 16)",
            "63 g/mol"
          ],
          "cells_en": [
            "Q6 (e) Nitric acid",
            "HNO₃",
            "1 + 14 + (3 × 16)",
            "63 g/mol"
          ]
        },
        {
          "cells_hi": [
            "Q8 (a) मोल बदलें",
            "12 g O₂ गैस",
            "12 / 32",
            "0.375 mol"
          ],
          "cells_en": [
            "Q8 (a) To moles",
            "12 g O₂ gas",
            "12 / 32",
            "0.375 mol"
          ]
        },
        {
          "cells_hi": [
            "Q8 (b) मोल बदलें",
            "20 g जल (H₂O)",
            "20 / 18",
            "1.11 mol"
          ],
          "cells_en": [
            "Q8 (b) To moles",
            "20 g water (H₂O)",
            "20 / 18",
            "1.11 mol"
          ]
        },
        {
          "cells_hi": [
            "Q8 (c) मोल बदलें",
            "22 g CO₂",
            "22 / 44",
            "0.5 mol"
          ],
          "cells_en": [
            "Q8 (c) To moles",
            "22 g CO₂",
            "22 / 44",
            "0.5 mol"
          ]
        }
      ]
    },
    "concept_md_hi": "### NCERT/SCERT बिहार अभ्यास के शेष प्रश्नों के सटीक हल\n\n**प्रश्न 1 ($0.24\\text{ g}$ बोरॉन-ऑक्सीजन यौगिक प्रतिशत संघटन):**\n- बोरॉन $= \\frac{0.096}{0.24} \\times 100 = 40\\%$; ऑक्सीजन $= \\frac{0.144}{0.24} \\times 100 = 60\\%$।\n\n**प्रश्न 4 (रासायनिक सूत्र लिखें):**\n- (a) मैग्नीशियम क्लोराइड: **$MgCl_2$** | (b) कैल्सियम ऑक्साइड: **$CaO$** | (c) कॉपर नाइट्रेट: **$Cu(NO_3)_2$** | (d) एल्युमीनियम क्लोराइड: **$AlCl_3$** | (e) कैल्सियम कार्बोनेट: **$CaCO_3$**।\n\n**प्रश्न 5 (विद्यमान तत्वों के नाम):**\n- (a) बुझा हुआ चूना $Ca(OH)_2$: कैल्सियम, ऑक्सीजन, हाइड्रोजन।\n- (b) हाइड्रोजन ब्रोमाइड $HBr$: हाइड्रोजन, ब्रोमीन।\n- (c) बेकिंग पाउडर $NaHCO_3$: सोडियम, हाइड्रोजन, कार्बन, ऑक्सीजन।\n- (d) पोटैशियम सल्फेट $K_2SO_4$: पोटैशियम, सल्फर, ऑक्सीजन।\n\n**प्रश्न 7 (द्रव्यमान ज्ञात करें):**\n- (a) $1\\text{ mol } N$ परमाणु $= 14\\text{ g}$ | (b) $4\\text{ mol } Al$ परमाणु $= 4 \\times 27 = 108\\text{ g}$ | (c) $10\\text{ mol } Na_2SO_3 = 10 \\times (46 + 32 + 48) = 1260\\text{ g}$।\n\n**प्रश्न 10 ($16\\text{ g}$ ठोस सल्फर $S_8$ में अणुओं की संख्या):**\n- $M(S_8) = 8 \\times 32 = 256\\text{ g/mol}$।\n- $N = \\frac{16}{256} \\times 6.022 \\times 10^{23} = \\frac{1}{16} \\times 6.022 \\times 10^{23} = 3.76 \\times 10^{22}$ अणु।\n\n**प्रश्न 11 ($0.051\\text{ g } Al_2O_3$ में एल्युमीनियम आयनों की संख्या):**\n- $M(Al_2O_3) = (2 \\times 27) + (3 \\times 16) = 102\\text{ g/mol}$।\n- $Al_2O_3$ के मोल $= \\frac{0.051}{102} = 0.0005\\text{ mol}$। चूँकि $1$ सूत्र इकाई में **$2\\text{ } Al^{3+}$ आयन** हैं:\n- $Al^{3+}$ आयनों की संख्या $= 2 \\times 0.0005 \\times 6.022 \\times 10^{23} = 6.022 \\times 10^{20}$ आयन।",
    "concept_md_en": "### Complete Solutions to Remaining NCERT/SCERT Bihar Exercises\n\n**Q1 (Percentage composition of $0.24\\text{ g}$ Boron-Oxygen compound):**\n- Boron $= \\frac{0.096}{0.24} \\times 100 = 40\\%$; Oxygen $= \\frac{0.144}{0.24} \\times 100 = 60\\%$.\n\n**Q4 (Write chemical formulas):**\n- (a) Magnesium chloride: **$MgCl_2$** | (b) Calcium oxide: **$CaO$** | (c) Copper nitrate: **$Cu(NO_3)_2$** | (d) Aluminium chloride: **$AlCl_3$** | (e) Calcium carbonate: **$CaCO_3$**.\n\n**Q5 (Elements present):**\n- (a) Quick/Slaked lime $Ca(OH)_2$: Ca, O, H | (b) $HBr$: H, Br | (c) Baking powder $NaHCO_3$: Na, H, C, O | (d) $K_2SO_4$: K, S, O.\n\n**Q7 (Mass calculation):**\n- (a) $1\\text{ mol } N$ atoms $= 14\\text{ g}$ | (b) $4\\text{ mol } Al = 108\\text{ g}$ | (c) $10\\text{ mol } Na_2SO_3 = 10 \\times 126 = 1260\\text{ g}$.\n\n**Q10 (Molecules in $16\\text{ g}$ solid sulphur $S_8$):**\n- $M(S_8) = 256\\text{ g/mol}$ $\\Rightarrow N = \\frac{16}{256} \\times 6.022 \\times 10^{23} = 3.76 \\times 10^{22}$ molecules.\n\n**Q11 (Aluminium ions in $0.051\\text{ g } Al_2O_3$):**\n- $M(Al_2O_3) = 102\\text{ g/mol}$ $\\Rightarrow n = \\frac{0.051}{102} = 5 \\times 10^{-4}\\text{ mol}$. Since each formula unit holds **$2\\text{ } Al^{3+}$ ions**:\n- $N(Al^{3+}) = 2 \\times 5 \\times 10^{-4} \\times 6.022 \\times 10^{23} = 6.022 \\times 10^{20}$ ions.",
    "exam_tip_hi": "NCERT प्रश्न 11 (टॉपर सवाल): $Al_2O_3$ में $2$ से गुणा करना न भूलें क्योंकि एक अणु में दो $Al^{3+}$ आयन हैं!",
    "exam_tip_en": "NCERT Q11 (Topper trap): Do not forget to multiply by $2$ because each $Al_2O_3$ unit contains two $Al^{3+}$ ions!",
    "glossary_terms": [
      {
        "term_hi": "मोलर द्रव्यमान (Molar Mass)",
        "term_en": "Molar Mass",
        "pronunciation_hi": "मोलर मास",
        "definition_hi": "किसी पदार्थ के 1 मोल कणों का ग्राम में द्रव्यमान (मात्रक: g/mol)।",
        "definition_en": "Mass of 1 mole of particles of a substance expressed in grams (unit: g/mol)."
      },
      {
        "term_hi": "प्रतिशत संघटन",
        "term_en": "Percentage Composition",
        "pronunciation_hi": "परसेंटेज कम्पोजिशन",
        "definition_hi": "किसी यौगिक के कुल द्रव्यमान में प्रत्येक तत्व का द्रव्यमान प्रतिशत।",
        "definition_en": "Mass percentage of each constituent element in a compound."
      }
    ],
    "quick_check": {
      "q_hi": "0.2 मोल ऑक्सीजन परमाणु और 0.5 मोल जल अणु का द्रव्यमान कितना होगा?",
      "q_en": "What is the mass of 0.2 mole of oxygen atoms and 0.5 mole of water molecules?",
      "answer_hi": "0.2 mol O परमाणु = 0.2 × 16 = 3.2 g; 0.5 mol H₂O = 0.5 × 18 = 9 g।",
      "answer_en": "0.2 mol O atoms = 0.2 × 16 = 3.2 g; 0.5 mol H₂O = 0.5 × 18 = 9 g."
    }
  },
  {
    "id": "sci9-3-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड कक्षा 9 वार्षिक परीक्षा प्रश्न बैंक एवं मॉडल प्रश्नोत्तर",
    "heading_en": "6. BSEB Class 9 Annual Exam Question Bank & Model Q&A",
    "analogy_hi": "अध्याय 3 से 8 अंकों तक के प्रश्न आते हैं — यदि आपको क्रिस-क्रॉस सूत्र लेखन और मोल का एक सूत्र $n = \\frac{m}{M} = \\frac{N}{N_A}$ आता है, तो पूरे 8 अंक आपकी मुट्ठी में हैं।",
    "analogy_en": "Chapter 3 carries up to 8 marks — mastering criss-cross formulas and the single mole bridge $n = \\frac{m}{M} = \\frac{N}{N_A}$ puts all 8 marks in your pocket.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB कक्षा 9 वार्षिक परीक्षा — अध्याय 3 उच्च-अंक ब्लूप्रिंट",
      "title_en": "BSEB Class 9 Annual Exam — Chapter 3 High-Yield Blueprint",
      "caption_hi": "आवोगाद्रो संख्या, परमाणुकता, सूत्र लेखन व मोल संख्यात्मक सर्वाधिक पूछे जाते हैं।",
      "caption_en": "Avogadro number, atomicity, chemical formulas, and mole numericals appear most frequently.",
      "headers_hi": [
        "प्रश्न प्रकार",
        "संभावित प्रश्न",
        "अंक",
        "मुख्य कुंजी"
      ],
      "headers_en": [
        "Type",
        "Expected Question",
        "Marks",
        "Key Point"
      ],
      "rows": [
        {
          "cells_hi": [
            "OMR वस्तुनिष्ठ",
            "आवोगाद्रो संख्या / S₈ व P₄ की परमाणुकता / सोडियम का लैटिन नाम",
            "1 × 3",
            "6.022 × 10²³, 8 व 4, Natrium"
          ],
          "cells_en": [
            "OMR Objective",
            "Avogadro constant / Atomicity of S₈ & P₄ / Latin name of Na",
            "1 × 3",
            "6.022 × 10²³, 8 & 4, Natrium"
          ]
        },
        {
          "cells_hi": [
            "लघु उत्तरीय (2M)",
            "द्रव्यमान संरक्षण व स्थिर अनुपात नियम / बहुपरमाणुक आयन क्या हैं?",
            "2",
            "लवाइजिए, प्राउस्ट, 2 उदाहरण"
          ],
          "cells_en": [
            "Short Answer (2M)",
            "Laws of combination / Define polyatomic ions with examples",
            "2",
            "Lavoisier, Proust, 2 examples"
          ]
        },
        {
          "cells_hi": [
            "दीर्घ उत्तरीय (5M)",
            "डाल्टन परमाणु सिद्धांत की अभिधारणाएँ या 5 सूत्र + मोल संख्यात्मक",
            "5",
            "6 बिंदु + साफ चरणबद्ध गणना"
          ],
          "cells_en": [
            "Long Answer (5M)",
            "Dalton’s atomic postulates OR 5 formulas + mole numerical",
            "5",
            "6 postulates + neat steps"
          ]
        }
      ]
    },
    "concept_md_hi": "### बिहार बोर्ड मॉडल प्रश्नोत्तर\n\n**मॉडल प्रश्न 1 (2 अंक): स्थिर अनुपात का नियम उदाहरण सहित लिखें।**\n- **उत्तर:** जोसेफ प्राउस्ट द्वारा प्रतिपादित इस नियम के अनुसार किसी भी शुद्ध रासायनिक यौगिक में तत्व सदैव एक निश्चित द्रव्यमान अनुपात में विद्यमान रहते हैं। उदाहरण: जल ($H_2O$) चाहे नदी, वर्षा या प्रयोगशाला से प्राप्त हो, उसमें $H$ और $O$ का द्रव्यमान अनुपात सदैव $1:8$ रहता है।\n\n**मॉडल प्रश्न 2 (2 अंक): $36\\text{ g}$ जल ($H_2O$) में मोलों की संख्या तथा अणुओं की संख्या ज्ञात करें।**\n- **हल:** $M(H_2O) = 18\\text{ g/mol}$।\n- मोल $n = \\frac{36}{18} = 2\\text{ mol}$।\n- अणुओं की संख्या $N = 2 \\times 6.022 \\times 10^{23} = 1.2044 \\times 10^{24}$ अणु।",
    "concept_md_en": "### BSEB Model Q&A\n\n**Model Q1 (2 Marks): State the Law of Constant Proportions with an example.**\n- **Answer:** Proposed by Joseph Proust, this law states that in a pure chemical compound, elements are always present in definite proportions by mass. Example: Pure water ($H_2O$) from any source always contains hydrogen and oxygen in the exact mass ratio $1:8$.\n\n**Model Q2 (2 Marks): Find the number of moles and molecules in $36\\text{ g}$ of water ($H_2O$).**\n- **Solution:** $M(H_2O) = 18\\text{ g/mol}$.\n- Moles $n = \\frac{36}{18} = 2\\text{ mol}$.\n- Molecules $N = 2 \\times 6.022 \\times 10^{23} = 1.2044 \\times 10^{24}$ molecules.",
    "exam_tip_hi": "हर मोल संख्यात्मक में पहले **मोलर द्रव्यमान $M$** की गणना स्पष्ट लिखें, फिर सूत्र $n = \\frac{m}{M}$ लिखकर मान रखें — चरणबद्ध अंक (Step Marks) सुनिश्चित होते हैं।",
    "exam_tip_en": "In every mole problem, explicitly show molar mass $M$ first, then write $n = \\frac{m}{M}$ before substituting — securing guaranteed step marks.",
    "glossary_terms": [
      {
        "term_hi": "धनायन (Cation)",
        "term_en": "Cation",
        "pronunciation_hi": "कैटायन",
        "definition_hi": "इलेक्ट्रॉन त्यागने से बना धनावेशित आयन (जैसे Na⁺, Ca²⁺, Al³⁺)।",
        "definition_en": "Positively charged ion formed by loss of electrons (e.g., Na⁺, Ca²⁺, Al³⁺)."
      },
      {
        "term_hi": "ऋणायन (Anion)",
        "term_en": "Anion",
        "pronunciation_hi": "ऐनायन",
        "definition_hi": "इलेक्ट्रॉन ग्रहण करने से बना ऋणावेशित आयन (जैसे Cl⁻, O²⁻, SO₄²⁻)।",
        "definition_en": "Negatively charged ion formed by gain of electrons (e.g., Cl⁻, O²⁻, SO₄²⁻)."
      }
    ],
    "quick_check": {
      "q_hi": "एल्युमीनियम ऑक्साइड का सही रासायनिक सूत्र क्या होगा ($Al^{3+}$ और $O^{2-}$)?",
      "q_en": "What is the correct chemical formula of aluminium oxide ($Al^{3+}$ and $O^{2-}$)?",
      "answer_hi": "क्रिस-क्रॉस नियम से Al₂O₃।",
      "answer_en": "By the criss-cross rule, Al₂O₃."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [
    {
      "latex": "n = \\frac{m}{M}",
      "label_hi": "द्रव्यमान से मोल की गणना",
      "label_en": "Moles from given mass",
      "when_to_use_hi": "जब पदार्थ का द्रव्यमान ग्राम (m) और मोलर द्रव्यमान (M) ज्ञात हो।",
      "when_to_use_en": "When mass in grams (m) and molar mass (M) are known."
    },
    {
      "latex": "n = \\frac{N}{N_A}, \\quad N_A = 6.022 \\times 10^{23}\\text{ mol}^{-1}",
      "label_hi": "कणों की संख्या से मोल की गणना",
      "label_en": "Moles from number of particles",
      "when_to_use_hi": "जब परमाणुओं/अणुओं की संख्या (N) निकालनी या बदलनी हो।",
      "when_to_use_en": "When converting between moles and particle counts."
    },
    {
      "latex": "m = n \\times M = \\frac{N}{N_A} \\times M",
      "label_hi": "मोल या कणों से द्रव्यमान ज्ञात करना",
      "label_en": "Mass from moles or particle count",
      "when_to_use_hi": "जब मोलों या परमाणुओं की संख्या देकर ग्राम में द्रव्यमान पूछा जाए।",
      "when_to_use_en": "When asked for mass in grams from given moles or particles."
    }
  ],
  "key_dates_or_facts": [
    {
      "tag": "1808 Dalton",
      "fact_hi": "जॉन डाल्टन ने 1808 में रासायनिक संयोजन की व्याख्या हेतु परमाणु सिद्धांत प्रस्तुत किया।",
      "fact_en": "John Dalton published his atomic theory in 1808 to explain chemical combination laws."
    },
    {
      "tag": "1961 IUPAC",
      "fact_hi": "1961 में IUPAC ने कार्बन-12 समस्थानिक के 1/12वें भाग को 1 u मानक स्वीकार किया।",
      "fact_en": "In 1961 IUPAC adopted 1/12th of a Carbon-12 atom as the standard 1 u."
    },
    {
      "tag": "Avogadro",
      "fact_hi": "1 मोल = 6.022 × 10²³ कण (आवोगाद्रो स्थिरांक N_A)।",
      "fact_en": "1 mole = 6.022 × 10²³ particles (Avogadro constant N_A)."
    },
    {
      "tag": "H:O = 1:8",
      "fact_hi": "शुद्ध जल (H₂O) में हाइड्रोजन व ऑक्सीजन का द्रव्यमान अनुपात सदैव 1:8 होता है।",
      "fact_en": "Mass ratio of H to O in pure water (H₂O) is always 1:8."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "बहुपरमाणुक आयन में कोष्ठक भूल जाना (जैसे Ca(OH)₂ को CaOH₂ लिख देना)।",
      "mistake_en": "Omitting parentheses around polyatomic ions (writing CaOH₂ instead of Ca(OH)₂).",
      "fix_hi": "जब बहुपरमाणुक आयन (OH⁻, SO₄²⁻, NO₃⁻) एक से अधिक हों तो सदैव कोष्ठक लगाएँ।",
      "fix_en": "Always put brackets around polyatomic ions when their subscript is greater than 1."
    },
    {
      "mistake_hi": "कोबाल्ट (Co) को CO लिख देना।",
      "mistake_en": "Writing Cobalt (Co) as CO.",
      "fix_hi": "प्रतीक का दूसरा अक्षर सदैव छोटा (lowercase) होता है: Co = कोबाल्ट, CO = कार्बन मोनोऑक्साइड।",
      "fix_en": "The second letter of an element symbol is always lowercase: Co = Cobalt, CO = Carbon monoxide."
    },
    {
      "mistake_hi": "1 मोल ऑक्सीजन गैस (O₂ = 32 g) को 16 g मान लेना।",
      "mistake_en": "Taking molar mass of oxygen gas (O₂) as 16 g instead of 32 g.",
      "fix_hi": "O परमाणु = 16 g/mol, पर O₂ गैस अणु = 32 g/mol।",
      "fix_en": "O atoms = 16 g/mol, whereas O₂ gas molecules = 32 g/mol."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "द्रव्यमान संरक्षण व स्थिर अनुपात नियम",
      "topic_en": "Conservation of Mass & Constant Proportions",
      "years": [
        "2020",
        "2022",
        "2024"
      ],
      "expected_marks": 2
    },
    {
      "topic_hi": "क्रिस-क्रॉस रासायनिक सूत्र व आण्विक द्रव्यमान",
      "topic_en": "Criss-Cross Chemical Formulas & Molecular Mass",
      "years": [
        "2021",
        "2023",
        "2025"
      ],
      "expected_marks": 3
    },
    {
      "topic_hi": "मोल अवधारणा एवं आवोगाद्रो संख्या संख्यात्मक",
      "topic_en": "Mole Concept & Avogadro Number Numericals",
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
  'bseb-9-sci-ch3',
  3,
  'विद्यार्थी रासायनिक संयोजन के दोनों नियम सिद्ध कर सकेंगे, IUPAC प्रतीक व बहुपरमाणुक आयनों से क्रिस-क्रॉस सूत्र बना सकेंगे और मोल अवधारणा के सभी संख्यात्मक हल कर सकेंगे।',
  'Students will verify both laws of chemical combination, write ionic formulas via criss-cross valency, and solve mole-mass-particle conversions.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "पीरियड 1: महर्षि कणाद, संयोजन के दो नियम व डाल्टन सिद्धांत",
    "phase_en": "Period 1: Maharishi Kanad, Combination Laws & Dalton Theory",
    "teacher_action_hi": "महर्षि कणाद की कथा से पाठ प्रारंभ करें। श्यामपट्ट पर 5.3 g Na₂CO₃ + 6.0 g अम्ल = 11.3 g उत्पादों से द्रव्यमान संरक्षण और H₂O (1:8) से स्थिर अनुपात सिद्ध करें।",
    "teacher_action_en": "Open with Maharishi Kanad’s Parmanu insight. Demonstrate conservation of mass (5.3 + 6.0 = 11.3 g) and constant proportions (H₂O = 1:8) on the board.",
    "student_check_hi": "त्वरित प्रश्न: \"9 g जल का अपघटन करने पर कितने ग्राम H और O मिलेंगे?\"",
    "student_check_en": "Quick check: \"Decomposing 9 g of water yields how many grams of H and O?\""
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "पीरियड 2: लैटिन प्रतीक, आयन तालिका व क्रिस-क्रॉस सूत्र अभ्यास",
    "phase_en": "Period 2: Latin Symbols, Ion Chart & Criss-Cross Drill",
    "teacher_action_hi": "श्यामपट्ट के बाईं ओर धनायन (Na⁺, Ca²⁺, Al³⁺, NH₄⁺) और दाईं ओर ऋणायन (Cl⁻, O²⁻, OH⁻, SO₄²⁻, CO₃²⁻) लिखें। 10 यौगिकों के सूत्र क्रिस-क्रॉस तीर खींचकर छात्रों से बनवाएँ।",
    "teacher_action_en": "List cations on the left and anions on the right of the blackboard. Have students come up and draw criss-cross arrows for 10 ionic formulas.",
    "student_check_hi": "अचानक प्रश्न: \"Al₂(SO₄)₃ में कोष्ठक क्यों लगाया गया?\"",
    "student_check_en": "Cold-call check: \"Why did we put brackets around SO₄ in Al₂(SO₄)₃?\""
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "पीरियड 3: हाजीपुर केला-दर्जन उपमा से मोल अवधारणा व न्यूमेरिकल",
    "phase_en": "Period 3: Mole Concept via Banana-Dozen Analogy & Numericals",
    "teacher_action_hi": "1 दर्जन = 12 की तुलना 1 मोल = 6.022 × 10²³ से करें। श्यामपट्ट पर मोल त्रिभुज (m ↔ n ↔ N) बनाकर NCERT प्रश्न 8 के तीनों सवाल हल कराएँ।",
    "teacher_action_en": "Compare 1 dozen = 12 to 1 mole = 6.022 × 10²³. Draw the mole bridge (m ↔ n ↔ N) and solve all parts of NCERT Q8 together.",
    "student_check_hi": "अंतिम जाँच: \"22 g CO₂ में कितने मोल होते हैं?\"",
    "student_check_en": "Exit check: \"How many moles are in 22 g of CO₂?\""
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "क्रिस-क्रॉस सूत्र के मुख्य आयन",
    "heading_en": "Key Ions for Criss-Cross Formulas",
    "points_hi": [
      "धनायन: Na⁺, K⁺, NH₄⁺ | Mg²⁺, Ca²⁺, Zn²⁺ | Al³⁺, Fe³⁺",
      "ऋणायन: Cl⁻, OH⁻, NO₃⁻ | O²⁻, S²⁻, SO₄²⁻, CO₃²⁻ | PO₄³⁻",
      "उदाहरण: MgCl₂, Ca(OH)₂, Na₂CO₃, Al₂(SO₄)₃, (NH₄)₂SO₄"
    ],
    "points_en": [
      "Cations: Na⁺, K⁺, NH₄⁺ | Mg²⁺, Ca²⁺, Zn²⁺ | Al³⁺, Fe³⁺",
      "Anions: Cl⁻, OH⁻, NO₃⁻ | O²⁻, S²⁻, SO₄²⁻, CO₃²⁻ | PO₄³⁻",
      "Examples: MgCl₂, Ca(OH)₂, Na₂CO₃, Al₂(SO₄)₃, (NH₄)₂SO₄"
    ]
  },
  {
    "heading_hi": "मोल सेतु सूत्र (Mole Bridge)",
    "heading_en": "The Mole Bridge Formula",
    "points_hi": [
      "n = m / M = N / N_A   (N_A = 6.022 × 10²³)",
      "H=1, C=12, N=14, O=16, Na=23, Al=27, S=32, Cl=35.5, Ca=40"
    ],
    "points_en": [
      "n = m / M = N / N_A   (N_A = 6.022 × 10²³)",
      "H=1, C=12, N=14, O=16, Na=23, Al=27, S=32, Cl=35.5, Ca=40"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "शून्य-लागत \"आयन कार्ड जोड़ी\" सूत्र खेल",
    "title_en": "Zero-Cost \"Ion Flash-Slip\" Formula Game",
    "materials_hi": "20 कागज़ की पर्चियाँ (10 पर धनायन और 10 पर ऋणायन आवेश सहित)।",
    "materials_en": "20 paper slips (10 cations and 10 anions with charges).",
    "steps_hi": "दो छात्र एक-एक पर्ची उठाएँ (जैसे Al³⁺ और CO₃²⁻) और 30 सेकंड में श्यामपट्ट पर सही रासायनिक सूत्र Al₂(CO₃)₃ व नाम लिखें।",
    "steps_en": "Pairs draw one cation slip and one anion slip (e.g., Al³⁺ and CO₃²⁻) and race 30 seconds to write the correct formula Al₂(CO₃)₃ and name on the board."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "प्रथम 20 तत्वों के प्रतीक व परमाणु द्रव्यमान लिखें तथा 5 बहुपरमाणुक आयनों की सूची बनाएँ।",
    "task_en": "Write symbols and atomic masses of key elements plus a list of 5 polyatomic ions."
  },
  {
    "level": "BOARD",
    "task_hi": "NCERT प्रश्न 4 (5 रासायनिक सूत्र) और प्रश्न 6 (5 मोलर द्रव्यमान) कॉपी में हल करें।",
    "task_en": "Solve NCERT Q4 (5 chemical formulas) and Q6 (5 molar masses) in your notebook."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "NCERT प्रश्न 10 (16 g S₈ में अणु) और प्रश्न 11 (0.051 g Al₂O₃ में Al³⁺ आयन) चरणबद्ध हल करें।",
    "task_en": "Solve NCERT Q10 (molecules in 16 g S₈) and Q11 (Al³⁺ ions in 0.051 g Al₂O₃) step-by-step."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र CaO को Ca₂O₂ लिखकर छोड़ देते हैं।",
    "misconception_en": "Students leave CaO unsimplified as Ca₂O₂.",
    "correction_hi": "यदि दोनों संयोजकताएँ समान या उभयनिष्ठ गुणज हों तो उन्हें सरलतम अनुपात में काटें (2:2 → 1:1 → CaO)।",
    "correction_en": "Always cancel common factors in ionic valencies to the simplest whole-number ratio (2:2 → 1:1 → CaO)."
  },
  {
    "misconception_hi": "छात्र 1 मोल हाइड्रोजन गैस (H₂) का द्रव्यमान 1 g मान लेते हैं।",
    "misconception_en": "Students take 1 mole of hydrogen gas (H₂) as 1 g.",
    "correction_hi": "हाइड्रोजन द्विपरमाणुक गैस (H₂) है, अतः 1 मोल H₂ का द्रव्यमान 2 g होता है।",
    "correction_en": "Hydrogen gas is diatomic (H₂), so 1 mole of H₂ weighs 2 g."
  },
  {
    "misconception_hi": "छात्र मोल को द्रव्यमान का मात्रक समझ लेते हैं।",
    "misconception_en": "Students confuse mole as a unit of mass.",
    "correction_hi": "मोल द्रव्यमान नहीं बल्कि कणों की संख्या (पदार्थ की मात्रा = 6.022 × 10²³) का SI मात्रक है।",
    "correction_en": "Mole is the SI unit of amount of substance (particle count = 6.022 × 10²³), not mass."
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
    '10000029-0003-4000-8000-000000000001', 'bseb-9-sci', 'bseb-9-sci-ch3', 'Latin Element Symbols', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Class 9',
    'लैटिन नामों से बने 6 प्रमुख तत्वों के IUPAC प्रतीक याद करें।',
    'Memorise 6 major IUPAC element symbols derived from Latin names.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "सोडियम, पोटैशियम, लोहा, ताँबा, चाँदी और सोना के प्रतीक और लैटिन नाम क्या हैं?",
  "front_en": "What are the symbols and Latin names of Sodium, Potassium, Iron, Copper, Silver, and Gold?",
  "back_hi": "Na (Natrium), K (Kalium), Fe (Ferrum), Cu (Cuprum), Ag (Argentum), Au (Aurum)।",
  "back_en": "Na (Natrium), K (Kalium), Fe (Ferrum), Cu (Cuprum), Ag (Argentum), Au (Aurum).",
  "pronunciation_hi": "नैट्रियम, कैलियम, फेरम, क्युप्रम, अर्जेंटम, औरम",
  "mnemonic_hi": "चाँदी = Ag (Argentum), सोना = Au (Aurum — \"और सोना लाओ\")!",
  "mnemonic_en": "Silver = Ag (Argentum), Gold = Au (Aurum — \"A-U, gleaming gold\")!"
}$json$::jsonb,
    true
  ),
  (
    '10000029-0003-4000-8000-000000000002', 'bseb-9-sci', 'bseb-9-sci-ch3', 'Mole Concept Bridge', 'PRACTICE', 'FLASHCARD', 'BOARD', 'BSEB Class 9',
    'मोल, द्रव्यमान और आवोगाद्रो संख्या के बीच संबंध सूत्र याद करें।',
    'Memorise the mole-mass-particle bridge formula.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "आवोगाद्रो संख्या (N_A) का मान कितना है और मोल (n) के दो मुख्य सूत्र क्या हैं?",
  "front_en": "What is Avogadro constant (N_A) and what are the two main formulas for moles (n)?",
  "back_hi": "N_A = 6.022 × 10²³ प्रति मोल। सूत्र: n = m / M (दिया द्रव्यमान / मोलर द्रव्यमान) और n = N / N_A (कणों की संख्या / आवोगाद्रो संख्या)।",
  "back_en": "N_A = 6.022 × 10²³ mol⁻¹. Formulas: n = m / M (given mass / molar mass) and n = N / N_A (particles / Avogadro constant).",
  "pronunciation_hi": "सिक्स पॉइंट जीरो टू टू इनटू टेन टू द पावर ट्वेंटी थ्री",
  "mnemonic_hi": "1 मोल = 1 दर्जन जैसी गिनती (6.022 × 10²³) = 1 मोलर द्रव्यमान (ग्राम में)!",
  "mnemonic_en": "1 mole = Chemist’s dozen (6.022 × 10²³) = Molar mass in grams!",
  "formula_latex": "n = \\frac{m}{M} = \\frac{N}{N_A}"
}$json$::jsonb,
    true
  ),
  (
    '10000029-0003-4000-8000-000000000003', 'bseb-9-sci', 'bseb-9-sci-ch3', 'Compounds & Formulas Match', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB Class 9',
    'निम्नलिखित यौगिकों को उनके सही रासायनिक सूत्रों से मिलाएँ:',
    'Match each chemical compound with its exact chemical formula:',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "बाएँ स्तंभ के यौगिक को दाएँ स्तंभ के सही सूत्र से जोड़ें",
  "instruction_en": "Pair each compound on the left with its correct formula on the right",
  "pairs": [
    {
      "id": "p1",
      "left_hi": "एल्युमीनियम सल्फेट",
      "left_en": "Aluminium sulphate",
      "right_hi": "Al₂(SO₄)₃",
      "right_en": "Al₂(SO₄)₃"
    },
    {
      "id": "p2",
      "left_hi": "कैल्सियम हाइड्रॉक्साइड",
      "left_en": "Calcium hydroxide",
      "right_hi": "Ca(OH)₂",
      "right_en": "Ca(OH)₂"
    },
    {
      "id": "p3",
      "left_hi": "अमोनियम सल्फेट",
      "left_en": "Ammonium sulphate",
      "right_hi": "(NH₄)₂SO₄",
      "right_en": "(NH₄)₂SO₄"
    },
    {
      "id": "p4",
      "left_hi": "सोडियम कार्बोनेट",
      "left_en": "Sodium carbonate",
      "right_hi": "Na₂CO₃",
      "right_en": "Na₂CO₃"
    },
    {
      "id": "p5",
      "left_hi": "मैग्नीशियम क्लोराइड",
      "left_en": "Magnesium chloride",
      "right_hi": "MgCl₂",
      "right_en": "MgCl₂"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000029-0003-4000-8000-000000000004', 'bseb-9-sci', 'bseb-9-sci-ch3', 'Criss-Cross Formula Labeling', 'PRACTICE', 'DIAGRAM_LABEL', 'BOARD', 'BSEB Class 9',
    'एल्युमीनियम ऑक्साइड के क्रिस-क्रॉस सूत्र निर्माण आरेख में (1), (2), (3) और (4) को पहचानें:',
    'Identify (1), (2), (3), and (4) in the criss-cross formula diagram for Aluminium Oxide:',
    NULL, NULL,
    'एल्युमीनियम की संयोजकता 3+ तथा ऑक्सीजन की 2- होती है; तिरछी अदला-बदली से अंतिम सूत्र बनता है।', 'Aluminium has charge 3+ and oxygen has 2-; criss-crossing yields the final formula.',
    '(1) Al (धनायन प्रतीक), (2) 3+ (Al की संयोजकता), (3) 2- (ऑक्साइड आवेश), (4) Al₂O₃ (अंतिम रासायनिक सूत्र)।', '(1) Al (cation symbol), (2) 3+ (valency of Al), (3) 2- (oxide charge), (4) Al₂O₃ (final formula).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "DIAGRAM_LABEL",
  "instruction_hi": "चित्र के चारों नामांकन बिंदुओं (1–4) का सही विकल्प चुनें",
  "instruction_en": "Select the correct label for each numbered pin (1–4)",
  "diagram": {
    "type": "SVG_DIAGRAM",
    "title_hi": "एल्युमीनियम ऑक्साइड का क्रिस-क्रॉस सूत्र अभ्यास",
    "title_en": "Criss-Cross Formula Practice: Aluminium Oxide",
    "caption_hi": "संयोजकताओं की अदला-बदली से विद्युत उदासीन यौगिक सूत्र बनता है।",
    "caption_en": "Swapping valencies ensures an electrically neutral chemical formula.",
    "viewBox": "0 0 540 240",
    "elements": [
      {
        "kind": "rect",
        "x": 70,
        "y": 30,
        "width": 100,
        "height": 46,
        "rx": 8,
        "fill": "#EFF6FF",
        "stroke": "#1E3A8A",
        "strokeWidth": 2
      },
      {
        "kind": "rect",
        "x": 240,
        "y": 30,
        "width": 100,
        "height": 46,
        "rx": 8,
        "fill": "#FEF3C7",
        "stroke": "#D97706",
        "strokeWidth": 2
      },
      {
        "kind": "label",
        "x": 290,
        "y": 58,
        "text_hi": "O (ऑक्सीजन)",
        "text_en": "O (Oxygen)",
        "fill": "#B45309",
        "fontSize": 13,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "circle",
        "cx": 120,
        "cy": 118,
        "r": 22,
        "fill": "#DBEAFE",
        "stroke": "#1E3A8A",
        "strokeWidth": 2
      },
      {
        "kind": "circle",
        "cx": 290,
        "cy": 118,
        "r": 22,
        "fill": "#FDE68A",
        "stroke": "#D97706",
        "strokeWidth": 2
      },
      {
        "kind": "arrow",
        "x1": 140,
        "y1": 132,
        "x2": 270,
        "y2": 185,
        "stroke": "#1E3A8A",
        "strokeWidth": 2.2
      },
      {
        "kind": "arrow",
        "x1": 270,
        "y1": 132,
        "x2": 140,
        "y2": 185,
        "stroke": "#D97706",
        "strokeWidth": 2.2
      },
      {
        "kind": "rect",
        "x": 390,
        "y": 80,
        "width": 120,
        "height": 70,
        "rx": 10,
        "fill": "#ECFDF5",
        "stroke": "#059669",
        "strokeWidth": 2.5
      },
      {
        "kind": "circle",
        "cx": 120,
        "cy": 53,
        "r": 9,
        "fill": "#1E3A8A"
      },
      {
        "kind": "label",
        "x": 120,
        "y": 20,
        "text_hi": "(1)",
        "text_en": "(1)",
        "fill": "#1E3A8A",
        "fontSize": 13,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "circle",
        "cx": 120,
        "cy": 118,
        "r": 9,
        "fill": "#7C3AED"
      },
      {
        "kind": "label",
        "x": 75,
        "y": 122,
        "text_hi": "(2)",
        "text_en": "(2)",
        "fill": "#7C3AED",
        "fontSize": 13,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "circle",
        "cx": 290,
        "cy": 118,
        "r": 9,
        "fill": "#D97706"
      },
      {
        "kind": "label",
        "x": 335,
        "y": 122,
        "text_hi": "(3)",
        "text_en": "(3)",
        "fill": "#D97706",
        "fontSize": 13,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "circle",
        "cx": 450,
        "cy": 115,
        "r": 9,
        "fill": "#059669"
      },
      {
        "kind": "label",
        "x": 450,
        "y": 68,
        "text_hi": "(4)",
        "text_en": "(4)",
        "fill": "#059669",
        "fontSize": 13,
        "anchor": "middle",
        "bold": true
      }
    ]
  },
  "hotspots": [
    {
      "id": "h1",
      "x": 120,
      "y": 53,
      "label_code": "1",
      "answer_hi": "Al (एल्युमीनियम प्रतीक)",
      "answer_en": "Al (Aluminium symbol)",
      "options_hi": [
        "Al (एल्युमीनियम प्रतीक)",
        "3+ आवेश",
        "2- आवेश",
        "Al₂O₃ (अंतिम सूत्र)"
      ],
      "options_en": [
        "Al (Aluminium symbol)",
        "3+ charge",
        "2- charge",
        "Al₂O₃ (final formula)"
      ]
    },
    {
      "id": "h2",
      "x": 120,
      "y": 118,
      "label_code": "2",
      "answer_hi": "3+ आवेश",
      "answer_en": "3+ charge",
      "options_hi": [
        "Al (एल्युमीनियम प्रतीक)",
        "3+ आवेश",
        "2- आवेश",
        "Al₂O₃ (अंतिम सूत्र)"
      ],
      "options_en": [
        "Al (Aluminium symbol)",
        "3+ charge",
        "2- charge",
        "Al₂O₃ (final formula)"
      ]
    },
    {
      "id": "h3",
      "x": 290,
      "y": 118,
      "label_code": "3",
      "answer_hi": "2- आवेश",
      "answer_en": "2- charge",
      "options_hi": [
        "Al (एल्युमीनियम प्रतीक)",
        "3+ आवेश",
        "2- आवेश",
        "Al₂O₃ (अंतिम सूत्र)"
      ],
      "options_en": [
        "Al (Aluminium symbol)",
        "3+ charge",
        "2- charge",
        "Al₂O₃ (final formula)"
      ]
    },
    {
      "id": "h4",
      "x": 450,
      "y": 115,
      "label_code": "4",
      "answer_hi": "Al₂O₃ (अंतिम सूत्र)",
      "answer_en": "Al₂O₃ (final formula)",
      "options_hi": [
        "Al (एल्युमीनियम प्रतीक)",
        "3+ आवेश",
        "2- आवेश",
        "Al₂O₃ (अंतिम सूत्र)"
      ],
      "options_en": [
        "Al (Aluminium symbol)",
        "3+ charge",
        "2- charge",
        "Al₂O₃ (final formula)"
      ]
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000029-0003-4000-8000-000000000005', 'bseb-9-sci', 'bseb-9-sci-ch3', 'Conservation of Mass Law', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB Class 9',
    'द्रव्यमान संरक्षण के नियम का सही कथन बनाने के लिए शब्दों को क्रमबद्ध करें:',
    'Arrange the tokens in exact order to state the Law of Conservation of Mass:',
    NULL, NULL,
    'किसी रासायनिक अभिक्रिया में द्रव्यमान का न तो सृजन होता है और न ही विनाश।', 'Mass can neither be created nor destroyed in a chemical reaction.',
    'सही नियम: "Mass can neither be created nor destroyed in a chemical reaction"।', 'Exact law: "Mass can neither be created nor destroyed in a chemical reaction".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "द्रव्यमान संरक्षण का नियम बनाएँ",
  "prompt_en": "Build the Law of Conservation of Mass",
  "grammar_formula": "Subject (Mass) + Modal (can neither be created nor destroyed) + Context (in a chemical reaction)",
  "tokens": [
    "Mass",
    "can",
    "neither",
    "be",
    "created",
    "nor",
    "destroyed",
    "in",
    "a",
    "chemical",
    "reaction"
  ],
  "distractors": [
    "Volume",
    "always",
    "physical"
  ],
  "correct_sentence": "Mass can neither be created nor destroyed in a chemical reaction",
  "pronunciation_hi": "मास कैन नीदर बी क्रिएटेड नॉर डिस्ट्रॉयड इन ए केमिकल रिएक्शन"
}$json$::jsonb,
    true
  ),
  (
    '10000029-0003-4000-8000-000000000006', 'bseb-9-sci', 'bseb-9-sci-ch3', 'Constant Proportions Lab', 'PRACTICE', 'SCENARIO_LAB', 'TOPPER', 'BSEB Class 9',
    'प्रयोगशाला में $3\text{ g}$ कार्बन को $50\text{ g}$ ऑक्सीजन में जलाने पर $CO_2$ के द्रव्यमान का सही निष्कर्ष चुनें:',
    'Select the right conclusion when $3\text{ g}$ of carbon is burnt in $50\text{ g}$ of oxygen in a lab:',
    NULL, NULL,
    'कार्बन और ऑक्सीजन सदैव $3 : 8$ के निश्चित द्रव्यमान अनुपात में जुड़कर $CO_2$ बनाते हैं।', 'Carbon and oxygen always combine in the fixed $3 : 8$ mass ratio to form $CO_2$.',
    'स्थिर अनुपात के नियम से $3\text{ g}$ कार्बन केवल $8\text{ g}$ ऑक्सीजन से अभिक्रिया कर $11\text{ g } CO_2$ बनाएगा और $42\text{ g}$ ऑक्सीजन शेष बचेगी।', 'By the Law of Constant Proportions, $3\text{ g}$ carbon reacts only with $8\text{ g}$ oxygen to give $11\text{ g } CO_2$, leaving $42\text{ g}$ oxygen unused.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "PROMPT_BUILDER",
  "scene_title_hi": "कार्बन दहन — स्थिर अनुपात प्रयोगशाला",
  "scene_title_en": "Carbon Combustion — Constant Proportions Lab",
  "prompt_hi": "प्रयोग 1 में 3 g कार्बन + 8 g ऑक्सीजन → 11 g CO₂ बना। प्रयोग 2 में रोहन ने 3 g कार्बन को 50 g ऑक्सीजन के साथ जलाया। कितनी CO₂ बनेगी?",
  "prompt_en": "In Trial 1, 3 g carbon + 8 g oxygen gave 11 g CO₂. In Trial 2, Rohan burnt 3 g carbon in 50 g oxygen. How much CO₂ forms?",
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "53 g CO₂ बनेगी क्योंकि सारी ऑक्सीजन जल जाएगी",
      "label_en": "53 g CO₂ forms because all oxygen reacts"
    },
    {
      "id": "c2",
      "icon": "PenTool",
      "label_hi": "22 g CO₂ बनेगी क्योंकि ऑक्सीजन अधिक है",
      "label_en": "22 g CO₂ forms due to excess oxygen"
    },
    {
      "id": "c3",
      "icon": "Search",
      "label_hi": "केवल 11 g CO₂ बनेगी और 42 g ऑक्सीजन अप्रयुक्त बच जाएगी",
      "label_en": "Only 11 g CO₂ forms and 42 g oxygen remains unreacted"
    },
    {
      "id": "c4",
      "icon": "Sparkles",
      "label_hi": "कोई अभिक्रिया नहीं होगी क्योंकि अनुपात बराबर नहीं है",
      "label_en": "No reaction occurs because the ratio is unequal"
    }
  ],
  "correct_choice_id": "c3"
}$json$::jsonb,
    true
  ),
  (
    '10000029-0003-4000-8000-000000000007', 'bseb-9-sci', 'bseb-9-sci-ch3', 'Avogadro Constant', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'आवोगाद्रो संख्या ($N_A$) का मान कितना होता है?',
    'What is the value of Avogadro constant ($N_A$)?',
    $json$[{"key":"A","text_hi":"$6.022 \\times 10^{23}$","text_en":"$6.022 \\times 10^{23}$"},{"key":"B","text_hi":"$6.022 \\times 10^{22}$","text_en":"$6.022 \\times 10^{22}$"},{"key":"C","text_hi":"$6.022 \\times 10^{-23}$","text_en":"$6.022 \\times 10^{-23}$"},{"key":"D","text_hi":"$6.022 \\times 10^{24}$","text_en":"$6.022 \\times 10^{24}$"}]$json$::jsonb, 'A',
    '1 मोल में कणों की संख्या $10$ की धनात्मक घात $23$ होती है।', 'The power of $10$ in 1 mole is positive $23$.',
    'किसी पदार्थ के $1$ मोल में ठीक $6.022 \times 10^{23}$ कण होते हैं।', 'One mole of any substance contains exactly $6.022 \times 10^{23}$ particles.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0003-4000-8000-000000000008', 'bseb-9-sci', 'bseb-9-sci-ch3', 'Water Mass Ratio', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'शुद्ध जल ($H_2O$) में हाइड्रोजन और ऑक्सीजन के द्रव्यमानों का अनुपात सदैव कितना होता है?',
    'In pure water ($H_2O$), the ratio of mass of hydrogen to oxygen is always:',
    $json$[{"key":"A","text_hi":"$2 : 1$","text_en":"$2 : 1$"},{"key":"B","text_hi":"$1 : 8$","text_en":"$1 : 8$"},{"key":"C","text_hi":"$8 : 1$","text_en":"$8 : 1$"},{"key":"D","text_hi":"$1 : 2$","text_en":"$1 : 2$"}]$json$::jsonb, 'B',
    '$H_2 = 2 \times 1 = 2\text{ u}$ तथा $O = 16\text{ u}$; अनुपात सरल करें।', 'Simplify $2 \times 1 : 16$.',
    '$H_2 : O = 2 : 16 = 1 : 8$। ध्यान दें: परमाणु संख्या का अनुपात $2:1$ है, पर द्रव्यमान अनुपात $1:8$ है।', 'Mass ratio $H_2 : O = 2 : 16 = 1 : 8$ (whereas atom-count ratio is $2:1$).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0003-4000-8000-000000000009', 'bseb-9-sci', 'bseb-9-sci-ch3', 'Sodium Symbol', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'सोडियम तत्व का रासायनिक प्रतीक $Na$ किस लैटिन नाम से लिया गया है?',
    'The chemical symbol $Na$ for sodium is derived from which Latin name?',
    $json$[{"key":"A","text_hi":"Kalium","text_en":"Kalium"},{"key":"B","text_hi":"Ferrum","text_en":"Ferrum"},{"key":"C","text_hi":"Natrium","text_en":"Natrium"},{"key":"D","text_hi":"Aurum","text_en":"Aurum"}]$json$::jsonb, 'C',
    'इसके पहले दो अक्षर $Na$ हैं।', 'Its first two letters are $Na$.',
    'सोडियम का लैटिन नाम Natrium है जिससे इसका प्रतीक $Na$ बना।', 'Sodium’s symbol $Na$ comes from its Latin name Natrium.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0003-4000-8000-000000000010', 'bseb-9-sci', 'bseb-9-sci-ch3', 'Atomicity of Sulphur', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    'ठोस सल्फर ($S_8$) और फॉस्फोरस ($P_4$) की परमाणुकता क्रमशः कितनी होती है?',
    'The atomicity of solid sulphur ($S_8$) and phosphorus ($P_4$) are respectively:',
    $json$[{"key":"A","text_hi":"$2$ और $3$","text_en":"$2$ and $3$"},{"key":"B","text_hi":"$4$ और $8$","text_en":"$4$ and $8$"},{"key":"C","text_hi":"$1$ और $4$","text_en":"$1$ and $4$"},{"key":"D","text_hi":"$8$ और $4$","text_en":"$8$ and $4$"}]$json$::jsonb, 'D',
    'क्रम पर ध्यान दें: पहले सल्फर ($S_8$), फिर फॉस्फोरस ($P_4$) पूछा गया है।', 'Check order carefully: sulphur ($S_8$) first, then phosphorus ($P_4$).',
    '$S_8$ बहुपरमाणुक है (परमाणुकता $8$) तथा $P_4$ चतुष्परमाणुक है (परमाणुकता $4$)।', '$S_8$ has atomicity $8$ (polyatomic) and $P_4$ has atomicity $4$ (tetra-atomic).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0003-4000-8000-000000000011', 'bseb-9-sci', 'bseb-9-sci-ch3', 'Formula of Aluminium Sulphate', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    'एल्युमीनियम सल्फेट का सही रासायनिक सूत्र क्या है? ($Al^{3+}$ तथा $SO_4^{2-}$)',
    'What is the correct chemical formula of aluminium sulphate? ($Al^{3+}$ and $SO_4^{2-}$)',
    $json$[{"key":"A","text_hi":"$Al_2(SO_4)_3$","text_en":"$Al_2(SO_4)_3$"},{"key":"B","text_hi":"$Al_3(SO_4)_2$","text_en":"$Al_3(SO_4)_2$"},{"key":"C","text_hi":"$AlSO_4$","text_en":"$AlSO_4$"},{"key":"D","text_hi":"$Al_2SO_4$","text_en":"$Al_2SO_4$"}]$json$::jsonb, 'A',
    '$Al^{3+}$ और $SO_4^{2-}$ की संयोजकताओं को क्रिस-क्रॉस करें।', 'Criss-cross the charges of $Al^{3+}$ and $SO_4^{2-}$.',
    'क्रिस-क्रॉस करने पर $Al$ के नीचे $2$ और पूरे $(SO_4)$ के नीचे $3$ आता है, जिससे $Al_2(SO_4)_3$ बनता है।', 'Criss-crossing puts $2$ on $Al$ and $3$ outside $(SO_4)$, giving $Al_2(SO_4)_3$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0003-4000-8000-000000000012', 'bseb-9-sci', 'bseb-9-sci-ch3', 'Molecular Mass of HNO3', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    'नाइट्रिक अम्ल ($HNO_3$) का आण्विक द्रव्यमान कितना होता है? ($H=1, N=14, O=16$)',
    'What is the molecular mass of nitric acid ($HNO_3$)? ($H=1, N=14, O=16$)',
    $json$[{"key":"A","text_hi":"$31\\text{ u}$","text_en":"$31\\text{ u}$"},{"key":"B","text_hi":"$63\\text{ u}$","text_en":"$63\\text{ u}$"},{"key":"C","text_hi":"$47\\text{ u}$","text_en":"$47\\text{ u}$"},{"key":"D","text_hi":"$98\\text{ u}$","text_en":"$98\\text{ u}$"}]$json$::jsonb, 'B',
    '$1 + 14 + (3 \times 16)$ जोड़ें।', 'Add $1 + 14 + (3 \times 16)$.',
    '$HNO_3 = 1 + 14 + 48 = 63\text{ u}$।', '$HNO_3 = 1 + 14 + 48 = 63\text{ u}$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0003-4000-8000-000000000013', 'bseb-9-sci', 'bseb-9-sci-ch3', 'Moles in 52 g He', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB Class 9',
    '$52\text{ g}$ हीलियम ($He$) में मोलों की संख्या कितनी होगी? ($He$ का परमाणु द्रव्यमान $= 4\text{ u}$)',
    'How many moles are present in $52\text{ g}$ of helium ($He$)? (Atomic mass of $He = 4\text{ u}$)',
    $json$[{"key":"A","text_hi":"$4\\text{ mol}$","text_en":"$4\\text{ mol}$"},{"key":"B","text_hi":"$26\\text{ mol}$","text_en":"$26\\text{ mol}$"},{"key":"C","text_hi":"$13\\text{ mol}$","text_en":"$13\\text{ mol}$"},{"key":"D","text_hi":"$52\\text{ mol}$","text_en":"$52\\text{ mol}$"}]$json$::jsonb, 'C',
    'सूत्र $n = \frac{m}{M}$ का उपयोग करें।', 'Use $n = \frac{m}{M}$.',
    '$n = \frac{52}{4} = 13\text{ mol}$।', '$n = \frac{52}{4} = 13\text{ mol}$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0003-4000-8000-000000000014', 'bseb-9-sci', 'bseb-9-sci-ch3', 'Maximum Number of Atoms', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'निम्नलिखित में से किसमें परमाणुओं की संख्या सर्वाधिक है?',
    'Which of the following contains the maximum number of atoms?',
    $json$[{"key":"A","text_hi":"$18\\text{ g } H_2O$","text_en":"$18\\text{ g } H_2O$"},{"key":"B","text_hi":"$18\\text{ g } O_2$","text_en":"$18\\text{ g } O_2$"},{"key":"C","text_hi":"$18\\text{ g } CO_2$","text_en":"$18\\text{ g } CO_2$"},{"key":"D","text_hi":"$18\\text{ g } CH_4$","text_en":"$18\\text{ g } CH_4$"}]$json$::jsonb, 'D',
    'प्रत्येक में मोल $\times$ एक अणु में परमाणुओं की संख्या तुलना करें ($CH_4$ में $5$ परमाणु हैं और $M=16\text{ g}$ सबसे छोटा है)।', 'Compare moles times atoms per molecule ($CH_4$ has 5 atoms and the smallest molar mass $16\text{ g}$).',
    '$18\text{ g } CH_4 = \frac{18}{16} \times 5 \times N_A = 5.625 N_A$ परमाणु, जो $H_2O$ ($3 N_A$), $O_2$ ($1.125 N_A$) व $CO_2$ ($1.23 N_A$) से सर्वाधिक है।', '$18\text{ g } CH_4$ has $\frac{18}{16} \times 5 N_A = 5.625 N_A$ atoms, exceeding $H_2O$ ($3 N_A$), $O_2$ ($1.125 N_A$), and $CO_2$ ($1.23 N_A$).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0003-4000-8000-000000000015', 'bseb-9-sci', 'bseb-9-sci-ch3', 'Carbon-12 Standard', 'EXAM_ONLY', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'आधुनिक IUPAC प्रणाली में परमाणु द्रव्यमान मात्रक ($1\text{ u}$) का मानक किस समस्थानिक को माना गया है?',
    'In the modern IUPAC system, which isotope is taken as the standard reference for $1\text{ u}$?',
    $json$[{"key":"A","text_hi":"कार्बन-12 ($^{12}C$) के एक परमाणु का $\\frac{1}{12}$ वाँ भाग","text_en":"$\\frac{1}{12}$th the mass of one Carbon-12 ($^{12}C$) atom"},{"key":"B","text_hi":"ऑक्सीजन-16 का $\\frac{1}{16}$ वाँ भाग","text_en":"$\\frac{1}{16}$th of Oxygen-16"},{"key":"C","text_hi":"हाइड्रोजन-1 का द्रव्यमान","text_en":"Mass of Hydrogen-1"},{"key":"D","text_hi":"नाइट्रोजन-14 का $\\frac{1}{14}$ वाँ भाग","text_en":"$\\frac{1}{14}$th of Nitrogen-14"}]$json$::jsonb, 'A',
    '1961 में कार्बन का कौन-सा समस्थानिक मानक चुना गया था?', 'Which carbon isotope was adopted as the standard in 1961?',
    '1961 से $^{12}C$ परमाणु के द्रव्यमान के $\frac{1}{12}$ वें भाग को सार्वभौमिक परमाणु द्रव्यमान मात्रक ($1\text{ u}$) माना जाता है।', 'Since 1961, $\frac{1}{12}$th the mass of a Carbon-12 atom is the universal atomic mass unit ($1\text{ u}$).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0003-4000-8000-000000000016', 'bseb-9-sci', 'bseb-9-sci-ch3', 'Formula Unit Mass CaCl2', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Class 9',
    'कैल्सियम क्लोराइड ($CaCl_2$) का सूत्र इकाई द्रव्यमान कितना होगा? ($Ca=40, Cl=35.5$)',
    'What is the formula unit mass of calcium chloride ($CaCl_2$)? ($Ca=40, Cl=35.5$)',
    $json$[{"key":"A","text_hi":"$75.5\\text{ u}$","text_en":"$75.5\\text{ u}$"},{"key":"B","text_hi":"$111\\text{ u}$","text_en":"$111\\text{ u}$"},{"key":"C","text_hi":"$115.5\\text{ u}$","text_en":"$115.5\\text{ u}$"},{"key":"D","text_hi":"$100\\text{ u}$","text_en":"$100\\text{ u}$"}]$json$::jsonb, 'B',
    '$40 + 2 \times 35.5$ की गणना करें।', 'Calculate $40 + 2 \times 35.5$.',
    '$CaCl_2 = 40 + 71 = 111\text{ u}$।', '$CaCl_2 = 40 + 71 = 111\text{ u}$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0003-4000-8000-000000000017', 'bseb-9-sci', 'bseb-9-sci-ch3', 'Mass of 0.5 mol N2', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Class 9',
    '$0.5\text{ mol}$ नाइट्रोजन गैस ($N_2$) का द्रव्यमान कितना होगा? ($N = 14\text{ u}$)',
    'What is the mass of $0.5\text{ mol}$ of nitrogen gas ($N_2$)? ($N = 14\text{ u}$)',
    $json$[{"key":"A","text_hi":"$7\\text{ g}$","text_en":"$7\\text{ g}$"},{"key":"B","text_hi":"$28\\text{ g}$","text_en":"$28\\text{ g}$"},{"key":"C","text_hi":"$14\\text{ g}$","text_en":"$14\\text{ g}$"},{"key":"D","text_hi":"$56\\text{ g}$","text_en":"$56\\text{ g}$"}]$json$::jsonb, 'C',
    'ध्यान दें: $N_2$ अणु का मोलर द्रव्यमान $2 \times 14 = 28\text{ g/mol}$ है।', 'Note that molar mass of $N_2$ gas is $2 \times 14 = 28\text{ g/mol}$.',
    '$m = n \times M = 0.5 \times 28 = 14\text{ g}$।', '$m = n \times M = 0.5 \times 28 = 14\text{ g}$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0003-4000-8000-000000000018', 'bseb-9-sci', 'bseb-9-sci-ch3', 'Polyatomic Ion Recognition', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'निम्नलिखित में से कौन एक बहुपरमाणुक धनायन (Polyatomic Cation) है?',
    'Which of the following is a polyatomic cation?',
    $json$[{"key":"A","text_hi":"सल्फेट आयन ($SO_4^{2-}$)","text_en":"Sulphate ion ($SO_4^{2-}$)"},{"key":"B","text_hi":"सोडियम आयन ($Na^+$)","text_en":"Sodium ion ($Na^+$)"},{"key":"C","text_hi":"हाइड्रॉक्साइड आयन ($OH^-$)","text_en":"Hydroxide ion ($OH^-$)"},{"key":"D","text_hi":"अमोनियम आयन ($NH_4^+$)","text_en":"Ammonium ion ($NH_4^+$)"}]$json$::jsonb, 'D',
    'ऐसा आयन चुनें जिसमें एक से अधिक परमाणु हों और आवेश धनात्मक (+) हो।', 'Pick an ion with multiple atoms AND a positive (+) charge.',
    '$NH_4^+$ में $5$ परमाणु ($1\text{ N} + 4\text{ H}$) हैं और धनात्मक आवेश है, अतः यह बहुपरमाणुक धनायन है।', '$NH_4^+$ has 5 atoms and a net positive charge, making it a polyatomic cation.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0003-4000-8000-000000000019', 'bseb-9-sci', 'bseb-9-sci-ch3', 'Polyatomic Ions Definition', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB Class 9',
    'बहुपरमाणुक आयन (Polyatomic Ions) किसे कहते हैं? दो उदाहरण लिखें तथा उनसे बने दो यौगिकों के सूत्र बताएँ।',
    'What are polyatomic ions? Give two examples along with two compound formulas containing them.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    '1. **परिभाषा:** दो या अधिक परमाणुओं का ऐसा समूह जिस पर एक निश्चित नेट आवेश विद्यमान होता है और जो अभिक्रिया में एकल इकाई की तरह कार्य करता है, बहुपरमाणुक आयन कहलाता है।
2. **उदाहरण व सूत्र:** हाइड्रॉक्साइड ($OH^-$), सल्फेट ($SO_4^{2-}$), कार्बोनेट ($CO_3^{2-}$), अमोनियम ($NH_4^+$)। इनसे बने यौगिक: कैल्सियम हाइड्रॉक्साइड $Ca(OH)_2$ तथा सोडियम कार्बोनेट $Na_2CO_3$।', '1. **Definition:** A group of two or more atoms carrying a net electric charge that behaves as a single unit in chemical reactions is called a polyatomic ion.
2. **Examples & Formulas:** Hydroxide ($OH^-$), Sulphate ($SO_4^{2-}$), Carbonate ($CO_3^{2-}$), Ammonium ($NH_4^+$). Formulas: Calcium hydroxide $Ca(OH)_2$ and Sodium carbonate $Na_2CO_3$.',
    $json$[{"cue_hi":"परमाणुओं का आवेशित समूह = बहुपरमाणुक आयन","cue_en":"Charged cluster of atoms = polyatomic ion"},{"cue_hi":"उदाहरण: OH⁻, SO₄²⁻, NH₄⁺ → Ca(OH)₂, Na₂CO₃","cue_en":"Examples: OH⁻, SO₄²⁻, NH₄⁺ → Ca(OH)₂, Na₂CO₃"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"बहुपरमाणुक आयन की सटीक परिभाषा","criterion_en":"Accurate definition of polyatomic ions"},{"step_no":2,"marks":1,"criterion_hi":"दो सही उदाहरण (आवेश सहित) तथा दो यौगिक सूत्र","criterion_en":"Two valid examples with charges and two compound formulas"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0003-4000-8000-000000000020', 'bseb-9-sci', 'bseb-9-sci-ch3', 'Dalton Theory & Mole Numerical', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB Class 9',
    '(क) डाल्टन के परमाणु सिद्धांत की 4 मुख्य अभिधारणाएँ लिखें। (ख) $16\text{ g}$ ठोस सल्फर ($S_8$) में अणुओं की संख्या और $22\text{ g } CO_2$ में मोलों की संख्या ज्ञात करें। ($S=32, C=12, O=16$)',
    '(a) State 4 main postulates of Dalton’s atomic theory. (b) Calculate the number of molecules in $16\text{ g}$ of solid sulphur ($S_8$) and moles in $22\text{ g}$ of $CO_2$. ($S=32, C=12, O=16$)',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    '### (क) डाल्टन के परमाणु सिद्धांत की 4 मुख्य अभिधारणाएँ
1. सभी द्रव्य सूक्ष्म कणों (परमाणुओं) से बने होते हैं।
2. परमाणु अविभाज्य हैं जो रासायनिक अभिक्रिया में न सृजित होते हैं न नष्ट।
3. एक ही तत्व के सभी परमाणुओं का द्रव्यमान व गुणधर्म समान होते हैं; भिन्न तत्वों के भिन्न होते हैं।
4. भिन्न तत्वों के परमाणु सरल पूर्ण संख्या अनुपात में जुड़कर यौगिक बनाते हैं।

### (ख) संख्यात्मक हल
1. **$16\text{ g } S_8$ में अणुओं की संख्या:**
   - $M(S_8) = 8 \times 32 = 256\text{ g/mol}$
   - $n = \frac{16}{256} = \frac{1}{16} = 0.0625\text{ mol}$
   - $N = n \times N_A = 0.0625 \times 6.022 \times 10^{23} = 3.76 \times 10^{22}$ अणु।
2. **$22\text{ g } CO_2$ में मोल:**
   - $M(CO_2) = 12 + (2 \times 16) = 44\text{ g/mol}$
   - $n = \frac{22}{44} = 0.5\text{ mol}$।', '### (a) 4 Main Postulates of Dalton’s Atomic Theory
1. All matter is composed of tiny particles called atoms.
2. Atoms are indivisible and can neither be created nor destroyed in a chemical reaction.
3. Atoms of a given element are identical in mass and chemical properties, while different elements have different atoms.
4. Atoms combine in simple whole-number ratios to form compounds.

### (b) Numerical Solutions
1. **Molecules in $16\text{ g } S_8$:**
   - $M(S_8) = 8 \times 32 = 256\text{ g/mol}$
   - $n = \frac{16}{256} = 0.0625\text{ mol}$
   - $N = 0.0625 \times 6.022 \times 10^{23} = 3.76 \times 10^{22}$ molecules.
2. **Moles in $22\text{ g } CO_2$:**
   - $M(CO_2) = 12 + 32 = 44\text{ g/mol}$
   - $n = \frac{22}{44} = 0.5\text{ mol}$.',
    $json$[{"cue_hi":"डाल्टन: सूक्ष्म कण, अविभाज्य, समान/भिन्न तत्व, पूर्ण संख्या अनुपात","cue_en":"Dalton: tiny atoms, indivisible, identical/different elements, whole-number ratio"},{"cue_hi":"M(S₈) = 256 g/mol → N = 3.76 × 10²² अणु","cue_en":"M(S₈) = 256 g/mol → N = 3.76 × 10²² molecules"},{"cue_hi":"M(CO₂) = 44 g/mol → n = 0.5 mol","cue_en":"M(CO₂) = 44 g/mol → n = 0.5 mol"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":2,"criterion_hi":"डाल्टन सिद्धांत की 4 सटीक अभिधारणाएँ","criterion_en":"4 accurate postulates of Dalton’s theory"},{"step_no":2,"marks":1,"criterion_hi":"S₈ का मोलर द्रव्यमान (256 g/mol) व मोल (1/16)","criterion_en":"Molar mass of S₈ (256 g/mol) and moles (1/16)"},{"step_no":3,"marks":1,"criterion_hi":"S₈ के अणुओं की सही संख्या 3.76 × 10²²","criterion_en":"Correct molecule count 3.76 × 10²² for S₈"},{"step_no":4,"marks":1,"criterion_hi":"CO₂ का मोलर द्रव्यमान (44 g/mol) व अंतिम उत्तर 0.5 mol","criterion_en":"Molar mass of CO₂ (44 g/mol) and answer 0.5 mol"}]$json$::jsonb,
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
-- CHAPTER 4: BSEB-9-SCI-CH4 — Structure of the Atom
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-9-sci-ch4',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: परमाणु की संरचना",
  "title_en": "30-Second Mindmap: Structure of the Atom",
  "read_time_seconds": 30,
  "central_node": {
    "id": "sci9-4-root",
    "label_hi": "परमाणु की संरचना",
    "label_en": "Structure of the Atom",
    "subtitle_hi": "अवपरमाणुक कण · बोर कोश (2n²) · संयोजकता · समस्थानिक",
    "subtitle_en": "Sub-atomic Particles · Bohr Shells (2n²) · Valency · Isotopes"
  },
  "branches": [
    {
      "id": "sci9-4-b1",
      "label_hi": "1. तीन मौलिक कण (e⁻, p⁺, n⁰)",
      "label_en": "1. Three Fundamental Particles",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "sci9-4-b1-1",
          "label_hi": "इलेक्ट्रॉन व प्रोटॉन",
          "label_en": "Electron & Proton",
          "detail_hi": "e⁻ (-1, जे.जे. थॉमसन); p⁺ (+1, ई. गोल्डस्टीन कैनाल किरणें)।",
          "detail_en": "e⁻ (-1, J.J. Thomson); p⁺ (+1, E. Goldstein canal rays)."
        },
        {
          "id": "sci9-4-b1-2",
          "label_hi": "न्यूट्रॉन (उदासीन)",
          "label_en": "Neutron (Neutral)",
          "detail_hi": "n⁰ (आवेश 0, जेम्स चैडविक 1932); हाइड्रोजन प्रोटियम में न्यूट्रॉन नहीं होता।",
          "detail_en": "n⁰ (0 charge, J. Chadwick 1932); absent in Protium hydrogen."
        }
      ]
    },
    {
      "id": "sci9-4-b2",
      "label_hi": "2. परमाणु के 3 मॉडल",
      "label_en": "2. Three Atomic Models",
      "color": "#059669",
      "children": [
        {
          "id": "sci9-4-b2-1",
          "label_hi": "थॉमसन व रदरफोर्ड",
          "label_en": "Thomson & Rutherford",
          "detail_hi": "तरबूज मॉडल; रदरफोर्ड स्वर्ण-पन्नी अल्फा प्रकीर्णन से नाभिक (Nucleus) की खोज।",
          "detail_en": "Watermelon model; Rutherford gold-foil experiment discovered the nucleus."
        },
        {
          "id": "sci9-4-b2-2",
          "label_hi": "बोर का विविक्त कक्षा मॉडल",
          "label_en": "Bohr’s Discrete Orbits",
          "detail_hi": "K(2), L(8), M(18), N(32) ऊर्जा स्तरों में इलेक्ट्रॉन विकिरण किए बिना घूमते हैं।",
          "detail_en": "Electrons revolve in K(2), L(8), M(18), N(32) shells without radiating energy."
        }
      ]
    },
    {
      "id": "sci9-4-b3",
      "label_hi": "3. इलेक्ट्रॉनिक विन्यास व संयोजकता",
      "label_en": "3. Configuration & Valency",
      "color": "#D97706",
      "formula_latex": "\\text{Max } e^- = 2n^2",
      "children": [
        {
          "id": "sci9-4-b3-1",
          "label_hi": "बोर-बरी नियम (अष्टक)",
          "label_en": "Bohr-Bury & Octet Rule",
          "detail_hi": "बाह्यतम कोश में अधिकतम 8 इलेक्ट्रॉन; Na = 2,8,1 व Cl = 2,8,7।",
          "detail_en": "Outermost shell holds max 8 electrons; Na = 2,8,1 and Cl = 2,8,7."
        },
        {
          "id": "sci9-4-b3-2",
          "label_hi": "संयोजकता गणना",
          "label_en": "Valency Rule",
          "detail_hi": "यदि बाह्य e⁻ ≤ 4 तो संयोजकता वही; यदि > 4 तो (8 - बाह्य e⁻)।",
          "detail_en": "If outer e⁻ ≤ 4, valency = outer e⁻; if > 4, valency = 8 - outer e⁻."
        }
      ]
    },
    {
      "id": "sci9-4-b4",
      "label_hi": "4. Z, A, समस्थानिक व समभारिक",
      "label_en": "4. Z, A, Isotopes & Isobars",
      "color": "#7C3AED",
      "formula_latex": "A = Z + N",
      "children": [
        {
          "id": "sci9-4-b4-1",
          "label_hi": "समस्थानिक (समान Z, भिन्न A)",
          "label_en": "Isotopes (Same Z, Diff A)",
          "detail_hi": "¹H, ²H, ³H तथा Cl-35 (75%), Cl-37 (25%) → औसत 35.5 u।",
          "detail_en": "¹H, ²H, ³H and Cl-35 (75%), Cl-37 (25%) → average 35.5 u."
        },
        {
          "id": "sci9-4-b4-2",
          "label_hi": "समभारिक (समान A, भिन्न Z)",
          "label_en": "Isobars (Same A, Diff Z)",
          "detail_hi": "आर्गन (Z=18, A=40) व कैल्सियम (Z=20, A=40)।",
          "detail_en": "Argon (Z=18, A=40) and Calcium (Z=20, A=40)."
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "sci9-4-sec1-subatomic",
    "order": 1,
    "heading_hi": "1. परमाणु की विभाज्यता और तीन अवपरमाणुक कण (e⁻, p⁺, n⁰)",
    "heading_en": "1. Charged Particles in Matter: Electron, Proton & Neutron",
    "analogy_hi": "बिहार की सूखी सर्दी में जब आप सूखे बालों में प्लास्टिक की कंघी फेरकर कागज के छोटे टुकड़ों के पास लाते हैं, तो टुकड़े कंघी से चिपक जाते हैं! यह सिद्ध करता है कि परमाणु डाल्टन के अनुसार अविभाज्य नहीं, बल्कि **आवेशित कणों** (इलेक्ट्रॉन व प्रोटॉन) से मिलकर बना है।",
    "analogy_en": "On a dry Bihar winter morning, running a plastic comb through dry hair makes it attract tiny paper bits! This simple everyday spark proves atoms are not indivisible — they contain **charged sub-atomic particles**.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "परमाणु के तीनों मौलिक कणों की संपूर्ण तुलना",
      "title_en": "Complete Comparison of the 3 Sub-atomic Particles",
      "caption_hi": "प्रोटॉन और न्यूट्रॉन नाभिक में रहते हैं (न्यूक्लिऑन); इलेक्ट्रॉन नाभिक के चारों ओर कक्षाओं में घूमते हैं।",
      "caption_en": "Protons and neutrons reside in the nucleus (nucleons); electrons revolve in outer shells.",
      "headers_hi": [
        "कण",
        "प्रतीक",
        "खोजकर्ता (वर्ष)",
        "सापेक्ष आवेश",
        "सापेक्ष द्रव्यमान व स्थान"
      ],
      "headers_en": [
        "Particle",
        "Symbol",
        "Discoverer (Year)",
        "Relative Charge",
        "Relative Mass & Location"
      ],
      "rows": [
        {
          "cells_hi": [
            "इलेक्ट्रॉन",
            "e⁻",
            "जे.जे. थॉमसन (1897)",
            "-1 (ऋणात्मक)",
            "नगण्य (1/2000 u) · नाभिक के बाहर कक्षा में"
          ],
          "cells_en": [
            "Electron",
            "e⁻",
            "J.J. Thomson (1897)",
            "-1 (Negative)",
            "Negligible (~1/2000 u) · Orbits outside nucleus"
          ]
        },
        {
          "cells_hi": [
            "प्रोटॉन",
            "p⁺",
            "ई. गोल्डस्टीन (1886)",
            "+1 (धनात्मक)",
            "1 u · नाभिक (Nucleus) के भीतर"
          ],
          "cells_en": [
            "Proton",
            "p⁺",
            "E. Goldstein (1886)",
            "+1 (Positive)",
            "1 u · Inside the nucleus"
          ]
        },
        {
          "cells_hi": [
            "न्यूट्रॉन",
            "n⁰",
            "जेम्स चैडविक (1932)",
            "0 (उदासीन)",
            "1 u · नाभिक के भीतर (प्रोटियम में अनुपस्थित)"
          ],
          "cells_en": [
            "Neutron",
            "n⁰",
            "James Chadwick (1932)",
            "0 (Neutral)",
            "1 u · Inside nucleus (absent in Protium)"
          ]
        }
      ]
    },
    "concept_md_hi": "### अवपरमाणुक कणों की खोज का रोचक इतिहास\n1. **कैनाल किरणें और प्रोटॉन (1886):** ई. गोल्डस्टीन ने विसर्जन नलिका में धनावेशित **कैनाल किरणों** की खोज की, जिससे **प्रोटॉन ($p^+$)** का पता चला। प्रोटॉन का द्रव्यमान इलेक्ट्रॉन से लगभग $2000$ गुना अधिक होता है।\n2. **इलेक्ट्रॉन (1897):** जे.जे. थॉमसन ने कैथोड किरणों के अध्ययन से ऋणावेशित **इलेक्ट्रॉन ($e^-$)** की खोज की। एक उदासीन परमाणु में प्रोटॉन की संख्या $=$ इलेक्ट्रॉन की संख्या।\n3. **न्यूट्रॉन (1932):** जेम्स चैडविक ने आवेशरहित कण **न्यूट्रॉन ($n^0$)** की खोज की जिसका द्रव्यमान लगभग प्रोटॉन के बराबर ($1\\text{ u}$) होता है। **हाइड्रोजन ($^1_1H$)** को छोड़कर शेष सभी तत्वों के नाभिक में न्यूट्रॉन उपस्थित रहते हैं।",
    "concept_md_en": "### Discovery of Sub-atomic Particles\n1. **Canal Rays & Proton (1886):** E. Goldstein discovered positively charged radiations called **canal rays** in a gas discharge tube, leading to the **proton ($p^+$)**, roughly $2000$ times heavier than an electron.\n2. **Electron (1897):** J.J. Thomson identified the negatively charged **electron ($e^-$)**. In any neutral atom, number of protons equals number of electrons.\n3. **Neutron (1932):** James Chadwick discovered the neutral **neutron ($n^0$)** having nearly the same mass as a proton ($1\\text{ u}$). Neutrons occur in the nucleus of every atom except ordinary **hydrogen ($^1_1H$)**.",
    "exam_tip_hi": "BSEB का लोकप्रिय स्मृति सूत्र — **\"ईंट पर नाच\"**: ईं = इलेक्ट्रॉन (थॉमसन), प = प्रोटॉन (गोल्डस्टीन/रदरफोर्ड), ना = न्यूट्रॉन (चैडविक)!",
    "exam_tip_en": "Classic Hindi mnemonic **\"Eent Par Nach\"**: Electron (Thomson), Proton (Goldstein/Rutherford), Neutron (Chadwick)!",
    "glossary_terms": [
      {
        "term_hi": "कैनाल किरणें (Canal Rays)",
        "term_en": "Canal Rays",
        "pronunciation_hi": "कैनाल रेज",
        "definition_hi": "ई. गोल्डस्टीन (1886) द्वारा खोजी गई धनावेशित विकिरण किरणें जिनसे प्रोटॉन की खोज हुई।",
        "definition_en": "Positively charged radiations discovered by E. Goldstein (1886) leading to the proton."
      },
      {
        "term_hi": "न्यूक्लिऑन (Nucleons)",
        "term_en": "Nucleons",
        "pronunciation_hi": "न्यूक्लिऑन",
        "definition_hi": "परमाणु के नाभिक के अंदर उपस्थित प्रोटॉन व न्यूट्रॉन को सम्मिलित रूप से न्यूक्लिऑन कहते हैं।",
        "definition_en": "Collective name for protons and neutrons residing inside an atomic nucleus."
      }
    ],
    "quick_check": {
      "q_hi": "किस एकमात्र तत्व के सामान्य परमाणु के नाभिक में न्यूट्रॉन नहीं होता?",
      "q_en": "Which single element has no neutron in the nucleus of its ordinary atom?",
      "answer_hi": "हाइड्रोजन का सामान्य समस्थानिक प्रोटियम ($^1_1H$) जिसमें 1 प्रोटॉन, 1 इलेक्ट्रॉन और 0 न्यूट्रॉन होते हैं।",
      "answer_en": "Ordinary hydrogen — Protium ($^1_1H$), which has 1 proton, 1 electron, and 0 neutrons."
    }
  },
  {
    "id": "sci9-4-sec2-models",
    "order": 2,
    "heading_hi": "2. थॉमसन, रदरफोर्ड (स्वर्ण-पन्नी प्रयोग) और नील्स बोर का परमाणु मॉडल",
    "heading_en": "2. Thomson, Rutherford (Gold-Foil) & Niels Bohr Atomic Models",
    "analogy_hi": "गर्मियों में बिहार के **तरबूज** को काटने पर लाल गूदा धनावेश और उसमें धँसे काले बीज इलेक्ट्रॉन जैसे दिखते हैं — यही **थॉमसन मॉडल** था! फिर रदरफोर्ड ने पाया कि परमाणु लगभग खाली फुटबॉल मैदान जैसा है जिसके ठीक केंद्र में एक नन्हा-सा **नाभिक** है। और **नील्स बोर** ने समझाया कि इलेक्ट्रॉन ठीक सौरमंडल के ग्रहों की तरह तय कक्षाओं (K, L, M, N) में घूमते हैं।",
    "analogy_en": "Slice a summer **watermelon**: the red pulp is positive charge and embedded black seeds are electrons — that was **Thomson’s model**! Rutherford proved the atom is mostly empty like a stadium with a tiny central **nucleus**, and **Niels Bohr** placed electrons in fixed energy tracks (K, L, M, N).",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "नील्स बोर का परमाणु मॉडल — सोडियम (Na, Z = 11: K=2, L=8, M=1)",
      "title_en": "Niels Bohr Atomic Model — Sodium (Na, Z = 11: K=2, L=8, M=1)",
      "caption_hi": "नाभिक के चारों ओर K(n=1), L(n=2), M(n=3) विविक्त कक्षाएँ जिनमें अधिकतम 2n² इलेक्ट्रॉन रहते हैं।",
      "caption_en": "Discrete energy shells K(n=1), L(n=2), M(n=3) around the nucleus holding up to 2n² electrons.",
      "viewBox": "0 0 560 280",
      "elements": [
        {
          "kind": "circle",
          "cx": 220,
          "cy": 140,
          "r": 105,
          "fill": "none",
          "stroke": "#7C3AED",
          "strokeWidth": 2
        },
        {
          "kind": "circle",
          "cx": 220,
          "cy": 140,
          "r": 72,
          "fill": "none",
          "stroke": "#059669",
          "strokeWidth": 2
        },
        {
          "kind": "circle",
          "cx": 220,
          "cy": 140,
          "r": 42,
          "fill": "none",
          "stroke": "#1E3A8A",
          "strokeWidth": 2
        },
        {
          "kind": "circle",
          "cx": 220,
          "cy": 140,
          "r": 20,
          "fill": "#FEF3C7",
          "stroke": "#DC2626",
          "strokeWidth": 2.5
        },
        {
          "kind": "label",
          "x": 220,
          "y": 144,
          "text_hi": "11p+ 12n",
          "text_en": "11p+ 12n",
          "fill": "#991B1B",
          "fontSize": 9,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "circle",
          "cx": 220,
          "cy": 98,
          "r": 5,
          "fill": "#1E3A8A"
        },
        {
          "kind": "circle",
          "cx": 220,
          "cy": 182,
          "r": 5,
          "fill": "#1E3A8A"
        },
        {
          "kind": "circle",
          "cx": 220,
          "cy": 68,
          "r": 5,
          "fill": "#059669"
        },
        {
          "kind": "circle",
          "cx": 220,
          "cy": 212,
          "r": 5,
          "fill": "#059669"
        },
        {
          "kind": "circle",
          "cx": 148,
          "cy": 140,
          "r": 5,
          "fill": "#059669"
        },
        {
          "kind": "circle",
          "cx": 292,
          "cy": 140,
          "r": 5,
          "fill": "#059669"
        },
        {
          "kind": "circle",
          "cx": 169,
          "cy": 89,
          "r": 5,
          "fill": "#059669"
        },
        {
          "kind": "circle",
          "cx": 271,
          "cy": 89,
          "r": 5,
          "fill": "#059669"
        },
        {
          "kind": "circle",
          "cx": 169,
          "cy": 191,
          "r": 5,
          "fill": "#059669"
        },
        {
          "kind": "circle",
          "cx": 271,
          "cy": 191,
          "r": 5,
          "fill": "#059669"
        },
        {
          "kind": "circle",
          "cx": 325,
          "cy": 140,
          "r": 6,
          "fill": "#7C3AED"
        },
        {
          "kind": "arrow",
          "x1": 375,
          "y1": 65,
          "x2": 245,
          "y2": 128,
          "stroke": "#DC2626",
          "strokeWidth": 1.8
        },
        {
          "kind": "label",
          "x": 382,
          "y": 69,
          "text_hi": "नाभिक (11p⁺, 12n⁰)",
          "text_en": "Nucleus (11p⁺, 12n⁰)",
          "fill": "#DC2626",
          "fontSize": 12,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "arrow",
          "x1": 375,
          "y1": 105,
          "x2": 262,
          "y2": 118,
          "stroke": "#1E3A8A",
          "strokeWidth": 1.8
        },
        {
          "kind": "label",
          "x": 382,
          "y": 109,
          "text_hi": "K कोश (n=1): 2 e⁻",
          "text_en": "K Shell (n=1): 2 e⁻",
          "fill": "#1E3A8A",
          "fontSize": 12,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "arrow",
          "x1": 375,
          "y1": 145,
          "x2": 298,
          "y2": 145,
          "stroke": "#059669",
          "strokeWidth": 1.8
        },
        {
          "kind": "label",
          "x": 382,
          "y": 149,
          "text_hi": "L कोश (n=2): 8 e⁻",
          "text_en": "L Shell (n=2): 8 e⁻",
          "fill": "#059669",
          "fontSize": 12,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "arrow",
          "x1": 375,
          "y1": 185,
          "x2": 328,
          "y2": 150,
          "stroke": "#7C3AED",
          "strokeWidth": 1.8
        },
        {
          "kind": "label",
          "x": 382,
          "y": 189,
          "text_hi": "M कोश (n=3): 1 संयोजक e⁻",
          "text_en": "M Shell (n=3): 1 valence e⁻",
          "fill": "#7C3AED",
          "fontSize": 12,
          "anchor": "start",
          "bold": true
        }
      ]
    },
    "concept_md_hi": "### तीनों परमाणु मॉडलों का क्रमिक विकास\n1. **थॉमसन का मॉडल (1904):** परमाणु धनावेशित गोले का बना है जिसमें इलेक्ट्रॉन धँसे रहते हैं (तरबूज/क्रिसमस पुडिंग)। धनावेश $=$ ऋणावेश, अतः परमाणु विद्युत उदासीन होता है। **सीमा:** यह रदरफोर्ड के अल्फा प्रकीर्णन प्रयोग की व्याख्या नहीं कर सका।\n2. **रदरफोर्ड का स्वर्ण-पन्नी प्रयोग (1911):** तेज गति वाले धनावेशित $\\alpha$-कणों ($He^{2+}$) की सोने की अत्यंत पतली पन्नी ($1000$ परमाणु मोटी) पर बौछार की:\n   - **अधिकतर $\\alpha$-कण सीधे निकल गए** $\\Rightarrow$ परमाणु का अधिकांश भाग **खाली** है।\n   - **कुछ कण छोटे कोणों से विक्षेपित हुए** $\\Rightarrow$ धनावेश बहुत कम स्थान में केंद्रित है।\n   - **12,000 में से 1 कण $180^\\circ$ पर वापस लौटा** $\\Rightarrow$ संपूर्ण धनावेश व द्रव्यमान अत्यंत छोटे **नाभिक (Nucleus)** में केंद्रित है (त्रिज्या परमाणु से $10^5$ गुना छोटी)।\n   - **रदरफोर्ड की कमी:** वृत्ताकार कक्षा में त्वरित इलेक्ट्रॉन को ऊर्जा विकिरण कर नाभिक में गिर जाना चाहिए था, अतः यह परमाणु के **स्थायित्व** को नहीं समझा सका।\n3. **नील्स बोर का मॉडल (1913):**\n   - इलेक्ट्रॉन केवल कुछ निश्चित **विविक्त कक्षाओं (Discrete Orbits)** में ही चक्कर लगाते हैं।\n   - इन कक्षाओं ($K, L, M, N$ या $n = 1, 2, 3, 4$) में चक्कर लगाते समय इलेक्ट्रॉन ऊर्जा का विकिरण नहीं करते, जिससे परमाणु स्थायी रहता है।",
    "concept_md_en": "### Evolution of the Three Atomic Models\n1. **Thomson’s Model (1904):** Atom is a positively charged sphere with electrons embedded like seeds in a watermelon. Total positive charge equals negative charge, making atoms neutral. **Limitation:** Could not explain Rutherford’s alpha-scattering results.\n2. **Rutherford’s Gold-Foil Experiment (1911):** Bombarded a ultra-thin gold foil ($\\sim 1000$ atoms thick) with fast-moving $\\alpha$-particles ($He^{2+}$):\n   - **Most $\\alpha$-particles passed straight through** $\\Rightarrow$ Most of the atom is **empty space**.\n   - **A few deflected by small angles** $\\Rightarrow$ Positive charge occupies very little volume.\n   - **1 in 12,000 rebounded by $180^\\circ$** $\\Rightarrow$ All positive charge and mass sit in a tiny dense **nucleus** ($10^5$ times smaller in radius than the atom).\n   - **Drawback:** An accelerating revolving electron should radiate energy and spiral into the nucleus, so Rutherford could not explain atomic **stability**.\n3. **Niels Bohr’s Model (1913):**\n   - Only certain special **discrete orbits** are allowed inside the atom.\n   - While revolving in these fixed energy levels ($K, L, M, N$ or $n = 1, 2, 3, 4$), electrons do NOT radiate energy, explaining atomic stability.",
    "exam_tip_hi": "BSEB का बार-बार पूछा जाने वाला प्रश्न: \"रदरफोर्ड ने सोने की ही पन्नी क्यों चुनी?\" उत्तर: सोना सर्वाधिक आघातवर्ध्य है जिससे केवल $1000$ परमाणु जितनी पतली परत बनाई जा सकी।",
    "exam_tip_en": "Frequent BSEB question: \"Why did Rutherford select gold foil?\" Answer: Gold is the most malleable metal, allowing a foil only ~1000 atoms thick.",
    "glossary_terms": [
      {
        "term_hi": "नाभिक (Nucleus)",
        "term_en": "Nucleus",
        "pronunciation_hi": "न्यूक्लियस",
        "definition_hi": "परमाणु का अत्यंत छोटा, सघन व धनावेशित केंद्र जहाँ प्रोटॉन व न्यूट्रॉन स्थित होते हैं।",
        "definition_en": "Tiny, dense, positively charged central core of an atom holding protons and neutrons."
      },
      {
        "term_hi": "अल्फा कण (Alpha Particle)",
        "term_en": "Alpha Particle",
        "pronunciation_hi": "अल्फा पार्टिकल",
        "definition_hi": "द्वि-आवेशित हीलियम आयन (He²⁺) जिसका द्रव्यमान 4 u होता है।",
        "definition_en": "Doubly-charged helium ion (He²⁺) with a mass of 4 u."
      }
    ],
    "quick_check": {
      "q_hi": "रदरफोर्ड के प्रयोग में लगभग 12,000 में से 1 अल्फा कण वापस क्यों लौट आया?",
      "q_en": "Why did roughly 1 out of every 12,000 alpha particles rebound in Rutherford’s experiment?",
      "answer_hi": "क्योंकि परमाणु का संपूर्ण धनावेश और द्रव्यमान केंद्र के अत्यंत छोटे व सघन नाभिक में केंद्रित है जिससे सीधा टकराने पर α-कण प्रतिकर्षित होकर लौट आया।",
      "answer_en": "Because the entire positive charge and mass are concentrated in an extremely small, dense central nucleus that repelled head-on α-particles back."
    }
  },
  {
    "id": "sci9-4-sec3-shells-valency",
    "order": 3,
    "heading_hi": "3. बोर-बरी नियम ($2n^2$), इलेक्ट्रॉनिक विन्यास और संयोजकता",
    "heading_en": "3. Bohr-Bury Rule ($2n^2$), Electronic Configuration & Valency",
    "analogy_hi": "जैसे बिहार के किसी शादी के मंडप में पहली पंक्ति में केवल **2 कुर्सी (K)**, दूसरी में **8 कुर्सी (L)** और तीसरी में **18 कुर्सी (M)** लगी हों — नए मेहमान (इलेक्ट्रॉन) हमेशा अंदर की पंक्ति भरने के बाद ही अगली पंक्ति में बैठते हैं! और हर परमाणु अपनी सबसे बाहरी पंक्ति में 8 (अष्टक) पूरे करने की कोशिश करता है।",
    "analogy_en": "Imagine seating rows in a Bihar wedding pandal: Row 1 holds **2 seats (K)**, Row 2 holds **8 seats (L)**, Row 3 holds **18 seats (M)** — guests (electrons) always fill inner rows first! Every atom strives to complete 8 seats (octet) in its outermost row.",
    "visual_diagram": {
      "type": "FORMULA_CARD",
      "title_hi": "कोश क्षमता, द्रव्यमान संख्या और संयोजकता के सूत्र",
      "title_en": "Formulas: Shell Capacity, Mass Number & Valency",
      "formulas": [
        {
          "latex": "\\text{Max electrons in shell } n = 2n^2",
          "meaning_hi": "बोर-बरी नियम: K(n=1)=2, L(n=2)=8, M(n=3)=18, N(n=4)=32",
          "meaning_en": "Bohr-Bury rule: K(1)=2, L(2)=8, M(3)=18, N(4)=32",
          "unit": "electrons",
          "example_hi": "M कोश (n=3) में अधिकतम इलेक्ट्रॉन = 2 × 3² = 18",
          "example_en": "Max electrons in M shell (n=3) = 2 × 3² = 18"
        },
        {
          "latex": "A = Z + N",
          "meaning_hi": "द्रव्यमान संख्या (A) = प्रोटॉन संख्या (Z) + न्यूट्रॉन संख्या (N)",
          "meaning_en": "Mass number (A) = Atomic number (Z) + Neutrons (N)",
          "unit": "nucleons",
          "example_hi": "सोडियम (²³₁₁Na): Z = 11, A = 23 → न्यूट्रॉन N = 23 - 11 = 12",
          "example_en": "Sodium (²³₁₁Na): Z = 11, A = 23 → Neutrons N = 23 - 11 = 12"
        },
        {
          "latex": "\\text{Valency} = \\begin{cases} v & \\text{if } v \\le 4 \\\\ 8 - v & \\text{if } v > 4 \\end{cases}",
          "meaning_hi": "बाह्यतम कोश में v इलेक्ट्रॉन होने पर संयोजकता नियम (अष्टक पूर्णता)",
          "meaning_en": "Valency rule from outermost valence electrons v (octet completion)",
          "unit": "combining capacity",
          "example_hi": "Mg (2,8,2) → संयोजकता 2; Cl (2,8,7) → संयोजकता 8 - 7 = 1; Ar (2,8,8) → 0",
          "example_en": "Mg (2,8,2) → valency 2; Cl (2,8,7) → valency 8 - 7 = 1; Ar (2,8,8) → 0"
        }
      ]
    },
    "concept_md_hi": "### बोर-बरी योजना के 3 नियम\n1. किसी कक्षा में अधिकतम इलेक्ट्रॉनों की संख्या $2n^2$ होती है ($K=2, L=8, M=18, N=32$)।\n2. **सबसे बाहरी कोश में अधिकतम $8$ इलेक्ट्रॉन** ही रह सकते हैं (अष्टक नियम)। इसीलिए पोटैशियम ($Z=19$) का विन्यास $2, 8, 8, 1$ और कैल्सियम ($Z=20$) का $2, 8, 8, 2$ होता है ($2, 8, 9$ नहीं!)।\n3. अंदर के कोश पूर्णतः भरने के बाद ही इलेक्ट्रॉन अगले बाहरी कोश में जाते हैं।\n\n### परमाणु संख्या 1 से 18 तक प्रमुख विन्यास व संयोजकता\n- **अक्रिय गैसें (संयोजकता = 0):** हीलियम $He (2)$, निऑन $Ne (2, 8)$, आर्गन $Ar (2, 8, 8)$।\n- **धातुएँ (इलेक्ट्रॉन त्यागती हैं):** $Li (2,1) \\rightarrow 1$, $Na (2,8,1) \\rightarrow 1$, $Mg (2,8,2) \\rightarrow 2$, $Al (2,8,3) \\rightarrow 3$।\n- **अधातुएँ (इलेक्ट्रॉन ग्रहण/साझा करती हैं):** $C (2,4) \\rightarrow 4$, $N (2,5) \\rightarrow 8-5=3$, $O (2,6) \\rightarrow 8-6=2$, $F (2,7) \\rightarrow 8-7=1$, $Cl (2,8,7) \\rightarrow 8-7=1$।\n- **$Na^+$ आयन का विशेष प्रश्न:** $Na (Z=11)$ का विन्यास $2,8,1$ है; 1 इलेक्ट्रॉन त्यागकर $Na^+$ का विन्यास **$2, 8$** हो जाता है, जिसके K और L दोनों कोश पूरी तरह भरे होते हैं!",
    "concept_md_en": "### 3 Rules of the Bohr-Bury Scheme\n1. Maximum electrons in shell $n$ is $2n^2$ ($K=2, L=8, M=18, N=32$).\n2. **Outermost shell cannot hold more than $8$ electrons** (Octet rule). Thus Potassium ($Z=19$) is $2, 8, 8, 1$ and Calcium ($Z=20$) is $2, 8, 8, 2$ (NOT $2, 8, 9$!).\n3. Inner shells must be completely filled before outer shells begin filling.\n\n### Key Configurations & Valencies ($Z = 1$ to $18$)\n- **Noble gases (Valency = 0):** $He (2)$, $Ne (2, 8)$, $Ar (2, 8, 8)$.\n- **Metals (lose electrons):** $Li (2,1) \\rightarrow 1$, $Na (2,8,1) \\rightarrow 1$, $Mg (2,8,2) \\rightarrow 2$, $Al (2,8,3) \\rightarrow 3$.\n- **Non-metals (gain/share):** $C (2,4) \\rightarrow 4$, $N (2,5) \\rightarrow 3$, $O (2,6) \\rightarrow 2$, $F (2,7) \\rightarrow 1$, $Cl (2,8,7) \\rightarrow 1$.\n- **Classic $Na^+$ question:** Neutral $Na (2,8,1)$ loses 1 electron to form $Na^+ (2,8)$, whose K and L shells are completely filled!",
    "exam_tip_hi": "BSEB टॉपर अलर्ट: **क्लोरीन ($Z=17: 2,8,7$)** की संयोजकता $7$ नहीं, बल्कि **$8 - 7 = 1$** होती है। इसी तरह ऑक्सीजन ($2,6$) की संयोजकता $2$ है।",
    "exam_tip_en": "BSEB topper alert: Valency of **Chlorine ($2,8,7$)** is **$8 - 7 = 1$**, NOT $7$! Similarly, valency of Oxygen ($2,6$) is $2$.",
    "glossary_terms": [
      {
        "term_hi": "संयोजकता (Valency)",
        "term_en": "Valency",
        "pronunciation_hi": "वैलेंसी",
        "definition_hi": "किसी तत्व के परमाणु की अष्टक पूरा करने हेतु इलेक्ट्रॉन त्यागने, ग्रहण करने या साझा करने की संयोजन क्षमता।",
        "definition_en": "Combining capacity of an atom determined by electrons lost, gained, or shared to complete an octet."
      },
      {
        "term_hi": "संयोजकता इलेक्ट्रॉन",
        "term_en": "Valence Electrons",
        "pronunciation_hi": "वैलेंस इलेक्ट्रॉन्स",
        "definition_hi": "किसी परमाणु के सबसे बाहरी कोश में उपस्थित इलेक्ट्रॉन।",
        "definition_en": "Electrons present in the outermost shell of an atom."
      }
    ],
    "quick_check": {
      "q_hi": "यदि किसी तत्व का परमाणु क्रमांक Z = 16 (सल्फर) है, तो उसका इलेक्ट्रॉनिक विन्यास और संयोजकता क्या होगी?",
      "q_en": "If an element has atomic number Z = 16 (Sulphur), what are its electronic configuration and valency?",
      "answer_hi": "विन्यास = 2, 8, 6; चूँकि बाह्य कोश में 6 इलेक्ट्रॉन हैं, अतः संयोजकता = 8 - 6 = 2।",
      "answer_en": "Configuration = 2, 8, 6; since outer shell has 6 electrons, valency = 8 - 6 = 2."
    }
  },
  {
    "id": "sci9-4-sec4-isotopes-isobars",
    "order": 4,
    "heading_hi": "4. समस्थानिक (Isotopes), औसत परमाणु द्रव्यमान और समभारिक (Isobars)",
    "heading_en": "4. Isotopes, Fractional Atomic Mass & Isobars",
    "analogy_hi": "जैसे एक ही माता-पिता के तीन जुड़वाँ भाइयों के चेहरे व गुण बिल्कुल एक जैसे हों पर वजन अलग-अलग हो, वैसे ही **समस्थानिक (Isotopes)** एक ही तत्व के परमाणु हैं जिनकी परमाणु संख्या समान (रासायनिक गुण समान) पर द्रव्यमान संख्या भिन्न होती है!",
    "analogy_en": "Like three siblings from the same family sharing identical identity yet having slightly different weights, **isotopes** are atoms of the same element having the same atomic number (identical chemistry) but different mass numbers!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "समस्थानिक (Isotopes) बनाम समभारिक (Isobars)",
      "title_en": "Isotopes vs Isobars — Complete Comparison",
      "caption_hi": "समस्थानिक = समान स्थान (समान Z); समभारिक = समान भार (समान A)।",
      "caption_en": "Isotopes = same atomic number Z; Isobars = same mass number A.",
      "headers_hi": [
        "आधार",
        "समस्थानिक (Isotopes)",
        "समभारिक (Isobars)"
      ],
      "headers_en": [
        "Basis",
        "Isotopes",
        "Isobars"
      ],
      "rows": [
        {
          "cells_hi": [
            "परिभाषा",
            "एक ही तत्व के परमाणु जिनकी Z समान पर A भिन्न हो",
            "भिन्न तत्वों के परमाणु जिनकी A समान पर Z भिन्न हो"
          ],
          "cells_en": [
            "Definition",
            "Atoms of same element with same Z, different A",
            "Atoms of different elements with same A, different Z"
          ]
        },
        {
          "cells_hi": [
            "प्रोटॉन व न्यूट्रॉन",
            "प्रोटॉन समान, न्यूट्रॉन की संख्या भिन्न",
            "प्रोटॉन भिन्न, पर (p + n) योग समान"
          ],
          "cells_en": [
            "Protons & Neutrons",
            "Same protons, different number of neutrons",
            "Different protons, same total (p + n)"
          ]
        },
        {
          "cells_hi": [
            "रासायनिक गुण",
            "समान (इलेक्ट्रॉनिक विन्यास समान)",
            "भिन्न (इलेक्ट्रॉनिक विन्यास भिन्न)"
          ],
          "cells_en": [
            "Chemical Properties",
            "Identical (same electronic configuration)",
            "Different (different electronic configurations)"
          ]
        },
        {
          "cells_hi": [
            "प्रमुख उदाहरण",
            "¹H (प्रोटियम), ²H (ड्यूटीरियम), ³H (ट्राइटियम); ³⁵Cl व ³⁷Cl",
            "⁴⁰₁₈Ar (आर्गन) और ⁴⁰₂₀Ca (कैल्सियम)"
          ],
          "cells_en": [
            "Key Examples",
            "¹H (Protium), ²H (Deuterium), ³H (Tritium); ³⁵Cl & ³⁷Cl",
            "⁴⁰₁₈Ar (Argon) and ⁴⁰₂₀Ca (Calcium)"
          ]
        }
      ]
    },
    "concept_md_hi": "### क्लोरीन का औसत परमाणु द्रव्यमान $35.5\\text{ u}$ क्यों होता है?\nप्रकृति में क्लोरीन के दो समस्थानिक $^{35}_{17}Cl$ ($75\\%$) और $^{37}_{17}Cl$ ($25\\%$) के $3:1$ अनुपात में पाए जाते हैं:\n$$\\text{Average Atomic Mass} = \\left(35 \\times \\frac{75}{100}\\right) + \\left(37 \\times \\frac{25}{100}\\right) = 26.25 + 9.25 = 35.5\\text{ u}$$\n\n### समस्थानिकों के 3 अति महत्वपूर्ण अनुप्रयोग (BSEB पक्का प्रश्न!)\n1. **यूरेनियम ($U\\text{-}235$) का समस्थानिक:** परमाणु भट्टी (Nuclear Reactor) में ईंधन के रूप में विद्युत उत्पादन हेतु।\n2. **कोबाल्ट ($Co\\text{-}60$) का समस्थानिक:** कैंसर (Cancer) के उपचार में।\n3. **आयोडीन ($I\\text{-}131$) का समस्थानिक:** घेंघा रोग (Goitre) के उपचार में।\n\n### हाइड्रोजन के तीन समस्थानिक\n- **प्रोटियम ($^1_1H$):** $1p, 0n$\n- **ड्यूटीरियम ($^2_1H$ या $D$):** $1p, 1n$\n- **ट्राइटियम ($^3_1H$ या $T$):** $1p, 2n$",
    "concept_md_en": "### Why is Chlorine’s Atomic Mass a Fraction ($35.5\\text{ u}$)?\nIn nature, chlorine exists as two isotopes — $^{35}_{17}Cl$ ($75\\%$) and $^{37}_{17}Cl$ ($25\\%$) in a $3:1$ ratio:\n$$\\text{Average Atomic Mass} = \\left(35 \\times \\frac{75}{100}\\right) + \\left(37 \\times \\frac{25}{100}\\right) = 26.25 + 9.25 = 35.5\\text{ u}$$\n\n### 3 High-Yield Applications of Isotopes (Guaranteed BSEB Question!)\n1. **Isotope of Uranium ($U\\text{-}235$):** Fuel in nuclear reactors to generate electricity.\n2. **Isotope of Cobalt ($Co\\text{-}60$):** Treatment of cancer.\n3. **Isotope of Iodine ($I\\text{-}131$):** Treatment of goitre.\n\n### Three Isotopes of Hydrogen\n- **Protium ($^1_1H$):** $1p, 0n$\n- **Deuterium ($^2_1H$ or $D$):** $1p, 1n$\n- **Tritium ($^3_1H$ or $T$):** $1p, 2n$",
    "exam_tip_hi": "BSEB OMR के 3 पक्के जोड़े याद रखें: **कैंसर = कोबाल्ट ($Co\\text{-}60$)**, **घेंघा = आयोडीन ($I\\text{-}131$)**, **परमाणु भट्टी = यूरेनियम ($U\\text{-}235$)**।",
    "exam_tip_en": "Memorise the 3 BSEB OMR isotope pairs: **Cancer = Cobalt ($Co\\text{-}60$)**, **Goitre = Iodine ($I\\text{-}131$)**, **Nuclear reactor = Uranium ($U\\text{-}235$)**.",
    "glossary_terms": [
      {
        "term_hi": "समस्थानिक (Isotopes)",
        "term_en": "Isotopes",
        "pronunciation_hi": "आइसोटोप्स",
        "definition_hi": "एक ही तत्व के परमाणु जिनकी परमाणु संख्या समान किंतु द्रव्यमान संख्या भिन्न होती है।",
        "definition_en": "Atoms of the same element having identical atomic number but different mass numbers."
      },
      {
        "term_hi": "समभारिक (Isobars)",
        "term_en": "Isobars",
        "pronunciation_hi": "आइसोबार्स",
        "definition_hi": "भिन्न-भिन्न तत्वों के परमाणु जिनकी द्रव्यमान संख्या समान किंतु परमाणु संख्या भिन्न होती है।",
        "definition_en": "Atoms of different elements having identical mass number but different atomic numbers."
      }
    ],
    "quick_check": {
      "q_hi": "कैंसर और घेंघा रोग के उपचार में किन समस्थानिकों का उपयोग किया जाता है?",
      "q_en": "Which isotopes are used in treating cancer and goitre respectively?",
      "answer_hi": "कैंसर के उपचार में कोबाल्ट (Co-60) और घेंघा रोग के उपचार में आयोडीन (I-131) का समस्थानिक।",
      "answer_en": "Cobalt isotope (Co-60) for cancer and Iodine isotope (I-131) for goitre."
    }
  },
  {
    "id": "sci9-4-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (NCERT/SCERT बिहार) के संपूर्ण अभ्यास प्रश्नोत्तर एवं संख्यात्मक हल",
    "heading_en": "5. Complete NCERT/SCERT Bihar Textbook Exercises & Numerical Solutions",
    "analogy_hi": "अध्याय 4 के NCERT अभ्यास प्रश्न 10 और 11 (ब्रोमीन व तत्व X के समस्थानिक प्रतिशत) बिहार बोर्ड के सबसे प्रिय संख्यात्मक सवाल हैं — नीचे पूरे चरणबद्ध हल देखें।",
    "analogy_en": "NCERT Q10 and Q11 (average atomic mass of Bromine and isotope % of element X) are top BSEB numerical favourites — solved step-by-step below.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "NCERT अभ्यास प्रश्न 19: परमाणु सारणी का संपूर्ण हल",
      "title_en": "NCERT Exercise Q19: Complete Atomic Particles Table",
      "caption_hi": "सूत्र: Z = प्रोटॉन = इलेक्ट्रॉन (उदासीन परमाणु); A = Z + न्यूट्रॉन।",
      "caption_en": "Formulas: Z equals protons (and electrons in a neutral atom); A equals Z + neutrons.",
      "headers_hi": [
        "तत्व (परमाणु)",
        "Z (प्रोटॉन)",
        "A (द्रव्यमान)",
        "न्यूट्रॉन (A - Z)",
        "इलेक्ट्रॉन"
      ],
      "headers_en": [
        "Species",
        "Z (Protons)",
        "A (Mass No.)",
        "Neutrons (A - Z)",
        "Electrons"
      ],
      "rows": [
        {
          "cells_hi": [
            "फ्लोरीन (F)",
            "9",
            "19",
            "10",
            "9"
          ],
          "cells_en": [
            "Fluorine (F)",
            "9",
            "19",
            "10",
            "9"
          ]
        },
        {
          "cells_hi": [
            "सल्फर (S)",
            "16",
            "32",
            "16",
            "16"
          ],
          "cells_en": [
            "Sulphur (S)",
            "16",
            "32",
            "16",
            "16"
          ]
        },
        {
          "cells_hi": [
            "मैग्नीशियम (Mg)",
            "12",
            "24",
            "12",
            "12"
          ],
          "cells_en": [
            "Magnesium (Mg)",
            "12",
            "24",
            "12",
            "12"
          ]
        },
        {
          "cells_hi": [
            "ड्यूटीरियम (²H)",
            "1",
            "2",
            "1",
            "1"
          ],
          "cells_en": [
            "Deuterium (²H)",
            "1",
            "2",
            "1",
            "1"
          ]
        },
        {
          "cells_hi": [
            "प्रोटियम आयन (H⁺)",
            "1",
            "1",
            "0",
            "0"
          ],
          "cells_en": [
            "Protium ion (H⁺)",
            "1",
            "1",
            "0",
            "0"
          ]
        }
      ]
    },
    "concept_md_hi": "### NCERT/SCERT बिहार अभ्यास के प्रमुख संख्यात्मक व सैद्धांतिक हल\n\n**प्रश्न 9 ($Na^+$ के पूरी तरह भरे हुए K व L कोश क्यों होते हैं?):**\n- सोडियम ($Z=11$) का विन्यास $2, 8, 1$ है। बाहरी M कोश का $1$ इलेक्ट्रॉन त्यागकर $Na^+$ आयन बनता है, जिसका विन्यास $K=2, L=8$ होता है। चूँकि K की अधिकतम क्षमता $2$ और L की $8$ है, अतः दोनों कोश पूर्णतः भरे हैं।\n\n**प्रश्न 10 (ब्रोमीन का औसत परमाणु द्रव्यमान — $^{79}Br: 49.7\\%$, $^{81}Br: 50.3\\%$):**\n$$\\text{Avg Mass} = \\left(79 \\times \\frac{49.7}{100}\\right) + \\left(81 \\times \\frac{50.3}{100}\\right) = 39.263 + 40.743 = 80.006\\text{ u}$$\n\n**प्रश्न 11 (तत्व X का औसत परमाणु द्रव्यमान $16.2\\text{ u}$ है; $^{16}_8X$ और $^{18}_8X$ का प्रतिशत निकालें):**\n- माना $^{16}_8X$ का प्रतिशत $= x\\%$, तब $^{18}_8X$ का प्रतिशत $= (100 - x)\\%$।\n$$\\frac{16x + 18(100 - x)}{100} = 16.2 \\Rightarrow 16x + 1800 - 18x = 1620 \\Rightarrow 2x = 180 \\Rightarrow x = 90\\%$$\n- अतः $^{16}_8X = 90\\%$ तथा $^{18}_8X = 10\\%$।\n\n**प्रश्न 12 ($Z = 3$ वाले तत्व की संयोजकता व नाम):**\n- विन्यास $= 2, 1$ $\\Rightarrow$ संयोजकता $= 1$; तत्व का नाम **लिथियम ($Li$)**।\n\n**प्रश्न 13 (X व Y की द्रव्यमान संख्या और संबंध — दोनों में 6 प्रोटॉन; X में 6n, Y में 8n):**\n- $X$ की द्रव्यमान संख्या $= 6+6 = 12$; $Y$ की द्रव्यमान संख्या $= 6+8 = 14$। चूँकि दोनों में $Z=6$ समान है, अतः ये **कार्बन के समस्थानिक ($^{12}C$ व $^{14}C$)** हैं।",
    "concept_md_en": "### Major NCERT/SCERT Bihar Numerical & Conceptual Solutions\n\n**Q9 (Why does $Na^+$ have completely filled K and L shells?):**\n- Neutral $Na (Z=11)$ has configuration $2, 8, 1$. Losing its single outer M electron gives $Na^+$ with $K=2, L=8$, completely filling both K (max 2) and L (max 8) shells.\n\n**Q10 (Average atomic mass of Bromine — $^{79}Br: 49.7\\%$, $^{81}Br: 50.3\\%$):**\n$$\\text{Avg Mass} = \\left(79 \\times \\frac{49.7}{100}\\right) + \\left(81 \\times \\frac{50.3}{100}\\right) = 39.263 + 40.743 = 80.006\\text{ u}$$\n\n**Q11 (Average mass of X is $16.2\\text{ u}$; find percentages of $^{16}_8X$ and $^{18}_8X$):**\n- Let $^{16}_8X = x\\%$, then $^{18}_8X = (100 - x)\\%$.\n$$\\frac{16x + 18(100 - x)}{100} = 16.2 \\Rightarrow 1800 - 2x = 1620 \\Rightarrow x = 90\\%$$\n- Hence $^{16}_8X = 90\\%$ and $^{18}_8X = 10\\%$.\n\n**Q12 (Element with $Z = 3$):**\n- Configuration $= 2, 1$ $\\Rightarrow$ Valency $= 1$; Element is **Lithium ($Li$)**.\n\n**Q13 (Species X has 6p, 6n; Y has 6p, 8n):**\n- Mass numbers: $X = 12$, $Y = 14$. Same $Z = 6$ $\\Rightarrow$ **Isotopes of Carbon ($^{12}C$ and $^{14}C$)**.",
    "exam_tip_hi": "NCERT प्रश्न 11 (90% और 10%) बार-बार 2 या 3 अंकों में पूछा जाता है — समीकरण $16x + 18(100-x) = 1620$ का अभ्यास जरूर कर लें।",
    "exam_tip_en": "NCERT Q11 (90% and 10%) is a frequent 2–3 mark exam numerical — practise the equation $16x + 18(100-x) = 1620$.",
    "glossary_terms": [
      {
        "term_hi": "परमाणु संख्या (Z)",
        "term_en": "Atomic Number (Z)",
        "pronunciation_hi": "एटॉमिक नंबर",
        "definition_hi": "किसी परमाणु के नाभिक में उपस्थित प्रोटॉनों की कुल संख्या।",
        "definition_en": "Total number of protons present in the nucleus of an atom."
      },
      {
        "term_hi": "द्रव्यमान संख्या (A)",
        "term_en": "Mass Number (A)",
        "pronunciation_hi": "मास नंबर",
        "definition_hi": "किसी परमाणु के नाभिक में उपस्थित प्रोटॉन और न्यूट्रॉन की संख्या का योग (A = Z + N)।",
        "definition_en": "Sum of the number of protons and neutrons in an atomic nucleus (A = Z + N)."
      }
    ],
    "quick_check": {
      "q_hi": "यदि हीलियम परमाणु का परमाणु द्रव्यमान 4 u है और नाभिक में 2 प्रोटॉन हैं, तो इसमें कितने न्यूट्रॉन होंगे?",
      "q_en": "If a helium atom has atomic mass 4 u and 2 protons in its nucleus, how many neutrons does it have?",
      "answer_hi": "न्यूट्रॉन = A - Z = 4 - 2 = 2 न्यूट्रॉन।",
      "answer_en": "Neutrons = A - Z = 4 - 2 = 2 neutrons."
    }
  },
  {
    "id": "sci9-4-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड कक्षा 9 वार्षिक परीक्षा प्रश्न बैंक एवं मॉडल प्रश्नोत्तर",
    "heading_en": "6. BSEB Class 9 Annual Exam Question Bank & Model Q&A",
    "analogy_hi": "अध्याय 4 के बिना कक्षा 10 का आवर्त वर्गीकरण और धातु-अधातु अधूरा रहता है — इसलिए इसके बोर मॉडल, संयोजकता और समस्थानिक प्रश्न हर परीक्षा में निश्चित रूप से आते हैं।",
    "analogy_en": "Class 10 Periodic Classification and Chemical Bonding build directly on Chapter 4 — making Bohr shells, valency, and isotopes guaranteed exam staples.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB कक्षा 9 वार्षिक परीक्षा — अध्याय 4 उच्च-अंक ब्लूप्रिंट",
      "title_en": "BSEB Class 9 Annual Exam — Chapter 4 High-Yield Blueprint",
      "caption_hi": "खोजकर्ता, बोर-बरी विन्यास, संयोजकता तथा समस्थानिक-समभारिक से सर्वाधिक प्रश्न।",
      "caption_en": "Discoverers, Bohr-Bury configurations, valency, and isotopes/isobars dominate exams.",
      "headers_hi": [
        "प्रश्न प्रकार",
        "संभावित प्रश्न",
        "अंक",
        "उत्तर का केंद्रबिंदु"
      ],
      "headers_en": [
        "Type",
        "Expected Question",
        "Marks",
        "Core Focus"
      ],
      "rows": [
        {
          "cells_hi": [
            "OMR वस्तुनिष्ठ",
            "न्यूट्रॉन खोजकर्ता / Cl⁻ में संयोजकता इलेक्ट्रॉन / Co-60 उपयोग",
            "1 × 3",
            "चैडविक, 8, कैंसर उपचार"
          ],
          "cells_en": [
            "OMR Objective",
            "Neutron discoverer / Valence e⁻ in Cl⁻ / Co-60 use",
            "1 × 3",
            "Chadwick, 8, Cancer treatment"
          ]
        },
        {
          "cells_hi": [
            "लघु उत्तरीय (2M)",
            "समस्थानिक व समभारिक में अंतर / Na⁺ के पूर्ण कोश कारण",
            "2",
            "Z बनाम A, 2-2 उदाहरण"
          ],
          "cells_en": [
            "Short Answer (2M)",
            "Isotopes vs Isobars / Why Na⁺ has filled K & L shells",
            "2",
            "Z vs A, 2 examples each"
          ]
        },
        {
          "cells_hi": [
            "दीर्घ उत्तरीय (5M)",
            "रदरफोर्ड का स्वर्ण-पन्नी प्रयोग व निष्कर्ष + बोर मॉडल सुधार",
            "5",
            "3 प्रेक्षण, 3 निष्कर्ष, बोर की कक्षाएँ"
          ],
          "cells_en": [
            "Long Answer (5M)",
            "Rutherford gold-foil experiment + Bohr’s correction",
            "5",
            "3 observations, 3 conclusions, Bohr orbits"
          ]
        }
      ]
    },
    "concept_md_hi": "### बिहार बोर्ड मॉडल प्रश्नोत्तर\n\n**मॉडल प्रश्न 1 (2 अंक): $Cl^-$ आयन में संयोजकता इलेक्ट्रॉनों की संख्या कितनी होती है? कारण सहित बताएँ।**\n- **उत्तर:** उदासीन क्लोरीन ($Z=17$) का विन्यास $2, 8, 7$ है। $1$ इलेक्ट्रॉन ग्रहण कर $Cl^-$ आयन बनता है जिसका विन्यास $2, 8, 8$ हो जाता है। अतः $Cl^-$ आयन में संयोजकता इलेक्ट्रॉनों की संख्या **$8$** है।\n\n**मॉडल प्रश्न 2 (2 अंक): बोर के परमाणु मॉडल की दो प्रमुख विशेषताएँ लिखें।**\n- **उत्तर:** (1) इलेक्ट्रॉन नाभिक के चारों ओर केवल निश्चित विविक्त कक्षाओं ($K, L, M, N$) में चक्कर लगाते हैं। (2) इन निश्चित ऊर्जा स्तरों में घूमते समय इलेक्ट्रॉन ऊर्जा का विकिरण नहीं करते।",
    "concept_md_en": "### BSEB Model Q&A\n\n**Model Q1 (2 Marks): How many valence electrons are present in a $Cl^-$ ion? Justify.**\n- **Answer:** Neutral chlorine ($Z=17$) has configuration $2, 8, 7$. Gaining $1$ electron forms $Cl^-$ with configuration $2, 8, 8$. Thus $Cl^-$ has **$8$** valence electrons.\n\n**Model Q2 (2 Marks): State two main postulates of Bohr’s atomic model.**\n- **Answer:** (1) Electrons revolve only in certain special discrete orbits ($K, L, M, N$). (2) While revolving in these fixed energy levels, electrons do not radiate energy.",
    "exam_tip_hi": "BSEB OMR का प्रसिद्ध जाल: **$Cl$ परमाणु में $7$ संयोजकता इलेक्ट्रॉन** होते हैं, लेकिन **$Cl^-$ आयन में $8$ संयोजकता इलेक्ट्रॉन** होते हैं!",
    "exam_tip_en": "Famous BSEB OMR trap: Neutral **$Cl$ atom has $7$ valence electrons**, whereas **$Cl^-$ ion has $8$ valence electrons**!",
    "glossary_terms": [
      {
        "term_hi": "इलेक्ट्रॉनिक विन्यास",
        "term_en": "Electronic Configuration",
        "pronunciation_hi": "इलेक्ट्रॉनिक कॉन्फिगरेशन",
        "definition_hi": "परमाणु के विभिन्न कोशों (K, L, M, N) में इलेक्ट्रॉनों का व्यवस्थित वितरण।",
        "definition_en": "Systematic distribution of electrons across atomic shells (K, L, M, N)."
      },
      {
        "term_hi": "अष्टक नियम (Octet Rule)",
        "term_en": "Octet Rule",
        "pronunciation_hi": "ऑक्टेट रूल",
        "definition_hi": "स्थायित्व प्राप्त करने हेतु परमाणु के सबसे बाहरी कोश में 8 इलेक्ट्रॉन पूर्ण करने की प्रवृत्ति।",
        "definition_en": "Tendency of atoms to attain stability with 8 electrons in their outermost shell."
      }
    ],
    "quick_check": {
      "q_hi": "पोटैशियम (Z = 19) का सही इलेक्ट्रॉनिक विन्यास क्या है?",
      "q_en": "What is the correct electronic configuration of Potassium (Z = 19)?",
      "answer_hi": "2, 8, 8, 1 (क्योंकि बाह्यतम कोश में अधिकतम 8 इलेक्ट्रॉन ही रह सकते हैं)।",
      "answer_en": "2, 8, 8, 1 (since the outermost shell cannot hold more than 8 electrons)."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [
    {
      "latex": "\\text{Max electrons in shell } n = 2n^2",
      "label_hi": "बोर-बरी कोश क्षमता सूत्र",
      "label_en": "Bohr-Bury shell capacity formula",
      "when_to_use_hi": "K (n=1), L (n=2), M (n=3), N (n=4) कोशों में अधिकतम इलेक्ट्रॉन ज्ञात करने हेतु।",
      "when_to_use_en": "To compute maximum electron capacity in K, L, M, N shells."
    },
    {
      "latex": "A = Z + N",
      "label_hi": "द्रव्यमान संख्या व न्यूट्रॉन संबंध",
      "label_en": "Mass number & neutron relation",
      "when_to_use_hi": "प्रोटॉन (Z) और द्रव्यमान संख्या (A) से न्यूट्रॉन (N = A - Z) निकालने हेतु।",
      "when_to_use_en": "To find neutrons (N = A - Z) from atomic number Z and mass number A."
    },
    {
      "latex": "M_{\\text{avg}} = \\frac{m_1 p_1 + m_2 p_2}{100}",
      "label_hi": "समस्थानिकों का औसत परमाणु द्रव्यमान",
      "label_en": "Average atomic mass of isotopes",
      "when_to_use_hi": "क्लोरीन (35.5 u) या ब्रोमीन (80 u) के प्रतिशत आधारित प्रश्नों में।",
      "when_to_use_en": "For fractional atomic mass calculations like Cl (35.5 u) or Br."
    }
  ],
  "key_dates_or_facts": [
    {
      "tag": "Discoveries",
      "fact_hi": "प्रोटॉन = गोल्डस्टीन (1886), इलेक्ट्रॉन = थॉमसन (1897), नाभिक = रदरफोर्ड (1911), न्यूट्रॉन = चैडविक (1932)।",
      "fact_en": "Proton = Goldstein (1886), Electron = Thomson (1897), Nucleus = Rutherford (1911), Neutron = Chadwick (1932)."
    },
    {
      "tag": "Isotope Uses",
      "fact_hi": "U-235 = परमाणु भट्टी ईंधन · Co-60 = कैंसर उपचार · I-131 = घेंघा रोग उपचार।",
      "fact_en": "U-235 = Nuclear reactor fuel · Co-60 = Cancer therapy · I-131 = Goitre treatment."
    },
    {
      "tag": "Nucleus Size",
      "fact_hi": "नाभिक की त्रिज्या परमाणु की त्रिज्या से लगभग 10⁵ (एक लाख) गुना छोटी होती है।",
      "fact_en": "Radius of the nucleus is about 10⁵ times smaller than the radius of the atom."
    },
    {
      "tag": "Isobars",
      "fact_hi": "आर्गन (Z=18, A=40) और कैल्सियम (Z=20, A=40) समभारिक हैं।",
      "fact_en": "Argon (Z=18, A=40) and Calcium (Z=20, A=40) are isobars."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "Cl⁻ आयन में संयोजकता इलेक्ट्रॉनों की संख्या 7 लिख देना।",
      "mistake_en": "Writing 7 valence electrons for Cl⁻ ion.",
      "fix_hi": "Cl परमाणु (2,8,7) में 7 हैं, पर Cl⁻ आयन (2,8,8) में 8 संयोजकता इलेक्ट्रॉन होते हैं।",
      "fix_en": "Neutral Cl (2,8,7) has 7, while Cl⁻ ion (2,8,8) has 8 valence electrons."
    },
    {
      "mistake_hi": "सोडियम (Z=11) का विन्यास 2, 9 लिख देना।",
      "mistake_en": "Writing Sodium (Z=11) as 2, 9.",
      "fix_hi": "L कोश में अधिकतम 8 इलेक्ट्रॉन आते हैं, अतः सही विन्यास 2, 8, 1 है।",
      "fix_en": "L shell holds max 8 electrons, so Sodium is 2, 8, 1."
    },
    {
      "mistake_hi": "समस्थानिक और समभारिक की परिभाषा आपस में बदल देना।",
      "mistake_en": "Swapping definitions of isotopes and isobars.",
      "fix_hi": "सम-स्थानिक = समान स्थान (समान Z); सम-भारिक = समान भार (समान A)।",
      "fix_en": "Iso-tope = same place (same Z); Iso-bar = same weight/mass (same A)."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "अवपरमाणुक कण व खोजकर्ता + रदरफोर्ड प्रयोग",
      "topic_en": "Sub-atomic Particles, Discoverers & Rutherford Gold Foil",
      "years": [
        "2020",
        "2022",
        "2024",
        "2025"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "बोर-बरी विन्यास (2n²) व संयोजकता",
      "topic_en": "Bohr-Bury Configuration (2n²) & Valency",
      "years": [
        "2021",
        "2023",
        "2025"
      ],
      "expected_marks": 2
    },
    {
      "topic_hi": "समस्थानिक, समभारिक व औसत परमाणु द्रव्यमान",
      "topic_en": "Isotopes, Isobars & Average Atomic Mass",
      "years": [
        "2020",
        "2022",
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
  'bseb-9-sci-ch4',
  3,
  'विद्यार्थी e⁻, p⁺, n⁰ के गुण व खोजकर्ता बता सकेंगे, रदरफोर्ड व बोर मॉडल का अंतर समझा सकेंगे, प्रथम 20 तत्वों का इलेक्ट्रॉनिक विन्यास व संयोजकता निकाल सकेंगे और समस्थानिकों के उपयोग लिख सकेंगे।',
  'Students will recall sub-atomic particles and discoverers, contrast Rutherford and Bohr models, write electronic configurations and valencies up to Z=20, and apply isotope formulas.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "पीरियड 1: कंघी प्रयोग, e⁻/p⁺/n⁰ तथा थॉमसन-रदरफोर्ड मॉडल",
    "phase_en": "Period 1: Comb Activity, Sub-atomic Particles & Thomson/Rutherford",
    "teacher_action_hi": "सूखे बालों में प्लास्टिक स्केल रगड़कर कागज के टुकड़े उठाकर दिखाएँ। श्यामपट्ट पर \"ईंट पर नाच\" ट्रिक से खोजकर्ता याद कराएँ और रदरफोर्ड के स्वर्ण-पन्नी प्रयोग के 3 प्रेक्षण व निष्कर्ष चित्र सहित समझाएँ।",
    "teacher_action_en": "Rub a plastic ruler on dry hair to attract paper scraps. Teach particle discoverers and sketch Rutherford’s gold-foil experiment with its 3 observations and conclusions.",
    "student_check_hi": "त्वरित प्रश्न: \"अधिकतर अल्फा कण सोने की पन्नी से सीधे क्यों निकल गए?\"",
    "student_check_en": "Quick check: \"Why did most alpha particles pass straight through the gold foil?\""
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "पीरियड 2: बोर मॉडल, 2n² नियम और संयोजकता अभ्यास",
    "phase_en": "Period 2: Bohr Shells, 2n² Rule & Valency Drill",
    "teacher_action_hi": "श्यामपट्ट पर C(6), O(8), Na(11), Mg(12), Cl(17), Ar(18), K(19) के वृत्ताकार कोश चित्र बनवाएँ और प्रत्येक की संयोजकता निकालकर अष्टक नियम स्पष्ट करें।",
    "teacher_action_en": "Draw concentric shell diagrams for C(6), O(8), Na(11), Mg(12), Cl(17), Ar(18), and K(19) on the board and compute each element’s valency via the octet rule.",
    "student_check_hi": "अचानक प्रश्न: \"Cl (Z=17) और Cl⁻ आयन में संयोजकता इलेक्ट्रॉन कितने हैं?\"",
    "student_check_en": "Cold-call check: \"How many valence electrons are in Cl vs Cl⁻?\""
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "पीरियड 3: Z, A, समस्थानिक-समभारिक व औसत द्रव्यमान संख्यात्मक",
    "phase_en": "Period 3: Z, A, Isotopes, Isobars & Average Mass Numericals",
    "teacher_action_hi": "क्लोरीन (35.5 u) और NCERT प्रश्न 11 (90%/10%) को श्यामपट्ट पर हल कराएँ। अंत में U-235, Co-60 व I-131 के अनुप्रयोग पर 5 मिनट का मौखिक टेस्ट लें।",
    "teacher_action_en": "Solve Chlorine’s 35.5 u and NCERT Q11 (90%/10%) on the board. Close with a 5-minute oral test on U-235, Co-60, and I-131 applications.",
    "student_check_hi": "अंतिम जाँच: \"⁴⁰₁₈Ar और ⁴⁰₂₀Ca समस्थानिक हैं या समभारिक?\"",
    "student_check_en": "Exit check: \"Are ⁴⁰₁₈Ar and ⁴⁰₂₀Ca isotopes or isobars?\""
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "बोर कोश क्षमता व प्रमुख विन्यास",
    "heading_en": "Bohr Shell Capacity & Key Configurations",
    "points_hi": [
      "K(n=1)=2 | L(n=2)=8 | M(n=3)=18 | N(n=4)=32 (सूत्र: 2n²)",
      "C(6)=2,4 | O(8)=2,6 | Na(11)=2,8,1 | Cl(17)=2,8,7 | K(19)=2,8,8,1",
      "Cl⁻ = 2,8,8 (8 संयोजकता e⁻) | Na⁺ = 2,8 (पूर्ण K, L कोश)"
    ],
    "points_en": [
      "K(n=1)=2 | L(n=2)=8 | M(n=3)=18 | N(n=4)=32 (Formula: 2n²)",
      "C(6)=2,4 | O(8)=2,6 | Na(11)=2,8,1 | Cl(17)=2,8,7 | K(19)=2,8,8,1",
      "Cl⁻ = 2,8,8 (8 valence e⁻) | Na⁺ = 2,8 (filled K, L shells)"
    ]
  },
  {
    "heading_hi": "समस्थानिक बनाम समभारिक व उपयोग",
    "heading_en": "Isotopes vs Isobars & Medical Uses",
    "points_hi": [
      "समस्थानिक: समान Z, भिन्न A (¹H, ²H, ³H; ³⁵Cl, ³⁷Cl)",
      "समभारिक: समान A, भिन्न Z (⁴⁰₁₈Ar, ⁴⁰₂₀Ca)",
      "U-235 (परमाणु भट्टी), Co-60 (कैंसर), I-131 (घेंघा)"
    ],
    "points_en": [
      "Isotopes: Same Z, Diff A (¹H, ²H, ³H; ³⁵Cl, ³⁷Cl)",
      "Isobars: Same A, Diff Z (⁴⁰₁₈Ar, ⁴⁰₂₀Ca)",
      "U-235 (Reactor), Co-60 (Cancer), I-131 (Goitre)"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "शून्य-लागत \"मानव बोर परमाणु\" कक्षा गोला खेल",
    "title_en": "Zero-Cost \"Human Bohr Atom\" Ring Activity",
    "materials_hi": "चॉक से फर्श पर 3 संकेंद्री वृत्त (K, L, M) और 12 छात्र।",
    "materials_en": "Chalk to draw 3 concentric rings (K, L, M) on the floor and 12 students.",
    "steps_hi": "शिक्षक किसी तत्व का नाम बोलें (जैसे ऑक्सीजन Z=8 या सोडियम Z=11)। छात्र फौरन K में 2, L में 6 (या L में 8 और M में 1) खड़े होकर संयोजकता बताएँ।",
    "steps_en": "Teacher calls out an element (e.g., Oxygen Z=8 or Sodium Z=11). Students instantly occupy rings K(2), L(6) or K(2), L(8), M(1) and shout out its valency."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "Z = 1 से Z = 18 तक सभी तत्वों का इलेक्ट्रॉनिक विन्यास और संयोजकता सारणी में लिखें।",
    "task_en": "Tabulate electronic configurations and valencies for elements Z = 1 to Z = 18."
  },
  {
    "level": "BOARD",
    "task_hi": "रदरफोर्ड के स्वर्ण-पन्नी प्रयोग के 3 प्रेक्षण, 3 निष्कर्ष और 1 कमी लिखें तथा बोर के मॉडल से उसका समाधान बताएँ।",
    "task_en": "Write 3 observations, 3 conclusions, and 1 limitation of Rutherford’s experiment plus Bohr’s improvement."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "NCERT प्रश्न 10 (ब्रोमीन औसत द्रव्यमान) और प्रश्न 11 (तत्व X के समस्थानिक प्रतिशत) हल करें।",
    "task_en": "Solve NCERT Q10 (average mass of Bromine) and Q11 (isotope percentages of element X)."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र प्रोटियम (¹H) में भी 1 न्यूट्रॉन मान लेते हैं।",
    "misconception_en": "Students assume ordinary hydrogen (¹H) has 1 neutron.",
    "correction_hi": "¹₁H में A=1, Z=1 होने से न्यूट्रॉन N = 1 - 1 = 0 होता है।",
    "correction_en": "In ¹₁H, A=1 and Z=1, so neutrons N = 1 - 1 = 0."
  },
  {
    "misconception_hi": "छात्र इलेक्ट्रॉन की संयोजकता और संयोजकता इलेक्ट्रॉन को एक मान लेते हैं।",
    "misconception_en": "Students equate valency with valence electrons for all elements.",
    "correction_hi": "ऑक्सीजन (2,6) में संयोजकता इलेक्ट्रॉन 6 हैं, पर संयोजकता 8 - 6 = 2 है।",
    "correction_en": "Oxygen (2,6) has 6 valence electrons, but its valency is 8 - 6 = 2."
  },
  {
    "misconception_hi": "छात्र कैल्सियम (Z=20) का विन्यास 2, 8, 10 लिख देते हैं।",
    "misconception_en": "Students write Calcium (Z=20) as 2, 8, 10.",
    "correction_hi": "बाह्यतम कोश में अधिकतम 8 इलेक्ट्रॉन ही रह सकते हैं, अतः सही विन्यास 2, 8, 8, 2 है।",
    "correction_en": "Because the outermost shell holds at most 8 electrons, Calcium is 2, 8, 8, 2."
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
    '10000029-0004-4000-8000-000000000001', 'bseb-9-sci', 'bseb-9-sci-ch4', 'Sub-atomic Discoverers', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Class 9',
    'इलेक्ट्रॉन, प्रोटॉन, न्यूट्रॉन और नाभिक के खोजकर्ताओं को याद करें।',
    'Memorise the discoverers of electron, proton, neutron, and nucleus.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "इलेक्ट्रॉन, प्रोटॉन, न्यूट्रॉन और परमाणु नाभिक की खोज किसने की?",
  "front_en": "Who discovered the Electron, Proton, Neutron, and Atomic Nucleus?",
  "back_hi": "इलेक्ट्रॉन = जे.जे. थॉमसन · प्रोटॉन (कैनाल किरणें) = ई. गोल्डस्टीन · न्यूट्रॉन = जेम्स चैडविक · नाभिक = अर्नेस्ट रदरफोर्ड।",
  "back_en": "Electron = J.J. Thomson · Proton (Canal rays) = E. Goldstein · Neutron = James Chadwick · Nucleus = Ernest Rutherford.",
  "pronunciation_hi": "थॉमसन, गोल्डस्टीन, चैडविक, रदरफोर्ड",
  "mnemonic_hi": "हिंदी ट्रिक \"ईंट पर नाच\": इलेक्ट्रॉन-थॉमसन, प्रोटॉन-गोल्डस्टीन/रदरफोर्ड, न्यूट्रॉन-चैडविक!",
  "mnemonic_en": "Quick key: T-G-C-R (Thomson e⁻, Goldstein p⁺, Chadwick n⁰, Rutherford nucleus)!"
}$json$::jsonb,
    true
  ),
  (
    '10000029-0004-4000-8000-000000000002', 'bseb-9-sci', 'bseb-9-sci-ch4', 'Isotope Medical Uses', 'PRACTICE', 'FLASHCARD', 'BOARD', 'BSEB Class 9',
    'समस्थानिकों के 3 प्रमुख अनुप्रयोग (यूरेनियम, कोबाल्ट, आयोडीन) याद करें।',
    'Memorise the 3 classic applications of isotopes (Uranium, Cobalt, Iodine).',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "U-235, Co-60 और I-131 समस्थानिकों का उपयोग कहाँ होता है?",
  "front_en": "Where are the isotopes U-235, Co-60, and I-131 used?",
  "back_hi": "U-235 = परमाणु भट्टी में ईंधन · Co-60 = कैंसर का उपचार · I-131 = घेंघा (Goitre) रोग का उपचार।",
  "back_en": "U-235 = Nuclear reactor fuel · Co-60 = Cancer treatment · I-131 = Goitre treatment.",
  "pronunciation_hi": "यूरेनियम-235, कोबाल्ट-60, आयोडीन-131",
  "mnemonic_hi": "C से Cobalt → C से Cancer; I से Iodine → घेंघा (आयोडीन नमक)!",
  "mnemonic_en": "C for Cobalt → Cancer; I for Iodine → Goitre (iodised salt)!"
}$json$::jsonb,
    true
  ),
  (
    '10000029-0004-4000-8000-000000000003', 'bseb-9-sci', 'bseb-9-sci-ch4', 'Atomic Concepts Match', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB Class 9',
    'परमाणु संरचना से जुड़े पदों को उनके सही वैज्ञानिक तथ्य से मिलाएँ:',
    'Match each atomic structure term with its exact scientific fact:',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "बाएँ स्तंभ के पद को दाएँ स्तंभ के सही उत्तर से जोड़ें",
  "instruction_en": "Pair each term on the left with its correct match on the right",
  "pairs": [
    {
      "id": "p1",
      "left_hi": "न्यूट्रॉन (n⁰)",
      "left_en": "Neutron (n⁰)",
      "right_hi": "जेम्स चैडविक (आवेश 0)",
      "right_en": "James Chadwick (0 charge)"
    },
    {
      "id": "p2",
      "left_hi": "स्वर्ण-पन्नी प्रयोग",
      "left_en": "Gold-foil experiment",
      "right_hi": "रदरफोर्ड (नाभिक की खोज)",
      "right_en": "Rutherford (nucleus discovery)"
    },
    {
      "id": "p3",
      "left_hi": "बोर कोश सूत्र",
      "left_en": "Bohr shell formula",
      "right_hi": "2n² (K=2, L=8, M=18)",
      "right_en": "2n² (K=2, L=8, M=18)"
    },
    {
      "id": "p4",
      "left_hi": "समस्थानिक (Isotopes)",
      "left_en": "Isotopes",
      "right_hi": "¹H, ²H, ³H (समान Z, भिन्न A)",
      "right_en": "¹H, ²H, ³H (same Z, diff A)"
    },
    {
      "id": "p5",
      "left_hi": "समभारिक (Isobars)",
      "left_en": "Isobars",
      "right_hi": "⁴⁰₁₈Ar व ⁴⁰₂₀Ca (समान A)",
      "right_en": "⁴⁰₁₈Ar & ⁴⁰₂₀Ca (same A)"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000029-0004-4000-8000-000000000004', 'bseb-9-sci', 'bseb-9-sci-ch4', 'Bohr Atom Shell Labeling', 'PRACTICE', 'DIAGRAM_LABEL', 'BOARD', 'BSEB Class 9',
    'सोडियम (Na: 2, 8, 1) के बोर परमाणु मॉडल में अंकित भाग (1), (2), (3) और (4) को पहचानें:',
    'Identify labeled parts (1), (2), (3), and (4) in the Bohr atomic model of Sodium (Na: 2, 8, 1):',
    NULL, NULL,
    'केंद्र में नाभिक होता है, उसके बाहर क्रमशः K(2), L(8) और M(1) कोश होते हैं।', 'The nucleus sits at the centre, followed outward by K(2), L(8), and M(1) shells.',
    '(1) परमाणु नाभिक (11p⁺, 12n⁰), (2) K कोश (n=1, 2 e⁻), (3) L कोश (n=2, 8 e⁻), (4) M कोश का 1 संयोजकता इलेक्ट्रॉन।', '(1) Atomic nucleus (11p⁺, 12n⁰), (2) K shell (n=1, 2 e⁻), (3) L shell (n=2, 8 e⁻), (4) 1 valence electron in M shell.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "DIAGRAM_LABEL",
  "instruction_hi": "चित्र के चारों बिंदुओं (1–4) का सही नाम चुनें",
  "instruction_en": "Select the right label for each numbered pin (1–4)",
  "diagram": {
    "type": "SVG_DIAGRAM",
    "title_hi": "बोर परमाणु मॉडल नामांकन (सोडियम Z = 11)",
    "title_en": "Label the Bohr Atomic Model (Sodium Z = 11)",
    "caption_hi": "केंद्र से बाहर की ओर ऊर्जा स्तर K, L, M बढ़ते क्रम में होते हैं।",
    "caption_en": "Energy levels K, L, M expand outward from the central nucleus.",
    "viewBox": "0 0 520 260",
    "elements": [
      {
        "kind": "circle",
        "cx": 260,
        "cy": 130,
        "r": 105,
        "fill": "none",
        "stroke": "#7C3AED",
        "strokeWidth": 2
      },
      {
        "kind": "circle",
        "cx": 260,
        "cy": 130,
        "r": 72,
        "fill": "none",
        "stroke": "#059669",
        "strokeWidth": 2
      },
      {
        "kind": "circle",
        "cx": 260,
        "cy": 130,
        "r": 40,
        "fill": "none",
        "stroke": "#1E3A8A",
        "strokeWidth": 2
      },
      {
        "kind": "circle",
        "cx": 260,
        "cy": 130,
        "r": 18,
        "fill": "#FEF3C7",
        "stroke": "#DC2626",
        "strokeWidth": 2.5
      },
      {
        "kind": "circle",
        "cx": 260,
        "cy": 90,
        "r": 5,
        "fill": "#1E3A8A"
      },
      {
        "kind": "circle",
        "cx": 260,
        "cy": 170,
        "r": 5,
        "fill": "#1E3A8A"
      },
      {
        "kind": "circle",
        "cx": 188,
        "cy": 130,
        "r": 5,
        "fill": "#059669"
      },
      {
        "kind": "circle",
        "cx": 332,
        "cy": 130,
        "r": 5,
        "fill": "#059669"
      },
      {
        "kind": "circle",
        "cx": 260,
        "cy": 58,
        "r": 5,
        "fill": "#059669"
      },
      {
        "kind": "circle",
        "cx": 260,
        "cy": 202,
        "r": 5,
        "fill": "#059669"
      },
      {
        "kind": "circle",
        "cx": 365,
        "cy": 130,
        "r": 6,
        "fill": "#7C3AED"
      },
      {
        "kind": "circle",
        "cx": 260,
        "cy": 130,
        "r": 8,
        "fill": "#DC2626"
      },
      {
        "kind": "label",
        "x": 260,
        "y": 118,
        "text_hi": "(1)",
        "text_en": "(1)",
        "fill": "#DC2626",
        "fontSize": 12,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "circle",
        "cx": 298,
        "cy": 118,
        "r": 8,
        "fill": "#1E3A8A"
      },
      {
        "kind": "label",
        "x": 298,
        "y": 103,
        "text_hi": "(2)",
        "text_en": "(2)",
        "fill": "#1E3A8A",
        "fontSize": 12,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "circle",
        "cx": 332,
        "cy": 130,
        "r": 8,
        "fill": "#059669"
      },
      {
        "kind": "label",
        "x": 332,
        "y": 114,
        "text_hi": "(3)",
        "text_en": "(3)",
        "fill": "#059669",
        "fontSize": 12,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "circle",
        "cx": 365,
        "cy": 130,
        "r": 8,
        "fill": "#7C3AED"
      },
      {
        "kind": "label",
        "x": 392,
        "y": 134,
        "text_hi": "(4)",
        "text_en": "(4)",
        "fill": "#7C3AED",
        "fontSize": 12,
        "anchor": "middle",
        "bold": true
      }
    ]
  },
  "hotspots": [
    {
      "id": "h1",
      "x": 260,
      "y": 130,
      "label_code": "1",
      "answer_hi": "नाभिक (11 प्रोटॉन + 12 न्यूट्रॉन)",
      "answer_en": "Nucleus (11 protons + 12 neutrons)",
      "options_hi": [
        "नाभिक (11 प्रोटॉन + 12 न्यूट्रॉन)",
        "K कोश (2 इलेक्ट्रॉन)",
        "L कोश (8 इलेक्ट्रॉन)",
        "M कोश का 1 संयोजकता इलेक्ट्रॉन"
      ],
      "options_en": [
        "Nucleus (11 protons + 12 neutrons)",
        "K Shell (2 electrons)",
        "L Shell (8 electrons)",
        "1 valence electron in M Shell"
      ]
    },
    {
      "id": "h2",
      "x": 298,
      "y": 118,
      "label_code": "2",
      "answer_hi": "K कोश (2 इलेक्ट्रॉन)",
      "answer_en": "K Shell (2 electrons)",
      "options_hi": [
        "नाभिक (11 प्रोटॉन + 12 न्यूट्रॉन)",
        "K कोश (2 इलेक्ट्रॉन)",
        "L कोश (8 इलेक्ट्रॉन)",
        "M कोश का 1 संयोजकता इलेक्ट्रॉन"
      ],
      "options_en": [
        "Nucleus (11 protons + 12 neutrons)",
        "K Shell (2 electrons)",
        "L Shell (8 electrons)",
        "1 valence electron in M Shell"
      ]
    },
    {
      "id": "h3",
      "x": 332,
      "y": 130,
      "label_code": "3",
      "answer_hi": "L कोश (8 इलेक्ट्रॉन)",
      "answer_en": "L Shell (8 electrons)",
      "options_hi": [
        "नाभिक (11 प्रोटॉन + 12 न्यूट्रॉन)",
        "K कोश (2 इलेक्ट्रॉन)",
        "L कोश (8 इलेक्ट्रॉन)",
        "M कोश का 1 संयोजकता इलेक्ट्रॉन"
      ],
      "options_en": [
        "Nucleus (11 protons + 12 neutrons)",
        "K Shell (2 electrons)",
        "L Shell (8 electrons)",
        "1 valence electron in M Shell"
      ]
    },
    {
      "id": "h4",
      "x": 365,
      "y": 130,
      "label_code": "4",
      "answer_hi": "M कोश का 1 संयोजकता इलेक्ट्रॉन",
      "answer_en": "1 valence electron in M Shell",
      "options_hi": [
        "नाभिक (11 प्रोटॉन + 12 न्यूट्रॉन)",
        "K कोश (2 इलेक्ट्रॉन)",
        "L कोश (8 इलेक्ट्रॉन)",
        "M कोश का 1 संयोजकता इलेक्ट्रॉन"
      ],
      "options_en": [
        "Nucleus (11 protons + 12 neutrons)",
        "K Shell (2 electrons)",
        "L Shell (8 electrons)",
        "1 valence electron in M Shell"
      ]
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000029-0004-4000-8000-000000000005', 'bseb-9-sci', 'bseb-9-sci-ch4', 'Isotopes Definition', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB Class 9',
    'समस्थानिकों (Isotopes) की सटीक परिभाषा बनाने हेतु पदों को सही क्रम में सजाएँ:',
    'Arrange the tokens in exact order to build the definition of isotopes:',
    NULL, NULL,
    'समस्थानिकों की परमाणु संख्या समान परंतु द्रव्यमान संख्या भिन्न होती है।', 'Isotopes have the same atomic number but different mass numbers.',
    'सही परिभाषा: "Isotopes have the same atomic number but different mass numbers"।', 'Exact definition: "Isotopes have the same atomic number but different mass numbers".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "समस्थानिक की परिभाषा बनाएँ",
  "prompt_en": "Build the definition of isotopes",
  "grammar_formula": "Term (Isotopes) + Same (atomic number) + Different (mass numbers)",
  "tokens": [
    "Isotopes",
    "have",
    "the",
    "same",
    "atomic",
    "number",
    "but",
    "different",
    "mass",
    "numbers"
  ],
  "distractors": [
    "Isobars",
    "neutrons",
    "charges"
  ],
  "correct_sentence": "Isotopes have the same atomic number but different mass numbers",
  "pronunciation_hi": "आइसोटोप्स हैव द सेम एटॉमिक नंबर बट डिफरेंट मास नंबर्स"
}$json$::jsonb,
    true
  ),
  (
    '10000029-0004-4000-8000-000000000006', 'bseb-9-sci', 'bseb-9-sci-ch4', 'Rutherford Gold Foil Lab', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB Class 9',
    'रदरफोर्ड के स्वर्ण-पन्नी प्रयोग में अधिकतर अल्फा कण बिना विक्षेपित हुए सीधे निकल गए — सही वैज्ञानिक निष्कर्ष चुनें:',
    'In Rutherford’s gold-foil experiment, most alpha particles passed straight through undeflected — pick the right conclusion:',
    NULL, NULL,
    'यदि कोई गोली किसी दीवार से बिना टकराए पार निकल जाए तो दीवार का अधिकांश भाग कैसा होगा?', 'If projectiles pass straight through unobstructed, what does that reveal about the space inside?',
    'अधिकतर α-कणों के सीधे निकल जाने से सिद्ध हुआ कि परमाणु के भीतर का अधिकांश स्थान खाली (रिक्त) है।', 'Most α-particles passing straight through proved that most of the space inside an atom is empty.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "PROMPT_BUILDER",
  "scene_title_hi": "रदरफोर्ड स्वर्ण-पन्नी अल्फा प्रकीर्णन लैब",
  "scene_title_en": "Rutherford Gold-Foil Alpha Scattering Lab",
  "prompt_hi": "प्रयोग में 12,000 अल्फा कणों में से लगभग 11,999 सीधे सोने की पन्नी के पार निकल गए और केवल 1 कण 180° पर वापस लौटा। सीधे निकलने वाले कण क्या सिद्ध करते हैं?",
  "prompt_en": "Out of 12,000 alpha particles fired at thin gold foil, nearly all went straight through while only 1 rebounded at 180°. What do the straight-passing particles prove?",
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "सोने के परमाणु ठोस गोले हैं जिनमें कोई रिक्त स्थान नहीं",
      "label_en": "Gold atoms are solid spheres with zero empty space"
    },
    {
      "id": "c2",
      "icon": "PenTool",
      "label_hi": "अल्फा कण ऋणावेशित होते हैं",
      "label_en": "Alpha particles carry a negative charge"
    },
    {
      "id": "c3",
      "icon": "Search",
      "label_hi": "पूरा परमाणु धनावेश से समान रूप से भरा हुआ है",
      "label_en": "Positive charge is spread uniformly across the whole atom"
    },
    {
      "id": "c4",
      "icon": "Sparkles",
      "label_hi": "परमाणु के भीतर का अधिकांश भाग खाली (रिक्त) है",
      "label_en": "Most of the space inside an atom is empty"
    }
  ],
  "correct_choice_id": "c4"
}$json$::jsonb,
    true
  ),
  (
    '10000029-0004-4000-8000-000000000007', 'bseb-9-sci', 'bseb-9-sci-ch4', 'Neutron Discovery', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'न्यूट्रॉन ($n^0$) की खोज किस वैज्ञानिक ने की थी?',
    'Which scientist discovered the neutron ($n^0$)?',
    $json$[{"key":"A","text_hi":"जेम्स चैडविक (1932)","text_en":"James Chadwick (1932)"},{"key":"B","text_hi":"जे.जे. थॉमसन","text_en":"J.J. Thomson"},{"key":"C","text_hi":"ई. गोल्डस्टीन","text_en":"E. Goldstein"},{"key":"D","text_hi":"जॉन डाल्टन","text_en":"John Dalton"}]$json$::jsonb, 'A',
    'यह खोज 1932 में हुई थी।', 'This discovery was made in 1932.',
    '1932 में जेम्स चैडविक ने आवेशरहित कण न्यूट्रॉन की खोज की थी।', 'James Chadwick discovered the neutral neutron in 1932.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0004-4000-8000-000000000008', 'bseb-9-sci', 'bseb-9-sci-ch4', 'Cl- Valence Electrons', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    '$Cl^-$ आयन में संयोजकता इलेक्ट्रॉनों की संख्या कितनी होती है? (क्लोरीन का $Z = 17$)',
    'The number of valence electrons in a $Cl^-$ ion is: (Atomic number of $Cl = 17$)',
    $json$[{"key":"A","text_hi":"$7$","text_en":"$7$"},{"key":"B","text_hi":"$8$","text_en":"$8$"},{"key":"C","text_hi":"$17$","text_en":"$17$"},{"key":"D","text_hi":"$18$","text_en":"$18$"}]$json$::jsonb, 'B',
    '$Cl^-$ में $17 + 1 = 18$ इलेक्ट्रॉन हैं; विन्यास $2, 8, 8$ देखें।', '$Cl^-$ has $17 + 1 = 18$ electrons; check configuration $2, 8, 8$.',
    '$Cl^-$ का इलेक्ट्रॉनिक विन्यास $2, 8, 8$ होता है, अतः सबसे बाहरी कोश में $8$ संयोजकता इलेक्ट्रॉन हैं।', '$Cl^-$ has configuration $2, 8, 8$, so it has $8$ valence electrons.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0004-4000-8000-000000000009', 'bseb-9-sci', 'bseb-9-sci-ch4', 'Sodium Configuration', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'सोडियम ($Z = 11$) का सही इलेक्ट्रॉनिक विन्यास निम्नलिखित में से कौन-सा है?',
    'Which of the following is the correct electronic configuration of Sodium ($Z = 11$)?',
    $json$[{"key":"A","text_hi":"$2, 9$","text_en":"$2, 9$"},{"key":"B","text_hi":"$8, 2, 1$","text_en":"$8, 2, 1$"},{"key":"C","text_hi":"$2, 8, 1$","text_en":"$2, 8, 1$"},{"key":"D","text_hi":"$2, 1, 8$","text_en":"$2, 1, 8$"}]$json$::jsonb, 'C',
    'K कोश में 2, L कोश में अधिकतम 8 और शेष M कोश में जाते हैं।', 'K holds 2, L holds max 8, and the remainder enters M.',
    'बोर-बरी नियम से $K=2, L=8, M=1$, अतः सोडियम का विन्यास $2, 8, 1$ है।', 'By Bohr-Bury rules, $K=2, L=8, M=1$, giving $2, 8, 1$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0004-4000-8000-000000000010', 'bseb-9-sci', 'bseb-9-sci-ch4', 'Rutherford Discovery', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'रदरफोर्ड का अल्फा-कण प्रकीर्णन प्रयोग किसकी खोज के लिए उत्तरदायी था?',
    'Rutherford’s alpha-particle scattering experiment was responsible for the discovery of:',
    $json$[{"key":"A","text_hi":"इलेक्ट्रॉन","text_en":"Electron"},{"key":"B","text_hi":"न्यूट्रॉन","text_en":"Neutron"},{"key":"C","text_hi":"समस्थानिक","text_en":"Isotopes"},{"key":"D","text_hi":"परमाणु केंद्रक (नाभिक)","text_en":"Atomic nucleus"}]$json$::jsonb, 'D',
    '12,000 में से 1 कण वापस लौटने से परमाणु के किस केंद्रीय भाग का पता चला?', '1 in 12,000 rebounding alpha particles revealed which dense central core?',
    'रदरफोर्ड के स्वर्ण-पन्नी प्रयोग ने परमाणु के अत्यंत छोटे धनावेशित **नाभिक (Atomic Nucleus)** की खोज की।', 'Rutherford’s gold-foil experiment discovered the tiny, dense, positively charged **atomic nucleus**.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0004-4000-8000-000000000011', 'bseb-9-sci', 'bseb-9-sci-ch4', 'Isotopes Difference', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    'एक ही तत्व के समस्थानिकों (Isotopes) में निम्नलिखित में से क्या **भिन्न** होता है?',
    'Isotopes of the same element ALWAYS differ in their:',
    $json$[{"key":"A","text_hi":"न्यूट्रॉनों की संख्या","text_en":"Number of neutrons"},{"key":"B","text_hi":"प्रोटॉनों की संख्या","text_en":"Number of protons"},{"key":"C","text_hi":"परमाणु संख्या","text_en":"Atomic number"},{"key":"D","text_hi":"रासायनिक गुणधर्म","text_en":"Chemical properties"}]$json$::jsonb, 'A',
    'समस्थानिकों में Z समान पर A भिन्न होता है, क्योंकि नाभिक का कौन-सा उदासीन कण बदलता है?', 'Same Z but different A means which neutral nuclear particle varies?',
    'समस्थानिकों में प्रोटॉन व इलेक्ट्रॉन समान होते हैं, परंतु **न्यूट्रॉनों की संख्या** भिन्न होने से द्रव्यमान संख्या बदल जाती है।', 'Isotopes share identical protons and electrons, differing only in their **number of neutrons**.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0004-4000-8000-000000000012', 'bseb-9-sci', 'bseb-9-sci-ch4', 'M Shell Capacity', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    'बोर-बरी नियम ($2n^2$) के अनुसार $M$ कोश ($n = 3$) में अधिकतम कितने इलेक्ट्रॉन समा सकते हैं?',
    'According to the Bohr-Bury rule ($2n^2$), the maximum number of electrons in the $M$ shell ($n = 3$) is:',
    $json$[{"key":"A","text_hi":"$8$","text_en":"$8$"},{"key":"B","text_hi":"$18$","text_en":"$18$"},{"key":"C","text_hi":"$32$","text_en":"$32$"},{"key":"D","text_hi":"$6$","text_en":"$6$"}]$json$::jsonb, 'B',
    '$2n^2$ में $n = 3$ रखें।', 'Substitute $n = 3$ into $2n^2$.',
    '$2 \times 3^2 = 2 \times 9 = 18$ इलेक्ट्रॉन।', '$2 \times 3^2 = 2 \times 9 = 18$ electrons.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0004-4000-8000-000000000013', 'bseb-9-sci', 'bseb-9-sci-ch4', 'Cancer Isotope', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'कैंसर के उपचार में किस तत्व के समस्थानिक का उपयोग किया जाता है?',
    'An isotope of which element is used in the treatment of cancer?',
    $json$[{"key":"A","text_hi":"आयोडीन ($I\\text{-}131$)","text_en":"Iodine ($I\\text{-}131$)"},{"key":"B","text_hi":"यूरेनियम ($U\\text{-}235$)","text_en":"Uranium ($U\\text{-}235$)"},{"key":"C","text_hi":"कोबाल्ट ($Co\\text{-}60$)","text_en":"Cobalt ($Co\\text{-}60$)"},{"key":"D","text_hi":"कार्बन ($C\\text{-}14$)","text_en":"Carbon ($C\\text{-}14$)"}]$json$::jsonb, 'C',
    'घेंघा के लिए आयोडीन और परमाणु भट्टी के लिए यूरेनियम उपयोग होता है।', 'Iodine treats goitre and Uranium fuels nuclear reactors.',
    'कोबाल्ट-60 ($Co\text{-}60$) समस्थानिक से निकलने वाली गामा किरणों का उपयोग कैंसर के उपचार में किया जाता है।', 'Cobalt-60 ($Co\text{-}60$) is used in radiation therapy for cancer treatment.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0004-4000-8000-000000000014', 'bseb-9-sci', 'bseb-9-sci-ch4', 'Isobar Pair', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'आर्गन ($^{40}_{18}Ar$) और कैल्सियम ($^{40}_{20}Ca$) किसका उदाहरण हैं?',
    'Argon ($^{40}_{18}Ar$) and Calcium ($^{40}_{20}Ca$) are an example of:',
    $json$[{"key":"A","text_hi":"समस्थानिक (Isotopes)","text_en":"Isotopes"},{"key":"B","text_hi":"अपररूप (Allotropes)","text_en":"Allotropes"},{"key":"C","text_hi":"समइलेक्ट्रॉनिक (Isoelectronic)","text_en":"Isoelectronic species"},{"key":"D","text_hi":"समभारिक (Isobars)","text_en":"Isobars"}]$json$::jsonb, 'D',
    'दोनों की द्रव्यमान संख्या ($A = 40$) समान है पर परमाणु संख्या ($18$ व $20$) भिन्न है।', 'Both have identical mass number ($A = 40$) but different atomic numbers ($18$ and $20$).',
    'भिन्न तत्वों के वे परमाणु जिनकी द्रव्यमान संख्या समान हो, समभारिक (Isobars) कहलाते हैं।', 'Atoms of different elements sharing the same mass number are called isobars.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0004-4000-8000-000000000015', 'bseb-9-sci', 'bseb-9-sci-ch4', 'No Neutron Atom', 'EXAM_ONLY', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'निम्न में से किस परमाणु के नाभिक में एक भी न्यूट्रॉन नहीं होता?',
    'Which atom has zero neutrons in its nucleus?',
    $json$[{"key":"A","text_hi":"प्रोटियम ($^1_1H$)","text_en":"Protium ($^1_1H$)"},{"key":"B","text_hi":"ड्यूटीरियम ($^2_1H$)","text_en":"Deuterium ($^2_1H$)"},{"key":"C","text_hi":"ट्राइटियम ($^3_1H$)","text_en":"Tritium ($^3_1H$)"},{"key":"D","text_hi":"हीलियम ($^4_2He$)","text_en":"Helium ($^4_2He$)"}]$json$::jsonb, 'A',
    '$N = A - Z = 0$ किसमें है?', 'In which species is $N = A - Z = 0$?',
    'प्रोटियम ($^1_1H$) में $1$ प्रोटॉन और $0$ न्यूट्रॉन होते हैं।', 'Protium ($^1_1H$) has 1 proton and $1 - 1 = 0$ neutrons.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0004-4000-8000-000000000016', 'bseb-9-sci', 'bseb-9-sci-ch4', 'Valency of Oxygen', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Class 9',
    'ऑक्सीजन ($Z = 8$) की संयोजकता कितनी होती है?',
    'What is the valency of Oxygen ($Z = 8$)?',
    $json$[{"key":"A","text_hi":"$6$","text_en":"$6$"},{"key":"B","text_hi":"$2$","text_en":"$2$"},{"key":"C","text_hi":"$8$","text_en":"$8$"},{"key":"D","text_hi":"$4$","text_en":"$4$"}]$json$::jsonb, 'B',
    'विन्यास $2, 6$ है; अष्टक पूरा करने के लिए कितने इलेक्ट्रॉन चाहिए?', 'Configuration is $2, 6$; how many electrons are needed to reach 8?',
    'बाह्य कोश में $6$ इलेक्ट्रॉन हैं, अतः संयोजकता $= 8 - 6 = 2$।', 'With $6$ outer electrons, valency $= 8 - 6 = 2$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0004-4000-8000-000000000017', 'bseb-9-sci', 'bseb-9-sci-ch4', 'Canal Rays Discovery', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Class 9',
    'धनावेशित कैनाल किरणों की खोज 1886 में किसने की थी?',
    'Who discovered positively charged canal rays in 1886?',
    $json$[{"key":"A","text_hi":"नील्स बोर","text_en":"Niels Bohr"},{"key":"B","text_hi":"जेम्स चैडविक","text_en":"James Chadwick"},{"key":"C","text_hi":"ई. गोल्डस्टीन","text_en":"E. Goldstein"},{"key":"D","text_hi":"जे.जे. थॉमसन","text_en":"J.J. Thomson"}]$json$::jsonb, 'C',
    'इन्हीं किरणों से प्रोटॉन के अस्तित्व का पता चला।', 'These rays led to the discovery of the proton.',
    'ई. गोल्डस्टीन ने 1886 में गैस विसर्जन नलिका में धनावेशित कैनाल किरणों की खोज की थी।', 'E. Goldstein discovered positively charged canal rays in 1886.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0004-4000-8000-000000000018', 'bseb-9-sci', 'bseb-9-sci-ch4', 'Neutrons in Sodium', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'सोडियम परमाणु ($^{23}_{11}Na$) के नाभिक में न्यूट्रॉनों की संख्या कितनी होती है?',
    'How many neutrons are present in the nucleus of a sodium atom ($^{23}_{11}Na$)?',
    $json$[{"key":"A","text_hi":"$11$","text_en":"$11$"},{"key":"B","text_hi":"$23$","text_en":"$23$"},{"key":"C","text_hi":"$34$","text_en":"$34$"},{"key":"D","text_hi":"$12$","text_en":"$12$"}]$json$::jsonb, 'D',
    'सूत्र $N = A - Z$ लगाएँ।', 'Use $N = A - Z$.',
    'न्यूट्रॉन $N = 23 - 11 = 12$।', 'Neutrons $N = 23 - 11 = 12$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0004-4000-8000-000000000019', 'bseb-9-sci', 'bseb-9-sci-ch4', 'Isotopes vs Isobars', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB Class 9',
    'समस्थानिक (Isotopes) और समभारिक (Isobars) में उदाहरण सहित अंतर स्पष्ट करें।',
    'Distinguish between Isotopes and Isobars with one example each.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    '1. **समस्थानिक (Isotopes):** एक ही तत्व के ऐसे परमाणु जिनकी परमाणु संख्या ($Z$) समान किंतु द्रव्यमान संख्या ($A$) भिन्न होती है। इनके रासायनिक गुण समान होते हैं। उदाहरण: हाइड्रोजन के समस्थानिक $^1_1H, ^2_1H, ^3_1H$ या $^{35}_{17}Cl, ^{37}_{17}Cl$।
2. **समभारिक (Isobars):** भिन्न-भिन्न तत्वों के ऐसे परमाणु जिनकी द्रव्यमान संख्या ($A$) समान किंतु परमाणु संख्या ($Z$) भिन्न होती है। इनके रासायनिक गुण भिन्न होते हैं। उदाहरण: आर्गन ($^{40}_{18}Ar$) और कैल्सियम ($^{40}_{20}Ca$)।', '1. **Isotopes:** Atoms of the same element having the same atomic number ($Z$) but different mass numbers ($A$). They have identical chemical properties. Example: $^1_1H, ^2_1H, ^3_1H$ or $^{35}_{17}Cl, ^{37}_{17}Cl$.
2. **Isobars:** Atoms of different elements having the same mass number ($A$) but different atomic numbers ($Z$). They have different chemical properties. Example: Argon ($^{40}_{18}Ar$) and Calcium ($^{40}_{20}Ca$).',
    $json$[{"cue_hi":"समस्थानिक = समान Z, भिन्न A (¹H, ²H, ³H)","cue_en":"Isotopes = same Z, diff A (¹H, ²H, ³H)"},{"cue_hi":"समभारिक = समान A, भिन्न Z (⁴⁰₁₈Ar, ⁴⁰₂₀Ca)","cue_en":"Isobars = same A, diff Z (⁴⁰₁₈Ar, ⁴⁰₂₀Ca)"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"समस्थानिक की परिभाषा व सटीक उदाहरण","criterion_en":"Definition of isotopes with valid example"},{"step_no":2,"marks":1,"criterion_hi":"समभारिक की परिभाषा व सटीक उदाहरण","criterion_en":"Definition of isobars with valid example"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0004-4000-8000-000000000020', 'bseb-9-sci', 'bseb-9-sci-ch4', 'Rutherford Experiment & Bohr Model', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB Class 9',
    'रदरफोर्ड के स्वर्ण-पन्नी अल्फा प्रकीर्णन प्रयोग के तीन प्रमुख प्रेक्षण, उनके निष्कर्ष तथा इस मॉडल की प्रमुख कमी लिखें। नील्स बोर ने इस कमी को कैसे दूर किया?',
    'Describe the three key observations, corresponding conclusions, and major drawback of Rutherford’s gold-foil experiment. How did Niels Bohr overcome this drawback?',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    '### 1. रदरफोर्ड के प्रयोग के 3 प्रेक्षण और निष्कर्ष
1. **अधिकतर $\alpha$-कण बिना विक्षेपित हुए सीधे निकल गए** $\Rightarrow$ परमाणु का अधिकांश भाग खाली (रिक्त) है।
2. **बहुत कम $\alpha$-कण छोटे कोणों से विक्षेपित हुए** $\Rightarrow$ परमाणु में धनावेशित भाग बहुत कम स्थान घेरता है।
3. **लगभग 12,000 में से 1 कण $180^\circ$ पर वापस लौट आया** $\Rightarrow$ परमाणु का संपूर्ण धनावेश और द्रव्यमान केंद्र के अत्यंत छोटे व सघन **नाभिक** में संकेंद्रित है।

### 2. रदरफोर्ड मॉडल की प्रमुख कमी
विद्युत-चुंबकीय सिद्धांत के अनुसार वृत्ताकार कक्षा में घूमता त्वरित इलेक्ट्रॉन लगातार ऊर्जा विकिरण करेगा और अंततः नाभिक में गिरकर परमाणु को अस्थायी बना देगा — जबकि वास्तव में परमाणु स्थायी होता है।

### 3. नील्स बोर का समाधान (1913)
बोर ने बताया कि इलेक्ट्रॉन केवल कुछ निश्चित **विविक्त कक्षाओं** ($K, L, M, N$; अधिकतम $2n^2$ इलेक्ट्रॉन) में चक्कर लगाते हैं और इन कक्षाओं में रहते हुए ऊर्जा का विकिरण नहीं करते। इससे परमाणु के स्थायित्व की सटीक व्याख्या हो गई।', '### 1. Three Observations & Conclusions of Rutherford’s Experiment
1. **Most $\alpha$-particles passed straight through undeflected** $\Rightarrow$ Most of the space inside an atom is empty.
2. **A few $\alpha$-particles deflected through small angles** $\Rightarrow$ Positive charge occupies very little space.
3. **About 1 in 12,000 rebounded by $180^\circ$** $\Rightarrow$ All positive charge and mass are concentrated in a tiny, dense central **nucleus**.

### 2. Major Drawback of Rutherford’s Model
Any charged particle moving in a circular orbit undergoes acceleration and should radiate energy, causing electrons to lose energy and spiral into the nucleus — contradicting the observed stability of atoms.

### 3. Niels Bohr’s Solution (1913)
Bohr postulated that electrons revolve only in special **discrete orbits** ($K, L, M, N$ holding up to $2n^2$ electrons) without radiating energy while in those fixed energy levels, explaining atomic stability.',
    $json$[{"cue_hi":"3 प्रेक्षण: सीधे गए (खाली), मुड़े (छोटा धनावेश), 1/12000 लौटा (नाभिक)","cue_en":"3 obs: straight (empty), small angle (tiny +), 1/12000 rebound (nucleus)"},{"cue_hi":"कमी: त्वरित इलेक्ट्रॉन ऊर्जा खोकर नाभिक में गिरता (अस्थायित्व)","cue_en":"Drawback: accelerating e⁻ would radiate energy & collapse"},{"cue_hi":"बोर सुधार: विविक्त K-L-M-N ऊर्जा स्तर, कोई ऊर्जा विकिरण नहीं","cue_en":"Bohr fix: discrete K-L-M-N shells, zero energy radiation"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1.5,"criterion_hi":"तीनों प्रेक्षणों का स्पष्ट वर्णन","criterion_en":"Clear statement of all three observations"},{"step_no":2,"marks":1.5,"criterion_hi":"प्रत्येक प्रेक्षण से जुड़ा सटीक निष्कर्ष (रिक्त स्थान व नाभिक)","criterion_en":"Exact conclusion linked to each observation"},{"step_no":3,"marks":1,"criterion_hi":"रदरफोर्ड मॉडल की परमाणु स्थायित्व संबंधी कमी","criterion_en":"Atomic stability drawback of Rutherford’s model"},{"step_no":4,"marks":1,"criterion_hi":"नील्स बोर की विविक्त कक्षा (K,L,M,N) द्वारा समाधान","criterion_en":"Bohr’s discrete orbit (K,L,M,N) resolution"}]$json$::jsonb,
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
-- CHAPTER 5: BSEB-9-SCI-CH5 — The Fundamental Unit of Life
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-9-sci-ch5',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: जीवन की मौलिक इकाई (कोशिका)",
  "title_en": "30-Second Mindmap: The Fundamental Unit of Life (Cell)",
  "read_time_seconds": 30,
  "central_node": {
    "id": "sci9-5-root",
    "label_hi": "कोशिका (The Cell)",
    "label_en": "The Cell",
    "subtitle_hi": "संरचनात्मक व क्रियात्मक इकाई · रॉबर्ट हुक (1665)",
    "subtitle_en": "Structural & Functional Unit · Robert Hooke (1665)"
  },
  "branches": [
    {
      "id": "sci9-5-b1",
      "label_hi": "1. प्लाज्मा झिल्ली, परासरण व भित्ति",
      "label_en": "1. Membrane, Osmosis & Cell Wall",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "sci9-5-b1-1",
          "label_hi": "वरणात्मक पारगम्य झिल्ली",
          "label_en": "Selectively Permeable Membrane",
          "detail_hi": "लिपिड व प्रोटीन से निर्मित; परासरण द्वारा जल का संचलन (अल्पपरासरी में फूलना)।",
          "detail_en": "Made of lipids & proteins; osmosis moves water (swells in hypotonic solution)."
        },
        {
          "id": "sci9-5-b1-2",
          "label_hi": "कोशिका भित्ति (सेलुलोस)",
          "label_en": "Cell Wall (Cellulose)",
          "detail_hi": "केवल पादप, कवक व जीवाणु में; पादप कोशिका को फटने से बचाती है।",
          "detail_en": "Present in plants, fungi, bacteria; prevents bursting in hypotonic media."
        }
      ]
    },
    {
      "id": "sci9-5-b2",
      "label_hi": "2. केन्द्रक व प्रोकैरियोटिक/यूकैरियोटिक",
      "label_en": "2. Nucleus & Pro/Eukaryotes",
      "color": "#059669",
      "children": [
        {
          "id": "sci9-5-b2-1",
          "label_hi": "केन्द्रक (रॉबर्ट ब्राउन 1831)",
          "label_en": "Nucleus (Robert Brown 1831)",
          "detail_hi": "क्रोमोसोम (DNA + प्रोटीन) में आनुवंशिक इकाई जीन होते हैं।",
          "detail_en": "Chromosomes (DNA + protein) carry hereditary units called genes."
        },
        {
          "id": "sci9-5-b2-2",
          "label_hi": "प्रोकैरियोट बनाम यूकैरियोट",
          "label_en": "Prokaryote vs Eukaryote",
          "detail_hi": "जीवाणु में केन्द्रक झिल्ली नहीं (केन्द्रकाय/Nucleoid); यूकैरियोट में झिल्लीयुक्त अंगक।",
          "detail_en": "Bacteria lack nuclear membrane (nucleoid); eukaryotes have membrane-bound organelles."
        }
      ]
    },
    {
      "id": "sci9-5-b3",
      "label_hi": "3. प्रमुख कोशिकांग (Organelles)",
      "label_en": "3. Key Cell Organelles",
      "color": "#D97706",
      "children": [
        {
          "id": "sci9-5-b3-1",
          "label_hi": "माइटोकॉन्ड्रिया व लाइसोसोम",
          "label_en": "Mitochondria & Lysosomes",
          "detail_hi": "माइटोकॉन्ड्रिया = बिजलीघर (ATP, स्वयं का DNA); लाइसोसोम = आत्मघाती थैली।",
          "detail_en": "Mitochondria = powerhouse (ATP, own DNA); Lysosomes = suicide bags."
        },
        {
          "id": "sci9-5-b3-2",
          "label_hi": "ER, गॉल्जीकाय, प्लास्टिड व रसधानी",
          "label_en": "ER, Golgi, Plastids & Vacuoles",
          "detail_hi": "RER प्रोटीन, SER वसा बनाता है; क्लोरोप्लास्ट में स्वयं का DNA व पर्णहरित।",
          "detail_en": "RER makes protein, SER lipids; chloroplasts carry chlorophyll & own DNA."
        }
      ]
    },
    {
      "id": "sci9-5-b4",
      "label_hi": "4. पादप बनाम जन्तु कोशिका व विभाजन",
      "label_en": "4. Plant vs Animal Cell & Division",
      "color": "#7C3AED",
      "children": [
        {
          "id": "sci9-5-b4-1",
          "label_hi": "पादप कोशिका की 3 पहचान",
          "label_en": "3 Plant Cell Hallmarks",
          "detail_hi": "सेलुलोस कोशिका भित्ति, प्लास्टिड (हरितलवक) तथा बड़ी केंद्रीय रसधानी (50-90%)।",
          "detail_en": "Cellulose cell wall, plastids (chloroplasts), and large central vacuole (50-90%)."
        },
        {
          "id": "sci9-5-b4-2",
          "label_hi": "समसूत्री व अर्धसूत्री विभाजन",
          "label_en": "Mitosis & Meiosis",
          "detail_hi": "समसूत्री (वृद्धि हेतु 2 समान कोशिकाएँ); अर्धसूत्री (युग्मक हेतु 4 आधे गुणसूत्र वाली कोशिकाएँ)।",
          "detail_en": "Mitosis (2 identical cells for growth); Meiosis (4 haploid gametes)."
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "sci9-5-sec1-discovery-osmosis",
    "order": 1,
    "heading_hi": "1. कोशिका की खोज, प्लाज्मा झिल्ली, परासरण और कोशिका भित्ति",
    "heading_en": "1. Cell Discovery, Plasma Membrane, Osmosis & Cell Wall",
    "analogy_hi": "जैसे बिहार में ईंट के घर की हर दीवार एक-एक ईंट जोड़कर बनती है, वैसे ही हर जीव का शरीर सूक्ष्म **कोशिकाओं (Cells)** से बना है! स्कूल की प्रयोगशाला में प्याज की पतली झिल्ली (Onion Peel) को सैफ्रेनिन से रंगकर सूक्ष्मदर्शी से देखने पर ठीक ईंट की दीवार जैसे आयताकार कक्ष दिखते हैं।",
    "analogy_en": "Just as a Bihar brick house is built brick by brick, every living body is built of tiny **cells**! Staining a thin onion peel with safranin under a school microscope reveals neat brick-like rectangular rooms.",
    "visual_diagram": {
      "type": "TIMELINE",
      "title_hi": "कोशिका विज्ञान के ऐतिहासिक मील के पत्थर (1665–1855)",
      "title_en": "Historical Milestones of Cell Biology (1665–1855)",
      "caption_hi": "ये 5 वैज्ञानिक नाम व वर्ष बिहार बोर्ड के वस्तुनिष्ठ प्रश्नों में बार-बार पूछे जाते हैं।",
      "caption_en": "These 5 scientists and milestones frequently appear in BSEB objective exams.",
      "events": [
        {
          "year": "1665",
          "title_hi": "रॉबर्ट हुक — कोशिका की खोज",
          "title_en": "Robert Hooke — Discovered Cell",
          "detail_hi": "कॉर्क की पतली काट में मधुमक्खी के छत्ते जैसे मृत कक्ष देखे और \"Cell\" नाम दिया।",
          "detail_en": "Observed honeycomb-like dead compartments in cork slice and coined \"Cell\".",
          "highlight": true
        },
        {
          "year": "1674",
          "title_hi": "ल्यूवेनहॉक — प्रथम जीवित कोशिका",
          "title_en": "Leeuwenhoek — First Living Cell",
          "detail_hi": "उन्नत सूक्ष्मदर्शी से तालाब के जल में स्वतंत्र रूप से जीवित कोशिकाएँ देखीं।",
          "detail_en": "Observed free-living cells in pond water with an improved microscope."
        },
        {
          "year": "1831",
          "title_hi": "रॉबर्ट ब्राउन — केन्द्रक की खोज",
          "title_en": "Robert Brown — Discovered Nucleus",
          "detail_hi": "कोशिका के भीतर नियंत्रण केंद्र \"केन्द्रक (Nucleus)\" का पता लगाया।",
          "detail_en": "Discovered the control centre \"Nucleus\" inside the cell.",
          "highlight": true
        },
        {
          "year": "1838-39",
          "title_hi": "श्लाइडेन, श्वान व पुरकिंजे",
          "title_en": "Schleiden, Schwann & Purkinje",
          "detail_hi": "कोशिका सिद्धांत दिया तथा पुरकिंजे (1839) ने जीवद्रव्य (Protoplasm) नाम दिया।",
          "detail_en": "Proposed Cell Theory; Purkinje (1839) coined the term Protoplasm."
        },
        {
          "year": "1855",
          "title_hi": "रुडोल्फ विर्चो — कोशिका सिद्धांत विस्तार",
          "title_en": "Rudolf Virchow — Cell Theory Expansion",
          "detail_hi": "बताया कि सभी नई कोशिकाएँ पूर्ववर्ती कोशिकाओं से ही बनती हैं।",
          "detail_en": "Established that all cells arise from pre-existing cells."
        }
      ]
    },
    "concept_md_hi": "### प्लाज्मा झिल्ली (कोशिका झिल्ली) और परासरण (Osmosis)\n- प्लाज्मा झिल्ली लचीली, लिपिड और प्रोटीन से बनी **वरणात्मक पारगम्य झिल्ली (Selectively Permeable Membrane)** है जो केवल चुनिंदा पदार्थों को अंदर-बाहर जाने देती है।\n- **$CO_2$ व $O_2$ का संचलन:** उच्च सांद्रता से निम्न सांद्रता की ओर **विसरण (Diffusion)** द्वारा।\n- **जल का संचलन — परासरण (Osmosis):** वरणात्मक पारगम्य झिल्ली के आर-पार जल के अणुओं का उच्च जल सांद्रता से निम्न जल सांद्रता की ओर जाना।\n\n### तीन प्रकार के विलयनों में कोशिका का व्यवहार\n1. **अल्पपरासरी दाबी विलयन (Hypotonic Solution):** बाहर जल अधिक $\\rightarrow$ जल कोशिका के अंदर जाता है $\\rightarrow$ **कोशिका फूल जाती है** (जैसे पानी में भिगोई किशमिश)।\n2. **समपरासरी विलयन (Isotonic Solution):** अंदर-बाहर जल सांद्रता समान $\\rightarrow$ कोई शुद्ध परिवर्तन नहीं, आकार यथावत रहता है।\n3. **अतिपरासरी दाबी विलयन (Hypertonic Solution):** बाहर जल कम (गाढ़ा नमक/चीनी घोल) $\\rightarrow$ जल कोशिका से बाहर निकलता है $\\rightarrow$ **कोशिका सिकुड़ जाती है** (पादप कोशिका में इसे **जीवद्रव्यकुंचन / Plasmolysis** कहते हैं)।\n- **एंडोसाइटोसिस (Endocytosis):** लचीली प्लाज्मा झिल्ली की सहायता से **अमीबा** बाहरी भोजन को निगल लेता है।\n\n### कोशिका भित्ति (Cell Wall)\nपादप कोशिकाओं में प्लाज्मा झिल्ली के बाहर **सेलुलोस** की बनी दृढ़ निर्जीव परत होती है। यह पादप, कवक व जीवाणु कोशिकाओं को अत्यंत तनु (अल्पपरासरी) माध्यम में बिना फटे सुरक्षित रखती है।",
    "concept_md_en": "### Plasma Membrane & Osmosis\n- The plasma membrane is a flexible **selectively permeable membrane** made of lipids and proteins that controls entry and exit of specific substances.\n- **Gases ($CO_2, O_2$):** Move across the membrane by **diffusion** from higher to lower concentration.\n- **Water — Osmosis:** Movement of water molecules through a selectively permeable membrane from a region of high water concentration to low water concentration.\n\n### Behaviour of a Cell in Three Types of Solutions\n1. **Hypotonic Solution:** Higher water outside $\\rightarrow$ water enters the cell $\\rightarrow$ **cell swells up** (e.g., raisins soaked in plain water).\n2. **Isotonic Solution:** Equal water concentration inside and out $\\rightarrow$ no net water movement; cell size stays unchanged.\n3. **Hypertonic Solution:** Lower water outside (strong salt/sugar solution) $\\rightarrow$ water leaves the cell $\\rightarrow$ **cell shrinks** (in plant cells, shrinkage of contents away from the cell wall is **plasmolysis**).\n- **Endocytosis:** Flexibility of the plasma membrane allows **Amoeba** to engulf food from its external environment.\n\n### Cell Wall\nOutside the plasma membrane in plant cells lies a rigid non-living wall composed of **cellulose**. It gives structural strength and prevents plant, fungal, and bacterial cells from bursting in very dilute (hypotonic) solutions.",
    "exam_tip_hi": "BSEB कक्षा 9 में परासरण के तीनों विलयन (Hypotonic = फूलना, Isotonic = समान, Hypertonic = सिकुड़ना) तथा **सेलुलोस कोशिका भित्ति** हर साल पूछे जाते हैं।",
    "exam_tip_en": "BSEB Class 9 annually tests all 3 osmosis outcomes (Hypotonic = swell, Isotonic = unchanged, Hypertonic = shrink) and **cellulose cell wall**.",
    "glossary_terms": [
      {
        "term_hi": "परासरण (Osmosis)",
        "term_en": "Osmosis",
        "pronunciation_hi": "ऑस्मोसिस",
        "definition_hi": "वरणात्मक पारगम्य झिल्ली से होकर जल के अणुओं का उच्च सांद्रता से निम्न सांद्रता की ओर विसरण।",
        "definition_en": "Diffusion of water across a selectively permeable membrane from high to low water concentration."
      },
      {
        "term_hi": "जीवद्रव्यकुंचन (Plasmolysis)",
        "term_en": "Plasmolysis",
        "pronunciation_hi": "प्लाज्मोलिसिस",
        "definition_hi": "अतिपरासरी विलयन में जल ह्रास होने पर पादप कोशिका के भीतर के जीवद्रव्य का कोशिका भित्ति से सिकुड़कर दूर हटना।",
        "definition_en": "Shrinkage of living plant cell contents away from the cell wall due to water loss in hypertonic media."
      },
      {
        "term_hi": "एंडोसाइटोसिस (Endocytosis)",
        "term_en": "Endocytosis",
        "pronunciation_hi": "एंडोसाइटोसिस",
        "definition_hi": "प्लाज्मा झिल्ली के लचीलेपन द्वारा एककोशिकीय जीव (अमीबा) द्वारा बाहरी भोजन निगलने की प्रक्रिया।",
        "definition_en": "Process by which Amoeba engulfs food via its flexible plasma membrane."
      }
    ],
    "quick_check": {
      "q_hi": "सूखी किशमिश को पहले सादे पानी में और फिर गाढ़े चीनी के घोल में रखने पर क्या परिवर्तन होगा?",
      "q_en": "What happens when dried raisins are placed first in plain water and then in a concentrated sugar solution?",
      "answer_hi": "सादे पानी (अल्पपरासरी) में जल प्रवेश से किशमिश फूल जाएगी; गाढ़े चीनी घोल (अतिपरासरी) में जल बाहर निकलने से वह पुनः सिकुड़ जाएगी।",
      "answer_en": "In plain water (hypotonic) raisins swell up by absorbing water; in concentrated sugar solution (hypertonic) they lose water and shrink back."
    }
  },
  {
    "id": "sci9-5-sec2-nucleus-prokaryote",
    "order": 2,
    "heading_hi": "2. केन्द्रक (Nucleus) तथा प्रोकैरियोटिक बनाम यूकैरियोटिक कोशिका",
    "heading_en": "2. Nucleus & Prokaryotic vs Eukaryotic Cells",
    "analogy_hi": "जैसे किसी बिहार सरकारी स्कूल में **प्रधानाध्यापक का कक्ष (Principal Office)** सभी कक्षाओं का नियंत्रण करता है और वहाँ सभी रिकॉर्ड फाइलें रखी होती हैं, वैसे ही कोशिका का **केन्द्रक (Nucleus)** सभी जैविक क्रियाओं को नियंत्रित करता है और इसमें आनुवंशिक फाइलें (**DNA व जीन**) सुरक्षित रहती हैं!",
    "analogy_en": "Just as the **Principal’s Office** coordinates an entire Bihar school and stores all master records, the **Nucleus** directs all cell activities and houses genetic blueprints (**DNA & genes**)!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "प्रोकैरियोटिक बनाम यूकैरियोटिक कोशिका (5 मुख्य अंतर)",
      "title_en": "Prokaryotic vs Eukaryotic Cells (5 Key Differences)",
      "caption_hi": "केन्द्रक झिल्ली की उपस्थिति या अनुपस्थिति इन दोनों के बीच का सबसे प्रमुख आधार है।",
      "caption_en": "Presence or absence of a nuclear membrane is the primary distinction.",
      "headers_hi": [
        "विशेषता",
        "प्रोकैरियोटिक कोशिका (Prokaryotic)",
        "यूकैरियोटिक कोशिका (Eukaryotic)"
      ],
      "headers_en": [
        "Feature",
        "Prokaryotic Cell",
        "Eukaryotic Cell"
      ],
      "rows": [
        {
          "cells_hi": [
            "आकार",
            "सामान्यतः छोटा (1–10 µm)",
            "सामान्यतः बड़ा (5–100 µm)"
          ],
          "cells_en": [
            "Size",
            "Generally small (1–10 µm)",
            "Generally large (5–100 µm)"
          ]
        },
        {
          "cells_hi": [
            "केन्द्रकीय क्षेत्र",
            "स्पष्ट नहीं; केन्द्रक झिल्ली अनुपस्थित — इसे केन्द्रकाय (Nucleoid) कहते हैं",
            "सुस्पष्ट तथा दोहरी केन्द्रक झिल्ली से घिरा हुआ"
          ],
          "cells_en": [
            "Nuclear Region",
            "Poorly defined; no nuclear membrane — called Nucleoid",
            "Well-defined and enclosed by a double nuclear membrane"
          ]
        },
        {
          "cells_hi": [
            "क्रोमोसोम (गुणसूत्र)",
            "केवल एकल (Single) क्रोमोसोम",
            "एक से अधिक क्रोमोसोम"
          ],
          "cells_en": [
            "Chromosomes",
            "Single chromosome only",
            "More than one chromosome"
          ]
        },
        {
          "cells_hi": [
            "झिल्लीयुक्त कोशिकांग",
            "अनुपस्थित (माइटोकॉन्ड्रिया, ER आदि नहीं)",
            "उपस्थित (माइटोकॉन्ड्रिया, गॉल्जीकाय, ER, प्लास्टिड)"
          ],
          "cells_en": [
            "Membrane-bound Organelles",
            "Absent (no mitochondria, ER, Golgi)",
            "Present (mitochondria, Golgi, ER, plastids)"
          ]
        },
        {
          "cells_hi": [
            "उदाहरण",
            "जीवाणु (Bacteria), नील-हरित शैवाल",
            "पादप, जन्तु, कवक, अमीबा, मनुष्य"
          ],
          "cells_en": [
            "Examples",
            "Bacteria, blue-green algae (cyanobacteria)",
            "Plants, animals, fungi, Amoeba, humans"
          ]
        }
      ]
    },
    "concept_md_hi": "### केन्द्रक की संरचना व कार्य\n- **केन्द्रक झिल्ली:** दोहरी परत वाली झिल्ली जिसमें सूक्ष्म छिद्र होते हैं, जो कोशिकाद्रव्य व केन्द्रक के बीच पदार्थों का आवागमन कराते हैं।\n- **क्रोमोसोम (गुणसूत्र):** कोशिका विभाजन के समय छड़ के आकार में दिखाई देते हैं। ये **DNA (डीऑक्सीराइबोन्यूक्लिक अम्ल)** और **प्रोटीन** के बने होते हैं।\n- **जीन (Genes):** DNA के क्रियात्मक खंड को जीन कहते हैं जो माता-पिता के लक्षणों को संतान में पहुँचाते हैं।\n- **क्रोमैटिन पदार्थ:** जब कोशिका विभाजित नहीं हो रही होती, तो DNA उलझे धागों के जाल (क्रोमैटिन) के रूप में पड़ा रहता है।\n\n### वायरस (विषाणु) का अपवाद\nवायरस में किसी भी प्रकार की झिल्ली नहीं होती और न ही उसमें सजीवों के स्वतंत्र लक्षण दिखते हैं जब तक वह किसी जीवित कोशिका (पोषी) में प्रवेश कर उसकी मशीनरी का उपयोग न करे।",
    "concept_md_en": "### Structure & Role of the Nucleus\n- **Nuclear Membrane:** Double-layered porous envelope controlling transport between nucleoplasm and cytoplasm.\n- **Chromosomes:** Rod-shaped structures visible during cell division, made of **DNA (Deoxyribonucleic Acid)** and **protein**.\n- **Genes:** Functional segments of DNA that pass hereditary traits from parents to offspring.\n- **Chromatin Material:** Entangled thread-like mass of DNA seen in a non-dividing cell.\n\n### Why Viruses Are Special\nViruses lack any cell membrane and show no characteristics of life until they enter a living host cell and hijack its machinery to multiply.",
    "exam_tip_hi": "BSEB OMR में सीधा प्रश्न: **\"DNA के क्रियात्मक खंड को क्या कहते हैं?\"** उत्तर: **जीन (Gene)**। और प्रोकैरियोटिक कोशिका के अस्पष्ट केन्द्रक क्षेत्र को **केन्द्रकाय (Nucleoid)** कहते हैं।",
    "exam_tip_en": "Direct BSEB OMR questions: **\"Functional segments of DNA are called?\"** → **Genes**. Undefined nuclear region in prokaryotes → **Nucleoid**.",
    "glossary_terms": [
      {
        "term_hi": "केन्द्रकाय (Nucleoid)",
        "term_en": "Nucleoid",
        "pronunciation_hi": "न्यूक्लियॉइड",
        "definition_hi": "प्रोकैरियोटिक कोशिका का बिना झिल्ली वाला अस्पष्ट केन्द्रकीय क्षेत्र जिसमें केवल न्यूक्लिक अम्ल होता है।",
        "definition_en": "Undefined nuclear region lacking a membrane in prokaryotes, containing only nucleic acid."
      },
      {
        "term_hi": "जीन (Gene)",
        "term_en": "Gene",
        "pronunciation_hi": "जीन",
        "definition_hi": "DNA का क्रियात्मक खंड जो आनुवंशिक लक्षणों को एक पीढ़ी से दूसरी पीढ़ी तक ले जाता है।",
        "definition_en": "Functional segment of DNA responsible for inheriting traits across generations."
      }
    ],
    "quick_check": {
      "q_hi": "क्रोमोसोम (गुणसूत्र) किन दो मुख्य पदार्थों से मिलकर बने होते हैं?",
      "q_en": "Which two main biomolecules make up chromosomes?",
      "answer_hi": "DNA (डीऑक्सीराइबोन्यूक्लिक अम्ल) और प्रोटीन।",
      "answer_en": "DNA (Deoxyribonucleic acid) and protein."
    }
  },
  {
    "id": "sci9-5-sec3-organelles",
    "order": 3,
    "heading_hi": "3. प्रमुख कोशिकांग: ER, गॉल्जीकाय, लाइसोसोम, माइटोकॉन्ड्रिया, प्लास्टिड और रसधानी",
    "heading_en": "3. Cell Organelles: ER, Golgi, Lysosomes, Mitochondria, Plastids & Vacuoles",
    "analogy_hi": "एक यूकैरियोटिक कोशिका ठीक पटना शहर की तरह चलती है: **माइटोकॉन्ड्रिया** बरौनी थर्मल पावर जैसा बिजलीघर (ATP) है, **गॉल्जीकाय** डाकघर (पैकिंग-डिलीवरी) है, **ER** सड़क-निर्माण जाल है, **लाइसोसोम** नगर निगम की सफाई गाड़ी है और पादप कोशिका में **क्लोरोप्लास्ट** सौर ऊर्जा रसोईघर है!",
    "analogy_en": "A eukaryotic cell runs like a well-organised city: **Mitochondria** are the power station (ATP), **Golgi apparatus** is the post office (packaging & dispatch), **ER** is the highway factory, **Lysosomes** are the sanitation crew, and **Chloroplasts** are solar kitchens!",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "पादप कोशिका की संरचना व प्रमुख कोशिकांग",
      "title_en": "Structure of a Plant Cell & Major Organelles",
      "caption_hi": "सेलुलोस कोशिका भित्ति, बड़ी केंद्रीय रसधानी, क्लोरोप्लास्ट, केन्द्रक व माइटोकॉन्ड्रिया स्पष्ट दर्शित हैं।",
      "caption_en": "Cellulose cell wall, large central vacuole, chloroplast, nucleus, and mitochondrion clearly shown.",
      "viewBox": "0 0 580 280",
      "elements": [
        {
          "kind": "rect",
          "x": 55,
          "y": 25,
          "width": 320,
          "height": 230,
          "rx": 18,
          "fill": "#DCFCE7",
          "stroke": "#065F46",
          "strokeWidth": 4
        },
        {
          "kind": "rect",
          "x": 65,
          "y": 35,
          "width": 300,
          "height": 210,
          "rx": 14,
          "fill": "#F0FDF4",
          "stroke": "#059669",
          "strokeWidth": 2
        },
        {
          "kind": "rect",
          "x": 165,
          "y": 65,
          "width": 175,
          "height": 120,
          "rx": 28,
          "fill": "#DBEAFE",
          "stroke": "#1D4ED8",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 252,
          "y": 128,
          "text_hi": "बड़ी रसधानी",
          "text_en": "Large Vacuole",
          "fill": "#1E3A8A",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "circle",
          "cx": 118,
          "cy": 95,
          "r": 34,
          "fill": "#EDE9FE",
          "stroke": "#6D28D9",
          "strokeWidth": 2.5
        },
        {
          "kind": "circle",
          "cx": 118,
          "cy": 95,
          "r": 10,
          "fill": "#7C3AED"
        },
        {
          "kind": "label",
          "x": 118,
          "y": 118,
          "text_hi": "केन्द्रक",
          "text_en": "Nucleus",
          "fill": "#5B21B6",
          "fontSize": 10,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "ellipse",
          "cx": 120,
          "cy": 195,
          "rx": 32,
          "ry": 16,
          "fill": "#FEF3C7",
          "stroke": "#D97706",
          "strokeWidth": 2
        },
        {
          "kind": "path",
          "d": "M 98 195 Q 108 185 118 195 T 138 195",
          "fill": "none",
          "stroke": "#B45309",
          "strokeWidth": 1.6
        },
        {
          "kind": "ellipse",
          "cx": 245,
          "cy": 218,
          "rx": 36,
          "ry": 15,
          "fill": "#86EFAC",
          "stroke": "#15803D",
          "strokeWidth": 2
        },
        {
          "kind": "line",
          "x1": 225,
          "y1": 218,
          "x2": 265,
          "y2": 218,
          "stroke": "#166534",
          "strokeWidth": 2
        },
        {
          "kind": "arrow",
          "x1": 405,
          "y1": 50,
          "x2": 376,
          "y2": 50,
          "stroke": "#065F46",
          "strokeWidth": 1.8
        },
        {
          "kind": "label",
          "x": 412,
          "y": 54,
          "text_hi": "कोशिका भित्ति (सेलुलोस)",
          "text_en": "Cell Wall (Cellulose)",
          "fill": "#065F46",
          "fontSize": 12,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "arrow",
          "x1": 405,
          "y1": 110,
          "x2": 342,
          "y2": 110,
          "stroke": "#1D4ED8",
          "strokeWidth": 1.8
        },
        {
          "kind": "label",
          "x": 412,
          "y": 114,
          "text_hi": "केंद्रीय रसधानी (50–90%)",
          "text_en": "Central Vacuole (50–90%)",
          "fill": "#1D4ED8",
          "fontSize": 12,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "arrow",
          "x1": 405,
          "y1": 165,
          "x2": 155,
          "y2": 195,
          "stroke": "#D97706",
          "strokeWidth": 1.8
        },
        {
          "kind": "label",
          "x": 412,
          "y": 169,
          "text_hi": "माइटोकॉन्ड्रिया (ATP बिजलीघर)",
          "text_en": "Mitochondrion (ATP Powerhouse)",
          "fill": "#B45309",
          "fontSize": 12,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "arrow",
          "x1": 405,
          "y1": 218,
          "x2": 284,
          "y2": 218,
          "stroke": "#15803D",
          "strokeWidth": 1.8
        },
        {
          "kind": "label",
          "x": 412,
          "y": 222,
          "text_hi": "क्लोरोप्लास्ट (हरितलवक)",
          "text_en": "Chloroplast (Plastid)",
          "fill": "#15803D",
          "fontSize": 12,
          "anchor": "start",
          "bold": true
        }
      ]
    },
    "concept_md_hi": "### 6 प्रमुख कोशिकांगों के कार्य (BSEB के हर वर्ष के प्रश्न)\n1. **अंतर्द्रव्यी जालिका (Endoplasmic Reticulum — ER):**\n   - **खुरदरी ER (RER):** इस पर **राइबोसोम** लगे होते हैं जो **प्रोटीन संश्लेषण** करते हैं।\n   - **चिकनी ER (SER):** वसा/लिपिड निर्माण तथा कशेरुकी यकृत कोशिकाओं में विष एवं दवाओं का **निराविषीकरण (Detoxification)** करती है।\n   - **झिल्ली जीवात्-जनन (Membrane Biogenesis):** ER से बने प्रोटीन व लिपिड मिलकर नई कोशिका झिल्ली बनाते हैं।\n2. **गॉल्जी उपकरण (कैमिलो गॉल्जी):** ER में संश्लेषित पदार्थों का **संचयन, रूपांतरण व पैकिंग** करना, सामान्य शर्करा से जटिल शर्करा बनाना और **लाइसोसोम का निर्माण** करना।\n3. **लाइसोसोम (\"आत्मघाती थैली\" / Suicide Bags):** इसमें अत्यंत शक्तिशाली **पाचन एंजाइम** होते हैं जो बाहरी जीवाणुओं व टूटे कोशिकांगों को पचाकर कोशिका की सफाई करते हैं। यदि कोशिका क्षतिग्रस्त हो जाए तो लाइसोसोम फटकर अपनी ही कोशिका को पचा लेता है!\n4. **माइटोकॉन्ड्रिया (\"कोशिका का बिजलीघर\" / Powerhouse):** दोहरी झिल्ली (भीतरी झिल्ली अत्यधिक वलित क्रिस्टी बनाती है)। यह **ATP (एडिनोसिन ट्राइफॉस्फेट — कोशिका की ऊर्जा मुद्रा)** के रूप में ऊर्जा उत्पन्न करता है। इसमें **स्वयं का DNA और राइबोसोम** होते हैं!\n5. **प्लास्टिड (केवल पादप कोशिका में):**\n   - **क्रोमोप्लास्ट (रंगीन):** क्लोरोफिल युक्त क्रोमोप्लास्ट को **क्लोरोप्लास्ट (हरितलवक)** कहते हैं जहाँ प्रकाश संश्लेषण होता है।\n   - **ल्यूकोप्लास्ट (रंगहीन/सफेद):** स्टार्च, तेल व प्रोटीन का संचयन करता है। प्लास्टिड में भी **स्वयं का DNA व राइबोसोम** होते हैं!\n6. **रसधानियाँ (Vacuoles):** ठोस या तरल पदार्थों की संग्रह थैलियाँ। पादप कोशिका का **50% से 90% आयतन** केंद्रीय रसधानी घेरती है और स्फीति (Turgidity) प्रदान करती है।\n\n### कोशिका विभाजन (Cell Division)\n- **समसूत्री विभाजन (Mitosis):** कायिक कोशिकाओं में वृद्धि व मरम्मत हेतु — 1 मातृ कोशिका से **2 समान संतति कोशिकाएँ** (गुणसूत्र संख्या समान)।\n- **अर्धसूत्री विभाजन (Meiosis):** जनन कोशिकाओं में युग्मक (Gametes) निर्माण हेतु — 1 मातृ कोशिका से **4 संतति कोशिकाएँ** जिनमें गुणसूत्रों की संख्या **आधी** रह जाती है।",
    "concept_md_en": "### Functions of the 6 Major Cell Organelles (Top BSEB Questions)\n1. **Endoplasmic Reticulum (ER):**\n   - **Rough ER (RER):** Studded with **ribosomes** that synthesise **proteins**.\n   - **Smooth ER (SER):** Manufactures fats/lipids and helps **detoxify** poisons and drugs in vertebrate liver cells.\n   - **Membrane Biogenesis:** Proteins and lipids made by ER assemble to build the cell membrane.\n2. **Golgi Apparatus (Camillo Golgi):** **Storage, modification, and packaging** of ER products, synthesising complex sugars from simple sugars, and forming **lysosomes**.\n3. **Lysosomes (\"Suicide Bags\"):** Filled with powerful **digestive enzymes** that clean up cellular waste and bacteria. If the cell gets damaged, lysosomes burst and digest their own cell!\n4. **Mitochondria (\"Powerhouse of the Cell\"):** Double-membraned (inner membrane deeply folded to increase ATP surface area). Releases energy as **ATP (Adenosine Triphosphate — energy currency)**. Possesses **its own DNA and ribosomes**!\n5. **Plastids (Plant cells ONLY):**\n   - **Chromoplasts (Coloured):** Chlorophyll-bearing chromoplasts are **chloroplasts** (site of photosynthesis).\n   - **Leucoplasts (White/colourless):** Store starch, oils, and protein granules. Plastids also contain **their own DNA and ribosomes**!\n6. **Vacuoles:** Storage sacs; occupy **50%–90% of a plant cell’s volume**, providing turgidity and rigidity.\n\n### Cell Division\n- **Mitosis:** For growth and repair — 1 mother cell divides into **2 identical daughter cells** (same chromosome number).\n- **Meiosis:** For gamete formation — 1 mother cell produces **4 daughter cells** with **half** the chromosome number.",
    "exam_tip_hi": "BSEB का गोल्डन सवाल: **\"ऐसे कौन से दो कोशिकांग हैं जिनमें स्वयं का DNA और राइबोसोम होते हैं?\"** उत्तर: **माइटोकॉन्ड्रिया और प्लास्टिड (क्लोरोप्लास्ट)**!",
    "exam_tip_en": "Golden BSEB question: **\"Which two organelles possess their own DNA and ribosomes?\"** Answer: **Mitochondria and Plastids (Chloroplasts)**!",
    "glossary_terms": [
      {
        "term_hi": "एटीपी (ATP)",
        "term_en": "ATP (Adenosine Triphosphate)",
        "pronunciation_hi": "एडिनोसिन ट्राइफॉस्फेट",
        "definition_hi": "माइटोकॉन्ड्रिया में निर्मित कोशिका की ऊर्जा मुद्रा जो सभी जैविक क्रियाओं को ऊर्जा देती है।",
        "definition_en": "Energy currency of the cell generated in mitochondria to drive cellular reactions."
      },
      {
        "term_hi": "झिल्ली जीवात्-जनन",
        "term_en": "Membrane Biogenesis",
        "pronunciation_hi": "मेम्ब्रेन बायोजेनेसिस",
        "definition_hi": "ER द्वारा निर्मित प्रोटीन और लिपिड से नई कोशिका झिल्ली के निर्माण की प्रक्रिया।",
        "definition_en": "Process of building cell membranes using proteins and lipids produced by the ER."
      },
      {
        "term_hi": "ल्यूकोप्लास्ट (Leucoplast)",
        "term_en": "Leucoplast",
        "pronunciation_hi": "ल्यूकोप्लास्ट",
        "definition_hi": "रंगहीन प्लास्टिड जो पौधों में स्टार्च, तेल व प्रोटीन कणिकाओं का संचयन करता है।",
        "definition_en": "Colourless plastid storing starch, oils, and protein granules in plants."
      }
    ],
    "quick_check": {
      "q_hi": "लाइसोसोम को \"कोशिका की आत्मघाती थैली\" क्यों कहा जाता है?",
      "q_en": "Why are lysosomes known as the \"suicide bags\" of a cell?",
      "answer_hi": "जब कोशिका क्षतिग्रस्त या मृत हो जाती है, तो लाइसोसोम फट जाते हैं और उनके शक्तिशाली पाचक एंजाइम अपनी ही कोशिका को पचा डालते हैं।",
      "answer_en": "When a cell gets damaged, lysosomes burst and their powerful digestive enzymes digest the entire cell itself."
    }
  },
  {
    "id": "sci9-5-sec4-plant-vs-animal",
    "order": 4,
    "heading_hi": "4. पादप कोशिका बनाम जन्तु कोशिका — संपूर्ण तुलना",
    "heading_en": "4. Plant Cell vs Animal Cell — Complete Comparison",
    "analogy_hi": "बिहार के खेतों में खड़ा आम का पेड़ तेज आँधी-धूप में भी भागकर छुप नहीं सकता, इसलिए प्रकृति ने उसकी हर कोशिका को मजबूत **कोशिका भित्ति**, पानी जमा करने की **बड़ी रसधानी** और खुद खाना बनाने का **हरितलवक** दिया है — जो जन्तु कोशिका में नहीं होते!",
    "analogy_en": "A mango tree in a Bihar orchard cannot run away from storms or summer heat, so nature gave every plant cell a rigid **cell wall**, a **large water vacuole**, and **chloroplasts** to make its own food — all absent in animal cells!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "पादप कोशिका बनाम जन्तु कोशिका (BSEB 5-अंक मानक सारणी)",
      "title_en": "Plant Cell vs Animal Cell (BSEB 5-Mark Standard Table)",
      "caption_hi": "परीक्षा में यह 5-बिंदु सारणी सीधे पूरे अंक दिलाती है।",
      "caption_en": "This crisp 5-point table earns full marks directly in exams.",
      "headers_hi": [
        "आधार",
        "पादप कोशिका (Plant Cell)",
        "जन्तु कोशिका (Animal Cell)"
      ],
      "headers_en": [
        "Basis",
        "Plant Cell",
        "Animal Cell"
      ],
      "rows": [
        {
          "cells_hi": [
            "कोशिका भित्ति",
            "सेलुलोस की बनी दृढ़ कोशिका भित्ति उपस्थित",
            "कोशिका भित्ति अनुपस्थित (केवल प्लाज्मा झिल्ली)"
          ],
          "cells_en": [
            "Cell Wall",
            "Rigid cellulose cell wall present",
            "Absent (only flexible plasma membrane)"
          ]
        },
        {
          "cells_hi": [
            "प्लास्टिड (लवक)",
            "क्लोरोप्लास्ट आदि प्लास्टिड उपस्थित",
            "प्लास्टिड अनुपस्थित"
          ],
          "cells_en": [
            "Plastids",
            "Present (chloroplasts, chromoplasts, leucoplasts)",
            "Absent"
          ]
        },
        {
          "cells_hi": [
            "रसधानी (Vacuole)",
            "एक बहुत बड़ी केंद्रीय रसधानी (50–90% आयतन)",
            "बहुत छोटी व अनेक अथवा अनुपस्थित"
          ],
          "cells_en": [
            "Vacuole",
            "Single large central vacuole (50–90% volume)",
            "Very small and many, or absent"
          ]
        },
        {
          "cells_hi": [
            "केन्द्रक की स्थिति",
            "बड़ी रसधानी के कारण परिधि (किनारे) की ओर",
            "सामान्यतः कोशिका के केंद्र में स्थित"
          ],
          "cells_en": [
            "Nucleus Position",
            "Pushed towards the periphery by the vacuole",
            "Usually located near the centre"
          ]
        },
        {
          "cells_hi": [
            "भोजन संचयन",
            "स्टार्च (मंड) के रूप में संचित",
            "ग्लाइकोजन के रूप में संचित"
          ],
          "cells_en": [
            "Stored Food",
            "Stored mainly as starch",
            "Stored mainly as glycogen"
          ]
        }
      ]
    },
    "concept_md_hi": "### समसूत्री बनाम अर्धसूत्री विभाजन की मुख्य तुलना\n- **समसूत्री (Mitosis):** शरीर की सामान्य वृद्धि व घाव भरने में। 1 कोशिका $\\rightarrow$ 2 समान कोशिकाएँ, गुणसूत्र संख्या बराबर ($2n \\rightarrow 2n$)।\n- **अर्धसूत्री (Meiosis):** जनन अंगों में शुक्राणु/अंडाणु (युग्मक) बनाने में। 1 कोशिका $\\rightarrow$ 4 कोशिकाएँ, गुणसूत्र संख्या आधी ($2n \\rightarrow n$) ताकि निषेचन पर पुनः $2n$ हो जाए।",
    "concept_md_en": "### Mitosis vs Meiosis at a Glance\n- **Mitosis:** Occurs in somatic cells for growth and tissue repair. 1 cell $\\rightarrow$ 2 identical daughter cells with identical chromosome count ($2n \\rightarrow 2n$).\n- **Meiosis:** Occurs in reproductive tissues to produce gametes. 1 cell $\\rightarrow$ 4 daughter cells with half the chromosome count ($2n \\rightarrow n$), ensuring normal $2n$ count after fertilisation.",
    "exam_tip_hi": "यदि प्रश्न 5 अंकों का हो तो पादप व जन्तु कोशिका के 5 अंतर लिखकर एक सरल नामांकित चित्र अवश्य बना दें।",
    "exam_tip_en": "For a 5-mark Plant vs Animal cell question, write 5 tabular differences plus a clean labelled sketch.",
    "glossary_terms": [
      {
        "term_hi": "समसूत्री विभाजन (Mitosis)",
        "term_en": "Mitosis",
        "pronunciation_hi": "माइटोसिस",
        "definition_hi": "कोशिका विभाजन जिससे वृद्धि व मरम्मत हेतु मातृ कोशिका के समान गुणसूत्र वाली 2 संतति कोशिकाएँ बनती हैं।",
        "definition_en": "Cell division for growth/repair producing 2 genetically identical daughter cells."
      },
      {
        "term_hi": "अर्धसूत्री विभाजन (Meiosis)",
        "term_en": "Meiosis",
        "pronunciation_hi": "मियोसिस",
        "definition_hi": "जनन कोशिकाओं का विभाजन जिससे आधी गुणसूत्र संख्या वाली 4 युग्मक कोशिकाएँ बनती हैं।",
        "definition_en": "Reproductive cell division producing 4 gametes each with half the chromosome number."
      }
    ],
    "quick_check": {
      "q_hi": "पादप कोशिका में केन्द्रक बीच में न होकर किनारे (परिधि) की ओर क्यों होता है?",
      "q_en": "Why is the nucleus pushed toward the periphery in a mature plant cell?",
      "answer_hi": "क्योंकि पादप कोशिका के केंद्र में एक बहुत बड़ी रसधानी (50–90% आयतन) स्थित होती है।",
      "answer_en": "Because a huge central vacuole occupies 50–90% of the plant cell’s centre."
    }
  },
  {
    "id": "sci9-5-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (NCERT/SCERT बिहार) के संपूर्ण अभ्यास प्रश्नोत्तर",
    "heading_en": "5. Complete NCERT/SCERT Bihar Textbook Exercise Solutions",
    "analogy_hi": "अध्याय 5 के NCERT अभ्यास के सभी 11 प्रश्न हर वर्ष बिहार बोर्ड की त्रैमासिक और वार्षिक परीक्षा में सीधे पूछे जाते हैं।",
    "analogy_en": "All 11 NCERT exercises of Chapter 5 appear verbatim across Bihar Board quarterly and annual exams.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "NCERT अभ्यास प्रश्न 3 से 10: एक-नज़र सटीक उत्तर कुंजी",
      "title_en": "NCERT Exercises Q3 to Q10: Quick Master Solution Key",
      "caption_hi": "सभी महत्वपूर्ण कारण-आधारित (Why/What if) प्रश्नों के संक्षिप्त बोर्ड उत्तर।",
      "caption_en": "Crisp board-ready solutions to every reasoning question.",
      "headers_hi": [
        "NCERT प्रश्न",
        "मुख्य प्रश्न",
        "सटीक वैज्ञानिक उत्तर"
      ],
      "headers_en": [
        "NCERT Q",
        "Question Prompt",
        "Exact Scientific Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "Q3",
            "प्लाज्मा झिल्ली फट जाए तो क्या होगा?",
            "आंतरिक कोशिकाद्रव्य बाहर निकल जाएगा, परासरण-नियमन रुकेगा और कोशिका मृत हो जाएगी।"
          ],
          "cells_en": [
            "Q3",
            "What if plasma membrane ruptures?",
            "Cell contents leak out, selective regulation fails, and the cell dies."
          ]
        },
        {
          "cells_hi": [
            "Q4",
            "गॉल्जी उपकरण न हो तो क्या होगा?",
            "ER में बने प्रोटीन-वसा की पैकिंग, रूपांतरण व परिवहन रुक जाएगा तथा लाइसोसोम नहीं बनेंगे।"
          ],
          "cells_en": [
            "Q4",
            "What if Golgi apparatus is absent?",
            "Packaging, modification, and dispatch of ER materials halt and lysosomes cannot form."
          ]
        },
        {
          "cells_hi": [
            "Q5",
            "कोशिका का बिजलीघर कौन है और क्यों?",
            "माइटोकॉन्ड्रिया, क्योंकि यह श्वसन द्वारा ATP के रूप में जीवन के लिए ऊर्जा मुक्त करता है।"
          ],
          "cells_en": [
            "Q5",
            "Which organelle is powerhouse & why?",
            "Mitochondria, because they release energy required for life as ATP molecules."
          ]
        },
        {
          "cells_hi": [
            "Q6",
            "झिल्ली के लिपिड व प्रोटीन कहाँ बनते हैं?",
            "प्रोटीन खुरदरी ER (RER) पर और लिपिड चिकनी ER (SER) में संश्लेषित होते हैं।"
          ],
          "cells_en": [
            "Q6",
            "Where are membrane lipids & proteins made?",
            "Proteins on Rough ER (RER) and lipids in Smooth ER (SER)."
          ]
        },
        {
          "cells_hi": [
            "Q7",
            "अमीबा अपना भोजन कैसे प्राप्त करता है?",
            "लचीली प्लाज्मा झिल्ली द्वारा एंडोसाइटोसिस (कूटपाद से घेरकर) प्रक्रिया से।"
          ],
          "cells_en": [
            "Q7",
            "How does Amoeba obtain its food?",
            "Through endocytosis by engulfing food with its flexible plasma membrane."
          ]
        }
      ]
    },
    "concept_md_hi": "### NCERT अभ्यास प्रश्न 9 (आलू परासरण प्रयोग) व प्रश्न 10 का संपूर्ण हल\n\n**प्रश्न 9 (छीले आलू के 4 कप A, B, C, D का परासरण प्रयोग):**\n- **कप A (खाली):** पानी एकत्र नहीं हुआ।\n- **कप B (1 चम्मच चीनी) और कप C (1 चम्मच नमक):** दोनों के खाली भाग में जल एकत्र हो गया, क्योंकि कप के भीतर उच्च विलेय सांद्रता होने से बाहर का जल **परासरण (Osmosis)** द्वारा आलू की जीवित कोशिकाओं से होकर भीतर आ गया।\n- **कप D (उबले आलू में 1 चम्मच चीनी):** जल एकत्र **नहीं** हुआ, क्योंकि उबालने से आलू की कोशिकाएँ व प्लाज्मा झिल्ली मृत हो गईं और परासरण केवल जीवित वरणात्मक पारगम्य झिल्ली से होता है।\n- **कप A (नियंत्रण / Control):** यह तुलना के लिए जरूरी है कि बिना विलेय के जल स्वतः भीतर नहीं जाता।\n\n**प्रश्न 10 (कोशिका विभाजन के प्रकार):**\n- शरीर की वृद्धि व चोटिल ऊतकों की मरम्मत के लिए **समसूत्री विभाजन (Mitosis)** तथा युग्मक (शुक्राणु/अंडाणु) निर्माण के लिए **अर्धसूत्री विभाजन (Meiosis)** आवश्यक है।",
    "concept_md_en": "### Complete Solutions to NCERT Q9 (Potato Osmosis Experiment) & Q10\n\n**Q9 (4 Scooped Potato Cups A, B, C, D):**\n- **Cup A (Empty control):** No water collects.\n- **Cup B (1 tsp sugar) & Cup C (1 tsp salt):** Water gathers inside the hollowed portions because external water moves through living potato cells into the hypertonic cavity by **osmosis**.\n- **Cup D (Boiled potato + 1 tsp sugar):** NO water collects because boiling kills the potato cells and destroys the selectively permeable plasma membrane required for osmosis.\n- **Role of Cup A:** Serves as an experimental control proving water does not enter spontaneously without a concentration gradient.\n\n**Q10 (Types of Cell Division):**\n- **Mitosis** is needed for body growth and repair of worn-out tissues; **Meiosis** is required for forming gametes.",
    "exam_tip_hi": "आलू प्रयोग (NCERT Q9) से सीधा 2-अंकीय प्रश्न: **\"उबले हुए आलू के कप D में जल क्यों नहीं भरा?\"** उत्तर: **उबालने से कोशिका झिल्ली मृत हो गई, अतः परासरण नहीं हुआ।**",
    "exam_tip_en": "Direct 2-mark exam question from NCERT Q9: **\"Why did water not collect in boiled potato cup D?\"** Answer: **Boiling killed the selectively permeable membrane, preventing osmosis.**",
    "glossary_terms": [
      {
        "term_hi": "कोशिकाद्रव्य (Cytoplasm)",
        "term_en": "Cytoplasm",
        "pronunciation_hi": "साइटोप्लाज्म",
        "definition_hi": "प्लाज्मा झिल्ली के भीतर स्थित तरल पदार्थ जिसमें सभी विशिष्ट कोशिकांग तैरते रहते हैं।",
        "definition_en": "Fluid content inside the plasma membrane housing all specialised cell organelles."
      },
      {
        "term_hi": "जीवद्रव्य (Protoplasm)",
        "term_en": "Protoplasm",
        "pronunciation_hi": "प्रोटोप्लाज्म",
        "definition_hi": "पुरकिंजे (1839) द्वारा दिया गया नाम — कोशिकाद्रव्य + केन्द्रक को मिलाकर जीवित पदार्थ।",
        "definition_en": "Term coined by Purkinje (1839) for the living substance of a cell (cytoplasm + nucleus)."
      }
    ],
    "quick_check": {
      "q_hi": "उबले हुए आलू के कप में चीनी डालने पर जल भीतर क्यों नहीं आता?",
      "q_en": "Why does water fail to enter a boiled potato cup containing sugar?",
      "answer_hi": "उबालने से कोशिकाएँ मृत हो जाती हैं और उनकी वरणात्मक पारगम्य झिल्ली नष्ट हो जाने से परासरण रुक जाता है।",
      "answer_en": "Boiling kills the cells and destroys their selectively permeable membranes, stopping osmosis."
    }
  },
  {
    "id": "sci9-5-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड कक्षा 9 वार्षिक परीक्षा प्रश्न बैंक एवं मॉडल प्रश्नोत्तर",
    "heading_en": "6. BSEB Class 9 Annual Exam Question Bank & Model Q&A",
    "analogy_hi": "जीवविज्ञान की पहली सीढ़ी \"कोशिका\" से सबसे सरल और सर्वाधिक अंक देने वाले प्रश्न आते हैं — नीचे दिए ब्लूप्रिंट से 7 में से 7 अंक पक्के करें।",
    "analogy_en": "As the opening chapter of Biology, Cell offers the cleanest high-scoring marks — lock in 7/7 with this blueprint.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB कक्षा 9 वार्षिक परीक्षा — अध्याय 5 उच्च-अंक ब्लूप्रिंट",
      "title_en": "BSEB Class 9 Annual Exam — Chapter 5 High-Yield Blueprint",
      "caption_hi": "कोशिकांगों के उपनाम, वैज्ञानिक खोजें व पादप-जन्तु अंतर सर्वाधिक पूछे जाते हैं।",
      "caption_en": "Organelle nicknames, discoverers, and plant-vs-animal differences dominate.",
      "headers_hi": [
        "प्रश्न प्रकार",
        "संभावित प्रश्न",
        "अंक",
        "मुख्य कुंजी शब्द"
      ],
      "headers_en": [
        "Type",
        "High-Yield Question",
        "Marks",
        "Key Scoring Words"
      ],
      "rows": [
        {
          "cells_hi": [
            "OMR वस्तुनिष्ठ",
            "कोशिका खोज / बिजलीघर / आत्मघाती थैली / स्वयं के DNA वाले 2 अंगक",
            "1 × 3",
            "हुक 1665, माइटोकॉन्ड्रिया, लाइसोसोम, प्लास्टिड"
          ],
          "cells_en": [
            "OMR Objective",
            "Cell discoverer / Powerhouse / Suicide bag / 2 DNA organelles",
            "1 × 3",
            "Hooke 1665, Mitochondria, Lysosome, Plastid"
          ]
        },
        {
          "cells_hi": [
            "लघु उत्तरीय (2M)",
            "लाइसोसोम को आत्मघाती थैली क्यों कहते हैं? / परासरण क्या है?",
            "2",
            "पाचक एंजाइम, वरणात्मक पारगम्य झिल्ली"
          ],
          "cells_en": [
            "Short Answer (2M)",
            "Why lysosomes are suicide bags / Define osmosis",
            "2",
            "Digestive enzymes, Selectively permeable membrane"
          ]
        },
        {
          "cells_hi": [
            "दीर्घ उत्तरीय (5M)",
            "पादप व जन्तु कोशिका में अंतर या प्रोकैरियोट बनाम यूकैरियोट",
            "5",
            "5-बिंदु सारणी + नामांकित चित्र"
          ],
          "cells_en": [
            "Long Answer (5M)",
            "Plant vs Animal cell OR Prokaryote vs Eukaryote",
            "5",
            "5-point table + labelled diagram"
          ]
        }
      ]
    },
    "concept_md_hi": "### बिहार बोर्ड मॉडल प्रश्नोत्तर\n\n**मॉडल प्रश्न 1 (2 अंक): कोशिका को जीवन की संरचनात्मक और क्रियात्मक इकाई क्यों कहते हैं?**\n- **उत्तर:** सभी सजीवों का शरीर कोशिकाओं से बना है (संरचनात्मक इकाई) तथा प्रत्येक जीवित कोशिका श्वसन, पोषण, उत्सर्जन व प्रोटीन निर्माण जैसी सभी मूल जैविक क्रियाएँ स्वतंत्र रूप से करने में सक्षम है (क्रियात्मक इकाई)।\n\n**मॉडल प्रश्न 2 (2 अंक): SER और RER में मुख्य अंतर क्या है?**\n- **उत्तर:** खुरदरी अंतर्द्रव्यी जालिका (RER) की सतह पर राइबोसोम जुड़े होते हैं और यह **प्रोटीन** बनाती है; चिकनी ER (SER) पर राइबोसोम नहीं होते और यह **वसा/लिपिड** निर्माण तथा विष-निराविषीकरण करती है।",
    "concept_md_en": "### BSEB Model Q&A\n\n**Model Q1 (2 Marks): Why is the cell called the structural and functional unit of life?**\n- **Answer:** Every living organism’s body is built of cells (structural unit), and each living cell independently performs vital life processes like respiration, protein synthesis, and waste removal (functional unit).\n\n**Model Q2 (2 Marks): Distinguish between RER and SER.**\n- **Answer:** Rough ER (RER) carries ribosomes on its surface and synthesises **proteins**; Smooth ER (SER) lacks ribosomes and synthesises **lipids** while detoxifying poisons in liver cells.",
    "exam_tip_hi": "जीवविज्ञान के हर दीर्घ प्रश्न में उपशीर्षक और सरल पेंसिल आरेख बनाने से उत्तर 10/10 प्रभावशाली बनता है।",
    "exam_tip_en": "Using crisp subheadings and a neat pencil diagram turns every Biology long answer into a 10/10 topper script.",
    "glossary_terms": [
      {
        "term_hi": "राइबोसोम (Ribosome)",
        "term_en": "Ribosome",
        "pronunciation_hi": "राइबोसोम",
        "definition_hi": "झिल्लीरहित सूक्ष्म कोशिकांग जो कोशिका में प्रोटीन संश्लेषण की फैक्ट्री का कार्य करता है।",
        "definition_en": "Non-membranous organelle acting as the protein synthesis factory of every cell."
      },
      {
        "term_hi": "क्लोरोप्लास्ट (हरितलवक)",
        "term_en": "Chloroplast",
        "pronunciation_hi": "क्लोरोप्लास्ट",
        "definition_hi": "पर्णहरित (Chlorophyll) युक्त प्लास्टिड जहाँ पौधों में प्रकाश संश्लेषण द्वारा भोजन बनता है।",
        "definition_en": "Chlorophyll-containing plastid where plants synthesise food via photosynthesis."
      }
    ],
    "quick_check": {
      "q_hi": "प्रोटीन संश्लेषण कोशिका के किस सूक्ष्म अंगक में होता है?",
      "q_en": "Which tiny organelle is the site of protein synthesis in a cell?",
      "answer_hi": "राइबोसोम (Ribosome), जो RER की सतह पर व कोशिकाद्रव्य में पाए जाते हैं।",
      "answer_en": "Ribosomes, found attached to RER and free in the cytoplasm."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "1665 Hooke",
      "fact_hi": "रॉबर्ट हुक ने 1665 में कॉर्क में मृत कोशिका तथा ल्यूवेनहॉक ने 1674 में प्रथम जीवित कोशिका खोजी।",
      "fact_en": "Robert Hooke discovered dead cells in cork (1665); Leeuwenhoek saw first living cells (1674)."
    },
    {
      "tag": "Own DNA",
      "fact_hi": "माइटोकॉन्ड्रिया और प्लास्टिड — ये दो कोशिकांग हैं जिनमें स्वयं का DNA और राइबोसोम होते हैं।",
      "fact_en": "Mitochondria and Plastids are the two organelles containing their own DNA and ribosomes."
    },
    {
      "tag": "Nicknames",
      "fact_hi": "माइटोकॉन्ड्रिया = बिजलीघर (ATP) · लाइसोसोम = आत्मघाती थैली · राइबोसोम = प्रोटीन फैक्ट्री।",
      "fact_en": "Mitochondria = Powerhouse (ATP) · Lysosome = Suicide bag · Ribosome = Protein factory."
    },
    {
      "tag": "Cell Wall",
      "fact_hi": "पादप कोशिका भित्ति सेलुलोस की बनी होती है; केंद्रीय रसधानी पादप कोशिका का 50–90% भाग घेरती है।",
      "fact_en": "Plant cell wall is made of cellulose; central vacuole occupies 50–90% of plant cell volume."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "रॉबर्ट हुक (कोशिका खोज) और रॉबर्ट ब्राउन (केन्द्रक खोज) को आपस में उलट देना।",
      "mistake_en": "Confusing Robert Hooke (Cell, 1665) with Robert Brown (Nucleus, 1831).",
      "fix_hi": "याद रखें: हुक (Hooke) ने कॉर्क में \"Cell\" खोजा; ब्राउन (Brown) ने बीच का भूरा \"Nucleus\" खोजा।",
      "fix_en": "Hooke discovered the Cell (1665); Brown discovered the Nucleus (1831)."
    },
    {
      "mistake_hi": "परासरण को किसी भी गैस के संचलन के लिए लिख देना।",
      "mistake_en": "Using osmosis for gas movement like O₂ or CO₂.",
      "fix_hi": "गैसों के लिए विसरण (Diffusion); परासरण (Osmosis) केवल वरणात्मक झिल्ली से जल के संचलन के लिए होता है।",
      "fix_en": "Diffusion applies to gases; Osmosis is strictly the movement of water through a selectively permeable membrane."
    },
    {
      "mistake_hi": "जन्तु कोशिका में भी कोशिका भित्ति या प्लास्टिड लिख देना।",
      "mistake_en": "Listing cell wall or plastids in animal cells.",
      "fix_hi": "कोशिका भित्ति और प्लास्टिड केवल पादप कोशिकाओं में होते हैं, जन्तु कोशिकाओं में नहीं।",
      "fix_en": "Cell walls and plastids exist in plant cells, never in animal cells."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "माइटोकॉन्ड्रिया, लाइसोसोम, गॉल्जीकाय व प्लास्टिड",
      "topic_en": "Mitochondria, Lysosomes, Golgi & Plastids",
      "years": [
        "2020",
        "2022",
        "2024",
        "2025"
      ],
      "expected_marks": 3
    },
    {
      "topic_hi": "परासरण के तीन विलयन व जीवद्रव्यकुंचन",
      "topic_en": "Osmosis Solutions & Plasmolysis",
      "years": [
        "2021",
        "2023",
        "2025"
      ],
      "expected_marks": 2
    },
    {
      "topic_hi": "पादप बनाम जन्तु कोशिका एवं प्रोकैरियोट बनाम यूकैरियोट",
      "topic_en": "Plant vs Animal Cell & Prokaryote vs Eukaryote",
      "years": [
        "2019",
        "2021",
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
  'bseb-9-sci-ch5',
  3,
  'विद्यार्थी प्याज की झिल्ली की स्लाइड बनाना समझ सकेंगे, परासरण के तीनों विलयनों की भविष्यवाणी कर सकेंगे, प्रोकैरियोट-यूकैरियोट व पादप-जन्तु कोशिका का अंतर स्पष्ट कर सकेंगे और हर कोशिकांग के कार्य बता सकेंगे।',
  'Students will understand onion peel microscopy, predict cell behaviour in all three osmotic solutions, differentiate prokaryote/eukaryote and plant/animal cells, and explain organelle roles.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "पीरियड 1: प्याज झिल्ली अवलोकन, खोज इतिहास व परासरण प्रयोग",
    "phase_en": "Period 1: Onion Peel Activity, History & Raisin Osmosis",
    "teacher_action_hi": "रात भर पानी में भिगोई किशमिश और सूखी किशमिश कक्षा में दिखाकर परासरण की लाइव शुरुआत करें। प्याज के छिलके से पतली झिल्ली निकालकर दिखाएँ और 1665–1855 की समयरेखा बोर्ड पर लिखें।",
    "teacher_action_en": "Bring soaked swollen raisins and dry raisins to class to spark live osmosis inquiry. Peel a translucent onion membrane and chart the 1665–1855 timeline on the board.",
    "student_check_hi": "त्वरित प्रश्न: \"यदि फूली हुई किशमिश को गाढ़े नमक के पानी में डाल दें तो क्या होगा?\"",
    "student_check_en": "Quick check: \"What happens if swollen raisins are placed into concentrated salt water?\""
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "पीरियड 2: केन्द्रक, प्रोकैरियोट बनाम यूकैरियोट व 6 कोशिकांग",
    "phase_en": "Period 2: Nucleus, Prokaryote vs Eukaryote & 6 Organelles",
    "teacher_action_hi": "कोशिका की तुलना शहर के विभागों से करें — बिजलीघर (माइटोकॉन्ड्रिया), डाकघर (गॉल्जी), सफाई दल (लाइसोसोम), प्रोटीन फैक्ट्री (राइबोसोम)। स्वयं के DNA वाले दोनों अंगक अलग से रेखांकित करें।",
    "teacher_action_en": "Use the city-department analogy for mitochondria, Golgi, lysosomes, and ribosomes. Box the two DNA-bearing organelles (mitochondria & plastids) on the board.",
    "student_check_hi": "अचानक प्रश्न: \"कौन से दो कोशिकांग अपना प्रोटीन स्वयं बना सकते हैं?\"",
    "student_check_en": "Cold-call check: \"Which two organelles can make some of their own proteins?\""
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "पीरियड 3: पादप बनाम जन्तु कोशिका चित्र अभ्यास व समसूत्री/अर्धसूत्री",
    "phase_en": "Period 3: Plant vs Animal Cell Diagram & Mitosis/Meiosis",
    "teacher_action_hi": "श्यामपट्ट पर बाईं ओर पादप और दाईं ओर जन्तु कोशिका का साफ चित्र बनाकर 5 अंतर चिह्नित कराएँ। अंत में 10 मौखिक OMR प्रश्न पूछें।",
    "teacher_action_en": "Sketch a plant cell (left) and animal cell (right) side-by-side to highlight 5 differences. Conclude with a 10-question oral OMR quiz.",
    "student_check_hi": "अंतिम जाँच: \"युग्मक निर्माण के लिए समसूत्री विभाजन होता है या अर्धसूत्री?\"",
    "student_check_en": "Exit check: \"Does gamete formation occur by mitosis or meiosis?\""
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "कोशिकांग उपनाम — 10 सेकंड रिवीजन",
    "heading_en": "Organelle Nicknames — 10-Second Recall",
    "points_hi": [
      "माइटोकॉन्ड्रिया = बिजलीघर (ATP ऊर्जा मुद्रा) + स्वयं का DNA",
      "लाइसोसोम = आत्मघाती थैली (पाचक एंजाइम)",
      "क्लोरोप्लास्ट = पादप रसोईघर (प्रकाश संश्लेषण) + स्वयं का DNA",
      "गॉल्जीकाय = पैकिंग व लाइसोसोम निर्माण | राइबोसोम = प्रोटीन फैक्ट्री"
    ],
    "points_en": [
      "Mitochondria = Powerhouse (ATP currency) + Own DNA",
      "Lysosomes = Suicide bags (digestive enzymes)",
      "Chloroplast = Plant kitchen (photosynthesis) + Own DNA",
      "Golgi = Packaging & lysosome synthesis | Ribosome = Protein factory"
    ]
  },
  {
    "heading_hi": "परासरण के 3 विलयन",
    "heading_en": "Three Osmotic Solutions",
    "points_hi": [
      "अल्पपरासरी (Hypotonic) → जल अंदर → कोशिका फूलेगी",
      "समपरासरी (Isotonic) → कोई शुद्ध गति नहीं → आकार समान",
      "अतिपरासरी (Hypertonic) → जल बाहर → कोशिका सिकुड़ेगी (जीवद्रव्यकुंचन)"
    ],
    "points_en": [
      "Hypotonic → Water enters → Cell swells",
      "Isotonic → No net movement → Size unchanged",
      "Hypertonic → Water exits → Cell shrinks (Plasmolysis)"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "शून्य-लागत \"कोशिका शहर भूमिका-अभिनय\" व किशमिश परासरण",
    "title_en": "Zero-Cost \"Cell City Role-Play\" & Raisin Osmosis",
    "materials_hi": "10 किशमिश, 2 गिलास (सादा पानी व नमक का घोल), और 7 नाम-पर्चियाँ।",
    "materials_en": "10 raisins, 2 glasses (plain water & salt solution), and 7 organelle name slips.",
    "steps_hi": "7 छात्रों को केन्द्रक, माइटोकॉन्ड्रिया, लाइसोसोम, गॉल्जी, RER, SER व क्लोरोप्लास्ट की भूमिका दें — प्रत्येक छात्र 15 सेकंड में अपना कार्य व महत्व अभिनय सहित बताए।",
    "steps_en": "Assign 7 students to act as Nucleus, Mitochondria, Lysosome, Golgi, RER, SER, and Chloroplast — each states their function and importance in 15 seconds."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "पादप कोशिका का स्वच्छ नामांकित चित्र बनाएँ तथा 6 प्रमुख कोशिकांगों के 1-1 कार्य लिखें।",
    "task_en": "Draw a neat labelled diagram of a plant cell and list 1 function each for 6 major organelles."
  },
  {
    "level": "BOARD",
    "task_hi": "प्रोकैरियोटिक बनाम यूकैरियोटिक तथा पादप बनाम जन्तु कोशिका के 5-5 अंतर सारणी में लिखें।",
    "task_en": "Tabulate 5 differences each for Prokaryotic vs Eukaryotic and Plant vs Animal cells."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "घर पर दो कटोरी (सादा जल और गाढ़ा चीनी घोल) में चने या किशमिश भिगोकर 6 घंटे बाद के प्रेक्षण व परासरण कारण लिखें।",
    "task_en": "Soak gram seeds or raisins in plain water and concentrated sugar water for 6 hours and record observations with osmotic reasoning."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र सोचते हैं कि कोशिका भित्ति और प्लाज्मा झिल्ली एक ही चीज हैं।",
    "misconception_en": "Students treat cell wall and plasma membrane as identical.",
    "correction_hi": "प्लाज्मा झिल्ली जीवित व वरणात्मक पारगम्य है (सभी कोशिकाओं में); कोशिका भित्ति निर्जीव, सेलुलोस से बनी व केवल पादपों/कवक/जीवाणु में होती है।",
    "correction_en": "Plasma membrane is living and selectively permeable (all cells); cell wall is non-living cellulose found only outside plant/fungal/bacterial membranes."
  },
  {
    "misconception_hi": "छात्र मानते हैं कि DNA केवल केन्द्रक में ही पाया जाता है।",
    "misconception_en": "Students think DNA exists strictly inside the nucleus.",
    "correction_hi": "केन्द्रक के अलावा माइटोकॉन्ड्रिया और प्लास्टिड में भी अपना स्वयं का DNA होता है।",
    "correction_en": "Besides the nucleus, both mitochondria and plastids carry their own circular DNA."
  },
  {
    "misconception_hi": "छात्र सोचते हैं कि विसरण और परासरण बिल्कुल अलग नियम हैं।",
    "misconception_en": "Students think osmosis is unrelated to diffusion.",
    "correction_hi": "परासरण वास्तव में वरणात्मक पारगम्य झिल्ली के आर-पार होने वाला जल का एक विशिष्ट विसरण ही है।",
    "correction_en": "Osmosis is simply a special case of diffusion of water across a selectively permeable membrane."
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
    '10000029-0005-4000-8000-000000000001', 'bseb-9-sci', 'bseb-9-sci-ch5', 'Organelle Nicknames', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Class 9',
    'माइटोकॉन्ड्रिया, लाइसोसोम, राइबोसोम और क्लोरोप्लास्ट के लोकप्रिय उपनाम व कार्य याद करें।',
    'Memorise the classic nicknames and roles of Mitochondria, Lysosome, Ribosome, and Chloroplast.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "कोशिका का बिजलीघर, आत्मघाती थैली, प्रोटीन फैक्ट्री और रसोईघर किन कोशिकांगों को कहते हैं?",
  "front_en": "Which organelles are called Powerhouse, Suicide Bag, Protein Factory, and Kitchen of the cell?",
  "back_hi": "बिजलीघर = माइटोकॉन्ड्रिया (ATP) · आत्मघाती थैली = लाइसोसोम · प्रोटीन फैक्ट्री = राइबोसोम · रसोईघर = क्लोरोप्लास्ट।",
  "back_en": "Powerhouse = Mitochondria (ATP) · Suicide bag = Lysosome · Protein factory = Ribosome · Kitchen = Chloroplast.",
  "pronunciation_hi": "माइटोकॉन्ड्रिया, लाइसोसोम, राइबोसोम, क्लोरोप्लास्ट",
  "mnemonic_hi": "M=मशीन/बिजलीघर, L=लाइसोसोम/लड़ाकू सफाई, R=राइबोसोम/प्रोटीन, C=क्लोरोप्लास्ट/खाना!",
  "mnemonic_en": "M=Mitochondria (ATP power), L=Lysosome (clean-up/suicide), R=Ribosome (protein), C=Chloroplast (cooking)!"
}$json$::jsonb,
    true
  ),
  (
    '10000029-0005-4000-8000-000000000002', 'bseb-9-sci', 'bseb-9-sci-ch5', 'Osmosis Outcomes', 'PRACTICE', 'FLASHCARD', 'BOARD', 'BSEB Class 9',
    'अल्पपरासरी (Hypotonic), समपरासरी (Isotonic) व अतिपरासरी (Hypertonic) विलयन का कोशिका पर प्रभाव याद करें।',
    'Recall the effect of Hypotonic, Isotonic, and Hypertonic solutions on a living cell.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "Hypotonic, Isotonic और Hypertonic विलयन में कोशिका के आकार में क्या बदलाव होता है?",
  "front_en": "How does cell size change in Hypotonic, Isotonic, and Hypertonic solutions?",
  "back_hi": "Hypotonic (बाहर अधिक जल) → कोशिका फूलती है · Isotonic → आकार समान · Hypertonic (गाढ़ा घोल) → जल बाहर निकलता है, कोशिका सिकुड़ती है।",
  "back_en": "Hypotonic → Cell swells · Isotonic → Same size · Hypertonic → Cell loses water and shrinks (plasmolysis).",
  "pronunciation_hi": "हाइपोटोनिक, आइसोटोनिक, हाइपरटोनिक",
  "mnemonic_hi": "Hypo-O = \"O\" जैसा फूलना (Hippo जैसा मोटा); Hyper = सिकुड़ना!",
  "mnemonic_en": "Hypo swells like a Hippo; Iso = Same; Hyper = Shrinks!"
}$json$::jsonb,
    true
  ),
  (
    '10000029-0005-4000-8000-000000000003', 'bseb-9-sci', 'bseb-9-sci-ch5', 'Cell Organelles Match', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB Class 9',
    'प्रत्येक कोशिकांग/वैज्ञानिक को उसके सही कार्य या खोज से मिलाएँ:',
    'Match each cell organelle or scientist with its exact function or discovery:',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "बाएँ स्तंभ को दाएँ स्तंभ के सही उत्तर से जोड़ें",
  "instruction_en": "Pair each item on the left with its correct match on the right",
  "pairs": [
    {
      "id": "p1",
      "left_hi": "रॉबर्ट हुक (1665)",
      "left_en": "Robert Hooke (1665)",
      "right_hi": "कॉर्क में कोशिका की खोज",
      "right_en": "Discovery of cell in cork"
    },
    {
      "id": "p2",
      "left_hi": "माइटोकॉन्ड्रिया",
      "left_en": "Mitochondria",
      "right_hi": "ATP उत्पादन (बिजलीघर)",
      "right_en": "ATP production (Powerhouse)"
    },
    {
      "id": "p3",
      "left_hi": "लाइसोसोम",
      "left_en": "Lysosome",
      "right_hi": "पाचक एंजाइम (आत्मघाती थैली)",
      "right_en": "Digestive enzymes (Suicide bag)"
    },
    {
      "id": "p4",
      "left_hi": "गॉल्जी उपकरण",
      "left_en": "Golgi apparatus",
      "right_hi": "पैकिंग, रूपांतरण व लाइसोसोम निर्माण",
      "right_en": "Packaging, modification & lysosome formation"
    },
    {
      "id": "p5",
      "left_hi": "ल्यूकोप्लास्ट",
      "left_en": "Leucoplast",
      "right_hi": "स्टार्च, तेल व प्रोटीन का संचयन",
      "right_en": "Storage of starch, oil & proteins"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000029-0005-4000-8000-000000000004', 'bseb-9-sci', 'bseb-9-sci-ch5', 'Plant Cell Labeling', 'PRACTICE', 'DIAGRAM_LABEL', 'BOARD', 'BSEB Class 9',
    'पादप कोशिका के आरेख में अंकित भाग (1), (2), (3) और (4) को पहचानें:',
    'Identify labeled parts (1), (2), (3), and (4) in the diagram of a plant cell:',
    NULL, NULL,
    'सबसे बाहरी दृढ़ परत, बीच की बड़ी थैली, किनारे का गोल नियंत्रण केंद्र और हरा लवक पहचानें।', 'Identify the outermost rigid layer, large central sac, round control core, and green plastid.',
    '(1) सेलुलोस कोशिका भित्ति, (2) बड़ी केंद्रीय रसधानी, (3) केन्द्रक, (4) क्लोरोप्लास्ट (हरितलवक)।', '(1) Cellulose cell wall, (2) Large central vacuole, (3) Nucleus, (4) Chloroplast.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "DIAGRAM_LABEL",
  "instruction_hi": "पादप कोशिका के चारों नामांकन बिंदुओं (1–4) का सही नाम चुनें",
  "instruction_en": "Select the correct organelle label for pins (1–4)",
  "diagram": {
    "type": "SVG_DIAGRAM",
    "title_hi": "पादप कोशिका नामांकन अभ्यास",
    "title_en": "Label the Plant Cell Diagram",
    "caption_hi": "पादप कोशिका की चार विशिष्ट संरचनाओं की पहचान करें।",
    "caption_en": "Identify four signature structures of a plant cell.",
    "viewBox": "0 0 520 260",
    "elements": [
      {
        "kind": "rect",
        "x": 95,
        "y": 25,
        "width": 330,
        "height": 210,
        "rx": 18,
        "fill": "#DCFCE7",
        "stroke": "#065F46",
        "strokeWidth": 4
      },
      {
        "kind": "rect",
        "x": 105,
        "y": 35,
        "width": 310,
        "height": 190,
        "rx": 14,
        "fill": "#F0FDF4",
        "stroke": "#059669",
        "strokeWidth": 2
      },
      {
        "kind": "rect",
        "x": 205,
        "y": 60,
        "width": 175,
        "height": 110,
        "rx": 24,
        "fill": "#DBEAFE",
        "stroke": "#1D4ED8",
        "strokeWidth": 2
      },
      {
        "kind": "circle",
        "cx": 152,
        "cy": 95,
        "r": 30,
        "fill": "#EDE9FE",
        "stroke": "#6D28D9",
        "strokeWidth": 2.5
      },
      {
        "kind": "ellipse",
        "cx": 280,
        "cy": 198,
        "rx": 38,
        "ry": 15,
        "fill": "#86EFAC",
        "stroke": "#15803D",
        "strokeWidth": 2
      },
      {
        "kind": "circle",
        "cx": 425,
        "cy": 55,
        "r": 9,
        "fill": "#065F46"
      },
      {
        "kind": "label",
        "x": 455,
        "y": 59,
        "text_hi": "(1)",
        "text_en": "(1)",
        "fill": "#065F46",
        "fontSize": 13,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "circle",
        "cx": 292,
        "cy": 115,
        "r": 9,
        "fill": "#1D4ED8"
      },
      {
        "kind": "label",
        "x": 292,
        "y": 98,
        "text_hi": "(2)",
        "text_en": "(2)",
        "fill": "#1D4ED8",
        "fontSize": 13,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "circle",
        "cx": 152,
        "cy": 95,
        "r": 9,
        "fill": "#6D28D9"
      },
      {
        "kind": "label",
        "x": 152,
        "y": 56,
        "text_hi": "(3)",
        "text_en": "(3)",
        "fill": "#6D28D9",
        "fontSize": 13,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "circle",
        "cx": 280,
        "cy": 198,
        "r": 9,
        "fill": "#15803D"
      },
      {
        "kind": "label",
        "x": 342,
        "y": 202,
        "text_hi": "(4)",
        "text_en": "(4)",
        "fill": "#15803D",
        "fontSize": 13,
        "anchor": "middle",
        "bold": true
      }
    ]
  },
  "hotspots": [
    {
      "id": "h1",
      "x": 425,
      "y": 55,
      "label_code": "1",
      "answer_hi": "कोशिका भित्ति (सेलुलोस)",
      "answer_en": "Cell Wall (Cellulose)",
      "options_hi": [
        "कोशिका भित्ति (सेलुलोस)",
        "बड़ी केंद्रीय रसधानी",
        "केन्द्रक (Nucleus)",
        "क्लोरोप्लास्ट (हरितलवक)"
      ],
      "options_en": [
        "Cell Wall (Cellulose)",
        "Large Central Vacuole",
        "Nucleus",
        "Chloroplast"
      ]
    },
    {
      "id": "h2",
      "x": 292,
      "y": 115,
      "label_code": "2",
      "answer_hi": "बड़ी केंद्रीय रसधानी",
      "answer_en": "Large Central Vacuole",
      "options_hi": [
        "कोशिका भित्ति (सेलुलोस)",
        "बड़ी केंद्रीय रसधानी",
        "केन्द्रक (Nucleus)",
        "क्लोरोप्लास्ट (हरितलवक)"
      ],
      "options_en": [
        "Cell Wall (Cellulose)",
        "Large Central Vacuole",
        "Nucleus",
        "Chloroplast"
      ]
    },
    {
      "id": "h3",
      "x": 152,
      "y": 95,
      "label_code": "3",
      "answer_hi": "केन्द्रक (Nucleus)",
      "answer_en": "Nucleus",
      "options_hi": [
        "कोशिका भित्ति (सेलुलोस)",
        "बड़ी केंद्रीय रसधानी",
        "केन्द्रक (Nucleus)",
        "क्लोरोप्लास्ट (हरितलवक)"
      ],
      "options_en": [
        "Cell Wall (Cellulose)",
        "Large Central Vacuole",
        "Nucleus",
        "Chloroplast"
      ]
    },
    {
      "id": "h4",
      "x": 280,
      "y": 198,
      "label_code": "4",
      "answer_hi": "क्लोरोप्लास्ट (हरितलवक)",
      "answer_en": "Chloroplast",
      "options_hi": [
        "कोशिका भित्ति (सेलुलोस)",
        "बड़ी केंद्रीय रसधानी",
        "केन्द्रक (Nucleus)",
        "क्लोरोप्लास्ट (हरितलवक)"
      ],
      "options_en": [
        "Cell Wall (Cellulose)",
        "Large Central Vacuole",
        "Nucleus",
        "Chloroplast"
      ]
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000029-0005-4000-8000-000000000005', 'bseb-9-sci', 'bseb-9-sci-ch5', 'Mitochondria ATP Rule', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB Class 9',
    'माइटोकॉन्ड्रिया को कोशिका का बिजलीघर कहे जाने का वैज्ञानिक कथन सही क्रम में जोड़ें:',
    'Arrange the tokens in exact order to explain why mitochondria are the powerhouse of the cell:',
    NULL, NULL,
    'माइटोकॉन्ड्रिया ATP अणुओं के रूप में ऊर्जा मुक्त करते हैं।', 'Mitochondria release energy in the form of ATP molecules.',
    'सही कथन: "Mitochondria are called the powerhouse of the cell because they produce ATP molecules"।', 'Exact statement: "Mitochondria are called the powerhouse of the cell because they produce ATP molecules".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "माइटोकॉन्ड्रिया का कार्य वाक्य बनाएँ",
  "prompt_en": "Build the statement explaining mitochondria as powerhouse",
  "grammar_formula": "Organelle (Mitochondria) + Title (powerhouse of the cell) + Reason (produce ATP molecules)",
  "tokens": [
    "Mitochondria",
    "are",
    "called",
    "the",
    "powerhouse",
    "of",
    "the",
    "cell",
    "because",
    "they",
    "produce",
    "ATP",
    "molecules"
  ],
  "distractors": [
    "Lysosomes",
    "starch",
    "destroy"
  ],
  "correct_sentence": "Mitochondria are called the powerhouse of the cell because they produce ATP molecules",
  "pronunciation_hi": "माइटोकॉन्ड्रिया आर कॉल्ड द पावरहाउस ऑफ द सेल बिकॉज दे प्रोड्यूस एटीपी मॉलिक्यूल्स"
}$json$::jsonb,
    true
  ),
  (
    '10000029-0005-4000-8000-000000000006', 'bseb-9-sci', 'bseb-9-sci-ch5', 'Raisin Osmosis Lab', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB Class 9',
    'किशमिश को सादे पानी में भिगोने पर फूल जाने और फिर गाढ़े नमक के घोल में सिकुड़ जाने की प्रक्रिया पहचानें:',
    'Identify the exact process causing raisins to swell in plain water and shrink in concentrated salt water:',
    NULL, NULL,
    'जल के अणु अर्धपारगम्य झिल्ली से होकर उच्च जल सांद्रता से निम्न जल सांद्रता की ओर जाते हैं।', 'Water moves through a selectively permeable membrane from higher to lower water concentration.',
    'सादे पानी (अल्पपरासरी) में अंतःपरासरण से किशमिश फूलती है और गाढ़े नमक घोल (अतिपरासरी) में बहिःपरासरण से सिकुड़ जाती है।', 'Raisins swell by endosmosis in plain water (hypotonic) and shrink by exosmosis in strong salt solution (hypertonic).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "PROMPT_BUILDER",
  "scene_title_hi": "रसोई में किशमिश परासरण प्रयोगशाला",
  "scene_title_en": "Kitchen Raisin Osmosis Lab",
  "prompt_hi": "अंकिता ने सूखी किशमिश को कटोरी के सादे पानी में रात भर रखा तो वे गोल फूल गईं; सुबह उन्हें गाढ़े नमक के घोल में डाला तो वे पिचक गईं। कौन-सी जैविक प्रक्रिया हुई?",
  "prompt_en": "Ankita soaked dry raisins overnight in plain water and they swelled up; placing them in strong salt water made them shrink. Which process caused both changes?",
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "परासरण (Osmosis) — पहले अल्पपरासरी में जल प्रवेश, फिर अतिपरासरी में जल निकास",
      "label_en": "Osmosis — water entry in hypotonic water, then water exit in hypertonic salt solution"
    },
    {
      "id": "c2",
      "icon": "PenTool",
      "label_hi": "प्रकाश संश्लेषण — किशमिश ने रात में भोजन बनाया",
      "label_en": "Photosynthesis — raisins produced food overnight"
    },
    {
      "id": "c3",
      "icon": "Search",
      "label_hi": "समसूत्री विभाजन — किशमिश की कोशिकाएँ दोगुनी हो गईं",
      "label_en": "Mitosis — raisin cells doubled in number"
    },
    {
      "id": "c4",
      "icon": "Sparkles",
      "label_hi": "एंडोसाइटोसिस — किशमिश ने नमक के कण निगल लिए",
      "label_en": "Endocytosis — raisins engulfed salt crystals"
    }
  ],
  "correct_choice_id": "c1"
}$json$::jsonb,
    true
  ),
  (
    '10000029-0005-4000-8000-000000000007', 'bseb-9-sci', 'bseb-9-sci-ch5', 'Cell Discovery', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'सर्वप्रथम 1665 में कॉर्क की पतली काट में "कोशिका" (Cell) की खोज किसने की थी?',
    'Who first discovered the "Cell" in a thin slice of cork in 1665?',
    $json$[{"key":"A","text_hi":"रॉबर्ट हुक","text_en":"Robert Hooke"},{"key":"B","text_hi":"रॉबर्ट ब्राउन","text_en":"Robert Brown"},{"key":"C","text_hi":"कैमिलो गॉल्जी","text_en":"Camillo Golgi"},{"key":"D","text_hi":"पुरकिंजे","text_en":"Purkinje"}]$json$::jsonb, 'A',
    'इन्होंने मधुमक्खी के छत्ते जैसे छोटे कोष्ठकों को Cell नाम दिया था।', 'He named the tiny honeycomb-like compartments "Cells".',
    'रॉबर्ट हुक ने 1665 में स्वनिर्मित सूक्ष्मदर्शी से कॉर्क में कोशिका की खोज की।', 'Robert Hooke discovered cells in cork in 1665 using a self-designed microscope.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0005-4000-8000-000000000008', 'bseb-9-sci', 'bseb-9-sci-ch5', 'Suicide Bag', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'निम्नलिखित में से किस कोशिकांग को "कोशिका की आत्मघाती थैली" (Suicide Bag) कहा जाता है?',
    'Which cell organelle is popularly called the "Suicide Bag of the Cell"?',
    $json$[{"key":"A","text_hi":"राइबोसोम","text_en":"Ribosome"},{"key":"B","text_hi":"लाइसोसोम","text_en":"Lysosome"},{"key":"C","text_hi":"माइटोकॉन्ड्रिया","text_en":"Mitochondria"},{"key":"D","text_hi":"रसधानी","text_en":"Vacuole"}]$json$::jsonb, 'B',
    'इसमें शक्तिशाली पाचक एंजाइम भरे होते हैं।', 'It contains powerful digestive enzymes.',
    'कोशिका क्षतिग्रस्त होने पर लाइसोसोम फटकर अपनी ही कोशिका को पचा लेते हैं, अतः इन्हें आत्मघाती थैली कहते हैं।', 'When a cell is damaged, lysosomes burst and digest their own cell, earning the name suicide bags.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0005-4000-8000-000000000009', 'bseb-9-sci', 'bseb-9-sci-ch5', 'Organelles with Own DNA', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    'केन्द्रक के अतिरिक्त किन दो कोशिकांगों में अपना स्वयं का DNA और राइबोसोम पाया जाता है?',
    'Besides the nucleus, which two cell organelles contain their own DNA and ribosomes?',
    $json$[{"key":"A","text_hi":"गॉल्जीकाय और लाइसोसोम","text_en":"Golgi apparatus and lysosomes"},{"key":"B","text_hi":"रसधानी और अंतर्द्रव्यी जालिका","text_en":"Vacuoles and endoplasmic reticulum"},{"key":"C","text_hi":"माइटोकॉन्ड्रिया और प्लास्टिड","text_en":"Mitochondria and plastids"},{"key":"D","text_hi":"लाइसोसोम और राइबोसोम","text_en":"Lysosomes and ribosomes"}]$json$::jsonb, 'C',
    'इनमें से एक कोशिका का बिजलीघर है और दूसरा पादपों में प्रकाश संश्लेषण करता है।', 'One is the powerhouse of the cell and the other occurs in plant cells for photosynthesis.',
    'माइटोकॉन्ड्रिया और प्लास्टिड (क्लोरोप्लास्ट) में स्वयं का DNA व राइबोसोम होता है जिससे वे अपने कुछ प्रोटीन स्वयं बना लेते हैं।', 'Both mitochondria and plastids contain their own DNA and ribosomes to make some of their own proteins.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0005-4000-8000-000000000010', 'bseb-9-sci', 'bseb-9-sci-ch5', 'Plant Cell Wall Material', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'पादप कोशिका की कोशिका भित्ति मुख्यतः किस जटिल पदार्थ से बनी होती है?',
    'The cell wall of a plant cell is mainly composed of which complex substance?',
    $json$[{"key":"A","text_hi":"प्रोटीन","text_en":"Protein"},{"key":"B","text_hi":"वसा (लिपिड)","text_en":"Lipid"},{"key":"C","text_hi":"स्टार्च","text_en":"Starch"},{"key":"D","text_hi":"सेलुलोस","text_en":"Cellulose"}]$json$::jsonb, 'D',
    'यह एक जटिल कार्बोहाइड्रेट है जो पौधों को संरचनात्मक दृढ़ता देता है।', 'It is a complex fibrous carbohydrate providing structural strength to plants.',
    'पादप कोशिका भित्ति मुख्य रूप से **सेलुलोस** की बनी होती है।', 'Plant cell walls are composed chiefly of **cellulose**.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0005-4000-8000-000000000011', 'bseb-9-sci', 'bseb-9-sci-ch5', 'Detoxification Organelle', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'कशेरुकी जन्तुओं की यकृत (Liver) कोशिकाओं में विष तथा दवाओं का निराविषीकरण (Detoxification) कौन-सा कोशिकांग करता है?',
    'Which organelle plays a crucial role in detoxifying poisons and drugs in vertebrate liver cells?',
    $json$[{"key":"A","text_hi":"चिकनी अंतर्द्रव्यी जालिका (SER)","text_en":"Smooth Endoplasmic Reticulum (SER)"},{"key":"B","text_hi":"खुरदरी अंतर्द्रव्यी जालिका (RER)","text_en":"Rough Endoplasmic Reticulum (RER)"},{"key":"C","text_hi":"ल्यूकोप्लास्ट","text_en":"Leucoplast"},{"key":"D","text_hi":"केन्द्रिका (Nucleolus)","text_en":"Nucleolus"}]$json$::jsonb, 'A',
    'यह वही ER है जिस पर राइबोसोम नहीं होते और जो वसा भी बनाती है।', 'It is the ribosome-free ER that also manufactures lipids.',
    'चिकनी अंतर्द्रव्यी जालिका (SER) यकृत कोशिकाओं में विष व दवाओं को निराविष करने में प्रमुख भूमिका निभाती है।', 'Smooth Endoplasmic Reticulum (SER) detoxifies many poisons and drugs in vertebrate liver cells.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0005-4000-8000-000000000012', 'bseb-9-sci', 'bseb-9-sci-ch5', 'ATP Energy Currency', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    'कोशिका की "ऊर्जा मुद्रा" (Energy Currency) के रूप में किसे जाना जाता है?',
    'Which molecule is known as the "Energy Currency of the Cell"?',
    $json$[{"key":"A","text_hi":"DNA","text_en":"DNA"},{"key":"B","text_hi":"ATP (एडिनोसिन ट्राइफॉस्फेट)","text_en":"ATP (Adenosine Triphosphate)"},{"key":"C","text_hi":"RNA","text_en":"RNA"},{"key":"D","text_hi":"क्लोरोफिल","text_en":"Chlorophyll"}]$json$::jsonb, 'B',
    'इसका निर्माण माइटोकॉन्ड्रिया के भीतर होता है।', 'It is synthesised inside mitochondria.',
    'माइटोकॉन्ड्रिया द्वारा निर्मित ATP (Adenosine Triphosphate) कोशिका की ऊर्जा मुद्रा है।', 'ATP (Adenosine Triphosphate) generated in mitochondria serves as the cell’s energy currency.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0005-4000-8000-000000000013', 'bseb-9-sci', 'bseb-9-sci-ch5', 'Prokaryotic Nucleoid', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    'जीवाणु (Bacteria) जैसी प्रोकैरियोटिक कोशिका के अस्पष्ट व झिल्लीरहित केन्द्रकीय क्षेत्र को क्या कहते हैं?',
    'The undefined nuclear region without a nuclear membrane in prokaryotes like bacteria is called:',
    $json$[{"key":"A","text_hi":"केन्द्रक (Nucleus)","text_en":"Nucleus"},{"key":"B","text_hi":"केन्द्रिका (Nucleolus)","text_en":"Nucleolus"},{"key":"C","text_hi":"केन्द्रकाय (Nucleoid)","text_en":"Nucleoid"},{"key":"D","text_hi":"न्यूक्लियोप्लाज्म","text_en":"Nucleoplasm"}]$json$::jsonb, 'C',
    'इसमें केवल नग्न न्यूक्लिक अम्ल (क्रोमोसोम) होता है।', 'It contains only naked nucleic acid without a nuclear envelope.',
    'प्रोकैरियोटिक कोशिका के अस्पष्ट केन्द्रकीय क्षेत्र को केन्द्रकाय (Nucleoid) कहा जाता है।', 'The membrane-less nuclear region of prokaryotic cells is termed the Nucleoid.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0005-4000-8000-000000000014', 'bseb-9-sci', 'bseb-9-sci-ch5', 'Meiosis Gametes', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'अर्धसूत्री विभाजन (Meiosis) के परिणामस्वरूप एक मातृ कोशिका से कितनी संतति कोशिकाएँ बनती हैं तथा उनमें गुणसूत्रों की संख्या कितनी होती है?',
    'Meiosis of one mother cell produces how many daughter cells, and what is their chromosome number?',
    $json$[{"key":"A","text_hi":"2 कोशिकाएँ, समान गुणसूत्र","text_en":"2 cells, same chromosome number"},{"key":"B","text_hi":"2 कोशिकाएँ, आधे गुणसूत्र","text_en":"2 cells, half chromosome number"},{"key":"C","text_hi":"4 कोशिकाएँ, दोगुने गुणसूत्र","text_en":"4 cells, double chromosome number"},{"key":"D","text_hi":"4 कोशिकाएँ, आधे गुणसूत्र","text_en":"4 cells, half chromosome number"}]$json$::jsonb, 'D',
    '"अर्ध-सूत्री" नाम में ही गुणसूत्रों के आधे होने का संकेत है; इसमें दो क्रमिक विभाजन होते हैं।', 'Meiosis involves two consecutive divisions that halve the chromosome number for gametes.',
    'अर्धसूत्री विभाजन से 1 मातृ कोशिका से **4 संतति कोशिकाएँ** बनती हैं जिनमें मातृ कोशिका की तुलना में **आधे गुणसूत्र** होते हैं।', 'Meiosis produces **4 daughter cells**, each carrying **half** the chromosome count of the mother cell.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0005-4000-8000-000000000015', 'bseb-9-sci', 'bseb-9-sci-ch5', 'Nucleus Discoverer', 'EXAM_ONLY', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    '1831 में कोशिका के भीतर केन्द्रक (Nucleus) की खोज किस वैज्ञानिक ने की थी?',
    'Which scientist discovered the Nucleus inside a cell in 1831?',
    $json$[{"key":"A","text_hi":"रॉबर्ट ब्राउन","text_en":"Robert Brown"},{"key":"B","text_hi":"रॉबर्ट हुक","text_en":"Robert Hooke"},{"key":"C","text_hi":"ल्यूवेनहॉक","text_en":"Leeuwenhoek"},{"key":"D","text_hi":"रुडोल्फ विर्चो","text_en":"Rudolf Virchow"}]$json$::jsonb, 'A',
    'इनका नाम एक रंग (भूरा) से मिलता-जुलता है।', 'His surname matches the name of a colour.',
    'रॉबर्ट ब्राउन ने 1831 में कोशिका में केन्द्रक की खोज की।', 'Robert Brown discovered the cell nucleus in 1831.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0005-4000-8000-000000000016', 'bseb-9-sci', 'bseb-9-sci-ch5', 'Functional Segment of DNA', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Class 9',
    'DNA के क्रियात्मक खंड को क्या कहा जाता है?',
    'What are the functional segments of DNA called?',
    $json$[{"key":"A","text_hi":"लाइसोसोम","text_en":"Lysosomes"},{"key":"B","text_hi":"जीन (Gene)","text_en":"Genes"},{"key":"C","text_hi":"रसधानी","text_en":"Vacuoles"},{"key":"D","text_hi":"ल्यूकोप्लास्ट","text_en":"Leucoplasts"}]$json$::jsonb, 'B',
    'यही आनुवंशिक लक्षणों को एक पीढ़ी से अगली पीढ़ी में पहुँचाते हैं।', 'They transmit hereditary traits from parents to offspring.',
    'DNA के क्रियात्मक खंड को जीन (Gene) कहते हैं।', 'Functional segments of DNA are called genes.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0005-4000-8000-000000000017', 'bseb-9-sci', 'bseb-9-sci-ch5', 'Golgi Lysosome Formation', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Class 9',
    'लाइसोसोम का निर्माण किस कोशिकांग द्वारा किया जाता है?',
    'Which cell organelle is involved in the formation of lysosomes?',
    $json$[{"key":"A","text_hi":"माइटोकॉन्ड्रिया","text_en":"Mitochondria"},{"key":"B","text_hi":"क्लोरोप्लास्ट","text_en":"Chloroplast"},{"key":"C","text_hi":"गॉल्जी उपकरण (Golgi Apparatus)","text_en":"Golgi apparatus"},{"key":"D","text_hi":"रसधानी","text_en":"Vacuole"}]$json$::jsonb, 'C',
    'इसकी खोज कैमिलो गॉल्जी ने की थी।', 'It was first described by Camillo Golgi.',
    'गॉल्जी उपकरण ER से आए एंजाइमों की पैकिंग करके लाइसोसोम का निर्माण करता है।', 'The Golgi apparatus packages digestive enzymes from ER to form lysosomes.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0005-4000-8000-000000000018', 'bseb-9-sci', 'bseb-9-sci-ch5', 'Amoeba Endocytosis', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'अमीबा अपनी लचीली प्लाज्मा झिल्ली की सहायता से बाहरी पर्यावरण से भोजन किस प्रक्रिया द्वारा प्राप्त करता है?',
    'By which process does Amoeba acquire food using its flexible plasma membrane?',
    $json$[{"key":"A","text_hi":"जीवद्रव्यकुंचन (Plasmolysis)","text_en":"Plasmolysis"},{"key":"B","text_hi":"प्रकाश संश्लेषण","text_en":"Photosynthesis"},{"key":"C","text_hi":"अर्धसूत्री विभाजन","text_en":"Meiosis"},{"key":"D","text_hi":"एंडोसाइटोसिस (Endocytosis)","text_en":"Endocytosis"}]$json$::jsonb, 'D',
    '"Endo" का अर्थ भीतर लेना होता है।', '"Endo" means taking inside.',
    'अमीबा एंडोसाइटोसिस द्वारा भोजन के कण को घेरकर कोशिका के भीतर निगल लेता है।', 'Amoeba engulfs external food particles via endocytosis.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0005-4000-8000-000000000019', 'bseb-9-sci', 'bseb-9-sci-ch5', 'Mitochondria Powerhouse', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB Class 9',
    'माइटोकॉन्ड्रिया को "कोशिका का बिजलीघर" क्यों कहते हैं? इसकी एक विशेष संरचनात्मक विशेषता भी लिखें।',
    'Why are mitochondria called the "powerhouse of the cell"? Mention one unique structural feature they possess.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    '1. **बिजलीघर का कारण:** जीवन की विभिन्न रासायनिक क्रियाओं के लिए आवश्यक ऊर्जा माइटोकॉन्ड्रिया द्वारा कोशिकीय श्वसन से **ATP (एडिनोसिन ट्राइफॉस्फेट)** अणुओं के रूप में मुक्त की जाती है। अतः इसे कोशिका का बिजलीघर कहते हैं।
2. **विशेष संरचना:** इसकी दोहरी झिल्ली होती है जिसकी भीतरी झिल्ली अत्यधिक वलित (Folded) होकर ATP निर्माण का क्षेत्रफल बढ़ाती है; साथ ही इसमें **स्वयं का DNA और राइबोसोम** भी होते हैं।', '1. **Why Powerhouse:** Energy required for all chemical activities of life is released by mitochondria during cellular respiration in the form of **ATP (Adenosine Triphosphate)** molecules.
2. **Unique Feature:** It has a double membrane with a deeply folded inner membrane increasing ATP synthesis area, and it contains **its own DNA and ribosomes**.',
    $json$[{"cue_hi":"कोशिकीय श्वसन → ATP (ऊर्जा मुद्रा) उत्पादन","cue_en":"Cellular respiration → ATP (energy currency) generation"},{"cue_hi":"दोहरी वलित झिल्ली + स्वयं का DNA व राइबोसोम","cue_en":"Double folded membrane + own DNA and ribosomes"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"ATP ऊर्जा उत्पादन के कारण बिजलीघर होने की स्पष्ट व्याख्या","criterion_en":"Clear explanation of ATP energy generation"},{"step_no":2,"marks":1,"criterion_hi":"वलित भीतरी झिल्ली या स्वयं के DNA/राइबोसोम का उल्लेख","criterion_en":"Mention of folded inner membrane or own DNA/ribosomes"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0005-4000-8000-000000000020', 'bseb-9-sci', 'bseb-9-sci-ch5', 'Plant vs Animal Cell & Pro vs Eukaryote', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB Class 9',
    '(क) पादप कोशिका और जन्तु कोशिका में 4 मुख्य अंतर लिखें। (ख) प्रोकैरियोटिक और यूकैरियोटिक कोशिका में 4 प्रमुख अंतर स्पष्ट करें।',
    '(a) Write 4 major differences between a plant cell and an animal cell. (b) State 4 key differences between prokaryotic and eukaryotic cells.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    '### (क) पादप कोशिका बनाम जन्तु कोशिका (4 मुख्य अंतर)
1. **कोशिका भित्ति:** पादप कोशिका में सेलुलोस की दृढ़ कोशिका भित्ति होती है; जन्तु कोशिका में अनुपस्थित होती है।
2. **प्लास्टिड:** पादप कोशिका में क्लोरोप्लास्ट आदि प्लास्टिड होते हैं; जन्तु कोशिका में नहीं होते।
3. **रसधानी:** पादप कोशिका में एक बड़ी केंद्रीय रसधानी (50–90% भाग) होती है; जन्तु कोशिका में छोटी या अनुपस्थित।
4. **केन्द्रक की स्थिति:** पादप कोशिका में परिधि की ओर; जन्तु कोशिका में केंद्र में स्थित।

### (ख) प्रोकैरियोटिक बनाम यूकैरियोटिक कोशिका (4 मुख्य अंतर)
1. **केन्द्रक झिल्ली:** प्रोकैरियोट में अनुपस्थित (अस्पष्ट केन्द्रकाय / Nucleoid); यूकैरियोट में सुस्पष्ट दोहरी केन्द्रक झिल्ली।
2. **आकार:** प्रोकैरियोट छोटे ($1\text{–}10\text{ }\mu\text{m}$); यूकैरियोट बड़े ($5\text{–}100\text{ }\mu\text{m}$)।
3. **क्रोमोसोम:** प्रोकैरियोट में केवल एकल क्रोमोसोम; यूकैरियोट में एक से अधिक क्रोमोसोम।
4. **झिल्लीयुक्त कोशिकांग:** प्रोकैरियोट में अनुपस्थित (उदा. जीवाणु); यूकैरियोट में माइटोकॉन्ड्रिया, ER, गॉल्जीकाय उपस्थित (उदा. पादप व जन्तु)।', '### (a) Plant Cell vs Animal Cell (4 Major Differences)
1. **Cell Wall:** Rigid cellulose cell wall present in plant cells; absent in animal cells.
2. **Plastids:** Present (chloroplasts) in plant cells; absent in animal cells.
3. **Vacuole:** Single large central vacuole (50–90% volume) in plants; small/temporary or absent in animals.
4. **Nucleus Position:** Peripheral in plant cells; generally central in animal cells.

### (b) Prokaryotic vs Eukaryotic Cells (4 Key Differences)
1. **Nuclear Membrane:** Absent in prokaryotes (undefined nucleoid); well-defined double membrane in eukaryotes.
2. **Cell Size:** Generally small ($1\text{–}10\text{ }\mu\text{m}$) in prokaryotes; larger ($5\text{–}100\text{ }\mu\text{m}$) in eukaryotes.
3. **Chromosomes:** Single chromosome in prokaryotes; multiple chromosomes in eukaryotes.
4. **Membrane-bound Organelles:** Absent in prokaryotes (e.g., bacteria); present in eukaryotes (mitochondria, ER, Golgi in plants/animals).',
    $json$[{"cue_hi":"पादप बनाम जन्तु: कोशिका भित्ति, प्लास्टिड, बड़ी रसधानी, केन्द्रक स्थिति","cue_en":"Plant vs Animal: Cell wall, Plastids, Large vacuole, Nucleus position"},{"cue_hi":"प्रोकैरियोट बनाम यूकैरियोट: केन्द्रक झिल्ली, आकार, क्रोमोसोम, झिल्लीयुक्त अंगक","cue_en":"Pro vs Eukaryote: Nuclear membrane, Size, Chromosomes, Organelles"},{"cue_hi":"उदाहरण: जीवाणु (प्रोकैरियोट) बनाम पादप/जन्तु (यूकैरियोट)","cue_en":"Examples: Bacteria (prokaryote) vs Plants/Animals (eukaryote)"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1.5,"criterion_hi":"पादप बनाम जन्तु कोशिका (भित्ति व प्लास्टिड अंतर)","criterion_en":"Plant vs Animal cell (wall & plastid differences)"},{"step_no":2,"marks":1,"criterion_hi":"पादप बनाम जन्तु कोशिका (रसधानी व केन्द्रक स्थिति)","criterion_en":"Plant vs Animal cell (vacuole & nucleus position)"},{"step_no":3,"marks":1.5,"criterion_hi":"प्रोकैरियोट बनाम यूकैरियोट (केन्द्रक झिल्ली/केन्द्रकाय व क्रोमोसोम)","criterion_en":"Prokaryote vs Eukaryote (nuclear membrane/nucleoid & chromosomes)"},{"step_no":4,"marks":1,"criterion_hi":"झिल्लीयुक्त कोशिकांग, आकार व सटीक उदाहरण","criterion_en":"Membrane-bound organelles, size, and examples"}]$json$::jsonb,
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
-- CHAPTER 6: BSEB-9-SCI-CH6 — Tissues
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-9-sci-ch6',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: पादप एवं जन्तु ऊतक",
  "title_en": "30-Second Mindmap: Plant & Animal Tissues",
  "read_time_seconds": 30,
  "central_node": {
    "id": "sci9-6-root",
    "label_hi": "ऊतक (Tissues)",
    "label_en": "Tissues",
    "subtitle_hi": "समान उत्पत्ति व विशिष्ट कार्य करने वाला कोशिकाओं का समूह",
    "subtitle_en": "Group of similar cells performing a specialised function"
  },
  "branches": [
    {
      "id": "sci9-6-b1",
      "label_hi": "1. पादप विभज्योतक व सरल स्थायी ऊतक",
      "label_en": "1. Meristematic & Simple Plant Tissues",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "sci9-6-b1-1",
          "label_hi": "विभज्योतक (शीर्षस्थ, पार्श्व, अंतर्विष्ट)",
          "label_en": "Meristems (Apical, Lateral, Intercalary)",
          "detail_hi": "लगातार विभाजित होते हैं; रसधानी अनुपस्थित; पौधे की लंबाई व मोटाई बढ़ाते हैं।",
          "detail_en": "Actively dividing, lack vacuoles; increase plant length and girth."
        },
        {
          "id": "sci9-6-b1-2",
          "label_hi": "पैरेन्काइमा, कॉलेन्काइमा, स्क्लेरेन्काइमा",
          "label_en": "Parenchyma, Collenchyma, Sclerenchyma",
          "detail_hi": "भोजन संग्रह (पैरेन्काइमा), लचीलापन (कॉलेन्काइमा), कठोरता/नारियल रेशा (स्क्लेरेन्काइमा, लिग्निन)।",
          "detail_en": "Storage (parenchyma), flexibility (collenchyma), hardness/coconut husk (sclerenchyma, lignin)."
        }
      ]
    },
    {
      "id": "sci9-6-b2",
      "label_hi": "2. जटिल स्थायी ऊतक (जाइलम व फ्लोएम)",
      "label_en": "2. Complex Tissues (Xylem & Phloem)",
      "color": "#059669",
      "children": [
        {
          "id": "sci9-6-b2-1",
          "label_hi": "जाइलम (जल व खनिज संवहन)",
          "label_en": "Xylem (Water & Mineral Transport)",
          "detail_hi": "वाहिनिका, वाहिका, जाइलम पैरेन्काइमा (जीवित) व फाइबर; एकदिशीय ऊपर की ओर।",
          "detail_en": "Tracheids, vessels, xylem parenchyma (living) & fibres; unidirectional upward."
        },
        {
          "id": "sci9-6-b2-2",
          "label_hi": "फ्लोएम (भोजन संवहन)",
          "label_en": "Phloem (Food Transport)",
          "detail_hi": "चालनी नलिका, साथी कोशिका, फ्लोएम पैरेन्काइमा व फ्लोएम रेशे (मृत); द्विदिशीय।",
          "detail_en": "Sieve tubes, companion cells, parenchyma & phloem fibres (dead); bidirectional."
        }
      ]
    },
    {
      "id": "sci9-6-b3",
      "label_hi": "3. एपिथीलियमी व संयोजी जन्तु ऊतक",
      "label_en": "3. Epithelial & Connective Tissues",
      "color": "#D97706",
      "children": [
        {
          "id": "sci9-6-b3-1",
          "label_hi": "एपिथीलियमी (रक्षात्मक आवरण)",
          "label_en": "Epithelial (Protective Covering)",
          "detail_hi": "शल्की (रक्तवाहिनी), घनाकार (वृक्क नली), स्तंभाकार (आँत), पक्ष्माभी (श्वास नली)।",
          "detail_en": "Squamous (blood vessels), cuboidal (kidney tubules), columnar (intestine), ciliated (trachea)."
        },
        {
          "id": "sci9-6-b3-2",
          "label_hi": "संयोजी (रक्त, अस्थि, उपास्थि, स्नायु-कंडरा)",
          "label_en": "Connective (Blood, Bone, Ligament, Tendon)",
          "detail_hi": "स्नायु (Ligament) = अस्थि से अस्थि; कंडरा (Tendon) = मांसपेशी से अस्थि।",
          "detail_en": "Ligament = Bone to bone; Tendon = Muscle to bone."
        }
      ]
    },
    {
      "id": "sci9-6-b4",
      "label_hi": "4. पेशीय व तंत्रिका ऊतक (न्यूरॉन)",
      "label_en": "4. Muscular & Nervous Tissues",
      "color": "#7C3AED",
      "children": [
        {
          "id": "sci9-6-b4-1",
          "label_hi": "रेखित, चिकनी व हृदयक पेशी",
          "label_en": "Striated, Smooth & Cardiac Muscle",
          "detail_hi": "रेखित (ऐच्छिक, बहुकेन्द्रकीय); चिकनी (अनैच्छिक); हृदयक (शाखित, आजीवन बिना थके धड़कती)।",
          "detail_en": "Striated (voluntary, multinucleate); smooth (involuntary); cardiac (branched, never tires)."
        },
        {
          "id": "sci9-6-b4-2",
          "label_hi": "तंत्रिका ऊतक (न्यूरॉन)",
          "label_en": "Nervous Tissue (Neuron)",
          "detail_hi": "कोशिकाकाय, डेंड्राइट व एक्सॉन (1 मीटर तक लंबा) — विद्युत आवेग संचरण।",
          "detail_en": "Cell body, dendrites & axon (up to 1 m long) — conducts nerve impulses."
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "sci9-6-sec1-plant-simple",
    "order": 1,
    "heading_hi": "1. पादप विभज्योतक और सरल स्थायी ऊतक (पैरेन्काइमा, कॉलेन्काइमा, स्क्लेरेन्काइमा)",
    "heading_en": "1. Plant Meristematic & Simple Permanent Tissues",
    "analogy_hi": "बिहार में तेज आँधी चलने पर **बाँस की डालियाँ** झुक जाती हैं पर टूटती नहीं — यह लचीलापन **कॉलेन्काइमा** देता है! वहीं छठ पूजा में चढ़ने वाले **नारियल का कठोर छिलका** मृत व लिग्निनयुक्त **स्क्लेरेन्काइमा** ऊतक से बना होता है।",
    "analogy_en": "During strong Bihar storms, **bamboo branches** bend deeply without snapping thanks to flexible **collenchyma**! Meanwhile, the tough outer **husk of a coconut** is made of dead, lignified **sclerenchyma** fibres.",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "पादप ऊतकों का संपूर्ण वर्गीकरण",
      "title_en": "Complete Classification of Plant Tissues",
      "caption_hi": "विभज्योतक ऊतक विभेदीकरण (Differentiation) द्वारा स्थायी ऊतकों में बदलते हैं।",
      "caption_en": "Meristematic tissues lose dividing ability via differentiation to form permanent tissues.",
      "direction": "TB",
      "steps": [
        {
          "id": "pt1",
          "label_hi": "पादप ऊतक (Plant Tissues)",
          "label_en": "Plant Tissues",
          "detail_hi": "विभाजन क्षमता के आधार पर 2 मुख्य वर्ग",
          "detail_en": "2 main classes based on dividing ability",
          "accent": "slate"
        },
        {
          "id": "pt2",
          "label_hi": "विभज्योतक (Meristematic)",
          "label_en": "Meristematic Tissue",
          "detail_hi": "शीर्षस्थ (लंबाई), पार्श्व/कैम्बियम (मोटाई), अंतर्विष्ट (पर्वसंधि)",
          "detail_en": "Apical (length), Lateral (girth), Intercalary (nodes)",
          "accent": "indigo"
        },
        {
          "id": "pt3",
          "label_hi": "सरल स्थायी ऊतक",
          "label_en": "Simple Permanent Tissue",
          "detail_hi": "पैरेन्काइमा (क्लोरेन्काइमा/एरेन्काइमा), कॉलेन्काइमा, स्क्लेरेन्काइमा",
          "detail_en": "Parenchyma (Chlorenchyma/Aerenchyma), Collenchyma, Sclerenchyma",
          "accent": "emerald"
        },
        {
          "id": "pt4",
          "label_hi": "जटिल स्थायी (संवहन) ऊतक",
          "label_en": "Complex Permanent (Vascular)",
          "detail_hi": "जाइलम (जल-खनिज) तथा फ्लोएम (भोजन)",
          "detail_en": "Xylem (water-minerals) and Phloem (food)",
          "accent": "amber"
        }
      ],
      "edges": [
        {
          "from": "pt1",
          "to": "pt2",
          "label_hi": "विभाजनशील",
          "label_en": "Dividing"
        },
        {
          "from": "pt1",
          "to": "pt3",
          "label_hi": "एक प्रकार की कोशिका",
          "label_en": "Single cell type"
        },
        {
          "from": "pt1",
          "to": "pt4",
          "label_hi": "अनेक प्रकार की कोशिकाएँ",
          "label_en": "Multiple cell types"
        }
      ]
    },
    "concept_md_hi": "### विभज्योतक ऊतक (Meristematic Tissue) के 3 प्रकार\nइनकी कोशिकाएँ अत्यंत क्रियाशील होती हैं, कोशिकाद्रव्य घना, भित्ति पतली, केन्द्रक बड़ा तथा **रसधानी अनुपस्थित** होती है:\n1. **शीर्षस्थ विभज्योतक (Apical Meristem):** जड़ व तने के शीर्ष भाग में $\\rightarrow$ **लंबाई में वृद्धि**।\n2. **पार्श्व विभज्योतक / कैम्बियम (Lateral Meristem):** तने व जड़ की परिधि (मोटाई) में वृद्धि।\n3. **अंतर्विष्ट विभज्योतक (Intercalary Meristem):** पत्तियों के आधार या टहनी के पर्व (Node) के दोनों ओर पाया जाता है (घास कटने पर भी पुनः बढ़ जाती है)।\n\n### 3 सरल स्थायी ऊतक\n1. **पैरेन्काइमा (Parenchyma):** पतली भित्ति वाली जीवित कोशिकाएँ, बड़े अंतराकोशिकीय स्थान; भोजन संग्रह व आधार पैकिंग।\n   - **क्लोरेन्काइमा (Chlorenchyma):** जब पैरेन्काइमा में क्लोरोफिल हो $\\rightarrow$ प्रकाश संश्लेषण।\n   - **एरेन्काइमा (Aerenchyma):** जलीय पौधों (कमल, जलकुंभी) में बड़ी वायु गुहिकाएँ $\\rightarrow$ तैरने हेतु उत्प्लावन बल।\n2. **कॉलेन्काइमा (Collenchyma):** जीवित लंबी कोशिकाएँ जिनके **कोनों पर पेक्टिन से अनियमित मोटाई** होती है, अंतराकोशिकीय स्थान बहुत कम; यह पौधों को **लचीलापन (Flexibility)** और यांत्रिक सहारा देता है।\n3. **स्क्लेरेन्काइमा (Sclerenchyma):** लंबी, संकरी व **मृत कोशिकाएँ** जिनकी भित्ति **लिग्निन (Lignin)** नामक सीमेंट जैसे रासायनिक पदार्थ से अत्यधिक मोटी होती है। उदाहरण: **नारियल का रेशेदार छिलका**, बीजों व फलों के कठोर छिलके, तनों के संवहन बंडल।",
    "concept_md_en": "### 3 Types of Meristematic Tissue\nCells are actively dividing with dense cytoplasm, thin cellulose walls, prominent nuclei, and **no vacuoles**:\n1. **Apical Meristem:** Growing tips of stems and roots $\\rightarrow$ increases **length**.\n2. **Lateral Meristem (Cambium):** Increases **girth (thickness)** of stem and root.\n3. **Intercalary Meristem:** Near nodes / base of leaves (allows grazed grass to regrow).\n\n### 3 Simple Permanent Plant Tissues\n1. **Parenchyma:** Living cells with thin walls and large intercellular spaces; stores food and forms basic packing.\n   - **Chlorenchyma:** Parenchyma containing chlorophyll for photosynthesis.\n   - **Aerenchyma:** Parenchyma with large air cavities in aquatic plants (lotus, water hyacinth) providing buoyancy.\n2. **Collenchyma:** Living elongated cells **irregularly thickened at corners** with very little intercellular space; provides **flexibility** (easy bending of tendrils/stems without breaking).\n3. **Sclerenchyma:** Long, narrow **dead cells** with walls heavily thickened by **lignin** (a chemical cement). Examples: **husk of coconut**, hard seed/nut shells, veins of leaves.",
    "exam_tip_hi": "BSEB OMR का हर साल का सवाल: **\"नारियल का छिलका किस ऊतक का बना होता है?\"** उत्तर: **स्क्लेरेन्काइमा (Sclerenchyma)**; इसकी भित्ति **लिग्निन (Lignin)** से मोटी होती है।",
    "exam_tip_en": "Annual BSEB OMR favourite: **\"Husk of coconut is made of which tissue?\"** Answer: **Sclerenchyma** (thickened by **lignin**).",
    "glossary_terms": [
      {
        "term_hi": "विभेदीकरण (Differentiation)",
        "term_en": "Differentiation",
        "pronunciation_hi": "डिफरेंशिएशन",
        "definition_hi": "विभज्योतक कोशिकाओं द्वारा स्थायी रूप, आकार व विशिष्ट कार्य ग्रहण करने की प्रक्रिया।",
        "definition_en": "Process by which meristematic cells take up a permanent shape, size, and specialised function."
      },
      {
        "term_hi": "एरेन्काइमा (Aerenchyma)",
        "term_en": "Aerenchyma",
        "pronunciation_hi": "एरेन्काइमा",
        "definition_hi": "जलीय पौधों का बड़ी वायु गुहिकाओं वाला पैरेन्काइमा जो उन्हें जल में तैरने में सहायता करता है।",
        "definition_en": "Parenchyma with large air cavities in aquatic plants giving buoyancy to float."
      },
      {
        "term_hi": "लिग्निन (Lignin)",
        "term_en": "Lignin",
        "pronunciation_hi": "लिग्निन",
        "definition_hi": "स्क्लेरेन्काइमा की भित्ति को अत्यधिक कठोर व मोटा बनाने वाला सीमेंट जैसा रासायनिक पदार्थ।",
        "definition_en": "Cement-like chemical substance that thickens and hardens sclerenchyma cell walls."
      }
    ],
    "quick_check": {
      "q_hi": "तने की मोटाई (परिधि) किस विभज्योतक के कारण बढ़ती है?",
      "q_en": "Which meristem increases the girth (thickness) of a plant stem?",
      "answer_hi": "पार्श्व विभज्योतक (Lateral Meristem / कैम्बियम)।",
      "answer_en": "Lateral Meristem (Cambium)."
    }
  },
  {
    "id": "sci9-6-sec2-xylem-phloem",
    "order": 2,
    "heading_hi": "2. जटिल स्थायी ऊतक (जाइलम व फ्लोएम) तथा एपिडर्मिस व रंध्र (Stomata)",
    "heading_en": "2. Complex Permanent Tissues (Xylem & Phloem), Epidermis & Stomata",
    "analogy_hi": "किसी बड़े मकान में जैसे पानी की टंकी तक ऊपर ले जाने के लिए अलग पाइपलाइन (**जाइलम**) और हर मंजिल पर भोजन पहुँचाने के लिए दो-तरफा लिफ्ट (**फ्लोएम**) होती है, ठीक वैसे ही पौधों में संवहन बंडल काम करते हैं!",
    "analogy_en": "Just as a multi-storey building has dedicated water pipes pumping upward (**Xylem**) and a two-way service lift delivering food to every floor (**Phloem**), vascular bundles keep tall trees alive!",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "जाइलम (एकदिशीय जल) बनाम फ्लोएम (द्विदिशीय भोजन) संवहन",
      "title_en": "Xylem (Unidirectional Water) vs Phloem (Bidirectional Food)",
      "caption_hi": "जाइलम में 3 मृत + 1 जीवित घटक; फ्लोएम में 3 जीवित + 1 मृत घटक (फ्लोएम रेशे)।",
      "caption_en": "Xylem has 3 dead + 1 living element; Phloem has 3 living + 1 dead element (phloem fibres).",
      "viewBox": "0 0 580 260",
      "elements": [
        {
          "kind": "rect",
          "x": 50,
          "y": 35,
          "width": 215,
          "height": 195,
          "rx": 12,
          "fill": "#EFF6FF",
          "stroke": "#1E3A8A",
          "strokeWidth": 2.5
        },
        {
          "kind": "label",
          "x": 157,
          "y": 58,
          "text_hi": "जाइलम (Xylem)",
          "text_en": "XYLEM (Water & Minerals)",
          "fill": "#1E3A8A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "rect",
          "x": 85,
          "y": 74,
          "width": 38,
          "height": 135,
          "rx": 6,
          "fill": "#BFDBFE",
          "stroke": "#1D4ED8",
          "strokeWidth": 2
        },
        {
          "kind": "arrow",
          "x1": 104,
          "y1": 195,
          "x2": 104,
          "y2": 88,
          "stroke": "#1E3A8A",
          "strokeWidth": 3
        },
        {
          "kind": "label",
          "x": 192,
          "y": 102,
          "text_hi": "1. वाहिनिका (मृत)",
          "text_en": "1. Tracheids (Dead)",
          "fill": "#1E3A8A",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 192,
          "y": 126,
          "text_hi": "2. वाहिका (मृत)",
          "text_en": "2. Vessels (Dead)",
          "fill": "#1E3A8A",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 192,
          "y": 150,
          "text_hi": "3. पैरेन्काइमा (जीवित)",
          "text_en": "3. Parenchyma (Living)",
          "fill": "#059669",
          "fontSize": 11,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 192,
          "y": 174,
          "text_hi": "4. फाइबर (मृत)",
          "text_en": "4. Fibres (Dead)",
          "fill": "#1E3A8A",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 157,
          "y": 218,
          "text_hi": "एकदिशीय (जड़ → पत्ती)",
          "text_en": "Unidirectional (Root → Leaf)",
          "fill": "#1D4ED8",
          "fontSize": 11,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "rect",
          "x": 315,
          "y": 35,
          "width": 215,
          "height": 195,
          "rx": 12,
          "fill": "#ECFDF5",
          "stroke": "#059669",
          "strokeWidth": 2.5
        },
        {
          "kind": "label",
          "x": 422,
          "y": 58,
          "text_hi": "फ्लोएम (Phloem)",
          "text_en": "PHLOEM (Food Transport)",
          "fill": "#065F46",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "rect",
          "x": 345,
          "y": 74,
          "width": 38,
          "height": 135,
          "rx": 6,
          "fill": "#A7F3D0",
          "stroke": "#059669",
          "strokeWidth": 2
        },
        {
          "kind": "line",
          "x1": 345,
          "y1": 120,
          "x2": 383,
          "y2": 120,
          "stroke": "#065F46",
          "strokeWidth": 2,
          "dashed": true
        },
        {
          "kind": "line",
          "x1": 345,
          "y1": 165,
          "x2": 383,
          "y2": 165,
          "stroke": "#065F46",
          "strokeWidth": 2,
          "dashed": true
        },
        {
          "kind": "arrow",
          "x1": 358,
          "y1": 192,
          "x2": 358,
          "y2": 88,
          "stroke": "#065F46",
          "strokeWidth": 2.2
        },
        {
          "kind": "arrow",
          "x1": 372,
          "y1": 88,
          "x2": 372,
          "y2": 192,
          "stroke": "#065F46",
          "strokeWidth": 2.2
        },
        {
          "kind": "label",
          "x": 458,
          "y": 102,
          "text_hi": "1. चालनी नलिका (जीवित)",
          "text_en": "1. Sieve Tubes (Living)",
          "fill": "#065F46",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 458,
          "y": 126,
          "text_hi": "2. साथी कोशिका (जीवित)",
          "text_en": "2. Companion (Living)",
          "fill": "#065F46",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 458,
          "y": 150,
          "text_hi": "3. पैरेन्काइमा (जीवित)",
          "text_en": "3. Parenchyma (Living)",
          "fill": "#065F46",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 458,
          "y": 174,
          "text_hi": "4. फ्लोएम रेशे (मृत)",
          "text_en": "4. Fibres (Dead)",
          "fill": "#DC2626",
          "fontSize": 11,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 422,
          "y": 218,
          "text_hi": "द्विदिशीय (ऊपर व नीचे)",
          "text_en": "Bidirectional (Up & Down)",
          "fill": "#065F46",
          "fontSize": 11,
          "anchor": "middle",
          "bold": true
        }
      ]
    },
    "concept_md_hi": "### जाइलम और फ्लोएम के 4-4 संघटक (BSEB 100% गारंटी टॉपिक)\n- **जाइलम (Xylem):** जड़ों से पत्तियों तक जल व खनिजों का **एकदिशीय** ऊर्ध्वाधर संवहन।\n  - 4 तत्व: (1) वाहिनिका (Tracheids), (2) वाहिका (Vessels), (3) जाइलम पैरेन्काइमा (**एकमात्र जीवित घटक**), (4) जाइलम फाइबर।\n- **फ्लोएम (Phloem):** पत्तियों में बने भोजन का पौधे के सभी भागों तक **द्विदिशीय** स्थानांतरण।\n  - 4 तत्व: (1) चालनी नलिका (Sieve tubes — छिद्रित भित्ति), (2) साथी कोशिकाएँ (Companion cells), (3) फ्लोएम पैरेन्काइमा, (4) फ्लोएम रेशे (**एकमात्र मृत घटक**)।\n\n### एपिडर्मिस, रंध्र (Stomata) और कॉर्क (सुबेरिन)\n- **एपिडर्मिस:** पौधे की सबसे बाहरी सुरक्षा परत; शुष्क मरुस्थलीय पौधों पर मोम जैसी जलरोधी **क्यूटिन (Cutin)** की परत होती है।\n- **रंध्र (Stomata):** पत्ती की एपिडर्मिस में दो वृक्काकार **रक्षी कोशिकाओं (Guard Cells)** से घिरे सूक्ष्म छिद्र। दो कार्य: **(1) गैसों ($O_2, CO_2$) का आदान-प्रदान** तथा **(2) वाष्पोत्सर्जन (Transpiration)**।\n- **कॉर्क (छाल):** वृक्ष की पुरानी छाल की मृत कोशिकाओं की भित्ति में **सुबेरिन (Suberin)** होता है जो इसे हवा और पानी के लिए अभेद्य बनाता है।",
    "concept_md_en": "### Four Elements Each of Xylem & Phloem (Guaranteed BSEB Topic)\n- **Xylem:** **Unidirectional** upward transport of water and minerals from roots to leaves.\n  - 4 elements: (1) Tracheids, (2) Vessels, (3) Xylem parenchyma (**only living element**), (4) Xylem fibres.\n- **Phloem:** **Bidirectional** translocation of food from leaves to all plant parts.\n  - 4 elements: (1) Sieve tubes (perforated walls), (2) Companion cells, (3) Phloem parenchyma, (4) Phloem fibres (**only dead element**).\n\n### Epidermis, Stomata & Cork (Suberin)\n- **Epidermis:** Outermost protective cell layer; desert plants bear a waxy waterproof **cutin** coating.\n- **Stomata:** Tiny pores in leaf epidermis enclosed by two kidney-shaped **guard cells**. Two functions: **(1) Gas exchange ($O_2, CO_2$)** and **(2) Transpiration**.\n- **Cork (Bark):** Dead outer protective cells whose walls contain **suberin**, making them impervious to gases and water.",
    "exam_tip_hi": "ध्यान रखें: **जाइलम का एकमात्र जीवित भाग = जाइलम पैरेन्काइमा**; **फ्लोएम का एकमात्र मृत भाग = फ्लोएम रेशे**; **कॉर्क का जलरोधी रसायन = सुबेरिन**।",
    "exam_tip_en": "Memorise the flip: **Xylem’s only living part = Xylem parenchyma**; **Phloem’s only dead part = Phloem fibres**; **Cork chemical = Suberin**.",
    "glossary_terms": [
      {
        "term_hi": "रंध्र (Stomata)",
        "term_en": "Stomata",
        "pronunciation_hi": "स्टोमेटा",
        "definition_hi": "पत्ती की एपिडर्मिस में रक्षी कोशिकाओं से घिरे सूक्ष्म छिद्र जो गैस विनिमय व वाष्पोत्सर्जन करते हैं।",
        "definition_en": "Microscopic pores in leaf epidermis flanked by guard cells for gas exchange and transpiration."
      },
      {
        "term_hi": "सुबेरिन (Suberin)",
        "term_en": "Suberin",
        "pronunciation_hi": "सुबेरिन",
        "definition_hi": "कॉर्क (छाल) की भित्तियों में पाया जाने वाला रसायन जो इसे जल और गैस के लिए अभेद्य बनाता है।",
        "definition_en": "Waxy chemical in cork cell walls making bark impervious to gases and water."
      }
    ],
    "quick_check": {
      "q_hi": "फ्लोएम के चारों घटकों में से कौन-सा एकमात्र घटक मृत होता है?",
      "q_en": "Which single component out of the four phloem elements is dead?",
      "answer_hi": "फ्लोएम रेशे (Phloem fibres) को छोड़कर शेष सभी तीन घटक जीवित होते हैं।",
      "answer_en": "Phloem fibres are the only dead component; the other three elements are living."
    }
  },
  {
    "id": "sci9-6-sec3-animal-epi-conn",
    "order": 3,
    "heading_hi": "3. जन्तु ऊतक (भाग 1): एपिथीलियमी और संयोजी ऊतक (रक्त, अस्थि, स्नायु-कंडरा)",
    "heading_en": "3. Animal Tissues (Part 1): Epithelial & Connective Tissues",
    "analogy_hi": "जैसे साइकिल की चेन पहिए को पैडल से जोड़ती है, वैसे ही हमारे शरीर में **स्नायु (Ligament)** एक हड्डी को दूसरी हड्डी से और **कंडरा (Tendon)** मांसपेशी को हड्डी से जोड़ता है! और **रक्त (Blood)** एक तरल संयोजी ऊतक है जो पूरे शरीर में ऑक्सीजन व भोजन पहुँचाता है।",
    "analogy_en": "Just as a bicycle chain links gears together, **ligaments** connect bone to bone and **tendons** connect muscle to bone! Meanwhile, **blood** is a fluid connective tissue linking every organ with oxygen and nutrients.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "प्रमुख संयोजी ऊतक और उनके कार्य (स्नायु बनाम कंडरा सहित)",
      "title_en": "Major Animal Connective Tissues (Including Ligament vs Tendon)",
      "caption_hi": "संयोजी ऊतक की कोशिकाएँ कम सघन और अंतरकोशिकीय आधात्री (Matrix) में धँसी होती हैं।",
      "caption_en": "Connective tissue cells are loosely spaced and embedded in an intercellular matrix.",
      "headers_hi": [
        "संयोजी ऊतक",
        "आधात्री (Matrix) प्रकृति",
        "मुख्य कार्य व स्थान"
      ],
      "headers_en": [
        "Connective Tissue",
        "Nature of Matrix",
        "Primary Function & Location"
      ],
      "rows": [
        {
          "cells_hi": [
            "रक्त (Blood)",
            "तरल प्लाज्मा (RBC, WBC, प्लेटलेट्स)",
            "O₂, CO₂, भोजन, हार्मोन व अपशिष्ट का संवहन"
          ],
          "cells_en": [
            "Blood",
            "Fluid plasma (RBC, WBC, platelets)",
            "Transports O₂, CO₂, nutrients, hormones & wastes"
          ]
        },
        {
          "cells_hi": [
            "अस्थि (Bone)",
            "कठोर (कैल्सियम व फॉस्फोरस यौगिक)",
            "शरीर का ढाँचा (कंकाल) बनाना व अंगों की रक्षा"
          ],
          "cells_en": [
            "Bone",
            "Hard rigid (calcium & phosphorus salts)",
            "Forms skeletal framework and protects vital organs"
          ]
        },
        {
          "cells_hi": [
            "उपास्थि (Cartilage)",
            "ठोस पर लचीली (प्रोटीन व शर्करा)",
            "नाक की नोक, कान, कंठ, श्वासनली व अस्थि जोड़ चिकने करना"
          ],
          "cells_en": [
            "Cartilage",
            "Solid yet flexible (proteins & sugars)",
            "Nose tip, outer ear, trachea, smooths bone surfaces at joints"
          ]
        },
        {
          "cells_hi": [
            "स्नायु (Ligament)",
            "अत्यधिक लचीला, बहुत कम आधात्री",
            "अस्थि को अस्थि (Bone to Bone) से जोड़ता है"
          ],
          "cells_en": [
            "Ligament",
            "Very elastic with little matrix",
            "Connects Bone to Bone"
          ]
        },
        {
          "cells_hi": [
            "कंडरा (Tendon)",
            "मजबूत रेशेदार, सीमित लचीलापन",
            "मांसपेशी को अस्थि (Muscle to Bone) से जोड़ता है"
          ],
          "cells_en": [
            "Tendon",
            "Strong fibrous, limited flexibility",
            "Connects Muscle to Bone"
          ]
        },
        {
          "cells_hi": [
            "एरिओलर व वसामय (Adipose)",
            "ढीला तंतुमय / वसा गोलिकाएँ",
            "अंगों के खाली स्थान भरना (एरिओलर); त्वचा के नीचे वसा संचय व ऊष्मा रोधी (वसामय)"
          ],
          "cells_en": [
            "Areolar & Adipose",
            "Loose fibrous / fat globules",
            "Fills spaces & repairs tissues (Areolar); stores fat & insulates heat (Adipose)"
          ]
        }
      ]
    },
    "concept_md_hi": "### एपिथीलियमी ऊतक (Epithelial Tissue) के 4 प्रकार\nयह शरीर के बाहरी व भीतरी अंगों का रक्षात्मक आवरण है; कोशिकाएँ सटकर जुड़ी होती हैं और अंतराकोशिकीय स्थान लगभग शून्य होता है:\n1. **सरल शल्की एपिथीलियम (Simple Squamous):** अत्यंत पतली चपटी कोशिकाएँ — रक्त नलिकाओं, फेफड़ों के कूपिका (Alveoli) व मुँह की भीतरी परत में (विसरण हेतु)। त्वचा में कई परतें होने पर **स्तरित शल्की (Stratified Squamous)** कहते हैं।\n2. **स्तंभाकार एपिथीलियम (Columnar):** खंभे जैसी लंबी कोशिकाएँ — आँत के भीतरी अस्तर में अवशोषण व स्राव हेतु। श्वासनली में बाल जैसी **पक्ष्माभ (Cilia)** होने पर **पक्ष्माभी स्तंभाकार** कहलाती है जो श्लेष्मा को बाहर धकेलती है।\n3. **घनाकार एपिथीलियम (Cuboidal):** वृक्क नली (Kidney tubules) व लार ग्रंथि की नली में यांत्रिक सहारा व स्राव हेतु।\n4. **ग्रंथिल एपिथीलियम (Glandular):** अंदर की ओर मुड़कर बहुकोशिकीय ग्रंथि का निर्माण करती है।",
    "concept_md_en": "### 4 Types of Epithelial Tissue\nForms the protective covering and inner lining of body organs; cells are tightly packed with almost zero intercellular space:\n1. **Simple Squamous Epithelium:** Extremely thin, flat cells lining blood vessels, lung alveoli, and oesophagus for diffusion. Skin consists of stacked layers called **stratified squamous** epithelium to prevent wear and tear.\n2. **Columnar Epithelium:** Tall pillar-like cells lining the inner intestine for absorption and secretion. In the respiratory tract they bear hair-like **cilia** (**ciliated columnar**) to push mucus forward.\n3. **Cuboidal Epithelium:** Cube-shaped cells lining kidney tubules and salivary gland ducts for mechanical support.\n4. **Glandular Epithelium:** Folds inward to form multicellular secreting glands.",
    "exam_tip_hi": "BSEB OMR की सबसे प्रसिद्ध जोड़ी याद रखें: **B-L-B (Bone — Ligament — Bone)** और **M-T-B (Muscle — Tendon — Bone)**!",
    "exam_tip_en": "Never confuse again with the code: **B-L-B (Bone–Ligament–Bone)** and **M-T-B (Muscle–Tendon–Bone)**!",
    "glossary_terms": [
      {
        "term_hi": "स्नायु (Ligament)",
        "term_en": "Ligament",
        "pronunciation_hi": "लिगामेंट",
        "definition_hi": "अत्यधिक लचीला संयोजी ऊतक जो दो अस्थियों को आपस में जोड़ता है।",
        "definition_en": "Highly elastic connective tissue linking one bone to another bone."
      },
      {
        "term_hi": "कंडरा (Tendon)",
        "term_en": "Tendon",
        "pronunciation_hi": "टेंडन",
        "definition_hi": "मजबूत रेशेदार संयोजी ऊतक जो मांसपेशियों को अस्थियों से जोड़ता है।",
        "definition_en": "Strong fibrous connective tissue attaching muscles to bones."
      },
      {
        "term_hi": "वसामय ऊतक (Adipose Tissue)",
        "term_en": "Adipose Tissue",
        "pronunciation_hi": "एडिपोज टिश्यू",
        "definition_hi": "त्वचा के नीचे वसा संचित करने वाला संयोजी ऊतक जो ऊष्मीय कुचालक (Insulator) का कार्य करता है।",
        "definition_en": "Fat-storing connective tissue beneath skin that acts as a thermal insulator."
      }
    ],
    "quick_check": {
      "q_hi": "अस्थि से अस्थि तथा मांसपेशी से अस्थि को जोड़ने वाले संयोजी ऊतकों के नाम क्या हैं?",
      "q_en": "Name the connective tissues that join bone to bone and muscle to bone.",
      "answer_hi": "अस्थि से अस्थि = स्नायु (Ligament); मांसपेशी से अस्थि = कंडरा (Tendon)।",
      "answer_en": "Bone to bone = Ligament; Muscle to bone = Tendon."
    }
  },
  {
    "id": "sci9-6-sec4-muscular-nervous",
    "order": 4,
    "heading_hi": "4. जन्तु ऊतक (भाग 2): पेशीय ऊतक (तीन प्रकार) और तंत्रिका ऊतक (न्यूरॉन)",
    "heading_en": "4. Animal Tissues (Part 2): Muscular (3 Types) & Nervous Tissue (Neuron)",
    "analogy_hi": "हम हाथ-पैर अपनी इच्छा से हिलाते हैं (**रेखित/ऐच्छिक पेशी**), पेट भोजन अपने-आप पचाता है (**चिकनी/अनैच्छिक पेशी**), और हमारा **हृदय** जन्म से मृत्यु तक बिना एक पल रुके धड़कता है (**हृदयक पेशी**)! और इन सबको बिजली की गति से आदेश देने वाली तारें **न्यूरॉन (तंत्रिका कोशिका)** हैं।",
    "analogy_en": "We move arms at will (**striated voluntary muscle**), our stomach churns automatically (**smooth involuntary muscle**), and our **heart** beats nonstop from birth to death (**cardiac muscle**)! Rapid electrical messages travel along **neurons** like copper wires.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "तीनों पेशीय ऊतकों (रेखित, चिकनी व हृदयक) की संपूर्ण तुलना",
      "title_en": "Complete Comparison of the 3 Types of Muscular Tissue",
      "caption_hi": "पेशियों में विशेष संकुचनशील प्रोटीन होते हैं जिनके सिकुड़ने व फैलने से गति होती है।",
      "caption_en": "Muscles contain specialised contractile proteins that contract and relax to cause movement.",
      "headers_hi": [
        "विशेषता",
        "रेखित / कंकाल पेशी",
        "चिकनी / अरेखित पेशी",
        "हृदयक पेशी (Cardiac)"
      ],
      "headers_en": [
        "Feature",
        "Striated / Skeletal",
        "Smooth / Unstriated",
        "Cardiac Muscle"
      ],
      "rows": [
        {
          "cells_hi": [
            "नियंत्रण",
            "ऐच्छिक (इच्छा से चलती हैं)",
            "अनैच्छिक (स्वतः चलती हैं)",
            "अनैच्छिक (आजीवन लयबद्ध धड़कन)"
          ],
          "cells_en": [
            "Control",
            "Voluntary (under conscious will)",
            "Involuntary (automatic)",
            "Involuntary (rhythmic lifelong beat)"
          ]
        },
        {
          "cells_hi": [
            "कोशिका आकार",
            "लंबी, बेलनाकार, अशाखित",
            "लंबी, नुकीले सिरे (तर्कुरूपी / Spindle)",
            "बेलनाकार, शाखित (Branched)"
          ],
          "cells_en": [
            "Cell Shape",
            "Long, cylindrical, unbranched",
            "Long with pointed ends (spindle-shaped)",
            "Cylindrical and branched"
          ]
        },
        {
          "cells_hi": [
            "धारियाँ व केन्द्रक",
            "गहरी-हल्की धारियाँ; बहुकेन्द्रकीय",
            "धारियाँ अनुपस्थित; एककेन्द्रकीय",
            "हल्की धारियाँ; एककेन्द्रकीय"
          ],
          "cells_en": [
            "Striations & Nuclei",
            "Alternate light-dark bands; multinucleate",
            "No striations; uninucleate",
            "Faint striations; uninucleate"
          ]
        },
        {
          "cells_hi": [
            "स्थान",
            "हाथ, पैर, गर्दन (अस्थियों से जुड़ी)",
            "आहारनाल, आँख की परितारिका, मूत्रवाहिनी, फेफड़ों की श्वसनी",
            "केवल हृदय की भित्ति में"
          ],
          "cells_en": [
            "Location",
            "Limbs, body wall (attached to bones)",
            "Alimentary canal, iris of eye, ureters, bronchi",
            "Wall of the heart ONLY"
          ]
        }
      ]
    },
    "concept_md_hi": "### तंत्रिका ऊतक (Nervous Tissue) और न्यूरॉन की संरचना\nमस्तिष्क, मेरुरज्जु (Spinal cord) तथा तंत्रिकाएँ सभी तंत्रिका ऊतक से बनी होती हैं। इसकी इकाई **न्यूरॉन (तंत्रिका कोशिका)** है जो शरीर की सबसे लंबी कोशिका ($1\\text{ m}$ तक) हो सकती है।\n- **कोशिकाकाय (Cell Body / Cyton):** इसमें केन्द्रक और कोशिकाद्रव्य होता है।\n- **डेंड्राइट (द्रुमाश्म / Dendrites):** कई छोटी शाखित प्रवर्ध जो पड़ोसी कोशिकाओं से संदेश ग्रहण करते हैं।\n- **एक्सॉन (तंत्रिकाक्ष / Axon):** एक लंबा प्रवर्ध जो विद्युत आवेग को कोशिकाकाय से दूर अगले न्यूरॉन या पेशी तक भेजता है।\n- तंत्रिका और पेशी ऊतक के कार्यात्मक संयोजन से ही जन्तु उद्दीपनों के प्रति तुरंत गति कर पाते हैं।",
    "concept_md_en": "### Nervous Tissue & Structure of a Neuron\nThe brain, spinal cord, and nerves are all composed of nervous tissue. Its functional unit is the **neuron (nerve cell)**, which can be up to $1\\text{ metre}$ long.\n- **Cell Body (Cyton):** Contains nucleus and cytoplasm.\n- **Dendrites:** Short branched hair-like projections that receive signals.\n- **Axon:** Single long fibre transmitting electrical nerve impulses away from the cell body toward the next neuron or muscle.\n- Functional coordination between nervous and muscular tissues enables rapid responses to stimuli.",
    "exam_tip_hi": "BSEB में **न्यूरॉन का नामांकित चित्र (2–3 अंक)** और **तीनों पेशियों की तुलना (5 अंक)** सबसे अधिक बार दोहराए जाने वाले प्रश्न हैं।",
    "exam_tip_en": "A **labelled diagram of a Neuron (2–3M)** and **3-muscle comparison table (5M)** are the highest-frequency BSEB Biology questions.",
    "glossary_terms": [
      {
        "term_hi": "न्यूरॉन (तंत्रिका कोशिका)",
        "term_en": "Neuron (Nerve Cell)",
        "pronunciation_hi": "न्यूरॉन",
        "definition_hi": "तंत्रिका ऊतक की संरचनात्मक व क्रियात्मक इकाई जो विद्युत आवेग का संचरण करती है।",
        "definition_en": "Structural and functional unit of nervous tissue that conducts electrical impulses."
      },
      {
        "term_hi": "हृदयक पेशी (Cardiac Muscle)",
        "term_en": "Cardiac Muscle",
        "pronunciation_hi": "कार्डिएक मसल",
        "definition_hi": "हृदय की बेलनाकार, शाखित, एककेन्द्रकीय व अनैच्छिक पेशी जो जीवन भर बिना थके संकुचन करती है।",
        "definition_en": "Cylindrical, branched, uninucleate involuntary heart muscle that beats tirelessly for life."
      }
    ],
    "quick_check": {
      "q_hi": "आँख की परितारिका (Iris) और आहारनाल में किस प्रकार की पेशी पाई जाती है?",
      "q_en": "Which type of muscular tissue is found in the iris of the eye and alimentary canal?",
      "answer_hi": "चिकनी / अरेखित अनैच्छिक पेशी (Smooth involuntary muscle)।",
      "answer_en": "Smooth (unstriated, involuntary) muscular tissue."
    }
  },
  {
    "id": "sci9-6-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (NCERT/SCERT बिहार) के संपूर्ण अभ्यास प्रश्नोत्तर",
    "heading_en": "5. Complete NCERT/SCERT Bihar Textbook Exercise Solutions",
    "analogy_hi": "NCERT अभ्यास प्रश्न 9 (सही ऊतक का नाम बताएँ) के सभी 6 उप-प्रश्न बिहार बोर्ड OMR के सीधे सवाल हैं — नीचे एक तालिका में सारे 6 उत्तर याद करें।",
    "analogy_en": "All 6 sub-parts of NCERT Exercise Q9 (\"Name the tissue\") are direct BSEB OMR questions — master all 6 in one table below.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "NCERT अभ्यास प्रश्न 9: ऊतक पहचान कुंजी (सभी 6 भाग)",
      "title_en": "NCERT Exercise Q9: Identify the Tissue (All 6 Parts)",
      "caption_hi": "सीधे BSEB कक्षा 9 वार्षिक परीक्षा में पूछे जाने वाले 1-अंकीय प्रश्न।",
      "caption_en": "Direct 1-mark questions asked in BSEB Class 9 annual exams.",
      "headers_hi": [
        "भाग",
        "प्रश्न (स्थान / कार्य)",
        "सही ऊतक का नाम"
      ],
      "headers_en": [
        "Part",
        "Prompt (Location / Role)",
        "Exact Tissue Name"
      ],
      "rows": [
        {
          "cells_hi": [
            "(a)",
            "ऊतक जो मुँह के भीतरी अस्तर का निर्माण करता है",
            "सरल शल्की एपिथीलियम (Simple squamous)"
          ],
          "cells_en": [
            "(a)",
            "Tissue forming inner lining of our mouth",
            "Simple squamous epithelium"
          ]
        },
        {
          "cells_hi": [
            "(b)",
            "ऊतक जो मनुष्य में पेशियों को अस्थि से जोड़ता है",
            "कंडरा (Tendon)"
          ],
          "cells_en": [
            "(b)",
            "Tissue connecting muscle to bone in humans",
            "Tendon"
          ]
        },
        {
          "cells_hi": [
            "(c)",
            "ऊतक जो पौधों में भोजन का संवहन करता है",
            "फ्लोएम (Phloem)"
          ],
          "cells_en": [
            "(c)",
            "Tissue that transports food in plants",
            "Phloem"
          ]
        },
        {
          "cells_hi": [
            "(d)",
            "ऊतक जो हमारे शरीर में वसा का संचय करता है",
            "वसामय ऊतक (Adipose tissue)"
          ],
          "cells_en": [
            "(d)",
            "Tissue that stores fat in our body",
            "Adipose tissue"
          ]
        },
        {
          "cells_hi": [
            "(e)",
            "तरल आधात्री सहित संयोजी ऊतक",
            "रक्त (Blood)"
          ],
          "cells_en": [
            "(e)",
            "Connective tissue with a fluid matrix",
            "Blood"
          ]
        },
        {
          "cells_hi": [
            "(f)",
            "मस्तिष्क में स्थित ऊतक",
            "तंत्रिका ऊतक (Nervous tissue)"
          ],
          "cells_en": [
            "(f)",
            "Tissue present in the brain",
            "Nervous tissue"
          ]
        }
      ]
    },
    "concept_md_hi": "### NCERT अभ्यास प्रश्न 1 से 14 के प्रमुख उत्तर\n- **प्रश्न 1 (ऊतक की परिभाषा):** समान उत्पत्ति तथा समान संरचना वाली कोशिकाओं का ऐसा समूह जो मिलकर एक विशिष्ट कार्य संपन्न करता है, ऊतक कहलाता है (जैसे रक्त, फ्लोएम, पेशी)।\n- **प्रश्न 2 (जाइलम के 4 तत्व):** वाहिनिका, वाहिका, जाइलम पैरेन्काइमा व जाइलम फाइबर।\n- **प्रश्न 3 (सरल बनाम जटिल पादप ऊतक):** सरल ऊतक एक ही प्रकार की कोशिकाओं से बने होते हैं (पैरेन्काइमा, कॉलेन्काइमा, स्क्लेरेन्काइमा); जटिल ऊतक एक से अधिक प्रकार की कोशिकाओं से मिलकर एक इकाई के रूप में कार्य करते हैं (जाइलम, फ्लोएम)।\n- **प्रश्न 4 (कोशिका भित्ति के आधार पर अंतर):** पैरेन्काइमा (पतली सेलुलोस भित्ति), कॉलेन्काइमा (कोनों पर अनियमित मोटी पेक्टिन भित्ति), स्क्लेरेन्काइमा (लिग्निन के कारण सर्वत्र समान रूप से अत्यधिक मोटी मृत भित्ति)।\n- **प्रश्न 5 (रंध्र के 2 कार्य):** (1) वायुमंडल से $CO_2$ व $O_2$ का विनिमय, (2) वाष्पोत्सर्जन द्वारा जलवाष्प निष्कासन व शीतलन।\n- **प्रश्न 7 (हृदयक पेशी का विशेष कार्य):** जीवन भर बिना थके लयबद्ध संकुचन व प्रसार करके हृदय द्वारा पूरे शरीर में रक्त पंप करना।\n- **प्रश्न 10 (ऊतक पहचानें):** त्वचा (स्तरित शल्की एपिथीलियम), पौधे का वल्क/छाल (कॉर्क — सुबेरिनयुक्त), अस्थि (संयोजी ऊतक), वृक्कीय नलिका अस्तर (घनाकार एपिथीलियम), संवहन बंडल (जाइलम व फ्लोएम)।",
    "concept_md_en": "### Key Solutions to NCERT Exercises Q1–Q14\n- **Q1 (Define Tissue):** A group of cells similar in origin and structure that work together to perform a specific function (e.g., blood, phloem, muscle).\n- **Q2 (4 Xylem elements):** Tracheids, vessels, xylem parenchyma, and xylem fibres.\n- **Q3 (Simple vs Complex tissues):** Simple tissues consist of one type of cell (parenchyma, collenchyma, sclerenchyma); complex tissues contain more than one cell type working together (xylem, phloem).\n- **Q4 (Cell wall differences):** Parenchyma (thin cellulose wall), Collenchyma (irregularly thickened at corners), Sclerenchyma (uniformly very thick dead lignified wall).\n- **Q5 (2 Stomata functions):** (1) Exchange of $CO_2$ and $O_2$, (2) Transpiration (loss of water vapour).\n- **Q7 (Cardiac muscle function):** Rhythmic, tireless contraction and relaxation throughout life to pump blood.\n- **Q10 (Identify tissues):** Skin (stratified squamous epithelium), bark of tree (cork), bone (connective tissue), lining of kidney tubule (cuboidal epithelium), vascular bundle (xylem & phloem).",
    "exam_tip_hi": "NCERT प्रश्न 4 में केवल **कोशिका भित्ति** के आधार पर पैरेन्काइमा (पतली), कॉलेन्काइमा (कोनों पर मोटी) और स्क्लेरेन्काइमा (लिग्निन से चारों ओर मोटी) का अंतर लिखना है।",
    "exam_tip_en": "NCERT Q4 specifically asks for differences based on **cell wall**: thin (parenchyma), corner-thickened (collenchyma), uniformly lignified thick (sclerenchyma).",
    "glossary_terms": [
      {
        "term_hi": "वाष्पोत्सर्जन (Transpiration)",
        "term_en": "Transpiration",
        "pronunciation_hi": "ट्रांसपिरेशन",
        "definition_hi": "पौधों के वायवीय भागों (रंध्रों) से जल का वाष्प के रूप में बाहर निकलना।",
        "definition_en": "Loss of water in vapour form from aerial parts (stomata) of a plant."
      },
      {
        "term_hi": "संवहन बंडल (Vascular Bundle)",
        "term_en": "Vascular Bundle",
        "pronunciation_hi": "वैस्कुलर बंडल",
        "definition_hi": "पौधों में जल व भोजन संवहन करने वाले जाइलम और फ्लोएम ऊतकों का संयुक्त समूह।",
        "definition_en": "Combined conducting strand of xylem and phloem in plants."
      }
    ],
    "quick_check": {
      "q_hi": "वृक्कीय नलिका (Kidney tubule) के अस्तर में कौन-सा एपिथीलियमी ऊतक पाया जाता है?",
      "q_en": "Which epithelial tissue lines the kidney tubules?",
      "answer_hi": "घनाकार एपिथीलियम (Cuboidal epithelium)।",
      "answer_en": "Cuboidal epithelium."
    }
  },
  {
    "id": "sci9-6-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड कक्षा 9 वार्षिक परीक्षा प्रश्न बैंक एवं मॉडल प्रश्नोत्तर",
    "heading_en": "6. BSEB Class 9 Annual Exam Question Bank & Model Q&A",
    "analogy_hi": "अध्याय 6 से आने वाले प्रश्न बेहद सीधे व स्कोरिंग हैं — स्नायु बनाम कंडरा, जाइलम बनाम फ्लोएम और तीनों पेशियाँ याद हों तो 6 में से 6 अंक तय हैं।",
    "analogy_en": "Chapter 6 questions are direct and scoring — knowing Ligament vs Tendon, Xylem vs Phloem, and the 3 muscle types guarantees 6/6.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB कक्षा 9 वार्षिक परीक्षा — अध्याय 6 उच्च-अंक ब्लूप्रिंट",
      "title_en": "BSEB Class 9 Annual Exam — Chapter 6 High-Yield Blueprint",
      "caption_hi": "नारियल छिलका, स्नायु-कंडरा, जाइलम-फ्लोएम व न्यूरॉन चित्र सर्वाधिक पूछे जाते हैं।",
      "caption_en": "Coconut husk, ligament/tendon, xylem/phloem, and neuron diagram appear most.",
      "headers_hi": [
        "प्रश्न प्रकार",
        "प्रमुख प्रश्न",
        "अंक",
        "उत्तर का केंद्रबिंदु"
      ],
      "headers_en": [
        "Type",
        "Key Question",
        "Marks",
        "Core Scoring Focus"
      ],
      "rows": [
        {
          "cells_hi": [
            "OMR वस्तुनिष्ठ",
            "नारियल छिलका / स्नायु-कंडरा / तरल संयोजी ऊतक / भोजन संवहन",
            "1 × 3",
            "स्क्लेरेन्काइमा, लिगामेंट/टेंडन, रक्त, फ्लोएम"
          ],
          "cells_en": [
            "OMR Objective",
            "Coconut husk / Ligament-Tendon / Fluid connective / Food transport",
            "1 × 3",
            "Sclerenchyma, Ligament/Tendon, Blood, Phloem"
          ]
        },
        {
          "cells_hi": [
            "लघु उत्तरीय (2M)",
            "जाइलम व फ्लोएम में अंतर / रंध्र के दो कार्य",
            "2",
            "जल बनाम भोजन, एकदिशीय बनाम द्विदिशीय"
          ],
          "cells_en": [
            "Short Answer (2M)",
            "Xylem vs Phloem / Two functions of stomata",
            "2",
            "Water vs food, unidirectional vs bidirectional"
          ]
        },
        {
          "cells_hi": [
            "दीर्घ उत्तरीय (5M)",
            "तीनों पेशीय ऊतकों की तुलना या न्यूरॉन की सचित्र संरचना",
            "5",
            "रेखित-चिकनी-हृदयक सारणी + न्यूरॉन चित्र"
          ],
          "cells_en": [
            "Long Answer (5M)",
            "3 muscular tissues comparison OR labelled Neuron",
            "5",
            "Striated-Smooth-Cardiac table + Neuron sketch"
          ]
        }
      ]
    },
    "concept_md_hi": "### बिहार बोर्ड मॉडल प्रश्नोत्तर\n\n**मॉडल प्रश्न 1 (2 अंक): जाइलम और फ्लोएम में दो मुख्य अंतर लिखें।**\n- **उत्तर:** (1) जाइलम जड़ों से पत्तियों तक **जल व खनिज** का एकदिशीय संवहन करता है, जबकि फ्लोएम पत्तियों से सभी अंगों तक **भोजन** का द्विदिशीय परिवहन करता है। (2) जाइलम के अधिकांश घटक मृत हैं (केवल जाइलम पैरेन्काइमा जीवित), जबकि फ्लोएम के अधिकांश घटक जीवित हैं (केवल फ्लोएम रेशे मृत)।\n\n**मॉडल प्रश्न 2 (2 अंक): विभज्योतक ऊतक की कोशिकाओं में रसधानी क्यों नहीं होती?**\n- **उत्तर:** विभज्योतक कोशिकाएँ अत्यंत सक्रिय होकर निरंतर विभाजित होती रहती हैं। इन्हें भोजन संचयन की नहीं बल्कि तेज विभाजन हेतु घने कोशिकाद्रव्य की आवश्यकता होती है; बड़ी रसधानी कोशिका विभाजन में बाधा डालेगी।",
    "concept_md_en": "### BSEB Model Q&A\n\n**Model Q1 (2 Marks): Give two key differences between Xylem and Phloem.**\n- **Answer:** (1) Xylem transports **water and minerals** unidirectionally upward, whereas phloem transports **food** bidirectionally. (2) Most xylem elements are dead (only parenchyma living), whereas most phloem elements are living (only fibres dead).\n\n**Model Q2 (2 Marks): Why do meristematic cells lack vacuoles?**\n- **Answer:** Meristematic cells divide continuously and need dense cytoplasm rather than storage sacs; large vacuoles would hinder rapid cell division.",
    "exam_tip_hi": "अस्थि बनाम उपास्थि व स्नायु बनाम कंडरा जैसे 2-अंकीय अंतरों को हमेशा दो बिंदुओं में स्पष्ट लिखें।",
    "exam_tip_en": "Write 2-mark comparisons like Bone vs Cartilage and Ligament vs Tendon in two crisp bulleted points.",
    "glossary_terms": [
      {
        "term_hi": "उपास्थि (Cartilage)",
        "term_en": "Cartilage",
        "pronunciation_hi": "कार्टिलेज",
        "definition_hi": "नाक, कान व अस्थि जोड़ों में पाया जाने वाला लचीला संयोजी ऊतक जिसकी आधात्री प्रोटीन व शर्करा की होती है।",
        "definition_en": "Flexible connective tissue in nose, ear, and joints with protein-sugar matrix."
      },
      {
        "term_hi": "पक्ष्माभी एपिथीलियम",
        "term_en": "Ciliated Epithelium",
        "pronunciation_hi": "सिलिएटेड एपिथीलियम",
        "definition_hi": "श्वासनली में पाई जाने वाली बाल जैसी पक्ष्माभ युक्त स्तंभाकार एपिथीलियम जो श्लेष्मा को आगे धकेलती है।",
        "definition_en": "Columnar epithelium with hair-like cilia in the respiratory tract that pushes mucus outward."
      }
    ],
    "quick_check": {
      "q_hi": "कठोर अस्थि की आधात्री किन दो मुख्य खनिजों से बनी होती है?",
      "q_en": "Which two main minerals make up the hard matrix of bone?",
      "answer_hi": "कैल्सियम और फॉस्फोरस के यौगिक।",
      "answer_en": "Compounds of calcium and phosphorus."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "B-L-B / M-T-B",
      "fact_hi": "स्नायु (Ligament) = अस्थि से अस्थि; कंडरा (Tendon) = मांसपेशी से अस्थि।",
      "fact_en": "Ligament connects Bone to Bone; Tendon connects Muscle to Bone."
    },
    {
      "tag": "Coconut Husk",
      "fact_hi": "नारियल का छिलका मृत व लिग्निनयुक्त स्क्लेरेन्काइमा ऊतक से बना होता है।",
      "fact_en": "Coconut husk is composed of dead, lignified sclerenchyma tissue."
    },
    {
      "tag": "Xylem vs Phloem",
      "fact_hi": "जाइलम में केवल पैरेन्काइमा जीवित; फ्लोएम में केवल फ्लोएम रेशे मृत।",
      "fact_en": "In xylem only parenchyma is living; in phloem only phloem fibres are dead."
    },
    {
      "tag": "Cork & Cutin",
      "fact_hi": "कॉर्क (छाल) में सुबेरिन तथा मरुस्थलीय पौधों की एपिडर्मिस पर मोम जैसा क्यूटिन होता है।",
      "fact_en": "Cork walls contain suberin; desert plant epidermis carries waxy cutin."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "स्नायु (Ligament) और कंडरा (Tendon) को आपस में उलट देना।",
      "mistake_en": "Swapping Ligament and Tendon.",
      "fix_hi": "याद कोड: B-L-B (Bone-Ligament-Bone) और M-T-B (Muscle-Tendon-Bone)।",
      "fix_en": "Code: B-L-B (Bone-Ligament-Bone) and M-T-B (Muscle-Tendon-Bone)."
    },
    {
      "mistake_hi": "कॉलेन्काइमा और स्क्लेरेन्काइमा के कार्य मिला देना।",
      "mistake_en": "Mixing up collenchyma and sclerenchyma.",
      "fix_hi": "कॉलेन्काइमा = जीवित व लचीला (कोनों पर मोटी भित्ति); स्क्लेरेन्काइमा = मृत व कठोर (लिग्निन भित्ति, नारियल छिलका)।",
      "fix_en": "Collenchyma = living & flexible; Sclerenchyma = dead & rigid (lignin, coconut husk)."
    },
    {
      "mistake_hi": "हृदयक पेशी को ऐच्छिक या बहुकेन्द्रकीय लिख देना।",
      "mistake_en": "Calling cardiac muscle voluntary or multinucleate.",
      "fix_hi": "हृदयक पेशी अनैच्छिक, शाखित और एककेन्द्रकीय होती है।",
      "fix_en": "Cardiac muscle is strictly involuntary, branched, and uninucleate."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "पैरेन्काइमा, कॉलेन्काइमा, स्क्लेरेन्काइमा व जाइलम-फ्लोएम",
      "topic_en": "Simple & Complex Plant Tissues (Xylem/Phloem)",
      "years": [
        "2020",
        "2022",
        "2024",
        "2025"
      ],
      "expected_marks": 3
    },
    {
      "topic_hi": "संयोजी ऊतक (रक्त, अस्थि, उपास्थि, स्नायु-कंडरा)",
      "topic_en": "Animal Connective Tissues (Blood, Bone, Ligament, Tendon)",
      "years": [
        "2021",
        "2023",
        "2025"
      ],
      "expected_marks": 2
    },
    {
      "topic_hi": "तीनों पेशीय ऊतक एवं न्यूरॉन की संरचना",
      "topic_en": "3 Muscle Types & Structure of Neuron",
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
  'bseb-9-sci-ch6',
  3,
  'विद्यार्थी पादप विभज्योतक व सरल/जटिल स्थायी ऊतकों का वर्गीकरण कर सकेंगे, एपिथीलियमी व संयोजी ऊतकों की पहचान कर सकेंगे और तीनों पेशियों व न्यूरॉन का चित्र सहित वर्णन कर सकेंगे।',
  'Students will classify meristematic, simple, and complex plant tissues, identify epithelial and connective tissues, and draw/contrast muscle types and neurons.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "पीरियड 1: पादप विभज्योतक व सरल स्थायी ऊतक (लाइव नमूने)",
    "phase_en": "Period 1: Meristems & Simple Permanent Tissues (Live Samples)",
    "teacher_action_hi": "कक्षा में एक हरी टहनी (कॉलेन्काइमा — मोड़कर दिखाएँ) और नारियल की जटा (स्क्लेरेन्काइमा — तोड़कर कठोरता दिखाएँ) लाएँ। श्यामपट्ट पर तीनों विभज्योतक (शीर्षस्थ, पार्श्व, अंतर्विष्ट) के स्थान पौधे के चित्र में चिह्नित करें।",
    "teacher_action_en": "Bring a fresh green twig (bend to show collenchyma flexibility) and coconut coir (show sclerenchyma toughness). Mark apical, lateral, and intercalary meristems on a blackboard plant sketch.",
    "student_check_hi": "त्वरित प्रश्न: \"घास काटने पर भी पुनः क्यों बढ़ जाती है?\"",
    "student_check_en": "Quick check: \"Why does grass regrow even after grazing or cutting?\""
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "पीरियड 2: जाइलम-फ्लोएम, रंध्र और एपिथीलियमी-संयोजी ऊतक",
    "phase_en": "Period 2: Xylem-Phloem, Stomata & Epithelial/Connective Tissues",
    "teacher_action_hi": "बोर्ड पर जाइलम बनाम फ्लोएम की 4-4 घटक सारणी बनाएँ। फिर छात्रों से अपनी कान की बाहरी पाली (उपास्थि) और कोहनी की हड्डी (अस्थि) छूकर अंतर महसूस कराएँ तथा B-L-B / M-T-B कोड याद कराएँ।",
    "teacher_action_en": "Chart all 4 elements of xylem and phloem. Have students feel their flexible ear pinna (cartilage) vs hard elbow (bone) and drill the B-L-B / M-T-B rule.",
    "student_check_hi": "अचानक प्रश्न: \"त्वचा के नीचे वसा संचय करने वाला ऊतक कौन-सा है?\"",
    "student_check_en": "Cold-call check: \"Which tissue stores fat beneath our skin?\""
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "पीरियड 3: तीनों पेशीय ऊतक, न्यूरॉन चित्र व NCERT Q9 अभ्यास",
    "phase_en": "Period 3: 3 Muscle Types, Neuron Drawing & NCERT Q9 Drill",
    "teacher_action_hi": "रेखित, चिकनी व हृदयक पेशी के चित्र साथ-साथ बनाएँ। न्यूरॉन के डेंड्राइट, कोशिकाकाय और एक्सॉन बनवाकर अंत में NCERT Q9 के सभी 6 ऊतक-पहचान प्रश्नों का मौखिक टेस्ट लें।",
    "teacher_action_en": "Sketch striated, smooth, and cardiac muscles side-by-side. Draw a labelled neuron and close with an oral drill of all 6 parts of NCERT Q9.",
    "student_check_hi": "अंतिम जाँच: \"कौन-सी पेशी बेलनाकार, शाखित और एककेन्द्रकीय होती है?\"",
    "student_check_en": "Exit check: \"Which muscle is cylindrical, branched, and uninucleate?\""
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "पादप ऊतक पहचान कुंजी",
    "heading_en": "Plant Tissue Quick Key",
    "points_hi": [
      "शीर्षस्थ = लंबाई | पार्श्व = मोटाई | अंतर्विष्ट = पर्वसंधि",
      "पैरेन्काइमा = संग्रह | कॉलेन्काइमा = लचीलापन | स्क्लेरेन्काइमा = कठोरता (लिग्निन)",
      "जाइलम = जल (एकदिशीय, 3 मृत + 1 जीवित) | फ्लोएम = भोजन (द्विदिशीय, 3 जीवित + 1 मृत)"
    ],
    "points_en": [
      "Apical = length | Lateral = girth | Intercalary = nodes",
      "Parenchyma = storage | Collenchyma = flexibility | Sclerenchyma = rigidity (lignin)",
      "Xylem = water (1-way, 3 dead + 1 living) | Phloem = food (2-way, 3 living + 1 dead)"
    ]
  },
  {
    "heading_hi": "जन्तु ऊतक शॉर्टकट",
    "heading_en": "Animal Tissue Quick Key",
    "points_hi": [
      "B-L-B: अस्थि–स्नायु (Ligament)–अस्थि | M-T-B: पेशी–कंडरा (Tendon)–अस्थि",
      "तरल संयोजी = रक्त | वसा संचय = वसामय (Adipose)",
      "रेखित (ऐच्छिक) | चिकनी (अनैच्छिक) | हृदयक (शाखित, अनैच्छिक, बिना थके)"
    ],
    "points_en": [
      "B-L-B: Bone–Ligament–Bone | M-T-B: Muscle–Tendon–Bone",
      "Fluid connective = Blood | Fat storage = Adipose",
      "Striated (voluntary) | Smooth (involuntary) | Cardiac (branched, tireless)"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "शून्य-लागत \"स्पर्श व पहचान\" पादप-जन्तु ऊतक लैब",
    "title_en": "Zero-Cost \"Touch & Identify\" Plant-Animal Tissue Lab",
    "materials_hi": "ताजी हरी टहनी, नारियल की जटा, पत्ती और कक्षा के छात्रों के अपने कान/बाँह।",
    "materials_en": "A fresh green twig, coconut coir fibre, leaf, and students’ own ear/arm.",
    "steps_hi": "छात्र टहनी मोड़कर कॉलेन्काइमा, नारियल रेशे से स्क्लेरेन्काइमा, अपने कान की पाली से उपास्थि और बाँह की बाइसेप्स से रेखित पेशी का प्रत्यक्ष संबंध पहचानें।",
    "steps_en": "Students bend a twig (collenchyma), test coconut coir (sclerenchyma), flex their ear pinna (cartilage), and flex their biceps (striated muscle) to anchor every concept physically."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "न्यूरॉन (तंत्रिका कोशिका) का स्वच्छ नामांकित चित्र बनाएँ तथा NCERT प्रश्न 9 के सभी 6 भाग लिखें।",
    "task_en": "Draw a neat labelled diagram of a Neuron and write all 6 answers to NCERT Q9."
  },
  {
    "level": "BOARD",
    "task_hi": "जाइलम बनाम फ्लोएम तथा रेखित, चिकनी व हृदयक पेशियों की तुलना सारणीबद्ध करें।",
    "task_en": "Tabulate differences for Xylem vs Phloem and Striated vs Smooth vs Cardiac muscles."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "पौधों में एपिडर्मिस, रंध्र और कॉर्क किस प्रकार मरुस्थलीय व सामान्य वृक्षों की सुरक्षा करते हैं — 8 पंक्तियों में व्याख्या करें।",
    "task_en": "Explain in 8 lines how epidermis, stomata, and cork protect both desert plants and mature trees."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र रक्त को केवल तरल पदार्थ मानते हैं, ऊतक नहीं।",
    "misconception_en": "Students think blood is just a fluid rather than a tissue.",
    "correction_hi": "रक्त एक तरल संयोजी ऊतक है जिसमें प्लाज्मा आधात्री के भीतर RBC, WBC व प्लेटलेट्स कोशिकाएँ मिलकर संवहन का कार्य करती हैं।",
    "correction_en": "Blood is a fluid connective tissue whose cells (RBC, WBC, platelets) work inside fluid plasma matrix."
  },
  {
    "misconception_hi": "छात्र सोचते हैं कि जाइलम के सभी 4 घटक मृत होते हैं।",
    "misconception_en": "Students assume all 4 elements of xylem are dead.",
    "correction_hi": "जाइलम पैरेन्काइमा जीवित होता है जो भोजन संग्रह व पार्श्व जल संवहन करता है।",
    "correction_en": "Xylem parenchyma is living and stores food while assisting sideways water conduction."
  },
  {
    "misconception_hi": "छात्र सोचते हैं कि पादप ऊतक और जन्तु ऊतक समान होते हैं।",
    "misconception_en": "Students think plant and animal tissues follow the same growth pattern.",
    "correction_hi": "पौधे स्थिर रहते हैं अतः उनमें मृत यांत्रिक ऊतक अधिक व वृद्धि सीमित विभज्योतक क्षेत्रों तक होती है; जन्तु गतिशील हैं अतः उनमें जीवित ऊतक अधिक व एकसमान वृद्धि होती है।",
    "correction_en": "Sedentary plants have more supportive dead tissues and localised meristem growth; mobile animals have mostly living tissues with uniform growth."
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
    '10000029-0006-4000-8000-000000000001', 'bseb-9-sci', 'bseb-9-sci-ch6', 'Ligament vs Tendon', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Class 9',
    'स्नायु (Ligament) और कंडरा (Tendon) के बीच सटीक अंतर याद करें।',
    'Memorise the exact distinction between Ligament and Tendon.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "स्नायु (Ligament) और कंडरा (Tendon) किसे जोड़ते हैं और इनकी प्रकृति कैसी होती है?",
  "front_en": "What do Ligament and Tendon connect, and how do they differ in elasticity?",
  "back_hi": "स्नायु (Ligament) = अस्थि से अस्थि (अत्यधिक लचीला) · कंडरा (Tendon) = मांसपेशी से अस्थि (मजबूत रेशेदार, कम लचीला)।",
  "back_en": "Ligament = Bone to Bone (very elastic) · Tendon = Muscle to Bone (strong fibrous, limited flexibility).",
  "pronunciation_hi": "लिगामेंट बनाम टेंडन",
  "mnemonic_hi": "अचूक कोड: B-L-B (Bone–Ligament–Bone) और M-T-B (Muscle–Tendon–Bone)!",
  "mnemonic_en": "Foolproof code: B-L-B (Bone–Ligament–Bone) and M-T-B (Muscle–Tendon–Bone)!"
}$json$::jsonb,
    true
  ),
  (
    '10000029-0006-4000-8000-000000000002', 'bseb-9-sci', 'bseb-9-sci-ch6', 'Xylem vs Phloem Elements', 'PRACTICE', 'FLASHCARD', 'BOARD', 'BSEB Class 9',
    'जाइलम और फ्लोएम के चारों घटकों तथा जीवित-मृत अपवादों को याद करें।',
    'Memorise all 4 elements of Xylem and Phloem along with their living/dead exceptions.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "जाइलम और फ्लोएम के 4-4 घटक कौन से हैं, और इनमें कौन-सा एकमात्र जीवित/मृत घटक है?",
  "front_en": "What are the 4 elements of Xylem and Phloem, and which single element is living/dead?",
  "back_hi": "जाइलम (जल): वाहिनिका, वाहिका, फाइबर (मृत) + जाइलम पैरेन्काइमा (एकमात्र जीवित)। फ्लोएम (भोजन): चालनी नलिका, साथी कोशिका, पैरेन्काइमा (जीवित) + फ्लोएम रेशे (एकमात्र मृत)।",
  "back_en": "Xylem (water): Tracheids, vessels, fibres (dead) + Xylem parenchyma (only living). Phloem (food): Sieve tubes, companion cells, parenchyma (living) + Phloem fibres (only dead).",
  "pronunciation_hi": "जाइलम बनाम फ्लोएम",
  "mnemonic_hi": "ज से जाइलम = जल; फ से फ्लोएम = फूड (भोजन)!",
  "mnemonic_en": "Ph for Phloem = Food; Xy for Xylem = Water upward!"
}$json$::jsonb,
    true
  ),
  (
    '10000029-0006-4000-8000-000000000003', 'bseb-9-sci', 'bseb-9-sci-ch6', 'Tissues Location Match', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB Class 9',
    'प्रत्येक ऊतक को उसके सही स्थान या विशिष्ट कार्य से मिलाएँ:',
    'Match each plant or animal tissue with its exact location or function:',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "बाएँ स्तंभ के ऊतक को दाएँ स्तंभ की सही पहचान से जोड़ें",
  "instruction_en": "Pair each tissue on the left with its correct location or role on the right",
  "pairs": [
    {
      "id": "p1",
      "left_hi": "स्क्लेरेन्काइमा",
      "left_en": "Sclerenchyma",
      "right_hi": "नारियल का कठोर छिलका (लिग्निन)",
      "right_en": "Tough husk of coconut (lignin)"
    },
    {
      "id": "p2",
      "left_hi": "एरेन्काइमा",
      "left_en": "Aerenchyma",
      "right_hi": "जलीय पौधों को तैरने में सहायता",
      "right_en": "Buoyancy in aquatic plants"
    },
    {
      "id": "p3",
      "left_hi": "वसामय ऊतक (Adipose)",
      "left_en": "Adipose tissue",
      "right_hi": "त्वचा के नीचे वसा संचय व ऊष्मारोधी",
      "right_en": "Fat storage & heat insulation under skin"
    },
    {
      "id": "p4",
      "left_hi": "घनाकार एपिथीलियम",
      "left_en": "Cuboidal epithelium",
      "right_hi": "वृक्कीय नलिका व लार ग्रंथि अस्तर",
      "right_en": "Lining of kidney tubules & salivary ducts"
    },
    {
      "id": "p5",
      "left_hi": "हृदयक पेशी",
      "left_en": "Cardiac muscle",
      "right_hi": "शाखित, एककेन्द्रकीय व अनैच्छिक",
      "right_en": "Branched, uninucleate & involuntary"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000029-0006-4000-8000-000000000004', 'bseb-9-sci', 'bseb-9-sci-ch6', 'Neuron Labeling', 'PRACTICE', 'DIAGRAM_LABEL', 'BOARD', 'BSEB Class 9',
    'तंत्रिका कोशिका (न्यूरॉन) के चित्र में अंकित भाग (1), (2), (3) और (4) को पहचानें:',
    'Identify labeled parts (1), (2), (3), and (4) in the diagram of a Neuron:',
    NULL, NULL,
    'बाएँ सिरे पर शाखित प्रवर्ध, बीच में मुख्य भाग व केन्द्रक, और दाईं ओर लंबा तंतु देखें।', 'Note the branched receivers on the left, central body and nucleus, and long conducting fibre on the right.',
    '(1) डेंड्राइट (द्रुमाश्म), (2) केन्द्रक, (3) कोशिकाकाय (Cyton), (4) एक्सॉन (तंत्रिकाक्ष)।', '(1) Dendrite, (2) Nucleus, (3) Cell body (Cyton), (4) Axon.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "DIAGRAM_LABEL",
  "instruction_hi": "न्यूरॉन के चारों बिंदुओं (1–4) का सही नाम चुनें",
  "instruction_en": "Select the right label for each numbered pin (1–4) on the Neuron",
  "diagram": {
    "type": "SVG_DIAGRAM",
    "title_hi": "न्यूरॉन (तंत्रिका कोशिका) का नामांकन अभ्यास",
    "title_en": "Label the Structure of a Neuron",
    "caption_hi": "विद्युत आवेग डेंड्राइट → कोशिकाकाय → एक्सॉन → तंत्रिका अंत तक जाता है।",
    "caption_en": "Nerve impulses travel Dendrite → Cell Body → Axon → Nerve Ending.",
    "viewBox": "0 0 560 220",
    "elements": [
      {
        "kind": "line",
        "x1": 115,
        "y1": 110,
        "x2": 52,
        "y2": 55,
        "stroke": "#1E3A8A",
        "strokeWidth": 3
      },
      {
        "kind": "line",
        "x1": 115,
        "y1": 110,
        "x2": 45,
        "y2": 110,
        "stroke": "#1E3A8A",
        "strokeWidth": 3
      },
      {
        "kind": "line",
        "x1": 115,
        "y1": 110,
        "x2": 52,
        "y2": 165,
        "stroke": "#1E3A8A",
        "strokeWidth": 3
      },
      {
        "kind": "line",
        "x1": 72,
        "y1": 72,
        "x2": 40,
        "y2": 75,
        "stroke": "#1E3A8A",
        "strokeWidth": 2
      },
      {
        "kind": "line",
        "x1": 72,
        "y1": 148,
        "x2": 40,
        "y2": 145,
        "stroke": "#1E3A8A",
        "strokeWidth": 2
      },
      {
        "kind": "circle",
        "cx": 145,
        "cy": 110,
        "r": 36,
        "fill": "#EDE9FE",
        "stroke": "#6D28D9",
        "strokeWidth": 2.5
      },
      {
        "kind": "circle",
        "cx": 145,
        "cy": 110,
        "r": 12,
        "fill": "#7C3AED"
      },
      {
        "kind": "rect",
        "x": 181,
        "y": 103,
        "width": 280,
        "height": 14,
        "rx": 6,
        "fill": "#FEF3C7",
        "stroke": "#D97706",
        "strokeWidth": 2
      },
      {
        "kind": "line",
        "x1": 461,
        "y1": 110,
        "x2": 515,
        "y2": 75,
        "stroke": "#059669",
        "strokeWidth": 2.5
      },
      {
        "kind": "line",
        "x1": 461,
        "y1": 110,
        "x2": 520,
        "y2": 110,
        "stroke": "#059669",
        "strokeWidth": 2.5
      },
      {
        "kind": "line",
        "x1": 461,
        "y1": 110,
        "x2": 515,
        "y2": 145,
        "stroke": "#059669",
        "strokeWidth": 2.5
      },
      {
        "kind": "circle",
        "cx": 65,
        "cy": 65,
        "r": 9,
        "fill": "#1E3A8A"
      },
      {
        "kind": "label",
        "x": 65,
        "y": 42,
        "text_hi": "(1)",
        "text_en": "(1)",
        "fill": "#1E3A8A",
        "fontSize": 13,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "circle",
        "cx": 145,
        "cy": 110,
        "r": 9,
        "fill": "#7C3AED"
      },
      {
        "kind": "label",
        "x": 145,
        "y": 62,
        "text_hi": "(2)",
        "text_en": "(2)",
        "fill": "#7C3AED",
        "fontSize": 13,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "circle",
        "cx": 145,
        "cy": 140,
        "r": 9,
        "fill": "#6D28D9"
      },
      {
        "kind": "label",
        "x": 145,
        "y": 174,
        "text_hi": "(3)",
        "text_en": "(3)",
        "fill": "#6D28D9",
        "fontSize": 13,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "circle",
        "cx": 320,
        "cy": 110,
        "r": 9,
        "fill": "#D97706"
      },
      {
        "kind": "label",
        "x": 320,
        "y": 86,
        "text_hi": "(4)",
        "text_en": "(4)",
        "fill": "#D97706",
        "fontSize": 13,
        "anchor": "middle",
        "bold": true
      }
    ]
  },
  "hotspots": [
    {
      "id": "h1",
      "x": 65,
      "y": 65,
      "label_code": "1",
      "answer_hi": "डेंड्राइट (द्रुमाश्म)",
      "answer_en": "Dendrite",
      "options_hi": [
        "डेंड्राइट (द्रुमाश्म)",
        "केन्द्रक (Nucleus)",
        "कोशिकाकाय (Cell Body)",
        "एक्सॉन (तंत्रिकाक्ष)"
      ],
      "options_en": [
        "Dendrite",
        "Nucleus",
        "Cell Body (Cyton)",
        "Axon"
      ]
    },
    {
      "id": "h2",
      "x": 145,
      "y": 110,
      "label_code": "2",
      "answer_hi": "केन्द्रक (Nucleus)",
      "answer_en": "Nucleus",
      "options_hi": [
        "डेंड्राइट (द्रुमाश्म)",
        "केन्द्रक (Nucleus)",
        "कोशिकाकाय (Cell Body)",
        "एक्सॉन (तंत्रिकाक्ष)"
      ],
      "options_en": [
        "Dendrite",
        "Nucleus",
        "Cell Body (Cyton)",
        "Axon"
      ]
    },
    {
      "id": "h3",
      "x": 145,
      "y": 140,
      "label_code": "3",
      "answer_hi": "कोशिकाकाय (Cell Body)",
      "answer_en": "Cell Body (Cyton)",
      "options_hi": [
        "डेंड्राइट (द्रुमाश्म)",
        "केन्द्रक (Nucleus)",
        "कोशिकाकाय (Cell Body)",
        "एक्सॉन (तंत्रिकाक्ष)"
      ],
      "options_en": [
        "Dendrite",
        "Nucleus",
        "Cell Body (Cyton)",
        "Axon"
      ]
    },
    {
      "id": "h4",
      "x": 320,
      "y": 110,
      "label_code": "4",
      "answer_hi": "एक्सॉन (तंत्रिकाक्ष)",
      "answer_en": "Axon",
      "options_hi": [
        "डेंड्राइट (द्रुमाश्म)",
        "केन्द्रक (Nucleus)",
        "कोशिकाकाय (Cell Body)",
        "एक्सॉन (तंत्रिकाक्ष)"
      ],
      "options_en": [
        "Dendrite",
        "Nucleus",
        "Cell Body (Cyton)",
        "Axon"
      ]
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000029-0006-4000-8000-000000000005', 'bseb-9-sci', 'bseb-9-sci-ch6', 'Xylem Phloem Function', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB Class 9',
    'जाइलम और फ्लोएम के संवहन कार्य का सटीक वाक्य क्रमबद्ध करें:',
    'Arrange the tokens in exact order to state the transport roles of Xylem and Phloem:',
    NULL, NULL,
    'जाइलम जल व खनिजों का तथा फ्लोएम भोजन का परिवहन करता है।', 'Xylem transports water and minerals while phloem transports food.',
    'सही कथन: "Xylem transports water and minerals while phloem transports food in plants"।', 'Exact statement: "Xylem transports water and minerals while phloem transports food in plants".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "जाइलम व फ्लोएम के कार्य का वाक्य बनाएँ",
  "prompt_en": "Build the statement on Xylem and Phloem transport",
  "grammar_formula": "Xylem (water and minerals) + while + Phloem (food in plants)",
  "tokens": [
    "Xylem",
    "transports",
    "water",
    "and",
    "minerals",
    "while",
    "phloem",
    "transports",
    "food",
    "in",
    "plants"
  ],
  "distractors": [
    "oxygen",
    "blood",
    "animals"
  ],
  "correct_sentence": "Xylem transports water and minerals while phloem transports food in plants",
  "pronunciation_hi": "जाइलम ट्रांसपोर्ट्स वाटर एंड मिनरल्स व्हाइल फ्लोएम ट्रांसपोर्ट्स फूड इन प्लांट्स"
}$json$::jsonb,
    true
  ),
  (
    '10000029-0006-4000-8000-000000000006', 'bseb-9-sci', 'bseb-9-sci-ch6', 'Plant Flexibility & Hardness Lab', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB Class 9',
    'तेज आँधी में लताओं व बाँस की टहनियों के बिना टूटे मुड़ने का कारण कौन-सा सरल स्थायी ऊतक है?',
    'Which simple permanent tissue allows climbers and bamboo twigs to bend in strong winds without snapping?',
    NULL, NULL,
    'इसकी जीवित कोशिकाओं के कोनों पर अनियमित मोटाई होती है जो लचीलापन प्रदान करती है।', 'Its living cells have irregularly thickened corners providing mechanical flexibility.',
    'कॉलेन्काइमा (Collenchyma) पौधों के विभिन्न भागों (पत्ती, तना, प्रतान) को बिना टूटे लचीलापन प्रदान करता है।', 'Collenchyma provides flexibility allowing tendrils and stems to bend easily without breaking.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "PROMPT_BUILDER",
  "scene_title_hi": "बिहार आँधी — पादप यांत्रिक ऊतक प्रयोगशाला",
  "scene_title_en": "Bihar Storm — Plant Mechanical Tissue Lab",
  "prompt_hi": "तेज आँधी में बगीचे की लौकी की बेल और बाँस की हरी टहनियाँ पूरी तरह झुक गईं पर टूटीं नहीं। यह लचीलापन किस ऊतक के कारण मिला?",
  "prompt_en": "During a gusty storm, bottle-gourd tendrils and green bamboo branches bent deeply without snapping. Which plant tissue provided this flexibility?",
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "स्क्लेरेन्काइमा (मृत लिग्निनयुक्त कठोर ऊतक)",
      "label_en": "Sclerenchyma (dead rigid lignified tissue)"
    },
    {
      "id": "c2",
      "icon": "PenTool",
      "label_hi": "कॉलेन्काइमा (कोनों पर मोटी जीवित लचीली कोशिकाएँ)",
      "label_en": "Collenchyma (living cells thickened at corners for flexibility)"
    },
    {
      "id": "c3",
      "icon": "Search",
      "label_hi": "एरेन्काइमा (वायु गुहिकाओं वाला तैरने का ऊतक)",
      "label_en": "Aerenchyma (air-filled buoyancy tissue)"
    },
    {
      "id": "c4",
      "icon": "Sparkles",
      "label_hi": "कॉर्क (सुबेरिनयुक्त बाहरी मृत छाल)",
      "label_en": "Cork (dead suberised outer bark)"
    }
  ],
  "correct_choice_id": "c2"
}$json$::jsonb,
    true
  ),
  (
    '10000029-0006-4000-8000-000000000007', 'bseb-9-sci', 'bseb-9-sci-ch6', 'Coconut Husk Tissue', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'नारियल का कठोर रेशेदार छिलका किस पादप ऊतक से बना होता है?',
    'The tough fibrous husk of a coconut is made of which plant tissue?',
    $json$[{"key":"A","text_hi":"स्क्लेरेन्काइमा (Sclerenchyma)","text_en":"Sclerenchyma"},{"key":"B","text_hi":"पैरेन्काइमा (Parenchyma)","text_en":"Parenchyma"},{"key":"C","text_hi":"कॉलेन्काइमा (Collenchyma)","text_en":"Collenchyma"},{"key":"D","text_hi":"विभज्योतक (Meristem)","text_en":"Meristematic tissue"}]$json$::jsonb, 'A',
    'इसकी मृत कोशिकाओं की भित्ति लिग्निन से अत्यधिक मोटी होती है।', 'Its dead cells have heavily lignified walls.',
    'नारियल का छिलका मृत व लिग्निनयुक्त स्क्लेरेन्काइमा रेशों से बना होता है।', 'Coconut husk is composed of dead, lignified sclerenchyma fibres.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0006-4000-8000-000000000008', 'bseb-9-sci', 'bseb-9-sci-ch6', 'Stem Girth Meristem', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'पौधे के तने अथवा जड़ की मोटाई (परिधि) किस विभज्योतक के कारण बढ़ती है?',
    'The girth (thickness) of a stem or root increases due to:',
    $json$[{"key":"A","text_hi":"शीर्षस्थ विभज्योतक","text_en":"Apical meristem"},{"key":"B","text_hi":"पार्श्व विभज्योतक (कैम्बियम)","text_en":"Lateral meristem (Cambium)"},{"key":"C","text_hi":"अंतर्विष्ट विभज्योतक","text_en":"Intercalary meristem"},{"key":"D","text_hi":"पैरेन्काइमा","text_en":"Parenchyma"}]$json$::jsonb, 'B',
    'शीर्षस्थ लंबाई बढ़ाता है; पार्श्व (किनारों पर) चौड़ाई बढ़ाता है।', 'Apical increases length; lateral increases width.',
    'पार्श्व विभज्योतक (कैम्बियम) तने और जड़ की परिधि (मोटाई) बढ़ाता है।', 'Lateral meristem (cambium) causes increase in stem and root girth.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0006-4000-8000-000000000009', 'bseb-9-sci', 'bseb-9-sci-ch6', 'Bone to Bone Link', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'दो अस्थियों को आपस में जोड़ने वाले लचीले संयोजी ऊतक को क्या कहते हैं?',
    'The elastic connective tissue that connects one bone to another bone is called:',
    $json$[{"key":"A","text_hi":"कंडरा (Tendon)","text_en":"Tendon"},{"key":"B","text_hi":"उपास्थि (Cartilage)","text_en":"Cartilage"},{"key":"C","text_hi":"स्नायु (Ligament)","text_en":"Ligament"},{"key":"D","text_hi":"वसामय ऊतक","text_en":"Adipose tissue"}]$json$::jsonb, 'C',
    'कोड B-L-B याद करें।', 'Recall the code B-L-B.',
    'स्नायु (Ligament) दो अस्थियों को आपस में जोड़ता है, जबकि कंडरा (Tendon) पेशी को अस्थि से जोड़ता है।', 'Ligament joins bone to bone, whereas tendon joins muscle to bone.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0006-4000-8000-000000000010', 'bseb-9-sci', 'bseb-9-sci-ch6', 'Phloem Dead Element', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    'फ्लोएम के चारों संघटकों में से कौन-सा घटक **मृत** कोशिकाओं का बना होता है?',
    'Which among the four components of phloem consists of **dead** cells?',
    $json$[{"key":"A","text_hi":"चालनी नलिका (Sieve tube)","text_en":"Sieve tube"},{"key":"B","text_hi":"साथी कोशिका (Companion cell)","text_en":"Companion cell"},{"key":"C","text_hi":"फ्लोएम पैरेन्काइमा","text_en":"Phloem parenchyma"},{"key":"D","text_hi":"फ्लोएम रेशे (Phloem fibres)","text_en":"Phloem fibres"}]$json$::jsonb, 'D',
    'फ्लोएम में तीन घटक जीवित और केवल रेशे वाला घटक मृत है।', 'Three phloem components are living; only the fibrous one is dead.',
    'फ्लोएम रेशे (Phloem fibres) को छोड़कर फ्लोएम के अन्य सभी तत्व जीवित होते हैं।', 'Except for phloem fibres, all other phloem elements are living cells.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0006-4000-8000-000000000011', 'bseb-9-sci', 'bseb-9-sci-ch6', 'Cork Chemical Suberin', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    'वृक्ष की छाल (कॉर्क) की कोशिकाओं की भित्ति पर कौन-सा रसायन इसे हवा व पानी के लिए अभेद्य बनाता है?',
    'Which chemical in the walls of cork (bark) cells makes them impervious to gases and water?',
    $json$[{"key":"A","text_hi":"सुबेरिन (Suberin)","text_en":"Suberin"},{"key":"B","text_hi":"क्लोरोफिल","text_en":"Chlorophyll"},{"key":"C","text_hi":"स्टार्च","text_en":"Starch"},{"key":"D","text_hi":"हीमोग्लोबिन","text_en":"Haemoglobin"}]$json$::jsonb, 'A',
    'यह कॉर्क की मृत कोशिकाओं में पाया जाने वाला जलरोधी पदार्थ है।', 'It is the waterproofing substance specific to cork walls.',
    'कॉर्क की भित्तियों में सुबेरिन (Suberin) होता है जो इसे गैस व जल के लिए अभेद्य बनाता है।', 'Suberin in cork cell walls makes tree bark impervious to water and gases.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0006-4000-8000-000000000012', 'bseb-9-sci', 'bseb-9-sci-ch6', 'Cardiac Muscle Trait', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    'हृदयक पेशी (Cardiac muscle) की सही पहचान निम्नलिखित में से कौन-सी है?',
    'Which set of traits accurately describes Cardiac muscle?',
    $json$[{"key":"A","text_hi":"अशाखित, बहुकेन्द्रकीय व ऐच्छिक","text_en":"Unbranched, multinucleate & voluntary"},{"key":"B","text_hi":"बेलनाकार, शाखित, एककेन्द्रकीय व अनैच्छिक","text_en":"Cylindrical, branched, uninucleate & involuntary"},{"key":"C","text_hi":"तर्कुरूपी (नुकीली), अशाखित व ऐच्छिक","text_en":"Spindle-shaped, unbranched & voluntary"},{"key":"D","text_hi":"चपटी, मृत व बहुकेन्द्रकीय","text_en":"Flat, dead & multinucleate"}]$json$::jsonb, 'B',
    'हृदय की पेशियाँ आपस में शाखाओं से जुड़ी होती हैं और हमारी इच्छा के बिना धड़कती हैं।', 'Heart muscle fibres branch to interconnect and beat involuntarily.',
    'हृदयक पेशी की कोशिकाएँ बेलनाकार, शाखित, एककेन्द्रकीय व अनैच्छिक होती हैं।', 'Cardiac muscle cells are cylindrical, branched, uninucleate, and involuntary.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0006-4000-8000-000000000013', 'bseb-9-sci', 'bseb-9-sci-ch6', 'Mouth Lining Epithelium', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'हमारे मुँह के भीतरी अस्तर और रक्त वाहिनियों के अस्तर का निर्माण किस ऊतक से होता है?',
    'The inner lining of our mouth and blood vessels is formed by:',
    $json$[{"key":"A","text_hi":"घनाकार एपिथीलियम","text_en":"Cuboidal epithelium"},{"key":"B","text_hi":"पक्ष्माभी स्तंभाकार एपिथीलियम","text_en":"Ciliated columnar epithelium"},{"key":"C","text_hi":"सरल शल्की एपिथीलियम (Simple squamous)","text_en":"Simple squamous epithelium"},{"key":"D","text_hi":"वसामय ऊतक","text_en":"Adipose tissue"}]$json$::jsonb, 'C',
    'इसकी कोशिकाएँ फर्श की पतली टाइलों जैसी चपटी होती हैं।', 'Its cells are extremely thin and flat like floor tiles.',
    'सरल शल्की एपिथीलियम मुँह के भीतरी अस्तर, ग्रासनली, रक्त वाहिनियों व फेफड़ों की कूपिकाओं का निर्माण करता है।', 'Simple squamous epithelium forms the delicate lining of mouth, oesophagus, blood vessels, and lung alveoli.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0006-4000-8000-000000000014', 'bseb-9-sci', 'bseb-9-sci-ch6', 'Xylem Living Element', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'जाइलम ऊतक के चारों घटकों में से एकमात्र **जीवित** कोशिका कौन-सी है?',
    'Which single component among the four xylem elements is **living**?',
    $json$[{"key":"A","text_hi":"वाहिनिका (Tracheid)","text_en":"Tracheid"},{"key":"B","text_hi":"वाहिका (Vessel)","text_en":"Vessel"},{"key":"C","text_hi":"जाइलम फाइबर","text_en":"Xylem fibre"},{"key":"D","text_hi":"जाइलम पैरेन्काइमा","text_en":"Xylem parenchyma"}]$json$::jsonb, 'D',
    'यह भोजन का संग्रहण करता है और जीवित कोशिकाद्रव्य रखता है।', 'It stores food and retains living cytoplasm.',
    'जाइलम पैरेन्काइमा ही जाइलम का एकमात्र जीवित संघटक है।', 'Xylem parenchyma is the sole living element of xylem.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0006-4000-8000-000000000015', 'bseb-9-sci', 'bseb-9-sci-ch6', 'Muscle to Bone Link', 'EXAM_ONLY', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'मनुष्य के शरीर में मांसपेशियों को अस्थियों से जोड़ने वाला ऊतक कौन-सा है?',
    'Which connective tissue attaches muscles to bones in humans?',
    $json$[{"key":"A","text_hi":"कंडरा (Tendon)","text_en":"Tendon"},{"key":"B","text_hi":"स्नायु (Ligament)","text_en":"Ligament"},{"key":"C","text_hi":"एरिओलर ऊतक","text_en":"Areolar tissue"},{"key":"D","text_hi":"उपास्थि (Cartilage)","text_en":"Cartilage"}]$json$::jsonb, 'A',
    'कोड M-T-B याद करें।', 'Recall code M-T-B.',
    'कंडरा (Tendon) मजबूत रेशेदार संयोजी ऊतक है जो पेशियों को अस्थि से जोड़ता है।', 'Tendon is the fibrous connective tissue that joins muscles to bones.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0006-4000-8000-000000000016', 'bseb-9-sci', 'bseb-9-sci-ch6', 'Fluid Connective Tissue', 'EXAM_ONLY', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'तरल आधात्री (Fluid Matrix) वाला संयोजी ऊतक कौन-सा है?',
    'Which connective tissue possesses a fluid matrix?',
    $json$[{"key":"A","text_hi":"अस्थि","text_en":"Bone"},{"key":"B","text_hi":"रक्त (Blood)","text_en":"Blood"},{"key":"C","text_hi":"उपास्थि","text_en":"Cartilage"},{"key":"D","text_hi":"स्नायु","text_en":"Ligament"}]$json$::jsonb, 'B',
    'इसकी तरल आधात्री को प्लाज्मा कहते हैं।', 'Its fluid matrix is called plasma.',
    'रक्त एक तरल संयोजी ऊतक है जिसकी प्लाज्मा आधात्री में RBC, WBC व प्लेटलेट्स तैरते हैं।', 'Blood is a fluid connective tissue containing RBCs, WBCs, and platelets suspended in liquid plasma.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0006-4000-8000-000000000017', 'bseb-9-sci', 'bseb-9-sci-ch6', 'Aquatic Plant Buoyancy', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Class 9',
    'जलीय पौधों (जैसे कमल व जलकुंभी) को पानी पर तैरने में कौन-सा ऊतक सहायता करता है?',
    'Which specialised tissue helps aquatic plants like lotus and water hyacinth float?',
    $json$[{"key":"A","text_hi":"स्क्लेरेन्काइमा","text_en":"Sclerenchyma"},{"key":"B","text_hi":"क्लोरेन्काइमा","text_en":"Chlorenchyma"},{"key":"C","text_hi":"एरेन्काइमा (Aerenchyma)","text_en":"Aerenchyma"},{"key":"D","text_hi":"कॉलेन्काइमा","text_en":"Collenchyma"}]$json$::jsonb, 'C',
    'इसके नाम में "Air" (वायु) छिपा है।', 'Its name literally contains "Air".',
    'एरेन्काइमा में बड़ी वायु गुहिकाएँ होती हैं जो जलीय पौधों को उत्प्लावन बल (तैरने की क्षमता) देती हैं।', 'Aerenchyma contains large air cavities giving buoyancy to aquatic plants.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0006-4000-8000-000000000018', 'bseb-9-sci', 'bseb-9-sci-ch6', 'Fat Storing Tissue', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'त्वचा के नीचे और आंतरिक अंगों के बीच वसा का संचयन कर ऊष्मीय कुचालक का कार्य कौन-सा ऊतक करता है?',
    'Which connective tissue stores fat below the skin and acts as a thermal insulator?',
    $json$[{"key":"A","text_hi":"एरिओलर ऊतक","text_en":"Areolar tissue"},{"key":"B","text_hi":"कंडरा","text_en":"Tendon"},{"key":"C","text_hi":"उपास्थि","text_en":"Cartilage"},{"key":"D","text_hi":"वसामय ऊतक (Adipose tissue)","text_en":"Adipose tissue"}]$json$::jsonb, 'D',
    'इसकी कोशिकाएँ वसा की गोलिकाओं से भरी होती हैं।', 'Its cells are filled with fat globules.',
    'वसामय ऊतक (Adipose tissue) वसा का संचय कर शरीर को ठंड से बचाने हेतु ऊष्मीय कुचालक का कार्य करता है।', 'Adipose tissue stores fat globules and acts as an effective heat insulator.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0006-4000-8000-000000000019', 'bseb-9-sci', 'bseb-9-sci-ch6', 'Stomata Functions', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB Class 9',
    'रंध्र (Stomata) क्या हैं? पौधों में रंध्र के दो मुख्य कार्य लिखें।',
    'What are stomata? State two main functions of stomata in plants.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    '1. **परिभाषा:** पत्ती की एपिडर्मिस पर उपस्थित सूक्ष्म छिद्र, जो दो वृक्काकार रक्षी कोशिकाओं (Guard Cells) से घिरे होते हैं, रंध्र कहलाते हैं।
2. **दो मुख्य कार्य:** (क) प्रकाश संश्लेषण व श्वसन के लिए वायुमंडल से $CO_2$ व $O_2$ गैसों का आदान-प्रदान। (ख) वाष्पोत्सर्जन (Transpiration) द्वारा अतिरिक्त जल का वाष्प रूप में निष्कासन, जिससे जड़ों से जल ऊपर खिंचता है।', '1. **Definition:** Tiny pores present in the epidermis of leaves, each guarded by two kidney-shaped guard cells, are called stomata.
2. **Two Main Functions:** (a) Exchange of gases ($CO_2$ and $O_2$) with the atmosphere for photosynthesis and respiration. (b) Transpiration — loss of water vapour, which creates suction pull for upward water transport.',
    $json$[{"cue_hi":"पत्ती एपिडर्मिस + 2 वृक्काकार रक्षी कोशिकाएँ","cue_en":"Leaf epidermis + 2 kidney-shaped guard cells"},{"cue_hi":"2 कार्य: गैस विनिमय (CO₂/O₂) तथा वाष्पोत्सर्जन","cue_en":"2 roles: Gas exchange (CO₂/O₂) and Transpiration"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"रंध्र व रक्षी कोशिकाओं की सटीक परिभाषा","criterion_en":"Accurate definition of stomata and guard cells"},{"step_no":2,"marks":1,"criterion_hi":"गैस विनिमय व वाष्पोत्सर्जन दोनों कार्यों का स्पष्ट उल्लेख","criterion_en":"Clear statement of both gas exchange and transpiration"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0006-4000-8000-000000000020', 'bseb-9-sci', 'bseb-9-sci-ch6', 'Three Muscular Tissues & Neuron', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB Class 9',
    '(क) रेखित, चिकनी और हृदयक पेशी ऊतक में 4 मुख्य अंतर लिखें। (ख) तंत्रिका कोशिका (न्यूरॉन) के तीन प्रमुख भागों के कार्य स्पष्ट करें।',
    '(a) Write 4 major differences among striated, smooth, and cardiac muscular tissues. (b) Explain the roles of the three main parts of a neuron.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    '### (क) तीनों पेशीय ऊतकों में 4 प्रमुख अंतर
1. **नियंत्रण:** रेखित पेशियाँ **ऐच्छिक** होती हैं; चिकनी व हृदयक पेशियाँ **अनैच्छिक** होती हैं।
2. **आकार:** रेखित बेलनाकार व अशाखित; चिकनी नुकीले सिरों वाली तर्कुरूपी; हृदयक बेलनाकार व **शाखित**।
3. **केन्द्रक व धारियाँ:** रेखित बहुकेन्द्रकीय व गहरी-हल्की धारियों वाली; चिकनी एककेन्द्रकीय व धारिरहित; हृदयक एककेन्द्रकीय व हल्की धारियों वाली।
4. **स्थान:** रेखित हाथ-पैर (कंकाल) में; चिकनी आहारनाल, परितारिका व श्वसनी में; हृदयक केवल हृदय की भित्ति में (आजीवन बिना थके धड़कती है)।

### (ख) न्यूरॉन के तीन मुख्य भाग
1. **डेंड्राइट (द्रुमाश्म):** छोटी शाखित प्रवर्ध जो संवेदी अंगों या अन्य न्यूरॉन से उद्दीपन ग्रहण करती हैं।
2. **कोशिकाकाय (Cyton):** केन्द्रक व कोशिकाद्रव्य युक्त मुख्य भाग जो संदेश को विद्युत आवेग में बदलता है।
3. **एक्सॉन (तंत्रिकाक्ष):** लंबा तंतु जो विद्युत आवेग को कोशिकाकाय से अगले न्यूरॉन या पेशी तक पहुँचाता है।', '### (a) 4 Major Differences Among the Three Muscular Tissues
1. **Control:** Striated muscles are **voluntary**; smooth and cardiac muscles are **involuntary**.
2. **Shape:** Striated are cylindrical and unbranched; smooth are spindle-shaped with pointed ends; cardiac are cylindrical and **branched**.
3. **Nuclei & Striations:** Striated are multinucleate with distinct bands; smooth are uninucleate without bands; cardiac are uninucleate with faint bands.
4. **Location:** Striated on limbs/skeleton; smooth in alimentary canal, iris, bronchi; cardiac strictly in the heart wall (beats tirelessly for life).

### (b) Three Main Parts of a Neuron
1. **Dendrites:** Short branched fibres receiving incoming stimuli.
2. **Cell Body (Cyton):** Core containing nucleus and cytoplasm that integrates impulses.
3. **Axon:** Single long conducting fibre transmitting electrical impulses to the next neuron or effector muscle.',
    $json$[{"cue_hi":"पेशी तुलना: नियंत्रण, आकार, केन्द्रक/धारियाँ, स्थान","cue_en":"Muscles: Control, Shape, Nuclei/Striations, Location"},{"cue_hi":"न्यूरॉन पथ: डेंड्राइट → कोशिकाकाय → एक्सॉन","cue_en":"Neuron path: Dendrite → Cyton → Axon"},{"cue_hi":"हृदयक पेशी: शाखित, एककेन्द्रकीय, आजीवन लयबद्ध संकुचन","cue_en":"Cardiac: Branched, uninucleate, lifelong rhythmic beating"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1.5,"criterion_hi":"तीनों पेशियों के नियंत्रण व आकार का सटीक अंतर","criterion_en":"Accurate comparison of control and cell shape"},{"step_no":2,"marks":1.5,"criterion_hi":"केन्द्रक, धारियों व शारीरिक स्थान का सटीक अंतर","criterion_en":"Accurate comparison of nuclei, striations, and body location"},{"step_no":3,"marks":1,"criterion_hi":"डेंड्राइट व कोशिकाकाय के कार्य","criterion_en":"Functions of dendrites and cell body"},{"step_no":4,"marks":1,"criterion_hi":"एक्सॉन का कार्य व आवेग संचरण दिशा","criterion_en":"Function of axon and impulse direction"}]$json$::jsonb,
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
-- CHAPTER 13: BSEB-9-SCI-CH13 — Diversity in Living Organisms
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-9-sci-ch13',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: जीवों में विविधता",
  "title_en": "30-Second Mindmap: Diversity in Living Organisms",
  "read_time_seconds": 30,
  "central_node": {
    "id": "sci9-13-root",
    "label_hi": "जीवों में विविधता",
    "label_en": "Diversity in Living Organisms",
    "subtitle_hi": "5 जगत वर्गीकरण (व्हिटेकर) · द्विनाम पद्धति (लीनियस)",
    "subtitle_en": "5-Kingdom System (Whittaker) · Binomial Nomenclature (Linnaeus)"
  },
  "branches": [
    {
      "id": "sci9-13-b1",
      "label_hi": "1. व्हिटेकर 5 जगत व द्विनाम पद्धति",
      "label_en": "1. Whittaker 5 Kingdoms & Naming",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "sci9-13-b1-1",
          "label_hi": "मोनेरा, प्रोटिस्टा, फंजाई, प्लांटी, एनिमेलिया",
          "label_en": "Monera, Protista, Fungi, Plantae, Animalia",
          "detail_hi": "कोशिका प्रकार, संगठन व पोषण के आधार पर 5 जगत।",
          "detail_en": "5 kingdoms based on cell structure, body organisation & nutrition."
        },
        {
          "id": "sci9-13-b1-2",
          "label_hi": "द्विनाम पद्धति (कैरोलस लीनियस)",
          "label_en": "Binomial Nomenclature (Linnaeus)",
          "detail_hi": "वंश (Capital) + जाति (small); जैसे Homo sapiens, Mangifera indica।",
          "detail_en": "Genus (Capital) + species (small); e.g., Homo sapiens, Mangifera indica."
        }
      ]
    },
    {
      "id": "sci9-13-b2",
      "label_hi": "2. पादप जगत के 5 प्रभाग",
      "label_en": "2. Five Divisions of Plantae",
      "color": "#059669",
      "children": [
        {
          "id": "sci9-13-b2-1",
          "label_hi": "क्रिप्टोगैम (बीजरहित पौधे)",
          "label_en": "Cryptogams (Seedless Plants)",
          "detail_hi": "थैलोफाइटा (शैवाल), ब्रायोफाइटा (पादप उभयचर — मॉस), टेरिडोफाइटा (फर्न — प्रथम संवहन)।",
          "detail_en": "Thallophyta (algae), Bryophyta (plant amphibians — moss), Pteridophyta (ferns)."
        },
        {
          "id": "sci9-13-b2-2",
          "label_hi": "फैनरोगैम (बीजधारी पौधे)",
          "label_en": "Phanerogams (Seed Plants)",
          "detail_hi": "जिम्नोस्पर्म (नग्न बीज: पाइनस, साइकस) व एंजियोस्पर्म (आवृत बीज: एकबीजपत्री व द्विबीजपत्री)।",
          "detail_en": "Gymnosperms (naked seeds: Pinus) & Angiosperms (covered seeds: monocot/dicot)."
        }
      ]
    },
    {
      "id": "sci9-13-b3",
      "label_hi": "3. अकशेरुकी जन्तु संघ (Non-Chordates)",
      "label_en": "3. Non-Chordate Animal Phyla",
      "color": "#D97706",
      "children": [
        {
          "id": "sci9-13-b3-1",
          "label_hi": "पोरीफेरा से एनेलिडा",
          "label_en": "Porifera to Annelida",
          "detail_hi": "स्पंज (छिद्र), हाइड्रा, फीताकृमि, एस्केरिस, केंचुआ (खंडयुक्त देहगुहा)।",
          "detail_en": "Sponge (pores), Hydra, tapeworm, Ascaris, earthworm (segmented)."
        },
        {
          "id": "sci9-13-b3-2",
          "label_hi": "आर्थ्रोपोडा, मोलस्का, इकाइनोडर्मेटा",
          "label_en": "Arthropoda, Mollusca, Echinodermata",
          "detail_hi": "आर्थ्रोपोडा सबसे बड़ा संघ (जुड़े पैर); स्टारफिश काँटेदार त्वचा।",
          "detail_en": "Arthropoda largest phylum (jointed legs); starfish spiny-skinned."
        }
      ]
    },
    {
      "id": "sci9-13-b4",
      "label_hi": "4. कशेरुकी के 5 वर्ग (Vertebrata)",
      "label_en": "4. Five Vertebrate Classes",
      "color": "#7C3AED",
      "children": [
        {
          "id": "sci9-13-b4-1",
          "label_hi": "मत्स्य, उभयचर व सरीसृप (शीत रक्तीय)",
          "label_en": "Pisces, Amphibia & Reptilia (Cold-blooded)",
          "detail_hi": "हृदय कक्ष: मत्स्य (2), उभयचर (3), सरीसृप (3 — अपवाद मगरमच्छ में 4!)।",
          "detail_en": "Heart chambers: Pisces (2), Amphibia (3), Reptilia (3 — Crocodile 4!)."
        },
        {
          "id": "sci9-13-b4-2",
          "label_hi": "पक्षी व स्तनपाई (समतापी / 4-कक्ष)",
          "label_en": "Aves & Mammalia (Warm-blooded / 4-chamber)",
          "detail_hi": "पक्षी (पंख, खोखली हड्डियाँ); स्तनपाई (स्तन ग्रंथियाँ, बाल — गंगा डॉल्फिन व चमगादड़ भी!)।",
          "detail_en": "Aves (feathers, hollow bones); Mammalia (mammary glands — Gangetic dolphin & bat!)."
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "sci9-13-sec1-five-kingdoms",
    "order": 1,
    "heading_hi": "1. वर्गीकरण का आधार, व्हिटेकर का 5 जगत वर्गीकरण और द्विनाम पद्धति",
    "heading_en": "1. Basis of Classification, Whittaker’s 5 Kingdoms & Binomial Nomenclature",
    "analogy_hi": "जैसे बिहार के किसी बड़े पुस्तकालय में हजारों किताबों को विषय, कक्षा और लेखक के अनुसार अलमारियों में सजाया जाता है ताकि कोई भी किताब तुरंत मिल जाए, ठीक वैसे ही पृथ्वी के लाखों जीवों का व्यवस्थित अध्ययन करने के लिए **रॉबर्ट व्हिटेकर (1969)** ने **5 जगत वर्गीकरण** बनाया!",
    "analogy_en": "Just as a large library organises thousands of books by subject, grade, and author so any title is found in seconds, **Robert Whittaker (1969)** organised millions of Earth’s organisms into the **Five-Kingdom Classification**!",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "रॉबर्ट व्हिटेकर का 5 जगत वर्गीकरण वृक्ष (1969)",
      "title_en": "Robert Whittaker’s 5-Kingdom Classification Tree (1969)",
      "caption_hi": "कोशिका की प्रकृति (प्रोकैरियोट/यूकैरियोट), कोशिकीय संख्या और पोषण विधि के आधार पर 5 जगत।",
      "caption_en": "5 kingdoms branched by cell type (prokaryote/eukaryote), cellularity, and mode of nutrition.",
      "viewBox": "0 0 600 270",
      "elements": [
        {
          "kind": "rect",
          "x": 220,
          "y": 12,
          "width": 160,
          "height": 34,
          "rx": 8,
          "fill": "#F1F5F9",
          "stroke": "#0F172A",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 300,
          "y": 34,
          "text_hi": "सभी सजीव (Organisms)",
          "text_en": "All Living Organisms",
          "fill": "#0F172A",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "arrow",
          "x1": 250,
          "y1": 46,
          "x2": 95,
          "y2": 88,
          "stroke": "#1E3A8A",
          "strokeWidth": 2
        },
        {
          "kind": "arrow",
          "x1": 350,
          "y1": 46,
          "x2": 390,
          "y2": 84,
          "stroke": "#059669",
          "strokeWidth": 2
        },
        {
          "kind": "rect",
          "x": 20,
          "y": 92,
          "width": 145,
          "height": 52,
          "rx": 8,
          "fill": "#EFF6FF",
          "stroke": "#1E3A8A",
          "strokeWidth": 2.2
        },
        {
          "kind": "label",
          "x": 92,
          "y": 114,
          "text_hi": "1. मोनेरा (Monera)",
          "text_en": "1. Monera",
          "fill": "#1E3A8A",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 92,
          "y": 133,
          "text_hi": "प्रोकैरियोटिक (जीवाणु)",
          "text_en": "Prokaryotic (Bacteria)",
          "fill": "#1E3A8A",
          "fontSize": 10,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 295,
          "y": 88,
          "width": 190,
          "height": 34,
          "rx": 8,
          "fill": "#ECFDF5",
          "stroke": "#059669",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 390,
          "y": 110,
          "text_hi": "यूकैरियोटिक (Eukaryotes)",
          "text_en": "Eukaryotes",
          "fill": "#065F46",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "arrow",
          "x1": 325,
          "y1": 122,
          "x2": 195,
          "y2": 184,
          "stroke": "#059669",
          "strokeWidth": 1.8
        },
        {
          "kind": "arrow",
          "x1": 365,
          "y1": 122,
          "x2": 305,
          "y2": 184,
          "stroke": "#D97706",
          "strokeWidth": 1.8
        },
        {
          "kind": "arrow",
          "x1": 415,
          "y1": 122,
          "x2": 415,
          "y2": 184,
          "stroke": "#15803D",
          "strokeWidth": 1.8
        },
        {
          "kind": "arrow",
          "x1": 455,
          "y1": 122,
          "x2": 525,
          "y2": 184,
          "stroke": "#7C3AED",
          "strokeWidth": 1.8
        },
        {
          "kind": "rect",
          "x": 132,
          "y": 188,
          "width": 108,
          "height": 62,
          "rx": 8,
          "fill": "#DCFCE7",
          "stroke": "#059669",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 186,
          "y": 212,
          "text_hi": "2. प्रोटिस्टा",
          "text_en": "2. Protista",
          "fill": "#065F46",
          "fontSize": 11,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 186,
          "y": 232,
          "text_hi": "एककोशिकीय (अमीबा)",
          "text_en": "Unicellular (Amoeba)",
          "fill": "#065F46",
          "fontSize": 9,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 248,
          "y": 188,
          "width": 108,
          "height": 62,
          "rx": 8,
          "fill": "#FEF3C7",
          "stroke": "#D97706",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 302,
          "y": 212,
          "text_hi": "3. फंजाई (कवक)",
          "text_en": "3. Fungi",
          "fill": "#B45309",
          "fontSize": 11,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 302,
          "y": 232,
          "text_hi": "मृतजीवी · काइटिन भित्ति",
          "text_en": "Saprophyte · Chitin",
          "fill": "#B45309",
          "fontSize": 9,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 364,
          "y": 188,
          "width": 108,
          "height": 62,
          "rx": 8,
          "fill": "#BBF7D0",
          "stroke": "#15803D",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 418,
          "y": 212,
          "text_hi": "4. प्लांटी (पादप)",
          "text_en": "4. Plantae",
          "fill": "#166534",
          "fontSize": 11,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 418,
          "y": 232,
          "text_hi": "स्वपोषी · सेलुलोस भित्ति",
          "text_en": "Autotroph · Cellulose",
          "fill": "#166534",
          "fontSize": 9,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 480,
          "y": 188,
          "width": 108,
          "height": 62,
          "rx": 8,
          "fill": "#EDE9FE",
          "stroke": "#7C3AED",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 534,
          "y": 212,
          "text_hi": "5. एनिमेलिया",
          "text_en": "5. Animalia",
          "fill": "#5B21B6",
          "fontSize": 11,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 534,
          "y": 232,
          "text_hi": "विषमपोषी · भित्तिरहित",
          "text_en": "Heterotroph · No wall",
          "fill": "#5B21B6",
          "fontSize": 9,
          "anchor": "middle"
        }
      ]
    },
    "concept_md_hi": "### वर्गीकरण और जैव विकास (चार्ल्स डार्विन, 1859)\n- चार्ल्स डार्विन ने अपनी पुस्तक *\"The Origin of Species\"* (1859) में जैव विकास की अवधारणा दी। वर्गीकरण सीधे जैव विकास से जुड़ा है — प्राचीन (आदिम) जीवों की शारीरिक संरचना सरल और नए (उन्नत) जीवों की जटिल होती है।\n- **वर्गिकी का पदानुक्रम (बड़े से छोटे क्रम में):** **जगत (Kingdom) → संघ/प्रभाग (Phylum/Division) → वर्ग (Class) → गण (Order) → कुल (Family) → वंश (Genus) → जाति (Species)**। वर्गीकरण की मूल इकाई **जाति (Species)** है।\n\n### व्हिटेकर के 5 जगत के प्रमुख लक्षण\n1. **मोनेरा (Monera):** एककोशिकीय प्रोकैरियोटिक (केन्द्रक झिल्ली अनुपस्थित) — जीवाणु (Bacteria), नील-हरित शैवाल (साइनोबैक्टीरिया), माइकोप्लाज्मा।\n2. **प्रोटिस्टा (Protista):** एककोशिकीय यूकैरियोटिक; गमन हेतु सीलिया (पैरामीशियम), फ्लैजेला (युग्लीना) या कूटपाद (अमीबा) — डाइएटम, प्रोटोजोआ।\n3. **फंजाई / कवक (Fungi):** विषमपोषी (मृतजीवी) यूकैरियोटिक; कोशिका भित्ति **काइटिन (Chitin)** नामक जटिल शर्करा से बनी होती है — यीस्ट, मशरूम (एगेरिकस), पेनिसिलियम। **लाइकेन (Lichen)** कवक और नील-हरित शैवाल का **सहजीवी (Symbiotic)** संबंध है।\n4. **प्लांटी (Plantae):** बहुकोशिकीय, सेलुलोस भित्तियुक्त, स्वपोषी (क्लोरोफिल द्वारा प्रकाश संश्लेषण)।\n5. **एनिमेलिया (Animalia):** बहुकोशिकीय, कोशिका भित्तिरहित, विषमपोषी यूकैरियोटिक जीव।\n\n### द्विनाम पद्धति (Binomial Nomenclature — कैरोलस लीनियस)\n- प्रत्येक जीव के वैज्ञानिक नाम के दो भाग होते हैं: पहला **वंश (Genus — पहला अक्षर Capital)** और दूसरा **जाति (Species — छोटा अक्षर)**। छपाई में *इटैलिक* तथा हाथ से लिखने पर अलग-अलग रेखांकित करते हैं — जैसे मनुष्य (*Homo sapiens*), आम (*Mangifera indica*), मेंढक (*Rana tigrina*)।",
    "concept_md_en": "### Classification & Evolution (Charles Darwin, 1859)\n- Charles Darwin introduced biological evolution in *\"The Origin of Species\"* (1859). Classification directly mirrors evolution: older/primitive organisms have simpler designs while newer/advanced ones have complex body designs.\n- **Taxonomic Hierarchy (Broadest to Basic):** **Kingdom → Phylum/Division → Class → Order → Family → Genus → Species**. The basic unit of classification is **Species**.\n\n### Key Features of Whittaker’s 5 Kingdoms\n1. **Monera:** Unicellular prokaryotes (no nuclear membrane) — Bacteria, blue-green algae (cyanobacteria), Mycoplasma.\n2. **Protista:** Unicellular eukaryotes using cilia (*Paramecium*), flagella (*Euglena*), or pseudopodia (*Amoeba*) for locomotion.\n3. **Fungi:** Heterotrophic (saprophytic) eukaryotes with tough **chitin** cell walls — Yeast, Mushroom (*Agaricus*), *Penicillium*. **Lichens** represent a **symbiotic** partnership between fungi and blue-green algae.\n4. **Plantae:** Multicellular autotrophs with cellulose cell walls performing photosynthesis.\n5. **Animalia:** Multicellular heterotrophs lacking cell walls.\n\n### Binomial Nomenclature (Carolus Linnaeus)\n- Every scientific name has two Latinised words: **Genus** (begins with Capital letter) followed by **species** (small letter), italicised in print or underlined separately when handwritten — e.g., Human (*Homo sapiens*), Mango (*Mangifera indica*).",
    "exam_tip_hi": "BSEB OMR के 4 पक्के सवाल: **5 जगत = व्हिटेकर**, **द्विनाम पद्धति = लीनियस**, **कवक कोशिका भित्ति = काइटिन**, **लाइकेन = कवक + शैवाल सहजीवन**।",
    "exam_tip_en": "4 guaranteed BSEB OMR picks: **5 kingdoms = Whittaker**, **Binomial naming = Linnaeus**, **Fungal wall = Chitin**, **Lichen = Fungus + Algae symbiosis**.",
    "glossary_terms": [
      {
        "term_hi": "काइटिन (Chitin)",
        "term_en": "Chitin",
        "pronunciation_hi": "काइटिन",
        "definition_hi": "कवक (फंजाई) की कोशिका भित्ति बनाने वाली कठोर जटिल शर्करा।",
        "definition_en": "Tough complex sugar forming the cell walls of Fungi."
      },
      {
        "term_hi": "लाइकेन (Lichen)",
        "term_en": "Lichen",
        "pronunciation_hi": "लाइकेन",
        "definition_hi": "कवक और नील-हरित शैवाल के बीच परस्पर लाभकारी सहजीवी संबंध।",
        "definition_en": "Mutually beneficial symbiotic association between a fungus and cyanobacteria."
      },
      {
        "term_hi": "द्विनाम पद्धति",
        "term_en": "Binomial Nomenclature",
        "pronunciation_hi": "बाइनोमियल नोमेनक्लेचर",
        "definition_hi": "कैरोलस लीनियस की प्रणाली जिसमें प्रत्येक जीव का नाम वंश और जाति दो शब्दों से बनता है।",
        "definition_en": "Linnaeus’s universal system naming every species with two words: Genus and species."
      }
    ],
    "quick_check": {
      "q_hi": "कवक (Fungi) की कोशिका भित्ति किस पदार्थ की बनी होती है और लाइकेन किन दो जीवों का सहजीवन है?",
      "q_en": "What substance forms fungal cell walls, and which two organisms form a lichen?",
      "answer_hi": "कवक की कोशिका भित्ति काइटिन (Chitin) की बनी होती है; लाइकेन कवक व नील-हरित शैवाल (साइनोबैक्टीरिया) का सहजीवन है।",
      "answer_en": "Fungal cell walls are made of chitin; lichens are a symbiosis of fungi and blue-green algae."
    }
  },
  {
    "id": "sci9-13-sec2-plantae",
    "order": 2,
    "heading_hi": "2. पादप जगत (Plantae) के 5 प्रभाग: थैलोफाइटा से एंजियोस्पर्म तक",
    "heading_en": "2. Five Divisions of Plantae: Thallophyta to Angiosperms",
    "analogy_hi": "बिहार में बरसात के मौसम में तालाब की हरी काई (**थैलोफाइटा — स्पाइरोगाइरा**), भीगी ईंटों की दीवार पर मखमली हरी परत (**ब्रायोफाइटा — मॉस**), बगीचे की सजावटी **फर्न (टेरिडोफाइटा)** और खेतों का **धान-मक्का (एकबीजपत्री एंजियोस्पर्म)** व **चना-आम (द्विबीजपत्री एंजियोस्पर्म)** — पूरा पादप जगत आपके अपने गाँव में ही मौजूद है!",
    "analogy_en": "Pond scum (**Thallophyta — Spirogyra**), velvety moss on damp monsoon walls (**Bryophyta**), garden **ferns (Pteridophyta)**, Bihar’s **paddy/maize (Monocots)**, and **gram/mango (Dicots)** — the entire Plant Kingdom lives right in your village!",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "पादप जगत (Plantae) के 5 प्रभागों का क्रमिक विकास",
      "title_en": "Evolutionary Ladder of the 5 Plantae Divisions",
      "caption_hi": "पहले तीन (क्रिप्टोगैम) बीजरहित हैं; अंतिम दो (फैनरोगैम) बीजधारी पौधे हैं।",
      "caption_en": "First three (Cryptogams) are seedless; last two (Phanerogams) bear seeds.",
      "direction": "LR",
      "steps": [
        {
          "id": "pl1",
          "label_hi": "1. थैलोफाइटा",
          "label_en": "1. Thallophyta",
          "detail_hi": "अविभेदित थैलस (शैवाल: स्पाइरोगाइरा, यूलोथ्रिक्स)",
          "detail_en": "Undifferentiated thallus (Algae: Spirogyra)",
          "accent": "slate"
        },
        {
          "id": "pl2",
          "label_hi": "2. ब्रायोफाइटा",
          "label_en": "2. Bryophyta",
          "detail_hi": "पादप उभयचर · संवहन नहीं (मॉस, मार्केंशिया)",
          "detail_en": "Plant amphibians · No vascular (Moss)",
          "accent": "indigo"
        },
        {
          "id": "pl3",
          "label_hi": "3. टेरिडोफाइटा",
          "label_en": "3. Pteridophyta",
          "detail_hi": "प्रथम संवहन ऊतक · बीजाणु (फर्न, मार्सीलिया)",
          "detail_en": "First vascular tissue · Spores (Fern)",
          "accent": "amber"
        },
        {
          "id": "pl4",
          "label_hi": "4. जिम्नोस्पर्म",
          "label_en": "4. Gymnosperms",
          "detail_hi": "नग्न बीज · सदाबहार (पाइनस, साइकस)",
          "detail_en": "Naked seeds · Evergreen (Pinus, Cycas)",
          "accent": "emerald"
        },
        {
          "id": "pl5",
          "label_hi": "5. एंजियोस्पर्म",
          "label_en": "5. Angiosperms",
          "detail_hi": "पुष्पी पौधे · फल में बीज (एक व द्विबीजपत्री)",
          "detail_en": "Flowering · Seeds in fruit (Monocot/Dicot)",
          "accent": "indigo"
        }
      ],
      "edges": [
        {
          "from": "pl1",
          "to": "pl2",
          "label_hi": "तना-पत्ती जैसी संरचना",
          "label_en": "Stem/leaf-like body"
        },
        {
          "from": "pl2",
          "to": "pl3",
          "label_hi": "जाइलम-फ्लोएम आगमन",
          "label_en": "Vascular tissue appears"
        },
        {
          "from": "pl3",
          "to": "pl4",
          "label_hi": "नग्न बीज निर्माण",
          "label_en": "Naked seeds evolve"
        },
        {
          "from": "pl4",
          "to": "pl5",
          "label_hi": "पुष्प व फल आवरण",
          "label_en": "Flowers & fruit cover"
        }
      ]
    },
    "concept_md_hi": "### पादप जगत के 5 प्रभागों की मुख्य विशेषताएँ\n1. **थैलोफाइटा (Thallophyta):** जड़, तना व पत्ती में विभेदन नहीं (थैलस); मुख्यतः जलीय शैवाल — *स्पाइरोगाइरा, यूलोथ्रिक्स, क्लैडोफोरा, कारा*।\n2. **ब्रायोफाइटा (Bryophyta):** इन्हें **पादप वर्ग का उभयचर (Amphibians of Plant Kingdom)** कहते हैं (निषेचन हेतु जल आवश्यक)। तना व पत्ती जैसी संरचना पर संवहन ऊतक अनुपस्थित — *मॉस (फ्यूनेरिया), मार्केंशिया*।\n3. **टेरिडोफाइटा (Pteridophyta):** वास्तविक जड़, तना व पत्ती तथा **प्रथम संवहन ऊतक (जाइलम-फ्लोएम)** उपस्थित; जनन बीजाणुओं (Spores) से — *मार्सीलिया, फर्न, हॉर्सटेल*। (थैलोफाइटा + ब्रायोफाइटा + टेरिडोफाइटा = **क्रिप्टोगैम**, अप्रत्यक्ष जननांग व बीजरहित।)\n4. **जिम्नोस्पर्म (Gymnosperms — नग्नबीजी):** *Gymno* = नग्न, *Sperma* = बीज। बहुवर्षी, सदाबहार व काष्ठीय वृक्ष — *पाइनस (चीड़), साइकस, देवदार*।\n5. **एंजियोस्पर्म (Angiosperms — आवृतबीजी / पुष्पी पादप):** बीज फल के अंदर बंद रहते हैं। बीजपत्र (Cotyledons) की संख्या से दो वर्ग:\n   - **एकबीजपत्री (Monocots):** 1 बीजपत्र, रेशेदार जड़, समांतर शिराविन्यास — धान, गेहूँ, मक्का, बाँस, प्याज।\n   - **द्विबीजपत्री (Dicots):** 2 बीजपत्र, मूसला जड़, जालिकावत शिराविन्यास — चना, मटर, आम, सरसों, नीम।",
    "concept_md_en": "### Key Characteristics of the 5 Divisions of Plantae\n1. **Thallophyta:** Undifferentiated plant body (thallus); predominantly aquatic algae — *Spirogyra, Ulothrix, Cladophora, Chara*.\n2. **Bryophyta:** Known as **Amphibians of the Plant Kingdom** (need water for fertilisation); stem/leaf-like parts without vascular tissue — *Moss (Funaria), Marchantia*.\n3. **Pteridophyta:** True roots, stem, leaves plus **first vascular tissues (xylem & phloem)**; reproduce by spores — *Marsilea, Fern, Horsetail*. (Together, these 3 seedless groups are **Cryptogams**.)\n4. **Gymnosperms:** *Gymno* = naked, *Sperma* = seed. Perennial, evergreen woody trees bearing naked seeds — *Pinus, Cycas, Deodar*.\n5. **Angiosperms (Flowering Plants):** Seeds enclosed inside fruits. Divided by cotyledons into:\n   - **Monocots:** 1 cotyledon, fibrous roots, parallel venation — paddy, wheat, maize, bamboo.\n   - **Dicots:** 2 cotyledons, taproot, reticulate venation — gram, pea, mango, mustard.",
    "exam_tip_hi": "BSEB OMR के 3 सबसे लोकप्रिय पादप प्रश्न: **पादप उभयचर = ब्रायोफाइटा**, **प्रथम संवहन ऊतक = टेरिडोफाइटा**, **नग्न बीज = जिम्नोस्पर्म (पाइनस/साइकस)**।",
    "exam_tip_en": "Top 3 BSEB plant OMRs: **Plant amphibians = Bryophyta**, **First vascular plants = Pteridophyta**, **Naked seeds = Gymnosperms (Pinus/Cycas)**.",
    "glossary_terms": [
      {
        "term_hi": "क्रिप्टोगैम (Cryptogams)",
        "term_en": "Cryptogams",
        "pronunciation_hi": "क्रिप्टोगैम्स",
        "definition_hi": "अप्रत्यक्ष जननांग व बीजरहित पौधे (थैलोफाइटा, ब्रायोफाइटा व टेरिडोफाइटा) जो बीजाणु से जनन करते हैं।",
        "definition_en": "Seedless plants with hidden reproductive organs (Thallophyta, Bryophyta, Pteridophyta)."
      },
      {
        "term_hi": "फैनरोगैम (Phanerogams)",
        "term_en": "Phanerogams",
        "pronunciation_hi": "फैनरोगैम्स",
        "definition_hi": "पूर्ण विकसित जनन ऊतक वाले बीजधारी पौधे (जिम्नोस्पर्म और एंजियोस्पर्म)।",
        "definition_en": "Seed-bearing plants with well-differentiated reproductive tissues (Gymnosperms & Angiosperms)."
      }
    ],
    "quick_check": {
      "q_hi": "पादप जगत के किस प्रभाग को \"पादप वर्ग का उभयचर\" कहा जाता है और क्यों?",
      "q_en": "Which plant division is called the \"amphibians of the plant kingdom\" and why?",
      "answer_hi": "ब्रायोफाइटा (जैसे मॉस), क्योंकि ये स्थल (नम मिट्टी/दीवार) पर उगते हैं पर जनन के लिए जल पर निर्भर रहते हैं।",
      "answer_en": "Bryophyta (e.g., moss), because they live on damp land yet require water for reproduction."
    }
  },
  {
    "id": "sci9-13-sec3-nonchordates",
    "order": 3,
    "heading_hi": "3. जन्तु जगत (Animalia): प्रमुख अकशेरुकी संघ (पोरीफेरा से इकाइनोडर्मेटा)",
    "heading_en": "3. Animalia: Major Non-Chordate Phyla (Porifera to Echinodermata)",
    "analogy_hi": "तालाब का **हाइड्रा**, खेत की मिट्टी को उपजाऊ बनाने वाला **केंचुआ (एनेलिडा)**, घरों व खेतों के **तितली-मच्छर-तिलचट्टा (आर्थ्रोपोडा — जन्तु जगत का सबसे बड़ा संघ!)** और नदियों का **घोंघा (मोलस्का)** — प्रत्येक संघ में शारीरिक बनावट की एक नई विकासशील कड़ी जुड़ती जाती है।",
    "analogy_en": "Pond **Hydra**, soil-enriching **earthworms (Annelida)**, **butterflies/mosquitoes/cockroaches (Arthropoda — the largest animal phylum!)**, and river **snails (Mollusca)** — each phylum adds a new evolutionary milestone.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "अकशेरुकी जन्तुओं के 8 प्रमुख संघ (लक्षण व उदाहरण)",
      "title_en": "8 Major Non-Chordate Animal Phyla (Traits & Examples)",
      "caption_hi": "द्विकोरिक (2 परत) से त्रिकोरिक (3 परत), कूटगुहा से वास्तविक देहगुहा की विकास यात्रा।",
      "caption_en": "Evolutionary climb from diploblastic to triploblastic and pseudocoelom to true coelom.",
      "headers_hi": [
        "जन्तु संघ (Phylum)",
        "मुख्य पहचान लक्षण",
        "प्रमुख उदाहरण"
      ],
      "headers_en": [
        "Animal Phylum",
        "Diagnostic Feature",
        "Classic Examples"
      ],
      "rows": [
        {
          "cells_hi": [
            "1. पोरीफेरा",
            "छिद्रयुक्त शरीर, नाल प्रणाली, अचल जलीय जीव",
            "साइकॉन, स्पंजिला, यूप्लेक्टेला"
          ],
          "cells_en": [
            "1. Porifera",
            "Pore-bearing non-motile body with canal system",
            "Sycon, Spongilla, Euplectella"
          ]
        },
        {
          "cells_hi": [
            "2. सीलेंटरेटा (नाइडेरिया)",
            "द्विकोरिक (2 परत), देहगुहा, दंश कोशिकाएँ",
            "हाइड्रा, जेलीफिश, समुद्री एनीमोन, कोरल"
          ],
          "cells_en": [
            "2. Coelenterata",
            "Diploblastic, hollow body cavity, stinging cells",
            "Hydra, Jellyfish, Sea anemone, Corals"
          ]
        },
        {
          "cells_hi": [
            "3. प्लैटीहेल्मिन्थीज़",
            "त्रिकोरिक, द्विपार्श्व सममित, चपटा शरीर, देहगुहा नहीं",
            "प्लैनेरिया (स्वतंत्र), फीताकृमि, लिवरफ्लूक (परजीवी)"
          ],
          "cells_en": [
            "3. Platyhelminthes",
            "Triploblastic, bilaterally symmetrical flatworms, acoelomate",
            "Planaria (free), Tapeworm, Liverfluke"
          ]
        },
        {
          "cells_hi": [
            "4. निमेटोडा (एस्केल्मिन्थीज़)",
            "बेलनाकार शरीर, कूटगुहा (Pseudocoelom), परजीवी कृमि",
            "एस्केरिस (गोलकृमि), वुचेरेरिया (फाइलेरिया कृमि)"
          ],
          "cells_en": [
            "4. Nematoda",
            "Cylindrical body, pseudocoelom, parasitic roundworms",
            "Ascaris (roundworm), Wuchereria (filarial worm)"
          ]
        },
        {
          "cells_hi": [
            "5. एनेलिडा",
            "वास्तविक देहगुहा (Coelom), सिर से पूँछ तक वास्तविक खंड",
            "केंचुआ (Earthworm), जोंक (Leech), नेरीस"
          ],
          "cells_en": [
            "5. Annelida",
            "True coelom, true body segmentation head to tail",
            "Earthworm, Leech, Nereis"
          ]
        },
        {
          "cells_hi": [
            "6. आर्थ्रोपोडा (सबसे बड़ा संघ)",
            "जुड़े हुए पैर (Jointed legs), खुला परिसंचरण तंत्र",
            "तिलचट्टा, तितली, मकड़ी, झींगा, बिच्छू, मक्खी"
          ],
          "cells_en": [
            "6. Arthropoda (Largest)",
            "Jointed appendages, open circulatory system",
            "Cockroach, Butterfly, Spider, Prawn, Scorpion"
          ]
        },
        {
          "cells_hi": [
            "7. मोलस्का",
            "कोमल शरीर, खुला परिसंचरण, पेशीय पाद, कठोर कवच",
            "घोंघा (पाइला), सीपी (यूनियो), ऑक्टोपस"
          ],
          "cells_en": [
            "7. Mollusca",
            "Soft body, open circulation, muscular foot, shell",
            "Snail (Pila), Mussel (Unio), Octopus"
          ]
        },
        {
          "cells_hi": [
            "8. इकाइनोडर्मेटा",
            "काँटेदार त्वचा, केवल समुद्री, जल संवहन नाल तंत्र",
            "स्टारफिश (तारा मछली), समुद्री अर्चिन, एंटीडॉन"
          ],
          "cells_en": [
            "8. Echinodermata",
            "Spiny skin, exclusively marine, water vascular system",
            "Starfish (Asterias), Sea urchin, Antedon"
          ]
        }
      ]
    },
    "concept_md_hi": "### अकशेरुकी वर्गीकरण के 3 प्रमुख जाल (BSEB OMR सतर्कता!)\n1. **स्टारफिश (Starfish) व जेलीफिश (Jellyfish) मछलियाँ नहीं हैं!** स्टारफिश **इकाइनोडर्मेटा** और जेलीफिश **सीलेंटरेटा** संघ की हैं।\n2. **जन्तु जगत का सबसे बड़ा संघ:** **आर्थ्रोपोडा (Arthropoda)** — इसके नाम का अर्थ ही \"जुड़े हुए पैर\" है; इसमें खुला रक्त परिसंचरण (देहगुहा रक्त से भरी = हीमोसील) होता है।\n3. **फाइलेरिया (हाथीपाँव) रोग:** बिहार के कई जिलों में देखा जाने वाला हाथीपाँव रोग **निमेटोडा** संघ के कृमि *वुचेरेरिया (Wuchereria)* से होता है।",
    "concept_md_en": "### 3 Classic Traps in Non-Chordate Classification (BSEB OMR Alert!)\n1. **Starfish & Jellyfish are NOT true fishes!** Starfish belongs to **Echinodermata** and Jellyfish belongs to **Coelenterata**.\n2. **Largest Animal Phylum:** **Arthropoda** (literally meaning \"jointed legs\"), characterised by an open circulatory system (blood-filled cavity).\n3. **Elephantiasis (Filariasis):** Common in parts of Bihar, caused by the **Nematoda** worm *Wuchereria*.",
    "exam_tip_hi": "BSEB OMR: **खुला परिसंचरण तंत्र = आर्थ्रोपोडा व मोलस्का**; **वास्तविक खंडयुक्त केंचुआ = एनेलिडा**; **सबसे बड़ा संघ = आर्थ्रोपोडा**।",
    "exam_tip_en": "BSEB OMR keys: **Open circulation = Arthropoda & Mollusca**; **True segmented earthworm = Annelida**; **Largest phylum = Arthropoda**.",
    "glossary_terms": [
      {
        "term_hi": "देहगुहा (Coelom)",
        "term_en": "Coelom",
        "pronunciation_hi": "सीलोम",
        "definition_hi": "शरीर की भित्ति और आहारनाल के बीच की वास्तविक आंतरिक गुहा जिसमें अंग सुरक्षित रहते हैं।",
        "definition_en": "True fluid-filled internal body cavity between body wall and gut housing internal organs."
      },
      {
        "term_hi": "नोटोकॉर्ड (पृष्ठरज्जु)",
        "term_en": "Notochord",
        "pronunciation_hi": "नोटोकॉर्ड",
        "definition_hi": "कॉर्डेटा जन्तुओं की पीठ पर पाई जाने वाली छड़ जैसी लंबी सहायक संरचना।",
        "definition_en": "Long rod-like dorsal supporting structure characteristic of Chordates."
      }
    ],
    "quick_check": {
      "q_hi": "जन्तु जगत का सबसे बड़ा संघ कौन-सा है और इसकी दो पहचान क्या हैं?",
      "q_en": "Which is the largest phylum of Animalia, and what are two of its key features?",
      "answer_hi": "आर्थ्रोपोडा (Arthropoda) — जुड़े हुए पैर (Jointed legs) और खुला परिसंचरण तंत्र।",
      "answer_en": "Arthropoda — jointed legs and an open circulatory system."
    }
  },
  {
    "id": "sci9-13-sec4-vertebrates",
    "order": 4,
    "heading_hi": "4. कॉर्डेटा एवं कशेरुकी (Vertebrata) के 5 वर्ग: मत्स्य से स्तनपाई तक",
    "heading_en": "4. Chordata & the 5 Classes of Vertebrata: Pisces to Mammalia",
    "analogy_hi": "बिहार की **गंगा नदी की डॉल्फिन** (भारत का राष्ट्रीय जलीय जीव — *सोंस*) पानी में रहती है, फिर भी वह मछली नहीं बल्कि **स्तनपाई (Mammal)** है क्योंकि वह फेफड़ों से साँस लेती है, 4-कक्षीय हृदय रखती है और बच्चे को दूध पिलाती है! ठीक ऐसे ही उड़ने वाला **चमगादड़ (Bat)** पक्षी नहीं, स्तनपाई है।",
    "analogy_en": "Bihar’s **Gangetic River Dolphin** (India’s National Aquatic Animal) lives in water yet is NOT a fish — it is a **Mammal** with lungs, a 4-chambered heart, and milk glands! Similarly, the flying **bat** is a mammal, not a bird.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "कशेरुकी (Vertebrata) के 5 वर्गों की संपूर्ण तुलना",
      "title_en": "Complete Comparison of the 5 Classes of Vertebrata",
      "caption_hi": "मगरमच्छ सरीसृप होकर भी 4-कक्षीय हृदय रखता है; प्लैटीपस व एकिडना अंडे देने वाले स्तनपाई हैं।",
      "caption_en": "Crocodile is a reptile with a 4-chambered heart; Platypus & Echidna are egg-laying mammals.",
      "headers_hi": [
        "वर्ग (Class)",
        "त्वचा व श्वसन",
        "हृदय कक्ष व ताप प्रकृति",
        "प्रमुख उदाहरण व अपवाद"
      ],
      "headers_en": [
        "Class",
        "Skin & Respiration",
        "Heart & Body Temp",
        "Examples & Exceptions"
      ],
      "rows": [
        {
          "cells_hi": [
            "1. मत्स्य (Pisces)",
            "शल्क (Scales) · क्लोम (Gills) से श्वसन",
            "2 कक्ष · असमतापी (शीत रक्तीय)",
            "रोहू, कतला (अस्थिल), शार्क (उपास्थिल)"
          ],
          "cells_en": [
            "1. Pisces",
            "Scales · Respiration via Gills",
            "2 chambers · Cold-blooded",
            "Rohu, Catla (bony), Shark (cartilaginous)"
          ]
        },
        {
          "cells_hi": [
            "2. उभयचर (Amphibia)",
            "चिकनी श्लेष्मायुक्त त्वचा · क्लोम/फेफड़े/त्वचा",
            "3 कक्ष · असमतापी · जल में अंडे",
            "मेंढक (Rana), टोड, सैलामैंडर"
          ],
          "cells_en": [
            "2. Amphibia",
            "Moist mucus skin · Gills/Lungs/Skin",
            "3 chambers · Cold-blooded · Eggs in water",
            "Frog (Rana), Toad, Salamander"
          ]
        },
        {
          "cells_hi": [
            "3. सरीसृप (Reptilia)",
            "शुष्क शल्क · फेफड़े · कठोर कवच वाले अंडे",
            "3 कक्ष (मगरमच्छ में 4!) · असमतापी",
            "छिपकली, साँप, कछुआ, मगरमच्छ"
          ],
          "cells_en": [
            "3. Reptilia",
            "Dry scales · Lungs · Tough-shelled eggs",
            "3 chambers (Crocodile 4!) · Cold-blooded",
            "Lizard, Snake, Turtle, Crocodile"
          ]
        },
        {
          "cells_hi": [
            "4. पक्षी (Aves)",
            "पंख (Feathers) · अग्रपाद डैनों में · खोखली हड्डियाँ",
            "4 कक्ष · समतापी (Warm-blooded)",
            "कबूतर, कौआ, गौरैया (बिहार राज्य पक्षी), शुतुरमुर्ग"
          ],
          "cells_en": [
            "4. Aves",
            "Feathers · Forelimbs as wings · Hollow bones",
            "4 chambers · Warm-blooded",
            "Pigeon, Crow, Sparrow (Bihar state bird), Ostrich"
          ]
        },
        {
          "cells_hi": [
            "5. स्तनपाई (Mammalia)",
            "बाल, स्वेद-तेल व स्तन ग्रंथियाँ · फेफड़े",
            "4 कक्ष · समतापी · शिशु जन्म (जरायुज)",
            "मनुष्य, गाय, व्हेल, डॉल्फिन, चमगादड़ (अपवाद अंडे: प्लैटीपस, एकिडना)"
          ],
          "cells_en": [
            "5. Mammalia",
            "Hair, sweat/oil & mammary glands · Lungs",
            "4 chambers · Warm-blooded · Viviparous",
            "Human, Cow, Whale, Dolphin, Bat (egg-layers: Platypus, Echidna)"
          ]
        }
      ]
    },
    "concept_md_hi": "### कॉर्डेटा के 4 विशिष्ट लक्षण\n1. जीवन की किसी न किसी अवस्था में **नोटोकॉर्ड (पृष्ठरज्जु)** की उपस्थिति (कशेरुकी में यह मेरुदंड/रीढ़ बन जाती है)।\n2. पृष्ठीय खोखली तंत्रिका रज्जु (Dorsal nerve cord)।\n3. त्रिकोरिक शरीर व युग्मित क्लोम थैलियाँ (Paired gill pouches)।\n4. वास्तविक देहगुहा (Coelom)।\n\n### BSEB के 4 गोल्डन अपवाद (सीधे परीक्षा में पूछे जाते हैं!)\n- **4-कक्षीय हृदय वाला सरीसृप:** **मगरमच्छ (Crocodile)**।\n- **अंडे देने वाले स्तनपाई:** **प्लैटीपस (Platypus)** और **एकिडना (Echidna)**।\n- **अविकसित बच्चे को थैली में पालने वाला स्तनपाई:** **कंगारू**।\n- **उपास्थि (Cartilage) के कंकाल वाली मछली:** **शार्क (Shark)**, जबकि रोहू व ट्यूना अस्थिल मछलियाँ हैं।",
    "concept_md_en": "### 4 Defining Features of Chordata\n1. Presence of a **notochord** at some life stage (replaced by vertebral column in vertebrates).\n2. Dorsal hollow nerve cord.\n3. Triploblastic body with paired gill pouches.\n4. True coelom.\n\n### 4 Golden BSEB Exceptions (Tested Every Year!)\n- **Reptile with 4-chambered heart:** **Crocodile**.\n- **Egg-laying mammals:** **Platypus** and **Echidna**.\n- **Pouched mammal bearing poorly developed young:** **Kangaroo**.\n- **Cartilaginous fish:** **Shark** (whereas Rohu and Tuna are bony fishes).",
    "exam_tip_hi": "हृदय कक्ष क्रम याद रखें: **मत्स्य (2) → उभयचर (3) → सरीसृप (3, मगरमच्छ 4) → पक्षी (4) → स्तनपाई (4)**!",
    "exam_tip_en": "Heart chamber ladder: **Pisces (2) → Amphibia (3) → Reptilia (3, Crocodile 4) → Aves (4) → Mammalia (4)**!",
    "glossary_terms": [
      {
        "term_hi": "समतापी (Warm-blooded)",
        "term_en": "Warm-blooded (Homeothermic)",
        "pronunciation_hi": "वॉर्म-ब्लडेड",
        "definition_hi": "वे जीव (पक्षी व स्तनपाई) जो बाहरी मौसम बदलने पर भी अपने शरीर का तापमान स्थिर रखते हैं।",
        "definition_en": "Organisms (birds and mammals) that maintain a constant internal body temperature."
      },
      {
        "term_hi": "असमतापी (Cold-blooded)",
        "term_en": "Cold-blooded (Poikilothermic)",
        "pronunciation_hi": "कोल्ड-ब्लडेड",
        "definition_hi": "वे जीव (मत्स्य, उभयचर व सरीसृप) जिनका शारीरिक तापमान वातावरण के अनुसार बदलता रहता है।",
        "definition_en": "Animals (fishes, amphibians, reptiles) whose body temperature varies with surroundings."
      }
    ],
    "quick_check": {
      "q_hi": "कौन-सा सरीसृप 4-कक्षीय हृदय रखता है और कौन से दो स्तनपाई अंडे देते हैं?",
      "q_en": "Which reptile has a 4-chambered heart, and which two mammals lay eggs?",
      "answer_hi": "मगरमच्छ में 4-कक्षीय हृदय होता है; प्लैटीपस और एकिडना अंडे देने वाले स्तनपाई हैं।",
      "answer_en": "Crocodile has a 4-chambered heart; Platypus and Echidna are egg-laying mammals."
    }
  },
  {
    "id": "sci9-13-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (NCERT/SCERT बिहार) के संपूर्ण अभ्यास प्रश्नोत्तर",
    "heading_en": "5. Complete NCERT/SCERT Bihar Textbook Exercise Solutions",
    "analogy_hi": "अध्याय 13 के NCERT अभ्यास के सभी प्रमुख अंतर-प्रश्न (पोरीफेरा बनाम सीलेंटरेटा, एनेलिडा बनाम आर्थ्रोपोडा, उभयचर बनाम सरीसृप, पक्षी बनाम स्तनपाई) नीचे एक साथ सारणीबद्ध हैं।",
    "analogy_en": "Every major NCERT comparison exercise of Chapter 13 is structured cleanly below for instant board recall.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "NCERT अभ्यास प्रश्न 3 से 6: चार प्रमुख अंतर प्रश्नों का संपूर्ण हल",
      "title_en": "NCERT Exercises Q3–Q6: Complete Solutions to All 4 Comparisons",
      "caption_hi": "प्रत्येक जोड़े के 2 मुख्य अंतर सीधे 2–3 अंक दिलाते हैं।",
      "caption_en": "Two sharp contrasts per pair directly secure 2–3 marks.",
      "headers_hi": [
        "NCERT प्रश्न",
        "पहला समूह",
        "दूसरा समूह"
      ],
      "headers_en": [
        "NCERT Q",
        "First Group",
        "Second Group"
      ],
      "rows": [
        {
          "cells_hi": [
            "Q3: पोरीफेरा बनाम सीलेंटरेटा",
            "पोरीफेरा: कोशिकीय स्तर संगठन, छिद्रयुक्त शरीर व नाल तंत्र (स्पंज)",
            "सीलेंटरेटा: ऊतक स्तर संगठन, द्विकोरिक व देहगुहा युक्त (हाइड्रा, जेलीफिश)"
          ],
          "cells_en": [
            "Q3: Porifera vs Coelenterata",
            "Porifera: Cellular level, porous body & canal system (Sponge)",
            "Coelenterata: Tissue level, diploblastic with body cavity (Hydra)"
          ]
        },
        {
          "cells_hi": [
            "Q4: एनेलिडा बनाम आर्थ्रोपोडा",
            "एनेलिडा: बंद परिसंचरण, पैर नहीं, सिर से पूँछ तक समान खंड (केंचुआ)",
            "आर्थ्रोपोडा: खुला परिसंचरण, जुड़े हुए पैर, काइटिन बाह्य कंकाल (तिलचट्टा)"
          ],
          "cells_en": [
            "Q4: Annelida vs Arthropoda",
            "Annelida: Closed circulation, no jointed legs, true segments (Earthworm)",
            "Arthropoda: Open circulation, jointed legs, chitin exoskeleton (Cockroach)"
          ]
        },
        {
          "cells_hi": [
            "Q5: उभयचर बनाम सरीसृप",
            "उभयचर: चिकनी नम त्वचा (शल्क नहीं), जल में अंडे (मेंढक)",
            "सरीसृप: शुष्क शल्कयुक्त त्वचा, स्थल पर कठोर कवच वाले अंडे (साँप, छिपकली)"
          ],
          "cells_en": [
            "Q5: Amphibia vs Reptilia",
            "Amphibia: Smooth moist skin without scales, lay eggs in water (Frog)",
            "Reptilia: Dry scaly skin, lay tough-shelled eggs on land (Snake, Lizard)"
          ]
        },
        {
          "cells_hi": [
            "Q6: पक्षी बनाम स्तनपाई",
            "पक्षी: शरीर पर पंख, चोंच, अंडे देना (अंडज), स्तन ग्रंथियाँ नहीं (कबूतर)",
            "स्तनपाई: शरीर पर बाल, स्तन ग्रंथियाँ, शिशु जन्म (जरायुज) (मनुष्य, गाय)"
          ],
          "cells_en": [
            "Q6: Aves vs Mammalia",
            "Aves: Feathers, beak, lay eggs (oviparous), no mammary glands (Pigeon)",
            "Mammalia: Body hair, mammary glands, mostly live birth (Human, Cow)"
          ]
        }
      ]
    },
    "concept_md_hi": "### NCERT अभ्यास प्रश्न 1 व 2 के संपूर्ण उत्तर\n- **प्रश्न 1 (जीवों के वर्गीकरण के 3 लाभ):** (1) लाखों विभिन्न जीवों का सरल व क्रमबद्ध अध्ययन संभव होता है। (2) विभिन्न जीव-समूहों के बीच आपसी संबंध व जैव विकास क्रम का पता चलता है। (3) विश्व स्तर पर प्रत्येक जीव की एक समान पहचान (द्विनाम पद्धति) स्थापित होती है।\n- **प्रश्न 2 (वर्गीकरण के लिए प्रयुक्त मूल लक्षण):** कोशिका की संरचना (प्रोकैरियोट बनाम यूकैरियोट), कोशिकीय संगठन (एककोशिकीय बनाम बहुकोशिकीय), कोशिका भित्ति की उपस्थिति, तथा पोषण की विधि (स्वपोषी बनाम विषमपोषी)।",
    "concept_md_en": "### Solutions to NCERT Exercises Q1 & Q2\n- **Q1 (3 Advantages of Classification):** (1) Makes studying vast biodiversity systematic and manageable. (2) Reveals evolutionary relationships among groups. (3) Establishes universal scientific identity via binomial nomenclature.\n- **Q2 (Primary Characteristics for Classification):** Cell structure (prokaryotic vs eukaryotic), body organisation (unicellular vs multicellular), cell wall presence, and mode of nutrition (autotrophic vs heterotrophic).",
    "exam_tip_hi": "एनेलिडा बनाम आर्थ्रोपोडा में **बंद बनाम खुला परिसंचरण** और **जुड़े हुए पैर** अवश्य लिखें — यही दो शब्द पूरे अंक दिलाते हैं।",
    "exam_tip_en": "In Annelida vs Arthropoda, always state **closed vs open circulation** and **jointed legs** — those two keywords lock in full marks.",
    "glossary_terms": [
      {
        "term_hi": "द्विपार्श्व सममिति",
        "term_en": "Bilateral Symmetry",
        "pronunciation_hi": "बाइलैटरल सिमेट्री",
        "definition_hi": "ऐसी शारीरिक संरचना जिसमें शरीर के बाएँ और दाएँ भाग एक-दूसरे के दर्पण प्रतिबिंब हों।",
        "definition_en": "Body plan where left and right halves have identical mirror-image designs."
      },
      {
        "term_hi": "त्रिकोरिक (Triploblastic)",
        "term_en": "Triploblastic",
        "pronunciation_hi": "ट्रिप्लोब्लास्टिक",
        "definition_hi": "ऐसे जन्तु जिनका शरीर तीन भ्रूणीय कोशिका स्तरों (एक्टोडर्म, मीसोडर्म, एंडोडर्म) से विकसित होता है।",
        "definition_en": "Animals whose body develops from three embryonic germ layers."
      }
    ],
    "quick_check": {
      "q_hi": "एनेलिडा और आर्थ्रोपोडा के रक्त परिसंचरण तंत्र में क्या मुख्य अंतर है?",
      "q_en": "What is the main circulatory difference between Annelida and Arthropoda?",
      "answer_hi": "एनेलिडा (केंचुआ) में बंद परिसंचरण तंत्र होता है, जबकि आर्थ्रोपोडा (तिलचट्टा) में खुला परिसंचरण तंत्र होता है।",
      "answer_en": "Annelida (earthworm) has a closed circulatory system, whereas Arthropoda (cockroach) has an open circulatory system."
    }
  },
  {
    "id": "sci9-13-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड कक्षा 9 वार्षिक परीक्षा प्रश्न बैंक एवं मॉडल प्रश्नोत्तर",
    "heading_en": "6. BSEB Class 9 Annual Exam Question Bank & Model Q&A",
    "analogy_hi": "अध्याय 13 के उदाहरण और अपवाद (मगरमच्छ, प्लैटीपस, चमगादड़, डॉल्फिन, स्टारफिश, मॉस) यदि स्पष्ट हों तो वस्तुनिष्ठ व दीर्घ दोनों खंडों में 100% अंक मिलते हैं।",
    "analogy_en": "Knowing the iconic examples and exceptions of Chapter 13 (crocodile, platypus, bat, dolphin, starfish, moss) ensures 100% accuracy in both OMR and long questions.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB कक्षा 9 वार्षिक परीक्षा — अध्याय 13 उच्च-अंक ब्लूप्रिंट",
      "title_en": "BSEB Class 9 Annual Exam — Chapter 13 High-Yield Blueprint",
      "caption_hi": "5-जगत आधार, पादप प्रभाग, सबसे बड़ा संघ व कशेरुकी वर्ग सर्वाधिक पूछे जाते हैं।",
      "caption_en": "5 kingdoms, plant divisions, largest phylum, and vertebrate classes are tested heavily.",
      "headers_hi": [
        "प्रश्न प्रकार",
        "संभावित प्रश्न",
        "अंक",
        "मुख्य कुंजी शब्द"
      ],
      "headers_en": [
        "Type",
        "High-Yield Question",
        "Marks",
        "Key Scoring Words"
      ],
      "rows": [
        {
          "cells_hi": [
            "OMR वस्तुनिष्ठ",
            "5 जगत प्रस्तावक / पादप उभयचर / सबसे बड़ा संघ / 4-कक्षीय सरीसृप",
            "1 × 3",
            "व्हिटेकर, ब्रायोफाइटा, आर्थ्रोपोडा, मगरमच्छ"
          ],
          "cells_en": [
            "OMR Objective",
            "5-kingdom proposer / Plant amphibians / Largest phylum / 4-chamber reptile",
            "1 × 3",
            "Whittaker, Bryophyta, Arthropoda, Crocodile"
          ]
        },
        {
          "cells_hi": [
            "लघु उत्तरीय (2M)",
            "द्विनाम पद्धति के 2 नियम / जिम्नोस्पर्म व एंजियोस्पर्म में अंतर",
            "2",
            "वंश-जाति, नग्न बनाम आवृत बीज"
          ],
          "cells_en": [
            "Short Answer (2M)",
            "2 rules of binomial naming / Gymnosperm vs Angiosperm",
            "2",
            "Genus-species, naked vs enclosed seeds"
          ]
        },
        {
          "cells_hi": [
            "दीर्घ उत्तरीय (5M)",
            "व्हिटेकर के 5 जगत या कशेरुकी के 5 वर्गों का उदाहरण सहित वर्णन",
            "5",
            "5 वर्ग + लक्षण + 2-2 उदाहरण"
          ],
          "cells_en": [
            "Long Answer (5M)",
            "Whittaker 5 kingdoms OR 5 Vertebrate classes with examples",
            "5",
            "5 classes + traits + 2 examples each"
          ]
        }
      ]
    },
    "concept_md_hi": "### बिहार बोर्ड मॉडल प्रश्नोत्तर\n\n**मॉडल प्रश्न 1 (2 अंक): जिम्नोस्पर्म और एंजियोस्पर्म में दो मुख्य अंतर उदाहरण सहित लिखें।**\n- **उत्तर:** (1) जिम्नोस्पर्म में **नग्न बीज** (फल के बिना) होते हैं, जैसे *पाइनस, साइकस*। (2) एंजियोस्पर्म में पुष्प बनते हैं और **बीज फल के अंदर सुरक्षित (आवृत)** रहते हैं, जैसे *आम, मटर, धान*।\n\n**मॉडल प्रश्न 2 (2 अंक): एकबीजपत्री (Monocot) और द्विबीजपत्री (Dicot) पौधों में दो अंतर लिखें।**\n- **उत्तर:** (1) एकबीजपत्री के बीज में 1 बीजपत्र, पत्ती में समांतर शिराविन्यास व रेशेदार जड़ होती है (धान, मक्का)। (2) द्विबीजपत्री में 2 बीजपत्र, जालिकावत शिराविन्यास व मूसला जड़ होती है (चना, आम)।",
    "concept_md_en": "### BSEB Model Q&A\n\n**Model Q1 (2 Marks): Give two differences between Gymnosperms and Angiosperms with examples.**\n- **Answer:** (1) Gymnosperms bear **naked seeds** without fruits (*Pinus, Cycas*). (2) Angiosperms are flowering plants with **seeds enclosed inside fruits** (*mango, pea, paddy*).\n\n**Model Q2 (2 Marks): State two differences between Monocots and Dicots.**\n- **Answer:** (1) Monocots have 1 cotyledon, parallel leaf venation, and fibrous roots (paddy, maize). (2) Dicots have 2 cotyledons, reticulate venation, and taproots (gram, mango).",
    "exam_tip_hi": "वैज्ञानिक नाम लिखते समय पहला अक्षर बड़ा और दूसरा छोटा लिखें तथा हाथ से लिखने पर दोनों शब्दों को अलग-अलग रेखांकित करें (जैसे *Homo sapiens*)।",
    "exam_tip_en": "When writing scientific names by hand, capitalise only the Genus initial and underline Genus and species separately.",
    "glossary_terms": [
      {
        "term_hi": "बीजपत्र (Cotyledon)",
        "term_en": "Cotyledon",
        "pronunciation_hi": "कॉटिलेडन",
        "definition_hi": "बीज के भीतर स्थित पादप भ्रूण की प्रारंभिक पत्ती जैसी संरचना जो अंकुरण के समय भोजन देती है।",
        "definition_en": "Embryonic seed-leaf inside a seed that nourishes the germinating seedling."
      },
      {
        "term_hi": "जरायुज (Viviparous)",
        "term_en": "Viviparous",
        "pronunciation_hi": "विविपैरस",
        "definition_hi": "अंडे के बजाय सीधे विकसित शिशु को जन्म देने वाले जन्तु (अधिकांश स्तनपाई)।",
        "definition_en": "Animals that give birth directly to live young ones (most mammals)."
      }
    ],
    "quick_check": {
      "q_hi": "धान (पौधा) एकबीजपत्री है या द्विबीजपत्री? इसकी पत्ती में कैसा शिराविन्यास होता है?",
      "q_en": "Is paddy a monocot or dicot? What type of leaf venation does it show?",
      "answer_hi": "धान एकबीजपत्री (Monocot) है और इसकी पत्तियों में समांतर शिराविन्यास (Parallel venation) होता है।",
      "answer_en": "Paddy is a monocot and displays parallel leaf venation."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "1969 Whittaker",
      "fact_hi": "रॉबर्ट व्हिटेकर (1969) ने 5 जगत: मोनेरा, प्रोटिस्टा, फंजाई, प्लांटी, एनिमेलिया दिए।",
      "fact_en": "Robert Whittaker (1969) proposed 5 kingdoms: Monera, Protista, Fungi, Plantae, Animalia."
    },
    {
      "tag": "Linnaeus",
      "fact_hi": "कैरोलस लीनियस ने द्विनाम पद्धति (Genus + species) की शुरुआत की।",
      "fact_en": "Carolus Linnaeus introduced binomial nomenclature (Genus + species)."
    },
    {
      "tag": "Largest Phylum",
      "fact_hi": "आर्थ्रोपोडा जन्तु जगत का सबसे बड़ा संघ है (जुड़े पैर, खुला परिसंचरण)।",
      "fact_en": "Arthropoda is the largest animal phylum (jointed legs, open circulation)."
    },
    {
      "tag": "4-Chamber Reptile",
      "fact_hi": "मगरमच्छ सरीसृप वर्ग का एकमात्र सदस्य है जिसमें 4-कक्षीय हृदय होता है।",
      "fact_en": "Crocodile is the exception among reptiles, possessing a 4-chambered heart."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "व्हेल, गंगा डॉल्फिन और चमगादड़ को मछली या पक्षी लिख देना।",
      "mistake_en": "Classifying whale, Gangetic dolphin, or bat as fish or bird.",
      "fix_hi": "ये तीनों स्तनपाई (Mammalia) हैं क्योंकि इनमें स्तन ग्रंथियाँ, फेफड़े व 4-कक्षीय हृदय होते हैं।",
      "fix_en": "All three are Mammals (Mammalia) with mammary glands, lungs, and 4-chambered hearts."
    },
    {
      "mistake_hi": "स्टारफिश को मत्स्य (Pisces) वर्ग में रख देना।",
      "mistake_en": "Placing starfish in class Pisces.",
      "fix_hi": "स्टारफिश कशेरुकी नहीं, बल्कि अकशेरुकी संघ इकाइनोडर्मेटा की सदस्य है।",
      "fix_en": "Starfish is an invertebrate belonging to phylum Echinodermata, not Pisces."
    },
    {
      "mistake_hi": "ब्रायोफाइटा और टेरिडोफाइटा में संवहन ऊतक को लेकर भ्रम।",
      "mistake_en": "Confusing vascular tissue presence between Bryophyta and Pteridophyta.",
      "fix_hi": "ब्रायोफाइटा में संवहन ऊतक नहीं होते; टेरिडोफाइटा (फर्न) संवहन ऊतक वाले प्रथम पौधे हैं।",
      "fix_en": "Bryophyta lacks vascular tissue; Pteridophyta (ferns) are the first vascular plants."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "व्हिटेकर का 5 जगत वर्गीकरण व द्विनाम पद्धति",
      "topic_en": "Whittaker 5-Kingdom System & Binomial Nomenclature",
      "years": [
        "2020",
        "2022",
        "2024",
        "2025"
      ],
      "expected_marks": 3
    },
    {
      "topic_hi": "पादप जगत के 5 प्रभाग (ब्रायोफाइटा, जिम्नोस्पर्म, एंजियोस्पर्म)",
      "topic_en": "5 Divisions of Plantae",
      "years": [
        "2021",
        "2023",
        "2025"
      ],
      "expected_marks": 2
    },
    {
      "topic_hi": "कशेरुकी के 5 वर्ग एवं अकशेरुकी संघ अंतर",
      "topic_en": "5 Vertebrate Classes & Non-Chordate Phyla",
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
  'bseb-9-sci-ch13',
  3,
  'विद्यार्थी व्हिटेकर के 5 जगतों में जीवों को वर्गीकृत कर सकेंगे, पादप जगत के 5 प्रभागों की पहचान कर सकेंगे, प्रमुख अकशेरुकी संघों व कशेरुकी के 5 वर्गों की तुलना कर सकेंगे और द्विनाम पद्धति के नियम लागू कर सकेंगे।',
  'Students will classify organisms into Whittaker’s 5 kingdoms, distinguish all 5 plant divisions, contrast invertebrate phyla and 5 vertebrate classes, and apply binomial nomenclature.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "पीरियड 1: वर्गीकरण का महत्व, 5 जगत वृक्ष व द्विनाम पद्धति",
    "phase_en": "Period 1: Need for Classification, 5-Kingdom Tree & Binomial Naming",
    "teacher_action_hi": "पुस्तकालय की उपमा से पाठ शुरू करें। श्यामपट्ट पर 5-जगत वृक्ष बनाकर मोनेरा से एनिमेलिया तक का अंतर स्पष्ट करें और Homo sapiens व Mangifera indica लिखकर द्विनाम नियम सिखाएँ।",
    "teacher_action_en": "Open with the library analogy. Draw the 5-kingdom tree on the board and demonstrate binomial naming rules with Homo sapiens and Mangifera indica.",
    "student_check_hi": "त्वरित प्रश्न: \"एककोशिकीय यूकैरियोटिक जीव किस जगत में रखे जाते हैं?\"",
    "student_check_en": "Quick check: \"Which kingdom holds unicellular eukaryotic organisms?\""
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "पीरियड 2: पादप जगत के 5 प्रभाग (पत्ती व बीज अवलोकन)",
    "phase_en": "Period 2: Five Plant Divisions (Leaf & Seed Activity)",
    "teacher_action_hi": "कक्षा में एक घास/मक्का की पत्ती (समांतर शिरा) और एक पीपल/आम की पत्ती (जालिकावत शिरा) तथा भिगोया चना (2 बीजपत्र) दिखाकर एकबीजपत्री व द्विबीजपत्री प्रत्यक्ष समझाएँ।",
    "teacher_action_en": "Hold up a grass/maize leaf (parallel venation), a mango/peepal leaf (reticulate), and a soaked gram seed (2 cotyledons) to show monocots vs dicots live.",
    "student_check_hi": "अचानक प्रश्न: \"थैलोफाइटा, ब्रायोफाइटा व टेरिडोफाइटा में से किसमें प्रथम बार जाइलम-फ्लोएम आया?\"",
    "student_check_en": "Cold-call check: \"Which division was the first to evolve xylem and phloem?\""
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "पीरियड 3: अकशेरुकी संघ, कशेरुकी के 5 वर्ग व अपवाद क्विज",
    "phase_en": "Period 3: Non-Chordates, 5 Vertebrate Classes & Exceptions Quiz",
    "teacher_action_hi": "हृदय कक्ष सीढ़ी (2-3-3-4-4) बोर्ड पर लिखें। गंगा डॉल्फिन, चमगादड़, मगरमच्छ, प्लैटीपस और स्टारफिश वाले 5 गोल्डन अपवादों पर रोचक क्विज कराएँ।",
    "teacher_action_en": "Write the heart-chamber ladder (2-3-3-4-4) on the board and run a lively quiz on the 5 golden exceptions: Gangetic dolphin, bat, crocodile, platypus, and starfish.",
    "student_check_hi": "अंतिम जाँच: \"गंगा डॉल्फिन मछली है या स्तनपाई? दो कारण बताएँ।\"",
    "student_check_en": "Exit check: \"Is the Gangetic dolphin a fish or a mammal? Give two reasons.\""
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "5 जगत व पादप प्रभाग शॉर्टकट",
    "heading_en": "5 Kingdoms & Plant Divisions Key",
    "points_hi": [
      "मोनेरा (प्रोकैरियोट) | प्रोटिस्टा (एककोशिकीय यूकैरियोट) | फंजाई (काइटिन भित्ति)",
      "प्लांटी: थैलोफाइटा → ब्रायोफाइटा (उभयचर) → टेरिडोफाइटा (संवहन) → जिम्नोस्पर्म (नग्न बीज) → एंजियोस्पर्म (फल)"
    ],
    "points_en": [
      "Monera (prokaryote) | Protista (unicellular eukaryote) | Fungi (chitin wall)",
      "Plantae: Thallophyta → Bryophyta (amphibians) → Pteridophyta (vascular) → Gymnosperms → Angiosperms"
    ]
  },
  {
    "heading_hi": "कशेरुकी 5 वर्ग — हृदय कक्ष व अपवाद",
    "heading_en": "5 Vertebrate Classes — Hearts & Exceptions",
    "points_hi": [
      "मत्स्य (2) · उभयचर (3) · सरीसृप (3, मगरमच्छ = 4) · पक्षी (4) · स्तनपाई (4)",
      "अंडज स्तनपाई = प्लैटीपस, एकिडना | सबसे बड़ा जन्तु संघ = आर्थ्रोपोडा"
    ],
    "points_en": [
      "Pisces (2) · Amphibia (3) · Reptilia (3, Crocodile = 4) · Aves (4) · Mammalia (4)",
      "Egg-laying mammals = Platypus, Echidna | Largest animal phylum = Arthropoda"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "शून्य-लागत \"गाँव जैव-विविधता खोज व वर्गीकरण कार्ड\"",
    "title_en": "Zero-Cost \"Village Biodiversity Sorting Cards\"",
    "materials_hi": "भिगोया चना व मक्का का दाना, घास व आम की पत्ती, और 12 जीवों के नाम वाली पर्चियाँ।",
    "materials_en": "Soaked gram and maize grains, grass and mango leaves, and 12 organism name slips.",
    "steps_hi": "छात्र 12 पर्चियों (अमीबा, मशरूम, मॉस, फर्न, केंचुआ, तिलचट्टा, स्टारफिश, रोहू, मेंढक, मगरमच्छ, गौरैया, डॉल्फिन) को 2 मिनट में उनके सही जगत/संघ/वर्ग में बाँटें।",
    "steps_en": "Students sort 12 slips (Amoeba, mushroom, moss, fern, earthworm, cockroach, starfish, rohu, frog, crocodile, sparrow, dolphin) into their exact kingdom/phylum/class in 2 minutes."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "व्हिटेकर के 5 जगतों के नाम, मुख्य लक्षण और 2-2 उदाहरण लिखें।",
    "task_en": "Write names, key features, and 2 examples each of Whittaker’s 5 kingdoms."
  },
  {
    "level": "BOARD",
    "task_hi": "NCERT प्रश्न 3 से 6 के चारों अंतर (पोरीफेरा-सीलेंटरेटा, एनेलिडा-आर्थ्रोपोडा, उभयचर-सरीसृप, पक्षी-स्तनपाई) सारणी में लिखें।",
    "task_en": "Tabulate all four NCERT comparisons (Q3 to Q6) neatly."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "अपने आस-पास के 5 पौधों व 5 जन्तुओं के स्थानीय नाम, वैज्ञानिक वर्ग और 2-2 पहचान लक्षण लिखें।",
    "task_en": "List 5 local Bihar plants and 5 animals with their taxonomic group and 2 identifying features each."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र चमगादड़ को पक्षी और व्हेल/डॉल्फिन को मछली समझते हैं।",
    "misconception_en": "Students classify bats as birds and whales/dolphins as fish.",
    "correction_hi": "चमगादड़, व्हेल और डॉल्फिन तीनों स्तनपाई (Mammalia) हैं क्योंकि इनमें स्तन ग्रंथियाँ व 4-कक्षीय हृदय होते हैं और ये फेफड़ों से साँस लेते हैं।",
    "correction_en": "Bats, whales, and dolphins are all mammals possessing mammary glands, lungs, and 4-chambered hearts."
  },
  {
    "misconception_hi": "छात्र कवक (मशरूम) को पौधा मान लेते हैं।",
    "misconception_en": "Students think mushrooms (Fungi) are plants.",
    "correction_hi": "कवक में क्लोरोफिल नहीं होता, वे प्रकाश संश्लेषण नहीं करते और उनकी कोशिका भित्ति सेलुलोस के बजाय काइटिन की होती है।",
    "correction_en": "Fungi lack chlorophyll, cannot photosynthesise, and have chitin rather than cellulose cell walls."
  },
  {
    "misconception_hi": "छात्र सभी सरीसृपों में 3-कक्षीय हृदय मानकर मगरमच्छ को भूल जाते हैं।",
    "misconception_en": "Students assume all reptiles have 3-chambered hearts, overlooking crocodiles.",
    "correction_hi": "सामान्य सरीसृपों में 3 कक्ष होते हैं, किंतु मगरमच्छ में 4-कक्षीय हृदय होता है।",
    "correction_en": "Most reptiles have 3 chambers, but crocodiles uniquely have a 4-chambered heart."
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
    '10000029-0013-4000-8000-000000000001', 'bseb-9-sci', 'bseb-9-sci-ch13', 'Whittaker 5 Kingdoms', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Class 9',
    'रॉबर्ट व्हिटेकर के पाँचों जगत और उनके एक-एक प्रमुख उदाहरण याद करें।',
    'Memorise Robert Whittaker’s five kingdoms with one signature example each.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "व्हिटेकर (1969) द्वारा प्रस्तावित 5 जगत कौन से हैं और प्रत्येक का 1 उदाहरण क्या है?",
  "front_en": "What are Whittaker’s (1969) 5 kingdoms with one classic example each?",
  "back_hi": "1. मोनेरा (जीवाणु) · 2. प्रोटिस्टा (अमीबा) · 3. फंजाई (मशरूम/यीस्ट) · 4. प्लांटी (आम/फर्न) · 5. एनिमेलिया (मनुष्य/केंचुआ)।",
  "back_en": "1. Monera (Bacteria) · 2. Protista (Amoeba) · 3. Fungi (Mushroom/Yeast) · 4. Plantae (Mango/Fern) · 5. Animalia (Human/Earthworm).",
  "pronunciation_hi": "मोनेरा, प्रोटिस्टा, फंजाई, प्लांटी, एनिमेलिया",
  "mnemonic_hi": "क्रम कोड \"M-P-F-P-A\": मोनेरा → प्रोटिस्टा → फंजाई → प्लांटी → एनिमेलिया!",
  "mnemonic_en": "Order code \"M-P-F-P-A\": Monera → Protista → Fungi → Plantae → Animalia!"
}$json$::jsonb,
    true
  ),
  (
    '10000029-0013-4000-8000-000000000002', 'bseb-9-sci', 'bseb-9-sci-ch13', 'Vertebrate Heart Chambers', 'PRACTICE', 'FLASHCARD', 'BOARD', 'BSEB Class 9',
    'कशेरुकी के पाँचों वर्गों में हृदय कक्षों की संख्या और प्रसिद्ध अपवाद याद करें।',
    'Memorise the heart-chamber counts across all 5 vertebrate classes plus key exceptions.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "मत्स्य, उभयचर, सरीसृप, पक्षी व स्तनपाई में कितने हृदय कक्ष होते हैं?",
  "front_en": "How many heart chambers exist in Pisces, Amphibia, Reptilia, Aves, and Mammalia?",
  "back_hi": "मत्स्य = 2 · उभयचर = 3 · सरीसृप = 3 (अपवाद: मगरमच्छ में 4!) · पक्षी = 4 · स्तनपाई = 4।",
  "back_en": "Pisces = 2 · Amphibia = 3 · Reptilia = 3 (Exception: Crocodile has 4!) · Aves = 4 · Mammalia = 4.",
  "pronunciation_hi": "पाइसीज, एम्फीबिया, रेप्टीलिया, एवीज, मैमेलिया",
  "mnemonic_hi": "नंबर कोड 2-3-3-4-4 (बस मगरमच्छ 4 और प्लैटीपस अंडज स्तनपाई याद रखें)!",
  "mnemonic_en": "Heart code 2-3-3-4-4 (remember Crocodile = 4 and Platypus = egg-laying mammal)!"
}$json$::jsonb,
    true
  ),
  (
    '10000029-0013-4000-8000-000000000003', 'bseb-9-sci', 'bseb-9-sci-ch13', 'Organisms Taxonomic Match', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB Class 9',
    'प्रत्येक जीव को उसके सही जगत, प्रभाग या संघ से मिलाएँ:',
    'Match each organism with its exact kingdom, division, or phylum:',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "बाएँ स्तंभ के जीव को दाएँ स्तंभ के सही समूह से जोड़ें",
  "instruction_en": "Pair each organism on the left with its correct taxonomic group on the right",
  "pairs": [
    {
      "id": "p1",
      "left_hi": "मॉस (फ्यूनेरिया)",
      "left_en": "Moss (Funaria)",
      "right_hi": "ब्रायोफाइटा (पादप उभयचर)",
      "right_en": "Bryophyta (Plant amphibians)"
    },
    {
      "id": "p2",
      "left_hi": "पाइनस व साइकस",
      "left_en": "Pinus and Cycas",
      "right_hi": "जिम्नोस्पर्म (नग्न बीज)",
      "right_en": "Gymnosperms (Naked seeds)"
    },
    {
      "id": "p3",
      "left_hi": "केंचुआ व जोंक",
      "left_en": "Earthworm and Leech",
      "right_hi": "एनेलिडा (खंडयुक्त शरीर)",
      "right_en": "Annelida (Segmented body)"
    },
    {
      "id": "p4",
      "left_hi": "स्टारफिश (तारा मछली)",
      "left_en": "Starfish (Asterias)",
      "right_hi": "इकाइनोडर्मेटा (काँटेदार त्वचा)",
      "right_en": "Echinodermata (Spiny skin)"
    },
    {
      "id": "p5",
      "left_hi": "गंगा डॉल्फिन व चमगादड़",
      "left_en": "Gangetic dolphin & Bat",
      "right_hi": "स्तनपाई (Mammalia)",
      "right_en": "Mammalia"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000029-0013-4000-8000-000000000004', 'bseb-9-sci', 'bseb-9-sci-ch13', '5-Kingdom Tree Labeling', 'PRACTICE', 'DIAGRAM_LABEL', 'BOARD', 'BSEB Class 9',
    'व्हिटेकर के 5-जगत वर्गीकरण वृक्ष में अंकित जगत (1), (2), (3) और (4) की पहचान करें:',
    'Identify kingdoms (1), (2), (3), and (4) in Whittaker’s 5-kingdom tree:',
    NULL, NULL,
    'प्रोकैरियोटिक (1), एककोशिकीय यूकैरियोटिक (2), काइटिन भित्ति वाले मृतजीवी (3) और स्वपोषी सेलुलोस भित्ति वाले (4) पहचानें।', 'Match prokaryotic (1), unicellular eukaryotic (2), chitin-walled saprophytes (3), and autotrophic cellulose-walled (4).',
    '(1) मोनेरा, (2) प्रोटिस्टा, (3) फंजाई (कवक), (4) प्लांटी (पादप)।', '(1) Monera, (2) Protista, (3) Fungi, (4) Plantae.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "DIAGRAM_LABEL",
  "instruction_hi": "वर्गीकरण वृक्ष के चारों बिंदुओं (1–4) का सही जगत चुनें",
  "instruction_en": "Select the correct kingdom name for each numbered pin (1–4)",
  "diagram": {
    "type": "SVG_DIAGRAM",
    "title_hi": "व्हिटेकर 5-जगत वृक्ष नामांकन अभ्यास",
    "title_en": "Label Whittaker’s 5-Kingdom Tree",
    "caption_hi": "कोशिका प्रकार और पोषण के आधार पर चारों जगत पहचानें।",
    "caption_en": "Identify the four kingdoms using cell type and nutrition clues.",
    "viewBox": "0 0 580 260",
    "elements": [
      {
        "kind": "rect",
        "x": 210,
        "y": 12,
        "width": 160,
        "height": 34,
        "rx": 8,
        "fill": "#F1F5F9",
        "stroke": "#0F172A",
        "strokeWidth": 2
      },
      {
        "kind": "label",
        "x": 290,
        "y": 34,
        "text_hi": "सभी सजीव",
        "text_en": "All Organisms",
        "fill": "#0F172A",
        "fontSize": 12,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "arrow",
        "x1": 240,
        "y1": 46,
        "x2": 100,
        "y2": 90,
        "stroke": "#1E3A8A",
        "strokeWidth": 2
      },
      {
        "kind": "arrow",
        "x1": 340,
        "y1": 46,
        "x2": 390,
        "y2": 88,
        "stroke": "#059669",
        "strokeWidth": 2
      },
      {
        "kind": "rect",
        "x": 25,
        "y": 94,
        "width": 145,
        "height": 54,
        "rx": 8,
        "fill": "#EFF6FF",
        "stroke": "#1E3A8A",
        "strokeWidth": 2
      },
      {
        "kind": "label",
        "x": 97,
        "y": 138,
        "text_hi": "प्रोकैरियोटिक",
        "text_en": "Prokaryotic",
        "fill": "#1E3A8A",
        "fontSize": 10,
        "anchor": "middle"
      },
      {
        "kind": "rect",
        "x": 300,
        "y": 90,
        "width": 175,
        "height": 32,
        "rx": 8,
        "fill": "#ECFDF5",
        "stroke": "#059669",
        "strokeWidth": 2
      },
      {
        "kind": "label",
        "x": 387,
        "y": 111,
        "text_hi": "यूकैरियोटिक",
        "text_en": "Eukaryotic",
        "fill": "#065F46",
        "fontSize": 11,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "arrow",
        "x1": 330,
        "y1": 122,
        "x2": 195,
        "y2": 182,
        "stroke": "#059669",
        "strokeWidth": 1.8
      },
      {
        "kind": "arrow",
        "x1": 375,
        "y1": 122,
        "x2": 330,
        "y2": 182,
        "stroke": "#D97706",
        "strokeWidth": 1.8
      },
      {
        "kind": "arrow",
        "x1": 430,
        "y1": 122,
        "x2": 475,
        "y2": 182,
        "stroke": "#15803D",
        "strokeWidth": 1.8
      },
      {
        "kind": "rect",
        "x": 130,
        "y": 186,
        "width": 125,
        "height": 56,
        "rx": 8,
        "fill": "#DCFCE7",
        "stroke": "#059669",
        "strokeWidth": 2
      },
      {
        "kind": "label",
        "x": 192,
        "y": 232,
        "text_hi": "एककोशिकीय",
        "text_en": "Unicellular",
        "fill": "#065F46",
        "fontSize": 10,
        "anchor": "middle"
      },
      {
        "kind": "rect",
        "x": 270,
        "y": 186,
        "width": 125,
        "height": 56,
        "rx": 8,
        "fill": "#FEF3C7",
        "stroke": "#D97706",
        "strokeWidth": 2
      },
      {
        "kind": "label",
        "x": 332,
        "y": 232,
        "text_hi": "काइटिन · मृतजीवी",
        "text_en": "Chitin · Saprophyte",
        "fill": "#B45309",
        "fontSize": 10,
        "anchor": "middle"
      },
      {
        "kind": "rect",
        "x": 410,
        "y": 186,
        "width": 140,
        "height": 56,
        "rx": 8,
        "fill": "#BBF7D0",
        "stroke": "#15803D",
        "strokeWidth": 2
      },
      {
        "kind": "label",
        "x": 480,
        "y": 232,
        "text_hi": "सेलुलोस · स्वपोषी",
        "text_en": "Cellulose · Autotroph",
        "fill": "#166534",
        "fontSize": 10,
        "anchor": "middle"
      },
      {
        "kind": "circle",
        "cx": 97,
        "cy": 112,
        "r": 9,
        "fill": "#1E3A8A"
      },
      {
        "kind": "label",
        "x": 97,
        "y": 84,
        "text_hi": "(1)",
        "text_en": "(1)",
        "fill": "#1E3A8A",
        "fontSize": 13,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "circle",
        "cx": 192,
        "cy": 205,
        "r": 9,
        "fill": "#059669"
      },
      {
        "kind": "label",
        "x": 192,
        "y": 176,
        "text_hi": "(2)",
        "text_en": "(2)",
        "fill": "#059669",
        "fontSize": 13,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "circle",
        "cx": 332,
        "cy": 205,
        "r": 9,
        "fill": "#D97706"
      },
      {
        "kind": "label",
        "x": 332,
        "y": 176,
        "text_hi": "(3)",
        "text_en": "(3)",
        "fill": "#D97706",
        "fontSize": 13,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "circle",
        "cx": 480,
        "cy": 205,
        "r": 9,
        "fill": "#15803D"
      },
      {
        "kind": "label",
        "x": 480,
        "y": 176,
        "text_hi": "(4)",
        "text_en": "(4)",
        "fill": "#15803D",
        "fontSize": 13,
        "anchor": "middle",
        "bold": true
      }
    ]
  },
  "hotspots": [
    {
      "id": "h1",
      "x": 97,
      "y": 112,
      "label_code": "1",
      "answer_hi": "मोनेरा (Monera)",
      "answer_en": "Monera",
      "options_hi": [
        "मोनेरा (Monera)",
        "प्रोटिस्टा (Protista)",
        "फंजाई (Fungi)",
        "प्लांटी (Plantae)"
      ],
      "options_en": [
        "Monera",
        "Protista",
        "Fungi",
        "Plantae"
      ]
    },
    {
      "id": "h2",
      "x": 192,
      "y": 205,
      "label_code": "2",
      "answer_hi": "प्रोटिस्टा (Protista)",
      "answer_en": "Protista",
      "options_hi": [
        "मोनेरा (Monera)",
        "प्रोटिस्टा (Protista)",
        "फंजाई (Fungi)",
        "प्लांटी (Plantae)"
      ],
      "options_en": [
        "Monera",
        "Protista",
        "Fungi",
        "Plantae"
      ]
    },
    {
      "id": "h3",
      "x": 332,
      "y": 205,
      "label_code": "3",
      "answer_hi": "फंजाई (Fungi)",
      "answer_en": "Fungi",
      "options_hi": [
        "मोनेरा (Monera)",
        "प्रोटिस्टा (Protista)",
        "फंजाई (Fungi)",
        "प्लांटी (Plantae)"
      ],
      "options_en": [
        "Monera",
        "Protista",
        "Fungi",
        "Plantae"
      ]
    },
    {
      "id": "h4",
      "x": 480,
      "y": 205,
      "label_code": "4",
      "answer_hi": "प्लांटी (Plantae)",
      "answer_en": "Plantae",
      "options_hi": [
        "मोनेरा (Monera)",
        "प्रोटिस्टा (Protista)",
        "फंजाई (Fungi)",
        "प्लांटी (Plantae)"
      ],
      "options_en": [
        "Monera",
        "Protista",
        "Fungi",
        "Plantae"
      ]
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000029-0013-4000-8000-000000000005', 'bseb-9-sci', 'bseb-9-sci-ch13', 'Binomial Nomenclature Rule', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB Class 9',
    'द्विनाम पद्धति के नियम का सही वाक्य बनाने हेतु शब्दों को क्रमबद्ध करें:',
    'Arrange the tokens in exact order to state the rule of binomial nomenclature:',
    NULL, NULL,
    'प्रत्येक वैज्ञानिक नाम में पहले वंश (Genus) और फिर जाति (species) होती है।', 'Every scientific name consists of a Genus name followed by a species name.',
    'सही नियम: "Every scientific name consists of a genus name followed by a species name"।', 'Exact rule: "Every scientific name consists of a genus name followed by a species name".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "द्विनाम पद्धति का नियम बनाएँ",
  "prompt_en": "Build the rule of binomial nomenclature",
  "grammar_formula": "Scientific name = Genus name + followed by + species name",
  "tokens": [
    "Every",
    "scientific",
    "name",
    "consists",
    "of",
    "a",
    "genus",
    "name",
    "followed",
    "by",
    "a",
    "species",
    "name"
  ],
  "distractors": [
    "kingdom",
    "phylum",
    "common"
  ],
  "correct_sentence": "Every scientific name consists of a genus name followed by a species name",
  "pronunciation_hi": "एवरी साइंटिफिक नेम कंसिस्ट्स ऑफ ए जीनस नेम फॉलोड बाइ ए स्पीशीज नेम"
}$json$::jsonb,
    true
  ),
  (
    '10000029-0013-4000-8000-000000000006', 'bseb-9-sci', 'bseb-9-sci-ch13', 'Gangetic Dolphin Classification', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB Class 9',
    'पटना में गंगा नदी में दिखाई देने वाली डॉल्फिन (सोंस) को किस कशेरुकी वर्ग में रखा जाएगा और क्यों?',
    'Which vertebrate class does Bihar’s Gangetic River Dolphin belong to, and why?',
    NULL, NULL,
    'यह जल में रहती है पर गलफड़ों से नहीं, फेफड़ों से साँस लेती है और बच्चों को दूध पिलाती है।', 'Although aquatic, it breathes air with lungs and nurses its young with milk.',
    'गंगा डॉल्फिन स्तनपाई (Mammalia) वर्ग की है क्योंकि यह समतापी है, फेफड़ों से साँस लेती है, 4-कक्षीय हृदय रखती है और स्तन ग्रंथियों से शिशु को दूध पिलाती है।', 'The Gangetic dolphin is a Mammal (Mammalia): warm-blooded, breathes with lungs, has a 4-chambered heart, and nurses young with mammary glands.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "PROMPT_BUILDER",
  "scene_title_hi": "पटना गंगा तट — राष्ट्रीय जलीय जीव वर्गीकरण लैब",
  "scene_title_en": "Patna Ganga Ghat — Aquatic Vertebrate Classification Lab",
  "prompt_hi": "विक्रमशिला डॉल्फिन अभयारण्य (भागलपुर) की यात्रा में छात्रों ने गंगा डॉल्फिन को पानी की सतह पर साँस लेने आते देखा। इसे किस वर्ग में रखा जाएगा?",
  "prompt_en": "During a trip to Vikramshila Dolphin Sanctuary (Bhagalpur), students watched a Gangetic dolphin surface to breathe air. Which class does it belong to?",
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "मत्स्य (Pisces) — क्योंकि यह पूरी तरह गंगा जल में रहती है",
      "label_en": "Pisces — because it lives entirely inside the Ganga river"
    },
    {
      "id": "c2",
      "icon": "PenTool",
      "label_hi": "उभयचर (Amphibia) — क्योंकि यह हवा व पानी दोनों का उपयोग करती है",
      "label_en": "Amphibia — because it uses both water and air"
    },
    {
      "id": "c3",
      "icon": "Search",
      "label_hi": "स्तनपाई (Mammalia) — समतापी, 4-कक्षीय हृदय, फेफड़े व स्तन ग्रंथियाँ",
      "label_en": "Mammalia — warm-blooded, 4-chambered heart, lungs & mammary glands"
    },
    {
      "id": "c4",
      "icon": "Sparkles",
      "label_hi": "सरीसृप (Reptilia) — क्योंकि इसके शरीर पर मोटे शल्क होते हैं",
      "label_en": "Reptilia — because it has dry thick scales"
    }
  ],
  "correct_choice_id": "c3"
}$json$::jsonb,
    true
  ),
  (
    '10000029-0013-4000-8000-000000000007', 'bseb-9-sci', 'bseb-9-sci-ch13', 'Whittaker 5 Kingdoms', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'सजीवों का पाँच जगत (Five-Kingdom) वर्गीकरण किस वैज्ञानिक ने प्रस्तावित किया था?',
    'Which scientist proposed the Five-Kingdom classification of living organisms?',
    $json$[{"key":"A","text_hi":"रॉबर्ट व्हिटेकर (1969)","text_en":"Robert Whittaker (1969)"},{"key":"B","text_hi":"रॉबर्ट हुक","text_en":"Robert Hooke"},{"key":"C","text_hi":"चार्ल्स डार्विन","text_en":"Charles Darwin"},{"key":"D","text_hi":"अर्नेस्ट हेकेल","text_en":"Ernst Haeckel"}]$json$::jsonb, 'A',
    'इन्होंने मोनेरा, प्रोटिस्टा, फंजाई, प्लांटी और एनिमेलिया 5 जगत बनाए।', 'He defined Monera, Protista, Fungi, Plantae, and Animalia.',
    'रॉबर्ट व्हिटेकर ने 1969 में 5-जगत वर्गीकरण प्रणाली प्रस्तुत की।', 'Robert Whittaker proposed the five-kingdom system in 1969.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0013-4000-8000-000000000008', 'bseb-9-sci', 'bseb-9-sci-ch13', 'Plant Amphibians', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'निम्नलिखित में से किस पादप प्रभाग को "पादप वर्ग का उभयचर" (Amphibians of Plant Kingdom) कहा जाता है?',
    'Which division of Plantae is known as the "Amphibians of the Plant Kingdom"?',
    $json$[{"key":"A","text_hi":"थैलोफाइटा","text_en":"Thallophyta"},{"key":"B","text_hi":"ब्रायोफाइटा","text_en":"Bryophyta"},{"key":"C","text_hi":"टेरिडोफाइटा","text_en":"Pteridophyta"},{"key":"D","text_hi":"जिम्नोस्पर्म","text_en":"Gymnosperms"}]$json$::jsonb, 'B',
    'मॉस और मार्केंशिया इसके उदाहरण हैं।', 'Moss and Marchantia belong to this division.',
    'ब्रायोफाइटा नम स्थल पर उगते हैं पर निषेचन हेतु जल आवश्यक होने से इन्हें पादप वर्ग का उभयचर कहते हैं।', 'Bryophytes grow on damp land yet require water for fertilisation, earning the title plant amphibians.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0013-4000-8000-000000000009', 'bseb-9-sci', 'bseb-9-sci-ch13', 'Largest Animal Phylum', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'जन्तु जगत (Animalia) का सबसे बड़ा संघ कौन-सा है?',
    'Which is the largest phylum in the animal kingdom (Animalia)?',
    $json$[{"key":"A","text_hi":"मोलस्का","text_en":"Mollusca"},{"key":"B","text_hi":"एनेलिडा","text_en":"Annelida"},{"key":"C","text_hi":"आर्थ्रोपोडा","text_en":"Arthropoda"},{"key":"D","text_hi":"कॉर्डेटा","text_en":"Chordata"}]$json$::jsonb, 'C',
    'इसमें जुड़े हुए पैरों वाले कीट, मकड़ियाँ व झींगे आते हैं।', 'It includes jointed-legged insects, spiders, and prawns.',
    'आर्थ्रोपोडा जन्तु जगत का सबसे विशाल संघ है।', 'Arthropoda is the largest phylum of Animalia.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0013-4000-8000-000000000010', 'bseb-9-sci', 'bseb-9-sci-ch13', '4-Chambered Reptile', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    'निम्नलिखित में से किस सरीसृप (Reptile) में अपवादस्वरूप **4-कक्षीय हृदय** पाया जाता है?',
    'Which reptile uniquely possesses a **4-chambered heart**?',
    $json$[{"key":"A","text_hi":"छिपकली","text_en":"Lizard"},{"key":"B","text_hi":"कछुआ","text_en":"Turtle"},{"key":"C","text_hi":"नाग (साँप)","text_en":"Cobra (Snake)"},{"key":"D","text_hi":"मगरमच्छ (Crocodile)","text_en":"Crocodile"}]$json$::jsonb, 'D',
    'यह नदियों में पाया जाने वाला विशाल सरीसृप है।', 'It is a large aquatic reptile found in rivers.',
    'अधिकांश सरीसृपों में 3-कक्षीय हृदय होता है, पर मगरमच्छ में 4-कक्षीय हृदय होता है।', 'While most reptiles have 3 heart chambers, crocodiles have a 4-chambered heart.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0013-4000-8000-000000000011', 'bseb-9-sci', 'bseb-9-sci-ch13', 'Fungal Cell Wall', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    'कवक (Fungi) जगत के जीवों की कोशिका भित्ति किस जटिल शर्करा से बनी होती है?',
    'The cell walls of organisms in Kingdom Fungi are composed of which tough complex sugar?',
    $json$[{"key":"A","text_hi":"काइटिन (Chitin)","text_en":"Chitin"},{"key":"B","text_hi":"सेलुलोस","text_en":"Cellulose"},{"key":"C","text_hi":"स्टार्च","text_en":"Starch"},{"key":"D","text_hi":"ग्लाइकोजन","text_en":"Glycogen"}]$json$::jsonb, 'A',
    'पादपों में सेलुलोस होती है, पर कवकों में एक भिन्न जटिल शर्करा होती है।', 'Plants have cellulose, whereas fungi have a distinct tough sugar.',
    'कवकों की कोशिका भित्ति काइटिन (Chitin) नामक कठोर जटिल शर्करा की बनी होती है।', 'Fungal cell walls are made of chitin.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0013-4000-8000-000000000012', 'bseb-9-sci', 'bseb-9-sci-ch13', 'First Vascular Plants', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    'संवहन ऊतक (जाइलम व फ्लोएम) सर्वप्रथम किस पादप प्रभाग में विकसित हुए?',
    'Vascular tissues (xylem and phloem) first evolved in which plant division?',
    $json$[{"key":"A","text_hi":"थैलोफाइटा","text_en":"Thallophyta"},{"key":"B","text_hi":"टेरिडोफाइटा (फर्न, मार्सीलिया)","text_en":"Pteridophyta (Ferns, Marsilea)"},{"key":"C","text_hi":"ब्रायोफाइटा (मॉस)","text_en":"Bryophyta (Moss)"},{"key":"D","text_hi":"कवक (Fungi)","text_en":"Fungi"}]$json$::jsonb, 'B',
    'ये बीजरहित पौधे हैं जिनमें फर्न और मार्सीलिया आते हैं।', 'These seedless plants include ferns and Marsilea.',
    'टेरिडोफाइटा में सर्वप्रथम वास्तविक जड़, तना, पत्ती तथा संवहन ऊतक विकसित हुए।', 'Pteridophyta is the first plant division to possess true roots, stems, leaves, and vascular tissues.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0013-4000-8000-000000000013', 'bseb-9-sci', 'bseb-9-sci-ch13', 'Egg-Laying Mammals', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'निम्नलिखित में से कौन अंडे देने वाले स्तनपाई (Egg-laying Mammals) का सही जोड़ा है?',
    'Which pair correctly names egg-laying mammals?',
    $json$[{"key":"A","text_hi":"कंगारू और चमगादड़","text_en":"Kangaroo and Bat"},{"key":"B","text_hi":"व्हेल और डॉल्फिन","text_en":"Whale and Dolphin"},{"key":"C","text_hi":"प्लैटीपस और एकिडना","text_en":"Platypus and Echidna"},{"key":"D","text_hi":"पेंगुइन और शुतुरमुर्ग","text_en":"Penguin and Ostrich"}]$json$::jsonb, 'C',
    'अधिकांश स्तनपाई शिशु को जन्म देते हैं, केवल ये दो अंडे देते हैं।', 'Most mammals give live birth, except these two iconic exceptions.',
    'प्लैटीपस और एकिडना अंडे देने वाले स्तनपाई हैं।', 'Platypus and Echidna are egg-laying mammals.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0013-4000-8000-000000000014', 'bseb-9-sci', 'bseb-9-sci-ch13', 'Starfish Phylum', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'स्टारफिश (तारा मछली) और समुद्री अर्चिन किस जन्तु संघ के सदस्य हैं?',
    'Starfish and sea urchin belong to which animal phylum?',
    $json$[{"key":"A","text_hi":"मत्स्य (Pisces)","text_en":"Pisces"},{"key":"B","text_hi":"मोलस्का","text_en":"Mollusca"},{"key":"C","text_hi":"सीलेंटरेटा","text_en":"Coelenterata"},{"key":"D","text_hi":"इकाइनोडर्मेटा (काँटेदार त्वचा)","text_en":"Echinodermata (Spiny-skinned)"}]$json$::jsonb, 'D',
    'ग्रीक में Echinos का अर्थ काँटा और Derma का अर्थ त्वचा है।', 'In Greek, Echinos means spiny and Derma means skin.',
    'स्टारफिश व समुद्री अर्चिन काँटेदार त्वचा वाले पूर्णतः समुद्री संघ इकाइनोडर्मेटा के सदस्य हैं।', 'Starfish and sea urchins belong to the exclusively marine spiny-skinned phylum Echinodermata.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0013-4000-8000-000000000015', 'bseb-9-sci', 'bseb-9-sci-ch13', 'Binomial Nomenclature Founder', 'EXAM_ONLY', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'जीवों के नामकरण की द्विनाम पद्धति (Binomial Nomenclature) किसने प्रारंभ की थी?',
    'Who introduced the Binomial Nomenclature system for naming organisms?',
    $json$[{"key":"A","text_hi":"कैरोलस लीनियस","text_en":"Carolus Linnaeus"},{"key":"B","text_hi":"चार्ल्स डार्विन","text_en":"Charles Darwin"},{"key":"C","text_hi":"रॉबर्ट व्हिटेकर","text_en":"Robert Whittaker"},{"key":"D","text_hi":"ग्रेगर मेंडल","text_en":"Gregor Mendel"}]$json$::jsonb, 'A',
    'इन्हें वर्गिकी का जनक (Father of Taxonomy) भी कहा जाता है।', 'He is also celebrated as the Father of Taxonomy.',
    'कैरोलस लीनियस ने वंश + जाति आधारित द्विनाम पद्धति शुरू की।', 'Carolus Linnaeus established binomial nomenclature using Genus + species.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0013-4000-8000-000000000016', 'bseb-9-sci', 'bseb-9-sci-ch13', 'Naked Seeds Gymnosperms', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Class 9',
    'पाइनस (चीड़) और साइकस जैसे नग्न बीज (Naked Seeds) उत्पन्न करने वाले पौधे किस प्रभाग में आते हैं?',
    'Plants producing naked seeds such as Pinus and Cycas belong to:',
    $json$[{"key":"A","text_hi":"एंजियोस्पर्म","text_en":"Angiosperms"},{"key":"B","text_hi":"जिम्नोस्पर्म","text_en":"Gymnosperms"},{"key":"C","text_hi":"ब्रायोफाइटा","text_en":"Bryophyta"},{"key":"D","text_hi":"थैलोफाइटा","text_en":"Thallophyta"}]$json$::jsonb, 'B',
    'ग्रीक में "Gymno" का अर्थ नग्न होता है।', 'In Greek, "Gymno" means naked.',
    'जिम्नोस्पर्म पौधों के बीज फल के भीतर बंद न होकर नग्न होते हैं (उदा. पाइनस, साइकस)।', 'Gymnosperms bear naked seeds not enclosed inside fruits (e.g., Pinus, Cycas).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0013-4000-8000-000000000017', 'bseb-9-sci', 'bseb-9-sci-ch13', 'Filarial Worm Phylum', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Class 9',
    'एस्केरिस (गोलकृमि) और हाथीपाँव (फाइलेरिया) उत्पन्न करने वाला वुचेरेरिया किस संघ के जीव हैं?',
    'Ascaris (roundworm) and Wuchereria (causing elephantiasis) belong to which phylum?',
    $json$[{"key":"A","text_hi":"एनेलिडा","text_en":"Annelida"},{"key":"B","text_hi":"प्लैटीहेल्मिन्थीज़","text_en":"Platyhelminthes"},{"key":"C","text_hi":"निमेटोडा (कूटगुहा बेलनाकार कृमि)","text_en":"Nematoda (Pseudocoelomate roundworms)"},{"key":"D","text_hi":"पोरीफेरा","text_en":"Porifera"}]$json$::jsonb, 'C',
    'इनका शरीर बेलनाकार होता है और इनमें कूटगुहा (Pseudocoelom) होती है।', 'They are cylindrical roundworms with a pseudocoelom.',
    'गोलकृमि (एस्केरिस) व फाइलेरिया कृमि (वुचेरेरिया) निमेटोडा संघ के सदस्य हैं।', 'Roundworms (Ascaris) and filarial worms (Wuchereria) belong to Phylum Nematoda.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0013-4000-8000-000000000018', 'bseb-9-sci', 'bseb-9-sci-ch13', 'Basic Unit of Taxonomy', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'वर्गिकी पदानुक्रम (Taxonomic Hierarchy) की सबसे छोटी और आधारभूत इकाई कौन-सी है?',
    'Which is the smallest and basic unit of taxonomic classification?',
    $json$[{"key":"A","text_hi":"जगत (Kingdom)","text_en":"Kingdom"},{"key":"B","text_hi":"वंश (Genus)","text_en":"Genus"},{"key":"C","text_hi":"कुल (Family)","text_en":"Family"},{"key":"D","text_hi":"जाति (Species)","text_en":"Species"}]$json$::jsonb, 'D',
    'समान लक्षण वाले वे जीव जो आपस में प्रजनन कर जननक्षम संतान उत्पन्न कर सकें।', 'Group of similar organisms capable of interbreeding to produce fertile offspring.',
    'जाति (Species) वर्गीकरण की आधारभूत इकाई है।', 'Species is the fundamental basic unit of biological classification.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0013-4000-8000-000000000019', 'bseb-9-sci', 'bseb-9-sci-ch13', 'Binomial Nomenclature Rules', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB Class 9',
    'द्विनाम पद्धति (Binomial Nomenclature) क्या है? इसके दो प्रमुख नियम तथा एक उदाहरण लिखें।',
    'What is Binomial Nomenclature? State two key conventions and give one example.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    '1. **परिभाषा:** कैरोलस लीनियस द्वारा दी गई विश्वस्तरीय वैज्ञानिक नामकरण प्रणाली जिसमें प्रत्येक जीव का नाम दो शब्दों — **वंश (Genus)** और **जाति (Species)** से मिलकर बनता है।
2. **दो नियम व उदाहरण:** (क) वंश का पहला अक्षर **बड़े अक्षर (Capital)** से और जाति का पहला अक्षर **छोटे अक्षर (small)** से शुरू होता है। (ख) छपाई में इसे *इटैलिक* में तथा हाथ से लिखने पर दोनों को अलग-अलग रेखांकित किया जाता है। उदाहरण: मनुष्य — *Homo sapiens*।', '1. **Definition:** Universal scientific naming system introduced by Carolus Linnaeus where every organism receives a two-word name comprising its **Genus** and **species**.
2. **Two Conventions & Example:** (a) Genus starts with a **capital letter** while species starts with a **small letter**. (b) Printed in *italics* or underlined separately when handwritten. Example: Human — *Homo sapiens*.',
    $json$[{"cue_hi":"कैरोलस लीनियस = वंश (Genus) + जाति (species)","cue_en":"Carolus Linnaeus = Genus + species"},{"cue_hi":"Capital Genus, small species, italics/underline (*Homo sapiens*)","cue_en":"Capital Genus, small species, italics/underline (*Homo sapiens*)"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"द्विनाम पद्धति की सटीक परिभाषा व लीनियस का उल्लेख","criterion_en":"Definition of binomial nomenclature crediting Linnaeus"},{"step_no":2,"marks":1,"criterion_hi":"दो सटीक लेखन नियम तथा एक प्रामाणिक उदाहरण","criterion_en":"Two valid naming rules plus one correct scientific name"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0013-4000-8000-000000000020', 'bseb-9-sci', 'bseb-9-sci-ch13', 'Five Classes of Vertebrates', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB Class 9',
    'कशेरुकी (Vertebrata) के पाँचों वर्गों (मत्स्य, उभयचर, सरीसृप, पक्षी व स्तनपाई) की प्रमुख विशेषताओं का उदाहरण सहित वर्णन करें।',
    'Describe the main characteristic features of all five classes of Vertebrata (Pisces, Amphibia, Reptilia, Aves, Mammalia) with examples.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    '### कशेरुकी (Vertebrata) के 5 वर्ग
1. **मत्स्य (Pisces):** पूर्णतः जलीय, त्वचा पर शल्क, क्लोम (Gills) से श्वसन, **2-कक्षीय हृदय**, असमतापी, अंडे देना। उदाहरण: रोहू, शार्क।
2. **उभयचर (Amphibia):** जल व स्थल दोनों में वास, चिकनी श्लेष्मायुक्त त्वचा (शल्क नहीं), क्लोम/फेफड़े/त्वचा से श्वसन, **3-कक्षीय हृदय**, असमतापी। उदाहरण: मेंढक, टोड।
3. **सरीसृप (Reptilia):** शुष्क शल्कयुक्त त्वचा, फेफड़ों से श्वसन, **3-कक्षीय हृदय** (अपवाद: **मगरमच्छ में 4 कक्ष**), असमतापी, स्थल पर कठोर कवच वाले अंडे। उदाहरण: साँप, छिपकली, मगरमच्छ।
4. **पक्षी (Aves):** **समतापी (Warm-blooded)**, **4-कक्षीय हृदय**, शरीर पर पंख, उड़ने हेतु अग्रपाद डैनों में रूपांतरित व खोखली अस्थियाँ, अंडज। उदाहरण: कबूतर, गौरैया।
5. **स्तनपाई (Mammalia):** **समतापी**, **4-कक्षीय हृदय**, नवजात को पोषण हेतु **स्तन ग्रंथियाँ**, त्वचा पर बाल व स्वेद ग्रंथियाँ, अधिकांश शिशु जन्म (जरायुज; अपवाद अंडज: प्लैटीपस, एकिडना)। उदाहरण: मनुष्य, गंगा डॉल्फिन, चमगादड़।', '### Five Classes of Vertebrata
1. **Pisces:** Exclusively aquatic, scaly skin, gill respiration, **2-chambered heart**, cold-blooded, egg-laying. Examples: Rohu, Shark.
2. **Amphibia:** Live on damp land and water, smooth moist mucus skin without scales, respire via gills/lungs/skin, **3-chambered heart**, cold-blooded. Examples: Frog, Toad.
3. **Reptilia:** Dry scaly skin, lung respiration, **3-chambered heart** (exception: **Crocodile has 4**), cold-blooded, tough-shelled eggs on land. Examples: Snake, Lizard, Crocodile.
4. **Aves:** **Warm-blooded**, **4-chambered heart**, feathers, forelimbs modified into wings, hollow light bones, egg-laying. Examples: Pigeon, Sparrow.
5. **Mammalia:** **Warm-blooded**, **4-chambered heart**, **mammary glands** for milk, body hair and sweat glands, mostly viviparous (exceptions: Platypus, Echidna lay eggs). Examples: Human, Gangetic dolphin, Bat.',
    $json$[{"cue_hi":"हृदय कक्ष: मत्स्य 2, उभयचर 3, सरीसृप 3 (मगरमच्छ 4), पक्षी 4, स्तनपाई 4","cue_en":"Hearts: Pisces 2, Amphibia 3, Reptilia 3 (Croc 4), Aves 4, Mammalia 4"},{"cue_hi":"पहले 3 असमतापी (Cold-blooded); अंतिम 2 समतापी (Warm-blooded)","cue_en":"First 3 cold-blooded; last 2 warm-blooded"},{"cue_hi":"अपवाद: मगरमच्छ (4 कक्ष), प्लैटीपस/एकिडना (अंडज स्तनपाई)","cue_en":"Exceptions: Crocodile (4-chamber), Platypus/Echidna (egg-laying mammals)"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"मत्स्य (Pisces) के लक्षण, 2-कक्षीय हृदय व उदाहरण","criterion_en":"Pisces features, 2-chambered heart & examples"},{"step_no":2,"marks":1,"criterion_hi":"उभयचर (Amphibia) के लक्षण, 3-कक्षीय हृदय व उदाहरण","criterion_en":"Amphibia features, 3-chambered heart & examples"},{"step_no":3,"marks":1,"criterion_hi":"सरीसृप (Reptilia) के लक्षण, मगरमच्छ अपवाद व उदाहरण","criterion_en":"Reptilia features, crocodile exception & examples"},{"step_no":4,"marks":2,"criterion_hi":"पक्षी (Aves) व स्तनपाई (Mammalia) — समतापी, 4-कक्षीय हृदय, स्तन ग्रंथियाँ व उदाहरण","criterion_en":"Aves & Mammalia — warm-blooded, 4-chambered heart, mammary glands & examples"}]$json$::jsonb,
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
-- CHAPTER 14: BSEB-9-SCI-CH14 — Why Do We Fall Ill?
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-9-sci-ch14',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: हम बीमार क्यों होते हैं?",
  "title_en": "30-Second Mindmap: Why Do We Fall Ill?",
  "read_time_seconds": 30,
  "central_node": {
    "id": "sci9-14-root",
    "label_hi": "स्वास्थ्य एवं रोग",
    "label_en": "Health & Diseases",
    "subtitle_hi": "शारीरिक, मानसिक व सामाजिक कुशलता · रोकथाम इलाज से बेहतर",
    "subtitle_en": "Physical, Mental & Social Well-being · Prevention Beats Cure"
  },
  "branches": [
    {
      "id": "sci9-14-b1",
      "label_hi": "1. स्वास्थ्य तथा तीव्र बनाम दीर्घकालिक रोग",
      "label_en": "1. Health & Acute vs Chronic",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "sci9-14-b1-1",
          "label_hi": "स्वास्थ्य बनाम रोगमुक्त",
          "label_en": "Healthy vs Disease-free",
          "detail_hi": "स्वास्थ्य = शारीरिक + मानसिक + सामाजिक कुशलता (स्वच्छता, पोषण, समाज)।",
          "detail_en": "Health = physical + mental + social well-being (hygiene, nutrition, community)."
        },
        {
          "id": "sci9-14-b1-2",
          "label_hi": "तीव्र (कम अवधि) व दीर्घकालिक (लंबी अवधि)",
          "label_en": "Acute (Short) & Chronic (Long-term)",
          "detail_hi": "तीव्र: सर्दी-जुकाम; दीर्घकालिक: क्षयरोग (TB), हाथीपाँव (फाइलेरिया), मधुमेह।",
          "detail_en": "Acute: common cold; Chronic: TB, elephantiasis, diabetes."
        }
      ]
    },
    {
      "id": "sci9-14-b2",
      "label_hi": "2. संक्रामक कारक (रोगाणु वर्ग)",
      "label_en": "2. Infectious Pathogens",
      "color": "#059669",
      "children": [
        {
          "id": "sci9-14-b2-1",
          "label_hi": "वायरस, बैक्टीरिया व कवक",
          "label_en": "Virus, Bacteria & Fungi",
          "detail_hi": "वायरस (डेंगू, एड्स, जुकाम); बैक्टीरिया (टाइफाइड, हैजा, TB); कवक (दाद)।",
          "detail_en": "Virus (dengue, AIDS, cold); Bacteria (typhoid, cholera, TB); Fungi (ringworm)."
        },
        {
          "id": "sci9-14-b2-2",
          "label_hi": "प्रोटोजोआ व कृमि (बिहार प्रमुख रोग)",
          "label_en": "Protozoa & Worms (Bihar Focus)",
          "detail_hi": "मलेरिया (प्लाज्मोडियम), कालाजार (लीश्मैनिया), निद्रा रोग (ट्रिपेनोसोमा), हाथीपाँव।",
          "detail_en": "Malaria (Plasmodium), Kala-azar (Leishmania), sleeping sickness, filariasis."
        }
      ]
    },
    {
      "id": "sci9-14-b3",
      "label_hi": "3. संचरण माध्यम व उपचार सिद्धांत",
      "label_en": "3. Spread & Principles of Treatment",
      "color": "#D97706",
      "children": [
        {
          "id": "sci9-14-b3-1",
          "label_hi": "वायु, जल, लैंगिक व रोगवाहक (Vectors)",
          "label_en": "Air, Water, Sexual & Vectors",
          "detail_hi": "मादा एनोफिलीज (मलेरिया), एडीज (डेंगू), बालू मक्खी (कालाजार), संदूषित जल (हैजा)।",
          "detail_en": "Female Anopheles (malaria), Aedes (dengue), sandfly (kala-azar), water (cholera)."
        },
        {
          "id": "sci9-14-b3-2",
          "label_hi": "एंटीबायोटिक केवल बैक्टीरिया पर प्रभावी",
          "label_en": "Antibiotics Work Only on Bacteria",
          "detail_hi": "पेनिसिलिन बैक्टीरिया की कोशिका भित्ति रोकता है; वायरस में भित्ति नहीं होती।",
          "detail_en": "Penicillin blocks bacterial cell-wall synthesis; viruses lack this pathway."
        }
      ]
    },
    {
      "id": "sci9-14-b4",
      "label_hi": "4. रोकथाम, प्रतिरक्षा व टीकाकरण",
      "label_en": "4. Prevention, Immunity & Vaccines",
      "color": "#7C3AED",
      "children": [
        {
          "id": "sci9-14-b4-1",
          "label_hi": "सामान्य रोकथाम (स्वच्छता)",
          "label_en": "General Prevention (Hygiene)",
          "detail_hi": "उबला पानी, मच्छरदानी, जलजमाव हटाना, संतुलित आहार व हवादार घर।",
          "detail_en": "Clean drinking water, mosquito nets, zero stagnant water, balanced nutrition."
        },
        {
          "id": "sci9-14-b4-2",
          "label_hi": "विशिष्ट रोकथाम — टीकाकरण (एडवर्ड जेनर)",
          "label_en": "Specific Prevention — Vaccines (Jenner)",
          "detail_hi": "चेचक का पहला टीका (जेनर); BCG (TB), पोलियो, टिटनेस, डिप्थीरिया, खसरा।",
          "detail_en": "First smallpox vaccine (Jenner); BCG (TB), Polio, Tetanus, Diphtheria, Measles."
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "sci9-14-sec1-health-acute-chronic",
    "order": 1,
    "heading_hi": "1. स्वास्थ्य का अर्थ, रोगमुक्त होना तथा तीव्र बनाम दीर्घकालिक रोग",
    "heading_en": "1. Meaning of Health, Disease-Free State & Acute vs Chronic Diseases",
    "analogy_hi": "जैसे किसी गायक के गले में कोई बीमारी न होने पर भी यदि वह लगातार तनाव में रहे तो अच्छा नहीं गा सकता — ठीक वैसे ही **रोगमुक्त होना** और **स्वस्थ होना** एक नहीं है! पूर्ण स्वास्थ्य के लिए स्वच्छ गाँव-मोहल्ला, साफ पेयजल और खुशहाल मन तीनों जरूरी हैं।",
    "analogy_en": "Even without an infection, a stressed singer cannot perform well — similarly, being **disease-free** is not enough to be **healthy**! True health demands clean surroundings, safe drinking water, good food, and a peaceful mind.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "तीव्र (Acute) बनाम दीर्घकालिक (Chronic) रोग — तुलना",
      "title_en": "Acute vs Chronic Diseases — Complete Comparison",
      "caption_hi": "दीर्घकालिक रोगों का सामान्य स्वास्थ्य, वजन व पढ़ाई पर बहुत गहरा और लंबा प्रभाव पड़ता है।",
      "caption_en": "Chronic diseases inflict severe, prolonged damage on overall health, weight, and learning.",
      "headers_hi": [
        "आधार",
        "तीव्र रोग (Acute Diseases)",
        "दीर्घकालिक रोग (Chronic Diseases)"
      ],
      "headers_en": [
        "Basis",
        "Acute Diseases",
        "Chronic Diseases"
      ],
      "rows": [
        {
          "cells_hi": [
            "अवधि",
            "बहुत कम समय (कुछ दिन) तक रहते हैं",
            "लंबे समय (महीनों, वर्षों या आजीवन) तक रहते हैं"
          ],
          "cells_en": [
            "Duration",
            "Last for a very short period (a few days)",
            "Last for a long time (months, years, or lifetime)"
          ]
        },
        {
          "cells_hi": [
            "स्वास्थ्य पर प्रभाव",
            "सामान्य स्वास्थ्य पर स्थायी बुरा असर नहीं; वजन नहीं घटता",
            "वजन घटना, लगातार थकान व सामान्य स्वास्थ्य पर गहरा दुष्प्रभाव"
          ],
          "cells_en": [
            "Health Impact",
            "No major lasting harm; weight remains steady",
            "Severe weight loss, prolonged fatigue & major health decline"
          ]
        },
        {
          "cells_hi": [
            "उदाहरण",
            "सामान्य सर्दी-जुकाम, हल्का बुखार, सिरदर्द",
            "क्षयरोग (TB), हाथीपाँव (फाइलेरिया), मधुमेह, दमा, कैंसर"
          ],
          "cells_en": [
            "Examples",
            "Common cold, mild fever, headache",
            "Tuberculosis (TB), elephantiasis, diabetes, asthma, cancer"
          ]
        }
      ]
    },
    "concept_md_hi": "### स्वास्थ्य (Health) क्या है?\n- **विश्व स्वास्थ्य संगठन (WHO)** के अनुसार स्वास्थ्य वह अवस्था है जिसके अंतर्गत व्यक्ति **शारीरिक, मानसिक और सामाजिक** रूप से पूर्णतः कुशल हो।\n- **व्यक्तिगत बनाम सामुदायिक मुद्दे:** व्यक्तिगत स्वच्छता के साथ-साथ सामुदायिक सफाई (कूड़ा निस्तारण, स्वच्छ पेयजल, नालियों की सफाई) और आर्थिक-सामाजिक समानता भी स्वास्थ्य के लिए अनिवार्य हैं।\n\n### रोग के लक्षण (Symptoms) बनाम रोग के चिह्न (Signs)\n- **लक्षण (Symptoms):** जो रोगी स्वयं महसूस करता है (सिरदर्द, खांसी, चक्कर आना) — ये केवल यह बताते हैं कि कोई गड़बड़ी है, पर सटीक रोग नहीं।\n- **चिह्न (Signs):** जिनकी पहचान चिकित्सक जाँच (प्रयोगशाला परीक्षण, रक्त जाँच, थर्मामीटर) द्वारा करता है और रोग का सटीक निदान करता है।\n\n### रोग के कारणों के स्तर (Levels of Causes)\n- **तात्कालिक कारण (Immediate Cause):** रोग उत्पन्न करने वाला सूक्ष्मजीव (जैसे दस्त में वायरस/जीवाणु)।\n- **सहायक कारण (Contributory Causes):** आनुवंशिक भिन्नता, कुपोषण (पौष्टिक भोजन का अभाव), गरीबी तथा अस्वच्छ पेयजल।",
    "concept_md_en": "### What is Health?\n- According to **WHO**, health is a state of complete **physical, mental, and social** well-being.\n- **Personal & Community Issues:** Individual hygiene works only alongside community sanitation (garbage disposal, clean drinking water, drainage) and social harmony.\n\n### Symptoms vs Signs of Disease\n- **Symptoms:** Things we feel as being wrong (headache, cough, loose motions) — indicate illness without pinpointing the exact disease.\n- **Signs:** Specific measurable indicators detected by doctors and lab tests to pinpoint the exact disease.\n\n### Levels of Causes of Disease\n- **Immediate Cause:** The specific infectious agent (e.g., pathogen causing loose motions).\n- **Contributory Causes:** Poor nourishment (malnutrition), genetic vulnerability, poverty, and lack of clean public water supply.",
    "exam_tip_hi": "BSEB का लोकप्रिय 2-अंकीय प्रश्न: **\"तीव्र और दीर्घकालिक रोगों में से किसका सामान्य स्वास्थ्य पर अधिक बुरा प्रभाव पड़ता है और क्यों?\"** उत्तर: **दीर्घकालिक रोग (जैसे TB, हाथीपाँव)** क्योंकि ये लंबे समय तक शरीर को कमजोर करते हैं।",
    "exam_tip_en": "Popular 2-mark BSEB question: **\"Between acute and chronic diseases, which impacts general health more severely and why?\"** Answer: **Chronic diseases (TB, elephantiasis)** due to prolonged weakening.",
    "glossary_terms": [
      {
        "term_hi": "तीव्र रोग (Acute Disease)",
        "term_en": "Acute Disease",
        "pronunciation_hi": "एक्यूट डिजीज",
        "definition_hi": "कम अवधि तक रहने वाला रोग जिसका सामान्य स्वास्थ्य पर स्थायी दुष्प्रभाव नहीं पड़ता (जैसे सर्दी-जुकाम)।",
        "definition_en": "Short-duration illness causing no major lasting damage to general health (e.g., common cold)."
      },
      {
        "term_hi": "दीर्घकालिक रोग (Chronic Disease)",
        "term_en": "Chronic Disease",
        "pronunciation_hi": "क्रॉनिक डिजीज",
        "definition_hi": "लंबे समय या जीवन भर चलने वाला रोग जो वजन घटाकर शरीर को गंभीर रूप से कमजोर करता है (जैसे TB, फाइलेरिया)।",
        "definition_en": "Long-lasting or lifelong illness that severely weakens overall health (e.g., TB, filariasis)."
      }
    ],
    "quick_check": {
      "q_hi": "रोगमुक्त होना और स्वस्थ होना क्या एक ही बात है? एक पंक्ति में स्पष्ट करें।",
      "q_en": "Is being disease-free the same as being healthy? Explain in one line.",
      "answer_hi": "नहीं — रोगमुक्त होने का अर्थ केवल बीमारी का न होना है, जबकि स्वस्थ होने में शारीरिक, मानसिक और सामाजिक तीनों स्तरों की पूर्ण कुशलता शामिल है।",
      "answer_en": "No — disease-free merely means absence of illness, while being healthy requires full physical, mental, and social well-being."
    }
  },
  {
    "id": "sci9-14-sec2-pathogens",
    "order": 2,
    "heading_hi": "2. संक्रामक बनाम असंक्रामक रोग तथा 5 प्रमुख रोगाणु वर्ग (वायरस से कृमि तक)",
    "heading_en": "2. Infectious vs Non-Infectious Diseases & 5 Pathogen Classes",
    "analogy_hi": "बिहार में बरसात के बाद मच्छरों से **मलेरिया व डेंगू** और उत्तर बिहार के कुछ क्षेत्रों में बालू मक्खी (Sandfly) से **कालाजार (Kala-azar)** फैलता है — ये सभी सूक्ष्मजीवों से होने वाले **संक्रामक रोग** हैं, जबकि उच्च रक्तचाप या मधुमेह **असंक्रामक रोग** हैं जो किसी दूसरे व्यक्ति को छूने से नहीं फैलते।",
    "analogy_en": "In Bihar, monsoon mosquitoes spread **malaria and dengue**, while sandflies in parts of North Bihar transmit **Kala-azar** — all are **infectious diseases** caused by microbes, whereas hypertension or diabetes are **non-infectious** and do not spread from person to person.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "5 प्रमुख संक्रामक कारक वर्ग और उनसे होने वाले रोग (NCERT तालिका)",
      "title_en": "5 Major Infectious Agent Classes & Their Diseases (NCERT Chart)",
      "caption_hi": "रोगाणु के वर्ग की पहचान किए बिना सही दवा (जैसे एंटीबायोटिक) का चुनाव संभव नहीं है।",
      "caption_en": "Identifying the exact pathogen category is essential to choose the right treatment.",
      "headers_hi": [
        "रोगाणु वर्ग",
        "प्रमुख रोग",
        "मुख्य उदाहरण / विशेष तथ्य"
      ],
      "headers_en": [
        "Pathogen Class",
        "Major Diseases",
        "Specific Pathogen / Board Fact"
      ],
      "rows": [
        {
          "cells_hi": [
            "1. वायरस (विषाणु)",
            "सामान्य जुकाम, इन्फ्लूएंजा, डेंगू, एड्स (AIDS), पोलियो, हेपेटाइटिस",
            "HIV (एड्स) प्रतिरक्षा तंत्र नष्ट करता है; एंटीबायोटिक असर नहीं करती"
          ],
          "cells_en": [
            "1. Viruses",
            "Common cold, Influenza, Dengue, AIDS, Polio, Hepatitis",
            "HIV destroys immune system; antibiotics do NOT work"
          ]
        },
        {
          "cells_hi": [
            "2. बैक्टीरिया (जीवाणु)",
            "टाइफाइड, हैजा (कॉलरा), क्षयरोग (TB), एंथ्रेक्स, पेप्टिक अल्सर",
            "पेप्टिक अल्सर = Helicobacter pylori (मार्शल व वॉरेन को 2005 नोबेल पुरस्कार!)"
          ],
          "cells_en": [
            "2. Bacteria",
            "Typhoid, Cholera, Tuberculosis (TB), Anthrax, Peptic ulcer",
            "Peptic ulcer = Helicobacter pylori (Marshall & Warren 2005 Nobel!)"
          ]
        },
        {
          "cells_hi": [
            "3. कवक (Fungi)",
            "त्वचा के सामान्य संक्रमण — दाद (Ringworm), खाज-खुजली",
            "नम त्वचा पर तेजी से बढ़ते हैं"
          ],
          "cells_en": [
            "3. Fungi",
            "Common skin infections — Ringworm, athlete’s foot",
            "Thrive on warm, moist skin"
          ]
        },
        {
          "cells_hi": [
            "4. प्रोटोजोआ (Protozoa)",
            "मलेरिया, कालाजार (Kala-azar), निद्रा रोग (Sleeping sickness)",
            "मलेरिया = प्लाज्मोडियम · कालाजार = लीश्मैनिया · निद्रा रोग = ट्रिपेनोसोमा"
          ],
          "cells_en": [
            "4. Protozoa",
            "Malaria, Kala-azar, Sleeping sickness",
            "Malaria = Plasmodium · Kala-azar = Leishmania · Sleeping sickness = Trypanosoma"
          ]
        },
        {
          "cells_hi": [
            "5. बहुकोशिकीय कृमि",
            "आँत का कृमि संक्रमण, हाथीपाँव (फीलपाँव / Elephantiasis)",
            "एस्केरिस (गोलकृमि) व वुचेरेरिया (फाइलेरिया कृमि)"
          ],
          "cells_en": [
            "5. Multicellular Worms",
            "Intestinal worm infections, Elephantiasis (Filariasis)",
            "Ascaris (roundworm) & Wuchereria (filarial worm)"
          ]
        }
      ]
    },
    "concept_md_hi": "### संक्रामक बनाम असंक्रामक रोग\n- **संक्रामक रोग (Infectious):** जिनका तात्कालिक कारण सूक्ष्मजीव (रोगाणु) हों और जो एक व्यक्ति से दूसरे व्यक्ति में फैल सकें (जैसे TB, मलेरिया, हैजा, डेंगू)।\n- **असंक्रामक रोग (Non-Infectious):** जो सूक्ष्मजीवों से नहीं बल्कि आंतरिक, आनुवंशिक या जीवनशैली के कारण होते हैं और एक से दूसरे में नहीं फैलते (जैसे कुछ प्रकार के कैंसर, उच्च रक्तचाप, मधुमेह)।\n\n### पेप्टिक अल्सर की नोबेल खोज (2005)\nपहले माना जाता था कि पेट का **पेप्टिक अल्सर** केवल तनाव या मसालेदार भोजन से होता है। पर ऑस्ट्रेलियाई वैज्ञानिकों **रॉबिन वॉरेन और बैरी मार्शल** ने सिद्ध किया कि इसका कारण ***हेलिकोबैक्टर पाइलोरी (Helicobacter pylori)*** नामक बैक्टीरिया है जिसे एंटीबायोटिक से ठीक किया जा सकता है। इस खोज के लिए उन्हें **2005 का चिकित्सा नोबेल पुरस्कार** मिला!",
    "concept_md_en": "### Infectious vs Non-Infectious Diseases\n- **Infectious Diseases:** Caused immediately by microbes and capable of spreading within a community (TB, malaria, cholera, dengue).\n- **Non-Infectious Diseases:** Stem from internal, genetic, or lifestyle causes and do not spread between individuals (high blood pressure, diabetes, some cancers).\n\n### Nobel Prize Discovery of Peptic Ulcers (2005)\nPeptic ulcers were long blamed solely on stress or spicy food. Australian scientists **Robin Warren and Barry Marshall** proved they are caused by the bacterium ***Helicobacter pylori*** and can be cured with a short course of antibiotics — earning the **2005 Nobel Prize in Physiology or Medicine**!",
    "exam_tip_hi": "बिहार बोर्ड के लिए अत्यंत महत्वपूर्ण जोड़े: **कालाजार = लीश्मैनिया (प्रोटोजोआ)**, **निद्रा रोग = ट्रिपेनोसोमा**, **पेप्टिक अल्सर = हेलिकोबैक्टर पाइलोरी (बैक्टीरिया)**।",
    "exam_tip_en": "Must-know BSEB pairs: **Kala-azar = Leishmania (protozoa)**, **Sleeping sickness = Trypanosoma**, **Peptic ulcer = Helicobacter pylori (bacteria)**.",
    "glossary_terms": [
      {
        "term_hi": "लीश्मैनिया (Leishmania)",
        "term_en": "Leishmania",
        "pronunciation_hi": "लीश्मैनिया",
        "definition_hi": "चाबुकनुमा संरचना वाला प्रोटोजोआ जो कालाजार (Kala-azar) रोग उत्पन्न करता है।",
        "definition_en": "Whip-like protozoan pathogen responsible for Kala-azar."
      },
      {
        "term_hi": "रोगवाहक (Vector)",
        "term_en": "Vector",
        "pronunciation_hi": "वेक्टर",
        "definition_hi": "वे जीव (जैसे मादा एनोफिलीज मच्छर, बालू मक्खी) जो रोगी से स्वस्थ व्यक्ति तक रोगाणु पहुँचाते हैं।",
        "definition_en": "Intermediate organisms (mosquitoes, sandflies) that carry pathogens from infected to healthy hosts."
      }
    ],
    "quick_check": {
      "q_hi": "कालाजार और मलेरिया किस रोगाणु वर्ग से होते हैं और इनके कारक जीवों के नाम क्या हैं?",
      "q_en": "Which pathogen class causes Kala-azar and Malaria, and what are their exact causal organisms?",
      "answer_hi": "दोनों प्रोटोजोआ (Protozoa) से होते हैं — कालाजार का कारक लीश्मैनिया (Leishmania) और मलेरिया का कारक प्लाज्मोडियम (Plasmodium) है।",
      "answer_en": "Both are caused by Protozoa — Leishmania causes Kala-azar and Plasmodium causes Malaria."
    }
  },
  {
    "id": "sci9-14-sec3-spread-treatment",
    "order": 3,
    "heading_hi": "3. रोग फैलने के माध्यम, अंग-विशिष्ट अभिव्यक्ति और उपचार के सिद्धांत (एंटीबायोटिक)",
    "heading_en": "3. Means of Spread, Organ-Specific Manifestations & Principles of Treatment",
    "analogy_hi": "मान लीजिए किसी चोर (**बैक्टीरिया**) ने घर बनाने के लिए ईंट-सीमेंट की दीवार (**कोशिका भित्ति**) खड़ी की हो तो पुलिस (**पेनिसिलिन एंटीबायोटिक**) उसकी दीवार तोड़कर उसे पकड़ लेती है! लेकिन **वायरस** अपनी कोई दीवार बनाता ही नहीं — वह सीधे हमारे शरीर की कोशिका के अंदर छिप जाता है। इसीलिए वायरल जुकाम पर एंटीबायोटिक काम नहीं करती!",
    "analogy_en": "An antibiotic like **penicillin** defeats **bacteria** by blocking their cell-wall construction! **Viruses** do not build any cell wall — they hide inside our own living cells and hijack our machinery. That is why antibiotics NEVER cure a viral cold or dengue!",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "संक्रामक रोगों के 4 प्रमुख संचरण मार्ग (Means of Spread)",
      "title_en": "4 Major Transmission Pathways of Infectious Diseases",
      "caption_hi": "संचरण माध्यम को रोककर ही सामुदायिक रोगों की श्रृंखला तोड़ी जा सकती है।",
      "caption_en": "Breaking the transmission chain is the strongest way to control community outbreaks.",
      "viewBox": "0 0 580 240",
      "elements": [
        {
          "kind": "rect",
          "x": 25,
          "y": 80,
          "width": 120,
          "height": 70,
          "rx": 10,
          "fill": "#FEE2E2",
          "stroke": "#DC2626",
          "strokeWidth": 2.5
        },
        {
          "kind": "label",
          "x": 85,
          "y": 112,
          "text_hi": "संक्रमित व्यक्ति",
          "text_en": "Infected Person",
          "fill": "#991B1B",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 85,
          "y": 132,
          "text_hi": "(रोगाणु स्रोत)",
          "text_en": "(Pathogen Host)",
          "fill": "#991B1B",
          "fontSize": 10,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 435,
          "y": 80,
          "width": 120,
          "height": 70,
          "rx": 10,
          "fill": "#DCFCE7",
          "stroke": "#059669",
          "strokeWidth": 2.5
        },
        {
          "kind": "label",
          "x": 495,
          "y": 112,
          "text_hi": "स्वस्थ व्यक्ति",
          "text_en": "Healthy Person",
          "fill": "#065F46",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 495,
          "y": 132,
          "text_hi": "(नया संक्रमण)",
          "text_en": "(New Host)",
          "fill": "#065F46",
          "fontSize": 10,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 215,
          "y": 18,
          "width": 150,
          "height": 38,
          "rx": 8,
          "fill": "#EFF6FF",
          "stroke": "#1E3A8A",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 290,
          "y": 41,
          "text_hi": "1. वायु (खांसी/छींक: TB, जुकाम)",
          "text_en": "1. Air (Droplets: TB, Cold)",
          "fill": "#1E3A8A",
          "fontSize": 10,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "rect",
          "x": 215,
          "y": 70,
          "width": 150,
          "height": 38,
          "rx": 8,
          "fill": "#E0F2FE",
          "stroke": "#0284C7",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 290,
          "y": 93,
          "text_hi": "2. संदूषित जल (हैजा, टाइफाइड)",
          "text_en": "2. Water (Cholera, Typhoid)",
          "fill": "#0369A1",
          "fontSize": 10,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "rect",
          "x": 215,
          "y": 122,
          "width": 150,
          "height": 38,
          "rx": 8,
          "fill": "#FEF3C7",
          "stroke": "#D97706",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 290,
          "y": 145,
          "text_hi": "3. रोगवाहक (मच्छर: मलेरिया/डेंगू)",
          "text_en": "3. Vectors (Mosquito: Malaria)",
          "fill": "#B45309",
          "fontSize": 10,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "rect",
          "x": 215,
          "y": 174,
          "width": 150,
          "height": 38,
          "rx": 8,
          "fill": "#EDE9FE",
          "stroke": "#7C3AED",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 290,
          "y": 197,
          "text_hi": "4. लैंगिक/रक्त (AIDS, सिफलिस)",
          "text_en": "4. Sexual/Blood (AIDS, Syphilis)",
          "fill": "#5B21B6",
          "fontSize": 10,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "arrow",
          "x1": 145,
          "y1": 95,
          "x2": 212,
          "y2": 38,
          "stroke": "#1E3A8A",
          "strokeWidth": 1.6
        },
        {
          "kind": "arrow",
          "x1": 145,
          "y1": 108,
          "x2": 212,
          "y2": 88,
          "stroke": "#0284C7",
          "strokeWidth": 1.6
        },
        {
          "kind": "arrow",
          "x1": 145,
          "y1": 124,
          "x2": 212,
          "y2": 140,
          "stroke": "#D97706",
          "strokeWidth": 1.6
        },
        {
          "kind": "arrow",
          "x1": 145,
          "y1": 138,
          "x2": 212,
          "y2": 192,
          "stroke": "#7C3AED",
          "strokeWidth": 1.6
        },
        {
          "kind": "arrow",
          "x1": 368,
          "y1": 38,
          "x2": 432,
          "y2": 95,
          "stroke": "#1E3A8A",
          "strokeWidth": 1.6
        },
        {
          "kind": "arrow",
          "x1": 368,
          "y1": 88,
          "x2": 432,
          "y2": 108,
          "stroke": "#0284C7",
          "strokeWidth": 1.6
        },
        {
          "kind": "arrow",
          "x1": 368,
          "y1": 140,
          "x2": 432,
          "y2": 124,
          "stroke": "#D97706",
          "strokeWidth": 1.6
        },
        {
          "kind": "arrow",
          "x1": 368,
          "y1": 192,
          "x2": 432,
          "y2": 138,
          "stroke": "#7C3AED",
          "strokeWidth": 1.6
        }
      ]
    },
    "concept_md_hi": "### अंग-विशिष्ट व ऊतक-विशिष्ट अभिव्यक्ति\nरोगाणु शरीर में जिस द्वार से प्रवेश करते हैं, प्रायः वहीं या किसी विशिष्ट लक्ष्य अंग पर हमला करते हैं:\n- **नाक/वायु से प्रवेश** $\\rightarrow$ **फेफड़े** (क्षयरोग TB, निमोनिया)।\n- **मुँह/जल से प्रवेश** $\\rightarrow$ **आँत** (टाइफाइड) या **यकृत** (पीलिया/हेपेटाइटिस)।\n- **मच्छर के काटने से प्रवेश:** मलेरिया परजीवी पहले **यकृत**, फिर **लाल रक्त कोशिकाओं (RBC)** में जाता है; **जापानी एन्सेफेलाइटिस (मस्तिष्क ज्वर)** का वायरस **मस्तिष्क** को प्रभावित करता है।\n- **HIV (एड्स):** लैंगिक संपर्क या संक्रमित रक्त से प्रवेश कर पूरे शरीर के **लसीका गाँठों व प्रतिरक्षा तंत्र** को नष्ट कर देता है (सामान्य संक्रमण जैसे निमोनिया या दस्त भी जानलेवा बन जाते हैं)।\n\n### उपचार के 2 सिद्धांत और एंटीबायोटिक का विज्ञान\n1. **रोग के प्रभाव को कम करना:** बुखार, दर्द या दस्त कम करने की दवाएँ व आराम करना (लक्षण राहत)।\n2. **रोग के कारण (रोगाणु) को नष्ट करना:** विशिष्ट दवाओं से सूक्ष्मजीव के जैव-रासायनिक मार्ग को रोकना।\n- **पेनिसिलिन एंटीबायोटिक वायरल संक्रमण पर क्यों काम नहीं करता?** पेनिसिलिन बैक्टीरिया की **कोशिका भित्ति** बनाने की जैव-रासायनिक प्रक्रिया को अवरुद्ध कर उन्हें मार देता है। चूँकि वायरस में कोशिका भित्ति या अपना स्वतंत्र जैव-रासायनिक पथ नहीं होता, अतः एंटीबायोटिक वायरस पर बेअसर रहते हैं।",
    "concept_md_en": "### Organ-Specific & Tissue-Specific Manifestations\nPathogens typically target organs connected to their entry route or specific preferred tissues:\n- **Air via nose** $\\rightarrow$ **Lungs** (Tuberculosis, pneumonia).\n- **Water/food via mouth** $\\rightarrow$ **Gut lining** (typhoid) or **Liver** (jaundice/hepatitis).\n- **Mosquito bite:** Malaria (*Plasmodium*) targets the **liver** and then **RBCs**; **Japanese Encephalitis** virus infects the **brain**.\n- **HIV (AIDS):** Spreads via sexual contact, infected blood, or mother-to-child (NOT casual touch/hugging!) and destroys the body’s **immune system**, making even minor colds or gut infections fatal.\n\n### Two Principles of Treatment & Antibiotic Action\n1. **Reduce effects of disease:** Medicines to relieve fever, pain, or inflammation plus bed rest.\n2. **Kill the cause of disease:** Medicines targeting biochemical pathways unique to the pathogen.\n- **Why don’t antibiotics cure viral infections?** Penicillin blocks bacterial **cell-wall synthesis**, causing bacteria to die. Viruses lack cell walls and use very few biochemical pathways of their own, so antibacterial drugs fail against them.",
    "exam_tip_hi": "BSEB का सबसे महत्वपूर्ण 2-अंकीय प्रश्न: **\"वायरल रोगों (सर्दी-जुकाम, डेंगू) के विरुद्ध एंटीबायोटिक दवाएँ क्यों प्रभावी नहीं होतीं?\"** उत्तर में **बैक्टीरिया की कोशिका भित्ति निर्माण रोकना** और **वायरस में भित्ति/स्वतंत्र जैव-पथ न होना** जरूर लिखें।",
    "exam_tip_en": "Top 2-mark BSEB question: **\"Why are antibiotics ineffective against viral infections?\"** Always state **blocking bacterial cell-wall synthesis** and **viruses lacking cell walls/own pathways**.",
    "glossary_terms": [
      {
        "term_hi": "एंटीबायोटिक (प्रतिजैविक)",
        "term_en": "Antibiotic",
        "pronunciation_hi": "एंटीबायोटिक",
        "definition_hi": "बैक्टीरिया के जैव-रासायनिक मार्ग (जैसे कोशिका भित्ति निर्माण) को रोककर उन्हें नष्ट करने वाली औषधि (जैसे पेनिसिलिन)।",
        "definition_en": "Medicine (e.g., penicillin) that kills bacteria by blocking vital bacterial pathways like cell-wall formation."
      },
      {
        "term_hi": "शोध / सूजन (Inflammation)",
        "term_en": "Inflammation",
        "pronunciation_hi": "इन्फ्लेमेशन",
        "definition_hi": "संक्रमित ऊतक में प्रतिरक्षा कोशिकाओं की भर्ती से होने वाली सूजन, दर्द व बुखार की रक्षात्मक प्रतिक्रिया।",
        "definition_en": "Protective immune recruitment causing swelling, pain, and fever at an infected site."
      }
    ],
    "quick_check": {
      "q_hi": "मादा एनोफिलीज मच्छर ही मनुष्य का रक्त क्यों चूसती है और यह कौन-सा रोग फैलाती है?",
      "q_en": "Why does the female Anopheles mosquito feed on human blood, and which disease does it transmit?",
      "answer_hi": "परिपक्व अंडे उत्पन्न करने हेतु उच्च पोषण के लिए मादा मच्छर रक्त चूसती है; मादा एनोफिलीज मलेरिया (प्लाज्मोडियम) की रोगवाहक है।",
      "answer_en": "Female mosquitoes need highly nutritious blood to lay mature eggs; female Anopheles transmits Malaria (Plasmodium)."
    }
  },
  {
    "id": "sci9-14-sec4-prevention-vaccination",
    "order": 4,
    "heading_hi": "4. निवारण के सिद्धांत (रोकथाम इलाज से बेहतर है), प्रतिरक्षा और टीकाकरण",
    "heading_en": "4. Principles of Prevention, Immunity & Vaccination",
    "analogy_hi": "जैसे युद्ध से पहले सैनिकों को दुश्मन की वर्दी की फोटो दिखाकर अभ्यास कराया जाता है ताकि असली हमले पर वे पलक झपकते जीत जाएँ, ठीक वैसे ही **टीका (Vaccine)** हमारे **प्रतिरक्षा तंत्र (Immune System)** को मृत या दुर्बल रोगाणु से परिचित कराकर आजीवन सुरक्षा कवच बना देता है!",
    "analogy_en": "Just as soldiers train with mock drills before a battle so they defeat a real threat effortlessly, a **vaccine** introduces a harmless/weakened mimic of a microbe to train our **immune system** for lifelong protection!",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "टीकाकरण (Immunisation) कैसे हमारे शरीर में प्रतिरक्षा स्मृति बनाता है?",
      "title_en": "How Vaccination Builds Lifelong Immune Memory",
      "caption_hi": "एडवर्ड जेनर ने चेचक (Smallpox) का पहला टीका खोजा — आज चेचक विश्व से समाप्त हो चुका है!",
      "caption_en": "Edward Jenner pioneered the first smallpox vaccine — smallpox is now globally eradicated!",
      "direction": "LR",
      "steps": [
        {
          "id": "v1",
          "label_hi": "1. टीका (दुर्बल/मृत रोगाणु)",
          "label_en": "1. Vaccine Dose",
          "detail_hi": "हानिरहित रोगाणु शरीर में दिया जाता है",
          "detail_en": "Harmless/weakened mimic enters body",
          "accent": "indigo"
        },
        {
          "id": "v2",
          "label_hi": "2. प्रतिरक्षा तंत्र सक्रिय",
          "label_en": "2. Immune Response",
          "detail_hi": "प्रतिरक्षी कोशिकाएँ रोगाणु को पहचान कर हराती हैं",
          "detail_en": "Immune cells recognise & defeat it",
          "accent": "amber"
        },
        {
          "id": "v3",
          "label_hi": "3. प्रतिरक्षा स्मृति (Memory)",
          "label_en": "3. Immune Memory",
          "detail_hi": "शरीर उस रोगाणु को हमेशा के लिए याद रख लेता है",
          "detail_en": "Immune memory stays stored long-term",
          "accent": "emerald"
        },
        {
          "id": "v4",
          "label_hi": "4. वास्तविक हमले पर बचाव",
          "label_en": "4. Rapid Protection",
          "detail_hi": "असली रोगाणु आते ही तुरंत नष्ट — रोग नहीं होता",
          "detail_en": "Real pathogen destroyed before illness",
          "accent": "indigo"
        }
      ],
      "edges": [
        {
          "from": "v1",
          "to": "v2",
          "label_hi": "पहचान",
          "label_en": "Recognition"
        },
        {
          "from": "v2",
          "to": "v3",
          "label_hi": "स्मृति निर्माण",
          "label_en": "Memory stored"
        },
        {
          "from": "v3",
          "to": "v4",
          "label_hi": "तुरंत सुरक्षा",
          "label_en": "Instant defence"
        }
      ]
    },
    "concept_md_hi": "### रोग का निवारण (Prevention) उपचार (Cure) से क्यों बेहतर है? (3 कारण)\n1. रोग होने पर शारीरिक क्रियाएँ गंभीर रूप से क्षतिग्रस्त हो सकती हैं और कभी-कभी पूर्णतः ठीक नहीं होतीं।\n2. उपचार में लंबा समय लगता है जिससे मरीज को बिस्तर पर आराम करना पड़ता है (पढ़ाई व काम का नुकसान)।\n3. संक्रामक रोगी से यह बीमारी परिवार व समाज के अन्य लोगों में भी फैल सकती है।\n\n### निवारण के 2 उपाय\n1. **सामान्य विधियाँ (संक्रमण से बचाव):**\n   - **वायुजनित रोगों से बचाव:** भीड़भाड़ से दूर रहना, हवादार आवास।\n   - **जलजनित रोगों से बचाव:** स्वच्छ उबला/फिल्टर पेयजल।\n   - **रोगवाहक (मच्छर) से बचाव:** कूलर-गमलों व गड्ढों में पानी न जमने देना, मच्छरदानी का उपयोग।\n   - **संतुलित पौष्टिक आहार:** मजबूत प्रतिरक्षा तंत्र के लिए आवश्यक।\n2. **विशिष्ट विधियाँ — प्रतिरक्षीकरण एवं टीकाकरण (Vaccination):**\n   - **एडवर्ड जेनर (1796):** गोचेचक (Cowpox) से चेचक (Smallpox) के विरुद्ध प्रथम टीका बनाया (लैटिन *Vacca* = गाय $\\rightarrow$ Vaccine)।\n   - **भारत/बिहार के प्रमुख टीके:** **BCG** (क्षयरोग/TB), **OPV** (पल्स पोलियो), **DPT** (डिप्थीरिया, काली खांसी, टिटनेस), **खसरा (Measles)**, तथा **हेपेटाइटिस-B**।",
    "concept_md_en": "### Why is Prevention Better Than Cure? (3 Limitations of Treatment)\n1. Once a person falls ill, body functions suffer damage and may never fully recover.\n2. Treatment takes time, keeping the patient bedridden (loss of school/work days).\n3. An infected person can act as a source spreading the disease to others.\n\n### Two Ways of Prevention\n1. **General Ways (Preventing Exposure):**\n   - **Airborne:** Uncrowded, well-ventilated living conditions.\n   - **Waterborne:** Safe, boiled/treated drinking water.\n   - **Vector-borne:** Clean environment without stagnant water breeding mosquitoes; mosquito nets.\n   - **Balanced Nutrition:** Fuels a strong immune system.\n2. **Specific Ways — Immunisation & Vaccination:**\n   - **Edward Jenner (1796):** Created the first vaccine against smallpox using cowpox (Latin *Vacca* = cow $\\rightarrow$ Vaccine).\n   - **Key Bihar/India Vaccines:** **BCG** (Tuberculosis), **OPV** (Pulse Polio), **DPT** (Diphtheria, Pertussis, Tetanus), **Measles**, and **Hepatitis-B**.",
    "exam_tip_hi": "BSEB OMR में याद रखें: **टीके की खोज = एडवर्ड जेनर (चेचक)**, **BCG टीका = क्षयरोग (TB)**, और **पोलियो = ओरल पोलियो वैक्सीन (OPV)**।",
    "exam_tip_en": "BSEB OMR keys: **First vaccine = Edward Jenner (Smallpox)**, **BCG vaccine = Tuberculosis (TB)**, **Polio = OPV**.",
    "glossary_terms": [
      {
        "term_hi": "प्रतिरक्षीकरण (Immunisation)",
        "term_en": "Immunisation",
        "pronunciation_hi": "इम्यूनाइजेशन",
        "definition_hi": "टीके द्वारा शरीर के प्रतिरक्षा तंत्र को किसी विशिष्ट रोगाणु से लड़ने के लिए पहले से प्रशिक्षित करने की विधि।",
        "definition_en": "Method of priming the immune system via vaccines to fight specific infectious diseases."
      },
      {
        "term_hi": "एड्स (AIDS)",
        "term_en": "AIDS (Acquired Immuno Deficiency Syndrome)",
        "pronunciation_hi": "एक्वायर्ड इम्यूनो डेफिशिएंसी सिंड्रोम",
        "definition_hi": "HIV वायरस द्वारा होने वाला रोग जो शरीर की रोग प्रतिरोधक क्षमता को नष्ट कर देता है।",
        "definition_en": "Viral disease caused by HIV that severely weakens the body’s immune system."
      }
    ],
    "quick_check": {
      "q_hi": "सबसे पहले चेचक का टीका किस वैज्ञानिक ने खोजा था और BCG का टीका किस रोग से बचाव करता है?",
      "q_en": "Who discovered the first smallpox vaccine, and which disease does the BCG vaccine protect against?",
      "answer_hi": "एडवर्ड जेनर ने चेचक का पहला टीका खोजा; BCG का टीका क्षयरोग (Tuberculosis / TB) से बचाव करता है।",
      "answer_en": "Edward Jenner discovered the smallpox vaccine; BCG protects against Tuberculosis (TB)."
    }
  },
  {
    "id": "sci9-14-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (NCERT/SCERT बिहार) के संपूर्ण अभ्यास प्रश्नोत्तर",
    "heading_en": "5. Complete NCERT/SCERT Bihar Textbook Exercise Solutions",
    "analogy_hi": "अध्याय 14 के NCERT अभ्यास प्रश्न सीधे आपके स्वास्थ्य, बिहार के प्राथमिक स्वास्थ्य केंद्रों (PHC) और विद्यालय स्वच्छता से जुड़े हैं — सभी प्रामाणिक उत्तर नीचे देखें।",
    "analogy_en": "Chapter 14 NCERT exercises connect straight to personal hygiene, Bihar Primary Health Centres (PHCs), and school sanitation — all answered cleanly below.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "NCERT अभ्यास प्रश्नोत्तर — स्वास्थ्य एवं रोग निवारण कुंजी",
      "title_en": "NCERT Exercise Solutions — Health & Disease Prevention Key",
      "caption_hi": "कक्षा 9 की वार्षिक परीक्षा के लिए संक्षिप्त व सटीक अभ्यास हल।",
      "caption_en": "Crisp exam-ready NCERT exercise solutions.",
      "headers_hi": [
        "NCERT प्रश्न",
        "मुख्य विषय",
        "सटीक वैज्ञानिक उत्तर"
      ],
      "headers_en": [
        "NCERT Q",
        "Core Question",
        "Exact Scientific Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "अंतःप्रश्न 1",
            "अच्छे स्वास्थ्य की 2 आवश्यक स्थितियाँ",
            "1. संतुलित पौष्टिक आहार व स्वच्छ परिवेश 2. सामाजिक समानता, आर्थिक सुरक्षा व मानसिक शांति।"
          ],
          "cells_en": [
            "Intext Q1",
            "2 essential conditions for good health",
            "1. Balanced diet & clean surroundings 2. Social harmony, economic security & mental peace."
          ]
        },
        {
          "cells_hi": [
            "अंतःप्रश्न 2",
            "रोगमुक्त रहने की 2 आवश्यक स्थितियाँ",
            "1. व्यक्तिगत व सामुदायिक स्वच्छता (स्वच्छ जल/वायु) 2. उचित पोषण व समय पर टीकाकरण।"
          ],
          "cells_en": [
            "Intext Q2",
            "2 essential conditions to stay disease-free",
            "1. Personal & community hygiene (clean water/air) 2. Good nutrition & timely vaccination."
          ]
        },
        {
          "cells_hi": [
            "अभ्यास Q3",
            "विद्यालय में संक्रामक रोग घटाने के 3 उपाय",
            "1. स्वच्छ पेयजल व ढके शौचालय 2. हवादार कक्षाएँ व बीमार होने पर विश्राम 3. परिसर में जलजमाव रोकना।"
          ],
          "cells_en": [
            "Exercise Q3",
            "3 precautions to cut school infections",
            "1. Safe drinking water & clean toilets 2. Ventilated classrooms & rest when ill 3. Prevent stagnant water."
          ]
        },
        {
          "cells_hi": [
            "अभ्यास Q4",
            "प्रतिरक्षीकरण (Immunisation) क्या है?",
            "टीके द्वारा हानिरहित रोगाणु देकर शरीर के प्रतिरक्षा तंत्र में उस रोग के विरुद्ध आजीवन स्मृति बनाना।"
          ],
          "cells_en": [
            "Exercise Q4",
            "What is Immunisation?",
            "Building lasting immune memory against a specific disease by introducing a harmless vaccine mimic."
          ]
        },
        {
          "cells_hi": [
            "अभ्यास Q5",
            "बिहार के PHC में उपलब्ध टीकाकरण कार्यक्रम",
            "BCG (TB), पोलियो (OPV), DPT (टिटनेस-डिप्थीरिया-काली खांसी), खसरा (Measles) व हेपेटाइटिस-B।"
          ],
          "cells_en": [
            "Exercise Q5",
            "Vaccination programmes at Bihar PHCs",
            "BCG (TB), Polio (OPV), DPT (Diphtheria-Pertussis-Tetanus), Measles & Hepatitis-B."
          ]
        }
      ]
    },
    "concept_md_hi": "### NCERT अभ्यास प्रश्न 6 (रोग होने की अधिक संभावना कब?)\n- **प्रश्न:** आप कब अधिक बीमार पड़ने की संभावना रखते हैं — (a) जब मलेरिया से ठीक हो रहे हों, (b) ठीक होकर चेचक रोगी की देखभाल कर रहे हों, (c) मलेरिया से ठीक होकर चार दिन का उपवास रखकर चेचक रोगी की देखभाल कर रहे हों?\n- **उत्तर:** **स्थिति (c)** में बीमार पड़ने की संभावना सर्वाधिक है, क्योंकि मलेरिया से प्रतिरक्षा तंत्र पहले से कमजोर है, चार दिन के उपवास से पोषण का अभाव हो गया और चेचक एक संक्रामक रोग है।",
    "concept_md_en": "### NCERT Exercise Q6 (Highest Risk of Falling Ill)\n- **Question:** Under which condition are you most likely to fall sick — (a) recovering from malaria, (b) caring for a chickenpox patient after recovering, (c) on a 4-day fast after malaria while nursing a chickenpox patient?\n- **Answer:** **Condition (c)** carries the highest risk because malaria has weakened immunity, fasting starves the immune system of nutrients, and chickenpox is highly contagious.",
    "exam_tip_hi": "NCERT Q6 का तर्क बहुत सरल है: **कमजोर प्रतिरक्षा + कुपोषण (उपवास) + संक्रामक रोगी का संपर्क = सर्वाधिक रोग खतरा**।",
    "exam_tip_en": "NCERT Q6 logic in one line: **Weakened immunity + Malnutrition (fasting) + Infectious contact = Maximum risk**.",
    "glossary_terms": [
      {
        "term_hi": "पल्स पोलियो (OPV)",
        "term_en": "Oral Polio Vaccine (OPV)",
        "pronunciation_hi": "ओरल पोलियो वैक्सीन",
        "definition_hi": "पोलियो वायरस से बच्चों को स्थायी सुरक्षा देने वाली मौखिक टीकाकरण खुराक।",
        "definition_en": "Oral vaccine drops protecting children permanently against poliovirus."
      },
      {
        "term_hi": "प्रतिरक्षा तंत्र (Immune System)",
        "term_en": "Immune System",
        "pronunciation_hi": "इम्यून सिस्टम",
        "definition_hi": "शरीर की विशेष रक्षा प्रणाली जो बाहरी रोगाणुओं को पहचानकर नष्ट करती है।",
        "definition_en": "Body’s specialised defence network that recognises and destroys invading pathogens."
      }
    ],
    "quick_check": {
      "q_hi": "रोग के तीन निवारण कारणों में से कोई दो कारण बताएँ कि रोकथाम इलाज से बेहतर क्यों है?",
      "q_en": "Give two reasons why prevention is better than cure.",
      "answer_hi": "1. रोग से अंगों को स्थायी क्षति हो सकती है; 2. संक्रामक रोगी अन्य स्वस्थ लोगों में बीमारी फैला सकता है।",
      "answer_en": "1. Illness can cause irreversible organ damage; 2. An infected person can spread the disease to others."
    }
  },
  {
    "id": "sci9-14-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड कक्षा 9 वार्षिक परीक्षा प्रश्न बैंक एवं मॉडल प्रश्नोत्तर",
    "heading_en": "6. BSEB Class 9 Annual Exam Question Bank & Model Q&A",
    "analogy_hi": "अध्याय 14 न केवल परीक्षा में 6 अंक दिलाता है बल्कि आपके और आपके परिवार को डेंगू, मलेरिया व कालाजार से सुरक्षित रखने का जीवन-कौशल भी देता है।",
    "analogy_en": "Chapter 14 not only earns 6 crisp exam marks but equips you and your family with lifelong protection against dengue, malaria, and kala-azar.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB कक्षा 9 वार्षिक परीक्षा — अध्याय 14 उच्च-अंक ब्लूप्रिंट",
      "title_en": "BSEB Class 9 Annual Exam — Chapter 14 High-Yield Blueprint",
      "caption_hi": "रोगाणु-रोग जोड़े, एंटीबायोटिक तर्क और टीकाकरण सबसे अधिक पूछे जाते हैं।",
      "caption_en": "Pathogen-disease pairs, antibiotic logic, and vaccination dominate.",
      "headers_hi": [
        "प्रश्न प्रकार",
        "संभावित प्रश्न",
        "अंक",
        "मुख्य कुंजी"
      ],
      "headers_en": [
        "Type",
        "High-Yield Question",
        "Marks",
        "Key Points"
      ],
      "rows": [
        {
          "cells_hi": [
            "OMR वस्तुनिष्ठ",
            "कालाजार कारक / एड्स विस्तार / चेचक टीका / पेप्टिक अल्सर जीवाणु",
            "1 × 3",
            "लीश्मैनिया, HIV/AIDS, जेनर, H. pylori"
          ],
          "cells_en": [
            "OMR Objective",
            "Kala-azar agent / AIDS cause / Smallpox vaccine / Peptic ulcer",
            "1 × 3",
            "Leishmania, HIV, Jenner, H. pylori"
          ]
        },
        {
          "cells_hi": [
            "लघु उत्तरीय (2M)",
            "एंटीबायोटिक वायरस पर काम क्यों नहीं करती? / तीव्र बनाम दीर्घकालिक रोग",
            "2",
            "कोशिका भित्ति पथ, अवधि व स्वास्थ्य प्रभाव"
          ],
          "cells_en": [
            "Short Answer (2M)",
            "Why antibiotics fail on viruses / Acute vs Chronic",
            "2",
            "Cell-wall pathway, duration & impact"
          ]
        },
        {
          "cells_hi": [
            "दीर्घ उत्तरीय (5M)",
            "संक्रामक रोग फैलने के माध्यम तथा निवारण व टीकाकरण के सिद्धांत",
            "5",
            "4 संचरण मार्ग + सामान्य व विशिष्ट रोकथाम"
          ],
          "cells_en": [
            "Long Answer (5M)",
            "Transmission pathways + principles of prevention & vaccination",
            "5",
            "4 spread modes + general & specific prevention"
          ]
        }
      ]
    },
    "concept_md_hi": "### बिहार बोर्ड मॉडल प्रश्नोत्तर\n\n**मॉडल प्रश्न 1 (2 अंक): एड्स (AIDS) कैसे फैलता है और किन साधारण संपर्कों से यह नहीं फैलता?**\n- **उत्तर:** एड्स (HIV वायरस) असुरक्षित लैंगिक संपर्क, संक्रमित रक्त आधान, संक्रमित सुई के उपयोग तथा संक्रमित माँ से गर्भावस्था या स्तनपान में शिशु को फैलता है। यह हाथ मिलाने, गले मिलने, साथ भोजन करने या मच्छर के काटने से **नहीं** फैलता।\n\n**मॉडल प्रश्न 2 (2 अंक): जापानी एन्सेफेलाइटिस (मस्तिष्क ज्वर) किस अंग को प्रभावित करता है और इसका वाहक कौन है?**\n- **उत्तर:** यह एक वायरल रोग है जो मच्छर के काटने से रक्त में प्रवेश कर सीधे **मस्तिष्क (Brain)** को प्रभावित करता है।",
    "concept_md_en": "### BSEB Model Q&A\n\n**Model Q1 (2 Marks): How does AIDS spread, and through which casual contacts does it NOT spread?**\n- **Answer:** AIDS (HIV) spreads via unprotected sexual contact, infected blood transfusion, shared contaminated needles, and infected mother-to-child during pregnancy/breastfeeding. It does **NOT** spread via handshakes, hugging, sharing food, or mosquito bites.\n\n**Model Q2 (2 Marks): Which organ is targeted by Japanese Encephalitis and how does it enter?**\n- **Answer:** It is a viral disease transmitted by mosquito bites that travels via blood to infect the **brain**.",
    "exam_tip_hi": "ध्यान रखें: **AIDS का पूरा नाम = Acquired Immuno Deficiency Syndrome** और **HIV = Human Immunodeficiency Virus** — दोनों की वर्तनी बिल्कुल सही याद कर लें।",
    "exam_tip_en": "Remember exact expansions: **AIDS = Acquired Immuno Deficiency Syndrome** and **HIV = Human Immunodeficiency Virus**.",
    "glossary_terms": [
      {
        "term_hi": "संक्रामक रोग",
        "term_en": "Infectious Disease",
        "pronunciation_hi": "इन्फेक्शस डिजीज",
        "definition_hi": "सूक्ष्मजीवों (वायरस, बैक्टीरिया, प्रोटोजोआ, कवक, कृमि) से होने वाला रोग जो समुदाय में फैल सकता है।",
        "definition_en": "Microbe-caused illness capable of spreading from one person to another."
      },
      {
        "term_hi": "टीका (Vaccine)",
        "term_en": "Vaccine",
        "pronunciation_hi": "वैक्सीन",
        "definition_hi": "मृत या दुर्बल रोगाणुओं से बना सुरक्षित घोल जो किसी विशिष्ट रोग के विरुद्ध प्रतिरक्षा उत्पन्न करता है।",
        "definition_en": "Safe preparation of weakened or killed microbes that induces immunity against a specific disease."
      }
    ],
    "quick_check": {
      "q_hi": "पीलिया (हेपेटाइटिस) और क्षयरोग (TB) मुख्यतः शरीर के किन अंगों को प्रभावित करते हैं?",
      "q_en": "Which primary organs are affected by Jaundice (Hepatitis) and Tuberculosis (TB)?",
      "answer_hi": "पीलिया/हेपेटाइटिस यकृत (Liver) को और क्षयरोग (TB) मुख्यतः फेफड़ों (Lungs) को प्रभावित करता है।",
      "answer_en": "Jaundice/Hepatitis affects the Liver, and Tuberculosis (TB) primarily affects the Lungs."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "1796 Jenner",
      "fact_hi": "एडवर्ड जेनर ने चेचक (Smallpox) के विरुद्ध विश्व का पहला टीका विकसित किया।",
      "fact_en": "Edward Jenner pioneered the world’s first vaccine against smallpox."
    },
    {
      "tag": "2005 Nobel",
      "fact_hi": "मार्शल और वॉरेन ने सिद्ध किया कि पेप्टिक अल्सर Helicobacter pylori जीवाणु से होता है।",
      "fact_en": "Marshall & Warren proved peptic ulcers are caused by the bacterium Helicobacter pylori."
    },
    {
      "tag": "Protozoan Trio",
      "fact_hi": "मलेरिया (प्लाज्मोडियम), कालाजार (लीश्मैनिया), निद्रा रोग (ट्रिपेनोसोमा) — तीनों प्रोटोजोआ रोग हैं।",
      "fact_en": "Malaria (Plasmodium), Kala-azar (Leishmania), Sleeping sickness (Trypanosoma) are all protozoan."
    },
    {
      "tag": "Antibiotics",
      "fact_hi": "पेनिसिलिन बैक्टीरिया की कोशिका भित्ति रोकता है; यह वायरस (जुकाम/डेंगू) पर काम नहीं करता।",
      "fact_en": "Penicillin blocks bacterial cell walls; it has zero effect on viruses (cold/dengue)."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "मलेरिया या कालाजार को बैक्टीरिया या वायरस रोग लिख देना।",
      "mistake_en": "Labelling malaria or kala-azar as bacterial or viral.",
      "fix_hi": "मलेरिया (प्लाज्मोडियम) और कालाजार (लीश्मैनिया) दोनों प्रोटोजोआ जनित रोग हैं।",
      "fix_en": "Both malaria (Plasmodium) and kala-azar (Leishmania) are caused by Protozoa."
    },
    {
      "mistake_hi": "सामान्य जुकाम के लिए एंटीबायोटिक को सही उपचार मान लेना।",
      "mistake_en": "Thinking antibiotics cure the common cold.",
      "fix_hi": "जुकाम वायरल रोग है; एंटीबायोटिक केवल बैक्टीरियल संक्रमण पर प्रभावी होती हैं।",
      "fix_en": "Common cold is viral; antibiotics act strictly on bacteria."
    },
    {
      "mistake_hi": "यह समझना कि एड्स हाथ मिलाने या मच्छर के काटने से फैलता है।",
      "mistake_en": "Believing AIDS spreads through handshakes or mosquito bites.",
      "fix_hi": "HIV केवल असुरक्षित लैंगिक संपर्क, संक्रमित रक्त/सुई व संक्रमित माँ से शिशु को फैलता है।",
      "fix_en": "HIV spreads only via unprotected sex, infected blood/needles, or mother-to-child."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "रोगाणु वर्ग व रोग जोड़े (मलेरिया, कालाजार, TB, AIDS, पेप्टिक अल्सर)",
      "topic_en": "Pathogen-Disease Pairs (Malaria, Kala-azar, TB, AIDS, Peptic Ulcer)",
      "years": [
        "2020",
        "2022",
        "2024",
        "2025"
      ],
      "expected_marks": 3
    },
    {
      "topic_hi": "एंटीबायोटिक वायरस पर असफल क्यों? व तीव्र बनाम दीर्घकालिक रोग",
      "topic_en": "Why Antibiotics Fail on Viruses & Acute vs Chronic",
      "years": [
        "2021",
        "2023",
        "2025"
      ],
      "expected_marks": 2
    },
    {
      "topic_hi": "रोकथाम के सिद्धांत, प्रतिरक्षा एवं टीकाकरण",
      "topic_en": "Principles of Prevention, Immunity & Vaccination",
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
  'bseb-9-sci-ch14',
  2,
  'विद्यार्थी स्वास्थ्य व रोगमुक्त अवस्था में अंतर कर सकेंगे, तीव्र-दीर्घकालिक व संक्रामक-असंक्रामक रोगों की पहचान कर सकेंगे, एंटीबायोटिक के वायरस पर अप्रभावी होने का कारण समझा सकेंगे और बिहार के प्रमुख टीकाकरण कार्यक्रम बता सकेंगे।',
  'Students will distinguish health from being disease-free, classify acute/chronic and infectious/non-infectious diseases, explain why antibiotics fail on viruses, and list major vaccines.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "पीरियड 1: स्वास्थ्य, तीव्र बनाम दीर्घकालिक रोग व 5 रोगाणु वर्ग",
    "phase_en": "Period 1: Health, Acute vs Chronic & 5 Pathogen Classes",
    "teacher_action_hi": "बिहार में बरसात के समय मच्छर जनित डेंगू-मलेरिया और कालाजार के उदाहरण से चर्चा शुरू करें। श्यामपट्ट पर 5 रोगाणु वर्ग (वायरस, बैक्टीरिया, कवक, प्रोटोजोआ, कृमि) व उनके 2-2 रोग लिखें तथा 2005 पेप्टिक अल्सर नोबेल कथा सुनाएँ।",
    "teacher_action_en": "Launch with Bihar monsoon malaria/dengue and kala-azar examples. Chart all 5 pathogen classes with 2 diseases each and narrate the 2005 Nobel discovery of H. pylori.",
    "student_check_hi": "त्वरित प्रश्न: \"कालाजार और मलेरिया किस रोगाणु वर्ग से होते हैं?\"",
    "student_check_en": "Quick check: \"Which pathogen group causes both Kala-azar and Malaria?\""
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "पीरियड 2: संचरण मार्ग, एंटीबायोटिक विज्ञान, प्रतिरक्षा व टीकाकरण",
    "phase_en": "Period 2: Spread Pathways, Antibiotics, Immunity & Vaccines",
    "teacher_action_hi": "दीवार-तोड़ने (पेनिसिलिन बनाम बैक्टीरिया कोशिका भित्ति) की उपमा से समझाएँ कि एंटीबायोटिक वायरस पर काम क्यों नहीं करती। एडवर्ड जेनर की कहानी सुनाकर BCG, OPV, DPT व खसरा टीकों की सूची बनवाएँ।",
    "teacher_action_en": "Use the cell-wall analogy to explain why antibiotics do not cure viral cold. Share Edward Jenner’s smallpox story and list BCG, OPV, DPT, and Measles vaccines.",
    "student_check_hi": "अंतिम जाँच: \"BCG का टीका किस रोग से बचाव करता है?\"",
    "student_check_en": "Exit check: \"Which disease does the BCG vaccine prevent?\""
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "5 रोगाणु वर्ग — 10 सेकंड चार्ट",
    "heading_en": "5 Pathogen Classes — Quick Chart",
    "points_hi": [
      "वायरस: जुकाम, डेंगू, पोलियो, एड्स (HIV) — एंटीबायोटिक बेअसर!",
      "बैक्टीरिया: टाइफाइड, हैजा, TB, पेप्टिक अल्सर (H. pylori)",
      "प्रोटोजोआ: मलेरिया (प्लाज्मोडियम), कालाजार (लीश्मैनिया), निद्रा रोग (ट्रिपेनोसोमा)",
      "कवक: दाद (Ringworm) | कृमि: हाथीपाँव (वुचेरेरिया), एस्केरिस"
    ],
    "points_en": [
      "Viruses: Cold, Dengue, Polio, AIDS (HIV) — Antibiotics ineffective!",
      "Bacteria: Typhoid, Cholera, TB, Peptic ulcer (H. pylori)",
      "Protozoa: Malaria (Plasmodium), Kala-azar (Leishmania), Sleeping sickness",
      "Fungi: Ringworm | Worms: Elephantiasis (Wuchereria), Ascaris"
    ]
  },
  {
    "heading_hi": "टीकाकरण एवं रोकथाम सूत्र",
    "heading_en": "Vaccination & Prevention Key",
    "points_hi": [
      "एडवर्ड जेनर = पहला टीका (चेचक) | BCG = TB | OPV = पोलियो | DPT = डिप्थीरिया-काली खांसी-टिटनेस",
      "निवारण के 2 स्तंभ: सामान्य (स्वच्छ जल, मच्छरदानी, पोषण) + विशिष्ट (टीकाकरण)"
    ],
    "points_en": [
      "Edward Jenner = Smallpox vaccine | BCG = TB | OPV = Polio | DPT = Diphtheria-Pertussis-Tetanus",
      "2 Pillars: General (clean water, nets, nutrition) + Specific (immunisation)"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "शून्य-लागत \"स्वच्छ विद्यालय स्वास्थ्य निरीक्षण व रोगाणु मिलान\"",
    "title_en": "Zero-Cost \"Clean School Audit & Pathogen Match\"",
    "materials_hi": "नोटबुक, चॉक और विद्यालय परिसर (नल, कूलर, कूड़ेदान)।",
    "materials_en": "Notebooks, chalk, and school grounds (water taps, coolers, dustbins).",
    "steps_hi": "छात्र 5 मिनट में विद्यालय परिसर में संभावित मच्छर प्रजनन या जल-संदूषण बिंदुओं की सूची बनाएँ और प्रत्येक के लिए 1 व्यावहारिक रोकथाम उपाय कक्षा में प्रस्तुत करें।",
    "steps_en": "Students take 5 minutes to audit potential mosquito-breeding or water-hygiene spots around the school campus and present 1 actionable prevention step each."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "तीव्र व दीर्घकालिक रोगों में 3 अंतर लिखें तथा पाँचों रोगाणु वर्गों से होने वाले 2-2 रोगों की तालिका बनाएँ।",
    "task_en": "Write 3 differences between acute and chronic diseases and tabulate 2 diseases per pathogen class."
  },
  {
    "level": "BOARD",
    "task_hi": "एंटीबायोटिक वायरल रोगों पर क्यों असर नहीं करतीं और रोग का निवारण उपचार से बेहतर क्यों है — विस्तार से लिखें।",
    "task_en": "Explain why antibiotics fail against viruses and why prevention is better than cure."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "अपने गाँव/मुहल्ले के नजदीकी स्वास्थ्य केंद्र (PHC) में बच्चों को लगने वाले 5 प्रमुख टीकों और उनके रोगों की जानकारी संकलित करें।",
    "task_en": "Document 5 childhood vaccines offered at your nearest Bihar PHC along with the diseases they prevent."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र सर्दी-जुकाम या वायरल बुखार में तुरंत एंटीबायोटिक लेना सही समझते हैं।",
    "misconception_en": "Students believe taking antibiotics immediately cures viral colds or fevers.",
    "correction_hi": "एंटीबायोटिक केवल बैक्टीरिया की कोशिका भित्ति रोकती है; वायरल संक्रमण में अनावश्यक एंटीबायोटिक बेअसर व हानिकारक है।",
    "correction_en": "Antibiotics target bacterial cell walls; using them for viral colds is ineffective and promotes resistance."
  },
  {
    "misconception_hi": "छात्र सोचते हैं कि सभी मच्छर एक ही रोग फैलाते हैं।",
    "misconception_en": "Students assume every mosquito spreads the exact same disease.",
    "correction_hi": "मादा एनोफिलीज मलेरिया, एडीज मच्छर डेंगू और क्यूलेक्स मच्छर फाइलेरिया (हाथीपाँव) का वाहक है।",
    "correction_en": "Female Anopheles transmits malaria, Aedes transmits dengue, and Culex transmits filariasis."
  },
  {
    "misconception_hi": "छात्र मानते हैं कि पेप्टिक अल्सर केवल मसालेदार भोजन से होता है।",
    "misconception_en": "Students believe peptic ulcers come solely from spicy food.",
    "correction_hi": "मार्शल और वॉरेन (2005 नोबेल) ने सिद्ध किया कि पेप्टिक अल्सर Helicobacter pylori नामक बैक्टीरिया से होता है।",
    "correction_en": "Marshall and Warren (2005 Nobel) proved peptic ulcers are caused by the bacterium Helicobacter pylori."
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
    '10000029-0014-4000-8000-000000000001', 'bseb-9-sci', 'bseb-9-sci-ch14', 'Protozoan Diseases', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Class 9',
    'प्रोटोजोआ से होने वाले तीन प्रमुख रोगों (मलेरिया, कालाजार, निद्रा रोग) के कारक जीव याद करें।',
    'Memorise the causal protozoa for Malaria, Kala-azar, and Sleeping Sickness.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "मलेरिया, कालाजार और निद्रा रोग किन प्रोटोजोआ रोगाणुओं से होते हैं?",
  "front_en": "Which protozoan pathogens cause Malaria, Kala-azar, and Sleeping Sickness?",
  "back_hi": "मलेरिया = प्लाज्मोडियम · कालाजार = लीश्मैनिया · निद्रा रोग = ट्रिपेनोसोमा।",
  "back_en": "Malaria = Plasmodium · Kala-azar = Leishmania · Sleeping sickness = Trypanosoma.",
  "pronunciation_hi": "प्लाज्मोडियम, लीश्मैनिया, ट्रिपेनोसोमा",
  "mnemonic_hi": "ट्रिक \"म-प, क-ल, नि-ट\": मलेरिया-प्लाज्मोडियम, कालाजार-लीश्मैनिया, निद्रा-ट्रिपेनोसोमा!",
  "mnemonic_en": "Pairs: M-P (Malaria–Plasmodium), K-L (Kala-azar–Leishmania), S-T (Sleeping sickness–Trypanosoma)!"
}$json$::jsonb,
    true
  ),
  (
    '10000029-0014-4000-8000-000000000002', 'bseb-9-sci', 'bseb-9-sci-ch14', 'Antibiotics vs Viruses', 'PRACTICE', 'FLASHCARD', 'BOARD', 'BSEB Class 9',
    'पेनिसिलिन एंटीबायोटिक बैक्टीरिया पर कैसे काम करती है और वायरस पर क्यों असफल रहती है?',
    'How does penicillin kill bacteria and why does it fail against viruses?',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "पेनिसिलिन एंटीबायोटिक बैक्टीरिया को मारती है पर वायरल जुकाम पर असर क्यों नहीं करती?",
  "front_en": "Why does penicillin kill bacteria yet fail against a viral common cold?",
  "back_hi": "पेनिसिलिन बैक्टीरिया की कोशिका भित्ति बनने की प्रक्रिया को रोक देती है जिससे बैक्टीरिया मर जाते हैं। वायरस में कोशिका भित्ति नहीं होती, अतः एंटीबायोटिक बेअसर रहती है।",
  "back_en": "Penicillin blocks bacterial cell-wall synthesis, killing bacteria. Viruses lack cell walls and independent biochemical pathways, so antibiotics cannot act on them.",
  "pronunciation_hi": "पेनिसिलिन बनाम वायरस",
  "mnemonic_hi": "बैक्टीरिया = दीवार (भित्ति) है → एंटीबायोटिक दीवार तोड़ती है; वायरस = दीवार नहीं → बेअसर!",
  "mnemonic_en": "Bacteria have cell walls → Penicillin blocks walls; Viruses have NO walls → Antibiotics fail!"
}$json$::jsonb,
    true
  ),
  (
    '10000029-0014-4000-8000-000000000003', 'bseb-9-sci', 'bseb-9-sci-ch14', 'Disease & Pathogen Match', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB Class 9',
    'प्रत्येक रोग को उसके सही रोगाणु कारक या टीके से मिलाएँ:',
    'Match each disease with its exact causal agent or preventive vaccine:',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "बाएँ स्तंभ के रोग को दाएँ स्तंभ की सही पहचान से जोड़ें",
  "instruction_en": "Pair each disease on the left with its right causal agent or vaccine",
  "pairs": [
    {
      "id": "p1",
      "left_hi": "कालाजार (Kala-azar)",
      "left_en": "Kala-azar",
      "right_hi": "लीश्मैनिया (प्रोटोजोआ)",
      "right_en": "Leishmania (Protozoa)"
    },
    {
      "id": "p2",
      "left_hi": "पेप्टिक अल्सर",
      "left_en": "Peptic ulcer",
      "right_hi": "हेलिकोबैक्टर पाइलोरी (बैक्टीरिया)",
      "right_en": "Helicobacter pylori (Bacteria)"
    },
    {
      "id": "p3",
      "left_hi": "क्षयरोग (TB)",
      "left_en": "Tuberculosis (TB)",
      "right_hi": "BCG का टीका (फेफड़ों का रोग)",
      "right_en": "BCG vaccine (Lungs infection)"
    },
    {
      "id": "p4",
      "left_hi": "एड्स (AIDS)",
      "left_en": "AIDS",
      "right_hi": "HIV वायरस (प्रतिरक्षा तंत्र नष्ट)",
      "right_en": "HIV virus (Destroys immune system)"
    },
    {
      "id": "p5",
      "left_hi": "हाथीपाँव (फाइलेरिया)",
      "left_en": "Elephantiasis (Filariasis)",
      "right_hi": "वुचेरेरिया कृमि (दीर्घकालिक)",
      "right_en": "Wuchereria worm (Chronic)"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000029-0014-4000-8000-000000000004', 'bseb-9-sci', 'bseb-9-sci-ch14', 'Transmission & Prevention Labeling', 'PRACTICE', 'DIAGRAM_LABEL', 'BOARD', 'BSEB Class 9',
    'संक्रामक रोग संचरण और लक्ष्य-अंग आरेख में (1), (2), (3) और (4) को पहचानें:',
    'Identify (1), (2), (3), and (4) in the disease transmission and target-organ diagram:',
    NULL, NULL,
    'वायु से फेफड़े (TB), संदूषित जल से आँत/यकृत (हैजा/पीलिया), मच्छर से मलेरिया और टीकाकरण से प्रतिरक्षा ढाल पहचानें।', 'Match air-to-lungs (TB), water-to-gut (cholera), vector mosquito (malaria), and immune vaccine shield.',
    '(1) वायुजनित संचरण (TB/जुकाम → फेफड़े), (2) जलजनित संचरण (हैजा/टाइफाइड), (3) रोगवाहक मच्छर (मलेरिया/डेंगू), (4) टीकाकरण (विशिष्ट प्रतिरक्षा ढाल)।', '(1) Airborne spread (TB/cold → lungs), (2) Waterborne spread (cholera/typhoid), (3) Vector mosquito (malaria/dengue), (4) Vaccination (specific immune shield).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "DIAGRAM_LABEL",
  "instruction_hi": "चित्र के चारों बिंदुओं (1–4) का सही विकल्प चुनें",
  "instruction_en": "Select the correct label for each numbered pin (1–4)",
  "diagram": {
    "type": "SVG_DIAGRAM",
    "title_hi": "रोग संचरण व प्रतिरक्षा ढाल नामांकन अभ्यास",
    "title_en": "Label Disease Spread Pathways & Immune Shield",
    "caption_hi": "प्रत्येक संचरण मार्ग और रक्षा कवच की सटीक पहचान करें।",
    "caption_en": "Identify each transmission pathway and the preventive immune shield.",
    "viewBox": "0 0 560 240",
    "elements": [
      {
        "kind": "rect",
        "x": 25,
        "y": 80,
        "width": 105,
        "height": 70,
        "rx": 10,
        "fill": "#FEE2E2",
        "stroke": "#DC2626",
        "strokeWidth": 2
      },
      {
        "kind": "label",
        "x": 77,
        "y": 119,
        "text_hi": "रोगाणु स्रोत",
        "text_en": "Source",
        "fill": "#991B1B",
        "fontSize": 12,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "rect",
        "x": 195,
        "y": 20,
        "width": 155,
        "height": 42,
        "rx": 8,
        "fill": "#EFF6FF",
        "stroke": "#1E3A8A",
        "strokeWidth": 2
      },
      {
        "kind": "label",
        "x": 272,
        "y": 46,
        "text_hi": "फेफड़े (TB / जुकाम)",
        "text_en": "Lungs (TB / Cold)",
        "fill": "#1E3A8A",
        "fontSize": 10,
        "anchor": "middle"
      },
      {
        "kind": "rect",
        "x": 195,
        "y": 90,
        "width": 155,
        "height": 42,
        "rx": 8,
        "fill": "#E0F2FE",
        "stroke": "#0284C7",
        "strokeWidth": 2
      },
      {
        "kind": "label",
        "x": 272,
        "y": 116,
        "text_hi": "आँत (हैजा / टाइफाइड)",
        "text_en": "Gut (Cholera / Typhoid)",
        "fill": "#0369A1",
        "fontSize": 10,
        "anchor": "middle"
      },
      {
        "kind": "rect",
        "x": 195,
        "y": 160,
        "width": 155,
        "height": 42,
        "rx": 8,
        "fill": "#FEF3C7",
        "stroke": "#D97706",
        "strokeWidth": 2
      },
      {
        "kind": "label",
        "x": 272,
        "y": 186,
        "text_hi": "यकृत/RBC (मलेरिया)",
        "text_en": "Liver/RBC (Malaria)",
        "fill": "#B45309",
        "fontSize": 10,
        "anchor": "middle"
      },
      {
        "kind": "rect",
        "x": 415,
        "y": 55,
        "width": 120,
        "height": 120,
        "rx": 14,
        "fill": "#DCFCE7",
        "stroke": "#059669",
        "strokeWidth": 3
      },
      {
        "kind": "label",
        "x": 475,
        "y": 142,
        "text_hi": "प्रतिरक्षा स्मृति",
        "text_en": "Immune Memory",
        "fill": "#065F46",
        "fontSize": 11,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "arrow",
        "x1": 130,
        "y1": 95,
        "x2": 192,
        "y2": 42,
        "stroke": "#1E3A8A",
        "strokeWidth": 2
      },
      {
        "kind": "arrow",
        "x1": 130,
        "y1": 115,
        "x2": 192,
        "y2": 111,
        "stroke": "#0284C7",
        "strokeWidth": 2
      },
      {
        "kind": "arrow",
        "x1": 130,
        "y1": 135,
        "x2": 192,
        "y2": 181,
        "stroke": "#D97706",
        "strokeWidth": 2
      },
      {
        "kind": "arrow",
        "x1": 352,
        "y1": 111,
        "x2": 410,
        "y2": 111,
        "stroke": "#059669",
        "strokeWidth": 2.5
      },
      {
        "kind": "circle",
        "cx": 162,
        "cy": 65,
        "r": 9,
        "fill": "#1E3A8A"
      },
      {
        "kind": "label",
        "x": 162,
        "y": 42,
        "text_hi": "(1)",
        "text_en": "(1)",
        "fill": "#1E3A8A",
        "fontSize": 13,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "circle",
        "cx": 162,
        "cy": 113,
        "r": 9,
        "fill": "#0284C7"
      },
      {
        "kind": "label",
        "x": 162,
        "y": 98,
        "text_hi": "(2)",
        "text_en": "(2)",
        "fill": "#0284C7",
        "fontSize": 13,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "circle",
        "cx": 162,
        "cy": 160,
        "r": 9,
        "fill": "#D97706"
      },
      {
        "kind": "label",
        "x": 162,
        "y": 188,
        "text_hi": "(3)",
        "text_en": "(3)",
        "fill": "#D97706",
        "fontSize": 13,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "circle",
        "cx": 475,
        "cy": 96,
        "r": 9,
        "fill": "#059669"
      },
      {
        "kind": "label",
        "x": 475,
        "y": 42,
        "text_hi": "(4)",
        "text_en": "(4)",
        "fill": "#059669",
        "fontSize": 13,
        "anchor": "middle",
        "bold": true
      }
    ]
  },
  "hotspots": [
    {
      "id": "h1",
      "x": 162,
      "y": 65,
      "label_code": "1",
      "answer_hi": "वायुजनित संचरण (छींक/खांसी)",
      "answer_en": "Airborne droplets (cough/sneeze)",
      "options_hi": [
        "वायुजनित संचरण (छींक/खांसी)",
        "संदूषित पेयजल व भोजन",
        "रोगवाहक मच्छर (मादा एनोफिलीज)",
        "टीकाकरण (विशिष्ट प्रतिरक्षा)"
      ],
      "options_en": [
        "Airborne droplets (cough/sneeze)",
        "Contaminated water and food",
        "Vector mosquito (Female Anopheles)",
        "Vaccination (Specific immunity)"
      ]
    },
    {
      "id": "h2",
      "x": 162,
      "y": 113,
      "label_code": "2",
      "answer_hi": "संदूषित पेयजल व भोजन",
      "answer_en": "Contaminated water and food",
      "options_hi": [
        "वायुजनित संचरण (छींक/खांसी)",
        "संदूषित पेयजल व भोजन",
        "रोगवाहक मच्छर (मादा एनोफिलीज)",
        "टीकाकरण (विशिष्ट प्रतिरक्षा)"
      ],
      "options_en": [
        "Airborne droplets (cough/sneeze)",
        "Contaminated water and food",
        "Vector mosquito (Female Anopheles)",
        "Vaccination (Specific immunity)"
      ]
    },
    {
      "id": "h3",
      "x": 162,
      "y": 160,
      "label_code": "3",
      "answer_hi": "रोगवाहक मच्छर (मादा एनोफिलीज)",
      "answer_en": "Vector mosquito (Female Anopheles)",
      "options_hi": [
        "वायुजनित संचरण (छींक/खांसी)",
        "संदूषित पेयजल व भोजन",
        "रोगवाहक मच्छर (मादा एनोफिलीज)",
        "टीकाकरण (विशिष्ट प्रतिरक्षा)"
      ],
      "options_en": [
        "Airborne droplets (cough/sneeze)",
        "Contaminated water and food",
        "Vector mosquito (Female Anopheles)",
        "Vaccination (Specific immunity)"
      ]
    },
    {
      "id": "h4",
      "x": 475,
      "y": 96,
      "label_code": "4",
      "answer_hi": "टीकाकरण (विशिष्ट प्रतिरक्षा)",
      "answer_en": "Vaccination (Specific immunity)",
      "options_hi": [
        "वायुजनित संचरण (छींक/खांसी)",
        "संदूषित पेयजल व भोजन",
        "रोगवाहक मच्छर (मादा एनोफिलीज)",
        "टीकाकरण (विशिष्ट प्रतिरक्षा)"
      ],
      "options_en": [
        "Airborne droplets (cough/sneeze)",
        "Contaminated water and food",
        "Vector mosquito (Female Anopheles)",
        "Vaccination (Specific immunity)"
      ]
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000029-0014-4000-8000-000000000005', 'bseb-9-sci', 'bseb-9-sci-ch14', 'Antibiotics Bacterial Action', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB Class 9',
    'एंटीबायोटिक के बैक्टीरिया पर काम करने और वायरस पर बेअसर होने का सटीक कथन क्रमबद्ध करें:',
    'Arrange the tokens in exact order to explain why antibiotics act on bacteria but not viruses:',
    NULL, NULL,
    'एंटीबायोटिक बैक्टीरिया के जैव-रासायनिक मार्ग रोकती हैं जो वायरस में नहीं होते।', 'Antibiotics block bacterial biochemical pathways which are absent in viruses.',
    'सही कथन: "Antibiotics block bacterial cell wall formation which is absent in viruses"।', 'Exact statement: "Antibiotics block bacterial cell wall formation which is absent in viruses".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "एंटीबायोटिक कार्य-सिद्धांत का वाक्य बनाएँ",
  "prompt_en": "Build the rule explaining antibiotic action",
  "grammar_formula": "Drug (Antibiotics) + Action (block bacterial cell wall formation) + Contrast (absent in viruses)",
  "tokens": [
    "Antibiotics",
    "block",
    "bacterial",
    "cell",
    "wall",
    "formation",
    "which",
    "is",
    "absent",
    "in",
    "viruses"
  ],
  "distractors": [
    "Vaccines",
    "present",
    "human"
  ],
  "correct_sentence": "Antibiotics block bacterial cell wall formation which is absent in viruses",
  "pronunciation_hi": "एंटीबायोटिक्स ब्लॉक बैक्टीरियल सेल वॉल फॉर्मेशन व्हिच इज एब्सेंट इन वायरसेस"
}$json$::jsonb,
    true
  ),
  (
    '10000029-0014-4000-8000-000000000006', 'bseb-9-sci', 'bseb-9-sci-ch14', 'Bihar Monsoon Dengue Prevention Lab', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB Class 9',
    'बिहार में मानसून के बाद मोहल्ले में डेंगू और मलेरिया रोकने का सबसे प्रभावी सामुदायिक उपाय चुनें:',
    'Select the most effective community measure to curb post-monsoon Dengue and Malaria in a Bihar neighbourhood:',
    NULL, NULL,
    'एडीज और एनोफिलीज मच्छर रुके हुए साफ या गंदे पानी में अंडे देते हैं।', 'Aedes and Anopheles mosquitoes breed in stagnant water pools, coolers, and tyres.',
    'कूलर, टायर, गमलों व गड्ढों में जलजमाव समाप्त करना, मच्छरदानी का उपयोग और स्वच्छ परिवेश मच्छरों का प्रजनन चक्र तोड़कर डेंगू व मलेरिया दोनों को रोकता है।', 'Eliminating stagnant water in coolers, pots, and drains plus using mosquito nets breaks mosquito breeding and prevents both dengue and malaria.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "PROMPT_BUILDER",
  "scene_title_hi": "बिहार मानसून — डेंगू व मलेरिया रोकथाम अभियान लैब",
  "scene_title_en": "Bihar Monsoon — Dengue & Malaria Prevention Lab",
  "prompt_hi": "अक्टूबर की बारिश के बाद पटना के एक मोहल्ले में डेंगू (एडीज मच्छर) व मलेरिया (मादा एनोफिलीज) के मामले बढ़ गए। सबसे असरदार रोकथाम रणनीति कौन-सी है?",
  "prompt_en": "After October rains, Dengue (Aedes) and Malaria (Female Anopheles) cases spiked in a Patna locality. Which prevention strategy is most effective?",
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "हर स्वस्थ व्यक्ति को रोज़ पेनिसिलिन एंटीबायोटिक खिलाना",
      "label_en": "Giving daily penicillin antibiotics to every healthy resident"
    },
    {
      "id": "c2",
      "icon": "PenTool",
      "label_hi": "सभी खिड़कियाँ हमेशा के लिए बंद कर देना",
      "label_en": "Sealing all house windows permanently"
    },
    {
      "id": "c3",
      "icon": "Search",
      "label_hi": "केवल हाथ मिलाने से रोकना ताकि डेंगू न फैले",
      "label_en": "Banning handshakes to stop dengue transmission"
    },
    {
      "id": "c4",
      "icon": "Sparkles",
      "label_hi": "कूलर-गमलों-गड्ढों का रुका पानी हटाना, मच्छरदानी लगाना व स्वच्छ परिवेश रखना",
      "label_en": "Eliminating stagnant water in coolers/drains, using mosquito nets & keeping surroundings clean"
    }
  ],
  "correct_choice_id": "c4"
}$json$::jsonb,
    true
  ),
  (
    '10000029-0014-4000-8000-000000000007', 'bseb-9-sci', 'bseb-9-sci-ch14', 'Kala-azar Pathogen', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'कालाजार (Kala-azar) रोग किस प्रोटोजोआ रोगाणु के कारण होता है?',
    'Kala-azar is caused by which protozoan pathogen?',
    $json$[{"key":"A","text_hi":"लीश्मैनिया (Leishmania)","text_en":"Leishmania"},{"key":"B","text_hi":"प्लाज्मोडियम","text_en":"Plasmodium"},{"key":"C","text_hi":"ट्रिपेनोसोमा","text_en":"Trypanosoma"},{"key":"D","text_hi":"स्टैफिलोकोकस","text_en":"Staphylococcus"}]$json$::jsonb, 'A',
    'यह चाबुकनुमा प्रोटोजोआ बालू मक्खी (Sandfly) द्वारा फैलता है।', 'This whip-like protozoan is transmitted by sandflies.',
    'कालाजार रोग लीश्मैनिया (Leishmania) नामक प्रोटोजोआ से होता है।', 'Kala-azar is caused by the protozoan Leishmania.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0014-4000-8000-000000000008', 'bseb-9-sci', 'bseb-9-sci-ch14', 'First Vaccine Discoverer', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'चेचक (Smallpox) के विरुद्ध विश्व का पहला टीका किस वैज्ञानिक ने विकसित किया था?',
    'Which scientist developed the world’s first vaccine against Smallpox?',
    $json$[{"key":"A","text_hi":"लुई पाश्चर","text_en":"Louis Pasteur"},{"key":"B","text_hi":"एडवर्ड जेनर","text_en":"Edward Jenner"},{"key":"C","text_hi":"अलेक्जेंडर फ्लेमिंग","text_en":"Alexander Fleming"},{"key":"D","text_hi":"रॉबर्ट कोच","text_en":"Robert Koch"}]$json$::jsonb, 'B',
    'इन्होंने गोचेचक (Cowpox / Vacca) से चेचक की प्रतिरक्षा खोजी।', 'He used cowpox (Vacca) to create immunity against smallpox.',
    'एडवर्ड जेनर ने 1796 में चेचक का पहला टीका विकसित किया था।', 'Edward Jenner developed the first smallpox vaccine in 1796.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0014-4000-8000-000000000009', 'bseb-9-sci', 'bseb-9-sci-ch14', 'Chronic Disease Example', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'निम्नलिखित में से कौन एक **दीर्घकालिक रोग** (Chronic Disease) है?',
    'Which of the following is a **chronic disease**?',
    $json$[{"key":"A","text_hi":"सामान्य सर्दी-जुकाम","text_en":"Common cold"},{"key":"B","text_hi":"मौसमी खांसी","text_en":"Seasonal cough"},{"key":"C","text_hi":"हाथीपाँव (फाइलेरिया) एवं क्षयरोग (TB)","text_en":"Elephantiasis (Filariasis) and Tuberculosis (TB)"},{"key":"D","text_hi":"हल्का सिरदर्द","text_en":"Mild headache"}]$json$::jsonb, 'C',
    'ऐसा रोग चुनें जो महीनों, वर्षों या जीवन भर चलता है।', 'Choose a disease that lasts for months, years, or a lifetime.',
    'हाथीपाँव (फाइलेरिया) और क्षयरोग (TB) दीर्घकालिक रोग हैं जो लंबे समय तक सामान्य स्वास्थ्य को प्रभावित करते हैं।', 'Elephantiasis and Tuberculosis (TB) are chronic diseases lasting a long time.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0014-4000-8000-000000000010', 'bseb-9-sci', 'bseb-9-sci-ch14', 'Peptic Ulcer Bacterium', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    'मार्शल और वॉरेन (2005 नोबेल पुरस्कार) ने सिद्ध किया कि पेप्टिक अल्सर किस जीवाणु से होता है?',
    'Marshall and Warren (2005 Nobel Prize) proved that peptic ulcers are caused by which bacterium?',
    $json$[{"key":"A","text_hi":"विब्रियो कॉलेरी","text_en":"Vibrio cholerae"},{"key":"B","text_hi":"लैक्टोबैसिलस","text_en":"Lactobacillus"},{"key":"C","text_hi":"राइजोबियम","text_en":"Rhizobium"},{"key":"D","text_hi":"हेलिकोबैक्टर पाइलोरी (Helicobacter pylori)","text_en":"Helicobacter pylori"}]$json$::jsonb, 'D',
    'यह आमाशय के निचले भाग में पाया जाने वाला सूक्ष्म वक्राकार बैक्टीरिया है।', 'It is a curved bacterium inhabiting the lower stomach lining.',
    'पेप्टिक अल्सर हेलिकोबैक्टर पाइलोरी (Helicobacter pylori) नामक जीवाणु से होता है।', 'Peptic ulcers are caused by the bacterium Helicobacter pylori.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0014-4000-8000-000000000011', 'bseb-9-sci', 'bseb-9-sci-ch14', 'Antibiotics Target', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    'पेनिसिलिन जैसी एंटीबायोटिक दवाएँ किस वर्ग के रोगाणुओं के विरुद्ध प्रभावी होती हैं?',
    'Antibiotics such as penicillin are effective against which class of microbes?',
    $json$[{"key":"A","text_hi":"बैक्टीरिया (जीवाणु)","text_en":"Bacteria"},{"key":"B","text_hi":"वायरस (विषाणु)","text_en":"Viruses"},{"key":"C","text_hi":"मच्छर","text_en":"Mosquitoes"},{"key":"D","text_hi":"आनुवंशिक विकार","text_en":"Genetic disorders"}]$json$::jsonb, 'A',
    'पेनिसिलिन इन सूक्ष्मजीवों की कोशिका भित्ति बनने से रोकती है।', 'Penicillin blocks cell-wall formation in these microbes.',
    'एंटीबायोटिक बैक्टीरिया के जैव-रासायनिक मार्ग (कोशिका भित्ति निर्माण) को रोककर उन्हें नष्ट करती हैं।', 'Antibiotics kill bacteria by blocking bacterial biochemical pathways such as cell-wall synthesis.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0014-4000-8000-000000000012', 'bseb-9-sci', 'bseb-9-sci-ch14', 'Malaria Vector', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    'मलेरिया रोग के प्रोटोजोआ (प्लाज्मोडियम) का रोगवाहक (Vector) कौन है?',
    'Which vector transmits the malaria-causing protozoan (Plasmodium)?',
    $json$[{"key":"A","text_hi":"नर एनोफिलीज मच्छर","text_en":"Male Anopheles mosquito"},{"key":"B","text_hi":"मादा एनोफिलीज मच्छर","text_en":"Female Anopheles mosquito"},{"key":"C","text_hi":"घरेलू मक्खी","text_en":"Housefly"},{"key":"D","text_hi":"तितली","text_en":"Butterfly"}]$json$::jsonb, 'B',
    'अंडों के पोषण हेतु केवल मादा मच्छर ही मानव रक्त चूसती है।', 'Only the female mosquito feeds on blood to nourish her eggs.',
    'मादा एनोफिलीज मच्छर मलेरिया रोग की रोगवाहक है।', 'The female Anopheles mosquito is the vector for malaria.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0014-4000-8000-000000000013', 'bseb-9-sci', 'bseb-9-sci-ch14', 'HIV Target System', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'एड्स (AIDS) का HIV वायरस मानव शरीर के किस तंत्र को सीधे नष्ट कर देता है?',
    'The HIV virus causing AIDS directly attacks and weakens which system of the human body?',
    $json$[{"key":"A","text_hi":"कंकाल तंत्र","text_en":"Skeletal system"},{"key":"B","text_hi":"उत्सर्जन तंत्र","text_en":"Excretory system"},{"key":"C","text_hi":"प्रतिरक्षा तंत्र (Immune System)","text_en":"Immune system"},{"key":"D","text_hi":"पाचन तंत्र","text_en":"Digestive system"}]$json$::jsonb, 'C',
    'AIDS के पूरा नाम में "Immuno Deficiency" शब्द छिपा है।', 'The full form of AIDS contains "Immuno Deficiency".',
    'HIV वायरस प्रतिरक्षा तंत्र को नष्ट कर देता है जिससे शरीर छोटे-छोटे संक्रमणों से भी नहीं लड़ पाता।', 'HIV destroys immune cells so the body can no longer fight even minor infections.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0014-4000-8000-000000000014', 'bseb-9-sci', 'bseb-9-sci-ch14', 'Japanese Encephalitis Organ', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'जापानी एन्सेफेलाइटिस (चमकी/मस्तिष्क ज्वर) का वायरस मच्छर के काटने के बाद किस मुख्य अंग को संक्रमित करता है?',
    'After entering via a mosquito bite, the Japanese Encephalitis virus primarily infects which organ?',
    $json$[{"key":"A","text_hi":"फेफड़े","text_en":"Lungs"},{"key":"B","text_hi":"वृक्क (किडनी)","text_en":"Kidneys"},{"key":"C","text_hi":"आमाशय","text_en":"Stomach"},{"key":"D","text_hi":"मस्तिष्क (Brain)","text_en":"Brain"}]$json$::jsonb, 'D',
    'इसी कारण इसे हिंदी में मस्तिष्क ज्वर कहा जाता है।', 'Its name literally refers to brain inflammation.',
    'जापानी एन्सेफेलाइटिस का वायरस मस्तिष्क को संक्रमित करता है।', 'Japanese Encephalitis virus targets the brain.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0014-4000-8000-000000000015', 'bseb-9-sci', 'bseb-9-sci-ch14', 'BCG Vaccine Target', 'EXAM_ONLY', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'नवजात शिशुओं को लगाया जाने वाला **BCG का टीका** किस रोग से सुरक्षा प्रदान करता है?',
    'The **BCG vaccine** given to infants provides protection against which disease?',
    $json$[{"key":"A","text_hi":"क्षयरोग (Tuberculosis / TB)","text_en":"Tuberculosis (TB)"},{"key":"B","text_hi":"मलेरिया","text_en":"Malaria"},{"key":"C","text_hi":"पोलियो","text_en":"Polio"},{"key":"D","text_hi":"डेंगू","text_en":"Dengue"}]$json$::jsonb, 'A',
    'यह फेफड़ों का एक प्रमुख जीवाणुजनित दीर्घकालिक रोग है।', 'It is a major bacterial chronic lung infection.',
    'BCG (Bacillus Calmette-Guerin) का टीका क्षयरोग (TB) से बचाव के लिए लगाया जाता है।', 'BCG vaccine protects against Tuberculosis (TB).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0014-4000-8000-000000000016', 'bseb-9-sci', 'bseb-9-sci-ch14', 'AIDS Non-Spread Mode', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Class 9',
    'निम्नलिखित में से किस माध्यम से एड्स (HIV) **नहीं** फैलता है?',
    'Through which of the following does AIDS (HIV) **NOT** spread?',
    $json$[{"key":"A","text_hi":"संक्रमित रक्त आधान","text_en":"Infected blood transfusion"},{"key":"B","text_hi":"रोगी से हाथ मिलाना या गले लगना","text_en":"Shaking hands or hugging an infected person"},{"key":"C","text_hi":"असुरक्षित लैंगिक संपर्क","text_en":"Unprotected sexual contact"},{"key":"D","text_hi":"संक्रमित माँ से शिशु को स्तनपान","text_en":"Breastfeeding from an infected mother"}]$json$::jsonb, 'B',
    'सामान्य सामाजिक व शारीरिक स्पर्श से HIV नहीं फैलता।', 'Casual social contact cannot transmit HIV.',
    'एड्स हाथ मिलाने, गले लगने या साथ खाना खाने जैसे सामान्य संपर्क से नहीं फैलता।', 'HIV is not transmitted by casual physical contact like handshakes or hugs.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0014-4000-8000-000000000017', 'bseb-9-sci', 'bseb-9-sci-ch14', 'Hepatitis Target Organ', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Class 9',
    'पीलिया (हेपेटाइटिस) का वायरस संदूषित जल के माध्यम से प्रवेश कर किस अंग को मुख्यतः प्रभावित करता है?',
    'Jaundice (Hepatitis) virus entering through contaminated water primarily affects which organ?',
    $json$[{"key":"A","text_hi":"हृदय","text_en":"Heart"},{"key":"B","text_hi":"फेफड़े","text_en":"Lungs"},{"key":"C","text_hi":"यकृत (Liver)","text_en":"Liver"},{"key":"D","text_hi":"अग्न्याशय","text_en":"Pancreas"}]$json$::jsonb, 'C',
    'इसके संक्रमण से शरीर व आँखों में पित्त वर्णक बढ़ने से पीलापन आ जाता है।', 'Infection causes bile pigment build-up yellowing skin and eyes.',
    'हेपेटाइटिस (पीलिया) का वायरस यकृत (Liver) को संक्रमित करता है।', 'Hepatitis virus infects the liver, causing jaundice.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0014-4000-8000-000000000018', 'bseb-9-sci', 'bseb-9-sci-ch14', 'Sleeping Sickness Protozoa', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'निद्रा रोग (Sleeping Sickness) किस सूक्ष्मजीव के कारण होता है?',
    'Sleeping Sickness is caused by which microorganism?',
    $json$[{"key":"A","text_hi":"लीश्मैनिया","text_en":"Leishmania"},{"key":"B","text_hi":"प्लाज्मोडियम","text_en":"Plasmodium"},{"key":"C","text_hi":"एस्केरिस","text_en":"Ascaris"},{"key":"D","text_hi":"ट्रिपेनोसोमा (Trypanosoma)","text_en":"Trypanosoma"}]$json$::jsonb, 'D',
    'यह एक प्रोटोजोआ है जो त्से-त्से मक्खी द्वारा फैलता है।', 'It is a protozoan transmitted by tsetse flies.',
    'निद्रा रोग ट्रिपेनोसोमा (Trypanosoma) नामक प्रोटोजोआ से होता है।', 'Sleeping sickness is caused by the protozoan Trypanosoma.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0014-4000-8000-000000000019', 'bseb-9-sci', 'bseb-9-sci-ch14', 'Antibiotics vs Viruses 2M', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB Class 9',
    'पेनिसिलिन जैसी एंटीबायोटिक दवाएँ बैक्टीरियल संक्रमण में तो प्रभावी हैं, परंतु वायरल संक्रमण (जैसे सर्दी-जुकाम) में क्यों प्रभावी नहीं होतीं?',
    'Why are antibiotics like penicillin effective against bacterial infections but ineffective against viral infections like the common cold?',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    '1. **बैक्टीरिया पर प्रभाव:** एंटीबायोटिक (जैसे पेनिसिलिन) बैक्टीरिया की रक्षात्मक **कोशिका भित्ति निर्माण की जैव-रासायनिक प्रक्रिया** को रोक देती है, जिससे बैक्टीरिया आसानी से नष्ट हो जाते हैं।
2. **वायरस पर बेअसर कारण:** वायरस में कोशिका भित्ति नहीं होती और न ही उनके पास अपने स्वतंत्र जैव-रासायनिक मार्ग होते हैं — वे पोषी (मानव) कोशिका की मशीनरी का उपयोग करते हैं। अतः एंटीबायोटिक वायरस को नष्ट नहीं कर सकती।', '1. **Action on Bacteria:** Antibiotics like penicillin block the biochemical pathway that bacteria use to build their protective **cell wall**, causing bacteria to die easily.
2. **Why Ineffective on Viruses:** Viruses lack cell walls and possess very few biochemical pathways of their own, hijacking host human cell machinery instead. Therefore antibiotics cannot kill viruses.',
    $json$[{"cue_hi":"पेनिसिलिन → बैक्टीरिया की कोशिका भित्ति पथ अवरुद्ध","cue_en":"Penicillin → blocks bacterial cell-wall synthesis"},{"cue_hi":"वायरस = कोशिका भित्ति अनुपस्थित, पोषी कोशिका पर निर्भर","cue_en":"Viruses = no cell wall, rely on host cell machinery"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"बैक्टीरिया की कोशिका भित्ति संश्लेषण अवरुद्ध करने की व्याख्या","criterion_en":"Explanation of blocking bacterial cell-wall synthesis"},{"step_no":2,"marks":1,"criterion_hi":"वायरस में कोशिका भित्ति/स्वतंत्र जैव-पथ न होने का स्पष्ट तर्क","criterion_en":"Clear explanation that viruses lack cell walls and own biochemical pathways"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000029-0014-4000-8000-000000000020', 'bseb-9-sci', 'bseb-9-sci-ch14', 'Prevention & Vaccination Principles', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB Class 9',
    '(क) "रोग का निवारण उसके उपचार से बेहतर है" — इसके तीन प्रमुख कारण लिखें। (ख) संक्रामक रोगों की रोकथाम की सामान्य व विशिष्ट (टीकाकरण) विधियों का विस्तार से वर्णन करें।',
    '(a) Give three reasons why "prevention of disease is better than cure". (b) Describe the general and specific (vaccination) methods of preventing infectious diseases.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    '### (क) निवारण उपचार से बेहतर क्यों है? (3 कारण)
1. रोग होने पर शारीरिक क्रियाएँ गंभीर रूप से क्षतिग्रस्त हो सकती हैं और संभवतः पूर्णतः ठीक न हों।
2. उपचार में समय लगता है जिससे रोगी को विश्राम करना पड़ता है तथा पढ़ाई/कार्य बाधित होता है।
3. संक्रामक रोगी समुदाय के अन्य स्वस्थ व्यक्तियों में रोग फैलाने का स्रोत बन सकता है।

### (ख) संक्रामक रोगों की रोकथाम की दो विधियाँ
1. **सामान्य विधियाँ (संक्रमण से बचाव व मजबूत प्रतिरक्षा):**
   - वायुजनित रोगों (TB, जुकाम) के लिए हवादार व कम भीड़ वाले आवास।
   - जलजनित रोगों (हैजा, टाइफाइड) के लिए स्वच्छ उबला/फिल्टर पेयजल।
   - रोगवाहक रोगों (मलेरिया, डेंगू) के लिए जलजमाव समाप्त करना व मच्छरदानी का उपयोग।
   - प्रतिरक्षा तंत्र को सशक्त रखने हेतु संतुलित पौष्टिक आहार।
2. **विशिष्ट विधि — प्रतिरक्षीकरण एवं टीकाकरण (Vaccination):**
   - टीके द्वारा किसी रोग के मृत या दुर्बल रोगाणु को शरीर में प्रवेश कराया जाता है। प्रतिरक्षा तंत्र उसे पहचानकर उससे लड़ता है और **प्रतिरक्षा स्मृति** बना लेता है। बाद में वास्तविक रोगाणु का हमला होने पर शरीर उसे तुरंत नष्ट कर देता है।
   - **उदाहरण:** चेचक का टीका (एडवर्ड जेनर), BCG (क्षयरोग), OPV (पोलियो), DPT (डिप्थीरिया, काली खांसी, टिटनेस) व खसरा।', '### (a) Why Prevention Is Better Than Cure (3 Reasons)
1. Once someone falls ill, body functions suffer damage and may never recover completely.
2. Treatment takes time, forcing bed rest and loss of school/work days.
3. An infected patient can become a source spreading disease to others in the community.

### (b) Two Methods of Preventing Infectious Diseases
1. **General Methods (Avoiding Exposure & Building Immunity):**
   - Well-ventilated, uncrowded living spaces against airborne diseases (TB, cold).
   - Safe boiled/treated drinking water against waterborne diseases (cholera, typhoid).
   - Eliminating stagnant water and using mosquito nets against vector-borne diseases (malaria, dengue).
   - Balanced nutritious food to sustain a strong immune system.
2. **Specific Method — Immunisation & Vaccination:**
   - A vaccine introduces a harmless killed/weakened mimic of a pathogen, prompting the immune system to fight it and store **immune memory**. Upon any future real infection, the immune system destroys the pathogen instantly.
   - **Examples:** Smallpox vaccine (Edward Jenner), BCG (TB), OPV (Polio), DPT (Diphtheria, Pertussis, Tetanus), and Measles.',
    $json$[{"cue_hi":"3 सीमाएँ: अंग क्षति, समय/आराम हानि, समुदाय में फैलाव","cue_en":"3 limits: organ damage, recovery time loss, community spread"},{"cue_hi":"सामान्य रोकथाम: वायु (हवादार), जल (स्वच्छ), मच्छर (जलजमाव नहीं), पोषण","cue_en":"General: air (ventilation), water (safe), vectors (no stagnant water), nutrition"},{"cue_hi":"विशिष्ट रोकथाम: टीका → प्रतिरक्षा स्मृति (जेनर, BCG, OPV, DPT)","cue_en":"Specific: vaccine → immune memory (Jenner, BCG, OPV, DPT)"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1.5,"criterion_hi":"उपचार की तीनों सीमाएँ (निवारण बेहतर क्यों)","criterion_en":"All three reasons why prevention is better than cure"},{"step_no":2,"marks":1.5,"criterion_hi":"वायु, जल, रोगवाहक व पोषण आधारित सामान्य रोकथाम विधियाँ","criterion_en":"General prevention across air, water, vectors, and nutrition"},{"step_no":3,"marks":1,"criterion_hi":"टीकाकरण की क्रियाविधि (प्रतिरक्षा स्मृति निर्माण)","criterion_en":"Mechanism of vaccination and immune memory"},{"step_no":4,"marks":1,"criterion_hi":"एडवर्ड जेनर व प्रमुख टीकों (BCG, OPV, DPT) के उदाहरण","criterion_en":"Edward Jenner and major vaccine examples (BCG, OPV, DPT)"}]$json$::jsonb,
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
