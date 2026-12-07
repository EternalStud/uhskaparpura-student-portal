-- =============================================================================
-- Students of Bihar (9-12) — BSEB Class 10 Science (Code 112) Part 1: Chemistry & Biology
-- Chapters 1–9 (Chemical Reactions to Heredity & Evolution) — 10/10 Visual Bilingual Mastery
-- 9 Chapters · 54 Visual Sections (6/ch) · 9 Lesson Plans · 180 Questions (144 PRACTICE + 36 EXAM_ONLY)
-- UUID Namespace: 10000022-0001..0009-4000-8000-000000000001..000000000020
-- 100% Idempotent (ON CONFLICT DO UPDATE) · Verified against QUALITY_CHECKLIST.md
-- =============================================================================

-- -----------------------------------------------------------------------------
-- 1. CHAPTERS CATALOG UPSERT (BSEB Class 10 Science Code 112 — Ch 1 to 9)
-- -----------------------------------------------------------------------------

INSERT INTO public.chapters (
  id, subject_id, chapter_no, title_en, title_hi, summary_en, summary_hi, bseb_weightage_marks, estimated_mins, is_published
) VALUES
  ('bseb-10-sci-ch1', 'bseb-10-sci', 1, 'Chemical Reactions and Equations', 'रासायनिक अभिक्रियाएँ एवं समीकरण', 'Balancing equations, combination, decomposition, displacement, double displacement, redox, corrosion, and rancidity.', 'समीकरण संतुलन, संयोजन, वियोजन, विस्थापन, द्विविस्थापन, रेडॉक्स, संक्षारण और विकृतगंधिता।', 6, 18, true),
  ('bseb-10-sci-ch2', 'bseb-10-sci', 2, 'Acids, Bases and Salts', 'अम्ल, क्षारक एवं लवण', 'Indicators, pH scale, chlor-alkali process, bleaching powder, baking soda, washing soda, and Plaster of Paris.', 'सूचक, pH स्केल, क्लोर-क्षार प्रक्रिया, विरंजक चूर्ण, बेकिंग सोडा, धोने का सोडा और प्लास्टर ऑफ पेरिस।', 7, 18, true),
  ('bseb-10-sci-ch3', 'bseb-10-sci', 3, 'Metals and Non-metals', 'धातु एवं अधातु', 'Physical and chemical properties, reactivity series, ionic bonding, roasting/calcination extraction, alloys, and corrosion.', 'भौतिक-रासायनिक गुण, सक्रियता श्रेणी, आयनिक बंधन, भर्जन/निस्तापन धातु निष्कर्षण, मिश्रधातु और संक्षारण।', 7, 18, true),
  ('bseb-10-sci-ch4', 'bseb-10-sci', 4, 'Carbon and its Compounds', 'कार्बन एवं उसके यौगिक', 'Covalent bonding, saturated and unsaturated hydrocarbons, homologous series, IUPAC naming, ethanol, ethanoic acid, soaps, detergents, and micelles.', 'सहसंयोजी आबंध, संतृप्त-असंतृप्त हाइड्रोकार्बन, समजातीय श्रेणी, IUPAC नामकरण, एथेनॉल, एथेनॉइक अम्ल, साबुन-अपमार्जक और मिसेल।', 8, 22, true),
  ('bseb-10-sci-ch5', 'bseb-10-sci', 5, 'Periodic Classification of Elements', 'तत्वों का आवर्त वर्गीकरण', 'Dobereiner triads, Newlands octaves, Mendeleev and Modern Periodic Table, groups, periods, valency, atomic size, and metallic trends.', 'डॉबेराइनर त्रिक, न्यूलैंड्स अष्टक, मेंडेलीफ व आधुनिक आवर्त सारणी, समूह-आवर्त, संयोजकता, परमाणु त्रिज्या और धात्विक प्रवृत्तियाँ।', 5, 16, true),
  ('bseb-10-sci-ch6', 'bseb-10-sci', 6, 'Life Processes', 'जैव प्रक्रम', 'Autotrophic nutrition and photosynthesis, human digestive system, aerobic and anaerobic respiration, human heart and double circulation, xylem/phloem transport, and nephron excretion.', 'स्वपोषी पोषण एवं प्रकाश संश्लेषण, मानव पाचन तंत्र, वायवीय-अवायवीय श्वसन, मानव हृदय व दोहरा परिसंचरण, जाइलम-फ्लोएम और वृक्काणु (नेफ्रॉन) उत्सर्जन।', 9, 24, true),
  ('bseb-10-sci-ch7', 'bseb-10-sci', 7, 'Control and Coordination', 'नियंत्रण एवं समन्वय', 'Neuron and synapse, reflex arc, human brain parts, plant hormones (auxin, gibberellin, cytokinin, ABA), tropic movements, and endocrine glands.', 'न्यूरॉन व सिनेप्स, प्रतिवर्ती चाप, मानव मस्तिष्क के भाग, पादप हार्मोन (ऑक्सिन, जिबरेलिन, साइटोकाइनिन, एब्सिसिक अम्ल), अनुवर्तन और अंतःस्रावी ग्रंथियाँ।', 6, 18, true),
  ('bseb-10-sci-ch8', 'bseb-10-sci', 8, 'How do Organisms Reproduce?', 'जीव जनन कैसे करते हैं?', 'Asexual reproduction (fission, budding, regeneration, spore formation, vegetative propagation), flower anatomy and pollination, human reproductive system, and reproductive health.', 'अलैंगिक जनन (विखंडन, मुकुलन, पुनरुद्भवन, बीजाणु, कायिक प्रवर्धन), पुष्प संरचना व परागण, मानव जनन तंत्र और जनन स्वास्थ्य।', 6, 18, true),
  ('bseb-10-sci-ch9', 'bseb-10-sci', 9, 'Heredity and Evolution', 'आनुवंशिकता एवं जैव विकास', 'Mendel pea experiments (monohybrid 3:1 and dihybrid 9:3:3:1), human sex determination (XX/XY), acquired vs inherited traits, Darwin evolution, homologous/analogous organs, and fossils.', 'मेंडल के मटर प्रयोग (एकसंकर 3:1 व द्विसंकर 9:3:3:1), मानव लिंग निर्धारण (XX/XY), उपार्जित-आनुवंशिक लक्षण, डार्विन जैव विकास, समजात-समरूप अंग और जीवाश्म।', 5, 16, true)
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
-- CHAPTER 1: BSEB-10-SCI-CH1 — Chemical Reactions and Equations
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-sci-ch1',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: रासायनिक अभिक्रियाएँ एवं समीकरण",
  "title_en": "30-Second Mindmap: Chemical Reactions and Equations",
  "read_time_seconds": 30,
  "central_node": {
    "id": "sci1-root",
    "label_hi": "रासायनिक अभिक्रियाएँ",
    "label_en": "Chemical Reactions",
    "subtitle_hi": "नए गुणों वाले नए पदार्थ बनना · द्रव्यमान संरक्षण का नियम",
    "subtitle_en": "Formation of new substances · Law of Conservation of Mass"
  },
  "branches": [
    {
      "id": "sci1-b1",
      "label_hi": "1. रासायनिक समीकरण व संतुलन",
      "label_en": "1. Equations & Balancing",
      "color": "#1E3A8A",
      "formula_latex": "2Mg + O_2 \\rightarrow 2MgO",
      "children": [
        {
          "id": "sci1-b1-1",
          "label_hi": "अभिकारक → उत्पाद",
          "label_en": "Reactants → Products",
          "detail_hi": "दोनों ओर प्रत्येक तत्व के परमाणुओं की संख्या बराबर (हिट एंड ट्रायल विधि)।",
          "detail_en": "Equal number of atoms of each element on both sides (Hit & Trial method)."
        },
        {
          "id": "sci1-b1-2",
          "label_hi": "भौतिक अवस्था संकेत",
          "label_en": "Physical State Symbols",
          "detail_hi": "(s) ठोस, (l) द्रव, (g) गैस, (aq) जलीय विलयन।",
          "detail_en": "(s) solid, (l) liquid, (g) gas, (aq) aqueous solution."
        }
      ]
    },
    {
      "id": "sci1-b2",
      "label_hi": "2. मुख्य अभिक्रिया प्रकार",
      "label_en": "2. Major Reaction Types",
      "color": "#059669",
      "formula_latex": "CaO + H_2O \\rightarrow Ca(OH)_2 + \\text{Heat}",
      "children": [
        {
          "id": "sci1-b2-1",
          "label_hi": "संयोजन व वियोजन",
          "label_en": "Combination & Decomposition",
          "detail_hi": "जुड़कर एक उत्पाद (संयोजन); ऊष्मा, प्रकाश या विद्युत से टूटना (वियोजन)।",
          "detail_en": "Combine into single product; split by heat, light, or electricity."
        },
        {
          "id": "sci1-b2-2",
          "label_hi": "विस्थापन व द्विविस्थापन",
          "label_en": "Displacement & Double Displacement",
          "detail_hi": "अधिक अभिक्रियाशील तत्व कम को हटाता है; आयनों का आदान-प्रदान अवक्षेप देता है।",
          "detail_en": "More reactive element displaces less reactive; ion exchange yields precipitate."
        }
      ]
    },
    {
      "id": "sci1-b3",
      "label_hi": "3. रेडॉक्स (उपचयन-अपचयन)",
      "label_en": "3. Redox Reactions",
      "color": "#D97706",
      "formula_latex": "CuO + H_2 \\rightarrow Cu + H_2O",
      "children": [
        {
          "id": "sci1-b3-1",
          "label_hi": "उपचयन (Oxidation)",
          "label_en": "Oxidation",
          "detail_hi": "ऑक्सीजन की वृद्धि या हाइड्रोजन का ह्रास (इलेक्ट्रॉन का त्याग)।",
          "detail_en": "Gain of oxygen or loss of hydrogen (loss of electrons)."
        },
        {
          "id": "sci1-b3-2",
          "label_hi": "अपचयन (Reduction)",
          "label_en": "Reduction",
          "detail_hi": "ऑक्सीजन का ह्रास या हाइड्रोजन की वृद्धि (इलेक्ट्रॉन का ग्रहण)।",
          "detail_en": "Loss of oxygen or gain of hydrogen (gain of electrons)."
        }
      ]
    },
    {
      "id": "sci1-b4",
      "label_hi": "4. दैनिक जीवन में उपचयन",
      "label_en": "4. Oxidation in Daily Life",
      "color": "#7C3AED",
      "children": [
        {
          "id": "sci1-b4-1",
          "label_hi": "संक्षारण (Corrosion)",
          "label_en": "Corrosion",
          "detail_hi": "लोहे पर लाल-भूरा जंग, चाँदी पर काली परत, ताँबे पर हरी परत।",
          "detail_en": "Reddish-brown rust on iron, black tarnish on silver, green coat on copper."
        },
        {
          "id": "sci1-b4-2",
          "label_hi": "विकृतगंधिता (Rancidity)",
          "label_en": "Rancidity",
          "detail_hi": "तेल-वसा का उपचयन; चिप्स की थैली में नाइट्रोजन (N₂) गैस भरकर बचाव।",
          "detail_en": "Oxidation of fats/oils; prevented by flushing chips packets with nitrogen (N₂)."
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "sci1-sec1-balancing",
    "order": 1,
    "heading_hi": "1. रासायनिक अभिक्रिया की पहचान और समीकरण संतुलन",
    "heading_en": "1. Identifying Chemical Reactions & Balancing Equations",
    "analogy_hi": "बिहार के गाँवों में दिवाली पर मिट्टी के घर की पुताई करते समय जब बिना बुझा चूना (CaO) पानी की बाल्टी में डाला जाता है, तो बाल्टी खौलने लगती है और भाप निकलती है! यही रासायनिक अभिक्रिया है। और संतुलन ठीक वैसा ही है जैसे दुकानदार के तराजू के दोनों पलड़ों का वजन बराबर रखना — बाईं ओर जितने परमाणु हों, दाईं ओर भी ठीक उतने ही परमाणु होने चाहिए।",
    "analogy_en": "During Diwali whitewashing in Bihar villages, dropping quicklime (CaO) into a bucket of water makes it boil with steam! That is a vivid chemical reaction. Balancing an equation is just like keeping a grocer’s balance scale level — the exact number of atoms of every element on the left must equal those on the right.",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "समीकरण संतुलन के 4 चरण (Fe + H₂O → Fe₃O₄ + H₂)",
      "title_en": "4 Steps of Balancing an Equation (Fe + H₂O → Fe₃O₄ + H₂)",
      "caption_hi": "सूत्र के अंदर का छोटा अंक (subscript) कभी न बदलें; केवल सूत्र के आगे गुणांक (coefficient) लगाएँ।",
      "caption_en": "Never alter subscripts inside formulas; adjust only front coefficients.",
      "direction": "LR",
      "steps": [
        {
          "id": "s1",
          "label_hi": "1. ढाँचा समीकरण",
          "label_en": "1. Skeletal Equation",
          "detail_hi": "Fe + H₂O → Fe₃O₄ + H₂ (प्रत्येक सूत्र को बॉक्स में मानें)",
          "detail_en": "Fe + H₂O → Fe₃O₄ + H₂ (keep formulas intact)",
          "accent": "slate"
        },
        {
          "id": "s2",
          "label_hi": "2. अधिकतम परमाणु चुनें",
          "label_en": "2. Pick Max-Atom Compound",
          "detail_hi": "Fe₃O₄ में 4 O हैं → बाईं ओर 4H₂O लगाएँ",
          "detail_en": "Fe₃O₄ has 4 O → place 4 before H₂O",
          "accent": "indigo"
        },
        {
          "id": "s3",
          "label_hi": "3. शेष तत्व संतुलित करें",
          "label_en": "3. Balance Remaining Atoms",
          "detail_hi": "H के लिए 4H₂ और Fe के लिए 3Fe लगाएँ",
          "detail_en": "Use 4H₂ for H and 3Fe for Fe",
          "accent": "amber"
        },
        {
          "id": "s4",
          "label_hi": "4. जाँच व अवस्था लिखें",
          "label_en": "4. Verify & Add States",
          "detail_hi": "3Fe(s) + 4H₂O(g) → Fe₃O₄(s) + 4H₂(g)",
          "detail_en": "3Fe(s) + 4H₂O(g) → Fe₃O₄(s) + 4H₂(g)",
          "accent": "emerald"
        }
      ],
      "edges": [
        {
          "from": "s1",
          "to": "s2",
          "label_hi": "O संतुलित",
          "label_en": "Balance O"
        },
        {
          "from": "s2",
          "to": "s3",
          "label_hi": "H व Fe संतुलित",
          "label_en": "Balance H & Fe"
        },
        {
          "from": "s3",
          "to": "s4",
          "label_hi": "अंतिम जाँच",
          "label_en": "Final Check"
        }
      ]
    },
    "concept_md_hi": "### रासायनिक अभिक्रिया के 5 प्रेक्षण (लक्षण)\nजब भी कोई रासायनिक परिवर्तन होता है, तो इनमें से एक या अधिक बदलाव दिखते हैं:\n1. **अवस्था में परिवर्तन:** जैसे मोम का जलकर $CO_2$ व जलवाष्प बनना।\n2. **रंग में परिवर्तन:** जैसे कॉपर सल्फेट के नीले विलयन में लोहे की कील डालने पर रंग हल्का हरा हो जाना।\n3. **गैस का निकास:** जैसे दानेदार जस्ते ($Zn$) पर तनु $H_2SO_4$ डालने पर $H_2$ गैस निकलना।\n4. **तापमान में परिवर्तन:** जैसे बिना बुझे चूने में पानी डालने पर ऊष्मा निकलना (ऊष्माक्षेपी)।\n5. **अवक्षेप (Precipitate) का बनना:** जैसे $Na_2SO_4 + BaCl_2$ मिलाने पर सफेद $BaSO_4$ नीचे बैठना।\n\n### मैग्नीशियम रिबन को जलाने से पहले रेगमाल से क्यों रगड़ते हैं?\nमैग्नीशियम हवा की ऑक्सीजन से क्रिया कर अपने ऊपर **मैग्नीशियम ऑक्साइड ($MgO$)** की एक पतली सुरक्षा परत बना लेता है। रेगमाल (Sandpaper) से इसे साफ करने पर शुद्ध मैग्नीशियम चमकदार श्वेत लौ के साथ जलता है:\n$$2Mg(s) + O_2(g) \\rightarrow 2MgO(s)$$\n\n### समीकरण संतुलित करना क्यों आवश्यक है?\n**द्रव्यमान संरक्षण के नियम (Law of Conservation of Mass)** के अनुसार किसी भी रासायनिक अभिक्रिया में द्रव्यमान का न तो निर्माण होता है और न ही विनाश। इसलिए अभिकारकों और उत्पादों में प्रत्येक तत्व के कुल परमाणुओं की संख्या समान होनी चाहिए।",
    "concept_md_en": "### 5 Observable Signs of a Chemical Reaction\nWhenever a chemical reaction occurs, one or more of the following changes appear:\n1. **Change in state:** e.g., burning wax forming $CO_2$ and water vapour.\n2. **Change in colour:** e.g., blue copper sulphate turning pale green when an iron nail is dipped in it.\n3. **Evolution of gas:** e.g., zinc granules reacting with dilute $H_2SO_4$ releasing $H_2$ gas.\n4. **Change in temperature:** e.g., quicklime reacting with water releasing intense heat (exothermic).\n5. **Formation of a precipitate:** e.g., white insoluble $BaSO_4$ settling when $Na_2SO_4$ meets $BaCl_2$.\n\n### Why is Magnesium Ribbon Cleaned Before Burning?\nMagnesium reacts slowly with air to form a protective coating of **magnesium oxide ($MgO$)** on its surface. Rubbing with sandpaper removes this layer so pure magnesium burns smoothly with a dazzling white flame:\n$$2Mg(s) + O_2(g) \\rightarrow 2MgO(s)$$\n\n### Why Must We Balance Chemical Equations?\nBy the **Law of Conservation of Mass**, matter can neither be created nor destroyed in a chemical reaction. Hence, the total number of atoms of every element must remain identical on both reactant and product sides.",
    "exam_tip_hi": "BSEB 2-अंक गारंटी प्रश्न: \"वायु में जलाने से पहले मैग्नीशियम रिबन को साफ क्यों किया जाता है?\" उत्तर में **MgO की परत हटाना** और समीकरण $2Mg + O_2 \\rightarrow 2MgO$ जरूर लिखें।",
    "exam_tip_en": "Guaranteed BSEB 2-mark question: \"Why is magnesium ribbon cleaned before burning in air?\" Always mention removing the **$MgO$ layer** and include $2Mg + O_2 \\rightarrow 2MgO$.",
    "glossary_terms": [
      {
        "term_hi": "अभिकारक (Reactants)",
        "term_en": "Reactants",
        "pronunciation_hi": "रिएक्टैंट्स",
        "definition_hi": "वे पदार्थ जो रासायनिक अभिक्रिया में भाग लेते हैं (तीर के बाईं ओर लिखे जाते हैं)।",
        "definition_en": "Substances that undergo chemical change in a reaction (written on the left of the arrow)."
      },
      {
        "term_hi": "कंकाली समीकरण (Skeletal Equation)",
        "term_en": "Skeletal Chemical Equation",
        "pronunciation_hi": "स्केलेटल इक्वेशन",
        "definition_hi": "असंतुलित रासायनिक समीकरण जिसमें दोनों ओर परमाणुओं की संख्या बराबर नहीं होती।",
        "definition_en": "An unbalanced chemical equation where atom counts on the two sides are unequal."
      },
      {
        "term_hi": "अवक्षेप (Precipitate)",
        "term_en": "Precipitate",
        "pronunciation_hi": "प्रेसिपिटेट",
        "definition_hi": "अभिक्रिया के दौरान जलीय विलयन में बनने वाला अघुलनशील ठोस पदार्थ।",
        "definition_en": "An insoluble solid substance formed inside an aqueous solution during a reaction."
      }
    ],
    "quick_check": {
      "q_hi": "समीकरण $H_2 + Cl_2 \\rightarrow HCl$ को संतुलित करें।",
      "q_en": "Balance the equation $H_2 + Cl_2 \\rightarrow HCl$.",
      "answer_hi": "$H_2(g) + Cl_2(g) \\rightarrow 2HCl(g)$ (दोनों ओर 2 H और 2 Cl परमाणु)।",
      "answer_en": "$H_2(g) + Cl_2(g) \\rightarrow 2HCl(g)$ (2 H and 2 Cl atoms on each side)."
    }
  },
  {
    "id": "sci1-sec2-types",
    "order": 2,
    "heading_hi": "2. रासायनिक अभिक्रियाओं के 5 प्रमुख प्रकार",
    "heading_en": "2. The 5 Major Types of Chemical Reactions",
    "analogy_hi": "इन पाँचों को क्रिकेट और मेले के खेल से समझें: दो दोस्त मिलकर एक टीम बनाएँ तो **संयोजन**; एक लड्डू टूटकर कई टुकड़ों में बँटे तो **वियोजन**; मजबूत खिलाड़ी कमजोर खिलाड़ी की जगह ले ले तो **विस्थापन**; और दो दोस्त आपस में अपनी साइकिल बदल लें तो **द्विविस्थापन**!",
    "analogy_en": "Picture them as everyday scenes: two friends joining into one team is **Combination**; one laddu breaking into pieces is **Decomposition**; a stronger player replacing a weaker one on the pitch is **Displacement**; and two friends swapping their bicycles is **Double Displacement**!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "पाँच प्रमुख रासायनिक अभिक्रियाओं की तुलनात्मक सारणी",
      "title_en": "Comparison Table of the 5 Major Chemical Reactions",
      "headers_hi": [
        "अभिक्रिया प्रकार",
        "मुख्य पहचान",
        "मानक संतुलित समीकरण",
        "प्रमुख प्रेक्षण"
      ],
      "headers_en": [
        "Reaction Type",
        "Core Signature",
        "Standard Balanced Equation",
        "Key Observation"
      ],
      "rows": [
        {
          "cells_hi": [
            "संयोजन (Combination)",
            "2 या अधिक अभिकारक → 1 उत्पाद",
            "CaO(s) + H₂O(l) → Ca(OH)₂(aq) + ऊष्मा",
            "अत्यधिक ऊष्मा निकलती है (ऊष्माक्षेपी)"
          ],
          "cells_en": [
            "Combination",
            "2+ reactants → 1 single product",
            "CaO(s) + H₂O(l) → Ca(OH)₂(aq) + Heat",
            "Intense heat released (exothermic)"
          ]
        },
        {
          "cells_hi": [
            "ऊष्मीय वियोजन (Thermal Decomposition)",
            "1 अभिकारक ऊष्मा से 2+ उत्पाद में टूटे",
            "2FeSO₄(s) → Fe₂O₃(s) + SO₂(g) + SO₃(g)",
            "हरा क्रिस्टल भूरा होता है; जलते गंधक की गंध"
          ],
          "cells_en": [
            "Thermal Decomposition",
            "1 reactant splits into 2+ by heat",
            "2FeSO₄(s) → Fe₂O₃(s) + SO₂(g) + SO₃(g)",
            "Green crystal turns brown; burning sulphur odour"
          ]
        },
        {
          "cells_hi": [
            "प्रकाशीय वियोजन (Photolysis)",
            "सूर्य के प्रकाश से टूटना",
            "2AgCl(s) → 2Ag(s) + Cl₂(g)",
            "सफेद AgCl धूप में धूसर (Grey) हो जाता है"
          ],
          "cells_en": [
            "Photolytic Decomposition",
            "Breakdown by sunlight",
            "2AgCl(s) → 2Ag(s) + Cl₂(g)",
            "White AgCl turns grey in sunlight (B&W photo)"
          ]
        },
        {
          "cells_hi": [
            "विस्थापन (Displacement)",
            "अधिक सक्रिय धातु कम सक्रिय को हटाए",
            "Fe(s) + CuSO₄(aq) → FeSO₄(aq) + Cu(s)",
            "नीला विलयन हल्का हरा; कील पर भूरा ताँबा"
          ],
          "cells_en": [
            "Displacement",
            "More reactive metal displaces less",
            "Fe(s) + CuSO₄(aq) → FeSO₄(aq) + Cu(s)",
            "Blue solution turns pale green; brown Cu on nail"
          ]
        },
        {
          "cells_hi": [
            "द्विविस्थापन (Double Displacement)",
            "आयनों का परस्पर आदान-प्रदान",
            "Na₂SO₄(aq) + BaCl₂(aq) → BaSO₄(s) + 2NaCl(aq)",
            "सफेद अघुलनशील BaSO₄ अवक्षेप बनता है"
          ],
          "cells_en": [
            "Double Displacement",
            "Mutual exchange of ions",
            "Na₂SO₄(aq) + BaCl₂(aq) → BaSO₄(s) + 2NaCl(aq)",
            "White insoluble BaSO₄ precipitate forms"
          ]
        }
      ]
    },
    "concept_md_hi": "### ऊष्माक्षेपी बनाम ऊष्माशोषी अभिक्रिया (BSEB का सबसे पसंदीदा अंतर)\n- **ऊष्माक्षेपी (Exothermic):** उत्पाद के साथ ऊष्मा बाहर निकलती है।\n  - **श्वसन (Respiration)** एक ऊष्माक्षेपी अभिक्रिया है क्योंकि ग्लूकोज टूटकर शरीर को ऊर्जा देता है:\n  $$C_6H_{12}O_6(aq) + 6O_2(aq) \\rightarrow 6CO_2(aq) + 6H_2O(l) + \\text{Energy}$$\n  - साग-सब्जियों का विघटित होकर कम्पोस्ट (खाद) बनना तथा प्राकृतिक गैस ($CH_4$) का दहन भी ऊष्माक्षेपी है।\n- **ऊष्माशोषी (Endothermic):** अभिक्रिया होने के लिए ऊष्मा, प्रकाश या विद्युत का अवशोषण होता है। सभी **वियोजन अभिक्रियाएँ** ऊष्माशोषी होती हैं।\n\n### लेड नाइट्रेट का ऊष्मीय वियोजन (रंग ट्रिक)\nजब सफेद लेड नाइट्रेट को परखनली में गर्म किया जाता है, तो **भूरे रंग का धुआँ** ($NO_2$ गैस) निकलता है:\n$$2Pb(NO_3)_2(s) \\xrightarrow{\\Delta} 2PbO(s) + 4NO_2(g) + O_2(g)$$\n\n### दीवारों पर सफेदी की चमक का रहस्य\nबुझा हुआ चूना ($Ca(OH)_2$) दीवार पर लगाने के 2–3 दिन बाद हवा की $CO_2$ से धीरे-धीरे क्रिया कर **कैल्सियम कार्बोनेट ($CaCO_3$)** की चमकदार पतली परत बना लेता है (यही संगमरमर का भी सूत्र है!):\n$$Ca(OH)_2(aq) + CO_2(g) \\rightarrow CaCO_3(s) + H_2O(l)$$",
    "concept_md_en": "### Exothermic vs Endothermic Reactions (High-Yield BSEB Distinction)\n- **Exothermic:** Heat energy is released along with the products.\n  - **Respiration** is exothermic because glucose breaks down to release energy for our cells:\n  $$C_6H_{12}O_6(aq) + 6O_2(aq) \\rightarrow 6CO_2(aq) + 6H_2O(l) + \\text{Energy}$$\n  - Decomposition of vegetable matter into compost and burning of natural gas ($CH_4$) are also exothermic.\n- **Endothermic:** Heat, light, or electricity is absorbed to drive the reaction. All **decomposition reactions** are endothermic.\n\n### Thermal Decomposition of Lead Nitrate (Colour Cue)\nHeating white lead nitrate powder emits **brown fumes** of nitrogen dioxide ($NO_2$) gas:\n$$2Pb(NO_3)_2(s) \\xrightarrow{\\Delta} 2PbO(s) + 4NO_2(g) + O_2(g)$$\n\n### Secret Behind Shiny Whitewashed Walls\nSlaked lime ($Ca(OH)_2$) applied on walls slowly reacts over 2–3 days with atmospheric $CO_2$ to form a glossy layer of **calcium carbonate ($CaCO_3$)** — the exact same chemical formula as marble!\n$$Ca(OH)_2(aq) + CO_2(g) \\rightarrow CaCO_3(s) + H_2O(l)$$",
    "exam_tip_hi": "याद रखें: श्याम-श्वेत फोटोग्राफी (Black & White Photography) में **$AgBr$** (सिल्वर ब्रोमाइड) और **$AgCl$** दोनों का उपयोग होता है — यह BSEB OMR में कई बार पूछा गया है!",
    "exam_tip_en": "Remember: Both **$AgBr$** (silver bromide) and **$AgCl$** are used in black-and-white photography — a frequent BSEB OMR question!",
    "glossary_terms": [
      {
        "term_hi": "ऊष्माक्षेपी अभिक्रिया (Exothermic Reaction)",
        "term_en": "Exothermic Reaction",
        "pronunciation_hi": "एक्सोथर्मिक रिएक्शन",
        "definition_hi": "वह अभिक्रिया जिसमें उत्पादों के निर्माण के साथ ऊष्मा भी उत्पन्न होती है।",
        "definition_en": "A chemical reaction in which heat energy is released along with the products."
      },
      {
        "term_hi": "अवक्षेपण अभिक्रिया (Precipitation Reaction)",
        "term_en": "Precipitation Reaction",
        "pronunciation_hi": "प्रेसिपिटेशन रिएक्शन",
        "definition_hi": "वह द्विविस्थापन अभिक्रिया जिसमें कोई अघुलनशील ठोस (अवक्षेप) बनता है।",
        "definition_en": "A double displacement reaction that produces an insoluble solid (precipitate)."
      }
    ],
    "quick_check": {
      "q_hi": "वियोजन अभिक्रिया को संयोजन अभिक्रिया के विपरीत क्यों कहा जाता है?",
      "q_en": "Why are decomposition reactions called the opposite of combination reactions?",
      "answer_hi": "संयोजन में दो या अधिक पदार्थ जुड़कर एकल उत्पाद बनाते हैं, जबकि वियोजन में एकल अभिकारक टूटकर दो या अधिक उत्पाद देता है।",
      "answer_en": "In combination, two or more substances form one product, whereas in decomposition a single reactant breaks down into two or more products."
    }
  },
  {
    "id": "sci1-sec3-electrolysis-redox",
    "order": 3,
    "heading_hi": "3. जल का विद्युत अपघटन, रेडॉक्स, संक्षारण व विकृतगंधिता",
    "heading_en": "3. Electrolysis of Water, Redox, Corrosion & Rancidity",
    "analogy_hi": "बरसात में बिहार के घरों के लोहे के ग्रिल और साइकिल की चेन पर लाल-भूरा जंग लग जाता है, और खुला रखा समोसा या नमकीन दो दिन में अजीब बदबू देने लगता है। दोनों का एक ही खलनायक है — **हवा की ऑक्सीजन द्वारा उपचयन (Oxidation)**! इसलिए पेंट लोहे को बचाता है और चिप्स के पैकेट में भरी नाइट्रोजन गैस चिप्स को कुरकुरा रखती है।",
    "analogy_en": "During the Bihar monsoon, iron window grilles and bicycle chains develop reddish-brown rust, and fried snacks left open smell stale after two days. Both share the same culprit — **Oxidation by air**! Paint shields iron from oxygen, while nitrogen gas flushed into chips bags keeps snacks crispy.",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "जल का विद्युत अपघटन (2:1 हाइड्रोजन व ऑक्सीजन आयतन अनुपात)",
      "title_en": "Electrolysis of Water (2:1 Volume Ratio of H₂ to O₂)",
      "caption_hi": "कैथोड (−) पर हाइड्रोजन गैस (2 आयतन) तथा एनोड (+) पर ऑक्सीजन गैस (1 आयतन) एकत्र होती है क्योंकि जल का सूत्र H₂O है।",
      "caption_en": "Hydrogen gas (2 volumes) collects at the Cathode (−) and Oxygen gas (1 volume) at the Anode (+) because water is H₂O.",
      "viewBox": "0 0 640 300",
      "elements": [
        {
          "kind": "rect",
          "x": 160,
          "y": 80,
          "width": 320,
          "height": 160,
          "rx": 10,
          "fill": "#EFF6FF",
          "stroke": "#1E3A8A",
          "strokeWidth": 3
        },
        {
          "kind": "rect",
          "x": 166,
          "y": 120,
          "width": 308,
          "height": 114,
          "rx": 4,
          "fill": "#BFDBFE",
          "stroke": "none"
        },
        {
          "kind": "rect",
          "x": 225,
          "y": 40,
          "width": 50,
          "height": 145,
          "rx": 22,
          "fill": "#FFFFFF",
          "stroke": "#0F172A",
          "strokeWidth": 2
        },
        {
          "kind": "rect",
          "x": 365,
          "y": 40,
          "width": 50,
          "height": 145,
          "rx": 22,
          "fill": "#FFFFFF",
          "stroke": "#0F172A",
          "strokeWidth": 2
        },
        {
          "kind": "rect",
          "x": 227,
          "y": 44,
          "width": 46,
          "height": 76,
          "rx": 18,
          "fill": "#FEF3C7",
          "stroke": "none"
        },
        {
          "kind": "rect",
          "x": 367,
          "y": 44,
          "width": 46,
          "height": 38,
          "rx": 18,
          "fill": "#DCFCE7",
          "stroke": "none"
        },
        {
          "kind": "rect",
          "x": 244,
          "y": 155,
          "width": 12,
          "height": 85,
          "fill": "#334155",
          "stroke": "#0F172A",
          "strokeWidth": 1.5
        },
        {
          "kind": "rect",
          "x": 384,
          "y": 155,
          "width": 12,
          "height": 85,
          "fill": "#334155",
          "stroke": "#0F172A",
          "strokeWidth": 1.5
        },
        {
          "kind": "line",
          "x1": 250,
          "y1": 240,
          "x2": 250,
          "y2": 272,
          "stroke": "#1E3A8A",
          "strokeWidth": 2.5
        },
        {
          "kind": "line",
          "x1": 390,
          "y1": 240,
          "x2": 390,
          "y2": 272,
          "stroke": "#DC2626",
          "strokeWidth": 2.5
        },
        {
          "kind": "line",
          "x1": 250,
          "y1": 272,
          "x2": 305,
          "y2": 272,
          "stroke": "#1E3A8A",
          "strokeWidth": 2.5
        },
        {
          "kind": "line",
          "x1": 335,
          "y1": 272,
          "x2": 390,
          "y2": 272,
          "stroke": "#DC2626",
          "strokeWidth": 2.5
        },
        {
          "kind": "line",
          "x1": 305,
          "y1": 263,
          "x2": 305,
          "y2": 281,
          "stroke": "#1E3A8A",
          "strokeWidth": 4
        },
        {
          "kind": "line",
          "x1": 335,
          "y1": 256,
          "x2": 335,
          "y2": 288,
          "stroke": "#DC2626",
          "strokeWidth": 3
        },
        {
          "kind": "label",
          "x": 250,
          "y": 28,
          "text_hi": "H₂ गैस (2 आयतन)",
          "text_en": "H₂ Gas (2 Volumes)",
          "fill": "#D97706",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 390,
          "y": 28,
          "text_hi": "O₂ गैस (1 आयतन)",
          "text_en": "O₂ Gas (1 Volume)",
          "fill": "#059669",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 145,
          "y": 195,
          "text_hi": "कैथोड (−)",
          "text_en": "Cathode (−)",
          "fill": "#1E3A8A",
          "fontSize": 12,
          "anchor": "end",
          "bold": true
        },
        {
          "kind": "label",
          "x": 495,
          "y": 195,
          "text_hi": "एनोड (+)",
          "text_en": "Anode (+)",
          "fill": "#DC2626",
          "fontSize": 12,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "label",
          "x": 320,
          "y": 215,
          "text_hi": "अम्लीकृत जल (H₂O + तनु H₂SO₄)",
          "text_en": "Acidified Water (H₂O + dil. H₂SO₄)",
          "fill": "#1E3A8A",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 320,
          "y": 294,
          "text_hi": "6V बैटरी",
          "text_en": "6V Battery",
          "fill": "#0F172A",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        }
      ]
    },
    "concept_md_hi": "### जल का विद्युत अपघटन (Electrolysis of Water)\n$$2H_2O(l) \\xrightarrow{\\text{Electricity}} 2H_2(g) + O_2(g)$$\n- शुद्ध जल विद्युत का कुचालक है, इसलिए चालकता बढ़ाने हेतु तनु $H_2SO_4$ की कुछ बूँदें मिलाई जाती हैं।\n- कैथोड ($-$) पर एकत्र गैस ($H_2$) का आयतन एनोड ($+$) पर एकत्र गैस ($O_2$) से **ठीक दोगुना ($2:1$)** होता है।\n\n### उपचयन-अपचयन (रेडॉक्स अभिक्रिया)\nजब किसी अभिक्रिया में एक अभिकारक उपचयित (ऑक्सीजन ग्रहण करे) तथा दूसरा अपचयित (ऑक्सीजन खोए) होता है, उसे **रेडॉक्स अभिक्रिया** कहते हैं:\n$$CuO + H_2 \\xrightarrow{\\Delta} Cu + H_2O$$\n- यहाँ $H_2$ का **उपचयन** ($H_2 \\rightarrow H_2O$) हुआ और $CuO$ का **अपचयन** ($CuO \\rightarrow Cu$) हुआ।\n- **ध्यान दें:** जो ऑक्सीजन देता है ($CuO$) वह **उपचायक (Oxidising Agent)** है, और जो ऑक्सीजन छीनता है ($H_2$) वह **अपचायक (Reducing Agent)** है।\n\n### संक्षारण (Corrosion) व विकृतगंधिता (Rancidity) से बचाव\n- **संक्षारण रोकथाम:** पेंट करना, तेल/ग्रीस लगाना, **यशदलेपन (Galvanisation — जस्ते की परत)**, तथा मिश्रधातु (जैसे स्टेनलेस स्टील) बनाना।\n- **विकृतगंधिता रोकथाम:** वायुरोधी डिब्बों में रखना, प्रतिऑक्सीकारक (Antioxidants) मिलाना, फ्रिज में रखना, और चिप्स के पैकेट से ऑक्सीजन हटाकर **कम सक्रिय नाइट्रोजन ($N_2$)** गैस भरना।",
    "concept_md_en": "### Electrolysis of Water\n$$2H_2O(l) \\xrightarrow{\\text{Electricity}} 2H_2(g) + O_2(g)$$\n- Pure water is a poor conductor, so a few drops of dilute $H_2SO_4$ are added to improve conductivity.\n- The volume of gas collected at the Cathode ($H_2$) is **exact double ($2:1$)** the volume at the Anode ($O_2$).\n\n### Oxidation-Reduction (Redox Reactions)\nWhen one reactant gets oxidised (gains oxygen) while the other gets reduced (loses oxygen) simultaneously, it is called a **Redox reaction**:\n$$CuO + H_2 \\xrightarrow{\\Delta} Cu + H_2O$$\n- Here $H_2$ is **oxidised** to $H_2O$ and $CuO$ is **reduced** to $Cu$.\n- **Key trap:** The substance giving oxygen ($CuO$) is the **Oxidising Agent**, while the one removing oxygen ($H_2$) is the **Reducing Agent**.\n\n### Prevention of Corrosion & Rancidity\n- **Preventing Corrosion:** Painting, oiling/greasing, **galvanisation (coating with zinc)**, and alloying (stainless steel).\n- **Preventing Rancidity:** Airtight containers, refrigeration, adding antioxidants, and flushing chips packets with inert **nitrogen ($N_2$)** gas.",
    "exam_tip_hi": "टॉपर ट्रिक: $MnO_2 + 4HCl \\rightarrow MnCl_2 + 2H_2O + Cl_2$ में $HCl$ उपचयित होकर $Cl_2$ बनता है (हाइड्रोजन की हानि) और $MnO_2$ अपचयित होकर $MnCl_2$ बनता है (ऑक्सीजन की हानि)।",
    "exam_tip_en": "Topper trick: In $MnO_2 + 4HCl \\rightarrow MnCl_2 + 2H_2O + Cl_2$, $HCl$ is oxidised to $Cl_2$ (loss of H) and $MnO_2$ is reduced to $MnCl_2$ (loss of O).",
    "glossary_terms": [
      {
        "term_hi": "रेडॉक्स अभिक्रिया (Redox Reaction)",
        "term_en": "Redox Reaction",
        "pronunciation_hi": "रेडॉक्स रिएक्शन",
        "definition_hi": "वह अभिक्रिया जिसमें उपचयन (Oxidation) और अपचयन (Reduction) एक साथ घटित होते हैं।",
        "definition_en": "A reaction in which oxidation and reduction take place simultaneously."
      },
      {
        "term_hi": "विकृतगंधिता (Rancidity)",
        "term_en": "Rancidity",
        "pronunciation_hi": "रैंसिडिटी",
        "definition_hi": "तेल व वसायुक्त खाद्य पदार्थों का उपचयित होकर दुर्गंधयुक्त और बेस्वाद हो जाना।",
        "definition_en": "Aerial oxidation of oils and fats in food leading to foul smell and bad taste."
      }
    ],
    "quick_check": {
      "q_hi": "अभिक्रिया $ZnO + C \\rightarrow Zn + CO$ में किसका उपचयन और किसका अपचयन हो रहा है?",
      "q_en": "In $ZnO + C \\rightarrow Zn + CO$, identify the substance oxidised and the substance reduced.",
      "answer_hi": "कार्बन ($C$) का उपचयन ($CO$ में) तथा जिंक ऑक्साइड ($ZnO$) का अपचयन ($Zn$ में) हो रहा है।",
      "answer_en": "Carbon ($C$) is oxidised to $CO$, while zinc oxide ($ZnO$) is reduced to $Zn$."
    }
  },
  {
    "id": "sci1-sec4-equations-card",
    "order": 4,
    "heading_hi": "4. अध्याय 1 का संपूर्ण संतुलित समीकरण कार्ड",
    "heading_en": "4. Complete Balanced Chemical Equations Master Card",
    "analogy_hi": "गणित में जैसे पहाड़े याद होने से सवाल सेकंडों में बनते हैं, वैसे ही अध्याय 1 के ये 7 संतुलित समीकरण याद कर लें तो बोर्ड परीक्षा के 6 अंक आपकी जेब में पक्के हैं!",
    "analogy_en": "Just as multiplication tables make maths effortless, mastering these 7 core balanced equations locks in all 6 marks of Chapter 1 in the BSEB exam!",
    "visual_diagram": {
      "type": "FORMULA_CARD",
      "title_hi": "अध्याय 1 के 6 सर्वाधिक महत्वपूर्ण संतुलित समीकरण",
      "title_en": "6 Most High-Yield Balanced Equations of Chapter 1",
      "formulas": [
        {
          "latex": "CaO(s) + H_2O(l) \\rightarrow Ca(OH)_2(aq) + \\text{Heat}",
          "meaning_hi": "बिना बुझा चूना + जल → बुझा चूना (संयोजन व ऊष्माक्षेपी)",
          "meaning_en": "Quicklime + Water → Slaked lime (Combination & Exothermic)"
        },
        {
          "latex": "CaCO_3(s) \\xrightarrow{\\Delta} CaO(s) + CO_2(g)",
          "meaning_hi": "चूना पत्थर का ऊष्मीय वियोजन (सीमेंट उद्योग में उपयोग)",
          "meaning_en": "Thermal decomposition of limestone (used in cement industry)"
        },
        {
          "latex": "2Pb(NO_3)_2(s) \\xrightarrow{\\Delta} 2PbO(s) + 4NO_2(g) + O_2(g)",
          "meaning_hi": "लेड नाइट्रेट का वियोजन — NO₂ का भूरा धुआँ",
          "meaning_en": "Lead nitrate decomposition — brown fumes of NO₂"
        },
        {
          "latex": "2AgBr(s) \\xrightarrow{\\text{Sunlight}} 2Ag(s) + Br_2(g)",
          "meaning_hi": "प्रकाशीय वियोजन — श्याम-श्वेत फोटोग्राफी में उपयोग",
          "meaning_en": "Photolytic decomposition — used in black-and-white photography"
        },
        {
          "latex": "Fe(s) + CuSO_4(aq) \\rightarrow FeSO_4(aq) + Cu(s)",
          "meaning_hi": "विस्थापन — नीला विलयन हल्का हरा हो जाता है",
          "meaning_en": "Displacement — blue solution turns pale green"
        },
        {
          "latex": "Na_2SO_4(aq) + BaCl_2(aq) \\rightarrow BaSO_4(s) + 2NaCl(aq)",
          "meaning_hi": "द्विविस्थापन व अवक्षेपण — सफेद BaSO₄ अवक्षेप",
          "meaning_en": "Double displacement & precipitation — white BaSO₄ precipitate"
        }
      ]
    },
    "concept_md_hi": "### रंग परिवर्तन की अचूक तालिका (MCQ में 100% सटीकता के लिए)\n- **$CuSO_4$ विलयन:** नीला $\\rightarrow$ $Fe$ डालने पर **$FeSO_4$ (हल्का हरा)**।\n- **ताँबे का चूर्ण ($Cu$, भूरा-लाल):** हवा में गर्म करने पर **$CuO$ (काला)**; फिर $H_2$ प्रवाहित करने पर पुनः भूरा **$Cu$**।\n- **सिल्वर क्लोराइड ($AgCl$, सफेद):** सूर्य के प्रकाश में **धूसर (Grey) सिल्वर ($Ag$)**।\n- **लेड आयोडाइड ($PbI_2$):** $Pb(NO_3)_2 + 2KI$ मिलाने पर **चमकदार पीला अवक्षेप** बनता है।",
    "concept_md_en": "### Unfailing Colour-Change Cheat Sheet (For 100% MCQ Accuracy)\n- **$CuSO_4$ solution:** Blue $\\rightarrow$ adding $Fe$ produces **$FeSO_4$ (pale green)**.\n- **Copper powder ($Cu$, reddish-brown):** Heated in air forms **$CuO$ (black)**; passing $H_2$ restores brown **$Cu$**.\n- **Silver chloride ($AgCl$, white):** In sunlight turns **grey silver ($Ag$)**.\n- **Lead iodide ($PbI_2$):** Mixing $Pb(NO_3)_2 + 2KI$ forms a **bright yellow precipitate**.",
    "exam_tip_hi": "परीक्षा में किसी भी समीकरण के नीचे उसकी अवस्था $(s), (l), (g), (aq)$ और तीर के ऊपर शर्त (ऊष्मा/$\\Delta$ या सूर्य का प्रकाश) लिखने पर परीक्षक पूरे अंक देते हैं।",
    "exam_tip_en": "Writing physical states $(s), (l), (g), (aq)$ and reaction conditions (Heat/$\\Delta$ or Sunlight) above the arrow guarantees full credit in BSEB grading.",
    "glossary_terms": [
      {
        "term_hi": "उपचायक (Oxidising Agent)",
        "term_en": "Oxidising Agent",
        "pronunciation_hi": "ऑक्सीडाइजिंग एजेंट",
        "definition_hi": "वह पदार्थ जो दूसरे को ऑक्सीजन दे या हाइड्रोजन हटाए और स्वयं अपचयित हो।",
        "definition_en": "Substance that supplies oxygen or removes hydrogen and itself gets reduced."
      },
      {
        "term_hi": "अपचायक (Reducing Agent)",
        "term_en": "Reducing Agent",
        "pronunciation_hi": "रिड्यूसिंग एजेंट",
        "definition_hi": "वह पदार्थ जो दूसरे से ऑक्सीजन हटाए या हाइड्रोजन दे और स्वयं उपचयित हो।",
        "definition_en": "Substance that removes oxygen or supplies hydrogen and itself gets oxidised."
      }
    ],
    "quick_check": {
      "q_hi": "जब $Pb(NO_3)_2$ और $KI$ के विलयन मिलाए जाते हैं तो किस रंग का अवक्षेप बनता है?",
      "q_en": "What colour precipitate forms when $Pb(NO_3)_2$ and $KI$ solutions are mixed?",
      "answer_hi": "लेड आयोडाइड ($PbI_2$) का पीला अवक्षेप बनता है।",
      "answer_en": "A bright yellow precipitate of lead iodide ($PbI_2$) forms."
    }
  },
  {
    "id": "sci1-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (NCERT/SCERT बिहार) के संपूर्ण अभ्यास प्रश्नोत्तर एवं रासायनिक समीकरण",
    "heading_en": "5. Complete NCERT/SCERT Bihar Textbook Exercises & Balanced Equations",
    "analogy_hi": "बिहार बोर्ड के 90% लघु और दीर्घ उत्तरीय प्रश्न सीधे NCERT/SCERT पाठ्यपुस्तक के पाठगत और अभ्यास प्रश्नों से आते हैं — इन्हें एक साथ क्रमबद्ध हल करने से पूरी किताब मुट्ठी में आ जाती है।",
    "analogy_en": "Over 90% of BSEB short and long questions come straight from NCERT/SCERT in-text and back exercises — mastering them systematically secures the entire chapter.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "NCERT/SCERT अध्याय 1 अभ्यास — मुख्य संतुलन व अभिक्रिया समाधान",
      "title_en": "NCERT/SCERT Ch 1 Exercises — Key Balancing & Reaction Solutions",
      "headers_hi": [
        "अभ्यास प्रश्न",
        "संतुलित रासायनिक समीकरण",
        "अभिक्रिया का प्रकार"
      ],
      "headers_en": [
        "Textbook Exercise",
        "Balanced Chemical Equation",
        "Reaction Type"
      ],
      "rows": [
        {
          "cells_hi": [
            "Q6(a) नाइट्रिक अम्ल + कैल्सियम हाइड्रॉक्साइड",
            "2HNO₃ + Ca(OH)₂ → Ca(NO₃)₂ + 2H₂O",
            "द्विविस्थापन (उदासीनीकरण)"
          ],
          "cells_en": [
            "Q6(a) Nitric acid + Calcium hydroxide",
            "2HNO₃ + Ca(OH)₂ → Ca(NO₃)₂ + 2H₂O",
            "Double displacement (Neutralisation)"
          ]
        },
        {
          "cells_hi": [
            "Q6(b) सोडियम हाइड्रॉक्साइड + सल्फ्यूरिक अम्ल",
            "2NaOH + H₂SO₄ → Na₂SO₄ + 2H₂O",
            "द्विविस्थापन (उदासीनीकरण)"
          ],
          "cells_en": [
            "Q6(b) Sodium hydroxide + Sulphuric acid",
            "2NaOH + H₂SO₄ → Na₂SO₄ + 2H₂O",
            "Double displacement (Neutralisation)"
          ]
        },
        {
          "cells_hi": [
            "Q6(d) बेरियम क्लोराइड + सल्फ्यूरिक अम्ल",
            "BaCl₂ + H₂SO₄ → BaSO₄(s) + 2HCl",
            "द्विविस्थापन व अवक्षेपण"
          ],
          "cells_en": [
            "Q6(d) Barium chloride + Sulphuric acid",
            "BaCl₂ + H₂SO₄ → BaSO₄(s) + 2HCl",
            "Double displacement & Precipitation"
          ]
        },
        {
          "cells_hi": [
            "Q7(b) जिंक + सिल्वर नाइट्रेट",
            "Zn + 2AgNO₃ → Zn(NO₃)₂ + 2Ag",
            "विस्थापन अभिक्रिया"
          ],
          "cells_en": [
            "Q7(b) Zinc + Silver nitrate",
            "Zn + 2AgNO₃ → Zn(NO₃)₂ + 2Ag",
            "Displacement reaction"
          ]
        },
        {
          "cells_hi": [
            "Q7(c) एल्युमिनियम + कॉपर क्लोराइड",
            "2Al + 3CuCl₂ → 2AlCl₃ + 3Cu",
            "विस्थापन अभिक्रिया"
          ],
          "cells_en": [
            "Q7(c) Aluminium + Copper chloride",
            "2Al + 3CuCl₂ → 2AlCl₃ + 3Cu",
            "Displacement reaction"
          ]
        },
        {
          "cells_hi": [
            "Q8(a) पोटैशियम ब्रोमाइड + बेरियम आयोडाइड",
            "2KBr(aq) + BaI₂(aq) → 2KI(aq) + BaBr₂(s)",
            "द्विविस्थापन अभिक्रिया"
          ],
          "cells_en": [
            "Q8(a) Potassium bromide + Barium iodide",
            "2KBr(aq) + BaI₂(aq) → 2KI(aq) + BaBr₂(s)",
            "Double displacement reaction"
          ]
        },
        {
          "cells_hi": [
            "Q8(b) जिंक कार्बोनेट का तापन",
            "ZnCO₃(s) → ZnO(s) + CO₂(g)",
            "ऊष्मीय वियोजन अभिक्रिया"
          ],
          "cells_en": [
            "Q8(b) Heating Zinc carbonate",
            "ZnCO₃(s) → ZnO(s) + CO₂(g)",
            "Thermal decomposition"
          ]
        }
      ]
    },
    "concept_md_hi": "### पाठ्यपुस्तक के महत्वपूर्ण व्याख्यात्मक प्रश्नोत्तर (NCERT Q10–Q20)\n- **प्रश्न 10: श्वसन को ऊष्माक्षेपी अभिक्रिया क्यों कहते हैं?**\n  उत्तर: पाचन के दौरान भोजन का कार्बोहाइड्रेट ग्लूकोज ($C_6H_{12}O_6$) में टूटता है। श्वसन में यह ग्लूकोज कोशिकाओं की ऑक्सीजन से मिलकर $CO_2$, जल और बड़ी मात्रा में **ऊष्मा/ऊर्जा** मुक्त करता है: $C_6H_{12}O_6 + 6O_2 \\rightarrow 6CO_2 + 6H_2O + \\text{Energy}$।\n- **प्रश्न 14: सिल्वर के शोधन में सिल्वर नाइट्रेट के विलयन से सिल्वर प्राप्त करने हेतु कॉपर द्वारा विस्थापन किया जाता है। समीकरण लिखें:**\n  $$2AgNO_3(aq) + Cu(s) \\rightarrow Cu(NO_3)_2(aq) + 2Ag(s)$$\n- **प्रश्न 17: एक भूरे रंग का चमकदार तत्व X को वायु में गर्म करने पर वह काले रंग का हो जाता है। X और काले यौगिक का नाम बताएँ:**\n  उत्तर: तत्व $X$ = **कॉपर ($Cu$)** तथा काला यौगिक = **कॉपर ऑक्साइड ($CuO$)**। समीकरण: $2Cu + O_2 \\xrightarrow{\\Delta} 2CuO$।\n- **प्रश्न 18: लोहे की वस्तुओं पर हम पेंट क्यों करते हैं?**\n  उत्तर: पेंट लोहे की सतह और वायुमंडल की ऑक्सीजन व नमी के बीच अवरोधक परत बना देता है, जिससे जंग (संक्षारण) नहीं लगता।\n- **प्रश्न 19: तेल एवं वसायुक्त खाद्य पदार्थों को नाइट्रोजन से प्रभावित क्यों किया जाता है?**\n  उत्तर: नाइट्रोजन एक कम सक्रिय (प्रतिऑक्सीकारक) गैस है जो ऑक्सीजन को बाहर निकालकर भोजन को विकृतगंधी होने से बचाती है।",
    "concept_md_en": "### Essential Textbook Descriptive Solutions (NCERT Q10–Q20)\n- **Q10: Why is respiration considered an exothermic reaction?**\n  Answer: During digestion, carbohydrates break into glucose ($C_6H_{12}O_6$), which combines with oxygen in cells to release $CO_2$, water, and **energy**: $C_6H_{12}O_6 + 6O_2 \\rightarrow 6CO_2 + 6H_2O + \\text{Energy}$.\n- **Q14: Write the equation for displacement of silver from silver nitrate by copper metal:**\n  $$2AgNO_3(aq) + Cu(s) \\rightarrow Cu(NO_3)_2(aq) + 2Ag(s)$$\n- **Q17: A shiny brown element X on heating in air turns black. Name X and the black compound:**\n  Answer: Element $X$ = **Copper ($Cu$)** and black compound = **Copper(II) oxide ($CuO$)**. Equation: $2Cu + O_2 \\xrightarrow{\\Delta} 2CuO$.\n- **Q18: Why do we apply paint on iron articles?**\n  Answer: Paint forms a barrier cutting off contact of iron with atmospheric oxygen and moisture, preventing rusting (corrosion).\n- **Q19: Why are oil and fat containing food items flushed with nitrogen?**\n  Answer: Nitrogen is an unreactive antioxidant gas that displaces oxygen and prevents fats from turning rancid.",
    "exam_tip_hi": "NCERT प्रश्न 17 (भूरा तत्व X = कॉपर, काला यौगिक = CuO) बिहार बोर्ड में 2 अंक और 1 अंक दोनों रूपों में बार-बार आता है।",
    "exam_tip_en": "NCERT Q17 (shiny brown X = Copper, black compound = CuO) appears repeatedly in both 1-mark MCQs and 2-mark BSEB questions.",
    "glossary_terms": [
      {
        "term_hi": "बिना बुझा चूना (Quicklime)",
        "term_en": "Quicklime (CaO)",
        "pronunciation_hi": "क्विकलाइम",
        "definition_hi": "कैल्सियम ऑक्साइड (CaO), जो जल के साथ तीव्र ऊष्माक्षेपी अभिक्रिया कर बुझा चूना बनाता है।",
        "definition_en": "Calcium oxide (CaO), which reacts vigorously with water to form slaked lime."
      },
      {
        "term_hi": "बुझा हुआ चूना (Slaked Lime)",
        "term_en": "Slaked Lime",
        "pronunciation_hi": "स्लेक्ड लाइम",
        "definition_hi": "कैल्सियम हाइड्रॉक्साइड Ca(OH)₂, जिसका उपयोग दीवारों की सफेदी में होता है।",
        "definition_en": "Calcium hydroxide Ca(OH)₂, used for whitewashing walls."
      }
    ],
    "quick_check": {
      "q_hi": "NCERT प्रश्न 1: $2PbO + C \\rightarrow 2Pb + CO_2$ में कौन-से कथन असत्य हैं? (a) सीसा अपचयित हो रहा है, (b) $CO_2$ उपचयित हो रहा है।",
      "q_en": "NCERT Q1: In $2PbO + C \\rightarrow 2Pb + CO_2$, which statements are incorrect? (a) Lead is getting reduced, (b) $CO_2$ is getting oxidised.",
      "answer_hi": "दोनों (a) और (b) असत्य हैं — वास्तव में लेड ऑक्साइड ($PbO$) अपचयित हो रहा है और कार्बन ($C$) उपचयित हो रहा है।",
      "answer_en": "Both (a) and (b) are incorrect — actually lead oxide ($PbO$) is getting reduced and carbon ($C$) is getting oxidised."
    }
  },
  {
    "id": "sci1-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड विगत वर्षों के प्रश्न (BSEB PYQ 2018–2025 मास्टर बैंक)",
    "heading_en": "6. Bihar Board Previous Years Questions (BSEB PYQ 2018–2025 Master Bank)",
    "analogy_hi": "विगत 8 वर्षों के बिहार बोर्ड पेपर देखने पर साफ पता चलता है कि बोर्ड हर साल **श्वसन, चिप्स में नाइट्रोजन, संतुलित समीकरण, विस्थापन और रेडॉक्स** में से 4–6 अंकों के प्रश्न अवश्य पूछता है।",
    "analogy_en": "Reviewing the past 8 years of Bihar Board papers shows a crystal-clear pattern: **respiration, nitrogen in chips, balancing, displacement, and redox** reliably fetch 4–6 marks every single year.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB कक्षा 10 विज्ञान अध्याय 1 — विगत वर्षों के प्रश्न (2018–2025)",
      "title_en": "BSEB Class 10 Science Ch 1 — Previous Year Questions (2018–2025)",
      "headers_hi": [
        "वर्ष व अंक",
        "पूछा गया प्रश्न",
        "सटीक बोर्ड उत्तर कुंजी"
      ],
      "headers_en": [
        "Year & Marks",
        "Asked Question",
        "Exact Board Answer Key"
      ],
      "rows": [
        {
          "cells_hi": [
            "BSEB 2025 (1M)",
            "श्वसन किस प्रकार की रासायनिक अभिक्रिया है?",
            "उपचयन एवं ऊष्माक्षेपी (Exothermic)"
          ],
          "cells_en": [
            "BSEB 2025 (1M)",
            "What type of chemical reaction is respiration?",
            "Oxidation and Exothermic"
          ]
        },
        {
          "cells_hi": [
            "BSEB 2024 (1M)",
            "Fe₂O₃ + 2Al → Al₂O₃ + 2Fe किस प्रकार की अभिक्रिया है?",
            "विस्थापन अभिक्रिया (Displacement / Thermite)"
          ],
          "cells_en": [
            "BSEB 2024 (1M)",
            "What type of reaction is Fe₂O₃ + 2Al → Al₂O₃ + 2Fe?",
            "Displacement reaction (Thermite)"
          ]
        },
        {
          "cells_hi": [
            "BSEB 2023 (2M)",
            "संतुलित रासायनिक समीकरण क्या है? इसे संतुलित करना क्यों आवश्यक है?",
            "दोनों ओर समान परमाणु; द्रव्यमान संरक्षण नियम के पालन हेतु।"
          ],
          "cells_en": [
            "BSEB 2023 (2M)",
            "What is a balanced equation and why must we balance it?",
            "Equal atoms on both sides; to obey Law of Conservation of Mass."
          ]
        },
        {
          "cells_hi": [
            "BSEB 2022 (1M)",
            "शाक-सब्जियों का विघटित होकर कम्पोस्ट बनना किस अभिक्रिया का उदाहरण है?",
            "ऊष्माक्षेपी अभिक्रिया (Exothermic)"
          ],
          "cells_en": [
            "BSEB 2022 (1M)",
            "Decomposition of vegetable matter into compost is which reaction?",
            "Exothermic reaction"
          ]
        },
        {
          "cells_hi": [
            "BSEB 2021 (1M)",
            "चिप्स की थैली में कौन-सी गैस भरी जाती है?",
            "नाइट्रोजन गैस (N₂) — विकृतगंधिता रोकने हेतु"
          ],
          "cells_en": [
            "BSEB 2021 (1M)",
            "Which gas is filled inside chips packets?",
            "Nitrogen gas (N₂) — to prevent rancidity"
          ]
        },
        {
          "cells_hi": [
            "BSEB 2020 (2M)",
            "लोहे की कील को CuSO₄ के विलयन में डुबोने पर विलयन का रंग क्यों बदलता है?",
            "Fe अधिक सक्रिय होने से Cu को विस्थापित कर हरा FeSO₄ बनाता है।"
          ],
          "cells_en": [
            "BSEB 2020 (2M)",
            "Why does CuSO₄ colour change when an iron nail is dipped in it?",
            "More reactive Fe displaces Cu forming pale green FeSO₄."
          ]
        },
        {
          "cells_hi": [
            "BSEB 2019 (1M)",
            "सिल्वर क्लोराइड (AgCl) का रंग क्या होता है?",
            "श्वेत (White) — सूर्य के प्रकाश में धूसर Ag बनता है"
          ],
          "cells_en": [
            "BSEB 2019 (1M)",
            "What is the colour of Silver Chloride (AgCl)?",
            "White — turns grey Ag in sunlight"
          ]
        },
        {
          "cells_hi": [
            "BSEB 2018 (5M)",
            "रासायनिक अभिक्रियाओं के प्रमुख प्रकारों का उदाहरण सहित वर्णन करें।",
            "संयोजन, वियोजन, विस्थापन, द्विविस्थापन व रेडॉक्स — प्रत्येक का समीकरण।"
          ],
          "cells_en": [
            "BSEB 2018 (5M)",
            "Describe major types of chemical reactions with equations.",
            "Combination, Decomposition, Displacement, Double displacement & Redox with equations."
          ]
        }
      ]
    },
    "concept_md_hi": "### 2026 बोर्ड परीक्षा के लिए हाई-प्रोबेबिलिटी संभावित प्रश्न\n1. **लघु उत्तरीय (2 अंक):** ऊष्माक्षेपी और ऊष्माशोषी अभिक्रिया में दो अंतर समीकरण सहित लिखें।\n2. **लघु उत्तरीय (2 अंक):** अवक्षेपण अभिक्रिया किसे कहते हैं? $Na_2SO_4$ व $BaCl_2$ का संतुलित समीकरण दें।\n3. **लघु उत्तरीय (2 अंक):** संक्षारण और विकृतगंधिता से बचाव के दो-दो उपाय लिखें।\n4. **दीर्घ उत्तरीय (5 अंक):** जल के विद्युत अपघटन का नामांकित चित्र बनाकर समझाएँ कि एक परखनली में एकत्र गैस की मात्रा दूसरी से दोगुनी क्यों होती है।",
    "concept_md_en": "### High-Probability Predicted Questions for 2026 Board Exam\n1. **Short (2M):** State two differences between exothermic and endothermic reactions with balanced equations.\n2. **Short (2M):** Define precipitation reaction with the balanced equation of $Na_2SO_4$ and $BaCl_2$.\n3. **Short (2M):** Give two preventive measures each for corrosion and rancidity.\n4. **Long (5M):** Explain electrolysis of water with a labelled diagram and justify why one test tube collects double the gas volume of the other.",
    "exam_tip_hi": "अंतिम जाँच नियम: जब भी कोई समीकरण लिखें, दाएँ व बाएँ दोनों ओर O, H और धातु परमाणुओं को उँगलियों पर गिनकर पक्का कर लें — एक भी असंतुलित अंक 0.5 अंक कटवा सकता है।",
    "exam_tip_en": "Final check rule: Whenever writing an equation, count O, H, and metal atoms on both sides on your fingers — an unbalanced equation can cost 0.5 marks.",
    "glossary_terms": [
      {
        "term_hi": "यशदलेपन (Galvanisation)",
        "term_en": "Galvanisation",
        "pronunciation_hi": "गैल्वनाइजेशन",
        "definition_hi": "लोहे या इस्पात को जंग से बचाने के लिए उस पर जस्ते (Zn) की पतली परत चढ़ाना।",
        "definition_en": "Coating iron or steel with a thin layer of zinc (Zn) to prevent rusting."
      },
      {
        "term_hi": "प्रतिऑक्सीकारक (Antioxidant)",
        "term_en": "Antioxidant",
        "pronunciation_hi": "एंटीऑक्सीडेंट",
        "definition_hi": "वे पदार्थ जो तेल व वसा के उपचयन को रोककर भोजन को ताजा रखते हैं।",
        "definition_en": "Substances that prevent oxidation of fats and oils to keep food fresh."
      }
    ],
    "quick_check": {
      "q_hi": "BSEB 2022 व 2025: श्वसन और कम्पोस्ट बनना दोनों किस प्रकार की ऊष्मीय अभिक्रियाएँ हैं?",
      "q_en": "BSEB 2022 & 2025: Respiration and compost formation are both which thermal type of reaction?",
      "answer_hi": "दोनों ऊष्माक्षेपी (Exothermic) अभिक्रियाएँ हैं।",
      "answer_en": "Both are Exothermic reactions."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [
    {
      "latex": "2Mg + O_2 \\rightarrow 2MgO",
      "label_hi": "मैग्नीशियम का दहन (संयोजन)",
      "label_en": "Burning of Magnesium (Combination)",
      "when_to_use_hi": "संयोजन व ऑक्सीकरण के उदाहरण में",
      "when_to_use_en": "Example of combination and oxidation"
    },
    {
      "latex": "CaO + H_2O \\rightarrow Ca(OH)_2 + \\text{Heat}",
      "label_hi": "बिना बुझे चूने का बुझना (ऊष्माक्षेपी)",
      "label_en": "Slaking of Quicklime (Exothermic)",
      "when_to_use_hi": "संयोजन और ऊष्माक्षेपी प्रश्न में",
      "when_to_use_en": "Combination & exothermic questions"
    },
    {
      "latex": "2FeSO_4 \\xrightarrow{\\Delta} Fe_2O_3 + SO_2 + SO_3",
      "label_hi": "फेरस सल्फेट का ऊष्मीय वियोजन",
      "label_en": "Thermal decomposition of Ferrous sulphate"
    },
    {
      "latex": "2H_2O \\xrightarrow{\\text{Electricity}} 2H_2 + O_2",
      "label_hi": "जल का विद्युत अपघटन (2:1 अनुपात)",
      "label_en": "Electrolysis of Water (2:1 ratio)"
    },
    {
      "latex": "CuO + H_2 \\xrightarrow{\\Delta} Cu + H_2O",
      "label_hi": "रेडॉक्स अभिक्रिया का मानक उदाहरण",
      "label_en": "Standard Redox reaction example"
    }
  ],
  "key_dates_or_facts": [
    {
      "tag": "2:1 Ratio",
      "fact_hi": "जल के विद्युत अपघटन में कैथोड पर H₂ और एनोड पर O₂ का आयतन अनुपात 2:1 होता है।",
      "fact_en": "In electrolysis of water, volume ratio of H₂ (cathode) to O₂ (anode) is 2:1."
    },
    {
      "tag": "AgCl / AgBr",
      "fact_hi": "सिल्वर क्लोराइड (श्वेत) व सिल्वर ब्रोमाइड का उपयोग श्याम-श्वेत फोटोग्राफी में होता है।",
      "fact_en": "Silver chloride (white) & silver bromide are used in black-and-white photography."
    },
    {
      "tag": "CaCO₃",
      "fact_hi": "संगमरमर, खड़िया और चूना पत्थर तीनों का रासायनिक सूत्र CaCO₃ है।",
      "fact_en": "Marble, chalk, and limestone all share the formula CaCO₃."
    },
    {
      "tag": "N₂ Gas",
      "fact_hi": "चिप्स की थैली में विकृतगंधिता रोकने के लिए नाइट्रोजन (N₂) गैस भरी जाती है।",
      "fact_en": "Nitrogen (N₂) gas is flushed into chips bags to prevent rancidity."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "समीकरण संतुलित करते समय सूत्र का सबस्क्रिप्ट बदल देना (जैसे H₂O को H₂O₂ लिख देना)।",
      "mistake_en": "Changing subscripts while balancing (e.g., turning H₂O into H₂O₂).",
      "fix_hi": "सूत्र के अंदर का अंक कभी न बदलें; केवल सूत्र के आगे गुणांक (जैसे 2H₂O) लिखें।",
      "fix_en": "Never alter subscripts; only place coefficients in front (e.g., 2H₂O)."
    },
    {
      "mistake_hi": "रेडॉक्स अभिक्रिया में उपचायक और उपचयित पदार्थ को आपस में उलट देना।",
      "mistake_en": "Confusing the oxidising agent with the oxidised substance in redox.",
      "fix_hi": "याद रखें: जो स्वयं अपचयित होता है वही उपचायक (Oxidising Agent) होता है।",
      "fix_en": "Remember: the substance that gets reduced acts as the oxidising agent."
    },
    {
      "mistake_hi": "श्वसन को ऊष्माशोषी समझ लेना।",
      "mistake_en": "Mistaking respiration as an endothermic reaction.",
      "fix_hi": "श्वसन से शरीर को ऊर्जा/ऊष्मा मिलती है, अतः यह ऊष्माक्षेपी (Exothermic) है।",
      "fix_en": "Respiration releases energy for the body, so it is strictly exothermic."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "समीकरण संतुलन व द्रव्यमान संरक्षण नियम",
      "topic_en": "Balancing Equations & Conservation of Mass",
      "years": [
        "2019",
        "2021",
        "2023",
        "2025"
      ],
      "expected_marks": 2
    },
    {
      "topic_hi": "संयोजन, वियोजन, विस्थापन व द्विविस्थापन अंतर",
      "topic_en": "Types of Reactions with Balanced Equations",
      "years": [
        "2018",
        "2020",
        "2022",
        "2024"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "रेडॉक्स, संक्षारण एवं विकृतगंधिता",
      "topic_en": "Redox, Corrosion & Rancidity",
      "years": [
        "2020",
        "2021",
        "2023",
        "2025"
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
  'bseb-10-sci-ch1',
  3,
  'विद्यार्थी दैनिक जीवन की घटनाओं से रासायनिक अभिक्रियाओं को पहचान सकेंगे, हिट-एंड-ट्रायल विधि से समीकरण संतुलित कर सकेंगे, तथा पाँच प्रमुख अभिक्रिया प्रकारों व रेडॉक्स को प्रयोगों से जोड़ सकेंगे।',
  'Students will identify chemical reactions from daily life, balance equations via hit-and-trial, and link all five reaction types plus redox to observable experiments.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "पीरियड 1: अभिक्रिया के लक्षण व समीकरण संतुलन अभ्यास",
    "phase_en": "Period 1: Reaction Indicators & Balancing Drill",
    "teacher_action_hi": "चूना और पानी के उदाहरण से कक्षा शुरू करें। श्यामपट्ट पर Mg + O₂ और Fe + H₂O को तराजू विधि से संतुलित कर दिखाएँ। छात्रों से 3 आसान समीकरण कॉपी पर हल करवाएँ।",
    "teacher_action_en": "Open with quicklime-in-water whitewashing. Demonstrate balancing Mg + O₂ and Fe + H₂O using a left-right atom table on the board. Have students balance 3 equations.",
    "student_check_hi": "अचानक प्रश्न: \"समीकरण संतुलन में हम H₂O को H₂O₂ क्यों नहीं लिख सकते?\"",
    "student_check_en": "Cold-call check: \"Why can we never change H₂O to H₂O₂ while balancing?\""
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "पीरियड 2: 5 अभिक्रिया प्रकार व रंग परिवर्तन तालिका",
    "phase_en": "Period 2: 5 Reaction Types & Colour Change Table",
    "teacher_action_hi": "ताँबे के तार/लोहे की कील और नीला थोथा (CuSO₄) की कल्पना या प्रयोग से विस्थापन समझाएँ। श्यामपट्ट पर संयोजन, वियोजन (ऊष्मीय/प्रकाशीय/विद्युत), विस्थापन व द्विविस्थापन के एक-एक मॉडल समीकरण लिखें।",
    "teacher_action_en": "Demonstrate or walk through iron nail in blue vitriol (CuSO₄). Write one signature balanced equation each for combination, thermal/photo/electro decomposition, displacement, and double displacement.",
    "student_check_hi": "त्वरित जाँच: \"AgCl को धूप में रखने पर रंग सफेद से क्या हो जाता है?\"",
    "student_check_en": "Quick check: \"What colour does white AgCl turn when exposed to sunlight?\""
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "पीरियड 3: रेडॉक्स, संक्षारण, विकृतगंधिता व BSEB PYQ टेस्ट",
    "phase_en": "Period 3: Redox, Corrosion, Rancidity & BSEB PYQ Drill",
    "teacher_action_hi": "CuO + H₂ समीकरण पर तीर खींचकर उपचयन व अपचयन दिखाएँ। घर के जंग लगे ताले और चिप्स पैकेट से संक्षारण व विकृतगंधिता जोड़ें। अंत में 5 मिनट का मौखिक OMR क्विज लें।",
    "teacher_action_en": "Draw redox arrows on CuO + H₂. Link rusted locks and chips bags to corrosion and rancidity. Close with a 5-minute rapid oral OMR quiz.",
    "student_check_hi": "अंतिम जाँच: \"CuO + H₂ → Cu + H₂O में उपचायक कौन है?\"",
    "student_check_en": "Exit check: \"In CuO + H₂ → Cu + H₂O, which substance is the oxidising agent?\""
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "संतुलन का सुनहरा नियम (द्रव्यमान संरक्षण)",
    "heading_en": "Golden Rule of Balancing (Conservation of Mass)",
    "points_hi": [
      "बायाँ पक्ष (अभिकारक परमाणु) = दायाँ पक्ष (उत्पाद परमाणु)",
      "3Fe(s) + 4H₂O(g) → Fe₃O₄(s) + 4H₂(g)",
      "केवल सूत्र के आगे गुणांक लगाएँ, नीचे का छोटा अंक न बदलें।"
    ],
    "points_en": [
      "LHS (Reactant atoms) = RHS (Product atoms)",
      "3Fe(s) + 4H₂O(g) → Fe₃O₄(s) + 4H₂(g)",
      "Adjust only leading coefficients, never chemical subscripts."
    ]
  },
  {
    "heading_hi": "5 अभिक्रियाएँ — एक नज़र में",
    "heading_en": "5 Reactions at a Glance",
    "points_hi": [
      "संयोजन: CaO + H₂O → Ca(OH)₂ + ऊष्मा (ऊष्माक्षेपी)",
      "वियोजन: 2FeSO₄ → Fe₂O₃ + SO₂ + SO₃ (ऊष्माशोषी)",
      "विस्थापन: Fe + CuSO₄ → FeSO₄ + Cu (नीला → हरा)",
      "द्विविस्थापन: Na₂SO₄ + BaCl₂ → BaSO₄↓ (सफेद) + 2NaCl",
      "रेडॉक्स: CuO + H₂ → Cu + H₂O"
    ],
    "points_en": [
      "Combination: CaO + H₂O → Ca(OH)₂ + Heat (Exothermic)",
      "Decomposition: 2FeSO₄ → Fe₂O₃ + SO₂ + SO₃ (Endothermic)",
      "Displacement: Fe + CuSO₄ → FeSO₄ + Cu (Blue → Green)",
      "Double Displacement: Na₂SO₄ + BaCl₂ → BaSO₄↓ (White) + 2NaCl",
      "Redox: CuO + H₂ → Cu + H₂O"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "शून्य-लागत \"परमाणु तराजू\" जोड़ी खेल",
    "title_en": "Zero-Cost \"Atom Balance Scale\" Pair Game",
    "materials_hi": "चॉक, स्लेट/कॉपी और 10 कागज़ की पर्चियाँ (जिन पर असंतुलित समीकरण लिखे हों)।",
    "materials_en": "Chalk, notebooks, and 10 paper slips with unbalanced skeletal equations.",
    "steps_hi": "छात्रों को 2-2 की जोड़ी में बैठाएँ। छात्र A पर्ची से समीकरण पढ़े, छात्र B बाएँ-दाएँ परमाणु सारणी बनाकर 60 सेकंड में संतुलित करे। फिर भूमिकाएँ बदलें।",
    "steps_en": "Pair up students. Student A picks a slip; Student B draws a LHS/RHS atom table and balances it in 60 seconds, then they swap roles."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "अध्याय के 5 प्रमुख अभिक्रिया प्रकारों की परिभाषा और 1-1 संतुलित समीकरण साफ अक्षरों में लिखें।",
    "task_en": "Write definitions and 1 balanced equation each for all 5 reaction types neatly."
  },
  {
    "level": "BOARD",
    "task_hi": "NCERT अभ्यास प्रश्न 6 के चारों समीकरण संतुलित करें तथा श्वसन को ऊष्माक्षेपी क्यों कहते हैं — 4 पंक्तियों में लिखें।",
    "task_en": "Balance all four equations of NCERT Q6 and explain in 4 lines why respiration is exothermic."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "अपने घर में होने वाली 3 संक्षारण व 2 विकृतगंधिता की घटनाओं की सूची बनाकर उनके रासायनिक बचाव लिखें।",
    "task_en": "List 3 corrosion and 2 rancidity observations from your home along with scientific prevention methods."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र सोचते हैं कि विस्थापन और द्विविस्थापन एक ही हैं।",
    "misconception_en": "Students think displacement and double displacement are the same.",
    "correction_hi": "विस्थापन में एकल तत्व (जैसे Fe) दूसरे को हटाता है; द्विविस्थापन में दो यौगिकों के आयन आपस में जगह बदलते हैं।",
    "correction_en": "In displacement a single element replaces another; in double displacement two compounds exchange ions."
  },
  {
    "misconception_hi": "छात्र सोचते हैं कि जल के विद्युत अपघटन में दोनों परखनलियों में बराबर गैस बनती है।",
    "misconception_en": "Students assume equal volumes of gas collect in both tubes during water electrolysis.",
    "correction_hi": "सूत्र H₂O में हाइड्रोजन के 2 व ऑक्सीजन का 1 परमाणु है, अतः कैथोड पर H₂ की मात्रा O₂ से दोगुनी (2:1) होती है।",
    "correction_en": "Because H₂O has 2 H atoms per 1 O atom, H₂ at the cathode is always double the volume of O₂ at the anode (2:1)."
  },
  {
    "misconception_hi": "छात्र ऑक्सीकरण को केवल ऑक्सीजन जुड़ने तक सीमित मान लेते हैं।",
    "misconception_en": "Students restrict oxidation only to oxygen gain.",
    "correction_hi": "हाइड्रोजन का ह्रास (जैसे HCl → Cl₂) भी उपचयन (Oxidation) कहलाता है।",
    "correction_en": "Loss of hydrogen (e.g., HCl → Cl₂) is equally oxidation."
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
    '10000022-0001-4000-8000-000000000001', 'bseb-10-sci', 'bseb-10-sci-ch1', 'Quicklime vs Slaked Lime', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2023',
    'बिना बुझा चूना, बुझा हुआ चूना और संगमरमर के रासायनिक सूत्र याद करें।',
    'Memorise the chemical formulas of quicklime, slaked lime, and marble.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "बिना बुझा चूना (Quicklime), बुझा चूना (Slaked lime) और संगमरमर (Marble) के सूत्र क्या हैं?",
  "front_en": "What are the formulas of Quicklime, Slaked Lime, and Marble?",
  "back_hi": "बिना बुझा चूना = CaO · बुझा हुआ चूना = Ca(OH)₂ · संगमरमर/चूना पत्थर = CaCO₃",
  "back_en": "Quicklime = CaO · Slaked Lime = Ca(OH)₂ · Marble/Limestone = CaCO₃",
  "pronunciation_hi": "कैल्सियम ऑक्साइड, कैल्सियम हाइड्रॉक्साइड, कैल्सियम कार्बोनेट",
  "mnemonic_hi": "O (सूखा बिना पानी) → OH (पानी डाला, बुझा) → CO₃ (हवा की CO₂ मिली, चमकदार दीवार)",
  "mnemonic_en": "O (dry) → add water → OH (slaked) → add CO₂ → CO₃ (shiny wall)",
  "formula_latex": "CaO \\xrightarrow{+H_2O} Ca(OH)_2 \\xrightarrow{+CO_2} CaCO_3"
}$json$::jsonb,
    true
  ),
  (
    '10000022-0001-4000-8000-000000000002', 'bseb-10-sci', 'bseb-10-sci-ch1', 'Redox Agents', 'PRACTICE', 'FLASHCARD', 'BOARD', 'BSEB 2024',
    'उपचयन (Oxidation) और अपचयन (Reduction) की पहचान तुरंत कैसे करें?',
    'How to instantly distinguish Oxidation and Reduction?',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "उपचयन (Oxidation) बनाम अपचयन (Reduction) का मुख्य अंतर क्या है?",
  "front_en": "What is the core difference between Oxidation and Reduction?",
  "back_hi": "उपचयन = O₂ की वृद्धि या H₂ का ह्रास। अपचयन = O₂ का ह्रास या H₂ की वृद्धि। दोनों साथ हों तो रेडॉक्स!",
  "back_en": "Oxidation = Gain of O₂ or loss of H₂. Reduction = Loss of O₂ or gain of H₂. Together = Redox!",
  "pronunciation_hi": "ऑक्सीडेशन बनाम रिडक्शन",
  "mnemonic_hi": "उपचयन = \"ऊपर चढ़े ऑक्सीजन\"; अपचयन = \"ऑक्सीजन नीचे उतरे\"।",
  "mnemonic_en": "OIL RIG: Oxidation Is Loss (of H / e⁻), Reduction Is Gain (of H / e⁻).",
  "formula_latex": "CuO + H_2 \\rightarrow Cu + H_2O"
}$json$::jsonb,
    true
  ),
  (
    '10000022-0001-4000-8000-000000000003', 'bseb-10-sci', 'bseb-10-sci-ch1', 'Reaction Types Match', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2022',
    'निम्नलिखित रासायनिक समीकरणों को उनके सही अभिक्रिया प्रकार से मिलाएँ:',
    'Match each chemical equation with its correct reaction type:',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "बाएँ स्तंभ के समीकरण को दाएँ स्तंभ के सही प्रकार से जोड़ें",
  "instruction_en": "Pair each equation on the left with its reaction type on the right",
  "pairs": [
    {
      "id": "p1",
      "left_hi": "CaO + H₂O → Ca(OH)₂",
      "left_en": "CaO + H₂O → Ca(OH)₂",
      "right_hi": "संयोजन अभिक्रिया",
      "right_en": "Combination reaction"
    },
    {
      "id": "p2",
      "left_hi": "CaCO₃ → CaO + CO₂",
      "left_en": "CaCO₃ → CaO + CO₂",
      "right_hi": "ऊष्मीय वियोजन",
      "right_en": "Thermal decomposition"
    },
    {
      "id": "p3",
      "left_hi": "Fe + CuSO₄ → FeSO₄ + Cu",
      "left_en": "Fe + CuSO₄ → FeSO₄ + Cu",
      "right_hi": "विस्थापन अभिक्रिया",
      "right_en": "Displacement reaction"
    },
    {
      "id": "p4",
      "left_hi": "Na₂SO₄ + BaCl₂ → BaSO₄ + 2NaCl",
      "left_en": "Na₂SO₄ + BaCl₂ → BaSO₄ + 2NaCl",
      "right_hi": "द्विविस्थापन (अवक्षेपण)",
      "right_en": "Double displacement (Precipitation)"
    },
    {
      "id": "p5",
      "left_hi": "CuO + H₂ → Cu + H₂O",
      "left_en": "CuO + H₂ → Cu + H₂O",
      "right_hi": "रेडॉक्स अभिक्रिया",
      "right_en": "Redox reaction"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000022-0001-4000-8000-000000000004', 'bseb-10-sci', 'bseb-10-sci-ch1', 'Electrolysis Apparatus', 'PRACTICE', 'DIAGRAM_LABEL', 'BOARD', 'BSEB 2023',
    'जल के विद्युत अपघटन के चित्र में अंकित भाग (1), (2), (3) और (4) को पहचानें:',
    'Identify labeled parts (1), (2), (3), and (4) in the electrolysis of water setup:',
    NULL, NULL,
    'याद रखें: अधिक गैस वाली परखनली कैथोड (−) पर है और कम गैस वाली एनोड (+) पर।', 'Remember: the tube with double gas volume sits over the Cathode (−) and the smaller one over the Anode (+).',
    '(1) कैथोड पर एकत्र हाइड्रोजन गैस (2 आयतन), (2) एनोड पर एकत्र ऑक्सीजन गैस (1 आयतन), (3) अम्लीकृत जल, (4) 6V बैटरी।', '(1) Hydrogen gas at cathode (2 vol), (2) Oxygen gas at anode (1 vol), (3) Acidified water, (4) 6V Battery.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "DIAGRAM_LABEL",
  "instruction_hi": "चित्र के चारों बिंदुओं (1–4) का सही नाम चुनें",
  "instruction_en": "Select the correct label for each numbered pin (1–4)",
  "diagram": {
    "type": "SVG_DIAGRAM",
    "title_hi": "जल के विद्युत अपघटन का नामांकन अभ्यास",
    "title_en": "Label the Electrolysis of Water Setup",
    "caption_hi": "अधिक आयतन वाली गैस बाईं परखनली में तथा कम आयतन वाली गैस दाईं परखनली में है।",
    "caption_en": "The larger gas volume is in the left test tube and the smaller volume is in the right tube.",
    "viewBox": "0 0 560 260",
    "elements": [
      {
        "kind": "rect",
        "x": 130,
        "y": 70,
        "width": 300,
        "height": 130,
        "rx": 8,
        "fill": "#EFF6FF",
        "stroke": "#1E3A8A",
        "strokeWidth": 2.5
      },
      {
        "kind": "rect",
        "x": 135,
        "y": 105,
        "width": 290,
        "height": 90,
        "fill": "#BFDBFE",
        "stroke": "none"
      },
      {
        "kind": "rect",
        "x": 190,
        "y": 30,
        "width": 46,
        "height": 120,
        "rx": 18,
        "fill": "#FFFFFF",
        "stroke": "#0F172A",
        "strokeWidth": 2
      },
      {
        "kind": "rect",
        "x": 324,
        "y": 30,
        "width": 46,
        "height": 120,
        "rx": 18,
        "fill": "#FFFFFF",
        "stroke": "#0F172A",
        "strokeWidth": 2
      },
      {
        "kind": "rect",
        "x": 192,
        "y": 34,
        "width": 42,
        "height": 64,
        "rx": 14,
        "fill": "#FEF3C7",
        "stroke": "none"
      },
      {
        "kind": "rect",
        "x": 326,
        "y": 34,
        "width": 42,
        "height": 32,
        "rx": 14,
        "fill": "#DCFCE7",
        "stroke": "none"
      },
      {
        "kind": "rect",
        "x": 208,
        "y": 135,
        "width": 10,
        "height": 65,
        "fill": "#334155"
      },
      {
        "kind": "rect",
        "x": 342,
        "y": 135,
        "width": 10,
        "height": 65,
        "fill": "#334155"
      },
      {
        "kind": "line",
        "x1": 213,
        "y1": 200,
        "x2": 213,
        "y2": 235,
        "stroke": "#1E3A8A",
        "strokeWidth": 2
      },
      {
        "kind": "line",
        "x1": 347,
        "y1": 200,
        "x2": 347,
        "y2": 235,
        "stroke": "#DC2626",
        "strokeWidth": 2
      },
      {
        "kind": "line",
        "x1": 213,
        "y1": 235,
        "x2": 347,
        "y2": 235,
        "stroke": "#0F172A",
        "strokeWidth": 2
      },
      {
        "kind": "circle",
        "cx": 213,
        "cy": 62,
        "r": 8,
        "fill": "#D97706"
      },
      {
        "kind": "circle",
        "cx": 347,
        "cy": 50,
        "r": 8,
        "fill": "#059669"
      },
      {
        "kind": "circle",
        "cx": 280,
        "cy": 155,
        "r": 8,
        "fill": "#1E3A8A"
      },
      {
        "kind": "circle",
        "cx": 280,
        "cy": 235,
        "r": 8,
        "fill": "#DC2626"
      },
      {
        "kind": "label",
        "x": 213,
        "y": 22,
        "text_hi": "(1)",
        "text_en": "(1)",
        "fill": "#D97706",
        "fontSize": 13,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "label",
        "x": 347,
        "y": 22,
        "text_hi": "(2)",
        "text_en": "(2)",
        "fill": "#059669",
        "fontSize": 13,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "label",
        "x": 280,
        "y": 140,
        "text_hi": "(3)",
        "text_en": "(3)",
        "fill": "#1E3A8A",
        "fontSize": 13,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "label",
        "x": 280,
        "y": 254,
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
      "x": 213,
      "y": 62,
      "label_code": "1",
      "answer_hi": "हाइड्रोजन गैस (H₂, कैथोड पर)",
      "answer_en": "Hydrogen gas (H₂ at Cathode)",
      "options_hi": [
        "हाइड्रोजन गैस (H₂, कैथोड पर)",
        "ऑक्सीजन गैस (O₂, एनोड पर)",
        "अम्लीकृत जल",
        "6V बैटरी"
      ],
      "options_en": [
        "Hydrogen gas (H₂ at Cathode)",
        "Oxygen gas (O₂ at Anode)",
        "Acidified water",
        "6V Battery"
      ]
    },
    {
      "id": "h2",
      "x": 347,
      "y": 50,
      "label_code": "2",
      "answer_hi": "ऑक्सीजन गैस (O₂, एनोड पर)",
      "answer_en": "Oxygen gas (O₂ at Anode)",
      "options_hi": [
        "हाइड्रोजन गैस (H₂, कैथोड पर)",
        "ऑक्सीजन गैस (O₂, एनोड पर)",
        "अम्लीकृत जल",
        "6V बैटरी"
      ],
      "options_en": [
        "Hydrogen gas (H₂ at Cathode)",
        "Oxygen gas (O₂ at Anode)",
        "Acidified water",
        "6V Battery"
      ]
    },
    {
      "id": "h3",
      "x": 280,
      "y": 155,
      "label_code": "3",
      "answer_hi": "अम्लीकृत जल",
      "answer_en": "Acidified water",
      "options_hi": [
        "हाइड्रोजन गैस (H₂, कैथोड पर)",
        "ऑक्सीजन गैस (O₂, एनोड पर)",
        "अम्लीकृत जल",
        "6V बैटरी"
      ],
      "options_en": [
        "Hydrogen gas (H₂ at Cathode)",
        "Oxygen gas (O₂ at Anode)",
        "Acidified water",
        "6V Battery"
      ]
    },
    {
      "id": "h4",
      "x": 280,
      "y": 235,
      "label_code": "4",
      "answer_hi": "6V बैटरी",
      "answer_en": "6V Battery",
      "options_hi": [
        "हाइड्रोजन गैस (H₂, कैथोड पर)",
        "ऑक्सीजन गैस (O₂, एनोड पर)",
        "अम्लीकृत जल",
        "6V बैटरी"
      ],
      "options_en": [
        "Hydrogen gas (H₂ at Cathode)",
        "Oxygen gas (O₂ at Anode)",
        "Acidified water",
        "6V Battery"
      ]
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000022-0001-4000-8000-000000000005', 'bseb-10-sci', 'bseb-10-sci-ch1', 'Balancing Iron + Steam', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB 2024',
    'लोहे की भाप के साथ संतुलित रासायनिक समीकरण के पदों को सही क्रम में सजाएँ:',
    'Arrange the tokens in exact order to build the balanced equation of iron with steam:',
    NULL, NULL,
    'बाईं ओर 3Fe और 4H₂O रखकर दाईं ओर Fe₃O₄ और 4H₂ संतुलित करें।', 'Place 3Fe and 4H₂O on the left to balance Fe₃O₄ and 4H₂ on the right.',
    'संतुलित समीकरण: 3Fe + 4H₂O → Fe₃O₄ + 4H₂ (दोनों ओर 3 Fe, 8 H, 4 O)।', 'Balanced equation: 3Fe + 4H₂O → Fe₃O₄ + 4H₂ (3 Fe, 8 H, 4 O on both sides).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "लोहा + भाप का संतुलित समीकरण बनाएँ",
  "prompt_en": "Build the balanced equation for Iron + Steam",
  "grammar_formula": "LHS Reactants (3Fe + 4H₂O) → RHS Products (Fe₃O₄ + 4H₂)",
  "tokens": [
    "3Fe",
    "+",
    "4H₂O",
    "→",
    "Fe₃O₄",
    "+",
    "4H₂"
  ],
  "distractors": [
    "2Fe",
    "2H₂O",
    "FeO"
  ],
  "correct_sentence": "3Fe + 4H₂O → Fe₃O₄ + 4H₂",
  "pronunciation_hi": "थ्री एफ-ई प्लस फोर एच-टू-ओ गिव्स एफ-ई-थ्री-ओ-फोर प्लस फोर एच-टू"
}$json$::jsonb,
    true
  ),
  (
    '10000022-0001-4000-8000-000000000006', 'bseb-10-sci', 'bseb-10-sci-ch1', 'Whitewashing Chemistry', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2023',
    'दीवार पर बुझे चूने की पुताई के 2–3 दिन बाद चमक आने का रासायनिक कारण चुनें:',
    'Select the exact chemical reason why whitewashed walls turn shiny after 2–3 days:',
    NULL, NULL,
    'दीवार पर लगा Ca(OH)₂ हवा की एक गैस से धीरे-धीरे क्रिया करता है।', 'Slaked lime Ca(OH)₂ on the wall reacts slowly with an atmospheric gas.',
    'बुझा चूना Ca(OH)₂ वायु की CO₂ से अभिक्रिया कर चमकदार कैल्सियम कार्बोनेट (CaCO₃) की परत बनाता है।', 'Slaked lime Ca(OH)₂ reacts with atmospheric CO₂ to form a shiny layer of calcium carbonate (CaCO₃).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "PROMPT_BUILDER",
  "scene_title_hi": "बिहार के गाँव में दिवाली की सफेदी लैब",
  "scene_title_en": "Village Diwali Whitewashing Chemistry Lab",
  "prompt_hi": "राजू ने घर की दीवार पर बुझा चूना Ca(OH)₂ लगाया। पहले दिन दीवार फीकी थी, पर 3 दिन बाद संगमरमर जैसी चमक उठी। कौन-सी अभिक्रिया हुई?",
  "prompt_en": "Raju painted his wall with slaked lime Ca(OH)₂. It looked dull on Day 1 but turned marble-shiny by Day 3. Which reaction occurred?",
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "Ca(OH)₂ + CO₂ → CaCO₃ + H₂O (कैल्सियम कार्बोनेट परत)",
      "label_en": "Ca(OH)₂ + CO₂ → CaCO₃ + H₂O (Calcium carbonate layer)"
    },
    {
      "id": "c2",
      "icon": "PenTool",
      "label_hi": "Ca(OH)₂ + O₂ → CaO₂ + H₂O (परऑक्साइड बनना)",
      "label_en": "Ca(OH)₂ + O₂ → CaO₂ + H₂O (Peroxide formation)"
    },
    {
      "id": "c3",
      "icon": "Search",
      "label_hi": "Ca(OH)₂ + N₂ → CaN₂ + H₂O (नाइट्राइड बनना)",
      "label_en": "Ca(OH)₂ + N₂ → CaN₂ + H₂O (Nitride formation)"
    },
    {
      "id": "c4",
      "icon": "Sparkles",
      "label_hi": "Ca(OH)₂ केवल धूप में सूखकर बिना रासायनिक परिवर्तन के चमका",
      "label_en": "Ca(OH)₂ merely dried in sunlight with no chemical change"
    }
  ],
  "correct_choice_id": "c1"
}$json$::jsonb,
    true
  ),
  (
    '10000022-0001-4000-8000-000000000007', 'bseb-10-sci', 'bseb-10-sci-ch1', 'Exothermic Respiration', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2025',
    'श्वसन (Respiration) किस प्रकार की रासायनिक अभिक्रिया है?',
    'Respiration is which type of chemical reaction?',
    $json$[{"key":"A","text_hi":"उपचयन एवं ऊष्माक्षेपी","text_en":"Oxidation and Exothermic"},{"key":"B","text_hi":"संयोजन एवं ऊष्माशोषी","text_en":"Combination and Endothermic"},{"key":"C","text_hi":"अपचयन एवं ऊष्माशोषी","text_en":"Reduction and Endothermic"},{"key":"D","text_hi":"द्विविस्थापन अभिक्रिया","text_en":"Double displacement reaction"}]$json$::jsonb, 'A',
    'श्वसन में ग्लूकोज का ऑक्सीकरण होकर शरीर को ऊर्जा मिलती है।', 'Respiration oxidises glucose to release energy for our cells.',
    'ग्लूकोज ऑक्सीजन से अभिक्रिया कर CO₂, जल तथा ऊर्जा मुक्त करता है, अतः यह उपचयन एवं ऊष्माक्षेपी अभिक्रिया है।', 'Glucose reacts with oxygen releasing CO₂, water, and energy, making it an oxidation and exothermic reaction.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0001-4000-8000-000000000008', 'bseb-10-sci', 'bseb-10-sci-ch1', 'Displacement Reaction', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'अभिक्रिया $Fe_2O_3 + 2Al \rightarrow Al_2O_3 + 2Fe$ किस प्रकार की अभिक्रिया है?',
    'The reaction $Fe_2O_3 + 2Al \rightarrow Al_2O_3 + 2Fe$ is an example of:',
    $json$[{"key":"A","text_hi":"संयोजन अभिक्रिया","text_en":"Combination reaction"},{"key":"B","text_hi":"विस्थापन अभिक्रिया","text_en":"Displacement reaction"},{"key":"C","text_hi":"वियोजन अभिक्रिया","text_en":"Decomposition reaction"},{"key":"D","text_hi":"द्विविस्थापन अभिक्रिया","text_en":"Double displacement reaction"}]$json$::jsonb, 'B',
    'देखें कि किस अधिक सक्रिय धातु ने दूसरे धातु को उसके ऑक्साइड से हटा दिया।', 'Notice which more reactive metal replaced the other from its oxide.',
    'एल्युमिनियम (Al) लोहे (Fe) से अधिक अभिक्रियाशील है, इसलिए वह Fe₂O₃ से Fe को विस्थापित करता है।', 'Aluminium (Al) is more reactive than iron (Fe), so it displaces Fe from Fe₂O₃.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0001-4000-8000-000000000009', 'bseb-10-sci', 'bseb-10-sci-ch1', 'Rancidity Prevention', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2021',
    'चिप्स की थैली में उपचयन (विकृतगंधिता) रोकने के लिए कौन-सी गैस भरी जाती है?',
    'Which gas is flushed into chips packets to prevent rancidity?',
    $json$[{"key":"A","text_hi":"ऑक्सीजन (O₂)","text_en":"Oxygen (O₂)"},{"key":"B","text_hi":"हाइड्रोजन (H₂)","text_en":"Hydrogen (H₂)"},{"key":"C","text_hi":"नाइट्रोजन (N₂)","text_en":"Nitrogen (N₂)"},{"key":"D","text_hi":"क्लोरीन (Cl₂)","text_en":"Chlorine (Cl₂)"}]$json$::jsonb, 'C',
    'यह वायुमंडल में 78% पाई जाने वाली कम सक्रिय गैस है।', 'It is an unreactive gas making up 78% of Earth’s atmosphere.',
    'नाइट्रोजन (N₂) कम सक्रिय गैस है जो थैली से ऑक्सीजन हटाकर तेल-वसा के उपचयन को रोकती है।', 'Nitrogen (N₂) is unreactive and displaces oxygen, stopping oxidation of fats and oils.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0001-4000-8000-000000000010', 'bseb-10-sci', 'bseb-10-sci-ch1', 'Silver Chloride Colour', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2022',
    'सूर्य के प्रकाश में रखने पर सफेद सिल्वर क्लोराइड (AgCl) किस रंग में बदल जाता है?',
    'White silver chloride (AgCl) turns into which colour when left in sunlight?',
    $json$[{"key":"A","text_hi":"नीला (Blue)","text_en":"Blue"},{"key":"B","text_hi":"हरा (Green)","text_en":"Green"},{"key":"C","text_hi":"लाल (Red)","text_en":"Red"},{"key":"D","text_hi":"धूसर (Grey)","text_en":"Grey"}]$json$::jsonb, 'D',
    'प्रकाशीय वियोजन से शुद्ध सिल्वर धातु (Ag) प्राप्त होती है।', 'Photolytic decomposition yields pure metallic silver (Ag).',
    'सूर्य के प्रकाश में 2AgCl → 2Ag + Cl₂ होता है, जिससे श्वेत AgCl धूसर (Grey) सिल्वर में बदल जाता है।', 'Sunlight decomposes 2AgCl → 2Ag + Cl₂, turning white AgCl into grey metallic silver.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0001-4000-8000-000000000011', 'bseb-10-sci', 'bseb-10-sci-ch1', 'Lead Nitrate Fumes', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2023',
    'लेड नाइट्रेट ($Pb(NO_3)_2$) को गर्म करने पर निकलने वाला भूरा धुआँ किस गैस का होता है?',
    'The brown fumes evolved on heating lead nitrate ($Pb(NO_3)_2$) are of which gas?',
    $json$[{"key":"A","text_hi":"नाइट्रोजन डाइऑक्साइड (NO₂)","text_en":"Nitrogen dioxide (NO₂)"},{"key":"B","text_hi":"सल्फर डाइऑक्साइड (SO₂)","text_en":"Sulphur dioxide (SO₂)"},{"key":"C","text_hi":"कार्बन डाइऑक्साइड (CO₂)","text_en":"Carbon dioxide (CO₂)"},{"key":"D","text_hi":"हाइड्रोजन (H₂)","text_en":"Hydrogen (H₂)"}]$json$::jsonb, 'A',
    'यह नाइट्रोजन का भूरा ऑक्साइड है।', 'It is a brown oxide of nitrogen.',
    '2Pb(NO₃)₂ → 2PbO + 4NO₂ + O₂ अभिक्रिया में भूरे रंग की NO₂ गैस निकलती है।', 'Heating 2Pb(NO₃)₂ yields 2PbO + 4NO₂ (brown fumes) + O₂.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0001-4000-8000-000000000012', 'bseb-10-sci', 'bseb-10-sci-ch1', 'Precipitation Reaction', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2020',
    '$Na_2SO_4(aq) + BaCl_2(aq) \rightarrow BaSO_4(s) + 2NaCl(aq)$ में बनने वाला सफेद अवक्षेप कौन-सा है?',
    'Which substance forms the white precipitate in $Na_2SO_4(aq) + BaCl_2(aq) \rightarrow BaSO_4(s) + 2NaCl(aq)$?',
    $json$[{"key":"A","text_hi":"सोडियम क्लोराइड (NaCl)","text_en":"Sodium chloride (NaCl)"},{"key":"B","text_hi":"बेरियम सल्फेट (BaSO₄)","text_en":"Barium sulphate (BaSO₄)"},{"key":"C","text_hi":"सोडियम सल्फेट (Na₂SO₄)","text_en":"Sodium sulphate (Na₂SO₄)"},{"key":"D","text_hi":"बेरियम क्लोराइड (BaCl₂)","text_en":"Barium chloride (BaCl₂)"}]$json$::jsonb, 'B',
    'समीकरण में ठोस अवस्था (s) किस उत्पाद के साथ लिखी है?', 'Check which product carries the solid (s) state symbol.',
    'Ba²⁺ और SO₄²⁻ आयनों के संयोजन से जल में अघुलनशील सफेद बेरियम सल्फेट (BaSO₄) अवक्षेप बनता है।', 'Ba²⁺ and SO₄²⁻ ions combine to form white insoluble barium sulphate (BaSO₄) precipitate.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0001-4000-8000-000000000013', 'bseb-10-sci', 'bseb-10-sci-ch1', 'Water Electrolysis Ratio', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    'जल के विद्युत अपघटन में कैथोड और एनोड पर एकत्र गैसों का आयतन अनुपात क्या होता है?',
    'What is the volume ratio of gases collected at the cathode and anode during electrolysis of water?',
    $json$[{"key":"A","text_hi":"1 : 1","text_en":"1 : 1"},{"key":"B","text_hi":"1 : 2","text_en":"1 : 2"},{"key":"C","text_hi":"2 : 1","text_en":"2 : 1"},{"key":"D","text_hi":"3 : 1","text_en":"3 : 1"}]$json$::jsonb, 'C',
    'संतुलित समीकरण 2H₂O → 2H₂ + O₂ में गुणांकों का अनुपात देखें।', 'Check the stoichiometric ratio in 2H₂O → 2H₂ + O₂.',
    'कैथोड पर 2 आयतन H₂ और एनोड पर 1 आयतन O₂ बनता है, अतः अनुपात 2 : 1 होता है।', 'Cathode produces 2 volumes of H₂ and anode produces 1 volume of O₂, giving a 2 : 1 ratio.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0001-4000-8000-000000000014', 'bseb-10-sci', 'bseb-10-sci-ch1', 'Oxidising Agent Trap', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2025',
    'अभिक्रिया $MnO_2 + 4HCl \rightarrow MnCl_2 + 2H_2O + Cl_2$ में कौन-सा पदार्थ उपचयित (Oxidised) हो रहा है?',
    'In the reaction $MnO_2 + 4HCl \rightarrow MnCl_2 + 2H_2O + Cl_2$, which substance is being oxidised?',
    $json$[{"key":"A","text_hi":"MnO₂","text_en":"MnO₂"},{"key":"B","text_hi":"MnCl₂","text_en":"MnCl₂"},{"key":"C","text_hi":"H₂O","text_en":"H₂O"},{"key":"D","text_hi":"HCl","text_en":"HCl"}]$json$::jsonb, 'D',
    'देखें कि किस अभिकारक से हाइड्रोजन का ह्रास हो रहा है।', 'Identify which reactant is losing hydrogen.',
    'HCl से हाइड्रोजन हटकर Cl₂ बनता है (हाइड्रोजन का ह्रास = उपचयन), इसलिए HCl उपचयित हो रहा है।', 'HCl loses hydrogen to form Cl₂ (loss of hydrogen = oxidation), so HCl is oxidised.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0001-4000-8000-000000000015', 'bseb-10-sci', 'bseb-10-sci-ch1', 'Copper Heating Black Coat', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2022',
    'कॉपर चूर्ण को वायु में गर्म करने पर उसकी सतह पर किस पदार्थ की काली परत चढ़ जाती है?',
    'Heating copper powder in air coats its surface with a black layer of which compound?',
    $json$[{"key":"A","text_hi":"कॉपर ऑक्साइड (CuO)","text_en":"Copper(II) oxide (CuO)"},{"key":"B","text_hi":"कॉपर सल्फेट (CuSO₄)","text_en":"Copper sulphate (CuSO₄)"},{"key":"C","text_hi":"कॉपर कार्बोनेट (CuCO₃)","text_en":"Copper carbonate (CuCO₃)"},{"key":"D","text_hi":"कॉपर क्लोराइड (CuCl₂)","text_en":"Copper chloride (CuCl₂)"}]$json$::jsonb, 'A',
    'कॉपर वायु की ऑक्सीजन से उपचयित हो जाता है।', 'Copper gets oxidised by atmospheric oxygen.',
    '2Cu + O₂ → 2CuO; कॉपर की सतह पर काले रंग का कॉपर(II) ऑक्साइड बनता है।', '2Cu + O₂ → 2CuO forms black copper(II) oxide on the surface.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0001-4000-8000-000000000016', 'bseb-10-sci', 'bseb-10-sci-ch1', 'Ferrous Sulphate Decomposition', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2023',
    'हरे फेरस सल्फेट ($FeSO_4$) के क्रिस्टल को गर्म करने पर कौन-सी दो तीखी गंध वाली गैसें निकलती हैं?',
    'Heating green ferrous sulphate ($FeSO_4$) crystals releases which two pungent gases?',
    $json$[{"key":"A","text_hi":"CO₂ तथा CO","text_en":"CO₂ and CO"},{"key":"B","text_hi":"SO₂ तथा SO₃","text_en":"SO₂ and SO₃"},{"key":"C","text_hi":"NO₂ तथा O₂","text_en":"NO₂ and O₂"},{"key":"D","text_hi":"H₂ तथा Cl₂","text_en":"H₂ and Cl₂"}]$json$::jsonb, 'B',
    'सल्फेट के वियोजन में जलते हुए गंधक (सल्फर) के ऑक्साइड निकलते हैं।', 'Decomposition of sulphate emits oxides of sulphur.',
    '2FeSO₄(s) → Fe₂O₃(s) + SO₂(g) + SO₃(g) में सल्फर डाइऑक्साइड और सल्फर ट्राइऑक्साइड गैसें निकलती हैं।', '2FeSO₄(s) → Fe₂O₃(s) + SO₂(g) + SO₃(g) releases SO₂ and SO₃ gases.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0001-4000-8000-000000000017', 'bseb-10-sci', 'bseb-10-sci-ch1', 'Yellow Precipitate Test', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2024',
    'लेड नाइट्रेट और पोटैशियम आयोडाइड के जलीय विलयन मिलाने पर किस यौगिक का पीला अवक्षेप बनता है?',
    'Mixing aqueous lead nitrate and potassium iodide yields a yellow precipitate of which compound?',
    $json$[{"key":"A","text_hi":"पोटैशियम नाइट्रेट (KNO₃)","text_en":"Potassium nitrate (KNO₃)"},{"key":"B","text_hi":"लेड ऑक्साइड (PbO)","text_en":"Lead oxide (PbO)"},{"key":"C","text_hi":"लेड आयोडाइड (PbI₂)","text_en":"Lead iodide (PbI₂)"},{"key":"D","text_hi":"पोटैशियम ऑक्साइड (K₂O)","text_en":"Potassium oxide (K₂O)"}]$json$::jsonb, 'C',
    'आयनों के आदान-प्रदान में लेड (Pb²⁺) आयोडाइड (I⁻) से जुड़ता है।', 'During ion exchange, lead (Pb²⁺) pairs with iodide (I⁻).',
    'Pb(NO₃)₂(aq) + 2KI(aq) → PbI₂(s)↓ (पीला अवक्षेप) + 2KNO₃(aq)।', 'Pb(NO₃)₂(aq) + 2KI(aq) → PbI₂(s)↓ (yellow precipitate) + 2KNO₃(aq).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0001-4000-8000-000000000018', 'bseb-10-sci', 'bseb-10-sci-ch1', 'Balancing Coefficient Check', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2025',
    'संतुलित समीकरण $xFe + yH_2O \rightarrow Fe_3O_4 + zH_2$ में क्रमशः $x, y, z$ के मान क्या हैं?',
    'In the balanced equation $xFe + yH_2O \rightarrow Fe_3O_4 + zH_2$, what are the values of $x, y, z$ respectively?',
    $json$[{"key":"A","text_hi":"2, 3, 3","text_en":"2, 3, 3"},{"key":"B","text_hi":"3, 2, 2","text_en":"3, 2, 2"},{"key":"C","text_hi":"4, 3, 4","text_en":"4, 3, 4"},{"key":"D","text_hi":"3, 4, 4","text_en":"3, 4, 4"}]$json$::jsonb, 'D',
    'Fe₃O₄ में 3 Fe और 4 O परमाणु हैं।', 'Fe₃O₄ contains 3 Fe atoms and 4 O atoms.',
    '3Fe + 4H₂O → Fe₃O₄ + 4H₂; अतः x = 3, y = 4, z = 4।', '3Fe + 4H₂O → Fe₃O₄ + 4H₂ gives x = 3, y = 4, z = 4.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0001-4000-8000-000000000019', 'bseb-10-sci', 'bseb-10-sci-ch1', 'Displacement Colour Change', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2023',
    'जब लोहे की कील को कॉपर सल्फेट ($CuSO_4$) के नीले विलयन में डुबोया जाता है, तो विलयन का रंग क्यों बदल जाता है? संतुलित समीकरण लिखें।',
    'Why does the blue colour of copper sulphate ($CuSO_4$) solution change when an iron nail is dipped in it? Write the balanced equation.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    'लोहा ($Fe$), कॉपर ($Cu$) की तुलना में अधिक अभिक्रियाशील धातु है। अतः जब लोहे की कील को कॉपर सल्फेट के नीले विलयन में डुबोया जाता है, तो लोहा कॉपर को उसके विलयन से विस्थापित कर **फेरस सल्फेट ($FeSO_4$)** बनाता है। इसी कारण विलयन का नीला रंग फीका पड़कर हल्का हरा हो जाता है और कील पर भूरे रंग के ताँबे की परत जम जाती है।

**संतुलित समीकरण:**
$$Fe(s) + CuSO_4(aq) \rightarrow FeSO_4(aq) + Cu(s)$$', 'Iron ($Fe$) is more reactive than copper ($Cu$). Therefore, when an iron nail is dipped into blue copper sulphate solution, iron displaces copper to form **ferrous sulphate ($FeSO_4$)**. Consequently, the blue solution fades to pale green and a brownish deposit of copper forms on the nail.

**Balanced Equation:**
$$Fe(s) + CuSO_4(aq) \rightarrow FeSO_4(aq) + Cu(s)$$',
    $json$[{"cue_hi":"अधिक सक्रिय Fe, कम सक्रिय Cu को विस्थापित करता है","cue_en":"More reactive Fe displaces less reactive Cu"},{"cue_hi":"नीला CuSO₄ → हल्का हरा FeSO₄ + भूरा Cu","cue_en":"Blue CuSO₄ → Pale green FeSO₄ + brown Cu"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"अधिक अभिक्रियाशीलता द्वारा विस्थापन व रंग परिवर्तन (नीला → हल्का हरा) का सही कारण","criterion_en":"Correct explanation of reactivity-based displacement and blue-to-green colour change"},{"step_no":2,"marks":1,"criterion_hi":"सही संतुलित समीकरण Fe(s) + CuSO₄(aq) → FeSO₄(aq) + Cu(s)","criterion_en":"Accurate balanced equation Fe(s) + CuSO₄(aq) → FeSO₄(aq) + Cu(s)"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0001-4000-8000-000000000020', 'bseb-10-sci', 'bseb-10-sci-ch1', 'Decomposition & Redox Mastery', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2024',
    'वियोजन अभिक्रिया किसे कहते हैं? ऊष्मा, प्रकाश और विद्युत द्वारा होने वाले वियोजन का एक-एक संतुलित समीकरण लिखें तथा जल के विद्युत अपघटन में एक परखनली में गैस की मात्रा दूसरी से दोगुनी क्यों होती है, चित्र वर्णन सहित समझाएँ।',
    'What is a decomposition reaction? Give one balanced equation each for thermal, photolytic, and electrolytic decomposition, and explain with a diagram description why one test tube collects double gas volume during electrolysis of water.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    '### 1. वियोजन अभिक्रिया की परिभाषा
वह रासायनिक अभिक्रिया जिसमें एकल अभिकारक ऊष्मा, प्रकाश या विद्युत ऊर्जा पाकर टूटता है और दो या अधिक छोटे उत्पाद बनाता है, **वियोजन (अपघटन) अभिक्रिया** कहलाती है। सभी वियोजन अभिक्रियाएँ ऊष्माशोषी होती हैं।

### 2. वियोजन के तीन प्रकार एवं संतुलित समीकरण
- **ऊष्मीय वियोजन (Thermal):** $CaCO_3(s) \xrightarrow{\Delta} CaO(s) + CO_2(g)$
- **प्रकाशीय वियोजन (Photolytic):** $2AgCl(s) \xrightarrow{\text{Sunlight}} 2Ag(s) + Cl_2(g)$ (श्याम-श्वेत फोटोग्राफी में उपयोग)
- **विद्युत वियोजन (Electrolytic):** $2H_2O(l) \xrightarrow{\text{Electricity}} 2H_2(g) + O_2(g)$

### 3. जल के विद्युत अपघटन का नामांकित चित्र वर्णन
एक प्लास्टिक मग की तली में दो छेद कर रबर डाट व कार्बन इलेक्ट्रोड (कैथोड $-$ और एनोड $+$) लगाएँ। मग में जल तथा तनु $H_2SO_4$ की कुछ बूँदें भरें। दोनों इलेक्ट्रोड पर जल से भरी उल्टी परखनलियाँ रखकर 6V बैटरी जोड़ें।

### 4. गैस का आयतन दोगुना (2:1) होने का कारण
जल का रासायनिक सूत्र $H_2O$ है, जिसमें हाइड्रोजन और ऑक्सीजन परमाणुओं का अनुपात **2:1** है। विद्युत धारा प्रवाहित करने पर 2 अणु जल टूटकर **2 आयतन $H_2$ गैस (कैथोड पर)** और **1 आयतन $O_2$ गैस (एनोड पर)** देते हैं। इसीलिए कैथोड वाली परखनली में गैस की मात्रा एनोड वाली से ठीक दोगुनी होती है।', '### 1. Definition of Decomposition Reaction
A chemical reaction in which a single reactant absorbs heat, light, or electrical energy and breaks down into two or more simpler products is called a **decomposition reaction**. All decomposition reactions are endothermic.

### 2. Three Types with Balanced Equations
- **Thermal Decomposition:** $CaCO_3(s) \xrightarrow{\Delta} CaO(s) + CO_2(g)$
- **Photolytic Decomposition:** $2AgCl(s) \xrightarrow{\text{Sunlight}} 2Ag(s) + Cl_2(g)$ (used in black-and-white photography)
- **Electrolytic Decomposition:** $2H_2O(l) \xrightarrow{\text{Electricity}} 2H_2(g) + O_2(g)$

### 3. Labelled Diagram Description of Electrolysis of Water
Fit two carbon electrodes (Cathode $-$ and Anode $+$) through rubber stoppers at the base of a plastic mug filled with water and a few drops of dilute $H_2SO_4$. Invert two water-filled graduated test tubes over the electrodes and connect to a 6V battery.

### 4. Reason for Double Gas Volume (2:1)
Water ($H_2O$) contains hydrogen and oxygen in a **2:1** molar ratio. Electrolysis breaks 2 molecules of $H_2O$ into **2 volumes of $H_2$ at the cathode** and **1 volume of $O_2$ at the anode**, so the cathode tube collects exact double the gas volume.',
    $json$[{"cue_hi":"1 अभिकारक → 2+ उत्पाद (ऊष्माशोषी)","cue_en":"1 reactant → 2+ products (Endothermic)"},{"cue_hi":"ऊष्मीय (CaCO₃), प्रकाशीय (AgCl), विद्युत (H₂O)","cue_en":"Thermal (CaCO₃), Photo (AgCl), Electro (H₂O)"},{"cue_hi":"चित्र: प्लास्टिक मग + कार्बन इलेक्ट्रोड + 6V बैटरी","cue_en":"Diagram: Mug + carbon electrodes + 6V battery"},{"cue_hi":"कैथोड पर H₂ (2 आयतन) : एनोड पर O₂ (1 आयतन)","cue_en":"Cathode H₂ (2 vol) : Anode O₂ (1 vol)"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"वियोजन अभिक्रिया की शुद्ध परिभाषा व ऊष्माशोषी प्रकृति","criterion_en":"Accurate definition of decomposition and endothermic nature"},{"step_no":2,"marks":1.5,"criterion_hi":"ऊष्मीय, प्रकाशीय व विद्युत वियोजन के 3 संतुलित समीकरण (0.5×3)","criterion_en":"3 balanced equations for thermal, photolytic, and electrolytic decomposition (0.5×3)"},{"step_no":3,"marks":1.5,"criterion_hi":"विद्युत अपघटन उपकरण का स्वच्छ नामांकित चित्र/वर्णन","criterion_en":"Clean labelled diagram/description of electrolysis apparatus"},{"step_no":4,"marks":1,"criterion_hi":"कैथोड पर H₂ व एनोड पर O₂ के 2:1 आयतन अनुपात की सटीक व्याख्या","criterion_en":"Exact justification of 2:1 volume ratio (H₂ at cathode, O₂ at anode)"}]$json$::jsonb,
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
-- CHAPTER 2: BSEB-10-SCI-CH2 — Acids, Bases and Salts
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-sci-ch2',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: अम्ल, क्षारक एवं लवण",
  "title_en": "30-Second Mindmap: Acids, Bases and Salts",
  "read_time_seconds": 30,
  "central_node": {
    "id": "sci2-root",
    "label_hi": "अम्ल, क्षारक एवं लवण",
    "label_en": "Acids, Bases & Salts",
    "subtitle_hi": "H⁺ आयन (अम्ल) · OH⁻ आयन (क्षारक) · pH स्केल (0–14)",
    "subtitle_en": "H⁺ ions (Acids) · OH⁻ ions (Bases) · pH Scale (0–14)"
  },
  "branches": [
    {
      "id": "sci2-b1",
      "label_hi": "1. सूचक व गुणधर्म",
      "label_en": "1. Indicators & Properties",
      "color": "#DC2626",
      "formula_latex": "\\text{Acid} + \\text{Base} \\rightarrow \\text{Salt} + H_2O",
      "children": [
        {
          "id": "sci2-b1-1",
          "label_hi": "अम्ल: खट्टा, नीला लिटमस → लाल",
          "label_en": "Acid: Sour, Blue litmus → Red",
          "detail_hi": "जलीय विलयन में H⁺ / H₃O⁺ आयन देते हैं।",
          "detail_en": "Release H⁺ / H₃O⁺ ions in aqueous solution."
        },
        {
          "id": "sci2-b1-2",
          "label_hi": "क्षारक: कड़वा, लाल लिटमस → नीला",
          "label_en": "Base: Bitter, Red litmus → Blue",
          "detail_hi": "जल में घुलनशील क्षारक को क्षार (Alkali) कहते हैं; OH⁻ आयन देते हैं।",
          "detail_en": "Water-soluble bases are alkalis; release OH⁻ ions."
        }
      ]
    },
    {
      "id": "sci2-b2",
      "label_hi": "2. pH स्केल (0 से 14)",
      "label_en": "2. pH Scale (0 to 14)",
      "color": "#059669",
      "formula_latex": "\\text{pH} = -\\log_{10}[H^+]",
      "children": [
        {
          "id": "sci2-b2-1",
          "label_hi": "pH < 7 अम्लीय · pH = 7 उदासीन",
          "label_en": "pH < 7 Acidic · pH = 7 Neutral",
          "detail_hi": "अम्लीय वर्षा pH < 5.6; दंत क्षय मुँह का pH < 5.5।",
          "detail_en": "Acid rain pH < 5.6; tooth decay starts below pH 5.5."
        },
        {
          "id": "sci2-b2-2",
          "label_hi": "pH > 7 क्षारीय (रक्त = 7.4)",
          "label_en": "pH > 7 Basic (Blood = 7.4)",
          "detail_hi": "मानव शरीर pH 7.0 से 7.8 के बीच कार्य करता है।",
          "detail_en": "Human body works within pH 7.0 to 7.8."
        }
      ]
    },
    {
      "id": "sci2-b3",
      "label_hi": "3. साधारण नमक के 4 यौगिक",
      "label_en": "3. 4 Chemicals from NaCl",
      "color": "#1E3A8A",
      "formula_latex": "2NaCl + 2H_2O \\rightarrow 2NaOH + Cl_2 + H_2",
      "children": [
        {
          "id": "sci2-b3-1",
          "label_hi": "विरंजक चूर्ण (CaOCl₂)",
          "label_en": "Bleaching Powder (CaOCl₂)",
          "detail_hi": "शुष्क बुझे चूने पर Cl₂ गैस की क्रिया से; जल शुद्धिकरण व विरंजन।",
          "detail_en": "Cl₂ on dry slaked lime; disinfects water & bleaches cotton."
        },
        {
          "id": "sci2-b3-2",
          "label_hi": "बेकिंग व धोने का सोडा",
          "label_en": "Baking & Washing Soda",
          "detail_hi": "NaHCO₃ (पकोड़े, एंटासिड) · Na₂CO₃·10H₂O (जल की स्थायी कठोरता दूर)।",
          "detail_en": "NaHCO₃ (cooking, antacid) · Na₂CO₃·10H₂O (removes hard water)."
        }
      ]
    },
    {
      "id": "sci2-b4",
      "label_hi": "4. क्रिस्टलन जल व POP",
      "label_en": "4. Water of Crystallisation & POP",
      "color": "#7C3AED",
      "formula_latex": "CaSO_4 \\cdot \\frac{1}{2}H_2O + 1\\frac{1}{2}H_2O \\rightarrow CaSO_4 \\cdot 2H_2O",
      "children": [
        {
          "id": "sci2-b4-1",
          "label_hi": "प्लास्टर ऑफ पेरिस (POP)",
          "label_en": "Plaster of Paris (POP)",
          "detail_hi": "जिप्सम को 373 K (100°C) पर गर्म करने से; टूटी हड्डी जोड़ने व मूर्ति निर्माण।",
          "detail_en": "Heating gypsum at 373 K (100°C); bone casts & statues."
        },
        {
          "id": "sci2-b4-2",
          "label_hi": "नीला थोथा: CuSO₄·5H₂O",
          "label_en": "Blue Vitriol: CuSO₄·5H₂O",
          "detail_hi": "गर्म करने पर 5 जल अणु उड़ जाते हैं और रंग सफेद हो जाता है।",
          "detail_en": "Heating removes 5 water molecules turning it white."
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "sci2-sec1-indicators",
    "order": 1,
    "heading_hi": "1. अम्ल, क्षारक, सूचक और प्रमुख रासायनिक गुण",
    "heading_en": "1. Acids, Bases, Indicators & Key Chemical Properties",
    "analogy_hi": "जब सफेद स्कूल शर्ट पर दाल-सब्जी की हल्दी (Haldi) का दाग लग जाता है और माँ उस पर साबुन रगड़ती हैं, तो दाग अचानक **लाल-भूरा** हो जाता है! फिर खूब पानी से धोने पर वह वापस पीला हो जाता है। क्यों? क्योंकि हल्दी एक **प्राकृतिक सूचक** है और साबुन **क्षारीय** होता है!",
    "analogy_en": "When a yellow turmeric (haldi) curry stain on a white school shirt is rubbed with soap, it suddenly turns **reddish-brown**! Rinsing with plenty of water turns it yellow again. Why? Because turmeric is a **natural indicator** and soap is **basic**!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "अम्ल और क्षारक की पहचान के प्रमुख सूचक (Indicators)",
      "title_en": "Key Indicators for Testing Acids and Bases",
      "headers_hi": [
        "सूचक का नाम",
        "प्रकार",
        "अम्लीय विलयन में रंग/गंध",
        "क्षारीय विलयन में रंग/गंध"
      ],
      "headers_en": [
        "Indicator Name",
        "Category",
        "In Acidic Solution",
        "In Basic Solution"
      ],
      "rows": [
        {
          "cells_hi": [
            "लिटमस (लिचेन से प्राप्त)",
            "प्राकृतिक",
            "नीला → लाल",
            "लाल → नीला"
          ],
          "cells_en": [
            "Litmus (from Lichen)",
            "Natural",
            "Blue → Red",
            "Red → Blue"
          ]
        },
        {
          "cells_hi": [
            "हल्दी (Turmeric)",
            "प्राकृतिक",
            "पीला (कोई बदलाव नहीं)",
            "लाल-भूरा (Reddish-brown)"
          ],
          "cells_en": [
            "Turmeric",
            "Natural",
            "Yellow (no change)",
            "Reddish-brown"
          ]
        },
        {
          "cells_hi": [
            "मेथिल ऑरेंज (Methyl Orange)",
            "संश्लेषित",
            "लाल / गुलाबी",
            "पीला"
          ],
          "cells_en": [
            "Methyl Orange",
            "Synthetic",
            "Red / Pink",
            "Yellow"
          ]
        },
        {
          "cells_hi": [
            "फीनॉलफ्थेलिन (Phenolphthalein)",
            "संश्लेषित",
            "रंगहीन (Colourless)",
            "गुलाबी (Pink)"
          ],
          "cells_en": [
            "Phenolphthalein",
            "Synthetic",
            "Colourless",
            "Pink"
          ]
        },
        {
          "cells_hi": [
            "प्याज व वैनिला अर्क",
            "गंधीय (Olfactory)",
            "गंध बनी रहती है",
            "गंध समाप्त हो जाती है"
          ],
          "cells_en": [
            "Onion & Vanilla essence",
            "Olfactory",
            "Smell persists",
            "Smell disappears"
          ]
        }
      ]
    },
    "concept_md_hi": "### अम्ल और क्षारक की 4 आवश्यक अभिक्रियाएँ\n1. **धातु के साथ अभिक्रिया (हाइड्रोजन गैस परीक्षण):**\n   $$Zn(s) + H_2SO_4(aq) \\rightarrow ZnSO_4(aq) + H_2(g)$$\n   जलती मोमबत्ती पास ले जाने पर **$H_2$ गैस पॉप (फट-फट) की ध्वनि** के साथ जलती है। जस्ता प्रबल क्षार $NaOH$ से भी क्रिया कर सोडियम जिंकेट व $H_2$ देता है: $2NaOH + Zn \\rightarrow Na_2ZnO_2 + H_2$।\n2. **धातु कार्बोनेट / बाइकार्बोनेट के साथ ($CO_2$ परीक्षण):**\n   $$Na_2CO_3(s) + 2HCl(aq) \\rightarrow 2NaCl(aq) + H_2O(l) + CO_2(g)$$\n   $CO_2$ गैस को चूने के पानी में प्रवाहित करने पर वह **दूधिया (सफेद $CaCO_3$)** हो जाता है। अधिक $CO_2$ प्रवाहित करने पर घुलनशील $Ca(HCO_3)_2$ बनने से दूधिया रंग गायब हो जाता है!\n3. **उदासीनीकरण (Neutralisation):** अम्ल + क्षारक $\\rightarrow$ लवण + जल:\n   $$HCl(aq) + NaOH(aq) \\rightarrow NaCl(aq) + H_2O(l)$$\n4. **ऑक्साइडों की प्रकृति:** धात्विक ऑक्साइड ($CuO, MgO$) **क्षारीय** होते हैं, जबकि अधात्विक ऑक्साइड ($CO_2, SO_2$) **अम्लीय** होते हैं।\n\n### अम्ल को तनुकृत करते समय सावधानी (BSEB 2M फेवरिट)\nहमेशा **अम्ल को धीरे-धीरे जल में** मिलाते हुए हिलाएँ — कभी जल को सांद्र अम्ल में न डालें! क्योंकि यह अभिक्रिया अत्यधिक **ऊष्माक्षेपी** है और जल डालने पर मिश्रण उछलकर चेहरा जला सकता है या काँच का बर्तन फट सकता है।",
    "concept_md_en": "### 4 Essential Reactions of Acids and Bases\n1. **Reaction with Metals (Hydrogen Pop Test):**\n   $$Zn(s) + H_2SO_4(aq) \\rightarrow ZnSO_4(aq) + H_2(g)$$\n   Bringing a burning candle near **$H_2$ gas produces a sharp pop sound**. Zinc also reacts with warm $NaOH$ giving sodium zincate: $2NaOH + Zn \\rightarrow Na_2ZnO_2 + H_2$.\n2. **Reaction with Metal Carbonates ($CO_2$ Limewater Test):**\n   $$Na_2CO_3(s) + 2HCl(aq) \\rightarrow 2NaCl(aq) + H_2O(l) + CO_2(g)$$\n   Passing $CO_2$ through limewater turns it **milky** (insoluble $CaCO_3$). Excess $CO_2$ clears the milkiness by forming soluble $Ca(HCO_3)_2$!\n3. **Neutralisation:** Acid + Base $\\rightarrow$ Salt + Water:\n   $$HCl(aq) + NaOH(aq) \\rightarrow NaCl(aq) + H_2O(l)$$\n4. **Nature of Oxides:** Metallic oxides ($CuO, MgO$) are **basic**, whereas non-metallic oxides ($CO_2, SO_2$) are **acidic**.\n\n### Diluting an Acid Safely (BSEB 2M Favourite)\nAlways add **acid slowly to water** with constant stirring — never pour water into concentrated acid! The dilution is fiercely **exothermic**; adding water to acid can cause the mixture to splash out and cause burns or crack the glass beaker.",
    "exam_tip_hi": "प्राकृतिक अम्लों की पक्की सूची: सिरका = ऐसीटिक अम्ल, संतरा/नींबू = सिट्रिक अम्ल, इमली = टार्टरिक अम्ल, टमाटर = ऑक्सैलिक अम्ल, दही = लैक्टिक अम्ल, चींटी/नेटल का डंक = मेथेनॉइक (फॉर्मिक) अम्ल!",
    "exam_tip_en": "Must-know natural acids: Vinegar = Acetic acid, Lemon/Orange = Citric acid, Tamarind = Tartaric acid, Tomato = Oxalic acid, Curd = Lactic acid, Ant/Nettle sting = Methanoic (Formic) acid!",
    "glossary_terms": [
      {
        "term_hi": "क्षार (Alkali)",
        "term_en": "Alkali",
        "pronunciation_hi": "एल्कली",
        "definition_hi": "जल में घुलनशील क्षारक (जैसे NaOH, KOH), जो स्पर्श में साबुन जैसे चिकने होते हैं।",
        "definition_en": "A base that dissolves in water (such as NaOH, KOH), soapy to touch."
      },
      {
        "term_hi": "गंधीय सूचक (Olfactory Indicator)",
        "term_en": "Olfactory Indicator",
        "pronunciation_hi": "ऑलफैक्टरी इंडिकेटर",
        "definition_hi": "वे पदार्थ जिनकी गंध अम्लीय या क्षारीय माध्यम में बदल जाती है (प्याज, लौंग का तेल, वैनिला)।",
        "definition_en": "Substances whose odour changes in acidic or basic media (onion, clove oil, vanilla)."
      }
    ],
    "quick_check": {
      "q_hi": "शुष्क HCl गैस शुष्क नीले लिटमस पत्र का रंग क्यों नहीं बदलती?",
      "q_en": "Why does dry HCl gas not change the colour of dry blue litmus paper?",
      "answer_hi": "क्योंकि जल की अनुपस्थिति में HCl अणु वियोजित होकर H⁺ (या H₃O⁺) आयन उत्पन्न नहीं कर पाते।",
      "answer_en": "Because in the absence of water, dry HCl cannot dissociate to produce H⁺ (or H₃O⁺) ions."
    }
  },
  {
    "id": "sci2-sec2-ph-scale",
    "order": 2,
    "heading_hi": "2. pH स्केल और दैनिक जीवन में pH का महत्व",
    "heading_en": "2. The pH Scale & Importance of pH in Everyday Life",
    "analogy_hi": "pH स्केल को एक 0 से 14 अंकों के थर्मामीटर की तरह समझें: ठीक बीच में **7 (उदासीन — शुद्ध जल)** है। 7 से बाईं ओर उतरते जाएँ (6, 5, ..., 0) तो अम्लीयता बढ़ती है (नींबू, पेट का अम्ल); 7 से दाईं ओर चढ़ते जाएँ (8, 9, ..., 14) तो क्षारीयता बढ़ती है (मिल्क ऑफ मैग्नीशिया, साबुन, NaOH)!",
    "analogy_en": "Imagine the pH scale as a 0-to-14 thermometer: right in the middle is **7 (Neutral — pure water)**. Moving left below 7 increases acidity (lemon, stomach acid); moving right above 7 increases basicity (milk of magnesia, soap, NaOH)!",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "pH स्केल (0 से 14) — प्रमुख पदार्थों के मान",
      "title_en": "The pH Scale (0 to 14) — Key Everyday Substances",
      "caption_hi": "pH घटने पर H⁺ आयन सांद्रता बढ़ती है (प्रबल अम्ल); pH बढ़ने पर OH⁻ आयन सांद्रता बढ़ती है (प्रबल क्षारक)।",
      "caption_en": "Lower pH means higher H⁺ concentration (strong acid); higher pH means higher OH⁻ concentration (strong base).",
      "viewBox": "0 0 640 260",
      "elements": [
        {
          "kind": "rect",
          "x": 30,
          "y": 95,
          "width": 120,
          "height": 40,
          "rx": 4,
          "fill": "#DC2626",
          "stroke": "#991B1B",
          "strokeWidth": 1.5
        },
        {
          "kind": "rect",
          "x": 150,
          "y": 95,
          "width": 140,
          "height": 40,
          "fill": "#F59E0B",
          "stroke": "#B45309",
          "strokeWidth": 1.5
        },
        {
          "kind": "rect",
          "x": 290,
          "y": 95,
          "width": 60,
          "height": 40,
          "fill": "#10B981",
          "stroke": "#047857",
          "strokeWidth": 1.5
        },
        {
          "kind": "rect",
          "x": 350,
          "y": 95,
          "width": 140,
          "height": 40,
          "fill": "#3B82F6",
          "stroke": "#1D4ED8",
          "strokeWidth": 1.5
        },
        {
          "kind": "rect",
          "x": 490,
          "y": 95,
          "width": 120,
          "height": 40,
          "rx": 4,
          "fill": "#7C3AED",
          "stroke": "#5B21B6",
          "strokeWidth": 1.5
        },
        {
          "kind": "label",
          "x": 45,
          "y": 120,
          "text_hi": "0–2",
          "text_en": "0–2",
          "fill": "#FFFFFF",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 220,
          "y": 120,
          "text_hi": "3–6 (दुर्बल अम्ल)",
          "text_en": "3–6 (Weak Acid)",
          "fill": "#FFFFFF",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 320,
          "y": 120,
          "text_hi": "7 उदासीन",
          "text_en": "7 Neutral",
          "fill": "#FFFFFF",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 420,
          "y": 120,
          "text_hi": "8–11 (दुर्बल क्षार)",
          "text_en": "8–11 (Weak Base)",
          "fill": "#FFFFFF",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 550,
          "y": 120,
          "text_hi": "12–14 प्रबल क्षार",
          "text_en": "12–14 Strong Base",
          "fill": "#FFFFFF",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "arrow",
          "x1": 290,
          "y1": 68,
          "x2": 40,
          "y2": 68,
          "stroke": "#DC2626",
          "strokeWidth": 2.5
        },
        {
          "kind": "arrow",
          "x1": 350,
          "y1": 68,
          "x2": 600,
          "y2": 68,
          "stroke": "#7C3AED",
          "strokeWidth": 2.5
        },
        {
          "kind": "label",
          "x": 165,
          "y": 56,
          "text_hi": "बढ़ती अम्लीयता (H⁺ ↑)",
          "text_en": "Increasing Acidity (H⁺ ↑)",
          "fill": "#DC2626",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 475,
          "y": 56,
          "text_hi": "बढ़ती क्षारीयता (OH⁻ ↑)",
          "text_en": "Increasing Basicity (OH⁻ ↑)",
          "fill": "#7C3AED",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "line",
          "x1": 80,
          "y1": 135,
          "x2": 80,
          "y2": 175,
          "stroke": "#DC2626",
          "strokeWidth": 1.5
        },
        {
          "kind": "line",
          "x1": 135,
          "y1": 135,
          "x2": 135,
          "y2": 205,
          "stroke": "#B45309",
          "strokeWidth": 1.5
        },
        {
          "kind": "line",
          "x1": 320,
          "y1": 135,
          "x2": 320,
          "y2": 175,
          "stroke": "#047857",
          "strokeWidth": 1.5
        },
        {
          "kind": "line",
          "x1": 455,
          "y1": 135,
          "x2": 455,
          "y2": 175,
          "stroke": "#1D4ED8",
          "strokeWidth": 1.5
        },
        {
          "kind": "line",
          "x1": 580,
          "y1": 135,
          "x2": 580,
          "y2": 205,
          "stroke": "#5B21B6",
          "strokeWidth": 1.5
        },
        {
          "kind": "label",
          "x": 80,
          "y": 192,
          "text_hi": "जठर रस (1.2)",
          "text_en": "Gastric juice (1.2)",
          "fill": "#991B1B",
          "fontSize": 11,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 145,
          "y": 222,
          "text_hi": "नींबू रस (2.2)",
          "text_en": "Lemon juice (2.2)",
          "fill": "#B45309",
          "fontSize": 11,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 320,
          "y": 192,
          "text_hi": "शुद्ध जल (7.0) · रक्त (7.4)",
          "text_en": "Pure water (7.0) · Blood (7.4)",
          "fill": "#047857",
          "fontSize": 11,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 455,
          "y": 192,
          "text_hi": "मिल्क ऑफ मैग्नीशिया (10)",
          "text_en": "Milk of Magnesia (10)",
          "fill": "#1D4ED8",
          "fontSize": 11,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 565,
          "y": 222,
          "text_hi": "NaOH विलयन (14)",
          "text_en": "NaOH solution (14)",
          "fill": "#5B21B6",
          "fontSize": 11,
          "anchor": "middle",
          "bold": true
        }
      ]
    },
    "concept_md_hi": "### दैनिक जीवन में pH के 5 सुपर-हॉट बोर्ड अनुप्रयोग\n1. **जीवों का जीवित रहना:** मानव शरीर **pH 7.0 से 7.8** के बीच कार्य करता है। जब वर्षा जल का **pH 5.6 से कम** हो जाए, तो उसे **अम्लीय वर्षा (Acid Rain)** कहते हैं जो नदियों के जलीय जीवन को खतरे में डालती है।\n2. **मिट्टी का pH और खेती:** बिहार के किसानों के खेत की मिट्टी यदि अधिक अम्लीय हो जाए, तो उसमें **बिना बुझा चूना ($CaO$)**, **बुझा चूना ($Ca(OH)_2$)** या **चॉक ($CaCO_3$)** मिलाकर उदासीन किया जाता है।\n3. **पाचन तंत्र व एंटासिड:** अपच में पेट अधिक $HCl$ बनाता है। इससे राहत के लिए **मिल्क ऑफ मैग्नीशिया ($Mg(OH)_2$)** या बेकिंग सोडा जैसे दुर्बल क्षारक (एंटासिड) लिए जाते हैं।\n4. **दंत क्षय (Tooth Decay):** मुँह का **pH 5.5 से कम** होने पर दाँतों का कठोरतम भाग **इनेमल (कैल्सियम हाइड्रॉक्सीऐपेटाइट)** संक्षारित होने लगता है। इसलिए **क्षारीय टूथपेस्ट** से ब्रश किया जाता है।\n5. **जंतु व पादप आत्मरक्षा:** मधुमक्खी और नेटल के डंक में **मेथेनॉइक अम्ल** होता है; इस पर बेकिंग सोडा रगड़ने से तुरंत आराम मिलता है।",
    "concept_md_en": "### 5 High-Yield Everyday Applications of pH\n1. **Survival of Organisms:** Our body functions within **pH 7.0–7.8**. Rainwater with **pH below 5.6** is called **acid rain**, harming aquatic life in rivers.\n2. **Soil pH in Farming:** If farm soil turns too acidic, farmers neutralise it by adding **quicklime ($CaO$)**, **slaked lime ($Ca(OH)_2$)**, or **chalk ($CaCO_3$)**.\n3. **Digestive System & Antacids:** Indigestion produces excess stomach $HCl$. Mild bases (antacids) like **Milk of Magnesia ($Mg(OH)_2$)** neutralise the excess acid.\n4. **Tooth Decay:** When mouth **pH drops below 5.5**, tooth **enamel (calcium hydroxyapatite — hardest body substance)** begins to corrode. Using **basic toothpaste** neutralises the acid.\n5. **Self-Defence by Animals & Plants:** Bee and nettle stings inject **methanoic acid**; rubbing mild base like baking soda brings instant relief.",
    "exam_tip_hi": "ग्वाला (दूधवाला) ताजे दूध ($pH \\approx 6$) में थोड़ा बेकिंग सोडा क्यों मिलाता है? ताकि दूध हल्का क्षारीय हो जाए और लैक्टिक अम्ल बनकर जल्दी फटे नहीं (दही जमने में अधिक समय लगे)!",
    "exam_tip_en": "Why does a milkman add a pinch of baking soda to fresh milk ($pH \\approx 6$)? To shift pH slightly alkaline so milk does not sour quickly into curd!",
    "glossary_terms": [
      {
        "term_hi": "pH स्केल (pH Scale)",
        "term_en": "pH Scale",
        "pronunciation_hi": "पी-एच स्केल",
        "definition_hi": "सोरेनसन द्वारा दिया गया 0–14 पैमाना जो विलयन में हाइड्रोजन आयन सांद्रता मापता है (p = पुसांस/शक्ति)।",
        "definition_en": "The 0–14 scale measuring H⁺ ion concentration (p stands for potenz, meaning power in German)."
      },
      {
        "term_hi": "एंटासिड (Antacid)",
        "term_en": "Antacid",
        "pronunciation_hi": "एंटासिड",
        "definition_hi": "वे दुर्बल क्षारक (जैसे मिल्क ऑफ मैग्नीशिया) जो पेट की अतिरिक्त अम्लीयता को उदासीन करते हैं।",
        "definition_en": "Mild bases (like Milk of Magnesia) that neutralise excess acid in the stomach."
      }
    ],
    "quick_check": {
      "q_hi": "मानव रक्त और शुद्ध जल के pH मान कितने होते हैं?",
      "q_en": "What are the pH values of human blood and pure water?",
      "answer_hi": "मानव रक्त का pH लगभग 7.4 तथा शुद्ध जल का pH ठीक 7.0 होता है।",
      "answer_en": "Human blood has pH ~7.4 and pure water has exact pH 7.0."
    }
  },
  {
    "id": "sci2-sec3-salts-family",
    "order": 3,
    "heading_hi": "3. क्लोर-क्षार प्रक्रिया और 5 प्रमुख लवण (विरंजक चूर्ण से POP तक)",
    "heading_en": "3. Chlor-Alkali Process & The 5 Master Salts (Bleaching Powder to POP)",
    "analogy_hi": "सोचिए रसोई का साधारण नमक ($NaCl$) एक जादुई कच्चा माल है! इससे बिजली गुजारकर फैक्ट्रियाँ **साबुन बनाने का NaOH**, **पानी साफ करने का विरंजक चूर्ण**, **पकोड़े फुलाने का बेकिंग सोडा**, और **कपड़े धोने का वाशिंग सोडा** — चारों तैयार करती हैं!",
    "analogy_en": "Think of ordinary kitchen salt ($NaCl$) as a magical raw material! Passing electricity through brine lets factories manufacture **NaOH for soap**, **bleaching powder for water purification**, **baking soda for fluffy pakoras**, and **washing soda for laundry**!",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "क्लोर-क्षार प्रक्रिया और NaCl से बनने वाले प्रमुख रसायन",
      "title_en": "Chlor-Alkali Process & Major Chemicals Derived from NaCl",
      "caption_hi": "एनॉड पर Cl₂, कैथोड पर H₂ तथा कैथोड के पास NaOH विलयन प्राप्त होता है।",
      "caption_en": "Cl₂ forms at Anode, H₂ at Cathode, and NaOH solution near the Cathode.",
      "direction": "LR",
      "steps": [
        {
          "id": "c1",
          "label_hi": "ब्राइन (NaCl + H₂O)",
          "label_en": "Brine (Aqueous NaCl)",
          "detail_hi": "विद्युत अपघटन द्वारा विघटन",
          "detail_en": "Electrolysis of concentrated salt water",
          "accent": "slate"
        },
        {
          "id": "c2",
          "label_hi": "क्लोर-क्षार उत्पाद",
          "label_en": "Chlor-Alkali Products",
          "detail_hi": "NaOH (क्षार) + Cl₂ (एनोड) + H₂ (कैथोड)",
          "detail_en": "NaOH (alkali) + Cl₂ (anode) + H₂ (cathode)",
          "accent": "indigo"
        },
        {
          "id": "c3",
          "label_hi": "विरंजक चूर्ण (CaOCl₂)",
          "label_en": "Bleaching Powder (CaOCl₂)",
          "detail_hi": "Ca(OH)₂ + Cl₂ → CaOCl₂ + H₂O",
          "detail_en": "Cl₂ passed over dry slaked lime",
          "accent": "amber"
        },
        {
          "id": "c4",
          "label_hi": "बेकिंग व वाशिंग सोडा",
          "label_en": "Baking & Washing Soda",
          "detail_hi": "NaHCO₃ → गर्म करें → Na₂CO₃ → 10H₂O → वाशिंग सोडा",
          "detail_en": "NaHCO₃ → heat → Na₂CO₃ → +10H₂O → Washing soda",
          "accent": "emerald"
        }
      ],
      "edges": [
        {
          "from": "c1",
          "to": "c2",
          "label_hi": "विद्युत धारा",
          "label_en": "Electricity"
        },
        {
          "from": "c2",
          "to": "c3",
          "label_hi": "Cl₂ + Ca(OH)₂",
          "label_en": "Cl₂ + Ca(OH)₂"
        },
        {
          "from": "c1",
          "to": "c4",
          "label_hi": "NH₃ + CO₂",
          "label_en": "NH₃ + CO₂"
        }
      ]
    },
    "concept_md_hi": "### 5 अनिवार्य लवणों का संपूर्ण बोर्ड विश्लेषण\n1. **विरंजक चूर्ण (Bleaching Powder — $CaOCl_2$):**\n   - निर्माण: शुष्क बुझे चूने पर क्लोरीन गैस की क्रिया: $Ca(OH)_2 + Cl_2 \\rightarrow CaOCl_2 + H_2O$।\n   - उपयोग: सूती/लिनेन कपड़ों व कागज की लुगदी के विरंजन में, पीने के पानी को रोगाणुमुक्त करने में, ऑक्सीकारक के रूप में।\n2. **बेकिंग सोडा (खाने का सोडा — $NaHCO_3$, सोडियम हाइड्रोजनकार्बोनेट):**\n   - निर्माण: $NaCl + H_2O + CO_2 + NH_3 \\rightarrow NH_4Cl + NaHCO_3$।\n   - बेकिंग पाउडर = **बेकिंग सोडा + टार्टरिक अम्ल** (खाद्य अम्ल)। गर्म करने पर $CO_2$ निकलती है जिससे केक/पावरोटी स्पंजी बनती है।\n   - उपयोग: रसोई में, एंटासिड में, सोडा-अम्ल अग्निशामक (Fire extinguisher) में।\n3. **धोने का सोडा (Washing Soda — $Na_2CO_3 \\cdot 10H_2O$):**\n   - निर्माण: बेकिंग सोडा को गर्म कर $Na_2CO_3$ बनाकर उसके पुनः क्रिस्टलीकरण से: $Na_2CO_3 + 10H_2O \\rightarrow Na_2CO_3 \\cdot 10H_2O$।\n   - उपयोग: काँच, साबुन व कागज उद्योग में, बोरेक्स निर्माण में, तथा **जल की स्थायी कठोरता हटाने में**।\n4. **प्लास्टर ऑफ पेरिस (POP — $CaSO_4 \\cdot \\frac{1}{2}H_2O$, कैल्सियम सल्फेट अर्धहाइड्रेट):**\n   - निर्माण: जिप्सम ($CaSO_4 \\cdot 2H_2O$) को **373 K (100°C)** पर गर्म करने से। इसे आर्द्ररोधी बर्तन में रखा जाता है क्योंकि नमी पाकर यह पुनः कठोर **जिप्सम** बन जाता है।\n   - उपयोग: टूटी हड्डियों को स्थिर रखने का प्लास्टर, खिलौने, सजावट व चिकनी दीवारों के लिए।",
    "concept_md_en": "### Complete Board Analysis of the 5 Essential Salts\n1. **Bleaching Powder ($CaOCl_2$ — Calcium oxychloride):**\n   - Preparation: Action of $Cl_2$ on dry slaked lime: $Ca(OH)_2 + Cl_2 \\rightarrow CaOCl_2 + H_2O$.\n   - Uses: Bleaching cotton/linen and wood pulp, disinfecting drinking water, as an oxidising agent.\n2. **Baking Soda ($NaHCO_3$ — Sodium hydrogencarbonate):**\n   - Preparation: $NaCl + H_2O + CO_2 + NH_3 \\rightarrow NH_4Cl + NaHCO_3$.\n   - Baking Powder = **Baking soda + mild edible acid (tartaric acid)**. Heating releases $CO_2$ making cakes and bread soft and spongy.\n   - Uses: Cooking, antacid ingredient, soda-acid fire extinguishers.\n3. **Washing Soda ($Na_2CO_3 \\cdot 10H_2O$ — Sodium carbonate decahydrate):**\n   - Preparation: Heating baking soda to $Na_2CO_3$ followed by recrystallisation: $Na_2CO_3 + 10H_2O \\rightarrow Na_2CO_3 \\cdot 10H_2O$.\n   - Uses: Glass, soap, and paper industries; manufacturing borax; **removing permanent hardness of water**.\n4. **Plaster of Paris ($CaSO_4 \\cdot \\frac{1}{2}H_2O$ — Calcium sulphate hemihydrate):**\n   - Preparation: Heating gypsum ($CaSO_4 \\cdot 2H_2O$) at **373 K (100°C)**. Stored in moisture-proof containers because moisture converts it back into hard **gypsum**.\n   - Uses: Plaster casts for fractured bones, toys, decorative moulds, and smooth walls.",
    "exam_tip_hi": "सुपर-हॉट BSEB ट्रिक: जिप्सम ($2H_2O$) और POP ($\\frac{1}{2}H_2O$) में जल के अणुओं का अंतर $1\\frac{1}{2}H_2O$ होता है! साथ ही **धोने के सोडे में 10 जल अणु** ($10H_2O$) होते हैं।",
    "exam_tip_en": "Super-hot BSEB trick: Gypsum has $2H_2O$, POP has $\\frac{1}{2}H_2O$ (difference = $1\\frac{1}{2}H_2O$), and **Washing soda has 10 water molecules** ($10H_2O$).",
    "glossary_terms": [
      {
        "term_hi": "क्रिस्टलन का जल (Water of Crystallisation)",
        "term_en": "Water of Crystallisation",
        "pronunciation_hi": "वाटर ऑफ क्रिस्टलाइजेशन",
        "definition_hi": "लवण के एक सूत्र इकाई में निश्चित जल अणुओं की संख्या (जैसे CuSO₄·5H₂O में 5)।",
        "definition_en": "Fixed number of water molecules present in one formula unit of a salt (e.g., 5 in CuSO₄·5H₂O)."
      },
      {
        "term_hi": "क्लोर-क्षार प्रक्रिया (Chlor-Alkali Process)",
        "term_en": "Chlor-Alkali Process",
        "pronunciation_hi": "क्लोर-एल्कली प्रोसेस",
        "definition_hi": "NaCl के जलीय विलयन के विद्युत अपघटन से क्लोरीन (Cl₂) और क्षार (NaOH) प्राप्त करने की विधि।",
        "definition_en": "Electrolysis of aqueous NaCl producing chlorine (chlor) and sodium hydroxide (alkali)."
      }
    ],
    "quick_check": {
      "q_hi": "बेकिंग सोडा और बेकिंग पाउडर में क्या अंतर है?",
      "q_en": "What is the difference between baking soda and baking powder?",
      "answer_hi": "बेकिंग सोडा केवल NaHCO₃ है, जबकि बेकिंग पाउडर = NaHCO₃ + टार्टरिक अम्ल (ताकि केक कड़वा न लगे)।",
      "answer_en": "Baking soda is pure NaHCO₃, whereas baking powder is NaHCO₃ + mild tartaric acid (to neutralise bitter Na₂CO₃)."
    }
  },
  {
    "id": "sci2-sec4-formula-card",
    "order": 4,
    "heading_hi": "4. अध्याय 2 का संपूर्ण लवण सूत्र एवं समीकरण कार्ड",
    "heading_en": "4. Complete Salts Formula & Preparation Equations Card",
    "analogy_hi": "अध्याय 2 के 6 प्रमुख यौगिकों के सामान्य नाम, रासायनिक नाम और सूत्र एक ही कार्ड पर सजे हैं — परीक्षा की सुबह केवल 60 सेकंड में दोहराएँ!",
    "analogy_en": "All 6 iconic compounds of Chapter 2 with common names, chemical formulas, and reactions sit on one single card — revise in 60 seconds on exam morning!",
    "visual_diagram": {
      "type": "FORMULA_CARD",
      "title_hi": "अध्याय 2 के 6 अचूक बोर्ड सूत्र एवं समीकरण",
      "title_en": "6 Guaranteed Board Formulas & Equations of Chapter 2",
      "formulas": [
        {
          "latex": "2NaCl(aq) + 2H_2O(l) \\rightarrow 2NaOH(aq) + Cl_2(g) + H_2(g)",
          "meaning_hi": "क्लोर-क्षार अभिक्रिया (NaOH, Cl₂ व H₂ निर्माण)",
          "meaning_en": "Chlor-Alkali process (producing NaOH, Cl₂, and H₂)"
        },
        {
          "latex": "Ca(OH)_2 + Cl_2 \\rightarrow CaOCl_2 + H_2O",
          "meaning_hi": "विरंजक चूर्ण (Bleaching Powder — CaOCl₂)",
          "meaning_en": "Bleaching Powder (Calcium oxychloride — CaOCl₂)"
        },
        {
          "latex": "2NaHCO_3 \\xrightarrow{\\Delta} Na_2CO_3 + H_2O + CO_2",
          "meaning_hi": "बेकिंग सोडा (NaHCO₃) को गर्म करने पर CO₂ निकलना",
          "meaning_en": "Heating Baking Soda (NaHCO₃) releases CO₂"
        },
        {
          "latex": "Na_2CO_3 + 10H_2O \\rightarrow Na_2CO_3 \\cdot 10H_2O",
          "meaning_hi": "धोने का सोडा (Washing Soda — 10 क्रिस्टलन जल अणु)",
          "meaning_en": "Washing Soda (Sodium carbonate decahydrate)"
        },
        {
          "latex": "CaSO_4 \\cdot \\frac{1}{2}H_2O + 1\\frac{1}{2}H_2O \\rightarrow CaSO_4 \\cdot 2H_2O",
          "meaning_hi": "प्लास्टर ऑफ पेरिस + जल → कठोर जिप्सम",
          "meaning_en": "Plaster of Paris + Water → Hard Gypsum"
        },
        {
          "latex": "CuSO_4 \\cdot 5H_2O \\text{ (Blue)},\\quad FeSO_4 \\cdot 7H_2O \\text{ (Green)}",
          "meaning_hi": "नीला थोथा (5H₂O) तथा हरा कसीस (7H₂O)",
          "meaning_en": "Blue vitriol (5H₂O) and Green vitriol (7H₂O)"
        }
      ]
    },
    "concept_md_hi": "### लवणों का pH कैसे पहचानें? (टॉपर सूत्र)\n- **प्रबल अम्ल + प्रबल क्षारक** $\\rightarrow$ **उदासीन लवण ($pH = 7$)**, जैसे $NaCl, K_2SO_4$।\n- **प्रबल अम्ल + दुर्बल क्षारक** $\\rightarrow$ **अम्लीय लवण ($pH < 7$)**, जैसे $NH_4Cl$।\n- **दुर्बल अम्ल + प्रबल क्षारक** $\\rightarrow$ **क्षारीय लवण ($pH > 7$)**, जैसे $Na_2CO_3, CH_3COONa$।",
    "concept_md_en": "### How to Predict Salt pH Instantly (Topper Rule)\n- **Strong Acid + Strong Base** $\\rightarrow$ **Neutral salt ($pH = 7$)**, e.g., $NaCl, K_2SO_4$.\n- **Strong Acid + Weak Base** $\\rightarrow$ **Acidic salt ($pH < 7$)**, e.g., $NH_4Cl$.\n- **Weak Acid + Strong Base** $\\rightarrow$ **Basic salt ($pH > 7$)**, e.g., $Na_2CO_3, CH_3COONa$.",
    "exam_tip_hi": "ध्यान दें: **नीला थोथा** ($CuSO_4 \\cdot 5H_2O$) और **जिप्सम** ($CaSO_4 \\cdot 2H_2O$) के क्रिस्टलन जल अणुओं की संख्या (5 और 2) BSEB OMR में लगभग हर वर्ष पूछी जाती है।",
    "exam_tip_en": "Note: The water of crystallisation numbers for **Blue vitriol** (5) and **Gypsum** (2) appear almost every year in BSEB OMR.",
    "glossary_terms": [
      {
        "term_hi": "उदासीनीकरण (Neutralisation)",
        "term_en": "Neutralisation",
        "pronunciation_hi": "न्यूट्रलाइजेशन",
        "definition_hi": "अम्ल और क्षारक की परस्पर अभिक्रिया से लवण तथा जल का बनना।",
        "definition_en": "Reaction between an acid and a base to produce salt and water."
      },
      {
        "term_hi": "जिप्सम (Gypsum)",
        "term_en": "Gypsum",
        "pronunciation_hi": "जिप्सम",
        "definition_hi": "कैल्सियम सल्फेट डाइहाइड्रेट (CaSO₄·2H₂O), जिसे 373 K पर गर्म कर POP बनाया जाता है।",
        "definition_en": "Calcium sulphate dihydrate (CaSO₄·2H₂O), heated at 373 K to make Plaster of Paris."
      }
    ],
    "quick_check": {
      "q_hi": "धोने के सोडा और बेकिंग सोडा में से किसका उपयोग जल की स्थायी कठोरता हटाने में होता है?",
      "q_en": "Between washing soda and baking soda, which removes permanent hardness of water?",
      "answer_hi": "धोने का सोडा (Na₂CO₃·10H₂O)।",
      "answer_en": "Washing soda (Na₂CO₃·10H₂O)."
    }
  },
  {
    "id": "sci2-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (NCERT/SCERT बिहार) के संपूर्ण अभ्यास प्रश्नोत्तर एवं रासायनिक समीकरण",
    "heading_en": "5. Complete NCERT/SCERT Bihar Textbook Exercises & Solutions",
    "analogy_hi": "NCERT अध्याय 2 के सभी तार्किक प्रश्न — जैसे आसुत जल में बिजली क्यों नहीं बहती, पीतल के बर्तन में दही क्यों नहीं रखते, और POP को नमी से क्यों बचाते हैं — सीधे बोर्ड के 2-अंक प्रश्नों में छपते हैं।",
    "analogy_en": "Every reasoning question from NCERT Ch 2 — why distilled water does not conduct electricity, why curd is not kept in brass vessels, and why POP is kept moisture-proof — appears directly in BSEB 2-mark papers.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "NCERT/SCERT अध्याय 2 के प्रमुख पाठ्यपुस्तक प्रश्नोत्तर",
      "title_en": "NCERT/SCERT Ch 2 Key Textbook Exercise Solutions",
      "headers_hi": [
        "पाठ्यपुस्तक प्रश्न",
        "सटीक वैज्ञानिक उत्तर",
        "प्रमुख समीकरण / तथ्य"
      ],
      "headers_en": [
        "Textbook Question",
        "Accurate Scientific Answer",
        "Key Equation / Fact"
      ],
      "rows": [
        {
          "cells_hi": [
            "पीतल व ताँबे के बर्तनों में दही व खट्टे पदार्थ क्यों नहीं रखने चाहिए?",
            "खट्टे पदार्थों में अम्ल होता है जो धातु से क्रिया कर विषैले लवण व H₂ गैस बनाता है।",
            "अम्ल + धातु → लवण + H₂ (भोजन विषाक्त हो जाता है)"
          ],
          "cells_en": [
            "Why should curd and sour substances not be kept in brass/copper vessels?",
            "Acids in sour foods react with metals to form toxic salts and H₂ gas.",
            "Acid + Metal → Toxic salt + H₂"
          ]
        },
        {
          "cells_hi": [
            "आसुत जल विद्युत का चालक क्यों नहीं होता जबकि वर्षा जल होता है?",
            "आसुत जल में मुक्त आयन नहीं होते; वर्षा जल में घुली CO₂ से कार्बोनिक अम्ल आयन बनते हैं।",
            "CO₂ + H₂O → H₂CO₃ → H⁺ + HCO₃⁻"
          ],
          "cells_en": [
            "Why does distilled water not conduct electricity while rainwater does?",
            "Distilled water lacks free ions; rainwater dissolves CO₂ forming carbonic acid ions.",
            "CO₂ + H₂O → H₂CO₃ → H⁺ + HCO₃⁻"
          ]
        },
        {
          "cells_hi": [
            "अल्कोहल व ग्लूकोज में हाइड्रोजन होने पर भी वे अम्ल क्यों नहीं हैं?",
            "वे जल में घुलकर H⁺ आयन मुक्त नहीं करते, अतः विद्युत चालन व अम्लीय गुण नहीं दिखाते।",
            "केवल मुक्त H⁺ आयन ही अम्लीयता दर्शाते हैं"
          ],
          "cells_en": [
            "Why are alcohol and glucose not acids despite having hydrogen?",
            "They do not dissociate to give free H⁺ ions in water.",
            "Only free H⁺ ions produce acidity"
          ]
        },
        {
          "cells_hi": [
            "प्लास्टर ऑफ पेरिस को आर्द्ररोधी बर्तन में क्यों रखा जाना चाहिए?",
            "नमी (जल) अवशोषित कर POP कठोर जिप्सम में बदलकर अनुपयोगी हो जाता है।",
            "CaSO₄·½H₂O + 1½H₂O → CaSO₄·2H₂O"
          ],
          "cells_en": [
            "Why should Plaster of Paris be stored in a moisture-proof container?",
            "On absorbing moisture, POP sets into hard solid gypsum and becomes unusable.",
            "CaSO₄·½H₂O + 1½H₂O → CaSO₄·2H₂O"
          ]
        },
        {
          "cells_hi": [
            "5 विलयनों A(4), B(1), C(11), D(7), E(9) का वर्गीकरण करें।",
            "D(7) उदासीन, C(11) प्रबल क्षारीय, B(1) प्रबल अम्लीय, A(4) दुर्बल अम्लीय, E(9) दुर्बल क्षारीय।",
            "बढ़ती H⁺ सांद्रता क्रम: C, E, D, A, B (सबसे अधिक B में)"
          ],
          "cells_en": [
            "Classify 5 solutions A(4), B(1), C(11), D(7), E(9).",
            "D(7) neutral, C(11) strong base, B(1) strong acid, A(4) weak acid, E(9) weak base.",
            "Increasing H⁺ concentration order: C, E, D, A, B (highest in B)"
          ]
        }
      ]
    },
    "concept_md_hi": "### NCERT अभ्यास के अतिरिक्त महत्वपूर्ण प्रश्न\n- **प्रश्न 5 (संतुलित समीकरण):**\n  - (a) तनु सल्फ्यूरिक अम्ल + दानेदार जिंक: $Zn(s) + H_2SO_4(aq) \\rightarrow ZnSO_4(aq) + H_2(g)$\n  - (b) तनु हाइड्रोक्लोरिक अम्ल + मैग्नीशियम पट्टी: $Mg(s) + 2HCl(aq) \\rightarrow MgCl_2(aq) + H_2(g)$\n  - (c) तनु सल्फ्यूरिक अम्ल + एल्युमिनियम चूर्ण: $2Al(s) + 3H_2SO_4(aq) \\rightarrow Al_2(SO_4)_3(aq) + 3H_2(g)$\n- **प्रश्न 10:** परखनली A ($HCl$) में मैग्नीशियम रिबन डालने पर परखनली B ($CH_3COOH$) की तुलना में अधिक तेजी से बुदबुदाहट क्यों होती है?\n  उत्तर: $HCl$ एक **प्रबल अम्ल** है जो जल में पूर्णतः आयनित होकर अधिक $H^+$ आयन देता है, जबकि ऐसीटिक अम्ल ($CH_3COOH$) एक **दुर्बल अम्ल** है।\n- **प्रश्न 15:** धोने के सोडा और बेकिंग सोडा के 2-2 प्रमुख उपयोग लिखें (अनुभाग 3 में विस्तृत)।",
    "concept_md_en": "### Additional Essential NCERT Exercise Solutions\n- **Q5 (Balanced Equations):**\n  - (a) Dilute sulphuric acid + zinc granules: $Zn(s) + H_2SO_4(aq) \\rightarrow ZnSO_4(aq) + H_2(g)$\n  - (b) Dilute hydrochloric acid + magnesium ribbon: $Mg(s) + 2HCl(aq) \\rightarrow MgCl_2(aq) + H_2(g)$\n  - (c) Dilute sulphuric acid + aluminium powder: $2Al(s) + 3H_2SO_4(aq) \\rightarrow Al_2(SO_4)_3(aq) + 3H_2(g)$\n- **Q10:** Why does fizzing occur more vigorously in test tube A ($HCl$) than B ($CH_3COOH$) with Mg ribbon?\n  Answer: $HCl$ is a **strong acid** that ionises completely releasing far more $H^+$ ions than **weak** acetic acid ($CH_3COOH$).\n- **Q15:** State two major uses each of washing soda and baking soda (detailed in Section 3).",
    "exam_tip_hi": "NCERT प्रश्न 11 (दूधवाले द्वारा बेकिंग सोडा मिलाना) और प्रश्न 13 (POP को आर्द्ररोधी बर्तन में रखना) हर दूसरे वर्ष बिहार बोर्ड में पूछे जाते हैं।",
    "exam_tip_en": "NCERT Q11 (milkman adding baking soda) and Q13 (storing POP in moisture-proof containers) appear almost every alternate year in BSEB.",
    "glossary_terms": [
      {
        "term_hi": "प्रबल अम्ल (Strong Acid)",
        "term_en": "Strong Acid",
        "pronunciation_hi": "स्ट्रॉन्ग एसिड",
        "definition_hi": "वे अम्ल जो जल में पूर्णतः आयनित होकर अधिक मात्रा में H⁺ आयन देते हैं (HCl, H₂SO₄, HNO₃)।",
        "definition_en": "Acids that completely ionise in water to produce a high concentration of H⁺ ions (HCl, H₂SO₄, HNO₃)."
      },
      {
        "term_hi": "दुर्बल अम्ल (Weak Acid)",
        "term_en": "Weak Acid",
        "pronunciation_hi": "वीक एसिड",
        "definition_hi": "वे अम्ल जो जल में आंशिक रूप से आयनित होते हैं (CH₃COOH, H₂CO₃)।",
        "definition_en": "Acids that only partially ionise in water (CH₃COOH, H₂CO₃)."
      }
    ],
    "quick_check": {
      "q_hi": "अंडे के पिसे हुए कवच ($CaCO_3$) से अभिक्रिया कर एक विलयन ऐसी गैस देता है जो चूने के पानी को दूधिया कर देती है। इस विलयन में क्या होगा? (NaCl / HCl / LiCl / KCl)",
      "q_en": "A solution reacts with crushed egg-shells ($CaCO_3$) to produce a gas that turns limewater milky. What does the solution contain? (NaCl / HCl / LiCl / KCl)",
      "answer_hi": "HCl (हाइड्रोक्लोरिक अम्ल), क्योंकि अम्ल + कार्बोनेट → CO₂ गैस।",
      "answer_en": "HCl (hydrochloric acid), because Acid + Carbonate → CO₂ gas."
    }
  },
  {
    "id": "sci2-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड विगत वर्षों के प्रश्न (BSEB PYQ 2018–2025 मास्टर बैंक)",
    "heading_en": "6. Bihar Board Previous Years Questions (BSEB PYQ 2018–2025 Master Bank)",
    "analogy_hi": "अध्याय 2 रसायन शास्त्र का सबसे बड़ा **अंक-बैंक (7 अंक)** है — हर वर्ष कम-से-कम 3 OMR MCQ (सूत्र व प्राकृतिक अम्ल) और 1 लघु/दीर्घ प्रश्न पक्का आता है!",
    "analogy_en": "Chapter 2 is Chemistry’s biggest **score-bank (7 marks)** — expect at least 3 OMR MCQs (formulas & natural acids) plus 1 short/long subjective question every single year!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB कक्षा 10 विज्ञान अध्याय 2 — विगत वर्षों के प्रश्न (2018–2025)",
      "title_en": "BSEB Class 10 Science Ch 2 — Previous Year Questions (2018–2025)",
      "headers_hi": [
        "वर्ष व अंक",
        "पूछा गया प्रश्न",
        "सटीक बोर्ड उत्तर कुंजी"
      ],
      "headers_en": [
        "Year & Marks",
        "Asked Question",
        "Exact Board Answer Key"
      ],
      "rows": [
        {
          "cells_hi": [
            "BSEB 2025 (1M)",
            "विरंजक चूर्ण का रासायनिक सूत्र क्या है?",
            "CaOCl₂ (कैल्सियम ऑक्सीक्लोराइड)"
          ],
          "cells_en": [
            "BSEB 2025 (1M)",
            "What is the chemical formula of Bleaching Powder?",
            "CaOCl₂ (Calcium oxychloride)"
          ]
        },
        {
          "cells_hi": [
            "BSEB 2024 (1M)",
            "प्लास्टर ऑफ पेरिस का रासायनिक सूत्र क्या है?",
            "CaSO₄·½H₂O (कैल्सियम सल्फेट अर्धहाइड्रेट)"
          ],
          "cells_en": [
            "BSEB 2024 (1M)",
            "What is the chemical formula of Plaster of Paris?",
            "CaSO₄·½H₂O (Calcium sulphate hemihydrate)"
          ]
        },
        {
          "cells_hi": [
            "BSEB 2024 (1M)",
            "चींटी के डंक में कौन-सा अम्ल पाया जाता है?",
            "मेथेनॉइक अम्ल (फॉर्मिक अम्ल, HCOOH)"
          ],
          "cells_en": [
            "BSEB 2024 (1M)",
            "Which acid is present in an ant sting?",
            "Methanoic acid (Formic acid, HCOOH)"
          ]
        },
        {
          "cells_hi": [
            "BSEB 2023 (1M)",
            "धोने का सोडा का आणविक सूत्र क्या है?",
            "Na₂CO₃·10H₂O"
          ],
          "cells_en": [
            "BSEB 2023 (1M)",
            "What is the molecular formula of Washing Soda?",
            "Na₂CO₃·10H₂O"
          ]
        },
        {
          "cells_hi": [
            "BSEB 2022 (1M)",
            "अम्लीय वर्षा के जल का pH मान कितना होना चाहिए?",
            "5.6 से कम (Less than 5.6)"
          ],
          "cells_en": [
            "BSEB 2022 (1M)",
            "What is the pH value of acid rain water?",
            "Less than 5.6"
          ]
        },
        {
          "cells_hi": [
            "BSEB 2021 (2M)",
            "उदासीनीकरण अभिक्रिया क्या है? दो उदाहरण दें।",
            "अम्ल + क्षारक → लवण + जल (HCl+NaOH व H₂SO₄+2KOH)"
          ],
          "cells_en": [
            "BSEB 2021 (2M)",
            "What is a neutralisation reaction? Give two examples.",
            "Acid + Base → Salt + Water (HCl+NaOH and H₂SO₄+2KOH)"
          ]
        },
        {
          "cells_hi": [
            "BSEB 2020 (1M)",
            "टमाटर और इमली में क्रमशः कौन-से अम्ल पाए जाते हैं?",
            "ऑक्सैलिक अम्ल (टमाटर) और टार्टरिक अम्ल (इमली)"
          ],
          "cells_en": [
            "BSEB 2020 (1M)",
            "Which acids are found in tomato and tamarind respectively?",
            "Oxalic acid (tomato) and Tartaric acid (tamarind)"
          ]
        },
        {
          "cells_hi": [
            "BSEB 2019 (5M)",
            "विरंजक चूर्ण और प्लास्टर ऑफ पेरिस बनाने की विधि, समीकरण व दो-दो उपयोग लिखें।",
            "Ca(OH)₂+Cl₂ → CaOCl₂+H₂O; जिप्सम (373K) → POP + उपयोग।"
          ],
          "cells_en": [
            "BSEB 2019 (5M)",
            "Write preparation, equations & two uses each of Bleaching Powder and POP.",
            "Ca(OH)₂+Cl₂ → CaOCl₂+H₂O; Gypsum (373K) → POP + uses."
          ]
        }
      ]
    },
    "concept_md_hi": "### 2026 बोर्ड परीक्षा के संभावित अति-महत्वपूर्ण प्रश्न\n1. **1M OMR:** संगमरमर ($CaCO_3$), नीला थोथा ($CuSO_4 \\cdot 5H_2O$), बेकिंग सोडा ($NaHCO_3$), और अम्लीय विलयन का pH ($< 7$)।\n2. **2M लघु:** अम्ल को तनुकृत करते समय जल में अम्ल क्यों मिलाया जाता है, अम्ल में जल क्यों नहीं?\n3. **5M दीर्घ:** क्लोर-क्षार प्रक्रिया का रासायनिक समीकरण लिखें तथा इससे प्राप्त तीनों उत्पादों ($NaOH, Cl_2, H_2$) के दो-दो उपयोग बताएँ।",
    "concept_md_en": "### High-Probability Predicted Questions for 2026\n1. **1M OMR:** Marble ($CaCO_3$), Blue vitriol ($CuSO_4 \\cdot 5H_2O$), Baking soda ($NaHCO_3$), and acidic pH ($< 7$).\n2. **2M Short:** Why must acid be added to water and not water to acid during dilution?\n3. **5M Long:** Write the balanced equation of the Chlor-Alkali process and state two uses each of $NaOH, Cl_2$, and $H_2$.",
    "exam_tip_hi": "नाम-सूत्र भ्रम से बचें: बेकिंग सोडा में बीच में **H** है ($NaHCO_3$ — खाने में \"ह\" से हर दिन), जबकि धोने के सोडा में **10H₂O** है ($Na_2CO_3 \\cdot 10H_2O$ — धोने के लिए ढेर सारा पानी)!",
    "exam_tip_en": "Avoid formula mix-ups: Baking soda has **H** in the middle ($NaHCO_3$), whereas Washing soda carries **10H₂O** ($Na_2CO_3 \\cdot 10H_2O$ — lots of water for washing)!",
    "glossary_terms": [
      {
        "term_hi": "अम्लीय वर्षा (Acid Rain)",
        "term_en": "Acid Rain",
        "pronunciation_hi": "एसिड रेन",
        "definition_hi": "वह वर्षा जिसका pH मान 5.6 से कम हो (SO₂ और NO₂ के जल में घुलने से)।",
        "definition_en": "Rainwater having pH below 5.6 due to dissolved atmospheric SO₂ and NO₂."
      },
      {
        "term_hi": "इनेमल (Tooth Enamel)",
        "term_en": "Tooth Enamel",
        "pronunciation_hi": "टूथ इनेमल",
        "definition_hi": "कैल्सियम हाइड्रॉक्सीऐपेटाइट से बना मानव शरीर का सबसे कठोर पदार्थ, जो pH < 5.5 पर क्षरित होता है।",
        "definition_en": "Hardest substance in the human body (calcium hydroxyapatite), corroding below pH 5.5."
      }
    ],
    "quick_check": {
      "q_hi": "दाँतों का इनेमल किस रासायनिक पदार्थ का बना होता है?",
      "q_en": "Which chemical substance forms tooth enamel?",
      "answer_hi": "कैल्सियम हाइड्रॉक्सीऐपेटाइट (कैल्सियम फॉस्फेट का क्रिस्टलीय रूप)।",
      "answer_en": "Calcium hydroxyapatite (a crystalline form of calcium phosphate)."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [
    {
      "latex": "\\text{pH} = -\\log_{10}[H^+]",
      "label_hi": "pH की परिभाषा (0 से 14 पैमाना)",
      "label_en": "Definition of pH (0 to 14 scale)"
    },
    {
      "latex": "2NaCl + 2H_2O \\xrightarrow{\\text{Electricity}} 2NaOH + Cl_2 + H_2",
      "label_hi": "क्लोर-क्षार प्रक्रिया समीकरण",
      "label_en": "Chlor-Alkali Process Equation"
    },
    {
      "latex": "Ca(OH)_2 + Cl_2 \\rightarrow CaOCl_2 + H_2O",
      "label_hi": "विरंजक चूर्ण (Bleaching Powder) निर्माण",
      "label_en": "Preparation of Bleaching Powder"
    },
    {
      "latex": "Na_2CO_3 + 10H_2O \\rightarrow Na_2CO_3 \\cdot 10H_2O",
      "label_hi": "धोने का सोडा (Washing Soda)",
      "label_en": "Washing Soda (Recrystallisation)"
    },
    {
      "latex": "CaSO_4 \\cdot \\frac{1}{2}H_2O + 1\\frac{1}{2}H_2O \\rightarrow CaSO_4 \\cdot 2H_2O",
      "label_hi": "प्लास्टर ऑफ पेरिस का जिप्सम में जमना",
      "label_en": "Setting of Plaster of Paris into Gypsum"
    }
  ],
  "key_dates_or_facts": [
    {
      "tag": "pH 5.5 / 5.6",
      "fact_hi": "दंत क्षय pH < 5.5 पर शुरू होता है; अम्लीय वर्षा का pH < 5.6 होता है।",
      "fact_en": "Tooth decay starts below pH 5.5; acid rain has pH below 5.6."
    },
    {
      "tag": "373 K",
      "fact_hi": "जिप्सम को 373 K (100°C) पर गर्म कर प्लास्टर ऑफ पेरिस (CaSO₄·½H₂O) बनाते हैं।",
      "fact_en": "Heating gypsum at 373 K (100°C) yields Plaster of Paris (CaSO₄·½H₂O)."
    },
    {
      "tag": "Natural Acids",
      "fact_hi": "इमली=टार्टरिक, टमाटर=ऑक्सैलिक, दही=लैक्टिक, सिरका=ऐसीटिक, चींटी=मेथेनॉइक अम्ल।",
      "fact_en": "Tamarind=Tartaric, Tomato=Oxalic, Curd=Lactic, Vinegar=Acetic, Ant=Methanoic acid."
    },
    {
      "tag": "Blood pH",
      "fact_hi": "मानव रक्त का pH 7.4 और जठर रस का pH लगभग 1.2 होता है।",
      "fact_en": "Human blood pH is 7.4 and gastric juice pH is about 1.2."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "बेकिंग सोडा (NaHCO₃) और धोने के सोडा (Na₂CO₃·10H₂O) के सूत्र आपस में बदल देना।",
      "mistake_en": "Swapping formulas of baking soda (NaHCO₃) and washing soda (Na₂CO₃·10H₂O).",
      "fix_hi": "याद रखें: खाने वाले में H (हाइड्रोजनकार्बोनेट) है; धोने वाले में 10 पानी के अणु (10H₂O) हैं।",
      "fix_en": "Baking soda has H (hydrogencarbonate); washing soda has 10H₂O for washing."
    },
    {
      "mistake_hi": "लिटमस परिवर्तन उल्टा याद रखना।",
      "mistake_en": "Reversing litmus colour change.",
      "fix_hi": "ट्रिक \"अनिल\": अ (अम्ल) → नि (नीला) → ल (लाल)। क्षारक इसका ठीक उल्टा (लाल → नीला)!",
      "fix_en": "Mnemonic \"AB-R\" (Acid turns Blue to Red) and \"BR-B\" (Base turns Red to Blue)."
    },
    {
      "mistake_hi": "जिप्सम और POP के जल अणुओं में भ्रम।",
      "mistake_en": "Confusing water molecules of gypsum and POP.",
      "fix_hi": "जिप्सम में 2H₂O (पूरा), POP में ½H₂O (आधा — अर्धहाइड्रेट)।",
      "fix_en": "Gypsum has 2H₂O (dihydrate); POP has ½H₂O (hemihydrate)."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "विरंजक चूर्ण, बेकिंग/वाशिंग सोडा व POP के सूत्र व उपयोग",
      "topic_en": "Formulas & Uses of 4 Industrial Salts",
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
      "topic_hi": "pH स्केल व दैनिक जीवन में pH (दंत क्षय, मिट्टी, अम्लीय वर्षा)",
      "topic_en": "pH Scale & Everyday Applications",
      "years": [
        "2020",
        "2022",
        "2023",
        "2025"
      ],
      "expected_marks": 2
    },
    {
      "topic_hi": "प्राकृतिक अम्ल एवं सूचक (लिटमस, हल्दी, फीनॉलफ्थेलिन)",
      "topic_en": "Natural Acids & Indicators",
      "years": [
        "2020",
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
  'bseb-10-sci-ch2',
  3,
  'विद्यार्थी प्राकृतिक व संश्लेषित सूचकों से अम्ल-क्षारक की पहचान करेंगे, pH स्केल को दैनिक जीवन से जोड़ेंगे और NaCl से बनने वाले चारों औद्योगिक लवणों व POP के समीकरण लिख सकेंगे।',
  'Students will test acids/bases using indicators, apply pH to daily life, and write preparation equations and uses for all major salts and POP.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "पीरियड 1: हल्दी-साबुन प्रदर्शन, सूचक तालिका व अम्ल अभिक्रियाएँ",
    "phase_en": "Period 1: Turmeric-Soap Demo, Indicators & Acid Reactions",
    "teacher_action_hi": "सफेद कागज पर हल्दी लगाकर साबुन के पानी से लाल-भूरा रंग और नींबू से पुनः पीला रंग दिखाएँ। श्यामपट्ट पर \"अनिल\" ट्रिक, H₂ पॉप टेस्ट और CO₂ दूधिया टेस्ट के समीकरण समझाएँ।",
    "teacher_action_en": "Demonstrate turmeric paper turning reddish-brown with soap water and back to yellow with lemon juice. Teach litmus rules, H₂ pop test, and CO₂ limewater test on the board.",
    "student_check_hi": "मौखिक जाँच: \"इमली, टमाटर और चींटी के डंक में कौन-कौन से अम्ल होते हैं?\"",
    "student_check_en": "Cold-call check: \"Name the acids in tamarind, tomato, and ant sting.\""
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "पीरियड 2: pH स्केल व दैनिक जीवन में pH के 5 अनुप्रयोग",
    "phase_en": "Period 2: pH Scale & 5 Everyday Applications",
    "teacher_action_hi": "श्यामपट्ट पर 0 से 14 तक रंगीन पट्टी (या खंड) बनाकर जठर रस, नींबू, शुद्ध जल, रक्त, मिल्क ऑफ मैग्नीशिया व NaOH अंकित करें। दंत क्षय (5.5) और अम्लीय वर्षा (5.6) की कहानी सुनाएँ।",
    "teacher_action_en": "Draw the 0–14 pH bar on the board marking gastric juice, lemon, water, blood, milk of magnesia, and NaOH. Explain tooth decay (5.5), acid rain (5.6), and soil liming.",
    "student_check_hi": "त्वरित जाँच: \"यदि दो विलयनों का pH 2 और 5 है, तो अधिक अम्लीय कौन है?\"",
    "student_check_en": "Quick check: \"Between solutions of pH 2 and pH 5, which is more acidic?\""
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "पीरियड 3: क्लोर-क्षार प्रक्रिया, 4 लवण व प्लास्टर ऑफ पेरिस",
    "phase_en": "Period 3: Chlor-Alkali, 4 Salts & Plaster of Paris",
    "teacher_action_hi": "NaCl से शुरू कर फ्लोचार्ट द्वारा NaOH, विरंजक चूर्ण, बेकिंग सोडा, धोने का सोडा और जिप्सम से POP (373 K) के सूत्र व उपयोग एक तालिका में बनवाएँ।",
    "teacher_action_en": "Build a flowchart from NaCl to NaOH, bleaching powder, baking soda, washing soda, and gypsum-to-POP (373 K) with equations and uses.",
    "student_check_hi": "अंतिम जाँच: \"POP को नमी से बचाकर क्यों रखा जाता है?\"",
    "student_check_en": "Exit check: \"Why must POP be stored in a moisture-proof container?\""
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "अम्ल-क्षारक पहचान व pH मान",
    "heading_en": "Acid-Base Tests & Key pH Values",
    "points_hi": [
      "अम्ल: नीला लिटमस → लाल, H⁺ आयन, pH < 7",
      "क्षारक: लाल लिटमस → नीला, OH⁻ आयन, pH > 7",
      "जठर रस = 1.2 · नींबू = 2.2 · शुद्ध जल = 7.0 · रक्त = 7.4 · NaOH = 14"
    ],
    "points_en": [
      "Acid: Blue litmus → Red, H⁺ ions, pH < 7",
      "Base: Red litmus → Blue, OH⁻ ions, pH > 7",
      "Gastric = 1.2 · Lemon = 2.2 · Water = 7.0 · Blood = 7.4 · NaOH = 14"
    ]
  },
  {
    "heading_hi": "5 प्रमुख यौगिक सूत्र बॉक्स",
    "heading_en": "5 Essential Compounds Box",
    "points_hi": [
      "विरंजक चूर्ण = CaOCl₂",
      "बेकिंग सोडा = NaHCO₃ (बेकिंग पाउडर = NaHCO₃ + टार्टरिक अम्ल)",
      "धोने का सोडा = Na₂CO₃·10H₂O",
      "प्लास्टर ऑफ पेरिस = CaSO₄·½H₂O · जिप्सम = CaSO₄·2H₂O"
    ],
    "points_en": [
      "Bleaching powder = CaOCl₂",
      "Baking soda = NaHCO₃ (Baking powder = NaHCO₃ + tartaric acid)",
      "Washing soda = Na₂CO₃·10H₂O",
      "Plaster of Paris = CaSO₄·½H₂O · Gypsum = CaSO₄·2H₂O"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "शून्य-लागत \"हल्दी जासूस पट्टी\" प्रयोग",
    "title_en": "Zero-Cost \"Turmeric Detective Strip\" Demo",
    "materials_hi": "चुटकी भर हल्दी, सफेद कागज की पट्टियाँ, नींबू का रस, साबुन का पानी, खाने का सोडा।",
    "materials_en": "Pinch of turmeric, white paper strips, lemon juice, soap water, baking soda.",
    "steps_hi": "कागज पर हल्दी का लेप सुखाकर पट्टियाँ काटें। छात्र साबुन व सोडे की बूँद से लाल-भूरा रंग और नींबू की बूँद से पुनः पीला रंग प्रत्यक्ष देखें और प्रेक्षण कॉपी में लिखें।",
    "steps_en": "Coat strips with turmeric paste and dry. Students test soap/baking soda (turns reddish-brown) and neutralise back to yellow with lemon juice, recording observations."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "6 प्राकृतिक अम्लों के स्रोत और 5 प्रमुख लवणों (विरंजक चूर्ण, बेकिंग सोडा, वाशिंग सोडा, जिप्सम, POP) के सूत्र सारणीबद्ध करें।",
    "task_en": "Tabulate 6 natural acids with sources and formulas of 5 key salts (bleaching powder, baking soda, washing soda, gypsum, POP)."
  },
  {
    "level": "BOARD",
    "task_hi": "क्लोर-क्षार प्रक्रिया का समीकरण लिखें और बताएँ कि अम्ल को जल में क्यों मिलाते हैं, जल को अम्ल में क्यों नहीं?",
    "task_en": "Write the Chlor-Alkali equation and explain why acid is added to water rather than water to acid."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "यदि किसी खेत की मिट्टी का pH 4.8 है तो उसमें कौन-सी रासायनिक वस्तु मिलानी होगी और क्यों? रासायनिक सिद्धांत सहित लिखें।",
    "task_en": "If farm soil has pH 4.8, what chemical should a farmer add and why? Explain with chemical reasoning."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र मानते हैं कि जिस यौगिक के सूत्र में H हो वह अम्ल है (जैसे ग्लूकोज C₆H₁₂O₆)।",
    "misconception_en": "Students think any hydrogen-containing compound (like glucose) is an acid.",
    "correction_hi": "केवल वे यौगिक अम्ल हैं जो जल में घुलकर मुक्त H⁺ आयन देते हैं; ग्लूकोज व अल्कोहल आयनित नहीं होते।",
    "correction_en": "Only compounds releasing free H⁺ ions in water are acids; glucose and alcohol do not ionise."
  },
  {
    "misconception_hi": "छात्र समझते हैं कि अधिक pH का अर्थ अधिक प्रबल अम्ल है।",
    "misconception_en": "Students confuse higher pH with stronger acidity.",
    "correction_hi": "pH जितना कम (0 के करीब), H⁺ आयन उतने अधिक और अम्ल उतना ही प्रबल होता है!",
    "correction_en": "The lower the pH (closer to 0), the higher the H⁺ concentration and stronger the acid!"
  },
  {
    "misconception_hi": "छात्र बेकिंग सोडा और बेकिंग पाउडर को एक ही समझते हैं।",
    "misconception_en": "Students treat baking soda and baking powder as identical.",
    "correction_hi": "बेकिंग पाउडर में NaHCO₃ के साथ टार्टरिक अम्ल मिला होता है जो गर्म करने पर बने कड़वे Na₂CO₃ को उदासीन करता है।",
    "correction_en": "Baking powder mixes NaHCO₃ with tartaric acid to neutralise bitter Na₂CO₃ formed on heating."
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
    '10000022-0002-4000-8000-000000000001', 'bseb-10-sci', 'bseb-10-sci-ch2', 'Natural Acids Source', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2024',
    '6 प्रमुख प्राकृतिक अम्लों और उनके स्रोतों को एक फ्लैशकार्ड में याद करें।',
    'Memorise the 6 major natural acids and their sources in one flashcard.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "सिरका, नींबू, इमली, टमाटर, दही और चींटी के डंक में कौन-से अम्ल होते हैं?",
  "front_en": "Which acids are present in vinegar, lemon, tamarind, tomato, curd, and ant sting?",
  "back_hi": "सिरका = ऐसीटिक · नींबू = सिट्रिक · इमली = टार्टरिक · टमाटर = ऑक्सैलिक · दही = लैक्टिक · चींटी = मेथेनॉइक अम्ल",
  "back_en": "Vinegar = Acetic · Lemon = Citric · Tamarind = Tartaric · Tomato = Oxalic · Curd = Lactic · Ant = Methanoic acid",
  "pronunciation_hi": "ऐसीटिक, सिट्रिक, टार्टरिक, ऑक्सैलिक, लैक्टिक, मेथेनॉइक",
  "mnemonic_hi": "इमली-टा (टार्टरिक), टमाटर-ऑ (ऑक्सैलिक), दही-लै (लैक्टिक), चींटी-मे (मेथेनॉइक)।",
  "mnemonic_en": "V-A, L-C, Ta-Ta (Tamarind-Tartaric), To-O, C-L, A-M."
}$json$::jsonb,
    true
  ),
  (
    '10000022-0002-4000-8000-000000000002', 'bseb-10-sci', 'bseb-10-sci-ch2', 'POP vs Gypsum', 'PRACTICE', 'FLASHCARD', 'BOARD', 'BSEB 2025',
    'प्लास्टर ऑफ पेरिस (POP) और जिप्सम के सूत्र तथा रूपांतरण ताप याद करें।',
    'Recall formulas and conversion temperature of Plaster of Paris (POP) and Gypsum.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "प्लास्टर ऑफ पेरिस (POP) और जिप्सम के सूत्र क्या हैं तथा POP कैसे बनता है?",
  "front_en": "What are the formulas of POP and Gypsum, and how is POP made?",
  "back_hi": "POP = CaSO₄·½H₂O · जिप्सम = CaSO₄·2H₂O। जिप्सम को 373 K (100°C) पर गर्म करने से POP बनता है।",
  "back_en": "POP = CaSO₄·½H₂O · Gypsum = CaSO₄·2H₂O. Heating gypsum at 373 K (100°C) yields POP.",
  "pronunciation_hi": "कैल्सियम सल्फेट हेमीहाइड्रेट (POP) और डाइहाइड्रेट (जिप्सम)",
  "mnemonic_hi": "POP = आधा पानी (½H₂O); जिप्सम = दो पानी (2H₂O); ताप = 373 K।",
  "mnemonic_en": "POP = Half water (½H₂O); Gypsum = Double water (2H₂O); Temp = 373 K.",
  "formula_latex": "CaSO_4 \\cdot 2H_2O \\xrightarrow{373\\text{ K}} CaSO_4 \\cdot \\frac{1}{2}H_2O + 1\\frac{1}{2}H_2O"
}$json$::jsonb,
    true
  ),
  (
    '10000022-0002-4000-8000-000000000003', 'bseb-10-sci', 'bseb-10-sci-ch2', 'Salts and Formulas', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2023',
    'निम्नलिखित प्रमुख लवणों को उनके सही रासायनिक सूत्र से मिलाएँ:',
    'Match each important salt with its exact chemical formula:',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "सामान्य नाम को सही रासायनिक सूत्र से जोड़ें",
  "instruction_en": "Match each common name with its chemical formula",
  "pairs": [
    {
      "id": "p1",
      "left_hi": "विरंजक चूर्ण (Bleaching Powder)",
      "left_en": "Bleaching Powder",
      "right_hi": "CaOCl₂",
      "right_en": "CaOCl₂"
    },
    {
      "id": "p2",
      "left_hi": "बेकिंग सोडा (Baking Soda)",
      "left_en": "Baking Soda",
      "right_hi": "NaHCO₃",
      "right_en": "NaHCO₃"
    },
    {
      "id": "p3",
      "left_hi": "धोने का सोडा (Washing Soda)",
      "left_en": "Washing Soda",
      "right_hi": "Na₂CO₃·10H₂O",
      "right_en": "Na₂CO₃·10H₂O"
    },
    {
      "id": "p4",
      "left_hi": "प्लास्टर ऑफ पेरिस (POP)",
      "left_en": "Plaster of Paris (POP)",
      "right_hi": "CaSO₄·½H₂O",
      "right_en": "CaSO₄·½H₂O"
    },
    {
      "id": "p5",
      "left_hi": "नीला थोथा (Blue Vitriol)",
      "left_en": "Blue Vitriol",
      "right_hi": "CuSO₄·5H₂O",
      "right_en": "CuSO₄·5H₂O"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000022-0002-4000-8000-000000000004', 'bseb-10-sci', 'bseb-10-sci-ch2', 'pH Scale Zones', 'PRACTICE', 'DIAGRAM_LABEL', 'FOUNDATION', 'BSEB 2022',
    'pH स्केल के चित्र में अंकित क्षेत्रों (1), (2), (3) और (4) की सही प्रकृति पहचानें:',
    'Identify the nature of the four marked zones (1), (2), (3), and (4) on the pH scale:',
    NULL, NULL,
    '7 उदासीन है; बाईं ओर अम्लीय और दाईं ओर क्षारीय क्षेत्र हैं।', '7 is neutral; left side is acidic and right side is basic.',
    '(1) प्रबल अम्ल (pH 1–2), (2) उदासीन (pH 7, शुद्ध जल), (3) दुर्बल क्षारक (pH 9–10), (4) प्रबल क्षारक (pH 13–14)।', '(1) Strong acid (pH 1–2), (2) Neutral (pH 7, pure water), (3) Weak base (pH 9–10), (4) Strong base (pH 13–14).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "DIAGRAM_LABEL",
  "instruction_hi": "pH पट्टी के चारों बिंदुओं (1–4) के सही नाम चुनें",
  "instruction_en": "Pick the correct label for each marked pH zone (1–4)",
  "diagram": {
    "type": "SVG_DIAGRAM",
    "title_hi": "pH स्केल क्षेत्र पहचानें",
    "title_en": "Identify Zones on the pH Scale",
    "caption_hi": "0 से 14 के बीच चार विशिष्ट pH बिंदु अंकित हैं।",
    "caption_en": "Four key pH positions from 0 to 14 are pinned.",
    "viewBox": "0 0 560 180",
    "elements": [
      {
        "kind": "rect",
        "x": 30,
        "y": 70,
        "width": 110,
        "height": 36,
        "rx": 4,
        "fill": "#DC2626"
      },
      {
        "kind": "rect",
        "x": 140,
        "y": 70,
        "width": 110,
        "height": 36,
        "fill": "#F59E0B"
      },
      {
        "kind": "rect",
        "x": 250,
        "y": 70,
        "width": 60,
        "height": 36,
        "fill": "#10B981"
      },
      {
        "kind": "rect",
        "x": 310,
        "y": 70,
        "width": 110,
        "height": 36,
        "fill": "#3B82F6"
      },
      {
        "kind": "rect",
        "x": 420,
        "y": 70,
        "width": 110,
        "height": 36,
        "rx": 4,
        "fill": "#7C3AED"
      },
      {
        "kind": "label",
        "x": 35,
        "y": 126,
        "text_hi": "pH 0",
        "text_en": "pH 0",
        "fill": "#991B1B",
        "fontSize": 12,
        "anchor": "start",
        "bold": true
      },
      {
        "kind": "label",
        "x": 280,
        "y": 126,
        "text_hi": "pH 7",
        "text_en": "pH 7",
        "fill": "#047857",
        "fontSize": 12,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "label",
        "x": 525,
        "y": 126,
        "text_hi": "pH 14",
        "text_en": "pH 14",
        "fill": "#5B21B6",
        "fontSize": 12,
        "anchor": "end",
        "bold": true
      },
      {
        "kind": "circle",
        "cx": 80,
        "cy": 88,
        "r": 9,
        "fill": "#FFFFFF",
        "stroke": "#991B1B",
        "strokeWidth": 2
      },
      {
        "kind": "circle",
        "cx": 280,
        "cy": 88,
        "r": 9,
        "fill": "#FFFFFF",
        "stroke": "#047857",
        "strokeWidth": 2
      },
      {
        "kind": "circle",
        "cx": 365,
        "cy": 88,
        "r": 9,
        "fill": "#FFFFFF",
        "stroke": "#1D4ED8",
        "strokeWidth": 2
      },
      {
        "kind": "circle",
        "cx": 475,
        "cy": 88,
        "r": 9,
        "fill": "#FFFFFF",
        "stroke": "#5B21B6",
        "strokeWidth": 2
      },
      {
        "kind": "label",
        "x": 80,
        "y": 54,
        "text_hi": "(1)",
        "text_en": "(1)",
        "fill": "#991B1B",
        "fontSize": 13,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "label",
        "x": 280,
        "y": 54,
        "text_hi": "(2)",
        "text_en": "(2)",
        "fill": "#047857",
        "fontSize": 13,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "label",
        "x": 365,
        "y": 54,
        "text_hi": "(3)",
        "text_en": "(3)",
        "fill": "#1D4ED8",
        "fontSize": 13,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "label",
        "x": 475,
        "y": 54,
        "text_hi": "(4)",
        "text_en": "(4)",
        "fill": "#5B21B6",
        "fontSize": 13,
        "anchor": "middle",
        "bold": true
      }
    ]
  },
  "hotspots": [
    {
      "id": "h1",
      "x": 80,
      "y": 88,
      "label_code": "1",
      "answer_hi": "प्रबल अम्ल (pH 1–2)",
      "answer_en": "Strong Acid (pH 1–2)",
      "options_hi": [
        "प्रबल अम्ल (pH 1–2)",
        "उदासीन (pH 7)",
        "दुर्बल क्षारक (pH 9–10)",
        "प्रबल क्षारक (pH 13–14)"
      ],
      "options_en": [
        "Strong Acid (pH 1–2)",
        "Neutral (pH 7)",
        "Weak Base (pH 9–10)",
        "Strong Base (pH 13–14)"
      ]
    },
    {
      "id": "h2",
      "x": 280,
      "y": 88,
      "label_code": "2",
      "answer_hi": "उदासीन (pH 7)",
      "answer_en": "Neutral (pH 7)",
      "options_hi": [
        "प्रबल अम्ल (pH 1–2)",
        "उदासीन (pH 7)",
        "दुर्बल क्षारक (pH 9–10)",
        "प्रबल क्षारक (pH 13–14)"
      ],
      "options_en": [
        "Strong Acid (pH 1–2)",
        "Neutral (pH 7)",
        "Weak Base (pH 9–10)",
        "Strong Base (pH 13–14)"
      ]
    },
    {
      "id": "h3",
      "x": 365,
      "y": 88,
      "label_code": "3",
      "answer_hi": "दुर्बल क्षारक (pH 9–10)",
      "answer_en": "Weak Base (pH 9–10)",
      "options_hi": [
        "प्रबल अम्ल (pH 1–2)",
        "उदासीन (pH 7)",
        "दुर्बल क्षारक (pH 9–10)",
        "प्रबल क्षारक (pH 13–14)"
      ],
      "options_en": [
        "Strong Acid (pH 1–2)",
        "Neutral (pH 7)",
        "Weak Base (pH 9–10)",
        "Strong Base (pH 13–14)"
      ]
    },
    {
      "id": "h4",
      "x": 475,
      "y": 88,
      "label_code": "4",
      "answer_hi": "प्रबल क्षारक (pH 13–14)",
      "answer_en": "Strong Base (pH 13–14)",
      "options_hi": [
        "प्रबल अम्ल (pH 1–2)",
        "उदासीन (pH 7)",
        "दुर्बल क्षारक (pH 9–10)",
        "प्रबल क्षारक (pH 13–14)"
      ],
      "options_en": [
        "Strong Acid (pH 1–2)",
        "Neutral (pH 7)",
        "Weak Base (pH 9–10)",
        "Strong Base (pH 13–14)"
      ]
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000022-0002-4000-8000-000000000005', 'bseb-10-sci', 'bseb-10-sci-ch2', 'Bleaching Powder Equation', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB 2024',
    'विरंजक चूर्ण के निर्माण का सही रासायनिक समीकरण क्रमबद्ध करें:',
    'Arrange the tokens to form the preparation equation of Bleaching Powder:',
    NULL, NULL,
    'शुष्क बुझा चूना Ca(OH)₂ पर क्लोरीन गैस (Cl₂) प्रवाहित की जाती है।', 'Chlorine gas (Cl₂) is passed over dry slaked lime Ca(OH)₂.',
    'Ca(OH)₂ + Cl₂ → CaOCl₂ + H₂O (विरंजक चूर्ण और जल)।', 'Ca(OH)₂ + Cl₂ → CaOCl₂ + H₂O (Bleaching powder and water).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "विरंजक चूर्ण बनाने का समीकरण सजाएँ",
  "prompt_en": "Build the Bleaching Powder equation",
  "grammar_formula": "Dry Slaked Lime + Chlorine → Bleaching Powder + Water",
  "tokens": [
    "Ca(OH)₂",
    "+",
    "Cl₂",
    "→",
    "CaOCl₂",
    "+",
    "H₂O"
  ],
  "distractors": [
    "CaCO₃",
    "HCl",
    "CO₂"
  ],
  "correct_sentence": "Ca(OH)₂ + Cl₂ → CaOCl₂ + H₂O",
  "pronunciation_hi": "सी-ए-ओ-एच होल ट्वाइस प्लस सी-एल-टू गिव्स सी-ए-ओ-सी-एल-टू प्लस एच-टू-ओ"
}$json$::jsonb,
    true
  ),
  (
    '10000022-0002-4000-8000-000000000006', 'bseb-10-sci', 'bseb-10-sci-ch2', 'Acidic Soil Neutralisation', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2023',
    'नालंदा के एक किसान के खेत की मिट्टी का pH 5.2 पाया गया। अच्छी फसल के लिए वह खेत में क्या मिलाए?',
    'A Nalanda farmer’s field soil tests at pH 5.2. What should he mix into the soil for a healthy crop?',
    NULL, NULL,
    'pH 5.2 अम्लीय है; इसे उदासीन करने के लिए किसी क्षारीय पदार्थ की आवश्यकता है।', 'pH 5.2 is acidic; it needs a basic substance to neutralise excess acidity.',
    'बिना बुझा चूना (CaO) या बुझा चूना Ca(OH)₂ क्षारीय होता है जो मिट्टी की अतिरिक्त अम्लीयता को उदासीन कर pH को 7 के पास लाता है।', 'Quicklime (CaO) or slaked lime Ca(OH)₂ is basic and neutralises excess soil acidity back towards pH 7.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "PROMPT_BUILDER",
  "scene_title_hi": "बिहार मृदा स्वास्थ्य परीक्षण लैब",
  "scene_title_en": "Bihar Soil Health Testing Lab",
  "prompt_hi": "मृदा जाँच रिपोर्ट में खेत की मिट्टी का pH 5.2 (अधिक अम्लीय) आया है। किसान को कौन-सा उपचार चुनना चाहिए?",
  "prompt_en": "The soil test report shows pH 5.2 (too acidic). Which soil treatment should the farmer choose?",
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "तनु सल्फ्यूरिक अम्ल (H₂SO₄) का छिड़काव",
      "label_en": "Spray dilute sulphuric acid (H₂SO₄)"
    },
    {
      "id": "c2",
      "icon": "Sparkles",
      "label_hi": "बिना बुझा चूना (CaO) या बुझा हुआ चूना Ca(OH)₂ मिलाना",
      "label_en": "Mix quicklime (CaO) or slaked lime Ca(OH)₂"
    },
    {
      "id": "c3",
      "icon": "Search",
      "label_hi": "साधारण नमक (NaCl) की बोरी डालना",
      "label_en": "Add bags of common salt (NaCl)"
    },
    {
      "id": "c4",
      "icon": "PenTool",
      "label_hi": "सिरका (ऐसीटिक अम्ल) का घोल डालना",
      "label_en": "Pour vinegar (acetic acid) solution"
    }
  ],
  "correct_choice_id": "c2"
}$json$::jsonb,
    true
  ),
  (
    '10000022-0002-4000-8000-000000000007', 'bseb-10-sci', 'bseb-10-sci-ch2', 'Bleaching Powder Formula', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2025',
    'विरंजक चूर्ण (Bleaching Powder) का रासायनिक सूत्र क्या है?',
    'What is the chemical formula of Bleaching Powder?',
    $json$[{"key":"A","text_hi":"CaOCl₂","text_en":"CaOCl₂"},{"key":"B","text_hi":"CaCl₂","text_en":"CaCl₂"},{"key":"C","text_hi":"Ca(OH)₂","text_en":"Ca(OH)₂"},{"key":"D","text_hi":"CaCO₃","text_en":"CaCO₃"}]$json$::jsonb, 'A',
    'इसका रासायनिक नाम कैल्सियम ऑक्सीक्लोराइड है।', 'Its chemical name is calcium oxychloride.',
    'विरंजक चूर्ण कैल्सियम ऑक्सीक्लोराइड (CaOCl₂) है जो Ca(OH)₂ पर Cl₂ की क्रिया से बनता है।', 'Bleaching powder is calcium oxychloride (CaOCl₂), formed by passing Cl₂ over Ca(OH)₂.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0002-4000-8000-000000000008', 'bseb-10-sci', 'bseb-10-sci-ch2', 'Acid Rain pH', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2022',
    'अम्लीय वर्षा (Acid Rain) के जल का pH मान कितना होता है?',
    'Rainwater is called acid rain when its pH falls:',
    $json$[{"key":"A","text_hi":"7.0 के बराबर","text_en":"Equal to 7.0"},{"key":"B","text_hi":"5.6 से कम","text_en":"Less than 5.6"},{"key":"C","text_hi":"7.4 से अधिक","text_en":"Greater than 7.4"},{"key":"D","text_hi":"8.5 के बराबर","text_en":"Equal to 8.5"}]$json$::jsonb, 'B',
    'यह मान 5 और 6 के ठीक बीच से कम होता है।', 'It lies just below the midpoint between 5 and 6.',
    'जब वर्षा जल का pH 5.6 से कम हो जाता है तो वह अम्लीय वर्षा कहलाती है।', 'When the pH of rainwater drops below 5.6, it is termed acid rain.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0002-4000-8000-000000000009', 'bseb-10-sci', 'bseb-10-sci-ch2', 'Ant Sting Acid', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'चींटी के डंक और नेटल के डंक में कौन-सा अम्ल पाया जाता है?',
    'Which acid is present in an ant sting and nettle sting?',
    $json$[{"key":"A","text_hi":"सिट्रिक अम्ल","text_en":"Citric acid"},{"key":"B","text_hi":"ऑक्सैलिक अम्ल","text_en":"Oxalic acid"},{"key":"C","text_hi":"मेथेनॉइक अम्ल","text_en":"Methanoic acid"},{"key":"D","text_hi":"लैक्टिक अम्ल","text_en":"Lactic acid"}]$json$::jsonb, 'C',
    'इसे सामान्य भाषा में फॉर्मिक अम्ल (HCOOH) भी कहते हैं।', 'It is also commonly known as formic acid (HCOOH).',
    'चींटी व नेटल के डंक में मेथेनॉइक अम्ल (HCOOH) होता है जिससे जलन व दर्द होता है।', 'Ant and nettle stings inject methanoic acid (HCOOH), causing burning pain.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0002-4000-8000-000000000010', 'bseb-10-sci', 'bseb-10-sci-ch2', 'POP Formula', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    'प्लास्टर ऑफ पेरिस (POP) का सही रासायनिक सूत्र कौन-सा है?',
    'Which is the correct chemical formula of Plaster of Paris (POP)?',
    $json$[{"key":"A","text_hi":"CaSO₄·2H₂O","text_en":"CaSO₄·2H₂O"},{"key":"B","text_hi":"CaSO₄·5H₂O","text_en":"CaSO₄·5H₂O"},{"key":"C","text_hi":"CaSO₄·H₂O","text_en":"CaSO₄·H₂O"},{"key":"D","text_hi":"CaSO₄·½H₂O","text_en":"CaSO₄·½H₂O"}]$json$::jsonb, 'D',
    'यह कैल्सियम सल्फेट का अर्धहाइड्रेट (हेमीहाइड्रेट) है।', 'It is calcium sulphate hemihydrate (half water molecule).',
    'प्लास्टर ऑफ पेरिस का सूत्र CaSO₄·½H₂O है जबकि CaSO₄·2H₂O जिप्सम है।', 'Plaster of Paris is CaSO₄·½H₂O, whereas CaSO₄·2H₂O is gypsum.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0002-4000-8000-000000000011', 'bseb-10-sci', 'bseb-10-sci-ch2', 'Litmus Red to Blue', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2021',
    'कोई विलयन लाल लिटमस को नीला कर देता है, इसका pH संभवतः क्या होगा?',
    'A solution turns red litmus blue; its pH is likely to be:',
    $json$[{"key":"A","text_hi":"10","text_en":"10"},{"key":"B","text_hi":"1","text_en":"1"},{"key":"C","text_hi":"4","text_en":"4"},{"key":"D","text_hi":"5","text_en":"5"}]$json$::jsonb, 'A',
    'लाल को नीला करने वाला विलयन क्षारीय होता है (pH > 7)।', 'A solution turning red litmus blue is basic (pH > 7).',
    'क्षारीय विलयनों का pH मान 7 से अधिक होता है, अतः दिए गए मानों में 10 सही है।', 'Basic solutions have pH greater than 7, so 10 is the only basic value.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0002-4000-8000-000000000012', 'bseb-10-sci', 'bseb-10-sci-ch2', 'Washing Soda Formula', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2023',
    'धोने के सोडा (Washing Soda) के एक सूत्र इकाई में क्रिस्टलन जल के कितने अणु होते हैं?',
    'How many molecules of water of crystallisation are present in one formula unit of Washing Soda?',
    $json$[{"key":"A","text_hi":"5","text_en":"5"},{"key":"B","text_hi":"10","text_en":"10"},{"key":"C","text_hi":"7","text_en":"7"},{"key":"D","text_hi":"2","text_en":"2"}]$json$::jsonb, 'B',
    'इसका नाम सोडियम कार्बोनेट डेकाहाइड्रेट है।', 'Its chemical name is sodium carbonate decahydrate.',
    'धोने का सोडा Na₂CO₃·10H₂O है, जिसमें 10 जल अणु होते हैं।', 'Washing soda is Na₂CO₃·10H₂O, containing 10 water molecules.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0002-4000-8000-000000000013', 'bseb-10-sci', 'bseb-10-sci-ch2', 'Antacid Remedy', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2020',
    'अपच (अम्लीयता) का उपचार करने के लिए निम्न में से किस औषधि का उपयोग होता है?',
    'Which type of medicine is used for treating indigestion (acidity)?',
    $json$[{"key":"A","text_hi":"प्रतिजैविक (Antibiotic)","text_en":"Antibiotic"},{"key":"B","text_hi":"पीड़ाहारी (Analgesic)","text_en":"Analgesic"},{"key":"C","text_hi":"एंटासिड (Antacid)","text_en":"Antacid"},{"key":"D","text_hi":"रोगाणुरोधी (Antiseptic)","text_en":"Antiseptic"}]$json$::jsonb, 'C',
    'यह पेट के अतिरिक्त HCl को उदासीन करने वाला दुर्बल क्षारक है।', 'It is a mild base that neutralises excess stomach HCl.',
    'एंटासिड (जैसे मिल्क ऑफ मैग्नीशिया Mg(OH)₂) पेट के अतिरिक्त अम्ल को उदासीन कर राहत देता है।', 'Antacids (like Milk of Magnesia Mg(OH)₂) neutralise excess stomach acid.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0002-4000-8000-000000000014', 'bseb-10-sci', 'bseb-10-sci-ch2', 'Chlor-Alkali Products', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2025',
    'क्लोर-क्षार प्रक्रिया में एनोड (+) और कैथोड (−) पर क्रमशः कौन-सी गैसें मुक्त होती हैं?',
    'In the Chlor-Alkali process, which gases are released at the Anode (+) and Cathode (−) respectively?',
    $json$[{"key":"A","text_hi":"H₂ तथा O₂","text_en":"H₂ and O₂"},{"key":"B","text_hi":"O₂ तथा Cl₂","text_en":"O₂ and Cl₂"},{"key":"C","text_hi":"H₂ तथा Cl₂","text_en":"H₂ and Cl₂"},{"key":"D","text_hi":"Cl₂ तथा H₂","text_en":"Cl₂ and H₂"}]$json$::jsonb, 'D',
    'ऋणायन Cl⁻ धन इलेक्ट्रोड (एनोड) की ओर तथा धनायन H⁺ ऋण इलेक्ट्रोड (कैथोड) की ओर जाता है।', 'Negative Cl⁻ moves to positive Anode; positive H⁺ moves to negative Cathode.',
    'क्लोर-क्षार प्रक्रिया में एनोड (+) पर Cl₂ गैस, कैथोड (−) पर H₂ गैस, तथा कैथोड के पास NaOH विलयन बनता है।', 'Chlor-Alkali produces Cl₂ at the Anode (+), H₂ at the Cathode (−), and NaOH near the cathode.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0002-4000-8000-000000000015', 'bseb-10-sci', 'bseb-10-sci-ch2', 'Phenolphthalein Base Test', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2023',
    'क्षारीय विलयन में फीनॉलफ्थेलिन (Phenolphthalein) सूचक का रंग कैसा हो जाता है?',
    'What colour does Phenolphthalein indicator turn in a basic solution?',
    $json$[{"key":"A","text_hi":"गुलाबी (Pink)","text_en":"Pink"},{"key":"B","text_hi":"पीला (Yellow)","text_en":"Yellow"},{"key":"C","text_hi":"रंगहीन (Colourless)","text_en":"Colourless"},{"key":"D","text_hi":"नीला (Blue)","text_en":"Blue"}]$json$::jsonb, 'A',
    'अम्ल में यह रंगहीन रहता है और क्षार में चमकदार रंग देता है।', 'It is colourless in acid and gives a bright colour in base.',
    'फीनॉलफ्थेलिन अम्लीय विलयन में रंगहीन तथा क्षारीय विलयन में गुलाबी (Pink) हो जाता है।', 'Phenolphthalein remains colourless in acids and turns pink in basic solutions.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0002-4000-8000-000000000016', 'bseb-10-sci', 'bseb-10-sci-ch2', 'Tooth Decay pH', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2024',
    'मुँह का pH मान कितने से कम होने पर दाँतों का क्षय (Tooth Decay) प्रारंभ हो जाता है?',
    'Tooth decay starts when the pH of the mouth falls below:',
    $json$[{"key":"A","text_hi":"7.0","text_en":"7.0"},{"key":"B","text_hi":"5.5","text_en":"5.5"},{"key":"C","text_hi":"6.8","text_en":"6.8"},{"key":"D","text_hi":"8.2","text_en":"8.2"}]$json$::jsonb, 'B',
    'यह अम्लीय वर्षा की सीमा (5.6) से 0.1 कम है।', 'It is 0.1 below the acid rain threshold (5.6).',
    'मुँह का pH 5.5 से कम होते ही बैक्टीरिया द्वारा बना अम्ल इनेमल को संक्षारित करने लगता है।', 'Below pH 5.5, acids produced by mouth bacteria start corroding tooth enamel.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0002-4000-8000-000000000017', 'bseb-10-sci', 'bseb-10-sci-ch2', 'Tamarind Natural Acid', 'EXAM_ONLY', 'MCQ', 'FOUNDATION', 'BSEB 2022',
    'इमली (Tamarind) में मुख्य रूप से कौन-सा अम्ल पाया जाता है?',
    'Which acid is mainly found in tamarind?',
    $json$[{"key":"A","text_hi":"लैक्टिक अम्ल","text_en":"Lactic acid"},{"key":"B","text_hi":"ऑक्सैलिक अम्ल","text_en":"Oxalic acid"},{"key":"C","text_hi":"टार्टरिक अम्ल","text_en":"Tartaric acid"},{"key":"D","text_hi":"ऐसीटिक अम्ल","text_en":"Acetic acid"}]$json$::jsonb, 'C',
    'इसी अम्ल को बेकिंग सोडा में मिलाकर बेकिंग पाउडर बनाया जाता है।', 'This same acid is mixed with baking soda to make baking powder.',
    'इमली में टार्टरिक अम्ल पाया जाता है (टमाटर में ऑक्सैलिक, दही में लैक्टिक, सिरके में ऐसीटिक)।', 'Tamarind contains tartaric acid (tomato has oxalic, curd has lactic, vinegar has acetic).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0002-4000-8000-000000000018', 'bseb-10-sci', 'bseb-10-sci-ch2', 'Acidic Salt pH Trap', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2025',
    'निम्नलिखित में से किस लवण का जलीय विलयन अम्लीय ($pH < 7$) होगा?',
    'Which of the following salts forms an acidic aqueous solution ($pH < 7$)?',
    $json$[{"key":"A","text_hi":"NaCl","text_en":"NaCl"},{"key":"B","text_hi":"Na₂CO₃","text_en":"Na₂CO₃"},{"key":"C","text_hi":"CH₃COONa","text_en":"CH₃COONa"},{"key":"D","text_hi":"NH₄Cl","text_en":"NH₄Cl"}]$json$::jsonb, 'D',
    'प्रबल अम्ल (HCl) और दुर्बल क्षारक (NH₄OH) से बना लवण अम्लीय होता है।', 'A salt formed from a strong acid (HCl) and a weak base (NH₄OH) is acidic.',
    'अमोनियम क्लोराइड (NH₄Cl) प्रबल अम्ल HCl तथा दुर्बल क्षारक NH₄OH का लवण है, अतः इसका pH < 7 होता है।', 'Ammonium chloride (NH₄Cl) derives from strong acid HCl and weak base NH₄OH, so its pH is below 7.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0002-4000-8000-000000000019', 'bseb-10-sci', 'bseb-10-sci-ch2', 'Diluting Acid Safely', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2023',
    'अम्ल को तनुकृत करते समय यह क्यों अनुशंसित किया जाता है कि अम्ल को जल में मिलाना चाहिए, न कि जल को अम्ल में?',
    'While diluting an acid, why is it recommended that the acid should be added to water and not water to the acid?',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    'सांद्र अम्ल में जल मिलाने की प्रक्रिया अत्यधिक **ऊष्माक्षेपी (Exothermic)** होती है। यदि सांद्र अम्ल में जल डाला जाए, तो उत्पन्न अत्यधिक ऊष्मा के कारण मिश्रण उछलकर बाहर आ सकता है जिससे चेहरा व हाथ जल सकते हैं तथा अत्यधिक स्थानीय ताप से काँच का बर्तन टूट सकता है। इसके विपरीत, जल में धीरे-धीरे हिलाते हुए अम्ल डालने पर जल की अधिक मात्रा ऊष्मा को सुरक्षित रूप से अवशोषित कर लेती है।', 'The dilution of a concentrated acid is a highly **exothermic** process. If water is poured into concentrated acid, the sudden intense heat can cause the mixture to splash out causing severe acid burns and may crack the glass container. Conversely, adding acid slowly to water with stirring allows the large volume of water to absorb the heat safely.',
    $json$[{"cue_hi":"तनुकरण अत्यधिक ऊष्माक्षेपी प्रक्रिया है","cue_en":"Dilution is highly exothermic"},{"cue_hi":"उछलकर जलने व काँच टूटने से बचाव हेतु अम्ल को जल में धीरे-धीरे मिलाएँ","cue_en":"Add acid slowly to water to prevent splashing burns & glass breakage"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"तनुकरण के अत्यधिक ऊष्माक्षेपी होने तथा जल डालने के खतरे (उछलना/जलना/बर्तन टूटना) का उल्लेख","criterion_en":"Stating exothermic nature and hazards of pouring water into acid (splashing/burns/breakage)"},{"step_no":2,"marks":1,"criterion_hi":"जल में धीरे-धीरे हिलाते हुए अम्ल मिलाने से ऊष्मा के सुरक्षित अवशोषण की व्याख्या","criterion_en":"Explaining safe heat absorption when adding acid slowly to water with stirring"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0002-4000-8000-000000000020', 'bseb-10-sci', 'bseb-10-sci-ch2', 'Bleaching Powder & POP 5M', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2024',
    'विरंजक चूर्ण (Bleaching Powder) और प्लास्टर ऑफ पेरिस (POP) के रासायनिक नाम, सूत्र, बनाने की विधि के संतुलित समीकरण तथा दो-दो प्रमुख उपयोग लिखें। साथ ही बताएँ कि POP को आर्द्ररोधी बर्तन में क्यों रखा जाता है?',
    'Write the chemical names, formulas, balanced preparation equations, and two uses each of Bleaching Powder and Plaster of Paris (POP). Also explain why POP must be stored in a moisture-proof container.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    '### 1. विरंजक चूर्ण (Bleaching Powder)
- **रासायनिक नाम एवं सूत्र:** कैल्सियम ऑक्सीक्लोराइड ($CaOCl_2$)।
- **निर्माण विधि व समीकरण:** शुष्क बुझे हुए चूने ($Ca(OH)_2$) पर क्लोरीन गैस ($Cl_2$) प्रवाहित करने से विरंजक चूर्ण बनता है:
  $$Ca(OH)_2(s) + Cl_2(g) \rightarrow CaOCl_2(s) + H_2O(l)$$
- **उपयोग:** (1) पीने के जल को जीवाणुमुक्त (कीटाणुनाशक) बनाने में; (2) वस्त्र उद्योग में सूती व लिनेन तथा कागज फैक्ट्री में लकड़ी के मज्जा के विरंजन में।

### 2. प्लास्टर ऑफ पेरिस (Plaster of Paris — POP)
- **रासायनिक नाम एवं सूत्र:** कैल्सियम सल्फेट अर्धहाइड्रेट ($CaSO_4 \cdot \frac{1}{2}H_2O$)।
- **निर्माण विधि व समीकरण:** जिप्सम को 373 K (100°C) पर गर्म करने से यह जल अणु त्यागकर POP बनाता है:
  $$CaSO_4 \cdot 2H_2O \xrightarrow{373\text{ K}} CaSO_4 \cdot \frac{1}{2}H_2O + 1\frac{1}{2}H_2O$$
- **उपयोग:** (1) डॉक्टरों द्वारा टूटी हड्डियों को सही जगह स्थिर रखने हेतु प्लास्टर में; (2) खिलौने, मूर्तियाँ और सजावटी सामग्री बनाने में।

### 3. POP को आर्द्ररोधी बर्तन में रखने का कारण
POP नमी (जल) के संपर्क में आते ही तेजी से जल अवशोषित कर कठोर ठोस **जिप्सम** में बदल जाता है, जिससे वह साँचे में ढालने योग्य नहीं रहता:
$$CaSO_4 \cdot \frac{1}{2}H_2O + 1\frac{1}{2}H_2O \rightarrow CaSO_4 \cdot 2H_2O$$', '### 1. Bleaching Powder
- **Chemical Name & Formula:** Calcium oxychloride ($CaOCl_2$).
- **Preparation & Equation:** Produced by passing chlorine gas ($Cl_2$) over dry slaked lime ($Ca(OH)_2$):
  $$Ca(OH)_2(s) + Cl_2(g) \rightarrow CaOCl_2(s) + H_2O(l)$$
- **Uses:** (1) Disinfecting drinking water to kill germs; (2) Bleaching cotton/linen in textile mills and wood pulp in paper factories.

### 2. Plaster of Paris (POP)
- **Chemical Name & Formula:** Calcium sulphate hemihydrate ($CaSO_4 \cdot \frac{1}{2}H_2O$).
- **Preparation & Equation:** Formed by heating gypsum carefully at 373 K (100°C):
  $$CaSO_4 \cdot 2H_2O \xrightarrow{373\text{ K}} CaSO_4 \cdot \frac{1}{2}H_2O + 1\frac{1}{2}H_2O$$
- **Uses:** (1) Supporting fractured bones in the right position as plaster casts; (2) Making toys, statues, and smooth wall surfaces.

### 3. Why POP is Stored in a Moisture-Proof Container
In the presence of moisture, POP absorbs water and sets into a hard solid mass of **gypsum**, rendering it useless:
$$CaSO_4 \cdot \frac{1}{2}H_2O + 1\frac{1}{2}H_2O \rightarrow CaSO_4 \cdot 2H_2O$$',
    $json$[{"cue_hi":"विरंजक चूर्ण: CaOCl₂ = Ca(OH)₂ + Cl₂","cue_en":"Bleaching powder: CaOCl₂ = Ca(OH)₂ + Cl₂"},{"cue_hi":"POP: CaSO₄·½H₂O (जिप्सम को 373 K पर गर्म करें)","cue_en":"POP: CaSO₄·½H₂O (heat gypsum at 373 K)"},{"cue_hi":"उपयोग: जल शुद्धिकरण/विरंजन व हड्डी प्लास्टर/मूर्ति","cue_en":"Uses: water disinfection/bleaching & bone cast/statues"},{"cue_hi":"आर्द्ररोधी कारण: POP + 1½H₂O → कठोर जिप्सम","cue_en":"Moisture-proof reason: POP + 1½H₂O → hard gypsum"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1.5,"criterion_hi":"विरंजक चूर्ण का नाम, सूत्र (CaOCl₂) एवं संतुलित निर्माण समीकरण","criterion_en":"Bleaching powder name, formula (CaOCl₂), and balanced preparation equation"},{"step_no":2,"marks":1.5,"criterion_hi":"POP का नाम, सूत्र (CaSO₄·½H₂O) एवं 373 K निर्माण समीकरण","criterion_en":"POP name, formula (CaSO₄·½H₂O), and 373 K preparation equation"},{"step_no":3,"marks":1,"criterion_hi":"दोनों के दो-दो प्रामाणिक उपयोग","criterion_en":"Two authentic uses each of Bleaching Powder and POP"},{"step_no":4,"marks":1,"criterion_hi":"आर्द्ररोधी बर्तन का कारण एवं जिप्सम बनने का समीकरण","criterion_en":"Reason for moisture-proof storage with POP-to-gypsum equation"}]$json$::jsonb,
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
-- CHAPTER 3: BSEB-10-SCI-CH3 — Metals and Non-metals
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-sci-ch3',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: धातु एवं अधातु",
  "title_en": "30-Second Mindmap: Metals and Non-metals",
  "read_time_seconds": 30,
  "central_node": {
    "id": "sci3-root",
    "label_hi": "धातु एवं अधातु",
    "label_en": "Metals & Non-metals",
    "subtitle_hi": "इलेक्ट्रॉन त्यागी धातु (धनायन) · इलेक्ट्रॉन ग्राही अधातु (ऋणायन)",
    "subtitle_en": "Electropositive Metals · Electronegative Non-metals"
  },
  "branches": [
    {
      "id": "sci3-b1",
      "label_hi": "1. भौतिक गुण व अपवाद",
      "label_en": "1. Physical Properties & Exceptions",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "sci3-b1-1",
          "label_hi": "आघातवर्ध्यता, तन्यता, ध्वानिकता",
          "label_en": "Malleability, Ductility, Sonority",
          "detail_hi": "सोना सबसे तन्य (1g से 2 km तार); चाँदी व ताँबा सर्वश्रेष्ठ चालक।",
          "detail_en": "Gold is most ductile (2 km wire/g); silver & copper best conductors."
        },
        {
          "id": "sci3-b1-2",
          "label_hi": "बोर्ड अपवाद (Exceptions)",
          "label_en": "Board Exceptions",
          "detail_hi": "पारा (Hg) द्रव धातु · ब्रोमीन (Br) द्रव अधातु · ग्रेफाइट सुचालक · आयोडीन चमकीला।",
          "detail_en": "Mercury liquid metal · Bromine liquid non-metal · Graphite conducts · Iodine lustrous."
        }
      ]
    },
    {
      "id": "sci3-b2",
      "label_hi": "2. सक्रियता श्रेणी व आयनिक यौगिक",
      "label_en": "2. Reactivity Series & Ionic Bond",
      "color": "#059669",
      "formula_latex": "Na \\rightarrow Na^+ + e^-,\\quad Cl + e^- \\rightarrow Cl^-",
      "children": [
        {
          "id": "sci3-b2-1",
          "label_hi": "उभयधर्मी ऑक्साइड (Amphoteric)",
          "label_en": "Amphoteric Oxides",
          "detail_hi": "Al₂O₃ और ZnO — अम्ल और क्षार दोनों से क्रिया कर लवण व जल बनाते हैं।",
          "detail_en": "Al₂O₃ & ZnO react with both acids and bases to yield salt and water."
        },
        {
          "id": "sci3-b2-2",
          "label_hi": "आयनिक यौगिक (NaCl, MgCl₂)",
          "label_en": "Ionic Compounds (NaCl, MgCl₂)",
          "detail_hi": "उच्च गलनांक, जल में घुलनशील, गलित या जलीय अवस्था में विद्युत सुचालक।",
          "detail_en": "High melting point, water-soluble, conduct electricity when molten or aqueous."
        }
      ]
    },
    {
      "id": "sci3-b3",
      "label_hi": "3. धातु निष्कर्षण (धातुकर्म)",
      "label_en": "3. Metallurgy & Extraction",
      "color": "#D97706",
      "formula_latex": "Fe_2O_3 + 2Al \\rightarrow 2Fe + Al_2O_3 + \\text{Heat}",
      "children": [
        {
          "id": "sci3-b3-1",
          "label_hi": "भर्जन (Roasting) बनाम निस्तापन (Calcination)",
          "label_en": "Roasting vs Calcination",
          "detail_hi": "सल्फाइड अयस्क + अधिक वायु = भर्जन; कार्बोनेट अयस्क + सीमित वायु = निस्तापन।",
          "detail_en": "Sulphide ore + excess air = Roasting; Carbonate ore + limited air = Calcination."
        },
        {
          "id": "sci3-b3-2",
          "label_hi": "थर्मिट व विद्युत अपघटनी परिष्करण",
          "label_en": "Thermite & Electrolytic Refining",
          "detail_hi": "रेल पटरी जोड़ने में थर्मिट; शुद्ध कॉपर कैथोड पर और अशुद्ध एनोड पर।",
          "detail_en": "Thermite welds rails; pure Cu at cathode, impure Cu at anode."
        }
      ]
    },
    {
      "id": "sci3-b4",
      "label_hi": "4. मिश्रधातु व संक्षारण रोकथाम",
      "label_en": "4. Alloys & Corrosion Control",
      "color": "#7C3AED",
      "children": [
        {
          "id": "sci3-b4-1",
          "label_hi": "प्रमुख मिश्रधातु (Alloys)",
          "label_en": "Major Alloys",
          "detail_hi": "पीतल (Cu+Zn) · काँसा (Cu+Sn) · सोल्डर (Pb+Sn) · अमलगम (Hg युक्त)।",
          "detail_en": "Brass (Cu+Zn) · Bronze (Cu+Sn) · Solder (Pb+Sn) · Amalgam (contains Hg)."
        },
        {
          "id": "sci3-b4-2",
          "label_hi": "संक्षारण से सुरक्षा",
          "label_en": "Corrosion Prevention",
          "detail_hi": "यशदलेपन (जस्ते की परत), क्रोमियम लेपन, एनोडीकरण व 22-कैरेट स्वर्ण।",
          "detail_en": "Galvanisation (zinc coat), chrome plating, anodising & 22-carat gold."
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "sci3-sec1-properties-exceptions",
    "order": 1,
    "heading_hi": "1. धातु और अधातु के गुणधर्म एवं परीक्षा के प्रसिद्ध अपवाद",
    "heading_en": "1. Properties of Metals & Non-metals and Iconic Exam Exceptions",
    "analogy_hi": "लोहार जब गर्म लोहे को हथौड़े से पीटकर खेत का कुदाल और हँसुआ बनाता है तो वह **आघातवर्ध्यता** है; बिजली के तार में ताँबे का पतला रेशा **तन्यता** है; और स्कूल की घंटी का टन-टन बजना **ध्वानिकता** है! लेकिन रसायन विज्ञान अपवादों से प्यार करता है — पारा पिघला धातु है और पेंसिल का ग्रेफाइट बिजली चलाता है!",
    "analogy_en": "A village blacksmith hammering iron into a spade demonstrates **malleability**; thin copper electric wires show **ductility**; a ringing school bell shows **sonority**! Yet chemistry loves exceptions — mercury is a liquid metal and pencil graphite conducts electricity!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "धातु बनाम अधातु — गुण एवं सर्वाधिक पूछे जाने वाले अपवाद",
      "title_en": "Metals vs Non-metals — Properties & Most-Asked Exceptions",
      "headers_hi": [
        "गुणधर्म",
        "धातु (Metals)",
        "अधातु (Non-metals)",
        "BSEB प्रसिद्ध अपवाद"
      ],
      "headers_en": [
        "Property",
        "Metals",
        "Non-metals",
        "BSEB Famous Exceptions"
      ],
      "rows": [
        {
          "cells_hi": [
            "भौतिक अवस्था (कमरे के ताप पर)",
            "सामान्यतः ठोस",
            "ठोस या गैस",
            "पारा (Hg) द्रव धातु; ब्रोमीन (Br) द्रव अधातु"
          ],
          "cells_en": [
            "Physical State (Room Temp)",
            "Generally solid",
            "Solids or gases",
            "Mercury (Hg) liquid metal; Bromine (Br) liquid non-metal"
          ]
        },
        {
          "cells_hi": [
            "चमक व कठोरता",
            "धात्विक चमक, कठोर",
            "चमकहीन, भंगुर",
            "आयोडीन चमकीला अधातु; हीरा कठोरतम; Na, K, Li चाकू से कटते हैं"
          ],
          "cells_en": [
            "Lustre & Hardness",
            "Lustrous, hard",
            "Dull, brittle",
            "Iodine lustrous; Diamond hardest; Na, K, Li cut with knife"
          ]
        },
        {
          "cells_hi": [
            "ऊष्मा व विद्युत चालकता",
            "उत्तम चालक (Ag, Cu श्रेष्ठ)",
            "कुचालक",
            "ग्रेफाइट (कार्बन अपरूप) विद्युत का सुचालक है; सीसा व पारा मंद चालक"
          ],
          "cells_en": [
            "Heat & Electrical Conductivity",
            "Good conductors (Ag, Cu best)",
            "Poor conductors",
            "Graphite conducts electricity; Lead & Mercury poor heat conductors"
          ]
        },
        {
          "cells_hi": [
            "गलनांक (Melting Point)",
            "सामान्यतः उच्च",
            "सामान्यतः निम्न",
            "गैलियम (Ga) व सीजियम (Cs) हथेली पर पिघल जाते हैं"
          ],
          "cells_en": [
            "Melting Point",
            "Generally high",
            "Generally low",
            "Gallium (Ga) & Caesium (Cs) melt on the human palm"
          ]
        },
        {
          "cells_hi": [
            "ऑक्साइड की प्रकृति",
            "क्षारीय (Basic)",
            "अम्लीय या उदासीन",
            "Al₂O₃ व ZnO उभयधर्मी (Amphoteric — अम्ल व क्षार दोनों से क्रिया)"
          ],
          "cells_en": [
            "Nature of Oxides",
            "Basic oxides",
            "Acidic or neutral",
            "Al₂O₃ & ZnO are Amphoteric (react with both acids & bases)"
          ]
        }
      ]
    },
    "concept_md_hi": "### उभयधर्मी ऑक्साइड (Amphoteric Oxides — BSEB 2M पक्का प्रश्न)\nवे धातु ऑक्साइड जो **अम्ल तथा क्षारक दोनों से** अभिक्रिया कर लवण और जल बनाते हैं, उभयधर्मी ऑक्साइड कहलाते हैं (जैसे $Al_2O_3$ तथा $ZnO$):\n$$Al_2O_3 + 6HCl \\rightarrow 2AlCl_3 + 3H_2O$$\n$$Al_2O_3 + 2NaOH \\rightarrow 2NaAlO_2 + H_2O$$\n\n### सोडियम को केरोसिन तेल में डुबोकर क्यों रखते हैं?\nसोडियम ($Na$) और पोटैशियम ($K$) अत्यंत अभिक्रियाशील धातुएँ हैं। खुले में रखने पर ये वायु की ऑक्सीजन और नमी से इतनी तीव्र अभिक्रिया करती हैं कि तुरंत आग पकड़ लेती हैं। इन्हें सुरक्षित रखने के लिए **केरोसिन (मिट्टी के तेल)** में डुबोकर रखा जाता है।\n\n### एक्वा रेजिया (Aqua Regia / अम्लराज)\n**3 भाग सांद्र $HCl$** और **1 भाग सांद्र $HNO_3$** ($3:1$) का ताजा मिश्रण **एक्वा रेजिया** कहलाता है। यह इतना प्रबल संक्षारक है कि अकेले न घुलने वाले **सोने (Au) और प्लैटिनम (Pt)** को भी गला देता है!",
    "concept_md_en": "### Amphoteric Oxides (Guaranteed BSEB 2M Question)\nMetal oxides that react with **both acids and bases** to produce salt and water are called amphoteric oxides (e.g., $Al_2O_3$ and $ZnO$):\n$$Al_2O_3 + 6HCl \\rightarrow 2AlCl_3 + 3H_2O$$\n$$Al_2O_3 + 2NaOH \\rightarrow 2NaAlO_2 + H_2O$$\n\n### Why is Sodium Stored Immersed in Kerosene Oil?\nSodium ($Na$) and potassium ($K$) are violently reactive metals. Exposed to open air, they react explosively with oxygen and moisture and catch fire. Immersing them in **kerosene oil** cuts off air and prevents accidental fires.\n\n### Aqua Regia (Royal Water)\nA freshly prepared mixture of **concentrated $HCl$ and concentrated $HNO_3$ in a $3:1$ ratio** is called **Aqua Regia**. It can even dissolve noble metals like **gold (Au) and platinum (Pt)**!",
    "exam_tip_hi": "याद रखें: तनु $HNO_3$ (नाइट्रिक अम्ल) प्रबल ऑक्सीकारक होने से धातुओं के साथ $H_2$ गैस नहीं देता, केवल **मैग्नीशियम ($Mg$) और मैंगनीज ($Mn$)** अति तनु $HNO_3$ से $H_2$ मुक्त करते हैं!",
    "exam_tip_en": "Remember: Dilute $HNO_3$ oxidises evolved $H_2$ to water; only **Magnesium ($Mg$) and Manganese ($Mn$)** liberate $H_2$ gas with very dilute $HNO_3$!",
    "glossary_terms": [
      {
        "term_hi": "उभयधर्मी ऑक्साइड (Amphoteric Oxide)",
        "term_en": "Amphoteric Oxide",
        "pronunciation_hi": "एम्फोटेरिक ऑक्साइड",
        "definition_hi": "ऐसा धातु ऑक्साइड जो अम्ल व क्षार दोनों से अभिक्रिया कर लवण तथा जल दे (Al₂O₃, ZnO)।",
        "definition_en": "A metal oxide reacting with both acids and bases to produce salt and water (Al₂O₃, ZnO)."
      },
      {
        "term_hi": "एक्वा रेजिया (Aqua Regia)",
        "term_en": "Aqua Regia",
        "pronunciation_hi": "एक्वा रेजिया",
        "definition_hi": "सांद्र HCl और सांद्र HNO₃ का 3:1 अनुपात में ताजा मिश्रण जो सोने को भी घोल सकता है।",
        "definition_en": "Freshly prepared 3:1 mixture of concentrated HCl and HNO₃ capable of dissolving gold."
      }
    ],
    "quick_check": {
      "q_hi": "उस धातु का नाम बताएँ जो कमरे के ताप पर द्रव है और उस अधातु का नाम जो कमरे के ताप पर द्रव है।",
      "q_en": "Name one metal and one non-metal that are liquid at room temperature.",
      "answer_hi": "द्रव धातु = पारा (Hg); द्रव अधातु = ब्रोमीन (Br)।",
      "answer_en": "Liquid metal = Mercury (Hg); Liquid non-metal = Bromine (Br)."
    }
  },
  {
    "id": "sci3-sec2-reactivity-extraction",
    "order": 2,
    "heading_hi": "2. सक्रियता श्रेणी, आयनिक बंधन और धातु निष्कर्षण (धातुकर्म)",
    "heading_en": "2. Reactivity Series, Ionic Bonding & Extraction of Metals",
    "analogy_hi": "सक्रियता श्रेणी को स्कूल की दौड़ प्रतियोगिता के रैंक की तरह याद रखें — सबसे ऊपर **K, Na, Ca, Mg, Al** (सुपर सक्रिय — इन्हें अलग करने के लिए बिजली चाहिए), बीच में **Zn, Fe, Pb** (मध्यम — कार्बन इन्हें आसानी से मुक्त करता है), और सबसे नीचे **Cu, Hg, Ag, Au** (कम सक्रिय — सोना-चाँदी प्रकृति में स्वतंत्र मिलते हैं)!",
    "analogy_en": "View the reactivity series like a race leaderboard — top runners **K, Na, Ca, Mg, Al** hold onto oxygen tightly (needing electrolysis), mid-tier **Zn, Fe, Pb** are extracted by carbon reduction, and bottom metals **Ag, Au** occur free in nature!",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "अयस्क से शुद्ध धातु प्राप्त करने का धातुकर्म मार्ग",
      "title_en": "Metallurgy Flowchart: From Ore to Pure Metal",
      "caption_hi": "अभिक्रियाशीलता के तीन स्तरों के अनुसार अलग-अलग निष्कर्षण विधियाँ अपनाई जाती हैं।",
      "caption_en": "Different extraction pathways are chosen according to the three reactivity tiers.",
      "direction": "LR",
      "steps": [
        {
          "id": "m1",
          "label_hi": "1. अयस्क का सांद्रण",
          "label_en": "1. Concentration of Ore",
          "detail_hi": "मिट्टी, रेत जैसी अशुद्धियाँ (गैंग) हटाना",
          "detail_en": "Removal of earthy impurities (Gangue)",
          "accent": "slate"
        },
        {
          "id": "m2",
          "label_hi": "उच्च सक्रिय (K, Na, Ca, Mg, Al)",
          "label_en": "High Reactivity (K–Al)",
          "detail_hi": "गलित क्लोराइड/ऑक्साइड का विद्युत अपघटन",
          "detail_en": "Electrolysis of molten ore (NaCl, Al₂O₃)",
          "accent": "indigo"
        },
        {
          "id": "m3",
          "label_hi": "मध्यम सक्रिय (Zn, Fe, Pb)",
          "label_en": "Medium Reactivity (Zn–Pb)",
          "detail_hi": "भर्जन (सल्फाइड) / निस्तापन (कार्बोनेट) → C से अपचयन",
          "detail_en": "Roasting (sulphide) / Calcination (carbonate) → Carbon reduction",
          "accent": "amber"
        },
        {
          "id": "m4",
          "label_hi": "निम्न सक्रिय (Hg, Cu) व परिष्करण",
          "label_en": "Low Reactivity (Hg, Cu) & Refining",
          "detail_hi": "सिनेबार (HgS) को केवल गर्म कर + विद्युत परिष्करण",
          "detail_en": "Heating cinnabar (HgS) + Electrolytic refining",
          "accent": "emerald"
        }
      ],
      "edges": [
        {
          "from": "m1",
          "to": "m2",
          "label_hi": "शीर्ष धातुएँ",
          "label_en": "Top tier"
        },
        {
          "from": "m1",
          "to": "m3",
          "label_hi": "मध्यम धातुएँ",
          "label_en": "Middle tier"
        },
        {
          "from": "m1",
          "to": "m4",
          "label_hi": "निम्न धातुएँ",
          "label_en": "Bottom tier"
        }
      ]
    },
    "concept_md_hi": "### आयनिक यौगिक (NaCl व MgCl₂) कैसे बनते हैं?\nधातु अपने बाहरी कोश से इलेक्ट्रॉन त्यागकर धनायन ($Na^+$, $Mg^{2+}$) बनाती है और अधातु इलेक्ट्रॉन ग्रहण कर ऋणायन ($Cl^-$) बनती है। विपरीत आवेशों के प्रबल **स्थिरवैद्युत आकर्षण बल** से आयनिक यौगिक बनते हैं।\n- **आयनिक यौगिकों के गलनांक उच्च क्यों होते हैं?** क्योंकि विपरीत आवेशित आयनों के बीच के प्रबल अंतर-आयनिक आकर्षण को तोड़ने के लिए बहुत अधिक ऊर्जा चाहिए।\n- ठोस अवस्था में आयन गति नहीं कर सकते, अतः ये केवल **गलित (Molten) या जलीय विलयन** में विद्युत का चालन करते हैं।\n\n### भर्जन (Roasting) बनाम निस्तापन (Calcination) — BSEB सुपरस्टार अंतर\n- **भर्जन (Roasting):** **सल्फाइड अयस्क** (जैसे $ZnS$) को **वायु की अधिकता** में तेज गर्म कर ऑक्साइड में बदलना:\n  $$2ZnS(s) + 3O_2(g) \\xrightarrow{\\Delta} 2ZnO(s) + 2SO_2(g)$$\n- **निस्तापन (Calcination):** **कार्बोनेट अयस्क** (जैसे $ZnCO_3$) को **सीमित वायु (या अनुपस्थिति)** में गर्म कर ऑक्साइड में बदलना:\n  $$ZnCO_3(s) \\xrightarrow{\\Delta} ZnO(s) + CO_2(g)$$\n- इसके बाद कोक (कार्बन) द्वारा अपचयन कर शुद्ध धातु प्राप्त की जाती है: $ZnO + C \\rightarrow Zn + CO$।",
    "concept_md_en": "### How Ionic Compounds (NaCl & MgCl₂) Form\nMetals lose valence electrons to form cations ($Na^+$, $Mg^{2+}$) and non-metals gain electrons to form anions ($Cl^-$). Strong **electrostatic forces of attraction** bind them into ionic crystals.\n- **Why do ionic compounds have high melting points?** A large amount of heat energy is required to break the strong inter-ionic electrostatic attraction.\n- Ions are locked in solid state, so ionic compounds conduct electricity only in **molten or aqueous states**.\n\n### Roasting vs Calcination — BSEB Superstar Comparison\n- **Roasting:** Heating **sulphide ores** (like $ZnS$) strongly in **excess air** to convert them into oxides:\n  $$2ZnS(s) + 3O_2(g) \\xrightarrow{\\Delta} 2ZnO(s) + 2SO_2(g)$$\n- **Calcination:** Heating **carbonate ores** (like $ZnCO_3$) strongly in **limited air** to form oxides:\n  $$ZnCO_3(s) \\xrightarrow{\\Delta} ZnO(s) + CO_2(g)$$\n- Finally, reduction with carbon (coke) yields the metal: $ZnO + C \\rightarrow Zn + CO$.",
    "exam_tip_hi": "पारे (Mercury) का मुख्य अयस्क **सिनेबार ($HgS$)** है, एल्युमिनियम का **बॉक्साइट ($Al_2O_3 \\cdot 2H_2O$)** और लोहे का **हेमेटाइट ($Fe_2O_3$)** — ये तीनों अयस्क हर साल MCQ में आते हैं!",
    "exam_tip_en": "Key board ores: Mercury = **Cinnabar ($HgS$)**, Aluminium = **Bauxite ($Al_2O_3 \\cdot 2H_2O$)**, Iron = **Haematite ($Fe_2O_3$)** — tested almost every year!",
    "glossary_terms": [
      {
        "term_hi": "गैंग (Gangue)",
        "term_en": "Gangue",
        "pronunciation_hi": "गैंग",
        "definition_hi": "पृथ्वी से खनन किए गए अयस्क में मिली मिट्टी, रेत आदि अवांछित अशुद्धियाँ।",
        "definition_en": "Earthy impurities such as soil and sand present in mined ores."
      },
      {
        "term_hi": "अयस्क (Ore)",
        "term_en": "Ore",
        "pronunciation_hi": "ओर",
        "definition_hi": "वे खनिज जिनसे किसी धातु का कम खर्च में और लाभप्रद रूप से निष्कर्षण किया जा सके।",
        "definition_en": "Minerals from which a metal can be extracted profitably and conveniently."
      }
    ],
    "quick_check": {
      "q_hi": "सल्फाइड अयस्क के लिए भर्जन या निस्तापन में से किस विधि का उपयोग होता है?",
      "q_en": "Which method — roasting or calcination — is used for sulphide ores?",
      "answer_hi": "भर्जन (Roasting — वायु की अधिकता में तापन)।",
      "answer_en": "Roasting (heating in excess air)."
    }
  },
  {
    "id": "sci3-sec3-refining-alloys",
    "order": 3,
    "heading_hi": "3. विद्युत अपघटनी परिष्करण, थर्मिट अभिक्रिया, मिश्रधातु व संक्षारण",
    "heading_en": "3. Electrolytic Refining, Thermite Reaction, Alloys & Corrosion",
    "analogy_hi": "सोचिए बिहार में ट्रेन की पटरी में दरार आ गई! इंजीनियर वहाँ $Fe_2O_3$ और एल्युमिनियम चूर्ण की **थर्मिट अभिक्रिया** कराते हैं — इतनी ऊष्मा निकलती है कि लोहा पिघलकर दरार को हमेशा के लिए जोड़ देता है! वहीं शुद्ध ताँबा पाने के लिए बिजली के टैंक में अशुद्ध छड़ घुलती जाती है और शुद्ध ताँबा पतली पट्टी पर जमता जाता है।",
    "analogy_en": "Imagine a cracked railway track in Bihar! Engineers ignite **thermite** ($Fe_2O_3 + 2Al$) — the heat is so fierce that molten iron flows straight into the crack and welds it solid! Meanwhile, in electrolytic refining, impure copper dissolves from the anode and deposits as 99.9% pure copper on the cathode.",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "ताँबे का विद्युत अपघटनी परिष्करण (Electrolytic Refining of Copper)",
      "title_en": "Electrolytic Refining of Impure Copper",
      "caption_hi": "एनोड (+) अशुद्ध कॉपर की मोटी छड़, कैथोड (−) शुद्ध कॉपर की पतली पट्टी, विद्युत अपघट्य अम्लीकृत CuSO₄ तथा नीचे अघुलनशील अशुद्धियाँ एनोड पंक बनाती हैं।",
      "caption_en": "Thick impure Cu is Anode (+), thin pure Cu is Cathode (−), acidified CuSO₄ is electrolyte, and insoluble impurities settle as Anode Mud.",
      "viewBox": "0 0 640 290",
      "elements": [
        {
          "kind": "rect",
          "x": 140,
          "y": 80,
          "width": 360,
          "height": 170,
          "rx": 8,
          "fill": "#EFF6FF",
          "stroke": "#1E3A8A",
          "strokeWidth": 3
        },
        {
          "kind": "rect",
          "x": 146,
          "y": 112,
          "width": 348,
          "height": 132,
          "fill": "#BAE6FD",
          "stroke": "none"
        },
        {
          "kind": "rect",
          "x": 205,
          "y": 92,
          "width": 36,
          "height": 118,
          "fill": "#B45309",
          "stroke": "#78350F",
          "strokeWidth": 2
        },
        {
          "kind": "rect",
          "x": 405,
          "y": 92,
          "width": 16,
          "height": 118,
          "fill": "#F59E0B",
          "stroke": "#B45309",
          "strokeWidth": 2
        },
        {
          "kind": "ellipse",
          "cx": 223,
          "cy": 234,
          "rx": 38,
          "ry": 9,
          "fill": "#475569",
          "stroke": "#1E293B",
          "strokeWidth": 1.5
        },
        {
          "kind": "line",
          "x1": 223,
          "y1": 92,
          "x2": 223,
          "y2": 36,
          "stroke": "#DC2626",
          "strokeWidth": 2.5
        },
        {
          "kind": "line",
          "x1": 413,
          "y1": 92,
          "x2": 413,
          "y2": 36,
          "stroke": "#1E3A8A",
          "strokeWidth": 2.5
        },
        {
          "kind": "line",
          "x1": 223,
          "y1": 36,
          "x2": 300,
          "y2": 36,
          "stroke": "#DC2626",
          "strokeWidth": 2.5
        },
        {
          "kind": "line",
          "x1": 335,
          "y1": 36,
          "x2": 413,
          "y2": 36,
          "stroke": "#1E3A8A",
          "strokeWidth": 2.5
        },
        {
          "kind": "line",
          "x1": 300,
          "y1": 20,
          "x2": 300,
          "y2": 52,
          "stroke": "#DC2626",
          "strokeWidth": 3
        },
        {
          "kind": "line",
          "x1": 335,
          "y1": 27,
          "x2": 335,
          "y2": 45,
          "stroke": "#1E3A8A",
          "strokeWidth": 4
        },
        {
          "kind": "arrow",
          "x1": 255,
          "y1": 155,
          "x2": 388,
          "y2": 155,
          "stroke": "#059669",
          "strokeWidth": 2.5
        },
        {
          "kind": "label",
          "x": 318,
          "y": 18,
          "text_hi": "बैटरी (+ / −)",
          "text_en": "Battery (+ / −)",
          "fill": "#0F172A",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 125,
          "y": 145,
          "text_hi": "अशुद्ध Cu एनोड (+)",
          "text_en": "Impure Cu Anode (+)",
          "fill": "#78350F",
          "fontSize": 12,
          "anchor": "end",
          "bold": true
        },
        {
          "kind": "label",
          "x": 515,
          "y": 145,
          "text_hi": "शुद्ध Cu कैथोड (−)",
          "text_en": "Pure Cu Cathode (−)",
          "fill": "#B45309",
          "fontSize": 12,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "label",
          "x": 320,
          "y": 142,
          "text_hi": "Cu²⁺ आयन गति",
          "text_en": "Cu²⁺ Ion Flow",
          "fill": "#047857",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 380,
          "y": 205,
          "text_hi": "अम्लीकृत CuSO₄ विलयन",
          "text_en": "Acidified CuSO₄ Electrolyte",
          "fill": "#1E3A8A",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 223,
          "y": 268,
          "text_hi": "एनोड पंक (अशुद्धियाँ)",
          "text_en": "Anode Mud (Impurities)",
          "fill": "#334155",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        }
      ]
    },
    "concept_md_hi": "### प्रमुख मिश्रधातुएँ (Alloys) — 100% गारंटीड OMR तालिका\n- **पीतल (Brass):** ताँबा ($Cu$) + जस्ता ($Zn$) — याद रखें: **\"पिताजी\"** (पी = पीतल, ता = ताँबा, जी = जिंक)!\n- **काँसा (Bronze):** ताँबा ($Cu$) + टिन ($Sn$) — मूर्तियाँ और पदक।\n- **सोल्डर (Solder):** सीसा ($Pb$) + टिन ($Sn$) — कम गलनांक के कारण बिजली के तारों की वेल्डिंग में।\n- **स्टेनलेस स्टील:** लोहा ($Fe$) + निकेल ($Ni$) + क्रोमियम ($Cr$) — जंगरहित कठोर इस्पात।\n- **अमलगम (Amalgam):** यदि किसी मिश्रधातु में एक धातु **पारा ($Hg$)** हो।\n- **शुद्ध सोना (24 कैरेट):** अत्यंत मुलायम होता है, इसलिए भारत में आभूषण **22 कैरेट** (22 भाग सोना + 2 भाग ताँबा या चाँदी) के बनते हैं।\n\n### संक्षारण (Corrosion) की तीनों धातुएँ\n- **चाँदी ($Ag$):** वायु के सल्फर से क्रिया कर काली **$Ag_2S$** परत बनाती है।\n- **ताँबा ($Cu$):** आर्द्र $CO_2$ से क्रिया कर हरी क्षारीय कॉपर कार्बोनेट परत बनाता है।\n- **लोहा ($Fe$):** वायु और जल से क्रिया कर लाल-भूरा जंग ($Fe_2O_3 \\cdot xH_2O$) बनाता है।",
    "concept_md_en": "### Major Alloys — 100% Guaranteed OMR Table\n- **Brass (पीतल):** Copper ($Cu$) + Zinc ($Zn$).\n- **Bronze (काँसा):** Copper ($Cu$) + Tin ($Sn$) — statues and medals.\n- **Solder:** Lead ($Pb$) + Tin ($Sn$) — low melting point, used for welding electrical wires.\n- **Stainless Steel:** Iron ($Fe$) + Nickel ($Ni$) + Chromium ($Cr$) — hard and rust-proof.\n- **Amalgam:** Any alloy in which one constituent metal is **Mercury ($Hg$)**.\n- **24-Carat Pure Gold:** Too soft for jewellery; hence Indian ornaments use **22-carat gold** (22 parts gold + 2 parts copper or silver).\n\n### Corrosion of Three Iconic Metals\n- **Silver ($Ag$):** Forms a black coating of **silver sulphide ($Ag_2S$)** with air.\n- **Copper ($Cu$):** Forms a green basic **copper carbonate** coat with moist $CO_2$.\n- **Iron ($Fe$):** Forms reddish-brown flaky **rust ($Fe_2O_3 \\cdot xH_2O$)** with air and moisture.",
    "exam_tip_hi": "ट्रिक \"पिताजी\": पीतल = ताँबा ($Cu$) + जिंक ($Zn$)! और अमलगम शब्द सुनते ही सीधे **पारा ($Hg$)** पर टिक लगाएँ।",
    "exam_tip_en": "Memory cue: Brass = $Cu + Zn$, Bronze = $Cu + Sn$ (Bro**nz**e has ti**n**), Solder = $Pb + Sn$, Amalgam = always contains **Mercury ($Hg$)**.",
    "glossary_terms": [
      {
        "term_hi": "मिश्रधातु (Alloy)",
        "term_en": "Alloy",
        "pronunciation_hi": "अलॉय",
        "definition_hi": "दो या अधिक धातुओं अथवा एक धातु और एक अधातु का समांगी मिश्रण।",
        "definition_en": "A homogeneous mixture of two or more metals, or a metal and a non-metal."
      },
      {
        "term_hi": "एनोड पंक (Anode Mud)",
        "term_en": "Anode Mud",
        "pronunciation_hi": "एनोड मड",
        "definition_hi": "विद्युत अपघटनी परिष्करण में एनोड के नीचे एकत्र होने वाली अघुलनशील अशुद्धियाँ।",
        "definition_en": "Insoluble impurities settling below the anode during electrolytic refining."
      }
    ],
    "quick_check": {
      "q_hi": "सोल्डर किन दो धातुओं की मिश्रधातु है और इसका उपयोग विद्युत तारों की वेल्डिंग में क्यों होता है?",
      "q_en": "Solder is an alloy of which two metals, and why is it used for welding electrical wires?",
      "answer_hi": "सीसा (Pb) व टिन (Sn); इसका गलनांक बहुत कम होता है।",
      "answer_en": "Lead (Pb) and Tin (Sn); because it has a very low melting point."
    }
  },
  {
    "id": "sci3-sec4-formula-card",
    "order": 4,
    "heading_hi": "4. अध्याय 3 का संपूर्ण धातुकर्म एवं रासायनिक समीकरण कार्ड",
    "heading_en": "4. Complete Metallurgy & Reactions Master Formula Card",
    "analogy_hi": "उभयधर्मी ऑक्साइड, भर्जन, निस्तापन और थर्मिट के इन 6 समीकरणों को एक ही पन्ने पर कंठस्थ कर लें — पूरे 7 अंक पक्के!",
    "analogy_en": "Master these 6 core equations — amphoteric oxides, roasting, calcination, and thermite — to lock in all 7 marks of Chapter 3!",
    "visual_diagram": {
      "type": "FORMULA_CARD",
      "title_hi": "अध्याय 3 के 6 सर्वाधिक महत्वपूर्ण समीकरण",
      "title_en": "6 Most Important Equations of Chapter 3",
      "formulas": [
        {
          "latex": "Al_2O_3 + 6HCl \\rightarrow 2AlCl_3 + 3H_2O",
          "meaning_hi": "उभयधर्मी Al₂O₃ की अम्ल से अभिक्रिया",
          "meaning_en": "Amphoteric Al₂O₃ reacting with acid"
        },
        {
          "latex": "Al_2O_3 + 2NaOH \\rightarrow 2NaAlO_2 + H_2O",
          "meaning_hi": "उभयधर्मी Al₂O₃ की क्षार से अभिक्रिया (सोडियम एल्युमिनेट)",
          "meaning_en": "Amphoteric Al₂O₃ reacting with base (Sodium aluminate)"
        },
        {
          "latex": "2ZnS + 3O_2 \\xrightarrow{\\Delta} 2ZnO + 2SO_2",
          "meaning_hi": "भर्जन (Roasting) — सल्फाइड अयस्क + अधिक वायु",
          "meaning_en": "Roasting — Sulphide ore heated in excess air"
        },
        {
          "latex": "ZnCO_3 \\xrightarrow{\\Delta} ZnO + CO_2",
          "meaning_hi": "निस्तापन (Calcination) — कार्बोनेट अयस्क + सीमित वायु",
          "meaning_en": "Calcination — Carbonate ore heated in limited air"
        },
        {
          "latex": "Fe_2O_3(s) + 2Al(s) \\rightarrow 2Fe(l) + Al_2O_3(s) + \\text{Heat}",
          "meaning_hi": "थर्मिट अभिक्रिया — रेल की पटरी जोड़ने हेतु",
          "meaning_en": "Thermite reaction — welding cracked railway tracks"
        },
        {
          "latex": "3HCl : 1HNO_3 \\text{ (Aqua Regia)}",
          "meaning_hi": "एक्वा रेजिया अनुपात (सोना व प्लैटिनम घोलने हेतु)",
          "meaning_en": "Aqua Regia ratio (dissolves gold and platinum)"
        }
      ]
    },
    "concept_md_hi": "### सक्रियता श्रेणी याद करने का बिहार-स्टाइल ट्रिक\n**\"केदार नाथ का माली आलू ज़रा फीके पकाता है, कौन है आगे आओ!\"**\n$K > Na > Ca > Mg > Al > Zn > Fe > Pb > [H] > Cu > Hg > Ag > Au$\n- जो धातु हाइड्रोजन ($[H]$) के ऊपर है, वह तनु अम्ल से $H_2$ गैस विस्थापित करती है।\n- जो धातु हाइड्रोजन के नीचे है ($Cu, Hg, Ag, Au$), वह तनु अम्ल से $H_2$ विस्थापित नहीं करती।",
    "concept_md_en": "### Reactivity Series Mnemonic\n**\"Please Stop Calling Me A Careless Zebra Instead Try Learning How Copper Saves Gold!\"**\n$K > Na > Ca > Mg > Al > Zn > Fe > Pb > [H] > Cu > Hg > Ag > Au$\n- Metals above $[H]$ displace $H_2$ gas from dilute acids.\n- Metals below $[H]$ ($Cu, Hg, Ag, Au$) do not displace $H_2$ from dilute acids.",
    "exam_tip_hi": "कैल्सियम ($Ca$) और मैग्नीशियम ($Mg$) जल में डालने पर तैरने लगते हैं क्योंकि अभिक्रिया से बने $H_2$ गैस के बुलबुले धातु की सतह पर चिपक जाते हैं!",
    "exam_tip_en": "Calcium ($Ca$) and Magnesium ($Mg$) float on water because bubbles of evolved $H_2$ gas stick to the metal surface!",
    "glossary_terms": [
      {
        "term_hi": "सक्रियता श्रेणी (Reactivity Series)",
        "term_en": "Reactivity Series",
        "pronunciation_hi": "रिएक्टिविटी सीरीज",
        "definition_hi": "धातुओं को उनकी घटती हुई अभिक्रियाशीलता के क्रम में व्यवस्थित करने की सूची।",
        "definition_en": "A vertical list of metals arranged in decreasing order of their chemical reactivity."
      },
      {
        "term_hi": "थर्मिट अभिक्रिया (Thermite Reaction)",
        "term_en": "Thermite Reaction",
        "pronunciation_hi": "थर्मिट रिएक्शन",
        "definition_hi": "Fe₂O₃ की एल्युमिनियम से अत्यधिक ऊष्माक्षेपी विस्थापन अभिक्रिया जिससे पिघला लोहा मिलता है।",
        "definition_en": "Highly exothermic displacement of Fe₂O₃ by Al producing molten iron for rail welding."
      }
    ],
    "quick_check": {
      "q_hi": "K, Na, Cu और Au में से कौन-सी धातु सबसे अधिक और कौन-सी सबसे कम अभिक्रियाशील है?",
      "q_en": "Among K, Na, Cu, and Au, which is the most reactive and which is the least reactive?",
      "answer_hi": "सबसे अधिक अभिक्रियाशील = पोटैशियम (K); सबसे कम = सोना (Au)।",
      "answer_en": "Most reactive = Potassium (K); Least reactive = Gold (Au)."
    }
  },
  {
    "id": "sci3-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (NCERT/SCERT बिहार) के संपूर्ण अभ्यास प्रश्नोत्तर एवं रासायनिक समीकरण",
    "heading_en": "5. Complete NCERT/SCERT Bihar Textbook Exercises & Solutions",
    "analogy_hi": "NCERT अध्याय 3 के कारण-बताओ प्रश्न (सोडियम को केरोसिन में रखना, प्लैटिनम/सोने के आभूषण, ताँबे के गर्म जल टैंक) हर साल बोर्ड के 2-अंक व 5-अंक खंड में पूछे जाते हैं।",
    "analogy_en": "NCERT Ch 3 reasoning questions (storing Na in kerosene, gold jewellery, copper hot-water tanks) appear year after year in BSEB 2-mark and 5-mark sections.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "NCERT/SCERT अध्याय 3 — प्रमुख पाठ्यपुस्तक प्रश्नोत्तर समाधान",
      "title_en": "NCERT/SCERT Ch 3 — Key Textbook Exercise Solutions",
      "headers_hi": [
        "पाठ्यपुस्तक प्रश्न",
        "सटीक वैज्ञानिक उत्तर",
        "प्रमुख कारण / समीकरण"
      ],
      "headers_en": [
        "Textbook Question",
        "Accurate Scientific Answer",
        "Core Principle / Equation"
      ],
      "rows": [
        {
          "cells_hi": [
            "Q12(a) प्लैटिनम, सोना व चाँदी का उपयोग आभूषण बनाने में क्यों होता है?",
            "ये अत्यधिक चमकीली, आघातवर्ध्य, तन्य तथा सबसे कम अभिक्रियाशील हैं।",
            "वायु/नमी से संक्षारित नहीं होतीं"
          ],
          "cells_en": [
            "Q12(a) Why are Pt, Au, Ag used for making jewellery?",
            "They are highly lustrous, malleable, ductile, and least reactive.",
            "Do not corrode in air or moisture"
          ]
        },
        {
          "cells_hi": [
            "Q12(c) एल्युमिनियम अत्यंत सक्रिय होने पर भी खाना पकाने के बर्तन क्यों बनाते हैं?",
            "यह वायु से क्रिया कर अपने ऊपर Al₂O₃ की मजबूत सुरक्षा परत बना लेता है।",
            "ऊष्मा का उत्तम चालक व आगे संक्षारण रुकता है"
          ],
          "cells_en": [
            "Q12(c) Why is reactive Aluminium used for cooking utensils?",
            "It forms a tough protective Al₂O₃ layer preventing further corrosion.",
            "Good heat conductor & self-protecting oxide coat"
          ]
        },
        {
          "cells_hi": [
            "Q13 नींबू या इमली के रस से मलीन ताँबे के बर्तन क्यों चमक जाते हैं?",
            "खट्टे रस का अम्ल ताँबे पर जमी क्षारीय कॉपर कार्बोनेट की हरी परत को घोल देता है।",
            "अम्ल + क्षारीय परत → उदासीनीकरण"
          ],
          "cells_en": [
            "Q13 Why do lemon or tamarind clean tarnished copper vessels?",
            "Citric/tartaric acid dissolves the basic green copper carbonate coat.",
            "Acid neutralises basic green tarnish"
          ]
        },
        {
          "cells_hi": [
            "Q16 गर्म जल का टैंक बनाने में ताँबे का उपयोग होता है पर इस्पात का नहीं, क्यों?",
            "ताँबा ठंडे, गर्म जल या भाप किसी से क्रिया नहीं करता; इस्पात (लोहा) भाप से क्रिया करता है।",
            "3Fe + 4H₂O(g) → Fe₃O₄ + 4H₂ (Cu नहीं करता)"
          ],
          "cells_en": [
            "Q16 Why is copper used for hot water tanks instead of steel?",
            "Copper does not react even with steam, whereas iron in steel reacts with steam.",
            "Cu is below H in reactivity series"
          ]
        },
        {
          "cells_hi": [
            "Q14 रासायनिक गुणधर्मों के आधार पर धातु व अधातु में 3 अंतर लिखें।",
            "धातु क्षारीय ऑक्साइड व धनायन बनाती है तथा अम्ल से H₂ देती है; अधातु इसके विपरीत।",
            "धातु = अपचायक; अधातु = उपचायक"
          ],
          "cells_en": [
            "Q14 Differentiate metals and non-metals on 3 chemical properties.",
            "Metals form basic oxides, cations, and liberate H₂ with acids; non-metals do opposite.",
            "Metals lose e⁻; non-metals gain e⁻"
          ]
        }
      ]
    },
    "concept_md_hi": "### NCERT अभ्यास प्रश्न 1–11 के त्वरित हल\n- **प्रश्न 1:** कौन-सा युगल विस्थापन अभिक्रिया प्रदर्शित करेगा? उत्तर: **$AgNO_3$ विलयन एवं कॉपर धातु** (क्योंकि $Cu$, $Ag$ से अधिक सक्रिय है)।\n- **प्रश्न 2:** लोहे के फ्राइंग पैन को जंग से बचाने की उपयुक्त विधि: **जिंक की परत चढ़ाकर (यशदलेपन)**।\n- **प्रश्न 3:** कोई धातु ऑक्सीजन से अभिक्रिया कर उच्च गलनांक वाला जल-विलेय यौगिक बनाती है — वह तत्व है **कैल्सियम ($Ca$)** ($CaO$ जल में घुलकर $Ca(OH)_2$ देता है)।\n- **प्रश्न 4:** खाद्य पदार्थ के डिब्बों पर जिंक की बजाय टिन का लेप क्यों होता है? उत्तर: क्योंकि **टिन की अपेक्षा जिंक अधिक अभिक्रियाशील** है और भोजन के अम्ल से क्रिया कर सकता है।\n- **प्रश्न 7:** दो धातुओं के नाम जो तनु अम्ल से $H_2$ विस्थापित करें ($Zn, Fe$) तथा दो जो न करें ($Cu, Ag$)।",
    "concept_md_en": "### Quick Solutions to NCERT Q1–Q11\n- **Q1:** Which pair gives displacement reaction? Answer: **$AgNO_3$ solution and copper metal** (since $Cu$ is more reactive than $Ag$).\n- **Q2:** Best method to prevent iron frying pan from rusting: **Applying a coating of zinc (Galvanisation)**.\n- **Q3:** Element reacting with oxygen to give a high-melting water-soluble compound is **Calcium ($Ca$)** ($CaO$ dissolves to form $Ca(OH)_2$).\n- **Q4:** Food cans are coated with tin and not zinc because **zinc is more reactive than tin** and may react with acidic food.\n- **Q7:** Two metals displacing $H_2$ from dilute acids ($Zn, Fe$) and two that cannot ($Cu, Ag$).",
    "exam_tip_hi": "NCERT प्रश्न 4 (खाद्य डिब्बों पर टिन बनाम जिंक) और प्रश्न 12(c) (एल्युमिनियम के बर्तन) BSEB में लगभग हर दूसरे साल आते हैं!",
    "exam_tip_en": "NCERT Q4 (tin vs zinc on food cans) and Q12(c) (aluminium utensils) appear in BSEB nearly every alternate year!",
    "glossary_terms": [
      {
        "term_hi": "एनोडीकरण (Anodising)",
        "term_en": "Anodising",
        "pronunciation_hi": "एनोडाइजिंग",
        "definition_hi": "एल्युमिनियम पर Al₂O₃ की मोटी सुरक्षा ऑक्साइड परत चढ़ाने की विद्युत प्रक्रिया।",
        "definition_en": "Process of forming a thick protective Al₂O₃ oxide layer on aluminium."
      },
      {
        "term_hi": "खनिज (Mineral)",
        "term_en": "Mineral",
        "pronunciation_hi": "मिनरल",
        "definition_hi": "पृथ्वी की भूपर्पटी में प्राकृतिक रूप से पाए जाने वाले तत्व या यौगिक।",
        "definition_en": "Elements or compounds occurring naturally in Earth’s crust."
      }
    ],
    "quick_check": {
      "q_hi": "क्या सभी खनिज अयस्क होते हैं, या सभी अयस्क खनिज होते हैं?",
      "q_en": "Are all minerals ores, or are all ores minerals?",
      "answer_hi": "सभी अयस्क खनिज होते हैं, परंतु सभी खनिज अयस्क नहीं होते।",
      "answer_en": "All ores are minerals, but all minerals are not ores."
    }
  },
  {
    "id": "sci3-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड विगत वर्षों के प्रश्न (BSEB PYQ 2018–2025 मास्टर बैंक)",
    "heading_en": "6. Bihar Board Previous Years Questions (BSEB PYQ 2018–2025 Master Bank)",
    "analogy_hi": "अध्याय 3 से बिहार बोर्ड का फेवरिट पैटर्न: **अपवाद धातु/अधातु, अयस्क (बॉक्साइट/सिनेबार), पीतल-काँसा-अमलगम, भर्जन बनाम निस्तापन, और आयनिक यौगिकों के गुण**!",
    "analogy_en": "BSEB’s signature pattern for Chapter 3: **metal/non-metal exceptions, ores (bauxite/cinnabar), brass/bronze/amalgam, roasting vs calcination, and properties of ionic compounds**!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB कक्षा 10 विज्ञान अध्याय 3 — विगत वर्षों के प्रश्न (2018–2025)",
      "title_en": "BSEB Class 10 Science Ch 3 — Previous Year Questions (2018–2025)",
      "headers_hi": [
        "वर्ष व अंक",
        "पूछा गया प्रश्न",
        "सटीक बोर्ड उत्तर कुंजी"
      ],
      "headers_en": [
        "Year & Marks",
        "Asked Question",
        "Exact Board Answer Key"
      ],
      "rows": [
        {
          "cells_hi": [
            "BSEB 2025 (1M)",
            "कमरे के ताप पर द्रव अवस्था में रहने वाली अधातु कौन-सी है?",
            "ब्रोमीन (Br) [यदि धातु पूछे तो पारा Hg]"
          ],
          "cells_en": [
            "BSEB 2025 (1M)",
            "Which non-metal is liquid at room temperature?",
            "Bromine (Br) [Mercury Hg if metal is asked]"
          ]
        },
        {
          "cells_hi": [
            "BSEB 2024 (1M)",
            "बॉक्साइट किस धातु का महत्वपूर्ण अयस्क है?",
            "एल्युमिनियम (Al) — सूत्र Al₂O₃·2H₂O"
          ],
          "cells_en": [
            "BSEB 2024 (1M)",
            "Bauxite is the chief ore of which metal?",
            "Aluminium (Al) — formula Al₂O₃·2H₂O"
          ]
        },
        {
          "cells_hi": [
            "BSEB 2024 (1M)",
            "पीतल (Brass) किसकी मिश्रधातु है?",
            "ताँबा (Cu) और जस्ता (Zn)"
          ],
          "cells_en": [
            "BSEB 2024 (1M)",
            "Brass is an alloy of which metals?",
            "Copper (Cu) and Zinc (Zn)"
          ]
        },
        {
          "cells_hi": [
            "BSEB 2023 (1M)",
            "कौन-सी धातु चाकू से आसानी से काटी जा सकती है?",
            "सोडियम (Na), पोटैशियम (K) या लिथियम (Li)"
          ],
          "cells_en": [
            "BSEB 2023 (1M)",
            "Which metal can be easily cut with a knife?",
            "Sodium (Na), Potassium (K), or Lithium (Li)"
          ]
        },
        {
          "cells_hi": [
            "BSEB 2022 (2M)",
            "उभयधर्मी ऑक्साइड किसे कहते हैं? दो उदाहरण दें।",
            "अम्ल व क्षार दोनों से क्रिया करने वाले ऑक्साइड: Al₂O₃ व ZnO"
          ],
          "cells_en": [
            "BSEB 2022 (2M)",
            "What are amphoteric oxides? Give two examples.",
            "Oxides reacting with both acids & bases: Al₂O₃ and ZnO"
          ]
        },
        {
          "cells_hi": [
            "BSEB 2021 (1M)",
            "शुद्ध सोना कितने कैरेट का होता है?",
            "24 कैरेट (आभूषण के लिए 22 कैरेट)"
          ],
          "cells_en": [
            "BSEB 2021 (1M)",
            "Pure gold is how many carats?",
            "24 carats (22 carats for jewellery)"
          ]
        },
        {
          "cells_hi": [
            "BSEB 2020 (2M)",
            "भर्जन (Roasting) और निस्तापन (Calcination) में दो अंतर लिखें।",
            "भर्जन: सल्फाइड अयस्क + अधिक वायु; निस्तापन: कार्बोनेट अयस्क + सीमित वायु"
          ],
          "cells_en": [
            "BSEB 2020 (2M)",
            "State two differences between Roasting and Calcination.",
            "Roasting: sulphide ore + excess air; Calcination: carbonate ore + limited air"
          ]
        },
        {
          "cells_hi": [
            "BSEB 2019 (5M)",
            "रासायनिक गुणों के आधार पर धातु और अधातु में अंतर स्पष्ट करें तथा लोहे को जंग से बचाने के उपाय लिखें।",
            "5 रासायनिक अंतर + पेंट, ग्रीस, यशदलेपन व मिश्रधातु उपाय"
          ],
          "cells_en": [
            "BSEB 2019 (5M)",
            "Distinguish metals & non-metals chemically and list rust prevention methods.",
            "5 chemical differences + painting, greasing, galvanising & alloying"
          ]
        }
      ]
    },
    "concept_md_hi": "### 2026 बोर्ड परीक्षा संभावित हाई-यील्ड प्रश्न\n1. **1M OMR:** सिनेबार ($HgS$), एक्वा रेजिया ($3HCl:1HNO_3$), सबसे तन्य धातु (सोना), विद्युत का सुचालक अधातु (ग्रेफाइट), अमलगम ($Hg$)।\n2. **2M लघु:** आयनिक यौगिकों के गलनांक उच्च क्यों होते हैं? सोडियम को केरोसिन में क्यों डुबोकर रखते हैं?\n3. **5M दीर्घ:** ताँबे के विद्युत अपघटनी परिष्करण का नामांकित चित्र बनाकर कार्यविधि समझाएँ।",
    "concept_md_en": "### High-Yield Predicted Questions for 2026\n1. **1M OMR:** Cinnabar ($HgS$), Aqua Regia ($3HCl:1HNO_3$), most ductile metal (Gold), conducting non-metal (Graphite), Amalgam ($Hg$).\n2. **2M Short:** Why do ionic compounds have high melting points? Why is sodium stored in kerosene?\n3. **5M Long:** Explain electrolytic refining of copper with a clean labelled diagram.",
    "exam_tip_hi": "ध्यान दें: प्रश्न ध्यान से पढ़ें — \"द्रव **धातु**\" पूछे तो **पारा (Hg)**, और \"द्रव **अधातु**\" पूछे तो **ब्रोमीन (Br)**!",
    "exam_tip_en": "Read carefully: Liquid **metal** = **Mercury (Hg)**, Liquid **non-metal** = **Bromine (Br)**!",
    "glossary_terms": [
      {
        "term_hi": "सिनेबार (Cinnabar)",
        "term_en": "Cinnabar (HgS)",
        "pronunciation_hi": "सिनेबार",
        "definition_hi": "मरकरी (पारा) का प्रमुख सल्फाइड अयस्क जिसका सूत्र HgS है।",
        "definition_en": "Chief sulphide ore of mercury with chemical formula HgS."
      },
      {
        "term_hi": "बॉक्साइट (Bauxite)",
        "term_en": "Bauxite",
        "pronunciation_hi": "बॉक्साइट",
        "definition_hi": "एल्युमिनियम का प्रमुख अयस्क (Al₂O₃·2H₂O)।",
        "definition_en": "Principal ore of aluminium (Al₂O₃·2H₂O)."
      }
    ],
    "quick_check": {
      "q_hi": "अमलगम (Amalgam) में कौन-सी एक धातु का होना अनिवार्य है?",
      "q_en": "Which single metal must be present in every Amalgam?",
      "answer_hi": "पारा (Mercury, Hg)।",
      "answer_en": "Mercury (Hg)."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [
    {
      "latex": "Al_2O_3 + 6HCl \\rightarrow 2AlCl_3 + 3H_2O",
      "label_hi": "उभयधर्मी ऑक्साइड + अम्ल",
      "label_en": "Amphoteric Oxide + Acid"
    },
    {
      "latex": "Al_2O_3 + 2NaOH \\rightarrow 2NaAlO_2 + H_2O",
      "label_hi": "उभयधर्मी ऑक्साइड + क्षार",
      "label_en": "Amphoteric Oxide + Base"
    },
    {
      "latex": "2ZnS + 3O_2 \\xrightarrow{\\Delta} 2ZnO + 2SO_2",
      "label_hi": "भर्जन (Roasting)",
      "label_en": "Roasting of Sulphide Ore"
    },
    {
      "latex": "ZnCO_3 \\xrightarrow{\\Delta} ZnO + CO_2",
      "label_hi": "निस्तापन (Calcination)",
      "label_en": "Calcination of Carbonate Ore"
    },
    {
      "latex": "Fe_2O_3 + 2Al \\rightarrow 2Fe + Al_2O_3 + \\text{Heat}",
      "label_hi": "थर्मिट अभिक्रिया",
      "label_en": "Thermite Reaction"
    }
  ],
  "key_dates_or_facts": [
    {
      "tag": "Hg / Br",
      "fact_hi": "पारा (Hg) एकमात्र द्रव धातु तथा ब्रोमीन (Br) एकमात्र द्रव अधातु है।",
      "fact_en": "Mercury (Hg) is the only liquid metal; Bromine (Br) is the only liquid non-metal."
    },
    {
      "tag": "3:1 Ratio",
      "fact_hi": "एक्वा रेजिया = 3 भाग सांद्र HCl + 1 भाग सांद्र HNO₃।",
      "fact_en": "Aqua Regia = 3 parts conc. HCl + 1 part conc. HNO₃."
    },
    {
      "tag": "Alloys",
      "fact_hi": "पीतल = Cu+Zn, काँसा = Cu+Sn, सोल्डर = Pb+Sn, अमलगम = Hg युक्त।",
      "fact_en": "Brass = Cu+Zn, Bronze = Cu+Sn, Solder = Pb+Sn, Amalgam = contains Hg."
    },
    {
      "tag": "24 / 22 Carat",
      "fact_hi": "शुद्ध सोना 24 कैरेट का होता है; आभूषण 22 कैरेट सोने के बनते हैं।",
      "fact_en": "Pure gold is 24 carats; jewellery is crafted from 22-carat gold."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "द्रव धातु (Hg) और द्रव अधातु (Br) को आपस में उलट देना।",
      "mistake_en": "Confusing liquid metal (Hg) with liquid non-metal (Br).",
      "fix_hi": "थर्मामीटर में पारा (धातु) चमकता है; ब्रोमीन लाल-भूरी द्रव अधातु है।",
      "fix_en": "Thermometer mercury is the liquid metal; bromine is the liquid non-metal."
    },
    {
      "mistake_hi": "विद्युत परिष्करण में शुद्ध और अशुद्ध धातु के इलेक्ट्रोड बदल देना।",
      "mistake_en": "Swapping pure and impure electrodes in electrolytic refining.",
      "fix_hi": "याद रखें: अशुद्ध (Impure) = एनोड (+), शुद्ध (Pure) = कैथोड (−)।",
      "fix_en": "Remember: Impure = Anode (+), Pure = Cathode (−)."
    },
    {
      "mistake_hi": "एक्वा रेजिया में HCl और HNO₃ का अनुपात 1:3 लिख देना।",
      "mistake_en": "Writing Aqua Regia ratio as 1:3 instead of 3:1.",
      "fix_hi": "सांद्र HCl हमेशा 3 भाग और सांद्र HNO₃ हमेशा 1 भाग होता है (3HCl : 1HNO₃)।",
      "fix_en": "Concentrated HCl is always 3 parts and HNO₃ is 1 part (3HCl : 1HNO₃)."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "अपवाद धातु/अधातु, अयस्क व मिश्रधातु",
      "topic_en": "Exceptions, Ores & Alloys",
      "years": [
        "2020",
        "2021",
        "2023",
        "2024",
        "2025"
      ],
      "expected_marks": 3
    },
    {
      "topic_hi": "भर्जन बनाम निस्तापन व उभयधर्मी ऑक्साइड",
      "topic_en": "Roasting vs Calcination & Amphoteric Oxides",
      "years": [
        "2020",
        "2022",
        "2024"
      ],
      "expected_marks": 2
    },
    {
      "topic_hi": "विद्युत अपघटनी परिष्करण व धातु-अधातु रासायनिक अंतर",
      "topic_en": "Electrolytic Refining & Chemical Differences",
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
  'bseb-10-sci-ch3',
  3,
  'विद्यार्थी धातु-अधातु के अपवादों सहित गुण, सक्रियता श्रेणी, आयनिक बंधन, भर्जन/निस्तापन, विद्युत परिष्करण और प्रमुख मिश्रधातुओं को सटीक समीकरणों सहित समझ सकेंगे।',
  'Students will master properties & exceptions of metals/non-metals, reactivity series, ionic bonding, roasting/calcination, electrolytic refining, and major alloys.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "पीरियड 1: दैनिक वस्तुओं से भौतिक गुण, अपवाद व उभयधर्मी ऑक्साइड",
    "phase_en": "Period 1: Properties, Exceptions & Amphoteric Oxides",
    "teacher_action_hi": "ताँबे का तार, पेंसिल की नोंक (ग्रेफाइट) व एल्युमिनियम फॉयल दिखाकर गुण व अपवाद समझाएँ। श्यामपट्ट पर Al₂O₃ की HCl व NaOH दोनों से अभिक्रिया लिखवाएँ।",
    "teacher_action_en": "Show copper wire, pencil graphite, and aluminium foil to contrast properties and exceptions. Write both amphoteric reactions of Al₂O₃ on the board.",
    "student_check_hi": "अचानक प्रश्न: \"कौन-सी अधातु विद्युत की सुचालक है और कौन-सी चमकीली?\"",
    "student_check_en": "Cold-call check: \"Which non-metal conducts electricity and which one is lustrous?\""
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "पीरियड 2: सक्रियता श्रेणी, NaCl आयनिक बंधन व भर्जन-निस्तापन",
    "phase_en": "Period 2: Reactivity Series, Ionic Bonding & Roasting/Calcination",
    "teacher_action_hi": "\"केदार नाथ का माली...\" ट्रिक से सक्रियता श्रेणी याद करवाएँ। इलेक्ट्रॉन डॉट चित्र से NaCl व MgCl₂ का निर्माण दिखाएँ और ZnS (भर्जन) बनाम ZnCO₃ (निस्तापन) के समीकरण समझाएँ।",
    "teacher_action_en": "Teach the reactivity mnemonic, draw electron-dot transfer for NaCl & MgCl₂, and contrast ZnS roasting with ZnCO₃ calcination.",
    "student_check_hi": "त्वरित जाँच: \"आयनिक यौगिक ठोस अवस्था में बिजली क्यों नहीं चलाते?\"",
    "student_check_en": "Quick check: \"Why do ionic compounds not conduct electricity in solid state?\""
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "पीरियड 3: विद्युत अपघटनी परिष्करण, थर्मिट, मिश्रधातु व PYQ ड्रिल",
    "phase_en": "Period 3: Electrolytic Refining, Thermite, Alloys & PYQ Drill",
    "teacher_action_hi": "बोर्ड पर कॉपर परिष्करण का स्वच्छ चित्र बनाएँ (अशुद्ध एनोड, शुद्ध कैथोड, एनोड पंक)। थर्मिट समीकरण व पीतल-काँसा-सोल्डर-अमलगम तालिका दोहराएँ।",
    "teacher_action_en": "Draw copper electrolytic refining on the board. Revise thermite welding and the alloy table (brass, bronze, solder, amalgam).",
    "student_check_hi": "अंतिम जाँच: \"विद्युत परिष्करण में अशुद्ध धातु को किस इलेक्ट्रोड पर जोड़ते हैं?\"",
    "student_check_en": "Exit check: \"Which electrode holds the impure metal in electrolytic refining?\""
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "सुपर-हॉट अपवाद व अयस्क",
    "heading_en": "High-Yield Exceptions & Ores",
    "points_hi": [
      "द्रव धातु = Hg · द्रव अधातु = Br · सुचालक अधातु = ग्रेफाइट · चमकीली अधातु = आयोडीन",
      "बॉक्साइट = Al · सिनेबार = Hg · हेमेटाइट = Fe",
      "एक्वा रेजिया = 3 भाग सांद्र HCl + 1 भाग सांद्र HNO₃"
    ],
    "points_en": [
      "Liquid metal = Hg · Liquid non-metal = Br · Conducting non-metal = Graphite · Lustrous = Iodine",
      "Bauxite = Al · Cinnabar = Hg · Haematite = Fe",
      "Aqua Regia = 3 parts conc. HCl + 1 part conc. HNO₃"
    ]
  },
  {
    "heading_hi": "धातुकर्म व मिश्रधातु बॉक्स",
    "heading_en": "Metallurgy & Alloys Box",
    "points_hi": [
      "भर्जन: 2ZnS + 3O₂ → 2ZnO + 2SO₂ (अधिक वायु)",
      "निस्तापन: ZnCO₃ → ZnO + CO₂ (सीमित वायु)",
      "पीतल (Cu+Zn) · काँसा (Cu+Sn) · सोल्डर (Pb+Sn) · अमलगम (Hg)"
    ],
    "points_en": [
      "Roasting: 2ZnS + 3O₂ → 2ZnO + 2SO₂ (Excess air)",
      "Calcination: ZnCO₃ → ZnO + CO₂ (Limited air)",
      "Brass (Cu+Zn) · Bronze (Cu+Sn) · Solder (Pb+Sn) · Amalgam (Hg)"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "शून्य-लागत \"सक्रियता सीढ़ी\" पंक्ति खेल",
    "title_en": "Zero-Cost \"Reactivity Ladder\" Line-Up Game",
    "materials_hi": "10 छात्रों के हाथ में धातु चिह्न (K, Na, Ca, Mg, Al, Zn, Fe, H, Cu, Au) की कागज़ पर्ची।",
    "materials_en": "10 paper slips with metal symbols (K, Na, Ca, Mg, Al, Zn, Fe, H, Cu, Au).",
    "steps_hi": "छात्रों को सबसे सक्रिय से सबसे कम सक्रिय क्रम में खड़ा करें। फिर शिक्षक दो धातुओं के नाम लें — दायाँ या बायाँ छात्र बताए कि विस्थापन होगा या नहीं!",
    "steps_en": "Students line up from K to Au. Teacher calls pairs (e.g., Fe + CuSO₄ or Cu + FeSO₄) and students immediately declare whether displacement occurs."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "धातु-अधातु के 6 प्रसिद्ध अपवाद और 5 मिश्रधातुओं के घटक कॉपी में सारणीबद्ध करें।",
    "task_en": "Tabulate 6 metal/non-metal exceptions and compositions of 5 major alloys."
  },
  {
    "level": "BOARD",
    "task_hi": "इलेक्ट्रॉन स्थानांतरण द्वारा Na₂O और MgO का निर्माण दर्शाएँ तथा भर्जन व निस्तापन में 3 अंतर लिखें।",
    "task_en": "Show formation of Na₂O and MgO by electron transfer and write 3 differences between roasting and calcination."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "ताँबे के विद्युत अपघटनी परिष्करण का स्वच्छ नामांकित चित्र बनाएँ और एनोड व कैथोड पर होने वाली अभिक्रियाएँ लिखें।",
    "task_en": "Draw a neat labelled diagram of electrolytic refining of copper with anode and cathode reactions."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र सोचते हैं कि सभी धातुएँ कठोर होती हैं और सभी अधातुएँ विद्युत की कुचालक।",
    "misconception_en": "Students believe all metals are hard and all non-metals are insulators.",
    "correction_hi": "सोडियम/पोटैशियम चाकू से कटने जितनी मुलायम हैं, और ग्रेफाइट (अधातु) उत्तम विद्युत चालक है।",
    "correction_en": "Sodium/potassium are soft enough to cut with a knife, and graphite (non-metal) conducts electricity well."
  },
  {
    "misconception_hi": "छात्र भर्जन और निस्तापन की वायु शर्त उलट देते हैं।",
    "misconception_en": "Students swap the air conditions for roasting and calcination.",
    "correction_hi": "भर्जन (Roasting — जैसे खुली हवा में भूनना) = अधिक वायु (सल्फाइड); निस्तापन = सीमित वायु (कार्बोनेट)।",
    "correction_en": "Roasting (open air) = excess air for sulphides; Calcination = limited air for carbonates."
  },
  {
    "misconception_hi": "छात्र समझते हैं कि 24-कैरेट शुद्ध सोने से सबसे मजबूत गहने बनते हैं।",
    "misconception_en": "Students assume 24-carat pure gold makes the strongest jewellery.",
    "correction_hi": "24-कैरेट सोना बहुत नरम होता है; कठोरता के लिए 2 भाग ताँबा/चाँदी मिलाकर 22-कैरेट सोना बनाया जाता है।",
    "correction_en": "24-carat gold is too soft; alloying 2 parts copper or silver gives durable 22-carat jewellery."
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
    '10000022-0003-4000-8000-000000000001', 'bseb-10-sci', 'bseb-10-sci-ch3', 'Metal Non-metal Exceptions', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2025',
    'धातु और अधातु के 5 सबसे प्रसिद्ध बोर्ड अपवाद याद करें।',
    'Memorise the 5 most famous BSEB exceptions of metals and non-metals.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "द्रव धातु, द्रव अधातु, सुचालक अधातु, चमकीली अधातु और चाकू से कटने वाली धातुएँ कौन-सी हैं?",
  "front_en": "Name the liquid metal, liquid non-metal, conducting non-metal, lustrous non-metal, and knife-cut metals.",
  "back_hi": "द्रव धातु = पारा (Hg) · द्रव अधातु = ब्रोमीन (Br) · सुचालक अधातु = ग्रेफाइट · चमकीली अधातु = आयोडीन · मुलायम धातुएँ = Li, Na, K",
  "back_en": "Liquid metal = Mercury (Hg) · Liquid non-metal = Bromine (Br) · Conducting = Graphite · Lustrous = Iodine · Soft metals = Li, Na, K",
  "pronunciation_hi": "मर्करी, ब्रोमीन, ग्रेफाइट, आयोडीन, लिथियम-सोडियम-पोटैशियम",
  "mnemonic_hi": "Hg-धातु, Br-अधातु, ग्रेफाइट-बिजली, आयोडीन-चमक, Li-Na-K-चाकू!",
  "mnemonic_en": "Hg-metal, Br-nonmetal, Graphite-current, Iodine-shine, Li-Na-K-knife!"
}$json$::jsonb,
    true
  ),
  (
    '10000022-0003-4000-8000-000000000002', 'bseb-10-sci', 'bseb-10-sci-ch3', 'Alloy Composition Flashcard', 'PRACTICE', 'FLASHCARD', 'BOARD', 'BSEB 2024',
    'पीतल, काँसा, सोल्डर और अमलगम के घटक तत्व तुरंत दोहराएँ।',
    'Quickly revise the constituent metals of Brass, Bronze, Solder, and Amalgam.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "पीतल (Brass), काँसा (Bronze), सोल्डर (Solder) और अमलगम (Amalgam) किन धातुओं से बनते हैं?",
  "front_en": "What are the constituents of Brass, Bronze, Solder, and Amalgam?",
  "back_hi": "पीतल = Cu + Zn · काँसा = Cu + Sn · सोल्डर = Pb + Sn · अमलगम = कोई धातु + पारा (Hg)",
  "back_en": "Brass = Cu + Zn · Bronze = Cu + Sn · Solder = Pb + Sn · Amalgam = any metal + Mercury (Hg)",
  "pronunciation_hi": "ब्रास, ब्रॉन्ज, सोल्डर, अमलगम",
  "mnemonic_hi": "पीतल = \"पिताजी\" (ताँबा + जिंक); काँसा = ताँबा + टिन; अमलगम = पारा पक्का!",
  "mnemonic_en": "Brass = Cu+Zn; Bronze = Cu+Sn (tin); Solder = Pb+Sn; Amalgam = always Hg!"
}$json$::jsonb,
    true
  ),
  (
    '10000022-0003-4000-8000-000000000003', 'bseb-10-sci', 'bseb-10-sci-ch3', 'Ores and Alloys Match', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2023',
    'अयस्कों और मिश्रधातुओं को उनके सही धातु/घटक से मिलाएँ:',
    'Match each ore or alloy with its correct metal or composition:',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "बाएँ स्तंभ के पदार्थ को दाएँ स्तंभ के सही उत्तर से जोड़ें",
  "instruction_en": "Match each item on the left with its correct partner on the right",
  "pairs": [
    {
      "id": "p1",
      "left_hi": "बॉक्साइट (Bauxite)",
      "left_en": "Bauxite",
      "right_hi": "एल्युमिनियम (Al) का अयस्क",
      "right_en": "Ore of Aluminium (Al)"
    },
    {
      "id": "p2",
      "left_hi": "सिनेबार (Cinnabar, HgS)",
      "left_en": "Cinnabar (HgS)",
      "right_hi": "पारा (Hg) का अयस्क",
      "right_en": "Ore of Mercury (Hg)"
    },
    {
      "id": "p3",
      "left_hi": "पीतल (Brass)",
      "left_en": "Brass",
      "right_hi": "ताँबा (Cu) + जस्ता (Zn)",
      "right_en": "Copper (Cu) + Zinc (Zn)"
    },
    {
      "id": "p4",
      "left_hi": "सोल्डर (Solder)",
      "left_en": "Solder",
      "right_hi": "सीसा (Pb) + टिन (Sn)",
      "right_en": "Lead (Pb) + Tin (Sn)"
    },
    {
      "id": "p5",
      "left_hi": "एक्वा रेजिया (Aqua Regia)",
      "left_en": "Aqua Regia",
      "right_hi": "3 सांद्र HCl : 1 सांद्र HNO₃",
      "right_en": "3 conc. HCl : 1 conc. HNO₃"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000022-0003-4000-8000-000000000004', 'bseb-10-sci', 'bseb-10-sci-ch3', 'Electrolytic Refining Diagram', 'PRACTICE', 'DIAGRAM_LABEL', 'BOARD', 'BSEB 2024',
    'ताँबे के विद्युत अपघटनी परिष्करण के चित्र में अंकित भाग (1), (2), (3) और (4) को पहचानें:',
    'Identify labeled parts (1), (2), (3), and (4) in the electrolytic refining of copper:',
    NULL, NULL,
    'मोटी छड़ अशुद्ध एनोड (+) है, पतली पट्टी शुद्ध कैथोड (−) है, और तली में अशुद्धियाँ बैठती हैं।', 'Thick rod is impure anode (+), thin strip is pure cathode (−), and insoluble dirt settles underneath.',
    '(1) अशुद्ध कॉपर एनोड (+), (2) शुद्ध कॉपर कैथोड (−), (3) अम्लीकृत CuSO₄ विलयन, (4) एनोड पंक।', '(1) Impure copper anode (+), (2) Pure copper cathode (−), (3) Acidified CuSO₄ solution, (4) Anode mud.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "DIAGRAM_LABEL",
  "instruction_hi": "चित्र के चारों नामांकन बिंदुओं (1–4) का सही नाम चुनें",
  "instruction_en": "Select the correct label for each pin (1–4)",
  "diagram": {
    "type": "SVG_DIAGRAM",
    "title_hi": "विद्युत अपघटनी परिष्करण नामांकन",
    "title_en": "Label Electrolytic Refining of Copper",
    "caption_hi": "धनात्मक टर्मिनल बाईं मोटी छड़ से और ऋणात्मक टर्मिनल दाईं पतली पट्टी से जुड़ा है।",
    "caption_en": "Positive terminal connects to the thick left rod and negative to the thin right strip.",
    "viewBox": "0 0 560 250",
    "elements": [
      {
        "kind": "rect",
        "x": 110,
        "y": 65,
        "width": 340,
        "height": 150,
        "rx": 8,
        "fill": "#EFF6FF",
        "stroke": "#1E3A8A",
        "strokeWidth": 2.5
      },
      {
        "kind": "rect",
        "x": 116,
        "y": 95,
        "width": 328,
        "height": 114,
        "fill": "#BAE6FD"
      },
      {
        "kind": "rect",
        "x": 175,
        "y": 78,
        "width": 34,
        "height": 100,
        "fill": "#B45309",
        "stroke": "#78350F",
        "strokeWidth": 2
      },
      {
        "kind": "rect",
        "x": 365,
        "y": 78,
        "width": 14,
        "height": 100,
        "fill": "#F59E0B",
        "stroke": "#B45309",
        "strokeWidth": 2
      },
      {
        "kind": "ellipse",
        "cx": 192,
        "cy": 198,
        "rx": 32,
        "ry": 8,
        "fill": "#475569"
      },
      {
        "kind": "line",
        "x1": 192,
        "y1": 78,
        "x2": 192,
        "y2": 32,
        "stroke": "#DC2626",
        "strokeWidth": 2
      },
      {
        "kind": "line",
        "x1": 372,
        "y1": 78,
        "x2": 372,
        "y2": 32,
        "stroke": "#1E3A8A",
        "strokeWidth": 2
      },
      {
        "kind": "line",
        "x1": 192,
        "y1": 32,
        "x2": 372,
        "y2": 32,
        "stroke": "#0F172A",
        "strokeWidth": 2
      },
      {
        "kind": "circle",
        "cx": 192,
        "cy": 125,
        "r": 8,
        "fill": "#DC2626"
      },
      {
        "kind": "circle",
        "cx": 372,
        "cy": 125,
        "r": 8,
        "fill": "#059669"
      },
      {
        "kind": "circle",
        "cx": 280,
        "cy": 155,
        "r": 8,
        "fill": "#1E3A8A"
      },
      {
        "kind": "circle",
        "cx": 192,
        "cy": 198,
        "r": 8,
        "fill": "#D97706"
      },
      {
        "kind": "label",
        "x": 192,
        "y": 20,
        "text_hi": "बैटरी (+ बायाँ / − दायाँ)",
        "text_en": "Battery (+ Left / − Right)",
        "fill": "#0F172A",
        "fontSize": 12,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "label",
        "x": 155,
        "y": 129,
        "text_hi": "(1)",
        "text_en": "(1)",
        "fill": "#DC2626",
        "fontSize": 13,
        "anchor": "end",
        "bold": true
      },
      {
        "kind": "label",
        "x": 396,
        "y": 129,
        "text_hi": "(2)",
        "text_en": "(2)",
        "fill": "#059669",
        "fontSize": 13,
        "anchor": "start",
        "bold": true
      },
      {
        "kind": "label",
        "x": 280,
        "y": 140,
        "text_hi": "(3)",
        "text_en": "(3)",
        "fill": "#1E3A8A",
        "fontSize": 13,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "label",
        "x": 192,
        "y": 234,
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
      "x": 192,
      "y": 125,
      "label_code": "1",
      "answer_hi": "अशुद्ध कॉपर एनोड (+)",
      "answer_en": "Impure Copper Anode (+)",
      "options_hi": [
        "अशुद्ध कॉपर एनोड (+)",
        "शुद्ध कॉपर कैथोड (−)",
        "अम्लीकृत CuSO₄ विलयन",
        "एनोड पंक (अशुद्धियाँ)"
      ],
      "options_en": [
        "Impure Copper Anode (+)",
        "Pure Copper Cathode (−)",
        "Acidified CuSO₄ solution",
        "Anode Mud (Impurities)"
      ]
    },
    {
      "id": "h2",
      "x": 372,
      "y": 125,
      "label_code": "2",
      "answer_hi": "शुद्ध कॉपर कैथोड (−)",
      "answer_en": "Pure Copper Cathode (−)",
      "options_hi": [
        "अशुद्ध कॉपर एनोड (+)",
        "शुद्ध कॉपर कैथोड (−)",
        "अम्लीकृत CuSO₄ विलयन",
        "एनोड पंक (अशुद्धियाँ)"
      ],
      "options_en": [
        "Impure Copper Anode (+)",
        "Pure Copper Cathode (−)",
        "Acidified CuSO₄ solution",
        "Anode Mud (Impurities)"
      ]
    },
    {
      "id": "h3",
      "x": 280,
      "y": 155,
      "label_code": "3",
      "answer_hi": "अम्लीकृत CuSO₄ विलयन",
      "answer_en": "Acidified CuSO₄ solution",
      "options_hi": [
        "अशुद्ध कॉपर एनोड (+)",
        "शुद्ध कॉपर कैथोड (−)",
        "अम्लीकृत CuSO₄ विलयन",
        "एनोड पंक (अशुद्धियाँ)"
      ],
      "options_en": [
        "Impure Copper Anode (+)",
        "Pure Copper Cathode (−)",
        "Acidified CuSO₄ solution",
        "Anode Mud (Impurities)"
      ]
    },
    {
      "id": "h4",
      "x": 192,
      "y": 198,
      "label_code": "4",
      "answer_hi": "एनोड पंक (अशुद्धियाँ)",
      "answer_en": "Anode Mud (Impurities)",
      "options_hi": [
        "अशुद्ध कॉपर एनोड (+)",
        "शुद्ध कॉपर कैथोड (−)",
        "अम्लीकृत CuSO₄ विलयन",
        "एनोड पंक (अशुद्धियाँ)"
      ],
      "options_en": [
        "Impure Copper Anode (+)",
        "Pure Copper Cathode (−)",
        "Acidified CuSO₄ solution",
        "Anode Mud (Impurities)"
      ]
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000022-0003-4000-8000-000000000005', 'bseb-10-sci', 'bseb-10-sci-ch3', 'Thermite Equation Builder', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB 2023',
    'रेल की पटरी जोड़ने वाली थर्मिट अभिक्रिया का संतुलित समीकरण क्रम से सजाएँ:',
    'Arrange the tokens to construct the balanced Thermite welding equation:',
    NULL, NULL,
    'आयरन(III) ऑक्साइड की एल्युमिनियम से अभिक्रिया द्वारा पिघला लोहा (2Fe) और Al₂O₃ बनते हैं।', 'Iron(III) oxide reacts with aluminium to yield molten iron (2Fe) and Al₂O₃.',
    'Fe₂O₃ + 2Al → 2Fe + Al₂O₃ (अत्यधिक ऊष्माक्षेपी विस्थापन अभिक्रिया)।', 'Fe₂O₃ + 2Al → 2Fe + Al₂O₃ (highly exothermic displacement reaction).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "थर्मिट अभिक्रिया का संतुलित समीकरण बनाएँ",
  "prompt_en": "Build the balanced Thermite reaction",
  "grammar_formula": "Iron(III) Oxide + Aluminium → Molten Iron + Aluminium Oxide",
  "tokens": [
    "Fe₂O₃",
    "+",
    "2Al",
    "→",
    "2Fe",
    "+",
    "Al₂O₃"
  ],
  "distractors": [
    "FeO",
    "3Al",
    "CuO"
  ],
  "correct_sentence": "Fe₂O₃ + 2Al → 2Fe + Al₂O₃",
  "pronunciation_hi": "एफ-ई-टू-ओ-थ्री प्लस टू ए-एल गिव्स टू एफ-ई प्लस ए-एल-टू-ओ-थ्री"
}$json$::jsonb,
    true
  ),
  (
    '10000022-0003-4000-8000-000000000006', 'bseb-10-sci', 'bseb-10-sci-ch3', 'Railway Track Thermite Welding', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2024',
    'पटना-गया रेलखंड की पटरी में दरार जोड़ने के लिए इंजीनियर किस रासायनिक मिश्रण का उपयोग करेंगे?',
    'Which chemical mixture will railway engineers ignite to weld a cracked rail on the Patna–Gaya line?',
    NULL, NULL,
    'इसमें अधिक सक्रिय धातु आयरन ऑक्साइड से पिघला हुआ लोहा मुक्त करती है।', 'A more reactive metal displaces molten iron from iron(III) oxide.',
    'थर्मिट अभिक्रिया (Fe₂O₃ + 2Al) से अत्यधिक ऊष्मा के साथ गलित लोहा प्राप्त होता है जो पटरी की दरार भर देता है।', 'The Thermite mixture (Fe₂O₃ + 2Al) produces intense heat and molten iron that welds the rail crack.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "PROMPT_BUILDER",
  "scene_title_hi": "बिहार रेलवे ट्रैक वेल्डिंग लैब",
  "scene_title_en": "Bihar Railway Track Welding Lab",
  "prompt_hi": "इंजीनियर को मौके पर ही पिघला हुआ लोहा पैदा कर रेल की दरार जोड़नी है। सही अभिक्रिया चुनें:",
  "prompt_en": "The engineer needs molten iron on-site to weld a rail crack. Choose the right reaction:",
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "CuSO₄ + Fe (नीला थोथा और लोहा)",
      "label_en": "CuSO₄ + Fe (Blue vitriol and iron)"
    },
    {
      "id": "c2",
      "icon": "PenTool",
      "label_hi": "CaCO₃ का तापन (निस्तापन)",
      "label_en": "Heating CaCO₃ (Calcination)"
    },
    {
      "id": "c3",
      "icon": "Sparkles",
      "label_hi": "Fe₂O₃ + 2Al (थर्मिट अभिक्रिया — गलित लोहा)",
      "label_en": "Fe₂O₃ + 2Al (Thermite reaction — molten iron)"
    },
    {
      "id": "c4",
      "icon": "Search",
      "label_hi": "NaCl + H₂O (साधारण नमक का घोल)",
      "label_en": "NaCl + H₂O (Common salt solution)"
    }
  ],
  "correct_choice_id": "c3"
}$json$::jsonb,
    true
  ),
  (
    '10000022-0003-4000-8000-000000000007', 'bseb-10-sci', 'bseb-10-sci-ch3', 'Liquid Non-metal', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2025',
    'कमरे के ताप पर द्रव अवस्था में पाई जाने वाली अधातु कौन-सी है?',
    'Which non-metal exists in liquid state at room temperature?',
    $json$[{"key":"A","text_hi":"ब्रोमीन (Br)","text_en":"Bromine (Br)"},{"key":"B","text_hi":"पारा (Hg)","text_en":"Mercury (Hg)"},{"key":"C","text_hi":"ताँबा (Cu)","text_en":"Copper (Cu)"},{"key":"D","text_hi":"एल्युमिनियम (Al)","text_en":"Aluminium (Al)"}]$json$::jsonb, 'A',
    'प्रश्न में "अधातु" पूछा गया है, धातु नहीं!', 'Notice the question asks for a non-metal, not a metal!',
    'ब्रोमीन (Br) एकमात्र द्रव अधातु है, जबकि पारा (Hg) एकमात्र द्रव धातु है।', 'Bromine (Br) is the only liquid non-metal, while mercury (Hg) is the liquid metal.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0003-4000-8000-000000000008', 'bseb-10-sci', 'bseb-10-sci-ch3', 'Bauxite Ore', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'बॉक्साइट (Bauxite) निम्नलिखित में से किस धातु का प्रमुख अयस्क है?',
    'Bauxite is the chief ore of which of the following metals?',
    $json$[{"key":"A","text_hi":"लोहा (Fe)","text_en":"Iron (Fe)"},{"key":"B","text_hi":"एल्युमिनियम (Al)","text_en":"Aluminium (Al)"},{"key":"C","text_hi":"पारा (Hg)","text_en":"Mercury (Hg)"},{"key":"D","text_hi":"सोडियम (Na)","text_en":"Sodium (Na)"}]$json$::jsonb, 'B',
    'इसका सूत्र Al₂O₃·2H₂O है।', 'Its formula is Al₂O₃·2H₂O.',
    'बॉक्साइट एल्युमिनियम (Al) का मुख्य अयस्क है।', 'Bauxite (Al₂O₃·2H₂O) is the primary ore of aluminium.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0003-4000-8000-000000000009', 'bseb-10-sci', 'bseb-10-sci-ch3', 'Brass Alloy', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'पीतल (Brass) निम्नलिखित में से किन धातुओं की मिश्रधातु है?',
    'Brass is an alloy of which two metals?',
    $json$[{"key":"A","text_hi":"Cu तथा Sn","text_en":"Cu and Sn"},{"key":"B","text_hi":"Pb तथा Sn","text_en":"Pb and Sn"},{"key":"C","text_hi":"Cu तथा Zn","text_en":"Cu and Zn"},{"key":"D","text_hi":"Fe तथा Cr","text_en":"Fe and Cr"}]$json$::jsonb, 'C',
    '"पिताजी" ट्रिक याद करें (पीतल = ताँबा + जिंक)।', 'Remember: Brass contains Copper and Zinc.',
    'पीतल ताँबा (Cu) और जस्ता (Zn) की मिश्रधातु है, जबकि Cu + Sn काँसा है।', 'Brass is Copper (Cu) + Zinc (Zn), whereas Cu + Sn is Bronze.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0003-4000-8000-000000000010', 'bseb-10-sci', 'bseb-10-sci-ch3', 'Amphoteric Oxide MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2022',
    'निम्नलिखित में से कौन-सा एक उभयधर्मी ऑक्साइड (Amphoteric Oxide) है?',
    'Which of the following is an amphoteric oxide?',
    $json$[{"key":"A","text_hi":"Na₂O","text_en":"Na₂O"},{"key":"B","text_hi":"CaO","text_en":"CaO"},{"key":"C","text_hi":"SO₂","text_en":"SO₂"},{"key":"D","text_hi":"Al₂O₃","text_en":"Al₂O₃"}]$json$::jsonb, 'D',
    'यह अम्ल (HCl) और क्षार (NaOH) दोनों के साथ लवण और जल बनाता है।', 'It reacts with both HCl and NaOH to form salt and water.',
    'एल्युमिनियम ऑक्साइड (Al₂O₃) और जिंक ऑक्साइड (ZnO) उभयधर्मी ऑक्साइड हैं।', 'Aluminium oxide (Al₂O₃) and zinc oxide (ZnO) are amphoteric oxides.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0003-4000-8000-000000000011', 'bseb-10-sci', 'bseb-10-sci-ch3', 'Pure Gold Carat', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2021',
    'शुद्ध सोना कितने कैरेट का होता है?',
    'Pure gold is expressed as how many carats?',
    $json$[{"key":"A","text_hi":"24 कैरेट","text_en":"24 carats"},{"key":"B","text_hi":"22 कैरेट","text_en":"22 carats"},{"key":"C","text_hi":"20 कैरेट","text_en":"20 carats"},{"key":"D","text_hi":"18 कैरेट","text_en":"18 carats"}]$json$::jsonb, 'A',
    'आभूषण 22 कैरेट के बनते हैं, लेकिन शुद्ध सोना उससे अधिक कैरेट का होता है।', 'Jewellery is 22 carats, while pure gold has the maximum carat rating.',
    'शुद्ध सोना 24 कैरेट का होता है जो बहुत नरम होता है।', 'Pure gold is 24 carats and is too soft for making ornaments directly.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0003-4000-8000-000000000012', 'bseb-10-sci', 'bseb-10-sci-ch3', 'Conducting Non-metal', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2023',
    'निम्नलिखित में से कौन-सी अधातु विद्युत की सुचालक है?',
    'Which of the following non-metals is a good conductor of electricity?',
    $json$[{"key":"A","text_hi":"सल्फर","text_en":"Sulphur"},{"key":"B","text_hi":"ग्रेफाइट","text_en":"Graphite"},{"key":"C","text_hi":"फास्फोरस","text_en":"Phosphorus"},{"key":"D","text_hi":"आयोडीन","text_en":"Iodine"}]$json$::jsonb, 'B',
    'यह पेंसिल की नोंक में पाया जाने वाला कार्बन का अपरूप है।', 'It is the allotrope of carbon used in pencil lead.',
    'ग्रेफाइट में मुक्त इलेक्ट्रॉन होने के कारण यह अधातु होते हुए भी विद्युत का सुचालक है।', 'Graphite has free delocalised electrons, making it a conducting non-metal.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0003-4000-8000-000000000013', 'bseb-10-sci', 'bseb-10-sci-ch3', 'Food Cans Tin vs Zinc', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2022',
    'खाद्य पदार्थों के डिब्बों पर जिंक की बजाय टिन का लेप होता है, क्योंकि:',
    'Food cans are coated with tin and not with zinc because:',
    $json$[{"key":"A","text_hi":"टिन की अपेक्षा जिंक महंगा है","text_en":"Zinc is costlier than tin"},{"key":"B","text_hi":"टिन की अपेक्षा जिंक का गलनांक अधिक है","text_en":"Zinc has a higher melting point than tin"},{"key":"C","text_hi":"टिन की अपेक्षा जिंक अधिक अभिक्रियाशील है","text_en":"Zinc is more reactive than tin"},{"key":"D","text_hi":"टिन की अपेक्षा जिंक कम अभिक्रियाशील है","text_en":"Zinc is less reactive than tin"}]$json$::jsonb, 'C',
    'अधिक सक्रिय धातु भोजन के अम्लों से क्रिया कर सकती है।', 'A more reactive metal could react with food acids.',
    'जिंक, टिन की अपेक्षा अधिक अभिक्रियाशील है और भोजन से अभिक्रिया कर विषाक्त पदार्थ बना सकता है।', 'Zinc is more reactive than tin and can react with acidic components in food.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0003-4000-8000-000000000014', 'bseb-10-sci', 'bseb-10-sci-ch3', 'Aqua Regia Composition', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2025',
    'एक्वा रेजिया (अम्लराज) में सांद्र $HCl$ एवं सांद्र $HNO_3$ का सही अनुपात क्या होता है?',
    'What is the exact ratio of concentrated $HCl$ to concentrated $HNO_3$ in Aqua Regia?',
    $json$[{"key":"A","text_hi":"1 : 3","text_en":"1 : 3"},{"key":"B","text_hi":"1 : 1","text_en":"1 : 1"},{"key":"C","text_hi":"2 : 1","text_en":"2 : 1"},{"key":"D","text_hi":"3 : 1","text_en":"3 : 1"}]$json$::jsonb, 'D',
    'हाइड्रोक्लोरिक अम्ल की मात्रा नाइट्रिक अम्ल से तीन गुना होती है।', 'Hydrochloric acid is three times the volume of nitric acid.',
    'एक्वा रेजिया 3 भाग सांद्र HCl तथा 1 भाग सांद्र HNO₃ (3:1) का ताजा मिश्रण है।', 'Aqua Regia is freshly mixed 3 parts conc. HCl and 1 part conc. HNO₃ (3:1).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0003-4000-8000-000000000015', 'bseb-10-sci', 'bseb-10-sci-ch3', 'Cinnabar Ore', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2023',
    'सिनेबार ($HgS$) किस धातु का प्रमुख अयस्क है?',
    'Cinnabar ($HgS$) is the chief ore of which metal?',
    $json$[{"key":"A","text_hi":"पारा (Mercury)","text_en":"Mercury (Hg)"},{"key":"B","text_hi":"जस्ता (Zinc)","text_en":"Zinc (Zn)"},{"key":"C","text_hi":"ताँबा (Copper)","text_en":"Copper (Cu)"},{"key":"D","text_hi":"चाँदी (Silver)","text_en":"Silver (Ag)"}]$json$::jsonb, 'A',
    'इसके सूत्र HgS में धातु का रासायनिक प्रतीक छिपा है।', 'The metal symbol is right inside the formula HgS.',
    'सिनेबार (HgS) मरकरी (पारा) का मुख्य सल्फाइड अयस्क है।', 'Cinnabar (HgS) is the primary sulphide ore of mercury.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0003-4000-8000-000000000016', 'bseb-10-sci', 'bseb-10-sci-ch3', 'Amalgam Essential Metal', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2024',
    'किसी मिश्रधातु को अमलगम (Amalgam) तभी कहा जाता है जब उसमें एक धातु अनिवार्य रूप से हो:',
    'An alloy is called an Amalgam only when one of its constituent metals is:',
    $json$[{"key":"A","text_hi":"लोहा (Fe)","text_en":"Iron (Fe)"},{"key":"B","text_hi":"पारा (Hg)","text_en":"Mercury (Hg)"},{"key":"C","text_hi":"ताँबा (Cu)","text_en":"Copper (Cu)"},{"key":"D","text_hi":"टिन (Sn)","text_en":"Tin (Sn)"}]$json$::jsonb, 'B',
    'यह कमरे के ताप पर द्रव अवस्था में रहने वाली धातु है।', 'It is the liquid metal at room temperature.',
    'पारा (Hg) युक्त किसी भी मिश्रधातु को अमलगम कहते हैं (जैसे सोडियम अमलगम)।', 'Any alloy containing mercury (Hg) is termed an amalgam.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0003-4000-8000-000000000017', 'bseb-10-sci', 'bseb-10-sci-ch3', 'Silver Black Tarnish', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2022',
    'खुली वायु में कुछ दिन छोड़ने पर चाँदी की वस्तुएँ किस यौगिक के बनने के कारण काली पड़ जाती हैं?',
    'Silver articles turn black when left exposed to air due to the formation of:',
    $json$[{"key":"A","text_hi":"सिल्वर ऑक्साइड (Ag₂O)","text_en":"Silver oxide (Ag₂O)"},{"key":"B","text_hi":"सिल्वर कार्बोनेट (Ag₂CO₃)","text_en":"Silver carbonate (Ag₂CO₃)"},{"key":"C","text_hi":"सिल्वर सल्फाइड (Ag₂S)","text_en":"Silver sulphide (Ag₂S)"},{"key":"D","text_hi":"सिल्वर क्लोराइड (AgCl)","text_en":"Silver chloride (AgCl)"}]$json$::jsonb, 'C',
    'चाँदी वायु में उपस्थित सल्फर (H₂S) से क्रिया करती है।', 'Silver reacts with trace sulphur compounds (H₂S) in air.',
    'चाँदी वायु के सल्फर से क्रिया कर काले रंग की सिल्वर सल्फाइड (Ag₂S) परत बनाती है।', 'Silver reacts with atmospheric sulphur to form a black coating of silver sulphide (Ag₂S).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0003-4000-8000-000000000018', 'bseb-10-sci', 'bseb-10-sci-ch3', 'Roasting Ore Type', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2025',
    'भर्जन (Roasting) की प्रक्रिया किस प्रकार के अयस्कों के लिए और किस परिस्थिति में की जाती है?',
    'Roasting is carried out for which type of ores and under what condition?',
    $json$[{"key":"A","text_hi":"कार्बोनेट अयस्क, वायु की अनुपस्थिति में","text_en":"Carbonate ore, absence of air"},{"key":"B","text_hi":"ऑक्साइड अयस्क, सीमित वायु में","text_en":"Oxide ore, limited air"},{"key":"C","text_hi":"क्लोराइड अयस्क, जल में घोलकर","text_en":"Chloride ore, dissolved in water"},{"key":"D","text_hi":"सल्फाइड अयस्क, वायु की अधिकता में","text_en":"Sulphide ore, excess of air"}]$json$::jsonb, 'D',
    '2ZnS + 3O₂ → 2ZnO + 2SO₂ समीकरण को याद करें।', 'Recall the equation 2ZnS + 3O₂ → 2ZnO + 2SO₂.',
    'भर्जन में सल्फाइड अयस्क को वायु की अधिकता में गर्म कर धातु ऑक्साइड में बदला जाता है।', 'Roasting heats sulphide ores strongly in excess air to convert them into metal oxides.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0003-4000-8000-000000000019', 'bseb-10-sci', 'bseb-10-sci-ch3', 'Roasting vs Calcination', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2023',
    'भर्जन (Roasting) और निस्तापन (Calcination) में दो प्रमुख अंतर समीकरण सहित लिखें।',
    'Write two key differences between Roasting and Calcination along with balanced equations.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    '1. **अयस्क व वायु की शर्त:** **भर्जन** में **सल्फाइड अयस्क** को **वायु की अधिकता** में तेज गर्म किया जाता है, जबकि **निस्तापन** में **कार्बोनेट अयस्क** को **सीमित वायु (या अनुपस्थिति)** में गर्म किया जाता है।
2. **मुक्त गैस एवं संतुलित समीकरण:**
   - **भर्जन ($SO_2$ गैस निकलती है):** $2ZnS(s) + 3O_2(g) \xrightarrow{\Delta} 2ZnO(s) + 2SO_2(g)$
   - **निस्तापन ($CO_2$ गैस निकलती है):** $ZnCO_3(s) \xrightarrow{\Delta} ZnO(s) + CO_2(g)$', '1. **Ore & Air Condition:** **Roasting** heats **sulphide ores** strongly in **excess air**, whereas **Calcination** heats **carbonate ores** in **limited air**.
2. **Gas Evolved & Balanced Equations:**
   - **Roasting (evolves $SO_2$):** $2ZnS(s) + 3O_2(g) \xrightarrow{\Delta} 2ZnO(s) + 2SO_2(g)$
   - **Calcination (evolves $CO_2$):** $ZnCO_3(s) \xrightarrow{\Delta} ZnO(s) + CO_2(g)$',
    $json$[{"cue_hi":"भर्जन = सल्फाइड + अधिक वायु → SO₂","cue_en":"Roasting = Sulphide + excess air → SO₂"},{"cue_hi":"निस्तापन = कार्बोनेट + सीमित वायु → CO₂","cue_en":"Calcination = Carbonate + limited air → CO₂"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"अयस्क प्रकार (सल्फाइड बनाम कार्बोनेट) एवं वायु की शर्त का स्पष्ट अंतर","criterion_en":"Clear contrast of ore type (sulphide vs carbonate) and air supply"},{"step_no":2,"marks":1,"criterion_hi":"भर्जन (2ZnS + 3O₂) व निस्तापन (ZnCO₃) के दोनों संतुलित समीकरण","criterion_en":"Both balanced equations for roasting and calcination"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0003-4000-8000-000000000020', 'bseb-10-sci', 'bseb-10-sci-ch3', 'Electrolytic Refining & Ionic Properties', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2024',
    'अशुद्ध ताँबे के विद्युत अपघटनी परिष्करण (Electrolytic Refining) की विधि का स्वच्छ चित्र वर्णन सहित व्याख्या करें। साथ ही आयनिक यौगिकों के दो प्रमुख गुण लिखें।',
    'Explain the electrolytic refining of impure copper with a clear diagram description. Also state two key properties of ionic compounds.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    '### 1. उपकरण व व्यवस्था (चित्र वर्णन)
एक काँच के टैंक में **अम्लीकृत कॉपर सल्फेट ($CuSO_4$)** का विलयन विद्युत अपघट्य के रूप में भरते हैं। **अशुद्ध ताँबे की मोटी छड़ को एनोड ($+$)** तथा **शुद्ध ताँबे की पतली पट्टी को कैथोड ($-$)** के रूप में बैटरी से जोड़ते हैं।

### 2. कार्यविधि एवं इलेक्ट्रोड अभिक्रियाएँ
विद्युत धारा प्रवाहित करने पर अशुद्ध एनोड से शुद्ध ताँबा $Cu^{2+}$ आयनों के रूप में विलयन में घुलता है और विलयन से उतनी ही मात्रा में शुद्ध ताँबा कैथोड पर जमा होता जाता है:
- **एनोड (+) पर:** $Cu(s) \rightarrow Cu^{2+}(aq) + 2e^-$
- **कैथोड (−) पर:** $Cu^{2+}(aq) + 2e^- \rightarrow Cu(s)$

### 3. एनोड पंक (Anode Mud)
घुलनशील अशुद्धियाँ विलयन में चली जाती हैं, जबकि अघुलनशील अशुद्धियाँ (जैसे सोना, चाँदी के कण) एनोड के ठीक नीचे तली में बैठ जाती हैं जिसे **एनोड पंक** कहते हैं।

### 4. आयनिक यौगिकों के दो प्रमुख गुण
1. **उच्च गलनांक एवं क्वथनांक:** विपरीत आवेशित आयनों के बीच प्रबल स्थिरवैद्युत आकर्षण बल को तोड़ने के लिए अधिक ऊर्जा चाहिए।
2. **विद्युत चालकता:** ठोस अवस्था में आयन गतिहीन होने से कुचालक, परंतु **गलित या जलीय अवस्था** में मुक्त आयनों के कारण उत्तम विद्युत सुचालक।', '### 1. Apparatus & Setup (Diagram Description)
Fill an electrolytic tank with **acidified copper sulphate ($CuSO_4$)** solution as the electrolyte. Connect a **thick rod of impure copper as Anode ($+$)** and a **thin strip of pure copper as Cathode ($-$)** to a DC battery.

### 2. Working & Electrode Reactions
On passing electric current, pure copper from the impure anode dissolves into the electrolyte as $Cu^{2+}$ ions, while an equal mass of pure copper deposits on the cathode:
- **At Anode (+):** $Cu(s) \rightarrow Cu^{2+}(aq) + 2e^-$
- **At Cathode (−):** $Cu^{2+}(aq) + 2e^- \rightarrow Cu(s)$

### 3. Anode Mud
Soluble impurities dissolve into the solution, whereas insoluble impurities settle at the bottom directly beneath the anode as **Anode Mud**.

### 4. Two Key Properties of Ionic Compounds
1. **High Melting & Boiling Points:** Strong electrostatic attraction between oppositely charged ions requires high energy to overcome.
2. **Electrical Conductivity:** Non-conductors in solid state (immobile ions), but good conductors in **molten or aqueous state** (free mobile ions).',
    $json$[{"cue_hi":"एनोड (+) = अशुद्ध Cu छड़ · कैथोड (−) = शुद्ध Cu पट्टी","cue_en":"Anode (+) = Impure Cu · Cathode (−) = Pure Cu"},{"cue_hi":"विद्युत अपघट्य = अम्लीकृत CuSO₄ विलयन","cue_en":"Electrolyte = Acidified CuSO₄ solution"},{"cue_hi":"अघुलनशील अशुद्धियाँ नीचे बैठकर एनोड पंक बनाती हैं","cue_en":"Insoluble impurities settle as Anode Mud"},{"cue_hi":"आयनिक गुण: उच्च गलनांक + गलित/जलीय में विद्युत चालन","cue_en":"Ionic traits: high MP + conduct when molten/aqueous"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1.5,"criterion_hi":"एनोड, कैथोड व अम्लीकृत CuSO₄ विद्युत अपघट्य सहित स्वच्छ चित्र/व्यवस्था","criterion_en":"Clean diagram/setup specifying anode, cathode, and acidified CuSO₄ electrolyte"},{"step_no":2,"marks":1.5,"criterion_hi":"धारा प्रवाह की कार्यविधि तथा एनोड/कैथोड की आयनिक अभिक्रियाएँ","criterion_en":"Working mechanism with anode and cathode half-reactions"},{"step_no":3,"marks":1,"criterion_hi":"एनोड पंक (Anode Mud) की सटीक व्याख्या","criterion_en":"Clear explanation of Anode Mud"},{"step_no":4,"marks":1,"criterion_hi":"आयनिक यौगिकों के दो प्रामाणिक गुण कारण सहित","criterion_en":"Two accurate properties of ionic compounds with reasoning"}]$json$::jsonb,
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
-- CHAPTER 4: BSEB-10-SCI-CH4 — Carbon and its Compounds
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-sci-ch4',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: कार्बन एवं उसके यौगिक",
  "title_en": "30-Second Mindmap: Carbon and its Compounds",
  "read_time_seconds": 30,
  "central_node": {
    "id": "sci4-root",
    "label_hi": "कार्बन एवं उसके यौगिक",
    "label_en": "Carbon & Its Compounds",
    "subtitle_hi": "चतुःसंयोजकता (4) + शृंखलन (Catenation) = लाखों यौगिक",
    "subtitle_en": "Tetravalency (4) + Catenation = Millions of Compounds"
  },
  "branches": [
    {
      "id": "sci4-b1",
      "label_hi": "1. सहसंयोजी आबंध व अपरूप",
      "label_en": "1. Covalent Bonds & Allotropes",
      "color": "#1E3A8A",
      "formula_latex": "CH_4 \\text{ (4 single)},\\quad O_2 \\text{ (double)},\\quad N_2 \\text{ (triple)}",
      "children": [
        {
          "id": "sci4-b1-1",
          "label_hi": "इलेक्ट्रॉन की साझेदारी",
          "label_en": "Sharing of Electrons",
          "detail_hi": "कम गलनांक, विद्युत के कुचालक (आयन नहीं बनते)।",
          "detail_en": "Low melting point, poor conductors (no free ions)."
        },
        {
          "id": "sci4-b1-2",
          "label_hi": "अपरूप: हीरा, ग्रेफाइट, C-60",
          "label_en": "Allotropes: Diamond, Graphite, C-60",
          "detail_hi": "हीरा कठोरतम (3D जाल); ग्रेफाइट चिकना सुचालक; फुलरीन फुटबॉल आकार।",
          "detail_en": "Diamond hardest (3D); Graphite conductive; Fullerene football-shaped."
        }
      ]
    },
    {
      "id": "sci4-b2",
      "label_hi": "2. हाइड्रोकार्बन व समजातीय श्रेणी",
      "label_en": "2. Hydrocarbons & Homologous Series",
      "color": "#059669",
      "formula_latex": "C_nH_{2n+2},\\quad C_nH_{2n},\\quad C_nH_{2n-2}",
      "children": [
        {
          "id": "sci4-b2-1",
          "label_hi": "ऐल्केन, ऐल्कीन, ऐल्काइन",
          "label_en": "Alkane, Alkene, Alkyne",
          "detail_hi": "संतृप्त (−, नीली लौ) · असंतृप्त (= या ≡, पीली कालिख वाली लौ)।",
          "detail_en": "Saturated (−, clean blue flame) · Unsaturated (= / ≡, sooty yellow flame)."
        },
        {
          "id": "sci4-b2-2",
          "label_hi": "समजातीय श्रेणी अंतर = −CH₂− (14 u)",
          "label_en": "Homologous Difference = −CH₂− (14 u)",
          "detail_hi": "समान प्रकार्यात्मक समूह व रासायनिक गुण।",
          "detail_en": "Same functional group and similar chemical properties."
        }
      ]
    },
    {
      "id": "sci4-b3",
      "label_hi": "3. एथेनॉल व एथेनॉइक अम्ल",
      "label_en": "3. Ethanol & Ethanoic Acid",
      "color": "#D97706",
      "formula_latex": "CH_3COOH + C_2H_5OH \\rightarrow CH_3COOC_2H_5 + H_2O",
      "children": [
        {
          "id": "sci4-b3-1",
          "label_hi": "एथेनॉल (C₂H₅OH)",
          "label_en": "Ethanol (C₂H₅OH)",
          "detail_hi": "Na से H₂ गैस; 443 K पर सांद्र H₂SO₄ से निर्जलीकरण → एथीन।",
          "detail_en": "Gives H₂ with Na; dehydrates at 443 K with conc. H₂SO₄ → Ethene."
        },
        {
          "id": "sci4-b3-2",
          "label_hi": "एथेनॉइक अम्ल (CH₃COOH)",
          "label_en": "Ethanoic Acid (CH₃COOH)",
          "detail_hi": "5–8% जलीय विलयन = सिरका; एस्टरीकरण से मीठी गंध वाला एस्टर।",
          "detail_en": "5–8% aqueous solution = Vinegar; esterification gives sweet-smelling ester."
        }
      ]
    },
    {
      "id": "sci4-b4",
      "label_hi": "4. साबुन, अपमार्जक व मिसेल",
      "label_en": "4. Soaps, Detergents & Micelles",
      "color": "#7C3AED",
      "children": [
        {
          "id": "sci4-b4-1",
          "label_hi": "मिसेल (Micelle) सफाई क्रिया",
          "label_en": "Micelle Cleansing Action",
          "detail_hi": "जलविरागी पूँछ तेल की बूँद के अंदर; जलरागी आयनिक सिरा जल की ओर।",
          "detail_en": "Hydrophobic tail inside oil drop; hydrophilic ionic head facing water."
        },
        {
          "id": "sci4-b4-2",
          "label_hi": "कठोर जल (Ca²⁺/Mg²⁺)",
          "label_en": "Hard Water (Ca²⁺/Mg²⁺)",
          "detail_hi": "साबुन झाग नहीं देता (स्कम बनाता है); अपमार्जक कठोर जल में भी साफ करता है।",
          "detail_en": "Soap forms white scum; synthetic detergents clean even in hard water."
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "sci4-sec1-bonding-hydrocarbons",
    "order": 1,
    "heading_hi": "1. सहसंयोजी आबंध, कार्बन की सर्वतोमुखी प्रकृति और हाइड्रोकार्बन",
    "heading_en": "1. Covalent Bonding, Versatile Nature of Carbon & Hydrocarbons",
    "analogy_hi": "कार्बन के बाहरी कोश में 4 इलेक्ट्रॉन हैं — न तो यह 4 इलेक्ट्रॉन खोकर $C^{4+}$ बन सकता है (अत्यधिक ऊर्जा चाहिए) और न ही 4 ग्रहण कर $C^{4-}$ (6 प्रोटॉन 10 इलेक्ट्रॉन नहीं संभाल पाएँगे)। इसलिए यह बिल्कुल दो दोस्तों की तरह जो आपस में टिफिन बाँटकर खाते हैं, **इलेक्ट्रॉनों की साझेदारी (सहसंयोजी आबंध)** करता है!",
    "analogy_en": "Carbon has 4 valence electrons — it cannot lose 4 electrons (needs huge energy) nor gain 4 (6 protons cannot hold 10 electrons). So just like two classmates sharing lunch boxes, carbon **shares electrons (covalent bonding)**!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "संतृप्त एवं असंतृप्त हाइड्रोकार्बन की तीन श्रेणियाँ (BSEB मास्टर सारणी)",
      "title_en": "Three Series of Saturated & Unsaturated Hydrocarbons (BSEB Master Table)",
      "headers_hi": [
        "श्रेणी (Series)",
        "सामान्य सूत्र",
        "कार्बन आबंध",
        "प्रथम दो सदस्य (सूत्र व नाम)"
      ],
      "headers_en": [
        "Series",
        "General Formula",
        "Carbon Bond",
        "First Two Members (Formula & Name)"
      ],
      "rows": [
        {
          "cells_hi": [
            "ऐल्केन (Alkane — संतृप्त)",
            "CₙH₂ₙ₊₂",
            "एकल आबंध (C−C)",
            "CH₄ (मेथेन), C₂H₆ (एथेन)"
          ],
          "cells_en": [
            "Alkane (Saturated)",
            "CₙH₂ₙ₊₂",
            "Single bond (C−C)",
            "CH₄ (Methane), C₂H₆ (Ethane)"
          ]
        },
        {
          "cells_hi": [
            "ऐल्कीन (Alkene — असंतृप्त)",
            "CₙH₂ₙ",
            "द्वि-आबंध (C=C)",
            "C₂H₄ (एथीन), C₃H₆ (प्रोपीन)"
          ],
          "cells_en": [
            "Alkene (Unsaturated)",
            "CₙH₂ₙ",
            "Double bond (C=C)",
            "C₂H₄ (Ethene), C₃H₆ (Propene)"
          ]
        },
        {
          "cells_hi": [
            "ऐल्काइन (Alkyne — असंतृप्त)",
            "CₙH₂ₙ₋₂",
            "त्रि-आबंध (C≡C)",
            "C₂H₂ (एथाइन), C₃H₄ (प्रोपाइन)"
          ],
          "cells_en": [
            "Alkyne (Unsaturated)",
            "CₙH₂ₙ₋₂",
            "Triple bond (C≡C)",
            "C₂H₂ (Ethyne), C₃H₄ (Propyne)"
          ]
        },
        {
          "cells_hi": [
            "बेंजीन (ऐरोमैटिक वलय)",
            "C₆H₆",
            "एकांतर एकल व द्वि-आबंध",
            "6-कार्बन षट्कोणीय वलय (3 द्वि-आबंध)"
          ],
          "cells_en": [
            "Benzene (Aromatic Ring)",
            "C₆H₆",
            "Alternating single & double",
            "6-carbon hexagonal ring (3 double bonds)"
          ]
        }
      ]
    },
    "concept_md_hi": "### कार्बन के लाखों यौगिक होने के 2 मुख्य कारण (BSEB 2M फेवरिट)\n1. **शृंखलन (Catenation):** कार्बन में अन्य कार्बन परमाणुओं के साथ जुड़कर लंबी सीधी, शाखित या वलय (Ring) शृंखलाएँ बनाने की अद्वितीय क्षमता होती है।\n2. **चतुःसंयोजकता (Tetravalency):** कार्बन की संयोजकता 4 होने के कारण यह चार अन्य कार्बन या एकसंयोजी परमाणुओं ($H, O, N, Cl, S$) से प्रबल सहसंयोजी आबंध बना सकता है।\n\n### संरचनात्मक समावयवी (Structural Isomers)\nसमान आणविक सूत्र परंतु भिन्न संरचनाओं वाले यौगिक समावयवी कहलाते हैं। जैसे ब्यूटेन ($C_4H_{10}$) के **2 समावयवी** (n-ब्यूटेन और आइसो-ब्यूटेन) तथा पेंटेन ($C_5H_{12}$) के **3 समावयवी** होते हैं!\n\n### समजातीय श्रेणी (Homologous Series)\nयौगिकों की ऐसी शृंखला जिसमें कार्बन शृंखला में स्थित हाइड्रोजन को एक ही प्रकार का **प्रकार्यात्मक समूह** प्रतिस्थापित करता है:\n- दो क्रमागत सदस्यों के बीच हमेशा **$-CH_2-$ समूह** तथा **$14\\text{ u}$ आणविक द्रव्यमान** का अंतर होता है।",
    "concept_md_en": "### 2 Core Reasons for Carbon’s Millions of Compounds (BSEB 2M Favourite)\n1. **Catenation:** Carbon’s unique self-linking property to form long straight, branched, or ring chains with other carbon atoms.\n2. **Tetravalency:** With valency 4, carbon forms strong covalent bonds with four other atoms ($C, H, O, N, Cl, S$).\n\n### Structural Isomers\nCompounds having identical molecular formulas but different structures are structural isomers. For instance, Butane ($C_4H_{10}$) has **2 isomers** and Pentane ($C_5H_{12}$) has **3 isomers**!\n\n### Homologous Series\nA family of organic compounds sharing the same **functional group** and similar chemical properties:\n- Any two consecutive members differ by a **$-CH_2-$ unit** and **$14\\text{ u}$ molecular mass**.",
    "exam_tip_hi": "सीधा OMR ट्रिक: $N_2$ अणु में **त्रि-आबंध (3)**, $O_2$ में **द्वि-आबंध (2)**, एथेन ($C_2H_6$) में कुल **7 सहसंयोजी आबंध**, तथा ब्यूटेन ($C_4H_{10}$) के **2 समावयवी** होते हैं!",
    "exam_tip_en": "Direct OMR cheat: $N_2$ has a **triple bond**, $O_2$ has a **double bond**, Ethane ($C_2H_6$) has **7 covalent bonds**, and Butane has **2 isomers**!",
    "glossary_terms": [
      {
        "term_hi": "शृंखलन (Catenation)",
        "term_en": "Catenation",
        "pronunciation_hi": "कैटिनेशन",
        "definition_hi": "कार्बन परमाणुओं का आपस में जुड़कर लंबी सीधी, शाखित या चक्रीय शृंखलाएँ बनाने का गुण।",
        "definition_en": "Self-linking ability of carbon atoms to form long straight, branched, or cyclic chains."
      },
      {
        "term_hi": "समजातीय श्रेणी (Homologous Series)",
        "term_en": "Homologous Series",
        "pronunciation_hi": "होमोलोगस सीरीज",
        "definition_hi": "एक ही प्रकार्यात्मक समूह वाले यौगिकों की शृंखला जहाँ क्रमागत सदस्यों में −CH₂− (14 u) का अंतर हो।",
        "definition_en": "Series of compounds with the same functional group where successive members differ by −CH₂− (14 u)."
      }
    ],
    "quick_check": {
      "q_hi": "एथेन ($C_2H_6$) अणु में कुल कितने सहसंयोजी आबंध होते हैं?",
      "q_en": "How many total covalent bonds are present in an ethane ($C_2H_6$) molecule?",
      "answer_hi": "7 सहसंयोजी आबंध (1 C−C आबंध + 6 C−H आबंध)।",
      "answer_en": "7 covalent bonds (1 C−C bond + 6 C−H bonds)."
    }
  },
  {
    "id": "sci4-sec2-functional-iupac",
    "order": 2,
    "heading_hi": "2. प्रकार्यात्मक समूह, IUPAC नामकरण और कार्बनिक अभिक्रियाएँ",
    "heading_en": "2. Functional Groups, IUPAC Naming & Organic Reactions",
    "analogy_hi": "कार्बन शृंखला को इंसान के नाम का पहला भाग (जैसे 1 C = मेथ, 2 C = एथ, 3 C = प्रोप, 4 C = ब्यूट) मानें और प्रकार्यात्मक समूह को उसका **सरनेम (प्रत्यय)**! सरनेम बदलते ही पूरे यौगिक का स्वभाव बदल जाता है — जैसे एथेन (गैस) में $-OH$ लगते ही **एथेनॉल** (द्रव) बन जाता है!",
    "analogy_en": "Think of the carbon chain length as a first name (1C Meth, 2C Eth, 3C Prop, 4C But) and the functional group as the **surname (suffix)**! Changing the surname completely changes the compound’s personality — ethane gas with $-OH$ becomes liquid **ethanol**!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "5 प्रमुख प्रकार्यात्मक समूह एवं IUPAC नामकरण (100% BSEB परीक्षा हेतु)",
      "title_en": "5 Key Functional Groups & IUPAC Naming (100% BSEB Exam Ready)",
      "headers_hi": [
        "प्रकार्यात्मक समूह",
        "संरचना सूत्र",
        "पूर्वलग्न / अनुलग्न",
        "उदाहरण व IUPAC नाम"
      ],
      "headers_en": [
        "Functional Group",
        "Formula",
        "Prefix / Suffix",
        "Example & IUPAC Name"
      ],
      "rows": [
        {
          "cells_hi": [
            "हैलोजन (Halo)",
            "−Cl, −Br",
            "क्लोरो / ब्रोमो (पूर्वलग्न)",
            "CH₃CH₂Cl — क्लोरोएथेन"
          ],
          "cells_en": [
            "Halogen (Halo)",
            "−Cl, −Br",
            "Chloro / Bromo (Prefix)",
            "CH₃CH₂Cl — Chloroethane"
          ]
        },
        {
          "cells_hi": [
            "ऐल्कोहॉल (Alcohol)",
            "−OH",
            "ऑल (−ol)",
            "CH₃CH₂OH — एथेनॉल"
          ],
          "cells_en": [
            "Alcohol",
            "−OH",
            "−ol (Suffix)",
            "CH₃CH₂OH — Ethanol"
          ]
        },
        {
          "cells_hi": [
            "ऐल्डिहाइड (Aldehyde)",
            "−CHO",
            "ऐल (−al)",
            "HCHO — मेथेनैल; CH₃CHO — एथेनैल"
          ],
          "cells_en": [
            "Aldehyde",
            "−CHO",
            "−al (Suffix)",
            "HCHO — Methanal; CH₃CHO — Ethanal"
          ]
        },
        {
          "cells_hi": [
            "कीटोन (Ketone)",
            ">C=O",
            "ओन (−one)",
            "CH₃COCH₃ — प्रोपेनोन (ऐसीटोन)"
          ],
          "cells_en": [
            "Ketone",
            ">C=O",
            "−one (Suffix)",
            "CH₃COCH₃ — Propanone (Acetone)"
          ]
        },
        {
          "cells_hi": [
            "कार्बोक्सिलिक अम्ल",
            "−COOH",
            "ओइक अम्ल (−oic acid)",
            "HCOOH — मेथेनॉइक; CH₃COOH — एथेनॉइक अम्ल"
          ],
          "cells_en": [
            "Carboxylic Acid",
            "−COOH",
            "−oic acid (Suffix)",
            "HCOOH — Methanoic; CH₃COOH — Ethanoic acid"
          ]
        }
      ]
    },
    "concept_md_hi": "### कार्बन यौगिकों की 4 प्रमुख रासायनिक अभिक्रियाएँ\n1. **दहन (Combustion):** $CH_4 + 2O_2 \\rightarrow CO_2 + 2H_2O + \\text{Heat + Light}$। संतृप्त हाइड्रोकार्बन स्वच्छ नीली लौ से जलते हैं; गैस चूल्हे के वायु छिद्र बंद होने पर अधूरा दहन होकर पीली कालिख (बर्तन काला होना) निकलती है।\n2. **ऑक्सीकरण (Oxidation):** क्षारीय $KMnO_4$ या अम्लीकृत $K_2Cr_2O_7$ (ऑक्सीकारक) की उपस्थिति में एथेनॉल एथेनॉइक अम्ल में ऑक्सीकृत हो जाता है:\n   $$CH_3CH_2OH \\xrightarrow{\\text{Alk. } KMnO_4 + \\Delta} CH_3COOH$$\n3. **संकलन अभिक्रिया (Addition / हाइड्रोजनीकरण):** **निकेल ($Ni$) या पैलेडियम ($Pd$) उत्प्रेरक** की उपस्थिति में असंतृप्त वनस्पति तेल में हाइड्रोजन जोड़कर संतृप्त **वनस्पति घी** बनाया जाता है:\n   $$R_2C=CR_2 + H_2 \\xrightarrow{Ni} R_2CH-CHR_2$$\n4. **प्रतिस्थापन अभिक्रिया (Substitution):** सूर्य के प्रकाश में संतृप्त मेथेन से क्लोरीन एक-एक कर हाइड्रोजन हटाती है: $CH_4 + Cl_2 \\xrightarrow{\\text{Sunlight}} CH_3Cl + HCl$।",
    "concept_md_en": "### 4 Core Chemical Reactions of Carbon Compounds\n1. **Combustion:** $CH_4 + 2O_2 \\rightarrow CO_2 + 2H_2O + \\text{Heat + Light}$. Saturated hydrocarbons burn with a clean blue flame; blocked gas stove air holes cause incomplete combustion, blackening utensils with soot.\n2. **Oxidation:** Alkaline $KMnO_4$ or acidified $K_2Cr_2O_7$ (oxidising agents) oxidise ethanol into ethanoic acid:\n   $$CH_3CH_2OH \\xrightarrow{\\text{Alk. } KMnO_4 + \\Delta} CH_3COOH$$\n3. **Addition Reaction (Hydrogenation):** Unsaturated vegetable oils add hydrogen over **Nickel ($Ni$) or Palladium ($Pd$) catalyst** to form saturated **vegetable ghee**:\n   $$R_2C=CR_2 + H_2 \\xrightarrow{Ni} R_2CH-CHR_2$$\n4. **Substitution Reaction:** In sunlight, chlorine replaces hydrogen atoms of saturated methane step by step: $CH_4 + Cl_2 \\xrightarrow{\\text{Sunlight}} CH_3Cl + HCl$.",
    "exam_tip_hi": "ध्यान दें: **संकलन अभिक्रिया (हाइड्रोजनीकरण)** केवल **असंतृप्त** (ऐल्कीन/ऐल्काइन जैसे $C_2H_4, C_3H_6$) देते हैं, जबकि **प्रतिस्थापन** संतृप्त ऐल्केन देते हैं!",
    "exam_tip_en": "Key rule: Only **unsaturated** hydrocarbons ($C_2H_4, C_3H_6$) undergo **addition (hydrogenation)**, whereas saturated alkanes undergo **substitution**!",
    "glossary_terms": [
      {
        "term_hi": "हाइड्रोजनीकरण (Hydrogenation)",
        "term_en": "Hydrogenation",
        "pronunciation_hi": "हाइड्रोजिनेशन",
        "definition_hi": "Ni/Pd उत्प्रेरक की उपस्थिति में असंतृप्त तेलों में हाइड्रोजन जोड़कर संतृप्त वसा बनाने की औद्योगिक विधि।",
        "definition_en": "Industrial addition of hydrogen to unsaturated vegetable oils over Ni/Pd catalyst to form saturated fats."
      },
      {
        "term_hi": "उत्प्रेरक (Catalyst)",
        "term_en": "Catalyst",
        "pronunciation_hi": "कैटेलिस्ट",
        "definition_hi": "वह पदार्थ जो स्वयं अभिक्रिया में खर्च हुए बिना अभिक्रिया की दर बदल देता है (जैसे Ni, Pd)।",
        "definition_en": "A substance that alters reaction speed without itself being consumed (e.g., Ni, Pd)."
      }
    ],
    "quick_check": {
      "q_hi": "अभिक्रियाशील समूह $-CHO$ और $-COOH$ के नाम क्या हैं?",
      "q_en": "Name the functional groups $-CHO$ and $-COOH$.",
      "answer_hi": "−CHO = ऐल्डिहाइड समूह; −COOH = कार्बोक्सिलिक अम्ल समूह।",
      "answer_en": "−CHO = Aldehyde group; −COOH = Carboxylic acid group."
    }
  },
  {
    "id": "sci4-sec3-ethanol-soap-micelle",
    "order": 3,
    "heading_hi": "3. एथेनॉल, एथेनॉइक अम्ल, साबुन-अपमार्जक और मिसेल की सफाई क्रिया",
    "heading_en": "3. Ethanol, Ethanoic Acid, Soaps, Detergents & Micelle Action",
    "analogy_hi": "पानी और तेल कभी नहीं मिलते — तो फिर साबुन शर्ट पर लगा सरसों का तेल कैसे छुड़ाता है? साबुन के अणु को एक **दो-मुँहे जासूस** की तरह समझें: उसकी लंबी हाइड्रोकार्बन पूँछ तेल से दोस्ती कर तेल की बूँद में धँस जाती है, और उसका $Na^+$ आयनिक सिर पानी का हाथ थामे रहता है! सैकड़ों अणु तेल को घेरकर एक गोला (**मिसेल**) बनाते हैं और पानी के बहाव में मैल को खींच ले जाते हैं!",
    "analogy_en": "Oil and water never mix — so how does soap lift mustard oil off your shirt? Picture each soap molecule as a **two-ended bridge**: its long hydrocarbon tail loves oil and plunges into the grease droplet, while its ionic $Na^+$ head holds onto water! Dozens surround the grease to form a sphere (**Micelle**), lifting dirt away with the rinse water!",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "साबुन के मिसेल (Micelle) की संरचना एवं सफाई क्रिया",
      "title_en": "Structure of a Soap Micelle & Cleansing Action",
      "caption_hi": "तेलीय मैल केंद्र में फँसा रहता है; जलविरागी पूँछ अंदर की ओर तथा जलरागी आयनिक सिरा (Na⁺) बाहर जल की ओर रहता है।",
      "caption_en": "Oily dirt stays trapped at the core; hydrophobic tails point inward and hydrophilic Na⁺ heads face outward into water.",
      "viewBox": "0 0 640 280",
      "elements": [
        {
          "kind": "rect",
          "x": 20,
          "y": 15,
          "width": 600,
          "height": 250,
          "rx": 14,
          "fill": "#EFF6FF",
          "stroke": "#93C5FD",
          "strokeWidth": 2
        },
        {
          "kind": "circle",
          "cx": 260,
          "cy": 145,
          "r": 36,
          "fill": "#F59E0B",
          "stroke": "#B45309",
          "strokeWidth": 2.5
        },
        {
          "kind": "line",
          "x1": 260,
          "y1": 109,
          "x2": 260,
          "y2": 52,
          "stroke": "#1E3A8A",
          "strokeWidth": 3
        },
        {
          "kind": "line",
          "x1": 260,
          "y1": 181,
          "x2": 260,
          "y2": 238,
          "stroke": "#1E3A8A",
          "strokeWidth": 3
        },
        {
          "kind": "line",
          "x1": 224,
          "y1": 145,
          "x2": 168,
          "y2": 145,
          "stroke": "#1E3A8A",
          "strokeWidth": 3
        },
        {
          "kind": "line",
          "x1": 296,
          "y1": 145,
          "x2": 352,
          "y2": 145,
          "stroke": "#1E3A8A",
          "strokeWidth": 3
        },
        {
          "kind": "line",
          "x1": 235,
          "y1": 120,
          "x2": 194,
          "y2": 79,
          "stroke": "#1E3A8A",
          "strokeWidth": 3
        },
        {
          "kind": "line",
          "x1": 285,
          "y1": 120,
          "x2": 326,
          "y2": 79,
          "stroke": "#1E3A8A",
          "strokeWidth": 3
        },
        {
          "kind": "line",
          "x1": 235,
          "y1": 170,
          "x2": 194,
          "y2": 211,
          "stroke": "#1E3A8A",
          "strokeWidth": 3
        },
        {
          "kind": "line",
          "x1": 285,
          "y1": 170,
          "x2": 326,
          "y2": 211,
          "stroke": "#1E3A8A",
          "strokeWidth": 3
        },
        {
          "kind": "circle",
          "cx": 260,
          "cy": 48,
          "r": 9,
          "fill": "#059669",
          "stroke": "#065F46",
          "strokeWidth": 1.5
        },
        {
          "kind": "circle",
          "cx": 260,
          "cy": 242,
          "r": 9,
          "fill": "#059669",
          "stroke": "#065F46",
          "strokeWidth": 1.5
        },
        {
          "kind": "circle",
          "cx": 164,
          "cy": 145,
          "r": 9,
          "fill": "#059669",
          "stroke": "#065F46",
          "strokeWidth": 1.5
        },
        {
          "kind": "circle",
          "cx": 356,
          "cy": 145,
          "r": 9,
          "fill": "#059669",
          "stroke": "#065F46",
          "strokeWidth": 1.5
        },
        {
          "kind": "circle",
          "cx": 190,
          "cy": 75,
          "r": 9,
          "fill": "#059669",
          "stroke": "#065F46",
          "strokeWidth": 1.5
        },
        {
          "kind": "circle",
          "cx": 330,
          "cy": 75,
          "r": 9,
          "fill": "#059669",
          "stroke": "#065F46",
          "strokeWidth": 1.5
        },
        {
          "kind": "circle",
          "cx": 190,
          "cy": 215,
          "r": 9,
          "fill": "#059669",
          "stroke": "#065F46",
          "strokeWidth": 1.5
        },
        {
          "kind": "circle",
          "cx": 330,
          "cy": 215,
          "r": 9,
          "fill": "#059669",
          "stroke": "#065F46",
          "strokeWidth": 1.5
        },
        {
          "kind": "label",
          "x": 260,
          "y": 149,
          "text_hi": "तेल की बूँद",
          "text_en": "Oil Droplet",
          "fill": "#FFFFFF",
          "fontSize": 11,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "arrow",
          "x1": 420,
          "y1": 75,
          "x2": 344,
          "y2": 75,
          "stroke": "#059669",
          "strokeWidth": 2
        },
        {
          "kind": "arrow",
          "x1": 420,
          "y1": 125,
          "x2": 324,
          "y2": 142,
          "stroke": "#1E3A8A",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 428,
          "y": 78,
          "text_hi": "जलरागी आयनिक सिरा (Na⁺)",
          "text_en": "Hydrophilic Head (Na⁺)",
          "fill": "#047857",
          "fontSize": 12,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "label",
          "x": 428,
          "y": 129,
          "text_hi": "जलविरागी हाइड्रोकार्बन पूँछ",
          "text_en": "Hydrophobic Tail",
          "fill": "#1E3A8A",
          "fontSize": 12,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "label",
          "x": 428,
          "y": 195,
          "text_hi": "चारों ओर जल माध्यम",
          "text_en": "Surrounding Water",
          "fill": "#0369A1",
          "fontSize": 12,
          "anchor": "start",
          "bold": true
        }
      ]
    },
    "concept_md_hi": "### एथेनॉल ($C_2H_5OH$) की 2 प्रमुख अभिक्रियाएँ\n1. **सोडियम के साथ:** $2Na + 2CH_3CH_2OH \\rightarrow 2CH_3CH_2O^-Na^+ + H_2(g)$ (सोडियम एथॉक्साइड + $H_2$ गैस)।\n2. **निर्जलीकरण (Dehydration at 443 K):** अधिक सांद्र $H_2SO_4$ (निर्जलीकारक) के साथ $443\\text{ K}$ पर गर्म करने से **एथीन** बनता है:\n   $$CH_3CH_2OH \\xrightarrow{\\text{Hot conc. } H_2SO_4, 443\\text{ K}} CH_2=CH_2 + H_2O$$\n\n### एथेनॉइक अम्ल ($CH_3COOH$ — ग्लैशल ऐसीटिक अम्ल)\n- शुद्ध एथेनॉइक अम्ल का गलनांक $290\\text{ K}$ है, अतः सर्दियों में यह जम जाता है — इसीलिए इसे **ग्लैशल ऐसीटिक अम्ल** कहते हैं। इसके 5–8% जलीय विलयन को **सिरका (Vinegar)** कहते हैं।\n- **एस्टरीकरण (Esterification):** अम्ल उत्प्रेरक की उपस्थिति में एथेनॉइक अम्ल + एथेनॉल $\\rightarrow$ मीठी फलों जैसी गंध वाला **एस्टर ($CH_3COOC_2H_5$)** (इत्र व स्वाद हेतु)।\n- **साबुनीकरण (Saponification):** एस्टर की $NaOH$ से अभिक्रिया द्वारा पुनः एथेनॉल व कार्बोक्सिलिक अम्ल का सोडियम लवण (साबुन) बनना।\n\n### साबुन बनाम अपमार्जक (Detergent)\n- **साबुन:** लंबी शृंखला वाले कार्बोक्सिलिक अम्लों के $Na^+/K^+$ लवण। कठोर जल के $Ca^{2+}/Mg^{2+}$ आयनों के साथ अघुलनशील सफेद **स्कम (Scum)** बनाते हैं, जिससे झाग कम आता है।\n- **अपमार्जक (Detergent):** लंबी शृंखला वाले सल्फोनिक अम्लों के सोडियम लवण या अमोनियम लवण। ये $Ca^{2+}/Mg^{2+}$ के साथ अवक्षेप नहीं बनाते, अतः **कठोर जल में भी** खूब झाग देकर कपड़े चमकाते हैं!",
    "concept_md_en": "### 2 Key Reactions of Ethanol ($C_2H_5OH$)\n1. **With Sodium:** $2Na + 2CH_3CH_2OH \\rightarrow 2CH_3CH_2O^-Na^+ + H_2(g)$ (Sodium ethoxide + $H_2$ gas).\n2. **Dehydration at 443 K:** Heating with excess hot concentrated $H_2SO_4$ (dehydrating agent) yields **ethene**:\n   $$CH_3CH_2OH \\xrightarrow{\\text{Hot conc. } H_2SO_4, 443\\text{ K}} CH_2=CH_2 + H_2O$$\n\n### Ethanoic Acid ($CH_3COOH$ — Glacial Acetic Acid)\n- Melting point is $290\\text{ K}$, so pure acid freezes in winter — hence called **glacial acetic acid**. Its 5–8% aqueous solution is **vinegar**.\n- **Esterification:** Ethanoic acid + ethanol with acid catalyst gives sweet-smelling **ester ($CH_3COOC_2H_5$)** used in perfumes and flavouring.\n- **Saponification:** Reacting ester with $NaOH$ gives back alcohol and sodium salt of carboxylic acid (used to manufacture soap).\n\n### Soap vs Synthetic Detergent\n- **Soap:** Sodium/potassium salts of long-chain carboxylic acids. Reacts with $Ca^{2+}/Mg^{2+}$ ions in hard water to form insoluble white **scum**.\n- **Detergent:** Sodium salts of sulphonic acids or ammonium salts with chlorides/bromides. Does not precipitate with $Ca^{2+}/Mg^{2+}$, so cleans effectively even in **hard water**!",
    "exam_tip_hi": "सुपर-हॉट BSEB 2-अंक प्रश्न: \"एथेनॉल और एथेनॉइक अम्ल में रासायनिक अंतर कैसे करेंगे?\" उत्तर: **$NaHCO_3$ (बेकिंग सोडा)** डालें — एथेनॉइक अम्ल में तेज बुदबुदाहट के साथ $CO_2$ निकलेगी, एथेनॉल में कोई अभिक्रिया नहीं होगी!",
    "exam_tip_en": "Top BSEB 2M question: \"Chemically distinguish ethanol and ethanoic acid.\" Add **$NaHCO_3$** — ethanoic acid gives brisk effervescence of $CO_2$, whereas ethanol shows no reaction!",
    "glossary_terms": [
      {
        "term_hi": "मिसेल (Micelle)",
        "term_en": "Micelle",
        "pronunciation_hi": "मिसेल",
        "definition_hi": "जल में साबुन अणुओं का गोलाकार गुच्छा जिसमें जलविरागी पूँछ अंदर (तेल की ओर) और आयनिक सिरा बाहर रहता है।",
        "definition_en": "Spherical cluster of soap molecules in water with hydrophobic tails inward around oil and ionic heads outward."
      },
      {
        "term_hi": "एस्टरीकरण (Esterification)",
        "term_en": "Esterification",
        "pronunciation_hi": "एस्टरीफिकेशन",
        "definition_hi": "अम्ल उत्प्रेरक की उपस्थिति में कार्बोक्सिलिक अम्ल और अल्कोहल से मीठी गंध वाले एस्टर का बनना।",
        "definition_en": "Formation of a sweet-smelling ester by reacting carboxylic acid with alcohol in presence of acid catalyst."
      }
    ],
    "quick_check": {
      "q_hi": "कठोर जल में किन दो धातु आयनों की उपस्थिति के कारण साबुन झाग नहीं बनाता?",
      "q_en": "Presence of which two metal ions in hard water prevents soap from lathering?",
      "answer_hi": "कैल्सियम ($Ca^{2+}$) और मैग्नीशियम ($Mg^{2+}$) आयन।",
      "answer_en": "Calcium ($Ca^{2+}$) and Magnesium ($Mg^{2+}$) ions."
    }
  },
  {
    "id": "sci4-sec4-formula-card",
    "order": 4,
    "heading_hi": "4. अध्याय 4 का संपूर्ण कार्बनिक सूत्र एवं अभिक्रिया कार्ड",
    "heading_en": "4. Complete Organic Formulas & Reactions Master Card",
    "analogy_hi": "अध्याय 4 में पूरे 8 अंक हैं — इन 6 मानक सूत्रों और समीकरणों को एक बार पक्का कर लिया, तो कार्बनिक रसायन सबसे आसान स्कोरिंग चैप्टर बन जाएगा!",
    "analogy_en": "Chapter 4 carries a massive 8 marks — lock down these 6 master formulas and equations to turn Organic Chemistry into your highest-scoring chapter!",
    "visual_diagram": {
      "type": "FORMULA_CARD",
      "title_hi": "अध्याय 4 के 6 अनिवार्य कार्बनिक सूत्र व अभिक्रियाएँ",
      "title_en": "6 Essential Organic Formulas & Reactions of Chapter 4",
      "formulas": [
        {
          "latex": "C_nH_{2n+2},\\quad C_nH_{2n},\\quad C_nH_{2n-2}",
          "meaning_hi": "ऐल्केन (संतृप्त), ऐल्कीन (=), ऐल्काइन (≡) के सामान्य सूत्र",
          "meaning_en": "General formulas of Alkane, Alkene, and Alkyne"
        },
        {
          "latex": "CH_3CH_2OH \\xrightarrow{\\text{Conc. } H_2SO_4, 443\\text{ K}} CH_2=CH_2 + H_2O",
          "meaning_hi": "एथेनॉल का निर्जलीकरण → एथीन",
          "meaning_en": "Dehydration of Ethanol to Ethene at 443 K"
        },
        {
          "latex": "CH_3COOH + C_2H_5OH \\xrightarrow{\\text{Acid}} CH_3COOC_2H_5 + H_2O",
          "meaning_hi": "एस्टरीकरण (मीठी गंध वाला एथिल एथेनोएट)",
          "meaning_en": "Esterification (sweet-smelling ethyl ethanoate)"
        },
        {
          "latex": "CH_3COOC_2H_5 + NaOH \\rightarrow C_2H_5OH + CH_3COONa",
          "meaning_hi": "साबुनीकरण (Saponification)",
          "meaning_en": "Saponification reaction"
        },
        {
          "latex": "CH_3COOH + NaHCO_3 \\rightarrow CH_3COONa + H_2O + CO_2",
          "meaning_hi": "एथेनॉइक अम्ल की बेकिंग सोडा से पहचान (CO₂ बुदबुदाहट)",
          "meaning_en": "Baking soda test for Ethanoic acid (CO₂ fizz)"
        },
        {
          "latex": "C_6H_6 \\text{ (Benzene)},\\quad C_5H_{10} \\text{ (Cyclopentane)}",
          "meaning_hi": "बेंजीन (ऐरोमैटिक वलय) व साइक्लोपेंटेन",
          "meaning_en": "Benzene (aromatic ring) and Cyclopentane"
        }
      ]
    },
    "concept_md_hi": "### कार्बन संख्या के आधार पर मूल शब्द (Root Words)\n- 1 कार्बन = **मेथ (Meth)** ($CH_4$ मेथेन)\n- 2 कार्बन = **एथ (Eth)** ($C_2H_6$ एथेन)\n- 3 कार्बन = **प्रोप (Prop)** ($C_3H_8$ प्रोपेन)\n- 4 कार्बन = **ब्यूट (But)** ($C_4H_{10}$ ब्यूटेन)\n- 5 कार्बन = **पेंट (Pent)** ($C_5H_{12}$ पेंटेन)\n- 6 कार्बन = **हेक्स (Hex)** ($C_6H_{14}$ हेक्सेन)",
    "concept_md_en": "### Carbon Chain Root Words\n- 1 Carbon = **Meth** ($CH_4$ Methane)\n- 2 Carbons = **Eth** ($C_2H_6$ Ethane)\n- 3 Carbons = **Prop** ($C_3H_8$ Propane)\n- 4 Carbons = **But** ($C_4H_{10}$ Butane)\n- 5 Carbons = **Pent** ($C_5H_{12}$ Pentane)\n- 6 Carbons = **Hex** ($C_6H_{14}$ Hexane)",
    "exam_tip_hi": "ब्यूटेनोन ($CH_3COCH_2CH_3$) चार कार्बन वाला यौगिक है जिसका प्रकार्यात्मक समूह **कीटोन ($>C=O$)** है — यह NCERT प्रश्न 2 सीधे BSEB OMR में आता है!",
    "exam_tip_en": "Butanone ($CH_3COCH_2CH_3$) is a 4-carbon compound with functional group **Ketone ($>C=O$)** — NCERT Q2 appears verbatim in BSEB OMR!",
    "glossary_terms": [
      {
        "term_hi": "साबुनीकरण (Saponification)",
        "term_en": "Saponification",
        "pronunciation_hi": "सैपोनिफिकेशन",
        "definition_hi": "एस्टर की क्षार (NaOH) से अभिक्रिया द्वारा साबुन व अल्कोहल बनाने की प्रक्रिया।",
        "definition_en": "Alkaline hydrolysis of an ester with NaOH to produce soap and alcohol."
      },
      {
        "term_hi": "ग्लैशल ऐसीटिक अम्ल (Glacial Acetic Acid)",
        "term_en": "Glacial Acetic Acid",
        "pronunciation_hi": "ग्लैशल ऐसीटिक एसिड",
        "definition_hi": "शुद्ध एथेनॉइक अम्ल (CH₃COOH) जो 290 K (17°C) पर ठंडी जलवायु में बर्फ जैसा जम जाता है।",
        "definition_en": "Pure ethanoic acid (CH₃COOH) that freezes like ice at 290 K in cool climates."
      }
    ],
    "quick_check": {
      "q_hi": "सिरका (Vinegar) में एथेनॉइक अम्ल की प्रतिशत मात्रा कितनी होती है?",
      "q_en": "What is the percentage of ethanoic acid in vinegar?",
      "answer_hi": "5% से 8% जलीय विलयन।",
      "answer_en": "5% to 8% aqueous solution."
    }
  },
  {
    "id": "sci4-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (NCERT/SCERT बिहार) के संपूर्ण अभ्यास प्रश्नोत्तर एवं रासायनिक समीकरण",
    "heading_en": "5. Complete NCERT/SCERT Bihar Textbook Exercises & Solutions",
    "analogy_hi": "NCERT अध्याय 4 के सभी 15 अभ्यास प्रश्न — इलेक्ट्रॉन बिंदु संरचना, समजातीय श्रेणी, हाइड्रोजनीकरण, मक्खन-खाना पकाने के तेल का परीक्षण और मिसेल — बोर्ड परीक्षा की सीधी चाबी हैं!",
    "analogy_en": "All 15 NCERT Ch 4 back exercises — electron dot structures, homologous series, hydrogenation, butter vs cooking oil test, and micelle formation — are direct keys to the BSEB paper!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "NCERT/SCERT अध्याय 4 — संपूर्ण अभ्यास प्रश्नोत्तर सारणी",
      "title_en": "NCERT/SCERT Ch 4 — Complete Textbook Exercises Summary",
      "headers_hi": [
        "NCERT प्रश्न",
        "सटीक वैज्ञानिक उत्तर",
        "प्रमुख सूत्र / परीक्षण"
      ],
      "headers_en": [
        "NCERT Question",
        "Accurate Scientific Answer",
        "Key Formula / Test"
      ],
      "rows": [
        {
          "cells_hi": [
            "Q3 खाना बनाते समय बर्तन की तली बाहर से काली क्यों हो रही है?",
            "ईंधन पूरी तरह नहीं जल रहा है (हवा के छिद्र बंद होने से अपूर्ण दहन)।",
            "वायु छिद्र साफ करने पर नीली लौ आएगी"
          ],
          "cells_en": [
            "Q3 Why is the bottom of a cooking vessel getting blackened?",
            "Fuel is not burning completely (blocked air holes causing soot).",
            "Unblocking air inlets restores blue flame"
          ]
        },
        {
          "cells_hi": [
            "Q6 समजातीय श्रेणी क्या है? उदाहरण दें।",
            "समान प्रकार्यात्मक समूह वाले यौगिक जिनमें क्रमागत अंतर −CH₂− (14 u) हो।",
            "CH₃OH, C₂H₅OH, C₃H₇OH (ऐल्कोहॉल श्रेणी)"
          ],
          "cells_en": [
            "Q6 What is a homologous series? Give an example.",
            "Family sharing same functional group with consecutive difference of −CH₂− (14 u).",
            "CH₃OH, C₂H₅OH, C₃H₇OH (Alcohol series)"
          ]
        },
        {
          "cells_hi": [
            "Q8 क्या एथेनॉल जैसे विलायक में भी मिसेल का निर्माण होगा?",
            "नहीं, क्योंकि साबुन की हाइड्रोकार्बन पूँछ एथेनॉल में घुलनशील है, अतः गुच्छा नहीं बनता।",
            "मिसेल केवल जल (ध्रुवीय विलायक) में बनता है"
          ],
          "cells_en": [
            "Q8 Will a micelle form in other solvents like ethanol?",
            "No, because the hydrophobic hydrocarbon tail dissolves in ethanol, preventing clustering.",
            "Micelles form only in polar water"
          ]
        },
        {
          "cells_hi": [
            "Q10 हाइड्रोजनीकरण क्या है? इसका औद्योगिक अनुप्रयोग क्या है?",
            "Ni उत्प्रेरक के साथ असंतृप्त हाइड्रोकार्बन में H₂ जोड़कर संतृप्त बनाना।",
            "वनस्पति तेल (असंतृप्त) → वनस्पति घी (संतृप्त)"
          ],
          "cells_en": [
            "Q10 What is hydrogenation and its industrial application?",
            "Adding H₂ to unsaturated hydrocarbons over Ni catalyst to saturate them.",
            "Vegetable oil → Vanaspati ghee"
          ]
        },
        {
          "cells_hi": [
            "Q13 मक्खन और खाना पकाने के तेल में अंतर करने का रासायनिक परीक्षण दें।",
            "ब्रोमीन जल (भूरा-नारंगी) मिलाएँ: असंतृप्त तेल रंग उड़ा देता है; संतृप्त मक्खन नहीं।",
            "असंतृप्त यौगिक Br₂ जल को रंगहीन करते हैं"
          ],
          "cells_en": [
            "Q13 Chemical test to distinguish butter from cooking oil.",
            "Add bromine water: unsaturated cooking oil decolourises it; saturated butter does not.",
            "Bromine water test for unsaturation"
          ]
        }
      ]
    },
    "concept_md_hi": "### NCERT प्रश्न 9, 11 व 15 के सटीक हल\n- **प्रश्न 9 (ऑक्सीजन व एथाइन का मिश्रण वेल्डिंग में क्यों?):** एथाइन ($C_2H_2$) को शुद्ध ऑक्सीजन के साथ जलाने पर पूर्ण दहन से अत्यंत उच्च ताप वाली ऑक्सी-ऐसीटिलीन लौ मिलती है जो धातुएँ पिघला देती है। वायु (जिसमें 78% $N_2$ है) से पूर्ण दहन नहीं होता और ताप कम रहता है।\n- **प्रश्न 11 ($C_2H_6, C_3H_8, C_3H_6, C_2H_2, CH_4$ में संकलन अभिक्रिया कौन देंगे?):** केवल असंतृप्त यौगिक **$C_3H_6$ (प्रोपीन)** और **$C_2H_2$ (एथाइन)**।\n- **प्रश्न 15 (साबुन की सफाई क्रिया की क्रियाविधि):** साबुन के अणुओं का जलविरागी सिरा तेलीय मैल में घुलता है और जलरागी आयनिक सिरा जल से जुड़कर गोलाकार **मिसेल** बनाता है, जो जल में इमल्शन बनकर मैल को कपड़े से अलग कर देता है।",
    "concept_md_en": "### Solutions to NCERT Q9, Q11 & Q15\n- **Q9 (Why oxy-ethyne mixture for welding instead of air?):** Burning ethyne ($C_2H_2$) in pure oxygen produces complete combustion and an intensely hot flame for welding; air contains 78% nitrogen giving incomplete, cooler sooty flame.\n- **Q11 (Which among $C_2H_6, C_3H_8, C_3H_6, C_2H_2, CH_4$ undergo addition?):** Only unsaturated hydrocarbons **$C_3H_6$ (propene)** and **$C_2H_2$ (ethyne)**.\n- **Q15 (Mechanism of cleansing action of soap):** Hydrophobic tails dissolve in oily grease while hydrophilic ionic heads face water, forming spherical **micelles** that lift grease into an emulsion washed away by water.",
    "exam_tip_hi": "ब्रोमीन जल परीक्षण (मक्खन बनाम वनस्पति तेल) और $NaHCO_3$ परीक्षण (एथेनॉल बनाम एथेनॉइक अम्ल) — दोनों 2-अंक के सबसे पसंदीदा प्रायोगिक प्रश्न हैं!",
    "exam_tip_en": "Bromine water test (butter vs oil) and $NaHCO_3$ test (ethanol vs ethanoic acid) are BSEB’s two favourite 2-mark practical questions!",
    "glossary_terms": [
      {
        "term_hi": "समावयवी (Isomers)",
        "term_en": "Structural Isomers",
        "pronunciation_hi": "आइसोमर्स",
        "definition_hi": "समान आणविक सूत्र परंतु भिन्न संरचना सूत्र वाले कार्बनिक यौगिक (जैसे ब्यूटेन के 2 समावयवी)।",
        "definition_en": "Organic compounds having identical molecular formula but different structural arrangements."
      },
      {
        "term_hi": "सिरका (Vinegar)",
        "term_en": "Vinegar",
        "pronunciation_hi": "विनेगर",
        "definition_hi": "एथेनॉइक अम्ल का 5–8% जलीय विलयन, जो अचार के परिरक्षक के रूप में प्रयुक्त होता है।",
        "definition_en": "5–8% aqueous solution of ethanoic acid widely used as a pickle preservative."
      }
    ],
    "quick_check": {
      "q_hi": "एथेनॉल का आणविक सूत्र और इसका IUPAC प्रकार्यात्मक समूह क्या है?",
      "q_en": "What is the molecular formula and functional group of ethanol?",
      "answer_hi": "सूत्र: C₂H₅OH (या CH₃CH₂OH); प्रकार्यात्मक समूह: −OH (ऐल्कोहॉल)।",
      "answer_en": "Formula: C₂H₅OH; Functional group: −OH (Alcohol)."
    }
  },
  {
    "id": "sci4-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड विगत वर्षों के प्रश्न (BSEB PYQ 2018–2025 मास्टर बैंक)",
    "heading_en": "6. Bihar Board Previous Years Questions (BSEB PYQ 2018–2025 Master Bank)",
    "analogy_hi": "अध्याय 4 रसायन शास्त्र का **8-अंकों का बादशाह** है — हर साल कम-से-कम 4 OMR MCQ (सामान्य सूत्र, प्रकार्यात्मक समूह, सहसंयोजी आबंध, बेंजीन) और 1 बड़ा प्रश्न (साबुन-अपमार्जक/मिसेल/समजातीय श्रेणी) पक्का आता है!",
    "analogy_en": "Chapter 4 is the **8-mark king of Chemistry** — expect at least 4 OMR MCQs (general formulas, functional groups, covalent bonds, benzene) plus 1 major subjective question (soap/detergent/micelle/homologous series) every year!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB कक्षा 10 विज्ञान अध्याय 4 — विगत वर्षों के प्रश्न (2018–2025)",
      "title_en": "BSEB Class 10 Science Ch 4 — Previous Year Questions (2018–2025)",
      "headers_hi": [
        "वर्ष व अंक",
        "पूछा गया प्रश्न",
        "सटीक बोर्ड उत्तर कुंजी"
      ],
      "headers_en": [
        "Year & Marks",
        "Asked Question",
        "Exact Board Answer Key"
      ],
      "rows": [
        {
          "cells_hi": [
            "BSEB 2025 (1M)",
            "ऐल्कीन (Alkene) का सामान्य सूत्र क्या है?",
            "CₙH₂ₙ (ऐल्केन = CₙH₂ₙ₊₂, ऐल्काइन = CₙH₂ₙ₋₂)"
          ],
          "cells_en": [
            "BSEB 2025 (1M)",
            "What is the general formula of Alkenes?",
            "CₙH₂ₙ (Alkane = CₙH₂ₙ₊₂, Alkyne = CₙH₂ₙ₋₂)"
          ]
        },
        {
          "cells_hi": [
            "BSEB 2024 (1M)",
            "−CHO अभिक्रियाशील मूलक (प्रकार्यात्मक समूह) को क्या कहते हैं?",
            "ऐल्डिहाइड (Aldehyde)"
          ],
          "cells_en": [
            "BSEB 2024 (1M)",
            "The functional group −CHO is called:",
            "Aldehyde"
          ]
        },
        {
          "cells_hi": [
            "BSEB 2024 (1M)",
            "एथेन (C₂H₆) के एक अणु में कितने सहसंयोजी आबंध हैं?",
            "7 सहसंयोजी आबंध"
          ],
          "cells_en": [
            "BSEB 2024 (1M)",
            "How many covalent bonds exist in one Ethane (C₂H₆) molecule?",
            "7 covalent bonds"
          ]
        },
        {
          "cells_hi": [
            "BSEB 2023 (1M)",
            "बेंजीन (Benzene) का अणुसूत्र क्या होता है?",
            "C₆H₆"
          ],
          "cells_en": [
            "BSEB 2023 (1M)",
            "What is the molecular formula of Benzene?",
            "C₆H₆"
          ]
        },
        {
          "cells_hi": [
            "BSEB 2022 (1M)",
            "ब्यूटेनोन (Butanone) में कौन-सा प्रकार्यात्मक समूह है?",
            "कीटोन (>C=O)"
          ],
          "cells_en": [
            "BSEB 2022 (1M)",
            "Which functional group is present in Butanone?",
            "Ketone (>C=O)"
          ]
        },
        {
          "cells_hi": [
            "BSEB 2021 (2M)",
            "साबुन और अपमार्जक (Detergent) में दो प्रमुख अंतर लिखें।",
            "साबुन कठोर जल में झाग नहीं देता (स्कम); अपमार्जक कठोर जल में भी प्रभावी।"
          ],
          "cells_en": [
            "BSEB 2021 (2M)",
            "Give two key differences between Soap and Detergent.",
            "Soap forms scum in hard water; detergent cleans well even in hard water."
          ]
        },
        {
          "cells_hi": [
            "BSEB 2020 (1M)",
            "नाइट्रोजन अणु (N₂) में कितने सहसंयोजी आबंध होते हैं?",
            "3 (त्रि-आबंध, N≡N)"
          ],
          "cells_en": [
            "BSEB 2020 (1M)",
            "How many covalent bonds exist in a Nitrogen (N₂) molecule?",
            "3 (Triple bond, N≡N)"
          ]
        },
        {
          "cells_hi": [
            "BSEB 2019 (5M)",
            "साबुन की सफाई प्रक्रिया (मिसेल निर्माण) की क्रियाविधि चित्र सहित समझाएँ तथा समजातीय श्रेणी को परिभाषित करें।",
            "मिसेल संरचना (जलविरागी पूँछ + जलरागी सिरा) + समजातीय श्रेणी (−CH₂−)"
          ],
          "cells_en": [
            "BSEB 2019 (5M)",
            "Explain soap cleansing action (micelle) with diagram and define homologous series.",
            "Micelle structure (hydrophobic tail + hydrophilic head) + homologous series (−CH₂−)"
          ]
        }
      ]
    },
    "concept_md_hi": "### 2026 बोर्ड परीक्षा संभावित हाई-यील्ड प्रश्न\n1. **1M OMR:** ऐल्केन/ऐल्कीन/ऐल्काइन के सामान्य सूत्र, $-OH/-CHO/-COOH/>C=O$ पहचान, बेंजीन ($C_6H_6$), पेंटेन के समावयवी (3), सबसे सरल हाइड्रोकार्बन (मेथेन $CH_4$)।\n2. **2M लघु:** हाइड्रोजनीकरण क्या है? समजातीय श्रेणी की विशेषताएँ लिखें। एस्टरीकरण का समीकरण लिखें।\n3. **5M दीर्घ:** साबुन की सफाई क्रिया (मिसेल निर्माण) का स्वच्छ चित्र वर्णन करें तथा साबुन व अपमार्जक में अंतर स्पष्ट करें।",
    "concept_md_en": "### High-Yield Predicted Questions for 2026\n1. **1M OMR:** Alkane/Alkene/Alkyne formulas, functional groups, Benzene ($C_6H_6$), Pentane isomers (3), simplest hydrocarbon (Methane $CH_4$).\n2. **2M Short:** Define hydrogenation, homologous series, and esterification with equations.\n3. **5M Long:** Explain cleansing action of soap (micelle formation) with diagram description and contrast soap vs detergent.",
    "exam_tip_hi": "ट्रिक \"2 ज्यादा, बराबर, 2 कम\": ऐल्केन = $C_nH_{2n+2}$, ऐल्कीन = $C_nH_{2n}$, ऐल्काइन = $C_nH_{2n-2}$ — कभी गलती नहीं होगी!",
    "exam_tip_en": "Shortcut \"+2, 0, −2\": Alk**a**ne = $C_nH_{2n+2}$, Alk**e**ne = $C_nH_{2n}$, Alk**y**ne = $C_nH_{2n-2}$!",
    "glossary_terms": [
      {
        "term_hi": "प्रकार्यात्मक समूह (Functional Group)",
        "term_en": "Functional Group",
        "pronunciation_hi": "फंक्शनल ग्रुप",
        "definition_hi": "परमाणु या परमाणुओं का वह विशिष्ट समूह जो किसी कार्बनिक यौगिक के रासायनिक गुणधर्म निर्धारित करता है।",
        "definition_en": "An atom or group of atoms that determines the characteristic chemical properties of an organic compound."
      },
      {
        "term_hi": "अपरूप (Allotropes)",
        "term_en": "Allotropes",
        "pronunciation_hi": "एलोट्रोप्स",
        "definition_hi": "एक ही तत्व के विभिन्न भौतिक रूप जिनके भौतिक गुण भिन्न पर रासायनिक गुण समान हों (हीरा, ग्रेफाइट, फुलरीन)।",
        "definition_en": "Different structural forms of the same element with distinct physical properties (diamond, graphite, fullerene)."
      }
    ],
    "quick_check": {
      "q_hi": "पेंटेन ($C_5H_{12}$) के कुल कितने संरचनात्मक समावयवी संभव हैं?",
      "q_en": "How many structural isomers are possible for Pentane ($C_5H_{12}$)?",
      "answer_hi": "3 समावयवी (n-पेंटेन, आइसो-पेंटेन, नियो-पेंटेन)।",
      "answer_en": "3 isomers (n-pentane, isopentane, neopentane)."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [
    {
      "latex": "C_nH_{2n+2} \\text{ (Alkane)},\\quad C_nH_{2n} \\text{ (Alkene)},\\quad C_nH_{2n-2} \\text{ (Alkyne)}",
      "label_hi": "हाइड्रोकार्बन के तीन सामान्य सूत्र",
      "label_en": "Three General Formulas of Hydrocarbons"
    },
    {
      "latex": "CH_3CH_2OH \\xrightarrow{\\text{Conc. } H_2SO_4, 443\\text{ K}} CH_2=CH_2 + H_2O",
      "label_hi": "एथेनॉल का निर्जलीकरण",
      "label_en": "Dehydration of Ethanol"
    },
    {
      "latex": "CH_3COOH + C_2H_5OH \\xrightarrow{\\text{Acid}} CH_3COOC_2H_5 + H_2O",
      "label_hi": "एस्टरीकरण अभिक्रिया",
      "label_en": "Esterification Reaction"
    },
    {
      "latex": "CH_3COOC_2H_5 + NaOH \\rightarrow C_2H_5OH + CH_3COONa",
      "label_hi": "साबुनीकरण (Saponification)",
      "label_en": "Saponification"
    }
  ],
  "key_dates_or_facts": [
    {
      "tag": "−CH₂− (14 u)",
      "fact_hi": "समजातीय श्रेणी के दो क्रमागत सदस्यों में −CH₂− सूत्र व 14 u द्रव्यमान का अंतर होता है।",
      "fact_en": "Successive members of a homologous series differ by −CH₂− and 14 u mass."
    },
    {
      "tag": "7 Bonds",
      "fact_hi": "एथेन (C₂H₆) में 7 सहसंयोजी आबंध और नाइट्रोजन (N₂) में 3 (त्रि-आबंध) होते हैं।",
      "fact_en": "Ethane (C₂H₆) has 7 covalent bonds and Nitrogen (N₂) has a triple bond."
    },
    {
      "tag": "5–8% Vinegar",
      "fact_hi": "एथेनॉइक अम्ल का 5–8% जलीय विलयन सिरका कहलाता है; शुद्ध गलनांक 290 K।",
      "fact_en": "5–8% aqueous ethanoic acid is vinegar; pure melting point is 290 K."
    },
    {
      "tag": "C₆H₆ & C-60",
      "fact_hi": "बेंजीन का सूत्र C₆H₆ तथा बकमिनस्टर फुलरीन (C-60) का आकार फुटबॉल जैसा होता है।",
      "fact_en": "Benzene is C₆H₆ and Buckminsterfullerene (C-60) is shaped like a football."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "ऐल्कीन (CₙH₂ₙ) और ऐल्काइन (CₙH₂ₙ₋₂) के सूत्र आपस में बदल देना।",
      "mistake_en": "Swapping general formulas of Alkene and Alkyne.",
      "fix_hi": "क्रम याद रखें: ऐल्केन (+2), ऐल्कीन (0), ऐल्काइन (−2)।",
      "fix_en": "Alphabetical order: Alk-a-ne (+2), Alk-e-ne (0), Alk-y-ne (−2)."
    },
    {
      "mistake_hi": "−CHO (ऐल्डिहाइड) और −OH (ऐल्कोहॉल) के अनुलग्न (−al बनाम −ol) में भ्रम।",
      "mistake_en": "Confusing suffixes −al (aldehyde) and −ol (alcohol).",
      "fix_hi": "ऐल्कोहॉल में O आता है → −ol; ऐल्डिहाइड में A आता है → −al!",
      "fix_en": "Alcoh**ol** ends in **−ol**; **Al**dehyde starts with **−al**!"
    },
    {
      "mistake_hi": "मिसेल में जलरागी और जलविरागी सिरे की दिशा उल्टी बना देना।",
      "mistake_en": "Drawing hydrophobic and hydrophilic ends backward in a micelle.",
      "fix_hi": "तेल की बूँद के अंदर हमेशा लंबी जलविरागी पूँछ रहती है और बाहर पानी की तरफ Na⁺ गोल सिरा।",
      "fix_en": "Long hydrophobic tail always points inward into oil; round ionic Na⁺ head always faces water."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "सामान्य सूत्र, प्रकार्यात्मक समूह व IUPAC नामकरण",
      "topic_en": "General Formulas, Functional Groups & IUPAC Naming",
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
      "topic_hi": "एथेनॉल, एथेनॉइक अम्ल, एस्टरीकरण व हाइड्रोजनीकरण",
      "topic_en": "Ethanol, Ethanoic Acid, Esterification & Hydrogenation",
      "years": [
        "2020",
        "2022",
        "2024"
      ],
      "expected_marks": 2
    },
    {
      "topic_hi": "साबुन की सफाई क्रिया (मिसेल) व साबुन-अपमार्जक अंतर",
      "topic_en": "Micelle Cleansing Action & Soap vs Detergent",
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
  'bseb-10-sci-ch4',
  3,
  'विद्यार्थी सहसंयोजी बंधन, शृंखलन, संतृप्त/असंतृप्त हाइड्रोकार्बन, 5 प्रकार्यात्मक समूहों के IUPAC नाम, एथेनॉल-एथेनॉइक अम्ल की अभिक्रियाएँ तथा मिसेल की सफाई क्रिया को चित्र सहित समझा सकेंगे।',
  'Students will master covalent bonding, catenation, hydrocarbon series, IUPAC naming of 5 functional groups, ethanol/ethanoic acid reactions, and micelle cleansing.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "पीरियड 1: सहसंयोजी आबंध, अपरूप व ऐल्केन-ऐल्कीन-ऐल्काइन",
    "phase_en": "Period 1: Covalent Bonding, Allotropes & Hydrocarbon Series",
    "teacher_action_hi": "पेंसिल (ग्रेफाइट) व हीरे की तुलना से शुरू करें। CH₄, O₂, N₂ व C₂H₆ की इलेक्ट्रॉन बिंदु संरचना बोर्ड पर बनाएँ। 1–6 कार्बन के मूल शब्द व +2/0/−2 सूत्र अभ्यास करवाएँ।",
    "teacher_action_en": "Contrast graphite and diamond. Draw electron-dot structures of CH₄, O₂, N₂, and C₂H₆ on the board. Drill root words (Meth–Hex) and the +2/0/−2 formulas.",
    "student_check_hi": "अचानक प्रश्न: \"कार्बन आयनिक आबंध (C⁴⁺ या C⁴⁻) क्यों नहीं बनाता?\"",
    "student_check_en": "Cold-call check: \"Why does carbon neither form C⁴⁺ nor C⁴⁻ ions?\""
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "पीरियड 2: प्रकार्यात्मक समूह, IUPAC नामकरण, समजातीय श्रेणी व अभिक्रियाएँ",
    "phase_en": "Period 2: Functional Groups, IUPAC Naming, Homologous Series & Reactions",
    "teacher_action_hi": "बोर्ड पर 5 प्रकार्यात्मक समूहों की सारणी बनाकर छात्रों से 5 नाम (क्लोरोप्रोपेन, एथेनॉल, एथेनैल, प्रोपेनोन, एथेनॉइक अम्ल) बनवाएँ। हाइड्रोजनीकरण व एस्टरीकरण समीकरण समझाएँ।",
    "teacher_action_en": "Build the 5-group table on the board and guide students to name 5 compounds. Explain hydrogenation (Ni catalyst) and esterification.",
    "student_check_hi": "त्वरित जाँच: \"CH₃OH और C₂H₅OH के आणविक द्रव्यमान में कितना अंतर है?\"",
    "student_check_en": "Quick check: \"What is the molecular mass difference between CH₃OH and C₂H₅OH?\""
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "पीरियड 3: मिसेल चित्र, साबुन बनाम अपमार्जक व BSEB OMR अभ्यास",
    "phase_en": "Period 3: Micelle Diagram, Soap vs Detergent & BSEB OMR Practice",
    "teacher_action_hi": "बोर्ड पर गोलाकार मिसेल चित्र बनाकर जलविरागी पूँछ व जलरागी सिर की भूमिका समझाएँ। गाँव के बोरिंग के कठोर पानी में साबुन बनाम सर्फ (अपमार्जक) के अनुभव से जोड़ें।",
    "teacher_action_en": "Draw the spherical micelle on the board highlighting hydrophobic tail and hydrophilic head. Connect to soap scum vs detergent in village hard water.",
    "student_check_hi": "अंतिम जाँच: \"एथेनॉल और एथेनॉइक अम्ल में बेकिंग सोडा डालकर अंतर कैसे करेंगे?\"",
    "student_check_en": "Exit check: \"How does baking soda distinguish ethanol from ethanoic acid?\""
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "हाइड्रोकार्बन व प्रकार्यात्मक समूह बॉक्स",
    "heading_en": "Hydrocarbons & Functional Groups Box",
    "points_hi": [
      "ऐल्केन = CₙH₂ₙ₊₂ (−) · ऐल्कीन = CₙH₂ₙ (=) · ऐल्काइन = CₙH₂ₙ₋₂ (≡)",
      "−OH (ऑल) · −CHO (ऐल) · >C=O (ओन) · −COOH (ओइक अम्ल)",
      "समजातीय श्रेणी क्रमागत अंतर = −CH₂− (14 u)"
    ],
    "points_en": [
      "Alkane = CₙH₂ₙ₊₂ (−) · Alkene = CₙH₂ₙ (=) · Alkyne = CₙH₂ₙ₋₂ (≡)",
      "−OH (−ol) · −CHO (−al) · >C=O (−one) · −COOH (−oic acid)",
      "Homologous consecutive difference = −CH₂− (14 u)"
    ]
  },
  {
    "heading_hi": "एस्टरीकरण, निर्जलीकरण व मिसेल",
    "heading_en": "Esterification, Dehydration & Micelle",
    "points_hi": [
      "C₂H₅OH → CH₂=CH₂ + H₂O (सांद्र H₂SO₄, 443 K)",
      "CH₃COOH + C₂H₅OH → CH₃COOC₂H₅ (एस्टर) + H₂O",
      "मिसेल: जलविरागी पूँछ (तेल अंदर) + जलरागी Na⁺ सिरा (जल बाहर)"
    ],
    "points_en": [
      "C₂H₅OH → CH₂=CH₂ + H₂O (conc. H₂SO₄, 443 K)",
      "CH₃COOH + C₂H₅OH → CH₃COOC₂H₅ (Ester) + H₂O",
      "Micelle: Hydrophobic tail (in oil) + Hydrophilic Na⁺ head (in water)"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "शून्य-लागत \"तेल-पानी-साबुन इमल्शन\" बोतल प्रदर्शन",
    "title_en": "Zero-Cost \"Oil-Water-Soap Emulsion\" Bottle Demo",
    "materials_hi": "दो पारदर्शी प्लास्टिक बोतलें, पानी, 4 बूँद सरसों का तेल और थोड़ा साबुन/डिटर्जेंट का घोल।",
    "materials_en": "Two clear plastic bottles, water, 4 drops of mustard oil, and a pinch of soap/detergent.",
    "steps_hi": "पहली बोतल में केवल पानी व तेल हिलाकर दिखाएँ — तेल तुरंत ऊपर अलग परत बना लेता है। दूसरी बोतल में साबुन डालकर हिलाएँ — दूधिया इमल्शन (मिसेल) बनता है और तेल घुलकर तैरने लगता है।",
    "steps_en": "Shake oil and water in Bottle 1 — oil separates right back to the top. Add soap to Bottle 2 and shake — a cloudy emulsion (micelles) suspends the oil droplets."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "मेथेन, एथेन, एथीन, एथाइन और बेंजीन के संरचना सूत्र साफ-साफ बनाएँ।",
    "task_en": "Draw clean structural formulas of Methane, Ethane, Ethene, Ethyne, and Benzene."
  },
  {
    "level": "BOARD",
    "task_hi": "समजातीय श्रेणी, हाइड्रोजनीकरण और एस्टरीकरण को एक-एक संतुलित समीकरण सहित समझाएँ।",
    "task_en": "Explain homologous series, hydrogenation, and esterification with one balanced equation each."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "पेंटेन (C₅H₁₂) के तीनों संरचनात्मक समावयवी बनाएँ और मिसेल का नामांकित चित्र तैयार करें।",
    "task_en": "Draw all three structural isomers of Pentane (C₅H₁₂) and a labelled soap micelle diagram."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र C₂H₆ (एथेन) में केवल 6 सहसंयोजी आबंध गिन लेते हैं (C−C आबंध भूल जाते हैं)।",
    "misconception_en": "Students count only 6 covalent bonds in ethane (forgetting the C−C bond).",
    "correction_hi": "6 C−H आबंध + 1 C−C आबंध = कुल 7 सहसंयोजी आबंध।",
    "correction_en": "6 C−H bonds + 1 C−C bond = 7 total covalent bonds."
  },
  {
    "misconception_hi": "छात्र सोचते हैं कि एथिल अल्कोहल में −OH होने के कारण यह क्षार (NaOH जैसा) है।",
    "misconception_en": "Students think −OH in ethanol makes it a base like NaOH.",
    "correction_hi": "एथेनॉल में −OH सहसंयोजी आबंध से जुड़ा है, आयनिक नहीं — यह OH⁻ आयन नहीं देता और उदासीन होता है।",
    "correction_en": "In ethanol, −OH is covalently bonded, not ionic — it does not release OH⁻ and is neutral."
  },
  {
    "misconception_hi": "छात्र सोचते हैं कि कठोर जल में झाग न बनने का कारण केवल पानी का ठंडा होना है।",
    "misconception_en": "Students think cold water temperature prevents soap lather.",
    "correction_hi": "असली कारण जल में घुले Ca²⁺ और Mg²⁺ लवण हैं जो साबुन से अघुलनशील स्कम बनाते हैं।",
    "correction_en": "The real reason is dissolved Ca²⁺ and Mg²⁺ salts reacting with soap to form insoluble scum."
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
    '10000022-0004-4000-8000-000000000001', 'bseb-10-sci', 'bseb-10-sci-ch4', 'Hydrocarbon General Formulas', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2025',
    'ऐल्केन, ऐल्कीन और ऐल्काइन के सामान्य सूत्र एवं आबंध याद करें।',
    'Memorise the general formulas and bond types of Alkane, Alkene, and Alkyne.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "ऐल्केन, ऐल्कीन और ऐल्काइन के सामान्य सूत्र और प्रथम सदस्य क्या हैं?",
  "front_en": "What are the general formulas and first members of Alkane, Alkene, and Alkyne?",
  "back_hi": "ऐल्केन = CₙH₂ₙ₊₂ (मेथेन CH₄, एकल) · ऐल्कीन = CₙH₂ₙ (एथीन C₂H₄, द्वि) · ऐल्काइन = CₙH₂ₙ₋₂ (एथाइन C₂H₂, त्रि)",
  "back_en": "Alkane = CₙH₂ₙ₊₂ (CH₄, single) · Alkene = CₙH₂ₙ (C₂H₄, double) · Alkyne = CₙH₂ₙ₋₂ (C₂H₂, triple)",
  "pronunciation_hi": "ऐल्केन, ऐल्कीन, ऐल्काइन",
  "mnemonic_hi": "क्रम: +2, 0, −2! (मेथीन और मेथाइन संभव नहीं क्योंकि द्वि/त्रि आबंध के लिए कम-से-कम 2 C चाहिए)",
  "mnemonic_en": "Sequence: +2, 0, −2! (Alkenes & Alkynes start at n = 2 carbons)",
  "formula_latex": "C_nH_{2n+2},\\quad C_nH_{2n},\\quad C_nH_{2n-2}"
}$json$::jsonb,
    true
  ),
  (
    '10000022-0004-4000-8000-000000000002', 'bseb-10-sci', 'bseb-10-sci-ch4', 'Functional Groups Flashcard', 'PRACTICE', 'FLASHCARD', 'BOARD', 'BSEB 2024',
    'चार प्रमुख प्रकार्यात्मक समूह (−OH, −CHO, >C=O, −COOH) के नाम और अनुलग्न याद करें।',
    'Memorise names and suffixes of the 4 major functional groups (−OH, −CHO, >C=O, −COOH).',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "−OH, −CHO, >C=O तथा −COOH किस प्रकार्यात्मक समूह के प्रतीक हैं?",
  "front_en": "Which functional groups do −OH, −CHO, >C=O, and −COOH represent?",
  "back_hi": "−OH = ऐल्कोहॉल (−ol) · −CHO = ऐल्डिहाइड (−al) · >C=O = कीटोन (−one) · −COOH = कार्बोक्सिलिक अम्ल (−oic acid)",
  "back_en": "−OH = Alcohol (−ol) · −CHO = Aldehyde (−al) · >C=O = Ketone (−one) · −COOH = Carboxylic acid (−oic acid)",
  "pronunciation_hi": "ऐल्कोहॉल, ऐल्डिहाइड, कीटोन, कार्बोक्सिलिक एसिड",
  "mnemonic_hi": "1 O अकेला = ऐल्कोहॉल; बीच में C=O = कीटोन; किनारे CHO = ऐल्डिहाइड; दो O (COOH) = अम्ल!",
  "mnemonic_en": "Single −OH = Alcohol; middle C=O = Ketone; end −CHO = Aldehyde; two O (−COOH) = Acid!"
}$json$::jsonb,
    true
  ),
  (
    '10000022-0004-4000-8000-000000000003', 'bseb-10-sci', 'bseb-10-sci-ch4', 'Functional Groups Match', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2023',
    'प्रकार्यात्मक समूहों और कार्बनिक यौगिकों को उनके सही नाम से मिलाएँ:',
    'Match each functional group or organic formula with its correct name:',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "प्रत्येक सूत्र को उसके सही नाम या समूह से जोड़ें",
  "instruction_en": "Pair each formula on the left with its correct name on the right",
  "pairs": [
    {
      "id": "p1",
      "left_hi": "−OH",
      "left_en": "−OH",
      "right_hi": "ऐल्कोहॉल समूह (−ol)",
      "right_en": "Alcohol group (−ol)"
    },
    {
      "id": "p2",
      "left_hi": "−CHO",
      "left_en": "−CHO",
      "right_hi": "ऐल्डिहाइड समूह (−al)",
      "right_en": "Aldehyde group (−al)"
    },
    {
      "id": "p3",
      "left_hi": ">C=O",
      "left_en": ">C=O",
      "right_hi": "कीटोन समूह (−one)",
      "right_en": "Ketone group (−one)"
    },
    {
      "id": "p4",
      "left_hi": "−COOH",
      "left_en": "−COOH",
      "right_hi": "कार्बोक्सिलिक अम्ल (−oic acid)",
      "right_en": "Carboxylic acid (−oic acid)"
    },
    {
      "id": "p5",
      "left_hi": "C₆H₆",
      "left_en": "C₆H₆",
      "right_hi": "बेंजीन (ऐरोमैटिक वलय)",
      "right_en": "Benzene (Aromatic ring)"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000022-0004-4000-8000-000000000004', 'bseb-10-sci', 'bseb-10-sci-ch4', 'Soap Micelle Anatomy', 'PRACTICE', 'DIAGRAM_LABEL', 'BOARD', 'BSEB 2024',
    'साबुन के मिसेल (Micelle) के चित्र में अंकित भाग (1), (2), (3) और (4) को पहचानें:',
    'Identify labeled parts (1), (2), (3), and (4) in the soap micelle diagram:',
    NULL, NULL,
    'तेल बीच में होता है; लंबी पूँछ तेल की ओर और गोल Na⁺ सिरा बाहर पानी की ओर होता है।', 'Oil sits at the centre; long tails point into oil and round Na⁺ heads face surrounding water.',
    '(1) तेलीय मैल की बूँद, (2) जलविरागी हाइड्रोकार्बन पूँछ, (3) जलरागी आयनिक सिरा (Na⁺), (4) चारों ओर का जल माध्यम।', '(1) Oily dirt droplet, (2) Hydrophobic hydrocarbon tail, (3) Hydrophilic ionic head (Na⁺), (4) Surrounding water.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "DIAGRAM_LABEL",
  "instruction_hi": "मिसेल के चारों बिंदुओं (1–4) का सही नाम चुनें",
  "instruction_en": "Select the correct label for each micelle part (1–4)",
  "diagram": {
    "type": "SVG_DIAGRAM",
    "title_hi": "साबुन के मिसेल का नामांकन अभ्यास",
    "title_en": "Label the Soap Micelle Structure",
    "caption_hi": "केंद्र में तेलीय बूँद के चारों ओर साबुन अणु व्यवस्थित हैं।",
    "caption_en": "Soap molecules cluster radially around a central oil droplet.",
    "viewBox": "0 0 560 250",
    "elements": [
      {
        "kind": "rect",
        "x": 20,
        "y": 15,
        "width": 520,
        "height": 220,
        "rx": 12,
        "fill": "#EFF6FF",
        "stroke": "#93C5FD",
        "strokeWidth": 2
      },
      {
        "kind": "circle",
        "cx": 280,
        "cy": 125,
        "r": 34,
        "fill": "#F59E0B",
        "stroke": "#B45309",
        "strokeWidth": 2
      },
      {
        "kind": "line",
        "x1": 280,
        "y1": 91,
        "x2": 280,
        "y2": 45,
        "stroke": "#1E3A8A",
        "strokeWidth": 3
      },
      {
        "kind": "line",
        "x1": 280,
        "y1": 159,
        "x2": 280,
        "y2": 205,
        "stroke": "#1E3A8A",
        "strokeWidth": 3
      },
      {
        "kind": "line",
        "x1": 246,
        "y1": 125,
        "x2": 196,
        "y2": 125,
        "stroke": "#1E3A8A",
        "strokeWidth": 3
      },
      {
        "kind": "line",
        "x1": 314,
        "y1": 125,
        "x2": 364,
        "y2": 125,
        "stroke": "#1E3A8A",
        "strokeWidth": 3
      },
      {
        "kind": "line",
        "x1": 256,
        "y1": 101,
        "x2": 222,
        "y2": 67,
        "stroke": "#1E3A8A",
        "strokeWidth": 3
      },
      {
        "kind": "line",
        "x1": 304,
        "y1": 101,
        "x2": 338,
        "y2": 67,
        "stroke": "#1E3A8A",
        "strokeWidth": 3
      },
      {
        "kind": "line",
        "x1": 256,
        "y1": 149,
        "x2": 222,
        "y2": 183,
        "stroke": "#1E3A8A",
        "strokeWidth": 3
      },
      {
        "kind": "line",
        "x1": 304,
        "y1": 149,
        "x2": 338,
        "y2": 183,
        "stroke": "#1E3A8A",
        "strokeWidth": 3
      },
      {
        "kind": "circle",
        "cx": 280,
        "cy": 42,
        "r": 8,
        "fill": "#059669"
      },
      {
        "kind": "circle",
        "cx": 280,
        "cy": 208,
        "r": 8,
        "fill": "#059669"
      },
      {
        "kind": "circle",
        "cx": 192,
        "cy": 125,
        "r": 8,
        "fill": "#059669"
      },
      {
        "kind": "circle",
        "cx": 368,
        "cy": 125,
        "r": 8,
        "fill": "#059669"
      },
      {
        "kind": "circle",
        "cx": 218,
        "cy": 63,
        "r": 8,
        "fill": "#059669"
      },
      {
        "kind": "circle",
        "cx": 342,
        "cy": 63,
        "r": 8,
        "fill": "#059669"
      },
      {
        "kind": "circle",
        "cx": 218,
        "cy": 187,
        "r": 8,
        "fill": "#059669"
      },
      {
        "kind": "circle",
        "cx": 342,
        "cy": 187,
        "r": 8,
        "fill": "#059669"
      },
      {
        "kind": "circle",
        "cx": 280,
        "cy": 125,
        "r": 8,
        "fill": "#DC2626"
      },
      {
        "kind": "circle",
        "cx": 338,
        "cy": 125,
        "r": 7,
        "fill": "#1E3A8A"
      },
      {
        "kind": "circle",
        "cx": 368,
        "cy": 125,
        "r": 7,
        "fill": "#059669"
      },
      {
        "kind": "circle",
        "cx": 470,
        "cy": 175,
        "r": 8,
        "fill": "#0284C7"
      },
      {
        "kind": "label",
        "x": 280,
        "y": 112,
        "text_hi": "(1)",
        "text_en": "(1)",
        "fill": "#FFFFFF",
        "fontSize": 12,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "label",
        "x": 338,
        "y": 112,
        "text_hi": "(2)",
        "text_en": "(2)",
        "fill": "#1E3A8A",
        "fontSize": 12,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "label",
        "x": 390,
        "y": 129,
        "text_hi": "(3)",
        "text_en": "(3)",
        "fill": "#059669",
        "fontSize": 12,
        "anchor": "start",
        "bold": true
      },
      {
        "kind": "label",
        "x": 470,
        "y": 158,
        "text_hi": "(4)",
        "text_en": "(4)",
        "fill": "#0284C7",
        "fontSize": 12,
        "anchor": "middle",
        "bold": true
      }
    ]
  },
  "hotspots": [
    {
      "id": "h1",
      "x": 280,
      "y": 125,
      "label_code": "1",
      "answer_hi": "तेल की बूँद (केंद्र)",
      "answer_en": "Oil Droplet (Core)",
      "options_hi": [
        "तेल की बूँद (केंद्र)",
        "जलविरागी हाइड्रोकार्बन पूँछ",
        "जलरागी आयनिक सिरा (Na⁺)",
        "चारों ओर जल माध्यम"
      ],
      "options_en": [
        "Oil Droplet (Core)",
        "Hydrophobic hydrocarbon tail",
        "Hydrophilic ionic head (Na⁺)",
        "Surrounding water medium"
      ]
    },
    {
      "id": "h2",
      "x": 338,
      "y": 125,
      "label_code": "2",
      "answer_hi": "जलविरागी हाइड्रोकार्बन पूँछ",
      "answer_en": "Hydrophobic hydrocarbon tail",
      "options_hi": [
        "तेल की बूँद (केंद्र)",
        "जलविरागी हाइड्रोकार्बन पूँछ",
        "जलरागी आयनिक सिरा (Na⁺)",
        "चारों ओर जल माध्यम"
      ],
      "options_en": [
        "Oil Droplet (Core)",
        "Hydrophobic hydrocarbon tail",
        "Hydrophilic ionic head (Na⁺)",
        "Surrounding water medium"
      ]
    },
    {
      "id": "h3",
      "x": 368,
      "y": 125,
      "label_code": "3",
      "answer_hi": "जलरागी आयनिक सिरा (Na⁺)",
      "answer_en": "Hydrophilic ionic head (Na⁺)",
      "options_hi": [
        "तेल की बूँद (केंद्र)",
        "जलविरागी हाइड्रोकार्बन पूँछ",
        "जलरागी आयनिक सिरा (Na⁺)",
        "चारों ओर जल माध्यम"
      ],
      "options_en": [
        "Oil Droplet (Core)",
        "Hydrophobic hydrocarbon tail",
        "Hydrophilic ionic head (Na⁺)",
        "Surrounding water medium"
      ]
    },
    {
      "id": "h4",
      "x": 470,
      "y": 175,
      "label_code": "4",
      "answer_hi": "चारों ओर जल माध्यम",
      "answer_en": "Surrounding water medium",
      "options_hi": [
        "तेल की बूँद (केंद्र)",
        "जलविरागी हाइड्रोकार्बन पूँछ",
        "जलरागी आयनिक सिरा (Na⁺)",
        "चारों ओर जल माध्यम"
      ],
      "options_en": [
        "Oil Droplet (Core)",
        "Hydrophobic hydrocarbon tail",
        "Hydrophilic ionic head (Na⁺)",
        "Surrounding water medium"
      ]
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000022-0004-4000-8000-000000000005', 'bseb-10-sci', 'bseb-10-sci-ch4', 'Ethanol Dehydration Builder', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB 2023',
    '443 K पर एथेनॉल के निर्जलीकरण का सही रासायनिक समीकरण क्रमबद्ध करें:',
    'Arrange the tokens to form the dehydration equation of ethanol at 443 K:',
    NULL, NULL,
    'एथेनॉल से एक जल अणु (H₂O) निकलकर एथीन (CH₂=CH₂) बनता है।', 'Removing one water molecule (H₂O) from ethanol produces ethene (CH₂=CH₂).',
    'CH₃CH₂OH → CH₂=CH₂ + H₂O (सांद्र H₂SO₄ निर्जलीकारक के रूप में कार्य करता है)।', 'CH₃CH₂OH → CH₂=CH₂ + H₂O (concentrated H₂SO₄ acts as dehydrating agent).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "एथेनॉल से एथीन बनने का समीकरण बनाएँ",
  "prompt_en": "Build the dehydration equation of Ethanol",
  "grammar_formula": "Ethanol (443 K, conc. H₂SO₄) → Ethene + Water",
  "tokens": [
    "CH₃CH₂OH",
    "→",
    "CH₂=CH₂",
    "+",
    "H₂O"
  ],
  "distractors": [
    "CH₄",
    "CO₂",
    "CH₃COOH"
  ],
  "correct_sentence": "CH₃CH₂OH → CH₂=CH₂ + H₂O",
  "pronunciation_hi": "सी-एच-थ्री सी-एच-टू ओ-एच गिव्स सी-एच-टू डबल बॉन्ड सी-एच-टू प्लस एच-टू-ओ"
}$json$::jsonb,
    true
  ),
  (
    '10000022-0004-4000-8000-000000000006', 'bseb-10-sci', 'bseb-10-sci-ch4', 'Hard Water Detergent Choice', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2024',
    'गाँव के चापाकल के कठोर जल में साबुन लगाने पर सफेद दही जैसा स्कम जम रहा है और झाग नहीं बन रहा। कपड़े साफ करने का सबसे अच्छा उपाय क्या है?',
    'Soap fails to lather and forms white curdy scum in village hand-pump hard water. What is the best solution for washing clothes?',
    NULL, NULL,
    'ऐसे शोधक का उपयोग करें जो Ca²⁺ और Mg²⁺ आयनों के साथ अघुलनशील अवक्षेप नहीं बनाता।', 'Choose a cleansing agent that does not form insoluble precipitates with Ca²⁺ and Mg²⁺ ions.',
    'संश्लेषित अपमार्जक (Detergent) के आवेशित सिरे Ca²⁺/Mg²⁺ आयनों के साथ अवक्षेप नहीं बनाते, अतः कठोर जल में भी खूब झाग देते हैं।', 'Charged ends of synthetic detergents do not form insoluble precipitates with Ca²⁺/Mg²⁺ ions, cleaning smoothly in hard water.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "PROMPT_BUILDER",
  "scene_title_hi": "कठोर जल धुलाई विज्ञान लैब",
  "scene_title_en": "Hard Water Laundry Science Lab",
  "prompt_hi": "चापाकल के जल में Ca²⁺ और Mg²⁺ लवण घुले हैं जिससे नहाने का साबुन स्कम बना रहा है। सही उपाय चुनें:",
  "prompt_en": "Hand-pump water contains dissolved Ca²⁺ and Mg²⁺ salts causing soap scum. Pick the right choice:",
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "पानी में अधिक साधारण नमक (NaCl) मिलाना",
      "label_en": "Add excess common salt (NaCl) to water"
    },
    {
      "id": "c2",
      "icon": "PenTool",
      "label_hi": "पानी में सिरका (एथेनॉइक अम्ल) डालना",
      "label_en": "Add vinegar (ethanoic acid) to water"
    },
    {
      "id": "c3",
      "icon": "Search",
      "label_hi": "केवल सरसों का तेल मिलाकर रगड़ना",
      "label_en": "Rub with mustard oil alone"
    },
    {
      "id": "c4",
      "icon": "Sparkles",
      "label_hi": "संश्लेषित अपमार्जक (Detergent) का उपयोग करना",
      "label_en": "Use a synthetic detergent (sulphonate/ammonium salt)"
    }
  ],
  "correct_choice_id": "c4"
}$json$::jsonb,
    true
  ),
  (
    '10000022-0004-4000-8000-000000000007', 'bseb-10-sci', 'bseb-10-sci-ch4', 'Alkene General Formula', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2025',
    'ऐल्कीन (Alkene) श्रेणी का सामान्य सूत्र क्या होता है?',
    'What is the general formula of the Alkene series?',
    $json$[{"key":"A","text_hi":"CₙH₂ₙ","text_en":"CₙH₂ₙ"},{"key":"B","text_hi":"CₙH₂ₙ₊₂","text_en":"CₙH₂ₙ₊₂"},{"key":"C","text_hi":"CₙH₂ₙ₋₂","text_en":"CₙH₂ₙ₋₂"},{"key":"D","text_hi":"CₙH₂ₙ₊₁","text_en":"CₙH₂ₙ₊₁"}]$json$::jsonb, 'A',
    'एथीन (C₂H₄) में हाइड्रोजन की संख्या कार्बन से ठीक दोगुनी है।', 'In ethene (C₂H₄), hydrogen atoms are exact double the carbon atoms.',
    'ऐल्कीन का सामान्य सूत्र CₙH₂ₙ होता है (ऐल्केन = CₙH₂ₙ₊₂, ऐल्काइन = CₙH₂ₙ₋₂)।', 'Alkenes follow CₙH₂ₙ (Alkane = CₙH₂ₙ₊₂, Alkyne = CₙH₂ₙ₋₂).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0004-4000-8000-000000000008', 'bseb-10-sci', 'bseb-10-sci-ch4', 'Ethane Covalent Bonds', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'एथेन ($C_2H_6$) के एक अणु में कुल कितने सहसंयोजी आबंध होते हैं?',
    'How many covalent bonds are present in a molecule of ethane ($C_2H_6$)?',
    $json$[{"key":"A","text_hi":"6 सहसंयोजी आबंध","text_en":"6 covalent bonds"},{"key":"B","text_hi":"7 सहसंयोजी आबंध","text_en":"7 covalent bonds"},{"key":"C","text_hi":"8 सहसंयोजी आबंध","text_en":"8 covalent bonds"},{"key":"D","text_hi":"9 सहसंयोजी आबंध","text_en":"9 covalent bonds"}]$json$::jsonb, 'B',
    'दोनों कार्बन के बीच के एक C−C आबंध को गिनना न भूलें!', 'Do not forget to count the single C−C bond between the two carbons!',
    'एथेन (H₃C−CH₃) में 6 C−H आबंध और 1 C−C आबंध = कुल 7 सहसंयोजी आबंध होते हैं।', 'Ethane has 6 C−H bonds plus 1 C−C bond, totalling 7 covalent bonds.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0004-4000-8000-000000000009', 'bseb-10-sci', 'bseb-10-sci-ch4', 'Butanone Functional Group', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2022',
    'ब्यूटेनोन (Butanone) एक चार-कार्बन यौगिक है जिसका प्रकार्यात्मक समूह है:',
    'Butanone is a four-carbon compound with the functional group:',
    $json$[{"key":"A","text_hi":"कार्बोक्सिलिक अम्ल","text_en":"Carboxylic acid"},{"key":"B","text_hi":"ऐल्डिहाइड","text_en":"Aldehyde"},{"key":"C","text_hi":"कीटोन","text_en":"Ketone"},{"key":"D","text_hi":"ऐल्कोहॉल","text_en":"Alcohol"}]$json$::jsonb, 'C',
    'इसके नाम के अंत में "ओन (−one)" प्रत्यय जुड़ा है।', 'Look at the suffix "−one" at the end of Butanone.',
    'प्रत्यय "−one" कीटोन (>C=O) प्रकार्यात्मक समूह को दर्शाता है।', 'The suffix "−one" denotes the Ketone (>C=O) functional group.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0004-4000-8000-000000000010', 'bseb-10-sci', 'bseb-10-sci-ch4', 'Aldehyde Group', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    'अभिक्रियाशील मूलक (प्रकार्यात्मक समूह) $-CHO$ को क्या कहते हैं?',
    'The functional group $-CHO$ is known as:',
    $json$[{"key":"A","text_hi":"कीटोन","text_en":"Ketone"},{"key":"B","text_hi":"ऐल्कोहॉल","text_en":"Alcohol"},{"key":"C","text_hi":"कार्बोक्सिलिक अम्ल","text_en":"Carboxylic acid"},{"key":"D","text_hi":"ऐल्डिहाइड","text_en":"Aldehyde"}]$json$::jsonb, 'D',
    'मेथेनैल (HCHO) और एथेनैल (CH₃CHO) इसके उदाहरण हैं।', 'Methanal (HCHO) and Ethanal (CH₃CHO) are its examples.',
    '−CHO प्रकार्यात्मक समूह को ऐल्डिहाइड कहते हैं (अनुलग्न −al)।', 'The −CHO group is Aldehyde (suffix −al).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0004-4000-8000-000000000011', 'bseb-10-sci', 'bseb-10-sci-ch4', 'Benzene Formula', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2023',
    'बेंजीन (Benzene) का आणविक सूत्र क्या होता है?',
    'What is the molecular formula of Benzene?',
    $json$[{"key":"A","text_hi":"C₆H₆","text_en":"C₆H₆"},{"key":"B","text_hi":"C₆H₁₂","text_en":"C₆H₁₂"},{"key":"C","text_hi":"C₆H₁₄","text_en":"C₆H₁₄"},{"key":"D","text_hi":"C₅H₁₀","text_en":"C₅H₁₀"}]$json$::jsonb, 'A',
    'यह 6 कार्बन और 6 हाइड्रोजन वाला षट्कोणीय असंतृप्त वलय है।', 'It is a hexagonal unsaturated ring with equal C and H atoms.',
    'बेंजीन का आणविक सूत्र C₆H₆ है जिसमें एकांतर क्रम में 3 द्वि-आबंध होते हैं।', 'Benzene has molecular formula C₆H₆ with 3 alternating double bonds.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0004-4000-8000-000000000012', 'bseb-10-sci', 'bseb-10-sci-ch4', 'Homologous Difference', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2021',
    'समजातीय श्रेणी के किसी भी दो क्रमागत सदस्यों के आणविक सूत्र और द्रव्यमान में कितना अंतर होता है?',
    'Any two consecutive members of a homologous series differ in formula and molecular mass by:',
    $json$[{"key":"A","text_hi":"−CH₃ तथा 15 u","text_en":"−CH₃ and 15 u"},{"key":"B","text_hi":"−CH₂− तथा 14 u","text_en":"−CH₂− and 14 u"},{"key":"C","text_hi":"−CH− तथा 13 u","text_en":"−CH− and 13 u"},{"key":"D","text_hi":"−C₂H₄− तथा 28 u","text_en":"−C₂H₄− and 28 u"}]$json$::jsonb, 'B',
    'एक कार्बन (12 u) + दो हाइड्रोजन (2 u) जोड़कर देखें।', 'Add one carbon (12 u) plus two hydrogens (2 u).',
    'समजातीय श्रेणी के क्रमागत सदस्यों में −CH₂− इकाई (12 + 2 = 14 u) का अंतर होता है।', 'Consecutive homologues differ by a −CH₂− unit (12 + 2 = 14 u).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0004-4000-8000-000000000013', 'bseb-10-sci', 'bseb-10-sci-ch4', 'Nitrogen Triple Bond', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2020',
    'नाइट्रोजन अणु ($N_2$) के दोनों परमाणुओं के बीच कितने सहसंयोजी आबंध होते हैं?',
    'How many covalent bonds exist between the two atoms of a Nitrogen ($N_2$) molecule?',
    $json$[{"key":"A","text_hi":"1 (एकल आबंध)","text_en":"1 (Single bond)"},{"key":"B","text_hi":"2 (द्वि-आबंध)","text_en":"2 (Double bond)"},{"key":"C","text_hi":"3 (त्रि-आबंध)","text_en":"3 (Triple bond)"},{"key":"D","text_hi":"4 (चतुःआबंध)","text_en":"4 (Quadruple bond)"}]$json$::jsonb, 'C',
    'नाइट्रोजन (परमाणु संख्या 7, विन्यास 2,5) को अष्टक पूरा करने के लिए 3 इलेक्ट्रॉन चाहिए।', 'Nitrogen (atomic no. 7, config 2,5) needs 3 shared electrons to complete its octet.',
    'दोनों नाइट्रोजन परमाणु 3-3 इलेक्ट्रॉनों की साझेदारी कर त्रि-आबंध (N≡N) बनाते हैं।', 'Both nitrogen atoms share 3 pairs of electrons forming a triple bond (N≡N).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0004-4000-8000-000000000014', 'bseb-10-sci', 'bseb-10-sci-ch4', 'Pentane Isomers Count', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2025',
    'पेंटेन ($C_5H_{12}$) के कुल कितने संरचनात्मक समावयवी (Structural Isomers) संभव हैं?',
    'How many structural isomers can be drawn for Pentane ($C_5H_{12}$)?',
    $json$[{"key":"A","text_hi":"2","text_en":"2"},{"key":"B","text_hi":"4","text_en":"4"},{"key":"C","text_hi":"5","text_en":"5"},{"key":"D","text_hi":"3","text_en":"3"}]$json$::jsonb, 'D',
    'सीधी शृंखला (n-पेंटेन), एक शाखा (आइसो-पेंटेन) और दो शाखाएँ (नियो-पेंटेन)।', 'Straight chain (n-pentane), single branch (isopentane), and double branch (neopentane).',
    'पेंटेन (C₅H₁₂) के ठीक 3 संरचनात्मक समावयवी संभव हैं।', 'Pentane (C₅H₁₂) has exact 3 structural isomers.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0004-4000-8000-000000000015', 'bseb-10-sci', 'bseb-10-sci-ch4', 'Alkyne General Formula', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2023',
    'ऐल्काइन (Alkyne) श्रेणी का सामान्य सूत्र कौन-सा है?',
    'Which is the general formula of the Alkyne series?',
    $json$[{"key":"A","text_hi":"CₙH₂ₙ₋₂","text_en":"CₙH₂ₙ₋₂"},{"key":"B","text_hi":"CₙH₂ₙ","text_en":"CₙH₂ₙ"},{"key":"C","text_hi":"CₙH₂ₙ₊₂","text_en":"CₙH₂ₙ₊₂"},{"key":"D","text_hi":"CₙHₙ","text_en":"CₙHₙ"}]$json$::jsonb, 'A',
    'एथाइन (C₂H₂) में 2n − 2 = 2×2 − 2 = 2 होता है।', 'Check Ethyne (C₂H₂): 2n − 2 = 2×2 − 2 = 2.',
    'त्रि-आबंध युक्त ऐल्काइन श्रेणी का सामान्य सूत्र CₙH₂ₙ₋₂ होता है।', 'Triple-bonded alkynes obey the general formula CₙH₂ₙ₋₂.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0004-4000-8000-000000000016', 'bseb-10-sci', 'bseb-10-sci-ch4', 'Hydrogenation Catalyst', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2024',
    'वनस्पति तेलों के हाइड्रोजनीकरण (वनस्पति घी बनाने) में किस उत्प्रेरक का उपयोग किया जाता है?',
    'Which catalyst is used in the hydrogenation of vegetable oils into vanaspati ghee?',
    $json$[{"key":"A","text_hi":"लोहा (Fe)","text_en":"Iron (Fe)"},{"key":"B","text_hi":"निकेल (Ni) या पैलेडियम (Pd)","text_en":"Nickel (Ni) or Palladium (Pd)"},{"key":"C","text_hi":"ताँबा (Cu)","text_en":"Copper (Cu)"},{"key":"D","text_hi":"जस्ता (Zn)","text_en":"Zinc (Zn)"}]$json$::jsonb, 'B',
    'यह संकलन अभिक्रिया को तेज करने वाला धातु उत्प्रेरक है।', 'It is a transition metal catalyst that speeds up hydrogen addition.',
    'असंतृप्त तेलों के हाइड्रोजनीकरण में निकेल (Ni) या पैलेडियम (Pd) उत्प्रेरक का उपयोग होता है।', 'Nickel (Ni) or Palladium (Pd) catalyses the hydrogenation of unsaturated oils.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0004-4000-8000-000000000017', 'bseb-10-sci', 'bseb-10-sci-ch4', 'Glacial Acetic Acid', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2022',
    'सिरका (Vinegar) में मुख्य रूप से कौन-सा कार्बनिक अम्ल पाया जाता है?',
    'Which organic acid is the main constituent of vinegar?',
    $json$[{"key":"A","text_hi":"मेथेनॉइक अम्ल (HCOOH)","text_en":"Methanoic acid (HCOOH)"},{"key":"B","text_hi":"प्रोपेनॉइक अम्ल","text_en":"Propanoic acid"},{"key":"C","text_hi":"एथेनॉइक अम्ल (CH₃COOH)","text_en":"Ethanoic acid (CH₃COOH)"},{"key":"D","text_hi":"ब्यूटेनॉइक अम्ल","text_en":"Butanoic acid"}]$json$::jsonb, 'C',
    'इसे सामान्यतः ऐसीटिक अम्ल कहते हैं (5–8% जलीय विलयन)।', 'Commonly called acetic acid (5–8% aqueous solution).',
    'सिरका एथेनॉइक अम्ल (CH₃COOH) का 5–8% जलीय विलयन होता है।', 'Vinegar is a 5–8% aqueous solution of ethanoic acid (CH₃COOH).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0004-4000-8000-000000000018', 'bseb-10-sci', 'bseb-10-sci-ch4', 'Addition Reaction Candidate', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2025',
    'निम्नलिखित हाइड्रोकार्बनों में से कौन-सा युग्म संकलन (Addition) अभिक्रिया प्रदर्शित करेगा?',
    'Which pair of hydrocarbons will undergo addition reactions?',
    $json$[{"key":"A","text_hi":"CH₄ तथा C₂H₆","text_en":"CH₄ and C₂H₆"},{"key":"B","text_hi":"C₂H₆ तथा C₃H₈","text_en":"C₂H₆ and C₃H₈"},{"key":"C","text_hi":"CH₄ तथा C₄H₁₀","text_en":"CH₄ and C₄H₁₀"},{"key":"D","text_hi":"C₃H₆ तथा C₂H₂","text_en":"C₃H₆ and C₂H₂"}]$json$::jsonb, 'D',
    'केवल असंतृप्त (ऐल्कीन व ऐल्काइन) हाइड्रोकार्बन संकलन अभिक्रिया देते हैं।', 'Only unsaturated hydrocarbons (alkenes and alkynes) undergo addition reactions.',
    'C₃H₆ (प्रोपीन, ऐल्कीन) और C₂H₂ (एथाइन, ऐल्काइन) दोनों असंतृप्त हैं, अतः यही संकलन अभिक्रिया देंगे।', 'Both C₃H₆ (propene) and C₂H₂ (ethyne) are unsaturated and therefore undergo addition.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0004-4000-8000-000000000019', 'bseb-10-sci', 'bseb-10-sci-ch4', 'Esterification & Ethanol Acid Test', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2023',
    'एस्टरीकरण (Esterification) अभिक्रिया क्या है? संतुलित रासायनिक समीकरण एवं एस्टर का एक उपयोग लिखें।',
    'What is Esterification? Write its balanced chemical equation and one use of esters.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    'जब किसी अम्ल उत्प्रेरक (सांद्र $H_2SO_4$) की उपस्थिति में एथेनॉइक अम्ल ($CH_3COOH$) की अभिक्रिया एथेनॉल ($C_2H_5OH$) से कराई जाती है, तो मीठी फलों जैसी गंध वाला यौगिक **एस्टर** बनता है। इस अभिक्रिया को **एस्टरीकरण** कहते हैं।

**संतुलित समीकरण:**
$$CH_3COOH + C_2H_5OH \xrightarrow{\text{Acid}} CH_3COOC_2H_5 + H_2O$$

**उपयोग:** एस्टर का उपयोग इत्र (Perfume) तथा स्वाद उत्पन्न करने वाले कारक (Flavouring agent) बनाने में किया जाता है।', 'When ethanoic acid ($CH_3COOH$) reacts with ethanol ($C_2H_5OH$) in the presence of an acid catalyst (conc. $H_2SO_4$), a sweet-smelling compound called an **ester** is formed. This reaction is **esterification**.

**Balanced Equation:**
$$CH_3COOH + C_2H_5OH \xrightarrow{\text{Acid}} CH_3COOC_2H_5 + H_2O$$

**Use:** Esters are used in manufacturing perfumes and flavouring agents.',
    $json$[{"cue_hi":"अम्ल + ऐल्कोहॉल → एस्टर (मीठी गंध) + जल","cue_en":"Acid + Alcohol → Ester (sweet smell) + Water"},{"cue_hi":"उपयोग: इत्र (Perfume) व स्वाद कारक","cue_en":"Use: Perfumes and flavouring agents"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"एस्टरीकरण की परिभाषा व संतुलित समीकरण (अम्ल उत्प्रेरक सहित)","criterion_en":"Definition of esterification with balanced equation and acid catalyst"},{"step_no":2,"marks":1,"criterion_hi":"मीठी गंध गुण तथा इत्र/स्वाद कारक में उपयोग का उल्लेख","criterion_en":"Mention of sweet smell and use in perfumes/flavourings"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0004-4000-8000-000000000020', 'bseb-10-sci', 'bseb-10-sci-ch4', 'Soap Micelle & Detergent 5M', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2024',
    'साबुन की सफाई प्रक्रिया (मिसेल निर्माण) की क्रियाविधि चित्र वर्णन सहित समझाएँ। साबुन और अपमार्जक (Detergent) में तीन प्रमुख अंतर भी लिखें।',
    'Explain the mechanism of the cleansing action of soap (micelle formation) with a diagram description. Also state three key differences between soap and detergent.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    '### 1. साबुन के अणु की दोहरी संरचना
साबुन लंबी शृंखला वाले कार्बोक्सिलिक अम्लों के सोडियम या पोटैशियम लवण होते हैं। इसके दो सिरे होते हैं:
- **जलरागी (Hydrophilic) आयनिक सिरा ($-COO^-Na^+$):** जल में घुलनशील।
- **जलविरागी (Hydrophobic) हाइड्रोकार्बन पूँछ:** तेल व ग्रीस में घुलनशील परंतु जल में अघुलनशील।

### 2. मिसेल निर्माण एवं सफाई क्रिया (चित्र वर्णन)
कपड़े पर लगा अधिकांश मैल तेलीय होता है। जब साबुन को जल में घोला जाता है, तो साबुन अणु तेलीय बूँद के चारों ओर गोलाकार गुच्छा (**मिसेल**) बना लेते हैं जिसमें **जलविरागी पूँछ अंदर (तेल की ओर)** और **जलरागी $Na^+$ सिरा बाहर (जल की ओर)** रहता है। यह मिसेल जल में इमल्शन बनाता है और खंगालने पर तेलीय मैल पानी के साथ बहकर कपड़ा स्वच्छ हो जाता है।

### 3. साबुन और अपमार्जक में तीन प्रमुख अंतर
1. **रासायनिक संरचना:** साबुन कार्बोक्सिलिक अम्ल के $Na^+/K^+$ लवण हैं; अपमार्जक सल्फोनिक अम्ल के सोडियम या अमोनियम लवण हैं।
2. **कठोर जल में व्यवहार:** साबुन कठोर जल के $Ca^{2+}/Mg^{2+}$ से अघुलनशील **स्कम** बनाता है और झाग नहीं देता; अपमार्जक कठोर जल में भी खूब झाग देता है।
3. **जैव-निम्नीकरणीयता:** साबुन जैव-निम्नीकरणीय (पर्यावरण अनुकूल) हैं, जबकि कुछ शाखित अपमार्जक आसानी से अपघटित नहीं होते।', '### 1. Dual Structure of a Soap Molecule
Soaps are sodium or potassium salts of long-chain carboxylic acids having two distinct ends:
- **Hydrophilic ionic head ($-COO^-Na^+$):** Dissolves in water.
- **Hydrophobic hydrocarbon tail:** Dissolves in oil/grease but repels water.

### 2. Micelle Formation & Cleansing Action (Diagram Description)
Most dirt on clothes is oily. In water, soap molecules arrange radially around each oil droplet to form a spherical **micelle** — **hydrophobic tails point inward** into the oil core while **hydrophilic $Na^+$ heads face outward** into water. This forms an emulsion in water, lifting dirt out of the fabric upon rinsing.

### 3. Three Key Differences Between Soap and Detergent
1. **Composition:** Soaps are $Na^+/K^+$ salts of long-chain carboxylic acids; detergents are sodium sulphonates or ammonium salts.
2. **Action in Hard Water:** Soap forms insoluble white **scum** with $Ca^{2+}/Mg^{2+}$ ions; detergents do not form scum and lather well in hard water.
3. **Biodegradability:** Soaps are fully biodegradable, whereas some branched synthetic detergents are non-biodegradable.',
    $json$[{"cue_hi":"दो सिरे: जलरागी आयनिक (−COO⁻Na⁺) + जलविरागी पूँछ","cue_en":"Two ends: hydrophilic ionic head + hydrophobic tail"},{"cue_hi":"मिसेल चित्र: केंद्र में तेल, पूँछ अंदर, Na⁺ सिरा बाहर","cue_en":"Micelle diagram: oil core, tails inward, Na⁺ outward"},{"cue_hi":"इमल्शन बनकर मैल जल के साथ बाहर निकलता है","cue_en":"Emulsion lifts oily dirt into rinse water"},{"cue_hi":"साबुन = कठोर जल में स्कम; अपमार्जक = कठोर जल में भी प्रभावी","cue_en":"Soap = scum in hard water; Detergent = works in hard water"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"साबुन अणु के जलरागी व जलविरागी दोनों सिरों की स्पष्ट पहचान","criterion_en":"Clear identification of hydrophilic and hydrophobic ends of soap"},{"step_no":2,"marks":1.5,"criterion_hi":"मिसेल संरचना का स्वच्छ नामांकित चित्र/वर्णन","criterion_en":"Clean labelled micelle diagram/description"},{"step_no":3,"marks":1,"criterion_hi":"इमल्शन निर्माण द्वारा कपड़े से मैल हटने की क्रियाविधि","criterion_en":"Mechanism of emulsion formation and dirt removal"},{"step_no":4,"marks":1.5,"criterion_hi":"साबुन व अपमार्जक में 3 सटीक अंतर (0.5×3)","criterion_en":"3 accurate differences between soap and detergent (0.5×3)"}]$json$::jsonb,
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
-- CHAPTER 5: BSEB-10-SCI-CH5 — Periodic Classification of Elements
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-sci-ch5',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: तत्वों का आवर्त वर्गीकरण",
  "title_en": "30-Second Mindmap: Periodic Classification of Elements",
  "read_time_seconds": 30,
  "central_node": {
    "id": "sci5-root",
    "label_hi": "तत्वों का आवर्त वर्गीकरण",
    "label_en": "Periodic Classification",
    "subtitle_hi": "आधुनिक आवर्त सारणी: 18 ऊर्ध्वाधर समूह · 7 क्षैतिज आवर्त",
    "subtitle_en": "Modern Periodic Table: 18 Vertical Groups · 7 Horizontal Periods"
  },
  "branches": [
    {
      "id": "sci5-b1",
      "label_hi": "1. प्रारंभिक प्रयास",
      "label_en": "1. Early Attempts",
      "color": "#1E3A8A",
      "formula_latex": "m_B = \\frac{m_A + m_C}{2}",
      "children": [
        {
          "id": "sci5-b1-1",
          "label_hi": "डॉबेराइनर का त्रिक (1817)",
          "label_en": "Dobereiner Triads (1817)",
          "detail_hi": "Li-Na-K, Ca-Sr-Ba, Cl-Br-I (बीच का द्रव्यमान = दोनों का औसत)।",
          "detail_en": "Li-Na-K, Ca-Sr-Ba, Cl-Br-I (middle mass = mean of other two)."
        },
        {
          "id": "sci5-b1-2",
          "label_hi": "न्यूलैंड्स का अष्टक (1866)",
          "label_en": "Newlands Octaves (1866)",
          "detail_hi": "संगीत के 7 सुरों जैसा 8वाँ तत्व समान गुण; केवल कैल्सियम (Ca) तक लागू।",
          "detail_en": "Every 8th element resembled the 1st; worked only up to Calcium (Ca)."
        }
      ]
    },
    {
      "id": "sci5-b2",
      "label_hi": "2. मेंडेलीफ की आवर्त सारणी (1869)",
      "label_en": "2. Mendeleev Periodic Table (1869)",
      "color": "#059669",
      "children": [
        {
          "id": "sci5-b2-1",
          "label_hi": "आधार: परमाणु द्रव्यमान",
          "label_en": "Basis: Atomic Mass",
          "detail_hi": "63 तत्व, खाली स्थान छोड़े (एका-बोरॉन=Sc, एका-एल्युमिनियम=Ga, एका-सिलिकॉन=Ge)।",
          "detail_en": "63 elements; predicted Sc, Ga, Ge in left gaps."
        },
        {
          "id": "sci5-b2-2",
          "label_hi": "सीमाएँ (Limitations)",
          "label_en": "Limitations",
          "detail_hi": "हाइड्रोजन की अनिश्चित स्थिति और समस्थानिकों (Isotopes) को स्थान न मिलना।",
          "detail_en": "Uncertain Hydrogen position & no separate slots for isotopes."
        }
      ]
    },
    {
      "id": "sci5-b3",
      "label_hi": "3. आधुनिक आवर्त सारणी (मोसले, 1913)",
      "label_en": "3. Modern Periodic Table (Moseley, 1913)",
      "color": "#D97706",
      "formula_latex": "\\text{Max electrons in shell } n = 2n^2",
      "children": [
        {
          "id": "sci5-b3-1",
          "label_hi": "आधार: परमाणु संख्या (Z)",
          "label_en": "Basis: Atomic Number (Z)",
          "detail_hi": "18 समूह (समान संयोजकता इलेक्ट्रॉन) व 7 आवर्त (समान कोश संख्या)।",
          "detail_en": "18 groups (same valence electrons) & 7 periods (same shell count)."
        },
        {
          "id": "sci5-b3-2",
          "label_hi": "विशेष वर्ग व उपधातु रेखा",
          "label_en": "Special Groups & Metalloids",
          "detail_hi": "समूह 1 क्षार धातु, समूह 17 हैलोजन, समूह 18 अक्रिय गैसें, टेढ़ी-मेढ़ी उपधातु रेखा।",
          "detail_en": "Group 1 alkali, Group 17 halogens, Group 18 noble gases, zig-zag metalloids."
        }
      ]
    },
    {
      "id": "sci5-b4",
      "label_hi": "4. आवर्त प्रवृत्तियाँ (Trends)",
      "label_en": "4. Periodic Trends",
      "color": "#7C3AED",
      "children": [
        {
          "id": "sci5-b4-1",
          "label_hi": "आवर्त में बाएँ → दाएँ",
          "label_en": "Across Period (Left → Right)",
          "detail_hi": "परमाणु त्रिज्या घटती है, धात्विक गुण घटता है, अधात्विक गुण बढ़ता है।",
          "detail_en": "Atomic radius decreases, metallic decreases, non-metallic increases."
        },
        {
          "id": "sci5-b4-2",
          "label_hi": "समूह में ऊपर → नीचे",
          "label_en": "Down Group (Top → Bottom)",
          "detail_hi": "नए कोश बढ़ने से परमाणु त्रिज्या व धात्विक गुण दोनों बढ़ते हैं।",
          "detail_en": "New shells increase both atomic size and metallic character."
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "sci5-sec1-history",
    "order": 1,
    "heading_hi": "1. वर्गीकरण का विकास: डॉबेराइनर, न्यूलैंड्स और मेंडेलीफ से मोसले तक",
    "heading_en": "1. Evolution of Classification: Dobereiner, Newlands, Mendeleev to Moseley",
    "analogy_hi": "सोचिए किसी मेडिकल स्टोर में 118 दवाइयाँ एक ही बोरे में भरी हों — बुखार की दवा ढूँढने में घंटों लग जाएँगे! लेकिन जब उन्हें अलग-अलग खानों में सजा दिया जाता है तो सेकंडों में दवा मिल जाती है। ठीक यही काम वैज्ञानिकों ने 118 तत्वों के साथ किया — पहले सुरों (**सा-रे-गा-मा-पा-धा-नि**) जैसा अष्टक बनाया, फिर मेंडेलीफ ने अनखोजे तत्वों के लिए खाली कुर्सियाँ छोड़ीं, और अंत में मोसले ने परमाणु संख्या से सटीक सारणी बनाई!",
    "analogy_en": "Imagine 118 medicines dumped into a single sack — finding one fever tablet would take hours! Organised on shelves, it takes seconds. Chemists did the exact same thing for 118 elements — Newlands used the musical octave (**Sa-Re-Ga-Ma-Pa-Dha-Ni**), Mendeleev boldly left empty seats for undiscovered elements, and Moseley perfected it using atomic number!",
    "visual_diagram": {
      "type": "TIMELINE",
      "title_hi": "आवर्त सारणी के विकास की चार ऐतिहासिक कड़ियाँ (1817–1913)",
      "title_en": "Four Historic Milestones of the Periodic Table (1817–1913)",
      "caption_hi": "परमाणु द्रव्यमान से परमाणु संख्या (Z) तक की वैज्ञानिक यात्रा।",
      "caption_en": "The scientific journey from atomic mass to atomic number (Z).",
      "events": [
        {
          "year": "1817",
          "title_hi": "डॉबेराइनर के त्रिक (Dobereiner Triads)",
          "title_en": "Dobereiner’s Triads",
          "detail_hi": "समान गुण वाले 3-3 तत्वों के समूह बनाए (Li-Na-K, Ca-Sr-Ba, Cl-Br-I) जहाँ मध्य तत्व का द्रव्यमान अन्य दोनों का औसत था। केवल 3 त्रिक ही बना सके।",
          "detail_en": "Grouped elements in threes (Li-Na-K, Ca-Sr-Ba, Cl-Br-I) where middle mass averaged the other two. Only 3 triads worked."
        },
        {
          "year": "1866",
          "title_hi": "न्यूलैंड्स का अष्टक नियम (Law of Octaves)",
          "title_en": "Newlands’ Law of Octaves",
          "detail_hi": "बढ़ते परमाणु द्रव्यमान में रखने पर प्रत्येक 8वाँ तत्व पहले तत्व जैसा गुण दिखाता है (56 तत्व ज्ञात)। सीमा: केवल कैल्सियम (Ca) तक ही लागू।",
          "detail_en": "Every 8th element repeated properties of the 1st (56 elements known). Failed beyond Calcium (Ca)."
        },
        {
          "year": "1869",
          "title_hi": "मेंडेलीफ की आवर्त सारणी (63 तत्व)",
          "title_en": "Mendeleev’s Periodic Table (63 Elements)",
          "detail_hi": "परमाणु द्रव्यमान तथा ऑक्साइड/हाइड्राइड सूत्रों के आधार पर वर्गीकरण। खाली स्थान छोड़कर एका-बोरॉन (Sc), एका-एल्युमिनियम (Ga) व एका-सिलिकॉन (Ge) की भविष्यवाणी की!",
          "detail_en": "Classified by atomic mass and oxide/hydride formulas. Left gaps predicting Eka-boron (Sc), Eka-aluminium (Ga), and Eka-silicon (Ge)!",
          "highlight": true
        },
        {
          "year": "1913",
          "title_hi": "हेनरी मोसले — आधुनिक आवर्त नियम",
          "title_en": "Henry Moseley — Modern Periodic Law",
          "detail_hi": "सिद्ध किया कि तत्वों के गुणधर्म उनकी परमाणु संख्या (Z) के आवर्त फलन हैं। समस्थानिकों और Co-Ni की विसंगति तुरंत समाप्त हो गई!",
          "detail_en": "Proved properties are a periodic function of Atomic Number (Z), immediately solving isotope and Co-Ni anomalies!",
          "highlight": true
        }
      ]
    },
    "concept_md_hi": "### मेंडेलीफ का आवर्त नियम बनाम आधुनिक आवर्त नियम (BSEB 2M पक्का प्रश्न)\n- **मेंडेलीफ का आवर्त नियम:** \"तत्वों के गुणधर्म उनके **परमाणु द्रव्यमान** का आवर्त फलन होते हैं।\"\n- **आधुनिक आवर्त नियम (हेनरी मोसले, 1913):** \"तत्वों के गुणधर्म उनकी **परमाणु संख्या ($Z$)** का आवर्त फलन होते हैं।\"\n\n### मेंडेलीफ की 3 शानदार उपलब्धियाँ\n1. **अनखोजे तत्वों की भविष्यवाणी:** खाली स्थान छोड़े और नाम दिए — **एका-बोरॉन (स्कैंडियम $Sc$)**, **एका-एल्युमिनियम (गैलियम $Ga$)**, और **एका-सिलिकॉन (जर्मेनियम $Ge$)**।\n2. **अक्रिय गैसों का सहज समायोजन:** बाद में हीलियम, निऑन, आर्गन की खोज होने पर पुरानी व्यवस्था बिगाड़े बिना नया **शून्य समूह (समूह 18)** जुड़ गया।\n3. **समान गुण वालों को साथ रखना:** कोबाल्ट ($58.9$) को निकेल ($58.7$) से पहले रखा ताकि गुणधर्म मेल खाएँ।\n\n### आधुनिक आवर्त सारणी ने मेंडेलीफ की विसंगतियाँ कैसे दूर कीं?\n- **समस्थानिक (Isotopes):** जैसे $^{35}Cl$ और $^{37}Cl$ का द्रव्यमान भिन्न पर **परमाणु संख्या (17) समान** है, अतः वे एक ही स्थान पर फिट हो गए!\n- **कोबाल्ट व निकेल:** Co ($Z=27$) स्वाभाविक रूप से Ni ($Z=28$) से पहले आ गया।",
    "concept_md_en": "### Mendeleev’s Law vs Modern Periodic Law (Guaranteed BSEB 2M)\n- **Mendeleev’s Law:** \"Properties of elements are a periodic function of their **atomic masses**.\"\n- **Modern Periodic Law (Henry Moseley, 1913):** \"Properties of elements are a periodic function of their **atomic numbers ($Z$)**.\"\n\n### 3 Brilliant Achievements of Mendeleev\n1. **Predicted Undiscovered Elements:** Left gaps named **Eka-boron (Scandium $Sc$)**, **Eka-aluminium (Gallium $Ga$)**, and **Eka-silicon (Germanium $Ge$)**.\n2. **Smooth Noble Gas Fit:** When He, Ne, Ar were discovered later, they fit cleanly into a new group without disturbing existing order.\n3. **Grouping by Properties:** Placed Cobalt ($58.9$) before Nickel ($58.7$) to preserve chemical similarity.\n\n### How the Modern Table Solved Mendeleev’s Anomalies\n- **Isotopes:** $^{35}Cl$ and $^{37}Cl$ have different masses but the **same atomic number (17)**, so they share a single slot!\n- **Co & Ni:** Cobalt ($Z=27$) naturally precedes Nickel ($Z=28$).",
    "exam_tip_hi": "हर साल पूछा जाने वाला OMR: न्यूलैंड्स का अष्टक नियम केवल **कैल्सियम ($Ca$)** तक लागू था, और मेंडेलीफ के समय कुल **63 तत्व** ज्ञात थे!",
    "exam_tip_en": "Annual OMR fact: Newlands’ octaves worked only up to **Calcium ($Ca$)**, and **63 elements** were known in Mendeleev’s time!",
    "glossary_terms": [
      {
        "term_hi": "परमाणु संख्या (Atomic Number, Z)",
        "term_en": "Atomic Number (Z)",
        "pronunciation_hi": "एटॉमिक नंबर",
        "definition_hi": "किसी तत्व के परमाणु के नाभिक में उपस्थित कुल प्रोटॉनों की संख्या।",
        "definition_en": "Total number of protons present inside the nucleus of an atom."
      },
      {
        "term_hi": "समस्थानिक (Isotopes)",
        "term_en": "Isotopes",
        "pronunciation_hi": "आइसोटोप्स",
        "definition_hi": "एक ही तत्व के वे परमाणु जिनकी परमाणु संख्या समान पर परमाणु द्रव्यमान भिन्न हो।",
        "definition_en": "Atoms of the same element having identical atomic number but different mass numbers."
      }
    ],
    "quick_check": {
      "q_hi": "मेंडेलीफ द्वारा प्रस्तावित \"एका-एल्युमिनियम\" की खोज बाद में किस तत्व के रूप में हुई?",
      "q_en": "Which element was later discovered matching Mendeleev’s \"Eka-aluminium\"?",
      "answer_hi": "गैलियम (Gallium, Ga)।",
      "answer_en": "Gallium (Ga)."
    }
  },
  {
    "id": "sci5-sec2-modern-trends",
    "order": 2,
    "heading_hi": "2. आधुनिक आवर्त सारणी की संरचना और 4 प्रमुख आवर्त प्रवृत्तियाँ",
    "heading_en": "2. Structure of the Modern Periodic Table & 4 Periodic Trends",
    "analogy_hi": "आवर्त सारणी को एक 7-मंज़िला अपार्टमेंट समझें जिसमें हर मंज़िल पर 18 कमरे हैं! बाईं ओर चमकदार **धातुएँ** रहती हैं, दाईं ओर **अधातुएँ**, और बीच में एक टेढ़ी-मेढ़ी सीढ़ी (**उपधातु — B, Si, Ge, As, Sb, Te, Po**) दोनों को अलग करती है। सबसे दाएँ 18वें कमरे में शांत **अक्रिय गैसें (He, Ne, Ar)** रहती हैं!",
    "analogy_en": "Picture the Modern Periodic Table as a 7-storey building with 18 columns! Shiny **metals** live on the left, **non-metals** on the right, separated by a zig-zag staircase of **metalloids (B, Si, Ge, As, Sb, Te, Po)**. The far-right 18th column houses the calm **noble gases (He, Ne, Ar)**!",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "आधुनिक आवर्त सारणी में आवर्त प्रवृत्तियों का दिशा मानचित्र",
      "title_en": "Directional Map of Periodic Trends in the Modern Table",
      "caption_hi": "बाएँ से दाएँ जाने पर परमाणु त्रिज्या व धात्विक गुण घटते हैं; ऊपर से नीचे जाने पर नए कोश जुड़ने से दोनों बढ़ते हैं।",
      "caption_en": "Left to right: atomic radius & metallic character decrease; top to bottom: new shells increase both.",
      "viewBox": "0 0 640 280",
      "elements": [
        {
          "kind": "rect",
          "x": 110,
          "y": 72,
          "width": 410,
          "height": 155,
          "rx": 10,
          "fill": "#F8FAFC",
          "stroke": "#1E3A8A",
          "strokeWidth": 2.5
        },
        {
          "kind": "rect",
          "x": 118,
          "y": 80,
          "width": 65,
          "height": 139,
          "rx": 4,
          "fill": "#DBEAFE",
          "stroke": "#2563EB",
          "strokeWidth": 1.5
        },
        {
          "kind": "rect",
          "x": 378,
          "y": 80,
          "width": 70,
          "height": 139,
          "rx": 4,
          "fill": "#FEF3C7",
          "stroke": "#D97706",
          "strokeWidth": 1.5
        },
        {
          "kind": "rect",
          "x": 454,
          "y": 80,
          "width": 58,
          "height": 139,
          "rx": 4,
          "fill": "#DCFCE7",
          "stroke": "#059669",
          "strokeWidth": 1.5
        },
        {
          "kind": "path",
          "d": "M 335 84 L 352 84 L 352 115 L 368 115 L 368 150 L 385 150 L 385 190 L 402 190 L 402 216",
          "fill": "none",
          "stroke": "#DC2626",
          "strokeWidth": 3
        },
        {
          "kind": "arrow",
          "x1": 120,
          "y1": 42,
          "x2": 510,
          "y2": 42,
          "stroke": "#DC2626",
          "strokeWidth": 3
        },
        {
          "kind": "arrow",
          "x1": 68,
          "y1": 80,
          "x2": 68,
          "y2": 220,
          "stroke": "#059669",
          "strokeWidth": 3
        },
        {
          "kind": "label",
          "x": 315,
          "y": 28,
          "text_hi": "आवर्त में बाएँ → दाएँ: परमाणु आकार ↓ · धात्विक गुण ↓ · अधात्विक गुण ↑",
          "text_en": "Across Period (L→R): Atomic Size ↓ · Metallic ↓ · Non-metallic ↑",
          "fill": "#DC2626",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 150,
          "y": 150,
          "text_hi": "समूह 1–2",
          "text_en": "Groups 1–2",
          "fill": "#1E3A8A",
          "fontSize": 11,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 150,
          "y": 168,
          "text_hi": "प्रबल धातु",
          "text_en": "Metals",
          "fill": "#1E3A8A",
          "fontSize": 11,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 265,
          "y": 150,
          "text_hi": "संक्रमण धातु (3–12)",
          "text_en": "Transition (3–12)",
          "fill": "#475569",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 413,
          "y": 145,
          "text_hi": "समूह 17",
          "text_en": "Group 17",
          "fill": "#B45309",
          "fontSize": 11,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 413,
          "y": 163,
          "text_hi": "हैलोजन",
          "text_en": "Halogens",
          "fill": "#B45309",
          "fontSize": 11,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 483,
          "y": 145,
          "text_hi": "समूह 18",
          "text_en": "Group 18",
          "fill": "#047857",
          "fontSize": 11,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 483,
          "y": 163,
          "text_hi": "अक्रिय गैस",
          "text_en": "Noble Gas",
          "fill": "#047857",
          "fontSize": 11,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 325,
          "y": 248,
          "text_hi": "लाल टेढ़ी-मेढ़ी रेखा = उपधातु (B, Si, Ge, As, Sb, Te, Po) · ऊपर→नीचे: कोश ↑ आकार ↑ धात्विक गुण ↑",
          "text_en": "Red Zig-Zag = Metalloids (B, Si, Ge, As, Sb, Te, Po) · Down Group: Shells ↑ Size ↑ Metallic ↑",
          "fill": "#0F172A",
          "fontSize": 11,
          "anchor": "middle",
          "bold": true
        }
      ]
    },
    "concept_md_hi": "### चार प्रमुख आवर्त प्रवृत्तियाँ — कारण सहित (BSEB 100% सटीक)\n1. **संयोजकता (Valency):**\n   - **समूह में ऊपर से नीचे:** संयोजकता इलेक्ट्रॉन समान रहते हैं, अतः संयोजकता **समान** रहती है (जैसे समूह 1 के सभी तत्वों की संयोजकता 1)।\n   - **आवर्त में बाएँ से दाएँ:** पहले 1 से 4 तक बढ़ती है, फिर घटकर 0 हो जाती है (1, 2, 3, 4, 3, 2, 1, 0)।\n2. **परमाणु साइज (Atomic Radius):**\n   - **बाएँ से दाएँ घटता है:** क्योंकि कोश संख्या समान रहती है पर नाभिकीय आवेश (प्रोटॉन) बढ़ने से बाहरी इलेक्ट्रॉन नाभिक की ओर अधिक खिंचते हैं।\n   - **ऊपर से नीचे बढ़ता है:** क्योंकि प्रत्येक नए आवर्त में एक **नया इलेक्ट्रॉन कोश** जुड़ जाता है।\n3. **धात्विक एवं अधात्विक गुणधर्म:**\n   - **धात्विक गुण (इलेक्ट्रॉन त्यागने की प्रवृत्ति):** बाएँ से दाएँ **घटता है**, ऊपर से नीचे **बढ़ता है** (सबसे सक्रिय धातुएँ नीचे-बाएँ जैसे $K, Cs$)।\n   - **अधात्विक गुण (इलेक्ट्रॉन ग्रहण करने की प्रवृत्ति):** बाएँ से दाएँ **बढ़ता है**, ऊपर से नीचे **घटता है** (सबसे प्रबल अधातु ऊपर-दाएँ जैसे फ्लोरीन $F$)।\n4. **कोशों की अधिकतम इलेक्ट्रॉन क्षमता ($2n^2$):** $K(n=1)=2$, $L(n=2)=8$, $M(n=3)=18$, $N(n=4)=32$। पहले आवर्त में 2, दूसरे में 8, तीसरे में 8, चौथे में 18 तत्व होते हैं।",
    "concept_md_en": "### Four Key Periodic Trends — With Reasons (100% BSEB Accurate)\n1. **Valency:**\n   - **Down a group:** Same number of valence electrons $\\Rightarrow$ **same valency** (all Group 1 elements have valency 1).\n   - **Across a period:** Increases from 1 to 4, then decreases to 0 (1, 2, 3, 4, 3, 2, 1, 0).\n2. **Atomic Size (Radius):**\n   - **Decreases left to right:** Same shell count, but rising nuclear charge pulls valence electrons closer.\n   - **Increases top to bottom:** A **new electron shell** is added at each step down a group.\n3. **Metallic & Non-metallic Character:**\n   - **Metallic character (tendency to lose $e^-$):** **Decreases** left to right, **increases** down a group.\n   - **Non-metallic character (tendency to gain $e^-$):** **Increases** left to right, **decreases** down a group (Fluorine $F$ is most electronegative).\n4. **Shell Capacity ($2n^2$):** $K=2, L=8, M=18, N=32$. Period 1 has 2 elements, Period 2 has 8, Period 3 has 8, Period 4 has 18.",
    "exam_tip_hi": "इलेक्ट्रॉनिक विन्यास से स्थिति निकालने का जादुई सूत्र: **कोशों की संख्या = आवर्त संख्या**! जैसे सोडियम (Z=11 → 2, 8, 1) में 3 कोश हैं → **आवर्त 3, समूह 1**!",
    "exam_tip_en": "Magic rule from electronic configuration: **Number of shells = Period number**! E.g., Sodium (Z=11 → 2, 8, 1) has 3 shells → **Period 3, Group 1**!",
    "glossary_terms": [
      {
        "term_hi": "उपधातु (Metalloids)",
        "term_en": "Metalloids",
        "pronunciation_hi": "मेटलॉइड्स",
        "definition_hi": "वे तत्व जो धातु और अधातु दोनों के गुण दर्शाते हैं (बोरॉन, सिलिकॉन, जर्मेनियम, आर्सेनिक आदि)।",
        "definition_en": "Elements exhibiting properties intermediate between metals and non-metals (B, Si, Ge, As, Sb, Te, Po)."
      },
      {
        "term_hi": "अक्रिय गैसें (Noble Gases)",
        "term_en": "Noble / Inert Gases",
        "pronunciation_hi": "नोबल गैसेस",
        "definition_hi": "समूह 18 के पूर्ण अष्टक वाले रासायनिक रूप से निष्क्रिय तत्व (He, Ne, Ar, Kr, Xe, Rn), संयोजकता 0।",
        "definition_en": "Chemically inert Group 18 elements with filled valence shells (He, Ne, Ar, Kr, Xe, Rn), valency 0."
      }
    ],
    "quick_check": {
      "q_hi": "आधुनिक आवर्त सारणी में कुल कितने आवर्त (क्षैतिज कतारें) और कितने समूह (ऊर्ध्वाधर स्तंभ) हैं?",
      "q_en": "How many periods (horizontal rows) and groups (vertical columns) exist in the Modern Periodic Table?",
      "answer_hi": "7 आवर्त और 18 समूह।",
      "answer_en": "7 periods and 18 groups."
    }
  },
  {
    "id": "sci5-sec3-comparison-groups",
    "order": 3,
    "heading_hi": "3. मेंडेलीफ बनाम आधुनिक आवर्त सारणी एवं प्रमुख समूहों के विशेष नाम",
    "heading_en": "3. Mendeleev vs Modern Periodic Table & Special Group Families",
    "analogy_hi": "जैसे हर गाँव के टोलों के खास नाम होते हैं, वैसे ही आवर्त सारणी के 4 प्रमुख समूहों के खास परिवार नाम हैं — समूह 1 = क्षार धातु, समूह 2 = क्षारीय मृदा धातु, समूह 17 = हैलोजन (नमक बनाने वाले), और समूह 18 = शून्य/अक्रिय गैस परिवार!",
    "analogy_en": "Just like distinct neighbourhoods in a town, 4 key columns carry special family names — Group 1 = Alkali metals, Group 2 = Alkaline earth metals, Group 17 = Halogens (salt formers), and Group 18 = Zero/Noble gases!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "मेंडेलीफ की आवर्त सारणी बनाम आधुनिक आवर्त सारणी (BSEB 5M तुलना)",
      "title_en": "Mendeleev’s Periodic Table vs Modern Periodic Table",
      "headers_hi": [
        "तुलना का आधार",
        "मेंडेलीफ की आवर्त सारणी (1869)",
        "आधुनिक आवर्त सारणी (1913)"
      ],
      "headers_en": [
        "Basis of Comparison",
        "Mendeleev’s Table (1869)",
        "Modern Table (1913)"
      ],
      "rows": [
        {
          "cells_hi": [
            "मूल आधार",
            "बढ़ता हुआ परमाणु द्रव्यमान",
            "बढ़ती हुई परमाणु संख्या (Z)"
          ],
          "cells_en": [
            "Fundamental Basis",
            "Increasing atomic mass",
            "Increasing atomic number (Z)"
          ]
        },
        {
          "cells_hi": [
            "समूह व आवर्त संख्या",
            "8 समूह (उपसमूह A, B) व 6 आवर्त",
            "18 ऊर्ध्वाधर समूह व 7 क्षैतिज आवर्त"
          ],
          "cells_en": [
            "Groups & Periods",
            "8 groups (A, B subgroups) & 6 periods",
            "18 vertical groups & 7 horizontal periods"
          ]
        },
        {
          "cells_hi": [
            "समस्थानिकों का स्थान",
            "भिन्न द्रव्यमान के कारण स्पष्ट स्थान नहीं",
            "समान परमाणु संख्या से एक ही स्थान में फिट"
          ],
          "cells_en": [
            "Position of Isotopes",
            "No clear slots due to differing masses",
            "Same atomic number fits in one slot"
          ]
        },
        {
          "cells_hi": [
            "अक्रिय गैसें",
            "प्रारंभ में अनुपस्थित (बाद में शून्य समूह)",
            "समूह 18 में पूर्णतः सुव्यवस्थित"
          ],
          "cells_en": [
            "Noble Gases",
            "Initially absent (added later)",
            "Cleanly placed in Group 18"
          ]
        },
        {
          "cells_hi": [
            "धातु-अधातु विभाजन",
            "स्पष्ट सीमा रेखा नहीं थी",
            "टेढ़ी-मेढ़ी उपधातु रेखा द्वारा स्पष्ट विभाजन"
          ],
          "cells_en": [
            "Metal/Non-metal Split",
            "No clear separating boundary",
            "Clear zig-zag metalloid boundary"
          ]
        }
      ]
    },
    "concept_md_hi": "### आवर्त सारणी के 4 प्रमुख परिवार (सीधे OMR प्रश्न)\n- **समूह 1 (क्षार धातुएँ — Alkali Metals):** $Li, Na, K, Rb, Cs$ — बाहरी कोश में **1 इलेक्ट्रॉन**, संयोजकता **1**, प्रबल क्षारीय ऑक्साइड।\n- **समूह 2 (क्षारीय मृदा धातुएँ — Alkaline Earth Metals):** $Be, Mg, Ca$ — बाहरी कोश में **2 इलेक्ट्रॉन**, संयोजकता **2**।\n- **समूह 17 (हैलोजन — Halogens):** $F, Cl, Br, I$ — बाहरी कोश में **7 इलेक्ट्रॉन**, संयोजकता **1** (1 इलेक्ट्रॉन ग्रहण करते हैं)।\n- **समूह 18 (अक्रिय/उत्कृष्ट गैसें — Noble Gases / शून्य समूह):** $He, Ne, Ar, Kr, Xe, Rn$ — बाहरी कोश पूर्ण (He में 2, शेष में 8), संयोजकता **0**।",
    "concept_md_en": "### 4 Special Families of the Periodic Table (Direct OMR Questions)\n- **Group 1 (Alkali Metals):** $Li, Na, K, Rb, Cs$ — **1 valence electron**, valency **1**, strong basic oxides.\n- **Group 2 (Alkaline Earth Metals):** $Be, Mg, Ca$ — **2 valence electrons**, valency **2**.\n- **Group 17 (Halogens):** $F, Cl, Br, I$ — **7 valence electrons**, valency **1** (gain 1 electron).\n- **Group 18 (Noble/Inert Gases / Zero Group):** $He, Ne, Ar, Kr, Xe, Rn$ — filled outer shell, valency **0**.",
    "exam_tip_hi": "याद रखें: समूह 18 को **शून्य समूह (Zero Group)** भी कहते हैं और **हीलियम ($He$)** एकमात्र अक्रिय गैस है जिसके बाहरी कोश में 8 की बजाय केवल **2 इलेक्ट्रॉन** होते हैं!",
    "exam_tip_en": "Remember: Group 18 is also called the **Zero Group**, and **Helium ($He$)** is the only noble gas with **2 valence electrons** instead of 8!",
    "glossary_terms": [
      {
        "term_hi": "हैलोजन (Halogens)",
        "term_en": "Halogens",
        "pronunciation_hi": "हैलोजन्स",
        "definition_hi": "समूह 17 के अत्यंत अभिक्रियाशील अधातु तत्व (F, Cl, Br, I) जो धातुओं के साथ लवण बनाते हैं।",
        "definition_en": "Highly reactive Group 17 non-metals (F, Cl, Br, I) that form salts with metals."
      },
      {
        "term_hi": "क्षार धातुएँ (Alkali Metals)",
        "term_en": "Alkali Metals",
        "pronunciation_hi": "एल्कली मेटल्स",
        "definition_hi": "समूह 1 की मुलायम व अत्यंत सक्रिय धातुएँ (Li, Na, K) जो जल से क्रिया कर प्रबल क्षार बनाती हैं।",
        "definition_en": "Soft, highly reactive Group 1 metals (Li, Na, K) forming strong alkalis with water."
      }
    ],
    "quick_check": {
      "q_hi": "आधुनिक आवर्त सारणी के समूह 17 के तत्वों को क्या कहा जाता है?",
      "q_en": "What are the elements of Group 17 called?",
      "answer_hi": "हैलोजन (Halogens — F, Cl, Br, I)।",
      "answer_en": "Halogens (F, Cl, Br, I)."
    }
  },
  {
    "id": "sci5-sec4-formula-card",
    "order": 4,
    "heading_hi": "4. अध्याय 5 का संपूर्ण आवर्त सूत्र एवं इलेक्ट्रॉनिक विन्यास कार्ड",
    "heading_en": "4. Complete Periodic Formulas & Electronic Configuration Card",
    "analogy_hi": "यदि आपको किसी तत्व की केवल परमाणु संख्या ($Z$) पता हो, तो इस सूत्र कार्ड से आप 10 सेकंड में उसका आवर्त, समूह, संयोजकता और ऑक्साइड सूत्र सब बता सकते हैं!",
    "analogy_en": "Given only an element’s atomic number ($Z$), this formula card lets you deduce its period, group, valency, and oxide formula in 10 seconds!",
    "visual_diagram": {
      "type": "FORMULA_CARD",
      "title_hi": "अध्याय 5 के 5 अचूक नियम व सूत्र",
      "title_en": "5 Master Rules & Formulas of Chapter 5",
      "formulas": [
        {
          "latex": "m_B = \\frac{m_A + m_C}{2}",
          "meaning_hi": "डॉबेराइनर त्रिक का परमाणु द्रव्यमान सूत्र",
          "meaning_en": "Dobereiner’s Triad atomic mass mean rule",
          "example_hi": "Li(7), Na(23), K(39) → (7+39)/2 = 23",
          "example_en": "Li(7), Na(23), K(39) → (7+39)/2 = 23"
        },
        {
          "latex": "N_{\\max} = 2n^2 \\quad (K=2,\\; L=8,\\; M=18,\\; N=32)",
          "meaning_hi": "किसी कोश (n) में अधिकतम इलेक्ट्रॉनों की संख्या",
          "meaning_en": "Maximum electrons in shell n"
        },
        {
          "latex": "\\text{Period} = \\text{Number of occupied shells}",
          "meaning_hi": "आवर्त संख्या = कुल भरे कोशों की संख्या",
          "meaning_en": "Period number = total number of occupied shells"
        },
        {
          "latex": "\\text{Group} = v \\; (v \\le 2),\\quad \\text{Group} = 10 + v \\; (v \\ge 3)",
          "meaning_hi": "संयोजकता इलेक्ट्रॉन (v) से समूह संख्या ज्ञात करना (Z = 1 से 20)",
          "meaning_en": "Finding Group number from valence electrons v (for Z = 1 to 20)"
        },
        {
          "latex": "\\text{Valency} = v \\; (v \\le 4),\\quad \\text{Valency} = 8 - v \\; (v > 4)",
          "meaning_hi": "संयोजकता ज्ञात करने का सीधा सूत्र",
          "meaning_en": "Direct formula to calculate Valency"
        }
      ]
    },
    "concept_md_hi": "### अभ्यास उदाहरण (Z = 17 क्लोरीन)\n- इलेक्ट्रॉनिक विन्यास: $2, 8, 7$\n- कोशों की संख्या = 3 $\\Rightarrow$ **आवर्त 3**\n- संयोजकता इलेक्ट्रॉन ($v$) = 7 $\\Rightarrow$ **समूह = $10 + 7 = 17$** (हैलोजन)\n- संयोजकता = $8 - 7 = 1$ (अधातु)",
    "concept_md_en": "### Worked Example (Z = 17 Chlorine)\n- Electronic configuration: $2, 8, 7$\n- Shells = 3 $\\Rightarrow$ **Period 3**\n- Valence electrons ($v$) = 7 $\\Rightarrow$ **Group = $10 + 7 = 17$** (Halogen)\n- Valency = $8 - 7 = 1$ (Non-metal)",
    "exam_tip_hi": "अक्सर पूछा जाने वाला ट्रिक: किसी तत्व का इलेक्ट्रॉनिक विन्यास **2, 8, 2** है — तुरंत पहचानें: $Z = 12$ (**मैग्नीशियम, $Mg$**), आवर्त 3, समूह 2, संयोजकता 2!",
    "exam_tip_en": "Frequent exam question: Configuration **2, 8, 2** immediately identifies $Z = 12$ (**Magnesium, $Mg$**), Period 3, Group 2, Valency 2!",
    "glossary_terms": [
      {
        "term_hi": "संयोजकता इलेक्ट्रॉन (Valence Electrons)",
        "term_en": "Valence Electrons",
        "pronunciation_hi": "वैलेंस इलेक्ट्रॉन्स",
        "definition_hi": "किसी परमाणु के सबसे बाहरी कोश में उपस्थित इलेक्ट्रॉन जो रासायनिक आबंध में भाग लेते हैं।",
        "definition_en": "Electrons present in the outermost shell of an atom that govern chemical bonding."
      },
      {
        "term_hi": "परमाणु त्रिज्या (Atomic Radius)",
        "term_en": "Atomic Radius",
        "pronunciation_hi": "एटॉमिक रेडियस",
        "definition_hi": "परमाणु के नाभिक के केंद्र से सबसे बाहरी कोश तक की दूरी (पिकोमीटर pm में मापी जाती है)।",
        "definition_en": "Distance from the centre of the nucleus to the outermost electron shell (measured in pm)."
      }
    ],
    "quick_check": {
      "q_hi": "परमाणु संख्या 19 (पोटैशियम) का इलेक्ट्रॉनिक विन्यास और समूह संख्या बताएँ।",
      "q_en": "State the electronic configuration and group number of Potassium (Z = 19).",
      "answer_hi": "विन्यास: 2, 8, 8, 1 → आवर्त 4, समूह 1 (क्षार धातु)।",
      "answer_en": "Config: 2, 8, 8, 1 → Period 4, Group 1 (Alkali metal)."
    }
  },
  {
    "id": "sci5-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (NCERT/SCERT बिहार) के संपूर्ण अभ्यास प्रश्नोत्तर एवं रासायनिक समीकरण",
    "heading_en": "5. Complete NCERT/SCERT Bihar Textbook Exercises & Solutions",
    "analogy_hi": "NCERT अध्याय 5 के अभ्यास प्रश्न बहुत छोटे, तार्किक और 100% स्कोरिंग हैं — इलेक्ट्रॉनिक विन्यास से तत्व पहचानने के सवाल हर साल बोर्ड में आते हैं!",
    "analogy_en": "NCERT Ch 5 back exercises are crisp, logical, and 100% scoring — element-identification problems from electron shells appear almost every year!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "NCERT/SCERT अध्याय 5 — मुख्य अभ्यास प्रश्नोत्तर समाधान",
      "title_en": "NCERT/SCERT Ch 5 — Key Textbook Exercise Solutions",
      "headers_hi": [
        "NCERT प्रश्न",
        "सटीक वैज्ञानिक उत्तर",
        "प्रमुख तर्क / नियम"
      ],
      "headers_en": [
        "NCERT Question",
        "Accurate Scientific Answer",
        "Key Logic / Rule"
      ],
      "rows": [
        {
          "cells_hi": [
            "Q1 आवर्त में बाएँ से दाएँ जाने पर कौन-सा कथन असत्य है?",
            "परमाणु आसानी से इलेक्ट्रॉन का त्याग करते हैं (असत्य — धात्विक गुण घटता है)।",
            "बाएँ→दाएँ इलेक्ट्रॉन त्यागना कठिन होता जाता है"
          ],
          "cells_en": [
            "Q1 Which statement is FALSE moving left to right across a period?",
            "Atoms lose electrons more easily (FALSE — metallic character decreases).",
            "Nuclear pull increases across a period"
          ]
        },
        {
          "cells_hi": [
            "Q2 तत्व X, XCl₂ सूत्र वाला ठोस क्लोराइड बनाता है; यह किस समूह में होगा?",
            "मैग्नीशियम (Mg — समूह 2), क्योंकि X की संयोजकता 2 है।",
            "Mg + 2Cl → MgCl₂ (समूह 2 क्षारीय मृदा धातु)"
          ],
          "cells_en": [
            "Q2 Element X forms solid chloride XCl₂; which element shares its group?",
            "Magnesium (Mg — Group 2), since valency of X is 2.",
            "Mg forms MgCl₂ (Group 2)"
          ]
        },
        {
          "cells_hi": [
            "Q3(a) दो कोश दोनों पूर्ण भरे; (b) विन्यास 2, 8, 2; (c) 3 कोश, बाहरी में 4 e⁻।",
            "(a) निऑन Ne (2,8); (b) मैग्नीशियम Mg (12); (c) सिलिकॉन Si (2,8,4)।",
            "कोश संख्या = आवर्त; बाहरी इलेक्ट्रॉन = समूह"
          ],
          "cells_en": [
            "Q3(a) 2 filled shells; (b) Config 2,8,2; (c) 3 shells with 4 outer e⁻.",
            "(a) Neon Ne (2,8); (b) Magnesium Mg (12); (c) Silicon Si (2,8,4).",
            "Shell count = Period; outer e⁻ = Group"
          ]
        },
        {
          "cells_hi": [
            "Q5 तत्वों A(19), B(12), C(17), D(18) में से धातु व अक्रिय गैस पहचानें।",
            "A(K) व B(Mg) धातु; C(Cl) हैलोजन अधातु; D(Ar) अक्रिय गैस (समूह 18)।",
            "विन्यास: 2,8,8,1; 2,8,2; 2,8,7; 2,8,8"
          ],
          "cells_en": [
            "Q5 Classify A(19), B(12), C(17), D(18) by nature.",
            "A(K) & B(Mg) metals; C(Cl) halogen; D(Ar) noble gas (Group 18).",
            "Configs: 2,8,8,1; 2,8,2; 2,8,7; 2,8,8"
          ]
        },
        {
          "cells_hi": [
            "Q7 नाइट्रोजन (7) व फॉस्फोरस (15) में से कौन अधिक ऋणविद्युती होगा?",
            "नाइट्रोजन (2,5), क्योंकि इसका आकार छोटा होने से इलेक्ट्रॉन ग्रहण करना आसान है।",
            "समूह में नीचे जाने पर अधात्विक गुण घटता है"
          ],
          "cells_en": [
            "Q7 Between Nitrogen (7) and Phosphorus (15), which is more electronegative?",
            "Nitrogen (2,5), as smaller atomic size attracts electrons more strongly.",
            "Non-metallic character decreases down a group"
          ]
        }
      ]
    },
    "concept_md_hi": "### NCERT प्रश्न 4, 8 व 9 के महत्वपूर्ण उत्तर\n- **प्रश्न 4 (बोरॉन के स्तंभ और फ्लोरीन के स्तंभ के गुणधर्म):** बोरॉन (समूह 13) के सभी तत्वों में 3 संयोजकता इलेक्ट्रॉन (संयोजकता 3) होते हैं; फ्लोरीन (समूह 17) के सभी तत्वों में 7 संयोजकता इलेक्ट्रॉन (संयोजकता 1, प्रबल अधातु) होते हैं।\n- **प्रश्न 8 (आधुनिक सारणी में परमाणु की स्थिति और इलेक्ट्रॉनिक विन्यास का संबंध):** किसी तत्व के कोशों की संख्या उसका **आवर्त** तथा बाहरी कोश के इलेक्ट्रॉनों की संख्या उसका **समूह** निर्धारित करती है।\n- **प्रश्न 9 (आधुनिक सारणी के प्रथम 10 तत्वों में कौन-सी धातुएँ हैं?):** केवल दो धातुएँ — **लिथियम ($Li, Z=3$)** और **बेरिलियम ($Be, Z=4$)** (बोरॉन उपधातु है)।",
    "concept_md_en": "### Important Solutions to NCERT Q4, Q8 & Q9\n- **Q4 (Boron & Fluorine columns):** All Boron column elements (Group 13) have 3 valence electrons (valency 3); all Fluorine column elements (Group 17) have 7 valence electrons (valency 1, halogens).\n- **Q8 (Position vs Electronic Configuration):** Occupied shells give the **Period**, while valence electrons determine the **Group**.\n- **Q9 (Metals among first 10 elements):** Only two metals — **Lithium ($Li, Z=3$)** and **Beryllium ($Be, Z=4$)** (Boron is a metalloid).",
    "exam_tip_hi": "ध्यान दें: प्रथम 10 तत्वों में केवल **Li और Be** धातु हैं — छात्र अक्सर बोरॉन (B) को भी धातु गिन लेते हैं, जबकि बोरॉन एक **उपधातु (Metalloid)** है!",
    "exam_tip_en": "Watch out: Among the first 10 elements, only **Li and Be** are metals — Boron (B) is a **metalloid**!",
    "glossary_terms": [
      {
        "term_hi": "आवर्त (Period)",
        "term_en": "Period",
        "pronunciation_hi": "पीरियड",
        "definition_hi": "आवर्त सारणी की क्षैतिज कतारें (कुल 7), जिनमें तत्वों के कोशों की संख्या समान होती है।",
        "definition_en": "Horizontal rows of the periodic table (7 total) where elements share the same shell count."
      },
      {
        "term_hi": "समूह (Group)",
        "term_en": "Group",
        "pronunciation_hi": "ग्रुप",
        "definition_hi": "आवर्त सारणी के ऊर्ध्वाधर स्तंभ (कुल 18), जिनमें तत्वों के संयोजकता इलेक्ट्रॉन समान होते हैं।",
        "definition_en": "Vertical columns of the periodic table (18 total) sharing identical valence electron count."
      }
    ],
    "quick_check": {
      "q_hi": "कार्बन (Z=6) और सिलिकॉन (Z=14) एक ही समूह 14 में क्यों रखे गए हैं?",
      "q_en": "Why are Carbon (Z=6) and Silicon (Z=14) placed in the same Group 14?",
      "answer_hi": "दोनों के बाहरी कोश में 4 संयोजकता इलेक्ट्रॉन हैं (C: 2,4 तथा Si: 2,8,4)।",
      "answer_en": "Both have 4 valence electrons in their outermost shell (C: 2,4 and Si: 2,8,4)."
    }
  },
  {
    "id": "sci5-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड विगत वर्षों के प्रश्न (BSEB PYQ 2018–2025 मास्टर बैंक)",
    "heading_en": "6. Bihar Board Previous Years Questions (BSEB PYQ 2018–2025 Master Bank)",
    "analogy_hi": "अध्याय 5 से बिहार बोर्ड हर साल 2–3 आसान OMR प्रश्न (आवर्त/समूह संख्या, अक्रिय गैस, अष्टक नियम, उपधातु) और 1 छोटा 2-अंक प्रश्न पूछता है — 5 में से 5 अंक पक्के!",
    "analogy_en": "Every year BSEB asks 2–3 direct OMR questions (group/period counts, noble gas, octaves, metalloids) plus one 2-mark question from Chapter 5 — an easy 5/5 score!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB कक्षा 10 विज्ञान अध्याय 5 — विगत वर्षों के प्रश्न (2018–2025)",
      "title_en": "BSEB Class 10 Science Ch 5 — Previous Year Questions (2018–2025)",
      "headers_hi": [
        "वर्ष व अंक",
        "पूछा गया प्रश्न",
        "सटीक बोर्ड उत्तर कुंजी"
      ],
      "headers_en": [
        "Year & Marks",
        "Asked Question",
        "Exact Board Answer Key"
      ],
      "rows": [
        {
          "cells_hi": [
            "BSEB 2025 (1M)",
            "आधुनिक आवर्त सारणी में वर्गों (समूहों) की संख्या कितनी है?",
            "18 (और आवर्तों की संख्या = 7)"
          ],
          "cells_en": [
            "BSEB 2025 (1M)",
            "How many vertical groups exist in the Modern Periodic Table?",
            "18 (and 7 horizontal periods)"
          ]
        },
        {
          "cells_hi": [
            "BSEB 2024 (1M)",
            "आधुनिक आवर्त सारणी में तत्वों के वर्गीकरण का आधार क्या है?",
            "परमाणु संख्या (Atomic Number, Z)"
          ],
          "cells_en": [
            "BSEB 2024 (1M)",
            "What is the basis of classification in the Modern Periodic Table?",
            "Atomic Number (Z)"
          ]
        },
        {
          "cells_hi": [
            "BSEB 2023 (1M)",
            "हीलियम (He) कैसा तत्व है?",
            "अक्रिय गैस (उत्कृष्ट गैस, समूह 18)"
          ],
          "cells_en": [
            "BSEB 2023 (1M)",
            "What type of element is Helium (He)?",
            "Noble / Inert gas (Group 18)"
          ]
        },
        {
          "cells_hi": [
            "BSEB 2022 (1M)",
            "आवर्त सारणी के किसी आवर्त में बाएँ से दाएँ जाने पर परमाणु त्रिज्या:",
            "घटती है (Decreases)"
          ],
          "cells_en": [
            "BSEB 2022 (1M)",
            "Moving left to right across a period, atomic radius:",
            "Decreases"
          ]
        },
        {
          "cells_hi": [
            "BSEB 2021 (1M)",
            "अष्टक नियम (Law of Octaves) किस वैज्ञानिक ने प्रतिपादित किया?",
            "जॉन न्यूलैंड्स (1866)"
          ],
          "cells_en": [
            "BSEB 2021 (1M)",
            "Who proposed the Law of Octaves?",
            "John Newlands (1866)"
          ]
        },
        {
          "cells_hi": [
            "BSEB 2020 (1M)",
            "निम्न में कौन उपधातु (Metalloid) है — Fe, Cu, Ni, Sb?",
            "एंटीमनी (Sb) [साथ ही B, Si, Ge, As, Te]"
          ],
          "cells_en": [
            "BSEB 2020 (1M)",
            "Which is a metalloid among Fe, Cu, Ni, Sb?",
            "Antimony (Sb) [also B, Si, Ge, As, Te]"
          ]
        },
        {
          "cells_hi": [
            "BSEB 2019 (2M)",
            "डॉबेराइनर का त्रिक नियम क्या है? एक उदाहरण दें।",
            "3 तत्वों के समूह में मध्य तत्व का द्रव्यमान शेष दोनों का औसत (Li-Na-K)"
          ],
          "cells_en": [
            "BSEB 2019 (2M)",
            "State Dobereiner’s law of triads with one example.",
            "Middle element mass averages the other two (Li-Na-K)"
          ]
        },
        {
          "cells_hi": [
            "BSEB 2018 (5M)",
            "मेंडेलीफ की आवर्त सारणी और आधुनिक आवर्त सारणी में प्रमुख अंतर स्पष्ट करें।",
            "आधार (द्रव्यमान बनाम परमाणु संख्या), समूह/आवर्त, समस्थानिक व अक्रिय गैसें"
          ],
          "cells_en": [
            "BSEB 2018 (5M)",
            "Contrast Mendeleev’s Periodic Table with the Modern Periodic Table.",
            "Basis (mass vs atomic no.), groups/periods, isotopes & noble gases"
          ]
        }
      ]
    },
    "concept_md_hi": "### 2026 बोर्ड परीक्षा संभावित हाई-यील्ड प्रश्न\n1. **1M OMR:** 18 समूह, 7 आवर्त, शून्य समूह तत्व (He/Ne/Ar), सिलिकॉन/जर्मेनियम (उपधातु), सबसे अधिक अधात्विक तत्व (फ्लोरीन F), बाएँ→दाएँ परमाणु त्रिज्या घटना।\n2. **2M लघु:** मेंडेलीफ की आवर्त सारणी की दो विसंगतियाँ लिखें जिन्हें आधुनिक सारणी ने दूर किया।\n3. **5M दीर्घ:** आधुनिक आवर्त सारणी में आवर्त व समूह के अनुदिश (i) संयोजकता, (ii) परमाणु त्रिज्या, (iii) धात्विक गुण और (iv) अधात्विक गुण किस प्रकार परिवर्तित होते हैं, कारण सहित समझाएँ।",
    "concept_md_en": "### High-Yield Predicted Questions for 2026\n1. **1M OMR:** 18 groups, 7 periods, Zero group (He/Ne/Ar), Si/Ge metalloids, most non-metallic (F), atomic radius trend.\n2. **2M Short:** State two anomalies of Mendeleev’s table resolved by the Modern table.\n3. **5M Long:** Explain with reasons how (i) valency, (ii) atomic radius, (iii) metallic, and (iv) non-metallic character vary across a period and down a group.",
    "exam_tip_hi": "शून्य समूह = समूह 18 = उत्कृष्ट/अक्रिय गैसें ($He, Ne, Ar, Kr, Xe, Rn$)! तीनों नाम एक ही स्तंभ के हैं।",
    "exam_tip_en": "Zero group = Group 18 = Noble/Inert gases ($He, Ne, Ar, Kr, Xe, Rn$) — all three names refer to the same column!",
    "glossary_terms": [
      {
        "term_hi": "विद्युत ऋणात्मकता (Electronegativity)",
        "term_en": "Electronegativity",
        "pronunciation_hi": "इलेक्ट्रोनेगेटिविटी",
        "definition_hi": "किसी परमाणु द्वारा इलेक्ट्रॉन ग्रहण करने या आकर्षित करने की प्रवृत्ति (फ्लोरीन सर्वाधिक)।",
        "definition_en": "Tendency of an atom to attract or gain electrons (highest in Fluorine)."
      },
      {
        "term_hi": "विद्युत धनात्मकता (Electropositivity)",
        "term_en": "Electropositivity",
        "pronunciation_hi": "इलेक्ट्रोपॉजिटिविटी",
        "definition_hi": "धातु परमाणु द्वारा इलेक्ट्रॉन त्यागकर धनायन बनाने की प्रवृत्ति (समूह में नीचे बढ़ती है)।",
        "definition_en": "Tendency of a metal atom to lose electrons and form cations (increases down a group)."
      }
    ],
    "quick_check": {
      "q_hi": "आधुनिक आवर्त सारणी के पहले आवर्त में कितने तत्व हैं और उनके नाम क्या हैं?",
      "q_en": "How many elements are in Period 1 of the Modern Periodic Table, and what are they?",
      "answer_hi": "केवल 2 तत्व — हाइड्रोजन (H) और हीलियम (He)।",
      "answer_en": "Only 2 elements — Hydrogen (H) and Helium (He)."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [
    {
      "latex": "m_B = \\frac{m_A + m_C}{2}",
      "label_hi": "डॉबेराइनर त्रिक नियम",
      "label_en": "Dobereiner Triad Formula"
    },
    {
      "latex": "N_{\\max} = 2n^2",
      "label_hi": "कोश में अधिकतम इलेक्ट्रॉन",
      "label_en": "Maximum Electrons per Shell"
    }
  ],
  "key_dates_or_facts": [
    {
      "tag": "18 & 7",
      "fact_hi": "आधुनिक आवर्त सारणी में 18 ऊर्ध्वाधर समूह और 7 क्षैतिज आवर्त हैं।",
      "fact_en": "The Modern Periodic Table has 18 vertical groups and 7 horizontal periods."
    },
    {
      "tag": "Moseley 1913",
      "fact_hi": "हेनरी मोसले ने 1913 में परमाणु संख्या (Z) के आधार पर आधुनिक आवर्त नियम दिया।",
      "fact_en": "Henry Moseley formulated the Modern Periodic Law using atomic number (Z) in 1913."
    },
    {
      "tag": "Eka-Elements",
      "fact_hi": "एका-बोरॉन = Sc, एका-एल्युमिनियम = Ga, एका-सिलिकॉन = Ge।",
      "fact_en": "Eka-boron = Sc, Eka-aluminium = Ga, Eka-silicon = Ge."
    },
    {
      "tag": "Metalloids",
      "fact_hi": "उपधातु (7): B, Si, Ge, As, Sb, Te, Po टेढ़ी-मेढ़ी रेखा पर स्थित हैं।",
      "fact_en": "7 metalloids (B, Si, Ge, As, Sb, Te, Po) lie along the zig-zag boundary."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "आवर्त (7) और समूह (18) की संख्या उलट देना।",
      "mistake_en": "Swapping the counts of periods (7) and groups (18).",
      "fix_hi": "याद रखें: 7 आवर्त (सप्ताह के 7 दिन जैसी क्षैतिज पंक्तियाँ) और 18 समूह (ऊर्ध्वाधर स्तंभ)।",
      "fix_en": "7 Periods (horizontal rows like 7 days) and 18 Groups (vertical columns)."
    },
    {
      "mistake_hi": "यह सोचना कि बाएँ से दाएँ परमाणु संख्या बढ़ने से परमाणु का आकार भी बढ़ेगा।",
      "mistake_en": "Assuming atomic radius increases left to right as atomic number rises.",
      "fix_hi": "कोश वही रहता है पर नाभिक का आकर्षण बढ़ने से परमाणु सिकुड़ता (घटता) है!",
      "fix_en": "Shell count stays identical while rising nuclear charge pulls electrons inward, shrinking the atom!"
    },
    {
      "mistake_hi": "मेंडेलीफ और आधुनिक सारणी के आधार को मिला देना।",
      "mistake_en": "Mixing up the bases of Mendeleev’s and Modern tables.",
      "fix_hi": "मेंडेलीफ = परमाणु द्रव्यमान (Mass); आधुनिक (मोसले) = परमाणु संख्या (Z)।",
      "fix_en": "Mendeleev = Atomic Mass; Modern (Moseley) = Atomic Number (Z)."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "18 समूह, 7 आवर्त, अक्रिय गैसें व उपधातु",
      "topic_en": "18 Groups, 7 Periods, Noble Gases & Metalloids",
      "years": [
        "2020",
        "2021",
        "2023",
        "2024",
        "2025"
      ],
      "expected_marks": 2
    },
    {
      "topic_hi": "आवर्त प्रवृत्तियाँ (परमाणु आकार, संयोजकता, धात्विक गुण)",
      "topic_en": "Periodic Trends (Radius, Valency, Metallic Character)",
      "years": [
        "2019",
        "2022",
        "2024"
      ],
      "expected_marks": 3
    },
    {
      "topic_hi": "डॉबेराइनर त्रिक, न्यूलैंड्स अष्टक व मेंडेलीफ बनाम आधुनिक सारणी",
      "topic_en": "Triads, Octaves & Mendeleev vs Modern Table",
      "years": [
        "2018",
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
  'bseb-10-sci-ch5',
  2,
  'विद्यार्थी डॉबेराइनर त्रिक, न्यूलैंड्स अष्टक, मेंडेलीफ की सारणी तथा आधुनिक आवर्त सारणी की संरचना व सभी 4 आवर्त प्रवृत्तियों को कारण सहित समझा सकेंगे।',
  'Students will trace classification from Triads to Moseley’s Modern Table and justify all 4 periodic trends from electronic configuration.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "पीरियड 1: त्रिक, अष्टक, मेंडेलीफ व आधुनिक आवर्त नियम",
    "phase_en": "Period 1: Triads, Octaves, Mendeleev & Modern Law",
    "teacher_action_hi": "सा-रे-गा-मा सुरों से न्यूलैंड्स अष्टक समझाएँ। श्यामपट्ट पर Li-Na-K का औसत (7+39)/2 = 23 हल करें। मेंडेलीफ की भविष्यवाणी (Sc, Ga, Ge) व मोसले के आधुनिक नियम का अंतर स्पष्ट करें।",
    "teacher_action_en": "Connect Newlands octaves to musical notes, calculate the Li-Na-K triad average on the board, and compare Mendeleev’s predictions with Moseley’s atomic number breakthrough.",
    "student_check_hi": "अचानक प्रश्न: \"समस्थानिकों की समस्या आधुनिक आवर्त सारणी में कैसे सुलझ गई?\"",
    "student_check_en": "Cold-call check: \"How did the Modern Periodic Table resolve the position of isotopes?\""
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "पीरियड 2: इलेक्ट्रॉनिक विन्यास से आवर्त-समूह पहचान व 4 आवर्त प्रवृत्तियाँ",
    "phase_en": "Period 2: Config-to-Position Drill & 4 Periodic Trends",
    "teacher_action_hi": "Z = 11 (Na), 12 (Mg), 17 (Cl), 18 (Ar) का विन्यास लिखवाकर आवर्त व समूह निकलवाएँ। बोर्ड पर तीर खींचकर बाएँ→दाएँ और ऊपर→नीचे परमाणु त्रिज्या व धात्विक गुण का नियम समझाएँ।",
    "teacher_action_en": "Have students find periods and groups for Z = 11, 12, 17, 18. Draw trend arrows on the board explaining why atomic radius shrinks across a period and grows down a group.",
    "student_check_hi": "अंतिम जाँच: \"Na(11) और Cl(17) में से किसकी परमाणु त्रिज्या बड़ी है और क्यों?\"",
    "student_check_en": "Exit check: \"Which has a larger atomic radius — Na(11) or Cl(17) — and why?\""
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "आधुनिक आवर्त सारणी के मुख्य आँकड़े",
    "heading_en": "Modern Periodic Table Core Facts",
    "points_hi": [
      "18 ऊर्ध्वाधर समूह · 7 क्षैतिज आवर्त · आधार = परमाणु संख्या (Z)",
      "समूह 1 = क्षार धातु · समूह 17 = हैलोजन · समूह 18 = अक्रिय गैसें",
      "कोश संख्या = आवर्त; बाहरी इलेक्ट्रॉन से समूह व संयोजकता"
    ],
    "points_en": [
      "18 vertical groups · 7 horizontal periods · Basis = Atomic Number (Z)",
      "Group 1 = Alkali metals · Group 17 = Halogens · Group 18 = Noble gases",
      "Occupied shells = Period; outer electrons give Group & Valency"
    ]
  },
  {
    "heading_hi": "4 आवर्त प्रवृत्तियाँ — एक तीर में",
    "heading_en": "4 Trends at a Glance",
    "points_hi": [
      "बाएँ → दाएँ: आकार ↓, धात्विक गुण ↓, अधात्विक गुण ↑",
      "ऊपर → नीचे: कोश ↑, आकार ↑, धात्विक गुण ↑, अधात्विक गुण ↓"
    ],
    "points_en": [
      "Left → Right: Size ↓, Metallic ↓, Non-metallic ↑",
      "Top → Bottom: Shells ↑, Size ↑, Metallic ↑, Non-metallic ↓"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "शून्य-लागत \"तत्व का पता बताओ\" रैपिड फायर",
    "title_en": "Zero-Cost \"Find the Element’s Address\" Rapid Fire",
    "materials_hi": "चॉक और श्यामपट्ट (Z = 1 से 20 तक की परमाणु संख्याएँ)।",
    "materials_en": "Chalk and blackboard (atomic numbers Z = 1 to 20).",
    "steps_hi": "शिक्षक कोई परमाणु संख्या बोलें (जैसे Z = 16)। छात्र 20 सेकंड में कॉपी पर 2, 8, 6 लिखकर उसका \"पता\" (आवर्त 3, समूह 16, संयोजकता 2, अधातु) घोषित करें।",
    "steps_en": "Teacher calls an atomic number (e.g., Z = 16). Within 20 seconds students write 2, 8, 6 and announce its address: Period 3, Group 16, Valency 2, Non-metal."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "Z = 1 से 20 तक के तत्वों के प्रतीक, इलेक्ट्रॉनिक विन्यास और संयोजकता की सारणी बनाएँ।",
    "task_en": "Make a table of symbols, electronic configurations, and valencies for Z = 1 to 20."
  },
  {
    "level": "BOARD",
    "task_hi": "मेंडेलीफ की आवर्त सारणी और आधुनिक आवर्त सारणी में 4 अंतर लिखें।",
    "task_en": "Write 4 differences between Mendeleev’s and the Modern Periodic Table."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "कारण समझाएँ: आवर्त में बाएँ से दाएँ जाने पर परमाणु त्रिज्या क्यों घटती है जबकि समूह में ऊपर से नीचे क्यों बढ़ती है?",
    "task_en": "Explain with reasons why atomic radius decreases across a period but increases down a group."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र सोचते हैं कि समूह 18 की संयोजकता 8 होती है।",
    "misconception_en": "Students think Group 18 noble gases have valency 8.",
    "correction_hi": "अक्रिय गैसों का अष्टक पूर्ण होता है और वे इलेक्ट्रॉन न तो त्यागती हैं न ग्रहण करती हैं, अतः संयोजकता 0 होती है।",
    "correction_en": "Noble gases have complete outer shells and neither lose nor gain electrons, so their valency is 0."
  },
  {
    "misconception_hi": "छात्र हाइड्रोजन को केवल समूह 17 का मान लेते हैं या केवल समूह 1 का।",
    "misconception_en": "Students overlook Hydrogen’s dual resemblance.",
    "correction_hi": "हाइड्रोजन समूह 1 (क्षार धातुओं) व समूह 17 (हैलोजनों) दोनों से समानता रखता है — यही मेंडेलीफ की सीमा थी।",
    "correction_en": "Hydrogen resembles both Group 1 alkali metals and Group 17 halogens."
  },
  {
    "misconception_hi": "छात्र बोरॉन और सिलिकॉन को धातु समझ लेते हैं।",
    "misconception_en": "Students classify boron and silicon as metals.",
    "correction_hi": "बोरॉन (B), सिलिकॉन (Si), जर्मेनियम (Ge) आदि उपधातु (Metalloids) हैं जो टेढ़ी-मेढ़ी रेखा पर स्थित हैं।",
    "correction_en": "Boron (B), Silicon (Si), Germanium (Ge), etc. are metalloids along the zig-zag line."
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
    '10000022-0005-4000-8000-000000000001', 'bseb-10-sci', 'bseb-10-sci-ch5', 'Mendeleev Eka Predictions', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2023',
    'मेंडेलीफ के तीन भविष्यवाणी किए गए एका-तत्वों के वास्तविक नाम याद करें।',
    'Memorise the real names of Mendeleev’s three predicted Eka-elements.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "एका-बोरॉन, एका-एल्युमिनियम और एका-सिलिकॉन की खोज बाद में किन तत्वों के रूप में हुई?",
  "front_en": "Which elements replaced Eka-boron, Eka-aluminium, and Eka-silicon?",
  "back_hi": "एका-बोरॉन = स्कैंडियम (Sc) · एका-एल्युमिनियम = गैलियम (Ga) · एका-सिलिकॉन = जर्मेनियम (Ge)",
  "back_en": "Eka-boron = Scandium (Sc) · Eka-aluminium = Gallium (Ga) · Eka-silicon = Germanium (Ge)",
  "pronunciation_hi": "स्कैंडियम, गैलियम, जर्मेनियम",
  "mnemonic_hi": "B→Sc, Al→Ga (अली-गली), Si→Ge (सीता-गीता)!",
  "mnemonic_en": "B→Sc, Al→Ga, Si→Ge!"
}$json$::jsonb,
    true
  ),
  (
    '10000022-0005-4000-8000-000000000002', 'bseb-10-sci', 'bseb-10-sci-ch5', 'Periodic Trends Summary', 'PRACTICE', 'FLASHCARD', 'BOARD', 'BSEB 2024',
    'आवर्त (बाएँ→दाएँ) और समूह (ऊपर→नीचे) की सभी प्रवृत्तियाँ एक कार्ड में दोहराएँ।',
    'Revise all trends across a period and down a group on one flashcard.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "आवर्त में बाएँ→दाएँ और समूह में ऊपर→नीचे परमाणु आकार व धात्विक गुण कैसे बदलते हैं?",
  "front_en": "How do atomic size and metallic character change across a period and down a group?",
  "back_hi": "बाएँ→दाएँ: आकार घटता है, धात्विक गुण घटता है, अधात्विक गुण बढ़ता है। ऊपर→नीचे: कोश बढ़ने से आकार व धात्विक गुण दोनों बढ़ते हैं!",
  "back_en": "Left→Right: Size ↓, Metallic ↓, Non-metallic ↑. Top→Bottom: New shells make Size ↑ and Metallic ↑!",
  "pronunciation_hi": "एटॉमिक रेडियस और मैटेलिक कैरेक्टर ट्रेंड्स",
  "mnemonic_hi": "बाएँ से दाएँ \"सिकुड़े\" (आकार ↓); ऊपर से नीचे \"फैले\" (आकार ↑)।",
  "mnemonic_en": "Across = Shrinks (higher nuclear pull); Down = Grows (new shells)."
}$json$::jsonb,
    true
  ),
  (
    '10000022-0005-4000-8000-000000000003', 'bseb-10-sci', 'bseb-10-sci-ch5', 'Periodic Families Match', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2024',
    'वैज्ञानिकों व समूहों को उनकी सही विशेषता से मिलाएँ:',
    'Match each scientist or periodic group with its defining feature:',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "बाएँ स्तंभ को दाएँ स्तंभ के सही मिलान से जोड़ें",
  "instruction_en": "Match each left item with its correct right partner",
  "pairs": [
    {
      "id": "p1",
      "left_hi": "डॉबेराइनर (1817)",
      "left_en": "Dobereiner (1817)",
      "right_hi": "त्रिक नियम (Li, Na, K)",
      "right_en": "Law of Triads (Li, Na, K)"
    },
    {
      "id": "p2",
      "left_hi": "न्यूलैंड्स (1866)",
      "left_en": "Newlands (1866)",
      "right_hi": "अष्टक नियम (Ca तक लागू)",
      "right_en": "Law of Octaves (up to Ca)"
    },
    {
      "id": "p3",
      "left_hi": "हेनरी मोसले (1913)",
      "left_en": "Henry Moseley (1913)",
      "right_hi": "आधुनिक आवर्त नियम (परमाणु संख्या Z)",
      "right_en": "Modern Periodic Law (Atomic No. Z)"
    },
    {
      "id": "p4",
      "left_hi": "समूह 17 (F, Cl, Br, I)",
      "left_en": "Group 17 (F, Cl, Br, I)",
      "right_hi": "हैलोजन परिवार (संयोजकता 1)",
      "right_en": "Halogen family (Valency 1)"
    },
    {
      "id": "p5",
      "left_hi": "समूह 18 (He, Ne, Ar)",
      "left_en": "Group 18 (He, Ne, Ar)",
      "right_hi": "अक्रिय गैसें (शून्य समूह)",
      "right_en": "Noble gases (Zero group)"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000022-0005-4000-8000-000000000004', 'bseb-10-sci', 'bseb-10-sci-ch5', 'Periodic Table Zones', 'PRACTICE', 'DIAGRAM_LABEL', 'FOUNDATION', 'BSEB 2025',
    'आधुनिक आवर्त सारणी के मानचित्र में अंकित क्षेत्रों (1), (2), (3) और (4) को पहचानें:',
    'Identify the four marked regions (1), (2), (3), and (4) on the Modern Periodic Table map:',
    NULL, NULL,
    'बायाँ स्तंभ क्षार धातु, टेढ़ी-मेढ़ी रेखा उपधातु, 17वाँ स्तंभ हैलोजन और 18वाँ अक्रिय गैसें हैं।', 'Far left = alkali metals, zig-zag = metalloids, column 17 = halogens, column 18 = noble gases.',
    '(1) समूह 1 क्षार धातुएँ, (2) उपधातु टेढ़ी-मेढ़ी रेखा, (3) समूह 17 हैलोजन, (4) समूह 18 अक्रिय गैसें।', '(1) Group 1 Alkali metals, (2) Zig-zag metalloids, (3) Group 17 Halogens, (4) Group 18 Noble gases.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "DIAGRAM_LABEL",
  "instruction_hi": "सारणी के चारों अंकित क्षेत्रों (1–4) का सही नाम चुनें",
  "instruction_en": "Select the correct name for each marked zone (1–4)",
  "diagram": {
    "type": "SVG_DIAGRAM",
    "title_hi": "आधुनिक आवर्त सारणी के 4 प्रमुख क्षेत्र पहचानें",
    "title_en": "Identify 4 Key Regions of the Modern Periodic Table",
    "caption_hi": "समूह 1 से समूह 18 तक के चार प्रमुख भाग चिह्नित हैं।",
    "caption_en": "Four major regions across Groups 1 to 18 are pinned.",
    "viewBox": "0 0 560 220",
    "elements": [
      {
        "kind": "rect",
        "x": 40,
        "y": 40,
        "width": 480,
        "height": 150,
        "rx": 8,
        "fill": "#F8FAFC",
        "stroke": "#1E3A8A",
        "strokeWidth": 2
      },
      {
        "kind": "rect",
        "x": 48,
        "y": 48,
        "width": 55,
        "height": 134,
        "rx": 4,
        "fill": "#DBEAFE",
        "stroke": "#2563EB",
        "strokeWidth": 1.5
      },
      {
        "kind": "rect",
        "x": 388,
        "y": 48,
        "width": 60,
        "height": 134,
        "rx": 4,
        "fill": "#FEF3C7",
        "stroke": "#D97706",
        "strokeWidth": 1.5
      },
      {
        "kind": "rect",
        "x": 454,
        "y": 48,
        "width": 58,
        "height": 134,
        "rx": 4,
        "fill": "#DCFCE7",
        "stroke": "#059669",
        "strokeWidth": 1.5
      },
      {
        "kind": "path",
        "d": "M 320 52 L 340 52 L 340 90 L 360 90 L 360 135 L 380 135 L 380 178",
        "fill": "none",
        "stroke": "#DC2626",
        "strokeWidth": 3.5
      },
      {
        "kind": "circle",
        "cx": 75,
        "cy": 115,
        "r": 9,
        "fill": "#1E3A8A"
      },
      {
        "kind": "circle",
        "cx": 350,
        "cy": 115,
        "r": 9,
        "fill": "#DC2626"
      },
      {
        "kind": "circle",
        "cx": 418,
        "cy": 115,
        "r": 9,
        "fill": "#D97706"
      },
      {
        "kind": "circle",
        "cx": 483,
        "cy": 115,
        "r": 9,
        "fill": "#059669"
      },
      {
        "kind": "label",
        "x": 75,
        "y": 28,
        "text_hi": "(1)",
        "text_en": "(1)",
        "fill": "#1E3A8A",
        "fontSize": 13,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "label",
        "x": 350,
        "y": 28,
        "text_hi": "(2)",
        "text_en": "(2)",
        "fill": "#DC2626",
        "fontSize": 13,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "label",
        "x": 418,
        "y": 28,
        "text_hi": "(3)",
        "text_en": "(3)",
        "fill": "#D97706",
        "fontSize": 13,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "label",
        "x": 483,
        "y": 28,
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
      "x": 75,
      "y": 115,
      "label_code": "1",
      "answer_hi": "समूह 1 (क्षार धातुएँ)",
      "answer_en": "Group 1 (Alkali Metals)",
      "options_hi": [
        "समूह 1 (क्षार धातुएँ)",
        "उपधातु टेढ़ी-मेढ़ी रेखा",
        "समूह 17 (हैलोजन)",
        "समूह 18 (अक्रिय गैसें)"
      ],
      "options_en": [
        "Group 1 (Alkali Metals)",
        "Zig-Zag Metalloid Line",
        "Group 17 (Halogens)",
        "Group 18 (Noble Gases)"
      ]
    },
    {
      "id": "h2",
      "x": 350,
      "y": 115,
      "label_code": "2",
      "answer_hi": "उपधातु टेढ़ी-मेढ़ी रेखा",
      "answer_en": "Zig-Zag Metalloid Line",
      "options_hi": [
        "समूह 1 (क्षार धातुएँ)",
        "उपधातु टेढ़ी-मेढ़ी रेखा",
        "समूह 17 (हैलोजन)",
        "समूह 18 (अक्रिय गैसें)"
      ],
      "options_en": [
        "Group 1 (Alkali Metals)",
        "Zig-Zag Metalloid Line",
        "Group 17 (Halogens)",
        "Group 18 (Noble Gases)"
      ]
    },
    {
      "id": "h3",
      "x": 418,
      "y": 115,
      "label_code": "3",
      "answer_hi": "समूह 17 (हैलोजन)",
      "answer_en": "Group 17 (Halogens)",
      "options_hi": [
        "समूह 1 (क्षार धातुएँ)",
        "उपधातु टेढ़ी-मेढ़ी रेखा",
        "समूह 17 (हैलोजन)",
        "समूह 18 (अक्रिय गैसें)"
      ],
      "options_en": [
        "Group 1 (Alkali Metals)",
        "Zig-Zag Metalloid Line",
        "Group 17 (Halogens)",
        "Group 18 (Noble Gases)"
      ]
    },
    {
      "id": "h4",
      "x": 483,
      "y": 115,
      "label_code": "4",
      "answer_hi": "समूह 18 (अक्रिय गैसें)",
      "answer_en": "Group 18 (Noble Gases)",
      "options_hi": [
        "समूह 1 (क्षार धातुएँ)",
        "उपधातु टेढ़ी-मेढ़ी रेखा",
        "समूह 17 (हैलोजन)",
        "समूह 18 (अक्रिय गैसें)"
      ],
      "options_en": [
        "Group 1 (Alkali Metals)",
        "Zig-Zag Metalloid Line",
        "Group 17 (Halogens)",
        "Group 18 (Noble Gases)"
      ]
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000022-0005-4000-8000-000000000005', 'bseb-10-sci', 'bseb-10-sci-ch5', 'Modern Periodic Law Statement', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB 2024',
    'आधुनिक आवर्त नियम का सटीक वैज्ञानिक कथन शब्दों को क्रमबद्ध कर बनाएँ:',
    'Arrange the tokens to form the exact statement of the Modern Periodic Law:',
    NULL, NULL,
    'मोसले का नियम परमाणु संख्या (Atomic Number) पर आधारित है, द्रव्यमान पर नहीं।', 'Moseley’s law is based on Atomic Number, not atomic mass.',
    'आधुनिक आवर्त नियम: "तत्वों के गुणधर्म उनकी परमाणु संख्या का आवर्त फलन होते हैं"।', 'Modern Periodic Law: Properties of elements are a periodic function of their atomic numbers.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "आधुनिक आवर्त नियम का शुद्ध वाक्य बनाएँ",
  "prompt_en": "Assemble the Modern Periodic Law statement",
  "grammar_formula": "तत्वों के गुणधर्म + उनकी परमाणु संख्या + का आवर्त फलन + होते हैं",
  "tokens": [
    "तत्वों",
    "के",
    "गुणधर्म",
    "उनकी",
    "परमाणु",
    "संख्या",
    "का",
    "आवर्त",
    "फलन",
    "होते",
    "हैं"
  ],
  "distractors": [
    "द्रव्यमान",
    "न्यूट्रॉन",
    "त्रिज्या"
  ],
  "correct_sentence": "तत्वों के गुणधर्म उनकी परमाणु संख्या का आवर्त फलन होते हैं",
  "pronunciation_hi": "तत्वों के गुणधर्म उनकी परमाणु संख्या का आवर्त फलन होते हैं"
}$json$::jsonb,
    true
  ),
  (
    '10000022-0005-4000-8000-000000000006', 'bseb-10-sci', 'bseb-10-sci-ch5', 'Element Address Detective', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2023',
    'एक अज्ञात तत्व X की परमाणु संख्या 12 है। इसके इलेक्ट्रॉनिक विन्यास से आवर्त सारणी में इसका सही स्थान और प्रकृति चुनें:',
    'An unknown element X has atomic number 12. Using its electronic configuration, pick its exact position and nature:',
    NULL, NULL,
    'Z = 12 का विन्यास 2, 8, 2 है — इसमें 3 कोश और बाहरी कोश में 2 इलेक्ट्रॉन हैं।', 'Z = 12 has configuration 2, 8, 2 — 3 shells and 2 valence electrons.',
    'विन्यास 2, 8, 2 से स्पष्ट है: 3 कोश = आवर्त 3, बाहरी 2 इलेक्ट्रॉन = समूह 2, संयोजकता 2, और यह धातु (मैग्नीशियम) है।', 'Config 2, 8, 2 gives 3 shells = Period 3, 2 outer electrons = Group 2, valency 2, and it is a metal (Magnesium).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "PROMPT_BUILDER",
  "scene_title_hi": "परमाणु पता जासूस लैब (Z = 12)",
  "scene_title_en": "Atomic Address Detective Lab (Z = 12)",
  "prompt_hi": "प्रयोगशाला के नमूने तत्व X का परमाणु क्रमांक Z = 12 है। इसका सही आवर्त, समूह और प्रकृति क्या है?",
  "prompt_en": "Lab sample element X has atomic number Z = 12. Identify its exact Period, Group, and nature:",
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "आवर्त 3, समूह 2, संयोजकता 2, धातु (मैग्नीशियम)",
      "label_en": "Period 3, Group 2, Valency 2, Metal (Magnesium)"
    },
    {
      "id": "c2",
      "icon": "PenTool",
      "label_hi": "आवर्त 2, समूह 3, संयोजकता 3, अधातु",
      "label_en": "Period 2, Group 3, Valency 3, Non-metal"
    },
    {
      "id": "c3",
      "icon": "Search",
      "label_hi": "आवर्त 3, समूह 12, संयोजकता 0, अक्रिय गैस",
      "label_en": "Period 3, Group 12, Valency 0, Noble gas"
    },
    {
      "id": "c4",
      "icon": "Sparkles",
      "label_hi": "आवर्त 4, समूह 1, संयोजकता 1, क्षार धातु",
      "label_en": "Period 4, Group 1, Valency 1, Alkali metal"
    }
  ],
  "correct_choice_id": "c1"
}$json$::jsonb,
    true
  ),
  (
    '10000022-0005-4000-8000-000000000007', 'bseb-10-sci', 'bseb-10-sci-ch5', 'Modern Table Groups', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2025',
    'आधुनिक आवर्त सारणी में ऊर्ध्वाधर स्तंभों (समूहों/वर्गों) की कुल संख्या कितनी होती है?',
    'What is the total number of vertical groups in the Modern Periodic Table?',
    $json$[{"key":"A","text_hi":"18","text_en":"18"},{"key":"B","text_hi":"7","text_en":"7"},{"key":"C","text_hi":"9","text_en":"9"},{"key":"D","text_hi":"8","text_en":"8"}]$json$::jsonb, 'A',
    'आवर्त 7 हैं और समूहों की संख्या उससे अधिक है।', 'There are 7 periods and a larger number of vertical groups.',
    'आधुनिक आवर्त सारणी में 18 ऊर्ध्वाधर समूह तथा 7 क्षैतिज आवर्त हैं।', 'The Modern Periodic Table consists of 18 vertical groups and 7 horizontal periods.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0005-4000-8000-000000000008', 'bseb-10-sci', 'bseb-10-sci-ch5', 'Modern Table Basis', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'आधुनिक आवर्त सारणी में तत्वों के वर्गीकरण का मूल आधार क्या है?',
    'What is the fundamental basis of classification in the Modern Periodic Table?',
    $json$[{"key":"A","text_hi":"परमाणु द्रव्यमान","text_en":"Atomic mass"},{"key":"B","text_hi":"परमाणु संख्या","text_en":"Atomic number"},{"key":"C","text_hi":"न्यूट्रॉन संख्या","text_en":"Neutron number"},{"key":"D","text_hi":"परमाणु आयतन","text_en":"Atomic volume"}]$json$::jsonb, 'B',
    'हेनरी मोसले (1913) ने इसे परमाणु द्रव्यमान से बेहतर मौलिक गुण सिद्ध किया था।', 'Henry Moseley (1913) proved it to be more fundamental than atomic mass.',
    'आधुनिक आवर्त सारणी बढ़ती हुई परमाणु संख्या (Z) पर आधारित है।', 'The Modern Periodic Table is based on increasing atomic number (Z).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0005-4000-8000-000000000009', 'bseb-10-sci', 'bseb-10-sci-ch5', 'Noble Gas Identification', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    'निम्नलिखित में से कौन-सा एक अक्रिय (उत्कृष्ट) तत्व है?',
    'Which of the following is an inert (noble) element?',
    $json$[{"key":"A","text_hi":"कार्बन (C)","text_en":"Carbon (C)"},{"key":"B","text_hi":"चाँदी (Ag)","text_en":"Silver (Ag)"},{"key":"C","text_hi":"हीलियम (He)","text_en":"Helium (He)"},{"key":"D","text_hi":"हाइड्रोजन (H)","text_en":"Hydrogen (H)"}]$json$::jsonb, 'C',
    'यह समूह 18 (शून्य समूह) का प्रथम तत्व है जिसका K कोश पूर्ण भरा है।', 'It is the first element of Group 18 with a completely filled K shell.',
    'हीलियम (He) एक अक्रिय/उत्कृष्ट गैस है जिसकी संयोजकता शून्य होती है।', 'Helium (He) is a noble gas with zero valency.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0005-4000-8000-000000000010', 'bseb-10-sci', 'bseb-10-sci-ch5', 'Atomic Radius Trend', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2022',
    'किसी आवर्त में बाएँ से दाएँ जाने पर तत्वों की परमाणु त्रिज्या (आकार):',
    'Moving from left to right across a period, atomic radius:',
    $json$[{"key":"A","text_hi":"बढ़ती है","text_en":"Increases"},{"key":"B","text_hi":"पहले बढ़ती है फिर घटती है","text_en":"First increases then decreases"},{"key":"C","text_hi":"अपरिवर्तित रहती है","text_en":"Remains unchanged"},{"key":"D","text_hi":"घटती है","text_en":"Decreases"}]$json$::jsonb, 'D',
    'नाभिकीय आवेश बढ़ने से बाहरी इलेक्ट्रॉन नाभिक की ओर अधिक खिंचते हैं।', 'Increasing nuclear charge pulls outer electrons closer to the nucleus.',
    'आवर्त में बाएँ से दाएँ कोश संख्या समान रहती है पर प्रभावी नाभिकीय आवेश बढ़ने से परमाणु त्रिज्या घटती है।', 'Across a period shell count is constant while higher nuclear charge pulls electrons inward, decreasing atomic radius.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0005-4000-8000-000000000011', 'bseb-10-sci', 'bseb-10-sci-ch5', 'Newlands Limit', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2021',
    'न्यूलैंड्स का अष्टक नियम निम्नलिखित में से किस तत्व तक ही सफलतापूर्वक लागू हो पाया?',
    'Newlands’ Law of Octaves was found to be applicable only up to which element?',
    $json$[{"key":"A","text_hi":"कैल्सियम (Ca)","text_en":"Calcium (Ca)"},{"key":"B","text_hi":"कोबाल्ट (Co)","text_en":"Cobalt (Co)"},{"key":"C","text_hi":"ऑक्सीजन (O)","text_en":"Oxygen (O)"},{"key":"D","text_hi":"पोटैशियम (K)","text_en":"Potassium (K)"}]$json$::jsonb, 'A',
    'इसकी परमाणु संख्या 20 है।', 'Its atomic number is 20.',
    'न्यूलैंड्स का अष्टक सिद्धांत केवल हल्के तत्वों (कैल्सियम, Z = 20) तक ही सही बैठा।', 'Newlands’ octaves worked only for lighter elements up to Calcium (Z = 20).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0005-4000-8000-000000000012', 'bseb-10-sci', 'bseb-10-sci-ch5', 'Metalloid Recognition', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2020',
    'निम्नलिखित में से कौन-सा तत्व एक उपधातु (Metalloid) है?',
    'Which of the following elements is a Metalloid?',
    $json$[{"key":"A","text_hi":"लोहा (Fe)","text_en":"Iron (Fe)"},{"key":"B","text_hi":"जर्मेनियम (Ge)","text_en":"Germanium (Ge)"},{"key":"C","text_hi":"ताँबा (Cu)","text_en":"Copper (Cu)"},{"key":"D","text_hi":"निकेल (Ni)","text_en":"Nickel (Ni)"}]$json$::jsonb, 'B',
    'यह टेढ़ी-मेढ़ी रेखा पर स्थित अर्धचालक तत्व है (मेंडेलीफ का एका-सिलिकॉन)।', 'It lies on the zig-zag line and was Mendeleev’s Eka-silicon.',
    'जर्मेनियम (Ge), बोरॉन (B), सिलिकॉन (Si), आर्सेनिक (As) और एंटीमनी (Sb) उपधातु हैं।', 'Germanium (Ge), along with B, Si, As, Sb, Te, is a metalloid.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0005-4000-8000-000000000013', 'bseb-10-sci', 'bseb-10-sci-ch5', 'Group 2 Chloride XCl2', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2023',
    'कोई तत्व $X$, $XCl_2$ सूत्र वाला ठोस क्लोराइड बनाता है। आवर्त सारणी में $X$ संभवतः किस तत्व के समूह में होगा?',
    'Element $X$ forms a solid chloride with formula $XCl_2$. $X$ would most likely be in the same group as:',
    $json$[{"key":"A","text_hi":"Na","text_en":"Na"},{"key":"B","text_hi":"Al","text_en":"Al"},{"key":"C","text_hi":"Mg","text_en":"Mg"},{"key":"D","text_hi":"Si","text_en":"Si"}]$json$::jsonb, 'C',
    'सूत्र XCl₂ बताता है कि X की संयोजकता 2 है।', 'The formula XCl₂ indicates that element X has valency 2.',
    'मैग्नीशियम (Mg, समूह 2) की संयोजकता 2 है और यह MgCl₂ बनाता है।', 'Magnesium (Mg, Group 2) has valency 2 and forms MgCl₂.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0005-4000-8000-000000000014', 'bseb-10-sci', 'bseb-10-sci-ch5', 'Dobereiner Triad Mean', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2025',
    'यदि A, B, C एक डॉबेराइनर त्रिक बनाते हैं और A का द्रव्यमान 7 तथा C का 39 है, तो मध्य तत्व B का परमाणु द्रव्यमान क्या होगा?',
    'If A, B, C form a Dobereiner triad with atomic masses of A = 7 and C = 39, what is the atomic mass of B?',
    $json$[{"key":"A","text_hi":"16","text_en":"16"},{"key":"B","text_hi":"32","text_en":"32"},{"key":"C","text_hi":"46","text_en":"46"},{"key":"D","text_hi":"23","text_en":"23"}]$json$::jsonb, 'D',
    'दोनों सिरों के द्रव्यमान का औसत (7 + 39) / 2 निकालें।', 'Compute the average (7 + 39) / 2.',
    '(7 + 39) / 2 = 46 / 2 = 23 (यह Li-Na-K त्रिक का सोडियम Na है)।', '(7 + 39) / 2 = 23 (Sodium in the Li–Na–K triad).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0005-4000-8000-000000000015', 'bseb-10-sci', 'bseb-10-sci-ch5', 'Number of Periods', 'EXAM_ONLY', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    'आधुनिक आवर्त सारणी में कुल कितने क्षैतिज आवर्त (Periods) हैं?',
    'How many horizontal periods are there in the Modern Periodic Table?',
    $json$[{"key":"A","text_hi":"7","text_en":"7"},{"key":"B","text_hi":"9","text_en":"9"},{"key":"C","text_hi":"18","text_en":"18"},{"key":"D","text_hi":"6","text_en":"6"}]$json$::jsonb, 'A',
    'समूह 18 होते हैं और क्षैतिज आवर्त एक-अंक की संख्या हैं।', 'Groups are 18; horizontal periods are a single-digit count.',
    'आधुनिक आवर्त सारणी में ठीक 7 क्षैतिज आवर्त होते हैं।', 'The Modern Periodic Table contains exact 7 horizontal periods.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0005-4000-8000-000000000016', 'bseb-10-sci', 'bseb-10-sci-ch5', 'Group 17 Halogens', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2024',
    'आधुनिक आवर्त सारणी के समूह 17 के तत्व (F, Cl, Br, I) किस नाम से जाने जाते हैं?',
    'Elements of Group 17 (F, Cl, Br, I) in the Modern Periodic Table are known as:',
    $json$[{"key":"A","text_hi":"क्षार धातुएँ","text_en":"Alkali metals"},{"key":"B","text_hi":"हैलोजन","text_en":"Halogens"},{"key":"C","text_hi":"अक्रिय गैसें","text_en":"Noble gases"},{"key":"D","text_hi":"संक्रमण तत्व","text_en":"Transition elements"}]$json$::jsonb, 'B',
    'इनका अर्थ "लवण (नमक) बनाने वाले तत्व" होता है।', 'Their name literally means "salt formers".',
    'समूह 17 के तत्वों (F, Cl, Br, I) को हैलोजन कहते हैं।', 'Group 17 elements (F, Cl, Br, I) are called Halogens.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0005-4000-8000-000000000017', 'bseb-10-sci', 'bseb-10-sci-ch5', 'Most Electronegative Element', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2022',
    'निम्नलिखित तत्वों में से किसका अधात्विक गुण (विद्युत ऋणात्मकता) सबसे अधिक है?',
    'Which of the following elements has the highest non-metallic character (electronegativity)?',
    $json$[{"key":"A","text_hi":"कार्बन (C)","text_en":"Carbon (C)"},{"key":"B","text_hi":"नाइट्रोजन (N)","text_en":"Nitrogen (N)"},{"key":"C","text_hi":"फ्लोरीन (F)","text_en":"Fluorine (F)"},{"key":"D","text_hi":"ऑक्सीजन (O)","text_en":"Oxygen (O)"}]$json$::jsonb, 'C',
    'यह दूसरे आवर्त में समूह 17 का सबसे दायाँ और छोटा तत्व है।', 'It is the smallest, farthest-right reactive non-metal in Period 2 (Group 17).',
    'आवर्त में बाएँ से दाएँ अधात्विक गुण बढ़ता है, अतः फ्लोरीन (F) सर्वाधिक ऋणविद्युती अधातु है।', 'Non-metallic character increases left to right, making Fluorine (F) the most electronegative element.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0005-4000-8000-000000000018', 'bseb-10-sci', 'bseb-10-sci-ch5', 'Down Group Metallic Trend', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2025',
    'किसी समूह में ऊपर से नीचे आने पर परमाणु आकार और धात्विक गुण में क्या परिवर्तन होता है?',
    'Moving from top to bottom down a group, how do atomic size and metallic character change?',
    $json$[{"key":"A","text_hi":"दोनों घटते हैं","text_en":"Both decrease"},{"key":"B","text_hi":"आकार बढ़ता है पर धात्विक गुण घटता है","text_en":"Size increases but metallic character decreases"},{"key":"C","text_hi":"दोनों अपरिवर्तित रहते हैं","text_en":"Both remain constant"},{"key":"D","text_hi":"दोनों बढ़ते हैं","text_en":"Both increase"}]$json$::jsonb, 'D',
    'नए कोश जुड़ने से बाहरी इलेक्ट्रॉन नाभिक से दूर हो जाता है और आसानी से त्याग दिया जाता है।', 'Added shells place valence electrons farther from the nucleus, making electron loss easier.',
    'समूह में ऊपर से नीचे नए कोश जुड़ते हैं, अतः परमाणु त्रिज्या तथा इलेक्ट्रॉन त्यागने की प्रवृत्ति (धात्विक गुण) दोनों बढ़ते हैं।', 'New shells added down a group increase both atomic size and ease of losing electrons (metallic character).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0005-4000-8000-000000000019', 'bseb-10-sci', 'bseb-10-sci-ch5', 'Modern vs Mendeleev Anomalies', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2023',
    'आधुनिक आवर्त नियम लिखें तथा बताएँ कि आधुनिक आवर्त सारणी ने मेंडेलीफ की सारणी की दो विसंगतियों को कैसे दूर किया?',
    'State the Modern Periodic Law and explain how the Modern Periodic Table resolved two anomalies of Mendeleev’s table.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    '**आधुनिक आवर्त नियम:** "तत्वों के गुणधर्म उनकी **परमाणु संख्या ($Z$)** का आवर्त फलन होते हैं।"

**मेंडेलीफ की दो विसंगतियों का समाधान:**
1. **समस्थानिकों का स्थान:** किसी तत्व के सभी समस्थानिकों (जैसे $^{35}Cl$ व $^{37}Cl$) की परमाणु संख्या समान (17) होने के कारण उन्हें एक ही स्थान में रखा गया।
2. **कोबाल्ट व निकेल का क्रम:** कोबाल्ट ($Z=27$) का परमाणु क्रमांक निकेल ($Z=28$) से कम है, अतः वह स्वाभाविक रूप से निकेल से पहले स्थित हो गया।', '**Modern Periodic Law:** "Properties of elements are a periodic function of their **atomic numbers ($Z$)**."

**Resolution of Two Anomalies:**
1. **Position of Isotopes:** All isotopes of an element (e.g., $^{35}Cl$ and $^{37}Cl$) share the same atomic number (17), fitting neatly into one slot.
2. **Order of Cobalt & Nickel:** Cobalt ($Z=27$) has a lower atomic number than Nickel ($Z=28$), naturally placing it before Nickel.',
    $json$[{"cue_hi":"नियम: गुणधर्म परमाणु संख्या (Z) के आवर्त फलन","cue_en":"Law: Properties are periodic function of Atomic Number (Z)"},{"cue_hi":"समाधान: समस्थानिक एक स्थान पर + Co(27) पहले Ni(28)","cue_en":"Solved: Isotopes in one slot + Co(27) before Ni(28)"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"आधुनिक आवर्त नियम (परमाणु संख्या आधारित) का सटीक कथन","criterion_en":"Accurate statement of Modern Periodic Law based on atomic number"},{"step_no":2,"marks":1,"criterion_hi":"समस्थानिकों तथा Co-Ni क्रम विसंगति के समाधान की व्याख्या","criterion_en":"Explanation of how isotopes and Co-Ni anomalies were resolved"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0005-4000-8000-000000000020', 'bseb-10-sci', 'bseb-10-sci-ch5', 'Periodic Trends 5M', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2024',
    'आधुनिक आवर्त सारणी की मुख्य विशेषताएँ लिखें तथा कारण सहित समझाएँ कि किसी आवर्त (बाएँ से दाएँ) और किसी समूह (ऊपर से नीचे) में (1) संयोजकता, (2) परमाणु त्रिज्या, और (3) धात्विक एवं अधात्विक गुणधर्म कैसे परिवर्तित होते हैं?',
    'State key features of the Modern Periodic Table and explain with reasons how (1) valency, (2) atomic radius, and (3) metallic/non-metallic character vary across a period and down a group.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    '### 1. आधुनिक आवर्त सारणी की संरचना
हेनरी मोसले (1913) के परमाणु संख्या नियम पर आधारित इस सारणी में **18 ऊर्ध्वाधर समूह** (समान संयोजकता इलेक्ट्रॉन) और **7 क्षैतिज आवर्त** (समान कोश संख्या) हैं। बाईं ओर धातुएँ, दाईं ओर अधातुएँ तथा बीच में टेढ़ी-मेढ़ी उपधातु रेखा है।

### 2. संयोजकता (Valency) में परिवर्तन
- **आवर्त में (बाएँ → दाएँ):** संयोजकता इलेक्ट्रॉन 1 से 8 तक बढ़ने के कारण संयोजकता पहले 1 से 4 तक बढ़ती है, फिर घटकर 0 हो जाती है।
- **समूह में (ऊपर → नीचे):** बाहरी कोश में इलेक्ट्रॉन संख्या समान होने से संयोजकता **समान** रहती है।

### 3. परमाणु त्रिज्या (Atomic Radius) में परिवर्तन
- **आवर्त में (बाएँ → दाएँ):** कोश संख्या समान रहती है, पर नाभिक में प्रोटॉन (नाभिकीय आवेश) बढ़ने से इलेक्ट्रॉन अंदर खिंचते हैं — अतः आकार **घटता है**।
- **समूह में (ऊपर → नीचे):** प्रत्येक चरण में एक नया कोश जुड़ने से नाभिक व बाहरी कोश की दूरी बढ़ती है — अतः आकार **बढ़ता है**।

### 4. धात्विक एवं अधात्विक गुणधर्म
- **आवर्त में (बाएँ → दाएँ):** प्रभावी नाभिकीय आवेश बढ़ने से इलेक्ट्रॉन त्यागना कठिन और ग्रहण करना आसान होता है, अतः **धात्विक गुण घटता है** और **अधात्विक गुण बढ़ता है**।
- **समूह में (ऊपर → नीचे):** परमाणु आकार बढ़ने से बाहरी इलेक्ट्रॉन आसानी से त्यागा जा सकता है, अतः **धात्विक गुण बढ़ता है** और **अधात्विक गुण घटता है**।', '### 1. Structure of the Modern Periodic Table
Based on Henry Moseley’s (1913) atomic number law, it contains **18 vertical groups** (same valence electrons) and **7 horizontal periods** (same shell count), with metals on the left, non-metals on the right, and a zig-zag metalloid boundary.

### 2. Variation of Valency
- **Across a Period (L→R):** First increases from 1 to 4, then decreases back to 0.
- **Down a Group (T→B):** Remains **identical** because valence electrons remain unchanged.

### 3. Variation of Atomic Radius
- **Across a Period (L→R):** **Decreases** because shell count stays constant while increasing nuclear charge pulls electrons closer.
- **Down a Group (T→B):** **Increases** because a new electron shell is added at every step down.

### 4. Metallic & Non-metallic Character
- **Across a Period (L→R):** Greater nuclear pull makes electron loss harder and electron gain easier $\Rightarrow$ **metallic decreases, non-metallic increases**.
- **Down a Group (T→B):** Larger size lowers nuclear hold on valence electrons $\Rightarrow$ **metallic increases, non-metallic decreases**.',
    $json$[{"cue_hi":"संरचना: 18 समूह, 7 आवर्त, Z आधारित, उपधातु रेखा","cue_en":"Structure: 18 groups, 7 periods, Z-based, metalloid line"},{"cue_hi":"संयोजकता: आवर्त में 1→4→0; समूह में समान","cue_en":"Valency: 1→4→0 across; constant down"},{"cue_hi":"परमाणु त्रिज्या: बाएँ→दाएँ ↓ (नाभिकीय आवेश ↑); ऊपर→नीचे ↑ (नया कोश)","cue_en":"Radius: ↓ across (nuclear pull); ↑ down (new shell)"},{"cue_hi":"धात्विक गुण: बाएँ→दाएँ ↓; ऊपर→नीचे ↑ (अधात्विक उल्टा)","cue_en":"Metallic: ↓ across; ↑ down (non-metallic opposite)"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"आधुनिक सारणी की संरचना (18 समूह, 7 आवर्त, Z आधार, उपधातु रेखा)","criterion_en":"Structure of Modern table (18 groups, 7 periods, Z basis, metalloids)"},{"step_no":2,"marks":1,"criterion_hi":"आवर्त व समूह में संयोजकता की प्रवृत्ति का सटीक वर्णन","criterion_en":"Accurate variation of valency across period and down group"},{"step_no":3,"marks":1.5,"criterion_hi":"परमाणु त्रिज्या में परिवर्तन की नाभिकीय आवेश व नए कोश सहित व्याख्या","criterion_en":"Atomic radius trend with nuclear charge and shell-addition reasoning"},{"step_no":4,"marks":1.5,"criterion_hi":"धात्विक व अधात्विक गुणधर्मों के परिवर्तन का इलेक्ट्रॉन त्याग/ग्रहण कारण सहित वर्णन","criterion_en":"Metallic & non-metallic trends explained via electron loss/gain"}]$json$::jsonb,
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
-- CHAPTER 6: BSEB-10-SCI-CH6 — Life Processes
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-sci-ch6',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: जैव प्रक्रम (Life Processes)",
  "title_en": "30-Second Mindmap: Life Processes",
  "read_time_seconds": 30,
  "central_node": {
    "id": "sci6-root",
    "label_hi": "जैव प्रक्रम (Life Processes)",
    "label_en": "Life Processes",
    "subtitle_hi": "शरीर के अनुरक्षण हेतु 4 अनिवार्य तंत्र — 9 अंक BSEB सुपर-चैप्टर",
    "subtitle_en": "4 Vital Maintenance Systems — 9 Marks BSEB Power Chapter"
  },
  "branches": [
    {
      "id": "sci6-b1",
      "label_hi": "1. पोषण (Nutrition)",
      "label_en": "1. Nutrition",
      "color": "#059669",
      "formula_latex": "6CO_2 + 12H_2O \\rightarrow C_6H_{12}O_6 + 6O_2 + 6H_2O",
      "children": [
        {
          "id": "sci6-b1-1",
          "label_hi": "प्रकाश संश्लेषण (क्लोरोप्लास्ट)",
          "label_en": "Photosynthesis (Chloroplast)",
          "detail_hi": "प्रकाश अवशोषण, जल का विघटन, CO₂ का कार्बोहाइड्रेट में अपचयन।",
          "detail_en": "Light absorption, water splitting, reduction of CO₂ to glucose."
        },
        {
          "id": "sci6-b1-2",
          "label_hi": "मानव पाचन तंत्र (क्षुद्रांत्र)",
          "label_en": "Human Digestion (Small Intestine)",
          "detail_hi": "लार एमिलेज (स्टार्च), पेप्सिन+HCl (प्रोटीन), पित्त (वसा पायसीकरण), दीर्घरोम।",
          "detail_en": "Salivary amylase, pepsin+HCl, bile (emulsification), villi absorption."
        }
      ]
    },
    {
      "id": "sci6-b2",
      "label_hi": "2. श्वसन (Respiration)",
      "label_en": "2. Respiration",
      "color": "#D97706",
      "formula_latex": "C_6H_{12}O_6 + 6O_2 \\rightarrow 6CO_2 + 6H_2O + 38\\text{ ATP}",
      "children": [
        {
          "id": "sci6-b2-1",
          "label_hi": "वायवीय बनाम अवायवीय",
          "label_en": "Aerobic vs Anaerobic",
          "detail_hi": "माइटोकॉन्ड्रिया (38 ATP); यीस्ट (इथेनॉल+CO₂); पेशी (लैक्टिक अम्ल → ऐंठन)।",
          "detail_en": "Mitochondria (38 ATP); Yeast (ethanol); Muscle (lactic acid → cramps)."
        },
        {
          "id": "sci6-b2-2",
          "label_hi": "कूपिका (Alveoli) व हीमोग्लोबिन",
          "label_en": "Alveoli & Haemoglobin",
          "detail_hi": "फेफड़ों में गैस विनिमय हेतु विशाल सतह क्षेत्र; RBC का हीमोग्लोबिन O₂ ढोता है।",
          "detail_en": "Vast gas-exchange surface in lungs; haemoglobin carries O₂."
        }
      ]
    },
    {
      "id": "sci6-b3",
      "label_hi": "3. वहन / परिसंचरण (Transport)",
      "label_en": "3. Transportation",
      "color": "#DC2626",
      "children": [
        {
          "id": "sci6-b3-1",
          "label_hi": "4-कोष्ठीय हृदय व दोहरा परिसंचरण",
          "label_en": "4-Chambered Heart & Double Circulation",
          "detail_hi": "धमनी (हृदय→शरीर, मोटी दीवार) · शिरा (शरीर→हृदय, कपाट) · प्लेटलेट्स (थक्का)।",
          "detail_en": "Artery (thick wall) · Vein (valves) · Platelets (clotting) · BP 120/80."
        },
        {
          "id": "sci6-b3-2",
          "label_hi": "पादप वहन: जाइलम व फ्लोएम",
          "label_en": "Plants: Xylem & Phloem",
          "detail_hi": "जाइलम = जल (ऊपर की ओर, वाष्पोत्सर्जन); फ्लोएम = भोजन (दोनों दिशाएँ)।",
          "detail_en": "Xylem = Water (upward, transpiration); Phloem = Food (translocation)."
        }
      ]
    },
    {
      "id": "sci6-b4",
      "label_hi": "4. उत्सर्जन (Excretion)",
      "label_en": "4. Excretion",
      "color": "#7C3AED",
      "children": [
        {
          "id": "sci6-b4-1",
          "label_hi": "वृक्काणु (Nephron) — क्रियात्मक इकाई",
          "label_en": "Nephron — Functional Unit",
          "detail_hi": "बोमन संपुट + केशिकागुच्छ (ग्लोमेरुलस) निस्यंदन → ग्लूकोज/जल का चयनात्मक पुनरवशोषण।",
          "detail_en": "Bowman capsule + Glomerulus filtration → selective reabsorption."
        },
        {
          "id": "sci6-b4-2",
          "label_hi": "अपोहन (Dialysis) व पादप उत्सर्जन",
          "label_en": "Dialysis & Plant Excretion",
          "detail_hi": "कृत्रिम वृक्क; पौधे गोंद, रेजिन, अतिरिक्त जल (रंध्र) व गिरती पत्तियों से त्यागते हैं।",
          "detail_en": "Artificial kidney; plants excrete via stomata, gums, resins & leaf fall."
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "sci6-sec1-nutrition",
    "order": 1,
    "heading_hi": "1. स्वपोषी पोषण (प्रकाश संश्लेषण) और मानव पाचन तंत्र",
    "heading_en": "1. Autotrophic Nutrition (Photosynthesis) & Human Digestive System",
    "analogy_hi": "खेत में लहलहाती धान की हरी पत्ती दुनिया की सबसे सस्ती और स्वच्छ **सौर रसोई (Solar Kitchen)** है — जो हवा से $CO_2$, जड़ से जल और सूरज की धूप लेकर ग्लूकोज पकाती है और हमें मुफ्त में ऑक्सीजन देती है! और हमारे शरीर की आहार नाल 9 मीटर लंबी स्मार्ट फैक्ट्री है जो लिट्टी-चोखा के हर कण को ग्लूकोज, अमीनो अम्ल व वसा अम्ल में बदलती है!",
    "analogy_en": "A green paddy leaf in Bihar fields is the world’s cleanest **solar kitchen** — taking $CO_2$ from air, water from roots, and sunlight to cook glucose while releasing free oxygen! Our 9-metre alimentary canal is a precision factory breaking every bite of food into absorbable glucose, amino acids, and fatty acids!",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "मानव आहार नाल में भोजन के पाचन का क्रमिक मार्ग (एंजाइम सहित)",
      "title_en": "Step-by-Step Pathway of Human Digestion (With Key Enzymes)",
      "caption_hi": "पाचन मुख से शुरू होकर क्षुद्रांत्र (छोटी आँत) में पूर्ण होता है जहाँ दीर्घरोम (Villi) पोषक तत्व सोखते हैं।",
      "caption_en": "Digestion starts in the mouth and completes in the small intestine where villi absorb nutrients.",
      "direction": "LR",
      "steps": [
        {
          "id": "d1",
          "label_hi": "1. मुख (लार एमिलेज)",
          "label_en": "1. Mouth (Salivary Amylase)",
          "detail_hi": "स्टार्च (मंड) को शर्करा (माल्टोज) में बदलता है",
          "detail_en": "Breaks starch into simple sugar (maltose)",
          "accent": "indigo"
        },
        {
          "id": "d2",
          "label_hi": "2. आमाशय (HCl + पेप्सिन + श्लेष्मा)",
          "label_en": "2. Stomach (HCl + Pepsin + Mucus)",
          "detail_hi": "HCl रोगाणु मारे व अम्लीय माध्यम दे; पेप्सिन प्रोटीन पचाए",
          "detail_en": "HCl kills germs & activates pepsin for protein digestion",
          "accent": "amber"
        },
        {
          "id": "d3",
          "label_hi": "3. क्षुद्रांत्र (पित्त + अग्न्याशय रस)",
          "label_en": "3. Small Intestine (Bile + Pancreas)",
          "detail_hi": "पित्त वसा का पायसीकरण; ट्रिप्सिन (प्रोटीन) व लाइपेज (वसा)",
          "detail_en": "Bile emulsifies fats; trypsin (protein) & lipase (fat)",
          "accent": "emerald"
        },
        {
          "id": "d4",
          "label_hi": "4. दीर्घरोम (Villi) व बृहदांत्र",
          "label_en": "4. Villi & Large Intestine",
          "detail_hi": "दीर्घरोम अवशोषण सतह बढ़ाते हैं; बृहदांत्र अतिरिक्त जल सोखता है",
          "detail_en": "Villi maximise absorption; large intestine absorbs excess water",
          "accent": "slate"
        }
      ],
      "edges": [
        {
          "from": "d1",
          "to": "d2",
          "label_hi": "क्रमाकुंचन (ग्रसिका)",
          "label_en": "Peristalsis"
        },
        {
          "from": "d2",
          "to": "d3",
          "label_hi": "अवरोधिनी पेशी",
          "label_en": "Sphincter"
        },
        {
          "from": "d3",
          "to": "d4",
          "label_hi": "पूर्ण पाचन",
          "label_en": "Complete digestion"
        }
      ]
    },
    "concept_md_hi": "### प्रकाश संश्लेषण के 3 चरण (क्लोरोप्लास्ट में)\n$$6CO_2 + 12H_2O \\xrightarrow{\\text{Sunlight, Chlorophyll}} C_6H_{12}O_6 + 6O_2 + 6H_2O$$\n1. क्लोरोफिल द्वारा प्रकाश ऊर्जा का अवशोषण।\n2. प्रकाश ऊर्जा का रासायनिक ऊर्जा में रूपांतरण तथा **जल अणुओं का हाइड्रोजन व ऑक्सीजन में अपघटन**।\n3. $CO_2$ का कार्बोहाइड्रेट (ग्लूकोज) में अपचयन। (मरुद्भिद पौधे रात में $CO_2$ लेकर दिन में प्रकाश संश्लेषण करते हैं)।\n\n### अमीबा में पोषण (कूटपाद / Pseudopodia)\nअमीबा एककोशिकीय जीव है जो अस्थायी उँगली जैसे प्रवर्ध (**कूटपाद**) से भोजन को घेरकर **खाद्य रिक्तिका (Food Vacuole)** बनाता है और वहीं पाचन करता है।\n\n### पाचन तंत्र के 4 बोर्ड सुपर-तथ्य\n- **आमाशय में $HCl$ की भूमिका:** (1) भोजन को अम्लीय माध्यम देना ताकि **पेप्सिन** सक्रिय हो सके; (2) भोजन के साथ आए जीवाणुओं को नष्ट करना। (श्लेष्मा आमाशय की दीवार को $HCl$ से बचाती है)।\n- **पित्त रस (Bile — यकृत से स्रावित):** इसमें कोई पाचक एंजाइम नहीं होता, पर यह भोजन को **क्षारीय** बनाता है और बड़ी वसा गोलिकाओं को छोटी गोलिकाओं में तोड़ता है (**वसा का पायसीकरण / Emulsification**)।\n- **शाकाहारी जानवरों की क्षुद्रांत्र लंबी क्यों होती है?** क्योंकि घास के **सेलुलोज** को पचाने में अधिक समय लगता है (मांसाहारी की छोटी होती है)।",
    "concept_md_en": "### 3 Events of Photosynthesis (Inside Chloroplast)\n$$6CO_2 + 12H_2O \\xrightarrow{\\text{Sunlight, Chlorophyll}} C_6H_{12}O_6 + 6O_2 + 6H_2O$$\n1. Absorption of light energy by chlorophyll.\n2. Conversion of light energy to chemical energy and **splitting of water into $H_2$ and $O_2$**.\n3. Reduction of $CO_2$ to carbohydrates (glucose). (Desert plants take up $CO_2$ at night and process it during the day).\n\n### Nutrition in Amoeba (Pseudopodia)\nAmoeba engulfs food using temporary finger-like extensions (**pseudopodia**) forming a **food vacuole** where enzymes digest it.\n\n### 4 Super-Yield Digestion Facts\n- **Role of Stomach $HCl$:** (1) Creates acidic medium activating **pepsin**; (2) Kills harmful germs. (Mucus protects the stomach lining from $HCl$).\n- **Bile Juice (Secreted by Liver):** Contains no digestive enzyme, yet turns food **alkaline** and breaks large fat globules into tiny droplets (**emulsification of fats**).\n- **Why do herbivores have longer small intestines?** Because **cellulose** in grass takes longer to digest than meat in carnivores.",
    "exam_tip_hi": "पत्ती में क्लोरोफिल के केंद्र में **मैग्नीशियम ($Mg$)** परमाणु होता है और पौधों में गैस विनिमय व वाष्पोत्सर्जन **रंध्र (Stomata — द्वार कोशिकाओं द्वारा नियंत्रित)** से होता है!",
    "exam_tip_en": "Chlorophyll’s central metal atom is **Magnesium ($Mg$)**, and stomatal opening/closing is controlled by **guard cells**!",
    "glossary_terms": [
      {
        "term_hi": "दीर्घरोम (Villi)",
        "term_en": "Villi",
        "pronunciation_hi": "विलाई",
        "definition_hi": "क्षुद्रांत्र की भीतरी दीवार पर उँगली जैसे प्रवर्ध जो पचे भोजन के अवशोषण का सतही क्षेत्रफल बढ़ाते हैं।",
        "definition_en": "Finger-like projections on the inner wall of the small intestine increasing surface area for absorption."
      },
      {
        "term_hi": "रंध्र (Stomata)",
        "term_en": "Stomata",
        "pronunciation_hi": "स्टोमाटा",
        "definition_hi": "पत्तियों की सतह पर सूक्ष्म छिद्र जो द्वार कोशिकाओं द्वारा खुलते-बंद होते हैं (गैस विनिमय व वाष्पोत्सर्जन)।",
        "definition_en": "Microscopic leaf pores regulated by guard cells for gas exchange and transpiration."
      }
    ],
    "quick_check": {
      "q_hi": "पित्त रस (Bile) का स्राव किस अंग से होता है और इसका मुख्य कार्य क्या है?",
      "q_en": "Which organ secretes bile juice and what is its main function?",
      "answer_hi": "यकृत (Liver) से स्रावित (पित्ताशय में संचित); यह भोजन को क्षारीय बनाता है व वसा का पायसीकरण करता है।",
      "answer_en": "Secreted by the Liver (stored in gall bladder); makes food alkaline and emulsifies fats."
    }
  },
  {
    "id": "sci6-sec2-respiration",
    "order": 2,
    "heading_hi": "2. श्वसन के तीन पथ (ग्लूकोज विखंडन) और मानव श्वसन तंत्र",
    "heading_en": "2. Three Pathways of Glucose Breakdown & Human Respiratory System",
    "analogy_hi": "स्कूल के खेल मैदान में जब आप तेज़ 400 मीटर दौड़ते हैं, तो अचानक पैर की पिंडली में तेज़ **ऐंठन (Cramp)** क्यों होने लगती है? क्योंकि दौड़ते समय पेशियों को पर्याप्त ऑक्सीजन नहीं मिल पाती और ग्लूकोज आधा टूटकर **लैक्टिक अम्ल** बना देता है! वहीं आराम से साँस लेने पर माइटोकॉन्ड्रिया पूरा **38 ATP** ऊर्जा बनाता है।",
    "analogy_en": "Why do your calf muscles suddenly **cramp** during a 400m sprint on school sports day? Because muscles run short of oxygen, breaking pyruvate into **lactic acid**! Under normal breathing with ample oxygen, mitochondria unlock the full **38 ATP** energy!",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "ग्लूकोज (6-कार्बन) के विखंडन के तीन जैव-रासायनिक पथ (BSEB 5M फेवरिट)",
      "title_en": "Three Biochemical Pathways of Glucose Breakdown (BSEB 5M Favourite)",
      "caption_hi": "पहला चरण (ग्लूकोज → पायरुवेट) सभी जीवों के कोशिकाद्रव्य में समान होता है।",
      "caption_en": "Step 1 (Glucose → Pyruvate) occurs identically in the cytoplasm of all organisms.",
      "direction": "LR",
      "steps": [
        {
          "id": "r1",
          "label_hi": "ग्लूकोज (6C) → पायरुवेट (3C)",
          "label_en": "Glucose (6C) → Pyruvate (3C)",
          "detail_hi": "कोशिकाद्रव्य (Cytoplasm) में सभी जीवों में प्रथम चरण",
          "detail_en": "First step in Cytoplasm of every cell",
          "accent": "slate"
        },
        {
          "id": "r2",
          "label_hi": "O₂ अनुपस्थिति (यीस्ट / किण्वन)",
          "label_en": "Absence of O₂ (Yeast)",
          "detail_hi": "इथेनॉल (2C) + CO₂ + कम ऊर्जा (2 ATP)",
          "detail_en": "Ethanol (2C) + CO₂ + low energy (2 ATP)",
          "accent": "amber"
        },
        {
          "id": "r3",
          "label_hi": "O₂ का अभाव (मानव पेशी)",
          "label_en": "Lack of O₂ (Muscle Cell)",
          "detail_hi": "लैक्टिक अम्ल (3C) + ऊर्जा (मांसपेशियों में ऐंठन)",
          "detail_en": "Lactic acid (3C) + energy (causes muscle cramps)",
          "accent": "indigo"
        },
        {
          "id": "r4",
          "label_hi": "O₂ उपस्थिति (माइटोकॉन्ड्रिया)",
          "label_en": "Presence of O₂ (Mitochondria)",
          "detail_hi": "CO₂ + H₂O + अत्यधिक ऊर्जा (38 ATP)",
          "detail_en": "CO₂ + H₂O + huge energy (38 ATP)",
          "accent": "emerald"
        }
      ],
      "edges": [
        {
          "from": "r1",
          "to": "r2",
          "label_hi": "अवायवीय (यीस्ट)",
          "label_en": "Anaerobic (Yeast)"
        },
        {
          "from": "r1",
          "to": "r3",
          "label_hi": "O₂ की कमी",
          "label_en": "O₂ shortage"
        },
        {
          "from": "r1",
          "to": "r4",
          "label_hi": "वायवीय श्वसन",
          "label_en": "Aerobic"
        }
      ]
    },
    "concept_md_hi": "### मानव श्वसन तंत्र के प्रमुख अंग\n- **नासाद्वार $\\rightarrow$ ग्रसनी $\\rightarrow$ कंठ $\\rightarrow$ श्वासनली (Trachea):** श्वासनली में **उपास्थि के वलय (Rings of Cartilage)** होते हैं ताकि वायु न होने पर भी वायुमार्ग पिचके नहीं।\n- **कूपिका (Alveoli):** फेफड़ों के अंदर करोड़ों गुब्बारे जैसी सूक्ष्म थैलियाँ जो गैस विनिमय के लिए विशाल सतह क्षेत्र ($\\sim 80\\text{ m}^2$) प्रदान करती हैं।\n- **हीमोग्लोबिन (Haemoglobin):** लाल रक्त कणिकाओं (RBC) का श्वसन वर्णक जो $O_2$ के प्रति उच्च बंधुता रखता है और पूरे शरीर में ऑक्सीजन पहुँचाता है (जबकि $CO_2$ मुख्यतः रक्त प्लाज्मा में घुलकर जाती है)।\n- **जलीय जीव (मछली) की श्वसन दर स्थलीय जीवों से तेज क्यों होती है?** क्योंकि जल में घुली हुई ऑक्सीजन की मात्रा वायुमंडल की तुलना में बहुत कम होती है।\n- **ATP (एडिनोसिन ट्राइफॉस्फेट):** इसे कोशिका की **ऊर्जा मुद्रा (Energy Currency)** कहते हैं ($30.5\\text{ kJ/mol}$)।",
    "concept_md_en": "### Key Parts of the Human Respiratory System\n- **Nostrils $\\rightarrow$ Pharynx $\\rightarrow$ Larynx $\\rightarrow$ Trachea:** The trachea is supported by **rings of cartilage** ensuring the air passage never collapses.\n- **Alveoli:** Millions of balloon-like sacs inside the lungs providing a vast surface area ($\\sim 80\\text{ m}^2$) for diffusion of $O_2$ and $CO_2$.\n- **Haemoglobin:** Respiratory pigment inside RBCs with high affinity for $O_2$ (whereas $CO_2$ is transported mostly dissolved in blood plasma).\n- **Why do aquatic organisms (fish) breathe faster than terrestrial animals?** Because the concentration of dissolved oxygen in water is much lower than in air.\n- **ATP (Adenosine Triphosphate):** Known as the **energy currency** of the cell ($30.5\\text{ kJ/mol}$).",
    "exam_tip_hi": "BSEB का सबसे प्रसिद्ध अंतर: **वायवीय श्वसन** (O₂ की उपस्थिति, माइटोकॉन्ड्रिया, 38 ATP, CO₂ + H₂O) बनाम **अवायवीय श्वसन** (O₂ की अनुपस्थिति, कोशिकाद्रव्य, 2 ATP, इथेनॉल या लैक्टिक अम्ल)!",
    "exam_tip_en": "Classic BSEB contrast: **Aerobic** (O₂ present, mitochondria, 38 ATP, CO₂ + H₂O) vs **Anaerobic** (no O₂, cytoplasm, 2 ATP, ethanol or lactic acid)!",
    "glossary_terms": [
      {
        "term_hi": "कूपिका (Alveoli)",
        "term_en": "Alveoli",
        "pronunciation_hi": "एल्वियोलाई",
        "definition_hi": "फेफड़ों की गुब्बारे जैसी सूक्ष्म इकाइयाँ जहाँ रक्त और वायु के बीच O₂ व CO₂ का आदान-प्रदान होता है।",
        "definition_en": "Balloon-like air sacs in lungs where oxygen and carbon dioxide are exchanged with blood."
      },
      {
        "term_hi": "ATP (एडिनोसिन ट्राइफॉस्फेट)",
        "term_en": "ATP (Energy Currency)",
        "pronunciation_hi": "ए-टी-पी",
        "definition_hi": "श्वसन से प्राप्त ऊर्जा को संचित करने वाला अणु जिसे कोशिका की ऊर्जा मुद्रा कहते हैं।",
        "definition_en": "Energy-storing molecule produced during respiration, called the energy currency of the cell."
      }
    ],
    "quick_check": {
      "q_hi": "पायरुवेट के विखंडन से $CO_2$, जल तथा ऊर्जा किस कोशिकांग में उत्पन्न होती है?",
      "q_en": "Breakdown of pyruvate to give $CO_2$, water, and energy takes place in which cell organelle?",
      "answer_hi": "माइटोकॉन्ड्रिया (Mitochondria) में।",
      "answer_en": "Inside the Mitochondria."
    }
  },
  {
    "id": "sci6-sec3-heart-nephron",
    "order": 3,
    "heading_hi": "3. मानव हृदय (दोहरा परिसंचरण), जाइलम-फ्लोएम और वृक्काणु (नेफ्रॉन)",
    "heading_en": "3. Human Heart (Double Circulation), Xylem-Phloem & Nephron Excretion",
    "analogy_hi": "मानव हृदय को एक 4-कमरे वाला डबल पानी-पंप समझें जिसके बीच में पक्की दीवार (**विभाजिका / Septum**) है ताकि शुद्ध ऑक्सीजन-युक्त रक्त (बायाँ भाग) और अशुद्ध $CO_2$-युक्त रक्त (दायाँ भाग) कभी आपस में न मिलें! वहीं हमारे दोनों वृक्क (Kidney) में मौजूद 20 लाख **नेफ्रॉन** सूक्ष्म चाय-छलनी की तरह रक्त से यूरिया छानकर बाहर निकालते हैं।",
    "analogy_en": "Picture the human heart as a 4-room double pump separated down the middle by a sturdy wall (**Septum**) so oxygen-rich blood (left side) never mixes with $CO_2$-rich blood (right side)! Meanwhile, 2 million microscopic **nephrons** inside our kidneys act like smart sieves filtering urea out of blood while reabsorbing useful glucose and water.",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "मानव 4-कोष्ठीय हृदय एवं दोहरा परिसंचरण (Double Circulation)",
      "title_en": "Human 4-Chambered Heart & Double Circulation",
      "caption_hi": "दायाँ भाग अशुद्ध (CO₂-युक्त) रक्त फेफड़ों को भेजता है; बायाँ भाग शुद्ध (O₂-युक्त) रक्त महाधमनी द्वारा पूरे शरीर में पंप करता है।",
      "caption_en": "Right side pumps deoxygenated blood to lungs; left side pumps oxygenated blood via Aorta to the entire body.",
      "viewBox": "0 0 640 300",
      "elements": [
        {
          "kind": "rect",
          "x": 240,
          "y": 15,
          "width": 160,
          "height": 42,
          "rx": 14,
          "fill": "#E0F2FE",
          "stroke": "#0284C7",
          "strokeWidth": 2
        },
        {
          "kind": "rect",
          "x": 180,
          "y": 88,
          "width": 136,
          "height": 64,
          "rx": 10,
          "fill": "#DBEAFE",
          "stroke": "#1D4ED8",
          "strokeWidth": 2.5
        },
        {
          "kind": "rect",
          "x": 324,
          "y": 88,
          "width": 136,
          "height": 64,
          "rx": 10,
          "fill": "#FEE2E2",
          "stroke": "#DC2626",
          "strokeWidth": 2.5
        },
        {
          "kind": "rect",
          "x": 180,
          "y": 160,
          "width": 136,
          "height": 68,
          "rx": 10,
          "fill": "#93C5FD",
          "stroke": "#1E3A8A",
          "strokeWidth": 2.5
        },
        {
          "kind": "rect",
          "x": 324,
          "y": 160,
          "width": 136,
          "height": 68,
          "rx": 10,
          "fill": "#FCA5A5",
          "stroke": "#991B1B",
          "strokeWidth": 2.5
        },
        {
          "kind": "line",
          "x1": 320,
          "y1": 84,
          "x2": 320,
          "y2": 232,
          "stroke": "#334155",
          "strokeWidth": 5
        },
        {
          "kind": "rect",
          "x": 240,
          "y": 250,
          "width": 160,
          "height": 38,
          "rx": 12,
          "fill": "#FEF3C7",
          "stroke": "#D97706",
          "strokeWidth": 2
        },
        {
          "kind": "arrow",
          "x1": 248,
          "y1": 152,
          "x2": 248,
          "y2": 166,
          "stroke": "#1E3A8A",
          "strokeWidth": 2.5
        },
        {
          "kind": "arrow",
          "x1": 392,
          "y1": 152,
          "x2": 392,
          "y2": 166,
          "stroke": "#991B1B",
          "strokeWidth": 2.5
        },
        {
          "kind": "arrow",
          "x1": 180,
          "y1": 194,
          "x2": 240,
          "y2": 38,
          "stroke": "#1D4ED8",
          "strokeWidth": 2.5
        },
        {
          "kind": "arrow",
          "x1": 400,
          "y1": 38,
          "x2": 460,
          "y2": 112,
          "stroke": "#DC2626",
          "strokeWidth": 2.5
        },
        {
          "kind": "arrow",
          "x1": 460,
          "y1": 194,
          "x2": 400,
          "y2": 266,
          "stroke": "#991B1B",
          "strokeWidth": 2.5
        },
        {
          "kind": "arrow",
          "x1": 240,
          "y1": 266,
          "x2": 180,
          "y2": 112,
          "stroke": "#1E3A8A",
          "strokeWidth": 2.5
        },
        {
          "kind": "label",
          "x": 320,
          "y": 40,
          "text_hi": "फेफड़े (Lungs — O₂ विनिमय)",
          "text_en": "Lungs (O₂ Exchange)",
          "fill": "#0369A1",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 248,
          "y": 124,
          "text_hi": "दायाँ अलिंद (RA)",
          "text_en": "Right Atrium",
          "fill": "#1E3A8A",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 392,
          "y": 124,
          "text_hi": "बायाँ अलिंद (LA)",
          "text_en": "Left Atrium",
          "fill": "#991B1B",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 248,
          "y": 198,
          "text_hi": "दायाँ निलय (RV)",
          "text_en": "Right Ventricle",
          "fill": "#1E3A8A",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 392,
          "y": 198,
          "text_hi": "बायाँ निलय (LV)",
          "text_en": "Left Ventricle",
          "fill": "#991B1B",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 320,
          "y": 273,
          "text_hi": "शरीर के अंग (Body Organs)",
          "text_en": "Body Organs",
          "fill": "#92400E",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 88,
          "y": 120,
          "text_hi": "फुफ्फुस धमनी",
          "text_en": "Pulmonary Artery",
          "fill": "#1D4ED8",
          "fontSize": 11,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 552,
          "y": 120,
          "text_hi": "फुफ्फुस शिरा",
          "text_en": "Pulmonary Vein",
          "fill": "#DC2626",
          "fontSize": 11,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 545,
          "y": 230,
          "text_hi": "महाधमनी (Aorta)",
          "text_en": "Aorta (O₂ Blood)",
          "fill": "#991B1B",
          "fontSize": 11,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 92,
          "y": 230,
          "text_hi": "महाशिरा (Vena Cava)",
          "text_en": "Vena Cava (CO₂)",
          "fill": "#1E3A8A",
          "fontSize": 11,
          "anchor": "middle",
          "bold": true
        }
      ]
    },
    "concept_md_hi": "### दोहरा परिसंचरण (Double Circulation) एवं रक्त दाब\nस्तनधारियों व पक्षियों में एक पूर्ण चक्र के दौरान रक्त हृदय से **दो बार** गुजरता है (फुफ्फुसीय + दैहिक परिसंचरण)। इससे ऑक्सीजनित व विऑक्सीजनित रक्त अलग रहता है और शरीर के नियत ताप के लिए उच्च ऊर्जा मिलती है!\n- **सामान्य रक्त दाब (Blood Pressure):** **$120 / 80\\text{ mmHg}$** (120 प्रकुंचन/Systolic, 80 अनुशिथिलन/Diastolic); इसे **स्फिग्मोमैनोमीटर** से मापते हैं।\n- **धमनी (Artery) बनाम शिरा (Vein):** धमनी हृदय से रक्त दूर ले जाती है (मोटी लचीली दीवार, उच्च दाब); शिरा हृदय की ओर लाती है (पतली दीवार, विपरीत प्रवाह रोकने हेतु **कपाट/Valves**)।\n- **प्लेटलेट्स (बिंबाणु):** चोट लगने पर **रक्त का थक्का** जमाकर रक्तस्राव रोकते हैं।\n\n### पादपों में वहन: जाइलम बनाम फ्लोएम (BSEB 2M पक्का)\n- **जाइलम (Xylem):** जड़ से पत्तियों तक **जल व खनिज** का एकदिशीय (केवल ऊपर) वहन — **वाष्पोत्सर्जन कर्षण** व जड़ दाब द्वारा (बिना ऊर्जा)।\n- **फ्लोएम (Phloem):** पत्तियों से बने **भोजन** का पौधे के सभी भागों (ऊपर व नीचे दोनों दिशाओं) में **स्थानांतरण (Translocation)** — ATP ऊर्जा के उपयोग से।\n\n### मानव उत्सर्जन तंत्र व वृक्काणु (नेफ्रॉन)\nमानव में एक जोड़ी वृक्क (Kidney), मूत्रवाहिनी, मूत्राशय व मूत्रमार्ग होते हैं। प्रत्येक वृक्क में लाखों **वृक्काणु (Nephron)** होते हैं:\n1. **बोमन संपुट व केशिकागुच्छ (Glomerulus):** उच्च दाब से रक्त छनता है।\n2. **नलिकाकार भाग:** उपयोगी **ग्लूकोज, अमीनो अम्ल, लवण व जल का चयनात्मक पुनरवशोषण** होता है और शेष यूरिया-युक्त मूत्र संग्राहक वाहिनी में जाता है।",
    "concept_md_en": "### Double Circulation & Blood Pressure\nIn mammals and birds, blood passes through the heart **twice** per complete cycle (pulmonary + systemic circulation). Separating oxygenated and deoxygenated blood ensures high energy supply for maintaining constant body temperature!\n- **Normal Blood Pressure:** **$120 / 80\\text{ mmHg}$** (120 Systolic / 80 Diastolic), measured by a **Sphygmomanometer**.\n- **Artery vs Vein:** Arteries carry blood away from the heart (thick elastic walls, high pressure); veins return blood to the heart (thinner walls, **valves** preventing backflow).\n- **Platelets:** Clot blood at injury sites to stop bleeding.\n\n### Plant Transport: Xylem vs Phloem (Guaranteed BSEB 2M)\n- **Xylem:** Unidirectional upward transport of **water and minerals** via **transpiration pull** and root pressure (no ATP).\n- **Phloem:** Bidirectional **translocation of food** (sucrose) from leaves to all organs using ATP energy.\n\n### Human Excretory System & Nephron\nEach kidney contains millions of **nephrons** (structural and functional units of excretion):\n1. **Bowman’s Capsule & Glomerulus:** Ultrafiltration of blood under pressure.\n2. **Tubular Part:** **Selective reabsorption** of useful glucose, amino acids, salts, and water; remaining urea-rich urine passes to collecting duct.",
    "exam_tip_hi": "ध्यान दें: **मछली** का हृदय केवल **2-कोष्ठीय** (एकल परिसंचरण), **मेंढक/सरीसृप** का **3-कोष्ठीय**, और **मनुष्य/पक्षी** का **4-कोष्ठीय** होता है — हर साल OMR में पूछा जाता है!",
    "exam_tip_en": "Heart chamber OMR shortcut: **Fish = 2 chambers**, **Amphibians/Reptiles = 3 chambers**, **Humans/Birds = 4 chambers**!",
    "glossary_terms": [
      {
        "term_hi": "वृक्काणु (Nephron)",
        "term_en": "Nephron",
        "pronunciation_hi": "नेफ्रॉन",
        "definition_hi": "वृक्क की सूक्ष्म संरचनात्मक एवं क्रियात्मक इकाई जो रक्त को छानकर मूत्र निर्माण करती है।",
        "definition_en": "Microscopic structural and functional filtration unit of the kidney."
      },
      {
        "term_hi": "वाष्पोत्सर्जन (Transpiration)",
        "term_en": "Transpiration",
        "pronunciation_hi": "ट्रांसपिरेशन",
        "definition_hi": "पौधे के वायवीय भागों (रंध्रों) से जल का वाष्प के रूप में ह्रास, जो जल को ऊपर खींचने का बल देता है।",
        "definition_en": "Loss of water vapour from aerial plant parts (stomata), generating upward suction pull."
      }
    ],
    "quick_check": {
      "q_hi": "एक स्वस्थ वयस्क मनुष्य का सामान्य रक्त दाब कितना होता है और इसे किस यंत्र से मापते हैं?",
      "q_en": "What is normal human blood pressure and which instrument measures it?",
      "answer_hi": "120 / 80 mmHg; इसे स्फिग्मोमैनोमीटर (Sphygmomanometer) से मापते हैं।",
      "answer_en": "120 / 80 mmHg; measured using a Sphygmomanometer."
    }
  },
  {
    "id": "sci6-sec4-formula-card",
    "order": 4,
    "heading_hi": "4. अध्याय 6 के संपूर्ण जैव-रासायनिक समीकरण एवं मानक आँकड़े कार्ड",
    "heading_en": "4. Complete Biochemical Equations & Standard Vital Values Card",
    "analogy_hi": "जीवविज्ञान के इस सबसे बड़े अध्याय (9 अंक) के सभी मुख्य समीकरण और आँकड़े एक ही कार्ड में — बोर्ड परीक्षा से पहले 1 मिनट में पक्का दोहराव!",
    "analogy_en": "All core biochemical equations and physiological values of Biology’s biggest 9-mark chapter on one single card!",
    "visual_diagram": {
      "type": "FORMULA_CARD",
      "title_hi": "अध्याय 6 के 5 अनिवार्य जैव-रासायनिक समीकरण व मान",
      "title_en": "5 Essential Biochemical Equations & Values of Chapter 6",
      "formulas": [
        {
          "latex": "6CO_2 + 12H_2O \\xrightarrow{\\text{Sunlight, Chlorophyll}} C_6H_{12}O_6 + 6O_2 + 6H_2O",
          "meaning_hi": "प्रकाश संश्लेषण का संतुलित समीकरण",
          "meaning_en": "Balanced equation of Photosynthesis"
        },
        {
          "latex": "C_6H_{12}O_6 + 6O_2 \\xrightarrow{\\text{Mitochondria}} 6CO_2 + 6H_2O + 38\\text{ ATP}",
          "meaning_hi": "वायवीय श्वसन (अधिकतम ऊर्जा)",
          "meaning_en": "Aerobic Respiration (maximum energy)"
        },
        {
          "latex": "C_6H_{12}O_6 \\xrightarrow{\\text{Yeast (No } O_2)} 2C_2H_5OH + 2CO_2 + 2\\text{ ATP}",
          "meaning_hi": "यीस्ट में अवायवीय श्वसन (किण्वन)",
          "meaning_en": "Anaerobic Respiration in Yeast (Fermentation)"
        },
        {
          "latex": "C_6H_{12}O_6 \\xrightarrow{\\text{Muscle (Lack of } O_2)} 2C_3H_6O_3 + \\text{Energy}",
          "meaning_hi": "पेशी में लैक्टिक अम्ल निर्माण (ऐंठन का कारण)",
          "meaning_en": "Lactic acid formation in muscles (causes cramps)"
        },
        {
          "latex": "\\text{Normal BP} = \\frac{120\\text{ (Systolic)}}{80\\text{ (Diastolic)}}\\text{ mmHg}",
          "meaning_hi": "सामान्य मानव रक्त दाब (स्फिग्मोमैनोमीटर द्वारा)",
          "meaning_en": "Normal human blood pressure (Sphygmomanometer)",
          "unit": "mmHg"
        }
      ]
    },
    "concept_md_hi": "### चार अनिवार्य तुलना-सारणी (एक पंक्ति में याद करें)\n- **जाइलम बनाम फ्लोएम:** जाइलम = जल/खनिज (एकदिशीय, मृत कोशिकाएँ); फ्लोएम = भोजन (द्विदिशीय, जीवित चालनी नलिकाएँ)।\n- **धमनी बनाम शिरा:** धमनी = शुद्ध रक्त (अपवाद: फुफ्फुस धमनी); शिरा = अशुद्ध रक्त (अपवाद: फुफ्फुस शिरा)।\n- **रक्त बनाम लसीका (Lymph):** रक्त लाल (RBC युक्त); लसीका रंगहीन (RBC रहित, कम प्रोटीन, पची वसा का वहन)।",
    "concept_md_en": "### Rapid 1-Line Contrasts\n- **Xylem vs Phloem:** Xylem = water/minerals (unidirectional); Phloem = food (bidirectional, uses ATP).\n- **Artery vs Vein:** Arteries carry $O_2$ blood (exception: Pulmonary artery); Veins carry $CO_2$ blood (exception: Pulmonary vein).\n- **Blood vs Lymph:** Blood is red (has RBCs); Lymph is colourless (no RBCs, carries absorbed fats from intestine).",
    "exam_tip_hi": "ध्यान दें: **फुफ्फुस धमनी** एकमात्र धमनी है जो अशुद्ध रक्त ले जाती है, और **फुफ्फुस शिरा** एकमात्र शिरा है जो शुद्ध रक्त फेफड़ों से बाएँ अलिंद में लाती है!",
    "exam_tip_en": "Remember the classic exception: **Pulmonary artery** carries deoxygenated blood, while **Pulmonary vein** carries oxygenated blood!",
    "glossary_terms": [
      {
        "term_hi": "अपोहन (Haemodialysis)",
        "term_en": "Dialysis (Artificial Kidney)",
        "pronunciation_hi": "डायलिसिस",
        "definition_hi": "वृक्क खराब होने पर कृत्रिम वृक्क मशीन द्वारा रक्त से नाइट्रोजनी अपशिष्ट (यूरिया) छानने की विधि।",
        "definition_en": "Filtering nitrogenous wastes (urea) from blood using an artificial kidney machine during kidney failure."
      },
      {
        "term_hi": "लसीका (Lymph)",
        "term_en": "Lymph (Tissue Fluid)",
        "pronunciation_hi": "लिम्फ",
        "definition_hi": "रंगहीन ऊतक द्रव जिसमें RBC नहीं होते; यह आंत्र से पची हुई वसा का वहन करता है।",
        "definition_en": "Colourless tissue fluid lacking RBCs that transports digested and absorbed fats from the intestine."
      }
    ],
    "quick_check": {
      "q_hi": "मनुष्य में कौन-सी शिरा शुद्ध (ऑक्सीजनित) रक्त का वहन करती है?",
      "q_en": "Which vein in humans carries oxygenated blood?",
      "answer_hi": "फुफ्फुस शिरा (Pulmonary Vein — फेफड़ों से बाएँ अलिंद तक)।",
      "answer_en": "Pulmonary Vein (from lungs to left atrium)."
    }
  },
  {
    "id": "sci6-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (NCERT/SCERT बिहार) के संपूर्ण अभ्यास प्रश्नोत्तर एवं रासायनिक समीकरण",
    "heading_en": "5. Complete NCERT/SCERT Bihar Textbook Exercises & Solutions",
    "analogy_hi": "NCERT अध्याय 6 के सभी 13 अभ्यास प्रश्न — स्वपोषी-विषमपोषी अंतर, अम्ल की भूमिका, पाचक एंजाइम, दोहरा परिसंचरण, जाइलम-फ्लोएम और कूपिका बनाम वृक्काणु — सीधे बिहार बोर्ड के 2M व 5M प्रश्नों में आते हैं!",
    "analogy_en": "All 13 NCERT Ch 6 back exercises — autotrophic vs heterotrophic, role of HCl, digestive enzymes, double circulation, xylem vs phloem, and alveoli vs nephron — appear straight in BSEB 2M and 5M papers!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "NCERT/SCERT अध्याय 6 — प्रमुख अभ्यास प्रश्नोत्तर समाधान",
      "title_en": "NCERT/SCERT Ch 6 — Key Textbook Exercise Solutions",
      "headers_hi": [
        "NCERT प्रश्न",
        "सटीक वैज्ञानिक उत्तर",
        "प्रमुख अंग / बिंदु"
      ],
      "headers_en": [
        "NCERT Question",
        "Accurate Scientific Answer",
        "Key Organ / Point"
      ],
      "rows": [
        {
          "cells_hi": [
            "Q1 मनुष्य में वृक्क एक तंत्र का भाग है जो संबंधित है:",
            "उत्सर्जन (Excretion) से — यूरिया व अतिरिक्त जल छानना।",
            "क्रियात्मक इकाई = वृक्काणु (Nephron)"
          ],
          "cells_en": [
            "Q1 Kidneys in humans are part of the system for:",
            "Excretion — filtering urea and excess water.",
            "Functional unit = Nephron"
          ]
        },
        {
          "cells_hi": [
            "Q2 पादप में जाइलम उत्तरदायी है:",
            "जल के वहन (Transport of water & minerals) के लिए।",
            "फ्लोएम = भोजन का वहन"
          ],
          "cells_en": [
            "Q2 Xylem in plants is responsible for:",
            "Transport of water and dissolved minerals.",
            "Phloem = transport of food"
          ]
        },
        {
          "cells_hi": [
            "Q7 हमारे शरीर में वसा का पाचन कहाँ और कैसे होता है?",
            "क्षुद्रांत्र में: पित्त वसा का पायसीकरण करता है और लाइपेज वसा अम्ल व ग्लिसरॉल में तोड़ता है।",
            "पित्त (यकृत) + लाइपेज (अग्न्याशय)"
          ],
          "cells_en": [
            "Q7 How and where are fats digested in our body?",
            "Small intestine: bile emulsifies fat globules; lipase breaks them into fatty acids & glycerol.",
            "Bile (Liver) + Lipase (Pancreas)"
          ]
        },
        {
          "cells_hi": [
            "Q10 हमारे शरीर में हीमोग्लोबिन की कमी के क्या परिणाम हो सकते हैं?",
            "ऑक्सीजन वहन कम होने से एनीमिया (रक्तहीनता), थकान, चक्कर और साँस फूलना होता है।",
            "RBC में हीमोग्लोबिन = O₂ वाहक"
          ],
          "cells_en": [
            "Q10 Consequences of haemoglobin deficiency in our body?",
            "Reduced O₂ transport causes anaemia, fatigue, dizziness, and breathlessness.",
            "Haemoglobin in RBC carries O₂"
          ]
        },
        {
          "cells_hi": [
            "Q13 कूपिका (Alveoli) तथा वृक्काणु (Nephron) की तुलना करें।",
            "दोनों पतली दीवार व घने केशिका जाल वाले सूक्ष्म निस्यंदक हैं; कूपिका गैस व वृक्काणु मूत्र छानते हैं।",
            "फेफड़ा = कूपिका; वृक्क = वृक्काणु"
          ],
          "cells_en": [
            "Q13 Compare Alveoli and Nephrons in structure and function.",
            "Both are thin-walled with dense capillary networks; alveoli exchange gases, nephrons filter urine.",
            "Lung = Alveoli; Kidney = Nephron"
          ]
        }
      ]
    },
    "concept_md_hi": "### NCERT प्रश्न 5, 6, 8, 9 व 11 के मुख्य बिंदु\n- **प्रश्न 5 (स्वपोषी पोषण के लिए आवश्यक परिस्थितियाँ):** सूर्य का प्रकाश, क्लोरोफिल, कार्बन डाइऑक्साइड ($CO_2$) तथा जल ($H_2O$); उपोत्पाद = ऑक्सीजन ($O_2$) व जल।\n- **प्रश्न 8 (भोजन के पाचन में लार की भूमिका):** लार भोजन को गीला व चिकना बनाती है और इसमें मौजूद **लार एमिलेज** एंजाइम जटिल स्टार्च (मंड) को सरल शर्करा (माल्टोज) में बदलता है।\n- **प्रश्न 9 (दोहरा परिसंचरण क्यों आवश्यक है?):** पक्षियों व स्तनधारियों को अपने शरीर का ताप स्थिर रखने हेतु अधिक ऊर्जा चाहिए; दोहरा परिसंचरण शुद्ध व अशुद्ध रक्त को अलग रखकर उच्च दक्षता से $O_2$ पहुँचाता है।",
    "concept_md_en": "### Key Points for NCERT Q5, Q6, Q8, Q9 & Q11\n- **Q5 (Conditions for autotrophic nutrition):** Sunlight, chlorophyll, $CO_2$, and $H_2O$; by-products are $O_2$ and water.\n- **Q8 (Role of saliva):** Moistens food for swallowing and **salivary amylase** converts complex starch into simple sugar.\n- **Q9 (Why double circulation is necessary):** Warm-blooded birds and mammals need high energy to maintain constant body temperature; keeping oxygenated and deoxygenated blood separate maximises $O_2$ delivery.",
    "exam_tip_hi": "5-अंक के लिए **मानव पाचन तंत्र**, **मानव हृदय** या **वृक्काणु (नेफ्रॉन)** — इन तीन में से एक नामांकित चित्र लगभग हर साल बिहार बोर्ड के जीवविज्ञान खंड में आता है!",
    "exam_tip_en": "For 5 marks, one labelled diagram from **Human Digestive System**, **Human Heart**, or **Nephron** appears almost every single year in BSEB Biology!",
    "glossary_terms": [
      {
        "term_hi": "पायसीकरण (Emulsification)",
        "term_en": "Emulsification of Fats",
        "pronunciation_hi": "इमल्सीफिकेशन",
        "definition_hi": "पित्त लवणों द्वारा बड़ी वसा गोलिकाओं को सूक्ष्म गोलिकाओं में तोड़ना ताकि लाइपेज तेजी से क्रिया करे।",
        "definition_en": "Breaking large fat globules into tiny droplets by bile salts to boost lipase enzyme efficiency."
      },
      {
        "term_hi": "दोहरा परिसंचरण (Double Circulation)",
        "term_en": "Double Circulation",
        "pronunciation_hi": "डबल सर्कुलेशन",
        "definition_hi": "एक पूर्ण परिसंचरण चक्र में रक्त का मानव हृदय से दो बार गुजरना (फुफ्फुसीय + दैहिक)।",
        "definition_en": "Passage of blood through the heart twice during one complete cycle of the body."
      }
    ],
    "quick_check": {
      "q_hi": "पाचन तंत्र में भोजन का पूर्ण पाचन किस अंग में होता है?",
      "q_en": "In which organ of the alimentary canal is digestion of food completed?",
      "answer_hi": "क्षुद्रांत्र (छोटी आँत / Small Intestine) में।",
      "answer_en": "Inside the Small Intestine."
    }
  },
  {
    "id": "sci6-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड विगत वर्षों के प्रश्न (BSEB PYQ 2018–2025 मास्टर बैंक)",
    "heading_en": "6. Bihar Board Previous Years Questions (BSEB PYQ 2018–2025 Master Bank)",
    "analogy_hi": "जैव प्रक्रम से बिहार बोर्ड में पूरे **9 अंक** आते हैं — 4–5 OMR MCQ + 1 लघु (2M) + 1 दीर्घ (5M चित्र सहित)! इस तालिका के सभी PYQ रटकर समझ लें।",
    "analogy_en": "Life Processes commands **9 full marks** in BSEB — 4–5 OMR MCQs + 1 Short (2M) + 1 Long (5M diagram)! Master every PYQ below.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB कक्षा 10 विज्ञान अध्याय 6 — विगत वर्षों के प्रश्न (2018–2025)",
      "title_en": "BSEB Class 10 Science Ch 6 — Previous Year Questions (2018–2025)",
      "headers_hi": [
        "वर्ष व अंक",
        "पूछा गया प्रश्न",
        "सटीक बोर्ड उत्तर कुंजी"
      ],
      "headers_en": [
        "Year & Marks",
        "Asked Question",
        "Exact Board Answer Key"
      ],
      "rows": [
        {
          "cells_hi": [
            "BSEB 2025 (1M)",
            "पौधों में भोजन का स्थानांतरण किस ऊतक द्वारा होता है?",
            "फ्लोएम (Phloem) द्वारा [जल = जाइलम]"
          ],
          "cells_en": [
            "BSEB 2025 (1M)",
            "Which tissue transports food in plants?",
            "Phloem [Water = Xylem]"
          ]
        },
        {
          "cells_hi": [
            "BSEB 2024 (1M)",
            "मनुष्य के हृदय में कितने कोष्ठ (वेश्म) होते हैं?",
            "4 कोष्ठ (2 अलिंद + 2 निलय)"
          ],
          "cells_en": [
            "BSEB 2024 (1M)",
            "How many chambers are in the human heart?",
            "4 chambers (2 atria + 2 ventricles)"
          ]
        },
        {
          "cells_hi": [
            "BSEB 2024 (1M)",
            "स्वपोषी पोषण के लिए क्या आवश्यक है?",
            "CO₂, जल, क्लोरोफिल और सूर्य का प्रकाश (इनमें से सभी)"
          ],
          "cells_en": [
            "BSEB 2024 (1M)",
            "What is essential for autotrophic nutrition?",
            "CO₂, water, chlorophyll, and sunlight (All of these)"
          ]
        },
        {
          "cells_hi": [
            "BSEB 2023 (1M)",
            "क्लोरोफिल वर्णक का रंग और केंद्रीय धातु कौन-सी है?",
            "हरा रंग; केंद्रीय धातु = मैग्नीशियम (Mg)"
          ],
          "cells_en": [
            "BSEB 2023 (1M)",
            "Colour and central metal atom of Chlorophyll?",
            "Green colour; central metal = Magnesium (Mg)"
          ]
        },
        {
          "cells_hi": [
            "BSEB 2022 (1M)",
            "वृक्क की संरचनात्मक एवं क्रियात्मक इकाई को क्या कहते हैं?",
            "वृक्काणु (Nephron)"
          ],
          "cells_en": [
            "BSEB 2022 (1M)",
            "Structural and functional unit of kidney is called:",
            "Nephron"
          ]
        },
        {
          "cells_hi": [
            "BSEB 2021 (1M)",
            "रक्त का थक्का बनाने में कौन सहायक होता है?",
            "प्लेटलेट्स (रक्त बिंबाणु)"
          ],
          "cells_en": [
            "BSEB 2021 (1M)",
            "Which blood component helps in blood clotting?",
            "Platelets"
          ]
        },
        {
          "cells_hi": [
            "BSEB 2020 (2M)",
            "वायवीय तथा अवायवीय श्वसन में दो प्रमुख अंतर लिखें।",
            "O₂ उपस्थिति/अनुपस्थिति, माइटोकॉन्ड्रिया/कोशिकाद्रव्य, 38 बनाम 2 ATP"
          ],
          "cells_en": [
            "BSEB 2020 (2M)",
            "Write two key differences between aerobic and anaerobic respiration.",
            "O₂ presence/absence, mitochondria/cytoplasm, 38 vs 2 ATP"
          ]
        },
        {
          "cells_hi": [
            "BSEB 2019 (5M)",
            "वृक्काणु (नेफ्रॉन) की संरचना तथा मूत्र निर्माण की क्रियाविधि का स्वच्छ नामांकित चित्र सहित वर्णन करें।",
            "बोमन संपुट, ग्लोमेरुलस, नलिका व संग्राहक वाहिनी + निस्यंदन व पुनरवशोषण"
          ],
          "cells_en": [
            "BSEB 2019 (5M)",
            "Describe Nephron structure & urine formation with a clean labelled diagram.",
            "Bowman capsule, glomerulus, tubule, collecting duct + filtration & reabsorption"
          ]
        }
      ]
    },
    "concept_md_hi": "### 2026 बोर्ड परीक्षा संभावित हाई-यील्ड प्रश्न\n1. **1M OMR:** कूटपाद (अमीबा), रंध्र (द्वार कोशिका), 120/80 mmHg, पित्त रस (यकृत), पायरुवेट विखंडन (माइटोकॉन्ड्रिया), फ्लोएम/जाइलम, प्लेटलेट्स।\n2. **2M लघु:** धमनी व शिरा में अंतर; जाइलम व फ्लोएम में अंतर; आमाशय में HCl की भूमिका; पित्त रस का कार्य।\n3. **5M दीर्घ:** (i) मानव हृदय की आंतरिक संरचना व दोहरा परिसंचरण; या (ii) वृक्काणु (नेफ्रॉन) की संरचना व कार्यविधि; या (iii) मानव पाचन तंत्र का नामांकित चित्र वर्णन।",
    "concept_md_en": "### High-Yield Predicted Questions for 2026\n1. **1M OMR:** Pseudopodia (Amoeba), Stomata (guard cells), 120/80 mmHg, Bile (Liver), Pyruvate (Mitochondria), Phloem/Xylem, Platelets.\n2. **2M Short:** Artery vs Vein; Xylem vs Phloem; Role of HCl; Function of Bile.\n3. **5M Long:** (i) Human heart & double circulation; or (ii) Nephron structure & urine formation; or (iii) Human digestive system.",
    "exam_tip_hi": "5-अंक जीवविज्ञान प्रश्नों में स्वच्छ पेंसिल चित्र बनाकर कम-से-कम 6 स्पष्ट नामांकन तीर (एक ही सीध में) लगाने पर परीक्षक पूरे 5/5 अंक देते हैं!",
    "exam_tip_en": "In 5-mark Biology answers, a neat diagram with at least 6 aligned labels reliably earns a full 5/5 score!",
    "glossary_terms": [
      {
        "term_hi": "कूटपाद (Pseudopodia)",
        "term_en": "Pseudopodia",
        "pronunciation_hi": "स्यूडोपोडिया",
        "definition_hi": "अमीबा के अस्थायी प्रवर्ध जिनसे वह गति करता है तथा भोजन पकड़ता है।",
        "definition_en": "Temporary cytoplasmic extensions of Amoeba used for movement and engulfing food."
      },
      {
        "term_hi": "हीमोग्लोबिन (Haemoglobin)",
        "term_en": "Haemoglobin",
        "pronunciation_hi": "हीमोग्लोबिन",
        "definition_hi": "लाल रक्त कोशिकाओं में स्थित लौह-युक्त लाल श्वसन वर्णक जो ऑक्सीजन का वहन करता है।",
        "definition_en": "Iron-containing red respiratory pigment in RBCs that binds and transports oxygen."
      }
    ],
    "quick_check": {
      "q_hi": "अमीबा अपना भोजन किस संरचना की सहायता से ग्रहण करता है?",
      "q_en": "With the help of which structure does Amoeba capture its food?",
      "answer_hi": "कूटपाद (Pseudopodia) की सहायता से।",
      "answer_en": "With the help of Pseudopodia."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [
    {
      "latex": "6CO_2 + 12H_2O \\xrightarrow{\\text{Sunlight, Chlorophyll}} C_6H_{12}O_6 + 6O_2 + 6H_2O",
      "label_hi": "प्रकाश संश्लेषण समीकरण",
      "label_en": "Photosynthesis Equation"
    },
    {
      "latex": "C_6H_{12}O_6 + 6O_2 \\rightarrow 6CO_2 + 6H_2O + 38\\text{ ATP}",
      "label_hi": "वायवीय श्वसन समीकरण",
      "label_en": "Aerobic Respiration Equation"
    },
    {
      "latex": "\\text{Normal BP} = 120 / 80\\text{ mmHg}",
      "label_hi": "सामान्य रक्त दाब",
      "label_en": "Normal Human Blood Pressure"
    }
  ],
  "key_dates_or_facts": [
    {
      "tag": "4 Chambers",
      "fact_hi": "मानव व पक्षी में 4, मेंढक में 3, तथा मछली में 2 हृदय कोष्ठ होते हैं।",
      "fact_en": "Humans/birds have 4, amphibians 3, and fish 2 heart chambers."
    },
    {
      "tag": "Mg in Chlorophyll",
      "fact_hi": "क्लोरोफिल में मैग्नीशियम (Mg) तथा हीमोग्लोबिन में लोहा (Fe) होता है।",
      "fact_en": "Chlorophyll contains Magnesium (Mg); Haemoglobin contains Iron (Fe)."
    },
    {
      "tag": "Nephron",
      "fact_hi": "वृक्क की क्रियात्मक इकाई वृक्काणु (नेफ्रॉन) और फेफड़ों की कूपिका (Alveoli) है।",
      "fact_en": "Functional unit of kidney is Nephron; gas exchange unit of lungs is Alveoli."
    },
    {
      "tag": "Xylem/Phloem",
      "fact_hi": "जाइलम = जल वहन (ऊपर की ओर); फ्लोएम = भोजन स्थानांतरण (दोनों ओर)।",
      "fact_en": "Xylem = water transport (upward); Phloem = food translocation (bidirectional)."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "जाइलम और फ्लोएम के कार्य उलट देना।",
      "mistake_en": "Swapping functions of Xylem and Phloem.",
      "fix_hi": "ट्रिक: ज से जाइलम = ज से जल; फ से फ्लोएम = फ से फूड (भोजन)!",
      "fix_en": "Trick: Xylem = water; Phloem (sounds like \"f\") = Food!"
    },
    {
      "mistake_hi": "पित्त रस को अग्न्याशय या पित्ताशय द्वारा स्रावित लिख देना।",
      "mistake_en": "Writing that bile is secreted by gall bladder or pancreas.",
      "fix_hi": "पित्त रस का निर्माण व स्राव **यकृत (Liver)** करता है; पित्ताशय केवल उसका भंडारण करता है।",
      "fix_en": "Bile is secreted by the **Liver** and merely stored in the gall bladder."
    },
    {
      "mistake_hi": "नेफ्रॉन (वृक्क) और न्यूरॉन (तंत्रिका) में नाम का भ्रम।",
      "mistake_en": "Confusing Nephron (kidney) with Neuron (nervous system).",
      "fix_hi": "नेफ्रॉन = वृक्क (उत्सर्जन); न्यूरॉन = मस्तिष्क/तंत्रिका (अध्याय 7)।",
      "fix_en": "Nephron = Kidney filtration; Neuron = Nerve cell (Chapter 7)."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "प्रकाश संश्लेषण, पाचन एंजाइम व जाइलम-फ्लोएम",
      "topic_en": "Photosynthesis, Digestive Enzymes & Xylem/Phloem",
      "years": [
        "2020",
        "2022",
        "2024",
        "2025"
      ],
      "expected_marks": 3
    },
    {
      "topic_hi": "वायवीय-अवायवीय श्वसन व ग्लूकोज के 3 पथ",
      "topic_en": "Aerobic vs Anaerobic & 3 Glucose Pathways",
      "years": [
        "2020",
        "2021",
        "2023"
      ],
      "expected_marks": 2
    },
    {
      "topic_hi": "मानव हृदय (दोहरा परिसंचरण) व नेफ्रॉन नामांकित चित्र",
      "topic_en": "Human Heart & Nephron Labelled Diagrams",
      "years": [
        "2019",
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
  'bseb-10-sci-ch6',
  3,
  'विद्यार्थी प्रकाश संश्लेषण, मानव पाचन तंत्र के एंजाइम, ग्लूकोज विखंडन के 3 पथ, 4-कोष्ठीय हृदय के दोहरे परिसंचरण, जाइलम-फ्लोएम और नेफ्रॉन की कार्यविधि को चित्र सहित समझा सकेंगे।',
  'Students will explain photosynthesis, digestive enzymes, 3 glucose breakdown paths, 4-chambered heart double circulation, xylem/phloem, and nephron filtration with diagrams.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "पीरियड 1: प्रकाश संश्लेषण, रंध्र व मानव पाचन एंजाइम",
    "phase_en": "Period 1: Photosynthesis, Stomata & Human Digestive Enzymes",
    "teacher_action_hi": "ताजी हरी पत्ती दिखाकर प्रकाश संश्लेषण के 3 चरण व संतुलित समीकरण बोर्ड पर लिखें। मुख से क्षुद्रांत्र तक एंजाइम तालिका (एमिलेज, पेप्सिन, पित्त, ट्रिप्सिन, लाइपेज) बनवाएँ।",
    "teacher_action_en": "Show a fresh green leaf, write the 3 events and balanced equation of photosynthesis, and build the mouth-to-small-intestine enzyme chart on the board.",
    "student_check_hi": "अचानक प्रश्न: \"आमाशय में HCl और यकृत के पित्त रस का एक-एक कार्य बताएँ।\"",
    "student_check_en": "Cold-call check: \"State one function each of stomach HCl and liver bile.\""
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "पीरियड 2: ग्लूकोज के 3 पथ, मानव श्वसन व हृदय का दोहरा परिसंचरण",
    "phase_en": "Period 2: 3 Glucose Pathways, Breathing & Double Circulation",
    "teacher_action_hi": "बोर्ड पर ग्लूकोज → पायरुवेट के तीनों तीर (यीस्ट, पेशी, माइटोकॉन्ड्रिया) बनाएँ। फिर 4-बॉक्स हृदय आरेख बनाकर दायाँ (नीला CO₂) व बायाँ (लाल O₂) परिसंचरण समझाएँ।",
    "teacher_action_en": "Draw the 3-branch pyruvate flowchart, then draw the 4-box heart diagram tracing pulmonary and systemic circulation clearly.",
    "student_check_hi": "त्वरित जाँच: \"खेल के मैदान में दौड़ने से पैरों में ऐंठन किस अम्ल के जमाव से होती है?\"",
    "student_check_en": "Quick check: \"Accumulation of which acid causes muscle cramps during sprinting?\""
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "पीरियड 3: जाइलम-फ्लोएम, नेफ्रॉन चित्र व BSEB PYQ क्विज",
    "phase_en": "Period 3: Xylem-Phloem, Nephron Diagram & BSEB PYQ Quiz",
    "teacher_action_hi": "जाइलम=जल व फ्लोएम=फूड ट्रिक से पादप वहन समझाएँ। बोर्ड पर बोमन संपुट व ग्लोमेरुलस सहित सरल नेफ्रॉन चित्र बनवाएँ और चयनात्मक पुनरवशोषण समझाएँ।",
    "teacher_action_en": "Contrast xylem and phloem, draw a simple labelled nephron on the board explaining filtration and selective reabsorption, and run a 5-min OMR quiz.",
    "student_check_hi": "अंतिम जाँच: \"वृक्क की क्रियात्मक इकाई और सामान्य रक्त दाब क्या हैं?\"",
    "student_check_en": "Exit check: \"Name the functional unit of the kidney and normal human blood pressure.\""
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "पाचन एंजाइम व श्वसन पथ बॉक्स",
    "heading_en": "Digestive Enzymes & Respiration Box",
    "points_hi": [
      "लार एमिलेज → स्टार्च · पेप्सिन (HCl) → प्रोटीन · पित्त → वसा पायसीकरण · लाइपेज → वसा",
      "यीस्ट (O₂ रहित) → इथेनॉल + CO₂ · पेशी (O₂ अभाव) → लैक्टिक अम्ल · माइटोकॉन्ड्रिया → CO₂ + H₂O + 38 ATP"
    ],
    "points_en": [
      "Salivary amylase → Starch · Pepsin (HCl) → Protein · Bile → Emulsifies fat · Lipase → Fat",
      "Yeast (no O₂) → Ethanol + CO₂ · Muscle (low O₂) → Lactic acid · Mitochondria → CO₂ + H₂O + 38 ATP"
    ]
  },
  {
    "heading_hi": "हृदय, जाइलम-फ्लोएम व नेफ्रॉन",
    "heading_en": "Heart, Xylem-Phloem & Nephron",
    "points_hi": [
      "हृदय: 4 कोष्ठ · BP = 120/80 mmHg · प्लेटलेट्स = रक्त का थक्का",
      "जाइलम = जल (एकदिशीय) · फ्लोएम = भोजन (द्विदिशीय, ATP)",
      "नेफ्रॉन: बोमन संपुट + ग्लोमेरुलस (निस्यंदन) → नलिका (पुनरवशोषण)"
    ],
    "points_en": [
      "Heart: 4 chambers · BP = 120/80 mmHg · Platelets = clotting",
      "Xylem = Water (upward) · Phloem = Food (bidirectional, ATP)",
      "Nephron: Bowman capsule + Glomerulus (filtration) → Tubule (reabsorption)"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "शून्य-लागत \"कलाई की नाड़ी (Pulse) गिनो\" प्रयोग",
    "title_en": "Zero-Cost \"Count Your Wrist Pulse\" Lab",
    "materials_hi": "केवल घड़ी (60 सेकंड) और अपनी तर्जनी-मध्यमा उँगलियाँ।",
    "materials_en": "A 60-second clock and students’ own two fingers on the radial wrist artery.",
    "steps_hi": "छात्र पहले शांत बैठकर 1 मिनट की धड़कन (~72/मिनट) गिनें, फिर 30 सेकंड जगह पर जॉगिंग कर दोबारा गिनें (~105/मिनट) और चर्चा करें कि व्यायाम में हृदय तेज क्यों धड़कता है (अधिक O₂ व ऊर्जा हेतु)।",
    "steps_en": "Students count resting pulse for 1 minute (~72 bpm), jog in place for 30 seconds, re-count (~105 bpm), and discuss why heart rate rises to supply extra O₂ to muscles."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "जाइलम-फ्लोएम, धमनी-शिरा और वायवीय-अवायवीय श्वसन में 3-3 अंतर सारणीबद्ध करें।",
    "task_en": "Tabulate 3 differences each between Xylem/Phloem, Artery/Vein, and Aerobic/Anaerobic respiration."
  },
  {
    "level": "BOARD",
    "task_hi": "ग्लूकोज विखंडन के तीनों पथों का फ्लोचार्ट बनाएँ तथा प्रकाश संश्लेषण के तीन चरण लिखें।",
    "task_en": "Draw the 3-pathway glucose breakdown flowchart and list the 3 events of photosynthesis."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "मानव हृदय या वृक्काणु (नेफ्रॉन) का स्वच्छ नामांकित चित्र (कम-से-कम 6 लेबल सहित) कॉपी में बनाएँ।",
    "task_en": "Draw a neat labelled diagram (at least 6 labels) of either the Human Heart or a Nephron."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र सोचते हैं कि पौधे केवल प्रकाश संश्लेषण करते हैं और रात में ही श्वसन करते हैं।",
    "misconception_en": "Students think plants perform respiration only at night.",
    "correction_hi": "पौधे दिन-रात 24 घंटे श्वसन करते हैं; प्रकाश संश्लेषण केवल सूर्य के प्रकाश (दिन) में होता है।",
    "correction_en": "Plants respire continuously day and night; photosynthesis occurs only in sunlight."
  },
  {
    "misconception_hi": "छात्र धमनी को हमेशा शुद्ध रक्त और शिरा को हमेशा अशुद्ध रक्त ले जाने वाली मान लेते हैं।",
    "misconception_en": "Students assume every artery carries oxygenated blood and every vein carries deoxygenated blood.",
    "correction_hi": "सही परिभाषा दिशा है (धमनी हृदय से बाहर, शिरा हृदय की ओर); फुफ्फुस धमनी व फुफ्फुस शिरा इसके अपवाद हैं!",
    "correction_en": "Definition is by direction (artery away from heart, vein towards heart); pulmonary artery and vein are key exceptions!"
  },
  {
    "misconception_hi": "छात्र सोचते हैं कि पाचन आमाशय में पूरा हो जाता है।",
    "misconception_en": "Students think food digestion finishes in the stomach.",
    "correction_hi": "कार्बोहाइड्रेट, प्रोटीन और वसा का पूर्ण पाचन और अवशोषण **क्षुद्रांत्र (छोटी आँत)** में होता है।",
    "correction_en": "Complete digestion and absorption of carbohydrates, proteins, and fats happen in the **small intestine**."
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
    '10000022-0006-4000-8000-000000000001', 'bseb-10-sci', 'bseb-10-sci-ch6', 'Digestive Enzymes Flashcard', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2024',
    'मानव पाचन तंत्र के 4 प्रमुख एंजाइम और पित्त रस के कार्य याद करें।',
    'Memorise the 4 major human digestive enzymes and the role of bile.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "लार एमिलेज, पेप्सिन, पित्त रस, ट्रिप्सिन और लाइपेज के कार्य क्या हैं?",
  "front_en": "What are the functions of Salivary amylase, Pepsin, Bile, Trypsin, and Lipase?",
  "back_hi": "एमिलेज = स्टार्च → शर्करा · पेप्सिन (आमाशय) = प्रोटीन · पित्त (यकृत) = वसा पायसीकरण · ट्रिप्सिन = प्रोटीन · लाइपेज = वसा पाचन",
  "back_en": "Amylase = Starch → sugar · Pepsin (stomach) = Protein · Bile (liver) = Emulsifies fats · Trypsin = Protein · Lipase = Fats",
  "pronunciation_hi": "एमिलेज, पेप्सिन, बाइल, ट्रिप्सिन, लाइपेज",
  "mnemonic_hi": "पेप्सिन-ट्रिप्सिन = प्रोटीन; लाइपेज = लिपिड (वसा); एमिलेज = अमाइलम (स्टार्च)!",
  "mnemonic_en": "Pepsin/Trypsin = Protein; Lipase = Lipid (fat); Amylase = Starch!"
}$json$::jsonb,
    true
  ),
  (
    '10000022-0006-4000-8000-000000000002', 'bseb-10-sci', 'bseb-10-sci-ch6', 'Heart Chambers & Plant Transport', 'PRACTICE', 'FLASHCARD', 'BOARD', 'BSEB 2025',
    'हृदय कोष्ठ, रक्त दाब, जाइलम-फ्लोएम और नेफ्रॉन के बोर्ड आँकड़े याद करें।',
    'Recall board-exam facts on heart chambers, BP, xylem/phloem, and nephron.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "मछली/मेंढक/मानव के हृदय कोष्ठ, सामान्य रक्त दाब, जाइलम-फ्लोएम और वृक्क की इकाई क्या हैं?",
  "front_en": "State heart chambers (fish/frog/human), normal BP, xylem vs phloem, and kidney unit.",
  "back_hi": "कोष्ठ: मछली 2, मेंढक 3, मानव 4 · BP = 120/80 mmHg · जाइलम = जल, फ्लोएम = भोजन · वृक्क इकाई = वृक्काणु (नेफ्रॉन)",
  "back_en": "Chambers: Fish 2, Frog 3, Human 4 · BP = 120/80 mmHg · Xylem = Water, Phloem = Food · Kidney unit = Nephron",
  "pronunciation_hi": "जाइलम, फ्लोएम, स्फिग्मोमैनोमीटर, नेफ्रॉन",
  "mnemonic_hi": "ज से जाइलम = जल; फ से फ्लोएम = फूड; 120 ऊपर / 80 नीचे!",
  "mnemonic_en": "Xylem = Water; Phloem = Food; BP = 120/80 mmHg!"
}$json$::jsonb,
    true
  ),
  (
    '10000022-0006-4000-8000-000000000003', 'bseb-10-sci', 'bseb-10-sci-ch6', 'Life Processes Organs Match', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2023',
    'जैव प्रक्रम के अंगों/ऊतकों को उनके सही कार्य से मिलाएँ:',
    'Match each biological organ or tissue with its primary function:',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "प्रत्येक अंग को उसके सही कार्य से जोड़ें",
  "instruction_en": "Pair each organ/tissue on the left with its function on the right",
  "pairs": [
    {
      "id": "p1",
      "left_hi": "जाइलम (Xylem)",
      "left_en": "Xylem",
      "right_hi": "जल एवं खनिज का वहन",
      "right_en": "Transport of water & minerals"
    },
    {
      "id": "p2",
      "left_hi": "फ्लोएम (Phloem)",
      "left_en": "Phloem",
      "right_hi": "भोजन का स्थानांतरण",
      "right_en": "Translocation of food"
    },
    {
      "id": "p3",
      "left_hi": "वृक्काणु (Nephron)",
      "left_en": "Nephron",
      "right_hi": "रक्त छानकर मूत्र निर्माण",
      "right_en": "Blood filtration & urine formation"
    },
    {
      "id": "p4",
      "left_hi": "प्लेटलेट्स (बिंबाणु)",
      "left_en": "Platelets",
      "right_hi": "चोट पर रक्त का थक्का जमाना",
      "right_en": "Blood clotting at injury"
    },
    {
      "id": "p5",
      "left_hi": "दीर्घरोम (Villi)",
      "left_en": "Villi",
      "right_hi": "क्षुद्रांत्र में भोजन का अवशोषण",
      "right_en": "Nutrient absorption in small intestine"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000022-0006-4000-8000-000000000004', 'bseb-10-sci', 'bseb-10-sci-ch6', 'Human Heart 4 Chambers', 'PRACTICE', 'DIAGRAM_LABEL', 'BOARD', 'BSEB 2024',
    'मानव हृदय के चित्र में चारों कोष्ठों (1), (2), (3) और (4) को सही नाम से पहचानें:',
    'Identify the four heart chambers (1), (2), (3), and (4) in the human heart diagram:',
    NULL, NULL,
    'चित्र में बायाँ पक्ष दायाँ हृदय (नीला CO₂ रक्त) और दायाँ पक्ष बायाँ हृदय (लाल O₂ रक्त) दर्शाता है; ऊपर अलिंद और नीचे निलय होते हैं।', 'Left half of diagram shows Right heart (blue CO₂ blood); right half shows Left heart (red O₂ blood); atria are on top and ventricles below.',
    '(1) दायाँ अलिंद (Right Atrium), (2) बायाँ अलिंद (Left Atrium), (3) दायाँ निलय (Right Ventricle), (4) बायाँ निलय (Left Ventricle)।', '(1) Right Atrium, (2) Left Atrium, (3) Right Ventricle, (4) Left Ventricle.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "DIAGRAM_LABEL",
  "instruction_hi": "हृदय के चारों कोष्ठों (1–4) का सही नाम चुनें",
  "instruction_en": "Select the exact name of each heart chamber (1–4)",
  "diagram": {
    "type": "SVG_DIAGRAM",
    "title_hi": "मानव हृदय के चारों कोष्ठ पहचानें",
    "title_en": "Label the 4 Chambers of the Human Heart",
    "caption_hi": "नीला पक्ष विऑक्सीजनित (CO₂) रक्त व लाल पक्ष ऑक्सीजनित (O₂) रक्त धारण करता है।",
    "caption_en": "Blue chambers hold deoxygenated blood; red chambers hold oxygenated blood.",
    "viewBox": "0 0 560 250",
    "elements": [
      {
        "kind": "rect",
        "x": 130,
        "y": 40,
        "width": 145,
        "height": 80,
        "rx": 12,
        "fill": "#DBEAFE",
        "stroke": "#1D4ED8",
        "strokeWidth": 2.5
      },
      {
        "kind": "rect",
        "x": 285,
        "y": 40,
        "width": 145,
        "height": 80,
        "rx": 12,
        "fill": "#FEE2E2",
        "stroke": "#DC2626",
        "strokeWidth": 2.5
      },
      {
        "kind": "rect",
        "x": 130,
        "y": 130,
        "width": 145,
        "height": 85,
        "rx": 12,
        "fill": "#93C5FD",
        "stroke": "#1E3A8A",
        "strokeWidth": 2.5
      },
      {
        "kind": "rect",
        "x": 285,
        "y": 130,
        "width": 145,
        "height": 85,
        "rx": 12,
        "fill": "#FCA5A5",
        "stroke": "#991B1B",
        "strokeWidth": 2.5
      },
      {
        "kind": "line",
        "x1": 280,
        "y1": 35,
        "x2": 280,
        "y2": 220,
        "stroke": "#334155",
        "strokeWidth": 5
      },
      {
        "kind": "circle",
        "cx": 202,
        "cy": 80,
        "r": 10,
        "fill": "#1D4ED8"
      },
      {
        "kind": "circle",
        "cx": 358,
        "cy": 80,
        "r": 10,
        "fill": "#DC2626"
      },
      {
        "kind": "circle",
        "cx": 202,
        "cy": 172,
        "r": 10,
        "fill": "#1E3A8A"
      },
      {
        "kind": "circle",
        "cx": 358,
        "cy": 172,
        "r": 10,
        "fill": "#991B1B"
      },
      {
        "kind": "label",
        "x": 202,
        "y": 26,
        "text_hi": "(1)",
        "text_en": "(1)",
        "fill": "#1D4ED8",
        "fontSize": 13,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "label",
        "x": 358,
        "y": 26,
        "text_hi": "(2)",
        "text_en": "(2)",
        "fill": "#DC2626",
        "fontSize": 13,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "label",
        "x": 202,
        "y": 236,
        "text_hi": "(3)",
        "text_en": "(3)",
        "fill": "#1E3A8A",
        "fontSize": 13,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "label",
        "x": 358,
        "y": 236,
        "text_hi": "(4)",
        "text_en": "(4)",
        "fill": "#991B1B",
        "fontSize": 13,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "label",
        "x": 70,
        "y": 128,
        "text_hi": "CO₂ रक्त",
        "text_en": "CO₂ Blood",
        "fill": "#1D4ED8",
        "fontSize": 12,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "label",
        "x": 492,
        "y": 128,
        "text_hi": "O₂ रक्त",
        "text_en": "O₂ Blood",
        "fill": "#DC2626",
        "fontSize": 12,
        "anchor": "middle",
        "bold": true
      }
    ]
  },
  "hotspots": [
    {
      "id": "h1",
      "x": 202,
      "y": 80,
      "label_code": "1",
      "answer_hi": "दायाँ अलिंद (Right Atrium)",
      "answer_en": "Right Atrium",
      "options_hi": [
        "दायाँ अलिंद (Right Atrium)",
        "बायाँ अलिंद (Left Atrium)",
        "दायाँ निलय (Right Ventricle)",
        "बायाँ निलय (Left Ventricle)"
      ],
      "options_en": [
        "Right Atrium",
        "Left Atrium",
        "Right Ventricle",
        "Left Ventricle"
      ]
    },
    {
      "id": "h2",
      "x": 358,
      "y": 80,
      "label_code": "2",
      "answer_hi": "बायाँ अलिंद (Left Atrium)",
      "answer_en": "Left Atrium",
      "options_hi": [
        "दायाँ अलिंद (Right Atrium)",
        "बायाँ अलिंद (Left Atrium)",
        "दायाँ निलय (Right Ventricle)",
        "बायाँ निलय (Left Ventricle)"
      ],
      "options_en": [
        "Right Atrium",
        "Left Atrium",
        "Right Ventricle",
        "Left Ventricle"
      ]
    },
    {
      "id": "h3",
      "x": 202,
      "y": 172,
      "label_code": "3",
      "answer_hi": "दायाँ निलय (Right Ventricle)",
      "answer_en": "Right Ventricle",
      "options_hi": [
        "दायाँ अलिंद (Right Atrium)",
        "बायाँ अलिंद (Left Atrium)",
        "दायाँ निलय (Right Ventricle)",
        "बायाँ निलय (Left Ventricle)"
      ],
      "options_en": [
        "Right Atrium",
        "Left Atrium",
        "Right Ventricle",
        "Left Ventricle"
      ]
    },
    {
      "id": "h4",
      "x": 358,
      "y": 172,
      "label_code": "4",
      "answer_hi": "बायाँ निलय (Left Ventricle)",
      "answer_en": "Left Ventricle",
      "options_hi": [
        "दायाँ अलिंद (Right Atrium)",
        "बायाँ अलिंद (Left Atrium)",
        "दायाँ निलय (Right Ventricle)",
        "बायाँ निलय (Left Ventricle)"
      ],
      "options_en": [
        "Right Atrium",
        "Left Atrium",
        "Right Ventricle",
        "Left Ventricle"
      ]
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000022-0006-4000-8000-000000000005', 'bseb-10-sci', 'bseb-10-sci-ch6', 'Photosynthesis Equation Builder', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB 2024',
    'प्रकाश संश्लेषण का पूर्ण संतुलित रासायनिक समीकरण क्रमबद्ध करें:',
    'Arrange the tokens in exact order to build the balanced Photosynthesis equation:',
    NULL, NULL,
    'बाईं ओर 6CO₂ + 12H₂O और दाईं ओर C₆H₁₂O₆ + 6O₂ + 6H₂O रखें।', 'Place 6CO₂ + 12H₂O on the left and C₆H₁₂O₆ + 6O₂ + 6H₂O on the right.',
    '6CO₂ + 12H₂O → C₆H₁₂O₆ + 6O₂ + 6H₂O (क्लोरोफिल व सूर्य के प्रकाश की उपस्थिति में)।', '6CO₂ + 12H₂O → C₆H₁₂O₆ + 6O₂ + 6H₂O (in presence of sunlight & chlorophyll).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "प्रकाश संश्लेषण का संतुलित समीकरण बनाएँ",
  "prompt_en": "Build the balanced Photosynthesis equation",
  "grammar_formula": "6CO₂ + 12H₂O → Glucose + 6O₂ + 6H₂O",
  "tokens": [
    "6CO₂",
    "+",
    "12H₂O",
    "→",
    "C₆H₁₂O₆",
    "+",
    "6O₂",
    "+",
    "6H₂O"
  ],
  "distractors": [
    "3CO₂",
    "2O₂",
    "C₂H₅OH"
  ],
  "correct_sentence": "6CO₂ + 12H₂O → C₆H₁₂O₆ + 6O₂ + 6H₂O",
  "pronunciation_hi": "सिक्स सी-ओ-टू प्लस ट्वेल्व एच-टू-ओ गिव्स ग्लूकोज प्लस सिक्स ओ-टू प्लस सिक्स एच-टू-ओ"
}$json$::jsonb,
    true
  ),
  (
    '10000022-0006-4000-8000-000000000006', 'bseb-10-sci', 'bseb-10-sci-ch6', 'Muscle Cramp Lactic Acid Lab', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2023',
    'स्कूल खेल दिवस पर 400 मीटर तेज दौड़ लगाने के बाद अमन की पिंडली की मांसपेशियों में अचानक तेज ऐंठन (Cramp) होने लगी। इसका जैव-रासायनिक कारण क्या है?',
    'After sprinting 400 metres on school sports day, Aman gets sudden calf muscle cramps. What is the exact biochemical cause?',
    NULL, NULL,
    'तेज दौड़ने पर पेशी कोशिकाओं में ऑक्सीजन का अभाव हो जाता है।', 'During intense sprinting, muscle cells face a temporary shortage of oxygen.',
    'पेशी कोशिकाओं में ऑक्सीजन के अभाव में पायरुवेट 3-कार्बन वाले लैक्टिक अम्ल में बदल जाता है, जिसके संचय से मांसपेशियों में ऐंठन होती है।', 'In lack of oxygen, muscle cells convert pyruvate into 3-carbon lactic acid; its sudden build-up causes cramps.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "PROMPT_BUILDER",
  "scene_title_hi": "खेल मैदान श्वसन जैव-रसायन लैब",
  "scene_title_en": "Sports Ground Respiration Lab",
  "prompt_hi": "तेज दौड़ में ऑक्सीजन कम पड़ने पर पेशी कोशिकाओं में पायरुवेट किस पदार्थ में बदल जाता है जिससे ऐंठन होती है?",
  "prompt_en": "When oxygen runs short during a sprint, pyruvate converts into which compound inside muscles causing cramps?",
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "इथेनॉल (C₂H₅OH) और CO₂ गैस बनना",
      "label_en": "Ethanol (C₂H₅OH) and CO₂ formation"
    },
    {
      "id": "c2",
      "icon": "Sparkles",
      "label_hi": "ऑक्सीजन के अभाव में लैक्टिक अम्ल (3-कार्बन) का जमाव",
      "label_en": "Accumulation of 3-carbon Lactic Acid due to lack of O₂"
    },
    {
      "id": "c3",
      "icon": "Search",
      "label_hi": "अधिक HCl अम्ल का रक्त में मिल जाना",
      "label_en": "Excess stomach HCl entering the leg muscles"
    },
    {
      "id": "c4",
      "icon": "PenTool",
      "label_hi": "माइटोकॉन्ड्रिया में 38 ATP का अत्यधिक उत्पादन",
      "label_en": "Excessive 38 ATP production inside mitochondria"
    }
  ],
  "correct_choice_id": "c2"
}$json$::jsonb,
    true
  ),
  (
    '10000022-0006-4000-8000-000000000007', 'bseb-10-sci', 'bseb-10-sci-ch6', 'Phloem Food Transport', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2025',
    'पौधों में पत्तियों से बने भोजन का स्थानांतरण किस संवहन ऊतक द्वारा होता है?',
    'Translocation of food prepared in leaves takes place through which plant tissue?',
    $json$[{"key":"A","text_hi":"फ्लोएम (Phloem)","text_en":"Phloem"},{"key":"B","text_hi":"जाइलम (Xylem)","text_en":"Xylem"},{"key":"C","text_hi":"रंध्र (Stomata)","text_en":"Stomata"},{"key":"D","text_hi":"मूलरोम (Root hair)","text_en":"Root hair"}]$json$::jsonb, 'A',
    'ज से जाइलम = जल; फ से फ्लोएम = फूड (भोजन)!', 'Xylem transports water; the other vascular tissue moves food.',
    'फ्लोएम पत्तियों में बने भोजन को ATP ऊर्जा की सहायता से पौधे के सभी भागों तक पहुँचाता है।', 'Phloem translocates food from leaves to all plant parts using ATP energy.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0006-4000-8000-000000000008', 'bseb-10-sci', 'bseb-10-sci-ch6', 'Human Heart Chambers', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'मानव हृदय में कुल कितने कोष्ठ (वेश्म / Chambers) होते हैं?',
    'How many chambers are present in the human heart?',
    $json$[{"key":"A","text_hi":"2","text_en":"2"},{"key":"B","text_hi":"4","text_en":"4"},{"key":"C","text_hi":"3","text_en":"3"},{"key":"D","text_hi":"6","text_en":"6"}]$json$::jsonb, 'B',
    'ऊपर दो अलिंद (Atria) और नीचे दो निलय (Ventricles) होते हैं।', 'Two upper atria plus two lower ventricles.',
    'मानव हृदय में 4 कोष्ठ होते हैं — दायाँ अलिंद, बायाँ अलिंद, दायाँ निलय और बायाँ निलय।', 'The human heart has 4 chambers — right/left atria and right/left ventricles.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0006-4000-8000-000000000009', 'bseb-10-sci', 'bseb-10-sci-ch6', 'Nephron Unit', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2022',
    'मानव वृक्क (Kidney) की संरचनात्मक एवं क्रियात्मक इकाई को क्या कहते हैं?',
    'The structural and functional unit of the human kidney is called:',
    $json$[{"key":"A","text_hi":"न्यूरॉन (Neuron)","text_en":"Neuron"},{"key":"B","text_hi":"कूपिका (Alveoli)","text_en":"Alveoli"},{"key":"C","text_hi":"वृक्काणु (Nephron)","text_en":"Nephron"},{"key":"D","text_hi":"दीर्घरोम (Villi)","text_en":"Villi"}]$json$::jsonb, 'C',
    'न्यूरॉन तंत्रिका कोशिका है; वृक्क की इकाई का नाम "ने" से शुरू होता है।', 'Neuron is the nerve cell; the kidney unit starts with "Neph-".',
    'प्रत्येक वृक्क लाखों सूक्ष्म निस्यंदन इकाइयों से बना होता है जिन्हें वृक्काणु (नेफ्रॉन) कहते हैं।', 'Each kidney consists of millions of filtration units called Nephrons.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0006-4000-8000-000000000010', 'bseb-10-sci', 'bseb-10-sci-ch6', 'Autotrophic Requirements', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    'स्वपोषी पोषण (प्रकाश संश्लेषण) के लिए निम्नलिखित में से क्या आवश्यक है?',
    'Autotrophic mode of nutrition (photosynthesis) requires:',
    $json$[{"key":"A","text_hi":"केवल CO₂ तथा जल","text_en":"Only CO₂ and water"},{"key":"B","text_hi":"केवल क्लोरोफिल","text_en":"Only chlorophyll"},{"key":"C","text_hi":"केवल सूर्य का प्रकाश","text_en":"Only sunlight"},{"key":"D","text_hi":"CO₂, जल, क्लोरोफिल और सूर्य का प्रकाश सभी","text_en":"All of CO₂, water, chlorophyll, and sunlight"}]$json$::jsonb, 'D',
    'सौर रसोई चलने के लिए चारों घटक एक साथ आवश्यक हैं।', 'All four ingredients are simultaneously essential for photosynthesis.',
    'प्रकाश संश्लेषण के लिए CO₂, H₂O, क्लोरोफिल और सूर्य का प्रकाश चारों अनिवार्य हैं।', 'Photosynthesis requires CO₂, water, chlorophyll, and sunlight together.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0006-4000-8000-000000000011', 'bseb-10-sci', 'bseb-10-sci-ch6', 'Pyruvate Mitochondria', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2023',
    'पायरुवेट के विखंडन से कार्बन डाइऑक्साइड ($CO_2$), जल तथा ऊर्जा देने की क्रिया किस कोशिकांग में होती है?',
    'The breakdown of pyruvate to give $CO_2$, water, and energy takes place in:',
    $json$[{"key":"A","text_hi":"माइटोकॉन्ड्रिया (Mitochondria)","text_en":"Mitochondria"},{"key":"B","text_hi":"कोशिकाद्रव्य (Cytoplasm)","text_en":"Cytoplasm"},{"key":"C","text_hi":"हरितलवक (Chloroplast)","text_en":"Chloroplast"},{"key":"D","text_hi":"केंद्रक (Nucleus)","text_en":"Nucleus"}]$json$::jsonb, 'A',
    'इसे कोशिका का "ऊर्जा गृह (Powerhouse)" कहा जाता है।', 'Known as the powerhouse of the cell.',
    'ऑक्सीजन की उपस्थिति में पायरुवेट का पूर्ण ऑक्सीकरण माइटोकॉन्ड्रिया में होता है जिससे 38 ATP मिलते हैं।', 'Aerobic breakdown of pyruvate into CO₂, H₂O, and 38 ATP takes place in the mitochondria.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0006-4000-8000-000000000012', 'bseb-10-sci', 'bseb-10-sci-ch6', 'Chlorophyll Metal Atom', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2023',
    'पौधों के हरे वर्णक क्लोरोफिल (पर्णहरित) में कौन-सा धातु परमाणु पाया जाता है?',
    'Which metal atom is present at the centre of the green pigment Chlorophyll?',
    $json$[{"key":"A","text_hi":"लोहा (Fe)","text_en":"Iron (Fe)"},{"key":"B","text_hi":"मैग्नीशियम (Mg)","text_en":"Magnesium (Mg)"},{"key":"C","text_hi":"कैल्सियम (Ca)","text_en":"Calcium (Ca)"},{"key":"D","text_hi":"पोटैशियम (K)","text_en":"Potassium (K)"}]$json$::jsonb, 'B',
    'लोहा हीमोग्लोबिन में होता है; क्लोरोफिल में समूह 2 की धातु है।', 'Iron is in haemoglobin; chlorophyll holds a Group 2 metal.',
    'क्लोरोफिल के केंद्र में मैग्नीशियम (Mg) पाया जाता है (और हीमोग्लोबिन में लोहा Fe)।', 'Magnesium (Mg) sits at the core of chlorophyll (while Iron sits in haemoglobin).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0006-4000-8000-000000000013', 'bseb-10-sci', 'bseb-10-sci-ch6', 'Blood Clotting Platelets', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2021',
    'चोट लगने पर रक्त का थक्का (Blood Clot) जमाने में रक्त की कौन-सी कोशिकाएँ सहायक होती हैं?',
    'Which blood cells help in clotting of blood at the site of an injury?',
    $json$[{"key":"A","text_hi":"लाल रक्त कोशिकाएँ (RBC)","text_en":"Red Blood Cells (RBC)"},{"key":"B","text_hi":"श्वेत रक्त कोशिकाएँ (WBC)","text_en":"White Blood Cells (WBC)"},{"key":"C","text_hi":"प्लेटलेट्स (रक्त बिंबाणु)","text_en":"Platelets"},{"key":"D","text_hi":"लसीका कोशिकाएँ","text_en":"Lymph cells"}]$json$::jsonb, 'C',
    'डेंगू बुखार में इन्हीं की संख्या घट जाने पर रक्तस्राव का खतरा बढ़ जाता है।', 'Their drop during dengue fever raises bleeding risk.',
    'प्लेटलेट्स (रक्त बिंबाणु) चोट के स्थान पर रक्त का थक्का बनाकर रक्तस्राव बंद करते हैं।', 'Platelets plug leaks by clotting blood at injury sites.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0006-4000-8000-000000000014', 'bseb-10-sci', 'bseb-10-sci-ch6', 'Pulmonary Vein Exception', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2025',
    'फेफड़ों से शुद्ध (ऑक्सीजनित) रक्त को हृदय के बाएँ अलिंद में कौन-सी रक्त वाहिनी लाती है?',
    'Which blood vessel brings oxygenated blood from the lungs into the left atrium of the heart?',
    $json$[{"key":"A","text_hi":"महाशिरा (Vena Cava)","text_en":"Vena Cava"},{"key":"B","text_hi":"फुफ्फुस धमनी (Pulmonary Artery)","text_en":"Pulmonary Artery"},{"key":"C","text_hi":"महाधमनी (Aorta)","text_en":"Aorta"},{"key":"D","text_hi":"फुफ्फुस शिरा (Pulmonary Vein)","text_en":"Pulmonary Vein"}]$json$::jsonb, 'D',
    'यह एकमात्र शिरा है जो ऑक्सीजन-युक्त शुद्ध रक्त वहन करती है।', 'It is the sole vein carrying oxygenated blood.',
    'फुफ्फुस शिरा (Pulmonary Vein) फेफड़ों से शुद्ध ऑक्सीजनित रक्त को बाएँ अलिंद में पहुँचाती है।', 'The Pulmonary Vein delivers oxygenated blood from the lungs into the left atrium.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0006-4000-8000-000000000015', 'bseb-10-sci', 'bseb-10-sci-ch6', 'Bile Secretion Organ', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2023',
    'पित्त रस (Bile Juice) का स्राव मानव शरीर की किस ग्रंथि द्वारा होता है?',
    'Bile juice is secreted by which gland of the human body?',
    $json$[{"key":"A","text_hi":"यकृत (Liver)","text_en":"Liver"},{"key":"B","text_hi":"अग्न्याशय (Pancreas)","text_en":"Pancreas"},{"key":"C","text_hi":"जठर ग्रंथि (Gastric gland)","text_en":"Gastric gland"},{"key":"D","text_hi":"लार ग्रंथि (Salivary gland)","text_en":"Salivary gland"}]$json$::jsonb, 'A',
    'यह मानव शरीर की सबसे बड़ी ग्रंथि है।', 'It is the largest gland in the human body.',
    'पित्त रस यकृत (Liver) द्वारा स्रावित होता है और पित्ताशय में संचित रहता है।', 'Bile is secreted by the liver and stored in the gall bladder.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0006-4000-8000-000000000016', 'bseb-10-sci', 'bseb-10-sci-ch6', 'Normal Blood Pressure', 'EXAM_ONLY', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'एक स्वस्थ मनुष्य का सामान्य प्रकुंचन एवं अनुशिथिलन रक्त दाब (Blood Pressure) कितना होता है?',
    'What is the normal systolic and diastolic blood pressure of a healthy human?',
    $json$[{"key":"A","text_hi":"80 / 120 mmHg","text_en":"80 / 120 mmHg"},{"key":"B","text_hi":"120 / 80 mmHg","text_en":"120 / 80 mmHg"},{"key":"C","text_hi":"140 / 90 mmHg","text_en":"140 / 90 mmHg"},{"key":"D","text_hi":"100 / 60 mmHg","text_en":"100 / 60 mmHg"}]$json$::jsonb, 'B',
    'प्रकुंचन (उच्च मान) पहले और अनुशिथिलन (निम्न मान) बाद में लिखा जाता है।', 'Higher systolic pressure comes first, followed by diastolic pressure.',
    'सामान्य मानव रक्त दाब 120 / 80 mmHg होता है जिसे स्फिग्मोमैनोमीटर से मापा जाता है।', 'Normal blood pressure is 120/80 mmHg measured by a sphygmomanometer.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0006-4000-8000-000000000017', 'bseb-10-sci', 'bseb-10-sci-ch6', 'Amoeba Food Capture', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2022',
    'अमीबा (Amoeba) अपना भोजन किस संरचना की सहायता से पकड़ता है?',
    'Amoeba captures its food with the help of which structure?',
    $json$[{"key":"A","text_hi":"पक्ष्माभ (Cilia)","text_en":"Cilia"},{"key":"B","text_hi":"रंध्र (Stomata)","text_en":"Stomata"},{"key":"C","text_hi":"कूटपाद (Pseudopodia)","text_en":"Pseudopodia"},{"key":"D","text_hi":"कशाभिका (Flagella)","text_en":"Flagella"}]$json$::jsonb, 'C',
    'ये अमीबा की कोशिका सतह के अस्थायी उँगली जैसे प्रवर्ध हैं।', 'These are temporary finger-like cytoplasmic extensions.',
    'अमीबा कूटपाद (Pseudopodia) से भोजन घेरकर खाद्य रिक्तिका में पचाता है।', 'Amoeba engulfs food with pseudopodia into a food vacuole.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0006-4000-8000-000000000018', 'bseb-10-sci', 'bseb-10-sci-ch6', 'Complete Digestion Site', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2025',
    'कार्बोहाइड्रेट, प्रोटीन तथा वसा का पूर्ण पाचन आहार नाल के किस भाग में होता है?',
    'Complete digestion of carbohydrates, proteins, and fats takes place in which part of the alimentary canal?',
    $json$[{"key":"A","text_hi":"मुखगुहा","text_en":"Buccal cavity"},{"key":"B","text_hi":"आमाशय (Stomach)","text_en":"Stomach"},{"key":"C","text_hi":"बृहदांत्र (Large intestine)","text_en":"Large intestine"},{"key":"D","text_hi":"क्षुद्रांत्र (Small intestine)","text_en":"Small intestine"}]$json$::jsonb, 'D',
    'यहाँ यकृत का पित्त, अग्न्याशय रस व आंत्र रस तीनों मिलते हैं और दीर्घरोम अवशोषण करते हैं।', 'It receives bile, pancreatic juice, and intestinal juice, and houses villi.',
    'क्षुद्रांत्र (छोटी आँत) में सभी पोषक तत्वों का पूर्ण पाचन और दीर्घरोम द्वारा अवशोषण होता है।', 'The small intestine is the site of complete digestion and villi-mediated absorption.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0006-4000-8000-000000000019', 'bseb-10-sci', 'bseb-10-sci-ch6', 'Xylem vs Phloem 2M', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2024',
    'पादपों में जाइलम (Xylem) और फ्लोएम (Phloem) में पदार्थों के वहन में दो प्रमुख अंतर लिखें।',
    'State two key differences between transport of materials in Xylem and Phloem.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    '1. **वहन किया जाने वाला पदार्थ एवं दिशा:** **जाइलम** जड़ों से पत्तियों तक **जल और घुले खनिजों** का केवल **ऊपर की ओर (एकदिशीय)** वहन करता है, जबकि **फ्लोएम** पत्तियों में बने **भोजन** का पौधे के सभी भागों में **ऊपर और नीचे दोनों दिशाओं (द्विदिशीय)** में स्थानांतरण करता है।
2. **ऊर्जा की आवश्यकता:** जाइलम में वहन भौतिक बलों (**वाष्पोत्सर्जन कर्षण** व जड़ दाब) द्वारा बिना ATP ऊर्जा के होता है, जबकि फ्लोएम में भोजन का स्थानांतरण **ATP ऊर्जा** के उपयोग से होता है।', '1. **Substance & Direction:** **Xylem** transports **water and dissolved minerals** unidirectionally **upward** from roots to leaves, whereas **Phloem** translocates **food** **bidirectionally** (upward and downward) from leaves to all plant parts.
2. **Energy Requirement:** Xylem transport is driven by physical forces (**transpiration pull** and root pressure) without ATP, whereas phloem translocation actively requires **ATP energy**.',
    $json$[{"cue_hi":"जाइलम = जल/खनिज, केवल ऊपर, बिना ATP (वाष्पोत्सर्जन)","cue_en":"Xylem = water/minerals, upward only, no ATP"},{"cue_hi":"फ्लोएम = भोजन, दोनों दिशाएँ, ATP ऊर्जा आवश्यक","cue_en":"Phloem = food, bidirectional, uses ATP"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"वहन किए जाने वाले पदार्थ (जल बनाम भोजन) और दिशा (एकदिशीय बनाम द्विदिशीय) का अंतर","criterion_en":"Contrast of transported substance (water vs food) and direction"},{"step_no":2,"marks":1,"criterion_hi":"वाष्पोत्सर्जन कर्षण (बिना ATP) बनाम सक्रिय ATP ऊर्जा की भूमिका","criterion_en":"Contrast of transpiration pull (no ATP) vs active ATP requirement"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0006-4000-8000-000000000020', 'bseb-10-sci', 'bseb-10-sci-ch6', 'Nephron Structure & Urine Formation 5M', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2024',
    'वृक्काणु (नेफ्रॉन) की संरचना तथा मूत्र निर्माण की क्रियाविधि का स्वच्छ चित्र वर्णन सहित व्याख्या करें।',
    'Describe the structure of a Nephron and the mechanism of urine formation with a clear labelled diagram description.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    '### 1. वृक्काणु (नेफ्रॉन) का परिचय व चित्र वर्णन
वृक्काणु (Nephron) मानव वृक्क की सूक्ष्म संरचनात्मक एवं क्रियात्मक इकाई है। प्रत्येक वृक्क में लाखों नेफ्रॉन होते हैं। इसके मुख्य नामांकित भाग हैं:
- **बोमन संपुट (Bowman’s Capsule):** प्याले जैसी रचना जिसके भीतर पतली रक्त केशिकाओं का गुच्छा **ग्लोमेरुलस (केशिकागुच्छ)** स्थित होता है।
- **कुंडलित नलिका एवं हेनले का लूप:** बोमन संपुट से जुड़ी लंबी नलिका जो रक्त केशिकाओं से लिपटी रहती है।
- **संग्राहक वाहिनी (Collecting Duct):** अनेक नेफ्रॉनों से मूत्र एकत्र कर मूत्रवाहिनी तक पहुँचाती है।

### 2. मूत्र निर्माण की तीन प्रमुख प्रक्रियाएँ
1. **ग्लोमेरुलर निस्यंदन (Ultrafiltration):** वृक्क धमनी से उच्च दाब पर आया रक्त ग्लोमेरुलस से छनकर बोमन संपुट में जाता है। इस निस्यंद में जल, ग्लूकोज, अमीनो अम्ल, लवण और यूरिया होते हैं।
2. **चयनात्मक पुनरवशोषण (Selective Reabsorption):** जब यह निस्यंद कुंडलित नलिका से गुजरता है, तो शरीर के लिए उपयोगी **ग्लूकोज, अमीनो अम्ल, लवण और आवश्यक जल** आसपास की रक्त केशिकाओं द्वारा पुनः अवशोषित कर लिए जाते हैं।
3. **मूत्र उत्सर्जन:** पुनरवशोषण के बाद शेष नाइट्रोजनी अपशिष्ट (**यूरिया**) व अतिरिक्त जल मूत्र के रूप में संग्राहक वाहिनी $\rightarrow$ मूत्रवाहिनी $\rightarrow$ मूत्राशय में संचित होकर मूत्रमार्ग द्वारा बाहर निकाल दिया जाता है।', '### 1. Structure of a Nephron (Labelled Diagram Description)
A **Nephron** is the microscopic structural and functional unit of the human kidney (millions per kidney). Its key labelled parts are:
- **Bowman’s Capsule:** A cup-shaped sac enclosing a dense cluster of thin-walled blood capillaries called the **Glomerulus**.
- **Tubular Part (Coiled Tubule & Loop of Henle):** A long tubule extending from Bowman’s capsule, surrounded by capillary networks.
- **Collecting Duct:** Receives urine from multiple nephrons and directs it toward the ureter.

### 2. Three Steps of Urine Formation
1. **Glomerular Filtration (Ultrafiltration):** Blood entering the glomerulus under high pressure filters water, glucose, amino acids, salts, and urea into Bowman’s capsule.
2. **Selective Reabsorption:** As the filtrate flows along the tubule, useful **glucose, amino acids, salts, and needed water** are selectively reabsorbed back into surrounding blood capillaries.
3. **Excretion of Urine:** Remaining nitrogenous waste (**urea**) and excess water pass as urine into the collecting duct $\rightarrow$ ureter $\rightarrow$ urinary bladder $\rightarrow$ urethra.',
    $json$[{"cue_hi":"मुख्य भाग: बोमन संपुट + ग्लोमेरुलस + नलिका + संग्राहक वाहिनी","cue_en":"Key parts: Bowman capsule + Glomerulus + Tubule + Collecting duct"},{"cue_hi":"चरण 1: ग्लोमेरुलस में उच्च दाब निस्यंदन","cue_en":"Step 1: High-pressure ultrafiltration in Glomerulus"},{"cue_hi":"चरण 2: नलिका में ग्लूकोज, अमीनो अम्ल, लवण व जल का चयनात्मक पुनरवशोषण","cue_en":"Step 2: Selective reabsorption of glucose, amino acids, salts & water"},{"cue_hi":"चरण 3: यूरिया युक्त मूत्र → संग्राहक वाहिनी → मूत्राशय","cue_en":"Step 3: Urea-rich urine → collecting duct → bladder"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1.5,"criterion_hi":"वृक्काणु (नेफ्रॉन) का स्वच्छ नामांकित चित्र/वर्णन (बोमन संपुट, ग्लोमेरुलस, नलिका, संग्राहक वाहिनी)","criterion_en":"Clean labelled diagram/description (Bowman capsule, glomerulus, tubule, collecting duct)"},{"step_no":2,"marks":1,"criterion_hi":"ग्लोमेरुलर निस्यंदन (Ultrafiltration) की स्पष्ट व्याख्या","criterion_en":"Clear explanation of glomerular ultrafiltration"},{"step_no":3,"marks":1.5,"criterion_hi":"ग्लूकोज, अमीनो अम्ल, लवण व जल के चयनात्मक पुनरवशोषण का सटीक विवरण","criterion_en":"Accurate account of selective reabsorption of glucose, amino acids, salts & water"},{"step_no":4,"marks":1,"criterion_hi":"संग्राहक वाहिनी → मूत्रवाहिनी → मूत्राशय द्वारा मूत्र निष्कासन","criterion_en":"Pathway of urine exit via collecting duct, ureter, and urinary bladder"}]$json$::jsonb,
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
-- CHAPTER 7: BSEB-10-SCI-CH7 — Control and Coordination
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-sci-ch7',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: नियंत्रण एवं समन्वय",
  "title_en": "30-Second Mindmap: Control and Coordination",
  "read_time_seconds": 30,
  "central_node": {
    "id": "sci7-root",
    "label_hi": "नियंत्रण एवं समन्वय",
    "label_en": "Control & Coordination",
    "subtitle_hi": "तंत्रिका तंत्र (तीव्र विद्युत आवेग) + हार्मोन तंत्र (रासायनिक संदेश)",
    "subtitle_en": "Nervous System (Fast Electrical) + Endocrine System (Chemical)"
  },
  "branches": [
    {
      "id": "sci7-b1",
      "label_hi": "1. न्यूरॉन व प्रतिवर्ती चाप",
      "label_en": "1. Neuron & Reflex Arc",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "sci7-b1-1",
          "label_hi": "तंत्रिका कोशिका (न्यूरॉन)",
          "label_en": "Neuron (Nerve Cell)",
          "detail_hi": "द्रुमिका (Dendrite) → कोशिकाकाय → एक्सॉन → सिनेप्स (दो न्यूरॉन का संधिस्थल)।",
          "detail_en": "Dendrite → Cell body → Axon → Synapse (junction between two neurons)."
        },
        {
          "id": "sci7-b1-2",
          "label_hi": "प्रतिवर्ती क्रिया (मेरुरज्जु)",
          "label_en": "Reflex Action (Spinal Cord)",
          "detail_hi": "गर्म तवा छूते ही हाथ का तुरंत हटना — नियंत्रण मेरुरज्जु द्वारा।",
          "detail_en": "Instant hand withdrawal from hot object — controlled by spinal cord."
        }
      ]
    },
    {
      "id": "sci7-b2",
      "label_hi": "2. मानव मस्तिष्क के 3 भाग",
      "label_en": "2. 3 Parts of Human Brain",
      "color": "#059669",
      "children": [
        {
          "id": "sci7-b2-1",
          "label_hi": "अग्रमस्तिष्क (प्रमस्तिष्क)",
          "label_en": "Forebrain (Cerebrum)",
          "detail_hi": "सोचने, स्मृति, बुद्धि, सुनने, देखने व भूख का मुख्य केंद्र।",
          "detail_en": "Main centre of thinking, memory, intelligence, sight, hearing & hunger."
        },
        {
          "id": "sci7-b2-2",
          "label_hi": "अनुमस्तिष्क व मेडुला",
          "label_en": "Cerebellum & Medulla",
          "detail_hi": "अनुमस्तिष्क = शरीर संतुलन व संस्थिति; मेडुला = रक्तदाब, लार व वमन (अनैच्छिक)।",
          "detail_en": "Cerebellum = posture & balance; Medulla = BP, salivation & vomiting."
        }
      ]
    },
    {
      "id": "sci7-b3",
      "label_hi": "3. पादप समन्वय व हार्मोन",
      "label_en": "3. Plant Coordination & Hormones",
      "color": "#D97706",
      "children": [
        {
          "id": "sci7-b3-1",
          "label_hi": "वृद्धि प्रवर्धक पादप हार्मोन",
          "label_en": "Growth-Promoting Phytohormones",
          "detail_hi": "ऑक्सिन (शीर्ष वृद्धि), जिबरेलिन (तने की वृद्धि), साइटोकाइनिन (कोशिका विभाजन)।",
          "detail_en": "Auxin (shoot bending), Gibberellin (stem growth), Cytokinin (cell division)."
        },
        {
          "id": "sci7-b3-2",
          "label_hi": "वृद्धि संदमक व अनुवर्तन",
          "label_en": "Growth Inhibitor & Tropisms",
          "detail_hi": "एब्सिसिक अम्ल (पत्तियाँ मुरझाना), एथिलीन (फल पकाना); प्रकाश/गुरुत्व/रसायन अनुवर्तन।",
          "detail_en": "Abscisic acid (wilting), Ethylene (fruit ripening); photo/geo/chemotropism."
        }
      ]
    },
    {
      "id": "sci7-b4",
      "label_hi": "4. अंतःस्रावी ग्रंथियाँ (हार्मोन)",
      "label_en": "4. Human Endocrine Glands",
      "color": "#7C3AED",
      "children": [
        {
          "id": "sci7-b4-1",
          "label_hi": "पीयूष, थायरॉइड व अग्न्याशय",
          "label_en": "Pituitary, Thyroid & Pancreas",
          "detail_hi": "वृद्धि हार्मोन (बौनापन); थायरॉक्सिन (आयोडीन→घेंघा); इंसुलिन (मधुमेह/डायबिटीज)।",
          "detail_en": "Growth hormone; Thyroxine (iodine→goitre); Insulin (diabetes)."
        },
        {
          "id": "sci7-b4-2",
          "label_hi": "अधिवृक्क, वृषण व अंडाशय",
          "label_en": "Adrenal, Testes & Ovaries",
          "detail_hi": "एड्रीनेलिन (आपातकालीन हार्मोन); टेस्टोस्टेरोन (नर); एस्ट्रोजन (मादा)।",
          "detail_en": "Adrenaline (emergency hormone); Testosterone (male); Oestrogen (female)."
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "sci7-sec1-neuron",
    "order": 1,
    "heading_hi": "1. तंत्रिका कोशिका (न्यूरॉन), सिनेप्स और आवेग का संचरण",
    "heading_en": "1. Structure of a Neuron, Synapse & Impulse Transmission",
    "analogy_hi": "मानव शरीर की सबसे लंबी कोशिका **न्यूरॉन** को बिजली के केबल की तरह समझें: पेड़ की टहनियों जैसी **द्रुमिकाएँ (Dendrites)** सूचना पकड़ती हैं, लंबा तार **एक्सॉन (Axon)** बिजली का करंट (आवेग) दौड़ाता है, और दो तारों के बीच का सूक्ष्म जोड़ **सिनेप्स (Synapse)** रासायनिक संदेश से अगले न्यूरॉन तक खबर पहुँचाता है!",
    "analogy_en": "Think of a **neuron** (the longest cell in the human body) like an electrical cable: branch-like **dendrites** pick up signals, the long **axon** speeds the electrical impulse along, and the tiny gap **synapse** uses chemical messengers to pass the signal to the next neuron!",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "तंत्रिका कोशिका (न्यूरॉन) की संरचना एवं आवेग की दिशा",
      "title_en": "Structure of a Neuron & Direction of Nerve Impulse",
      "caption_hi": "सूचना का मार्ग: द्रुमिका (Dendrite) → कोशिकाकाय (Cell Body) → तंत्रिकाक्ष (Axon) → तंत्रिका का अंतिम सिरा → सिनेप्स।",
      "caption_en": "Signal flow: Dendrite → Cell Body → Axon → Nerve Ending → Synapse.",
      "viewBox": "0 0 640 250",
      "elements": [
        {
          "kind": "circle",
          "cx": 145,
          "cy": 120,
          "r": 42,
          "fill": "#DBEAFE",
          "stroke": "#1E3A8A",
          "strokeWidth": 3
        },
        {
          "kind": "circle",
          "cx": 145,
          "cy": 120,
          "r": 15,
          "fill": "#1E3A8A"
        },
        {
          "kind": "line",
          "x1": 108,
          "y1": 98,
          "x2": 55,
          "y2": 65,
          "stroke": "#1E3A8A",
          "strokeWidth": 3
        },
        {
          "kind": "line",
          "x1": 103,
          "y1": 120,
          "x2": 42,
          "y2": 120,
          "stroke": "#1E3A8A",
          "strokeWidth": 3
        },
        {
          "kind": "line",
          "x1": 108,
          "y1": 142,
          "x2": 55,
          "y2": 175,
          "stroke": "#1E3A8A",
          "strokeWidth": 3
        },
        {
          "kind": "line",
          "x1": 128,
          "y1": 82,
          "x2": 100,
          "y2": 42,
          "stroke": "#1E3A8A",
          "strokeWidth": 2.5
        },
        {
          "kind": "line",
          "x1": 128,
          "y1": 158,
          "x2": 100,
          "y2": 198,
          "stroke": "#1E3A8A",
          "strokeWidth": 2.5
        },
        {
          "kind": "line",
          "x1": 187,
          "y1": 120,
          "x2": 475,
          "y2": 120,
          "stroke": "#D97706",
          "strokeWidth": 6
        },
        {
          "kind": "rect",
          "x": 215,
          "y": 106,
          "width": 60,
          "height": 28,
          "rx": 10,
          "fill": "#FEF3C7",
          "stroke": "#D97706",
          "strokeWidth": 2
        },
        {
          "kind": "rect",
          "x": 295,
          "y": 106,
          "width": 60,
          "height": 28,
          "rx": 10,
          "fill": "#FEF3C7",
          "stroke": "#D97706",
          "strokeWidth": 2
        },
        {
          "kind": "rect",
          "x": 375,
          "y": 106,
          "width": 60,
          "height": 28,
          "rx": 10,
          "fill": "#FEF3C7",
          "stroke": "#D97706",
          "strokeWidth": 2
        },
        {
          "kind": "line",
          "x1": 475,
          "y1": 120,
          "x2": 540,
          "y2": 78,
          "stroke": "#059669",
          "strokeWidth": 3
        },
        {
          "kind": "line",
          "x1": 475,
          "y1": 120,
          "x2": 548,
          "y2": 120,
          "stroke": "#059669",
          "strokeWidth": 3
        },
        {
          "kind": "line",
          "x1": 475,
          "y1": 120,
          "x2": 540,
          "y2": 162,
          "stroke": "#059669",
          "strokeWidth": 3
        },
        {
          "kind": "circle",
          "cx": 545,
          "cy": 76,
          "r": 6,
          "fill": "#059669"
        },
        {
          "kind": "circle",
          "cx": 552,
          "cy": 120,
          "r": 6,
          "fill": "#059669"
        },
        {
          "kind": "circle",
          "cx": 545,
          "cy": 164,
          "r": 6,
          "fill": "#059669"
        },
        {
          "kind": "arrow",
          "x1": 210,
          "y1": 68,
          "x2": 445,
          "y2": 68,
          "stroke": "#DC2626",
          "strokeWidth": 2.5
        },
        {
          "kind": "label",
          "x": 328,
          "y": 54,
          "text_hi": "विद्युत आवेग की दिशा →",
          "text_en": "Direction of Electrical Impulse →",
          "fill": "#DC2626",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 56,
          "y": 218,
          "text_hi": "द्रुमिका (Dendrite)",
          "text_en": "Dendrite",
          "fill": "#1E3A8A",
          "fontSize": 12,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "label",
          "x": 160,
          "y": 196,
          "text_hi": "कोशिकाकाय व केंद्रक",
          "text_en": "Cell Body & Nucleus",
          "fill": "#1E3A8A",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 325,
          "y": 162,
          "text_hi": "तंत्रिकाक्ष (Axon)",
          "text_en": "Axon",
          "fill": "#B45309",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 530,
          "y": 205,
          "text_hi": "तंत्रिका का अंतिम सिरा / सिनेप्स",
          "text_en": "Nerve Ending / Synapse",
          "fill": "#047857",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        }
      ]
    },
    "concept_md_hi": "### सिनेप्स (Synapse) पर क्या होता है? (BSEB 2M फेवरिट)\nदो तंत्रिका कोशिकाओं (न्यूरॉन) के बीच के सूक्ष्म रिक्त स्थान को **सिनेप्स (अंतर्ग्रथन)** कहते हैं।\n- जब विद्युत आवेग एक्सॉन के अंतिम सिरे पर पहुँचता है, तो वहाँ से कुछ **रसायन (न्यूरोट्रांसमीटर)** मुक्त होते हैं।\n- ये रसायन सिनेप्स की दरार पार कर अगले न्यूरॉन की द्रुमिका में नया **विद्युत आवेग** प्रारंभ कर देते हैं।\n- इस प्रकार सिनेप्स पर **विद्युत संकेत $\\rightarrow$ रासायनिक संकेत $\\rightarrow$ विद्युत संकेत** रूपांतरण होता है!\n\n### हमारे 5 ज्ञानेंद्रिय ग्राही (Receptors)\n- **रससंवेदी ग्राही (Gustatory):** जीभ (स्वाद की पहचान)।\n- **घ्राण ग्राही (Olfactory):** नाक (गंध की पहचान)।\n- **प्रकाश ग्राही (Photoreceptor):** आँख; **श्रवण ग्राही:** कान; **ताप/स्पर्श ग्राही:** त्वचा।",
    "concept_md_en": "### What Happens at a Synapse? (BSEB 2M Favourite)\nThe microscopic gap between two adjacent neurons is called a **Synapse**.\n- When an electrical impulse reaches the axon terminal, it triggers the release of **chemical messengers (neurotransmitters)**.\n- These chemicals cross the synaptic gap and start a fresh **electrical impulse** in the dendrite of the next neuron.\n- Thus, at a synapse: **Electrical signal $\\rightarrow$ Chemical signal $\\rightarrow$ Electrical signal**!\n\n### Key Sensory Receptors\n- **Gustatory receptors:** Tongue (detect taste).\n- **Olfactory receptors:** Nose (detect smell).\n- **Photoreceptors:** Eyes; **Phonoreceptors:** Ears; **Thermoreceptors:** Skin.",
    "exam_tip_hi": "हर वर्ष OMR में आता है: \"दो तंत्रिका कोशिका के मध्य खाली स्थान को क्या कहते हैं?\" → **सिनेप्स (Synapse)**! और \"मानव शरीर की सबसे लंबी कोशिका?\" → **तंत्रिका कोशिका (न्यूरॉन)**!",
    "exam_tip_en": "Recurring OMR facts: Gap between two neurons = **Synapse**; Longest cell in the human body = **Neuron (Nerve cell)**!",
    "glossary_terms": [
      {
        "term_hi": "सिनेप्स (Synapse)",
        "term_en": "Synapse",
        "pronunciation_hi": "सिनेप्स",
        "definition_hi": "दो क्रमागत न्यूरॉनों के बीच का सूक्ष्म खाली स्थान जहाँ रासायनिक रूप से आवेग का संचरण होता है।",
        "definition_en": "Microscopic junction between two neurons where nerve impulses cross chemically."
      },
      {
        "term_hi": "द्रुमिका (Dendrite)",
        "term_en": "Dendrite",
        "pronunciation_hi": "डेंड्राइट",
        "definition_hi": "न्यूरॉन के शाखित प्रवर्ध जो ग्राही या पूर्व न्यूरॉन से सूचनाएँ प्राप्त करते हैं।",
        "definition_en": "Branched extensions of a neuron that receive incoming signals."
      }
    ],
    "quick_check": {
      "q_hi": "स्वाद और गंध का पता लगाने वाले ग्राहियों को क्रमशः क्या कहते हैं?",
      "q_en": "What are the receptors for taste and smell called respectively?",
      "answer_hi": "स्वाद = रससंवेदी ग्राही (Gustatory); गंध = घ्राण ग्राही (Olfactory)।",
      "answer_en": "Taste = Gustatory receptors; Smell = Olfactory receptors."
    }
  },
  {
    "id": "sci7-sec2-reflex-brain",
    "order": 2,
    "heading_hi": "2. प्रतिवर्ती क्रिया, प्रतिवर्ती चाप और मानव मस्तिष्क के भाग",
    "heading_en": "2. Reflex Action, Reflex Arc & Parts of the Human Brain",
    "analogy_hi": "रसोई में रोटी सेकते समय यदि उँगली गलती से गर्म तवे से छू जाए, तो आप सोचकर हाथ नहीं हटाते — हाथ अपने आप झटके से पीछे हट जाता है! क्यों? क्योंकि सोचने का केंद्र (मस्तिष्क) थोड़ा दूर है; इसलिए **मेरुरज्जु (Spinal Cord)** ने शॉर्टकट रास्ता (**प्रतिवर्ती चाप**) बनाकर 0.1 सेकंड में आपका हाथ जलने से बचा लिया!",
    "analogy_en": "If your finger accidentally touches a hot tawa while making roti, your hand jerks back BEFORE you even consciously feel the burn! Because thinking takes longer, the **spinal cord** runs an ultra-fast shortcut (**Reflex Arc**) saving your skin in milliseconds!",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "प्रतिवर्ती चाप (Reflex Arc) का सटीक मार्ग",
      "title_en": "Exact Pathway of a Reflex Arc",
      "caption_hi": "प्रतिवर्ती चाप मेरुरज्जु (Spinal Cord) में बनता है, यद्यपि सूचना बाद में मस्तिष्क तक भी पहुँचती है।",
      "caption_en": "The reflex arc closes in the Spinal Cord, while a copy of the message also reaches the brain.",
      "direction": "LR",
      "steps": [
        {
          "id": "rf1",
          "label_hi": "1. उद्दीपन व ग्राही",
          "label_en": "1. Stimulus & Receptor",
          "detail_hi": "गर्म तवा → त्वचा के ताप ग्राही",
          "detail_en": "Hot object → Skin thermoreceptors",
          "accent": "amber"
        },
        {
          "id": "rf2",
          "label_hi": "2. संवेदी न्यूरॉन",
          "label_en": "2. Sensory Neuron",
          "detail_hi": "आवेग को त्वचा से मेरुरज्जु ले जाता है",
          "detail_en": "Carries impulse to spinal cord",
          "accent": "indigo"
        },
        {
          "id": "rf3",
          "label_hi": "3. मेरुरज्जु (प्रतिसारण)",
          "label_en": "3. Spinal Cord (Relay)",
          "detail_hi": "तुरंत आदेश तैयार (CNS केंद्र)",
          "detail_en": "Instant processing & relay",
          "accent": "emerald"
        },
        {
          "id": "rf4",
          "label_hi": "4. प्रेरक न्यूरॉन → पेशी",
          "label_en": "4. Motor Neuron → Muscle",
          "detail_hi": "हाथ की पेशी सिकुड़ती है → हाथ हटता है",
          "detail_en": "Effector arm muscle pulls hand away",
          "accent": "slate"
        }
      ],
      "edges": [
        {
          "from": "rf1",
          "to": "rf2",
          "label_hi": "विद्युत आवेग",
          "label_en": "Impulse"
        },
        {
          "from": "rf2",
          "to": "rf3",
          "label_hi": "प्रवेश",
          "label_en": "Input"
        },
        {
          "from": "rf3",
          "to": "rf4",
          "label_hi": "तुरंत आदेश",
          "label_en": "Command"
        }
      ]
    },
    "concept_md_hi": "### मानव मस्तिष्क के 3 प्रमुख भाग और उनके कार्य (BSEB 5M सुपर-इम्पोर्टेन्ट)\nमस्तिष्क कपाल (Cranium) की हड्डियों के बॉक्स तथा द्रव से भरे गुब्बारे (मस्तिष्कमेरु द्रव / CSF) में सुरक्षित रहता है:\n1. **अग्रमस्तिष्क (Forebrain — प्रमस्तिष्क/Cerebrum):**\n   - यह मस्तिष्क का **मुख्य सोचने वाला भाग** है। बुद्धि, स्मृति (याददाश्त), तर्क, इच्छाशक्ति, सुनना, देखना, सूँघना और पेट भरने (भूख) का अहसास यहीं होता है।\n2. **मध्यमस्तिष्क (Midbrain):**\n   - सिर, गर्दन व आँखों की पुतली की अनैच्छिक प्रतिवर्ती गतियों का नियंत्रण करता है।\n3. **पश्चमस्तिष्क (Hindbrain):** इसके 3 उपभाग हैं:\n   - **अनुमस्तिष्क (Cerebellum):** ऐच्छिक क्रियाओं की परिशुद्धता तथा **शरीर की संस्थिति एवं संतुलन** (जैसे सीधी रेखा में चलना, साइकिल चलाना, पेंसिल उठाना) बनाए रखता है।\n   - **मेडुला (Medulla):** सभी **अनैच्छिक क्रियाओं** जैसे रक्तदाब (BP), लार आना, वमन (उल्टी), हृदय स्पंदन व श्वसन का नियंत्रण।\n   - **पॉन्स (Pons):** श्वसन दर के नियमन में सहायक।\n\n### प्रतिवर्ती क्रिया बनाम टहलना (Walking)\n- **प्रतिवर्ती क्रिया:** अचानक, स्वतः और **मेरुरज्जु** द्वारा नियंत्रित (अनैच्छिक)।\n- **टहलना:** सोच-विचार कर की जाने वाली **ऐच्छिक क्रिया**, जिसे **मस्तिष्क (प्रमस्तिष्क व अनुमस्तिष्क)** नियंत्रित करता है।",
    "concept_md_en": "### 3 Major Parts of the Human Brain & Functions (BSEB 5M High-Yield)\nProtected inside the bony cranium and shock-absorbing cerebrospinal fluid (CSF):\n1. **Forebrain (Cerebrum):**\n   - The **main thinking part** of the brain — governs intelligence, memory, reasoning, voluntary movement, hearing, vision, smell, and sensation of hunger.\n2. **Midbrain:**\n   - Controls involuntary reflex movements of head, neck, and pupil size.\n3. **Hindbrain:** Consists of 3 parts:\n   - **Cerebellum:** Precision of voluntary actions and **body posture & balance** (walking straight, cycling, picking up a pencil).\n   - **Medulla:** Controls **involuntary actions** like blood pressure, salivation, vomiting, heartbeat, and breathing.\n   - **Pons:** Assists in regulating respiration.\n\n### Reflex Action vs Walking\n- **Reflex action:** Instant, automatic, involuntary response controlled by the **spinal cord**.\n- **Walking:** Conscious **voluntary action** coordinated by the **brain (cerebrum & cerebellum)**.",
    "exam_tip_hi": "ध्यान रखें: **सोचना/स्मृति** = प्रमस्तिष्क (Cerebrum), **संतुलन/साइकिल चलाना** = अनुमस्तिष्क (Cerebellum), **रक्तदाब/उल्टी/लार** = मेडुला (Medulla)!",
    "exam_tip_en": "Memory triad: **Thinking/Memory** = Cerebrum, **Balance/Posture** = Cerebellum, **BP/Vomiting/Salivation** = Medulla!",
    "glossary_terms": [
      {
        "term_hi": "प्रतिवर्ती चाप (Reflex Arc)",
        "term_en": "Reflex Arc",
        "pronunciation_hi": "रिफ्लेक्स आर्क",
        "definition_hi": "प्रतिवर्ती क्रिया के दौरान ग्राही से मेरुरज्जु होते हुए पेशी तक आवेग का तंत्रिका पथ।",
        "definition_en": "Neural pathway travelled by an impulse from receptor via spinal cord to effector during a reflex."
      },
      {
        "term_hi": "अनुमस्तिष्क (Cerebellum)",
        "term_en": "Cerebellum",
        "pronunciation_hi": "सेरिबेलम",
        "definition_hi": "पश्चमस्तिष्क का भाग जो शरीर का संतुलन, संस्थिति और ऐच्छिक गतियों की सटीकता नियंत्रित करता है।",
        "definition_en": "Part of hindbrain maintaining posture, equilibrium, and precision of voluntary movements."
      }
    ],
    "quick_check": {
      "q_hi": "मस्तिष्क का कौन-सा भाग शरीर की संस्थिति और संतुलन (जैसे साइकिल चलाना) बनाए रखता है?",
      "q_en": "Which part of the brain maintains body posture and balance (e.g., riding a bicycle)?",
      "answer_hi": "अनुमस्तिष्क (Cerebellum — पश्चमस्तिष्क का भाग)।",
      "answer_en": "Cerebellum (part of the hindbrain)."
    }
  },
  {
    "id": "sci7-sec3-plant-hormones",
    "order": 3,
    "heading_hi": "3. पादपों में समन्वय: अनुवर्तन गतियाँ और 5 प्रमुख पादप हार्मोन",
    "heading_en": "3. Coordination in Plants: Tropic Movements & 5 Plant Hormones",
    "analogy_hi": "पौधों के पास न मस्तिष्क है और न नसें — फिर भी गाँव में **छुई-मुई** की पत्ती छूते ही मुरझा जाती है और सूरजमुखी सूरज की तरफ मुड़ जाता है! छुई-मुई में कोशिकाओं के **जल की मात्रा बदलने** से तुरंत गति होती है (वृद्धि से स्वतंत्र), जबकि सूरज की ओर मुड़ना **ऑक्सिन हार्मोन** द्वारा छाया वाले हिस्से के तेजी से बढ़ने से होता है!",
    "analogy_en": "Plants lack brains and nerves — yet touch a **Mimosa (Chhui-Mui)** leaf and it droops instantly via **water turgor change** (growth-independent), while a sunflower bends toward sunlight because **Auxin hormone** elongates cells on the shaded side!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "5 प्रमुख पादप हार्मोन (Phytohormones) एवं उनके कार्य",
      "title_en": "5 Major Plant Hormones (Phytohormones) & Their Functions",
      "headers_hi": [
        "पादप हार्मोन",
        "प्रकार",
        "मुख्य जैविक कार्य",
        "BSEB विशेष बिंदु"
      ],
      "headers_en": [
        "Plant Hormone",
        "Category",
        "Main Biological Function",
        "BSEB Exam Highlight"
      ],
      "rows": [
        {
          "cells_hi": [
            "ऑक्सिन (Auxin)",
            "वृद्धि प्रवर्धक",
            "प्ररोह के अग्रभाग में कोशिका की लंबाई बढ़ाना",
            "प्रकाशानुवर्तन (पौधे का धूप की ओर झुकना)"
          ],
          "cells_en": [
            "Auxin",
            "Growth Promoter",
            "Promotes cell elongation at shoot tips",
            "Causes phototropism (bending towards light)"
          ]
        },
        {
          "cells_hi": [
            "जिबरेलिन (Gibberellin)",
            "वृद्धि प्रवर्धक",
            "तने की वृद्धि एवं बीज अंकुरण में सहायक",
            "अंगूर जैसे फलों का आकार बढ़ाने में"
          ],
          "cells_en": [
            "Gibberellin",
            "Growth Promoter",
            "Promotes stem elongation & germination",
            "Helps increase fruit size & stem height"
          ]
        },
        {
          "cells_hi": [
            "साइटोकाइनिन (Cytokinin)",
            "वृद्धि प्रवर्धक",
            "तीव्र कोशिका विभाजन (Cell division) को प्रेरित करना",
            "फलों और बीजों में अधिक सांद्रता में पाया जाता है"
          ],
          "cells_en": [
            "Cytokinin",
            "Growth Promoter",
            "Promotes rapid cell division",
            "Concentrated in fruits and seeds"
          ]
        },
        {
          "cells_hi": [
            "एब्सिसिक अम्ल (ABA)",
            "वृद्धि संदमक",
            "वृद्धि को रोकना तथा पत्तियों का मुरझाना/झड़ना",
            "एकमात्र प्रमुख वृद्धि-रोधी पादप हार्मोन"
          ],
          "cells_en": [
            "Abscisic Acid (ABA)",
            "Growth Inhibitor",
            "Inhibits growth and causes wilting of leaves",
            "Classic stress / growth-inhibiting hormone"
          ]
        },
        {
          "cells_hi": [
            "एथिलीन (Ethylene)",
            "गैसीय हार्मोन",
            "फलों को प्राकृतिक रूप से पकाना",
            "एकमात्र गैसीय पादप हार्मोन (फल पकाने वाला)"
          ],
          "cells_en": [
            "Ethylene",
            "Gaseous Hormone",
            "Natural ripening of fruits",
            "Only gaseous plant hormone (fruit ripener)"
          ]
        }
      ]
    },
    "concept_md_hi": "### पादपों में चार प्रमुख अनुवर्तन (दिशात्मक वृद्धि गतियाँ)\n1. **प्रकाशानुवर्तन (Phototropism):** प्ररोह (तना) प्रकाश की ओर बढ़ता है (धनात्मक); जड़ प्रकाश से दूर जाती है (ऋणात्मक)।\n2. **गुरुत्वानुवर्तन (Geotropism):** जड़ पृथ्वी के गुरुत्व की ओर नीचे बढ़ती है (धनात्मक); तना ऊपर जाता है (ऋणात्मक)।\n3. **जलानुवर्तन (Hydrotropism):** जड़ों का जल की दिशा में बढ़ना।\n4. **रसायनानुवर्तन (Chemotropism):** **पराग नलिका का बीजांड (Ovule) की ओर वृद्धि करना** — यह BSEB OMR का सुपर-हॉट उदाहरण है!\n- **प्रतान (Tendril) सहारे के चारों ओर क्यों लिपटता है?** जब मटर/लौकी का प्रतान किसी डंडे को छूता है, तो स्पर्श के विपरीत हिस्से में ऑक्सिन जाकर उसे तेजी से लंबा कर देता है और प्रतान कुंडलित होकर लिपट जाता है।",
    "concept_md_en": "### Four Directional Tropic Movements in Plants\n1. **Phototropism:** Shoots bend towards light (positive); roots grow away (negative).\n2. **Geotropism:** Roots grow downward towards gravity (positive); shoots grow upward (negative).\n3. **Hydrotropism:** Growth of roots towards water.\n4. **Chemotropism:** **Growth of the pollen tube towards the ovule** — a super-hot BSEB OMR example!\n- **How does a tendril coil around a support?** On touching a stick, auxin diffuses to the side away from contact, making that side grow faster so the tendril curls around the support.",
    "exam_tip_hi": "OMR का पक्का जोड़ा: **कोशिका विभाजन = साइटोकाइनिन**, **फल पकाना (गैसीय) = एथिलीन**, **पत्तियाँ मुरझाना = एब्सिसिक अम्ल**, **पराग नलिका का बीजांड की ओर बढ़ना = रसायनानुवर्तन**!",
    "exam_tip_en": "Guaranteed OMR pairs: **Cell division = Cytokinin**, **Fruit ripening (gas) = Ethylene**, **Leaf wilting = Abscisic acid**, **Pollen tube growth = Chemotropism**!",
    "glossary_terms": [
      {
        "term_hi": "प्रकाशानुवर्तन (Phototropism)",
        "term_en": "Phototropism",
        "pronunciation_hi": "फोटोट्रॉपिज्म",
        "definition_hi": "सूर्य के प्रकाश की दिशा के प्रति पौधे के भाग (तना) की दिशात्मक वृद्धि गति।",
        "definition_en": "Directional growth movement of a plant part (shoot) in response to sunlight."
      },
      {
        "term_hi": "रसायनानुवर्तन (Chemotropism)",
        "term_en": "Chemotropism",
        "pronunciation_hi": "कीमोट्रॉपिज्म",
        "definition_hi": "रासायनिक उद्दीपन के प्रति पौधे की वृद्धि (जैसे पराग नलिका का बीजांड की ओर बढ़ना)।",
        "definition_en": "Directional plant growth triggered by chemicals (e.g., pollen tube growing towards ovule)."
      }
    ],
    "quick_check": {
      "q_hi": "पौधों में एकमात्र गैसीय हार्मोन कौन-सा है जो फलों को पकाने में सहायक है?",
      "q_en": "Which is the only gaseous plant hormone responsible for fruit ripening?",
      "answer_hi": "एथिलीन (Ethylene)।",
      "answer_en": "Ethylene."
    }
  },
  {
    "id": "sci7-sec4-endocrine",
    "order": 4,
    "heading_hi": "4. मानव की अंतःस्रावी ग्रंथियाँ, हार्मोन एवं पुनर्भरण क्रियाविधि",
    "heading_en": "4. Human Endocrine Glands, Hormones & Feedback Mechanism",
    "analogy_hi": "अंतःस्रावी ग्रंथियों को शरीर का **डाक विभाग** समझें — ये सीधे रक्त में रासायनिक चिट्ठियाँ (**हार्मोन**) छोड़ती हैं! यदि अचानक रास्ते में पागल कुत्ता सामने आ जाए, तो **एड्रीनेलिन** हृदय की धड़कन व साँस तेज कर आपको \"लड़ो या भागो\" के लिए तैयार कर देता है; और **इंसुलिन** रक्त की शर्करा को संतुलित रखता है!",
    "analogy_en": "Endocrine glands act like the body’s **postal service** — releasing chemical letters (**hormones**) directly into the blood! Face sudden danger and **Adrenaline** races your heart and breathing for \"Fight or Flight\"; after meals, **Insulin** keeps blood sugar perfectly balanced!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "मानव की 6 प्रमुख अंतःस्रावी ग्रंथियाँ, हार्मोन एवं कमी से होने वाले रोग",
      "title_en": "6 Major Human Endocrine Glands, Hormones & Deficiency Disorders",
      "headers_hi": [
        "अंतःस्रावी ग्रंथि",
        "स्रावित हार्मोन",
        "मुख्य कार्य",
        "कमी / अधिकता का रोग"
      ],
      "headers_en": [
        "Endocrine Gland",
        "Hormone Secreted",
        "Primary Function",
        "Deficiency / Excess Disorder"
      ],
      "rows": [
        {
          "cells_hi": [
            "पीयूष ग्रंथि (मास्टर ग्रंथि)",
            "वृद्धि हार्मोन (GH)",
            "शरीर की वृद्धि व विकास का नियमन",
            "कमी → बौनापन; अधिकता → भीमकायता"
          ],
          "cells_en": [
            "Pituitary (Master Gland)",
            "Growth Hormone (GH)",
            "Regulates body growth & development",
            "Deficiency → Dwarfism; Excess → Gigantism"
          ]
        },
        {
          "cells_hi": [
            "थायरॉइड (अवटु ग्रंथि)",
            "थायरॉक्सिन (आयोडीन आवश्यक)",
            "कार्बोहाइड्रेट, प्रोटीन व वसा उपापचय का नियमन",
            "आयोडीन कमी → घेंघा / गलगंड (Goitre)"
          ],
          "cells_en": [
            "Thyroid Gland",
            "Thyroxine (needs Iodine)",
            "Regulates carbohydrate, protein & fat metabolism",
            "Iodine deficiency → Goitre (swollen neck)"
          ]
        },
        {
          "cells_hi": [
            "अग्न्याशय (मिश्रित ग्रंथि)",
            "इंसुलिन (Insulin)",
            "रक्त में शर्करा (ग्लूकोज) के स्तर को कम करना",
            "कमी → मधुमेह (Diabetes)"
          ],
          "cells_en": [
            "Pancreas (Mixed Gland)",
            "Insulin",
            "Lowers & regulates blood sugar level",
            "Deficiency → Diabetes"
          ]
        },
        {
          "cells_hi": [
            "अधिवृक्क (Adrenal)",
            "एड्रीनेलिन (आपातकालीन हार्मोन)",
            "हृदय गति, श्वसन व रक्त प्रवाह बढ़ाना (लड़ो या भागो)",
            "आपात स्थिति में त्वरित ऊर्जा आपूर्ति"
          ],
          "cells_en": [
            "Adrenal Gland",
            "Adrenaline (Emergency)",
            "Boosts heart rate, breathing & blood to muscles",
            "Prepares body for Fight or Flight"
          ]
        },
        {
          "cells_hi": [
            "वृषण (Testes — नर)",
            "टेस्टोस्टेरोन (Testosterone)",
            "शुक्राणु निर्माण व नर यौवनारंभ लक्षण (दाढ़ी, भारी आवाज)",
            "नर द्वितीयक लैंगिक लक्षण नियंत्रण"
          ],
          "cells_en": [
            "Testes (Male)",
            "Testosterone",
            "Sperm production & male puberty traits",
            "Controls male secondary sexual traits"
          ]
        },
        {
          "cells_hi": [
            "अंडाशय (Ovaries — मादा)",
            "एस्ट्रोजन व प्रोजेस्टेरोन",
            "अंडाणु निर्माण, मादा यौवनारंभ व ऋतुस्राव चक्र",
            "मादा द्वितीयक लैंगिक लक्षण नियंत्रण"
          ],
          "cells_en": [
            "Ovaries (Female)",
            "Oestrogen & Progesterone",
            "Ovum production, female puberty & menstrual cycle",
            "Controls female secondary sexual traits"
          ]
        }
      ]
    },
    "concept_md_hi": "### पुनर्भरण क्रियाविधि (Feedback Mechanism — BSEB 2M महत्वपूर्ण)\nहार्मोन का स्राव कितनी मात्रा में और कब होना है, इसका स्वचालित नियंत्रण **पुनर्भरण क्रियाविधि** द्वारा होता है।\n- **उदाहरण:** भोजन के बाद जब रक्त में शर्करा का स्तर बढ़ता है, तो अग्न्याशय की कोशिकाएँ इसे संसूचित कर अधिक **इंसुलिन** स्रावित करती हैं। जैसे ही रक्त शर्करा सामान्य स्तर पर गिरती है, इंसुलिन का स्राव स्वतः कम हो जाता है!\n\n### आयोडीन युक्त नमक खाने की सलाह क्यों दी जाती है?\nअवटु ग्रंथि (थायरॉइड) को **थायरॉक्सिन हार्मोन** बनाने के लिए **आयोडीन** अनिवार्य है। भोजन में आयोडीन की कमी से थायरॉक्सिन कम बनता है और गला फूलकर **घेंघा (Goitre)** रोग हो जाता है। इसलिए सरकार आयोडीन युक्त नमक के उपयोग की सलाह देती है।",
    "concept_md_en": "### Feedback Mechanism (Important BSEB 2M)\nThe timing and exact amount of hormone released are automatically regulated by **feedback mechanisms**.\n- **Example:** When blood sugar rises after a meal, pancreatic cells detect it and secrete more **insulin**. As blood sugar falls back to normal, insulin secretion is automatically reduced!\n\n### Why is Iodised Salt Advised in Our Diet?\nThe thyroid gland requires **iodine** to synthesise **thyroxine hormone**, which regulates metabolism. Iodine deficiency causes low thyroxine and swelling of the neck known as **Goitre**; hence iodised salt is strongly recommended.",
    "exam_tip_hi": "ध्यान दें: **पीयूष ग्रंथि (Pituitary)** को **मास्टर ग्रंथि** और **अग्न्याशय (Pancreas)** को **मिश्रित ग्रंथि** (एंजाइम + इंसुलिन हार्मोन दोनों बनाती है) कहा जाता है!",
    "exam_tip_en": "Key OMR titles: **Pituitary = Master gland**, **Pancreas = Mixed gland** (secretes both digestive enzymes and insulin)!",
    "glossary_terms": [
      {
        "term_hi": "पुनर्भरण क्रियाविधि (Feedback Mechanism)",
        "term_en": "Feedback Mechanism",
        "pronunciation_hi": "फीडबैक मैकेनिज्म",
        "definition_hi": "शरीर में हार्मोन की सटीक मात्रा व समय को स्वतः नियंत्रित करने की जैविक प्रणाली।",
        "definition_en": "Self-regulating biological mechanism controlling the timing and quantity of hormone secretion."
      },
      {
        "term_hi": "घेंघा रोग (Goitre)",
        "term_en": "Goitre",
        "pronunciation_hi": "गॉइटर",
        "definition_hi": "आयोडीन की कमी से थायरॉइड ग्रंथि के बढ़ने पर गले में सूजन आने वाला रोग।",
        "definition_en": "Swelling of the neck caused by enlarged thyroid gland due to iodine deficiency."
      }
    ],
    "quick_check": {
      "q_hi": "मधुमेह (Diabetes) के कुछ रोगियों की चिकित्सा इंसुलिन का इंजेक्शन देकर क्यों की जाती है?",
      "q_en": "Why are some diabetic patients treated with insulin injections?",
      "answer_hi": "क्योंकि उनका अग्न्याशय पर्याप्त इंसुलिन नहीं बनाता जिससे रक्त शर्करा खतरनाक रूप से बढ़ जाती है; इंसुलिन इसे नियंत्रित करता है।",
      "answer_en": "Because their pancreas secretes insufficient insulin, causing dangerously high blood sugar; insulin restores safe levels."
    }
  },
  {
    "id": "sci7-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (NCERT/SCERT बिहार) के संपूर्ण अभ्यास प्रश्नोत्तर",
    "heading_en": "5. Complete NCERT/SCERT Bihar Textbook Exercises & Solutions",
    "analogy_hi": "NCERT अध्याय 7 के सभी 12 अभ्यास प्रश्न — छुई-मुई बनाम टाँग की गति, ऑक्सिन प्रकाशानुवर्तन, सिनेप्स, मस्तिष्क सुरक्षा, और तंत्रिका बनाम हार्मोन नियंत्रण — सीधे बोर्ड में पूछे जाते हैं!",
    "analogy_en": "All 12 NCERT Ch 7 back exercises — Mimosa vs leg movement, auxin phototropism, synapse, brain protection, and nervous vs hormonal control — appear directly in BSEB exams!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "NCERT/SCERT अध्याय 7 — प्रमुख पाठ्यपुस्तक प्रश्नोत्तर समाधान",
      "title_en": "NCERT/SCERT Ch 7 — Key Textbook Exercise Solutions",
      "headers_hi": [
        "NCERT प्रश्न",
        "सटीक वैज्ञानिक उत्तर",
        "प्रमुख बिंदु"
      ],
      "headers_en": [
        "NCERT Question",
        "Accurate Scientific Answer",
        "Key Concept"
      ],
      "rows": [
        {
          "cells_hi": [
            "Q1 निम्न में कौन पादप हार्मोन है? (इंसुलिन/थायरॉक्सिन/एस्ट्रोजन/साइटोकाइनिन)",
            "साइटोकाइनिन (Cytokinin — कोशिका विभाजन)।",
            "अन्य तीनों जंतु (मानव) हार्मोन हैं"
          ],
          "cells_en": [
            "Q1 Which is a plant hormone? (Insulin/Thyroxine/Oestrogen/Cytokinin)",
            "Cytokinin (promotes cell division).",
            "The other three are animal hormones"
          ]
        },
        {
          "cells_hi": [
            "Q3 मस्तिष्क उत्तरदायी है: सोचने, हृदय स्पंदन, संतुलन या उपरोक्त सभी?",
            "उपरोक्त सभी (प्रमस्तिष्क=सोचना, मेडुला=हृदय, अनुमस्तिष्क=संतुलन)।",
            "केंद्रीय तंत्रिका तंत्र (CNS) का मुख्य अंग"
          ],
          "cells_en": [
            "Q3 The brain is responsible for: thinking, heartbeat, balance, or all?",
            "All of the above (Cerebrum, Medulla, Cerebellum).",
            "Master organ of Central Nervous System"
          ]
        },
        {
          "cells_hi": [
            "Q6 पादप में प्रकाशानुवर्तन किस प्रकार होता है?",
            "प्रकाश आने पर ऑक्सिन छाया वाले हिस्से में चला जाता है जिससे वह भाग अधिक लंबा होकर पौधे को धूप की ओर मोड़ देता है।",
            "ऑक्सिन (Auxin) द्वारा असमान वृद्धि"
          ],
          "cells_en": [
            "Q6 How does phototropism occur in plants?",
            "Auxin diffuses to the shaded side, elongating those cells faster and bending the shoot towards light.",
            "Differential elongation via Auxin"
          ]
        },
        {
          "cells_hi": [
            "Q10 छुई-मुई में गति और हमारी टाँग में होने वाली गति में क्या अंतर है?",
            "छुई-मुई में कोशिकाओं के जल परिवर्तन से धीमी गति (नसें नहीं); टाँग में तंत्रिका व पेशी प्रोटीन से तीव्र ऐच्छिक गति।",
            "पादप = जल दाब; जंतु = तंत्रिका + पेशी"
          ],
          "cells_en": [
            "Q10 Difference between Mimosa leaf movement and human leg movement?",
            "Mimosa bends by water turgor change (no nerves/muscles); leg moves rapidly via nerves & muscle proteins.",
            "Plant = turgor; Animal = nerves + muscles"
          ]
        },
        {
          "cells_hi": [
            "Q11 जंतुओं में तंत्रिका तथा हार्मोन क्रियाविधि की तुलना करें।",
            "तंत्रिका आवेग अत्यंत तीव्र पर सीमित कोशिकाओं तक; हार्मोन धीमे पर रक्त द्वारा शरीर की हर कोशिका तक दीर्घकालिक प्रभाव।",
            "विद्युत (तेज, अल्प) बनाम रासायनिक (धीमा, व्यापक)"
          ],
          "cells_en": [
            "Q11 Compare nervous and hormonal mechanisms in animals.",
            "Nervous impulses are fast & localised; hormones travel via blood slowly with widespread lasting effect.",
            "Electrical (fast) vs Chemical (widespread)"
          ]
        }
      ]
    },
    "concept_md_hi": "### NCERT प्रश्न 5, 7 व 8 के मुख्य उत्तर\n- **प्रश्न 5 (न्यूरॉन के कार्य):** द्रुमिका से संवेदी सूचना ग्रहण कर विद्युत आवेग के रूप में एक्सॉन व सिनेप्स द्वारा मस्तिष्क/मेरुरज्जु और पेशियों तक त्वरित संवहन।\n- **प्रश्न 7 (मेरुरज्जु आघात में कौन-से संकेत बाधित होंगे?):** प्रतिवर्ती क्रियाएँ तुरंत बाधित होंगी तथा शरीर व मस्तिष्क के बीच जाने वाले सभी तंत्रिका संदेश रुक जाएँगे।\n- **प्रश्न 8 (पादपों में रासायनिक समन्वय):** पौधों में संश्लेषित विशिष्ट रसायन (**पादप हार्मोन** — ऑक्सिन, जिबरेलिन, साइटोकाइनिन, एब्सिसिक अम्ल) विसरण द्वारा लक्ष्य भाग में पहुँचकर वृद्धि व विकास का समन्वय करते हैं।",
    "concept_md_en": "### Solutions to NCERT Q5, Q7 & Q8\n- **Q5 (Function of Neuron):** Receives sensory info via dendrites and transmits rapid electrical impulses along axon and synapses to CNS and muscles.\n- **Q7 (Signals disrupted by spinal cord injury):** Reflex actions and all nerve signals travelling between the brain and body parts below the injury are disrupted.\n- **Q8 (Chemical coordination in plants):** Plant hormones (auxin, gibberellin, cytokinin, ABA) diffuse from synthesis sites to target cells to regulate growth and responses.",
    "exam_tip_hi": "जब एड्रीनेलिन रुधिर में स्रावित होता है तो क्या होता है? 3 बिंदु लिखें: (1) हृदय की धड़कन तेज → पेशियों को अधिक $O_2$; (2) पाचन/त्वचा में रक्त प्रवाह कम → कंकाल पेशियों में अधिक; (3) श्वसन दर तेज!",
    "exam_tip_en": "When adrenaline enters blood, always write 3 effects: (1) Faster heartbeat → more $O_2$ to muscles; (2) Blood diverted from skin/gut to skeletal muscles; (3) Faster breathing!",
    "glossary_terms": [
      {
        "term_hi": "अनैच्छिक क्रिया (Involuntary Action)",
        "term_en": "Involuntary Action",
        "pronunciation_hi": "इनवॉलंटरी एक्शन",
        "definition_hi": "वे क्रियाएँ जिन पर हमारी इच्छा का नियंत्रण नहीं होता (जैसे हृदय स्पंदन, रक्तदाब, पाचन — मेडुला द्वारा नियंत्रित)।",
        "definition_en": "Automatic actions outside conscious willpower (heartbeat, BP, salivation — controlled by Medulla)."
      },
      {
        "term_hi": "मिश्रित ग्रंथि (Mixed Gland)",
        "term_en": "Mixed Gland",
        "pronunciation_hi": "मिक्स्ड ग्लैंड",
        "definition_hi": "अग्न्याशय (Pancreas) जो बहिःस्रावी (पाचक एंजाइम) तथा अंतःस्रावी (इंसुलिन हार्मोन) दोनों कार्य करता है।",
        "definition_en": "Pancreas, functioning as both exocrine (digestive enzymes) and endocrine (insulin hormone) gland."
      }
    ],
    "quick_check": {
      "q_hi": "आपातकालीन हार्मोन (\"लड़ो या भागो\" हार्मोन) किसे कहते हैं और यह किस ग्रंथि से निकलता है?",
      "q_en": "Which is the emergency (\"fight or flight\") hormone and which gland secretes it?",
      "answer_hi": "एड्रीनेलिन हार्मोन — अधिवृक्क ग्रंथि (Adrenal gland) से।",
      "answer_en": "Adrenaline — secreted by the Adrenal gland."
    }
  },
  {
    "id": "sci7-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड विगत वर्षों के प्रश्न (BSEB PYQ 2018–2025 मास्टर बैंक)",
    "heading_en": "6. Bihar Board Previous Years Questions (BSEB PYQ 2018–2025 Master Bank)",
    "analogy_hi": "अध्याय 7 से हर साल **सिनेप्स, इंसुलिन (मधुमेह), आयोडीन (घेंघा), पादप हार्मोन (ऑक्सिन/एथिलीन), न्यूरॉन चित्र और मानव मस्तिष्क** से 6 अंकों के प्रश्न पक्के आते हैं!",
    "analogy_en": "Every year Chapter 7 reliably delivers 6 marks from **synapse, insulin/diabetes, iodine/goitre, plant hormones, neuron diagram, and human brain**!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB कक्षा 10 विज्ञान अध्याय 7 — विगत वर्षों के प्रश्न (2018–2025)",
      "title_en": "BSEB Class 10 Science Ch 7 — Previous Year Questions (2018–2025)",
      "headers_hi": [
        "वर्ष व अंक",
        "पूछा गया प्रश्न",
        "सटीक बोर्ड उत्तर कुंजी"
      ],
      "headers_en": [
        "Year & Marks",
        "Asked Question",
        "Exact Board Answer Key"
      ],
      "rows": [
        {
          "cells_hi": [
            "BSEB 2025 (1M)",
            "दो तंत्रिका कोशिका के मध्य खाली स्थान को क्या कहते हैं?",
            "सिनेप्स (Synapse)"
          ],
          "cells_en": [
            "BSEB 2025 (1M)",
            "The gap between two neurons is called:",
            "Synapse"
          ]
        },
        {
          "cells_hi": [
            "BSEB 2024 (1M)",
            "इंसुलिन की कमी से कौन-सा रोग होता है?",
            "मधुमेह (Diabetes)"
          ],
          "cells_en": [
            "BSEB 2024 (1M)",
            "Deficiency of insulin causes which disease?",
            "Diabetes"
          ]
        },
        {
          "cells_hi": [
            "BSEB 2024 (1M)",
            "गॉइटर अथवा घेंघा रोग किसकी कमी से पनपता है?",
            "आयोडीन की कमी से (थायरॉक्सिन कम)"
          ],
          "cells_en": [
            "BSEB 2024 (1M)",
            "Goitre develops due to deficiency of:",
            "Iodine (low thyroxine)"
          ]
        },
        {
          "cells_hi": [
            "BSEB 2023 (1M)",
            "फल पकाने वाला गैसीय पादप हार्मोन कौन-सा है?",
            "एथिलीन (Ethylene)"
          ],
          "cells_en": [
            "BSEB 2023 (1M)",
            "Which gaseous plant hormone ripens fruits?",
            "Ethylene"
          ]
        },
        {
          "cells_hi": [
            "BSEB 2022 (1M)",
            "मास्टर ग्रंथि किसे कहा जाता है?",
            "पीयूष ग्रंथि (Pituitary gland)"
          ],
          "cells_en": [
            "BSEB 2022 (1M)",
            "Which gland is called the Master Gland?",
            "Pituitary gland"
          ]
        },
        {
          "cells_hi": [
            "BSEB 2021 (1M)",
            "नर हार्मोन कौन-सा है? (टेस्टोस्टेरोन/एस्ट्रोजन/प्रोजेस्टेरोन)",
            "टेस्टोस्टेरोन (Testosterone — वृषण द्वारा)"
          ],
          "cells_en": [
            "BSEB 2021 (1M)",
            "Which is the male sex hormone?",
            "Testosterone (secreted by testes)"
          ]
        },
        {
          "cells_hi": [
            "BSEB 2020 (2M)",
            "आयोडीन युक्त नमक के उपयोग की सलाह क्यों दी जाती है?",
            "थायरॉक्सिन संश्लेषण हेतु आयोडीन आवश्यक है; कमी से घेंघा रोग होता है।"
          ],
          "cells_en": [
            "BSEB 2020 (2M)",
            "Why is iodised salt recommended?",
            "Iodine is needed for thyroxine synthesis; deficiency causes goitre."
          ]
        },
        {
          "cells_hi": [
            "BSEB 2019 (5M)",
            "तंत्रिका कोशिका (न्यूरॉन) का स्वच्छ नामांकित चित्र बनाएँ तथा इसके कार्य लिखें।",
            "द्रुमिका, कोशिकाकाय, केंद्रक, एक्सॉन, मायलिन व तंत्रिका अंतिम सिरा + कार्य"
          ],
          "cells_en": [
            "BSEB 2019 (5M)",
            "Draw a clean labelled diagram of a Neuron and explain its functions.",
            "Dendrite, cell body, nucleus, axon, myelin, nerve ending + functions"
          ]
        }
      ]
    },
    "concept_md_hi": "### 2026 बोर्ड परीक्षा संभावित हाई-यील्ड प्रश्न\n1. **1M OMR:** सिनेप्स, मधुमेह (इंसुलिन), घेंघा (आयोडीन), पीयूष (मास्टर ग्रंथि), अनुमस्तिष्क (संतुलन), एथिलीन (फल पकाना), एब्सिसिक अम्ल (वृद्धि संदमक)।\n2. **2M लघु:** प्रतिवर्ती क्रिया और टहलने में अंतर; पादप हार्मोन क्या हैं (दो उदाहरण व कार्य); मधुमेह में इंसुलिन की भूमिका।\n3. **5M दीर्घ:** (i) तंत्रिका कोशिका (न्यूरॉन) की संरचना व कार्य चित्र सहित; या (ii) मानव मस्तिष्क के तीनों भागों की संरचना व कार्यों का वर्णन।",
    "concept_md_en": "### High-Yield Predicted Questions for 2026\n1. **1M OMR:** Synapse, Diabetes (insulin), Goitre (iodine), Pituitary (master gland), Cerebellum (balance), Ethylene, Abscisic acid.\n2. **2M Short:** Reflex action vs walking; plant hormones with 2 examples; role of insulin in diabetes.\n3. **5M Long:** (i) Structure & function of a Neuron with diagram; or (ii) 3 parts of the Human Brain and their functions.",
    "exam_tip_hi": "न्यूरॉन (अध्याय 7) और नेफ्रॉन (अध्याय 6) — परीक्षा हॉल में प्रश्न दो बार पढ़कर ही चित्र बनाएँ, दोनों के नाम मिलते-जुलते होने से अक्सर छात्र उल्टा चित्र बना देते हैं!",
    "exam_tip_en": "Read the question twice before drawing! Students often confuse **Neuron** (Ch 7 nerve cell) with **Nephron** (Ch 6 kidney unit).",
    "glossary_terms": [
      {
        "term_hi": "एड्रीनेलिन (Adrenaline)",
        "term_en": "Adrenaline",
        "pronunciation_hi": "एड्रीनेलिन",
        "definition_hi": "अधिवृक्क ग्रंथि से स्रावित आपातकालीन हार्मोन जो संकट के समय शरीर को लड़ने या भागने हेतु तैयार करता है।",
        "definition_en": "Emergency hormone from adrenal glands preparing the body for fight or flight."
      },
      {
        "term_hi": "मधुमेह (Diabetes)",
        "term_en": "Diabetes",
        "pronunciation_hi": "डायबिटीज",
        "definition_hi": "अग्न्याशय से इंसुलिन की कमी के कारण रक्त में शर्करा (ग्लूकोज) का स्तर बढ़ जाने का रोग।",
        "definition_en": "Disorder caused by insufficient insulin secretion leading to high blood sugar levels."
      }
    ],
    "quick_check": {
      "q_hi": "कौन-सा पादप हार्मोन वृद्धि को संदमित (रोकता) है और पत्तियों को मुरझाता है?",
      "q_en": "Which plant hormone inhibits growth and causes wilting of leaves?",
      "answer_hi": "एब्सिसिक अम्ल (Abscisic Acid / ABA)।",
      "answer_en": "Abscisic Acid (ABA)."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "Synapse",
      "fact_hi": "दो न्यूरॉन के बीच खाली स्थान को सिनेप्स कहते हैं (विद्युत → रासायनिक → विद्युत)।",
      "fact_en": "Gap between two neurons is Synapse (electrical → chemical → electrical)."
    },
    {
      "tag": "Brain Triad",
      "fact_hi": "सोचना = प्रमस्तिष्क; संतुलन = अनुमस्तिष्क; रक्तदाब/उल्टी = मेडुला।",
      "fact_en": "Thinking = Cerebrum; Balance = Cerebellum; BP/Vomiting = Medulla."
    },
    {
      "tag": "5 Phytohormones",
      "fact_hi": "ऑक्सिन, जिबरेलिन, साइटोकाइनिन (वृद्धि); एब्सिसिक अम्ल (रोधी); एथिलीन (गैसीय फल पकाना)।",
      "fact_en": "Auxin, Gibberellin, Cytokinin (promoters); ABA (inhibitor); Ethylene (gas ripener)."
    },
    {
      "tag": "Endocrine",
      "fact_hi": "आयोडीन कमी = घेंघा; इंसुलिन कमी = मधुमेह; पीयूष = मास्टर ग्रंथि।",
      "fact_en": "Iodine lack = Goitre; Insulin lack = Diabetes; Pituitary = Master gland."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "प्रमस्तिष्क (Cerebrum) और अनुमस्तिष्क (Cerebellum) के कार्य आपस में बदल देना।",
      "mistake_en": "Swapping functions of Cerebrum and Cerebellum.",
      "fix_hi": "प्रमस्तिष्क (अग्र) = सोचना/बुद्धि/स्मृति; अनुमस्तिष्क (पश्च) = शरीर का संतुलन व संस्थिति।",
      "fix_en": "Cerebrum (forebrain) = thinking/memory; Cerebellum (hindbrain) = balance & posture."
    },
    {
      "mistake_hi": "प्रतिवर्ती क्रिया का केंद्र मस्तिष्क लिख देना।",
      "mistake_en": "Writing that the brain controls reflex arcs.",
      "fix_hi": "प्रतिवर्ती चाप का त्वरित नियंत्रण **मेरुरज्जु (Spinal Cord)** द्वारा होता है।",
      "fix_en": "Reflex arcs are formed and executed by the **Spinal Cord**."
    },
    {
      "mistake_hi": "साइटोकाइनिन को जंतु हार्मोन या इंसुलिन को पादप हार्मोन समझ लेना।",
      "mistake_en": "Confusing plant hormones with human endocrine hormones.",
      "fix_hi": "पादप हार्मोन केवल 5 हैं (ऑक्सिन, जिबरेलिन, साइटोकाइनिन, ABA, एथिलीन); इंसुलिन/थायरॉक्सिन मानव हार्मोन हैं।",
      "fix_en": "The 5 phytohormones are Auxin, Gibberellin, Cytokinin, ABA, Ethylene; Insulin/Thyroxine are human hormones."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "न्यूरॉन संरचना, सिनेप्स व प्रतिवर्ती चाप",
      "topic_en": "Neuron Structure, Synapse & Reflex Arc",
      "years": [
        "2019",
        "2021",
        "2023",
        "2025"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "पादप हार्मोन व अनुवर्तन गतियाँ",
      "topic_en": "Plant Hormones & Tropic Movements",
      "years": [
        "2020",
        "2022",
        "2023",
        "2025"
      ],
      "expected_marks": 2
    },
    {
      "topic_hi": "अंतःस्रावी ग्रंथियाँ (थायरॉक्सिन/घेंघा, इंसुलिन/मधुमेह, एड्रीनेलिन)",
      "topic_en": "Endocrine Glands (Goitre, Diabetes, Adrenaline)",
      "years": [
        "2020",
        "2021",
        "2024",
        "2025"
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
  'bseb-10-sci-ch7',
  3,
  'विद्यार्थी न्यूरॉन व सिनेप्स का नामांकित चित्र बना सकेंगे, प्रतिवर्ती चाप व मानव मस्तिष्क के तीनों भागों के कार्य बता सकेंगे तथा पादप व जंतु हार्मोनों की सटीक तालिका याद कर सकेंगे।',
  'Students will draw a labelled neuron, trace reflex arcs, distinguish brain regions, and master both plant and human endocrine hormones.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "पीरियड 1: न्यूरॉन चित्र, सिनेप्स व प्रतिवर्ती चाप",
    "phase_en": "Period 1: Neuron Diagram, Synapse & Reflex Arc",
    "teacher_action_hi": "गर्म तवे से हाथ हटने के अनुभव से शुरुआत करें। श्यामपट्ट पर न्यूरॉन का सरल चित्र (द्रुमिका→कोशिकाकाय→एक्सॉन→सिनेप्स) व प्रतिवर्ती चाप का 5-चरणीय फ्लोचार्ट बनाएँ।",
    "teacher_action_en": "Begin with touching a hot tawa. Draw a clean neuron and the 5-step reflex arc flowchart on the board.",
    "student_check_hi": "अचानक प्रश्न: \"सिनेप्स पर विद्युत आवेग किस रूप में बदलकर आगे बढ़ता है?\"",
    "student_check_en": "Cold-call check: \"In what form does a nerve impulse cross a synapse?\""
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "पीरियड 2: मानव मस्तिष्क के भाग व पादप हार्मोन",
    "phase_en": "Period 2: Human Brain Parts & Plant Hormones",
    "teacher_action_hi": "मस्तिष्क के 3 भाग (प्रमस्तिष्क, अनुमस्तिष्क, मेडुला) के एक-एक जीवंत उदाहरण दें। छुई-मुई बनाम सूरजमुखी की तुलना से 5 पादप हार्मोन व 4 अनुवर्तन समझाएँ।",
    "teacher_action_en": "Teach Forebrain, Midbrain, and Hindbrain (Cerebellum, Medulla, Pons) with real actions, then explain the 5 phytohormones and 4 tropisms.",
    "student_check_hi": "त्वरित जाँच: \"सीधी रेखा में चलना और उल्टी आना क्रमशः मस्तिष्क के किन भागों से नियंत्रित हैं?\"",
    "student_check_en": "Quick check: \"Walking in a straight line and vomiting are controlled by which brain parts?\""
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "पीरियड 3: मानव अंतःस्रावी ग्रंथियाँ, पुनर्भरण व BSEB क्विज",
    "phase_en": "Period 3: Human Endocrine Glands, Feedback & BSEB Quiz",
    "teacher_action_hi": "सिर से नीचे क्रम में पीयूष, थायरॉइड, अग्न्याशय, अधिवृक्क व जनन ग्रंथियों की सारणी बोर्ड पर भरवाएँ। आयोडीन युक्त नमक व इंसुलिन पुनर्भरण समझाकर मौखिक OMR अभ्यास कराएँ।",
    "teacher_action_en": "Fill a head-to-toe table of pituitary, thyroid, pancreas, adrenal, and gonads on the board. Explain iodised salt and insulin feedback before a 5-min quiz.",
    "student_check_hi": "अंतिम जाँच: \"मास्टर ग्रंथि और मिश्रित ग्रंथि किन दो ग्रंथियों को कहते हैं?\"",
    "student_check_en": "Exit check: \"Which two glands are called the Master gland and the Mixed gland?\""
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "तंत्रिका तंत्र व मस्तिष्क बॉक्स",
    "heading_en": "Nervous System & Brain Box",
    "points_hi": [
      "प्रतिवर्ती चाप: ग्राही → संवेदी न्यूरॉन → मेरुरज्जु → प्रेरक न्यूरॉन → पेशी",
      "प्रमस्तिष्क (सोचना/स्मृति) · अनुमस्तिष्क (संतुलन) · मेडुला (BP/लार/उल्टी)"
    ],
    "points_en": [
      "Reflex arc: Receptor → Sensory neuron → Spinal cord → Motor neuron → Muscle",
      "Cerebrum (thinking) · Cerebellum (balance) · Medulla (BP/salivation/vomiting)"
    ]
  },
  {
    "heading_hi": "पादप व जंतु हार्मोन सारणी",
    "heading_en": "Plant & Animal Hormones Box",
    "points_hi": [
      "पादप: ऑक्सिन, जिबरेलिन, साइटोकाइनिन, एब्सिसिक अम्ल (रोधी), एथिलीन (फल पकाना)",
      "मानव: पीयूष (GH), थायरॉइड (थायरॉक्सिन/आयोडीन), अग्न्याशय (इंसुलिन), अधिवृक्क (एड्रीनेलिन)"
    ],
    "points_en": [
      "Plant: Auxin, Gibberellin, Cytokinin, ABA (inhibitor), Ethylene (fruit ripening)",
      "Human: Pituitary (GH), Thyroid (Thyroxine/Iodine), Pancreas (Insulin), Adrenal (Adrenaline)"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "शून्य-लागत \"स्केल कैच (प्रतिक्रिया समय)\" खेल",
    "title_en": "Zero-Cost \"Ruler Catch (Reaction Time)\" Activity",
    "materials_hi": "केवल एक 30 सेमी का प्लास्टिक/लकड़ी का स्केल (फुट्टा)।",
    "materials_en": "One 30 cm classroom ruler.",
    "steps_hi": "जोड़ी में छात्र A स्केल को शून्य नीचे रखकर अचानक छोड़े और छात्र B उसे पकड़ने की कोशिश करे। इस प्रयोग से संवेदी ग्राही (आँख) → मस्तिष्क → प्रेरक न्यूरॉन (हाथ) की गति समझाएँ।",
    "steps_en": "In pairs, Student A drops a ruler unpredictably while Student B catches it. Discuss the rapid eye → brain → motor neuron → hand pathway."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "5 पादप हार्मोनों और 6 मानव अंतःस्रावी ग्रंथियों के नाम व 1-1 कार्य सारणीबद्ध करें।",
    "task_en": "Tabulate 5 plant hormones and 6 human endocrine glands with 1 function each."
  },
  {
    "level": "BOARD",
    "task_hi": "न्यूरॉन का स्वच्छ नामांकित चित्र बनाएँ तथा बताएँ कि आयोडीन युक्त नमक क्यों आवश्यक है?",
    "task_en": "Draw a neat labelled neuron and explain why iodised salt is essential."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "इंसुलिन के उदाहरण से पुनर्भरण क्रियाविधि समझाएँ तथा प्रतिवर्ती क्रिया व टहलने में 3 अंतर लिखें।",
    "task_en": "Explain the feedback mechanism using insulin and write 3 differences between reflex action and walking."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र सोचते हैं कि छुई-मुई की पत्ती में भी हमारी तरह नसें होती हैं।",
    "misconception_en": "Students assume Mimosa leaves contain nerves like animals.",
    "correction_hi": "पौधों में कोई तंत्रिका ऊतक नहीं होता; छुई-मुई में कोशिकाओं से जल निकलकर स्फीति (Turgor) बदलने से पत्ती झुकती है।",
    "correction_en": "Plants have no nervous tissue; Mimosa leaflets fold by rapidly changing water content in cells."
  },
  {
    "misconception_hi": "छात्र सोचते हैं कि न्यूरॉन में आवेग दोनों दिशाओं में चलता है।",
    "misconception_en": "Students think impulses travel both ways inside a neuron.",
    "correction_hi": "सिनेप्स के कारण आवेग हमेशा एकदिशीय होता है: द्रुमिका → कोशिकाकाय → एक्सॉन → अगला न्यूरॉन।",
    "correction_en": "Synapses ensure strictly one-way flow: dendrite → cell body → axon → next dendrite."
  },
  {
    "misconception_hi": "छात्र घेंघा और मधुमेह के हार्मोन उलट देते हैं।",
    "misconception_en": "Students mix up hormones causing goitre and diabetes.",
    "correction_hi": "घेंघा = थायरॉक्सिन (आयोडीन कमी); मधुमेह = इंसुलिन (अग्न्याशय कमी)।",
    "correction_en": "Goitre = Thyroxine (iodine deficiency); Diabetes = Insulin (pancreas deficiency)."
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
    '10000022-0007-4000-8000-000000000001', 'bseb-10-sci', 'bseb-10-sci-ch7', 'Brain Parts Flashcard', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2024',
    'मानव मस्तिष्क के तीनों प्रमुख भागों के सटीक कार्य याद करें।',
    'Memorise the exact roles of the 3 main parts of the human brain.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "प्रमस्तिष्क (Cerebrum), अनुमस्तिष्क (Cerebellum) और मेडुला (Medulla) के मुख्य कार्य क्या हैं?",
  "front_en": "What are the key functions of Cerebrum, Cerebellum, and Medulla?",
  "back_hi": "प्रमस्तिष्क = सोचना, बुद्धि, स्मृति · अनुमस्तिष्क = शरीर संतुलन व संस्थिति · मेडुला = अनैच्छिक क्रियाएँ (रक्तदाब, लार, वमन)",
  "back_en": "Cerebrum = Thinking, intelligence, memory · Cerebellum = Posture & balance · Medulla = Involuntary actions (BP, salivation, vomiting)",
  "pronunciation_hi": "सेरिब्रम, सेरिबेलम, मेडुला ऑब्लॉन्गाटा",
  "mnemonic_hi": "प्र = पढ़ाई/सोचना; अनु = अनुशासन/संतुलन; मे = मेडुला/मशीन (अनैच्छिक BP/उल्टी)!",
  "mnemonic_en": "Cerebrum = Smart thinking; Cerebellum = Balance (bell); Medulla = Automatic vitals!"
}$json$::jsonb,
    true
  ),
  (
    '10000022-0007-4000-8000-000000000002', 'bseb-10-sci', 'bseb-10-sci-ch7', 'Endocrine Disorders Flashcard', 'PRACTICE', 'FLASHCARD', 'BOARD', 'BSEB 2025',
    '4 प्रमुख मानव हार्मोन और उनकी कमी से होने वाले रोग तुरंत दोहराएँ।',
    'Quickly revise 4 key human hormones and their deficiency disorders.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "वृद्धि हार्मोन, थायरॉक्सिन, इंसुलिन और एड्रीनेलिन किस ग्रंथि से निकलते हैं और इनका महत्व क्या है?",
  "front_en": "Name the glands and roles of Growth Hormone, Thyroxine, Insulin, and Adrenaline.",
  "back_hi": "GH (पीयूष) → कमी से बौनापन · थायरॉक्सिन (थायरॉइड) → आयोडीन कमी से घेंघा · इंसुलिन (अग्न्याशय) → कमी से मधुमेह · एड्रीनेलिन (अधिवृक्क) → आपातकाल",
  "back_en": "GH (Pituitary) → Dwarfism · Thyroxine (Thyroid) → Goitre · Insulin (Pancreas) → Diabetes · Adrenaline (Adrenal) → Fight or Flight",
  "pronunciation_hi": "पिट्यूटरी, थायरॉक्सिन, इंसुलिन, एड्रीनेलिन",
  "mnemonic_hi": "पीयूष = मास्टर; थायरॉइड = आयोडीन/घेंघा; अग्न्याशय = इंसुलिन/शुगर; अधिवृक्क = इमरजेंसी!",
  "mnemonic_en": "Pituitary = Master; Thyroid = Goitre; Pancreas = Diabetes; Adrenal = Emergency!"
}$json$::jsonb,
    true
  ),
  (
    '10000022-0007-4000-8000-000000000003', 'bseb-10-sci', 'bseb-10-sci-ch7', 'Hormones Match', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2023',
    'प्रमुख पादप एवं मानव हार्मोनों को उनके सही कार्य से मिलाएँ:',
    'Match each plant or human hormone with its exact function:',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "बाएँ स्तंभ के हार्मोन को दाएँ स्तंभ के सही कार्य से जोड़ें",
  "instruction_en": "Pair each hormone on the left with its function on the right",
  "pairs": [
    {
      "id": "p1",
      "left_hi": "ऑक्सिन (Auxin)",
      "left_en": "Auxin",
      "right_hi": "प्रकाशानुवर्तन व शीर्ष वृद्धि",
      "right_en": "Phototropism & shoot elongation"
    },
    {
      "id": "p2",
      "left_hi": "साइटोकाइनिन (Cytokinin)",
      "left_en": "Cytokinin",
      "right_hi": "कोशिका विभाजन को प्रेरित करना",
      "right_en": "Promotes rapid cell division"
    },
    {
      "id": "p3",
      "left_hi": "एब्सिसिक अम्ल (ABA)",
      "left_en": "Abscisic Acid (ABA)",
      "right_hi": "वृद्धि रोकना व पत्तियाँ मुरझाना",
      "right_en": "Inhibits growth & wilts leaves"
    },
    {
      "id": "p4",
      "left_hi": "इंसुलिन (Insulin)",
      "left_en": "Insulin",
      "right_hi": "रक्त शर्करा नियंत्रण (मधुमेह बचाव)",
      "right_en": "Controls blood sugar (prevents diabetes)"
    },
    {
      "id": "p5",
      "left_hi": "थायरॉक्सिन (Thyroxine)",
      "left_en": "Thyroxine",
      "right_hi": "उपापचय नियमन व घेंघा से बचाव",
      "right_en": "Regulates metabolism & prevents goitre"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000022-0007-4000-8000-000000000004', 'bseb-10-sci', 'bseb-10-sci-ch7', 'Neuron Labeling', 'PRACTICE', 'DIAGRAM_LABEL', 'BOARD', 'BSEB 2024',
    'तंत्रिका कोशिका (न्यूरॉन) के चित्र में अंकित भाग (1), (2), (3) और (4) को पहचानें:',
    'Identify labeled parts (1), (2), (3), and (4) in the neuron diagram:',
    NULL, NULL,
    'बाईं ओर शाखित द्रुमिकाएँ हैं, बीच में कोशिकाकाय व केंद्रक, लंबा तंतु एक्सॉन और दाईं ओर अंतिम सिरा।', 'Left branches are dendrites, centre is cell body/nucleus, long fibre is axon, right end is nerve ending.',
    '(1) द्रुमिका (Dendrite), (2) कोशिकाकाय व केंद्रक, (3) तंत्रिकाक्ष (Axon), (4) तंत्रिका का अंतिम सिरा।', '(1) Dendrite, (2) Cell body & Nucleus, (3) Axon, (4) Nerve ending.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "DIAGRAM_LABEL",
  "instruction_hi": "न्यूरॉन के चारों बिंदुओं (1–4) का सही नाम चुनें",
  "instruction_en": "Pick the correct label for each part of the neuron (1–4)",
  "diagram": {
    "type": "SVG_DIAGRAM",
    "title_hi": "तंत्रिका कोशिका (न्यूरॉन) नामांकन",
    "title_en": "Label the Structure of a Neuron",
    "caption_hi": "आवेग बाएँ (1) से दाएँ (4) की ओर प्रवाहित होता है।",
    "caption_en": "Impulse travels left to right from (1) to (4).",
    "viewBox": "0 0 560 220",
    "elements": [
      {
        "kind": "circle",
        "cx": 140,
        "cy": 110,
        "r": 36,
        "fill": "#DBEAFE",
        "stroke": "#1E3A8A",
        "strokeWidth": 2.5
      },
      {
        "kind": "circle",
        "cx": 140,
        "cy": 110,
        "r": 12,
        "fill": "#1E3A8A"
      },
      {
        "kind": "line",
        "x1": 108,
        "y1": 92,
        "x2": 55,
        "y2": 60,
        "stroke": "#1E3A8A",
        "strokeWidth": 3
      },
      {
        "kind": "line",
        "x1": 104,
        "y1": 110,
        "x2": 45,
        "y2": 110,
        "stroke": "#1E3A8A",
        "strokeWidth": 3
      },
      {
        "kind": "line",
        "x1": 108,
        "y1": 128,
        "x2": 55,
        "y2": 160,
        "stroke": "#1E3A8A",
        "strokeWidth": 3
      },
      {
        "kind": "line",
        "x1": 176,
        "y1": 110,
        "x2": 430,
        "y2": 110,
        "stroke": "#D97706",
        "strokeWidth": 5
      },
      {
        "kind": "rect",
        "x": 205,
        "y": 98,
        "width": 52,
        "height": 24,
        "rx": 8,
        "fill": "#FEF3C7",
        "stroke": "#D97706",
        "strokeWidth": 1.5
      },
      {
        "kind": "rect",
        "x": 275,
        "y": 98,
        "width": 52,
        "height": 24,
        "rx": 8,
        "fill": "#FEF3C7",
        "stroke": "#D97706",
        "strokeWidth": 1.5
      },
      {
        "kind": "rect",
        "x": 345,
        "y": 98,
        "width": 52,
        "height": 24,
        "rx": 8,
        "fill": "#FEF3C7",
        "stroke": "#D97706",
        "strokeWidth": 1.5
      },
      {
        "kind": "line",
        "x1": 430,
        "y1": 110,
        "x2": 495,
        "y2": 75,
        "stroke": "#059669",
        "strokeWidth": 3
      },
      {
        "kind": "line",
        "x1": 430,
        "y1": 110,
        "x2": 500,
        "y2": 110,
        "stroke": "#059669",
        "strokeWidth": 3
      },
      {
        "kind": "line",
        "x1": 430,
        "y1": 110,
        "x2": 495,
        "y2": 145,
        "stroke": "#059669",
        "strokeWidth": 3
      },
      {
        "kind": "circle",
        "cx": 62,
        "cy": 110,
        "r": 8,
        "fill": "#DC2626"
      },
      {
        "kind": "circle",
        "cx": 140,
        "cy": 110,
        "r": 8,
        "fill": "#1E3A8A"
      },
      {
        "kind": "circle",
        "cx": 300,
        "cy": 110,
        "r": 8,
        "fill": "#D97706"
      },
      {
        "kind": "circle",
        "cx": 498,
        "cy": 110,
        "r": 8,
        "fill": "#059669"
      },
      {
        "kind": "label",
        "x": 62,
        "y": 185,
        "text_hi": "(1)",
        "text_en": "(1)",
        "fill": "#DC2626",
        "fontSize": 13,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "label",
        "x": 140,
        "y": 185,
        "text_hi": "(2)",
        "text_en": "(2)",
        "fill": "#1E3A8A",
        "fontSize": 13,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "label",
        "x": 300,
        "y": 185,
        "text_hi": "(3)",
        "text_en": "(3)",
        "fill": "#D97706",
        "fontSize": 13,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "label",
        "x": 498,
        "y": 185,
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
      "x": 62,
      "y": 110,
      "label_code": "1",
      "answer_hi": "द्रुमिका (Dendrite)",
      "answer_en": "Dendrite",
      "options_hi": [
        "द्रुमिका (Dendrite)",
        "कोशिकाकाय व केंद्रक",
        "तंत्रिकाक्ष (Axon)",
        "तंत्रिका का अंतिम सिरा"
      ],
      "options_en": [
        "Dendrite",
        "Cell Body & Nucleus",
        "Axon",
        "Nerve Ending"
      ]
    },
    {
      "id": "h2",
      "x": 140,
      "y": 110,
      "label_code": "2",
      "answer_hi": "कोशिकाकाय व केंद्रक",
      "answer_en": "Cell Body & Nucleus",
      "options_hi": [
        "द्रुमिका (Dendrite)",
        "कोशिकाकाय व केंद्रक",
        "तंत्रिकाक्ष (Axon)",
        "तंत्रिका का अंतिम सिरा"
      ],
      "options_en": [
        "Dendrite",
        "Cell Body & Nucleus",
        "Axon",
        "Nerve Ending"
      ]
    },
    {
      "id": "h3",
      "x": 300,
      "y": 110,
      "label_code": "3",
      "answer_hi": "तंत्रिकाक्ष (Axon)",
      "answer_en": "Axon",
      "options_hi": [
        "द्रुमिका (Dendrite)",
        "कोशिकाकाय व केंद्रक",
        "तंत्रिकाक्ष (Axon)",
        "तंत्रिका का अंतिम सिरा"
      ],
      "options_en": [
        "Dendrite",
        "Cell Body & Nucleus",
        "Axon",
        "Nerve Ending"
      ]
    },
    {
      "id": "h4",
      "x": 498,
      "y": 110,
      "label_code": "4",
      "answer_hi": "तंत्रिका का अंतिम सिरा",
      "answer_en": "Nerve Ending",
      "options_hi": [
        "द्रुमिका (Dendrite)",
        "कोशिकाकाय व केंद्रक",
        "तंत्रिकाक्ष (Axon)",
        "तंत्रिका का अंतिम सिरा"
      ],
      "options_en": [
        "Dendrite",
        "Cell Body & Nucleus",
        "Axon",
        "Nerve Ending"
      ]
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000022-0007-4000-8000-000000000005', 'bseb-10-sci', 'bseb-10-sci-ch7', 'Reflex Arc Order', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB 2023',
    'प्रतिवर्ती चाप (Reflex Arc) में आवेग के सही क्रम को सजाएँ:',
    'Arrange the tokens in exact sequence to trace a Reflex Arc:',
    NULL, NULL,
    'ग्राही से संवेदी न्यूरॉन, फिर मेरुरज्जु, फिर प्रेरक न्यूरॉन और अंत में पेशी।', 'Receptor to sensory neuron, to spinal cord, to motor neuron, and finally effector muscle.',
    'सही प्रतिवर्ती चाप: ग्राही → संवेदी न्यूरॉन → मेरुरज्जु → प्रेरक न्यूरॉन → पेशी।', 'Exact reflex arc: Receptor → Sensory neuron → Spinal cord → Motor neuron → Muscle.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "प्रतिवर्ती चाप का सही क्रम बनाएँ",
  "prompt_en": "Assemble the Reflex Arc pathway",
  "grammar_formula": "Receptor → Sensory Neuron → Spinal Cord → Motor Neuron → Muscle",
  "tokens": [
    "ग्राही",
    "→",
    "संवेदी न्यूरॉन",
    "→",
    "मेरुरज्जु",
    "→",
    "प्रेरक न्यूरॉन",
    "→",
    "पेशी"
  ],
  "distractors": [
    "अग्न्याशय",
    "थायरॉइड",
    "वृक्क"
  ],
  "correct_sentence": "ग्राही → संवेदी न्यूरॉन → मेरुरज्जु → प्रेरक न्यूरॉन → पेशी",
  "pronunciation_hi": "ग्राही से संवेदी न्यूरॉन से मेरुरज्जु से प्रेरक न्यूरॉन से पेशी"
}$json$::jsonb,
    true
  ),
  (
    '10000022-0007-4000-8000-000000000006', 'bseb-10-sci', 'bseb-10-sci-ch7', 'Goitre & Iodised Salt Clinic', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2024',
    'स्वास्थ्य शिविर में एक व्यक्ति के गले के सामने सूजन (घेंघा रोग) देखी गई। चिकित्सक किस खनिज और हार्मोन की कमी का निदान करेंगे?',
    'At a rural health camp, a patient shows visible swelling in the front of the neck (Goitre). Which deficiency will the doctor diagnose?',
    NULL, NULL,
    'गले में स्थित अवटु (थायरॉइड) ग्रंथि को अपना हार्मोन बनाने के लिए एक विशेष तत्व चाहिए।', 'The thyroid gland in the neck requires a specific mineral to synthesise its hormone.',
    'आयोडीन की कमी से थायरॉइड ग्रंथि पर्याप्त थायरॉक्सिन नहीं बना पाती और फूल जाती है (घेंघा रोग); आयोडीन युक्त नमक इसका सरल उपचार है।', 'Iodine deficiency lowers thyroxine production causing thyroid enlargement (Goitre); prevented by iodised salt.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "PROMPT_BUILDER",
  "scene_title_hi": "प्राथमिक स्वास्थ्य केंद्र — हार्मोन निदान लैब",
  "scene_title_en": "Primary Health Centre — Hormone Diagnosis Lab",
  "prompt_hi": "रोगी के गले में सूजन (घेंघा) है। सही हार्मोन, खनिज कमी और आहार सलाह चुनें:",
  "prompt_en": "The patient has a swollen neck (Goitre). Select the exact hormone, deficiency, and dietary advice:",
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "इंसुलिन की कमी — अधिक मीठा खाना",
      "label_en": "Insulin deficiency — eat more sugar"
    },
    {
      "id": "c2",
      "icon": "PenTool",
      "label_hi": "वृद्धि हार्मोन की कमी — अधिक वसा लेना",
      "label_en": "Growth hormone lack — eat more fats"
    },
    {
      "id": "c3",
      "icon": "Sparkles",
      "label_hi": "आयोडीन की कमी से थायरॉक्सिन कम — आयोडीन युक्त नमक का उपयोग",
      "label_en": "Iodine deficiency causing low Thyroxine — use iodised salt"
    },
    {
      "id": "c4",
      "icon": "Search",
      "label_hi": "एड्रीनेलिन की कमी — केवल कैल्सियम गोली लेना",
      "label_en": "Adrenaline deficiency — take calcium tablets only"
    }
  ],
  "correct_choice_id": "c3"
}$json$::jsonb,
    true
  ),
  (
    '10000022-0007-4000-8000-000000000007', 'bseb-10-sci', 'bseb-10-sci-ch7', 'Synapse Definition', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2025',
    'दो तंत्रिका कोशिकाओं (न्यूरॉन) के मध्य खाली स्थान को क्या कहते हैं?',
    'The gap between two neurons is called a:',
    $json$[{"key":"A","text_hi":"सिनेप्स (Synapse)","text_en":"Synapse"},{"key":"B","text_hi":"द्रुमिका (Dendrite)","text_en":"Dendrite"},{"key":"C","text_hi":"एक्सॉन (Axon)","text_en":"Axon"},{"key":"D","text_hi":"आवेग (Impulse)","text_en":"Impulse"}]$json$::jsonb, 'A',
    'यहीं विद्युत आवेग रासायनिक संकेत में बदलकर अगले न्यूरॉन में जाता है।', 'Here electrical impulses convert into chemical signals to cross over.',
    'दो न्यूरॉनों के बीच के सूक्ष्म रिक्त स्थान को सिनेप्स (अंतर्ग्रथन) कहते हैं।', 'The tiny junction gap between two adjacent neurons is called a synapse.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0007-4000-8000-000000000008', 'bseb-10-sci', 'bseb-10-sci-ch7', 'Insulin & Diabetes', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'अग्न्याशय से स्रावित इंसुलिन हार्मोन की कमी से कौन-सा रोग होता है?',
    'Deficiency of insulin secreted by the pancreas causes which disease?',
    $json$[{"key":"A","text_hi":"घेंघा (Goitre)","text_en":"Goitre"},{"key":"B","text_hi":"मधुमेह (Diabetes)","text_en":"Diabetes"},{"key":"C","text_hi":"बौनापन (Dwarfism)","text_en":"Dwarfism"},{"key":"D","text_hi":"रतौंधी (Night blindness)","text_en":"Night blindness"}]$json$::jsonb, 'B',
    'इसमें रक्त में शर्करा (ग्लूकोज) का स्तर सामान्य से अधिक बढ़ जाता है।', 'Blood sugar (glucose) rises abnormally high in this condition.',
    'इंसुलिन रक्त शर्करा को नियंत्रित करता है; इसकी कमी से मधुमेह (Diabetes) होता है।', 'Insulin lowers blood glucose; its deficiency leads to diabetes.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0007-4000-8000-000000000009', 'bseb-10-sci', 'bseb-10-sci-ch7', 'Plant Hormone Cytokinin', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    'निम्नलिखित में से कौन-सा एक पादप हार्मोन है?',
    'Which of the following is a plant hormone?',
    $json$[{"key":"A","text_hi":"इंसुलिन","text_en":"Insulin"},{"key":"B","text_hi":"थायरॉक्सिन","text_en":"Thyroxine"},{"key":"C","text_hi":"साइटोकाइनिन","text_en":"Cytokinin"},{"key":"D","text_hi":"एस्ट्रोजन","text_en":"Oestrogen"}]$json$::jsonb, 'C',
    'यह पौधों में कोशिका विभाजन को तेज करता है।', 'It stimulates rapid cell division in plants.',
    'साइटोकाइनिन पादप हार्मोन है जबकि इंसुलिन, थायरॉक्सिन व एस्ट्रोजन मानव हार्मोन हैं।', 'Cytokinin is a phytohormone; insulin, thyroxine, and oestrogen are human hormones.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0007-4000-8000-000000000010', 'bseb-10-sci', 'bseb-10-sci-ch7', 'Gaseous Fruit Ripener', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2023',
    'फलों को पकाने में सहायक एकमात्र गैसीय पादप हार्मोन कौन-सा है?',
    'Which is the only gaseous plant hormone that helps ripen fruits?',
    $json$[{"key":"A","text_hi":"ऑक्सिन","text_en":"Auxin"},{"key":"B","text_hi":"जिबरेलिन","text_en":"Gibberellin"},{"key":"C","text_hi":"एब्सिसिक अम्ल","text_en":"Abscisic acid"},{"key":"D","text_hi":"एथिलीन","text_en":"Ethylene"}]$json$::jsonb, 'D',
    'इसका रासायनिक सूत्र C₂H₄ होता है।', 'Its chemical formula is C₂H₄.',
    'एथिलीन एकमात्र गैसीय पादप हार्मोन है जो फलों को पकाने में प्रयुक्त होता है।', 'Ethylene is the sole gaseous plant hormone responsible for fruit ripening.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0007-4000-8000-000000000011', 'bseb-10-sci', 'bseb-10-sci-ch7', 'Master Gland', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2022',
    'मानव शरीर की किस अंतःस्रावी ग्रंथि को "मास्टर ग्रंथि (Master Gland)" कहा जाता है?',
    'Which endocrine gland of the human body is called the "Master Gland"?',
    $json$[{"key":"A","text_hi":"पीयूष ग्रंथि (Pituitary)","text_en":"Pituitary gland"},{"key":"B","text_hi":"थायरॉइड ग्रंथि","text_en":"Thyroid gland"},{"key":"C","text_hi":"अधिवृक्क ग्रंथि","text_en":"Adrenal gland"},{"key":"D","text_hi":"अग्न्याशय","text_en":"Pancreas"}]$json$::jsonb, 'A',
    'यह मस्तिष्क के आधार पर स्थित मटर के दाने जैसी ग्रंथि है जो वृद्धि हार्मोन बनाती है।', 'Pea-sized gland at the base of the brain secreting growth hormone.',
    'पीयूष ग्रंथि (Pituitary) अन्य कई अंतःस्रावी ग्रंथियों के स्राव को नियंत्रित करती है, अतः इसे मास्टर ग्रंथि कहते हैं।', 'The pituitary gland regulates several other endocrine glands and is called the master gland.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0007-4000-8000-000000000012', 'bseb-10-sci', 'bseb-10-sci-ch7', 'Cerebellum Posture Balance', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    'शरीर की संस्थिति एवं संतुलन (जैसे सीधी रेखा में चलना) मस्तिष्क के किस भाग द्वारा नियंत्रित होता है?',
    'Body posture and balance (such as walking in a straight line) are controlled by which part of the brain?',
    $json$[{"key":"A","text_hi":"मेडुला (Medulla)","text_en":"Medulla"},{"key":"B","text_hi":"अनुमस्तिष्क (Cerebellum)","text_en":"Cerebellum"},{"key":"C","text_hi":"मध्यमस्तिष्क","text_en":"Midbrain"},{"key":"D","text_hi":"मेरुरज्जु","text_en":"Spinal cord"}]$json$::jsonb, 'B',
    'यह पश्चमस्तिष्क का भाग है जो ऐच्छिक क्रियाओं की सटीकता बनाए रखता है।', 'Part of the hindbrain ensuring smooth voluntary coordination.',
    'अनुमस्तिष्क (Cerebellum) शरीर के संतुलन व संस्थिति का नियंत्रण करता है।', 'The cerebellum controls balance, posture, and precision of voluntary movements.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0007-4000-8000-000000000013', 'bseb-10-sci', 'bseb-10-sci-ch7', 'Chemotropism Pollen Tube', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2021',
    'पराग नलिका का बीजांड (Ovule) की ओर वृद्धि करना किस प्रकार के अनुवर्तन का उदाहरण है?',
    'Growth of a pollen tube towards the ovule is an example of:',
    $json$[{"key":"A","text_hi":"प्रकाशानुवर्तन (Phototropism)","text_en":"Phototropism"},{"key":"B","text_hi":"गुरुत्वानुवर्तन (Geotropism)","text_en":"Geotropism"},{"key":"C","text_hi":"रसायनानुवर्तन (Chemotropism)","text_en":"Chemotropism"},{"key":"D","text_hi":"जलानुवर्तन (Hydrotropism)","text_en":"Hydrotropism"}]$json$::jsonb, 'C',
    'यह बीजांड द्वारा स्रावित रासायनिक उद्दीपन के कारण होता है।', 'It is guided by chemical signals secreted by the ovule.',
    'पराग नलिका का बीजांड की ओर बढ़ना रसायनानुवर्तन (Chemotropism) का मानक उदाहरण है।', 'Pollen tube growth towards the ovule is the classic example of chemotropism.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0007-4000-8000-000000000014', 'bseb-10-sci', 'bseb-10-sci-ch7', 'Abscisic Acid Inhibitor', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2025',
    'निम्नलिखित में से कौन-सा पादप हार्मोन वृद्धि को संदमित (रोकता) है और पत्तियों के मुरझाने का कारण बनता है?',
    'Which plant hormone inhibits growth and causes wilting of leaves?',
    $json$[{"key":"A","text_hi":"ऑक्सिन","text_en":"Auxin"},{"key":"B","text_hi":"जिबरेलिन","text_en":"Gibberellin"},{"key":"C","text_hi":"साइटोकाइनिन","text_en":"Cytokinin"},{"key":"D","text_hi":"एब्सिसिक अम्ल (ABA)","text_en":"Abscisic acid (ABA)"}]$json$::jsonb, 'D',
    'बाकी तीनों वृद्धि प्रवर्धक हैं, केवल यही एक वृद्धि संदमक है।', 'The other three promote growth; only this one inhibits it.',
    'एब्सिसिक अम्ल (ABA) वृद्धि संदमक हार्मोन है जो पत्तियों को मुरझाने व झड़ने के लिए प्रेरित करता है।', 'Abscisic acid (ABA) inhibits growth and triggers wilting of leaves.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0007-4000-8000-000000000015', 'bseb-10-sci', 'bseb-10-sci-ch7', 'Medulla Involuntary Control', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2023',
    'रक्तदाब (Blood Pressure), लार आना तथा वमन (उल्टी) जैसी अनैच्छिक क्रियाएँ मस्तिष्क के किस भाग से नियंत्रित होती हैं?',
    'Involuntary actions like blood pressure, salivation, and vomiting are controlled by which part of the hindbrain?',
    $json$[{"key":"A","text_hi":"मेडुला (Medulla)","text_en":"Medulla"},{"key":"B","text_hi":"प्रमस्तिष्क (Cerebrum)","text_en":"Cerebrum"},{"key":"C","text_hi":"अनुमस्तिष्क (Cerebellum)","text_en":"Cerebellum"},{"key":"D","text_hi":"हाइपोथैलेमस","text_en":"Hypothalamus"}]$json$::jsonb, 'A',
    'यह पश्चमस्तिष्क का सबसे निचला भाग है जो मेरुरज्जु से जुड़ता है।', 'The lowest hindbrain region connecting to the spinal cord.',
    'मेडुला (Medulla) सभी प्रमुख अनैच्छिक क्रियाओं (BP, लार, उल्टी) का नियंत्रण करता है।', 'The medulla controls involuntary actions including BP, salivation, and vomiting.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0007-4000-8000-000000000016', 'bseb-10-sci', 'bseb-10-sci-ch7', 'Male Sex Hormone', 'EXAM_ONLY', 'MCQ', 'FOUNDATION', 'BSEB 2021',
    'मनुष्य के वृषण (Testes) से स्रावित होने वाला प्रमुख नर लैंगिक हार्मोन कौन-सा है?',
    'Which primary male sex hormone is secreted by human testes?',
    $json$[{"key":"A","text_hi":"एस्ट्रोजन","text_en":"Oestrogen"},{"key":"B","text_hi":"टेस्टोस्टेरोन","text_en":"Testosterone"},{"key":"C","text_hi":"प्रोजेस्टेरोन","text_en":"Progesterone"},{"key":"D","text_hi":"थायरॉक्सिन","text_en":"Thyroxine"}]$json$::jsonb, 'B',
    'इसका नाम वृषण (Testes) शब्द से जुड़ा है।', 'Its name directly derives from Testes.',
    'वृषण द्वारा टेस्टोस्टेरोन हार्मोन स्रावित होता है जो शुक्राणु निर्माण व नर यौवनारंभ लक्षण नियंत्रित करता है।', 'Testes secrete testosterone, governing sperm production and male puberty traits.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0007-4000-8000-000000000017', 'bseb-10-sci', 'bseb-10-sci-ch7', 'Emergency Hormone Adrenaline', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2024',
    'भय या आपात स्थिति में हृदय की धड़कन और श्वसन दर तेज करने वाला हार्मोन कौन-सा है?',
    'Which hormone accelerates heartbeat and breathing rate during fear or an emergency?',
    $json$[{"key":"A","text_hi":"इंसुलिन","text_en":"Insulin"},{"key":"B","text_hi":"थायरॉक्सिन","text_en":"Thyroxine"},{"key":"C","text_hi":"एड्रीनेलिन","text_en":"Adrenaline"},{"key":"D","text_hi":"एस्ट्रोजन","text_en":"Oestrogen"}]$json$::jsonb, 'C',
    'यह वृक्क के ऊपर स्थित अधिवृक्क ग्रंथि से स्रावित होता है।', 'Secreted by the adrenal gland located atop each kidney.',
    'अधिवृक्क ग्रंथि से स्रावित एड्रीनेलिन को आपातकालीन ("लड़ो या भागो") हार्मोन कहते हैं।', 'Adrenaline from the adrenal glands prepares the body for emergency fight-or-flight response.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0007-4000-8000-000000000018', 'bseb-10-sci', 'bseb-10-sci-ch7', 'Phototropism Auxin Mechanism', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2025',
    'जब पौधे पर एक ओर से प्रकाश पड़ता है, तो ऑक्सिन हार्मोन प्ररोह के किस भाग की ओर विसरित होकर उसे मोड़ देता है?',
    'When light falls on a plant from one side, Auxin diffuses towards which side of the shoot to make it bend?',
    $json$[{"key":"A","text_hi":"प्रकाश वाले हिस्से की ओर","text_en":"Towards the illuminated side"},{"key":"B","text_hi":"केवल जड़ के सिरे की ओर","text_en":"Only towards the root tip"},{"key":"C","text_hi":"पत्तियों के रंध्रों की ओर","text_en":"Towards leaf stomata"},{"key":"D","text_hi":"छाया वाले (प्रकाश से दूर) हिस्से की ओर","text_en":"Towards the shady side away from light"}]$json$::jsonb, 'D',
    'जिस ओर कोशिकाएँ अधिक लंबी होंगी, तना उसके विपरीत (प्रकाश की ओर) झुक जाएगा।', 'Faster elongation on the opposite side pushes the shoot to bend towards light.',
    'ऑक्सिन प्ररोह के छाया वाले भाग में विसरित होकर वहाँ की कोशिकाओं को अधिक लंबा करता है, जिससे पौधा प्रकाश की ओर मुड़ जाता है।', 'Auxin diffuses to the shady side, elongating cells there faster so the shoot curves towards sunlight.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0007-4000-8000-000000000019', 'bseb-10-sci', 'bseb-10-sci-ch7', 'Reflex Action vs Walking', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2023',
    'प्रतिवर्ती क्रिया (Reflex Action) और टहलने (Walking) के बीच दो प्रमुख अंतर लिखें।',
    'State two key differences between a Reflex Action and Walking.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    '1. **नियंत्रण केंद्र:** **प्रतिवर्ती क्रिया** एक त्वरित, स्वतः एवं अनैच्छिक अनुक्रिया है जिसका नियंत्रण **मेरुरज्जु (Spinal Cord)** द्वारा होता है (जैसे गर्म वस्तु से हाथ हटना), जबकि **टहलना** एक सोच-समझकर की जाने वाली **ऐच्छिक क्रिया** है जिसे **मस्तिष्क (प्रमस्तिष्क व अनुमस्तिष्क)** नियंत्रित करता है।
2. **गति एवं प्रकृति:** प्रतिवर्ती क्रिया अत्यंत तीव्र (बिना सोचे, सुरक्षा हेतु) होती है, जबकि टहलना धीमी, सीखी हुई तथा हमारी इच्छा से प्रारंभ या बंद की जा सकने वाली क्रिया है।', '1. **Control Centre:** A **reflex action** is an instant, automatic involuntary response controlled by the **spinal cord** (e.g., pulling hand from a hot plate), whereas **walking** is a conscious **voluntary action** coordinated by the **brain (cerebrum & cerebellum)**.
2. **Speed & Nature:** Reflex actions occur rapidly without thinking for self-protection, whereas walking is learned and can be started or stopped at will.',
    $json$[{"cue_hi":"प्रतिवर्ती = अनैच्छिक, मेरुरज्जु, अत्यंत तीव्र (सुरक्षा)","cue_en":"Reflex = Involuntary, spinal cord, ultra-fast"},{"cue_hi":"टहलना = ऐच्छिक, मस्तिष्क, इच्छा के अधीन","cue_en":"Walking = Voluntary, brain, under willpower"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"नियंत्रण केंद्र (मेरुरज्जु बनाम मस्तिष्क) और ऐच्छिक/अनैच्छिक प्रकृति का अंतर","criterion_en":"Contrast of control centre (spinal cord vs brain) and involuntary vs voluntary nature"},{"step_no":2,"marks":1,"criterion_hi":"गति/उद्देश्य तथा एक-एक उपयुक्त उदाहरण का उल्लेख","criterion_en":"Speed/purpose distinction with relevant examples"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0007-4000-8000-000000000020', 'bseb-10-sci', 'bseb-10-sci-ch7', 'Neuron & Human Brain 5M', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2024',
    'तंत्रिका कोशिका (न्यूरॉन) की संरचना का स्वच्छ चित्र वर्णन करें तथा मानव मस्तिष्क के तीनों प्रमुख भागों (अग्र, मध्य व पश्चमस्तिष्क) के कार्य स्पष्ट करें।',
    'Describe the structure of a Neuron with a clear diagram description and explain the functions of all three major parts of the Human Brain.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    '### 1. तंत्रिका कोशिका (न्यूरॉन) की संरचना (चित्र वर्णन)
न्यूरॉन तंत्रिका तंत्र की संरचनात्मक व क्रियात्मक इकाई तथा शरीर की सबसे लंबी कोशिका है। इसके प्रमुख नामांकित भाग हैं:
- **द्रुमिकाएँ (Dendrites):** कोशिकाकाय से निकले शाखित तंतु जो ग्राही से संवेदी सूचना ग्रहण करते हैं।
- **कोशिकाकाय (Cell Body / Cyton):** इसमें केंद्रक और कोशिकाद्रव्य होता है जो प्राप्त सूचना को विद्युत आवेग में बदलता है।
- **तंत्रिकाक्ष (Axon):** लंबा बेलनाकार प्रवर्ध जो विद्युत आवेग को कोशिकाकाय से दूर **तंत्रिका के अंतिम सिरे** तक ले जाता है।
- **सिनेप्स (Synapse):** दो न्यूरॉनों के बीच का रिक्त स्थान जहाँ रसायनों द्वारा आवेग अगले न्यूरॉन में जाता है।

### 2. मानव मस्तिष्क के तीन भाग एवं कार्य
1. **अग्रमस्तिष्क (Forebrain — प्रमस्तिष्क/Cerebrum):** मस्तिष्क का मुख्य सोचने वाला भाग। यह स्मृति, बुद्धि, तर्क, इच्छाशक्ति, सुनने, देखने, सूँघने और भूख के केंद्र को नियंत्रित करता है।
2. **मध्यमस्तिष्क (Midbrain):** सिर, गर्दन व आँखों की पुतली की प्रतिवर्ती गतियों का समन्वय करता है।
3. **पश्चमस्तिष्क (Hindbrain):**
   - **अनुमस्तिष्क (Cerebellum):** शरीर की संस्थिति व संतुलन तथा ऐच्छिक क्रियाओं की सटीकता बनाए रखता है।
   - **मेडुला (Medulla):** रक्तदाब, लार आना, वमन (उल्टी) व हृदय स्पंदन जैसी अनैच्छिक क्रियाओं का नियंत्रण।
   - **पॉन्स (Pons):** श्वसन प्रक्रिया के नियमन में सहायक।', '### 1. Structure of a Neuron (Diagram Description)
The neuron is the structural and functional unit of the nervous system and the longest cell in the human body. Its main labelled parts are:
- **Dendrites:** Branched projections receiving incoming sensory signals.
- **Cell Body (Cyton):** Houses nucleus and cytoplasm; converts received stimuli into an electrical impulse.
- **Axon:** Long cylindrical fibre conducting the electrical impulse away to the **nerve endings**.
- **Synapse:** Microscopic gap between two neurons where neurotransmitters relay the impulse chemically.

### 2. Three Major Parts of the Human Brain & Their Functions
1. **Forebrain (Cerebrum):** Main thinking region governing intelligence, memory, reasoning, voluntary actions, hearing, vision, smell, and hunger.
2. **Midbrain:** Controls reflex movements of head, neck, and eye pupil.
3. **Hindbrain:**
   - **Cerebellum:** Maintains body posture, equilibrium, and precision of voluntary movements.
   - **Medulla:** Controls involuntary actions like blood pressure, salivation, vomiting, and heartbeat.
   - **Pons:** Helps regulate breathing.',
    $json$[{"cue_hi":"न्यूरॉन: द्रुमिका → कोशिकाकाय (केंद्रक) → एक्सॉन → अंतिम सिरा → सिनेप्स","cue_en":"Neuron: Dendrite → Cell body → Axon → Nerve ending → Synapse"},{"cue_hi":"अग्रमस्तिष्क (प्रमस्तिष्क) = सोचना, स्मृति, बुद्धि","cue_en":"Forebrain (Cerebrum) = Thinking, memory, intelligence"},{"cue_hi":"मध्यमस्तिष्क = आँख/सिर की प्रतिवर्ती गति","cue_en":"Midbrain = Visual/auditory head reflexes"},{"cue_hi":"पश्चमस्तिष्क = अनुमस्तिष्क (संतुलन) + मेडुला (अनैच्छिक) + पॉन्स","cue_en":"Hindbrain = Cerebellum (balance) + Medulla (involuntary) + Pons"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1.5,"criterion_hi":"न्यूरॉन का स्वच्छ नामांकित चित्र/वर्णन (द्रुमिका, कोशिकाकाय, केंद्रक, एक्सॉन, अंतिम सिरा)","criterion_en":"Clean labelled neuron diagram/description (dendrite, cell body, nucleus, axon, nerve ending)"},{"step_no":2,"marks":1,"criterion_hi":"सिनेप्स पर आवेग संचरण की व्याख्या","criterion_en":"Explanation of impulse transmission across synapse"},{"step_no":3,"marks":1,"criterion_hi":"अग्रमस्तिष्क (प्रमस्तिष्क) एवं मध्यमस्तिष्क के सटीक कार्य","criterion_en":"Accurate functions of Forebrain (Cerebrum) and Midbrain"},{"step_no":4,"marks":1.5,"criterion_hi":"पश्चमस्तिष्क के तीनों भागों (अनुमस्तिष्क, मेडुला, पॉन्स) के स्पष्ट कार्य","criterion_en":"Clear functions of all three hindbrain parts (Cerebellum, Medulla, Pons)"}]$json$::jsonb,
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
-- CHAPTER 8: BSEB-10-SCI-CH8 — How do Organisms Reproduce?
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-sci-ch8',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: जीव जनन कैसे करते हैं?",
  "title_en": "30-Second Mindmap: How do Organisms Reproduce?",
  "read_time_seconds": 30,
  "central_node": {
    "id": "sci8-root",
    "label_hi": "जीव जनन कैसे करते हैं?",
    "label_en": "How Do Organisms Reproduce?",
    "subtitle_hi": "DNA प्रतिकृति → प्रजाति की निरंतरता व जैव विविधता",
    "subtitle_en": "DNA Copying → Species Continuity & Variation"
  },
  "branches": [
    {
      "id": "sci8-b1",
      "label_hi": "1. अलैंगिक जनन (6 विधियाँ)",
      "label_en": "1. Asexual Modes (6 Types)",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "sci8-b1-1",
          "label_hi": "विखंडन, मुकुलन, खंडन, पुनरुद्भवन",
          "label_en": "Fission, Budding, Regeneration",
          "detail_hi": "अमीबा (द्विखंडन), प्लाज्मोडियम (बहुखंडन), यीस्ट/हाइड्रा (मुकुलन), प्लेनेरिया (पुनरुद्भवन)।",
          "detail_en": "Amoeba (binary), Plasmodium (multiple), Yeast/Hydra (budding), Planaria (regeneration)."
        },
        {
          "id": "sci8-b1-2",
          "label_hi": "बीजाणु व कायिक प्रवर्धन",
          "label_en": "Spores & Vegetative Propagation",
          "detail_hi": "राइजोपस (बीजाणु); ब्रायोफिलम (पत्ती), आलू, गुलाब व आम कलम (कायिक)।",
          "detail_en": "Rhizopus (spores); Bryophyllum (leaf), potato, rose & mango grafting."
        }
      ]
    },
    {
      "id": "sci8-b2",
      "label_hi": "2. पुष्पी पादपों में लैंगिक जनन",
      "label_en": "2. Sexual Reproduction in Plants",
      "color": "#059669",
      "children": [
        {
          "id": "sci8-b2-1",
          "label_hi": "पुष्प के जनन भाग",
          "label_en": "Floral Reproductive Parts",
          "detail_hi": "पुंकेसर (परागकोश→परागकण = नर) · स्त्रीकेसर (वर्तिकाग्र, वर्तिका, अंडाशय = मादा)।",
          "detail_en": "Stamen (Anther→Pollen = Male) · Pistil (Stigma, Style, Ovary = Female)."
        },
        {
          "id": "sci8-b2-2",
          "label_hi": "परागण व निषेचन परिणाम",
          "label_en": "Pollination & Post-Fertilisation",
          "detail_hi": "स्व-परागण / पर-परागण · निषेचन के बाद: बीजांड → बीज; अंडाशय → फल!",
          "detail_en": "Self / Cross pollination · After fertilisation: Ovule → Seed; Ovary → Fruit!"
        }
      ]
    },
    {
      "id": "sci8-b3",
      "label_hi": "3. मानव प्रजनन तंत्र",
      "label_en": "3. Human Reproduction",
      "color": "#D97706",
      "children": [
        {
          "id": "sci8-b3-1",
          "label_hi": "नर व मादा जनन अंग",
          "label_en": "Male & Female Organs",
          "detail_hi": "वृषण (शुक्राणु, उदर के बाहर कम ताप) · अंडाशय → अंडवाहिका (निषेचन स्थल) → गर्भाशय।",
          "detail_en": "Testes (sperm, lower temp) · Ovary → Fallopian tube (fertilisation) → Uterus."
        },
        {
          "id": "sci8-b3-2",
          "label_hi": "अपरा (Placenta) व ऋतुस्राव",
          "label_en": "Placenta & Menstruation",
          "detail_hi": "अपरा माँ के रक्त से भ्रूण को ग्लूकोज व O₂ देता है; ऋतुस्राव 2–8 दिन।",
          "detail_en": "Placenta supplies glucose & O₂ to embryo; menstruation lasts 2–8 days."
        }
      ]
    },
    {
      "id": "sci8-b4",
      "label_hi": "4. जनन स्वास्थ्य व गर्भनिरोधन",
      "label_en": "4. Reproductive Health",
      "color": "#7C3AED",
      "children": [
        {
          "id": "sci8-b4-1",
          "label_hi": "गर्भनिरोध की 4 विधियाँ",
          "label_en": "4 Contraceptive Methods",
          "detail_hi": "यांत्रिक (कंडोम — STD बचाव), रासायनिक (गोलियाँ), IUCD (कॉपर-T), शल्यक्रिया।",
          "detail_en": "Barrier (condom — blocks STDs), Oral pills, IUCD (Copper-T), Surgical."
        },
        {
          "id": "sci8-b4-2",
          "label_hi": "यौन संचारित रोग (STD)",
          "label_en": "STDs",
          "detail_hi": "जीवाणुजनित: गोनोरिया, सिफलिस · विषाणुजनित: HIV-AIDS, मस्सा (Warts)।",
          "detail_en": "Bacterial: Gonorrhoea, Syphilis · Viral: HIV-AIDS, Warts."
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "sci8-sec1-asexual",
    "order": 1,
    "heading_hi": "1. DNA प्रतिकृति का महत्व और अलैंगिक जनन की 6 विधियाँ",
    "heading_en": "1. Importance of DNA Copying & 6 Modes of Asexual Reproduction",
    "analogy_hi": "बिहार के भागलपुर का प्रसिद्ध **जर्दालू या मालदह आम** बीज से उगाएँ तो स्वाद बदल सकता है और फल आने में 8 साल लगते हैं — पर बागवान **कलम बाँधकर (कायिक प्रवर्धन)** ठीक वैसा ही मीठा आम मात्र 3 साल में पा लेते हैं! और बारिश में गीली रोटी पर उगने वाली सफेद फफूँदी (**राइजोपस**) लाखों सूक्ष्म **बीजाणु** हवा में छोड़कर फैलती है।",
    "analogy_en": "Growing Bihar’s famous **Bhagalpuri Jardalu or Maldah mango** from seed can alter its flavour and takes 8 years — so orchard farmers use **grafting (vegetative propagation)** to harvest identical sweet mangoes in just 3 years! Meanwhile, damp bread mould (**Rhizopus**) spreads via thousands of protective **spores**.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "अलैंगिक जनन की सभी 6 विधियाँ एवं BSEB मानक उदाहरण",
      "title_en": "All 6 Modes of Asexual Reproduction & Iconic BSEB Examples",
      "headers_hi": [
        "अलैंगिक जनन विधि",
        "क्रियाविधि",
        "प्रमुख उदाहरण (OMR पक्का)"
      ],
      "headers_en": [
        "Asexual Mode",
        "Mechanism",
        "Iconic Examples (Guaranteed OMR)"
      ],
      "rows": [
        {
          "cells_hi": [
            "द्विखंडन व बहुखंडन (Fission)",
            "एक कोशिका का 2 या अनेक संतति कोशिकाओं में विभाजन",
            "अमीबा व कालाजार का लेस्मानिया (द्विखंडन); मलेरिया का प्लाज्मोडियम (बहुखंडन)"
          ],
          "cells_en": [
            "Binary & Multiple Fission",
            "Parent cell divides into 2 or many daughter cells",
            "Amoeba & Leishmania (Binary); Plasmodium (Multiple fission)"
          ]
        },
        {
          "cells_hi": [
            "खंडन (Fragmentation)",
            "सरल बहुकोशिकीय जीव का टुकड़ों में टूटकर नए जीव बनना",
            "स्पाइरोगाइरा (Spirogyra — हरा शैवाल)"
          ],
          "cells_en": [
            "Fragmentation",
            "Simple multicellular filament breaks into pieces that grow",
            "Spirogyra (green filamentous alga)"
          ]
        },
        {
          "cells_hi": [
            "पुनरुद्भवन (Regeneration)",
            "कटे हुए प्रत्येक शारीरिक भाग से पूर्ण नए जीव का विकास",
            "प्लेनेरिया (Planaria) तथा हाइड्रा (Hydra)"
          ],
          "cells_en": [
            "Regeneration",
            "Cut body pieces regenerate whole new organisms",
            "Planaria and Hydra"
          ]
        },
        {
          "cells_hi": [
            "मुकुलन (Budding)",
            "जनक शरीर पर उभार (मुकुल) बनकर अलग होना",
            "यीस्ट (Yeast) तथा हाइड्रा (Hydra)"
          ],
          "cells_en": [
            "Budding",
            "Outgrowth (bud) develops on parent and detaches",
            "Yeast and Hydra"
          ]
        },
        {
          "cells_hi": [
            "बीजाणु समासंघ (Spore Formation)",
            "बीजाणुधानी में मोटी भित्ति वाले बीजाणुओं का निर्माण",
            "राइजोपस (Rhizopus — ब्रेड फफूँद)"
          ],
          "cells_en": [
            "Spore Formation",
            "Thick-walled spores formed inside sporangia",
            "Rhizopus (bread mould)"
          ]
        },
        {
          "cells_hi": [
            "कायिक प्रवर्धन (Vegetative)",
            "जड़, तना या पत्ती से नए पौधे का निर्माण (बीजरहित पौधों हेतु)",
            "ब्रायोफिलम (पत्ती की कोर), आलू (तना), केला, गुलाब, गन्ना, आम कलम"
          ],
          "cells_en": [
            "Vegetative Propagation",
            "New plant grows from root, stem, or leaf",
            "Bryophyllum (leaf buds), potato, banana, rose, sugarcane, mango grafting"
          ]
        }
      ]
    },
    "concept_md_hi": "### जनन में DNA प्रतिकृति और विभिन्नता का महत्व (BSEB 2M फेवरिट)\n- कोशिका के केंद्रक के गुणसूत्रों में **DNA** आनुवंशिक सूचना (प्रोटीन निर्माण का ब्लूप्रिंट) रखता है। जनन में DNA की प्रतिकृति बनती है।\n- प्रतिकृति के समय हल्की जैव-रासायनिक त्रुटियों से **विभिन्नता (Variation)** पैदा होती है। यदि पर्यावरण अचानक बदल जाए (जैसे जल का ताप बढ़ना), तो ये विभिन्नताएँ कुछ जीवाणुओं को जीवित रखकर **स्पीशीज़ (प्रजाति) की उत्तरजीविता** सुनिश्चित करती हैं!\n\n### कायिक प्रवर्धन (Vegetative Propagation) के 3 प्रमुख लाभ\n1. केला, संतरा, गुलाब और चमेली जैसे **बीज उत्पन्न न करने वाले** पौधे उगाए जा सकते हैं।\n2. इस विधि से उगाए पौधों में बीज वाले पौधों की अपेक्षा **शीघ्र फूल और फल** आते हैं।\n3. सभी संतति पौधे **आनुवंशिक रूप से जनक पौधे के समान** (मीठे फल व सुंदर फूल सुरक्षित) होते हैं।",
    "concept_md_en": "### Role of DNA Copying & Variation (BSEB 2M Favourite)\n- **DNA** inside nuclear chromosomes carries the blueprint for making proteins and body design. Reproduction starts with DNA copying.\n- Slight biochemical variations during DNA copying produce **variation**, which helps some individuals survive sudden environmental shifts (e.g., warmer water), ensuring **survival of the species**!\n\n### 3 Key Advantages of Vegetative Propagation\n1. Enables propagation of **seedless plants** like banana, orange, rose, and jasmine.\n2. Plants bear **flowers and fruits earlier** than seed-grown plants.\n3. Offspring are **genetically identical** to the parent plant, preserving superior fruit quality.",
    "exam_tip_hi": "अक्सर पूछा जाने वाला OMR: **मुकुलन = यीस्ट व हाइड्रा**, **बहुखंडन = प्लाज्मोडियम**, **पत्ती द्वारा कायिक प्रवर्धन = ब्रायोफिलम**, **बीजाणु = राइजोपस**!",
    "exam_tip_en": "Classic OMR matches: **Budding = Yeast & Hydra**, **Multiple fission = Plasmodium**, **Leaf propagation = Bryophyllum**, **Spores = Rhizopus**!",
    "glossary_terms": [
      {
        "term_hi": "मुकुलन (Budding)",
        "term_en": "Budding",
        "pronunciation_hi": "बडिंग",
        "definition_hi": "अलैंगिक जनन की विधि जिसमें जनक शरीर पर एक छोटा उभार (मुकुल) विकसित होकर नए जीव में बदलता है (हाइड्रा, यीस्ट)।",
        "definition_en": "Asexual reproduction where a bud grows on the parent body and detaches as a new individual (Hydra, Yeast)."
      },
      {
        "term_hi": "कायिक प्रवर्धन (Vegetative Propagation)",
        "term_en": "Vegetative Propagation",
        "pronunciation_hi": "वेजिटेटिव प्रोपगेशन",
        "definition_hi": "पौधे के कायिक भागों (जड़, तना या पत्ती) से नए पौधे उगाने की अलैंगिक विधि।",
        "definition_en": "Asexual production of new plants from vegetative parts like roots, stems, or leaves."
      }
    ],
    "quick_check": {
      "q_hi": "कालाजार रोग फैलाने वाले लेस्मानिया तथा मलेरिया के प्लाज्मोडियम में जनन किस विधि से होता है?",
      "q_en": "By which modes do Leishmania (Kala-azar) and Plasmodium (Malaria) reproduce?",
      "answer_hi": "लेस्मानिया = निश्चित तल में द्विखंडन; प्लाज्मोडियम = बहुखंडन (Multiple Fission)।",
      "answer_en": "Leishmania = Binary fission in a definite plane; Plasmodium = Multiple fission."
    }
  },
  {
    "id": "sci8-sec2-flower-pollination",
    "order": 2,
    "heading_hi": "2. पुष्प की अनुदैर्ध्य संरचना, परागण और निषेचन",
    "heading_en": "2. Longitudinal Section of a Flower, Pollination & Fertilisation",
    "analogy_hi": "गाँव के आँगन में खिले **गुड़हल (Hibiscus)** या सरसों के फूल को ध्यान से देखिए: बाहर की हरी पत्तियाँ (**बाह्यदल**) कली की रक्षा करती हैं, रंगीन पंखुड़ियाँ (**दल**) मधुमक्खियों को बुलाती हैं, पीले पराग वाले **पुंकेसर** नर भाग हैं, और ठीक बीच में फूला हुआ **स्त्रीकेसर (अंडाशय)** निषेचन के बाद मीठा **फल** बन जाता है!",
    "analogy_en": "Inspect a bright **Hibiscus** or mustard flower: green **sepals** guard the bud, colourful **petals** invite honeybees, yellow pollen-tipped **stamens** are the male organs, and the central **pistil (ovary)** transforms into a juicy **fruit** after fertilisation!",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "उभयलिंगी पुष्प की अनुदैर्ध्य काट (Longitudinal Section of a Flower)",
      "title_en": "Longitudinal Section of a Bisexual Flower",
      "caption_hi": "परागकोश से परागकण वर्तिकाग्र पर पहुँचते हैं (परागण); पराग नलिका वर्तिका से अंडाशय के बीजांड में जाकर निषेचन करती है।",
      "caption_en": "Pollen transfers from Anther to Stigma (Pollination); pollen tube grows down Style into Ovule for fertilisation.",
      "viewBox": "0 0 640 290",
      "elements": [
        {
          "kind": "path",
          "d": "M 250 185 Q 190 95 275 45 Q 320 95 310 185",
          "fill": "#FCE7F3",
          "stroke": "#DB2777",
          "strokeWidth": 2
        },
        {
          "kind": "path",
          "d": "M 390 185 Q 450 95 365 45 Q 320 95 330 185",
          "fill": "#FCE7F3",
          "stroke": "#DB2777",
          "strokeWidth": 2
        },
        {
          "kind": "ellipse",
          "cx": 320,
          "cy": 192,
          "rx": 38,
          "ry": 34,
          "fill": "#DCFCE7",
          "stroke": "#059669",
          "strokeWidth": 3
        },
        {
          "kind": "ellipse",
          "cx": 320,
          "cy": 194,
          "rx": 16,
          "ry": 18,
          "fill": "#FEF3C7",
          "stroke": "#D97706",
          "strokeWidth": 2
        },
        {
          "kind": "rect",
          "x": 311,
          "y": 78,
          "width": 18,
          "height": 82,
          "fill": "#DCFCE7",
          "stroke": "#059669",
          "strokeWidth": 2.5
        },
        {
          "kind": "ellipse",
          "cx": 320,
          "cy": 74,
          "rx": 22,
          "ry": 10,
          "fill": "#10B981",
          "stroke": "#047857",
          "strokeWidth": 2
        },
        {
          "kind": "line",
          "x1": 282,
          "y1": 185,
          "x2": 245,
          "y2": 100,
          "stroke": "#B45309",
          "strokeWidth": 3
        },
        {
          "kind": "line",
          "x1": 358,
          "y1": 185,
          "x2": 395,
          "y2": 100,
          "stroke": "#B45309",
          "strokeWidth": 3
        },
        {
          "kind": "ellipse",
          "cx": 242,
          "cy": 96,
          "rx": 14,
          "ry": 9,
          "fill": "#F59E0B",
          "stroke": "#92400E",
          "strokeWidth": 2
        },
        {
          "kind": "ellipse",
          "cx": 398,
          "cy": 96,
          "rx": 14,
          "ry": 9,
          "fill": "#F59E0B",
          "stroke": "#92400E",
          "strokeWidth": 2
        },
        {
          "kind": "polygon",
          "points": "255,218 295,222 275,244",
          "fill": "#16A34A",
          "stroke": "#166534",
          "strokeWidth": 1.5
        },
        {
          "kind": "polygon",
          "points": "385,218 345,222 365,244",
          "fill": "#16A34A",
          "stroke": "#166534",
          "strokeWidth": 1.5
        },
        {
          "kind": "rect",
          "x": 313,
          "y": 226,
          "width": 14,
          "height": 48,
          "fill": "#15803D"
        },
        {
          "kind": "arrow",
          "x1": 398,
          "y1": 84,
          "x2": 344,
          "y2": 72,
          "stroke": "#7C3AED",
          "strokeWidth": 2,
          "dashed": true
        },
        {
          "kind": "label",
          "x": 145,
          "y": 98,
          "text_hi": "परागकोश (Anther)",
          "text_en": "Anther (Pollen)",
          "fill": "#92400E",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 145,
          "y": 152,
          "text_hi": "पंखुड़ी (दल / Petal)",
          "text_en": "Petal",
          "fill": "#BE185D",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 150,
          "y": 238,
          "text_hi": "बाह्यदल (Sepal)",
          "text_en": "Sepal",
          "fill": "#166534",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 492,
          "y": 74,
          "text_hi": "वर्तिकाग्र (Stigma)",
          "text_en": "Stigma",
          "fill": "#047857",
          "fontSize": 12,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "label",
          "x": 492,
          "y": 125,
          "text_hi": "वर्तिका (Style)",
          "text_en": "Style",
          "fill": "#047857",
          "fontSize": 12,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "label",
          "x": 492,
          "y": 185,
          "text_hi": "अंडाशय (Ovary → फल)",
          "text_en": "Ovary (→ Fruit)",
          "fill": "#047857",
          "fontSize": 12,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "label",
          "x": 492,
          "y": 215,
          "text_hi": "बीजांड (Ovule → बीज)",
          "text_en": "Ovule (→ Seed)",
          "fill": "#B45309",
          "fontSize": 12,
          "anchor": "start",
          "bold": true
        }
      ]
    },
    "concept_md_hi": "### एकलिंगी बनाम उभयलिंगी पुष्प (OMR पक्का)\n- **एकलिंगी (Unisexual):** केवल पुंकेसर या केवल स्त्रीकेसर — उदाहरण: **पपीता (Papaya), तरबूज (Watermelon)**।\n- **उभयलिंगी (Bisexual):** पुंकेसर व स्त्रीकेसर दोनों — उदाहरण: **गुड़हल (Hibiscus), सरसों (Mustard)**।\n\n### स्व-परागण (Self-Pollination) बनाम पर-परागण (Cross-Pollination)\n- **परागण (Pollination):** परागकणों का परागकोश से वर्तिकाग्र (Stigma) तक स्थानांतरण।\n- **स्व-परागण:** जब एक ही पुष्प (या एक ही पौधे के पुष्प) के परागकोश से परागकण उसी के वर्तिकाग्र पर गिरें।\n- **पर-परागण:** जब एक पुष्प के परागकण वायु, जल या कीटों द्वारा दूसरे पौधे के पुष्प के वर्तिकाग्र पर पहुँचें (इससे अधिक विभिन्नता आती है)।\n\n### निषेचन के पश्चात पुष्प में रूपांतरण (100% OMR सूत्र)\n- **युग्मनज (Zygote)** $\\rightarrow$ **भ्रूण (Embryo)**\n- **बीजांड (Ovule)** $\\rightarrow$ **बीज (Seed)** (प्रांकुर से भावी तना और मूलांकुर से भावी जड़ बनती है)\n- **अंडाशय (Ovary)** $\\rightarrow$ **फल (Fruit)**\n- बाह्यदल, दल व पुंकेसर मुरझाकर झड़ जाते हैं।",
    "concept_md_en": "### Unisexual vs Bisexual Flowers (Guaranteed OMR)\n- **Unisexual:** Contain either stamen or pistil — e.g., **Papaya, Watermelon**.\n- **Bisexual:** Contain both stamens and pistil — e.g., **Hibiscus, Mustard**.\n\n### Self-Pollination vs Cross-Pollination\n- **Pollination:** Transfer of pollen grains from anther to stigma.\n- **Self-pollination:** Transfer within the same flower (or same plant).\n- **Cross-pollination:** Transfer from one flower to another plant’s flower via wind, water, or insects (increases genetic variation).\n\n### Post-Fertilisation Transformations (100% OMR Formula)\n- **Zygote** $\\rightarrow$ **Embryo**\n- **Ovule** $\\rightarrow$ **Seed** (Plumule gives future shoot; Radicle gives future root)\n- **Ovary** $\\rightarrow$ **Fruit**\n- Sepals, petals, and stamens wither and fall off.",
    "exam_tip_hi": "याद रखें: **परागकोश में परागकण** होते हैं! निषेचन के बाद **बीजांड से बीज** (ब से ब!) और **अंडाशय से फल** बनता है।",
    "exam_tip_en": "Memory lock: **Anther holds pollen grains**; after fertilisation **Ovule becomes Seed** and **Ovary becomes Fruit**!",
    "glossary_terms": [
      {
        "term_hi": "परागण (Pollination)",
        "term_en": "Pollination",
        "pronunciation_hi": "पॉलिनेशन",
        "definition_hi": "परागकोश से परागकणों का स्त्रीकेसर के वर्तिकाग्र तक पहुँचने की क्रिया।",
        "definition_en": "Transfer of pollen grains from the anther to the stigma of a pistil."
      },
      {
        "term_hi": "पुंकेसर (Stamen)",
        "term_en": "Stamen",
        "pronunciation_hi": "स्टेमन",
        "definition_hi": "पुष्प का नर जनन अंग (तंतु व परागकोश से मिलकर बना) जो परागकण उत्पन्न करता है।",
        "definition_en": "Male reproductive part of a flower (filament + anther) producing pollen grains."
      }
    ],
    "quick_check": {
      "q_hi": "पुष्प का कौन-सा भाग निषेचन के बाद फल और कौन-सा भाग बीज में विकसित होता है?",
      "q_en": "Which parts of a flower develop into the fruit and the seed after fertilisation?",
      "answer_hi": "अंडाशय (Ovary) → फल; बीजांड (Ovule) → बीज।",
      "answer_en": "Ovary → Fruit; Ovule → Seed."
    }
  },
  {
    "id": "sci8-sec3-human-reproduction",
    "order": 3,
    "heading_hi": "3. मानव प्रजनन तंत्र, निषेचन, अपरा (Placenta) और ऋतुस्राव",
    "heading_en": "3. Human Reproductive System, Fertilisation, Placenta & Menstruation",
    "analogy_hi": "माँ के गर्भ में पलते नन्हे शिशु को भोजन और ऑक्सीजन कैसे मिलती है? **अपरा (Placenta)** नामक तश्तरीनुमा ऊतक एक जीवित पुल (Lifeline Bridge) की तरह माँ के रक्त से ग्लूकोज और ऑक्सीजन भ्रूण तक पहुँचाता है और भ्रूण के अपशिष्ट वापस माँ के रक्त में भेजता है!",
    "analogy_en": "How does an unborn baby receive nutrition and oxygen inside the mother’s womb? A disc-like special tissue called the **Placenta** acts as a living lifeline bridge — delivering glucose and oxygen from mother’s blood to the embryo while carrying away embryonic wastes!",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "मानव में लैंगिक जनन, निषेचन एवं भ्रूण विकास का मार्ग",
      "title_en": "Pathway of Human Sexual Reproduction, Fertilisation & Embryo Development",
      "caption_hi": "निषेचन हमेशा अंडवाहिका (फैलोपियन ट्यूब) में होता है तथा रोपण गर्भाशय की दीवार में होता है।",
      "caption_en": "Fertilisation occurs inside the Fallopian tube (oviduct), and implantation takes place in the uterus lining.",
      "direction": "LR",
      "steps": [
        {
          "id": "hr1",
          "label_hi": "1. युग्मक निर्माण",
          "label_en": "1. Gamete Formation",
          "detail_hi": "वृषण → शुक्राणु (नर) · अंडाशय → अंडाणु (मादा)",
          "detail_en": "Testes → Sperm (male) · Ovary → Egg (female)",
          "accent": "indigo"
        },
        {
          "id": "hr2",
          "label_hi": "2. निषेचन (अंडवाहिका)",
          "label_en": "2. Fertilisation (Oviduct)",
          "detail_hi": "शुक्राणु + अंडाणु → युग्मनज (Zygote)",
          "detail_en": "Sperm + Egg fuse → Zygote",
          "accent": "amber"
        },
        {
          "id": "hr3",
          "label_hi": "3. रोपण (गर्भाशय)",
          "label_en": "3. Implantation (Uterus)",
          "detail_hi": "भ्रूण मोटी स्पंजी गर्भाशय भित्ति में स्थापित",
          "detail_en": "Embryo embeds in thick uterine lining",
          "accent": "emerald"
        },
        {
          "id": "hr4",
          "label_hi": "4. अपरा (Placenta) व जन्म",
          "label_en": "4. Placenta & Birth",
          "detail_hi": "पोषण व O₂ आपूर्ति; लगभग 9 माह में शिशु जन्म",
          "detail_en": "Nutrition & O₂ via placenta; birth at ~9 months",
          "accent": "slate"
        }
      ],
      "edges": [
        {
          "from": "hr1",
          "to": "hr2",
          "label_hi": "संलयन",
          "label_en": "Fusion"
        },
        {
          "from": "hr2",
          "to": "hr3",
          "label_hi": "विभाजन",
          "label_en": "Division"
        },
        {
          "from": "hr3",
          "to": "hr4",
          "label_hi": "अपरा विकास",
          "label_en": "Placenta"
        }
      ]
    },
    "concept_md_hi": "### नर जनन तंत्र के मुख्य अंग\n- **वृषण (Testes):** उदर गुहा के बाहर **वृषणकोष (Scrotum)** में स्थित होते हैं क्योंकि शुक्राणु निर्माण के लिए शरीर के सामान्य ताप से **$2–3^\\circ\\text{C}$ कम ताप** आवश्यक है। ये शुक्राणु व **टेस्टोस्टेरोन** हार्मोन बनाते हैं।\n- **शुक्रवाहिका (Vas deferens), प्रोस्टेट ग्रंथि व शुक्राशय:** ग्रंथियों का स्राव शुक्राणुओं को तरल माध्यम (स्थानांतरण सुगम) तथा पोषण प्रदान करता है।\n\n### मादा जनन तंत्र, अपरा (Placenta) और ऋतुस्राव (Menstruation)\n- **अंडाशय (Ovary):** प्रत्येक माह बारी-बारी से एक परिपक्व अंडाणु (Egg) मुक्त करता है तथा एस्ट्रोजन हार्मोन स्रावित करता है।\n- **अंडवाहिका (Fallopian Tube):** यही **निषेचन (Fertilisation)** का वास्तविक स्थान है।\n- **अपरा (Placenta) की भूमिका (BSEB 2M पक्का):** गर्भाशय की दीवार में धँसी तश्तरीनुमा संरचना जिसके प्रवर्ध (Villi) माँ के रक्त से भ्रूण को **ग्लूकोज व ऑक्सीजन** देते हैं तथा भ्रूण के अपशिष्ट पदार्थ हटाते हैं।\n- **ऋतुस्राव (Menstruation) क्यों होता है?** हर माह गर्भाशय निषेचित अंडे के स्वागत हेतु अपनी दीवार मोटी व स्पंजी बनाता है। यदि अंडा निषेचित न हो, तो यह परत टूटकर रक्त व म्यूकस के रूप में योनि मार्ग से बाहर निकलती है (लगभग 2 से 8 दिन)।",
    "concept_md_en": "### Male Reproductive System\n- **Testes:** Located outside the abdominal cavity in the **scrotum** because sperm formation requires a temperature **$2–3^\\circ\\text{C}$ lower** than normal body temperature. Produce sperms and **testosterone**.\n- **Vas deferens, Prostate gland & Seminal vesicles:** Secretions provide fluid medium for sperm motility and nutrition.\n\n### Female System, Placenta & Menstruation\n- **Ovaries:** Release one mature egg every month and secrete oestrogen.\n- **Fallopian Tube (Oviduct):** Exact site of **fertilisation**.\n- **Role of Placenta (Guaranteed BSEB 2M):** Disc-like tissue embedded in the uterine wall whose villi transfer **glucose and oxygen** from mother’s blood to the embryo and remove embryonic wastes.\n- **Why does Menstruation occur?** Every month the uterus builds a thick, spongy blood-rich lining expecting a fertilised egg. If fertilisation does not happen, this lining breaks down and exits as blood and mucus over 2–8 days.",
    "exam_tip_hi": "BSEB का फेवरिट OMR: मानव में **निषेचन (Fertilisation) कहाँ होता है?** → **अंडवाहिका (फैलोपियन नलिका)** में (गर्भाशय में नहीं)!",
    "exam_tip_en": "Favourite BSEB OMR: Where does fertilisation occur in humans? → **Fallopian tube (Oviduct)**, NOT the uterus!",
    "glossary_terms": [
      {
        "term_hi": "अपरा (Placenta)",
        "term_en": "Placenta",
        "pronunciation_hi": "प्लेसेंटा",
        "definition_hi": "माँ और भ्रूण को जोड़ने वाला तश्तरीनुमा ऊतक जो भ्रूण को पोषण, O₂ तथा अपशिष्ट निष्कासन देता है।",
        "definition_en": "Disc-shaped special tissue connecting embryo to mother’s uterine wall for nutrition, O₂, and waste removal."
      },
      {
        "term_hi": "ऋतुस्राव (Menstruation)",
        "term_en": "Menstruation",
        "pronunciation_hi": "मेन्स्ट्रुएशन",
        "definition_hi": "अंडाणु का निषेचन न होने पर हर माह गर्भाशय की मोटी परत का रक्त व म्यूकस के रूप में बाहर निकलना।",
        "definition_en": "Monthly shedding of the thickened uterine lining as blood and mucus when the egg is not fertilised."
      }
    ],
    "quick_check": {
      "q_hi": "मनुष्य में वृषण उदर गुहा के बाहर वृषणकोष में क्यों स्थित होते हैं?",
      "q_en": "Why are human testes located outside the abdominal cavity in the scrotum?",
      "answer_hi": "क्योंकि शुक्राणु उत्पादन के लिए सामान्य शरीर ताप से 2–3°C कम तापमान की आवश्यकता होती है।",
      "answer_en": "Because sperm formation requires a temperature 2–3°C lower than normal body temperature."
    }
  },
  {
    "id": "sci8-sec4-health-contraception",
    "order": 4,
    "heading_hi": "4. जनन स्वास्थ्य, गर्भनिरोधन की 4 विधियाँ और यौन संचारित रोग (STD)",
    "heading_en": "4. Reproductive Health, 4 Contraceptive Methods & STDs",
    "analogy_hi": "स्वस्थ और खुशहाल परिवार के लिए माँ का स्वास्थ्य तथा संतानों के बीच उचित अंतर आवश्यक है। विज्ञान हमें गर्भनिरोध की चार सुरक्षित श्रेणियाँ देता है, जिनमें **कंडोम** एकमात्र विधि है जो अनचाहे गर्भ के साथ-साथ **HIV-AIDS** जैसे यौन रोगों से भी बचाती है!",
    "analogy_en": "A healthy family depends on maternal health and wise family planning. Medical science provides four safe contraceptive categories — among which **condoms** uniquely protect against both unwanted pregnancy and sexually transmitted infections like **HIV-AIDS**!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "गर्भनिरोधन (परिवार नियोजन) की 4 प्रमुख विधियाँ",
      "title_en": "4 Major Contraceptive (Family Planning) Methods",
      "headers_hi": [
        "विधि का प्रकार",
        "उदाहरण",
        "कार्य सिद्धांत",
        "विशेष लाभ / सावधानी"
      ],
      "headers_en": [
        "Method Category",
        "Examples",
        "Mechanism of Action",
        "Key Benefit / Caution"
      ],
      "rows": [
        {
          "cells_hi": [
            "यांत्रिक अवरोध (Barrier)",
            "कंडोम (Condom)",
            "शुक्राणु को अंडाणु तक पहुँचने से भौतिक रूप से रोकना",
            "STD (HIV-AIDS, सिफलिस) से भी सुरक्षा देती है"
          ],
          "cells_en": [
            "Mechanical Barrier",
            "Condom",
            "Physically blocks sperm from reaching the egg",
            "Also protects against STDs (HIV-AIDS, Syphilis)"
          ]
        },
        {
          "cells_hi": [
            "रासायनिक (हार्मोनल)",
            "गर्भनिरोधक गोलियाँ (Oral Pills)",
            "शरीर के हार्मोन संतुलन बदलकर अंडाणु मोचन रोकना",
            "हार्मोन असंतुलन से कुछ दुष्प्रभाव संभव"
          ],
          "cells_en": [
            "Chemical (Hormonal)",
            "Oral contraceptive pills",
            "Alters hormonal balance to prevent egg release",
            "May cause hormonal side effects"
          ]
        },
        {
          "cells_hi": [
            "अंतःगर्भाशयी युक्ति (IUCD)",
            "लूप / कॉपर-T (Copper-T)",
            "गर्भाशय में स्थापित कर निषेचन व रोपण रोकना",
            "दीर्घकालिक प्रभावी; पर STD से बचाव नहीं करती"
          ],
          "cells_en": [
            "Intra-Uterine Device (IUCD)",
            "Loop / Copper-T",
            "Placed in uterus to prevent fertilisation/implantation",
            "Long-term effective; does NOT prevent STDs"
          ]
        },
        {
          "cells_hi": [
            "शल्यक्रिया (स्थायी विधि)",
            "पुरुष नसबंदी (Vasectomy) / महिला नसबंदी (Tubectomy)",
            "शुक्रवाहिका या अंडवाहिका को अवरुद्ध करना",
            "स्थायी सुरक्षा; सुरक्षित शल्य चिकित्सा आवश्यक"
          ],
          "cells_en": [
            "Surgical (Permanent)",
            "Vasectomy (male) / Tubectomy (female)",
            "Blocks vas deferens or fallopian tube",
            "Permanent; safe sterile surgery required"
          ]
        }
      ]
    },
    "concept_md_hi": "### यौन संचारित रोग (STD — BSEB OMR महत्वपूर्ण)\n- **जीवाणुजनित (Bacterial STDs):** गोनोरिया (Gonorrhoea) तथा सिफलिस (Syphilis)।\n- **विषाणुजनित (Viral STDs):** **HIV-AIDS** (ह्यूमन इम्यूनोडेफिशिएंसी वायरस) तथा मस्सा (Warts)।\n- **कन्या भ्रूण हत्या रोकथाम:** स्वस्थ समाज में नर-मादा लिंग अनुपात बनाए रखने हेतु भारत सरकार ने प्रसव-पूर्व लिंग परीक्षण को कानूनन अपराध घोषित किया है।",
    "concept_md_en": "### Sexually Transmitted Diseases (STDs — Important BSEB OMR)\n- **Bacterial STDs:** Gonorrhoea and Syphilis.\n- **Viral STDs:** **HIV-AIDS** and Warts.\n- **Preventing Female Foeticide:** To preserve a healthy male-female sex ratio, prenatal sex determination is strictly banned by law in India.",
    "exam_tip_hi": "NCERT प्रश्न 8 का सीधा उत्तर: **क्या कॉपर-T यौन संचारित रोगों (STD) से बचाता है?** उत्तर: **नहीं**, कॉपर-T केवल गर्भधारण रोकता है; STD से बचाव केवल यांत्रिक अवरोध (**कंडोम**) से होता है!",
    "exam_tip_en": "Direct NCERT answer: **Does Copper-T protect against STDs?** **No**, Copper-T prevents pregnancy only; barrier methods (**condoms**) protect against STDs!",
    "glossary_terms": [
      {
        "term_hi": "कॉपर-T (Copper-T / IUCD)",
        "term_en": "Copper-T (IUCD)",
        "pronunciation_hi": "कॉपर-टी",
        "definition_hi": "गर्भाशय में स्थापित की जाने वाली गर्भनिरोधक युक्ति जो गर्भधारण को रोकती है।",
        "definition_en": "Intra-uterine contraceptive device placed inside the uterus to prevent pregnancy."
      },
      {
        "term_hi": "HIV-AIDS",
        "term_en": "HIV-AIDS",
        "pronunciation_hi": "एच-आई-वी एड्स",
        "definition_hi": "विषाणु (HIV) द्वारा होने वाला गंभीर यौन संचारित रोग जो शरीर की प्रतिरक्षा प्रणाली को नष्ट करता है।",
        "definition_en": "Viral sexually transmitted disease caused by HIV that weakens the human immune system."
      }
    ],
    "quick_check": {
      "q_hi": "दो जीवाणुजनित और दो विषाणुजनित यौन संचारित रोगों (STD) के नाम बताएँ।",
      "q_en": "Name two bacterial and two viral sexually transmitted diseases (STDs).",
      "answer_hi": "जीवाणुजनित = गोनोरिया, सिफलिस; विषाणुजनित = HIV-AIDS, मस्सा (Warts)।",
      "answer_en": "Bacterial = Gonorrhoea, Syphilis; Viral = HIV-AIDS, Warts."
    }
  },
  {
    "id": "sci8-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (NCERT/SCERT बिहार) के संपूर्ण अभ्यास प्रश्नोत्तर",
    "heading_en": "5. Complete NCERT/SCERT Bihar Textbook Exercises & Solutions",
    "analogy_hi": "NCERT अध्याय 8 के सभी 11 अभ्यास प्रश्न — अलैंगिक बनाम लैंगिक जनन, परागण बनाम निषेचन, शुक्राशय-प्रोस्टेट की भूमिका, और गर्भनिरोधक विधियाँ — बिहार बोर्ड में बार-बार दोहराए जाते हैं!",
    "analogy_en": "All 11 NCERT Ch 8 back exercises — asexual vs sexual reproduction, pollination vs fertilisation, role of seminal vesicles/prostate, and contraception — repeat consistently in BSEB!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "NCERT/SCERT अध्याय 8 — प्रमुख अभ्यास प्रश्नोत्तर समाधान",
      "title_en": "NCERT/SCERT Ch 8 — Key Textbook Exercise Solutions",
      "headers_hi": [
        "NCERT प्रश्न",
        "सटीक वैज्ञानिक उत्तर",
        "प्रमुख अंतर / बिंदु"
      ],
      "headers_en": [
        "NCERT Question",
        "Accurate Scientific Answer",
        "Key Distinction / Point"
      ],
      "rows": [
        {
          "cells_hi": [
            "Q1 अलैंगिक जनन मुकुलन द्वारा किसमें होता है? (अमीबा/यीस्ट/प्लाज्मोडियम/लेस्मानिया)",
            "यीस्ट (Yeast) में मुकुलन द्वारा होता है।",
            "अमीबा व लेस्मानिया = द्विखंडन; प्लाज्मोडियम = बहुखंडन"
          ],
          "cells_en": [
            "Q1 Asexual reproduction takes place through budding in:",
            "Yeast (also Hydra).",
            "Amoeba/Leishmania = binary; Plasmodium = multiple"
          ]
        },
        {
          "cells_hi": [
            "Q2 कौन मानव में मादा जनन तंत्र का भाग नहीं है? (अंडाशय/गर्भाशय/शुक्रवाहिका/डिंबवाहिनी)",
            "शुक्रवाहिका (Vas deferens — नर जनन तंत्र का भाग है)।",
            "अन्य तीनों मादा जनन अंग हैं"
          ],
          "cells_en": [
            "Q2 Which is NOT part of the female reproductive system?",
            "Vas deferens (part of male reproductive system).",
            "The other three are female organs"
          ]
        },
        {
          "cells_hi": [
            "Q3 परागकोश (Anther) में क्या होते हैं?",
            "परागकण (Pollen grains — नर युग्मक)।",
            "अंडप/अंडाशय में बीजांड होते हैं"
          ],
          "cells_en": [
            "Q3 The anther contains:",
            "Pollen grains (male gametes).",
            "Ovary contains ovules"
          ]
        },
        {
          "cells_hi": [
            "Q4 अलैंगिक जनन की अपेक्षा लैंगिक जनन के क्या लाभ हैं?",
            "दो जनकों के DNA मिलने से अधिक विभिन्नता आती है, जो बदलते पर्यावरण में प्रजाति को जीवित व विकसित रखती है।",
            "जैव विविधता व जैव विकास का आधार"
          ],
          "cells_en": [
            "Q4 Advantages of sexual over asexual reproduction?",
            "Combining DNA from two parents creates rich variation, aiding species survival & evolution.",
            "Drives genetic diversity & evolution"
          ]
        },
        {
          "cells_hi": [
            "Q9 एककोशिकीय व बहुकोशिकीय जीवों की जनन पद्धति में क्या अंतर है?",
            "एककोशिकीय सरल कोशिका विभाजन (विखंडन/मुकुलन) से जनन करते हैं; बहुकोशिकीय में विशेष जनन ऊतक व लैंगिक जनन होता है।",
            "शारीरिक जटिलता के अनुसार जनन प्रणाली"
          ],
          "cells_en": [
            "Q9 Difference in reproduction of unicellular vs multicellular organisms?",
            "Unicellular divide directly (fission/budding); complex multicellular use specialised reproductive organs.",
            "Complexity dictates reproduction mode"
          ]
        }
      ]
    },
    "concept_md_hi": "### NCERT प्रश्न 5, 6 व 10 के मुख्य बिंदु\n- **प्रश्न 5 (मानव में वृषण के 2 कार्य):** (1) नर युग्मक **शुक्राणु** का निर्माण; (2) **टेस्टोस्टेरोन** हार्मोन का स्राव जो यौवनारंभ लक्षण नियंत्रित करता है।\n- **प्रश्न 6 (ऋतुस्राव क्यों होता है?):** निषेचन न होने पर अंडाणु व गर्भाशय की मोटी रक्तवाहिका-युक्त परत टूटकर 2–8 दिनों तक योनि मार्ग से बाहर निकलती है।\n- **प्रश्न 10 (परागण और निषेचन में अंतर):** **परागण** एक भौतिक प्रक्रिया है जिसमें परागकण परागकोश से वर्तिकाग्र तक पहुँचते हैं; **निषेचन** एक जैविक प्रक्रिया है जिसमें नर युग्मक और मादा युग्मक (अंडाणु) का संलयन होकर युग्मनज (Zygote) बनता है।",
    "concept_md_en": "### Key Points for NCERT Q5, Q6 & Q10\n- **Q5 (Two functions of human testes):** (1) Produce male gametes (**sperms**); (2) Secrete **testosterone** hormone controlling puberty.\n- **Q6 (Why menstruation happens):** When the egg is unfertilised, the spongy blood-rich uterine lining breaks down and exits over 2–8 days.\n- **Q10 (Pollination vs Fertilisation):** **Pollination** is the physical transfer of pollen from anther to stigma; **Fertilisation** is the biological fusion of male and female gametes to form a zygote.",
    "exam_tip_hi": "परागण बनाम निषेचन और स्व-परागण बनाम पर-परागण — इन दोनों में से एक अंतर बिहार बोर्ड में लगभग हर वर्ष 2 अंक में पूछा जाता है!",
    "exam_tip_en": "Either Pollination vs Fertilisation OR Self vs Cross Pollination appears in BSEB 2-mark questions nearly every year!",
    "glossary_terms": [
      {
        "term_hi": "युग्मनज (Zygote)",
        "term_en": "Zygote",
        "pronunciation_hi": "जाइगोट",
        "definition_hi": "नर युग्मक और मादा युग्मक के निषेचन से बनी प्रथम द्विगुणित कोशिका जिससे भ्रूण विकसित होता है।",
        "definition_en": "First diploid cell formed by fusion of male and female gametes that develops into an embryo."
      },
      {
        "term_hi": "निषेचन (Fertilisation)",
        "term_en": "Fertilisation",
        "pronunciation_hi": "फर्टिलाइजेशन",
        "definition_hi": "नर युग्मक (शुक्राणु/पराग) और मादा युग्मक (अंडाणु) के संलयन की प्रक्रिया।",
        "definition_en": "Fusion of male gamete and female gamete to produce a zygote."
      }
    ],
    "quick_check": {
      "q_hi": "शुक्राशय और प्रोस्टेट ग्रंथि की मानव नर जनन तंत्र में क्या भूमिका है?",
      "q_en": "What is the role of seminal vesicles and the prostate gland in males?",
      "answer_hi": "इनका स्राव शुक्राणुओं को तरल माध्यम (गति में सुविधा) और पोषण प्रदान करता है।",
      "answer_en": "Their secretions provide a fluid medium for easier sperm transport and supply nutrition."
    }
  },
  {
    "id": "sci8-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड विगत वर्षों के प्रश्न (BSEB PYQ 2018–2025 मास्टर बैंक)",
    "heading_en": "6. Bihar Board Previous Years Questions (BSEB PYQ 2018–2025 Master Bank)",
    "analogy_hi": "अध्याय 8 के सबसे पक्के PYQ: **परागकोश में परागकण, अमीबा/यीस्ट/हाइड्रा जनन, पुष्प की अनुदैर्ध्य काट का 5-अंक चित्र, परागण बनाम निषेचन, और गर्भनिरोधक विधियाँ**!",
    "analogy_en": "Chapter 8’s surefire PYQs: **pollen in anther, Amoeba/Yeast/Hydra reproduction, 5-mark flower L.S. diagram, pollination vs fertilisation, and contraceptive methods**!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB कक्षा 10 विज्ञान अध्याय 8 — विगत वर्षों के प्रश्न (2018–2025)",
      "title_en": "BSEB Class 10 Science Ch 8 — Previous Year Questions (2018–2025)",
      "headers_hi": [
        "वर्ष व अंक",
        "पूछा गया प्रश्न",
        "सटीक बोर्ड उत्तर कुंजी"
      ],
      "headers_en": [
        "Year & Marks",
        "Asked Question",
        "Exact Board Answer Key"
      ],
      "rows": [
        {
          "cells_hi": [
            "BSEB 2025 (1M)",
            "परागकोश (Anther) में पाए जाते हैं:",
            "परागकण (Pollen grains)"
          ],
          "cells_en": [
            "BSEB 2025 (1M)",
            "Anther contains:",
            "Pollen grains"
          ]
        },
        {
          "cells_hi": [
            "BSEB 2024 (1M)",
            "हाइड्रा और यीस्ट में अलैंगिक जनन किस विधि से होता है?",
            "मुकुलन (Budding)"
          ],
          "cells_en": [
            "BSEB 2024 (1M)",
            "Asexual reproduction in Hydra and Yeast occurs by:",
            "Budding"
          ]
        },
        {
          "cells_hi": [
            "BSEB 2024 (1M)",
            "मानव मादा में निषेचन (Fertilisation) कहाँ होता है?",
            "अंडवाहिका / फैलोपियन नलिका (Fallopian tube)"
          ],
          "cells_en": [
            "BSEB 2024 (1M)",
            "Where does fertilisation take place in human females?",
            "Fallopian tube (Oviduct)"
          ]
        },
        {
          "cells_hi": [
            "BSEB 2023 (1M)",
            "निम्न में कौन एकलिंगी पुष्प है? (गुड़हल/सरसों/पपीता/गुलाब)",
            "पपीता (Papaya) [या तरबूज]"
          ],
          "cells_en": [
            "BSEB 2023 (1M)",
            "Which is a unisexual flower?",
            "Papaya [or Watermelon]"
          ]
        },
        {
          "cells_hi": [
            "BSEB 2022 (1M)",
            "पुष्प का कौन-सा भाग निषेचन के बाद फल बनता है?",
            "अंडाशय (Ovary) [बीजांड → बीज]"
          ],
          "cells_en": [
            "BSEB 2022 (1M)",
            "Which part of a flower turns into fruit after fertilisation?",
            "Ovary [Ovule → Seed]"
          ]
        },
        {
          "cells_hi": [
            "BSEB 2021 (1M)",
            "AIDS रोग का प्रमुख कारण क्या है?",
            "HIV विषाणु (असुरक्षित यौन संपर्क व संक्रमित रक्त)"
          ],
          "cells_en": [
            "BSEB 2021 (1M)",
            "What is the main cause of AIDS?",
            "HIV virus (unprotected sex / infected blood)"
          ]
        },
        {
          "cells_hi": [
            "BSEB 2020 (2M)",
            "स्व-परागण और पर-परागण में दो अंतर लिखें।",
            "एक ही पुष्प/पौधा बनाम भिन्न पौधे; वाहक की आवश्यकता व विभिन्नता अंतर"
          ],
          "cells_en": [
            "BSEB 2020 (2M)",
            "Write two differences between self and cross pollination.",
            "Same flower/plant vs different plant; pollinators & variation"
          ]
        },
        {
          "cells_hi": [
            "BSEB 2019 (5M)",
            "पुष्प की अनुदैर्ध्य काट का स्वच्छ नामांकित चित्र बनाएँ तथा निषेचन के बाद पुष्प में होने वाले परिवर्तन लिखें।",
            "बाह्यदल, दल, पुंकेसर, स्त्रीकेसर (वर्तिकाग्र, वर्तिका, अंडाशय) + अंडाशय→फल, बीजांड→बीज"
          ],
          "cells_en": [
            "BSEB 2019 (5M)",
            "Draw L.S. of a flower and explain post-fertilisation changes.",
            "Sepal, petal, stamen, pistil + Ovary→Fruit, Ovule→Seed"
          ]
        }
      ]
    },
    "concept_md_hi": "### 2026 बोर्ड परीक्षा संभावित हाई-यील्ड प्रश्न\n1. **1M OMR:** परागकोश (परागकण), मुकुलन (यीस्ट/हाइड्रा), बहुखंडन (प्लाज्मोडियम), एकलिंगी (पपीता), निषेचन (फैलोपियन नलिका), अंडाशय→फल, HIV-AIDS।\n2. **2M लघु:** कायिक प्रवर्धन के दो लाभ; अपरा (Placenta) के दो कार्य; परागण व निषेचन में अंतर।\n3. **5M दीर्घ:** पुष्प की अनुदैर्ध्य काट का नामांकित चित्र व निषेचन प्रक्रिया; अथवा गर्भनिरोधन की चार प्रमुख विधियों का वर्णन।",
    "concept_md_en": "### High-Yield Predicted Questions for 2026\n1. **1M OMR:** Anther (pollen), Budding (Yeast/Hydra), Multiple fission (Plasmodium), Unisexual (Papaya), Fertilisation (Fallopian tube), Ovary→Fruit, HIV-AIDS.\n2. **2M Short:** 2 advantages of vegetative propagation; 2 functions of placenta; pollination vs fertilisation.\n3. **5M Long:** Labelled L.S. of flower & fertilisation; OR 4 methods of contraception.",
    "exam_tip_hi": "पुष्प की अनुदैर्ध्य काट (L.S. of Flower) सबसे आसान और 100% स्कोरिंग 5-अंक जीवविज्ञान चित्र है — 7 लेबल (बाह्यदल, दल, परागकोश, तंतु, वर्तिकाग्र, वर्तिका, अंडाशय/बीजांड) जरूर अंकित करें!",
    "exam_tip_en": "L.S. of a Flower is the easiest 5-mark Biology diagram — always mark all 7 labels (sepal, petal, anther, filament, stigma, style, ovary/ovule)!",
    "glossary_terms": [
      {
        "term_hi": "स्त्रीकेसर (Pistil / Carpel)",
        "term_en": "Pistil (Carpel)",
        "pronunciation_hi": "पिस्टिल",
        "definition_hi": "पुष्प का केंद्रीय मादा जनन अंग जिसके तीन भाग होते हैं — वर्तिकाग्र, वर्तिका तथा अंडाशय।",
        "definition_en": "Central female reproductive organ of a flower consisting of stigma, style, and ovary."
      },
      {
        "term_hi": "पुनरुद्भवन (Regeneration)",
        "term_en": "Regeneration",
        "pronunciation_hi": "रीजनरेशन",
        "definition_hi": "प्लेनेरिया व हाइड्रा जैसे जीवों के कटे हुए शारीरिक टुकड़ों से पूर्ण जीव विकसित होने की क्षमता।",
        "definition_en": "Ability of cut body parts of organisms like Planaria and Hydra to grow into complete individuals."
      }
    ],
    "quick_check": {
      "q_hi": "बीज के भ्रूण में प्रांकुर (Plumule) और मूलांकुर (Radicle) से आगे क्या विकसित होता है?",
      "q_en": "What do the plumule and radicle of a seed embryo develop into?",
      "answer_hi": "प्रांकुर (Plumule) → भावी प्ररोह/तना; मूलांकुर (Radicle) → भावी जड़ (Root)।",
      "answer_en": "Plumule → future shoot; Radicle → future root."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "Asexual Map",
      "fact_hi": "अमीबा=द्विखंडन, प्लाज्मोडियम=बहुखंडन, यीस्ट/हाइड्रा=मुकुलन, प्लेनेरिया=पुनरुद्भवन, राइजोपस=बीजाणु।",
      "fact_en": "Amoeba=Binary, Plasmodium=Multiple, Yeast/Hydra=Budding, Planaria=Regeneration, Rhizopus=Spores."
    },
    {
      "tag": "Flower → Fruit",
      "fact_hi": "निषेचन के बाद अंडाशय → फल और बीजांड → बीज में बदल जाता है।",
      "fact_en": "After fertilisation, Ovary → Fruit and Ovule → Seed."
    },
    {
      "tag": "Fallopian Tube",
      "fact_hi": "मानव में निषेचन अंडवाहिका (फैलोपियन ट्यूब) में और भ्रूण विकास गर्भाशय में होता है।",
      "fact_en": "Human fertilisation happens in the Fallopian tube; embryo develops in the uterus."
    },
    {
      "tag": "Condom & STDs",
      "fact_hi": "कंडोम गर्भनिरोध के साथ-साथ HIV-AIDS, गोनोरिया व सिफलिस जैसे STD से भी बचाता है।",
      "fact_en": "Condoms prevent both pregnancy and STDs (HIV-AIDS, Gonorrhoea, Syphilis)."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "मानव निषेचन का स्थान गर्भाशय लिख देना।",
      "mistake_en": "Writing uterus as the site of human fertilisation.",
      "fix_hi": "निषेचन **अंडवाहिका (Fallopian tube)** में होता है; गर्भाशय में भ्रूण का रोपण व विकास होता है।",
      "fix_en": "Fertilisation occurs in the **Fallopian tube**; implantation & growth occur in the uterus."
    },
    {
      "mistake_hi": "अंडाशय→बीज और बीजांड→फल उल्टा लिख देना।",
      "mistake_en": "Swapping Ovary→Seed and Ovule→Fruit.",
      "fix_hi": "याद रखें: **बीजांड → बीज** (दोनों \"बी\" से शुरू); **अंडाशय → फल**।",
      "fix_en": "Remember: **Ovule → Seed**; **Ovary → Fruit**."
    },
    {
      "mistake_hi": "कॉपर-T को STD से बचाव करने वाला मान लेना।",
      "mistake_en": "Assuming Copper-T protects against STDs.",
      "fix_hi": "कॉपर-T केवल गर्भनिरोधक है; STD से सुरक्षा केवल यांत्रिक अवरोध (कंडोम) देता है।",
      "fix_en": "Copper-T prevents pregnancy only; only barrier condoms reduce STD transmission."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "अलैंगिक जनन की विधियाँ व उदाहरण",
      "topic_en": "Modes & Examples of Asexual Reproduction",
      "years": [
        "2020",
        "2022",
        "2024",
        "2025"
      ],
      "expected_marks": 2
    },
    {
      "topic_hi": "पुष्प की अनुदैर्ध्य काट, परागण व निषेचन",
      "topic_en": "Flower L.S. Diagram, Pollination & Fertilisation",
      "years": [
        "2019",
        "2021",
        "2023",
        "2025"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "मानव जनन (अपरा, ऋतुस्राव) व गर्भनिरोधन/STD",
      "topic_en": "Human Reproduction (Placenta, Menstruation) & Contraception",
      "years": [
        "2020",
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
  'bseb-10-sci-ch8',
  3,
  'विद्यार्थी अलैंगिक जनन की 6 विधियाँ उदाहरण सहित समझा सकेंगे, उभयलिंगी पुष्प का नामांकित चित्र बना सकेंगे और मानव प्रजनन तंत्र, अपरा तथा सुरक्षित गर्भनिरोधन की वैज्ञानिक समझ विकसित कर सकेंगे।',
  'Students will master 6 asexual modes, draw a labelled flower L.S., and understand human reproduction, placenta, and safe contraceptive health.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "पीरियड 1: DNA प्रतिकृति व अलैंगिक जनन की 6 विधियाँ",
    "phase_en": "Period 1: DNA Copying & 6 Asexual Modes",
    "teacher_action_hi": "अंकुरित आलू या गुलाब की कलम दिखाकर कायिक प्रवर्धन से शुरुआत करें। श्यामपट्ट पर 6 विधियों के छोटे-छोटे स्केच (अमीबा, प्लाज्मोडियम, हाइड्रा मुकुल, प्लेनेरिया, राइजोपस बीजाणु) बनाएँ।",
    "teacher_action_en": "Show a sprouted potato or rose stem cutting, then sketch all 6 asexual modes (Amoeba, Plasmodium, Hydra, Planaria, Rhizopus, Bryophyllum) on the board.",
    "student_check_hi": "अचानक प्रश्न: \"बीज न पैदा करने वाले पौधे जैसे केला व गुलाब कैसे उगाए जाते हैं?\"",
    "student_check_en": "Cold-call check: \"How are seedless plants like banana and rose propagated?\""
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "पीरियड 2: ताजा गुड़हल पुष्प विच्छेदन, परागण व निषेचन",
    "phase_en": "Period 2: Fresh Hibiscus Dissection, Pollination & Fertilisation",
    "teacher_action_hi": "कक्षा में एक ताजा गुड़हल या सरसों का फूल खोलकर बाह्यदल, दल, पुंकेसर (परागकोश) और स्त्रीकेसर (वर्तिकाग्र, वर्तिका, अंडाशय) दिखाएँ। बोर्ड पर L.S. चित्र बनवाएँ।",
    "teacher_action_en": "Dissect a fresh Hibiscus/mustard flower in class showing sepals, petals, stamens, and pistil, then guide students to draw a labelled L.S. diagram.",
    "student_check_hi": "त्वरित जाँच: \"निषेचन के बाद अंडाशय और बीजांड क्रमशः किसमें बदलते हैं?\"",
    "student_check_en": "Quick check: \"What do the ovary and ovule turn into after fertilisation?\""
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "पीरियड 3: मानव प्रजनन, अपरा, ऋतुस्राव व जनन स्वास्थ्य",
    "phase_en": "Period 3: Human Reproduction, Placenta & Reproductive Health",
    "teacher_action_hi": "वैज्ञानिक व संवेदनशील भाषा में नर/मादा जनन अंग, फैलोपियन ट्यूब में निषेचन, अपरा (Placenta) की भूमिका, गर्भनिरोध की 4 विधियाँ और STD जागरूकता समझाएँ।",
    "teacher_action_en": "Explain male/female organs, fertilisation in the oviduct, placenta role, 4 contraceptive categories, and STD prevention in clear scientific language.",
    "student_check_hi": "अंतिम जाँच: \"कौन-सी गर्भनिरोधक विधि STD (जैसे HIV-AIDS) से भी सुरक्षा देती है?\"",
    "student_check_en": "Exit check: \"Which contraceptive method also protects against STDs like HIV-AIDS?\""
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "अलैंगिक जनन व पुष्प बॉक्स",
    "heading_en": "Asexual Modes & Flower Box",
    "points_hi": [
      "अमीबा (द्विखंडन) · प्लाज्मोडियम (बहुखंडन) · यीस्ट/हाइड्रा (मुकुलन) · प्लेनेरिया (पुनरुद्भवन) · राइजोपस (बीजाणु)",
      "परागकोश → परागकण · अंडाशय → फल · बीजांड → बीज",
      "एकलिंगी = पपीता, तरबूज · उभयलिंगी = गुड़हल, सरसों"
    ],
    "points_en": [
      "Amoeba (binary) · Plasmodium (multiple) · Yeast/Hydra (budding) · Planaria (regeneration) · Rhizopus (spores)",
      "Anther → Pollen · Ovary → Fruit · Ovule → Seed",
      "Unisexual = Papaya, Watermelon · Bisexual = Hibiscus, Mustard"
    ]
  },
  {
    "heading_hi": "मानव जनन व स्वास्थ्य",
    "heading_en": "Human Reproduction & Health",
    "points_hi": [
      "निषेचन स्थल = अंडवाहिका (फैलोपियन नलिका) · भ्रूण पोषण = अपरा (Placenta)",
      "गर्भनिरोध: कंडोम (STD बचाव), गोलियाँ, कॉपर-T, नसबंदी (Vasectomy/Tubectomy)"
    ],
    "points_en": [
      "Fertilisation site = Fallopian tube · Embryo nutrition = Placenta",
      "Contraception: Condom (STD shield), Pills, Copper-T, Surgical (Vasectomy/Tubectomy)"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "शून्य-लागत \"ताजा गुड़हल पुष्प अवलोकन\" गतिविधि",
    "title_en": "Zero-Cost \"Fresh Hibiscus Flower Observation\" Lab",
    "materials_hi": "स्कूल बगीचे का 1 ताजा गुड़हल का फूल और सफेद कागज।",
    "materials_en": "One fresh Hibiscus flower from the school garden and a sheet of white paper.",
    "steps_hi": "फूल की 5 पंखुड़ियाँ हटाकर छात्रों को पीले परागकण उँगली पर छूकर महसूस कराएँ और बीच के 5-शाखित लाल वर्तिकाग्र व नीचे फूले अंडाशय की पहचान कराएँ।",
    "steps_en": "Remove petals so students can touch yellow pollen grains on anthers and trace the central red stigma down to the swollen green ovary."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "अलैंगिक जनन की सभी 6 विधियों के नाम और 1-1 उदाहरण लिखें।",
    "task_en": "Write all 6 modes of asexual reproduction with 1 example each."
  },
  {
    "level": "BOARD",
    "task_hi": "उभयलिंगी पुष्प की अनुदैर्ध्य काट का स्वच्छ नामांकित चित्र बनाएँ तथा स्व-परागण व पर-परागण में अंतर लिखें।",
    "task_en": "Draw a neat labelled L.S. of a bisexual flower and contrast self vs cross pollination."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "अपरा (Placenta) की संरचना व दो कार्य लिखें तथा गर्भनिरोधन की चार विधियों की तुलनात्मक सारणी बनाएँ।",
    "task_en": "Explain placenta structure & two functions and tabulate the 4 contraceptive categories."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र परागण और निषेचन को एक ही क्रिया समझ लेते हैं।",
    "misconception_en": "Students confuse pollination with fertilisation.",
    "correction_hi": "परागण केवल परागकण का वर्तिकाग्र पर पहुँचना है; निषेचन पराग नलिका द्वारा नर व मादा युग्मक का संलयन है।",
    "correction_en": "Pollination is just pollen arrival on the stigma; fertilisation is fusion of male and female gametes."
  },
  {
    "misconception_hi": "छात्र खंडन (Fragmentation) और पुनरुद्भवन (Regeneration) को एक ही मान लेते हैं।",
    "misconception_en": "Students treat fragmentation and regeneration as identical.",
    "correction_hi": "खंडन स्पाइरोगाइरा जैसे सरल तंतुओं में परिपक्वता पर स्वतः होता है; पुनरुद्भवन प्लेनेरिया में चोट से कटने पर विशिष्ट कोशिकाओं द्वारा होता है।",
    "correction_en": "Fragmentation occurs naturally on maturity in simple filaments (Spirogyra); regeneration rebuilds lost parts in Planaria via specialised cells."
  },
  {
    "misconception_hi": "छात्र समझते हैं कि अमीबा और प्लाज्मोडियम दोनों में द्विखंडन होता है।",
    "misconception_en": "Students think both Amoeba and Plasmodium divide by binary fission.",
    "correction_hi": "अमीबा में द्विखंडन (2 कोशिकाएँ) जबकि मलेरिया परजीवी प्लाज्मोडियम में बहुखंडन (एक साथ अनेक कोशिकाएँ) होता है।",
    "correction_en": "Amoeba uses binary fission (2 cells), whereas malaria parasite Plasmodium uses multiple fission (many daughter cells at once)."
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
    '10000022-0008-4000-8000-000000000001', 'bseb-10-sci', 'bseb-10-sci-ch8', 'Asexual Modes Flashcard', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2024',
    'अलैंगिक जनन के सभी 6 मानक जीव-उदाहरण एक फ्लैशकार्ड में याद करें।',
    'Memorise all 6 textbook organisms and their asexual reproduction modes.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "अमीबा, प्लाज्मोडियम, स्पाइरोगाइरा, प्लेनेरिया, यीस्ट और राइजोपस में जनन किस विधि से होता है?",
  "front_en": "Name the asexual mode for Amoeba, Plasmodium, Spirogyra, Planaria, Yeast, and Rhizopus.",
  "back_hi": "अमीबा = द्विखंडन · प्लाज्मोडियम = बहुखंडन · स्पाइरोगाइरा = खंडन · प्लेनेरिया = पुनरुद्भवन · यीस्ट/हाइड्रा = मुकुलन · राइजोपस = बीजाणु",
  "back_en": "Amoeba = Binary fission · Plasmodium = Multiple fission · Spirogyra = Fragmentation · Planaria = Regeneration · Yeast/Hydra = Budding · Rhizopus = Spores",
  "pronunciation_hi": "बाइनरी फिशन, मल्टीपल फिशन, फ्रैगमेंटेशन, रीजनरेशन, बडिंग, स्पोर",
  "mnemonic_hi": "अमीबा-2, प्लाज्मोडियम-अनेक, यीस्ट-मुकुल, प्लेनेरिया-पुनः, राइजोपस-बीजाणु!",
  "mnemonic_en": "A-Binary, Pl-Multiple, S-Frag, Pla-Regen, Y/H-Bud, R-Spore!"
}$json$::jsonb,
    true
  ),
  (
    '10000022-0008-4000-8000-000000000002', 'bseb-10-sci', 'bseb-10-sci-ch8', 'Post-Fertilisation & STD Flashcard', 'PRACTICE', 'FLASHCARD', 'BOARD', 'BSEB 2025',
    'पुष्प के निषेचन उपरांत रूपांतरण और यौन संचारित रोगों (STD) का वर्गीकरण याद करें।',
    'Revise post-fertilisation flower changes and STD classification.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "निषेचन के बाद अंडाशय व बीजांड क्या बनते हैं? जीवाणु व विषाणु STD कौन-से हैं?",
  "front_en": "What do ovary & ovule become after fertilisation? Name bacterial and viral STDs.",
  "back_hi": "अंडाशय → फल · बीजांड → बीज · युग्मनज → भ्रूण। जीवाणु STD = गोनोरिया, सिफलिस · विषाणु STD = HIV-AIDS, मस्सा",
  "back_en": "Ovary → Fruit · Ovule → Seed · Zygote → Embryo. Bacterial STDs = Gonorrhoea, Syphilis · Viral STDs = HIV-AIDS, Warts",
  "pronunciation_hi": "गोनोरिया, सिफलिस, एच-आई-वी एड्स",
  "mnemonic_hi": "बीजांड से बीज (ब-ब); अंडाशय से फल; HIV = विषाणु!",
  "mnemonic_en": "Ovule → Seed; Ovary → Fruit; Gonorrhoea/Syphilis = Bacteria; HIV/Warts = Virus!"
}$json$::jsonb,
    true
  ),
  (
    '10000022-0008-4000-8000-000000000003', 'bseb-10-sci', 'bseb-10-sci-ch8', 'Reproduction Match Pairs', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2023',
    'जीवों व अंगों को उनके सही जनन लक्षण से मिलाएँ:',
    'Match each organism or structure with its correct reproductive feature:',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "बाएँ स्तंभ को दाएँ स्तंभ के सही मिलान से जोड़ें",
  "instruction_en": "Match each left item with its correct partner on the right",
  "pairs": [
    {
      "id": "p1",
      "left_hi": "प्लाज्मोडियम (Plasmodium)",
      "left_en": "Plasmodium",
      "right_hi": "बहुखंडन (Multiple Fission)",
      "right_en": "Multiple Fission"
    },
    {
      "id": "p2",
      "left_hi": "ब्रायोफिलम (Bryophyllum)",
      "left_en": "Bryophyllum",
      "right_hi": "पत्ती की कोर से कायिक प्रवर्धन",
      "right_en": "Vegetative propagation via leaf buds"
    },
    {
      "id": "p3",
      "left_hi": "पपीता व तरबूज",
      "left_en": "Papaya & Watermelon",
      "right_hi": "एकलिंगी पुष्प (Unisexual)",
      "right_en": "Unisexual flowers"
    },
    {
      "id": "p4",
      "left_hi": "अंडवाहिका (Fallopian tube)",
      "left_en": "Fallopian tube",
      "right_hi": "मानव में निषेचन का स्थान",
      "right_en": "Site of human fertilisation"
    },
    {
      "id": "p5",
      "left_hi": "अपरा (Placenta)",
      "left_en": "Placenta",
      "right_hi": "माँ के रक्त से भ्रूण को पोषण व O₂",
      "right_en": "Supplies nutrition & O₂ to embryo"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000022-0008-4000-8000-000000000004', 'bseb-10-sci', 'bseb-10-sci-ch8', 'Flower Anatomy Labeling', 'PRACTICE', 'DIAGRAM_LABEL', 'BOARD', 'BSEB 2024',
    'पुष्प की अनुदैर्ध्य काट में अंकित भाग (1), (2), (3) और (4) की पहचान करें:',
    'Identify labeled floral parts (1), (2), (3), and (4) in the flower diagram:',
    NULL, NULL,
    'पीला सिरा परागकोश है, बीच का शीर्ष वर्तिकाग्र, बीच की नली वर्तिका और नीचे फूला भाग अंडाशय है।', 'Yellow tip is anther, top centre is stigma, central tube is style, and swollen base is ovary.',
    '(1) परागकोश (Anther), (2) वर्तिकाग्र (Stigma), (3) वर्तिका (Style), (4) अंडाशय व बीजांड (Ovary & Ovule)।', '(1) Anther, (2) Stigma, (3) Style, (4) Ovary & Ovule.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "DIAGRAM_LABEL",
  "instruction_hi": "पुष्प के चारों जनन भागों (1–4) का सही नाम चुनें",
  "instruction_en": "Select the exact name of each floral part (1–4)",
  "diagram": {
    "type": "SVG_DIAGRAM",
    "title_hi": "उभयलिंगी पुष्प नामांकन अभ्यास",
    "title_en": "Label the Bisexual Flower",
    "caption_hi": "पुंकेसर और स्त्रीकेसर के चार मुख्य भाग चिह्नित हैं।",
    "caption_en": "Four key parts of stamen and pistil are pinned.",
    "viewBox": "0 0 560 250",
    "elements": [
      {
        "kind": "path",
        "d": "M 215 170 Q 160 85 240 40 Q 280 85 270 170",
        "fill": "#FCE7F3",
        "stroke": "#DB2777",
        "strokeWidth": 2
      },
      {
        "kind": "path",
        "d": "M 345 170 Q 400 85 320 40 Q 280 85 290 170",
        "fill": "#FCE7F3",
        "stroke": "#DB2777",
        "strokeWidth": 2
      },
      {
        "kind": "ellipse",
        "cx": 280,
        "cy": 178,
        "rx": 34,
        "ry": 30,
        "fill": "#DCFCE7",
        "stroke": "#059669",
        "strokeWidth": 2.5
      },
      {
        "kind": "ellipse",
        "cx": 280,
        "cy": 180,
        "rx": 14,
        "ry": 15,
        "fill": "#FEF3C7",
        "stroke": "#D97706",
        "strokeWidth": 1.5
      },
      {
        "kind": "rect",
        "x": 272,
        "y": 74,
        "width": 16,
        "height": 74,
        "fill": "#DCFCE7",
        "stroke": "#059669",
        "strokeWidth": 2
      },
      {
        "kind": "ellipse",
        "cx": 280,
        "cy": 70,
        "rx": 20,
        "ry": 9,
        "fill": "#10B981",
        "stroke": "#047857",
        "strokeWidth": 2
      },
      {
        "kind": "line",
        "x1": 245,
        "y1": 170,
        "x2": 205,
        "y2": 95,
        "stroke": "#B45309",
        "strokeWidth": 2.5
      },
      {
        "kind": "line",
        "x1": 315,
        "y1": 170,
        "x2": 355,
        "y2": 95,
        "stroke": "#B45309",
        "strokeWidth": 2.5
      },
      {
        "kind": "ellipse",
        "cx": 202,
        "cy": 92,
        "rx": 12,
        "ry": 8,
        "fill": "#F59E0B",
        "stroke": "#92400E",
        "strokeWidth": 1.5
      },
      {
        "kind": "ellipse",
        "cx": 358,
        "cy": 92,
        "rx": 12,
        "ry": 8,
        "fill": "#F59E0B",
        "stroke": "#92400E",
        "strokeWidth": 1.5
      },
      {
        "kind": "circle",
        "cx": 202,
        "cy": 92,
        "r": 7,
        "fill": "#DC2626"
      },
      {
        "kind": "circle",
        "cx": 280,
        "cy": 70,
        "r": 7,
        "fill": "#1E3A8A"
      },
      {
        "kind": "circle",
        "cx": 280,
        "cy": 115,
        "r": 7,
        "fill": "#7C3AED"
      },
      {
        "kind": "circle",
        "cx": 280,
        "cy": 180,
        "r": 7,
        "fill": "#059669"
      },
      {
        "kind": "label",
        "x": 168,
        "y": 95,
        "text_hi": "(1)",
        "text_en": "(1)",
        "fill": "#DC2626",
        "fontSize": 13,
        "anchor": "end",
        "bold": true
      },
      {
        "kind": "label",
        "x": 280,
        "y": 48,
        "text_hi": "(2)",
        "text_en": "(2)",
        "fill": "#1E3A8A",
        "fontSize": 13,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "label",
        "x": 318,
        "y": 120,
        "text_hi": "(3)",
        "text_en": "(3)",
        "fill": "#7C3AED",
        "fontSize": 13,
        "anchor": "start",
        "bold": true
      },
      {
        "kind": "label",
        "x": 332,
        "y": 185,
        "text_hi": "(4)",
        "text_en": "(4)",
        "fill": "#059669",
        "fontSize": 13,
        "anchor": "start",
        "bold": true
      }
    ]
  },
  "hotspots": [
    {
      "id": "h1",
      "x": 202,
      "y": 92,
      "label_code": "1",
      "answer_hi": "परागकोश (Anther)",
      "answer_en": "Anther",
      "options_hi": [
        "परागकोश (Anther)",
        "वर्तिकाग्र (Stigma)",
        "वर्तिका (Style)",
        "अंडाशय व बीजांड (Ovary)"
      ],
      "options_en": [
        "Anther",
        "Stigma",
        "Style",
        "Ovary & Ovule"
      ]
    },
    {
      "id": "h2",
      "x": 280,
      "y": 70,
      "label_code": "2",
      "answer_hi": "वर्तिकाग्र (Stigma)",
      "answer_en": "Stigma",
      "options_hi": [
        "परागकोश (Anther)",
        "वर्तिकाग्र (Stigma)",
        "वर्तिका (Style)",
        "अंडाशय व बीजांड (Ovary)"
      ],
      "options_en": [
        "Anther",
        "Stigma",
        "Style",
        "Ovary & Ovule"
      ]
    },
    {
      "id": "h3",
      "x": 280,
      "y": 115,
      "label_code": "3",
      "answer_hi": "वर्तिका (Style)",
      "answer_en": "Style",
      "options_hi": [
        "परागकोश (Anther)",
        "वर्तिकाग्र (Stigma)",
        "वर्तिका (Style)",
        "अंडाशय व बीजांड (Ovary)"
      ],
      "options_en": [
        "Anther",
        "Stigma",
        "Style",
        "Ovary & Ovule"
      ]
    },
    {
      "id": "h4",
      "x": 280,
      "y": 180,
      "label_code": "4",
      "answer_hi": "अंडाशय व बीजांड (Ovary)",
      "answer_en": "Ovary & Ovule",
      "options_hi": [
        "परागकोश (Anther)",
        "वर्तिकाग्र (Stigma)",
        "वर्तिका (Style)",
        "अंडाशय व बीजांड (Ovary)"
      ],
      "options_en": [
        "Anther",
        "Stigma",
        "Style",
        "Ovary & Ovule"
      ]
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000022-0008-4000-8000-000000000005', 'bseb-10-sci', 'bseb-10-sci-ch8', 'Plant Fertilisation Sequence', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB 2023',
    'पुष्पी पादपों में परागण से बीज बनने तक के सही क्रमिक चरण सजाएँ:',
    'Arrange the tokens in exact order from pollen transfer to seed formation:',
    NULL, NULL,
    'परागकण वर्तिकाग्र पर गिरते हैं, पराग नलिका बीजांड में जाती है और बीज बनता है।', 'Pollen lands on stigma, pollen tube enters ovule, and a seed forms.',
    'सही क्रम: परागकण → वर्तिकाग्र → पराग नलिका → बीजांड → बीज।', 'Correct sequence: Pollen grain → Stigma → Pollen tube → Ovule → Seed.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "परागण से बीज निर्माण का सही क्रम बनाएँ",
  "prompt_en": "Assemble the Pollination-to-Seed pathway",
  "grammar_formula": "Pollen → Stigma → Pollen Tube → Ovule → Seed",
  "tokens": [
    "परागकण",
    "→",
    "वर्तिकाग्र",
    "→",
    "पराग नलिका",
    "→",
    "बीजांड",
    "→",
    "बीज"
  ],
  "distractors": [
    "बाह्यदल",
    "जाइलम",
    "रंध्र"
  ],
  "correct_sentence": "परागकण → वर्तिकाग्र → पराग नलिका → बीजांड → बीज",
  "pronunciation_hi": "परागकण से वर्तिकाग्र से पराग नलिका से बीजांड से बीज"
}$json$::jsonb,
    true
  ),
  (
    '10000022-0008-4000-8000-000000000006', 'bseb-10-sci', 'bseb-10-sci-ch8', 'Bhagalpur Mango Grafting Lab', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2024',
    'भागलपुर का एक बागवान अपने प्रसिद्ध मीठे मालदह आम के ठीक वैसे ही गुणों वाले 50 नए पौधे जल्दी फल देने के लिए तैयार करना चाहता है। वह कौन-सी जनन विधि चुने?',
    'A Bhagalpur orchard farmer wants 50 new mango saplings bearing identical sweet Maldah fruit in fewer years. Which reproduction method should he choose?',
    NULL, NULL,
    'बीज से विभिन्नता आ सकती है और फल देर से आते हैं; अलैंगिक पौध-प्रवर्धन चुनें।', 'Seeds introduce variation and delay fruiting; pick an asexual plant method.',
    'कायिक प्रवर्धन (कलम बाँधना / Grafting) से पौधे जनक के बिल्कुल समान मीठे फल देते हैं और बीज से उगे पौधों की तुलना में जल्दी फलते हैं।', 'Vegetative propagation (grafting) ensures genetically identical sweet fruits and much earlier fruiting.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "PROMPT_BUILDER",
  "scene_title_hi": "भागलपुर आम बागवानी विज्ञान लैब",
  "scene_title_en": "Bhagalpur Mango Orchard Science Lab",
  "prompt_hi": "ठीक जनक जैसे मीठे आम और शीघ्र फलन पाने के लिए बागवान को कौन-सी विधि अपनानी चाहिए?",
  "prompt_en": "Which method yields identical sweet mangoes and early fruiting for the orchard farmer?",
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "अन्य किस्म के आम से पर-परागण द्वारा बीज बोना",
      "label_en": "Cross-pollination with another variety and sowing seeds"
    },
    {
      "id": "c2",
      "icon": "PenTool",
      "label_hi": "राइजोपस जैसी बीजाणुधानी उगाना",
      "label_en": "Growing Rhizopus-like sporangia"
    },
    {
      "id": "c3",
      "icon": "Search",
      "label_hi": "केवल पत्तियों को सूखाकर खेत में डालना",
      "label_en": "Spreading dried mango leaves on soil"
    },
    {
      "id": "c4",
      "icon": "Sparkles",
      "label_hi": "कायिक प्रवर्धन — कलम बाँधना (Grafting)",
      "label_en": "Vegetative propagation via Grafting"
    }
  ],
  "correct_choice_id": "c4"
}$json$::jsonb,
    true
  ),
  (
    '10000022-0008-4000-8000-000000000007', 'bseb-10-sci', 'bseb-10-sci-ch8', 'Anther Contents', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2025',
    'पुष्प के परागकोश (Anther) में निम्नलिखित में से क्या पाया जाता है?',
    'The anther of a flower contains:',
    $json$[{"key":"A","text_hi":"परागकण (Pollen grains)","text_en":"Pollen grains"},{"key":"B","text_hi":"बाह्यदल (Sepals)","text_en":"Sepals"},{"key":"C","text_hi":"अंडाशय (Ovary)","text_en":"Ovary"},{"key":"D","text_hi":"अंडप (Carpel)","text_en":"Carpel"}]$json$::jsonb, 'A',
    'ये पीले चूर्ण जैसे कण हैं जिनमें नर युग्मक होते हैं।', 'Powdery yellow grains containing male gametes.',
    'पुंकेसर के परागकोश में परागकण (Pollen grains) बनते हैं।', 'Pollen grains are produced inside the anther of a stamen.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0008-4000-8000-000000000008', 'bseb-10-sci', 'bseb-10-sci-ch8', 'Budding Organism', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'अलैंगिक जनन मुकुलन (Budding) द्वारा निम्नलिखित में से किसमें होता है?',
    'Asexual reproduction takes place through budding in:',
    $json$[{"key":"A","text_hi":"अमीबा","text_en":"Amoeba"},{"key":"B","text_hi":"यीस्ट (Yeast)","text_en":"Yeast"},{"key":"C","text_hi":"प्लाज्मोडियम","text_en":"Plasmodium"},{"key":"D","text_hi":"लेस्मानिया","text_en":"Leishmania"}]$json$::jsonb, 'B',
    'हाइड्रा और यह एककोशिकीय कवक दोनों मुकुल बनाकर जनन करते हैं।', 'Both Hydra and this unicellular fungus reproduce by forming buds.',
    'यीस्ट और हाइड्रा में अलैंगिक जनन मुकुलन (Budding) द्वारा होता है।', 'Yeast and Hydra reproduce asexually by budding.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0008-4000-8000-000000000009', 'bseb-10-sci', 'bseb-10-sci-ch8', 'Fertilisation Site Human', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'मानव मादा में अंडाणु और शुक्राणु का निषेचन (Fertilisation) किस अंग में होता है?',
    'In human females, fertilisation of egg by sperm takes place inside the:',
    $json$[{"key":"A","text_hi":"गर्भाशय (Uterus)","text_en":"Uterus"},{"key":"B","text_hi":"योनि (Vagina)","text_en":"Vagina"},{"key":"C","text_hi":"फैलोपियन नलिका (अंडवाहिका)","text_en":"Fallopian tube (Oviduct)"},{"key":"D","text_hi":"अंडाशय (Ovary)","text_en":"Ovary"}]$json$::jsonb, 'C',
    'यह अंडाशय को गर्भाशय से जोड़ने वाली पतली नलिका है।', 'It is the slender tube connecting the ovary to the uterus.',
    'मानव में निषेचन अंडवाहिका (फैलोपियन नलिका) में होता है और उसके बाद भ्रूण गर्भाशय में रोपित होता है।', 'Human fertilisation occurs in the Fallopian tube; the embryo then implants in the uterus.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0008-4000-8000-000000000010', 'bseb-10-sci', 'bseb-10-sci-ch8', 'Unisexual Flower', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2023',
    'निम्नलिखित में से कौन-सा पौधा एकलिंगी पुष्प (Unisexual Flower) का उदाहरण है?',
    'Which of the following is an example of a unisexual flower?',
    $json$[{"key":"A","text_hi":"गुड़हल (Hibiscus)","text_en":"Hibiscus"},{"key":"B","text_hi":"सरसों (Mustard)","text_en":"Mustard"},{"key":"C","text_hi":"मटर (Pea)","text_en":"Pea"},{"key":"D","text_hi":"पपीता (Papaya)","text_en":"Papaya"}]$json$::jsonb, 'D',
    'पपीता और तरबूज के पुष्पों में या तो केवल पुंकेसर या केवल स्त्रीकेसर होता है।', 'Papaya and watermelon flowers possess either stamens or pistil, never both.',
    'पपीता और तरबूज एकलिंगी पुष्प हैं, जबकि गुड़हल व सरसों उभयलिंगी पुष्प हैं।', 'Papaya and watermelon are unisexual; Hibiscus and mustard are bisexual.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0008-4000-8000-000000000011', 'bseb-10-sci', 'bseb-10-sci-ch8', 'Ovary to Fruit', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2022',
    'निषेचन के पश्चात पुष्प का अंडाशय (Ovary) किसमें परिवर्तित हो जाता है?',
    'After fertilisation, the ovary of a flower develops into a:',
    $json$[{"key":"A","text_hi":"फल (Fruit)","text_en":"Fruit"},{"key":"B","text_hi":"बीज (Seed)","text_en":"Seed"},{"key":"C","text_hi":"परागकण (Pollen)","text_en":"Pollen"},{"key":"D","text_hi":"बाह्यदल (Sepal)","text_en":"Sepal"}]$json$::jsonb, 'A',
    'बीजांड बीज बनता है और अंडाशय उसके बाहर का गूदेदार आवरण बनता है।', 'Ovule becomes the seed while the ovary swells into the edible covering around it.',
    'निषेचन के बाद अंडाशय तेजी से वृद्धि कर फल (Fruit) बनता है और बीजांड बीज बन जाता है।', 'Following fertilisation, the ovary ripens into a fruit and ovules become seeds.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0008-4000-8000-000000000012', 'bseb-10-sci', 'bseb-10-sci-ch8', 'Multiple Fission Plasmodium', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2021',
    'मलेरिया परजीवी प्लाज्मोडियम (Plasmodium) में अलैंगिक जनन किस विधि द्वारा होता है?',
    'The malaria parasite Plasmodium reproduces asexually by:',
    $json$[{"key":"A","text_hi":"मुकुलन (Budding)","text_en":"Budding"},{"key":"B","text_hi":"बहुखंडन (Multiple Fission)","text_en":"Multiple Fission"},{"key":"C","text_hi":"खंडन (Fragmentation)","text_en":"Fragmentation"},{"key":"D","text_hi":"कायिक प्रवर्धन","text_en":"Vegetative propagation"}]$json$::jsonb, 'B',
    'इसमें एक कोशिका एक साथ अनेक संतति कोशिकाओं में विभाजित हो जाती है।', 'One parent cell simultaneously splits into numerous daughter cells.',
    'प्लाज्मोडियम बहुखंडन (Multiple Fission) द्वारा एक साथ अनेक संतति कोशिकाएँ बनाता है।', 'Plasmodium divides into many daughter cells simultaneously by multiple fission.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0008-4000-8000-000000000013', 'bseb-10-sci', 'bseb-10-sci-ch8', 'Not Female Organ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2023',
    'निम्नलिखित में से कौन मानव मादा जनन तंत्र का भाग नहीं है?',
    'Which of the following is NOT a part of the female reproductive system in human beings?',
    $json$[{"key":"A","text_hi":"अंडाशय (Ovary)","text_en":"Ovary"},{"key":"B","text_hi":"गर्भाशय (Uterus)","text_en":"Uterus"},{"key":"C","text_hi":"शुक्रवाहिका (Vas deferens)","text_en":"Vas deferens"},{"key":"D","text_hi":"डिंबवाहिनी (Fallopian tube)","text_en":"Fallopian tube"}]$json$::jsonb, 'C',
    'यह वृषण से शुक्राणुओं को ले जाने वाली नर नलिका है।', 'This duct carries sperms from the testes in males.',
    'शुक्रवाहिका (Vas deferens) नर जनन तंत्र का भाग है, मादा जनन तंत्र का नहीं।', 'Vas deferens belongs to the male reproductive system.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0008-4000-8000-000000000014', 'bseb-10-sci', 'bseb-10-sci-ch8', 'Condom Dual Protection', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2025',
    'गर्भनिरोधन की कौन-सी विधि अनचाहे गर्भ के साथ-साथ HIV-AIDS जैसे यौन संचारित रोगों (STD) से भी सुरक्षा प्रदान करती है?',
    'Which contraceptive method prevents unwanted pregnancy AND also protects against STDs like HIV-AIDS?',
    $json$[{"key":"A","text_hi":"कॉपर-T (IUCD)","text_en":"Copper-T (IUCD)"},{"key":"B","text_hi":"गर्भनिरोधक गोलियाँ","text_en":"Oral pills"},{"key":"C","text_hi":"महिला नसबंदी (Tubectomy)","text_en":"Tubectomy"},{"key":"D","text_hi":"यांत्रिक अवरोध (कंडोम)","text_en":"Mechanical barrier (Condom)"}]$json$::jsonb, 'D',
    'यह शारीरिक द्रवों के सीधे संपर्क को रोकने वाला भौतिक अवरोध है।', 'It provides a physical barrier preventing exchange of body fluids.',
    'केवल यांत्रिक अवरोध (कंडोम) ही गर्भनिरोधन के साथ-साथ STD संक्रमण के खतरे को कम करता है।', 'Only barrier methods (condoms) reduce STD transmission along with preventing pregnancy.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0008-4000-8000-000000000015', 'bseb-10-sci', 'bseb-10-sci-ch8', 'Bryophyllum Leaf Propagation', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2023',
    'किस पौधे की पत्ती की कोर (किनारों) पर कलिकाएँ उगकर नए पौधे को जन्म देती हैं?',
    'In which plant do buds develop along the leaf margins to grow into new plants?',
    $json$[{"key":"A","text_hi":"ब्रायोफिलम (Bryophyllum)","text_en":"Bryophyllum"},{"key":"B","text_hi":"मटर (Pea)","text_en":"Pea"},{"key":"C","text_hi":"गेहूँ (Wheat)","text_en":"Wheat"},{"key":"D","text_hi":"सरसों (Mustard)","text_en":"Mustard"}]$json$::jsonb, 'A',
    'इसे पत्थरचट्टा भी कहा जाता है और यह पत्ती से कायिक प्रवर्धन का प्रसिद्ध उदाहरण है।', 'A classic textbook example of vegetative propagation by leaves.',
    'ब्रायोफिलम की पत्तियों के किनारों की खाँच में अपस्थानिक कलिकाएँ बनती हैं जो मिट्टी में गिरकर नया पौधा उगाती हैं।', 'Bryophyllum forms adventitious buds along leaf notches that sprout into new plants.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0008-4000-8000-000000000016', 'bseb-10-sci', 'bseb-10-sci-ch8', 'Planaria Regeneration', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2024',
    'प्लेनेरिया (Planaria) को यदि कई टुकड़ों में काट दिया जाए, तो प्रत्येक टुकड़े से नया जीव बनने की प्रक्रिया क्या कहलाती है?',
    'When Planaria is cut into pieces, each piece grows into a complete organism by:',
    $json$[{"key":"A","text_hi":"मुकुलन","text_en":"Budding"},{"key":"B","text_hi":"पुनरुद्भवन (Regeneration)","text_en":"Regeneration"},{"key":"C","text_hi":"द्विखंडन","text_en":"Binary fission"},{"key":"D","text_hi":"बीजाणु समासंघ","text_en":"Spore formation"}]$json$::jsonb, 'B',
    'इस शब्द का अर्थ "पुनः उद्भव / दोबारा पूरा बनना" है।', 'The term literally means re-growing whole lost body parts.',
    'प्लेनेरिया और हाइड्रा में विशिष्ट कोशिकाओं द्वारा कटे अंग से पूर्ण जीव बनने को पुनरुद्भवन (Regeneration) कहते हैं।', 'Planaria rebuilds complete individuals from cut fragments via regeneration.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0008-4000-8000-000000000017', 'bseb-10-sci', 'bseb-10-sci-ch8', 'Rhizopus Spore Formation', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2022',
    'गीली ब्रेड पर उगने वाले कवक राइजोपस (Rhizopus) में जनन किस संरचना द्वारा होता है?',
    'Bread mould (Rhizopus) reproduces asexually through:',
    $json$[{"key":"A","text_hi":"द्विखंडन","text_en":"Binary fission"},{"key":"B","text_hi":"परागकण","text_en":"Pollen grains"},{"key":"C","text_hi":"बीजाणु (Spores)","text_en":"Spores"},{"key":"D","text_hi":"कलम बाँधना","text_en":"Grafting"}]$json$::jsonb, 'C',
    'इसके गोल गुब्बारे जैसी बीजाणुधानी (Sporangium) में मोटी भित्ति वाली संरचनाएँ बनती हैं।', 'Thick-walled tiny structures produced inside blob-like sporangia.',
    'राइजोपस बीजाणुधानी के भीतर असंख्य बीजाणु (Spores) बनाकर अलैंगिक जनन करता है।', 'Rhizopus produces numerous protective spores inside sporangia.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0008-4000-8000-000000000018', 'bseb-10-sci', 'bseb-10-sci-ch8', 'Viral STD HIV-AIDS', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2025',
    'निम्नलिखित में से कौन-सा युग्म विषाणुजनित (Viral) यौन संचारित रोगों का है?',
    'Which pair represents viral sexually transmitted diseases (STDs)?',
    $json$[{"key":"A","text_hi":"गोनोरिया तथा सिफलिस","text_en":"Gonorrhoea and Syphilis"},{"key":"B","text_hi":"मलेरिया तथा कालाजार","text_en":"Malaria and Kala-azar"},{"key":"C","text_hi":"गोनोरिया तथा मस्सा","text_en":"Gonorrhoea and Warts"},{"key":"D","text_hi":"HIV-AIDS तथा मस्सा (Warts)","text_en":"HIV-AIDS and Warts"}]$json$::jsonb, 'D',
    'गोनोरिया और सिफलिस जीवाणु (Bacteria) से होते हैं, विषाणु (Virus) से नहीं।', 'Gonorrhoea and Syphilis are bacterial, not viral.',
    'HIV-AIDS और मस्सा (Warts) विषाणुजनित यौन संचारित रोग हैं।', 'HIV-AIDS and Warts are caused by viruses.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0008-4000-8000-000000000019', 'bseb-10-sci', 'bseb-10-sci-ch8', 'Placenta Role 2M', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2024',
    'माँ के शरीर में गर्भस्थ भ्रूण को पोषण किस प्रकार प्राप्त होता है? अपरा (Placenta) के दो प्रमुख कार्य लिखें।',
    'How does the embryo get nourishment inside the mother’s body? State two key functions of the Placenta.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    'माँ के गर्भाशय में भ्रूण को पोषण एक विशेष तश्तरीनुमा ऊतक **अपरा (Placenta)** द्वारा मिलता है, जो गर्भाशय की दीवार में धँसा होता है। इसमें भ्रूण की ओर प्रवर्ध (Villi) तथा माँ की ओर रक्त स्थान होते हैं।

**अपरा के दो कार्य:**
1. माँ के रक्त से **ग्लूकोज, अमीनो अम्ल और ऑक्सीजन** भ्रूण तक पहुँचाना।
2. भ्रूण द्वारा उत्पन्न **अपशिष्ट पदार्थों ($CO_2$ व यूरिया)** को माँ के रक्त में स्थानांतरित कर बाहर निकालना।', 'Inside the mother’s uterus, the embryo receives nourishment via a special disc-like tissue called the **Placenta** embedded in the uterine wall, equipped with villi on the embryo’s side and blood spaces on the mother’s side.

**Two Functions of Placenta:**
1. Transfers **glucose, nutrients, and oxygen** from mother’s blood to the embryo.
2. Removes **embryonic waste products ($CO_2$ and urea)** back into the mother’s blood.',
    $json$[{"cue_hi":"अपरा = गर्भाशय में तश्तरीनुमा ऊतक (प्रवर्ध युक्त)","cue_en":"Placenta = disc-like tissue with villi in uterus"},{"cue_hi":"कार्य: ग्लूकोज/O₂ आपूर्ति + अपशिष्ट निष्कासन","cue_en":"Functions: glucose/O₂ supply + waste removal"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"अपरा (Placenta) की संरचना एवं प्रवर्ध द्वारा माँ-भ्रूण संपर्क की व्याख्या","criterion_en":"Explanation of placenta disc structure and villi interface"},{"step_no":2,"marks":1,"criterion_hi":"पोषण/O₂ आपूर्ति तथा अपशिष्ट निष्कासन — दोनों कार्यों का उल्लेख","criterion_en":"Both functions: nutrient/O₂ supply and waste removal"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0008-4000-8000-000000000020', 'bseb-10-sci', 'bseb-10-sci-ch8', 'Flower LS & Fertilisation 5M', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2024',
    'उभयलिंगी पुष्प की अनुदैर्ध्य काट (Longitudinal Section) का स्वच्छ चित्र वर्णन करें। परागण, निषेचन तथा निषेचन के पश्चात पुष्प में होने वाले परिवर्तनों की व्याख्या करें।',
    'Describe the longitudinal section of a bisexual flower with a clear diagram description. Explain pollination, fertilisation, and post-fertilisation changes.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    '### 1. उभयलिंगी पुष्प की संरचना (नामांकित चित्र वर्णन)
एक पूर्ण उभयलिंगी पुष्प (जैसे गुड़हल/सरसों) में चार चक्र होते हैं:
- **बाह्यदल (Sepals):** सबसे बाहरी हरी पत्तियाँ जो कली अवस्था में सुरक्षा करती हैं।
- **दल / पंखुड़ियाँ (Petals):** रंगीन भाग जो कीटों को परागण हेतु आकर्षित करते हैं।
- **पुंकेसर (Stamen — नर अंग):** तंतु और **परागकोश (Anther)** जिसमें **परागकण** बनते हैं।
- **स्त्रीकेसर (Pistil — मादा अंग):** शीर्ष पर चिपचिपा **वर्तिकाग्र (Stigma)**, मध्य में नली **वर्तिका (Style)** तथा आधार पर फूला हुआ **अंडाशय (Ovary)** जिसके भीतर **बीजांड (Ovule)** व अंड कोशिका होती है।

### 2. परागण (Pollination)
परागकोश से परागकणों का वर्तिकाग्र पर पहुँचना परागण है — एक ही पुष्प में हो तो **स्व-परागण**, और वायु/जल/कीटों द्वारा दूसरे पौधे के पुष्प पर हो तो **पर-परागण**।

### 3. निषेचन (Fertilisation)
वर्तिकाग्र पर पहुँचकर परागकण से एक **पराग नलिका** वर्तिका से होते हुए बीजांड तक जाती है। नर युग्मक अंड कोशिका से संलयित होकर **युग्मनज (Zygote)** बनाता है।

### 4. निषेचन के पश्चात परिवर्तन
- **युग्मनज** विभाजित होकर **भ्रूण** बनाता है।
- **बीजांड** कठोर आवरण विकसित कर **बीज (Seed)** बन जाता है।
- **अंडाशय** तेजी से वृद्धि कर **फल (Fruit)** बन जाता है और बाह्यदल, दल व पुंकेसर झड़ जाते हैं।', '### 1. Structure of a Bisexual Flower (Diagram Description)
A complete bisexual flower (e.g., Hibiscus/Mustard) has four concentric whorls:
- **Sepals:** Outermost green leaves protecting the bud.
- **Petals:** Brightly coloured structures attracting pollinating insects.
- **Stamens (Male organ):** Filament + **Anther** producing **pollen grains**.
- **Pistil (Female organ):** Sticky **Stigma** at top, slender **Style** in middle, and swollen **Ovary** at base housing **Ovules** with egg cells.

### 2. Pollination
Transfer of pollen from anther to stigma — **Self-pollination** within the same flower/plant, or **Cross-pollination** between different plants via wind, water, or insects.

### 3. Fertilisation
A **pollen tube** grows from the pollen grain down the style into the ovule, delivering the male gamete to fuse with the egg cell and form a **Zygote**.

### 4. Post-Fertilisation Changes
- **Zygote** divides into an **Embryo**.
- **Ovule** develops a tough coat to become the **Seed**.
- **Ovary** grows rapidly and ripens into the **Fruit**, while sepals, petals, and stamens fall off.',
    $json$[{"cue_hi":"4 चक्र: बाह्यदल, दल, पुंकेसर (परागकोश+तंतु), स्त्रीकेसर (वर्तिकाग्र+वर्तिका+अंडाशय)","cue_en":"4 whorls: Sepal, Petal, Stamen, Pistil (Stigma+Style+Ovary)"},{"cue_hi":"परागण: स्व-परागण व पर-परागण","cue_en":"Pollination: Self & Cross pollination"},{"cue_hi":"पराग नलिका → बीजांड → नर+मादा संलयन = युग्मनज","cue_en":"Pollen tube → Ovule → Gamete fusion = Zygote"},{"cue_hi":"रूपांतरण: युग्मनज→भ्रूण, बीजांड→बीज, अंडाशय→फल","cue_en":"Changes: Zygote→Embryo, Ovule→Seed, Ovary→Fruit"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1.5,"criterion_hi":"उभयलिंगी पुष्प के चारों भागों (बाह्यदल, दल, पुंकेसर, स्त्रीकेसर) का स्वच्छ नामांकित चित्र/वर्णन","criterion_en":"Clean labelled flower diagram/description covering all 4 whorls"},{"step_no":2,"marks":1,"criterion_hi":"परागण (स्व-परागण व पर-परागण) की स्पष्ट व्याख्या","criterion_en":"Clear explanation of self and cross pollination"},{"step_no":3,"marks":1,"criterion_hi":"पराग नलिका द्वारा बीजांड में निषेचन व युग्मनज निर्माण","criterion_en":"Pollen tube fertilisation inside ovule forming zygote"},{"step_no":4,"marks":1.5,"criterion_hi":"निषेचन उपरांत परिवर्तन: युग्मनज→भ्रूण, बीजांड→बीज, अंडाशय→फल","criterion_en":"Post-fertilisation changes: Zygote→Embryo, Ovule→Seed, Ovary→Fruit"}]$json$::jsonb,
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
-- CHAPTER 9: BSEB-10-SCI-CH9 — Heredity and Evolution
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-sci-ch9',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: आनुवंशिकता एवं जैव विकास",
  "title_en": "30-Second Mindmap: Heredity and Evolution",
  "read_time_seconds": 30,
  "central_node": {
    "id": "sci9-root",
    "label_hi": "आनुवंशिकता एवं जैव विकास",
    "label_en": "Heredity & Evolution",
    "subtitle_hi": "आनुवंशिकी के जनक: ग्रेगर जॉन मेंडल · जैव विकास: चार्ल्स डार्विन",
    "subtitle_en": "Father of Genetics: Gregor Mendel · Evolution: Charles Darwin"
  },
  "branches": [
    {
      "id": "sci9-b1",
      "label_hi": "1. मेंडल के मटर प्रयोग",
      "label_en": "1. Mendel’s Pea Experiments",
      "color": "#059669",
      "children": [
        {
          "id": "sci9-b1-1",
          "label_hi": "एकसंकर संकरण (Monohybrid)",
          "label_en": "Monohybrid Cross (TT × tt)",
          "detail_hi": "F₁ सभी लंबे (Tt); F₂ लक्षणप्ररूप = 3:1 · जीनप्ररूप = 1:2:1।",
          "detail_en": "F₁ all tall (Tt); F₂ Phenotypic = 3:1 · Genotypic = 1:2:1."
        },
        {
          "id": "sci9-b1-2",
          "label_hi": "द्विसंकर संकरण (Dihybrid)",
          "label_en": "Dihybrid Cross (RRYY × rryy)",
          "detail_hi": "F₂ लक्षणप्ररूप अनुपात = 9 : 3 : 3 : 1 (स्वतंत्र अपव्यूहन नियम)।",
          "detail_en": "F₂ Phenotypic ratio = 9 : 3 : 3 : 1 (Independent assortment)."
        }
      ]
    },
    {
      "id": "sci9-b2",
      "label_hi": "2. मानव लिंग निर्धारण (XX / XY)",
      "label_en": "2. Human Sex Determination",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "sci9-b2-1",
          "label_hi": "23 जोड़ी (46) गुणसूत्र",
          "label_en": "23 Pairs (46) Chromosomes",
          "detail_hi": "22 जोड़ी अलिंगसूत्र + 1 जोड़ी लिंग गुणसूत्र (माता XX, पिता XY)।",
          "detail_en": "22 pairs autosomes + 1 pair sex chromosomes (Mother XX, Father XY)."
        },
        {
          "id": "sci9-b2-2",
          "label_hi": "50% लड़की (XX) : 50% लड़का (XY)",
          "label_en": "50% Girl (XX) : 50% Boy (XY)",
          "detail_hi": "शिशु का लिंग पिता के शुक्राणु (X या Y) से तय होता है, माता से नहीं।",
          "detail_en": "Child’s sex depends solely on father’s sperm (X or Y), never the mother."
        }
      ]
    },
    {
      "id": "sci9-b3",
      "label_hi": "3. जैव विकास व डार्विनवाद",
      "label_en": "3. Evolution & Darwinism",
      "color": "#D97706",
      "children": [
        {
          "id": "sci9-b3-1",
          "label_hi": "उपार्जित बनाम आनुवंशिक लक्षण",
          "label_en": "Acquired vs Inherited Traits",
          "detail_hi": "कायक कोशिका परिवर्तन (पेशियाँ, कटी पूँछ) अगली पीढ़ी में नहीं जाते; DNA परिवर्तन जाते हैं।",
          "detail_en": "Somatic changes are not inherited; only germ-cell DNA changes pass on."
        },
        {
          "id": "sci9-b3-2",
          "label_hi": "प्राकृतिक वरण व आनुवंशिक विचलन",
          "label_en": "Natural Selection & Genetic Drift",
          "detail_hi": "चार्ल्स डार्विन (The Origin of Species); जंगली गोभी से कृत्रिम चयन।",
          "detail_en": "Charles Darwin (Origin of Species); artificial selection in wild cabbage."
        }
      ]
    },
    {
      "id": "sci9-b4",
      "label_hi": "4. विकास के प्रमाण (अंग व जीवाश्म)",
      "label_en": "4. Evidence of Evolution",
      "color": "#7C3AED",
      "children": [
        {
          "id": "sci9-b4-1",
          "label_hi": "समजात बनाम समरूप अंग",
          "label_en": "Homologous vs Analogous Organs",
          "detail_hi": "समजात = समान संरचना, भिन्न कार्य (मानव हाथ व पक्षी पंख); समरूप = भिन्न संरचना, समान कार्य।",
          "detail_en": "Homologous = same structure, different use; Analogous = different structure, same use."
        },
        {
          "id": "sci9-b4-2",
          "label_hi": "जीवाश्म (Fossils) व कार्बन-14",
          "label_en": "Fossils & Carbon-14 Dating",
          "detail_hi": "आर्कियोप्टेरिक्स (सरीसृप-पक्षी कड़ी); C-14 से जीवाश्म की आयु ज्ञात करना।",
          "detail_en": "Archaeopteryx (reptile-bird link); C-14 dating estimates fossil age."
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "sci9-sec1-mendel",
    "order": 1,
    "heading_hi": "1. आनुवंशिकता और ग्रेगर जॉन मेंडल के मटर प्रयोग (3:1 तथा 9:3:3:1)",
    "heading_en": "1. Heredity & Gregor Mendel’s Pea Experiments (3:1 and 9:3:3:1)",
    "analogy_hi": "कभी ध्यान दिया है कि किसी बच्चे के कान की पाली (Earlobe) जुड़ी होती है या स्वतंत्र, और उसकी शक्ल दादा-दादी से मिलती है? इसी रहस्य को सुलझाने के लिए **ग्रेगर जॉन मेंडल** ने बिहार के खेतों में उगने वाले साधारण **मटर (Pisum sativum)** के 7 जोड़ी विपर्यासी लक्षणों पर 8 वर्ष प्रयोग कर **आनुवंशिकी (Genetics)** की नींव रखी!",
    "analogy_en": "Ever noticed how a child’s free or attached earlobes match their grandparents? To decode this mystery, **Gregor Johann Mendel** studied 7 contrasting traits of ordinary garden **pea plants (Pisum sativum)** and laid the foundation of modern **Genetics**!",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "मेंडल का एकसंकर संकरण — F₂ पुनेट वर्ग (Tt × Tt → 3:1 तथा 1:2:1)",
      "title_en": "Mendel’s Monohybrid Cross — F₂ Punnett Square (Tt × Tt)",
      "caption_hi": "F₂ पीढ़ी में 3 लंबे (1 TT + 2 Tt) तथा 1 बौना (1 tt) पौधा बनता है: लक्षणप्ररूप 3:1 एवं जीनप्ररूप 1:2:1।",
      "caption_en": "In F₂ generation, 3 Tall (1 TT + 2 Tt) and 1 Dwarf (1 tt) appear: Phenotypic 3:1 & Genotypic 1:2:1.",
      "viewBox": "0 0 640 270",
      "elements": [
        {
          "kind": "rect",
          "x": 180,
          "y": 65,
          "width": 130,
          "height": 80,
          "fill": "#DCFCE7",
          "stroke": "#059669",
          "strokeWidth": 2.5
        },
        {
          "kind": "rect",
          "x": 310,
          "y": 65,
          "width": 130,
          "height": 80,
          "fill": "#DBEAFE",
          "stroke": "#1E3A8A",
          "strokeWidth": 2.5
        },
        {
          "kind": "rect",
          "x": 180,
          "y": 145,
          "width": 130,
          "height": 80,
          "fill": "#DBEAFE",
          "stroke": "#1E3A8A",
          "strokeWidth": 2.5
        },
        {
          "kind": "rect",
          "x": 310,
          "y": 145,
          "width": 130,
          "height": 80,
          "fill": "#FEF3C7",
          "stroke": "#D97706",
          "strokeWidth": 2.5
        },
        {
          "kind": "label",
          "x": 245,
          "y": 48,
          "text_hi": "युग्मक T",
          "text_en": "Gamete T",
          "fill": "#0F172A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 375,
          "y": 48,
          "text_hi": "युग्मक t",
          "text_en": "Gamete t",
          "fill": "#0F172A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 140,
          "y": 110,
          "text_hi": "युग्मक T",
          "text_en": "Gamete T",
          "fill": "#0F172A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 140,
          "y": 190,
          "text_hi": "युग्मक t",
          "text_en": "Gamete t",
          "fill": "#0F172A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 245,
          "y": 100,
          "text_hi": "TT",
          "text_en": "TT",
          "fill": "#047857",
          "fontSize": 18,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 245,
          "y": 124,
          "text_hi": "शुद्ध लंबा",
          "text_en": "Pure Tall",
          "fill": "#047857",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 375,
          "y": 100,
          "text_hi": "Tt",
          "text_en": "Tt",
          "fill": "#1E3A8A",
          "fontSize": 18,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 375,
          "y": 124,
          "text_hi": "संकर लंबा",
          "text_en": "Hybrid Tall",
          "fill": "#1E3A8A",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 245,
          "y": 180,
          "text_hi": "Tt",
          "text_en": "Tt",
          "fill": "#1E3A8A",
          "fontSize": 18,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 245,
          "y": 204,
          "text_hi": "संकर लंबा",
          "text_en": "Hybrid Tall",
          "fill": "#1E3A8A",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 375,
          "y": 180,
          "text_hi": "tt",
          "text_en": "tt",
          "fill": "#B45309",
          "fontSize": 18,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 375,
          "y": 204,
          "text_hi": "शुद्ध बौना",
          "text_en": "Pure Dwarf",
          "fill": "#B45309",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "rect",
          "x": 465,
          "y": 78,
          "width": 155,
          "height": 132,
          "rx": 10,
          "fill": "#F8FAFC",
          "stroke": "#475569",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 542,
          "y": 108,
          "text_hi": "F₂ अनुपात बॉक्स",
          "text_en": "F₂ Ratio Box",
          "fill": "#0F172A",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 542,
          "y": 138,
          "text_hi": "लक्षणप्ररूप: 3 : 1",
          "text_en": "Phenotype: 3 : 1",
          "fill": "#047857",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 542,
          "y": 164,
          "text_hi": "(3 लंबे : 1 बौना)",
          "text_en": "(3 Tall : 1 Dwarf)",
          "fill": "#475569",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 542,
          "y": 192,
          "text_hi": "जीनप्ररूप: 1 : 2 : 1",
          "text_en": "Genotype: 1 : 2 : 1",
          "fill": "#1E3A8A",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 310,
          "y": 254,
          "text_hi": "प्रभावी लक्षण = लंबा (T) · अप्रभावी लक्षण = बौना (t)",
          "text_en": "Dominant trait = Tall (T) · Recessive trait = Dwarf (t)",
          "fill": "#0F172A",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        }
      ]
    },
    "concept_md_hi": "### मेंडल ने मटर के पौधे (Pisum sativum) को ही क्यों चुना?\n1. मटर का जीवन चक्र बहुत छोटा होता है (एक वर्ष में कई पीढ़ियाँ)।\n2. इसमें 7 जोड़ी स्पष्ट विपर्यासी लक्षण (लंबा/बौना, गोल/झुर्रीदार बीज, पीला/हरा बीज) आसानी से दिखते हैं।\n3. इसमें प्राकृतिक स्व-परागण होता है तथा कृत्रिम पर-परागण भी सरलता से कराया जा सकता है।\n\n### एकसंकर (Monohybrid) बनाम द्विसंकर (Dihybrid) संकरण\n- **एकसंकर संकरण ($TT \\times tt$):** एक जोड़ी लक्षण (ऊँचाई) का अध्ययन।\n  - **$F_1$ पीढ़ी:** सभी पौधे लंबे ($Tt$) — **प्रभाविता का नियम** ($T$ प्रभावी है, $t$ अप्रभावी)।\n  - **$F_2$ पीढ़ी ($Tt \\times Tt$):** लक्षणप्ररूप (Phenotypic) अनुपात = **$3 : 1$**; जीनप्ररूप (Genotypic) अनुपात = **$1 : 2 : 1$** ($TT : Tt : tt$)।\n- **द्विसंकर संकरण ($RRYY \\times rryy$):** दो जोड़ी लक्षण (गोल-पीले बनाम झुर्रीदार-हरे बीज)।\n  - **$F_1$ पीढ़ी:** सभी गोल और पीले ($RrYy$)।\n  - **$F_2$ पीढ़ी:** लक्षणप्ररूप अनुपात = **$9 : 3 : 3 : 1$** (9 गोल-पीले : 3 गोल-हरे : 3 झुर्रीदार-पीले : 1 झुर्रीदार-हरा) — यह **स्वतंत्र अपव्यूहन नियम** सिद्ध करता है कि लक्षण स्वतंत्र रूप से वंशानुगत होते हैं!\n\n### जीन (Gene) लक्षणों को कैसे नियंत्रित करते हैं?\nDNA का वह क्रियात्मक खंड जो किसी विशिष्ट **प्रोटीन (एंजाइम)** के निर्माण की सूचना देता है, **जीन** कहलाता है। यदि पादप हार्मोन बनाने वाला एंजाइम दक्ष है, तो अधिक हार्मोन बनेगा और पौधा लंबा होगा।",
    "concept_md_en": "### Why Did Mendel Choose the Garden Pea (Pisum sativum)?\n1. Short life cycle allowing study of several generations quickly.\n2. Clear 7 pairs of contrasting traits (Tall/Dwarf, Round/Wrinkled seed, Yellow/Green seed).\n3. Naturally self-pollinating yet easy to cross-pollinate artificially.\n\n### Monohybrid vs Dihybrid Crosses\n- **Monohybrid Cross ($TT \\times tt$):** Inheritance of one trait pair (height).\n  - **$F_1$ generation:** All tall ($Tt$) — **Law of Dominance** ($T$ dominant, $t$ recessive).\n  - **$F_2$ generation ($Tt \\times Tt$):** Phenotypic ratio = **$3 : 1$**; Genotypic ratio = **$1 : 2 : 1$** ($TT : Tt : tt$).\n- **Dihybrid Cross ($RRYY \\times rryy$):** Two traits (Round-Yellow vs Wrinkled-Green seeds).\n  - **$F_1$ generation:** All Round-Yellow ($RrYy$).\n  - **$F_2$ generation:** Phenotypic ratio = **$9 : 3 : 3 : 1$** — proving **Law of Independent Assortment** (traits are inherited independently)!\n\n### How Do Genes Control Traits?\nA **gene** is a functional segment of DNA coding for a specific **protein (enzyme)**. An efficient enzyme makes abundant growth hormone, producing a tall plant.",
    "exam_tip_hi": "ध्यान दें: एकसंकर $F_2$ का **लक्षणप्ररूप $3:1$** और **जीनप्ररूप $1:2:1$** होता है; द्विसंकर $F_2$ का लक्षणप्ररूप **$9:3:3:1$** — प्रश्न ध्यान से पढ़कर सही अनुपात चुनें!",
    "exam_tip_en": "Read carefully: Monohybrid $F_2$ **Phenotype = $3:1$**, **Genotype = $1:2:1$**; Dihybrid $F_2$ **Phenotype = $9:3:3:1$**!",
    "glossary_terms": [
      {
        "term_hi": "जीन (Gene)",
        "term_en": "Gene",
        "pronunciation_hi": "जीन",
        "definition_hi": "आनुवंशिकता की मूल क्रियात्मक इकाई — DNA का वह खंड जो एक विशिष्ट प्रोटीन का संश्लेषण नियंत्रित करता है।",
        "definition_en": "Basic functional unit of heredity — a DNA segment encoding a specific protein."
      },
      {
        "term_hi": "प्रभावी व अप्रभावी लक्षण",
        "term_en": "Dominant & Recessive Trait",
        "pronunciation_hi": "डॉमिनेंट और रिसेसिव ट्रेट",
        "definition_hi": "एक प्रति होने पर भी दिखने वाला लक्षण प्रभावी (T); केवल दोनों प्रतियाँ समान (tt) होने पर दिखने वाला अप्रभावी।",
        "definition_en": "Trait expressed even in single copy is Dominant (T); trait expressed only in pair (tt) is Recessive."
      }
    ],
    "quick_check": {
      "q_hi": "मेंडल के द्विसंकर संकरण की $F_2$ पीढ़ी में लक्षणप्ररूप अनुपात क्या प्राप्त हुआ?",
      "q_en": "What phenotypic ratio did Mendel obtain in the $F_2$ generation of a dihybrid cross?",
      "answer_hi": "9 : 3 : 3 : 1 (9 गोल-पीले : 3 गोल-हरे : 3 झुर्रीदार-पीले : 1 झुर्रीदार-हरा)।",
      "answer_en": "9 : 3 : 3 : 1."
    }
  },
  {
    "id": "sci9-sec2-sex-determination",
    "order": 2,
    "heading_hi": "2. मानव में लिंग निर्धारण (XX / XY क्रोमोसोम विज्ञान)",
    "heading_en": "2. Sex Determination in Human Beings (XX / XY Chromosomes)",
    "analogy_hi": "यह एक सिक्का उछालने जैसा 50–50 विज्ञान है! माता के पास हमेशा केवल **$X$** गुणसूत्र होते हैं ($XX$), जबकि पिता के पास आधे शुक्राणु **$X$** और आधे **$Y$** होते हैं ($XY$)। अतः शिशु का लड़की ($XX$) या लड़का ($XY$) होना पूरी तरह **पिता के शुक्राणु** से निर्धारित होता है — समाज में माता को दोष देना वैज्ञानिक रूप से पूर्णतः गलत है!",
    "analogy_en": "It is a pure 50–50 coin-flip of biology! Every egg from the mother carries only **$X$** ($XX$), while father’s sperms are half **$X$** and half **$Y$** ($XY$). Therefore, whether a child is a girl ($XX$) or a boy ($XY$) depends strictly on the **father’s sperm** — blaming the mother is scientifically baseless!",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "मानव में लिंग निर्धारण का आरेख (50% लड़की XX : 50% लड़का XY)",
      "title_en": "Human Sex Determination Chart (50% Girl XX : 50% Boy XY)",
      "caption_hi": "माता हमेशा X गुणसूत्र देती है; यदि पिता का X मिले तो लड़की (XX), यदि पिता का Y मिले तो लड़का (XY)।",
      "caption_en": "Mother always contributes X; father’s X yields a girl (XX) and father’s Y yields a boy (XY).",
      "viewBox": "0 0 640 270",
      "elements": [
        {
          "kind": "rect",
          "x": 95,
          "y": 20,
          "width": 160,
          "height": 48,
          "rx": 10,
          "fill": "#FCE7F3",
          "stroke": "#DB2777",
          "strokeWidth": 2.5
        },
        {
          "kind": "rect",
          "x": 385,
          "y": 20,
          "width": 160,
          "height": 48,
          "rx": 10,
          "fill": "#DBEAFE",
          "stroke": "#1E3A8A",
          "strokeWidth": 2.5
        },
        {
          "kind": "circle",
          "cx": 140,
          "cy": 122,
          "r": 22,
          "fill": "#FBCFE8",
          "stroke": "#DB2777",
          "strokeWidth": 2
        },
        {
          "kind": "circle",
          "cx": 215,
          "cy": 122,
          "r": 22,
          "fill": "#FBCFE8",
          "stroke": "#DB2777",
          "strokeWidth": 2
        },
        {
          "kind": "circle",
          "cx": 425,
          "cy": 122,
          "r": 22,
          "fill": "#BFDBFE",
          "stroke": "#1E3A8A",
          "strokeWidth": 2
        },
        {
          "kind": "circle",
          "cx": 500,
          "cy": 122,
          "r": 22,
          "fill": "#A7F3D0",
          "stroke": "#059669",
          "strokeWidth": 2
        },
        {
          "kind": "arrow",
          "x1": 155,
          "y1": 68,
          "x2": 142,
          "y2": 98,
          "stroke": "#DB2777",
          "strokeWidth": 2
        },
        {
          "kind": "arrow",
          "x1": 195,
          "y1": 68,
          "x2": 212,
          "y2": 98,
          "stroke": "#DB2777",
          "strokeWidth": 2
        },
        {
          "kind": "arrow",
          "x1": 445,
          "y1": 68,
          "x2": 428,
          "y2": 98,
          "stroke": "#1E3A8A",
          "strokeWidth": 2
        },
        {
          "kind": "arrow",
          "x1": 485,
          "y1": 68,
          "x2": 498,
          "y2": 98,
          "stroke": "#059669",
          "strokeWidth": 2
        },
        {
          "kind": "arrow",
          "x1": 140,
          "y1": 144,
          "x2": 205,
          "y2": 198,
          "stroke": "#DB2777",
          "strokeWidth": 2
        },
        {
          "kind": "arrow",
          "x1": 425,
          "y1": 144,
          "x2": 235,
          "y2": 198,
          "stroke": "#1E3A8A",
          "strokeWidth": 2
        },
        {
          "kind": "arrow",
          "x1": 215,
          "y1": 144,
          "x2": 410,
          "y2": 198,
          "stroke": "#DB2777",
          "strokeWidth": 2
        },
        {
          "kind": "arrow",
          "x1": 500,
          "y1": 144,
          "x2": 440,
          "y2": 198,
          "stroke": "#059669",
          "strokeWidth": 2
        },
        {
          "kind": "rect",
          "x": 125,
          "y": 202,
          "width": 175,
          "height": 50,
          "rx": 10,
          "fill": "#FCE7F3",
          "stroke": "#BE185D",
          "strokeWidth": 2.5
        },
        {
          "kind": "rect",
          "x": 340,
          "y": 202,
          "width": 175,
          "height": 50,
          "rx": 10,
          "fill": "#DCFCE7",
          "stroke": "#047857",
          "strokeWidth": 2.5
        },
        {
          "kind": "label",
          "x": 175,
          "y": 49,
          "text_hi": "माता (मादा: XX)",
          "text_en": "Mother (Female: XX)",
          "fill": "#9D174D",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 465,
          "y": 49,
          "text_hi": "पिता (नर: XY)",
          "text_en": "Father (Male: XY)",
          "fill": "#1E3A8A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 140,
          "y": 127,
          "text_hi": "X",
          "text_en": "X",
          "fill": "#9D174D",
          "fontSize": 15,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 215,
          "y": 127,
          "text_hi": "X",
          "text_en": "X",
          "fill": "#9D174D",
          "fontSize": 15,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 425,
          "y": 127,
          "text_hi": "X",
          "text_en": "X",
          "fill": "#1E3A8A",
          "fontSize": 15,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 500,
          "y": 127,
          "text_hi": "Y",
          "text_en": "Y",
          "fill": "#047857",
          "fontSize": 15,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 212,
          "y": 232,
          "text_hi": "XX — लड़की (50%)",
          "text_en": "XX — Girl (50%)",
          "fill": "#9D174D",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 428,
          "y": 232,
          "text_hi": "XY — लड़का (50%)",
          "text_en": "XY — Boy (50%)",
          "fill": "#047857",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        }
      ]
    },
    "concept_md_hi": "### मानव गुणसूत्र संरचना (BSEB OMR सुपर-हॉट)\n- मनुष्य की प्रत्येक कायिक कोशिका में **23 जोड़ी (कुल 46) गुणसूत्र** होते हैं।\n- इनमें **22 जोड़ी अलिंगसूत्र (Autosomes)** नर और मादा में एक समान होते हैं।\n- **23वीं जोड़ी लिंग गुणसूत्र (Sex Chromosomes)** होती है: स्त्रियों में पूर्ण जोड़ा **$XX$**, जबकि पुरुषों में असमान जोड़ा **$XY$** ($Y$ गुणसूत्र छोटा होता है)।\n- **अन्य जीवों में लिंग निर्धारण:** कुछ सरीसृपों (कछुआ/छिपकली) में निषेचित अंडे के **तापमान** से लिंग तय होता है, और घोंघे (Snails) अपना लिंग बदल भी सकते हैं — यानी हर प्राणी में लिंग निर्धारण आनुवंशिक नहीं होता!",
    "concept_md_en": "### Human Chromosomal Setup (Super-Hot BSEB OMR)\n- Every human body cell holds **23 pairs (46 total) chromosomes**.\n- **22 pairs are Autosomes**, identical in males and females.\n- The **23rd pair is Sex Chromosomes**: females have a matched **$XX$** pair, whereas males have a mismatched **$XY$** pair ($Y$ is shorter).\n- **In other species:** In some reptiles (turtles/lizards), incubation **temperature** determines sex, and snails can even switch sex — proving sex determination is not purely genetic across all animals!",
    "exam_tip_hi": "OMR ट्रिक: \"मनुष्य में कितने जोड़े गुणसूत्र होते हैं?\" → **23 जोड़े**; यदि \"कुल संख्या\" पूछे तो **46 गुणसूत्र**!",
    "exam_tip_en": "Read carefully: **23 pairs** of chromosomes = **46 total** chromosomes in humans!",
    "glossary_terms": [
      {
        "term_hi": "लिंग गुणसूत्र (Sex Chromosomes)",
        "term_en": "Sex Chromosomes",
        "pronunciation_hi": "सेक्स क्रोमोसोम्स",
        "definition_hi": "मानव की 23वीं गुणसूत्र जोड़ी (मादा में XX, नर में XY) जो संतान का लिंग निर्धारित करती है।",
        "definition_en": "The 23rd chromosome pair in humans (XX in females, XY in males) determining biological sex."
      },
      {
        "term_hi": "अलिंगसूत्र (Autosomes)",
        "term_en": "Autosomes",
        "pronunciation_hi": "ऑटोसोम्स",
        "definition_hi": "मानव की प्रथम 22 जोड़ी गुणसूत्र जो शारीरिक लक्षण नियंत्रित करते हैं।",
        "definition_en": "First 22 pairs of human chromosomes governing general body traits."
      }
    ],
    "quick_check": {
      "q_hi": "मानव में नर और मादा के लिंग गुणसूत्र जोड़े क्रमशः क्या होते हैं?",
      "q_en": "What are the sex chromosome pairs in human males and females respectively?",
      "answer_hi": "नर = XY; मादा = XX।",
      "answer_en": "Male = XY; Female = XX."
    }
  },
  {
    "id": "sci9-sec3-evolution-evidence",
    "order": 3,
    "heading_hi": "3. जैव विकास, उपार्जित-आनुवंशिक लक्षण, समजात-समरूप अंग और जीवाश्म",
    "heading_en": "3. Evolution, Acquired vs Inherited Traits, Homologous/Analogous Organs & Fossils",
    "analogy_hi": "यदि कोई पहलवान रोज़ व्यायाम करके मज़बूत डोले बना ले या किसी चूहे की पूँछ काट दी जाए, तो क्या उसका बच्चा भी पहलवान या बिना पूँछ का पैदा होगा? **बिलकुल नहीं!** क्योंकि यह **उपार्जित लक्षण** है जिसने जनन कोशिका के DNA को नहीं बदला! वहीं करोड़ों वर्ष पहले के **जीवाश्म** धरती की किताब के पन्ने हैं जो दिखाते हैं कि सरल जीवों से जटिल जीव कैसे विकसित हुए!",
    "analogy_en": "If a wrestler builds huge biceps or a mouse’s tail is cut off, will their offspring be born muscular or tailless? **Never!** Because those are **acquired traits** that do not alter germ-cell DNA! Meanwhile, **fossils** act like pages in Earth’s stone history book revealing how complex organisms evolved from simpler ancestors!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "जैव विकास के दो सबसे महत्वपूर्ण बोर्ड अंतर: उपार्जित बनाम आनुवंशिक एवं समजात बनाम समरूप",
      "title_en": "Two Most Crucial Board Comparisons: Acquired vs Inherited & Homologous vs Analogous",
      "headers_hi": [
        "युग्म / श्रेणी",
        "पहला प्रकार",
        "दूसरा प्रकार",
        "BSEB मानक उदाहरण"
      ],
      "headers_en": [
        "Pair / Category",
        "First Type",
        "Second Type",
        "Classic BSEB Examples"
      ],
      "rows": [
        {
          "cells_hi": [
            "लक्षण प्रकार",
            "उपार्जित लक्षण (कायिक ऊतकों में; अगली पीढ़ी में नहीं जाते)",
            "आनुवंशिक लक्षण (जनन कोशिका DNA में; वंशानुगत होते हैं)",
            "तैरना/चोट (उपार्जित) बनाम आँख का रंग/कान की पाली (आनुवंशिक)"
          ],
          "cells_en": [
            "Trait Type",
            "Acquired Traits (in non-reproductive tissues; not inherited)",
            "Inherited Traits (in germ-cell DNA; passed to offspring)",
            "Swimming/scar (Acquired) vs eye colour/earlobe (Inherited)"
          ]
        },
        {
          "cells_hi": [
            "समजात बनाम समरूप अंग",
            "समजात अंग (Homologous): मूल संरचना व उत्पत्ति समान, कार्य भिन्न",
            "समरूप अंग (Analogous): मूल संरचना भिन्न, पर कार्य एक समान",
            "समजात: मानव हाथ व पक्षी के अग्रपाद; समरूप: पक्षी व कीट (तितली) के पंख"
          ],
          "cells_en": [
            "Homologous vs Analogous",
            "Homologous: same basic structure & origin, different functions",
            "Analogous: different origin/structure, same function",
            "Homologous: human arm & bird forelimb; Analogous: bird wing & insect wing"
          ]
        },
        {
          "cells_hi": [
            "जीवाश्म आयु निर्धारण",
            "सापेक्ष विधि (Relative): पृथ्वी की ऊपरी परत में नए, गहरी परत में प्राचीन जीवाश्म",
            "फॉसिल डेटिंग (C-14): रेडियोधर्मी कार्बन-14 समस्थानिक के अनुपात से सटीक आयु",
            "डायनासोर, अमोनाइट, ट्राइलोबाइट व आर्कियोप्टेरिक्स जीवाश्म"
          ],
          "cells_en": [
            "Fossil Age Dating",
            "Relative depth: shallower layers are recent, deeper layers are older",
            "Radiocarbon (C-14) dating: ratio of radioactive C-14 isotopes",
            "Dinosaurs, Ammonite, Trilobite & Archaeopteryx fossils"
          ]
        }
      ]
    },
    "concept_md_hi": "### जाति उद्भवन (Speciation) के 4 कारक\nनई स्पीशीज़ के निर्माण को **जाति उद्भवन** कहते हैं। इसके चार प्रमुख कारक हैं:\n1. **भौगोलिक पृथक्करण (Geographical Isolation):** नदी या पर्वत से एक समष्टि का दो भागों में बँटना।\n2. **आनुवंशिक विचलन (Genetic Drift):** छोटी समष्टि में संयोगवश जीन आवृत्ति में बदलाव (जैसे हाथी का पैर पड़ने से लाल भृंग मर जाना और नीले भृंग बच जाना)।\n3. **प्राकृतिक वरण (Natural Selection — चार्ल्स डार्विन):** पर्यावरण के अनुकूल लक्षण वाले जीव (जैसे हरी झाड़ियों में हरे भृंग) अधिक जीवित रहते हैं और संतान बढ़ाते हैं।\n4. **जीन प्रवाह (Gene Flow) में कमी:** दोनों अलग समष्टियों के बीच जनन बंद होकर दो अलग प्रजातियाँ बन जाना।\n\n### चार्ल्स डार्विन की पुस्तक व मानव उद्भव (OMR पक्का)\n- पुस्तक: **द ओरिजिन ऑफ स्पीशीज़ (The Origin of Species, 1859)** — प्राकृतिक वरण का सिद्धांत।\n- **जीवन की उत्पत्ति का प्रयोग:** स्टेनली मिलर तथा हेरोल्ड यूरे (1953) ने $NH_3, CH_4, H_2S$ (ऑक्सीजन अनुपस्थित) से अमीनो अम्ल बनाए (जे.बी.एस. हाल्डेन सिद्धांत की पुष्टि)।\n- **मानव उद्भव का स्थान:** सभी आधुनिक मानव (**Homo sapiens**) का उद्भव **अफ्रीका (Africa)** महाद्वीप में हुआ था।",
    "concept_md_en": "### 4 Drivers of Speciation\nFormation of new species from existing ones (**Speciation**) is driven by:\n1. **Geographical Isolation:** Rivers or mountains separating a population into two sub-populations.\n2. **Genetic Drift:** Random change in gene frequency in small populations (e.g., elephant stepping on red beetles, leaving blue ones).\n3. **Natural Selection (Charles Darwin):** Organisms with survival-favouring variations (green beetles on green bushes) survive and reproduce more.\n4. **Stopped Gene Flow:** Reproductive isolation leads to distinct species.\n\n### Darwin’s Book & Human Origin (Guaranteed OMR)\n- Book: **The Origin of Species (1859)** — Theory of Natural Selection.\n- **Origin of Life Experiment:** Stanley Miller & Harold Urey (1953) synthesised amino acids from $NH_3, CH_4, H_2S$ without free oxygen (supporting J.B.S. Haldane).\n- **Human Origin:** All modern humans (**Homo sapiens**) originated in **Africa**.",
    "exam_tip_hi": "ध्यान दें: **समजात अंग** (जैसे मानव का हाथ और कुत्ते के अग्रपाद) **समान पूर्वज** का प्रमाण देते हैं, जबकि **समरूप अंग** (पक्षी व तितली के पंख) अलग-अलग पूर्वजों से समान कार्य हेतु विकसित हुए हैं!",
    "exam_tip_en": "Key point: **Homologous organs** (human hand & dog forelimb) prove **common ancestry**, whereas **Analogous organs** (bird wing & butterfly wing) evolved independently for flight!",
    "glossary_terms": [
      {
        "term_hi": "समजात अंग (Homologous Organs)",
        "term_en": "Homologous Organs",
        "pronunciation_hi": "होमोलोगस ऑर्गन्स",
        "definition_hi": "वे अंग जिनकी आधारभूत संरचना व उत्पत्ति समान हो परंतु कार्य भिन्न-भिन्न हों (मानव हाथ व पक्षी के पंख)।",
        "definition_en": "Organs with identical basic anatomy and common origin but different functions (human arm & bird wing)."
      },
      {
        "term_hi": "जीवाश्म (Fossils)",
        "term_en": "Fossils",
        "pronunciation_hi": "फॉसिल्स",
        "definition_hi": "करोड़ों वर्ष पूर्व जीवित प्राचीन जीवों के चट्टानों में परिरक्षित अवशेष या छाप।",
        "definition_en": "Preserved remains or impressions of ancient organisms embedded in sedimentary rocks."
      }
    ],
    "quick_check": {
      "q_hi": "\"द ओरिजिन ऑफ स्पीशीज़\" पुस्तक किस वैज्ञानिक ने लिखी थी?",
      "q_en": "Which scientist authored the book \"The Origin of Species\"?",
      "answer_hi": "चार्ल्स डार्विन (Charles Darwin, 1859)।",
      "answer_en": "Charles Darwin (1859)."
    }
  },
  {
    "id": "sci9-sec4-artificial-selection",
    "order": 4,
    "heading_hi": "4. कृत्रिम चयन (जंगली गोभी से 5 सब्जियाँ) और मेंडल के 7 लक्षण सारणी",
    "heading_en": "4. Artificial Selection (Wild Cabbage to 5 Vegetables) & Mendel’s 7 Traits",
    "analogy_hi": "क्या आप जानते हैं कि बिहार की सब्ज़ी मंडी में बिकने वाली **पत्तागोभी, फूलगोभी, ब्रोकली, गाँठगोभी और केल** — ये पाँचों अलग दिखने वाली सब्ज़ियाँ असल में 2000 साल पहले की एक ही **जंगली गोभी (Wild Cabbage)** के अलग-अलग हिस्से चुनकर किसानों ने तैयार की हैं? यही **कृत्रिम चयन** का चमत्कार है!",
    "analogy_en": "Did you know that **cabbage, cauliflower, broccoli, kohlrabi, and kale** sold in Bihar vegetable markets all originated from a single **Wild Cabbage** plant over 2,000 years via farmers selecting different traits? That is the wonder of **Artificial Selection**!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "जंगली गोभी से कृत्रिम चयन द्वारा विकसित 5 प्रमुख सब्ज़ियाँ",
      "title_en": "5 Vegetables Bred from Wild Cabbage via Artificial Selection",
      "headers_hi": [
        "विकसित सब्ज़ी",
        "किसानों द्वारा चयनित लक्षण"
      ],
      "headers_en": [
        "Developed Vegetable",
        "Trait Selected by Farmers"
      ],
      "rows": [
        {
          "cells_hi": [
            "पत्तागोभी (Cabbage)",
            "पत्तियों के बीच की बहुत कम दूरी का चयन"
          ],
          "cells_en": [
            "Cabbage",
            "Selected very short distances between leaves"
          ]
        },
        {
          "cells_hi": [
            "ब्रोकली (Broccoli)",
            "पुष्पों की वृद्धि रोककर हरे गुच्छों का चयन"
          ],
          "cells_en": [
            "Broccoli",
            "Selected arrested flower development"
          ]
        },
        {
          "cells_hi": [
            "फूलगोभी (Cauliflower)",
            "बंध्य (Sterile) पुष्पों का चयन"
          ],
          "cells_en": [
            "Cauliflower",
            "Selected sterile flowers"
          ]
        },
        {
          "cells_hi": [
            "गाँठगोभी (Kohlrabi)",
            "फूले हुए तने के भाग का चयन"
          ],
          "cells_en": [
            "Kohlrabi",
            "Selected swollen stem part"
          ]
        },
        {
          "cells_hi": [
            "केल (Kale)",
            "केवल चौड़ी व बड़ी पत्तियों का चयन"
          ],
          "cells_en": [
            "Kale",
            "Selected slightly larger leaves"
          ]
        }
      ]
    },
    "concept_md_hi": "### विकास और प्रगति एक नहीं हैं (BSEB वैचारिक प्रश्न)\n- जैव विकास को हमेशा \"प्रगति\" नहीं मानना चाहिए — यह केवल सरल से जटिल संरचनाओं की विविधता है। प्राचीन **जीवाणु (Bacteria)** आज भी उबलते झरनों और अंटार्कटिका की बर्फ में सफलतापूर्वक जीवित हैं!\n- **आँख व पंख का क्रमिक विकास:** प्लेनेरिया की सरल नेत्र बिंदु (Eye spot) से मानव की जटिल आँख तक विकास कई चरणों में हुआ; डायनासोर में पंख पहले **ठंड से सुरक्षा (ऊष्मारोधन)** के लिए बने, बाद में पक्षियों ने उनका उपयोग **उड़ने** में किया!",
    "concept_md_en": "### Evolution Should Not Be Equated With Progress\n- Evolution creates diversity rather than a ladder of \"better\" organisms — ancient **bacteria** still thrive in boiling hot springs and Antarctic ice!\n- **Evolution by Stages:** Eyes evolved stepwise from Planaria’s simple eye-spots; feathers initially evolved in dinosaurs for **insulation against cold** and were later adapted by birds for **flight**!",
    "exam_tip_hi": "याद रखें: **पंख (Feathers)** प्रारंभ में उड़ने के लिए नहीं बल्कि **ठंड से ऊष्मारोधन (Insulation)** के लिए विकसित हुए थे!",
    "exam_tip_en": "Remember: **Feathers** originally evolved for **thermal insulation**, NOT flight!",
    "glossary_terms": [
      {
        "term_hi": "कृत्रिम चयन (Artificial Selection)",
        "term_en": "Artificial Selection",
        "pronunciation_hi": "आर्टिफिशियल सेलेक्शन",
        "definition_hi": "मनुष्यों द्वारा मनचाहे गुणों वाले पौधों या पशुओं को चुनकर नई किस्में विकसित करने की प्रक्रिया।",
        "definition_en": "Selective breeding by humans to develop desired traits (e.g., wild cabbage into cauliflower/broccoli)."
      },
      {
        "term_hi": "जाति उद्भवन (Speciation)",
        "term_en": "Speciation",
        "pronunciation_hi": "स्पीसिएशन",
        "definition_hi": "पूर्व-अस्तित्व वाली प्रजाति से भौगोलिक पृथक्करण, आनुवंशिक विचलन व प्राकृतिक वरण द्वारा नई प्रजाति का बनना।",
        "definition_en": "Evolution of a new species from an existing one through isolation, drift, and natural selection."
      }
    ],
    "quick_check": {
      "q_hi": "आधुनिक मानव (Homo sapiens) का उद्भव सर्वप्रथम किस महाद्वीप में हुआ था?",
      "q_en": "On which continent did modern humans (Homo sapiens) first originate?",
      "answer_hi": "अफ्रीका (Africa) महाद्वीप में।",
      "answer_en": "Africa."
    }
  },
  {
    "id": "sci9-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (NCERT/SCERT बिहार) के संपूर्ण अभ्यास प्रश्नोत्तर",
    "heading_en": "5. Complete NCERT/SCERT Bihar Textbook Exercises & Solutions",
    "analogy_hi": "NCERT अध्याय 9 के सभी 12 अभ्यास प्रश्न — मेंडल के प्रयोग, रक्त समूह (A व O), समजात अंग, बाघों की घटती संख्या और जीवाश्म आयु — सीधे बोर्ड परीक्षा में पूछे जाते हैं!",
    "analogy_en": "All 12 NCERT Ch 9 back exercises — Mendel’s crosses, blood groups (A & O), homologous organs, dwindling tiger populations, and fossil dating — appear directly in BSEB exams!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "NCERT/SCERT अध्याय 9 — प्रमुख पाठ्यपुस्तक प्रश्नोत्तर समाधान",
      "title_en": "NCERT/SCERT Ch 9 — Key Textbook Exercise Solutions",
      "headers_hi": [
        "NCERT प्रश्न",
        "सटीक वैज्ञानिक उत्तर",
        "प्रमुख तर्क"
      ],
      "headers_en": [
        "NCERT Question",
        "Accurate Scientific Answer",
        "Core Logic"
      ],
      "rows": [
        {
          "cells_hi": [
            "Q1 बैंगनी पुष्प (WW) × सफेद पुष्प (ww) से संतति का रंग?",
            "बैंगनी (सभी में W प्रभावी जीन होगा)।",
            "प्रभाविता के नियम से W > w"
          ],
          "cells_en": [
            "Q1 Violet flowers (WW) × White flowers (ww) gives?",
            "All Violet (dominant W masks recessive w).",
            "Law of Dominance (W > w)"
          ]
        },
        {
          "cells_hi": [
            "Q2 हमारे हाथ तथा कुत्ते के अग्रपाद किस प्रकार के अंग हैं?",
            "समजात अंग (Homologous organs — मूल अस्थि संरचना समान)।",
            "आलू व घास के उपरिभूस्तारी भी समजात"
          ],
          "cells_en": [
            "Q2 Human arm and dog’s foreleg are examples of:",
            "Homologous organs (same bone plan).",
            "Also potato & runners of grass"
          ]
        },
        {
          "cells_hi": [
            "Q3 विकासीय दृष्टिकोण से हमारी अधिक समानता किससे है? (चीन का विद्यार्थी/चिंपैंजी/मकड़ी/जीवाणु)",
            "चीन के स्कूल के विद्यार्थी से (दोनों एक ही प्रजाति Homo sapiens हैं)।",
            "सभी मानव एक ही स्पीशीज के सदस्य हैं"
          ],
          "cells_en": [
            "Q3 Evolutionarily, we have more in common with:",
            "A Chinese school-boy (same species Homo sapiens).",
            "All humans share one species"
          ]
        },
        {
          "cells_hi": [
            "Q6 वे कौन-से कारक हैं जो नई स्पीशीज के उद्भव में सहायक हैं?",
            "भौगोलिक पृथक्करण, आनुवंशिक विचलन, प्राकृतिक वरण तथा जीन उत्परिवर्तन।",
            "जाति उद्भवन (Speciation) के 4 कारक"
          ],
          "cells_en": [
            "Q6 Factors leading to the rise of a new species?",
            "Geographical isolation, genetic drift, natural selection, and DNA variation.",
            "4 drivers of Speciation"
          ]
        },
        {
          "cells_hi": [
            "Q10 क्या तितली और चमगादड़ के पंख समजात अंग हैं?",
            "नहीं, वे समरूप अंग (Analogous) हैं — उड़ने का कार्य समान पर मूल संरचना भिन्न है।",
            "तितली में हड्डी नहीं; चमगादड़ में उँगली की हड्डियाँ"
          ],
          "cells_en": [
            "Q10 Can wings of butterfly and bat be called homologous?",
            "No, they are Analogous organs — same flight function, totally different anatomy.",
            "Insect lacks bones; bat has elongated finger bones"
          ]
        }
      ]
    },
    "concept_md_hi": "### NCERT प्रश्न 5, 8 व 11 के मुख्य बिंदु\n- **प्रश्न 5 (पिता का रक्त समूह A, माता का O, पुत्री का O — क्या इससे पता चलता है कौन प्रभावी है?):** नहीं, केवल इस आँकड़े से यह पर्याप्त नहीं है; वैसे विज्ञान में रक्त समूह **A प्रभावी** ($I^A I^O$) और **O अप्रभावी** ($I^O I^O$) होता है।\n- **प्रश्न 8 (केवल एकल जीव द्वारा उपार्जित लक्षण अगली पीढ़ी में क्यों नहीं जाते?):** क्योंकि उपार्जित लक्षण (जैसे कम भोजन से वजन घटना या मांसपेशी बढ़ना) केवल **कायिक ऊतकों** में होते हैं, जनन कोशिकाओं के **DNA** में नहीं।\n- **प्रश्न 11 (बाघों की संख्या में कमी आनुवंशिकता की दृष्टि से चिंताजनक क्यों है?):** संख्या बहुत कम होने से **जीन पूल (विभिन्नताएँ)** अत्यंत सीमित हो जाती हैं; किसी रोग या पर्यावरण बदलाव में पूरी प्रजाति विलुप्त हो सकती है।",
    "concept_md_en": "### Key Points for NCERT Q5, Q8 & Q11\n- **Q5 (Blood groups A father, O mother, O daughter):** This data alone is insufficient to prove dominance (scientifically A is dominant over O, father is $I^A I^O$).\n- **Q8 (Why acquired traits are not inherited):** Acquired traits alter only **non-reproductive somatic tissues**, never the **DNA of germ cells**.\n- **Q11 (Why declining tiger numbers worry geneticists):** A tiny population shrinks the **gene pool** (variations), making tigers vulnerable to extinction from disease or climate shift.",
    "exam_tip_hi": "NCERT प्रश्न 2 (हमारा हाथ व कुत्ते का अग्रपाद = समजात) और प्रश्न 10 (तितली व चमगादड़ के पंख = समरूप) हर दूसरे वर्ष बिहार बोर्ड में पूछे जाते हैं!",
    "exam_tip_en": "NCERT Q2 (human arm & dog foreleg = homologous) and Q10 (butterfly & bat wings = analogous) repeat every alternate year in BSEB!",
    "glossary_terms": [
      {
        "term_hi": "समरूप अंग (Analogous Organs)",
        "term_en": "Analogous Organs",
        "pronunciation_hi": "एनालोगस ऑर्गन्स",
        "definition_hi": "वे अंग जिनकी उत्पत्ति व आधारभूत संरचना भिन्न हो परंतु कार्य समान हो (पक्षी व कीट के पंख)।",
        "definition_en": "Organs with different structural origins performing the same function (bird wing & insect wing)."
      },
      {
        "term_hi": "आनुवंशिक विचलन (Genetic Drift)",
        "term_en": "Genetic Drift",
        "pronunciation_hi": "जेनेटिक ड्रिफ्ट",
        "definition_hi": "छोटी समष्टि में आकस्मिक दुर्घटनाओं के कारण बिना किसी अनुकूलन के जीन आवृत्ति में परिवर्तन।",
        "definition_en": "Random chance fluctuations in gene frequency in small populations without survival advantage."
      }
    ],
    "quick_check": {
      "q_hi": "चमगादड़ के पंख और तितली के पंख किस प्रकार के अंग हैं?",
      "q_en": "Wings of a bat and wings of a butterfly are which type of organs?",
      "answer_hi": "समरूप अंग (Analogous Organs)।",
      "answer_en": "Analogous Organs."
    }
  },
  {
    "id": "sci9-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड विगत वर्षों के प्रश्न (BSEB PYQ 2018–2025 मास्टर बैंक)",
    "heading_en": "6. Bihar Board Previous Years Questions (BSEB PYQ 2018–2025 Master Bank)",
    "analogy_hi": "अध्याय 9 के 5 अंक बहुत ही सुव्यवस्थित और निश्चित हैं — **मेंडल का मटर व 3:1/9:3:3:1 अनुपात, डार्विन की पुस्तक, मानव के 23 जोड़े (XX/XY) गुणसूत्र, और समजात बनाम समरूप अंग**!",
    "analogy_en": "Chapter 9’s 5 marks are rock-solid and predictable — **Mendel’s pea & 3:1/9:3:3:1 ratios, Darwin’s book, human 23 pairs (XX/XY), and homologous vs analogous organs**!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB कक्षा 10 विज्ञान अध्याय 9 — विगत वर्षों के प्रश्न (2018–2025)",
      "title_en": "BSEB Class 10 Science Ch 9 — Previous Year Questions (2018–2025)",
      "headers_hi": [
        "वर्ष व अंक",
        "पूछा गया प्रश्न",
        "सटीक बोर्ड उत्तर कुंजी"
      ],
      "headers_en": [
        "Year & Marks",
        "Asked Question",
        "Exact Board Answer Key"
      ],
      "rows": [
        {
          "cells_hi": [
            "BSEB 2025 (1M)",
            "\"द ओरिजिन ऑफ स्पीशीज़\" नामक पुस्तक किसने लिखी?",
            "चार्ल्स डार्विन (Charles Darwin)"
          ],
          "cells_en": [
            "BSEB 2025 (1M)",
            "Who wrote the book \"The Origin of Species\"?",
            "Charles Darwin"
          ]
        },
        {
          "cells_hi": [
            "BSEB 2024 (1M)",
            "मनुष्य में कितने जोड़े गुणसूत्र (Chromosomes) पाए जाते हैं?",
            "23 जोड़े (कुल 46 गुणसूत्र)"
          ],
          "cells_en": [
            "BSEB 2024 (1M)",
            "How many pairs of chromosomes are in humans?",
            "23 pairs (46 total)"
          ]
        },
        {
          "cells_hi": [
            "BSEB 2024 (1M)",
            "आनुवंशिकी (Genetics) का पिता किसे कहा जाता है?",
            "ग्रेगर जॉन मेंडल (मटर पौधा Pisum sativum)"
          ],
          "cells_en": [
            "BSEB 2024 (1M)",
            "Who is called the Father of Genetics?",
            "Gregor Johann Mendel (Pea plant)"
          ]
        },
        {
          "cells_hi": [
            "BSEB 2023 (1M)",
            "मेंडल के एकसंकर संकरण में F₂ पीढ़ी का लक्षणप्ररूप व जीनप्ररूप अनुपात क्या है?",
            "लक्षणप्ररूप = 3:1 · जीनप्ररूप = 1:2:1"
          ],
          "cells_en": [
            "BSEB 2023 (1M)",
            "Mendel’s monohybrid F₂ phenotypic and genotypic ratios?",
            "Phenotypic = 3:1 · Genotypic = 1:2:1"
          ]
        },
        {
          "cells_hi": [
            "BSEB 2022 (1M)",
            "मेंडल ने अपने प्रयोगों के लिए किस पौधे का चयन किया था?",
            "साधारण मटर (Garden Pea — Pisum sativum)"
          ],
          "cells_en": [
            "BSEB 2022 (1M)",
            "Which plant did Mendel choose for his experiments?",
            "Garden Pea (Pisum sativum)"
          ]
        },
        {
          "cells_hi": [
            "BSEB 2021 (1M)",
            "कीटों (तितली) के पंख और चमगादड़ के पंख किस तरह के अंग हैं?",
            "समरूप (समवृत्ति / Analogous) अंग"
          ],
          "cells_en": [
            "BSEB 2021 (1M)",
            "Wings of insects and wings of bats are which organs?",
            "Analogous organs"
          ]
        },
        {
          "cells_hi": [
            "BSEB 2020 (2M)",
            "समजात और समरूप अंगों में उदाहरण सहित अंतर स्पष्ट करें।",
            "समान संरचना/भिन्न कार्य (मानव हाथ-पक्षी पंख) बनाम भिन्न संरचना/समान कार्य (पक्षी-तितली पंख)"
          ],
          "cells_en": [
            "BSEB 2020 (2M)",
            "Distinguish homologous and analogous organs with examples.",
            "Same origin/diff use (human arm–bird wing) vs diff origin/same use (bird–insect wing)"
          ]
        },
        {
          "cells_hi": [
            "BSEB 2019 (5M)",
            "मानव में लिंग निर्धारण की प्रक्रिया को आरेख सहित समझाएँ।",
            "माता XX + पिता XY → 50% XX लड़की, 50% XY लड़का; पिता का शुक्राणु निर्णायक"
          ],
          "cells_en": [
            "BSEB 2019 (5M)",
            "Explain human sex determination with a labelled flowchart.",
            "Mother XX + Father XY → 50% XX girl, 50% XY boy; father’s sperm decides"
          ]
        }
      ]
    },
    "concept_md_hi": "### 2026 बोर्ड परीक्षा संभावित हाई-यील्ड प्रश्न\n1. **1M OMR:** ग्रेगर मेंडल, Pisum sativum, 3:1 / 1:2:1 / 9:3:3:1, 23 जोड़े (46), नर XY / मादा XX, डार्विन (Origin of Species), अफ्रीका (मानव उद्भव), जीन।\n2. **2M लघु:** उपार्जित व आनुवंशिक लक्षण में अंतर; समजात व समरूप अंग में अंतर; जीवाश्म क्या हैं और आयु कैसे ज्ञात होती है?\n3. **5M दीर्घ:** मेंडल के एकसंकर संकरण (पुनेट वर्ग सहित) अथवा मानव में लिंग निर्धारण का आरेख सहित वर्णन।",
    "concept_md_en": "### High-Yield Predicted Questions for 2026\n1. **1M OMR:** Gregor Mendel, Pea plant, 3:1 / 1:2:1 / 9:3:3:1, 23 pairs (46), XY/XX, Darwin, Africa origin, Gene.\n2. **2M Short:** Acquired vs Inherited traits; Homologous vs Analogous; Fossils & age dating.\n3. **5M Long:** Mendel’s monohybrid cross with Punnett square OR human sex determination chart.",
    "exam_tip_hi": "जीन शब्द का प्रतिपादन वैज्ञानिक **जोहान्सन (Johannsen)** ने किया था तथा मेंडल को **आनुवंशिकी का जनक** कहा जाता है!",
    "exam_tip_en": "Remember: **Gregor Mendel** is the Father of Genetics, and **Johannsen** coined the term \"Gene\"!",
    "glossary_terms": [
      {
        "term_hi": "आनुवंशिकता (Heredity)",
        "term_en": "Heredity",
        "pronunciation_hi": "हेरिडिटी",
        "definition_hi": "जनकों से संतति में आनुवंशिक लक्षणों का एक पीढ़ी से दूसरी पीढ़ी में संचरण।",
        "definition_en": "Transmission of inherited characters from parents to offspring across generations."
      },
      {
        "term_hi": "प्राकृतिक वरण (Natural Selection)",
        "term_en": "Natural Selection",
        "pronunciation_hi": "नेचुरल सेलेक्शन",
        "definition_hi": "चार्ल्स डार्विन का सिद्धांत जिसके अनुसार प्रकृति अनुकूल विभिन्नताओं वाले जीवों को जीवित रहने व जनन हेतु चुनती है।",
        "definition_en": "Darwin’s principle whereby organisms with advantageous traits survive and reproduce more successfully."
      }
    ],
    "quick_check": {
      "q_hi": "जीवाश्मों की सटीक आयु ज्ञात करने के लिए किस रेडियोधर्मी समस्थानिक का उपयोग होता है?",
      "q_en": "Which radioactive isotope is used to accurately date fossils?",
      "answer_hi": "कार्बन-14 ($C$-14 / रेडियोकार्बन डेटिंग)।",
      "answer_en": "Carbon-14 (Radiocarbon dating)."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "3:1 & 1:2:1",
      "fact_hi": "मेंडल एकसंकर F₂: लक्षणप्ररूप = 3:1, जीनप्ररूप = 1:2:1; द्विसंकर F₂ = 9:3:3:1।",
      "fact_en": "Mendel Monohybrid F₂: Phenotype 3:1, Genotype 1:2:1; Dihybrid F₂ = 9:3:3:1."
    },
    {
      "tag": "23 Pairs (46)",
      "fact_hi": "मानव में 23 जोड़े (46) गुणसूत्र; माता XX, पिता XY (50% लड़की, 50% लड़का)।",
      "fact_en": "Humans have 23 pairs (46) chromosomes; Mother XX, Father XY (50:50 chance)."
    },
    {
      "tag": "Darwin 1859",
      "fact_hi": "चार्ल्स डार्विन की पुस्तक \"The Origin of Species\" (प्राकृतिक वरण का सिद्धांत)।",
      "fact_en": "Charles Darwin authored \"The Origin of Species\" (Natural Selection) in 1859."
    },
    {
      "tag": "Africa Origin",
      "fact_hi": "सभी आधुनिक मानव (Homo sapiens) का उद्भव अफ्रीका महाद्वीप में हुआ।",
      "fact_en": "All modern humans (Homo sapiens) originated in Africa."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "लक्षणप्ररूप (3:1) और जीनप्ररूप (1:2:1) अनुपात को आपस में बदल देना।",
      "mistake_en": "Swapping phenotypic (3:1) and genotypic (1:2:1) ratios.",
      "fix_hi": "बाहर से दिखने वाले लक्षण = 3 लंबे : 1 बौना (3:1); अंदर के जीन = 1 TT : 2 Tt : 1 tt (1:2:1)।",
      "fix_en": "Visible traits (Phenotype) = 3:1; genetic pairs (Genotype) = 1:2:1."
    },
    {
      "mistake_hi": "पक्षी के पंख और चमगादड़/तितली के पंख को समजात लिख देना।",
      "mistake_en": "Labelling insect and bird/bat wings as homologous.",
      "fix_hi": "उड़ने का कार्य समान पर मूल संरचना भिन्न होने से तितली व पक्षी/चमगादड़ के पंख **समरूप (Analogous)** हैं!",
      "fix_en": "Insect vs bird/bat wings have different anatomical origins for flight, making them **Analogous**!"
    },
    {
      "mistake_hi": "मानव लिंग निर्धारण में माता को उत्तरदायी मान लेना।",
      "mistake_en": "Misattributing sex determination to the mother.",
      "fix_hi": "माता केवल X अंडाणु देती है; पिता के X या Y शुक्राणु से ही लिंग तय होता है।",
      "fix_en": "Mother gives only X; father’s X or Y sperm solely determines the child’s sex."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "मेंडल के मटर प्रयोग (3:1, 1:2:1, 9:3:3:1)",
      "topic_en": "Mendel’s Pea Crosses (3:1, 1:2:1, 9:3:3:1)",
      "years": [
        "2020",
        "2022",
        "2023",
        "2024"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "मानव लिंग निर्धारण (XX/XY आरेख)",
      "topic_en": "Human Sex Determination (XX/XY Chart)",
      "years": [
        "2019",
        "2021",
        "2024"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "समजात बनाम समरूप अंग, जीवाश्म व डार्विनवाद",
      "topic_en": "Homologous vs Analogous, Fossils & Darwin",
      "years": [
        "2020",
        "2021",
        "2023",
        "2025"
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
  'bseb-10-sci-ch9',
  2,
  'विद्यार्थी मेंडल के एकसंकर व द्विसंकर संकरण के पुनेट वर्ग हल कर सकेंगे, मानव में XX/XY लिंग निर्धारण का वैज्ञानिक आरेख बना सकेंगे तथा समजात-समरूप अंगों व जीवाश्मों द्वारा जैव विकास के प्रमाण समझा सकेंगे।',
  'Students will solve Mendel’s Punnett squares, draw human XX/XY sex determination charts, and explain evolutionary evidence via homologous/analogous organs and fossils.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "पीरियड 1: मेंडल के मटर प्रयोग, पुनेट वर्ग व मानव लिंग निर्धारण",
    "phase_en": "Period 1: Mendel’s Pea Crosses, Punnett Square & Sex Determination",
    "teacher_action_hi": "कक्षा के छात्रों की जुड़ी/स्वतंत्र कान की पाली गिनकर आनुवंशिकता से परिचय कराएँ। श्यामपट्ट पर TT × tt का पुनेट वर्ग (3:1 व 1:2:1) तथा माता XX × पिता XY का लिंग निर्धारण आरेख बनवाएँ।",
    "teacher_action_en": "Survey free vs attached earlobes in class. Draw the TT × tt Punnett square (3:1 & 1:2:1) and Mother XX × Father XY diagram on the board.",
    "student_check_hi": "अचानक प्रश्न: \"मानव में संतान का लिंग किसके गुणसूत्र पर निर्भर करता है — माता या पिता?\"",
    "student_check_en": "Cold-call check: \"Whose chromosome determines the child’s sex — mother or father?\""
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "पीरियड 2: उपार्जित-आनुवंशिक लक्षण, डार्विनवाद, समजात-समरूप अंग व जीवाश्म",
    "phase_en": "Period 2: Acquired vs Inherited, Darwin, Homologous/Analogous & Fossils",
    "teacher_action_hi": "पहलवान के डोले (उपार्जित) बनाम आँख का रंग (आनुवंशिक) से शुरुआत करें। जंगली गोभी की 5 सब्ज़ियाँ, समजात बनाम समरूप अंग और कार्बन-14 जीवाश्म डेटिंग समझाकर 5 मिनट का मौखिक OMR लें।",
    "teacher_action_en": "Contrast wrestler’s muscles vs eye colour. Teach wild cabbage artificial selection, homologous vs analogous organs, and C-14 fossil dating, ending with a 5-min quiz.",
    "student_check_hi": "अंतिम जाँच: \"मानव हाथ व कुत्ते के अग्रपाद तथा पक्षी व तितली के पंख में से कौन समजात है?\"",
    "student_check_en": "Exit check: \"Which pair is homologous — human arm/dog leg or bird wing/butterfly wing?\""
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "मेंडल अनुपात व लिंग निर्धारण बॉक्स",
    "heading_en": "Mendel Ratios & Sex Determination Box",
    "points_hi": [
      "एकसंकर F₂: लक्षणप्ररूप = 3:1 · जीनप्ररूप = 1:2:1 (1 TT : 2 Tt : 1 tt)",
      "द्विसंकर F₂: 9 : 3 : 3 : 1 (स्वतंत्र अपव्यूहन नियम)",
      "मानव गुणसूत्र: 23 जोड़े (46) · माता XX × पिता XY → 50% XX लड़की, 50% XY लड़का"
    ],
    "points_en": [
      "Monohybrid F₂: Phenotype = 3:1 · Genotype = 1:2:1 (1 TT : 2 Tt : 1 tt)",
      "Dihybrid F₂: 9 : 3 : 3 : 1 (Law of Independent Assortment)",
      "Human chromosomes: 23 pairs (46) · XX × XY → 50% XX girl, 50% XY boy"
    ]
  },
  {
    "heading_hi": "जैव विकास के प्रमाण बॉक्स",
    "heading_en": "Evidence of Evolution Box",
    "points_hi": [
      "समजात = समान संरचना, भिन्न कार्य (मानव हाथ व पक्षी अग्रपाद)",
      "समरूप = भिन्न संरचना, समान कार्य (पक्षी व तितली के पंख)",
      "डार्विन पुस्तक: The Origin of Species · जीवाश्म आयु: कार्बन-14 डेटिंग"
    ],
    "points_en": [
      "Homologous = same plan, diff use (human arm & bird forelimb)",
      "Analogous = diff plan, same use (bird wing & insect wing)",
      "Darwin’s book: The Origin of Species · Fossil age: Carbon-14 dating"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "शून्य-लागत \"सिक्का उछालो 50–50 लिंग निर्धारण\" प्रयोग",
    "title_en": "Zero-Cost \"Coin-Flip 50–50 Sex Determination\" Activity",
    "materials_hi": "केवल 1 सिक्का (हेड = पिता का X शुक्राणु, टेल = पिता का Y शुक्राणु) और चॉक।",
    "materials_en": "One coin (Heads = father’s X sperm, Tails = father’s Y sperm) and chalk.",
    "steps_hi": "कक्षा में 20 बार सिक्का उछालकर XX (लड़की) और XY (लड़का) के परिणाम गिनें (~10:10)। छात्र प्रत्यक्ष समझें कि हर बार बराबर 50–50 संभावना होती है और माता का गुणसूत्र सदैव X रहता है।",
    "steps_en": "Toss a coin 20 times tallying XX (girl) vs XY (boy) (~10:10), reinforcing equal 50–50 probability decided purely by the father’s gamete."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "मेंडल के एकसंकर संकरण का पुनेट वर्ग तथा मानव लिंग निर्धारण का आरेख साफ-साफ बनाएँ।",
    "task_en": "Draw Mendel’s monohybrid Punnett square and human sex determination flowchart neatly."
  },
  {
    "level": "BOARD",
    "task_hi": "उपार्जित व आनुवंशिक लक्षण में 3 अंतर तथा समजात व समरूप अंग में 2 अंतर उदाहरण सहित लिखें।",
    "task_en": "Write 3 differences between acquired & inherited traits and 2 between homologous & analogous organs."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "जंगली गोभी से कृत्रिम चयन द्वारा बनी पाँचों सब्ज़ियों की तालिका बनाएँ तथा जाति उद्भवन के 4 कारक समझाएँ।",
    "task_en": "Tabulate the 5 vegetables from wild cabbage and explain the 4 drivers of speciation."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र सोचते हैं कि F₁ पीढ़ी में बौनेपन का लक्षण (t) हमेशा के लिए नष्ट हो गया।",
    "misconception_en": "Students think the dwarf trait (t) disappears forever in F₁.",
    "correction_hi": "F₁ के सभी संकर (Tt) में t जीन छिपा रहता है और F₂ में tt बनकर 25% पौधों में पुनः प्रकट हो जाता है।",
    "correction_en": "The recessive t allele remains hidden in F₁ (Tt) and reappears in 25% of F₂ offspring (tt)."
  },
  {
    "misconception_hi": "छात्र मानते हैं कि मनुष्य सीधे चिंपैंजी से विकसित हुआ है।",
    "misconception_en": "Students believe humans evolved directly from chimpanzees.",
    "correction_hi": "मनुष्य और चिंपैंजी दोनों लाखों वर्ष पूर्व एक ही **साझे पूर्वज (Common Ancestor)** की दो अलग-अलग शाखाएँ हैं!",
    "correction_en": "Humans and chimpanzees are two separate evolutionary branches sharing a distant **common ancestor**!"
  },
  {
    "misconception_hi": "छात्र मानते हैं कि पिता की कमजोरी या माता के भोजन से लड़का/लड़की तय होता है।",
    "misconception_en": "Students hold folk myths about diet deciding baby’s gender.",
    "correction_hi": "लिंग निर्धारण पूर्णतः आनुवंशिक है — पिता का X शुक्राणु (XX लड़की) या Y शुक्राणु (XY लड़का) निषेचन के समय तय करता है।",
    "correction_en": "Biological sex is determined strictly at fertilisation by whether father’s X or Y sperm fuses with mother’s X egg."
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
    '10000022-0009-4000-8000-000000000001', 'bseb-10-sci', 'bseb-10-sci-ch9', 'Mendel Ratios Flashcard', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2024',
    'मेंडल के एकसंकर व द्विसंकर संकरण के सभी अनुपात एक कार्ड में याद करें।',
    'Memorise all Mendelian monohybrid and dihybrid ratios on one flashcard.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "मेंडल के एकसंकर (F₂) और द्विसंकर (F₂) संकरण के अनुपात तथा मटर का वैज्ञानिक नाम क्या है?",
  "front_en": "State Mendel’s monohybrid & dihybrid F₂ ratios and the scientific name of pea.",
  "back_hi": "मटर = Pisum sativum · एकसंकर F₂: लक्षणप्ररूप = 3:1, जीनप्ररूप = 1:2:1 · द्विसंकर F₂ = 9:3:3:1",
  "back_en": "Pea = Pisum sativum · Monohybrid F₂: Phenotype 3:1, Genotype 1:2:1 · Dihybrid F₂ = 9:3:3:1",
  "pronunciation_hi": "पाइसम सैटाइवम, फीनोटाइप, जीनोटाइप",
  "mnemonic_hi": "1 लक्षण = 3:1 (अंदर से 1:2:1); 2 लक्षण = 9:3:3:1 (सबका जोड़ 16)!",
  "mnemonic_en": "1 trait = 3:1 (1:2:1 genotype); 2 traits = 9:3:3:1 (total 16)!"
}$json$::jsonb,
    true
  ),
  (
    '10000022-0009-4000-8000-000000000002', 'bseb-10-sci', 'bseb-10-sci-ch9', 'Homologous vs Analogous Flashcard', 'PRACTICE', 'FLASHCARD', 'BOARD', 'BSEB 2025',
    'समजात अंग (Homologous) और समरूप अंग (Analogous) का अचूक अंतर याद करें।',
    'Master the crisp distinction between Homologous and Analogous organs.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "समजात अंग (Homologous) बनाम समरूप अंग (Analogous) की पहचान कैसे करें?",
  "front_en": "How to distinguish Homologous organs from Analogous organs instantly?",
  "back_hi": "समजात = मूल संरचना समान, कार्य भिन्न (मानव हाथ व कुत्ते/पक्षी के अग्रपाद)। समरूप = मूल संरचना भिन्न, कार्य समान (पक्षी व तितली के पंख)।",
  "back_en": "Homologous = Same anatomy, different use (human arm & dog/bird forelimb). Analogous = Different anatomy, same use (bird & insect wing).",
  "pronunciation_hi": "होमोलोगस बनाम एनालोगस ऑर्गन्स",
  "mnemonic_hi": "सम-जात (समान जन्म/हड्डी संरचना); सम-रूप (केवल बाहरी काम एक जैसा)!",
  "mnemonic_en": "Homo = same origin/bones; Ana = same function only!"
}$json$::jsonb,
    true
  ),
  (
    '10000022-0009-4000-8000-000000000003', 'bseb-10-sci', 'bseb-10-sci-ch9', 'Genetics & Evolution Match', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2023',
    'आनुवंशिकता एवं जैव विकास के प्रमुख पदों को उनके सही मिलान से जोड़ें:',
    'Match each genetics and evolution term with its exact match:',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "बाएँ स्तंभ के पद को दाएँ स्तंभ के सही उत्तर से मिलाएँ",
  "instruction_en": "Pair each left item with its correct partner on the right",
  "pairs": [
    {
      "id": "p1",
      "left_hi": "ग्रेगर जॉन मेंडल",
      "left_en": "Gregor Johann Mendel",
      "right_hi": "आनुवंशिकी के जनक (मटर प्रयोग)",
      "right_en": "Father of Genetics (Pea crosses)"
    },
    {
      "id": "p2",
      "left_hi": "चार्ल्स डार्विन",
      "left_en": "Charles Darwin",
      "right_hi": "प्राकृतिक वरण (The Origin of Species)",
      "right_en": "Natural Selection (Origin of Species)"
    },
    {
      "id": "p3",
      "left_hi": "द्विसंकर संकरण (F₂)",
      "left_en": "Dihybrid Cross (F₂)",
      "right_hi": "9 : 3 : 3 : 1 अनुपात",
      "right_en": "9 : 3 : 3 : 1 ratio"
    },
    {
      "id": "p4",
      "left_hi": "कार्बन-14 (C-14)",
      "left_en": "Carbon-14 (C-14)",
      "right_hi": "जीवाश्मों की आयु का निर्धारण",
      "right_en": "Dating the age of fossils"
    },
    {
      "id": "p5",
      "left_hi": "अफ्रीका महाद्वीप",
      "left_en": "Africa Continent",
      "right_hi": "मानव (Homo sapiens) का उद्भव स्थल",
      "right_en": "Origin place of modern humans"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000022-0009-4000-8000-000000000004', 'bseb-10-sci', 'bseb-10-sci-ch9', 'Sex Determination Labeling', 'PRACTICE', 'DIAGRAM_LABEL', 'FOUNDATION', 'BSEB 2024',
    'मानव लिंग निर्धारण आरेख में अंकित स्थानों (1), (2), (3) और (4) को सही गुणसूत्र युग्म से भरें:',
    'Identify the four marked boxes (1), (2), (3), and (4) in the human sex determination chart:',
    NULL, NULL,
    'माता के सभी अंडाणु X हैं; पिता का X मिलकर लड़की (XX) और पिता का Y मिलकर लड़का (XY) बनाता है।', 'Mother gives only X; father’s X forms girl (XX) and father’s Y forms boy (XY).',
    '(1) माता का अंडाणु (X), (2) पिता का Y शुक्राणु, (3) लड़की (XX), (4) लड़का (XY)।', '(1) Mother’s X egg, (2) Father’s Y sperm, (3) Girl (XX), (4) Boy (XY).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "DIAGRAM_LABEL",
  "instruction_hi": "आरेख के चारों बिंदुओं (1–4) का सही विकल्प चुनें",
  "instruction_en": "Select the correct label for each pin (1–4)",
  "diagram": {
    "type": "SVG_DIAGRAM",
    "title_hi": "मानव लिंग निर्धारण नामांकन अभ्यास",
    "title_en": "Label Human Sex Determination",
    "caption_hi": "माता (XX) और पिता (XY) के युग्मकों से संतान के लिंग का निर्धारण दर्शाया गया है।",
    "caption_en": "Offspring sex determination from Mother (XX) and Father (XY) gametes.",
    "viewBox": "0 0 560 230",
    "elements": [
      {
        "kind": "rect",
        "x": 70,
        "y": 18,
        "width": 140,
        "height": 40,
        "rx": 8,
        "fill": "#FCE7F3",
        "stroke": "#DB2777",
        "strokeWidth": 2
      },
      {
        "kind": "rect",
        "x": 350,
        "y": 18,
        "width": 140,
        "height": 40,
        "rx": 8,
        "fill": "#DBEAFE",
        "stroke": "#1E3A8A",
        "strokeWidth": 2
      },
      {
        "kind": "circle",
        "cx": 140,
        "cy": 105,
        "r": 20,
        "fill": "#FBCFE8",
        "stroke": "#DB2777",
        "strokeWidth": 2
      },
      {
        "kind": "circle",
        "cx": 380,
        "cy": 105,
        "r": 20,
        "fill": "#BFDBFE",
        "stroke": "#1E3A8A",
        "strokeWidth": 2
      },
      {
        "kind": "circle",
        "cx": 460,
        "cy": 105,
        "r": 20,
        "fill": "#A7F3D0",
        "stroke": "#059669",
        "strokeWidth": 2
      },
      {
        "kind": "arrow",
        "x1": 140,
        "y1": 58,
        "x2": 140,
        "y2": 83,
        "stroke": "#DB2777",
        "strokeWidth": 2
      },
      {
        "kind": "arrow",
        "x1": 400,
        "y1": 58,
        "x2": 384,
        "y2": 83,
        "stroke": "#1E3A8A",
        "strokeWidth": 2
      },
      {
        "kind": "arrow",
        "x1": 440,
        "y1": 58,
        "x2": 456,
        "y2": 83,
        "stroke": "#059669",
        "strokeWidth": 2
      },
      {
        "kind": "arrow",
        "x1": 140,
        "y1": 125,
        "x2": 190,
        "y2": 170,
        "stroke": "#DB2777",
        "strokeWidth": 2
      },
      {
        "kind": "arrow",
        "x1": 380,
        "y1": 125,
        "x2": 220,
        "y2": 170,
        "stroke": "#1E3A8A",
        "strokeWidth": 2
      },
      {
        "kind": "arrow",
        "x1": 155,
        "y1": 120,
        "x2": 355,
        "y2": 170,
        "stroke": "#DB2777",
        "strokeWidth": 2
      },
      {
        "kind": "arrow",
        "x1": 460,
        "y1": 125,
        "x2": 390,
        "y2": 170,
        "stroke": "#059669",
        "strokeWidth": 2
      },
      {
        "kind": "rect",
        "x": 125,
        "y": 174,
        "width": 145,
        "height": 42,
        "rx": 8,
        "fill": "#FCE7F3",
        "stroke": "#BE185D",
        "strokeWidth": 2
      },
      {
        "kind": "rect",
        "x": 305,
        "y": 174,
        "width": 145,
        "height": 42,
        "rx": 8,
        "fill": "#DCFCE7",
        "stroke": "#047857",
        "strokeWidth": 2
      },
      {
        "kind": "label",
        "x": 140,
        "y": 42,
        "text_hi": "माता (XX)",
        "text_en": "Mother (XX)",
        "fill": "#9D174D",
        "fontSize": 12,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "label",
        "x": 420,
        "y": 42,
        "text_hi": "पिता (XY)",
        "text_en": "Father (XY)",
        "fill": "#1E3A8A",
        "fontSize": 12,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "label",
        "x": 380,
        "y": 110,
        "text_hi": "X",
        "text_en": "X",
        "fill": "#1E3A8A",
        "fontSize": 14,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "label",
        "x": 140,
        "y": 110,
        "text_hi": "(1)",
        "text_en": "(1)",
        "fill": "#9D174D",
        "fontSize": 13,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "label",
        "x": 460,
        "y": 110,
        "text_hi": "(2)",
        "text_en": "(2)",
        "fill": "#047857",
        "fontSize": 13,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "label",
        "x": 198,
        "y": 200,
        "text_hi": "(3)",
        "text_en": "(3)",
        "fill": "#9D174D",
        "fontSize": 13,
        "anchor": "middle",
        "bold": true
      },
      {
        "kind": "label",
        "x": 378,
        "y": 200,
        "text_hi": "(4)",
        "text_en": "(4)",
        "fill": "#047857",
        "fontSize": 13,
        "anchor": "middle",
        "bold": true
      }
    ]
  },
  "hotspots": [
    {
      "id": "h1",
      "x": 140,
      "y": 105,
      "label_code": "1",
      "answer_hi": "माता का X अंडाणु",
      "answer_en": "Mother’s X egg",
      "options_hi": [
        "माता का X अंडाणु",
        "पिता का Y शुक्राणु",
        "लड़की (XX — 50%)",
        "लड़का (XY — 50%)"
      ],
      "options_en": [
        "Mother’s X egg",
        "Father’s Y sperm",
        "Girl (XX — 50%)",
        "Boy (XY — 50%)"
      ]
    },
    {
      "id": "h2",
      "x": 460,
      "y": 105,
      "label_code": "2",
      "answer_hi": "पिता का Y शुक्राणु",
      "answer_en": "Father’s Y sperm",
      "options_hi": [
        "माता का X अंडाणु",
        "पिता का Y शुक्राणु",
        "लड़की (XX — 50%)",
        "लड़का (XY — 50%)"
      ],
      "options_en": [
        "Mother’s X egg",
        "Father’s Y sperm",
        "Girl (XX — 50%)",
        "Boy (XY — 50%)"
      ]
    },
    {
      "id": "h3",
      "x": 198,
      "y": 195,
      "label_code": "3",
      "answer_hi": "लड़की (XX — 50%)",
      "answer_en": "Girl (XX — 50%)",
      "options_hi": [
        "माता का X अंडाणु",
        "पिता का Y शुक्राणु",
        "लड़की (XX — 50%)",
        "लड़का (XY — 50%)"
      ],
      "options_en": [
        "Mother’s X egg",
        "Father’s Y sperm",
        "Girl (XX — 50%)",
        "Boy (XY — 50%)"
      ]
    },
    {
      "id": "h4",
      "x": 378,
      "y": 195,
      "label_code": "4",
      "answer_hi": "लड़का (XY — 50%)",
      "answer_en": "Boy (XY — 50%)",
      "options_hi": [
        "माता का X अंडाणु",
        "पिता का Y शुक्राणु",
        "लड़की (XX — 50%)",
        "लड़का (XY — 50%)"
      ],
      "options_en": [
        "Mother’s X egg",
        "Father’s Y sperm",
        "Girl (XX — 50%)",
        "Boy (XY — 50%)"
      ]
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000022-0009-4000-8000-000000000005', 'bseb-10-sci', 'bseb-10-sci-ch9', 'Mendel F2 Ratio Statement', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB 2023',
    'मेंडल के एकसंकर संकरण के दोनों F₂ अनुपातों का सटीक कथन क्रमबद्ध करें:',
    'Arrange the tokens to form the exact statement of Mendel’s monohybrid F₂ ratios:',
    NULL, NULL,
    'लक्षणप्ररूप अनुपात 3:1 और जीनप्ररूप अनुपात 1:2:1 होता है।', 'Phenotypic ratio is 3:1 and genotypic ratio is 1:2:1.',
    'एकसंकर संकरण का लक्षणप्ररूप अनुपात 3:1 तथा जीनप्ररूप अनुपात 1:2:1 होता है।', 'Monohybrid F₂ phenotypic ratio is 3:1 and genotypic ratio is 1:2:1.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "मेंडल के एकसंकर F₂ अनुपात का कथन बनाएँ",
  "prompt_en": "Build Mendel’s monohybrid F₂ ratio statement",
  "grammar_formula": "लक्षणप्ररूप = 3:1 + जीनप्ररूप = 1:2:1",
  "tokens": [
    "एकसंकर",
    "संकरण",
    "का",
    "लक्षणप्ररूप",
    "अनुपात",
    "3:1",
    "तथा",
    "जीनप्ररूप",
    "1:2:1",
    "होता",
    "है"
  ],
  "distractors": [
    "9:3:3:1",
    "2:1",
    "4:1"
  ],
  "correct_sentence": "एकसंकर संकरण का लक्षणप्ररूप अनुपात 3:1 तथा जीनप्ररूप 1:2:1 होता है",
  "pronunciation_hi": "एकसंकर संकरण का लक्षणप्ररूप अनुपात तीन अनुपात एक तथा जीनप्ररूप एक अनुपात दो अनुपात एक होता है"
}$json$::jsonb,
    true
  ),
  (
    '10000022-0009-4000-8000-000000000006', 'bseb-10-sci', 'bseb-10-sci-ch9', 'Scientific Awareness on Sex Determination', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2024',
    'गाँव की एक पंचायत जागरूकता बैठक में विज्ञान शिक्षक को समझाना है कि शिशु के लड़का या लड़की होने के लिए माता को दोष देना गलत है। कौन-सा वैज्ञानिक तथ्य इसे सिद्ध करता है?',
    'At a village awareness meeting, a science teacher explains why blaming a mother for giving birth to a girl is unscientific. Which genetic fact proves this?',
    NULL, NULL,
    'माता के पास XX और पिता के पास XY लिंग गुणसूत्र होते हैं।', 'Mother carries XX chromosomes while father carries XY chromosomes.',
    'माता के सभी अंडाणु सदैव X गुणसूत्र वाले होते हैं; केवल पिता के शुक्राणु में X या Y (50–50%) होता है जो शिशु का लिंग निर्धारित करता है।', 'All eggs from the mother carry X; only father’s sperm carries X or Y (50–50%), determining the baby’s sex.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "PROMPT_BUILDER",
  "scene_title_hi": "विज्ञान जागरूकता — लिंग निर्धारण सत्य लैब",
  "scene_title_en": "Science Awareness — Sex Determination Truth Lab",
  "prompt_hi": "माता को दोष देने की सामाजिक कुरीति को दूर करने वाला सटीक आनुवंशिक तथ्य चुनें:",
  "prompt_en": "Select the exact genetic fact that disproves blaming the mother for a child’s sex:",
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "माता के पास XY गुणसूत्र होते हैं और पिता के पास XX",
      "label_en": "Mother has XY chromosomes while father has XX"
    },
    {
      "id": "c2",
      "icon": "PenTool",
      "label_hi": "मनुष्य में लिंग गुणसूत्र होते ही नहीं हैं",
      "label_en": "Humans do not possess sex chromosomes at all"
    },
    {
      "id": "c3",
      "icon": "Search",
      "label_hi": "गर्भावस्था के मौसम और भोजन से लिंग निर्धारित होता है",
      "label_en": "Season and maternal diet determine the baby’s sex"
    },
    {
      "id": "c4",
      "icon": "Sparkles",
      "label_hi": "माता हमेशा X गुणसूत्र देती है; पिता का X या Y शुक्राणु (50–50%) लिंग तय करता है",
      "label_en": "Mother always contributes X; father’s X or Y sperm (50–50%) determines sex"
    }
  ],
  "correct_choice_id": "c4"
}$json$::jsonb,
    true
  ),
  (
    '10000022-0009-4000-8000-000000000007', 'bseb-10-sci', 'bseb-10-sci-ch9', 'Origin of Species Author', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2025',
    '"द ओरिजिन ऑफ स्पीशीज़ (The Origin of Species)" नामक प्रसिद्ध पुस्तक किसने लिखी थी?',
    'Who wrote the famous book "The Origin of Species"?',
    $json$[{"key":"A","text_hi":"चार्ल्स डार्विन (Charles Darwin)","text_en":"Charles Darwin"},{"key":"B","text_hi":"ग्रेगर जॉन मेंडल","text_en":"Gregor Johann Mendel"},{"key":"C","text_hi":"लैमार्क","text_en":"Lamarck"},{"key":"D","text_hi":"ओपेरिन","text_en":"Oparin"}]$json$::jsonb, 'A',
    'इन्होंने प्राकृतिक वरण (Natural Selection) द्वारा जैव विकास का सिद्धांत दिया।', 'He proposed the theory of evolution by Natural Selection.',
    'चार्ल्स डार्विन ने 1859 में "The Origin of Species" लिखी थी।', 'Charles Darwin authored "The Origin of Species" in 1859.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0009-4000-8000-000000000008', 'bseb-10-sci', 'bseb-10-sci-ch9', 'Human Chromosome Pairs', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'मनुष्य की एक सामान्य कायिक कोशिका में कितने जोड़े गुणसूत्र (Chromosomes) पाए जाते हैं?',
    'How many pairs of chromosomes are present in a normal human body cell?',
    $json$[{"key":"A","text_hi":"22 जोड़े","text_en":"22 pairs"},{"key":"B","text_hi":"23 जोड़े","text_en":"23 pairs"},{"key":"C","text_hi":"46 जोड़े","text_en":"46 pairs"},{"key":"D","text_hi":"21 जोड़े","text_en":"21 pairs"}]$json$::jsonb, 'B',
    'कुल 46 गुणसूत्र होते हैं — इन्हें जोड़े (2 से भाग) में बदलें!', 'There are 46 total chromosomes — divide by 2 for pairs!',
    'मनुष्य में 23 जोड़े (कुल 46) गुणसूत्र होते हैं: 22 जोड़े अलिंगसूत्र + 1 जोड़ा लिंग गुणसूत्र।', 'Humans have 23 pairs (46 total) chromosomes: 22 pairs autosomes + 1 sex pair.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0009-4000-8000-000000000009', 'bseb-10-sci', 'bseb-10-sci-ch9', 'Father of Genetics', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'आनुवंशिकी (Genetics) का पिता किसे कहा जाता है?',
    'Who is known as the Father of Genetics?',
    $json$[{"key":"A","text_hi":"चार्ल्स डार्विन","text_en":"Charles Darwin"},{"key":"B","text_hi":"अरस्तू","text_en":"Aristotle"},{"key":"C","text_hi":"ग्रेगर जॉन मेंडल","text_en":"Gregor Johann Mendel"},{"key":"D","text_hi":"रॉबर्ट हुक","text_en":"Robert Hooke"}]$json$::jsonb, 'C',
    'इन्होंने मटर के पौधों पर वंशागति के नियमों की खोज की थी।', 'He discovered the laws of inheritance using garden pea plants.',
    'ग्रेगर जॉन मेंडल को आनुवंशिकी (Genetics) का जनक कहा जाता है।', 'Gregor Johann Mendel is celebrated as the Father of Genetics.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0009-4000-8000-000000000010', 'bseb-10-sci', 'bseb-10-sci-ch9', 'Dihybrid F2 Ratio', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2023',
    'मेंडल के द्विसंकर संकरण (Dihybrid Cross) की $F_2$ पीढ़ी का लक्षणप्ररूप अनुपात क्या होता है?',
    'What is the $F_2$ phenotypic ratio of Mendel’s Dihybrid Cross?',
    $json$[{"key":"A","text_hi":"3 : 1","text_en":"3 : 1"},{"key":"B","text_hi":"1 : 2 : 1","text_en":"1 : 2 : 1"},{"key":"C","text_hi":"9 : 3 : 1","text_en":"9 : 3 : 1"},{"key":"D","text_hi":"9 : 3 : 3 : 1","text_en":"9 : 3 : 3 : 1"}]$json$::jsonb, 'D',
    'पुनेट वर्ग के सभी 16 खानों का योग 9 + 3 + 3 + 1 = 16 होता है।', 'The 16 squares of the dihybrid Punnett square sum to 9 + 3 + 3 + 1 = 16.',
    'द्विसंकर संकरण की F₂ पीढ़ी का लक्षणप्ररूप अनुपात 9 : 3 : 3 : 1 होता है।', 'Mendel’s dihybrid F₂ phenotypic ratio is 9 : 3 : 3 : 1.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0009-4000-8000-000000000011', 'bseb-10-sci', 'bseb-10-sci-ch9', 'Homologous Organs Pair', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2022',
    'हमारा हाथ तथा कुत्ते के अग्रपाद निम्नलिखित में से किस प्रकार के अंगों के उदाहरण हैं?',
    'Our arm and a dog’s foreleg are examples of:',
    $json$[{"key":"A","text_hi":"समजात अंग (Homologous organs)","text_en":"Homologous organs"},{"key":"B","text_hi":"समरूप अंग (Analogous organs)","text_en":"Analogous organs"},{"key":"C","text_hi":"अवशेषी अंग (Vestigial organs)","text_en":"Vestigial organs"},{"key":"D","text_hi":"उपार्जित अंग","text_en":"Acquired organs"}]$json$::jsonb, 'A',
    'इनकी मूल अस्थि संरचना समान है पर कार्य भिन्न (पकड़ना बनाम दौड़ना) हैं।', 'They share the same bone architecture though adapted for different functions.',
    'मानव हाथ और कुत्ते के अग्रपाद की मूल संरचना समान तथा कार्य भिन्न हैं, अतः ये समजात अंग हैं।', 'Human arm and dog’s foreleg have identical anatomical origin with different uses, making them homologous.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0009-4000-8000-000000000012', 'bseb-10-sci', 'bseb-10-sci-ch9', 'Analogous Wings', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2021',
    'कीटों (तितली) के पंख और चमगादड़ के पंख किस प्रकार के अंग हैं?',
    'Wings of an insect (butterfly) and wings of a bat are:',
    $json$[{"key":"A","text_hi":"समजात अंग","text_en":"Homologous organs"},{"key":"B","text_hi":"समरूप / समवृत्ति अंग (Analogous organs)","text_en":"Analogous organs"},{"key":"C","text_hi":"अवशेषी अंग","text_en":"Vestigial organs"},{"key":"D","text_hi":"कायांतरित अंग","text_en":"Metamorphic organs"}]$json$::jsonb, 'B',
    'दोनों उड़ने का समान कार्य करते हैं पर इनकी मूल संरचना एकदम भिन्न है।', 'Both serve flight, yet have completely different internal anatomy.',
    'तितली व चमगादड़ के पंखों की उत्पत्ति भिन्न पर कार्य (उड़ना) समान है, अतः ये समरूप अंग हैं।', 'Butterfly and bat wings share the function of flight with different structural origins, so they are analogous.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0009-4000-8000-000000000013', 'bseb-10-sci', 'bseb-10-sci-ch9', 'Monohybrid Genotypic Ratio', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2023',
    'मेंडल के एकसंकर संकरण की $F_2$ पीढ़ी का **जीनप्ररूप (Genotypic)** अनुपात क्या होता है?',
    'What is the **genotypic** ratio of the $F_2$ generation in Mendel’s monohybrid cross?',
    $json$[{"key":"A","text_hi":"3 : 1","text_en":"3 : 1"},{"key":"B","text_hi":"2 : 1","text_en":"2 : 1"},{"key":"C","text_hi":"1 : 2 : 1","text_en":"1 : 2 : 1"},{"key":"D","text_hi":"9 : 3 : 3 : 1","text_en":"9 : 3 : 3 : 1"}]$json$::jsonb, 'C',
    'TT, Tt, Tt, tt की गिनती करें: 1 शुद्ध लंबा : 2 संकर लंबे : 1 शुद्ध बौना।', 'Count TT, Tt, Tt, tt: 1 pure tall : 2 hybrid tall : 1 pure dwarf.',
    'एकसंकर F₂ का जीनप्ररूप अनुपात 1 TT : 2 Tt : 1 tt अर्थात् 1 : 2 : 1 होता है।', 'Monohybrid F₂ genotypic ratio is 1 TT : 2 Tt : 1 tt (1 : 2 : 1).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0009-4000-8000-000000000014', 'bseb-10-sci', 'bseb-10-sci-ch9', 'Human Origin Continent', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2025',
    'आनुवंशिक व जीवाश्म प्रमाणों के अनुसार आधुनिक मानव (*Homo sapiens*) का उद्भव सर्वप्रथम कहाँ हुआ था?',
    'According to genetic and fossil evidence, where did modern humans (*Homo sapiens*) first originate?',
    $json$[{"key":"A","text_hi":"एशिया","text_en":"Asia"},{"key":"B","text_hi":"यूरोप","text_en":"Europe"},{"key":"C","text_hi":"ऑस्ट्रेलिया","text_en":"Australia"},{"key":"D","text_hi":"अफ्रीका","text_en":"Africa"}]$json$::jsonb, 'D',
    'इसी महाद्वीप से प्रारंभिक मानव विश्व के अन्य हिस्सों में फैले थे।', 'Early humans spread from this continent across the rest of the planet.',
    'आधुनिक मानव (Homo sapiens) का उद्भव सर्वप्रथम अफ्रीका महाद्वीप में हुआ था।', 'Modern Homo sapiens originated in Africa.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0009-4000-8000-000000000015', 'bseb-10-sci', 'bseb-10-sci-ch9', 'Gene Term Scientist', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2023',
    'आनुवंशिकी में "जीन (Gene)" शब्द का प्रयोग सर्वप्रथम किस वैज्ञानिक ने किया था?',
    'Which scientist first coined the term "Gene" in genetics?',
    $json$[{"key":"A","text_hi":"जोहान्सन (Johannsen)","text_en":"Johannsen"},{"key":"B","text_hi":"डार्विन","text_en":"Darwin"},{"key":"C","text_hi":"लैमार्क","text_en":"Lamarck"},{"key":"D","text_hi":"मेंडल","text_en":"Mendel"}]$json$::jsonb, 'A',
    'मेंडल ने इसे "कारक (Factor)" कहा था; बाद में इस डेनिश वैज्ञानिक ने इसे "जीन" नाम दिया।', 'Mendel called them "factors"; this Danish botanist named them "genes".',
    'विल्हेम जोहान्सन (1909) ने "जीन" शब्द का प्रतिपादन किया।', 'Wilhelm Johannsen (1909) coined the term "gene".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0009-4000-8000-000000000016', 'bseb-10-sci', 'bseb-10-sci-ch9', 'Male Sex Chromosomes', 'EXAM_ONLY', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'मानव पुरुष (नर) में लिंग गुणसूत्रों का कौन-सा जोड़ा पाया जाता है?',
    'Which pair of sex chromosomes is found in human males?',
    $json$[{"key":"A","text_hi":"XX","text_en":"XX"},{"key":"B","text_hi":"XY","text_en":"XY"},{"key":"C","text_hi":"YY","text_en":"YY"},{"key":"D","text_hi":"XO","text_en":"XO"}]$json$::jsonb, 'B',
    'पुरुष में एक लंबा और एक छोटा असमान लिंग गुणसूत्र होता है।', 'Males possess one full-size and one shorter mismatched sex chromosome.',
    'मानव नर में XY तथा मादा में XX लिंग गुणसूत्र होते हैं।', 'Human males have XY sex chromosomes while females have XX.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0009-4000-8000-000000000017', 'bseb-10-sci', 'bseb-10-sci-ch9', 'Fossil Carbon-14 Dating', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2022',
    'जीवाश्मों की सटीक आयु का निर्धारण किस समस्थानिक की सहायता से किया जाता है?',
    'The accurate age of fossils is determined using which radioactive isotope?',
    $json$[{"key":"A","text_hi":"ऑक्सीजन-16","text_en":"Oxygen-16"},{"key":"B","text_hi":"हाइड्रोजन-1","text_en":"Hydrogen-1"},{"key":"C","text_hi":"कार्बन-14 (C-14)","text_en":"Carbon-14 (C-14)"},{"key":"D","text_hi":"नाइट्रोजन-14","text_en":"Nitrogen-14"}]$json$::jsonb, 'C',
    'इसे रेडियोकार्बन डेटिंग विधि कहते हैं।', 'Known as the radiocarbon dating method.',
    'जीवाश्मों में कार्बन-14 समस्थानिक के अनुपात को मापकर उनकी आयु ज्ञात की जाती है।', 'Measuring the ratio of radioactive Carbon-14 determines fossil age.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0009-4000-8000-000000000018', 'bseb-10-sci', 'bseb-10-sci-ch9', 'Wild Cabbage Artificial Selection', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2025',
    'पत्तागोभी, फूलगोभी, ब्रोकली और गाँठगोभी — इन सभी का विकास जंगली गोभी से किस प्रक्रिया द्वारा हुआ है?',
    'Cabbage, cauliflower, broccoli, and kohlrabi were all developed from wild cabbage through:',
    $json$[{"key":"A","text_hi":"भौगोलिक पृथक्करण","text_en":"Geographical isolation"},{"key":"B","text_hi":"द्विखंडन","text_en":"Binary fission"},{"key":"C","text_hi":"पुनरुद्भवन","text_en":"Regeneration"},{"key":"D","text_hi":"कृत्रिम चयन (Artificial Selection)","text_en":"Artificial Selection"}]$json$::jsonb, 'D',
    'किसानों ने 2000 वर्षों तक अलग-अलग मनपसंद लक्षण चुनकर इन्हें उगाया।', 'Farmers selectively bred different preferred plant traits over 2,000 years.',
    'मनुष्यों द्वारा जंगली गोभी के विभिन्न लक्षणों के कृत्रिम चयन से ये पाँचों सब्ज़ियाँ बनी हैं।', 'All five vegetables arose from wild cabbage through human-guided artificial selection.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0009-4000-8000-000000000019', 'bseb-10-sci', 'bseb-10-sci-ch9', 'Homologous vs Analogous 2M', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2024',
    'समजात अंग (Homologous Organs) और समरूप अंग (Analogous Organs) में उदाहरण सहित अंतर स्पष्ट करें।',
    'Distinguish between Homologous organs and Analogous organs with one example each.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    '1. **समजात अंग (Homologous Organs):** ऐसे अंग जिनकी **आधारभूत संरचना एवं उत्पत्ति समान** होती है, परंतु विभिन्न पर्यावरण के अनुसार उनके **कार्य भिन्न** हो जाते हैं। ये एक ही साझे पूर्वज का प्रमाण देते हैं। **उदाहरण:** मानव का हाथ और पक्षी/कुत्ते के अग्रपाद।
2. **समरूप अंग (Analogous Organs):** ऐसे अंग जिनकी **मूल संरचना एवं उत्पत्ति भिन्न** होती है, परंतु वे **एक समान कार्य** करते हैं। **उदाहरण:** तितली (कीट) के पंख और पक्षी/चमगादड़ के पंख (दोनों उड़ने का कार्य करते हैं पर संरचना भिन्न है)।', '1. **Homologous Organs:** Organs having the **same basic anatomical structure and common evolutionary origin**, but adapted to perform **different functions**. They indicate common ancestry. **Example:** Human arm and forelimb of a bird or dog.
2. **Analogous Organs:** Organs having **different basic structures and origins**, yet performing the **same function**. **Example:** Wings of an insect (butterfly) and wings of a bird or bat (both used for flight, completely different structure).',
    $json$[{"cue_hi":"समजात = समान संरचना, भिन्न कार्य (मानव हाथ व कुत्ते/पक्षी अग्रपाद)","cue_en":"Homologous = same structure, different function"},{"cue_hi":"समरूप = भिन्न संरचना, समान कार्य (तितली व पक्षी/चमगादड़ पंख)","cue_en":"Analogous = different structure, same function"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"समजात अंग की सटीक परिभाषा (समान संरचना, भिन्न कार्य) व सही उदाहरण","criterion_en":"Accurate definition of homologous organs with valid example"},{"step_no":2,"marks":1,"criterion_hi":"समरूप अंग की सटीक परिभाषा (भिन्न संरचना, समान कार्य) व सही उदाहरण","criterion_en":"Accurate definition of analogous organs with valid example"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000022-0009-4000-8000-000000000020', 'bseb-10-sci', 'bseb-10-sci-ch9', 'Mendel Cross & Human Sex Determination 5M', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2024',
    'मानव में संतान का लिंग निर्धारण किस प्रकार होता है? स्वच्छ आरेख वर्णन सहित समझाएँ। साथ ही मेंडल के एकसंकर संकरण में $F_1$ तथा $F_2$ पीढ़ी के परिणाम (अनुपात सहित) स्पष्ट करें।',
    'How is the sex of a child determined in human beings? Explain with a clear flowchart description. Also state the $F_1$ and $F_2$ results (with ratios) of Mendel’s monohybrid cross.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    '### 1. मानव में गुणसूत्र व्यवस्था
मानव की प्रत्येक कोशिका में **23 जोड़ी (46) गुणसूत्र** होते हैं — 22 जोड़ी अलिंगसूत्र तथा 1 जोड़ी लिंग गुणसूत्र। स्त्रियों में पूर्ण जोड़ा **$XX$** और पुरुषों में असमान जोड़ा **$XY$** होता है।

### 2. लिंग निर्धारण की क्रियाविधि (आरेख वर्णन)
- माता ($XX$) के सभी अंडाणु सदैव केवल **$X$** गुणसूत्र युक्त होते हैं।
- पिता ($XY$) दो प्रकार के शुक्राणु बराबर संख्या (50–50%) में बनाते हैं — आधे **$X$** युक्त और आधे **$Y$** युक्त।
- **निषेचन के परिणाम:**
  1. यदि माता का $X$ अंडाणु पिता के **$X$ शुक्राणु** से निषेचित हो $\rightarrow$ **$XX$ युग्मनज (लड़की — 50% संभावना)**।
  2. यदि माता का $X$ अंडाणु पिता के **$Y$ शुक्राणु** से निषेचित हो $\rightarrow$ **$XY$ युग्मनज (लड़का — 50% संभावना)**।
- **निष्कर्ष:** शिशु का लिंग पूर्णतः पिता से प्राप्त होने वाले गुणसूत्र ($X$ या $Y$) पर निर्भर करता है।

### 3. मेंडल का एकसंकर संकरण ($TT \times tt$)
- शुद्ध लंबे ($TT$) और शुद्ध बौने ($tt$) मटर के संकरण से **$F_1$ पीढ़ी** में सभी पौधे लंबे ($Tt$) प्राप्त होते हैं (प्रभाविता का नियम)।
- $F_1$ के स्व-परागण ($Tt \times Tt$) से **$F_2$ पीढ़ी** में पुनेट वर्ग द्वारा 4 संयोजन बनते हैं: $TT, Tt, Tt, tt$।
- **$F_2$ लक्षणप्ररूप अनुपात:** **$3 : 1$** (3 लंबे : 1 बौना); **$F_2$ जीनप्ररूप अनुपात:** **$1 : 2 : 1$** ($1\,TT : 2\,Tt : 1\,tt$)।', '### 1. Human Chromosomal Basis
Every human body cell carries **23 pairs (46) chromosomes** — 22 pairs of autosomes plus 1 pair of sex chromosomes. Females carry **$XX$** while males carry **$XY$**.

### 2. Mechanism of Sex Determination (Flowchart Description)
- Mother ($XX$) produces only **$X$-bearing eggs**.
- Father ($XY$) produces two types of sperms in equal 50–50% proportions — half carrying **$X$** and half carrying **$Y$**.
- **Fertilisation Outcomes:**
  1. Mother’s $X$ egg + Father’s **$X$ sperm** $\rightarrow$ **$XX$ zygote (Girl — 50% probability)**.
  2. Mother’s $X$ egg + Father’s **$Y$ sperm** $\rightarrow$ **$XY$ zygote (Boy — 50% probability)**.
- **Conclusion:** Biological sex of the child depends entirely on whether the father’s sperm contributes $X$ or $Y$.

### 3. Mendel’s Monohybrid Cross ($TT \times tt$)
- Crossing pure tall ($TT$) and pure dwarf ($tt$) pea plants yields all tall ($Tt$) plants in **$F_1$** (Law of Dominance).
- Selfing $F_1$ ($Tt \times Tt$) generates four $F_2$ combinations: $TT, Tt, Tt, tt$.
- **$F_2$ Phenotypic Ratio:** **$3 : 1$** (3 Tall : 1 Dwarf); **$F_2$ Genotypic Ratio:** **$1 : 2 : 1$** ($1\,TT : 2\,Tt : 1\,tt$).',
    $json$[{"cue_hi":"23 जोड़े (46) गुणसूत्र: माता XX, पिता XY","cue_en":"23 pairs (46) chromosomes: Mother XX, Father XY"},{"cue_hi":"आरेख: X + X = XX (लड़की 50%); X + Y = XY (लड़का 50%)","cue_en":"Chart: X+X = XX (50% girl); X+Y = XY (50% boy)"},{"cue_hi":"निष्कर्ष: पिता का शुक्राणु (X या Y) निर्णायक है","cue_en":"Conclusion: Father’s X or Y sperm decides sex"},{"cue_hi":"मेंडल एकसंकर: F₁ सभी Tt; F₂ = 3:1 (लक्षणप्ररूप), 1:2:1 (जीनप्ररूप)","cue_en":"Mendel Monohybrid: F₁ all Tt; F₂ = 3:1 phenotype, 1:2:1 genotype"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"मानव के 23 जोड़े (46) गुणसूत्र एवं माता (XX) व पिता (XY) का सही उल्लेख","criterion_en":"Correct mention of 23 pairs (46) chromosomes, Mother XX and Father XY"},{"step_no":2,"marks":1.5,"criterion_hi":"माता के X अंडाणु व पिता के X/Y शुक्राणु से XX/XY बनने का स्वच्छ आरेख वर्णन","criterion_en":"Clear flowchart description showing XX (girl) and XY (boy) 50–50 formation"},{"step_no":3,"marks":1,"criterion_hi":"स्पष्ट वैज्ञानिक निष्कर्ष कि पिता का गुणसूत्र लिंग निर्धारित करता है","criterion_en":"Clear scientific conclusion that father’s gamete determines sex"},{"step_no":4,"marks":1.5,"criterion_hi":"मेंडल एकसंकर संकरण के F₁ (सभी Tt) तथा F₂ (3:1 व 1:2:1) परिणाम व अनुपात","criterion_en":"Mendel monohybrid F₁ (all Tt) and F₂ (3:1 and 1:2:1) results and ratios"}]$json$::jsonb,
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
